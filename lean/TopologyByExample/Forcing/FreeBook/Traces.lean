/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.SplitSupports
public import TopologyByExample.Forcing.FreeBook.Chain
public import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Supporting initial restrictions of arbitrary relations

Take one nice name for an entire relation. Whenever a submodel contains the table of
antichains and every ordinal below δ, it also contains every condition used to read the
restriction to δ × δ. The covering sequence then works for all the required cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel Book

variable {M : CTM.{u}} {B : Book M} {A H N F K θ Z δ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "κ" => aleph2In M.carrier
local notation "W" => aleph1In M.carrier
local notation "O" => ZFSet.prod W W
local notation "P" => B.poset B.index_top
local notation "U" => funsIn M.carrier O (antichainsIn M.carrier P)

private theorem reads_trace (hg : IsGeneric P G) (hF : F ∈ U)
    (hread : ∀ e ∈ O, e ∈ Z ↔ ∃ p ∈ apply F e, p ∈ G)
    (hδ : δ ∈ W) (k : B.Submodel A θ K) (hf : F ∈ K) (hs : δ ⊆ K) :
    ReadBy B (genericSet P G) K (Z ∩ ZFSet.prod δ δ) := by
  have hO : O ∈ M.carrier := prod_mem aleph1In_mem aleph1In_mem
  have hδ' := trans aleph1In_mem hδ
  have hd := prod_mem hδ' hδ'
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨hv, hff⟩ := (mem_funsIn hO (antichainsIn_mem P)).mp hF
  let T := ZFSet.pairSep (fun e p ↦ e ∈ ZFSet.prod δ δ ∧ p ∈ apply F e) O (P).P
  have ht : T ∈ M.carrier := pairSep_mem (by zfdef) hO (P).P_mem
  refine ⟨fun e he ↦ ?_, T, (mem_powersetIn (prod_mem hO (P).P_mem)).mpr
    ⟨ht, fun z hz ↦ ?_⟩, fun e he ↦ ?_⟩
  · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_inter.mp he).2
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hδ hx,
      isOrdinal_aleph1In.isTransitive _ hδ hy⟩
  · obtain ⟨e, he, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨he, hp⟩
  rw [ZFSet.mem_inter, hread _ he]
  constructor
  · rintro ⟨⟨p, hp, hpg⟩, hed⟩
    have hek : e ∈ K := by
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hed
      exact k.pair (hs hx) (hs hy)
    obtain ⟨hv, ha⟩ := (mem_antichainsIn P).mp (apply_mem_codomain hff he)
    have hpk := k.countable_sub (k.lookup hf hek) (hccc _ hv ha) hp
    exact ⟨p, ZFSet.mem_inter.mpr ⟨hpk, ha.1 hp⟩, (mem_genericSet hg.subset).mpr hpg,
      pair_mem_pairSep.mpr ⟨he, ha.1 hp, hed, hp⟩⟩
  rintro ⟨p, _, hpg, ht⟩
  obtain ⟨_, _, hed, hp⟩ := pair_mem_pairSep.mp ht
  exact ⟨⟨p, hp, (mem_genericSet hg.subset).mp hpg⟩, hed⟩

/-- Choose the sequence covering supports of restrictions to sufficiently large cuts.
The extra lower bound on the cut lets the same statement handle countable relations. -/
theorem SupportRelation.stages {hg : IsGeneric P G} (hn : SupportRelation hg H N)
    (hm : ∀ K ∈ H, ∃ θ, B.Submodel A θ K) (hc : ∀ F ∈ U, Captures M.carrier H F)
    (hZ : Z ∈ (M.extend P hg).carrier) :
    ∃ a ∈ (M.extend P hg).carrier, ZFSet.IsFunc W κ a ∧
      ∀ f ∈ (M.extend P hg).carrier, ZFSet.IsFunc W W f → ∀ d ∈ W, ∃ δ ∈ W,
        d ∈ δ ∧ (∀ ξ ∈ δ, apply f ξ ∈ δ) ∧
          ∃ C ∈ (M.extend P hg).carrier, C ⊆ κ ∧ IsCountableIn (M.extend P hg).carrier C ∧
            ZFSet.pair C (Z ∩ ZFSet.prod δ δ) ∈ N ∧ ∀ i ∈ C, ∃ ξ ∈ δ, ZFSet.pair ξ i ∈ a := by
  let V := (M.extend P hg).carrier
  have hsub : M.carrier ⊆ V := subset_genericExtension P hg.one_mem
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  have he : aleph1In V = W := ccc_aleph1In_eq M P hccc hg
  have hO : O ∈ M.carrier := prod_mem aleph1In_mem aleph1In_mem
  obtain ⟨τ, hτ, hτn, rfl⟩ := hZ
  obtain ⟨F, hF, _, hread⟩ := ccc_nice_antichain_map M P hO hτ hτn
  obtain ⟨a, ha, haf, ht⟩ := (hc _ hF).lift hsub he
  refine ⟨a, ha, haf, fun f hf hff d hd ↦ ?_⟩
  obtain ⟨δ, hδ, hdδ, hfix, K, hk, hfk, hδk, hb⟩ := ht f hf hff d hd
  obtain ⟨θ, k⟩ := hm _ hk
  have hC := inter_mem k.internal aleph2In_mem
  obtain ⟨e, he, hi⟩ := isCountableIn_of_subset hC k.internal
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) k.countable
  have hz : val G τ ∈ V := ⟨τ, hτ, hτn, rfl⟩
  have hδv := hsub (trans aleph1In_mem hδ)
  exact ⟨δ, hδ, hdδ, hfix, _, hsub hC, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
    ⟨e, hsub he, hi⟩, (hn _ _).mpr ⟨inter_mem hz (prod_mem hδv hδv), K, hk, rfl,
      reads_trace hg hF (fun e h ↦ hread e h G hg) hδ k hfk hδk⟩, hb⟩

end TopologyByExample.Forcing.FreeBook
