/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Formula
import TopologyByExample.Forcing.ForestNodes.Realization
import TopologyByExample.Forcing.ForestNodes.Colourings
import TopologyByExample.Forcing.Names.Relation
import TopologyByExample.Forcing.PnRows.NextStage
import TopologyByExample.Forcing.PnRows.CentredOrder
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Centred families after specialising a forest

At a successor stage we use a ground-model numbering of all finite relations, and the iterand is
the corresponding copy of the order colouring a forest with countably many predecessor traces.
The forest itself can depend on the earlier generic. A companion name lets us use the finite
realization theorem on the blocks of the last coordinates of a given family. In each resulting
generic the union of the legal codes has a number, which yields a lower bound in the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel CoherentTree

/-- A specialisation stage with a fixed listing of the finite colourings. -/
def ForestStage (V : Set ZFSet.{u}) [TransitiveModel V] (R ρ : ZFSet.{u}) : Prop :=
  ∃ T ∈ V, IndexTree V (aleph1In V) T ∧ EarlyPredecessors (aleph1In V) T ∧
    Numbered (aleph1In V) T ρ R

variable {M : CTM.{u}} {Nice : CTM.{u} → Prop} {α ρ : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

private theorem listed_name (B : Book M) (hα : α ∈ aleph2In M.carrier) {F : ZFSet.{u}}
    (hF : F ∈ fsNicePreorders M.carrier) :
    ∃ ν ∈ M.carrier, IsName (B.poset (B.index_lt hα)).P ν ∧
      ∀ G, IsGeneric (B.poset (B.index_lt hα)) G → B.listed (B.index_lt hα) F G = val G ν := by
  have hO := aleph1In_mem (M := M.carrier)
  have hf := trans fsNicePreorders_mem hF
  have hr := ran_mem hf
  obtain ⟨ν, hν, hn, he⟩ := exists_name_of_relation (Q := B.poset (B.index_lt hα))
    (prod_mem hO hO) (R := fun z p ↦ ∃ A ∈ ran F, ZFSet.pair z A ∈ F ∧ p ∈ A) (by zfdef)
  refine ⟨ν, hν, hn, fun G hG ↦ ZFSet.ext fun z ↦ ?_⟩
  unfold Book.listed
  rw [FSBook.mem_evalRel_iff hF, he G hG, ZFSet.mem_prod]
  simp only [mem_genericSet hG.subset]
  exact and_congr_right fun _ ↦
    ⟨fun ⟨A, hA, hz, p, hp, hpG⟩ ↦ ⟨p, hpG, A, hA, hz, hp⟩,
      fun ⟨p, hpG, A, hA, hz, hp⟩ ↦ ⟨A, hA, hz, p, hp, hpG⟩⟩

private theorem forest_name (B : Book M) (hα : α ∈ aleph2In M.carrier)
    (hr : ρ ∈ M.carrier)
    (h : ∀ G, ∀ hG : IsGeneric (B.poset (B.index_lt hα)) G,
      ForestStage (M.extend _ hG).carrier (B.rel hα G) ρ) :
    ∃ ν, ForestName M (B.poset (B.index_lt hα)) ν ∧
      ∀ G, IsGeneric (B.poset (B.index_lt hα)) G → Numbered W (val G ν) ρ (B.rel hα G) := by
  obtain ⟨F, hF, he⟩ := B.exists_companion_name hα pure_companion (B.name_mem hα)
    (pair_mem hr omega_mem) fun G hG ↦ by
      obtain ⟨T, hm, ht, htr, hn⟩ := h G hG
      rw [B.aleph1_stage (B.index_lt hα) hG] at ht htr hn
      refine ⟨T, hm, fun z hz ↦ ?_, ρ, ZFSet.omega, rfl, fun _ ↦ ht, htr, hn⟩
      obtain ⟨x, hx, y, hy, rfl, -⟩ := ht.lt z hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  obtain ⟨ν, hν, hn, hv⟩ := listed_name B hα hF
  have key (G) (hG : IsGeneric (B.poset (B.index_lt hα)) G) :
      IndexTree (M.extend _ hG).carrier W (val G ν) ∧ EarlyPredecessors W (val G ν) ∧
        Numbered W (val G ν) ρ (B.rel hα G) := by
    obtain ⟨r, w, hp, ht, htr, hnum⟩ := he G hG
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair ρ ZFSet.omega = ZFSet.pair r w from hp)
    rw [← hv G hG]
    exact ⟨ht rfl, htr, hnum⟩
  exact ⟨ν, ⟨hν, hn, fun G hG ↦ (key G hG).1, fun G hG ↦ (key G hG).2.1⟩,
    fun G hG ↦ (key G hG).2.2⟩

/-- The centred-family property passes through specialisation of a forest with countably
many predecessor traces, using a fixed numbering of all finite relations. -/
theorem HasCentred.next_of_forest (B : Book M) (hα : α ∈ aleph2In M.carrier)
    (hP : HasCentred M Nice (B.poset (B.index_lt hα))) (ht : IsThinning M Nice)
    (hr : ρ ∈ M.carrier) (hl : IsFiniteListing W ρ)
    (h : ∀ G, ∀ hG : IsGeneric (B.poset (B.index_lt hα)) G,
      ForestStage (M.extend _ hG).carrier (B.rel hα G) ρ) :
    HasCentred M Nice (B.poset (B.index_succ hα)) := by
  classical
  obtain ⟨ν, hn, hnum⟩ := forest_name B hα hr h
  intro f hf hff I hI hIs hIu
  obtain ⟨q, hq, hqf, s, hs, hsf, he⟩ := B.exists_family_coordinates hα hf hff
  obtain ⟨K, hKI, d, m, hb, hshare⟩ := hl.blocks hr hs hsf hI hIs hIu
  obtain ⟨N, hN, L, hL, hLK, hLu, hbound⟩ :=
    hn.centred_blocks ht (B.hasCCC (B.index_lt hα)) hP hb hq hqf
  refine ⟨N, hN, L, hL, fun _ hx ↦ hKI (hLK hx), hLu, fun F hF ↦ ?_⟩
  have hFK {k} (hk : k ∈ F) := hLK (hF k hk)
  have hFW {k} (hk : k ∈ F) := hb.sub (hFK hk)
  obtain ⟨G, hG, hqG, hap⟩ := hbound F hF
  obtain ⟨ζ, hζ, hle⟩ := hl.combine F (fun _ hk ↦ apply_mem_codomain hsf (hFW hk))
    (fun k hk l hl ↦ hshare k (hFK hk) l (hFK hl)) hap
  obtain ⟨p, hp, hpf⟩ := B.exists_lower hα hG hζ (F.image (apply f)) fun c hc ↦ by
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hc
    obtain ⟨h1, h2, -⟩ := he i (hFW hi)
    refine ⟨apply_mem_codomain hff (hFW hi), h1 ▸ hqG i hi, fun hd ↦ ?_⟩
    rw [← h2 hd]
    exact (hnum G hG _ hζ _ (apply_mem_codomain hsf (hFW hi))).mpr (hle i hi)
  exact ⟨p, hp, fun i hi ↦ hpf _ (Finset.mem_image_of_mem _ hi)⟩

assert_standard_axioms HasCentred.next_of_forest

end TopologyByExample.Forcing.PnRows
