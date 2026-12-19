/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpClopenCountability
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.GDeltaProperties
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Tactic.TFAE

/-!
# Separable Boolean function spaces and the double iterate

A countable separating family of clopens induces a continuous injection
into a countable Boolean cube. Finite interpolation on this cube gives
separability of the pointwise space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [tx : TopologicalSpace X] [TopologicalSpace Y]

/-- For a totally separated domain and nontrivial Hausdorff target,
evaluation against a dense set separates points of the domain. -/
theorem injective_restricted_evaluation [TotallySeparatedSpace X] [T2Space Y] [Nontrivial Y]
    {D : Set (PointwiseFunctionSpace X Y)} (hd : Dense D) :
    Function.Injective (fun x : X ↦ fun f : D ↦ f.val.toFun x) := by
  intro x y he
  by_contra h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  obtain ⟨f, hx, hy⟩ := exists_clopen_interpolant (isCompact_singleton (x := x))
    (isCompact_singleton (x := y)) (disjoint_singleton.mpr h) a b
  have heq : (fun g : PointwiseFunctionSpace X Y ↦ g.toFun x) = fun g ↦ g.toFun y :=
    hd.denseRange_subtypeVal.equalizer (continuous_eval x) (continuous_eval y) he
  exact hab ((hx x rfl).symm.trans ((congrFun heq f).trans (hy y rfl)))

/-- A separable pointwise function space on a totally separated domain
with a nontrivial second countable metrizable target gives a compression. -/
theorem compression_of_totallySeparated (hx : TotallySeparatedSpace X)
    (hm : MetrizableSpace Y) (hy : SecondCountableTopology Y)
    (h : SeparableSpace (PointwiseFunctionSpace X Y)) :
    SeparableCompression X ∨ Subsingleton Y := by
  classical
  rcases subsingleton_or_nontrivial Y with hsub | hne
  · exact Or.inr hsub
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (PointwiseFunctionSpace X Y)
  have : Countable D := hc.to_subtype
  let e (x : X) (f : D) := f.val.toFun x
  have he : Continuous e := continuous_pi fun f ↦ f.val.toContinuousMap.continuous
  have hi : Function.Injective e := injective_restricted_evaluation hd
  let := TopologicalSpace.metrizableSpaceMetric Y
  let := Encodable.ofCountable D
  let := PiCountable.metricSpace (F := fun _ : D ↦ Y)
  let t := TopologicalSpace.induced e inferInstance
  have hle : tx ≤ t := continuous_iff_le_induced.mp he
  let := tx
  refine Or.inl ⟨t, hle, ?_⟩
  let : TopologicalSpace X := t
  have he' : IsEmbedding e := ⟨⟨rfl⟩, hi⟩
  have := he'.isInducing.secondCountableTopology
  exact ⟨he'.metrizableSpace, inferInstance⟩

/-- A continuous injection into a totally separated space with a countable
network makes the pointwise space separable for second countable targets. -/
theorem separable_of_injection {Z : Type*} [TopologicalSpace Z]
    [TotallySeparatedSpace Z] [CountableNetwork Z] [SecondCountableTopology Y]
    (i : C(X, Z)) (hi : Function.Injective i) :
    SeparableSpace (PointwiseFunctionSpace X Y) := by
  classical
  cases isEmpty_or_nonempty Y with
  | inl h =>
    have : Subsingleton (PointwiseFunctionSpace X Y) := isEmbedding_toFun.injective.subsingleton
    infer_instance
  | inr h =>
    have := countableNetwork (X := Z) (Y := Y) inferInstance inferInstance
    have := CountableNetwork.hereditarilySeparable (X := PointwiseFunctionSpace Z Y)
    have := CompactHausdorff.hereditarilySeparable_separable (X := PointwiseFunctionSpace Z Y)
    refine DenseRange.separableSpace ?_ (continuous_precomp i)
    intro f
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨F, V, hv, hs⟩ := exists_finset_nhds (ho.mem_nhds hu)
    obtain ⟨g, hg⟩ := exists_interpolant_of_totallySeparated (F.finite_toSet.image i)
      (Function.extend i f.toFun (fun _ ↦ h.some))
    refine ⟨_, hs (precomp i g) (fun x hx ↦ ?_), mem_range_self g⟩
    change g.toFun (i x) ∈ V x
    rw [hg (mem_image_of_mem _ hx), hi.extend_apply]
    exact mem_of_mem_nhds (hv x)

private theorem separable_of_bool_cube {ι : Type*} [Countable ι]
    {f : X → ι → Bool} (hf : Continuous f) (hi : Function.Injective f) :
    SeparableSpace (PointwiseFunctionSpace X Bool) := by
  have : TotallySeparatedSpace (ι → Bool) := by
    apply totallySeparatedSpace_iff_exists_isClopen.mpr
    intro x y h
    obtain ⟨i, he⟩ := Function.ne_iff.mp h
    exact ⟨_, (isClopen_discrete {x i}).preimage (continuous_apply i), rfl, Ne.symm he⟩
  have := CountableKNetwork.of_secondCountable (X := ι → Bool)
  have := CountableKNetwork.network (X := ι → Bool)
  exact separable_of_injection ⟨f, hf⟩ hi

/-- On a totally separated space, separability of the Boolean pointwise
space is equivalent to a countable separating family of Boolean functions. -/
theorem separable_bool_iff_countable_separating [TotallySeparatedSpace X] :
    SeparableSpace (PointwiseFunctionSpace X Bool) ↔
      ∃ D : Set (PointwiseFunctionSpace X Bool), D.Countable ∧
        Function.Injective (fun x : X ↦ fun f : D ↦ f.val.toFun x) := by
  constructor
  · intro hs
    obtain ⟨D, hc, hd⟩ := exists_countable_dense (PointwiseFunctionSpace X Bool)
    exact ⟨D, hc, injective_restricted_evaluation hd⟩
  rintro ⟨D, hc, hi⟩
  have : Countable D := hc.to_subtype
  exact separable_of_bool_cube (continuous_pi fun f : D ↦ f.val.toContinuousMap.continuous) hi

/-- For a separable domain the second Boolean pointwise iterate is separable. -/
theorem separable_double_bool [SeparableSpace X] :
    SeparableSpace (PointwiseFunctionSpace (PointwiseFunctionSpace X Bool) Bool) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have : Countable D := hc.to_subtype
  let e (f : PointwiseFunctionSpace X Bool) (x : D) := f.toFun x.val
  have he : Continuous e := continuous_pi fun x ↦ continuous_eval x.val
  exact separable_of_bool_cube he fun f g h ↦ eq_of_eqOn_dense hd fun x hx ↦
    congrFun h ⟨x, hx⟩

/-- For a zero-dimensional domain separability can be tested using
a single Gδ point of the Boolean pointwise space, or its double iterate. -/
theorem separability_bool_tfae (X : Type*) [TopologicalSpace X] [ZeroDimensionalSpace X] :
    List.TFAE [SeparableSpace X, SeparableCompression (PointwiseFunctionSpace X Bool),
      SubmetrizableSpace (PointwiseFunctionSpace X Bool),
      IsGδ (diagonal (PointwiseFunctionSpace X Bool)),
      ∀ f : PointwiseFunctionSpace X Bool, IsGδ ({f} : Set (PointwiseFunctionSpace X Bool)),
      ∃ f : PointwiseFunctionSpace X Bool, IsGδ ({f} : Set (PointwiseFunctionSpace X Bool)),
      SeparableSpace (PointwiseFunctionSpace (PointwiseFunctionSpace X Bool) Bool)] := by
  tfae_have 1 → 2 := fun hx ↦ separableCompression hx SeparableCompression.of_separable
  tfae_have 2 → 3 := fun h ↦ SeparableCompression.submetrizable
  tfae_have 3 → 4 := fun h ↦ gdeltaDiagonal_of_submetrizable
  tfae_have 4 → 5 := gdeltaPoints_of_gdeltaDiagonal
  tfae_have 5 → 6 := fun h ↦ ⟨⟨ContinuousMap.const X false⟩, h _⟩
  tfae_have 6 → 1 := fun ⟨_, h⟩ ↦ separable_of_gdelta_of_zeroDimensional h
  tfae_have 1 → 7 := fun _ ↦ separable_double_bool
  tfae_have 7 → 2 := by
    intro h
    have : ZeroDimensionalSpace (PointwiseFunctionSpace X Bool) := zeroDimensional inferInstance
    have : T1Space (PointwiseFunctionSpace X Bool) := t1Space inferInstance
    have hcomp := compression_of_totallySeparated inferInstance inferInstance inferInstance h
    exact hcomp.resolve_right (not_subsingleton Bool)
  tfae_finish

/-- Three tests for Boolean pointwise spaces on arbitrary domains, using
only the topology on the clopen image. -/
theorem bool_countability_tests (X : Type*) [TopologicalSpace X] :
    (FirstCountableTopology (PointwiseFunctionSpace X Bool) ↔ Countable (ClopenImage X)) ∧
    (CountableNetwork (PointwiseFunctionSpace X Bool) ↔ CountableNetwork (ClopenImage X)) ∧
    ((∀ f : PointwiseFunctionSpace X Bool, IsGδ ({f} : Set (PointwiseFunctionSpace X Bool))) ↔
      SeparableSpace (ClopenImage X)) := by
  have := zeroDimensional_clopenImage X
  let e := clopenImageHomeomorph X Bool
  refine ⟨⟨fun _ ↦ ?_, fun h ↦ ?_⟩, ?_, ?_⟩
  · have hn := countable_of_totallySeparated (X := ClopenImage X) (Y := Bool)
      inferInstance inferInstance e.isEmbedding.firstCountableTopology
    exact hn.resolve_right (not_subsingleton Bool)
  · have := firstCountable h (inferInstance : FirstCountableTopology Bool)
    exact e.symm.isEmbedding.firstCountableTopology
  · rw [← CountableNetwork.invariant e]
    refine ⟨fun h ↦ ?_, fun h ↦ countableNetwork h inferInstance⟩
    have hn := network_of_zeroDimensional inferInstance inferInstance inferInstance h
    exact hn.resolve_right (not_subsingleton Bool)
  rw [← Homeomorph.gdeltaPoints_iff e]
  exact (separability_bool_tfae (ClopenImage X)).out 5 1

end TopologyByExample.PointwiseFunctionSpace
