/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Cells.Task

/-!
# Meeting dense sets inside a cell

We use a task associating to each level a bound for the countable
catch lemma above that level. The witness for meeting the task
gives a condition in the dense set with all new points in the
prescribed cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit
open PartitionTight hiding reals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ K A t D p : ZFSet.{u}}

private def CatchesAt (V : Set ZFSet.{u}) [TransitiveModel V] (R k I D L p E γ β : ZFSet.{u}) :=
  ∀ y ∈ aleph1In V, At I y β → ∀ W ∈ realsIn V, InsideB (realsIn V) ZFSet.omega R k y W →
    ∃ q ∈ D, ZFSet.pair q p ∈ L ∧ ∀ η ∈ aleph1In V,
      ZFSet.pair q η ∈ E → η ∉ sup p → In k η W ∧ At I η γ

private theorem exists_catch (S : PointSetting V R k I) (hCH : CHIn V)
    (hp : p ∈ conds V R k I) (hD : D ∈ V) (hDs : D ⊆ conds V R k I)
    (hd : ∀ q ∈ conds V R k I, ∃ r ∈ D, CondLe k I r q) {E γ : ZFSet.{u}}
    (hE : ∀ q ∈ D, ∀ η, ZFSet.pair q η ∈ E ↔ η ∈ sup q) (hγ : γ ∈ aleph1In V) :
    ∃ β ∈ aleph1In V, CatchesAt V R k I D S.poset.le p E γ β := by
  have hu := union_mem_of_isOrdinal isOrdinal_aleph1In (mem_conds hp).2.1 hγ
  obtain ⟨hr, hrp⟩ := S.raise hp hu (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  obtain ⟨T, -, hs, -, β, hβ, h⟩ := S.exists_countable_catch hCH hr hD hDs hd
  refine ⟨β, hβ, fun y hy ha W hW hi ↦ ?_⟩
  obtain ⟨q, hq, hqr, hW⟩ := h y hy ha W hW ((Setting.inside_iff hW).mpr hi)
  rw [sup_mk] at hW
  have hnew := hqr.2.2.1
  rw [sup_mk, ht_mk] at hnew
  refine ⟨q, hs hq, S.le_iff.mpr ⟨hDs (hs hq), hp, S.condLe_trans hp hqr hrp⟩,
    fun η _ hη hn ↦ ?_⟩
  have hηq := (hE q (hs hq) η).mp hη
  exact ⟨hW η hηq hn, S.at_le (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hγ (hnew η hηq hn)⟩

theorem Params.exists_dense_step (S : PointSetting V R k I) (hCH : CHIn V)
    (h : Params V θ K R k I) (hL : S.poset.le ∈ K) (hp : p ∈ conds V R k I)
    (hpK : p ∈ K) (hD : D ∈ K) (hDs : D ⊆ conds V R k I)
    (hd : ∀ q ∈ conds V R k I, ∃ r ∈ D, CondLe k I r q)
    (hA : Usable V R k I K A) (ht : t ∈ labels V K) :
    ∃ q ∈ D, q ∈ K ∧ CondLe k I q p ∧ ∀ η ∈ sup q, η ∉ sup p → Cell V R k I K A t η := by
  have h1 := h.aleph1 hpK
  have hω := h.omega_mem hpK
  have h11 := Model.prod_mem h.toModel h1 h1
  have h0 := h.zero
  have hR := h.rel
  have hk := h.list
  have hI := h.seq
  have hP := h.real
  have hs := (PointSetting.pars_mem_model h.toModel hp hpK).2.2.1
  have hn : ∃ x, x ∈ K := ⟨p, hpK⟩
  obtain ⟨E, hE, hEm⟩ := PointSetting.exists_points_model h.toModel hD hDs
  let L := S.poset.le
  have hLK : L ∈ K := hL
  let C (z : ZFSet.{u}) := ∃ γ ∈ aleph1In V, ∃ β ∈ aleph1In V,
    ∃ c ∈ ZFSet.prod (aleph1In V) (aleph1In V), c = ZFSet.pair γ β ∧
      z = ZFSet.pair ∅ c ∧ CatchesAt V R k I D L p E γ β
  have hdK := sep_mem_model h.toModel (Model.prod_mem h.toModel h.rels h11) (R := C)
    (by unfold C CatchesAt At In InsideB; bdef hn)
  set d := ZFSet.sep C (ZFSet.prod {∅} (ZFSet.prod (aleph1In V) (aleph1In V)))
  have hdt : IsTask V {∅} d := by
    intro a ha γ hγ
    obtain rfl := ZFSet.mem_singleton.mp ha
    obtain ⟨β, hβ, hc⟩ := exists_catch S hCH hp (h.trans hD) hDs hd hEm hγ
    have hm := ZFSet.pair_mem_prod.mpr ⟨hγ, hβ⟩
    exact ⟨β, hβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hm⟩,
      γ, hγ, β, hβ, _, hm, rfl, rfl, hc⟩⟩
  obtain ⟨γ, hγ, β, hβ, hm, O, hO, hOK, y, hy, ha, hi, hcell⟩ :=
    h.exists_task S hA ht hdK hdt
  obtain ⟨hγK, hγ⟩ := ZFSet.mem_inter.mp hγ
  obtain ⟨-, γ', -, β', -, c, -, rfl, he, hcat⟩ := ZFSet.mem_sep.mp hm
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2
  obtain ⟨q, hq, hqp, hnew⟩ := hcat y (ZFSet.mem_inter.mp hy).2 ha O hO
    ((Setting.inside_iff hO).mp hi)
  obtain ⟨q, hqK, hq⟩ := h.pick (sep_mem_model h.toModel hD
    (R := fun q ↦ ZFSet.pair q p ∈ L ∧ ∀ η ∈ aleph1In V,
      ZFSet.pair q η ∈ E → η ∉ sup p → In k η O ∧ At I η γ) (by unfold In At; bdef hn))
    ⟨q, ZFSet.mem_sep.mpr ⟨hq, hqp, hnew⟩⟩
  obtain ⟨hq, hqp, hnew⟩ := ZFSet.mem_sep.mp hq
  have hqS := hDs hq
  obtain ⟨-, hqs, hqc⟩ := (mem_ctbl aleph1In_mem).mp (mem_conds hqS).1
  have hqK' := (PointSetting.pars_mem_model h.toModel hqS hqK).2.2.1
  refine ⟨q, hq, hqK, (S.le_iff.mp hqp).2.2, fun η hη hn ↦ ?_⟩
  obtain ⟨hi, hat⟩ := hnew η (hqs hη) ((hEm q hq η).mpr hη) hn
  exact hcell η (ZFSet.mem_inter.mpr ⟨h.countable_subset hqK' hqc hη, hqs hη⟩) hat hi

end TopologyByExample.Forcing.CompactPoints.Cells
