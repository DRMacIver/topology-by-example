/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeriodicCompactFactor
public import TopologyByExample.Theorems.ComponentCozero
import TopologyByExample.Theorems.PeriodicTranslations
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.TinyBundle037
import TopologyByExample.Theorems.ProjectionGroups
import TopologyByExample.Theorems.FiniteClopenTests
import TopologyByExample.Theorems.ClopenNeighbourhoods
import TopologyByExample.Theorems.AbelianClopens

/-!
# Real functions for abelian periodic actions with finitely many orbits

The compact factor of a connected pseudocompact Lindelöf space obtained
from the translates of a real function is trivial. The full homeomorphism
group of each connected component satisfies the same restrictions, so
all continuous real functions are locally constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.AbelianOrbit

variable {X : Type*} [TopologicalSpace X]

theorem torsion_of_isClopen [TorsionHomeomorphismGroup X] {C : Set X} (hc : IsClopen C) :
    TorsionHomeomorphismGroup C := by
  classical
  let e : C ⊕ ↥(Cᶜ) ≃ₜ X := (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hc.isOpen.isOpenMap_subtypeVal, hc.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : TorsionHomeomorphismGroup (C ⊕ ↥(Cᶜ)) :=
    (Homeomorph.torsionHomeomorphismGroup_iff e).mpr inferInstance
  exact (sum_torsion_reflects (X := C) (Y := ↥(Cᶜ))).1

variable [LindelofSpace X] [PseudocompactSpace X] [AbelianHomeomorphismGroup X]
  [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]

/-- Apply the triviality of the compact factor to the translates of a real function. -/
theorem periodic_stronglyConnected [PreconnectedSpace X] : StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  by_contra hne
  obtain ⟨K, hc, hp, hn, act, hcs, ho, hd⟩ := nontrivial_factor f hne
  have := isCompact_iff_compactSpace.mp hc
  have := isPreconnected_iff_preconnectedSpace.mp hp
  let : CommGroup (X ≃ₜ X) :=
    { (inferInstance : Group (X ≃ₜ X)) with
      mul_comm := fun f g ↦ AbelianHomeomorphismGroup.out g f }
  refine not_subsingleton_iff_nontrivial.mpr hn (subsingleton_of_periodic ?_ ho hd)
  intro g
  obtain ⟨n, h, he⟩ := TorsionHomeomorphismGroup.out g
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨n, h, ?_⟩
  have hpow (m : ℕ) (a : X) : (g ^ m) a = (g : X → X)^[m] a := by
    induction m with
    | zero => rfl
    | succ m ih => rw [pow_succ', Homeomorph.mul_apply, ih, Function.iterate_succ_apply']
  exact Homeomorph.ext fun a ↦ (hpow n a).trans (congrFun he a)

/-- Without connectedness, every cozero set is clopen. -/
theorem periodic_basicallyDisconnected : BasicallyDisconnectedSpace X := by
  have hopen : LocalHomotopy.OpenComponents X := AbelianClopens.openComponents
  have : Finite (Clopens X) :=
    IndependentProjection.finiteClopens_of_pseudocompact_openComponents X hopen
  apply SatF.basicallyDisconnected_of_locallyConstant
  intro f hf
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  let C := connectedComponent x
  have ho : IsClopen C := ⟨isClosed_connectedComponent, LocalHomotopy.components_iff.mp hopen x⟩
  have hx : x ∈ C := mem_connectedComponent
  obtain ⟨r, hr, he⟩ := clopen_retraction ho ⟨x, hx⟩
  have : PseudocompactSpace C := PseudocompactSpace.of_surjective hr he.surjective
  have : LindelofSpace C := isLindelof_iff_lindelofSpace.mp ho.isClosed.isLindelof
  have : AbelianHomeomorphismGroup C := abelianHomeomorphismGroup_of_isClopen ho
  have : TorsionHomeomorphismGroup C := torsion_of_isClopen ho
  have : FinitelyManyOrbitsSpace C :=
    IndependentProjection.finitelyManyOrbits_of_clopen_embedding IsEmbedding.subtypeVal
      (by rw [Subtype.range_val]; exact ho)
  have : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp
    isPreconnected_connectedComponent
  have : StronglyConnectedSpace C := periodic_stronglyConnected
  filter_upwards [ho.isOpen.mem_nhds hx] with y hy
  exact StronglyConnectedSpace.apply_eq_apply
    ⟨f ∘ Subtype.val, hf.comp continuous_subtypeVal⟩ (⟨y, hy⟩ : C) ⟨x, hx⟩

end TopologyByExample.HomeoGroups.AbelianOrbit
