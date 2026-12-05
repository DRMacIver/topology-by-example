import Engelking.Glossary.Ch7
import Engelking.Ch6.S6_2.I6_2_D_refinement_functionally_open
open Set Topology
namespace Engelking

universe u

/-- A functionally open set is open: it is the preimage of the open set `{0}ᶜ` under a continuous map. -/
private lemma dimzero_isOpen_of_isFunctionallyOpen {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  unfold IsFunctionallyOpen IsFunctionallyClosed at h
  obtain ⟨f, hf, hA⟩ := h
  have hset : A = f ⁻¹' {0}ᶜ := by
    rw [Set.preimage_compl, ← hA, compl_compl]
  rw [hset]
  exact hf.isOpen_preimage _ isOpen_compl_singleton

/-- The book's level `-1` is a lower bound for every dimension value. -/
private lemma dimzero_neg_one_le (X : Type u) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ dim X := by
  unfold dim levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- In `WithTop ℤ`, a value between `-1` and `0` that is not `-1` equals `0`. -/
private lemma dimzero_eq_zero_of_bounds {x : WithTop ℤ} (h1 : ((-1 : ℤ) : WithTop ℤ) ≤ x)
    (h2 : x ≤ ((0 : ℤ) : WithTop ℤ)) (h3 : x ≠ ((-1 : ℤ) : WithTop ℤ)) :
    x = ((0 : ℤ) : WithTop ℤ) := by
  induction x using WithTop.recTopCoe with
  | top => exact absurd h2 (by simp)
  | coe m =>
    have hm1 : (-1 : ℤ) ≤ m := WithTop.coe_le_coe.1 h1
    have hm2 : m ≤ 0 := WithTop.coe_le_coe.1 h2
    have hm3 : m ≠ -1 := fun h => h3 (by rw [h])
    have hm : m = 0 := by omega
    rw [hm]

/-- Engelking 7.1.D.dim-zero. For a Tychonoff space `X`, the covering dimension `dim X` equals `-1`
exactly when `X` is empty. -/
theorem dim_eq_neg_one_iff_isEmpty {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    dim X = ((-1 : ℤ) : WithTop ℤ) ↔ IsEmpty X := by
  have _ := hX
  exact (dim_eq_neg_one_iff X).trans (dimLE_neg_one_iff X)

/-- Engelking 7.1.D.dim-zero. For a Tychonoff space `X`, the covering dimension `dim X` equals `0`
exactly when `X` is strongly zero-dimensional. -/
theorem dim_eq_zero_iff_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    dim X = ((0 : ℤ) : WithTop ℤ) ↔ IsStronglyZeroDimensional X := by
  constructor
  · intro h
    -- `dim X = 0` gives `DimLE 0 X`: every finite functionally open cover has a functionally open
    -- refinement of order `≤ 0`, i.e. with pairwise disjoint members.
    have hle : dim X ≤ (((0 : ℕ) : ℤ) : WithTop ℤ) := by simpa using le_of_eq h
    have hdle := (dim_le_iff X 0).1 hle
    have hne : Nonempty X := by
      by_contra hne
      rw [not_nonempty_iff] at hne
      have h1 : dim X = ((-1 : ℤ) : WithTop ℤ) :=
        (dim_eq_neg_one_iff_isEmpty hX).2 hne
      have h2 : ((-1 : ℤ) : WithTop ℤ) = ((0 : ℤ) : WithTop ℤ) := h1.symm.trans h
      have h3 : (-1 : ℤ) = 0 := WithTop.coe_eq_coe.1 h2
      norm_num at h3
    refine ⟨hne, hX, fun k U hU => ?_⟩
    obtain ⟨m, V, hV, hVU, hord⟩ := hdle k U hU
    refine ⟨m, V, ⟨hV.1, fun i => dimzero_isOpen_of_isFunctionallyOpen (hV.2 i)⟩, hVU, ?_⟩
    intro i j hij
    have := hord {i, j} (by
      rw [Finset.card_pair hij]
      norm_num)
    simpa using this
  · intro hS
    have hne : Nonempty X := hS.1
    have hdle : DimLE (((0 : ℕ) : ℤ)) X := by
      unfold DimLE
      intro k U hU
      obtain ⟨m, V, hV, hVU, hdisj⟩ := hS.2.2 k U hU
      refine ⟨m, V, isFunctionallyOpenCover_refinement_of_isStronglyZeroDimensional hS U hU V hV hVU
        hdisj, hVU, ?_⟩
      intro F hF
      have hcard : 1 < F.card := by
        have : (0 : ℤ) + 2 ≤ (F.card : ℤ) := by simpa using hF
        omega
      obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.1 hcard
      apply Set.eq_empty_of_subset_empty
      intro x hx
      have hxab : x ∈ V a ∩ V b :=
        ⟨mem_iInter₂.1 hx a ha, mem_iInter₂.1 hx b hb⟩
      rw [hdisj a b hab] at hxab
      exact hxab
    have hle : dim X ≤ (((0 : ℕ) : ℤ) : WithTop ℤ) := (dim_le_iff X 0).2 hdle
    have hne1 : dim X ≠ ((-1 : ℤ) : WithTop ℤ) := by
      intro h1
      have hE : IsEmpty X := (dim_eq_neg_one_iff_isEmpty hX).1 h1
      exact (not_isEmpty_iff.2 hne) hE
    exact dimzero_eq_zero_of_bounds (dimzero_neg_one_le X) (by simpa using hle) hne1

end Engelking
