/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Density
public import TopologyByExample.Forcing.ContinuumPartition.Proper
public import TopologyByExample.Forcing.ContinuumPartition.Statement

/-!
# The partition relation in the extension

The generic filter contains a good condition. In the negative case the
cofinal ground set stays uncountable. In the positive case take all rows
whose intersections are in the filter. Cover a countable family of them
by a countable ground family, and use the dense set of prepared columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {V : CTM.{u}} {κ U A : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem cofinal_uncountable (w : IsWeaklyCompactIn V.carrier κ)
    (hg : IsGeneric (poset w.mem) G) (hu : U ∈ V.carrier) (hco : StrictlyCofinalIn κ U) :
    ¬ IsCountableIn (V.extend (poset w.mem) hg).carrier U := by
  intro hc
  obtain ⟨B, hb, hbc, hsub⟩ := proper_countable_cover V _ (proper w.mem) hg w.mem
    (subset_genericExtension _ hg.one_mem hu) hco.1 hc
  obtain ⟨β, hβ, h⟩ := w.bound hu hco.1 (isCountableIn_of_subset hu hb hsub hbc)
  obtain ⟨i, hi, hbi⟩ := hco.2 _ hβ
  exact (rank_lt_of_mem hbi).not_ge (rank_lt_of_mem (h _ hi)).le

theorem selected_rows (w : IsWeaklyCompactIn V.carrier κ)
    (hg : IsGeneric (poset w.mem) G) {r : ZFSet.{u}} (hr : r ∈ G)
    (hu : U ∈ V.carrier) (hco : StrictlyCofinalIn κ U) (ha : A ∈ V.carrier)
    (hd : RowsDense w.mem r U A) :
    ∃ S ∈ (V.extend (poset w.mem) hg).carrier, StrictlyCofinalIn κ S ∧
      ∀ i ∈ S, i ∈ U ∧ apply A i ∈ G := by
  let P := poset w.mem
  let W := (V.extend P hg).carrier
  have hv : V.carrier ⊆ W := subset_genericExtension P hg.one_mem
  have hg' : genericSet P G ∈ W := genericSet_mem_genericExtension P hg.toIsFilter
  have ha' := hv ha
  let S := ZFSet.sep (fun i ↦ apply A i ∈ genericSet P G) U
  have hs : S ∈ W := sep_mem_of_definable (by zfdef) (hv hu)
  refine ⟨S, hs, ⟨fun _ hi ↦ hco.1 (mem_sep.mp hi).1, fun β hb ↦ ?_⟩,
    fun _ hi ↦ ⟨(mem_sep.mp hi).1, (mem_genericSet hg.subset).mp (mem_sep.mp hi).2⟩⟩
  obtain ⟨q, hq, ⟨i, hi, hβi, he⟩, -⟩ := hg.meets_definable_denseBelow hr
    (late_definable w.mem hu ha (trans w.mem hb)) (hd _ hb)
  exact ⟨i, mem_sep.mpr ⟨hi, (mem_genericSet hg.subset).mpr
    (hg.upward hq he.mem_right he)⟩, hβi⟩

theorem prepared_column (w : IsWeaklyCompactIn V.carrier κ)
    (hg : IsGeneric (poset w.mem) G) {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hf : Definable3 V.carrier F) (hu : U ∈ V.carrier) (ha : A ∈ V.carrier)
    (hd : ColumnsDense w.mem F U A) {C : ZFSet.{u}}
    (hc : C ∈ (V.extend (poset w.mem) hg).carrier)
    (hcs : ∀ i ∈ C, i ∈ U ∧ apply A i ∈ G)
    (hcc : IsCountableIn (V.extend (poset w.mem) hg).carrier C) :
    ∃ j ∈ U, ∀ i ∈ C, i ∈ j ∧ ∃ t ∈ G, F t i j := by
  obtain ⟨B, hb, hbc, hsub⟩ := proper_countable_cover V _ (proper w.mem) hg hu
    hc (fun i hi ↦ (hcs i hi).1) hcc
  have hD := inter_mem hb hu
  have hs : B ∩ U ⊆ U := fun _ h ↦ (mem_inter.mp h).2
  have hcnt := isCountableIn_of_subset hD hb (fun _ h ↦ (mem_inter.mp h).1) hbc
  obtain ⟨q, hq, ⟨j, hj, hj'⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem
    (prepared_definable w.mem hf hu ha hD) (fun p hp _ ↦ hd _ hD hs hcnt p hp)
  refine ⟨j, hj, fun i hi ↦ ?_⟩
  obtain ⟨hiu, hig⟩ := hcs i hi
  obtain ⟨t, ht, htq, hti⟩ := hg.directed hq hig
  obtain ⟨hij, he⟩ := hj' i (mem_inter.mpr ⟨hsub hi, hiu⟩)
  exact ⟨hij, t, ht, he t (hg.subset ht) htq hti⟩

/-- The pseudo-product forces the partition relation at the ground ordinal κ. -/
theorem partition (w : IsWeaklyCompactIn V.carrier κ) (hg : IsGeneric (poset w.mem) G) :
    PartitionAtIn (V.extend (poset w.mem) hg).carrier κ := by
  let P := poset w.mem
  intro T hT
  obtain ⟨τ, hτ, hname, rfl⟩ := hT
  let F (p i j : ZFSet.{u}) := ForcesMem P p
    (opairName P.one (check P.one i) (check P.one j)) τ
  have hf : Definable3 V.carrier F := definable3_forcesPairMem P hτ
  have truth {i j} (hi : i ∈ κ) (hj : j ∈ κ) : pair i j ∈ val G τ ↔ ∃ p ∈ G, F p i j := by
    have h := truth_mem hg (opairName_mem P.one_mem
      (check_mem P.one_mem (trans w.mem hi)) (check_mem P.one_mem (trans w.mem hj))) hτ
      (isName_opairName P.one_mem_P (isName_check P.one_mem_P i)
        (isName_check P.one_mem_P j)) hname
    rwa [val_opairName hg.one_mem, val_check hg.one_mem, val_check hg.one_mem] at h
  obtain ⟨r, hr, ⟨U, hu, hco, h⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem
    (good_definable w.mem hf)
    (fun _ hp _ ↦ good_dense w hf (fun _ _ _ _ hq he ↦ ForcesMem.mono he hq) hp)
  rcases h with hn | ⟨A, ha, hd, hcol⟩
  · refine .inl ⟨U, subset_genericExtension P hg.one_mem hu, hco.1,
      cofinal_uncountable w hg hu hco, fun i hi j hj hij hpair ↦ ?_⟩
    obtain ⟨p, hp, hf⟩ := (truth (hco.1 hi) (hco.1 hj)).mp hpair
    obtain ⟨q, hq, hqr, hqp⟩ := hg.directed hr hp
    exact hn i hi j hj hij ⟨q, hg.subset hq, hqr, ForcesMem.mono hf hqp⟩
  obtain ⟨S, hs, hsc, hsel⟩ := selected_rows w hg hr hu hco ha hd
  refine .inr ⟨S, hs, hsc, fun C hc hsub hcc ↦ ?_⟩
  obtain ⟨j, hj, h⟩ := prepared_column w hg hf hu ha hcol hc
    (fun i hi ↦ hsel i (hsub hi)) hcc
  exact ⟨j, hco.1 hj, fun i hi ↦ ⟨(h i hi).1,
    (truth (hsc.1 (hsub hi)) (hco.1 hj)).mpr (h i hi).2⟩⟩

end TopologyByExample.Forcing.CohenPseudoProduct
