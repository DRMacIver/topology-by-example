/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Analysis.CStarAlgebra.Classes
public import TopologyByExample.Theorems.Consolidated.GeneralLayer027
public import TopologyByExample.Theorems.TinyBundle032
public import TopologyByExample.OpenProblems.Resolved.Helpers.JonesTContinuous
public import TopologyByExample.OpenProblems.Resolved.HoustonAndNadlerContinua

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.HoustonAndNadlerContinuaPart02`

Consolidated from 8 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SobolewskiContinuum/Uac.lean
section _Consolidated_001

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

/-- The model of Sobolewski's continuum is injectively path connected. -/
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

end
end _Consolidated_001

-- Source: TbeOp4204/CaseA.lean
section _Consolidated_002

/-!
# A disc with a spiral: closed sets containing the centre

If the nonempty closed set `F` contains the centre of the disc, rotate the disc by the speed and
advance the spiral by the speed. The resulting map is a continuous bijection of `X` (rotations are
injective and onto each circle; advancing is strictly increasing and onto `[0, ∞)` because
`G 0 = s 0 = 0`), so it is monotone, and its fixed points are exactly the points of speed `0`,
together with the centre, which lies in `F`.

We also record the criterion for monotonicity used in both cases: a continuous surjection
`X → X` whose fibres are subsingletons or circles of the disc is monotone.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

/-- A continuous surjection whose fibres are subsingletons or circles of the disc is monotone. -/
theorem isMonotoneMap_of {f : X → X} (hc : Continuous f) (hs : Function.Surjective f)
    (hfib : ∀ y, (f ⁻¹' {y}).Subsingleton ∨ ∃ r ∈ Icc (0 : ℝ) 1, f ⁻¹' {y} = circleSet r) :
    IsMonotoneMap f := by
  refine ⟨hc, hs, fun y ↦ ?_⟩
  rcases hfib y with h | ⟨r, hr, h⟩
  · obtain ⟨x, hx⟩ := hs y
    exact ⟨⟨x, hx⟩, h.isPreconnected⟩
  · rw [h]; exact isConnected_circleSet hr

section general

variable {F : Set X} {Δ : X → E}

theorem fX_gX (hΔ : DiscData F Δ) {t : ℝ} (ht : 0 ≤ t) : fX hΔ (gX t) = gX (G F t) :=
  Subtype.ext (by rw [fX_val, fE_gX hΔ ht, gX_val (G_nonneg ht)])

theorem fX_disc_val (hΔ : DiscData F Δ) {p : X} (hp : (p : E).2 = 0) : (fX hΔ p : E) = Δ p := by
  rw [fX_val, fE_disc hp]

/-- A spiral point `γ t`, `t > 0`, is fixed iff its speed vanishes. -/
theorem fX_gX_eq_iff (hΔ : DiscData F Δ) {t : ℝ} (ht : 0 < t) :
    fX hΔ (gX t) = gX t ↔ spd F (gX t) = 0 := by
  rw [fX_gX hΔ ht.le]
  constructor
  · intro h
    have := gX_injOn (mem_Ici.2 (G_nonneg ht.le)) (mem_Ici.2 ht.le) h
    unfold G at this; linarith
  · intro h; congr 1; unfold G; rw [h, add_zero]

/-- The image of a spiral point `γ t`, `t > 0`, is not in the disc. -/
theorem fX_gX_snd_pos (hΔ : DiscData F Δ) {t : ℝ} (ht : 0 < t) : 0 < (fX hΔ (gX t) : E).2 := by
  rw [fX_gX hΔ ht.le]; exact gX_snd_pos (lt_of_lt_of_le ht (le_G t))

end general

section caseA

variable (F : Set X)

/-- The rotation of the disc by the speed. -/
def DeltaA (p : X) : E := ((p : E).1 * cis (spd F p), 0)

variable {F}

theorem discDataA (hc : c0 ∈ F) (hF : IsClosed F) (hne : F.Nonempty) : DiscData F (DeltaA F) where
  cont := by
    unfold DeltaA
    exact ((continuous_fst.comp continuous_subtypeVal).mul
      (continuous_cis.comp (continuous_spd F))).prodMk continuous_const
  centre := by
    rw [(spd_eq_zero_iff hF hne c0).2 hc]
    simp only [DeltaA, c0, Prod.fst_zero, zero_mul, gam_zero, Prod.mk_eq_zero, and_self]
  boundary _ _ _ := rfl
  mem p _ := Or.inl ⟨by
    change ‖(p : E).1 * cis (spd F p)‖ ≤ 1
    rw [norm_mul, norm_cis, mul_one]; exact norm_le_one p, rfl⟩

variable (hc : c0 ∈ F) (hF : IsClosed F) (hne : F.Nonempty)
include hc hF hne

theorem fixed_caseA : {p : X | fX (discDataA hc hF hne) p = p} = F := by
  ext p
  simp only [mem_ofPred_eq]
  rcases cases_point p with hp | ⟨t, ht, rfl⟩
  · have key : fX (discDataA hc hF hne) p = p ↔ (p : E).1 * cis (spd F p) = (p : E).1 := by
      constructor
      · intro h
        have := congrArg (fun q : X ↦ (q : E).1) h
        simpa only [fX_disc_val _ hp, DeltaA] using this
      · intro h
        refine Subtype.ext (Prod.ext ?_ ?_)
        · rw [fX_disc_val _ hp]; exact h
        · rw [fX_disc_val _ hp, hp]; rfl
    rw [key]
    constructor
    · intro h
      by_cases hz : (p : E).1 = 0
      · have : p = c0 := Subtype.ext (Prod.ext hz hp)
        rw [this]; exact hc
      · have h1 : cis (spd F p) = 1 := by
          have := mul_left_cancel₀ hz (h.trans (mul_one _).symm)
          exact this
        refine (spd_eq_zero_iff hF hne p).1 (eq_zero_of_cis_eq_one (spd_nonneg F p) ?_ h1)
        have := spd_le_half hne p; have := Real.two_le_pi; linarith
    · intro h
      rw [(spd_eq_zero_iff hF hne p).2 h, cis_zero, mul_one]
  · rw [fX_gX_eq_iff _ ht, spd_eq_zero_iff hF hne]

theorem injective_caseA : Function.Injective (fX (discDataA hc hF hne)) := by
  intro p q h
  have hv : (fX (discDataA hc hF hne) p : E) = fX (discDataA hc hF hne) q := congrArg _ h
  rcases cases_point p with hp | ⟨t, ht, rfl⟩ <;> rcases cases_point q with hq | ⟨u, hu, rfl⟩
  · rw [fX_disc_val _ hp, fX_disc_val _ hq] at hv
    exact rot_inj hp hq (congrArg Prod.fst hv)
  · have h1 := fX_gX_snd_pos (discDataA hc hF hne) hu
    rw [← hv, fX_disc_val _ hp] at h1
    exact absurd h1 (lt_irrefl 0)
  · have h1 := fX_gX_snd_pos (discDataA hc hF hne) ht
    rw [hv, fX_disc_val _ hq] at h1
    exact absurd h1 (lt_irrefl 0)
  · rw [fX_gX _ ht.le, fX_gX _ hu.le] at h
    have := gX_injOn (mem_Ici.2 (G_nonneg ht.le)) (mem_Ici.2 (G_nonneg hu.le)) h
    rw [G_injOn (mem_Ici.2 ht.le) (mem_Ici.2 hu.le) this]

theorem surjective_caseA : Function.Surjective (fX (discDataA hc hF hne)) := by
  intro y
  rcases cases_point y with hy | ⟨τ, hτ, rfl⟩
  · obtain ⟨p, hp, -, hpy⟩ := rot_surj hne ⟨norm_nonneg _, norm_le_one y⟩ (y : E).1 rfl
    refine ⟨p, Subtype.ext (Prod.ext ?_ ?_)⟩
    · rw [fX_disc_val _ hp]; exact hpy
    · rw [fX_disc_val _ hp, hy]; rfl
  · have h0 : G F 0 ≤ τ := by
      rw [G_zero, (spd_eq_zero_iff hF hne c0).2 hc]; exact hτ.le
    obtain ⟨t, ht, -, hGt⟩ := exists_G_eq h0
    exact ⟨gX t, by rw [fX_gX _ ht, hGt]⟩

theorem isMonotoneMap_caseA : IsMonotoneMap (fX (discDataA hc hF hne)) :=
  isMonotoneMap_of (continuous_fX _) (surjective_caseA hc hF hne)
    (fun _ ↦ Or.inl (fun _ ha _ hb ↦ injective_caseA hc hF hne (ha.trans hb.symm)))

end caseA

end TopologyByExample.OpenProblems.Solutions.TbeOp4204

end
end _Consolidated_002

-- Source: TbeOp2021.lean
section _Consolidated_003

/-!
# Continuity of `T` and a block with interior force indecomposability

Problem TBE-OP-2021 (Houston Problem 163, Bellamy) asks: if Jones's set function `T` is
continuous on a compact Hausdorff continuum `S` and `T({p})` has nonempty interior for some
`p ∈ S`, must `S` be indecomposable? The answer is yes: for metric continua this is Theorem 3.12
(see also Corollary 3.13) of J. Camargo and C. Uzcátegui, *Continuity of the Jones' set function
T*, Proc. Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083), which was read in full. The
paper works with metric continua throughout. The argument formalized here never uses
metrizability and so applies to compact Hausdorff continua as the problem asks; this extension is
our own observation, not stated in a source we read and not checked by a human.

The proof is in `TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition`. The
paper's partition theorem (its Theorem 3.4) and Theorem 3.12 are followed there, rewritten with
open sets instead of sequences. The paper cites idempotence of `T` to S. Macías, *Topics on
Continua* (2005), Theorem 3.2.8, the existence of a minimal block to S. Macías, Colloq. Math. 109
(2007) 163–170, Theorem 3.7, and the case `T({p}) = S` of Theorem 3.12 to the same book,
Theorem 3.1.34; it also uses the connectedness of `T({x})`. Those two sources were not
obtained; these facts are proved here by our own arguments. Not claimed as new.

## Main results

* `proved`: the problem's statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.JonesTContinuous

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2021

/-- If Jones's set function `T` is continuous on a continuum and some `T({p})` has nonempty
interior, the continuum is indecomposable. -/
theorem proved :
    HoustonAndNadlerContinua.BellamyContinuousJonesTNonemptyInteriorIndecomposable := by
  intro S _ hS hT ⟨p, hp⟩
  refine ⟨hS, fun hdec => ?_⟩
  obtain ⟨_, _, _, _⟩ := hS
  exact hp.ne_empty (JonesTCont.interior_jonesT_singleton_eq_empty hT hdec.2 p)

end TopologyByExample.OpenProblems.Solutions.TbeOp2021

end
end _Consolidated_003

-- Source: TbeOp0912.lean
section _Consolidated_004

/-!
# TBE-OP-0912: a weakly chainable uniquely arcwise connected continuum without the FPP

D. P. Bellamy asked (*Continua with the Houston Problem Book*, 1995, Ch. 3, p. 34) whether every
weakly chainable uniquely arcwise connected metric continuum has the fixed point property. M.
Sobolewski, *A weakly chainable uniquely arcwise connected continuum without the fixed point
property*, Fund. Math. 228 (2015), 81–86 (read in full), answers this negatively by constructing
a counterexample; the Lean statement below is the negation of the question in this generality.

The witness `SobX` here is a variant of Sobolewski's continuum constructed by the agents, a
concrete subset of `ℝ⁴`: a countable family of double `sin (1/x)`-curves (pages) sharing their
two limit segments, an "accordion" of pages accumulating on the two pages `±1`, consecutive
accordion pages joined by small arcs (bridges), and a 5-od. Sobolewski identifies pairs of points
of consecutive pages instead of joining them by arcs, so `SobX` is not his quotient space and is
not claimed to be homeomorphic to it; it is a counterexample to the same question by the same
mechanism.

What follows the paper: the chainable "booklet" `ZSpace` (here realised in `ℝ⁴`, with exactly the
paper's identifications), the idea of mapping it onto the continuum, and the fixed-point-free map
(pages shifted along the accordion, limit segments exchanged, the centre of the 5-od sent to its end
`Q`). What is the agents' own: the model in `ℝ⁴` with bridges and all formulas; the proof of unique
arcwise connectedness (the paper states it without proof; here by gluing arcs along a sequence of
finite stages, with a `sin (1/x)` lemma); the proof that the booklet is chainable (the paper states
it without proof; here by explicit `ε`-maps); the concrete map of the booklet onto `SobX`. Not
claimed as new; not checked by a human.

* `isUniquelyArcwiseConnected_SobX`: `SobX` is a uniquely arcwise connected metric continuum;
* `isChainableContinuum_ZSpace`, `exists_continuous_surjective_ZSpace_SobX`: it is a continuous
  image of the chainable continuum `ZSpace`;
* `exists_fixedPointFree_SobX`: it has a fixed-point-free continuous self-map.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0912

open TopologyByExample.OpenProblems.HoustonAndNadlerContinua
open TopologyByExample.OpenProblems.Solutions.SobolewskiContinuum

/-- The continuum `SobX` is weakly chainable. -/
theorem isWeaklyChainableContinuum_SobX : IsWeaklyChainableContinuum SobX := by
  obtain ⟨f, hf, hs⟩ := exists_continuous_surjective_ZSpace_SobX
  exact ⟨isMetricContinuum_SobX, ZSpace, inferInstance, f, isChainableContinuum_ZSpace, hf, hs⟩

/-- Bellamy's question has a negative answer: some weakly chainable uniquely arcwise connected
metric continuum lacks the fixed point property (Sobolewski 2015; the witness here is a variant
of his example). -/
theorem disproved : ¬ BellamyWeaklyChainableUniquelyArcwiseConnectedFpp := by
  intro h
  obtain ⟨g, hg, hfix⟩ := exists_fixedPointFree_SobX
  obtain ⟨x, hx⟩ :=
    h SobX isWeaklyChainableContinuum_SobX isUniquelyArcwiseConnected_SobX g hg
  exact hfix x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0912

end
end _Consolidated_004

-- Source: TbeOp4204/CaseB.lean
section _Consolidated_005

/-!
# A disc with a spiral: closed sets missing the centre

Let the nonempty closed set `F` miss the centre `0` of the disc. Put `a = s 0 > 0` and
`ε = min (dist(0, F) / 2) (1/4)`, so that disc points with `‖z‖ < 2ε` are not in `F`. Following
the cited paper, the disc formula is
* `z ↦ γ (a (1 - ‖z‖/ε))` on the small disc `‖z‖ ≤ ε`, which is sent onto the initial piece
  `γ [0, a]` of the spiral, each circle `‖z‖ = r` to one point and the circle `‖z‖ = ε` to the
  centre;
* `z ↦ λ(‖z‖) z e^{is}` on `‖z‖ ≥ ε`, where `λ r = min (max (r/ε - 1) 0) 1`: the annulus
  `ε ≤ ‖z‖ ≤ 2ε` is stretched radially over the disc `‖z‖ ≤ 2ε` and the rest is rotated.
We write it as the single continuous formula `γ (a κ(‖z‖)) + (λ(‖z‖) z e^{is}, 0)` with
`κ r = max (1 - r/ε) 0`.

The resulting map is a continuous surjection whose fibres are points, except that the circle
`‖z‖ = ε (1 - τ/a)` is the fibre over `γ τ` for `0 ≤ τ < a`; its fixed points are exactly `F`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

section caseB

variable (F : Set X)

/-- The radius `ε = min (dist(0, F) / 2) (1/4)` of the small disc. -/
def eps : ℝ := min (infDist c0 F / 2) (1 / 4)

/-- The stretching factor `λ r = min (max (r/ε - 1) 0) 1`. -/
def lam (r : ℝ) : ℝ := min (max (r / eps F - 1) 0) 1

/-- The profile `κ r = max (1 - r/ε) 0` of the small disc. -/
def kap (r : ℝ) : ℝ := max (1 - r / eps F) 0

/-- The disc formula `γ (a κ(‖z‖)) + (λ(‖z‖) z e^{is}, 0)`. -/
def DeltaB (p : X) : E :=
  gam (spd F c0 * kap F ‖(p : E).1‖) +
    (((lam F ‖(p : E).1‖ : ℝ) : ℂ) * (p : E).1 * cis (spd F p), 0)

variable {F}

variable (hc : c0 ∉ F) (hF : IsClosed F) (hne : F.Nonempty)

section lemmas

include hc hF hne

theorem eps_pos : 0 < eps F := by
  have := (hF.notMem_iff_infDist_pos hne).1 hc
  unfold eps; exact lt_min (by linarith) (by norm_num)

theorem a_pos : 0 < spd F c0 := spd_pos hF hne hc

omit hc hF hne in
theorem eps_le : eps F ≤ 1 / 4 := min_le_right _ _

omit hc hF hne in
theorem two_eps_le : 2 * eps F ≤ infDist c0 F := by
  have := min_le_left (infDist c0 F / 2) (1 / 4); unfold eps; linarith

omit hc hF hne in
theorem notMem_of_norm_lt {p : X} (hp : (p : E).2 = 0) (hr : ‖(p : E).1‖ < 2 * eps F) :
    p ∉ F := by
  intro hpF
  have h1 := infDist_le_dist_of_mem hpF (x := c0)
  rw [dist_of_snd (by simp [c0]) hp] at h1
  have : ‖(c0 : E).1 - (p : E).1‖ = ‖(p : E).1‖ := by simp only [c0, Prod.fst_zero, zero_sub,
      norm_neg]
  linarith [two_eps_le (F := F)]

theorem kap_eq_zero {r : ℝ} (hr : eps F ≤ r) : kap F r = 0 := by
  have := eps_pos hc hF hne
  unfold kap; refine max_eq_right ?_
  rw [sub_nonpos, le_div_iff₀ this]; linarith

theorem kap_of_le {r : ℝ} (hr : r ≤ eps F) : kap F r = 1 - r / eps F := by
  have := eps_pos hc hF hne
  unfold kap; refine max_eq_left ?_
  rw [sub_nonneg, div_le_one this]; exact hr

theorem lam_eq_zero {r : ℝ} (hr : r ≤ eps F) : lam F r = 0 := by
  have := eps_pos hc hF hne
  have h : r / eps F - 1 ≤ 0 := by rw [sub_nonpos, div_le_one this]; exact hr
  unfold lam; rw [max_eq_right h]; simp only [zero_le_one, inf_of_le_left]

theorem lam_eq_one {r : ℝ} (hr : 2 * eps F ≤ r) : lam F r = 1 := by
  have := eps_pos hc hF hne
  have h : 1 ≤ r / eps F - 1 := by rw [le_sub_iff_add_le, le_div_iff₀ this]; linarith
  unfold lam; rw [max_eq_left (by linarith)]; exact min_eq_right h

theorem lam_pos {r : ℝ} (hr : eps F < r) : 0 < lam F r := by
  have := eps_pos hc hF hne
  have h : 0 < r / eps F - 1 := by rw [sub_pos, one_lt_div this]; exact hr
  unfold lam; rw [max_eq_left h.le]; exact lt_min h one_pos

theorem lam_lt_one {r : ℝ} (hr : r < 2 * eps F) : lam F r < 1 := by
  have := eps_pos hc hF hne
  have h : r / eps F - 1 < 1 := by rw [sub_lt_iff_lt_add, div_lt_iff₀ this]; linarith
  unfold lam
  exact lt_of_le_of_lt (min_le_left _ _) (max_lt h one_pos)

omit hc hF hne in
theorem lam_nonneg (r : ℝ) : 0 ≤ lam F r := le_min (le_max_right _ _) zero_le_one

omit hc hF hne in
theorem lam_le_one (r : ℝ) : lam F r ≤ 1 := min_le_right _ _

theorem lam_mono {r₁ r₂ : ℝ} (h : r₁ ≤ r₂) : lam F r₁ ≤ lam F r₂ := by
  have := eps_pos hc hF hne
  unfold lam
  gcongr

theorem lam_mul_strictMono {r₁ r₂ : ℝ} (h1 : 0 ≤ r₁) (h : r₁ < r₂) (h2 : eps F < r₂) :
    lam F r₁ * r₁ < lam F r₂ * r₂ := by
  have hm := lam_mono hc hF hne h.le
  have hp := lam_pos hc hF hne h2
  calc lam F r₁ * r₁ ≤ lam F r₂ * r₁ := by gcongr
    _ < lam F r₂ * r₂ := by gcongr

omit hc hF hne in
theorem continuous_lam : Continuous (lam F) := by unfold lam; fun_prop

omit hc hF hne in
theorem continuous_kap : Continuous (kap F) := by unfold kap; fun_prop

end lemmas

include hc hF hne in
theorem discDataB : DiscData F (DeltaB F) where
  cont := by
    unfold DeltaB
    have hz : Continuous fun q : X ↦ (q : E).1 := by fun_prop
    have hn : Continuous fun q : X ↦ ‖(q : E).1‖ := by fun_prop
    refine (continuous_gam.comp (continuous_const.mul (continuous_kap.comp hn))).add ?_
    refine Continuous.prodMk ?_ continuous_const
    exact ((Complex.continuous_ofReal.comp (continuous_lam.comp hn)).mul hz).mul
      (continuous_cis.comp (continuous_spd F))
  centre := by
    have h0 : ‖(c0 : E).1‖ = 0 := by simp only [c0, Prod.fst_zero, norm_zero]
    simp only [DeltaB, h0, kap_of_le hc hF hne (eps_pos hc hF hne).le,
      lam_eq_zero hc hF hne (eps_pos hc hF hne).le]
    simp only [c0, zero_div, sub_zero, mul_one, Complex.ofReal_zero, Prod.fst_zero, mul_zero,
        zero_mul, add_eq_left, Prod.mk_eq_zero, and_self]
  boundary p _ h1 := by
    have he := eps_le (F := F)
    simp only [DeltaB, h1, kap_eq_zero hc hF hne (by linarith : eps F ≤ 1),
      lam_eq_one hc hF hne (by linarith : 2 * eps F ≤ 1)]
    simp only [mul_zero, gam_zero, Complex.ofReal_one, one_mul, zero_add]
  mem p hp := by
    rcases le_total ‖(p : E).1‖ (eps F) with h | h
    · simp only [DeltaB, lam_eq_zero hc hF hne h]
      simp only [Complex.ofReal_zero, zero_mul, Prod.mk_zero_zero, add_zero]
      refine gam_mem_XS (mul_nonneg (spd_nonneg F c0) (le_max_right _ _))
    · simp only [DeltaB, kap_eq_zero hc hF hne h, mul_zero, gam_zero, zero_add]
      refine Or.inl ⟨?_, rfl⟩
      change ‖((lam F ‖(p : E).1‖ : ℝ) : ℂ) * (p : E).1 * cis (spd F p)‖ ≤ 1
      rw [norm_mul, norm_mul, norm_cis, mul_one, Complex.norm_real, Real.norm_eq_abs,
        abs_of_nonneg (lam_nonneg _)]
      have := lam_le_one (F := F) ‖(p : E).1‖
      have := norm_le_one p
      nlinarith [norm_nonneg (p : E).1, lam_nonneg (F := F) ‖(p : E).1‖]

include hc hF hne

/-- The map on the small disc. -/
theorem fB_inner {p : X} (hp : (p : E).2 = 0) (hr : ‖(p : E).1‖ ≤ eps F) :
    fX (discDataB hc hF hne) p = gX (spd F c0 * (1 - ‖(p : E).1‖ / eps F)) := by
  have hu : 0 ≤ spd F c0 * (1 - ‖(p : E).1‖ / eps F) := by
    rw [← kap_of_le hc hF hne hr]; exact mul_nonneg (spd_nonneg F c0) (le_max_right _ _)
  refine Subtype.ext ?_
  rw [fX_disc_val _ hp, gX_val hu]
  simp only [DeltaB, lam_eq_zero hc hF hne hr, kap_of_le hc hF hne hr]
  simp only [Complex.ofReal_zero, zero_mul, add_eq_left, Prod.mk_eq_zero, and_self]

/-- The map outside the small disc. -/
theorem fB_outer {p : X} (hp : (p : E).2 = 0) (hr : eps F ≤ ‖(p : E).1‖) :
    (fX (discDataB hc hF hne) p : E) =
      (((lam F ‖(p : E).1‖ : ℝ) : ℂ) * (p : E).1 * cis (spd F p), 0) := by
  rw [fX_disc_val _ hp]
  simp only [DeltaB, kap_eq_zero hc hF hne hr, mul_zero, gam_zero, zero_add]

theorem norm_fB_outer {p : X} (hp : (p : E).2 = 0) (hr : eps F ≤ ‖(p : E).1‖) :
    ‖(fX (discDataB hc hF hne) p : E).1‖ = lam F ‖(p : E).1‖ * ‖(p : E).1‖ := by
  rw [fB_outer hc hF hne hp hr, norm_mul, norm_mul, norm_cis, mul_one, Complex.norm_real,
    Real.norm_eq_abs, abs_of_nonneg (lam_nonneg _)]

theorem fB_outer_snd {p : X} (hp : (p : E).2 = 0) (hr : eps F ≤ ‖(p : E).1‖) :
    (fX (discDataB hc hF hne) p : E).2 = 0 := by
  rw [fB_outer hc hF hne hp hr]

/-! ### Fixed points -/

theorem fixed_caseB : {p : X | fX (discDataB hc hF hne) p = p} = F := by
  have he := eps_pos hc hF hne
  have ha := a_pos hc hF hne
  ext p
  simp only [mem_ofPred_eq]
  rcases cases_point p with hp | ⟨t, ht, rfl⟩
  · set r := ‖(p : E).1‖ with hr_def
    by_cases h2 : r < 2 * eps F
    · refine iff_of_false ?_ (notMem_of_norm_lt hp h2)
      intro hfix
      rcases le_or_gt r (eps F) with h1 | h1
      · rw [fB_inner hc hF hne hp h1] at hfix
        have hu : 0 ≤ spd F c0 * (1 - r / eps F) := by
          rw [← kap_of_le hc hF hne h1]; exact mul_nonneg (spd_nonneg F c0) (le_max_right _ _)
        have h0 := eq_c0_of_snd hp hu hfix.symm
        rw [h0, gX_zero] at hfix
        have hr0 : r = 0 := by rw [hr_def, ← hfix]; simp only [c0, Prod.fst_zero, norm_zero]
        rw [hr0, zero_div, sub_zero, mul_one] at h0
        exact ha.ne' h0
      · have hn := congrArg (fun q : X ↦ ‖(q : E).1‖) hfix
        rw [norm_fB_outer hc hF hne hp h1.le] at hn
        have hl := lam_lt_one hc hF hne h2
        have : 0 < r := he.trans h1
        nlinarith
    · push Not at h2
      have hl := lam_eq_one hc hF hne h2
      have hz : (p : E).1 ≠ 0 := by
        intro h; rw [hr_def, h, norm_zero] at h2; linarith
      constructor
      · intro hfix
        have h1 := congrArg (fun q : X ↦ (q : E).1) hfix
        rw [fB_outer hc hF hne hp (by linarith), hl, Complex.ofReal_one, one_mul] at h1
        have h3 : cis (spd F p) = 1 := mul_left_cancel₀ hz (h1.trans (mul_one _).symm)
        refine (spd_eq_zero_iff hF hne p).1 (eq_zero_of_cis_eq_one (spd_nonneg F p) ?_ h3)
        have := spd_le_half hne p; have := Real.two_le_pi; linarith
      · intro hpF
        refine Subtype.ext (Prod.ext ?_ ?_)
        · rw [fB_outer hc hF hne hp (by linarith), hl, (spd_eq_zero_iff hF hne p).2 hpF,
            cis_zero]
          simp only [Complex.ofReal_one, one_mul, mul_one]
        · rw [fB_outer_snd hc hF hne hp (by linarith), hp]
  · rw [fX_gX_eq_iff _ ht, spd_eq_zero_iff hF hne]

/-! ### Surjectivity -/

theorem surjective_caseB : Function.Surjective (fX (discDataB hc hF hne)) := by
  have he := eps_pos hc hF hne
  have he4 := eps_le (F := F)
  have ha := a_pos hc hF hne
  intro y
  rcases cases_point y with hy | ⟨τ, hτ, rfl⟩
  · by_cases hw : (y : E).1 = 0
    · -- the circle `‖z‖ = ε` goes to the centre
      have hr : eps F ∈ Icc (0 : ℝ) 1 := ⟨he.le, by linarith⟩
      refine ⟨circX hr 0, ?_⟩
      rw [fB_inner hc hF hne rfl (norm_circX hr 0).le, norm_circX hr 0, div_self he.ne',
        sub_self, mul_zero, gX_zero]
      exact Subtype.ext (Prod.ext (by simp [c0, hw]) (by simp [c0, hy]))
    · set ρ' := ‖(y : E).1‖
      have hρ0 : 0 < ρ' := norm_pos_iff.2 hw
      have hρ1 : ρ' ≤ 1 := norm_le_one y
      let h : ℝ → ℝ := fun r ↦ lam F r * r
      have hh : Continuous h := continuous_lam.mul continuous_id
      have hh0 : h (eps F) = 0 := by simp only [lam_eq_zero hc hF hne le_rfl, zero_mul, h]
      have hh1 : h 1 = 1 := by simp only [mul_one,
          lam_eq_one hc hF hne (by linarith : 2 * eps F ≤ 1), h]
      obtain ⟨r, ⟨hr0, hr1⟩, hrρ⟩ := intermediate_value_Icc (by linarith : eps F ≤ 1)
        hh.continuousOn (show ρ' ∈ Icc (h (eps F)) (h 1) by rw [hh0, hh1]; exact ⟨hρ0.le, hρ1⟩)
      have hr' : eps F < r := by
        rcases eq_or_lt_of_le hr0 with h' | h'
        · rw [← h', hh0] at hrρ; linarith
        · exact h'
      have hl := lam_pos hc hF hne hr'
      have hw' : ‖(y : E).1 / (lam F r : ℂ)‖ = r := by
        rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hl]
        change ρ' / lam F r = r
        have hrρ' : lam F r * r = ρ' := hrρ
        rw [← hrρ']; field_simp
      obtain ⟨p, hp, hpr, hpw⟩ := rot_surj hne ⟨by linarith, hr1⟩ _ hw'
      refine ⟨p, Subtype.ext (Prod.ext ?_ ?_)⟩
      · rw [fB_outer hc hF hne hp (by rw [hpr]; exact hr0), hpr, mul_assoc, hpw]
        have : (lam F r : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
        field_simp
      · rw [fB_outer_snd hc hF hne hp (by rw [hpr]; exact hr0), hy]
  · rcases le_or_gt (spd F c0) τ with h | h
    · obtain ⟨t, ht, -, hGt⟩ := exists_G_eq (show G F 0 ≤ τ by rw [G_zero]; exact h)
      exact ⟨gX t, by rw [fX_gX _ ht, hGt]⟩
    · set r := eps F * (1 - τ / spd F c0)
      have hr0 : 0 ≤ r := mul_nonneg he.le (by rw [sub_nonneg, div_le_one ha]; exact h.le)
      have hre : r ≤ eps F := by
        have : 0 ≤ τ / spd F c0 := div_nonneg hτ.le ha.le
        nlinarith
      have hr : r ∈ Icc (0 : ℝ) 1 := ⟨hr0, by linarith⟩
      refine ⟨circX hr 0, ?_⟩
      rw [fB_inner hc hF hne rfl (by rw [norm_circX hr 0]; exact hre), norm_circX hr 0]
      congr 1
      simp only [r]; field_simp; ring

/-! ### Fibres -/

/-- Preimages of a spiral point `γ τ`, `τ > 0`. -/
theorem preimage_gX {τ : ℝ} (hτ : 0 < τ) {p : X} (h : fX (discDataB hc hF hne) p = gX τ) :
    ((p : E).2 = 0 ∧ ‖(p : E).1‖ ≤ eps F ∧ spd F c0 * (1 - ‖(p : E).1‖ / eps F) = τ) ∨
      ∃ t > 0, p = gX t ∧ G F t = τ := by
  rcases cases_point p with hp | ⟨t, ht, rfl⟩
  · left
    refine ⟨hp, ?_⟩
    rcases le_or_gt ‖(p : E).1‖ (eps F) with h1 | h1
    · refine ⟨h1, ?_⟩
      rw [fB_inner hc hF hne hp h1] at h
      have hu : 0 ≤ spd F c0 * (1 - ‖(p : E).1‖ / eps F) := by
        rw [← kap_of_le hc hF hne h1]; exact mul_nonneg (spd_nonneg F c0) (le_max_right _ _)
      exact gX_injOn hu (mem_Ici.2 hτ.le) h
    · have h2 := fB_outer_snd hc hF hne hp h1.le
      rw [h] at h2
      exact absurd h2 (gX_snd_pos hτ).ne'
  · right
    refine ⟨t, ht, rfl, ?_⟩
    rw [fX_gX _ ht.le] at h
    exact gX_injOn (mem_Ici.2 (G_nonneg ht.le)) (mem_Ici.2 hτ.le) h

/-- Preimages of a disc point. -/
theorem preimage_disc {y : X} (hy : (y : E).2 = 0) {p : X}
    (h : fX (discDataB hc hF hne) p = y) :
    (p : E).2 = 0 ∧ ((‖(p : E).1‖ = eps F ∧ y = c0) ∨ eps F < ‖(p : E).1‖) := by
  have he := eps_pos hc hF hne
  rcases cases_point p with hp | ⟨t, ht, rfl⟩
  · refine ⟨hp, ?_⟩
    rcases le_or_gt ‖(p : E).1‖ (eps F) with h1 | h1
    · left
      rw [fB_inner hc hF hne hp h1] at h
      have hu : 0 ≤ spd F c0 * (1 - ‖(p : E).1‖ / eps F) := by
        rw [← kap_of_le hc hF hne h1]; exact mul_nonneg (spd_nonneg F c0) (le_max_right _ _)
      have h0 := eq_c0_of_snd hy hu h.symm
      have ha := a_pos hc hF hne
      rcases mul_eq_zero.1 h0 with h2 | h2
      · exact absurd h2 ha.ne'
      · refine ⟨?_, by rw [← h, h0, gX_zero]⟩
        rw [sub_eq_zero, eq_comm, div_eq_one_iff_eq he.ne'] at h2
        exact h2
    · exact Or.inr h1
  · have := fX_gX_snd_pos (discDataB hc hF hne) ht
    rw [h, hy] at this
    exact absurd this (lt_irrefl 0)

theorem fibres_caseB (y : X) :
    (fX (discDataB hc hF hne) ⁻¹' {y}).Subsingleton ∨
      ∃ r ∈ Icc (0 : ℝ) 1, fX (discDataB hc hF hne) ⁻¹' {y} = circleSet r := by
  have he := eps_pos hc hF hne
  have he4 := eps_le (F := F)
  have ha := a_pos hc hF hne
  rcases cases_point y with hy | ⟨τ, hτ, rfl⟩
  · by_cases hy0 : y = c0
    · -- the fibre over the centre is the circle `‖z‖ = ε`
      right
      refine ⟨eps F, ⟨he.le, by linarith⟩, ?_⟩
      ext p
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · intro h
        obtain ⟨hp, h1 | h1⟩ := preimage_disc hc hF hne hy h
        · exact ⟨hp, h1.1⟩
        · exfalso
          have hn := congrArg (fun q : X ↦ ‖(q : E).1‖) h
          rw [norm_fB_outer hc hF hne hp h1.le, hy0] at hn
          have := lam_pos hc hF hne h1
          have : 0 < lam F ‖(p : E).1‖ * ‖(p : E).1‖ := mul_pos this (he.trans h1)
          have h0 : ‖(c0 : E).1‖ = 0 := by simp only [c0, Prod.fst_zero, norm_zero]
          rw [h0] at hn; linarith
      · rintro ⟨hp, h1⟩
        rw [fB_inner hc hF hne hp h1.le, h1, div_self he.ne', sub_self, mul_zero, gX_zero, hy0]
    · -- other disc points have one preimage
      left
      intro p hp q hq
      simp only [mem_preimage, mem_singleton_iff] at hp hq
      obtain ⟨hp2, hp1⟩ := preimage_disc hc hF hne hy hp
      obtain ⟨hq2, hq1⟩ := preimage_disc hc hF hne hy hq
      have hp1 : eps F < ‖(p : E).1‖ := hp1.resolve_left (fun h ↦ hy0 h.2)
      have hq1 : eps F < ‖(q : E).1‖ := hq1.resolve_left (fun h ↦ hy0 h.2)
      have hpq : fX (discDataB hc hF hne) p = fX (discDataB hc hF hne) q := hp.trans hq.symm
      have hn : ‖(p : E).1‖ = ‖(q : E).1‖ := by
        have := congrArg (fun q : X ↦ ‖(q : E).1‖) hpq
        rw [norm_fB_outer hc hF hne hp2 hp1.le, norm_fB_outer hc hF hne hq2 hq1.le] at this
        rcases lt_trichotomy ‖(p : E).1‖ ‖(q : E).1‖ with h | h | h
        · exact absurd this (lam_mul_strictMono hc hF hne (norm_nonneg _) h hq1).ne
        · exact h
        · exact absurd this (lam_mul_strictMono hc hF hne (norm_nonneg _) h hp1).ne'
      have h1 := congrArg (fun q : X ↦ (q : E).1) hpq
      rw [fB_outer hc hF hne hp2 hp1.le, fB_outer hc hF hne hq2 hq1.le, hn, mul_assoc,
        mul_assoc] at h1
      have hl : ((lam F ‖(q : E).1‖ : ℝ) : ℂ) ≠ 0 := by
        exact_mod_cast (lam_pos hc hF hne hq1).ne'
      exact rot_inj hp2 hq2 (mul_left_cancel₀ hl h1)
  · rcases le_or_gt (spd F c0) τ with h | h
    · -- above `γ a` the fibres are points
      left
      have key : ∀ p ∈ fX (discDataB hc hF hne) ⁻¹' {gX τ}, ∃ t, 0 ≤ t ∧ p = gX t ∧ G F t = τ := by
        intro p hp
        rcases preimage_gX hc hF hne hτ hp with ⟨hp2, -, hpu⟩ | ⟨t, ht, rfl, hGt⟩
        · have hz : ‖(p : E).1‖ = 0 := by
            have : spd F c0 * (‖(p : E).1‖ / eps F) ≤ 0 := by nlinarith
            have h0 : ‖(p : E).1‖ / eps F ≤ 0 := nonpos_of_mul_nonpos_right this ha
            have := div_nonneg (norm_nonneg (p : E).1) he.le
            have h3 : ‖(p : E).1‖ / eps F = 0 := le_antisymm h0 this
            rcases div_eq_zero_iff.1 h3 with h4 | h4
            · exact h4
            · exact absurd h4 he.ne'
          refine ⟨0, le_rfl, ?_, ?_⟩
          · rw [gX_zero]; exact Subtype.ext (Prod.ext (norm_eq_zero.1 hz) hp2)
          · rw [hz, zero_div, sub_zero, mul_one] at hpu; rw [G_zero, hpu]
        · exact ⟨t, ht.le, rfl, hGt⟩
      intro p hp q hq
      obtain ⟨t, ht, rfl, hGt⟩ := key p hp
      obtain ⟨u, hu, rfl, hGu⟩ := key q hq
      rw [G_injOn (mem_Ici.2 ht) (mem_Ici.2 hu) (hGt.trans hGu.symm)]
    · -- below `γ a` the fibres are circles
      right
      set r := eps F * (1 - τ / spd F c0) with hr_def
      have hr0 : 0 ≤ r := mul_nonneg he.le (by rw [sub_nonneg, div_le_one ha]; exact h.le)
      have hre : r < eps F := by
        have : 0 < τ / spd F c0 := div_pos hτ ha
        nlinarith
      refine ⟨r, ⟨hr0, by linarith⟩, ?_⟩
      ext p
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · intro hp
        rcases preimage_gX hc hF hne hτ hp with ⟨hp2, -, hpu⟩ | ⟨t, ht, rfl, hGt⟩
        · refine ⟨hp2, ?_⟩
          rw [hr_def, ← hpu]; field_simp; ring
        · exfalso
          have := G_lt_G (F := F) le_rfl ht
          rw [G_zero, hGt] at this
          linarith
      · rintro ⟨hp2, hpr⟩
        rw [fB_inner hc hF hne hp2 (by rw [hpr]; exact hre.le), hpr]
        congr 1
        rw [hr_def]; field_simp; ring

theorem isMonotoneMap_caseB : IsMonotoneMap (fX (discDataB hc hF hne)) :=
  isMonotoneMap_of (continuous_fX _) (surjective_caseB hc hF hne) (fibres_caseB hc hF hne)

end caseB

end TopologyByExample.OpenProblems.Solutions.TbeOp4204

end
end _Consolidated_005

-- Source: TbeOp4204.lean
section _Consolidated_006

/-!
# Ohsuda's question on the fixed set property for monotone maps (TBE-OP-4204)

Houston Problem 181 (Y. Ohsuda) asks: if an arcwise connected metric continuum has a free arc and
every nonempty closed subset is the fixed point set of a monotone map of the continuum onto itself,
must it be a simple closed curve? The answer is no: M. Doležal, P. Ludvík, P. Pošta, P. Pyrih,
M. Rmoutil and B. Vejnar, *Arcwise connected continuum with a free arc and with the fixed set
property for monotone onto maps*, Questions Answers Gen. Topology 30 (2012) 135–137, give a disc
with a spiral attached at the centre and winding onto the boundary circle.

We formalize a variant of their example, the space `X ⊆ ℂ × ℝ` of `TbeOp4204.Space`, in which the
spiral starts at the centre of the disc instead of being glued to it, and follow their maps: for a
closed set `F` the disc is rotated and the spiral advanced by a speed vanishing exactly on `F`
(`TbeOp4204.CaseA`); if `F` misses the centre, a small disc around the centre is first sent onto
an initial piece of the spiral and a surrounding annulus is stretched over the disc it bounds
(`TbeOp4204.CaseB`). Departures from the paper: the variant space avoids the quotient; the speed is
a quarter of the distance to `F` (the paper uses the distance itself, in another metric), which
makes the injectivity arguments immediate; the small radius is `min (dist(0, F) / 2) (1/4)`; and
the facts the paper states briefly (that the space is a continuum, is arcwise connected,
has a free arc and is not a circle, and the continuity, surjectivity and fibres of the maps) are
proved here in full by our own arguments.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

/-- Every nonempty closed subset of `X` is the fixed point set of a monotone surjection
`X → X`. -/
theorem fixedSetProperty (A : Set X) (hA : IsClosed A) (hne : A.Nonempty) :
    ∃ f : X → X, IsMonotoneMap f ∧ {x : X | f x = x} = A := by
  by_cases hc : c0 ∈ A
  · exact ⟨_, isMonotoneMap_caseA hc hA hne, fixed_caseA hc hA hne⟩
  · exact ⟨_, isMonotoneMap_caseB hc hA hne, fixed_caseB hc hA hne⟩

/-- **TBE-OP-4204 is false.** The disc with a spiral is an arcwise connected metric continuum with
a free arc and the fixed set property for monotone surjections, but it is not a circle
(Doležal, Ludvík, Pošta, Pyrih, Rmoutil and Vejnar, 2012). -/
theorem disproved :
    ¬ HoustonAndNadlerContinua.OhsudaArcwiseConnectedFreeArcMonotoneFixedSetIsCircle := by
  intro h
  exact not_nonempty_homeomorph_circle (h X isMetricContinuum_X inferInstance
    ⟨freeArc, isEmbedding_freeArc, freeArc_image_open⟩ fixedSetProperty)

end TopologyByExample.OpenProblems.Solutions.TbeOp4204

end
end _Consolidated_006

-- Source: TbeOp1596.lean
section _Consolidated_007

/-!
# Bellamy's Problem 162: the decomposition into the sets `T({p})`

Problem TBE-OP-1596 (Houston Problem 162, attributed to Bellamy) asks: if Jones's set function
`T` is continuous on a compact Hausdorff continuum `S`, must `{T({p}) | p ∈ S}` be a continuous
decomposition of `S` with locally connected quotient? The answer is yes. For metric continua this
is Theorem 3.7 of J. Camargo and C. Uzcátegui, *Continuity of the Jones' set function T*, Proc.
Amer. Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083), which was read in full; the paper presents
its Theorem 3.11, derived from Theorem 3.7, as the answer to Problem 162. The paper works with
metric continua throughout. The argument formalized here never uses metrizability and so applies
to compact Hausdorff continua as the problem asks; this extension is our own observation, not
stated in a source we read and not checked by a human.

That the sets `T({p})` partition `S` is the paper's Theorem 3.4, proved in
`TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Decomposition` (idempotence of `T`
and the existence of a minimal block, which the paper cites to S. Macías, are proved there by our
own arguments). Continuity of the decomposition, the Hausdorff property of the quotient and its
local connectedness are proved in
`TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Quotient`; the paper takes local
connectedness from S. Macías, Colloq. Math. 109 (2007) 163–170, Theorem 3.4, which was not
obtained, and the argument there is our own. Not claimed as new.

## Main results

* `proved`: the problem's statement, with the quotient of `S` by `y ∈ T({x})` as witness.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.JonesTContinuous

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1596

/-- If Jones's set function `T` is continuous on a compact Hausdorff continuum `S`, the sets
`T({p})` form a continuous decomposition of `S` whose quotient is locally connected. -/
theorem proved :
    HoustonAndNadlerContinua.BellamyContinuousJonesTContinuousDecompositionLocallyConnected := by
  intro S _ hS hT
  obtain ⟨_, _, _, _⟩ := hS
  let s := jonesSetoid hT
  have hq : Topology.IsQuotientMap (Quotient.mk s) := isQuotientMap_quotient_mk'
  have hfib : ∀ x y : S, Quotient.mk s x = Quotient.mk s y ↔ y ∈ jonesT ({x} : Set S) :=
    fun _ _ => Quotient.eq
  refine ⟨Quotient s, inferInstance, Quotient.mk s,
    ⟨JonesTCont.t2Space_of_isQuotientMap hT hq hfib, hq.continuous,
      JonesTCont.isOpenMap_of_isQuotientMap hT hq hfib,
      JonesTCont.isClosedMap_of_isQuotientMap hT hq hfib, hq.surjective, fun y => ?_⟩,
    JonesTCont.locallyConnectedSpace_of_isQuotientMap hT hq hfib, fun p => ?_⟩
  · have := JonesTCont.t2Space_of_isQuotientMap hT hq hfib
    exact (isClosed_singleton.preimage hq.continuous).isCompact
  · ext y
    change Quotient.mk s y = Quotient.mk s p ↔ y ∈ jonesT ({p} : Set S)
    rw [hfib, JonesTCont.mem_jonesT_singleton_comm hT]

end TopologyByExample.OpenProblems.Solutions.TbeOp1596

end
end _Consolidated_007

-- Source: TbeOp0917.lean
section _Consolidated_008

/-!
# A metric continuum without exactly k-to-one maps

This proves TBE-OP-0917, Heath's Question 9. A published answer is given by
J. Krzempek, *Finite-to-one maps and dimension*, Fund. Math. 182 (2004),
Example 5.1 and Theorem 5.2. Here we use a different witness, the scheduled
tree of pseudo-arcs from the solution of TBE-OP-5371. The local count of
subcontinua meeting only at their center singles out the points of a dense
set. Hence no two nonempty disjoint open sets can be homeomorphic. The
Baire argument in Local then rules out each finite multiplicity at least two.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.RigidPseudoArcTree TopologyByExample.RigidPseudoArcTree.Schedule

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

open HoustonAndNadlerContinua

/-- The tree has no two disjoint homeomorphic nonempty open subsets. -/
theorem no_twins : ¬ Twins Space := by
  rintro ⟨U, V, hu, hv, hne, hd, g, h, hg, hh, hm, hm', hinv, hinv'⟩
  obtain ⟨⟨i, k⟩, hp⟩ := denseRange_markPoint.exists_mem_open hu hne
  change markPoint i k ∈ U at hp
  have h₁ := (arms_at_mark i k hu hp).image hg hinv.injOn hm
  obtain ⟨j, l, he⟩ := h₁.is_mark
  have hq : markPoint j l ∈ V := he.symm ▸ hm hp
  have h₂ := (arms_at_mark j l hv hq).image hh hinv'.injOn hm'
  rw [← he] at h₁
  rw [he, hinv hp] at h₂
  obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp (le_antisymm (arms_bound h₁) (arms_bound h₂))
  exact disjoint_left.mp hd hp hq

theorem polish : PolishSpace Space := by
  have : IsCompletelyMetrizableSpace PseudoArcConstruction.Space :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact polishSpace_attached base parent attachment

/-- Nondegeneracy, compactness and connectedness of the witness. -/
theorem metric_continuum : IsMetricContinuum Space := by
  have := polish
  have : Nontrivial Space :=
    (stagePiece_injective (o := base) (attachment := attachment) parent_lt 0).nontrivial
  have : PreconnectedSpace Space := by
    have he : trunc parent_lt 0 ⁻¹' finiteStage 0 = (univ : Set Space) :=
      eq_univ_of_forall (trunc_mem_finiteStage parent_lt 0)
    refine ⟨?_⟩
    rw [← he]
    exact preconnected_preimage_trunc parent_lt (preconnected_finiteStage parent_lt 0) Subset.rfl
  exact ⟨⟨inferInstance, compactSpace_attached _ _ _, ⟨inferInstance⟩, inferInstance⟩,
    inferInstance⟩

/-- The same space works for all finite multiplicities at least two. -/
theorem no_exactly {k : ℕ} (hk : 2 ≤ k) {Y : Type} [TopologicalSpace Y]
    {f : Space → Y} (hy : IsMetricContinuum Y) (hf : Continuous f) : ¬ IsExactlyKToOne k f := by
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hy
  have := polish
  have : CompactSpace Space := metric_continuum.1.2.1
  exact fun h ↦ no_twins (twins_of_exactly hf h hk)

/-- Heath's question, with multiplicity three. -/
theorem proved : HeathContinuumWithoutExactlyKToOneMap :=
  ⟨Space, inferInstance, 3, metric_continuum, le_rfl, fun _ _ _ hy hf ↦
    no_exactly (by decide) hy hf⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917

end
end _Consolidated_008
