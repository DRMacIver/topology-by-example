/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedArc.Tube
public import TopologyByExample.Theorems.OrderedArc.Panel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Products of isotopies with time-ordered supports

For a changed point, the first and last changes determine two
times in increasing order. A new fixed point of the corrected
map would require the opposite strict order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.OrderedArc

open scoped unitInterval
open Crossing

variable {X : Type} [MetricSpace X] {V : Set (I × X)} {J K : Isotopy X} {a b : I}

/-- On a point moved by the product, the two extreme times at
which its trajectory changes are in order and at most the cutoff. -/
def Tagged (V : Set (I × X)) (a : I) (J : Isotopy X) : Prop :=
  ∀ v x, J.map v x ≠ x → ∃ t u : I, t ≤ u ∧ u ≤ a ∧ (t, x) ∈ V ∧ (u, J.map v x) ∈ V

theorem Tagged.trans (hj : Tagged V a J) (hab : a ≤ b) {S : Set X}
    (hk : Supported K S) (hs : ∀ x ∈ S, (a, x) ∈ V) :
    Tagged V b (J.trans K) := by
  have hstat (v) (x) (hx : x ∉ S) : K.map v x = x := by
    obtain ⟨_, _, hC, hK⟩ := hk
    exact hK v x (fun hm ↦ hx (hC hm))
  intro v x hne
  change K.map v (J.map v x) ≠ x at hne
  by_cases h : K.map v (J.map v x) = J.map v x
  · obtain ⟨t, u, htu, hua, ht, hu⟩ := hj v x (fun h' ↦ hne (h.trans h'))
    exact ⟨t, u, htu, hua.trans hab, ht, by
      change (u, K.map v (J.map v x)) ∈ V
      rwa [h]⟩
  have hx : J.map v x ∈ S := Classical.byContradiction fun h' ↦ h (hstat v _ h')
  have hy : K.map v (J.map v x) ∈ S := Classical.byContradiction fun h' ↦
    h ((K.map v).injective (hstat v _ h'))
  by_cases h' : J.map v x = x
  · exact ⟨a, a, le_rfl, hab, hs x (h' ▸ hx), hs _ hy⟩
  obtain ⟨t, u, htu, hua, ht, _⟩ := hj v x h'
  exact ⟨t, a, htu.trans hua, hab, ht, hs _ hy⟩

/-- Each stage of the correction preserves exactly the fixed points, with
the original germs, including at boundary points of the open patch. -/
theorem Tagged.preserves {f : X → X} (hj : Tagged V a J)
    (hs : Supported J (Prod.snd '' V)) (hf : OrderedBy f V) :
    (∀ v x, J.map v (f x) = x ↔ f x = x) ∧
      ∀ x, f x = x → ∀ᶠ y in 𝓝 x, ∀ v, J.map v y = y := by
  have hfix (x) (hx : f x = x) : x ∉ Prod.snd '' V := by
    rintro ⟨p, hp, rfl⟩
    exact lt_irrefl _ (hf p hp p hp hx)
  obtain ⟨C, hc, hC, hJ⟩ := hs
  refine ⟨fun v x ↦ ⟨fun h ↦ ?_, fun hx ↦ (congrArg (J.map v) hx).trans
    (hJ v _ fun h ↦ hfix _ hx (hC h))⟩, fun x hx ↦ ?_⟩
  · by_contra hn
    obtain ⟨t, u, htu, _, ht, hu⟩ := hj v (f x) (fun h' ↦ hn (h'.symm.trans h))
    rw [h] at hu
    exact htu.not_gt (hf _ hu _ ht rfl)
  have hx' : x ∈ Cᶜ := fun h ↦ hfix x hx (hC h)
  filter_upwards [hc.isClosed.isOpen_compl.mem_nhds hx'] with y hy
  exact fun v ↦ hJ v y hy

assert_standard_axioms Tagged.preserves

end TopologyByExample.FixedPointIndex.OrderedArc
