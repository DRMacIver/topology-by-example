/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CountableExceptionHedgehog
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# The real line with two indistinguishable points added

Add to the real line two points `a` and `b` whose only neighbourhood is the whole space. The
line is an open subspace. The two new points are topologically indistinguishable, so the space
is not `T₀`, hence not sober. Removing the rationals and the two new points leaves the
irrationals, which are totally disconnected. Every point of the line has small open intervals as
injectively path connected neighbourhoods; the whole space is injectively path connected, since a
path that runs along the
line on an open subset of the unit interval and sits at a new point elsewhere is continuous.

The declarations are in the namespace `TopologyByExample.LineTwoTops`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.LineTwoTops

open TopologyByExample.CountableExceptionHedgehog (injectivelyPathConnectedSpace_of)

/-- The real line with two extra points. -/
def Sp : Type := ℝ ⊕ Bool

/-- A point of the line. -/
def pt (r : ℝ) : Sp := Sum.inl r

/-- An extra point. -/
def top (b : Bool) : Sp := Sum.inr b

/-- Open sets: open trace on the line, and the whole space as soon as an extra point is in. -/
def IsOpenSet (U : Set Sp) : Prop :=
  IsOpen (pt ⁻¹' U) ∧ ((∃ b, top b ∈ U) → U = univ)

/-- The topology. -/
instance : TopologicalSpace Sp where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ rfl⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun ⟨b, hb⟩ ↦ ?_⟩
    rw [hs.2 ⟨b, hb.1⟩, ht.2 ⟨b, hb.2⟩, univ_inter]
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨b, hb⟩ ↦ ?_⟩
    · rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · obtain ⟨s, hsS, hbs⟩ := hb
      exact eq_univ_of_univ_subset ((hS s hsS).2 ⟨b, hbs⟩ ▸ subset_sUnion_of_mem hsS)

/-- Every point is on the line or an extra point. -/
theorem eqPtOrTop (z : Sp) : (∃ r, z = pt r) ∨ ∃ b, z = top b := by
  rcases z with r | b
  · exact Or.inl ⟨r, rfl⟩
  · exact Or.inr ⟨b, rfl⟩

/-- The line is continuously embedded. -/
theorem continuousPt : Continuous pt := continuous_def.2 fun _ hU ↦ hU.1

/-- Points of the line are determined by their coordinate. -/
theorem injectivePt : Injective pt := fun _ _ h ↦ Sum.inl_injective h

/-- The line is an open subspace. -/
theorem isOpenMapPt : IsOpenMap pt := by
  intro V hV
  refine ⟨?_, fun ⟨b, r, _, hr⟩ ↦ absurd hr Sum.inl_ne_inr⟩
  rwa [preimage_image_eq _ injectivePt]

/-- The line is embedded. -/
theorem isEmbeddingPt : IsEmbedding pt :=
  (IsOpenEmbedding.of_continuous_injective_isOpenMap continuousPt injectivePt
    isOpenMapPt).isEmbedding

/-- A map from the unit interval that runs along the line on an open set and sits at extra points
elsewhere is continuous. -/
theorem continuousOfLine {f : unitInterval → Sp} {g : unitInterval → ℝ} (hg : Continuous g)
    {O : Set unitInterval} (hO : IsOpen O) (hfO : ∀ t ∈ O, f t = pt (g t))
    (hfc : ∀ t ∉ O, ∃ b, f t = top b) : Continuous f := by
  refine continuous_def.2 fun U hU ↦ ?_
  by_cases htop : ∃ b, top b ∈ U
  · rw [hU.2 htop, preimage_univ]; exact isOpen_univ
  · have : f ⁻¹' U = O ∩ g ⁻¹' (pt ⁻¹' U) := by
      ext t
      simp only [mem_preimage, mem_inter_iff]
      by_cases ht : t ∈ O
      · rw [hfO t ht]; exact ⟨fun h ↦ ⟨ht, h⟩, fun h ↦ h.2⟩
      · obtain ⟨b, hb⟩ := hfc t ht
        rw [hb]
        exact ⟨fun h ↦ absurd ⟨b, h⟩ htop, fun h ↦ absurd h.1 ht⟩
    rw [this]
    exact hO.inter (hU.1.preimage hg)

/-- The arc from a point of the line to an extra point. -/
noncomputable def ptTop (r : ℝ) (b : Bool) : Path (pt r) (top b) where
  toFun t := if (t : ℝ) < 1 then pt (r + t) else top b
  continuous_toFun := by
    refine continuousOfLine (g := fun t : unitInterval ↦ r + t) (by fun_prop)
      (O := {t | (t : ℝ) < 1}) (isOpen_lt continuous_subtypeVal continuous_const)
      (fun t ht ↦ by
        have ht' : (t : ℝ) < 1 := ht
        change (if (t : ℝ) < 1 then pt (r + t) else top b) = _
        simp only [ht', ite_true])
      (fun t ht ↦ ⟨b, by
        have ht' : ¬ (t : ℝ) < 1 := ht
        change (if (t : ℝ) < 1 then pt (r + t) else top b) = _
        simp only [ht', ite_false]⟩)
  source' := by simp
  target' := by simp

/-- The arc from a point of the line to an extra point is injective. -/
theorem injectivePtTop (r : ℝ) (b : Bool) : Injective (ptTop r b) := by
  let θ : Sp → ℝ := fun z ↦ Sum.elim (fun x ↦ x - r) (fun _ ↦ 1) z
  have hθ : ∀ u, θ (ptTop r b u) = u := by
    intro u
    change θ (if (u : ℝ) < 1 then pt (r + u) else top b) = u
    split_ifs with h
    · change r + (u : ℝ) - r = u; ring
    · change (1 : ℝ) = u; linarith [u.property.2, not_lt.1 h]
  intro s t hst
  exact Subtype.ext ((hθ s).symm.trans ((congrArg θ hst).trans (hθ t)))

/-- The arc between the two extra points. -/
noncomputable def topTop (b c : Bool) : Path (top b) (top c) where
  toFun t := if (t : ℝ) = 0 then top b else if (t : ℝ) < 1 then pt t else top c
  continuous_toFun := by
    refine continuousOfLine (g := fun t : unitInterval ↦ (t : ℝ)) continuous_subtypeVal
      (O := {t | 0 < (t : ℝ) ∧ (t : ℝ) < 1})
      ((isOpen_lt continuous_const continuous_subtypeVal).inter
        (isOpen_lt continuous_subtypeVal continuous_const))
      (fun t ht ↦ by simp [ht.1.ne', ht.2]) (fun t ht ↦ ?_)
    by_cases h0 : (t : ℝ) = 0
    · exact ⟨b, by simp [h0]⟩
    · have h1 : ¬ (t : ℝ) < 1 := fun h1 ↦ ht ⟨lt_of_le_of_ne t.property.1 (Ne.symm h0), h1⟩
      exact ⟨c, by simp [h0, h1]⟩
  source' := by simp
  target' := by simp

/-- The arc between two distinct extra points is injective. -/
theorem injectiveTopTop {b c : Bool} (hbc : b ≠ c) : Injective (topTop b c) := by
  classical
  let θ : Sp → ℝ := fun z ↦ Sum.elim (fun x ↦ x) (fun x ↦ if x = b then 0 else 1) z
  have hθ : ∀ u, θ (topTop b c u) = u := by
    intro u
    change θ (if (u : ℝ) = 0 then top b else if (u : ℝ) < 1 then pt u else top c) = u
    split_ifs with h0 h1
    · change (if b = b then (0 : ℝ) else 1) = u; simp [h0]
    · rfl
    · change (if c = b then (0 : ℝ) else 1) = u
      simp only [Ne.symm hbc, ite_false]
      linarith [u.property.2, not_lt.1 h1]
  intro s t hst
  exact Subtype.ext ((hθ s).symm.trans ((congrArg θ hst).trans (hθ t)))

/-- The segment of the line between two points. -/
noncomputable def seg (r s : ℝ) : Path (pt r) (pt s) where
  toFun u := pt (r + (u : ℝ) * (s - r))
  continuous_toFun := continuousPt.comp (by fun_prop)
  source' := by simp
  target' := by simp

/-- A segment between distinct points is injective. -/
theorem injectiveSeg {r s : ℝ} (h : r ≠ s) : Injective (seg r s) := by
  intro u v huv
  have : r + (u : ℝ) * (s - r) = r + (v : ℝ) * (s - r) := Sum.inl_injective huv
  exact Subtype.ext (mul_right_cancel₀ (sub_ne_zero.2 h.symm) (by linarith))

/-- The whole space is injectively path connected. -/
theorem injectivelyPathConnectedSpaceUniv : InjectivelyPathConnectedSpace (univ : Set Sp) := by
  refine injectivelyPathConnectedSpace_of fun x _ y _ hxy ↦ ?_
  rcases eqPtOrTop x with ⟨r, rfl⟩ | ⟨b, rfl⟩ <;> rcases eqPtOrTop y with ⟨s, rfl⟩ | ⟨c, rfl⟩
  · exact ⟨seg r s, injectiveSeg fun h ↦ hxy (h ▸ rfl), fun _ ↦ mem_univ _⟩
  · exact ⟨ptTop r c, injectivePtTop r c, fun _ ↦ mem_univ _⟩
  · exact ⟨(ptTop s b).symm, (injectivePtTop s b).comp unitInterval.symm_bijective.injective,
      fun _ ↦ mem_univ _⟩
  · exact ⟨topTop b c, injectiveTopTop fun h ↦ hxy (h ▸ rfl), fun _ ↦ mem_univ _⟩

/-- The space is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Sp := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  rcases eqPtOrTop x with ⟨r, rfl⟩ | ⟨b, rfl⟩
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU.1 r hx
    refine ⟨pt '' Ioo (r - ε) (r + ε), isOpenMapPt _ isOpen_Ioo,
      ⟨r, ⟨by linarith, by linarith⟩, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact hball (by rw [Real.ball_eq_Ioo]; exact hs)
    · refine injectivelyPathConnectedSpace_of fun x hx y hy hxy ↦ ?_
      obtain ⟨a, ha, rfl⟩ := hx
      obtain ⟨c, hc, rfl⟩ := hy
      refine ⟨seg a c, injectiveSeg fun h ↦ hxy (h ▸ rfl), fun u ↦ ⟨_, ?_, rfl⟩⟩
      simpa [smul_eq_mul] using (convex_Ioo (r - ε) (r + ε)).add_smul_sub_mem ha hc u.property
  · rw [hU.2 ⟨b, hx⟩]
    exact ⟨univ, isOpen_univ, mem_univ _, subset_rfl, injectivelyPathConnectedSpaceUniv⟩

/-- The two extra points are indistinguishable, so the space is not `T₀`. -/
theorem notT0Space : ¬ T0Space Sp := by
  intro h
  have : Inseparable (top false) (top true) := by
    refine inseparable_iff_forall_isOpen.2 fun U hU ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · rw [hU.2 ⟨_, h⟩]; exact mem_univ _
    · rw [hU.2 ⟨_, h⟩]; exact mem_univ _
  exact Bool.false_ne_true (Sum.inr_injective this.eq)

/-- The space has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Sp := by
  refine ⟨⟨range (fun q : ℚ ↦ pt q) ∪ range top, (countable_range _).union (countable_range _),
    fun t ht htc ↦ ?_⟩⟩
  have hsub : t ⊆ range pt := by
    intro z hz
    rcases eqPtOrTop z with ⟨r, rfl⟩ | ⟨b, rfl⟩
    · exact ⟨r, rfl⟩
    · exact absurd (Or.inr ⟨b, rfl⟩) (ht hz)
  have himage : pt '' (pt ⁻¹' t) = t := image_preimage_eq_of_subset hsub
  have hpre : IsPreconnected (pt ⁻¹' t) := by
    rw [← isEmbeddingPt.isInducing.isPreconnected_image, himage]
    exact htc
  rw [← himage]
  refine Subsingleton.image ?_ _
  intro r hr s hs
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
    exact ht (hpre.Icc_subset hr hs ⟨hq1.le, hq2.le⟩) (Or.inl ⟨q, rfl⟩)
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
    exact ht (hpre.Icc_subset hs hr ⟨hq1.le, hq2.le⟩) (Or.inl ⟨q, rfl⟩)

end TopologyByExample.LineTwoTops
