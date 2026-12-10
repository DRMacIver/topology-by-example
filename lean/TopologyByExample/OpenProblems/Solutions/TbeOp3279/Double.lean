/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp3279.Layers

/-!
# Doubling a transversal across its fixed point

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3279

open Set Filter Topology

noncomputable section

variable {G : AddSubgroup ℝ}

/-- An open set meeting each two-point orbit exactly once, omitting the origin. -/
structure Half (f : G → G) (S : Set G) : Prop where
  /-- The transversal is open in the subgroup. -/
  isOpen : IsOpen S
  /-- The fixed point does not lie in the transversal. -/
  zero_notMem : 0 ∉ S
  /-- The involution exchanges the two punctured halves. -/
  exchange : ∀ x ≠ 0, f x ∈ S ↔ x ∉ S

private def fill {S T : Set G} (e : S → T) (x : G) : G := by
  classical exact if hx : x ∈ S then (e ⟨x, hx⟩).val else 0

private theorem fill_cont {S T : Set G} {e : S → T} (he : Continuous e)
    (hs : IsOpen S) {x : G} (hx : x ∈ S) : ContinuousAt (fill e) x := by
  classical
  have hc : ContinuousOn (fill e) S := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert continuous_subtypeVal.comp he using 1
    ext z
    simp [domRestrict, fill, z.property]
  exact (hc x hx).continuousAt (hs.mem_nhds hx)

private theorem fill_zero {S T : Set G} {e : S → T} (hz : 0 ∉ S) (he : NearZero e) :
    ContinuousAt (fill e) 0 := by
  classical
  rw [Metric.continuousAt_iff]
  intro ε hε
  obtain ⟨δ, hδ, hd⟩ := he ε hε
  refine ⟨δ, hδ, fun {x} hx ↦ ?_⟩
  by_cases h : x ∈ S
  · simp only [fill, dite_eq_left h, dite_eq_right hz]
    change |(e ⟨x, h⟩).val.val - 0| < ε
    simpa only [sub_zero] using hd ⟨x, h⟩ (by
      change |x.val - 0| < δ at hx
      simpa only [sub_zero] using hx)
  · simpa [fill, h, hz] using hε

private def doubleMap {S T : Set G} (f g : G → G) (e : S → T) (x : G) : G := by
  classical exact if x ∈ S then fill e x else g (fill e (f x))

private theorem double_cont {S T : Set G} {f g : G ≃ₜ G} {e : S → T} (hs : Half f S)
    (hf : f 0 = 0) (hg : g 0 = 0) (he : Continuous e) (hz : NearZero e) :
    Continuous (doubleMap f g e) := by
  classical
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : x = 0
  · subst x
    have h₁ := fill_zero hs.zero_notMem hz
    have h₂ := g.continuous.continuousAt.comp (x := (0 : G))
      ((hf ▸ h₁).comp f.continuous.continuousAt)
    change Tendsto _ _ _
    simp only [doubleMap, ite_eq_right hs.zero_notMem, hf, fill, dite_eq_right hs.zero_notMem, hg]
    apply Tendsto.if'
    · simpa [fill, hs.zero_notMem] using h₁.tendsto
    · simpa [Function.comp_def, hf, fill, hs.zero_notMem, hg] using h₂.tendsto
  by_cases hm : x ∈ S
  · apply (fill_cont he hs.isOpen hm).congr_of_eventuallyEq
    filter_upwards [hs.isOpen.mem_nhds hm] with y hy
    simp [doubleMap, hy]
  · have hfx := (hs.exchange x hx).mpr hm
    have ho := (hs.isOpen.preimage f.continuous).mem_nhds hfx
    have hc := g.continuous.continuousAt.comp
      ((fill_cont he hs.isOpen hfx).comp f.continuous.continuousAt)
    apply hc.congr_of_eventuallyEq
    filter_upwards [ho, isOpen_ne.mem_nhds hx] with y hy hy'
    simp [Function.comp_def, doubleMap, (hs.exchange y hy').mp hy]

private theorem double_inv {S T : Set G} {f g : G ≃ₜ G}
    (hs : Half f S) (ht : Half g T) (hf : ∀ x, f (f x) = x) (hg : ∀ x, g (g x) = x)
    (hf0 : f 0 = 0) (hg0 : g 0 = 0) (e : S ≃ₜ T) :
    Function.LeftInverse (doubleMap g f e.symm) (doubleMap f g e) := by
  classical
  intro x
  by_cases hx : x = 0
  · subst x
    simp [doubleMap, fill, hs.zero_notMem, ht.zero_notMem, hf0, hg0]
  by_cases hm : x ∈ S
  · have h := (e ⟨x, hm⟩).property
    simp [doubleMap, fill, hm, h]
  · have hn := (hs.exchange x hx).mpr hm
    let y := e ⟨f x, hn⟩
    have hy : y.val ≠ 0 := fun eq ↦ ht.zero_notMem (eq ▸ y.property)
    have hy' : g y.val ∉ T := fun k ↦ (ht.exchange _ hy).mp k y.property
    simp only [doubleMap, ite_eq_right hm, fill, dite_eq_left hn]
    change (if g y.val ∈ T then _ else _) = x
    simp [hy', hg, y.property, y, hf]

/-- A homeomorphism of two transversals that respects the origin in both directions extends
to a homeomorphism intertwining the two involutions. -/
theorem conjugate_from_half {S T : Set G} {f g : G ≃ₜ G} (hs : Half f S) (ht : Half g T)
    (hf : ∀ x, f (f x) = x) (hg : ∀ x, g (g x) = x) (hf0 : f 0 = 0) (hg0 : g 0 = 0)
    (e : S ≃ₜ T) (he : NearZero e) (he' : NearZero e.symm) :
    ∃ t : G ≃ₜ G, ∀ x, t (f x) = g (t x) := by
  classical
  let t : G ≃ₜ G :=
    { toFun := doubleMap f g e
      invFun := doubleMap g f e.symm
      left_inv := double_inv hs ht hf hg hf0 hg0 e
      right_inv := double_inv ht hs hg hf hg0 hf0 e.symm
      continuous_toFun := double_cont hs hf0 hg0 e.continuous he
      continuous_invFun := double_cont ht hg0 hf0 e.symm.continuous he' }
  refine ⟨t, fun x ↦ ?_⟩
  change doubleMap f g e (f x) = g (doubleMap f g e x)
  by_cases hx : x = 0
  · subst x
    simp [doubleMap, fill, hs.zero_notMem, hf0, hg0]
  by_cases hm : x ∈ S
  · have hn : f x ∉ S := fun h ↦ (hs.exchange x hx).mp h hm
    simp [doubleMap, hm, hn, hf]
  · have hn := (hs.exchange x hx).mpr hm
    simp [doubleMap, hm, hn, hg]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp3279

