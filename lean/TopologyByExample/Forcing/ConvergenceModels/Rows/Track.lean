/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Rows.LimitFusion
public import TopologyByExample.Forcing.PPoint.LimitCompare
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Following the continuations of a hitting master

The comparison argument follows the labelled fusion used for P-points.
Its hypotheses here are only the cofinality, coherence and internality of
the labels and the countability of their supports.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IndexedRows

variable {M : CTM.{u}} {J κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q₀ e τ E X : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N k₀ w v a γ : ZFSet.{u}} {q F : ℕ → ZFSet.{u}} {H : Plan J S hβ θ N w e τ E X}

open PPointLimit PPointLimit.Setup TransitiveModel
open LaverHitting (reflect_relation)

namespace Run

variable (L : Run H p q₀ r q F)

include L

/-- The same comparison of labelled prefixes applies with empty P-point data. -/
theorem labelled : Labelled (S := S) (hβ := hβ) (θ := θ) (N := N) (w := w)
    ⟨H.model, H.index, H.sub, H.grow, H.cof⟩ ∅ ∅ ∅ r q F :=
  ⟨L.mem, L.res, L.internal, L.valid, L.step⟩

/-- Each row table has witnesses in the elementary submodel,
and the common extension also certifies the corresponding hit in X. -/
theorem joint_witness {D : ZFSet.{u}} (hd : D ∈ N) (hu : RowTable J (P S hβ) E D)
    (hv : (P S hβ).Le v r) :
    ∃ z, (P S hβ).Le z v ∧ ∃ s ∈ N, ∃ b ∈ (P S hβ).P, ∃ i ∈ ZFSet.omega,
      (P S hβ).Le z s ∧ (P S hβ).Le z b ∧ ZFSet.pair s i ∈ D ∧ ZFSet.pair b i ∈ X := by
  obtain ⟨n, hn, hnd⟩ := H.enum.2 D hd
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  have he := apply_eq_of_mem (isFunction_of_isFunc H.enum.1) hnd
  subst D
  obtain ⟨a, ha, s, hs, has⟩ :=
    (dense_iff (H.index (i+1)) (H.sub (i+1)) (L.labelled.prefix_mem (i+1))).mp
      (L.valid (i+1)).dense _ (L.labelled.restrict_le hv (i+1))
  obtain ⟨_, _, hzv, hza⟩ := csIterConcat_props S (H.index (i+1)) hβ (H.sub (i+1))
    ha.mem_left hv.mem_left ha
  have hzs := L.labelled.below_choice (i+1) (hzv.trans hv) ha.mem_left hza hs has
  have hsN := ((L.valid (i+1)).labels a hza.mem_right s hs has).2.1
  obtain ⟨b, hb, j, hj, hab, hsi, hbi⟩ := L.recorded i a hza.mem_right s hs has hu
  exact ⟨_, hzv, s, hsN, b, hb, j, hj, hzs, hza.trans hab, hsi, hbi⟩

theorem guard : Guard J (P S hβ) N E X r := by
  intro D hd hu v _ hv
  obtain ⟨z, hz, s, -, b, hb, i, hi, hzs, h⟩ := L.joint_witness hd hu hv
  exact ⟨z, hz.mem_left, hz, s, hzs.mem_right, b, hb, i, hi, hzs, h⟩

theorem generic : IsNGenericIn M.carrier (P S hβ) N r := by
  let Q := P S hβ
  refine ⟨L.mem, fun D hd _ hden v hv ↦ ?_⟩
  let Z := ZFSet.pairSep (fun u _ ↦ ∃ d ∈ D, Q.Le u d) Q.P ZFSet.omega
  have hω := elemSubmodel_omega_mem H.model.mem H.model.regular H.model.omega
    H.model.elem.2.2 ⟨_, hd⟩
  let ρ : ℕ → ZFSet.{u} := fun | 0 => D | _ => Q.le
  have hρ (i) : ρ i ∈ N := by cases i <;> [exact hd; exact H.order]
  have he : Z ∈ N := reflect_relation H.model.mem H.model.regular H.model.omega
    H.model.elem.2.2 H.carrier hω
    (Delta0Pred.bex_const M.model.trans (H.model.trans hd) (Q.delta0_le 1 0)).toDefinable
    (PureDelta0.bex 2 (PureDelta0.pair_mem 2 0 4)).toPureFormula hρ (fun _ _ _ _ ↦ Iff.rfl)
  have hE := H.rows β hβ (H.sub 0)
  have hu : RowTable J Q E Z := by
    intro t ht m hm
    obtain ⟨a, ha, hat⟩ := hden t ht
    obtain ⟨i, hi, b, hb, hrow⟩ := hE.full a hat.mem_left m hm
    exact ⟨i, hi, b, hb.mem_left, hb.trans hat, hrow,
      ZFSet.mem_pairSep.mpr ⟨_, hb.mem_left, _, hi, rfl, a, ha, hb⟩⟩
  obtain ⟨z, hz, s, hs, _, _, _, _, hzs, _, hd', _⟩ := L.joint_witness he hu hv
  obtain ⟨u, _, _, _, hpair, d, hud, hsd⟩ := ZFSet.mem_pairSep.mp hd'
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hpair
  have hB : ZFSet.sep (fun d ↦ Q.Le s d) D ∈ N :=
    elemSubmodel_sep_mem_of_pureDelta0 H.model.mem H.model.regular H.model.omega H.model.elem hd
      (PureDelta0.pair_mem 1 0 2) [s, Q.le] (by simpa using ⟨hs, H.order⟩) fun _ _ ↦ Iff.rfl
  obtain ⟨d, hdN, hdB⟩ := H.model.pick hB ⟨d, ZFSet.mem_sep.mpr ⟨hud, hsd⟩⟩
  obtain ⟨hdD, hsd⟩ := ZFSet.mem_sep.mp hdB
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, z, hz.mem_left, hz, hzs.trans hsd⟩

/-- The first continuation is followed whenever its restricted condition
is in use. -/
theorem master (hp : p ∈ (P S hβ).P) : Master (P S hβ) N (stage w 0) q₀ p r := by
  refine ⟨(L.res 0).trans L.initial, L.generic, fun v hv hvr hvp ↦ ?_⟩
  have ha := res_mem (H.index 0) hv
  have hle := proj_le (H.index 0) hvp (res_mem (H.index 0) hp)
  exact L.labelled.below_choice 0 hvr ha (csIter_le_restrict_self S (H.index 0) hβ (H.sub 0) hv)
    hp (L.first _ (lift_le hβ (H.sub 0) hle))

end Run

end TopologyByExample.Forcing.IndexedRows
