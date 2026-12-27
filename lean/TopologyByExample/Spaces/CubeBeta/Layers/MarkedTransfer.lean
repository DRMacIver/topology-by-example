/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Profile
public import TopologyByExample.Spaces.CubeBeta.Examples
public import TopologyByExample.Theorems.FiniteFactorLimits

/-!
# Ordinal tests and homeomorphism orbits after marking

The two ordinal tests persist in the open extension and the finite product.
Coherence and finiteness of the orbit space both pass and reflect.
Projection on the first factor works for counting orbits since the finite
marker distinguishes its inseparability classes by their sizes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta.Layers

open RadialMore

variable {X M : Type} [TopologicalSpace X] [TopologicalSpace M]

theorem OrdinalTests.extension (h : OrdinalTests X) : OrdinalTests (OpenExtension X) := by
  intro A ha
  apply OpenExtension.isClosed_iff.mpr
  refine ⟨h _ (ha.preimage OpenExtension.continuous_some), ?_⟩
  rintro ⟨x, hx⟩
  exact ha.specializes hx (OpenExtension.specializes_point x)

theorem OrdinalTests.prod [Finite M] (h : OrdinalTests X) : OrdinalTests (X × M) := by
  intro A ha
  apply closure_subset_iff_isClosed.mp
  rintro ⟨x, y⟩ hx
  obtain ⟨z, hz, hs⟩ := exists_mem_closure_section hx
  have hc : IsClosed {w : X | (w, z) ∈ A} :=
    h _ (ha.preimage (continuous_id.prodMk (continuous_const (y := z))))
  rw [hc.closure_eq] at hz
  exact ha.specializes (show (x, z) ∈ A from hz) (specializes_rfl.prod hs)

attribute [local instance] MarkedSheet.finite MarkedSheet.simplyConnected

theorem marked_orbits_iff [T0Space X] :
    FinitelyManyOrbitsSpace (Marked X) ↔ FinitelyManyOrbitsSpace X := by
  rw [← HomeoGroups.openExtension_finitelyManyOrbits_iff (X := X)]
  refine ⟨?_, fun h ↦ ?_⟩
  · intro h
    obtain ⟨S, hs, hh⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
    apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    refine ⟨Prod.fst '' S, hs.image _, fun x ↦ ?_⟩
    obtain ⟨m⟩ : Nonempty MarkedSheet.Space := inferInstance
    obtain ⟨s, hs, e, he⟩ := hh (x, m)
    obtain ⟨f, hf⟩ := ClassSize.split (ClassSize.snd MarkedSheet.distinct) e
    exact ⟨_, mem_image_of_mem _ hs, f, (hf s).symm.trans (congrArg Prod.fst he)⟩
  have : FinitelyManyOrbitsSpace MarkedSheet.Space := ⟨inferInstance⟩
  exact HomeoGroups.prod_finitelyManyOrbits

theorem marked_coherent_iff : CoherentSpace (Marked X) ↔ CoherentSpace X := by
  rw [← OpenExtension.coherentSpace_iff (X := X)]
  exact ⟨fun _ ↦ coherentSpace_of_prod_left (Y := MarkedSheet.Space),
    fun _ ↦ coherentSpace_prod_of_finite_right⟩

theorem marked_pseudo_iff_ch {P : Setup} (t : P.T) :
    Pseudo (Marked (Space P)) ↔ Cardinal.continuum.{0} = aleph 1 := by
  refine ⟨fun h ↦ ch_of_pseudo t (OpenExtension.pseudo_iff.mp
    (QuotientTests.pseudo_factors h).1), fun hch ↦ ?_⟩
  exact (OrdinalTests.prod (Leaves.ordinal_tests (Core.ordinal_tests hch)).extension).pseudo

end TopologyByExample.CubeBeta.Layers
