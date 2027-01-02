/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Heights

/-!
# The exact Corson compactness criterion

Every sequence in the closed family has an infinite subsequence
bounded above to within any fixed positive uniform error.
The witnesses can be chosen ccc and nonmetrizable with only two
values per function. This gives a test using Hausdorff compacta.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame

open CorsonCcc

namespace CoverFamilies

variable (H : CoverFamilies)

theorem approx : ApproxUpper H.cone := by
  intro ε he x hx
  choose r hr hm using fun n ↦ H.height (hx n)
  obtain ⟨a, ha, b, hb, ht⟩ := isCompact_Icc.isSeqCompact hr
  have ev (p : ℕ → Prop) (hp : ∀ᶠ n in atTop, p (b n)) : {n | p n}.Infinite := by
    refine infinite_of_forall_exists_gt fun n ↦ ?_
    obtain ⟨i, hi, he⟩ := (hp.and (eventually_gt_atTop n)).exists
    exact ⟨b i, hi, he.trans_le (hb.id_le _)⟩
  by_cases hl : a < ε
  · refine ⟨x 0, hx 0, {n | r n < ε}, ev _ ((tendsto_order.mp ht).2 ε hl), fun n hn i ↦ ?_⟩
    have hm' : x n i ≤ r n := by
      by_cases h : x n i = 0
      · exact h ▸ (hr n).1
      exact (hm _ _ h).le
    exact hm'.trans ((show r n < ε from hn).le.trans (le_add_of_nonneg_left
      (H.bounded (hx 0) i).1))
  obtain ⟨s, hs, hs'⟩ := exists_rat_btwn (show a - ε < a by linarith)
  have hp : 0 < (s : ℝ) := (sub_nonneg.mpr (le_of_not_gt hl)).trans_lt hs
  obtain ⟨t, hst, ht'⟩ := exists_rat_btwn hs'
  obtain ⟨u, hu, hu'⟩ := exists_between (show s < t by exact_mod_cast hst)
  let S := {n | (t : ℝ) < r n ∧ r n < (s : ℝ) + ε}
  have hi : S.Infinite := ev _ (((tendsto_order.mp ht).1 _ ht').and
    ((tendsto_order.mp ht).2 _ (by linarith)))
  let E (n) := {i | (t : ℝ) < x n i ∧ 0 < x n i}
  obtain ⟨T, hTS, hT, hU⟩ := H.thin hu' E (fun n ↦ H.cut (hx n) t) S hi
  have hs1 : (s : ℝ) ≤ 1 := hs'.le.trans ha.2
  obtain ⟨y, hy, heq, hy0⟩ := H.realize (by exact_mod_cast hp) (by exact_mod_cast hs1) hu hU
  refine ⟨y, hy, T, hT, fun n hn i ↦ ?_⟩
  by_cases h : x n i = 0
  · rw [h]
    exact add_nonneg (hy0 i) he.le
  obtain ⟨h₁, h₂⟩ := hTS hn
  have hg : i ∈ E n := by
    change (t : ℝ) < x n i ∧ 0 < x n i
    rw [hm n i h]
    exact ⟨h₁, hp.trans (hst.trans h₁)⟩
  rw [heq i (mem_iUnion₂.mpr ⟨n, hn, hg⟩), hm n i h]
  exact h₂.le

theorem count_hits {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    (hc : TopologicalCcc A) (f : A → B) (hf : Continuous f)
    {S : Set (Set B)} (ho : ∀ V ∈ S, IsOpen V ∧ V.Nonempty) (hd : S.PairwiseDisjoint id) :
    {V ∈ S | (f ⁻¹' V).Nonempty}.Countable := by
  apply countable_of_injective_of_countable_image (f := fun V ↦ f ⁻¹' V)
  · rintro V ⟨hv, x, hx⟩ U ⟨hu, -⟩ h
    have he : f ⁻¹' V = f ⁻¹' U := h
    exact hd.elim_set hv hu (f x) hx (show x ∈ f ⁻¹' U from he ▸ hx)
  apply hc
  · rintro _ ⟨V, ⟨hv, he⟩, rfl⟩
    exact ⟨(ho V hv).1.preimage hf, he⟩
  rintro _ ⟨V, hv, rfl⟩ _ ⟨U, hu, rfl⟩ h
  exact disjoint_left.mpr fun x hx hy ↦ h (congrArg (fun D ↦ f ⁻¹' D)
    (hd.elim_set hv.1 hu.1 (f x) hx hy))

theorem ccc (hs : ∀ s E, H.allow s E → E.Countable) : TopologicalCcc H.cone := by
  let f (s : Level) (b : CccComplexSpace (H.faces s.val)) : H.cone :=
    ⟨H.scaled s b, H.scaled_mem s b⟩
  intro S ho hd
  have he (s : Level) := count_hits (complex hs s.val).ccc_space (f s)
    ((H.continuous_scaled s).subtype_mk (H.scaled_mem s)) ho hd
  apply (countable_iUnion he).mono
  intro V hv
  obtain ⟨x, hx⟩ := (ho V hv).2
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp (ho V hv).1
  have hd' : x.val ∈ closure (⋃ s, range (H.scaled s)) := x.property
  obtain ⟨_, hy, h⟩ := mem_closure_iff.mp hd' U hu hx
  obtain ⟨s, b, rfl⟩ := mem_iUnion.mp h
  exact mem_iUnion.mpr ⟨s, hv, b, hy⟩

theorem nonmetric (hs : ∀ s E, H.allow s E → E.Countable) :
    ¬MetrizableSpace H.cone := by
  intro hm
  let s : Level := ⟨1, by simp⟩
  let f (b : CccComplexSpace (H.faces s.val)) : H.cone :=
    ⟨H.scaled s b, H.scaled_mem s b⟩
  have hi : Function.Injective f := by
    intro b c h
    refine Subtype.ext (funext fun i ↦ ?_)
    have he : H.scaled s b i = H.scaled s c i := congrFun (congrArg Subtype.val h) i
    cases h₁ : b.val i <;> cases h₂ : c.val i <;> simp [scaled, s, h₁, h₂] at he ⊢
  have hc : Continuous f := (H.continuous_scaled s).subtype_mk _
  exact (complex hs s.val).not_metrizableSpace (hc.isClosedEmbedding hi).isEmbedding.metrizableSpace

end CoverFamilies

theorem UnitFamily.metric {I : Type} {K : Set (I → ℝ)} (h : UnitFamily K)
    (hs : {i | ∃ x ∈ K, x i ≠ 0}.Countable) : MetrizableSpace K := by
  let D := {i | ∃ x ∈ K, x i ≠ 0}
  let f (x : K) (i : D) := x.val i.val
  have : Countable D := hs.to_subtype
  have := isCompact_iff_compactSpace.mp h.compact
  have hi : Function.Injective f := by
    intro x y he
    refine Subtype.ext (funext fun i ↦ ?_)
    by_cases h : i ∈ D
    · exact congrFun he ⟨i, h⟩
    exact (by_contra fun hn ↦ h ⟨x, x.property, hn⟩ : x.val i = 0).trans
      (by_contra fun hn ↦ h ⟨y, y.property, hn⟩ : y.val i = 0).symm
  have hc : Continuous f := continuous_pi fun i ↦
    (continuous_apply i.val).comp continuous_subtypeVal
  exact (hc.isClosedEmbedding hi).isEmbedding.metrizableSpace

/-- The universal Scott assertion has a test entirely in compact Hausdorff spaces. -/
theorem corson_iff :
    (Sobriety ↔ ∀ (I : Type) (K : Set (I → ℝ)), UnitFamily K → ApproxUpper K →
      {i | ∃ x ∈ K, x i ≠ 0}.Countable) ∧
    (Sobriety ↔ ∀ (K : Set (OmegaOne → ℝ)), UnitFamily K → ApproxUpper K →
      TopologicalCcc K → MetrizableSpace K) := by
  have step (h : Sobriety) (I : Type) (K : Set (I → ℝ)) (hk : UnitFamily K)
      (ha : ApproxUpper K) : {i | ∃ x ∈ K, x i ≠ 0}.Countable :=
    by_contra fun hn ↦ hk.failure ha hn h
  refine ⟨⟨step, fun ht ↦ ?_⟩, ⟨fun h K hk ha _ ↦ hk.metric (step h _ K hk ha), fun ht ↦ ?_⟩⟩
  · by_contra hn
    obtain ⟨H, hs⟩ := failure_iff_sparse.mp hn
    exact H.active (ht _ H.cone (H.unitFamily hs) H.approx)
  by_contra hn
  obtain ⟨H, hs⟩ := failure_iff_sparse.mp hn
  exact H.nonmetric hs (ht H.cone (H.unitFamily hs) H.approx (H.ccc hs))

end TopologyByExample.ScottGame
