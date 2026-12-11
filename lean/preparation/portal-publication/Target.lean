import Mathlib.Data.List.Permutation

def wishpool_target_prop : Prop :=
  let avoidsBoth := fun (w : List Nat) =>
    ∀ (i j k l : Nat), i < j → j < k → k < l → l < w.length →
      let a := w.getD i 0
      let b := w.getD j 0
      let c := w.getD k 0
      let d := w.getD l 0
      ¬ (d < b ∧ b < c ∧ c < a) ∧ ¬ (b < d ∧ d < a ∧ a < c)
  let swap := fun (v : List Nat) (positions : Nat × Nat) =>
    (v.set positions.1 (v.getD positions.2 0)).set positions.2 (v.getD positions.1 0)
  let isCover := fun (v : List Nat) (positions : Nat × Nat) =>
    let a := positions.1
    let b := positions.2
    a < b ∧ b < v.length ∧ v.getD a 0 < v.getD b 0 ∧
      ∀ (k : Nat), a < k → k < b → ¬ (v.getD a 0 < v.getD k 0 ∧ v.getD k 0 < v.getD b 0)
  let isChain := fun (u w : List Nat) (steps : List (Nat × Nat)) =>
    steps.foldl swap u = w ∧
      ∀ (i : Nat), i < steps.length →
        isCover ((steps.take i).foldl swap u) (steps.getD i (0, 0))
  let hasMonomial := fun (n : Nat) (steps : List (Nat × Nat)) (exponents : List Nat) =>
    ∃ choices : List Nat, choices.length = steps.length ∧
      (∀ (i : Nat), i < steps.length →
        let positions := steps.getD i (0, 0)
        positions.1 ≤ choices.getD i 0 ∧ choices.getD i 0 < positions.2) ∧
      exponents = (List.range (n - 1)).map (fun k => (choices.filter (fun j => j == k)).length)
  ∀ (n : Nat) (u w : List Nat),
    let values := (List.range n).map Nat.succ
    u.Perm values → w.Perm values → avoidsBoth w →
    (∃ steps : List (Nat × Nat), isChain u w steps) →
    ∃ steps : List (Nat × Nat), isChain u w steps ∧
      ∀ exponents : List Nat,
        hasMonomial n steps exponents ↔
          ∃ other : List (Nat × Nat), isChain u w other ∧ hasMonomial n other exponents
