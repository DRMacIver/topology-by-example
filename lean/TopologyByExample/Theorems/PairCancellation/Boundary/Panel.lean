/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Boundary.Shrink
public import TopologyByExample.Theorems.FixedPointPanelContact.Realize
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Moving the image of one side into a prescribed open set

The heights are measured before applying the homeomorphism.
The postcomposition moves the image of the initial edge over
a trimmed panel. Extra chart arcs can be protected throughout
the change.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Boundary

open Crossing PanelContact

local notation "V" => ℝ × ℝ × ℝ

/-- A panel in the domain and protected arcs. The part of the
strip actually traversed lies strictly below the upper edge. -/
structure Side {X : Type} [MetricSpace X] (f : X ≃ₜ X) (e : V → X)
    (a b : ℝ) (l : ℝ → ℝ) (M U : Set X) : Prop where
  /-- Ambient coordinates in the domain. -/
  chart : IsOpenEmbedding e
  /-- Positive length of the interval. -/
  lt : a < b
  /-- The height varies continuously. -/
  cont : Continuous l
  /-- The panel joins the edges. -/
  heights : Heights a b 0 l
  /-- The edges are separate except at their ends. -/
  pos : ∀ s ∈ Ioo a b, 0 < l s
  /-- The protected set is on finitely many chart lines. -/
  axes : Axes M
  /-- The initial edge also lies on a chart line. -/
  bottom : Axes (edge e a b 0)
  /-- Initial separation for the panel construction. -/
  lower : Disjoint (f '' edge e a b 0) (edge e a b 0 ∪ M)
  /-- The patch for both adjustments. -/
  region : IsOpen U
  /-- The patch contains no fixed points. -/
  free : ∀ x ∈ U, f x ≠ x
  /-- Every possible trimmed panel is available. -/
  inside : ∀ s ∈ Ioo a b, ∀ z ∈ Ico (0 : ℝ) (l s), f (e (s, 0, z)) ∈ U
  /-- The protected arcs are off the active part of the panel. -/
  clear : ∀ s ∈ Ioo a b, ∀ z ∈ Ico (0 : ℝ) (l s), e (s, 0, z) ∉ M

namespace Side

variable {X : Type} [MetricSpace X] {e : V → X} {f : X ≃ₜ X}
  {a b c d : ℝ} {l r : ℝ → ℝ} {M U K : Set X}

/-- Portions of the bottom edge left in place on the two end collars. -/
def tails (e : V → X) (a b c d : ℝ) : Set X :=
  (fun s : ℝ ↦ e (s, 0)) '' (Icc a b \ Ioo c d)

private theorem panel (h : Side f e a b l M U)
    (hr : Heights c d 0 r) (hi : Icc c d ⊆ Ioo a b)
    (hsub : ∀ s ∈ Icc c d, r s < l s)
    (hup : ∀ s ∈ Icc a b, f (e (s, 0, r s)) ∉ edge e a b 0 ∪ M) :
    Clear f U (edge e a b 0 ∪ M) (f '' (tails e a b c d ∪ M)) (f ∘ e) c d 0 r := by
  have hj := hi.trans Ioo_subset_Icc_self
  have ht : IsCompact (tails e a b c d) :=
    (isCompact_Icc.diff isOpen_Ioo).image (by have := h.chart.continuous; fun_prop)
  have ha := h.bottom.union h.axes
  refine ⟨⟨hr, f.isOpenEmbedding.comp h.chart, h.region, h.free, ha.compact,
    (ht.union h.axes.compact).image f.continuous, ?_, ?_, ?_⟩, ha, ?_, ?_⟩
  · apply Subset.antisymm
    · rintro _ ⟨_, (⟨s, hs, rfl⟩ | hx), rfl⟩
      · by_cases hu : s ∈ Ioo c d
        · exact Or.inl ⟨s, Ioo_subset_Icc_self hu, rfl⟩
        exact Or.inr ⟨_, Or.inl ⟨s, ⟨hs, hu⟩, rfl⟩, rfl⟩
      exact Or.inr ⟨_, Or.inr hx, rfl⟩
    rintro _ (⟨s, hs, rfl⟩ | ⟨_, (⟨s, hs, rfl⟩ | hx), rfl⟩)
    · exact ⟨_, Or.inl ⟨s, hj hs, rfl⟩, rfl⟩
    · exact ⟨_, Or.inl ⟨s, hs.1, rfl⟩, rfl⟩
    exact ⟨_, Or.inr hx, rfl⟩
  · rintro _ ⟨s, hs, z, hz, rfl⟩
    exact h.inside s (hi hs) z ⟨hz.1, hz.2.trans_lt (hsub s hs)⟩
  · intro s hs hlt z hz
    have hsd : s ∈ Ioo c d := by
      refine ⟨hs.1.lt_of_ne ?_, hs.2.lt_of_ne ?_⟩
      · rintro rfl
        exact hlt.ne hr.left
      rintro rfl
      exact hlt.ne hr.right
    rintro ⟨x, hx, heq⟩
    obtain rfl : x = e (s, 0, z) := f.injective heq
    rcases hx with ⟨u, hu, he⟩ | hm
    · have he' : u = s := congrArg Prod.fst (h.chart.injective he)
      exact hu.2 (he'.symm ▸ hsd)
    exact h.clear s (hi hs) z ⟨hz.1, hz.2.trans_lt (hsub s hs)⟩ hm
  · exact fun s hs ↦ disjoint_left.mp h.lower ⟨_, ⟨s, hj hs, rfl⟩, rfl⟩
  exact fun s hs ↦ hup s (hj hs)

/-- Move the lower edge off a compact set while keeping the given
values on all the protected arcs. -/
theorem realize [CompactSpace X] (h : Side f e a b l M U)
    (hk : IsCompact K) (hc : edge e a b 0 ∪ M ⊆ K)
    (hu : Disjoint (f '' edge e a b l) K) :
    ∃ P Q : Isotopy X, Supported P U ∧ Supported Q U ∧
      (∀ x, Q.map 1 (f (P.map 1 x)) = x ↔ f x = x) ∧
      EqOn (P.map 1) id (edge e a b 0 ∪ M) ∧ EqOn (Q.map 1) id (f '' M) ∧
      Disjoint (Q.map 1 '' (f '' edge e a b 0)) K := by
  obtain ⟨c, d, r, hr, hi, hsub, hout, hupper⟩ :=
    shrink (f.continuous.comp h.chart.continuous) h.lt h.cont h.heights h.pos
      hk.isClosed.isOpen_compl fun s hs ↦ disjoint_left.mp hu ⟨_, ⟨s, hs, rfl⟩, rfl⟩
  have H := h.panel hr hi hsub fun s hs hx ↦ hupper s hs (hc hx)
  obtain ⟨P, Q, hP, hQ, hf, hpre, hpost, he⟩ := H.realize
  refine ⟨P, Q, hP, hQ, hf, hpre, hpost.mono (image_mono subset_union_right),
    disjoint_left.mpr ?_⟩
  rintro _ ⟨_, ⟨_, ⟨s, hs, rfl⟩, rfl⟩, rfl⟩
  by_cases ht : s ∈ Ioo c d
  · change Q.map 1 ((f ∘ e) (s, 0, (0 : ℝ → ℝ) s)) ∉ K
    rw [he s (Ioo_subset_Icc_self ht)]
    exact hupper s hs
  have hm : f (e (s, 0)) ∈ f '' (tails e a b c d ∪ M) :=
    ⟨_, Or.inl ⟨s, ⟨hs, ht⟩, rfl⟩, rfl⟩
  change Q.map 1 (f (e (s, 0))) ∉ K
  rw [hpost hm]
  have hv := hupper s hs
  rw [hout s hs ht] at hv
  exact hv

end Side

assert_standard_axioms Side.realize

end Boundary

end TopologyByExample.FixedPointIndex.Cancellation.Three
