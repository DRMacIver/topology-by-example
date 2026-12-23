/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.CoherentProduct
public import TopologyByExample.Forcing.Tall.Narrow
public import TopologyByExample.Forcing.CoherentTree.Poset
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Martin's axiom for posets with ccc product with a tree

Pull the poset back to `ω₁`. Each product test which holds at the end
already holds when its name is considered. Apply the generic filter
principle and close the resulting directed set upwards.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel CoherentTree _root_.TopologyByExample.Forcing.Frame HechlerSouslin

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S W : ZFSet.{u}}

/-- Pullbacks of posets with ccc product pass both tests. -/
theorem pulls_tree (hW : W = aleph1In N) (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S) :
    Pulls N W (TreeAccept S W N)
      (fun Q ↦ HasCCC N (b3ProdPoset Q (b3SouslinTreePoset S hS hT))) := by
  subst W
  intro Q hc R π hπ hπf hπ0 hπs hr
  exact ⟨pulls_accept Q (hasCCC_of_prod hc) R π hπ hπf hπ0 hπs hr,
    linked_of_prod_hasCCC hc hπ hπf hπs hr⟩

/-- In particular all σ-centred orders are treated. -/
theorem pulls_tree_sigma (hW : W = aleph1In N) (hS : S ∈ N)
    (hT : IsBinarySouslinTreeIn N S) :
    Pulls N W (TreeAccept S W N) (IsSigmaCentredIn N) :=
  fun Q hc ↦ pulls_tree hW hS hT Q
    (b3_prod_hasCCC_of_sigmaCentred _ _ hc (b3SouslinTreePoset_hasCCC _ _ _))

theorem RowsFor.martin_tree (hW : W = aleph1In N) (hS : S ∈ N)
    (hT : IsBinarySouslinTreeIn N S) (h : RowsFor N W (TreeAccept S W N)) :
    MartinAxiomFor N (b3SouslinTreePoset S hS hT) := by
  subst W
  intro Q hc hQ A hA hi hd
  have hm := h.meetAt aleph1In_mem (omega_subset_aleph1In ZFSet.omega_zero) (pulls_tree rfl hS hT)
  have hp := Q.P_mem
  have hl := Q.le_mem
  obtain ⟨H, hH, hs, hdir, hit⟩ := hm Q hc hQ A hA hi (fun a p ↦ p ∈ a)
    (by zfdef) fun a ha p hp ↦ by
      obtain ⟨q, hq, hle⟩ := hd a ha p hp
      exact ⟨q, (ZFSet.pair_mem_prod.mp (Q.le_subset hle)).1, hq, hle⟩
  let B := ZFSet.sep (fun p ↦ ZFSet.pair Q.one p ∈ Q.le ∨ ∃ x ∈ H, ZFSet.pair x p ∈ Q.le) Q.P
  have h1 := Q.one_mem
  have hB : B ∈ N := sep_mem_of_definable (by zfdef) hp
  have htop : Q.one ∈ B := ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Or.inl (Q.le_refl _ Q.one_mem_P)⟩
  have sub {x} (hx : x ∈ H) : x ∈ B :=
    ZFSet.mem_sep.mpr ⟨hs hx, Or.inr ⟨x, hx, Q.le_refl x (hs hx)⟩⟩
  refine ⟨B, hB, ZFSet.sep_subset, htop, fun p hpb q hq hle ↦ ?_,
    fun p hpb q hqb ↦ ?_, fun a ha ↦ ?_⟩
  · refine ZFSet.mem_sep.mpr ⟨hq, ?_⟩
    rcases (ZFSet.mem_sep.mp hpb).2 with h | ⟨x, hx, h⟩
    · exact Or.inl (Q.le_trans h hle)
    exact Or.inr ⟨x, hx, Q.le_trans h hle⟩
  · rcases (ZFSet.mem_sep.mp hpb).2 with he | ⟨x, hx, hxp⟩
    · exact ⟨q, hqb, Q.le_trans (Q.le_one _ (ZFSet.sep_subset hqb)) he,
        Q.le_refl _ (ZFSet.sep_subset hqb)⟩
    rcases (ZFSet.mem_sep.mp hqb).2 with he | ⟨y, hy, hyq⟩
    · exact ⟨x, sub hx, hxp, Q.le_trans (Q.le_one x (hs hx)) he⟩
    obtain ⟨z, hz, hzx, hzy⟩ := hdir x hx y hy
    exact ⟨z, sub hz, Q.le_trans hzx hxp, Q.le_trans hzy hyq⟩
  · obtain ⟨x, hx, he⟩ := hit a ha
    exact ⟨x, sub hx, he⟩

variable {M : CTM.{u}} {I : Frame M.carrier} {book raw : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

theorem TreeBook.policy (h : TreeBook I S hb hbf raw) (hW : I.W = aleph1In M.carrier) :
    Policy I hb hbf raw (TreeAccept S I.W) :=
  ⟨(h.toBook hW).ccc, fun α hα ↦ (h α hα).1, fun _ ↦ (h.toBook hW).good,
    fun α hα K hK ha ↦ (((h α hα).2 K hK).resolve_right fun hn ↦ hn.1 ha).2⟩

theorem reflects_tree (hl : Long I) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G) :
    Reflects I hb hbf hG (TreeAccept S I.W) := by
  intro R _ _ h
  obtain ⟨β, hβ⟩ := (ZFSet.eq_empty_or_nonempty I.L).resolve_left hl.lim.2.1
  exact ⟨β, hβ, fun _ hα _ ↦ h.restrict (I.stage_subset_final hb hbf hα hG)⟩

end TopologyByExample.Forcing.Tall

assert_standard_axioms TopologyByExample.Forcing.Tall.RowsFor.martin_tree
