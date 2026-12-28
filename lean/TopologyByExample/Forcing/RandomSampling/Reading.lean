/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSampling.Dominated
public import TopologyByExample.Forcing.Cardinals.SmallSets
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Unpredictable.Values

/-!
# Antichain readings for events

A relation between conditions and ground objects determines a name. Its nice
antichains read the corresponding events almost everywhere. Each event can
therefore be taken measurable in any subrepresentation containing its reading
antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X E : ZFSet.{u}}

attribute [local instance] MeasureRep.measurableSpace

/-- For every ground relation between conditions and objects of `X`, choose a
single family of antichains which reads the relation at every generic filter. -/
theorem exists_antichain_reading (P : ForcingPoset M.carrier)
    (hX : X ∈ M.carrier) (hE : E ∈ M.carrier) :
    ∃ F ∈ funsIn M.carrier X (antichainsIn M.carrier P),
      ∀ z ∈ X, ∀ G, IsGeneric P G →
        ((∃ p ∈ G, ZFSet.pair p z ∈ E) ↔ ∃ p ∈ G, p ∈ apply F z) := by
  let Z := ZFSet.pairSep (fun z p ↦ ZFSet.pair p z ∈ E) X P.P
  have hZ : Z ∈ M.carrier := pairSep_mem (by zfdef) hX P.P_mem
  have hs : Z ⊆ ZFSet.prod X P.P := by
    intro t ht
    obtain ⟨z, hz, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp ht
    exact ZFSet.pair_mem_prod.mpr ⟨hz, hp⟩
  obtain ⟨τ, hτ, hn, hr⟩ := Unpredictable.exists_set_name P hX hZ hs
  obtain ⟨F, hF, -, h⟩ := ccc_nice_antichain_map M P hX hτ hn
  refine ⟨F, hF, fun z hz G hg ↦ ?_⟩
  rw [← show z ∈ val G τ ↔ ∃ p ∈ G, p ∈ apply F z from
    (h z hz _ hg).trans (exists_congr fun _ ↦ and_comm), hr _ hg z]
  exact exists_congr fun p ↦ and_congr_right fun hp ↦
    ⟨fun he ↦ pair_mem_pairSep.mpr ⟨hz, hg.subset hp, he⟩, fun he ↦
      (pair_mem_pairSep.mp he).2.2⟩

/-- Read all events of a ground relation by antichains, almost everywhere. -/
theorem MeasureRep.exists_event_reading (m : MeasureRep.{u, v} M.carrier P)
    (hX : X ∈ M.carrier) (hE : E ∈ M.carrier) :
    ∃ F ∈ funsIn M.carrier X (antichainsIn M.carrier P),
      ∀ z ∈ X, ∀ᵐ x ∂m.μ, x ∈ m.event (fun p ↦ ZFSet.pair p z ∈ E) ↔
        x ∈ m.event (fun p ↦ p ∈ apply F z) := by
  obtain ⟨F, hF, hr⟩ := exists_antichain_reading P hX hE
  refine ⟨F, hF, fun z hz ↦ ?_⟩
  filter_upwards [m.ae_isGeneric] with x hx
  rw [mem_event_iff, mem_event_iff]
  exact hr z hz _ hx

/-- A union of represented conditions in a subposet is measurable for its
generated sigma algebra. -/
theorem IsSubRep.measurableSet_event {m : MeasureRep.{u, v} M.carrier P}
    {Q : ForcingPoset M.carrier} (hQ : IsSubRep m Q) {A : ZFSet.{u}} (hA : A ⊆ Q.P) :
    MeasurableSet[hQ.rep.sigma] (m.event (fun p ↦ p ∈ A)) :=
  .biUnion (MeasureRep.countable_setOf _) fun _ h ↦ hQ.rep.measurableSet_sigma (hA h.2)

end TopologyByExample.Forcing
