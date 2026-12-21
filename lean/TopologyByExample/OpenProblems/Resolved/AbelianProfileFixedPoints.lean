/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import all TopologyByExample.OpenProblems.Resolved.AbelianProfileComponents
import all TopologyByExample.Theorems.TinyBundle037
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.TinyBundle030
import TopologyByExample.Theorems.ProjectionGroupReturns
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Dense orbits and fixed points of periodic abelian actions

In a connected infinite compact Hausdorff space with finitely many orbits and
abelian torsion homeomorphism group, every orbit is dense. A homeomorphism
fixing one point fixes its entire orbit, hence is the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.AbelianProfileFixedPoints

open HomeoGroups HomeoGroups.AbelianOrbit HomeomorphismProfiles
open Solutions.AbelianProfileComponents

variable {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
  [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]

private theorem no_fixed_point_property [PreconnectedSpace X] (hm : ¬ MetrizableSpace X) :
    ¬ HomeomorphismFixedPointProperty X := by
  have : Infinite X := ⟨fun _ ↦ hm inferInstance⟩
  obtain ⟨a, hi, hc, hall⟩ := exists_clopen_hull (X := X)
  have he : hull a = univ :=
    (preconnectedSpace_iff_clopen.mp ‹PreconnectedSpace X› _ hc).resolve_left hi.nonempty.ne_empty
  intro hf
  have fixed (f : X ≃ₜ X) : f a = a := by
    obtain ⟨x, hx⟩ := hf.out f
    have hy : a ∈ hull x := by rw [hall x (he.symm ▸ mem_univ x), he]; exact mem_univ _
    refine closure_minimal (t := {z | f z = z}) ?_
      (isClosed_eq f.continuous continuous_id) hy
    rintro _ ⟨g, rfl⟩
    change f (g x) = g x
    have h : f (g x) = g (f x) := DFunLike.congr_fun (AbelianHomeomorphismGroup.out g f) x
    rwa [hx] at h
  exact hi ((finite_singleton a).subset
    (closure_minimal (range_subset_iff.mpr fixed) isClosed_singleton))

/-- The abelian action in TBE-OP-6083 cannot have the fixed-point property. -/
public theorem op6083 : ¬ HomeomorphismProfile00011100001010001111000 := by
  rintro ⟨X, _, _, _, _, hm, _, _, _, hf, _⟩
  exact no_fixed_point_property hm hf

/-- The abelian action in TBE-OP-6085 cannot have the fixed-point property. -/
public theorem op6085 : ¬ HomeomorphismProfile00011100001010101111000 := by
  rintro ⟨X, _, _, _, _, hm, _, _, _, _, hf, _⟩
  exact no_fixed_point_property hm hf

assert_standard_axioms op6083
assert_standard_axioms op6085

private theorem free_sum (hm : ¬ MetrizableSpace X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ CompactSpace Y ∧ ¬ PreconnectedSpace Y ∧
      ¬ MetrizableSpace Y ∧ AbelianHomeomorphismGroup Y ∧ TorsionHomeomorphismGroup Y ∧
      FinitelyManyOrbitsSpace Y ∧ ¬ OpenOrbitsSpace Y ∧ ¬ HomeomorphismFixedPointProperty Y ∧
      (CountableDenseHomogeneousSpace Y ↔ CountableDenseHomogeneousSpace X) := by
  classical
  obtain ⟨p, hp, hs⟩ := choose_component hm
  let C := connectedComponent p
  have ho : IsClopen C := component_clopen p
  have : CompactSpace C := isCompact_iff_compactSpace.mp ho.isClosed.isCompact
  have : PreconnectedSpace C :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent
  have : AbelianHomeomorphismGroup C := abelianHomeomorphismGroup_of_isClopen ho
  have : FinitelyManyOrbitsSpace C := by
    apply IndependentProjection.finitelyManyOrbits_of_returns
      (i := (Subtype.val : C → X)) IsEmbedding.subtypeVal (by simpa using ho)
    intro f
    refine ⟨1, Nat.one_pos, fun z ↦ ?_⟩
    rw [pow_one, Subtype.range_coe]
    exact (invariant hp f z).symm
  let e : C ⊕ ↥(Cᶜ) ≃ₜ X := (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨ho.isOpen.isOpenMap_subtypeVal,
      ho.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : TorsionHomeomorphismGroup (C ⊕ ↥(Cᶜ)) :=
    (Homeomorph.torsionHomeomorphismGroup_iff e).mpr inferInstance
  have : TorsionHomeomorphismGroup C := (sum_torsion_reflects (X := C) (Y := ↥(Cᶜ))).1
  have hn : ¬ OpenOrbitsSpace C := by
    intro _
    have : HomogeneousSpace C := openOrbits_connected_homogeneous
    have : Finite C := compact_t2_homogeneous_abelian_finite
    exact hp inferInstance
  obtain ⟨Y, t, ht, hc, hd, hn', ha, htor, hf, hno, hfp, hcd⟩ :=
    adjoin hp hn (no_fixed_point_property hp)
  refine ⟨Y, t, ht, hc, hd, hn', ha, htor, hf, hno, hfp, hcd.trans ?_⟩
  rw [cdh_iff (X := C) (fun _ ↦ hp inferInstance),
    cdh_iff (X := X) (fun _ ↦ hm inferInstance)]
  exact hs.not

private theorem fixed_sum (hm : ¬ MetrizableSpace X) (hf : ¬ HomeomorphismFixedPointProperty X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ CompactSpace Y ∧ ¬ PreconnectedSpace Y ∧
      ¬ MetrizableSpace Y ∧ AbelianHomeomorphismGroup Y ∧ TorsionHomeomorphismGroup Y ∧
      FinitelyManyOrbitsSpace Y ∧ ¬ OpenOrbitsSpace Y ∧ HomeomorphismFixedPointProperty Y ∧
      (CountableDenseHomogeneousSpace Y ↔ CountableDenseHomogeneousSpace X) := by
  obtain ⟨Y, t, ht, hc, hp, hn, ha, htor, hfin, ho, _, hcd⟩ := extract hm hf
  have : Infinite Y := ⟨fun _ ↦ hn inferInstance⟩
  have hi : ¬ HasIsolatedPoint Y := by
    rintro ⟨⟨x, hx⟩⟩
    rcases preconnectedSpace_iff_clopen.mp hp _ ⟨isClosed_singleton, hx⟩ with h | h
    · exact (singleton_nonempty x).ne_empty h
    · exact infinite_univ (h ▸ finite_singleton x)
  have : AbelianHomeomorphismGroup Unit := subsingleton_abelianHomeomorphismGroup
  have : TorsionHomeomorphismGroup Unit := subsingleton_torsionHomeomorphismGroup
  have : FinitelyManyOrbitsSpace Unit := finite_finitelyManyOrbits
  have : HomeomorphismFixedPointProperty Unit := ⟨fun _ ↦ ⟨(), Subsingleton.elim _ _⟩⟩
  have h := sum_preserves_inl_of_noIso_discrete (Y := Unit) hi
  have hs := sum_torsion_of_inv h
  have hn' : ¬ MetrizableSpace (Y ⊕ Unit) := fun hx ↦ hn (metrizableSpace_sum_iff.mp hx).1
  refine ⟨Y ⊕ Unit, inferInstance, inferInstance, inferInstance, not_preconnectedSpace_sum, hn',
    sum_abelian_of_inv h, hs, sum_finitelyManyOrbits,
    fun _ ↦ ho (sum_openOrbits_reflects_of_inv h).1, sum_hfpp_of_right_of_inv h, Iff.trans ?_ hcd⟩
  rw [cdh_iff (X := Y ⊕ Unit) (fun _ ↦ hn' inferInstance),
    cdh_iff (X := Y) (fun _ ↦ hn inferInstance), separableSpace_sum_iff]
  exact (and_iff_left (inferInstance : SeparableSpace Unit)).not

/-- For the separable abelian profiles, a point or a pair toggles the fixed-point condition. -/
public theorem op6082_iff_op6078 :
    HomeomorphismProfile00011100001010001110000 ↔
      HomeomorphismProfile00011100001000001110000 := by
  constructor
  · rintro ⟨X, _, _, _, _, hm, _, _, _, _, _, hd⟩
    obtain ⟨Y, t, ht, hc, hp, hn, ha, hr, hfin, ho, hf, he⟩ := free_sum hm
    exact ⟨Y, t, ht, hc, hp, hn, ha, hr, hfin, ho, hf, mt he.mp hd⟩
  · rintro ⟨X, _, _, _, _, hm, _, _, _, _, hf, hd⟩
    obtain ⟨Y, t, ht, hc, hp, hn, ha, hr, hfin, ho, hfp, he⟩ := fixed_sum hm hf
    exact ⟨Y, t, ht, hc, hp, hn, ha, hr, hfin, ho, hfp, mt he.mp hd⟩

/-- For the nonseparable abelian profiles, a point or a pair toggles the fixed-point condition. -/
public theorem op6084_iff_op6080 :
    HomeomorphismProfile00011100001010101110000 ↔
      HomeomorphismProfile00011100001000101110000 := by
  constructor
  · rintro ⟨X, _, _, _, _, hm, _, _, _, _, _, hd⟩
    obtain ⟨Y, t, ht, hc, hp, hn, ha, hr, hfin, ho, hf, he⟩ := free_sum hm
    exact ⟨Y, t, ht, hc, hp, hn, ha, hr, hfin, ho, hf, he.mpr hd⟩
  · rintro ⟨X, _, _, _, _, hm, _, _, _, _, hf, hd⟩
    obtain ⟨Y, t, ht, hc, hp, hn, ha, hr, hfin, ho, hfp, he⟩ := fixed_sum hm hf
    exact ⟨Y, t, ht, hc, hp, hn, ha, hr, hfin, ho, hfp, he.mpr hd⟩

assert_standard_axioms op6082_iff_op6078
assert_standard_axioms op6084_iff_op6080

end TopologyByExample.OpenProblems.Resolved.AbelianProfileFixedPoints
