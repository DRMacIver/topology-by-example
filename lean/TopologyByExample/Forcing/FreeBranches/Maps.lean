/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Embeds
public import TopologyByExample.Forcing.FreeBranches.Preimage
public import TopologyByExample.Forcing.FreeBranches.Capture
public import TopologyByExample.Forcing.Boolean.Lift

/-!
# Partial embeddings from a generic system of branches

The preparation may have been defined in a smaller model. We use
genericity over the model containing the individual relation to meet
the requests to avoid finitely many edges. Each request still has
witnesses in the original order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows FreePoset

variable {M N V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel V]
  {I J S i γ : ZFSet.{u}} {hI : I ∈ M} {G : Set ZFSet.{u}} {inc : M ⊆ N}
  {test : ZFSet.{u} → ZFSet.{u} → Prop}

local notation "W" => aleph1In M
local notation "F" => finSubsetsIn M (aleph1In M)

/-- On one index meet any unbounded definable request, with the label equal to the rank. -/
theorem fresh (hg : IsGeneric ((prep hI).lift inc) G) (hr : Ranked I W) (hi : i ∈ I)
    {L : ZFSet.{u} → Prop} (hL : Definable1 N L)
    (hu : ∀ α ∈ W, ∃ z ∈ i, α ∈ fst z ∧ L (fst z)) (hγ : γ ∈ W) :
    ∃ z ∈ i, γ ∈ fst z ∧ At (trace hI G) i z (fst z) ∧ L (fst z) := by
  have hiV := inc (trans hI hi)
  have hgv := inc (trans aleph1In_mem hγ)
  let Q (q : ZFSet.{u}) := ∃ z ∈ i, γ ∈ fst z ∧ At q i z (fst z) ∧ L (fst z)
  have hQ : Definable1 N Q := by
    unfold Q At
    zfdef [hL, definable_fst (V := N)] <;> exact fun _ h ↦ fst_mem h
  obtain ⟨q, hq, z, hz, hz', ha, ht'⟩ := hg.meets_of_refinements hQ fun p hp ↦ by
    obtain ⟨δ, hδ, hb⟩ := bound hr (hg.of_lift.subset hp)
    obtain ⟨α, hα, h₁, h₂⟩ := exists_mem_aleph1In_above hγ hδ
    obtain ⟨z, hz, hl, hav⟩ := hu _ hα
    have hβ := hr i hi z hz
    obtain ⟨r, he, hr⟩ := extend (hg.of_lift.subset hp) hi hz hβ hb (mem_aleph1In_trans hβ h₂ hl)
    exact ⟨r, he.mem_left, he, z, hz, mem_aleph1In_trans hβ h₁ hl, hr, hav⟩
  exact ⟨z, hz, hz', (mem_trace hg.of_lift).mpr ⟨q, hq, ha⟩, ht'⟩

/-- Each selected branch gives a partial map into the common relation. -/
theorem embeds (hg : IsGeneric ((prep hI).lift inc) G) (hr : Ranked I W) (hi : i ∈ I)
    (hj : i ∈ J) (hn : aleph1In N = W) (he : aleph1In V = W)
    (hd : Codes test W F S i) (ht : Thin N S) :
    Embeds V S (graph W (trace hI G) i) (rel test W J (trace hI G)) := by
  have H := systems_generic hg.of_lift
  have hw := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  refine ⟨by rw [he]; exact graph_sub, graph_func ho H.coherent,
    graph_step ho H.coherent hd hj, ?_, fun t htm htf γ hγ ↦ ?_⟩
  · rw [he]
    intro β _ y _ x _ h hxy
    obtain ⟨-, -, z, -, rfl, hz⟩ := pair_mem_pairSep.mp h
    obtain ⟨w, hw, hwx, hs⟩ := pull H.records_sub H.coherent hd hz hxy
    exact ⟨_, (hd.1 w hw).1, hwx.graph H.records_sub hd, hs⟩
  rw [he] at htf hγ ⊢
  let e := graph W (trace hI G) i
  have hc : pre W e t ∈ F := mem_finSubsetsIn_of_finite hw
    (pre_finite ho H.coherent ((finitePartIn_iff htm).mp htf).2) ZFSet.sep_subset
  have hcv := inc (mem_of_mem_finSubsetsIn hw hc)
  have hS := ht.mem
  obtain ⟨z, hz, hl, ha, hv⟩ := fresh hg hr hi
    (L := fun β ↦ ∀ a ∈ pre W e t, ZFSet.pair a β ∉ S) (by zfdef) (fun α hα ↦ by
      have hab := ht.above
      rw [hn] at hab
      obtain ⟨β, hβ, hl, hav⟩ := hab _ hcv
        ((finitePartIn_iff hcv).mpr ((mem_finSubsetsIn_iff hw).mp hc)) α hα
      obtain ⟨z, hz, rfl⟩ := hd.2 β hβ
      exact ⟨z, hz, hl, hav⟩) hγ
  have hzw := (hd.1 z hz).1
  refine ⟨_, hzw, _, hzw, ha.graph H.records_sub hd, hl, hl, fun x hx h ↦ ?_⟩
  obtain ⟨w, hw, hx', he'⟩ := pull H.records_sub H.coherent hd ha h
  exact hv _ (ZFSet.mem_sep.mpr ⟨(hd.1 w hw).1, x, hx, hx'.graph H.records_sub hd⟩) he'

end TopologyByExample.Forcing.FreeBranches
