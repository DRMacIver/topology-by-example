import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_2.I7_2_6
open Set Topology
namespace Engelking

universe u

/-- The frontier of a set in a normal space is a closed subspace, hence normal. -/
private theorem i728_frontier_normal {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (U : Set X) : IsNormalSpace ↥(frontier U) := by
  obtain ⟨h1, h2⟩ := isNormalSpace_iff.1 hX
  have : T1Space X := h1
  have : NormalSpace X := h2
  rw [isNormalSpace_iff]
  exact ⟨inferInstance, isClosed_frontier.isClosedEmbedding_subtypeVal.normalSpace⟩

/-- Separation in a normal space: a closed set inside an open set has an open neighbourhood
whose closure stays inside the open set. -/
private theorem i728_sep {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) {A V : Set X}
    (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ V := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  exact normal_exists_closure_subset hA hV hAV

/-- A space with `Ind`-level `0` is empty, hence has `dim X = -1`. -/
private theorem i728_dim_neg_one {Y : Type u} [TopologicalSpace Y] (hY : IsEmpty Y) :
    dim Y ≤ ((-1 : ℤ) : WithTop ℤ) :=
  ((dim_eq_neg_one_iff Y).2 ((dimLE_neg_one_iff Y).2 hY)).le

/-- Induction on the level: a normal space with `IndLargeLEShift k` has `dim ≤ k - 1`. -/
private theorem i728_main (k : ℕ) :
    ∀ (X : Type u) [TopologicalSpace X], IsNormalSpace X → IndLargeLEShift k X →
      dim X ≤ (((k : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  induction k with
  | zero =>
    intro X _ _ h
    have hE : IsEmpty X := h
    simpa using i728_dim_neg_one hE
  | succ k ih =>
    intro X _ hX h
    have key := dim_le_of_separating_open_with_small_frontier hX k ?_
    · simpa using key
    · intro A B hA hB hAB
      have hAB' : Disjoint A B := disjoint_iff_inter_eq_empty.2 hAB
      have hst : A ⊆ Bᶜ := fun x hx hxB => Set.disjoint_left.1 hAB' hx hxB
      obtain ⟨V2, hV2o, hAV2, hcl⟩ := i728_sep hX hA hB.isOpen_compl hst
      obtain ⟨U, hUo, hAU, hUV2, hfr⟩ := h A V2 hA hV2o hAV2
      refine ⟨U, hUo, hAU, (closure_mono hUV2).trans hcl, ?_⟩
      exact ih _ (i728_frontier_normal hX U) hfr

/-- Engelking 7.2.8: for every normal space `X`, the covering dimension `dim X` is at most the
Brouwer-Čech dimension `Ind X`. -/
theorem dim_le_Ind_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) :
    dim X ≤ Ind X := by
  by_cases htop : Ind X = ⊤
  · rw [htop]
    exact le_top
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 htop
  rw [← hm]
  have hlow : ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
    unfold Ind levelValue
    split_ifs with h
    · exact WithTop.coe_le_coe.2 (by omega)
    · exact le_top
  rw [← hm] at hlow
  have hm1 : (-1 : ℤ) ≤ m := WithTop.coe_le_coe.1 hlow
  by_cases hneg : m = -1
  · subst hneg
    have hE : IsEmpty X := (Ind_eq_neg_one_iff X).1 hm.symm
    exact i728_dim_neg_one hE
  · obtain ⟨n, rfl⟩ : ∃ n : ℕ, m = (n : ℤ) := ⟨m.toNat, (Int.toNat_of_nonneg (by omega)).symm⟩
    have hI : IndLargeLEShift (n + 1) X := (Ind_le_iff X n).1 hm.symm.le
    have h2 := i728_main (n + 1) X hX hI
    simpa using h2

end Engelking
