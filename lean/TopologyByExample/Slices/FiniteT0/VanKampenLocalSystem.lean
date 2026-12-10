/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Lifting
public import TopologyByExample.Slices.FiniteT0.VanKampen

/-!
# Monodromy of locally constant transition functions

Open sets with discrete group-valued transition functions define a covering space.
A path in a single chart lifts with constant local fiber coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set Topology unitInterval

namespace TopologyByExample.FinitePoset

universe u v w

/-- A discrete group-valued transition system for an open cover, with chart
coordinates changed by left multiplication. -/
structure DiscreteTransitionSystem (X : Type u) [TopologicalSpace X] (ι : Type v)
    (G : Type w) [Group G] [TopologicalSpace G] [DiscreteTopology G] where
  /-- The indexed open subsets of the base space. -/
  chart : ι → Set X
  open_chart : ∀ i, IsOpen (chart i)
  /-- A chart containing each point, used for the preferred local coordinate. -/
  index : X → ι
  mem_chart_index : ∀ x, x ∈ chart (index x)
  /-- The left multiplier for changing from the first chart to the second. -/
  transition : ι → ι → X → G
  transition_self : ∀ i x, x ∈ chart i → transition i i x = 1
  continuousOn_transition : ∀ i j, ContinuousOn (transition i j) (chart i ∩ chart j)
  transition_comp : ∀ i j k x, x ∈ chart i ∩ chart j ∩ chart k →
    transition j k x * transition i j x = transition i k x

namespace DiscreteTransitionSystem

variable {X : Type u} [TopologicalSpace X] {ι : Type v} {G : Type w} [Group G]
  [TopologicalSpace G] [DiscreteTopology G] (T : DiscreteTransitionSystem X ι G)

/-- The associated bundle with regular fiber. -/
def bundle : FiberBundleCore ι X G where
  baseSet := T.chart
  isOpen_baseSet := T.open_chart
  indexAt := T.index
  mem_baseSet_at := T.mem_chart_index
  coordChange i j x g := T.transition i j x * g
  coordChange_self i x hx g := by rw [T.transition_self i x hx, one_mul]
  continuousOn_coordChange i j := by
    have hmul : Continuous (fun p : G × G ↦ p.1 * p.2) := continuous_of_discreteTopology
    have hp : MapsTo (Prod.fst : X × G → X) ((T.chart i ∩ T.chart j) ×ˢ univ)
        (T.chart i ∩ T.chart j) := fun _ hp ↦ hp.1
    exact hmul.comp_continuousOn (((T.continuousOn_transition i j).comp
      continuous_fst.continuousOn hp).prodMk continuous_snd.continuousOn)
  coordChange_comp i j k x hx g := by rw [← mul_assoc, T.transition_comp i j k x hx]

/-- The transition bundle with discrete fiber is a covering space. -/
theorem isCoveringMap_bundle : IsCoveringMap T.bundle.proj :=
  FiberBundle.isCoveringMap

/-- The projection fiber over a point is identified with the regular fiber. -/
def fiberEquiv (x : X) : (T.bundle.proj ⁻¹' {x}) ≃ G where
  toFun e := e.val.snd
  invFun g := ⟨⟨x, g⟩, rfl⟩
  left_inv := by
    rintro ⟨⟨y, g⟩, hy⟩
    have : y = x := hy
    subst y
    rfl
  right_inv _ := rfl

/-- The expression of path transport in the preferred fiber coordinates. -/
noncomputable def transport {x y : X} (γ : Path.Homotopic.Quotient x y) (g : G) : G :=
  T.fiberEquiv y (T.isCoveringMap_bundle.monodromy γ ((T.fiberEquiv x).symm g))

/-- Transport along the identity is the identity. -/
@[simp]
theorem transport_refl (x : X) (g : G) : T.transport (.refl x) g = g := by
  simp [transport, IsCoveringMap.monodromy_refl]

/-- Transport of a concatenation is composition of transports. -/
theorem transport_trans {x y z : X} (γ : Path.Homotopic.Quotient x y)
    (δ : Path.Homotopic.Quotient y z) (g : G) :
    T.transport (γ.trans δ) g = T.transport δ (T.transport γ g) := by
  simp [transport, IsCoveringMap.monodromy_trans_apply]

/-- Transport along a path within a chart changes only the coordinates at its endpoints. -/
theorem transport_of_range_subset_chart {x y : X} (γ : Path x y) (i : ι)
    (hγ : range γ ⊆ T.chart i) (g : G) :
    T.transport (Path.Homotopic.Quotient.mk γ) g =
      T.transition i (T.index y) y * (T.transition (T.index x) i x * g) := by
  let L := T.bundle.localTriv i
  let f : I → X × G := fun t ↦ (γ t, T.transition (T.index x) i x * g)
  have hf : Continuous f := γ.continuous.prodMk continuous_const
  have htarget : ∀ t, f t ∈ L.target := by
    intro t
    rw [L.target_eq]
    exact ⟨hγ (mem_range_self t), mem_univ _⟩
  let Γ : C(I, T.bundle.TotalSpace) := ⟨L.toPartialEquiv.symm ∘ f,
    L.continuousOn_invFun.comp_continuous hf htarget⟩
  have hΓ : T.bundle.proj ∘ Γ = γ.toContinuousMap := rfl
  have hΓ₀ : Γ 0 = ((T.fiberEquiv x).symm g).val := by
    have hx : x ∈ T.chart i := hγ ⟨0, γ.source⟩
    have hcomp := T.transition_comp (T.index x) i (T.index x) x
      ⟨⟨T.mem_chart_index x, hx⟩, T.mem_chart_index x⟩
    change (⟨γ 0, T.transition i (T.index (γ 0)) (γ 0) *
      (T.transition (T.index x) i x * g)⟩ : T.bundle.TotalSpace) = ⟨x, g⟩
    simp only [γ.source, ← mul_assoc, hcomp, T.transition_self _ _ (T.mem_chart_index x),
      one_mul]
    exact congrArg (fun b ↦ (⟨b, g⟩ : T.bundle.TotalSpace)) γ.source
  change (T.isCoveringMap_bundle.monodromy (Path.Homotopic.Quotient.mk γ)
    ((T.fiberEquiv x).symm g)).val.snd = _
  rw [T.isCoveringMap_bundle.monodromy_eq_apply_one hΓ hΓ₀]
  change T.transition i (T.index (γ 1)) (γ 1) * _ = _
  rw [γ.target]

/-- Transport acts by left multiplication on the regular fiber. -/
theorem transport_eq_mul {x y : X} (γ : Path.Homotopic.Quotient x y) (g : G) :
    T.transport γ g = T.transport γ 1 * g := by
  have hU : (⋃ i, T.chart i) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨T.index x, T.mem_chart_index x⟩
  refine fundamentalGroupoid_openCover_induction T.chart T.open_chart hU
    (P := fun {x y} (f : x ⟶ y) ↦ ∀ g : G, T.transport f g = T.transport f 1 * g)
    ?_ ?_ ?_ (f := FundamentalGroupoid.fromPath γ) g
  · intro x g
    change T.transport (.refl x.as) g = T.transport (.refl x.as) 1 * g
    simp
  · intro x y z f g hf hg a
    rw [FundamentalGroupoid.comp_eq, T.transport_trans, T.transport_trans, hf a,
      hg (T.transport f 1 * a), hg (T.transport f 1), mul_assoc]
  · intro i x y γ hγ g
    change T.transport (.mk γ) g = T.transport (.mk γ) 1 * g
    rw [T.transport_of_range_subset_chart γ i hγ, T.transport_of_range_subset_chart γ i hγ,
      mul_one, mul_assoc]

/-- The holonomy functor associated to the transition functions. -/
noncomputable def holonomy : FundamentalGroupoid X ⥤ SingleObj G where
  obj _ := SingleObj.star G
  map f := T.transport f 1
  map_id x := T.transport_refl x.as 1
  map_comp f g := by
    change T.transport (f.trans g) 1 = T.transport g 1 * T.transport f 1
    rw [T.transport_trans, T.transport_eq_mul g]

/-- The local holonomy formula depends only on the charts and the endpoints. -/
theorem holonomy_of_range_subset_chart {x y : X} (γ : Path x y) (i : ι)
    (hγ : range γ ⊆ T.chart i) :
    (T.holonomy.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) : G) =
      T.transition i (T.index y) y * T.transition (T.index x) i x := by
  change T.transport (.mk γ) 1 = _
  rw [T.transport_of_range_subset_chart γ i hγ, mul_one]

end DiscreteTransitionSystem

end TopologyByExample.FinitePoset
