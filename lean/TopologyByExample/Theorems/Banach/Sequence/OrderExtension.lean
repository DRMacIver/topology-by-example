/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Topology.Algebra.Ring.Real

/-!
# Extending order isomorphisms from dense subsets

In a conditionally complete dense linear order without endpoints, each
element is determined by its lower cut on any dense subset. This extends
order isomorphisms between dense subsets. On the real line a uniform bound
on displacement passes to the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach

section Ordered

variable {X Y : Type*} [ConditionallyCompleteLinearOrder X] [DenselyOrdered X]
  [NoMinOrder X] [NoMaxOrder X] [TopologicalSpace X] [OrderTopology X]
  [ConditionallyCompleteLinearOrder Y] [DenselyOrdered Y] [NoMinOrder Y] [NoMaxOrder Y]
  [TopologicalSpace Y] [OrderTopology Y] {D : Set X} {E : Set Y}

omit [NoMinOrder X] [NoMaxOrder X] in
private theorem le_of_dense_cut (hD : Dense D) {x y : X}
    (h : ∀ d : D, d.val ≤ x → d.val ≤ y) : x ≤ y := by
  by_contra! hlt
  obtain ⟨z, hz, h1, h2⟩ := hD.exists_between hlt
  exact h1.not_ge (h ⟨z, hz⟩ h2.le)

omit [DenselyOrdered Y] [NoMinOrder Y] [NoMaxOrder Y] [TopologicalSpace Y] [OrderTopology Y] in
private theorem exists_image_cut (hD : Dense D) (e : D ≃o E) (x : X) :
    ∃ y : Y, ∀ d : D, (e d).val ≤ y ↔ d.val ≤ x := by
  let S := (fun d : D ↦ (e d).val) '' {d : D | d.val ≤ x}
  have hne : S.Nonempty := by
    obtain ⟨a, ha⟩ := exists_lt x
    obtain ⟨b, hb, _, hbx⟩ := hD.exists_between ha
    exact ⟨_, ⟨b, hb⟩, hbx.le, rfl⟩
  have upper (d : D) (hd : x ≤ d.val) : (e d).val ∈ upperBounds S := by
    rintro _ ⟨c, hc, rfl⟩
    exact e.monotone (show c.val ≤ d.val from le_trans hc hd)
  have hb : BddAbove S := by
    obtain ⟨a, ha⟩ := exists_gt x
    obtain ⟨b, hb, hxb, _⟩ := hD.exists_between ha
    exact ⟨_, upper ⟨b, hb⟩ hxb.le⟩
  refine ⟨sSup S, fun d ↦ ⟨fun hd ↦ ?_, fun hd ↦ le_csSup hb ⟨d, hd, rfl⟩⟩⟩
  by_contra! hlt
  obtain ⟨b, h, hxb, hbd⟩ := hD.exists_between hlt
  have hlt' : (e ⟨b, h⟩).val < (e d).val := e.strictMono hbd
  exact hlt'.not_ge (hd.trans (csSup_le hne (upper ⟨b, h⟩ hxb.le)))

/-- An order isomorphism of dense suborders extends across their completions. -/
theorem exists_orderIso_extension (hD : Dense D) (hE : Dense E) (e : D ≃o E) :
    ∃ f : X ≃o Y, ∀ d : D, f d = (e d).val := by
  choose F hF using exists_image_cut hD e
  choose G hG using exists_image_cut hE e.symm
  have hc (x : X) (d : E) : d.val ≤ F x ↔ (e.symm d).val ≤ x := by
    simpa only [OrderIso.apply_symm_apply] using hF x (e.symm d)
  have hleft (x : X) : G (F x) = x := by
    have he (d : D) : d.val ≤ G (F x) ↔ d.val ≤ x := by
      simpa only [OrderIso.symm_apply_apply] using (hG (F x) (e d)).trans (hF x d)
    exact le_antisymm (le_of_dense_cut hD fun d ↦ (he d).mp)
      (le_of_dense_cut hD fun d ↦ (he d).mpr)
  have hright (y : Y) : F (G y) = y := by
    have he (d : E) : d.val ≤ F (G y) ↔ d.val ≤ y := (hc (G y) d).trans (hG y d)
    exact le_antisymm (le_of_dense_cut hE fun d ↦ (he d).mp)
      (le_of_dense_cut hE fun d ↦ (he d).mpr)
  have hle {x x' : X} : F x ≤ F x' ↔ x ≤ x' := by
    refine ⟨fun h ↦ le_of_dense_cut hD (fun d hd ↦ ?_),
      fun h ↦ le_of_dense_cut hE (fun d hd ↦ ?_)⟩
    · exact (hF _ d).mp (((hF _ d).mpr hd).trans h)
    exact (hc _ d).mpr (((hc _ d).mp hd).trans h)
  refine ⟨⟨⟨F, G, hleft, hright⟩, hle⟩, fun d ↦ ?_⟩
  change F d.val = (e d).val
  refine le_antisymm (le_of_dense_cut hE fun c hc' ↦ ?_) ((hF _ d).mpr le_rfl)
  exact (e.symm_apply_le).mp ((hc _ c).mp hc')

end Ordered

/-- An increasing bijection of dense real sets extends to a homeomorphism
of the line with the same uniform bound on displacement. -/
theorem exists_homeomorph_extension {D E : Set ℝ} (hD : Dense D) (hE : Dense E)
    (e : D ≃o E) {δ : ℝ} (he : ∀ d : D, dist (e d).val d.val ≤ δ) :
    ∃ f : ℝ ≃ₜ ℝ, (∀ x, dist (f x) x ≤ δ) ∧ ∀ x, x ∈ D ↔ f x ∈ E := by
  obtain ⟨g, hg⟩ := exists_orderIso_extension hD hE e
  let f := g.toHomeomorph
  have hf (x : ℝ) (hx : x ∈ D) : f x = (e ⟨x, hx⟩).val := hg ⟨x, hx⟩
  refine ⟨f, ?_, fun x ↦ ⟨fun hx ↦ (hf x hx).symm ▸ (e ⟨x, hx⟩).property, fun hx ↦ ?_⟩⟩
  · refine hD.induction (P := fun x ↦ dist (f x) x ≤ δ) ?_
      (isClosed_le (f.continuous.dist continuous_id) continuous_const)
    exact fun x hx ↦ by rw [hf x hx]; exact he _
  let y : E := ⟨f x, hx⟩
  have h : f (e.symm y).val = f x := by
    change g (e.symm y).val = y.val
    rw [hg, e.apply_symm_apply]
  exact (f.injective h) ▸ (e.symm y).property

end TopologyByExample.Banach
