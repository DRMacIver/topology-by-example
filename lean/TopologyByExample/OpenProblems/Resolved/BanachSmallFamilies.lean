/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.Theorems.BanachCK.FiniteRank

/-!
# Small families and continuous functions under CH

Under CH the small families in the two catalogue statements are countable.
Their compactifications have finite Cantor–Bendixson rank, with at most three
layers given by the natural numbers, the family members and the point at infinity.
The classification of `C(K)` for countably infinite compacta of finite rank gives
both requested Banach isomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Solutions.SmallAdFamilies

open Set TopologicalSpace Cardinal RecentProgress3Part2 BanachCK

private theorem boundedLinearCK {K L : Type*} [TopologicalSpace K] [TopologicalSpace L]
    [CompactSpace K] [CompactSpace L] (T : C(K, ℝ) →L[ℝ] C(L, ℝ)) :
    IsBoundedLinearCK T := by
  refine ⟨fun f g y ↦ DFunLike.congr_fun (map_add T f g) y,
    fun c f y ↦ DFunLike.congr_fun (map_smul T c f) y, ‖T‖, norm_nonneg _, ?_⟩
  intro f r hr h y
  have hfr := (ContinuousMap.norm_le f hr).mpr fun x ↦ by rw [Real.norm_eq_abs]; exact h x
  rw [← Real.norm_eq_abs]
  exact ((T f).norm_coe_le_norm y).trans ((T.le_opNorm f).trans
    (mul_le_mul_of_nonneg_left hfr (norm_nonneg T)))

private theorem isomorphic {K L : Type*} [TopologicalSpace K] [TopologicalSpace L]
    [CompactSpace K] [CompactSpace L] (e : Nonempty (C(K, ℝ) ≃L[ℝ] C(L, ℝ))) :
    AreBanachIsomorphicCK K L := by
  obtain ⟨T⟩ := e
  exact ⟨T, T.symm, boundedLinearCK T.toContinuousLinearMap,
    boundedLinearCK T.symm.toContinuousLinearMap, T.symm_apply_apply, T.apply_symm_apply⟩

private theorem finiteRank_psi (A : Set (Set ℕ)) :
    @FiniteCantorBendixsonRankSpace (ℕ ⊕ A) (psiTopology A) := by
  let _ : TopologicalSpace (ℕ ⊕ A) := psiTopology A
  let U := range (Sum.inl : ℕ → ℕ ⊕ A)
  have ho (n : ℕ) : IsOpen ({Sum.inl n} : Set (ℕ ⊕ A)) :=
    isOpen_generateFrom_of_mem (Or.inl ⟨n, rfl⟩)
  have hu : IsOpen U := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro _ ⟨n, rfl⟩
    exact ⟨_, singleton_subset_iff.mpr ⟨n, rfl⟩, ho n, rfl⟩
  have : DiscreteTopology U := by
    apply discreteTopology_subtype_iff'.mpr
    rintro _ ⟨n, rfl⟩
    exact ⟨_, ho n, inter_eq_left.mpr (singleton_subset_iff.mpr ⟨n, rfl⟩)⟩
  have : DiscreteTopology (↥(Uᶜ)) := by
    apply discreteTopology_subtype_iff'.mpr
    rintro (n | a) h
    · exact (h ⟨n, rfl⟩).elim
    refine ⟨_, isOpen_generateFrom_of_mem (Or.inr ⟨a, ∅, rfl⟩), ?_⟩
    refine subset_antisymm ?_ (singleton_subset_iff.mpr ⟨Or.inl rfl, h⟩)
    rintro x ⟨hx, hxU⟩
    rcases hx with hx | ⟨n, -, rfl⟩
    · exact hx
    exact (hxU ⟨n, rfl⟩).elim
  have : FiniteCantorBendixsonRankSpace U := finiteCantorBendixsonRankSpace_of_discreteTopology
  have : FiniteCantorBendixsonRankSpace (↥(Uᶜ)) :=
    finiteCantorBendixsonRankSpace_of_discreteTopology
  exact finiteCantorBendixsonRankSpace_of_isOpen hu

private theorem compactification {A : Set (Set ℕ)} (hA : #A < ℵ₁)
    {K : Type} [TopologicalSpace K] [T2Space K] {p : K}
    (h : Nonempty (@Homeomorph (ℕ ⊕ A) {x : K // x ≠ p} (psiTopology A) _)) :
    Countable K ∧ Infinite K ∧ FiniteCantorBendixsonRankSpace K := by
  let _ : TopologicalSpace (ℕ ⊕ A) := psiTopology A
  obtain ⟨e⟩ := h
  have : Countable A := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp hA)
  let j : ℕ ⊕ A → K := Subtype.val ∘ e
  have hj : Function.Injective j := Subtype.val_injective.comp e.injective
  refine ⟨countable_univ_iff.mp ((countable_range j).insert p |>.mono ?_),
    Infinite.of_injective (j ∘ Sum.inl) (hj.comp Sum.inl_injective), ?_⟩
  · intro x _
    by_cases hx : x = p
    · exact Or.inl hx
    obtain ⟨a, ha⟩ := e.surjective ⟨x, hx⟩
    exact Or.inr ⟨a, congrArg Subtype.val ha⟩
  have : FiniteCantorBendixsonRankSpace (↥({p}ᶜ : Set K)) :=
    (TopologyByExample.Homeomorph.finiteCantorBendixsonRankSpace_iff e).mp (finiteRank_psi A)
  have : FiniteCantorBendixsonRankSpace (↥(({p}ᶜ : Set K)ᶜ)) := by
    rw [compl_compl]
    exact finiteCantorBendixsonRankSpace_of_finite_of_t0Space
  exact finiteCantorBendixsonRankSpace_of_isOpen (isClosed_singleton (x := p)).isOpen_compl

/-- Under CH the function space in TBE-OP-3417 is isomorphic to its square. -/
public theorem square_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    KoszmiderMaSmallAdCfIsomorphicSquare := by
  intro A K _ p _ hA _ _ he
  obtain ⟨_, _, _⟩ := compactification (hA.trans_eq h) he
  exact isomorphic (nonempty_equiv_square_of_countable_finiteRank K)

/-- Under CH the function spaces in TBE-OP-3418 are isomorphic. -/
public theorem isomorphic_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    KoszmiderMaSmallEqualCardAdIsomorphicCf := by
  intro A B K L _ _ p q _ _ heq hA _ _ _ _ he hf
  have hB : #B < ℵ₁ := heq.symm.trans_lt (hA.trans_eq h)
  obtain ⟨_, _, _⟩ := compactification (hA.trans_eq h) he
  obtain ⟨_, _, _⟩ := compactification hB hf
  exact isomorphic (nonempty_equiv_of_countable_finiteRank K L)

end TopologyByExample.OpenProblems.Solutions.SmallAdFamilies
