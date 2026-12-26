/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureStep.Match
public import TopologyByExample.Forcing.CaptureStep.Finite
public import TopologyByExample.Forcing.CaptureBranch.Answers
public import TopologyByExample.Forcing.CaptureBranch.Words
public import TopologyByExample.Forcing.CaptureFrame.Frame

/-!
# A slalom for the passage from a prefix to its successor

For each family of Borel words on the successor forcing and a fixed
pattern, one slalom in the prefix model suffices for all tuples.
It may be replaced by any ground slalom covering all but finitely many
of its relevant pairs. The resulting implications hold for every
column on a cone at the prescribed guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep

open TransitiveModel CaptureTraces CaptureFrame CaptureBorel CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureSucc
open PartitionForcing
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph)

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K W : Set ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f (insert j j)} {c : ℕ → ℕ}

/-- Fan stages supply the required slalom from the node filters at
each stem, for either choice of guide width. -/
theorem fan (link : Link J n U A) (base : Base M.carrier X S)
    (traces : ∀ G, ∀ hG : IsGeneric J.prev.poset G, Traces (M.extend _ hG).carrier X)
    (nodes : ∀ G, ∀ hG : IsGeneric J.prev.poset G, ∀ s ∈ finSeqs ZFSet.omega,
      Capture.Trace.NodeFilter M.carrier (M.extend _ hG).carrier S
        (tests (M.extend _ hG).carrier X S) ((link.system hG).fan s)) :
    LocalEstimate J X := by
  intro G hG m hm c hc Y H ha E he s hs
  have hx := base.mem_X
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have ht := traces _ hG
  have hbase := base.lift hv
  have hl : CaptureRank.Limits (link.system hG) X m :=
    CaptureRank.limits hbase ht.sections hm fun _ hs ↦ (nodes _ hG _ hs).limits
  obtain ⟨P, hp, hp'⟩ := pull_names hG (link.dense hG) (sub_succ _) hx hm ha.mem he
  obtain ⟨L, hl, hh⟩ := hp.pure hv hbase ht.sections hm ht.ccc hl
    (fun _ hs ↦ (nodes _ hG _ hs).lists) hc ha
  refine ⟨L, hl, fun t ht' D hd hfin F hf ↦ ?_⟩
  obtain ⟨k, hk, hsk⟩ := hs.value J.last_mem (ZFSet.mem_irrefl _)
  have ht'' : t ∈ tuples (M.extend _ hG).carrier X m := by
    rw [tuples_ext hv hx hm]
    exact ht'
  obtain ⟨p, hpm, hps, he'⟩ := hh _ (link.table.numbering.stem_at k) _ ht''
  obtain ⟨q, hqm, hqs, hq⟩ := replace_list (fun _ h ↦ (hp.borel _ h).toCode)
    (hv (trans hT ht')) hpm hps (fun K hK hk a ha' ↦ by
      obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (ha.sub ha')
      exact he' _ hK hk _ hi _ ha') hfin
  obtain ⟨ξ, hξ, eq⟩ := link.table.tag hG hk hqm hqs
  have h₀ := J.prev.mem_iff.mp J.prev.poset.one_mem_P
  have hent := (mem_entries (V := M.carrier) (wide := wide)).mpr ⟨hk, hξ⟩
  refine matching hG (link.dense hG) hx hm ht' ha.mem hd he hf hk hsk hξ
    ((lastTree_push h₀ J.last_mem hent).trans eq) hp' ?_
  intro K hK hqK a ha' had hat
  have h := hq _ hK hqK _ ha' had hat
  rw [hp' _ ha'] at h
  exact (link.value_iff hG hs.fn hk hsk hT ht' (he.borel _ ha').toCode).mp h

/-- Marked regions use the same comparison with a tag. The intrinsic
word estimate comes from the family of guides on the tree. -/
theorem tree {C : Plan M.carrier true} {J : C.Iter f (insert j j)}
    (link : CaptureBranch.Link J U A) (base : Base M.carrier X S)
    (sections : ∀ G, ∀ hG : IsGeneric J.prev.poset G, Sections (M.extend _ hG).carrier X)
    (panel : ∀ G, ∀ hG : IsGeneric J.prev.poset G, CaptureBranch.Panel (M.extend _ hG).carrier
      (aleph1In M.carrier) (apply (val G U) (aleph1In M.carrier)) S
      (tests (M.extend _ hG).carrier X S) (val G U))
    (lists : ∀ G, ∀ hG : IsGeneric J.prev.poset G,
      CaptureBranch.AllLists M.carrier (M.extend _ hG).carrier (aleph1In M.carrier) S
        (tests (M.extend _ hG).carrier X S) (val G U)) :
    LocalEstimate J X := by
  intro G hG m hm c hc Y H ha E he s hs
  have hx := base.mem_X
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨P, hp, hp'⟩ := pull_names hG (link.dense hG) (sub_succ _) hx hm ha.mem he
  obtain ⟨L, hl, hh⟩ := (link.system hG).words (panel _ hG) hp hv (base.lift hv)
    (sections _ hG) hm (lists _ hG) hc ha
  refine ⟨L, hl, fun t ht D hd hfin F hf ↦ ?_⟩
  obtain ⟨k, hk, hsk⟩ := hs.value J.last_mem (ZFSet.mem_irrefl _)
  have ht' : t ∈ tuples (M.extend _ hG).carrier X m := by
    rw [tuples_ext hv hx hm]
    exact ht
  obtain ⟨p, hp, hpm, h⟩ := hh _ hk _ ht' D hfin
  obtain ⟨ξ, hξ, eq⟩ := link.table.tag hG hk hp hpm
  have h₀ := J.prev.mem_iff.mp J.prev.poset.one_mem_P
  have hent := (mem_entries (V := M.carrier) (wide := true)).mpr ⟨hk, hξ⟩
  refine matching hG (link.dense hG) hx hm ht ha.mem hd he hf hk hsk hξ
    ((CaptureBranch.last_push h₀ J.last_mem hent).trans eq) hp' ?_
  intro K hK hpK a ha' had hat
  have h' := h _ hK hpK _ ha' had hat
  rw [hp' _ ha'] at h'
  exact (link.value_iff hG hs.fn hk hsk hT ht (he.borel _ ha').toCode).mp h'

/-- The estimate for a scheduled fan step. -/
theorem successor {C : Plan M.carrier} {R : Requirement.{u}}
    (a : Criterion M X S R Z) (o : Origin C X) (B : C.Built R Z d f (insert j j)) :
    LocalEstimate B.iter X := by
  obtain ⟨n, U, A, hserved, link⟩ := B.link
  have ht G (hG : IsGeneric B.iter.prev.poset G) := a.traces o (B.stage j (ZFSet.mem_insert _ _)) hG
  exact fan link a.base ht fun G hG ↦ a.filters link hserved hG (ht G hG)

end TopologyByExample.Forcing.CaptureStep
