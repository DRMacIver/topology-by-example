/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeTower.Antichains
public import TopologyByExample.Forcing.FreeTower.Common
import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Identity
import TopologyByExample.Forcing.FilledTowers.Orbit.NoTree
import TopologyByExample.Forcing.FilledTowers.Orbit.Transport
import TopologyByExample.Forcing.FreeBook.Products
import TopologyByExample.Forcing.HereditaryRows.FreeReduction
import TopologyByExample.Forcing.HechlerSplitting.Shift
import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Colouring every thin forest in the last model

A bounded table reads the forest in a sufficiently late prefix. The common
forest for that stage contains an image of the given one. Its translates
are forests as well, so the orbit order specialises the common forest.
Pulling back along the embedding gives the desired partial colouring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeTower.Scheduled

open TransitiveModel FreeBranches FreePoset MixedTower MixedTower.Orbit Book

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {A S : ZFSet.{u}}
  {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

private theorem admissible (h : Scheduled c B A) {β : ZFSet.{u}} (hβ : β ∈ κ)
    (hn : β ∉ c.D.T) {K : Set ZFSet.{u}} (hk : IsGeneric (B.poset (B.index_lt hβ)) K) :
    CoherentTree.IndexTree (B.ext β K) W (B.listed (B.index_lt hβ) (c.proposal β) K) := by
  obtain ⟨U, -, hu, -, he⟩ := (h.proposed _ hβ hn).2 K hk
  rw [he, ← B.aleph1_stage _ hk]
  exact prune_tree (V := (M.extend _ hk).carrier) hu

private theorem capture (h : Scheduled c B A) (hl : FreeBook.Lists M A)
    (hg : IsGeneric (B.poset B.index_top) G) (hs : Thin (M.extend _ hg).carrier S)
    (ho : ∀ y ∈ aleph1In (M.extend _ hg).carrier,
      OrderedBelow (aleph1In (M.extend _ hg).carrier) S y) :
    ∃ β, ∃ hβ : β ∈ κ, c.Coding W β ∧
      ∃ e ∈ (M.extend _ hg).carrier, Embeds (M.extend _ hg).carrier S e
        (B.listed (B.index_lt hβ) (c.proposal β) (B.res G β)) := by
  have hw := B.aleph1_stage B.index_top hg
  have hss : S ⊆ ZFSet.prod W W := fun p hp ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := hs.sub p hp
    exact hw ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  obtain ⟨F, hf, -, hfs⟩ := (fsFrame M.carrier).exists_name_of_subset B.mem B.func B.index_top
    (B.hasCCC B.index_top) hg hs.mem hss
  obtain ⟨x, hx, δ, hδ, htab⟩ := hl.table hf
  obtain ⟨γ, hγ, hsup⟩ := fsNicePreorder_support_bound hf
  obtain ⟨α, hα, hδα, hγα⟩ := FilteredBook.exists_max hδ hγ
  obtain ⟨β, hβ, hαβ, hn, hn', htag⟩ := h.late ∅ ZFSet.omega_zero _ hα
  have hδβ := (isOrdinal_aleph2In.mem hδ).mem_of_subset_of_mem
    (isOrdinal_aleph2In.mem hβ) hδα hαβ
  have hγβ := (isOrdinal_aleph2In.mem hγ).mem_of_subset_of_mem
    (isOrdinal_aleph2In.mem hβ) hγα hαβ
  have htask : c.Task β := fun e ↦ empty_ne_zfNat_one (htag.symm.trans e)
  refine ⟨β, hβ, ⟨hn, hn', htask⟩, ?_⟩
  have hi := B.index_lt hβ
  have hb := B.subset_of_mem B.index_top hβ
  have hk := res_generic B.index_top hi hb hg
  have hKN := Book.extend_mono B.index_top hi hb hg hk
  have he : B.listed hi F (B.res G β) = S :=
    (FilteredBook.evalRel_eq B.mem B.func hβ hγ (isOrdinal_aleph2In.mem hβ |>.isTransitive _ hγβ)
      hsup hg hk rfl).trans hfs
  have hm := he ▸ B.listed_mem hi hf hk
  have hw' := B.aleph1_stage hi hk
  have hs' := hs.anti hKN (hw.trans hw'.symm) hm
  obtain ⟨U, -, hu, hc, hp⟩ := (h.proposed β hβ hn).2 _ hk
  obtain ⟨e, hme, hem⟩ := hc x (htab _ hβ hδβ) S hm (by
    rw [hw', ← he]
    exact fun a ha b hb ↦ hx _ a b ha hb) hs'
  rw [hp]
  rw [hw.trans hw'.symm] at ho
  exact ⟨_, hKN hme, (embeds_prune hem hs' ho).of_aleph1_eq (hw.trans hw'.symm)⟩

/-- On an unbounded set the forest embeds into a countably colourable one. -/
theorem coloured (h : Scheduled c B A) (hl : FreeBook.Lists M A)
    (hg : IsGeneric (B.poset B.index_top) G) (hs : Thin (M.extend _ hg).carrier S)
    (ho : ∀ y ∈ aleph1In (M.extend _ hg).carrier,
      OrderedBelow (aleph1In (M.extend _ hg).carrier) S y) :
    Coloured (M.extend _ hg).carrier S := by
  obtain ⟨β, hβ, hn, e, he, hem⟩ := h.capture hl hg hs ho
  have hi := B.index_lt hβ
  have hb := B.subset_of_mem B.index_top hβ
  have hk := res_generic B.index_top hi hb hg
  have := ext_model B.index_top hg
  have := ext_model hi hk
  have hbase := subset_ext hi hk
  obtain ⟨R, hr, X, -, ht, hw⟩ := h.coding _ hβ hn _ hk
  have ha := h.toFollows.active hβ hk ht (h.proposed β hβ hn.1).1 fun _ hh ↦
    .inr (h.admissible hβ hn.1 hh)
  obtain ⟨Y, hy, hcol, hd⟩ := (hw.special (h.special β)).colouring h.table h.layout.stage ha
    (hbase aleph1In_mem) (hbase h.group) (hbase h.inside.stage) (hbase h.codes) hr
    (coord_generic B.index_top hg hβ (h.toFollows.good hβ)) (ext_res_subset B.index_top hi hb hg)
    (coord_mem_ext B.index_top hg hβ)
  refine ⟨_, _, he, hem, Y, hy, ?_⟩
  rw [B.aleph1_stage B.index_top hg]
  refine ⟨hcol, fun n hn' i hi j hj hni hnj hij ↦ ?_⟩
  have htree := h.admissible hβ hn.1 hk
  obtain ⟨a, -, b, -, hpair, hab⟩ := htree.lt _ hij
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
  exact hd n hn' i hi j hj hni hnj hab
    ((Forest.edge_iff h.table.zero htree
      (fun _ hz ↦ (h.toFollows.identity hβ hk ht hz).symm) hi hj).mpr hij)

theorem noTree (h : Scheduled c B A) (hl : FreeBook.Lists M A)
    (hg : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hg).carrier :=
  noTree_of_coloured fun _ ↦ h.coloured hl hg

end TopologyByExample.Forcing.FreeTower.Scheduled
