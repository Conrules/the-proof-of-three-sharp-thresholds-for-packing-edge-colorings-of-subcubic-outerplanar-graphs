import LiLiLiu.K2SplitBank.FactoredRawOwners

open LiLiLiu.Spectrum LiLiLiu.K2SplitBank

private def audit (label : String) (count : Nat) (check : Nat → Bool) : IO Unit := do
  for i in [:count] do
    if !check i then
      throw (IO.userError s!"{label}: checker failed at index {i}")
  IO.println s!"{label}: {count} checks passed"

private def checkPermutation (i : Nat) : Bool :=
  decide ((∀ c : Fin 5, system.perm i c < 5) ∧
    (∀ c d : Fin 5, system.perm i c = system.perm i d → c = d) ∧
    (∀ c : Fin 5, system.perm i c < 2 ↔ c.val < 2) ∧ system.perm i 4 = 4)

def main : IO Unit := do
  audit "banks" system.count system.checkBank
  audit "permutations" system.permCount checkPermutation
  audit "color events" system.colorCount system.checkColor
  audit "metric events" system.metricCount system.checkMetric
  audit "state renaming" (system.permCount * indexed.rawCount) indexed.checkRename
  audit "address validation" indexed.addressCount indexed.checkAddress
  audit "address bounds" indexed.addressCount (BankSystem.BitsetIndex.checkAddressRange (E := indexed))
  audit "non-join transition validation" system.ruleCount indexed.checkRule
  audit "leaf lookup" 1 fun _ ↦ system.lookupOK .leaf 0 0
  audit "point lookup" 1 fun _ ↦ system.lookupOK .point 0 0
  audit "attach lookup" system.count fun i ↦ system.lookupOK .attach i 0
  audit "cap lookup" system.count fun i ↦ system.lookupOK .cap i 0
  audit "wrap lookup" system.count fun i ↦ system.lookupOK .wrap i 0
  audit "fork indexing" system.count permitsFork
  audit "fork lookup" 25 checkFork
  audit "join indexing" system.count permitsRight
  audit "join owners" factored.states factored.checkOwner
  audit "join raw owner states" indexed.rawCount checkRawOwner
  audit "join owner rename routes" factored.states checkOwnerRenames
  audit "join supports" 21735 checkEncodedAllowed
  audit "join group inclusion" 169 checkRankedGroups
  audit "join group coverage" system.count factored.checkCoverage
  audit "join domains" system.count factored.checkMember
