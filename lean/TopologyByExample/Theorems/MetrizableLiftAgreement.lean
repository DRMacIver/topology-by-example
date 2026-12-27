/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAlgebra
public import TopologyByExample.Theorems.MetrizableLiftGroups
public import TopologyByExample.Theorems.MetrizableLiftHomology
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Relative lifting and algebraic comparisons

A quotient map lifting closed pairs of metrizable spaces preserves and
reflects the connectedness, homotopy and homology properties in
`AlgebraicAgreement`. For a sequential target, lifting convergent sequences
at prescribed limits ensures that even an arbitrary map with the lifting
property is open. For small metrizable spaces a surjection with the property
is itself a homotopy equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample

universe u

/-- Path connectedness allowing the empty space also agrees. -/
theorem AlgebraicAgreement.pathPreconnected {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (h : AlgebraicAgreement X Y) :
    PathPreconnectedSpace X ↔ PathPreconnectedSpace Y := by
  rw [pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace,
    pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace]
  exact or_congr h.empty h.paths

namespace LiftsMetrizablePairs

section

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : C(X, Y)} (hf : LiftsMetrizablePairs f)

include hf

/-- A convergent sequence lifts with a prescribed limit. -/
theorem sequence {x : X} {s : ℕ → Y} (h : Tendsto s atTop (𝓝 (f x))) :
    ∃ t : ℕ → X, Tendsto t atTop (𝓝 x) ∧ ∀ n, f (t n) = s n := by
  have : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  let g := OnePoint.continuousMapMkNat s (f x) h
  obtain ⟨u, hu, he, ha⟩ := hf (isClosed_singleton (x := (OnePoint.infty : OnePoint ℕ)))
    g.continuous (continuousOn_const (c := x)) (by rintro _ rfl; rfl)
  have hm : u OnePoint.infty = x := ha rfl
  refine ⟨fun n : ℕ ↦ u n, ?_, fun n ↦ he n⟩
  rw [← hm]
  exact (OnePoint.continuous_iff_from_nat u).mp hu

/-- In a sequential target, relative lifting forces the map to be open. -/
theorem isOpenMap [SequentialSpace Y] : IsOpenMap f := by
  intro U hU
  apply isClosed_compl_iff.mp
  apply IsSeqClosed.isClosed
  rintro s _ hs h ⟨x, hx, rfl⟩
  obtain ⟨t, ht, he⟩ := hf.sequence h
  obtain ⟨n, hn⟩ := (ht.eventually (hU.eventually_mem hx)).exists
  exact hs n ⟨t n, hn, he n⟩

/-- For small metrizable spaces a surjection lifting metrizable pairs has
a continuous right inverse which is also a homotopy inverse. -/
theorem exists_section [Small.{0} X] [Small.{0} Y] [MetrizableSpace X] [MetrizableSpace Y]
    (hs : Function.Surjective f) :
    ∃ g : C(Y, X), f.comp g = ContinuousMap.id Y ∧
      (g.comp f).Homotopic (ContinuousMap.id X) := by
  obtain ⟨g, hg⟩ := hf.liftMap hs (ContinuousMap.id Y)
  refine ⟨g, hg, hf.homotopic ?_⟩
  rw [← ContinuousMap.comp_assoc, hg]
  exact .refl _

/-- The homotopy equivalence induced by relative lifting between small
metrizable spaces. -/
noncomputable def homotopyEquiv [Small.{0} X] [Small.{0} Y]
    [MetrizableSpace X] [MetrizableSpace Y] (hs : Function.Surjective f) :
    ContinuousMap.HomotopyEquiv X Y where
  toFun := f
  invFun := (hf.exists_section hs).choose
  left_inv := (hf.exists_section hs).choose_spec.2
  right_inv := by rw [(hf.exists_section hs).choose_spec.1]

end

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : C(X, Y)} (hf : LiftsMetrizablePairs f)

include hf

/-- A quotient map lifting metrizable pairs preserves and reflects
connectedness, homotopy group properties and homology properties. -/
theorem agreement (hq : IsQuotientMap f) : AlgebraicAgreement X Y := by
  refine AlgebraicAgreement.of_quotient f hq ?_
    (fun x n ↦ hf.homotopyGroupMap_bijective (Fin (n + 1)) x)
    (hf.isIso_singularHomologyMap hq.surjective ℤ)
    (hf.isIso_singularHomologyMap hq.surjective ℚ)
  rintro x y ⟨p⟩
  obtain ⟨q, -⟩ := hf.path p
  exact ⟨q⟩

/-- For a sequential target, surjectivity suffices in the comparison theorem. -/
theorem agreement_of_sequential [SequentialSpace Y] (hs : Function.Surjective f) :
    AlgebraicAgreement X Y :=
  hf.agreement (hf.isOpenMap.isQuotientMap f.continuous hs)

end LiftsMetrizablePairs

end TopologyByExample
