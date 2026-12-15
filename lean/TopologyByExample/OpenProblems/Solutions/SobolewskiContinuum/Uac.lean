/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.Local
public import TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum.General
public import TopologyByExample.Theorems.SineCurveArcs
public import TopologyByExample.Theorems.ArcSubspaceTools
public import TopologyByExample.Theorems.ArcConnectedExamples

/-!
# A weakly chainable uniquely arcwise connected continuum: unique arcs

For the concrete model, inside `ℝ⁴`, of the continuum of M. Sobolewski
(*A weakly chainable uniquely arcwise connected continuum without the fixed point property*,
Fund. Math. 228 (2015), 81–86; read in full), we prove that the space `SobX` is a
metric continuum which is arc-connected and uniquely arcwise connected.

Each finite stage is built from arcs and pages by gluing one piece at a time at a single point;
each piece is arc-unique because some coordinate is injective on it, and the gluing lemma applies
because at every step a path can pass from one side to the other only through the gluing point
(near the limit segments this is the sine lemma). Every path lies in a finite stage, so two arcs
with the same ends lie in a common stage and coincide. The mechanism (a union of pages
accumulating on two pages, attached to a 5-od) is Sobolewski's. The paper states that its
continuum is uniquely arcwise connected without proof; the model here differs from it (bridges
in place of identifications), and the proof here is the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Real
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

namespace Uac

/-- A set is *good* if it is arc-unique and arc-connected. -/
def Good (S : Set E4) : Prop := ArcUnique S ∧ InjectivelyPathConnectedSpace S

/-! ### The local conditions of the gluing lemma -/

theorem stay_of_closed {A B U : Set E4} {e : E4} (hAB : A ∩ B = {e}) (hB : IsClosed B)
    (hU : U ⊆ A ∪ B) (γ : C(I, E4)) (hγ : range γ ⊆ U) (t : I) (ht : γ t ∈ A \ {e}) :
    ∀ᶠ t' in 𝓝 t, γ t' ∈ A := by
  have hnB : γ t ∉ B := fun h ↦ ht.2 (by
    have : γ t ∈ A ∩ B := ⟨ht.1, h⟩
    rwa [hAB] at this)
  filter_upwards [γ.continuous.continuousAt.preimage_mem_nhds
    (hB.isOpen_compl.mem_nhds hnB)] with t' ht'
  rcases hU (hγ (mem_range_self t')) with h | h
  · exact h
  · exact (ht' h).elim

theorem stay_line {T' : Set E4} {w : ℝ} {e : E4} (hTE : T' ∩ line w = {e})
    (hX : T' ∪ line w ⊆ Xset) (γ : C(I, E4))
    (hγ : range γ ⊆ T' ∪ line w) (t : I) (ht : γ t ∈ T' \ {e}) :
    ∀ᶠ t' in 𝓝 t, γ t' ∈ T' := by
  have hγX : range γ ⊆ Xset := hγ.trans hX
  have hmem : ∀ t', γ t' ∈ T' ∪ line w := fun t' ↦ hγ (mem_range_self t')
  by_cases h0 : γ t ∈ segI
  · obtain ⟨h0, hb, -⟩ := of_mem_segI h0
    filter_upwards [eventually_fst_eq_zero γ hγX h0 (by linarith [hb.1])] with t' ht'
    rcases hmem t' with h | h
    · exact h
    · have := fst_mem_Ioo_of_mem_line h; rw [ht'] at this; exact (lt_irrefl _ this.1).elim
  by_cases h2 : γ t ∈ segI'
  · obtain ⟨h2, hb, -⟩ := of_mem_segI' h2
    filter_upwards [eventually_fst_eq_two γ hγX h2 (by linarith [hb.1])] with t' ht'
    rcases hmem t' with h | h
    · exact h
    · have := fst_mem_Ioo_of_mem_line h; rw [ht'] at this; exact (lt_irrefl _ this.2).elim
  have hnl : γ t ∉ line w := fun h ↦ ht.2 (by
    have : γ t ∈ T' ∩ line w := ⟨ht.1, h⟩
    rwa [hTE] at this)
  have hnc : γ t ∉ closure (line w) := by
    intro h
    rcases closure_line_subset w h with (h | h) | h
    · exact hnl h
    · exact h0 h
    · exact h2 h
  filter_upwards [γ.continuous.continuousAt.preimage_mem_nhds
    (isClosed_closure.isOpen_compl.mem_nhds hnc)] with t' ht'
  rcases hmem t' with h | h
  · exact h
  · exact (ht' (subset_closure h)).elim

theorem Good.union {T' E : Set E4} {e : E4} (h1 : Good T') (h2 : Good E) (hTE : T' ∩ E = {e})
    (hE : ∀ γ : C(I, E4), range γ ⊆ T' ∪ E → ∀ t, γ t ∈ E \ {e} → ∀ᶠ t' in 𝓝 t, γ t' ∈ E)
    (hT : ∀ γ : C(I, E4), range γ ⊆ T' ∪ E → ∀ t, γ t ∈ T' \ {e} → ∀ᶠ t' in 𝓝 t, γ t' ∈ T') :
    Good (T' ∪ E) :=
  ⟨arcUnique_union hTE hE hT h1.1 h2.1,
    injectivelyPathConnectedSpace_union h1.2 h2.2 (by rw [hTE]; exact singleton_nonempty e)⟩

theorem Good.union_closed {T' E : Set E4} {e : E4} (h1 : Good T') (h2 : Good E)
    (hTE : T' ∩ E = {e}) (hT' : IsClosed T') (hE : IsClosed E) : Good (T' ∪ E) :=
  h1.union h2 hTE
    (fun γ hγ t ht ↦ stay_of_closed (by rw [inter_comm, hTE]) hT'
      (by rw [union_comm]) γ hγ t ht)
    (fun γ hγ t ht ↦ stay_of_closed hTE hE subset_rfl γ hγ t ht)

/-! ### The pieces -/

theorem injectivelyPathConnectedSpace_image_Icc {f : ℝ → E4} (hf : Continuous f) {a b : ℝ}
    (hi : InjOn f (Icc a b)) : InjectivelyPathConnectedSpace (f '' Icc a b) :=
  injectivelyPathConnectedSpace_image_of_continuousOn hf.continuousOn hi
    (injectivelyPathConnectedSpace_of_convex (convex_Icc a b))

theorem injectivelyPathConnectedSpace_two_segments (x y z : E4) :
    InjectivelyPathConnectedSpace (segment ℝ x y ∪ segment ℝ y z : Set E4) :=
  injectivelyPathConnectedSpace_union (injectivelyPathConnectedSpace_of_convex (convex_segment x y))
    (injectivelyPathConnectedSpace_of_convex (convex_segment y z))
    ⟨y, right_mem_segment ℝ x y, left_mem_segment ℝ y z⟩

theorem good_line (w : ℝ) : Good (line w) := by
  refine ⟨arcUnique_of_injOn continuous_fst (injOn_fst_line w), ?_⟩
  have h : line w = (fun s ↦ pt s w) '' univ := (image_univ).symm
  rw [h]
  exact injectivelyPathConnectedSpace_image_of_continuousOn
    (continuous_pt.comp (continuous_id.prodMk continuous_const)).continuousOn
    (fun s _ s' _ e ↦ (pt_inj e).1) (injectivelyPathConnectedSpace_of_convex convex_univ)

theorem good_segI : Good segI :=
  ⟨arcUnique_of_injOn (by fun_prop) injOn_b_segI,
    injectivelyPathConnectedSpace_image_Icc (by fun_prop) fun _ _ _ _ e ↦ congrArg
        (fun q : E4 ↦ q.2.1) e⟩

theorem good_segI' : Good segI' :=
  ⟨arcUnique_of_injOn (by fun_prop) injOn_b_segI',
    injectivelyPathConnectedSpace_image_Icc (by fun_prop) fun _ _ _ _ e ↦ congrArg
        (fun q : E4 ↦ q.2.1) e⟩

theorem injOn_bridgePt (k : ℕ) : InjOn (bridgePt k) (Icc 0 π) := by
  intro θ hθ θ' hθ' h
  have h' := congrArg (fun q : E4 ↦ q.2.2.1) h
  simp only [bridgePt] at h'
  have hp := psi_alpha_pos (sk k)
  have hd := half_diff_pos k
  have hc : Real.cos θ = Real.cos θ' := by
    have := mul_left_cancel₀ hp.ne' h'
    have := add_left_cancel this
    exact mul_left_cancel₀ hd.ne' this
  exact Real.injOn_cos hθ hθ' hc

theorem good_bridge (k : ℕ) : Good (bridge k) :=
  ⟨arcUnique_of_injOn (by fun_prop) (injOn_c_bridge k),
    injectivelyPathConnectedSpace_image_Icc (continuous_bridgePt k) (injOn_bridgePt k)⟩

theorem good_arm (m : ℝ) :
    Good (segment ℝ ((1 : ℝ), (-1 : ℝ), m, (0 : ℝ)) (1, -2, m, 0) ∪
      segment ℝ (1, -2, m, 0) ptO) := by
  refine ⟨?_, injectivelyPathConnectedSpace_two_segments _ _ _⟩
  rw [arm_eq]
  exact arcUnique_of_injOn (by fun_prop) (injOn_b_arm m)

theorem good_armD : Good armD := by
  refine ⟨?_, injectivelyPathConnectedSpace_two_segments _ _ _⟩
  rw [armD_eq]
  exact arcUnique_of_injOn (by fun_prop) injOn_armD

theorem good_armB : Good armB := by
  refine ⟨?_, injectivelyPathConnectedSpace_two_segments _ _ _⟩
  rw [armB_eq]
  exact arcUnique_of_injOn (by fun_prop) injOn_armB

theorem isClosed_armA : IsClosed armA := by rw [armA_eq]; exact (isCompact_arm 1).isClosed
theorem isClosed_armC : IsClosed armC := by rw [armC_eq]; exact (isCompact_arm (-1)).isClosed
theorem isClosed_armQ : IsClosed armQ := by rw [armQ_eq]; exact (isCompact_arm 2).isClosed
theorem isClosed_armD : IsClosed armD :=
  ((isCompact_segment4 _ _).union (isCompact_segment4 _ _)).isClosed
theorem isClosed_armB : IsClosed armB :=
  ((isCompact_segment4 _ _).union (isCompact_segment4 _ _)).isClosed

/-- Gluing a page of index `w ∈ W` to a closed good set containing both limit segments. -/
theorem Good.union_line {T' : Set E4} {w : ℝ} {e : E4} (h1 : Good T') (hTE : T' ∩ line w = {e})
    (hT' : IsClosed T') (hX : T' ∪ line w ⊆ Xset) : Good (T' ∪ line w) :=
  h1.union (good_line w) hTE
    (fun γ hγ t ht ↦ stay_of_closed (by rw [inter_comm, hTE]) hT'
      (by rw [union_comm]) γ hγ t ht)
    (fun γ hγ t ht ↦ stay_line hTE hX γ hγ t ht)

/-! ### The stages -/

theorem good_fiveOd : Good fiveOd := by
  have h2 := (good_arm 1).union_closed (good_arm (-1)) armA_inter_armC isClosed_armA isClosed_armC
  have h3 := h2.union_closed (good_arm 2) armAC_inter_armQ (isClosed_armA.union isClosed_armC)
    isClosed_armQ
  have h4 := h3.union_closed good_armD armACQ_inter_armD
    ((isClosed_armA.union isClosed_armC).union isClosed_armQ) isClosed_armD
  have h5 := h4.union_closed good_armB armACQD_inter_armB
    (((isClosed_armA.union isClosed_armC).union isClosed_armQ).union isClosed_armD) isClosed_armB
  rwa [fiveOd_eq_arms]

theorem good_stage_zero : Good (stage 0) := by
  have c0 : IsClosed fiveOd := isCompact_fiveOd.isClosed
  have g1 := good_fiveOd.union_closed good_segI fiveOd_inter_segI c0 isCompact_segI.isClosed
  have g2 := g1.union_closed good_segI' fiveOd_segI_inter_segI'
    (c0.union isCompact_segI.isClosed) isCompact_segI'.isClosed
  have c2 : IsClosed (fiveOd ∪ segI ∪ segI') :=
    (c0.union isCompact_segI.isClosed).union isCompact_segI'.isClosed
  have hI : ∀ T : Set E4, fiveOd ∪ segI ∪ segI' ⊆ T → segI ∪ segI' ⊆ T := fun T hT ↦
    union_subset (fun _ h ↦ hT (Or.inl (Or.inr h))) (fun _ h ↦ hT (Or.inr h))
  have hX : ∀ T : Set E4, T ⊆ stage 0 → T ⊆ Xset := fun T hT ↦ hT.trans (stage_subset_Xset 0)
  have hS : ∀ q, q ∈ fiveOd ∪ segI ∪ segI' ∪ line 1 ∪ line (-1) ∪ line 2 → q ∈ stage 0 :=
    fun q hq ↦ stage_zero ▸ hq
  have hline : ∀ (v w : ℝ), v ≠ w → line v ⊆ ⋃ u ∈ ({u | u ≠ w} : Set ℝ), line u :=
    fun v w h _ hq ↦ mem_iUnion₂.2 ⟨v, h, hq⟩
  have e1 : (fiveOd ∪ segI ∪ segI') ∩ line 1 = {pt 0 1} :=
    inter_line_of_fiveOd (Or.inl rfl) subset_union_left
      (subset_union_left.trans subset_union_left)
  have g3 := g2.union_line e1 c2 (hX _ fun q hq ↦ hS q (by
      rcases hq with h | h
      · exact Or.inl (Or.inl (Or.inl h))
      · exact Or.inl (Or.inl (Or.inr h))))
  have e2 : (fiveOd ∪ segI ∪ segI' ∪ line 1) ∩ line (-1) = {pt 0 (-1)} :=
    inter_line_of_fiveOd (Or.inr (Or.inl rfl))
      (union_subset_union subset_rfl (hline 1 (-1) (by norm_num)))
      (subset_union_left.trans (subset_union_left.trans subset_union_left))
  have g4 := g3.union_line e2 (isClosed_union_line c2 (hI _ subset_rfl) 1)
    (hX _ fun q hq ↦ hS q (by
      rcases hq with h | h
      · exact Or.inl (Or.inl h)
      · exact Or.inl (Or.inr h)))
  have e3 : (fiveOd ∪ segI ∪ segI' ∪ line 1 ∪ line (-1)) ∩ line 2 = {pt 0 2} := by
    refine inter_line_of_fiveOd (Or.inr (Or.inr rfl)) ?_
      (subset_union_left.trans (subset_union_left.trans
        (subset_union_left.trans subset_union_left)))
    rintro q ((h | h) | h)
    · exact Or.inl h
    · exact Or.inr (hline 1 2 (by norm_num) h)
    · exact Or.inr (hline (-1) 2 (by norm_num) h)
  have g5 := g4.union_line e3
    (isClosed_union_line (isClosed_union_line c2 (hI _ subset_rfl) 1)
      (hI _ subset_union_left) (-1))
    (hX _ fun q hq ↦ hS q hq)
  rwa [stage_zero]

theorem good_stage (n : ℕ) : Good (stage n) := by
  induction n with
  | zero => exact good_stage_zero
  | succ n ih =>
    have g := ih.union_closed (good_bridge n) (stage_inter_bridge n) (isClosed_stage n)
      (isCompact_bridge n).isClosed
    have g' := g.union_line (stage_bridge_inter_line n)
      ((isClosed_stage n).union (isCompact_bridge n).isClosed)
      (by rw [← stage_succ]; exact stage_subset_Xset (n + 1))
    rwa [stage_succ]

theorem arcUnique_Xset : ArcUnique Xset :=
  arcUnique_of_stages stage_mono (fun n ↦ (good_stage n).1) exists_stage

end Uac

open Uac

/-- The model of Sobolewski's continuum is arc-connected. -/
theorem injectivelyPathConnectedSpace_SobX : InjectivelyPathConnectedSpace SobX := by
  have h := injectivelyPathConnectedSpace_iUnion_of_monotone stage_mono (fun n ↦ (good_stage n).2)
  unfold SobX
  rw [Xset_eq_iUnion_stage]
  exact h

/-- The model of Sobolewski's continuum is a metric continuum. -/
theorem isMetricContinuum_SobX : IsMetricContinuum SobX := by
  have hO : ptO ∈ Xset := fiveOd_subset_Xset (by
    rw [fiveOd_eq_arms, armA_eq]; exact Or.inl (Or.inl (Or.inl (Or.inl (armP_ptO 1)))))
  have hD : ((0 : ℝ), (-1 : ℝ), (0 : ℝ), (0 : ℝ)) ∈ Xset :=
    segI_subset_Xset ⟨-1, ⟨le_rfl, by norm_num⟩, rfl⟩
  have : Nonempty SobX := ⟨⟨ptO, hO⟩⟩
  have := injectivelyPathConnectedSpace_SobX
  have := PathPreconnectedSpace.pathConnectedSpace (X := SobX)
  refine ⟨⟨?_, isCompact_iff_compactSpace.1 isCompact_Xset, inferInstance, inferInstance⟩,
    inferInstance⟩
  refine nontrivial_of_ne ⟨ptO, hO⟩ ⟨_, hD⟩ fun h ↦ ?_
  have := congrArg (fun q : SobX ↦ (q : E4).1) h
  norm_num [ptO] at this

/-- The model of Sobolewski's continuum is uniquely arcwise connected. -/
theorem isUniquelyArcwiseConnected_SobX :
    HoustonAndNadlerContinua.IsUniquelyArcwiseConnected SobX :=
  isUniquelyArcwiseConnected_of isMetricContinuum_SobX injectivelyPathConnectedSpace_SobX
    (arcUnique_univ_subtype arcUnique_Xset)

end TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum
