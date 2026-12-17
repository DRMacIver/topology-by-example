/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.LeafBundle029
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Two rational grids in the plane

Take all horizontal and vertical lines through rational pairs. Optionally include
the points of an additional diagonal line where the other diagonal coordinate
is irrational. The extra points destroy σ-compactness. Rational pairs disperse
either space. Paths in the larger space can reach the extra points by infinite
staircases of shrinking steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Metric

namespace TopologyByExample.RationalGrid

/-- Rational numbers considered as a subset of the real line. -/
def rats : Set ℝ := range ((↑) : ℚ → ℝ)

/-- Points on the horizontal or vertical lines through rational pairs. -/
def core : Set (ℝ × ℝ) := {z | z.1 ∈ rats ∨ z.2 ∈ rats}

/-- The rational grid, with the optional addition of part of a diagonal. -/
def grid (extra : Bool) : Set (ℝ × ℝ) :=
  {z | z ∈ core ∨ extra = true ∧ z.1 + z.2 = √2 ∧ Irrational (z.1 - z.2)}

/-- Each grid carries the Euclidean subspace topology. -/
abbrev Space (extra : Bool) := ↥(grid extra)

private theorem rat_dense : Dense rats := Rat.denseRange_cast

private theorem core_subset (e : Bool) : core ⊆ grid e := fun _ h ↦ Or.inl h

instance (e : Bool) : Nontrivial (Space e) := by
  have h (x : ℝ) : (x, 0) ∈ grid e := Or.inl (Or.inr ⟨0, Rat.cast_zero⟩)
  exact ⟨⟨⟨(0, 0), h 0⟩, ⟨(1, 0), h 1⟩,
    fun he ↦ zero_ne_one (congrArg (fun z : Space e ↦ z.val.1) he)⟩⟩

private theorem irrational_coordinates {e : Bool} {z : ℝ × ℝ} (hz : z ∈ grid e)
    (h : z ∉ rats ×ˢ rats) : Irrational (z.1 + z.2) ∧ Irrational (z.1 - z.2) := by
  rcases hz with (ha | hb) | ⟨_, he, hi⟩
  · have hi : Irrational z.2 := fun ht ↦ h ⟨ha, ht⟩
    obtain ⟨q, hq⟩ := ha
    rw [← hq]
    exact ⟨hi.ratCast_add q, hi.ratCast_sub q⟩
  · have hi : Irrational z.1 := fun ht ↦ h ⟨ht, hb⟩
    obtain ⟨q, hq⟩ := hb
    rw [← hq]
    exact ⟨hi.add_ratCast q, hi.sub_ratCast q⟩
  · exact ⟨he.symm ▸ irrational_sqrt_two, hi⟩

private theorem constant_irrational {X : Type*} [TopologicalSpace X]
    {s : Set X} (hs : IsPreconnected s) {f : X → ℝ} (hf : Continuous f)
    (hi : ∀ x ∈ s, Irrational (f x)) {x y : X} (hx : x ∈ s) (hy : y ∈ s) :
    f x = f y := by
  have hle {a b : X} (ha : a ∈ s) (hb : b ∈ s) : f a ≤ f b := by
    by_contra! hlt
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hlt
    obtain ⟨z, hz, he⟩ := hs.intermediate_value hb ha hf.continuousOn
      (show (q : ℝ) ∈ Icc (f b) (f a) from ⟨hq.le, hq'.le⟩)
    exact (hi z hz).ne_rat q he
  exact le_antisymm (hle hx hy) (hle hy hx)

instance (e : Bool) : HasCountableDispersionSet (Space e) := by
  have h : rats.Countable := countable_range _
  refine ⟨Subtype.val ⁻¹' (rats ×ˢ rats), (h.prod h).preimage Subtype.val_injective, ?_⟩
  intro s hs hc x hx y hy
  have h₁ : x.val.1 + x.val.2 = y.val.1 + y.val.2 :=
    constant_irrational hc (f := fun z : Space e ↦ z.val.1 + z.val.2) (by fun_prop)
      (fun z hz ↦ (irrational_coordinates z.property (hs hz)).1) hx hy
  have h₂ : x.val.1 - x.val.2 = y.val.1 - y.val.2 :=
    constant_irrational hc (f := fun z : Space e ↦ z.val.1 - z.val.2) (by fun_prop)
      (fun z hz ↦ (irrational_coordinates z.property (hs hz)).2) hx hy
  exact Subtype.ext (Prod.ext (by linarith) (by linarith))

private theorem nowhere_dense {e : Bool} {s : Set (Space e)} (h : IsClosed s)
    {Z : Set (ℝ × ℝ)} (hd : Dense Z) (hz : Z ⊆ core)
    (havoid : ∀ x : Space e, x.val ∈ Z → x ∉ s) : IsMeagre s := by
  apply IsNowhereDense.isMeagre
  rw [h.isNowhereDense_iff, interior_eq_empty_iff_dense_compl]
  intro x
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  have hsub : Z ⊆ Subtype.val '' sᶜ :=
    fun z h' ↦ ⟨⟨z, core_subset e (hz h')⟩, havoid _ h', rfl⟩
  exact hd.mono hsub x.val

/-- Both spaces are meagre in themselves. -/
theorem meagre (e : Bool) : IsMeagre (univ : Set (Space e)) := by
  have hv : IsMeagre (⋃ q : ℚ, {x : Space e | x.val.1 = q}) := by
    refine isMeagre_iUnion fun q ↦ nowhere_dense (isClosed_eq (by fun_prop) continuous_const)
      ((dense_compl_singleton (q : ℝ)).prod rat_dense) (fun _ h ↦ Or.inr h.2)
      (fun _ h ↦ h.1)
  have hh : IsMeagre (⋃ q : ℚ, {x : Space e | x.val.2 = q}) := by
    refine isMeagre_iUnion fun q ↦ nowhere_dense (isClosed_eq (by fun_prop) continuous_const)
      (rat_dense.prod (dense_compl_singleton (q : ℝ))) (fun _ h ↦ Or.inl h.1)
      (fun _ h ↦ h.2)
  have hd : IsMeagre {x : Space e | x.val.1 + x.val.2 = √2} := by
    apply nowhere_dense (isClosed_eq (by fun_prop) continuous_const)
      (rat_dense.prod rat_dense) (fun _ h ↦ Or.inl h.1)
    rintro x ⟨⟨p, hp⟩, ⟨q, hq⟩⟩ he
    exact irrational_sqrt_two.ne_rat (p + q) (by rw [Rat.cast_add, hp, hq]; exact he.symm)
  apply ((hv.union hh).union hd).mono
  intro x _
  rcases x.property with (⟨q, hq⟩ | ⟨q, hq⟩) | h
  · exact Or.inl (Or.inl (mem_iUnion.mpr ⟨q, hq.symm⟩))
  · exact Or.inl (Or.inr (mem_iUnion.mpr ⟨q, hq.symm⟩))
  · exact Or.inr h.2.1

instance : SigmaCompactSpace (Space false) := by
  let line (p : ℚ × Bool) (t : ℝ) := if p.2 then ((p.1 : ℝ), t) else (t, (p.1 : ℝ))
  have he : grid false = ⋃ p, range (line p) := by
    ext x
    constructor
    · rintro ((⟨q, hq⟩ | ⟨q, hq⟩) | ⟨h, _⟩)
      · exact mem_iUnion.mpr ⟨(q, true), x.2, Prod.ext hq rfl⟩
      · exact mem_iUnion.mpr ⟨(q, false), x.1, Prod.ext rfl hq⟩
      · cases h
    · intro hx
      obtain ⟨⟨q, b⟩, t, rfl⟩ := mem_iUnion.mp hx
      cases b
      · exact Or.inl (Or.inr ⟨q, rfl⟩)
      · exact Or.inl (Or.inl ⟨q, rfl⟩)
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  rw [he]
  refine isSigmaCompact_iUnion _ fun ⟨q, b⟩ ↦ isSigmaCompact_range ?_
  cases b <;> simp only [line, Bool.false_eq_true, ↓reduceIte] <;> fun_prop

private theorem not_sigmaCompact_irrationals : ¬IsSigmaCompact {x : ℝ | Irrational x} := by
  rintro ⟨s, hs, he⟩
  apply not_isMeagre_of_isGδ_of_dense IsGδ.setOfPred_irrational dense_irrational
  rw [← he]
  apply isMeagre_iUnion
  intro n
  apply IsNowhereDense.isMeagre
  rw [(hs n).isClosed.isNowhereDense_iff, interior_eq_empty_iff_dense_compl]
  refine rat_dense.mono fun x hx h ↦ ?_
  have hi : x ∈ {t | Irrational t} := he ▸ mem_iUnion.mpr ⟨n, h⟩
  exact hi hx

/-- On the closed diagonal of the augmented grid the difference coordinate
takes precisely the irrational values, precluding σ-compactness. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace (Space true) := by
  intro h
  let L := {z : Space true | z.val.1 + z.val.2 = √2}
  let f := fun z : Space true ↦ z.val.1 - z.val.2
  have hc : IsClosed L := isClosed_eq (by fun_prop) continuous_const
  have he : f '' L = {x : ℝ | Irrational x} := by
    ext t
    constructor
    · rintro ⟨z, hz, rfl⟩
      apply (irrational_coordinates z.property ?_).2
      rintro ⟨⟨p, hp⟩, ⟨q, hq⟩⟩
      exact irrational_sqrt_two.ne_rat (p + q) (by rw [Rat.cast_add, hp, hq]; exact hz.symm)
    · intro ht
      let z : ℝ × ℝ := ((√2 + t) / 2, (√2 - t) / 2)
      have hsum : z.1 + z.2 = √2 := by dsimp [z]; ring
      have hdiff : z.1 - z.2 = t := by dsimp [z]; ring
      exact ⟨⟨z, Or.inr ⟨rfl, hsum, hdiff.symm ▸ ht⟩⟩, hsum, hdiff⟩
  apply not_sigmaCompact_irrationals
  rw [← he]
  exact (isSigmaCompact_univ.of_isClosed_subset hc (subset_univ _)).image
    (show Continuous f by unfold f; fun_prop)

private theorem core_square {a : ℝ × ℝ} {r : ℝ} (hr : 0 < r) :
    IsPathConnected (ball a r ∩ core) := by
  obtain ⟨p, hp, hpa⟩ := rat_dense.exists_mem_open isOpen_ball
    ⟨a.1, mem_ball_self hr⟩
  obtain ⟨q, hq, hqa⟩ := rat_dense.exists_mem_open isOpen_ball
    ⟨a.2, mem_ball_self hr⟩
  rw [← ball_prod_same a.1 a.2 r]
  let B := (ball a.1 r ×ˢ ball a.2 r) ∩ core
  have hor {x y z : ℝ} (hx : x ∈ ball a.1 r) (hy : y ∈ ball a.1 r)
      (hz : z ∈ ball a.2 r) (hzq : z ∈ rats) : JoinedIn B (x, z) (y, z) := by
    have hxy := (isPathConnected_ball hr).joinedIn _ hx _ hy
    apply (hxy.prod (JoinedIn.refl (mem_singleton z))).mono
    rintro ⟨s, t⟩ ⟨hs, ht⟩
    change t = z at ht
    subst t
    exact ⟨⟨hs, hz⟩, Or.inr hzq⟩
  have ver {x y z : ℝ} (hx : x ∈ ball a.2 r) (hy : y ∈ ball a.2 r)
      (hz : z ∈ ball a.1 r) (hzq : z ∈ rats) : JoinedIn B (z, x) (z, y) := by
    have hxy := (isPathConnected_ball hr).joinedIn _ hx _ hy
    apply ((JoinedIn.refl (mem_singleton z)).prod hxy).mono
    rintro ⟨s, t⟩ ⟨hs, ht⟩
    change s = z at hs
    subst s
    exact ⟨⟨hz, ht⟩, Or.inl hzq⟩
  refine ⟨(p, q), ⟨⟨hpa, hqa⟩, Or.inl hp⟩, ?_⟩
  rintro ⟨x, y⟩ ⟨⟨hx, hy⟩, h | h⟩
  · exact (hor hpa hx hqa hq).trans (ver hqa hy hx h)
  · exact (ver hqa hy hpa hp).trans (hor hpa hx hy h)

private theorem end_of_ray {X : Type*} [TopologicalSpace X] {x : X} {S : Set X}
    {γ : ℝ → X} (hc : Continuous γ) (ht : Tendsto γ atTop (𝓝 x))
    (hm : ∀ t : ℝ, 0 ≤ t → γ t ∈ S) : JoinedIn (insert x S) x (γ 1) := by
  let f : ℝ → X := fun t ↦ if t = 0 then x else γ t⁻¹
  refine JoinedIn.ofLine (f := f) ?_ (by simp [f]) (by simp [f]) ?_
  · intro t _
    by_cases h : t = 0
    · subst t
      apply ContinuousWithinAt.mono _ (show unitInterval ⊆ Ici (0 : ℝ) from fun _ u ↦ u.1)
      rw [← continuousWithinAt_Ioi_iff_Ici, ContinuousWithinAt, show f 0 = x by simp [f]]
      apply (ht.comp tendsto_inv_nhdsGT_zero).congr'
      filter_upwards [self_mem_nhdsWithin] with s hs
      exact (ite_eq_right (ne_of_gt hs) : f s = γ s⁻¹).symm
    · have hcont : ContinuousAt (fun u : ℝ ↦ γ u⁻¹) t :=
        hc.continuousAt.comp (continuousAt_inv₀ h)
      apply ContinuousAt.continuousWithinAt
      apply hcont.congr
      filter_upwards [isOpen_ne.mem_nhds h] with s hs
      exact (ite_eq_right hs : f s = γ s⁻¹).symm
  · rintro _ ⟨t, ht, rfl⟩
    by_cases h : t = 0
    · simp [h, f]
    · rw [show f t = γ t⁻¹ from ite_eq_right h]
      exact Or.inr (hm _ (inv_nonneg.mpr ht.1))

private theorem reach_core {x a : ℝ × ℝ} {r : ℝ} (hx : x ∈ ball a r) :
    ∃ y ∈ ball a r ∩ core, JoinedIn (insert x (ball a r ∩ core)) x y := by
  obtain ⟨δ, hδ, hsub⟩ := Metric.mem_nhds_iff.mp (isOpen_ball.mem_nhds hx)
  obtain ⟨u, hu, huδ, hlim⟩ := exists_seq_strictAnti_tendsto' hδ
  let U (n : ℕ) := ball x (u n) ∩ core
  have hp (n : ℕ) : IsPathConnected (U n) := core_square (huδ n).1
  choose z hz using fun n ↦ (hp n).nonempty
  have hstep (n : ℕ) : z (n + 1) ∈ U n :=
    ⟨ball_subset_ball (hu.antitone (Nat.le_succ n)) (hz _).1, (hz _).2⟩
  have hj (n : ℕ) := (hp n).joinedIn _ (hz n) _ (hstep n)
  obtain ⟨γ, hc, hγ⟩ := PolishSpaces.exists_concatenated_ray fun n ↦ (hj n).somePath
  have hmem (t : ℝ) (ht : 0 ≤ t) : γ t ∈ U ⌊t⌋₊ := by
    obtain ⟨s, hs⟩ := hγ t ht
    exact hs ▸ (hj _).somePath_mem s
  have hct : Tendsto γ atTop (𝓝 x) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    filter_upwards [eventually_ge_atTop (0 : ℝ),
      (hlim.comp tendsto_nat_floor_atTop).eventually (gt_mem_nhds hε)] with t ht hte
    exact lt_trans (mem_ball.mp (hmem t ht).1) hte
  have hS (t : ℝ) (ht : 0 ≤ t) : γ t ∈ ball a r ∩ core :=
    ⟨hsub (ball_subset_ball (huδ _).2.le (hmem t ht).1), (hmem t ht).2⟩
  exact ⟨γ 1, hS _ zero_le_one, end_of_ray hc hct hS⟩

private theorem square (e : Bool) {a : ℝ × ℝ} {r : ℝ} (hr : 0 < r) :
    IsPathConnected (ball a r ∩ grid e) := by
  have hsub : ball a r ∩ core ⊆ ball a r ∩ grid e :=
    inter_subset_inter_right _ (core_subset e)
  obtain ⟨z, hz, hj⟩ := core_square (a := a) hr
  refine ⟨z, hsub hz, ?_⟩
  intro x hx
  obtain ⟨y, hy, hp⟩ := reach_core hx.1
  exact ((hj hy).mono hsub).trans (hp.mono (insert_subset hx hsub)).symm

private theorem ball_path (e : Bool) (x : Space e) {r : ℝ} (hr : 0 < r) :
    IsPathConnected (ball x r) := by
  rw [IsEmbedding.subtypeVal.isInducing.isPathConnected_iff, Subtype.image_ball]
  exact square e hr

instance (e : Bool) : LocallyPathConnectedSpace (Space e) := by
  constructor
  intro x
  rw [hasBasis_self]
  intro U hU
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp hU
  exact ⟨ball x r, ball_mem_nhds x hr, ball_path e x hr, hsub⟩

instance (e : Bool) : PathPreconnectedSpace (Space e) := by
  constructor
  intro x y
  have h : dist y x < dist y x + 1 := lt_add_one _
  have hr := dist_nonneg.trans_lt h
  exact ((ball_path e x hr).joinedIn _ (mem_ball_self hr) _ (mem_ball.mpr h)).joined

end TopologyByExample.RationalGrid
