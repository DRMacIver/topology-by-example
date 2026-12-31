/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Criteria
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.LabelCovers.Limit.Common
import TopologyByExample.Forcing.LabelCovers.Limit.Match
import TopologyByExample.Forcing.LabelCovers.Many
import TopologyByExample.Forcing.LabelCovers.Lists

/-!
# Preservation of the label tests at a limit of finite support

Separate the supports of an unbounded family. At a stage above the common
root, unboundedly many prefixes are simultaneously active in one generic
filter. The intermediate model supplies both finite covers and infinitely
many matches for each high agreement test. Amalgamation of the disjoint
tails turns these witnesses into the ground preservation criteria.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open Limit

variable {M : CTM.{u}} {T : Book M} {B H α : ZFSet.{u}}

private theorem limit_hits (h : Good M.carrier B H) (hα : T.Index α) (h0 : α ≠ ∅)
    (hlim : ∀ β ∈ α, insert β β ∈ α)
    (ih : ∀ β ∈ α, ∀ hβ : T.Index β, ∀ K, ∀ hK : IsGeneric (T.poset hβ) K,
      Good (M.extend _ hK).carrier B H)
    {n J f p : ZFSet.{u}} (hn : n ∈ ZFSet.omega)
    (hJ : J ∈ M.carrier) (hj : J ⊆ aleph1In M.carrier) (hu : IsCofinalAleph1In M.carrier J)
    (hf : f ∈ M.carrier) (hff : ZFSet.IsFunc J (funsIn M.carrier n B) f)
    (hp : p ∈ M.carrier) (hpf : ZFSet.IsFunc J (T.poset hα).P p) :
    Hit (T.poset hα) (fun i j ↦ j ∈ i) H n J f p ∧
      Hit (T.poset hα) (fun i j ↦ i ∈ j) H n J f p := by
  obtain ⟨I, hI, hij, β, hb, hd, hβ, K, hK, L, ha⟩ :=
    active_selection hα h0 hlim hJ hj hu hp hpf
  have he := ccc_aleph1In_eq M _ (T.hasCCC hβ) hK
  have hm : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hg := ih β hb hβ K hK
  have hl : L ⊆ J := fun _ hx ↦ hij (ha.sub hx)
  have hs : L ⊆ aleph1In (M.extend _ hK).carrier := he.symm ▸ fun _ hx ↦ hj (hl hx)
  rw [tuples_eq h.mem hg.mem hn] at hff
  exact ⟨ha.hit hα hb hd (by zfdef) hI hij hj hp hpf h.marks hn hf
    (hg.many_left_subset hn ha.mem hs ha.cofinal (hm hJ) hl (hm hf) hff),
    ha.hit hα hb hd (by zfdef) hI hij hj hp hpf h.marks hn hf
      (hg.many_right_subset hn ha.mem hs ha.cofinal (hm hJ) hl (hm hf) hff)⟩

/-- A nonzero limit preserves the label tests if every earlier stage does. -/
theorem Good.keeps_limit (h : Good M.carrier B H) (hα : T.Index α) (h0 : α ≠ ∅)
    (hlim : ∀ β ∈ α, insert β β ∈ α)
    (ih : ∀ β ∈ α, ∀ hβ : T.Index β, ∀ K, ∀ hK : IsGeneric (T.poset hβ) K,
      Good (M.extend _ hK).carrier B H) : Keeps (T.poset hα) B H := by
  refine ⟨fun _ hn _ hJ hj hu _ hf hff _ hp hpf ↦
      (limit_hits h hα h0 hlim ih hn hJ hj hu hf hff hp hpf).1,
    fun _ hn _ hJ hj hu _ hf hff _ hp hpf ↦
      (limit_hits h hα h0 hlim ih hn hJ hj hu hf hff hp hpf).2, ?_⟩
  intro J hJ hj hu f hf hff hh p hp hpf
  obtain ⟨I, _, hij, β, hb, hd, hβ, K, hK, L, ha⟩ :=
    active_selection hα h0 hlim hJ hj hu hp hpf
  have he := ccc_aleph1In_eq M _ (T.hasCCC hβ) hK
  have hm : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hl : L ⊆ J := fun _ hx ↦ hij (ha.sub hx)
  have hs : L ⊆ aleph1In (M.extend _ hK).carrier := he.symm ▸ fun _ hx ↦ hj (hl hx)
  exact ha.joint hα hb hd hij hj hpf ((ih β hb hβ K hK).cover_subset ha.mem hs ha.cofinal
    (hm hJ) hl (hm hf) hff (fun i hi ↦ hh i (hl hi)))

end TopologyByExample.Forcing.LabelCovers
