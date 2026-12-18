/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ExceptionWedge
public import TopologyByExample.Spaces.SineContinuumNetwork
public import TopologyByExample.Theorems.LocalPathlessCompactness
public import TopologyByExample.Theorems.LeafBundle005
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle014

/-!
# Wedges of the sine continuum network

Any countable deletion misses the punctured part of some arm. Local connectedness
provides a nontrivial connected subset there, even though each individual network
admits a countable dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.ExceptionWedge

private theorem no_isolated {X : Type} [TopologicalSpace X] [T1Space X] [PreconnectedSpace X]
    [Nontrivial X] : ¬HasIsolatedPoint X := by
  rintro ⟨x, hx⟩
  obtain ⟨y, hy⟩ := exists_ne x
  have h : ({x} : Set X) = univ := IsClopen.eq_univ ⟨isClosed_singleton, hx⟩ (singleton_nonempty x)
  exact hy (show y ∈ ({x} : Set X) by rw [h]; trivial)

/-- No countable deletion disperses an uncountable wedge of nontrivial connected
locally connected T₁ spaces. -/
theorem not_dispersion {X I : Type} [TopologicalSpace X] [T1Space X] [Nontrivial X]
    [PreconnectedSpace X] [LocallyConnectedSpace X] [Uncountable I] {c : Policy I} {x : X} :
    ¬HasCountableDispersionSet (Space I c x) := by
  rintro ⟨D, hc, hd⟩
  let idx : Space I c x → I
    | .tip => Classical.arbitrary I
    | .pt i _ => i
  have hcount := hc.image idx
  obtain ⟨i, hi⟩ := nonempty_compl.mpr
    (fun h ↦ not_countable_univ (α := I) (h ▸ hcount))
  obtain ⟨y, hy⟩ := exists_ne x
  let U := connectedComponentIn ({x}ᶜ : Set X) y
  have hu : y ∈ U := mem_connectedComponentIn hy
  have ho : IsOpen U := isOpen_compl_singleton.connectedComponentIn
  let f : X → Space I c x := arm i
  have hf : Continuous f := continuous_def.mpr fun _ h ↦ h.1 i
  have hs : f '' U ⊆ Dᶜ := by
    rintro _ ⟨z, hz, rfl⟩ h
    have hn : z ≠ x := connectedComponentIn_subset _ _ hz
    exact hi ⟨_, h, by simp [idx, f, arm, hn]⟩
  have hh := hd _ hs (isPreconnected_connectedComponentIn.image f hf.continuousOn)
  have he : U = {y} := by
    refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr hu)
    have hn : z ≠ x := connectedComponentIn_subset _ _ hz
    have e := hh (mem_image_of_mem f hz) (mem_image_of_mem f hu)
    simpa [f, arm, hn, hy] using e
  exact no_isolated (X := X) ⟨y, he ▸ ho⟩

end TopologyByExample.ExceptionWedge

namespace TopologyByExample.NetworkWedge

open SineContinuumNetwork

/-- The common choice of base point in each arm. -/
def origin : Space := Classical.arbitrary Space

instance : ConnectedSpace Space :=
  { toPreconnectedSpace := inferInstance, toNonempty := inferInstance }

variable {I : Type} {c : Bool}

/-- The network is meagre, hence so is the wedge. -/
theorem not_secondCategory [Nonempty I] :
    ¬¬IsMeagre (univ : Set (ExceptionWedge.Space I c origin)) := by
  have : NowhereLocallyCompactSpace Space :=
    nowhereLocallyCompact_of_locallyConnected_pathless_noIsolated ExceptionWedge.no_isolated
  have : KCSpace Space := kcSpace_of_t2Space
  exact not_not_intro (ExceptionWedge.meagre meagre_of_sigmaCompact_kc_nowhere)

/-- At least continuum many copies give a space of the same cardinality as the index set. -/
theorem cardinality [Infinite I] (h : 𝔠 ≤ #I) :
    #(ExceptionWedge.Space I c origin) = #I :=
  ExceptionWedge.card (cardinal_mk_le_continuum_of_secondCountable_t0.trans h)

end TopologyByExample.NetworkWedge
