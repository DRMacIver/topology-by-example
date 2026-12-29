/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Limit.Prefixes
import TopologyByExample.Forcing.MixedIteration.Stages

/-!
# Amalgamating finitely many active conditions

A finite family of active conditions has a common extension. The generic
filter supplies a single stronger prefix, and the remaining parts of their
supports are pairwise disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Limit

open TransitiveModel

variable {M : CTM.{u}} {T : Book M} {α β I L J p F f : ZFSet.{u}}
  {hβ : T.Index β} {K : Set ZFSet.{u}} {hK : IsGeneric (T.poset hβ) K}

theorem Active.common (h : Active T hβ p I L K hK) (hα : T.Index α) (hb : β ∈ α)
    (hd : Separate I p β) (hp : ∀ i ∈ I, apply p i ∈ (T.poset hα).P)
    (hF : IsFiniteIn M.carrier F) (hs : F ⊆ L) :
    ∃ r ∈ (T.poset hα).P, ∀ i ∈ F, (T.poset hα).Le r (apply p i) := by
  obtain ⟨m, g, _, hgi, hgs⟩ := hF
  let q := fun v ↦ apply p (apply g v)
  have hl (v) (hv : v ∈ zfNat m) : apply g v ∈ L := hs (apply_mem_codomain hgi.1 hv)
  have hq (v) (hv : v ∈ zfNat m) := hp _ (h.sub (hl v hv))
  obtain ⟨r, hr, he⟩ := hK.toIsFilter.exists_forall_lt
    (φ := fun v t ↦ t = restrict (q v) β) m
    fun v hv ↦ ⟨_, h.loaded _ (hl v hv), rfl⟩
  obtain ⟨s, hS, _, _, ht⟩ := Filling.fsIter_exists_common T.mem T.func hα hb
    (hK.subset hr) m (p := q) hq
    (fun v hv w hw hn ↦ hd _ (h.sub (hl v hv)) _ (h.sub (hl w hw))
      (fun h ↦ hn (hgi.apply_inj hv hw h))) (by
      intro v hv
      obtain ⟨_, _, rfl, hu⟩ := he v hv
      exact hu)
  refine ⟨s, hS, fun i hi ↦ ?_⟩
  obtain ⟨v, hv, hi'⟩ := hgs.2 i hi
  rw [← apply_eq_of_mem (isFunction_of_isFunc hgi.1) hi']
  exact ht v hv

theorem Active.joint (h : Active T hβ p I L K hK) (hα : T.Index α) (hb : β ∈ α)
    (hd : Separate I p β) (hs : I ⊆ J) (hj : J ⊆ aleph1In M.carrier)
    (hp : ZFSet.IsFunc J (T.poset hα).P p) (hc : HasCover (M.extend _ hK).carrier L f) :
    Joint (T.poset hα) J f p := by
  obtain ⟨i, hi, F, hF, hfl, hu⟩ := hc
  have he := ccc_aleph1In_eq M _ (T.hasCCC hβ) hK
  have hm : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  rw [he, finSubsetsIn_eq_of_subset hm aleph1In_mem] at hF
  have hij := hs (h.sub hi)
  have hf := insert_mem_finSubsetsIn aleph1In_mem (hj hij) hF
  have hsub : insert i F ⊆ L := by
    intro j hh
    rcases ZFSet.mem_insert_iff.mp hh with rfl | h'
    · exact hi
    exact (ZFSet.mem_inter.mp (hfl h')).1
  obtain ⟨r, hr, hq⟩ := h.common hα hb hd (fun _ hu ↦ apply_mem_codomain hp (hs hu))
    ((mem_finSubsetsIn aleph1In_mem).mp hf).2.2 hsub
  refine ⟨i, hij, F, hF, fun j hj ↦ ?_, hu, r, hr, hq _ (ZFSet.mem_insert _ _),
    fun _ hx ↦ hq _ (ZFSet.mem_insert_of_mem _ hx)⟩
  obtain ⟨hl, hji⟩ := ZFSet.mem_inter.mp (hfl hj)
  exact ZFSet.mem_inter.mpr ⟨hs (h.sub hl), hji⟩

end TopologyByExample.Forcing.LabelCovers.Limit
