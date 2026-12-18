/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeanoRecognition
public import Mathlib.Topology.Homotopy.Lifting
import TopologyByExample.Spaces.Circle

/-!
# Simple closed curves in monotone images

A lift through a covering map is constant on each connected fibre of the map
it lifts. Hence a lift obtained after precomposing with a monotone quotient
map descends to the quotient. In particular, all circle-valued maps on a
monotone quotient of a contractible space lift to the real line. In dimension
at most one, an embedded circle would give a retraction whose lift restricts
to a continuous injection of the circle into the line.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Topology

namespace TopologyByExample.MonotoneLight

variable {A Y : Type*} [TopologicalSpace A] [TopologicalSpace Y]

/-- A lift through a covering map descends through any quotient map with connected fibres. -/
theorem lift_of_monotone {E B : Type*} [TopologicalSpace E] [TopologicalSpace B]
    {q : E → B} (hq : IsCoveringMap q) {p : C(A, Y)} (hp : IsQuotientMap p)
    (hf : ∀ y : Y, IsPreconnected (p ⁻¹' {y})) (f : C(Y, B))
    (g : C(A, E)) (hg : ∀ a, q (g a) = f (p a)) :
    ∃ F : C(Y, E), ∀ y, q (F y) = f y := by
  have h : FactorsThrough g p := by
    intro a b hab
    refine hq.constOn_of_comp (hf (p b)) g.continuous.continuousOn ?_ hab rfl
    intro x (hx : p x = p b) x' (hx' : p x' = p b)
    rw [hg, hg, hx, hx']
  refine ⟨hp.lift g h, fun y ↦ ?_⟩
  obtain ⟨a, rfl⟩ := hp.surjective y
  exact (congrArg q (DFunLike.congr_fun (hp.lift_comp g h) a)).trans (hg a)

variable [CompactSpace A] [T2Space Y] [DimAtMostOneSpace Y]

/-- A compact space whose circle-valued maps all lift to the real line has no monotone
Hausdorff image of dimension at most one containing a simple closed curve. -/
theorem noSimpleClosedCurve_of_monotone_lifts (p : C(A, Y)) (hp : Surjective p)
    (hf : ∀ y : Y, IsPreconnected (p ⁻¹' {y}))
    (hl : ∀ f : C(A, Circle), ∃ g : C(A, ℝ), ∀ a, Circle.exp (g a) = f a) :
    NoSimpleClosedCurve Y := by
  have : CompactSpace Y := hp.compactSpace p.continuous
  intro e he
  obtain ⟨r, hr⟩ := PolishSpaces.circle_extension (e.continuous.isClosedEmbedding he)
    (ContinuousMap.id Circle)
  obtain ⟨g, hg⟩ := hl (r.comp p)
  obtain ⟨F, hF⟩ := lift_of_monotone Circle.isCoveringMap_exp
    (.of_surjective_continuous hp p.continuous) hf r g hg
  refine Circle.not_injective_of_continuous (F ∘ e) (F.continuous.comp e.continuous) ?_
  exact LeftInverse.injective (g := Circle.exp) fun z ↦ (hF (e z)).trans (hr z)

/-- A monotone Hausdorff image of a compact contractible space contains no simple closed
curve if its covering dimension is at most one. -/
theorem noSimpleClosedCurve_of_monotone [ContractibleSpace A]
    (p : C(A, Y)) (hp : Surjective p) (hf : ∀ y : Y, IsPreconnected (p ⁻¹' {y})) :
    NoSimpleClosedCurve Y := by
  refine noSimpleClosedCurve_of_monotone_lifts p hp hf fun f ↦ ?_
  have h : f.Nullhomotopic := (id_nullhomotopic A).comp_right f
  obtain ⟨z, hz⟩ := h
  obtain ⟨H⟩ := hz.symm
  obtain ⟨t, ht⟩ := Circle.exp_surjective z
  have h₀ (a : A) : H.toContinuousMap (0, a) = Circle.exp (ContinuousMap.const A t a) :=
    (H.apply_zero a).trans ht.symm
  let G := Circle.isCoveringMap_exp.liftHomotopy H.toContinuousMap (ContinuousMap.const A t) h₀
  refine ⟨⟨fun a ↦ G (1, a), G.continuous.comp (continuous_const.prodMk continuous_id)⟩, ?_⟩
  intro a
  exact (congrFun (Circle.isCoveringMap_exp.liftHomotopy_lifts _ _ h₀) (1, a)).trans
    (H.apply_one a)

/-- The same conclusion holds for a simply connected, locally path connected domain. -/
theorem noSimpleClosedCurve_of_monotone_simplyConnected
    [SimplyConnectedSpace A] [LocallyPathConnectedSpace A]
    (p : C(A, Y)) (hp : Surjective p) (hf : ∀ y : Y, IsPreconnected (p ⁻¹' {y})) :
    NoSimpleClosedCurve Y := by
  refine noSimpleClosedCurve_of_monotone_lifts p hp hf fun f ↦ ?_
  obtain ⟨a⟩ := (inferInstance : Nonempty A)
  obtain ⟨t, ht⟩ := Circle.exp_surjective (f a)
  obtain ⟨g, ⟨-, hg⟩, -⟩ := Circle.isCoveringMap_exp.existsUnique_continuousMap_lifts f a t ht
  exact ⟨g, congrFun hg⟩

end TopologyByExample.MonotoneLight
