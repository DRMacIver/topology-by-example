/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Values
public import TopologyByExample.Forcing.HechlerSplitting.Pairing
import TopologyByExample.Forcing.FormulaMeta.Parameters
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Hechler stages with fixed stems

When two filters give the same extension, their Hechler orders are presentations of the
same preorder. Two presentations of one index can always be refined to matching conditions
because its stem is independent of the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel FSFrame

variable {M : CTM.{u}} {B : Book M} {A β i j g g' : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- The order at this stage is the one obtained from the list. -/
def Listed (B : Book M) (A : ZFSet.{u}) {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :=
  ∀ G, IsGeneric (B.poset (B.index_lt hβ)) G → ∀ i ∈ aleph1In M.carrier,
    ∀ j ∈ aleph1In M.carrier, ZFSet.pair i j ∈ B.rel hβ G ↔ OrderAt A β (B.gset β G) i j

/-- Equality of the two conditions across the presentations. -/
def Correspond (A β g g' i j : ZFSet.{u}) : Prop :=
  headAt A β i = headAt A β j ∧ readBound g (nameAt A β i) = readBound g' (nameAt A β j)

theorem Correspond.symm (h : Correspond A β g g' i j) : Correspond A β g' g j i :=
  ⟨h.1.symm, h.2.symm⟩

variable (ha : Listing M.carrier A) (hβ : β ∈ aleph2In M.carrier) (hl : Listed B A hβ)
  (hg : IsGeneric (B.poset (B.index_lt hβ)) G) (hh : IsGeneric (B.poset (B.index_lt hβ)) H)
  (he : B.ext β G = B.ext β H)

include ha hl hg in
theorem Listed.copy :
    ∃ e ∈ (M.extend _ hg).carrier, IsCopy (M.extend _ hg).carrier (B.rel hβ G)
      (aleph1In M.carrier) e := by
  have hm : M.carrier ⊆ (M.extend _ hg).carrier := Book.subset_ext (B.index_lt hβ) hg
  let E (i y : ZFSet.{u}) := y = ZFSet.pair (headAt A β i) (readBound (B.gset β G) (nameAt A β i))
  have hd : Definable2 (M.extend _ hg).carrier E := by
    have hA := hm ha.mem
    have ht := hm (trans aleph2In_mem hβ)
    have hG : B.gset β G ∈ (M.extend _ hg).carrier := Book.gset_mem_ext (B.index_lt hβ) hg
    unfold E Definable2
    zfparams [hA, ht, hG] using [term_headAt, term_readBound, term_nameAt]
  refine ⟨_, pairSep_mem hd (hm aleph1In_mem)
    (prod_mem natSeqs_mem (funsIn_mem natSeqs_mem omega_mem)), fun i hi ↦ ?_,
    fun s hs φ hφ ↦ ?_, ?_, fun i hi j hj s _ t _ φ _ ψ _ h h' ↦ ?_⟩
  · have hs := (ha.at_index hβ hi).1
    have hf := ha.bound_mem hβ hg hi
    exact ⟨_, hs, _, hf, pair_mem_pairSep.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hs, hf⟩, rfl⟩⟩
  · obtain ⟨i, hi, hs', hf'⟩ := ha.realize hβ hg hs hφ
    exact ⟨i, hi, pair_mem_pairSep.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩, by
      unfold E; rw [hs', hf']⟩⟩
  · have hi : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
    have hf := ha.bound_mem hβ hg hi
    rw [nameAt, ha.zero β hβ, pairSnd_pair, readBound_empty] at hf
    refine ⟨_, hf, fun s hs ↦
      ((pair_mem_iff_eq_apply ((mem_funsIn natSeqs_mem omega_mem).mp hf).2 hs).mp
      (ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_singleton.mpr rfl⟩)).symm, pair_mem_pairSep.mpr
      ⟨hi, ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hf⟩, ?_⟩⟩
    unfold E headAt nameAt
    rw [ha.zero β hβ, pairFst_pair, pairSnd_pair, readBound_empty]
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (pair_mem_pairSep.mp h).2.2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (pair_mem_pairSep.mp h').2.2
    exact hl G hg i hi j hj

private theorem move_bound {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {f : ZFSet.{u}} (h : V = W) (hf : f ∈ funsIn V natSeqs ZFSet.omega) :
    f ∈ funsIn W natSeqs ZFSet.omega := by
  subst W
  exact hf

include ha hg hh he

theorem Listing.correspond (hi : i ∈ aleph1In M.carrier) :
    ∃ j ∈ aleph1In M.carrier, Correspond A β (B.gset β G) (B.gset β H) i j := by
  have hf := ha.bound_mem hβ hg hi
  have hm : (M.extend _ hg).carrier = (M.extend _ hh).carrier := he
  obtain ⟨j, hj, hs, h⟩ := ha.realize hβ hh (ha.at_index hβ hi).1 (move_bound hm hf)
  exact ⟨j, hj, hs.symm, h.symm⟩

include hl

theorem Listed.transport (hgood : B.Good β) :
    Pairing.Transport (aleph1In M.carrier) (B.rel hβ G) (B.rel hβ H)
      (Correspond A β (B.gset β G) (B.gset β H)) := by
  refine Pairing.Transport.of_le (Book.rel_isPre hβ hgood hh)
    (fun _ hi ↦ ha.correspond hβ hg hh he hi) fun i hi j hj h k hk l hl' h' hm ↦ ?_
  rw [hl H hh j hj l hl', OrderAt, ← h.1, ← h.2, ← h'.1, ← h'.2]
  exact (hl G hg i hi k hk).mp hm

theorem Listed.start (hi : i ∈ aleph1In M.carrier) :
    ∃ j k, ZFSet.pair j i ∈ B.rel hβ G ∧ ZFSet.pair k i ∈ B.rel hβ H ∧
      Correspond A β (B.gset β G) (B.gset β H) j k := by
  have hm : (M.extend _ hg).carrier = (M.extend _ hh).carrier := he
  obtain ⟨φ, hφ, hf⟩ := exists_upper (ha.bound_mem hβ hg hi)
    (move_bound hm.symm (ha.bound_mem hβ hh hi))
  have hs := (ha.at_index hβ hi).1
  obtain ⟨j, hj, hs', hφ'⟩ := ha.realize hβ hg hs hφ
  obtain ⟨k, hk, hs'', hφ''⟩ := ha.realize hβ hh hs (move_bound hm hφ)
  refine ⟨j, k, (hl G hg _ hj _ hi).mpr ?_, (hl H hh _ hk _ hi).mpr ?_,
    hs'.trans hs''.symm, hφ'.trans hφ''.symm⟩
  · rw [OrderAt, hs', hφ']
    exact HLe.of_values fun u hu ↦ (hf u hu).1
  rw [OrderAt, hs'', hφ'']
  exact HLe.of_values fun u hu ↦ (hf u hu).2

end TopologyByExample.Forcing.Hechler
