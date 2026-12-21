/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateHomotopy
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Theorems.SparseTwin031
import Mathlib.Tactic.TypeStar

/-!
# Properties preserved and reflected by the private extension

The leaves specialize to their original points. This determines their
values under real functions and ensures that any open family covering
the original copy already covers the entire extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.PrivateExtension

variable {X : Type*}

/-- Each point of the extension is determined by its projection and one of
three possible labels. -/
theorem cardinality_iff : #(PrivateExtension X) ≤ 𝔠 ↔ #X ≤ 𝔠 := by
  constructor
  · exact fun h ↦ (mk_le_of_injective (f := base) (fun _ _ ↦ base.inj)).trans h
  intro h
  let tag : PrivateExtension X → X × Option Bool
    | base x => (x, none)
    | leaf x b => (x, some b)
  have hi : Function.Injective tag := by
    rintro (_ | _) (_ | _) he <;> simp_all [tag]
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_prod]
  exact (mul_le_mul' (lift_le_continuum.mpr h)
    (lift_le_continuum.mpr (mk_le_aleph0.trans aleph0_le_continuum))).trans_eq continuum_mul_self

variable [TopologicalSpace X]

/-- The deformation onto the original copy preserves simple connectedness. -/
theorem simplyConnected_iff :
    SimplyConnectedSpace (PrivateExtension X) ↔ SimplyConnectedSpace X :=
  (homotopyEquiv X).simplyConnectedSpace_iff

/-- Projection is a homotopy equivalence, so preserves and reflects
vanishing of the Euler characteristic. -/
theorem euler_iff :
    EulerCharacteristicZeroSpace (PrivateExtension X) ↔ EulerCharacteristicZeroSpace X :=
  CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (homotopyEquiv X)

/-- A continuous real function takes the same value at each leaf as at
the original point. -/
theorem stronglyConnected_iff :
    StronglyConnectedSpace (PrivateExtension X) ↔ StronglyConnectedSpace X := by
  constructor
  · intro _
    exact ⟨fun f x y ↦ StronglyConnectedSpace.apply_eq_apply
      (f.comp ⟨proj, continuous_proj⟩) (base x) (base y)⟩
  intro _
  refine ⟨fun f x y ↦ ?_⟩
  have he (z : PrivateExtension X) : f z = f (base (proj z)) := by
    have hs : z ⤳ base (proj z) :=
      specializes_iff_forall_open.mpr fun _ ho hz ↦ expand_subset ho hz
    exact (hs.map f.continuous).eq
  exact (he x).trans ((StronglyConnectedSpace.apply_eq_apply
    (f.comp ⟨base, embedding.continuous⟩) (proj x) (proj y)).trans (he y).symm)

/-- A countable subfamily covering the original copy covers its leaves too. -/
theorem lindelof_iff : LindelofSpace (PrivateExtension X) ↔ LindelofSpace X := by
  constructor
  · intro _
    exact LindelofSpace.of_continuous_surjective continuous_proj fun x ↦ ⟨base x, rfl⟩
  intro _
  apply isLindelof_univ_iff.mp
  apply isLindelof_of_countable_subcover
  intro ι U ho hc
  have hr : IsLindelof (range (base : X → PrivateExtension X)) :=
    isLindelof_range embedding.continuous
  obtain ⟨T, ht, hT⟩ := hr.elim_countable_subcover U ho ((subset_univ _).trans hc)
  refine ⟨T, ht, fun z _ ↦ ?_⟩
  obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp (hT (mem_range_self (proj z)))
  exact mem_iUnion₂.mpr ⟨i, hi, expand_subset (ho i) hz⟩

end TopologyByExample.PrivateExtension
