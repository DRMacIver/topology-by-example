/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteComponents
public import TopologyByExample.Theorems.LeafBundle027
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Homotopy groups of weak Hausdorff spaces without simple closed curves

A based cube has Hausdorff image because the cube is compact Hausdorff and
the target is weak Hausdorff. The image inherits the absence of simple closed
curves, so the Hausdorff case gives a contraction of the based cube in its
image relative to the boundary. Composing with the inclusion gives the
required contraction in the original space.

The same argument on small loops yields semilocal simple connectivity.
This property transfers along a homotopy equivalence by injectivity on
fundamental groups.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DendriteCriteria

variable {X : Type*} [TopologicalSpace X] [WeakHausdorffSpace X]

/-- Every positive homotopy group of a weak Hausdorff space without a circle is trivial. -/
theorem homotopy_of_weak_no_circle (h : NoSimpleClosedCurve X) (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  have trivial (f : GenLoop (Fin n) X x) : GenLoop.Homotopic f GenLoop.const := by
    have : T2Space (range f.val) := CompactTests.t2_range_of_weakHausdorff f.val.continuous
    let i := ContinuousMap.subtypeVal (range f.val)
    have hi : NoSimpleClosedCurve (range f.val) :=
      fun e he ↦ h (i.comp e) (Subtype.val_injective.comp he)
    let y : range f.val := ⟨x, 0, f.property _ ⟨⟨0, hn⟩, Or.inl rfl⟩⟩
    let g : GenLoop (Fin n) (range f.val) y :=
      ⟨⟨_, f.val.continuous.rangeFactorization⟩, fun t ht ↦ Subtype.ext (f.property t ht)⟩
    have hg : GenLoop.Homotopic g GenLoop.const :=
      Quotient.exact ((hi.subsingleton_homotopyGroup y n hn).elim ⟦g⟧ ⟦GenLoop.const⟧)
    exact ContinuousMap.HomotopicRel.comp_continuousMap hg i
  exact ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦
    Quotient.sound ((trivial p).trans (trivial q).symm)⟩

/-- The fundamental group at each point is trivial. -/
theorem trivial_pi_of_weak_no_circle (h : NoSimpleClosedCurve X) (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  have := homotopy_of_weak_no_circle h x 1 one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).symm.injective.subsingleton

/-- A weak Hausdorff space without a simple closed curve has finite fundamental groups. -/
theorem finite_pi_of_weak_no_circle (h : NoSimpleClosedCurve X) :
    FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := trivial_pi_of_weak_no_circle h x; infer_instance⟩

/-- A weak Hausdorff space without a simple closed curve is aspherical. -/
theorem aspherical_of_weak_no_circle (h : NoSimpleClosedCurve X) : AsphericalSpace X :=
  ⟨fun x n hn ↦ homotopy_of_weak_no_circle h x n (by omega)⟩

/-- A neighbourhood without simple closed curves at each point of a weak Hausdorff
space suffices for semilocal simple connectivity. -/
theorem semiSimple_of_weak_local_no_circle (h : ∀ x : X, ∃ U ∈ 𝓝 x, NoSimpleClosedCurve U) :
    LocalHomotopy.SemiSimple X := by
  intro x
  obtain ⟨U, hu, hn⟩ := h x
  refine ⟨U, hu, fun p hp ↦ ?_⟩
  have : T2Space (range p) := CompactTests.t2_range_of_weakHausdorff p.continuous
  have hs : range p ⊆ U := range_subset_iff.mpr hp
  have hi : NoSimpleClosedCurve (range p) :=
    fun e he ↦ hn ((ContinuousMap.inclusion hs).comp e) ((inclusion_injective hs).comp he)
  let y : range p := ⟨x, 0, p.source⟩
  let q := LocalHomotopy.liftLoop p y.property (fun t ↦ mem_range_self t)
  have he := (hi.subsingleton_fundamentalGroup y).elim (.of ⟦q⟧) 1
  exact LocalHomotopy.loop_map q p (ContinuousMap.subtypeVal (range p)) rfl
    (Quotient.exact (congrArg CategoryTheory.End.asHom he)) (fun _ ↦ rfl)

/-- Pulling a neighbourhood back along a homotopy equivalence preserves the
condition that its based loops contract in the ambient space. -/
theorem semiSimple_of_homotopyEquiv {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (h : LocalHomotopy.SemiSimple Y) :
    LocalHomotopy.SemiSimple X := by
  intro x
  obtain ⟨U, hu, hc⟩ := h (e x)
  refine ⟨_, e.toFun.continuous.continuousAt.preimage_mem_nhds hu, fun p hp ↦ ?_⟩
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
  have he : (⟦p⟧ : Path.Homotopic.Quotient x x) = ⟦Path.refl x⟧ := by
    apply E.fullyFaithfulFunctor.map_injective
      (X := FundamentalGroupoid.mk x) (Y := FundamentalGroupoid.mk x)
    exact Quotient.sound (hc (p.map e.toFun.continuous) hp)
  exact Quotient.exact he

end TopologyByExample.DendriteCriteria
