/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExpandingMatches
import TopologyByExample.Theorems.ClosedMatchings

/-!
# Conjugacy and local product structure from unique orbit matching

A closed orbit matching between compact sets gives a homeomorphism.
Uniqueness forces it to intertwine the forward maps. Over compact
parameter sets the same argument yields joint continuity, with
the parameter unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {f g : X → X} {A B : Set X} {δ : ℝ}

namespace UniqueOrbitMatching

/-- Uniqueness determines the image after advancing both dynamics. -/
theorem map_eq (h : UniqueOrbitMatching f g A B δ) {x y z : X}
    (hf : MapsTo f A A) (hg : MapsTo g B B) (hx : x ∈ A) (hy : y ∈ B) (hz : z ∈ B)
    (hxy : CloseOrbits f g δ x y) (hxz : CloseOrbits f g δ (f x) z) :
    z = g y :=
  (h.1 _ (hf hx)).unique ⟨hz, hxz⟩ ⟨hg hy, hxy.map⟩

/-- A unique matching of orbits between compact sets gives a
homeomorphism realising the matching. -/
theorem exists_homeomorph (h : UniqueOrbitMatching f g A B δ)
    (ha : IsCompact A) (hb : IsCompact B) (hf : Continuous f) (hg : Continuous g) :
    ∃ e : A ≃ₜ B, ∀ x, CloseOrbits f g δ x.val (e x).val := by
  have := isCompact_iff_compactSpace.mp ha
  have := isCompact_iff_compactSpace.mp hb
  refine exists_homeomorph_of_closed_matching
    (R := fun x : A ↦ fun y : B ↦ CloseOrbits f g δ x.val y.val) ?_ ?_ ?_
  · simp only [CloseOrbits, ofPred_forall]
    refine isClosed_iInter fun n ↦ isClosed_le ?_ continuous_const
    exact ((hf.iterate n).comp (continuous_subtypeVal.comp continuous_fst)).dist
      ((hg.iterate n).comp (continuous_subtypeVal.comp continuous_snd))
  · intro x
    obtain ⟨y, ⟨hy, hxy⟩, hu⟩ := h.1 _ x.property
    exact ⟨⟨y, hy⟩, hxy, fun z hz ↦ Subtype.ext (hu _ ⟨z.property, hz⟩)⟩
  · intro y
    obtain ⟨x, ⟨hx, hxy⟩, hu⟩ := h.2 _ y.property
    exact ⟨⟨x, hx⟩, hxy, fun z hz ↦ Subtype.ext (hu _ ⟨z.property, hz⟩)⟩

/-- The matching intertwines the maps. -/
theorem exists_conjugacy (h : UniqueOrbitMatching f g A B δ)
    (ha : IsCompact A) (hb : IsCompact B) (hf : Continuous f) (hg : Continuous g)
    (hfa : MapsTo f A A) (hgb : MapsTo g B B) :
    ∃ e : A ≃ₜ B, Semiconj e (hfa.restrict f A A) (hgb.restrict g B B) ∧
      ∀ x, CloseOrbits f g δ x.val (e x).val := by
  obtain ⟨e, he⟩ := h.exists_homeomorph ha hb hf hg
  refine ⟨e, ?_, he⟩
  intro x
  apply Subtype.ext
  exact h.map_eq hfa hgb x.property (e x).property (e _).property (he x)
    (he (hfa.restrict f A A x))

end UniqueOrbitMatching

variable {P : Type*} [TopologicalSpace P] [T2Space P] {K : P → NonemptyCompacts X}
  {a : P} {F : P → X → X} {D : Set P}

/-- If a continuous family of compact sets admits a common matching
radius over a compact set of parameters, its graph there is a
product by a parameter-preserving homeomorphism matching orbits. -/
theorem exists_homeomorph_graph_of_uniqueOrbitMatching (hd : IsCompact D)
    (hf : Continuous (uncurry F)) (hk : ContinuousOn K D)
    (h : ∀ b ∈ D, UniqueOrbitMatching (F a) (F b) (K a) (K b) δ) :
    ∃ e : (D × ↥(K a : Set X)) ≃ₜ {p : P × X | p.1 ∈ D ∧ p.2 ∈ K p.1},
      ∀ x, (e x).val.1 = x.1.val ∧
        CloseOrbits (F a) (F (e x).val.1) δ x.2.val (e x).val.2 := by
  let S := {p : P × X | p.1 ∈ D ∧ p.2 ∈ K p.1}
  let T := ↥D × ↥(K a : Set X)
  have : CompactSpace S := isCompact_iff_compactSpace.mp (isCompact_graph_nonemptyCompacts hd hk)
  have := isCompact_iff_compactSpace.mp hd
  have := isCompact_iff_compactSpace.mp (K a).isCompact
  refine exists_homeomorph_of_closed_matching (R := fun x : T ↦ fun y : S ↦
    y.val.1 = x.1.val ∧ CloseOrbits (F a) (F y.val.1) δ x.2.val y.val.2) ?_ ?_ ?_
  · have h₁ : Continuous (fun p : T × S ↦ p.2.val) := continuous_subtypeVal.comp continuous_snd
    have h₂ : Continuous (fun p : T × S ↦ p.1.1.val) :=
      continuous_subtypeVal.comp continuous_fst.fst
    exact (isClosed_eq h₁.fst h₂).inter (isClosed_closeOrbits hf continuous_const h₁.fst
      (continuous_subtypeVal.comp continuous_fst.snd) h₁.snd _)
  · rintro ⟨⟨b, hb⟩, x⟩
    obtain ⟨y, ⟨hy, hxy⟩, hu⟩ := (h _ hb).1 _ x.property
    refine ⟨⟨(b, y), hb, hy⟩, ⟨rfl, hxy⟩, ?_⟩
    rintro ⟨⟨d, z⟩, hd, hz⟩ ⟨hd', hxz⟩
    change d = b at hd'
    subst d
    exact Subtype.ext (Prod.ext rfl (hu _ ⟨hz, hxz⟩))
  · rintro ⟨⟨b, y⟩, hb, hy⟩
    obtain ⟨x, ⟨hx, hxy⟩, hu⟩ := (h _ hb).2 _ hy
    refine ⟨(⟨b, hb⟩, ⟨x, hx⟩), ⟨rfl, hxy⟩, ?_⟩
    rintro ⟨d, z⟩ ⟨hbd, hzy⟩
    exact Prod.ext (Subtype.ext hbd.symm) (Subtype.ext (hu _ ⟨z.property, hzy⟩))

end TopologyByExample
