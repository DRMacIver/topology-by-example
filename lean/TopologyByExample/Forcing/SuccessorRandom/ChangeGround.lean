/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Easton.Transport
public import TopologyByExample.Forcing.Random.ChainCondition

/-!
# Random forcing in two models with the same short sequences

A random condition on an index set is coded by a countable list of indices and a tree
of finite binary sequences. If the larger model has no new countable sequences of old
objects, the random order is unchanged. We can therefore apply the transport theorem
for a common generic to the random forcing as computed in each model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ShortSequences

open TransitiveModel

variable {κ I : ZFSet.{u}}

/-- Countable supports and positive trees give the same order in the larger model. -/
theorem randomPoset_eq {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (h : ShortSequences V W κ) (hw : ZFSet.omega ∈ κ) (hI : I ∈ V) (hω : ZFSet.omega ⊆ I) :
    randomPoset W I (h.subset hI) hω = (randomPoset V I hI hω).over h.subset := by
  have he : funsIn W ZFSet.omega I = funsIn V ZFSet.omega I := by
    ext e
    rw [mem_funsIn omega_mem (h.subset hI), mem_funsIn omega_mem hI]
    exact ⟨fun ⟨hm, hu⟩ ↦ ⟨h.mem hw hI hm hu, hu⟩, fun ⟨hm, hu⟩ ↦ ⟨h.subset hm, hu⟩⟩
  have ht := h.powersetIn_eq hw rndBinSeqs_mem isCountableIn_rndBinSeqs
  have hp : rndPosetP W I = rndPosetP V I := by
    ext p
    rw [mem_rndPosetP (h.subset hI), mem_rndPosetP hI, he, ht]
  refine ForcingPoset.ext hp ?_ rfl
  change rndPosetLe W I = rndPosetLe V I
  unfold rndPosetLe
  rw [hp, he, ht]

/-- A random generic over the larger model works over the smaller one, and the two
extensions still have the same short sequences. -/
theorem random {M N : CTM.{u}} (h : ShortSequences M.carrier N.carrier κ) (ho : κ.IsOrdinal)
    (hw : ZFSet.omega ∈ κ) (hI : I ∈ M.carrier) (hω : ZFSet.omega ⊆ I) {G : Set ZFSet.{u}}
    (hG : IsGeneric (randomPoset N.carrier I (h.subset hI) hω) G) :
    ∃ hM : IsGeneric (randomPoset M.carrier I hI hω) G,
      ShortSequences (M.extend _ hM).carrier (N.extend _ hG).carrier κ := by
  have hp := randomPoset_hasCCC (h.subset hI) hω
  revert hG
  rw [h.randomPoset_eq hw hI hω] at hp ⊢
  exact fun hg ↦ ⟨hg.ground, h.over ho hw hp hg⟩

end TopologyByExample.Forcing.ShortSequences
