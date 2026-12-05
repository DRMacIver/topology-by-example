import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_D_assoc
open Set Topology
namespace Engelking

universe u

-- A power `nA` with `n ≥ 1` is `(n-1)A` composed with `A` (this is the definition of `relPow`).
private theorem relPow_succ_of_pos {X : Type u} (A : Set (X × X)) {n : ℕ} (hn : 0 < n) :
    relPow A (n + 1) = SetRel.comp (relPow A n) A := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  rfl

-- `mA + nA = (m + n)A` for positive `m`, by induction on `n`, using associativity.
private theorem comp_relPow_eq_relPow_add {X : Type u} (A : Set (X × X)) {m : ℕ} (hm : 0 < m)
    {n : ℕ} (hn : 0 < n) :
    SetRel.comp (relPow A m) (relPow A n) = relPow A (m + n) := by
  induction n, hn using Nat.le_induction with
  | base =>
    rw [relPow_succ_of_pos A hm]
    rfl
  | succ n hn ih =>
    calc SetRel.comp (relPow A m) (relPow A (n + 1))
        = SetRel.comp (relPow A m) (SetRel.comp (relPow A n) A) := by
          rw [relPow_succ_of_pos A hn]
      _ = SetRel.comp (SetRel.comp (relPow A m) (relPow A n)) A :=
          (SetRel.comp_assoc _ _ _).symm
      _ = SetRel.comp (relPow A (m + n)) A := by rw [ih]
      _ = relPow A (m + n + 1) := (relPow_succ_of_pos A (by omega)).symm
      _ = relPow A (m + (n + 1)) := by rw [add_assoc]

/-- Engelking 8.1.D.mA-nA: for positive integers `m` and `n`, the composites `mA + nA` and `nA + mA`
of powers of a relation are equal. (Positivity is needed because `relPow` is only meaningful for
positive exponents; the glossary's value at `0` is a junk value.) -/
theorem relComp_relPow_comm {X : Type u} (A : Set (X × X)) (m n : ℕ) (hm : 0 < m) (hn : 0 < n) :
    SetRel.comp (relPow A m) (relPow A n) = SetRel.comp (relPow A n) (relPow A m) := by
  rw [comp_relPow_eq_relPow_add A hm hn, comp_relPow_eq_relPow_add A hn hm, add_comm]

/-- Engelking 8.1.D.mA-nA: for positive integers `m` and `n`, the composite `mA + nA` of powers of a
relation equals the power `(m + n)A`. -/
theorem relComp_relPow_eq_relPow_add {X : Type u} (A : Set (X × X)) (m n : ℕ) (hm : 0 < m)
    (hn : 0 < n) :
    SetRel.comp (relPow A m) (relPow A n) = relPow A (m + n) := by
  exact comp_relPow_eq_relPow_add A hm hn

end Engelking
