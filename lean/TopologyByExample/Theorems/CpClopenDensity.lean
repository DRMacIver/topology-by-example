/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpClopen
public import TopologyByExample.Theorems.CpExtraDensity
public import TopologyByExample.Theorems.CpBoolCover
import TopologyByExample.Theorems.TinyBundle001
import Mathlib.Topology.Piecewise

/-!
# Finite interpolation, chain conditions and compactness

On totally separated domains, clopen interpolation gives density in the full
product. For arbitrary domains and totally separated targets, functions
pulled back from the clopen image form a dense subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Finite values on a totally separated domain can be interpolated with
an arbitrary target. -/
theorem exists_interpolant_of_totallySeparated [TotallySeparatedSpace X]
    {F : Set X} (hf : F.Finite) (f : X → Y) :
    ∃ g : PointwiseFunctionSpace X Y, EqOn g.toFun f F := by
  classical
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    cases isEmpty_or_nonempty Y with
    | inl hy =>
      have : IsEmpty X := ⟨fun x ↦ isEmptyElim (f x)⟩
      exact ⟨⟨⟨f, continuous_of_discreteTopology⟩⟩, fun _ _ ↦ rfl⟩
    | inr hy => exact ⟨⟨ContinuousMap.const X hy.some⟩, fun _ h ↦ (notMem_empty _ h).elim⟩
  | @insert x F hx hf ih =>
    obtain ⟨g, hg⟩ := ih
    obtain ⟨U, hu, hxu, hs⟩ := exists_isClopen_of_disjoint_compact
      (isCompact_singleton (x := x)) hf.isCompact (disjoint_singleton_left.mpr hx)
    let k (z : X) := if z ∈ U then f x else g.toFun z
    have hk : Continuous k := continuous_if (fun _ hz ↦ by simp [hu.frontier_eq] at hz)
      continuousOn_const g.toContinuousMap.continuous.continuousOn
    refine ⟨⟨⟨k, hk⟩⟩, ?_⟩
    rintro z (rfl | hz)
    · exact ite_eq_left (hxu rfl)
    exact (ite_eq_right (hs hz)).trans (hg hz)

/-- Pointwise continuous functions on a totally separated domain are
dense among all functions. -/
theorem denseRange_toFun_of_totallySeparated [TotallySeparatedSpace X] :
    DenseRange (toFun (X := X) (Y := Y)) := by
  intro f
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨s, A, ha, hs⟩ := isOpen_pi_iff.mp ho f hu
  obtain ⟨g, hg⟩ := exists_interpolant_of_totallySeparated s.finite_toSet f
  exact ⟨g.toFun, hs fun i hi ↦ (hg hi).symm ▸ (ha i hi).2, mem_range_self g⟩

/-- A totally separated domain and separable target suffice for the
countable chain condition in the topology of pointwise convergence. -/
theorem ccc_of_totallySeparated (hx : TotallySeparatedSpace X) (hy : SeparableSpace Y) :
    ∀ S : Set (Set (PointwiseFunctionSpace X Y)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  ccc_of_isDenseInducing ⟨isEmbedding_toFun.isInducing, denseRange_toFun_of_totallySeparated⟩
    (ccc_pi_of_separable (Y := fun _ : X ↦ Y))

/-- The pullback of functions on the clopen image is dense whenever
the target is totally separated. -/
theorem denseRange_precomp_toClopenImage [TotallySeparatedSpace Y] :
    DenseRange (precomp (Y := Y) (toClopenImage X)) := by
  have := zeroDimensional_clopenImage X
  obtain ⟨r, hr⟩ := (surjective_toClopenImage (X := X)).hasRightInverse
  intro f
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨F, V, hv, hF⟩ := exists_finset_nhds (ho.mem_nhds hu)
  obtain ⟨g, hg⟩ := exists_interpolant_of_totallySeparated
    (F.finite_toSet.image (toClopenImage X)) (f.toFun ∘ r)
  refine ⟨_, hF (precomp (toClopenImage X) g) ?_, mem_range_self _⟩
  intro x hx
  change g.toFun (toClopenImage X x) ∈ V x
  rw [hg (mem_image_of_mem _ hx), Function.comp_apply,
    eq_of_toClopenImage_eq (f := f.toFun) (hr _) f.toContinuousMap.continuous]
  exact mem_of_mem_nhds (hv x)

/-- For any domain, functions into a separable totally separated target
satisfy the countable chain condition in the topology of pointwise convergence. -/
theorem ccc_of_totallySeparated_target (ht : TotallySeparatedSpace Y) (hy : SeparableSpace Y) :
    ∀ S : Set (Set (PointwiseFunctionSpace X Y)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have := zeroDimensional_clopenImage X
  exact ccc_of_continuous_denseRange (continuous_precomp _) denseRange_precomp_toClopenImage
    (ccc_of_totallySeparated inferInstance hy)

/-- For a totally separated domain and nontrivial Hausdorff target,
compactness of the pointwise topology implies discreteness of the domain. -/
theorem discrete_of_compact_of_totallySeparated (hx : TotallySeparatedSpace X)
    (hy : T2Space Y) (hc : CompactSpace (PointwiseFunctionSpace X Y)) :
    DiscreteTopology X ∨ Subsingleton Y := by
  classical
  rcases subsingleton_or_nontrivial Y with h | h
  · exact Or.inr h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  have hs : Function.Surjective (toFun (X := X) (Y := Y)) :=
    fun g ↦ (isCompact_range isEmbedding_toFun.continuous).isClosed.closure_subset
      (denseRange_toFun_of_totallySeparated g)
  refine Or.inl (discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_)
  let g (z : X) := if z = x then a else b
  obtain ⟨f, hf⟩ := hs g
  have he : {x} = f.toFun ⁻¹' {b}ᶜ := by
    rw [hf]
    ext z
    by_cases hz : z = x <;> simp [g, hz, hab]
  rw [he]
  exact isClosed_singleton.isOpen_compl.preimage f.toContinuousMap.continuous

/-- For totally separated domains and compact nontrivial Hausdorff targets,
compactness of the pointwise space is equivalent to discreteness of the domain. -/
theorem compact_iff_discrete_of_totallySeparated [TotallySeparatedSpace X]
    [T2Space Y] [Nontrivial Y] [CompactSpace Y] :
    CompactSpace (PointwiseFunctionSpace X Y) ↔ DiscreteTopology X :=
  ⟨fun hc ↦ (discrete_of_compact_of_totallySeparated inferInstance inferInstance hc).resolve_right
    (not_subsingleton Y), fun hd ↦ compact_of_discrete hd inferInstance⟩

/-- Compactness of the Boolean pointwise space detects discreteness of
the clopen image for every domain. -/
theorem compact_bool_iff_discrete_clopenImage (X : Type*) [TopologicalSpace X] :
    CompactSpace (PointwiseFunctionSpace X Bool) ↔ DiscreteTopology (ClopenImage X) := by
  have := zeroDimensional_clopenImage X
  let e := clopenImageHomeomorph X Bool
  rw [← compact_iff_discrete_of_totallySeparated (Y := Bool)]
  exact ⟨fun _ ↦ e.symm.compactSpace, fun _ ↦ e.compactSpace⟩

end TopologyByExample.PointwiseFunctionSpace
