/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.LimitFusion
public import TopologyByExample.Forcing.PPoint.LimitCompare
import TopologyByExample.Forcing.Iteration.Splice

/-!
# Following the continuations of a hitting master

The comparison argument follows the labelled fusion used for P-points.
Its hypotheses here are only the cofinality, coherence and internality of
the labels and the countability of their supports.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverHitting

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q₀ e τ X : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N k₀ w v a γ : ZFSet.{u}} {q F : ℕ → ZFSet.{u}} {H : Plan S hβ θ N w e τ X}

open PPointLimit PPointLimit.Setup

namespace Run

variable (L : Run H p q₀ r q F)

include L

/-- The same comparison of labelled prefixes applies with empty P-point data. -/
theorem labelled : Labelled (S := S) (hβ := hβ) (θ := θ) (N := N) (w := w)
    ⟨H.model, H.index, H.sub, H.grow, H.cof⟩ ∅ ∅ ∅ r q F :=
  ⟨L.mem, L.res, L.internal, L.valid, L.step⟩

/-- Each unbounded table has witnesses in the elementary submodel,
and the common extension also certifies the corresponding hit in X. -/
theorem joint_witness {D : ZFSet.{u}} (hd : D ∈ N) (hu : UnboundedTable (P S hβ) D)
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

theorem guard : Guard (P S hβ) N X r := by
  intro D hd hu v _ hv
  obtain ⟨z, hz, s, -, b, hb, i, hi, hzs, h⟩ := L.joint_witness hd hu hv
  exact ⟨z, hz.mem_left, hz, s, hzs.mem_right, b, hb, i, hi, hzs, h⟩

theorem generic : IsNGenericIn M.carrier (P S hβ) N r := by
  let Q := P S hβ
  refine ⟨L.mem, fun D hd _ hden v hv ↦ ?_⟩
  let E := ZFSet.pairSep (fun u _ ↦ u ∈ D) Q.P ZFSet.omega
  have hω := elemSubmodel_omega_mem H.model.mem H.model.regular H.model.omega
    H.model.elem.2.2 ⟨_, hd⟩
  have he : E ∈ N := reflect_relation H.model.mem H.model.regular H.model.omega
    H.model.elem.2.2 H.carrier hω (DefinablePred.mem_const (H.model.trans hd) 0)
    (PureDelta0.mem 1 2).toPureFormula (ρ := fun _ ↦ D) (fun _ ↦ hd)
    (fun _ _ _ _ ↦ Iff.rfl)
  have hu : UnboundedTable Q E := by
    intro t ht m hm
    obtain ⟨a, ha, hat⟩ := hden t ht
    exact ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert _ _, a, hat.mem_left, hat,
      ZFSet.mem_pairSep.mpr ⟨_, hat.mem_left, _, ZFSet.omega_succ hm, rfl, ha⟩⟩
  obtain ⟨z, hz, s, hs, _, _, _, _, hzs, _, hd', _⟩ := L.joint_witness he hu hv
  obtain ⟨u, _, _, _, hpair, hud⟩ := ZFSet.mem_pairSep.mp hd'
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hpair
  exact ⟨s, ZFSet.mem_inter.mpr ⟨hud, hs⟩, z, hz.mem_left, hz, hzs⟩

/-- The first continuation is followed whenever its restricted condition
is in use. -/
theorem master (hp : p ∈ (P S hβ).P) : Master (P S hβ) N (stage w 0) q₀ p r := by
  refine ⟨(L.res 0).trans L.initial, L.generic, fun v hv hvr hvp ↦ ?_⟩
  have ha := res_mem (H.index 0) hv
  have hle := proj_le (H.index 0) hvp (res_mem (H.index 0) hp)
  exact L.labelled.below_choice 0 hvr ha (csIter_le_restrict_self S (H.index 0) hβ (H.sub 0) hv)
    hp (L.first _ (lift_le hβ (H.sub 0) hle))

end Run

end TopologyByExample.Forcing.LaverHitting
