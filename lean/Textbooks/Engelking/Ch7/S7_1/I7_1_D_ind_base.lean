import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- Helper: `ind Y ≤ -1` exactly when `Y` is empty; the level `-1` is only ever reached by the empty space. -/
private theorem neg_one_le_ind (Y : Type u) [TopologicalSpace Y] : ((-1 : ℤ) : WithTop ℤ) ≤ ind Y := by
  unfold ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

private theorem ind_le_neg_one_iff (Y : Type u) [TopologicalSpace Y] :
    ind Y ≤ ((-1 : ℤ) : WithTop ℤ) ↔ IsEmpty Y := by
  constructor
  · intro h
    exact (ind_eq_neg_one_iff Y).1 (le_antisymm h (neg_one_le_ind Y))
  · intro h
    exact ((ind_eq_neg_one_iff Y).2 h).le

/-- Helper: the bridge `ind Y ≤ k - 1 ↔ IndLEShift k Y` for every natural `k`. -/
private theorem ind_le_sub_one_iff (Y : Type u) [TopologicalSpace Y] (k : ℕ) :
    ind Y ≤ (((k : ℤ) - 1 : ℤ) : WithTop ℤ) ↔ IndLEShift k Y := by
  cases k with
  | zero =>
    have e : (((((0 : ℕ) : ℤ) - 1 : ℤ)) : WithTop ℤ) = ((-1 : ℤ) : WithTop ℤ) := by norm_num
    rw [e, ind_le_neg_one_iff]
    exact Iff.rfl
  | succ k =>
    have e : ((((k + 1 : ℕ) : ℤ) - 1 : ℤ)) = ((k : ℕ) : ℤ) := by push_cast; ring
    rw [e]
    exact ind_le_iff Y k

/-- Helper: unfolding of the level `1`: every point has arbitrarily small neighbourhoods with empty frontier. -/
private theorem indLEShift_one_iff (Y : Type u) [TopologicalSpace Y] :
    IndLEShift 1 Y ↔ ∀ (x : Y) (V : Set Y), IsNbhd x V →
      ∃ U : Set Y, IsNbhd x U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U) :=
  Iff.rfl

/-- Helper: an element `w ≤ 0` of `WithTop ℤ` which is not `≤ -1` equals `0`. -/
private theorem eq_zero_of_le_zero_of_not_le_neg_one {w : WithTop ℤ}
    (h0 : w ≤ ((0 : ℤ) : WithTop ℤ)) (h1 : ¬ w ≤ ((-1 : ℤ) : WithTop ℤ)) :
    w = ((0 : ℤ) : WithTop ℤ) := by
  induction w using WithTop.recTopCoe with
  | top => exact absurd h0 (by simp)
  | coe m =>
    simp only [WithTop.coe_le_coe] at h0 h1
    have hm : m = 0 := by omega
    rw [hm]

/-- Engelking 7.1.D.ind-base. For a regular space `X` and an integer `n ≥ 0`, `ind X ≤ n` holds exactly when
`X` has a base `B` such that `ind (Fr U) ≤ n - 1` for every `U ∈ B`. The frontier is taken as a subspace. -/
theorem ind_le_iff_exists_base_frontier {X : Type u} [TopologicalSpace X] (hX : IsRegularSpace X) (n : ℕ) :
    ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∃ B : Set (Set X), IsBase B ∧
        ∀ U ∈ B, ind ↥(frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  have _ := hX
  simp only [ind_le_sub_one_iff]
  rw [ind_le_iff X n]
  constructor
  · intro h
    refine ⟨{U : Set X | IsOpen U ∧ IndLEShift n ↥(frontier U)}, ?_, fun U hU => hU.2⟩
    rw [isBase_iff_forall_isNbhd]
    refine ⟨fun U hU => hU.1, fun x V hV => ?_⟩
    obtain ⟨U, hU, hUV, hk⟩ := h x V hV
    exact ⟨U, ⟨hU.1, hk⟩, hU.2, hUV⟩
  · rintro ⟨B, hB, hBk⟩ x V hV
    obtain ⟨U, hUB, hxU, hUV⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x V hV
    exact ⟨U, ⟨(isBase_iff_forall_isNbhd.1 hB).1 U hUB, hxU⟩, hUV, hBk U hUB⟩

/-- Engelking 7.1.D.ind-base. For a regular space `X`, `ind X = 0` holds exactly when `X` is zero-dimensional
in the sense of Section 6.2. -/
theorem ind_eq_zero_iff_isZeroDimensional {X : Type u} [TopologicalSpace X] (hX : IsRegularSpace X) :
    ind X = ((0 : ℤ) : WithTop ℤ) ↔ IsZeroDimensional X := by
  have key : ind X = ((0 : ℤ) : WithTop ℤ) ↔ IndLEShift 1 X ∧ ¬ IsEmpty X := by
    have e1 : (((((1 : ℕ) : ℤ) - 1 : ℤ)) : WithTop ℤ) = ((0 : ℤ) : WithTop ℤ) := by norm_num
    constructor
    · intro h
      refine ⟨(ind_le_sub_one_iff X 1).1 (by rw [e1]; exact h.le), fun hE => ?_⟩
      have h2 := (ind_eq_neg_one_iff X).2 hE
      rw [h] at h2
      norm_num at h2
    · rintro ⟨h1, hE⟩
      have hle : ind X ≤ ((0 : ℤ) : WithTop ℤ) := by
        have := (ind_le_sub_one_iff X 1).2 h1
        rwa [e1] at this
      exact eq_zero_of_le_zero_of_not_le_neg_one hle (fun hh => hE ((ind_le_neg_one_iff X).1 hh))
  rw [key]
  constructor
  · rintro ⟨h1, hE⟩
    have h1' := (indLEShift_one_iff X).1 h1
    have hne : Nonempty X := not_isEmpty_iff.1 hE
    have hT1 : T1Space X := (isRegularSpace_iff.1 hX).1
    have hBase : IsBase {U : Set X | IsOpen U ∧ frontier U = ∅} := by
      rw [isBase_iff_forall_isNbhd]
      refine ⟨fun U hU => hU.1, fun x V hV => ?_⟩
      obtain ⟨U, hU, hUV, hE'⟩ := h1' x V hV
      exact ⟨U, ⟨hU.1, Set.isEmpty_coe_sort.1 hE'⟩, hU.2, hUV⟩
    exact ⟨hne, hT1, {U : Set X | IsOpen U ∧ frontier U = ∅}, hBase,
      fun U hU => isClopen_iff_frontier_eq_empty.2 hU.2⟩
  · rintro ⟨hne, _, B, hB, hcl⟩
    refine ⟨(indLEShift_one_iff X).2 ?_, not_isEmpty_iff.2 hne⟩
    intro x V hV
    obtain ⟨U, hUB, hxU, hUV⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x V hV
    exact ⟨U, ⟨(isBase_iff_forall_isNbhd.1 hB).1 U hUB, hxU⟩, hUV,
      Set.isEmpty_coe_sort.2 (isClopen_iff_frontier_eq_empty.1 (hcl U hUB))⟩

end Engelking
