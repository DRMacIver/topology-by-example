/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.LevelName
public import TopologyByExample.Forcing.SouslinFree.Countable.Limit
import all TopologyByExample.Forcing.LaverHitting.LimitFusion
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Limit stages for a sequence of relations

The extension property of master conditions for a sequence of relations and a fixed name passes to
limit stages by a labelled fusion.

The argument follows the file on limit stages for one set in `ProperPreservation`, which adapts the
proof for the hitting sets of the Laver model written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelHitting

open IndexedRows (RowTable)
open PPointLimit PPointLimit.Setup TransitiveModel RowHitting

section Run

variable {M : CTM.{u}} {κ k β θ N L X p τ c w e r v q₀ : ZFSet.{u}}
  {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}

/-- The sequence of prefixes together with its union and labelled continuations. -/
structure Run (H : Plan S hβ θ N w e c τ L X) (p q₀ r : ZFSet.{u})
    (q F : ℕ → ZFSet.{u}) : Prop where
  mem : r ∈ (P S hβ).P
  res : ∀ i, restrict r (stage w i) = q i
  initial : q 0 = q₀
  first : ∀ t, (P S hβ).Le t (restrict p (stage w 0)) → ZFSet.pair t p ∈ F 0
  internal : ∀ i, F i ∈ M.carrier
  valid : ∀ i, Valid (P S hβ) ∅ ∅ N ∅ (stage w i) (zfNat i) (q i) (F i)
  step : ∀ i, Progress (P S hβ) (stage w i) (stage w (i + 1)) (q i) (F i) (q (i + 1)) (F (i + 1))
  recorded : ∀ i, RecordedA (P S hβ) L X (apply e (zfNat i)) (F (i+1))

namespace Plan

variable (H : Plan S hβ θ N w e c τ L X)

include H

private theorem assemble {f : ZFSet.{u}} {q F : ℕ → ZFSet.{u}} (hf : f ∈ M.carrier)
    (hF : ZFSet.IsFunc ZFSet.omega (ZFSet.prod (P S hβ).P (Pool S hβ)) f)
    (he : ∀ i, apply f (zfNat i) = ZFSet.pair (q i) (F i))
    (hp : ∀ i, q i ∈ (P S (H.index i)).P)
    (hr : ∀ i, restrict (q (i + 1)) (stage w i) = q i) :
    ∃ r ∈ (P S hβ).P, ∀ i, restrict r (stage w i) = q i := by
  let A := N ∪ Pool S hβ
  have ha : A ∈ M.carrier := union_mem H.model.elem.1 (pool_mem S hβ)
  have hw : ZFSet.IsFunc ZFSet.omega (A ∩ β) w := by
    refine ⟨fun z hz ↦ ?_, H.func.2⟩
    obtain ⟨a, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp (H.func.1 hz)
    obtain ⟨hN, hb⟩ := ZFSet.mem_inter.mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_inter.mpr ⟨ZFSet.mem_union.mpr (.inl hN), hb⟩⟩
  have hF' : ZFSet.IsFunc ZFSet.omega (ZFSet.prod (P S hβ).P A) f := by
    refine ⟨fun z hz ↦ ?_, hF.2⟩
    obtain ⟨a, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz)
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_union.mpr (.inr hy)⟩⟩
  have hfa (i : ℕ) : F i ∈ A := by
    have h := apply_mem_codomain hF' (zfNat_mem_omega i)
    rw [he] at h
    exact (ZFSet.pair_mem_prod.mp h).2
  obtain ⟨r, hr, heq, -⟩ := csIter_limit_union_of_seq S hβ ha hf hw H.inc hF' q F he hp hfa hr
  exact ⟨r, hr, heq⟩

/-- Perform the fusion in the ambient model. -/
theorem run (hp : p ∈ (P S hβ).P) (hpn : p ∈ N)
    (hg : IsNGenericIn M.carrier (P S (H.index 0)) N q₀)
    (hh : GuardA (P S (H.index 0)) N L X q₀) :
    ∃ r q F, Run H p q₀ r q F := by
  obtain ⟨y, hy, hv, hfirst⟩ := LaverHitting.start H.model (H.sub 0) hg.1 hp hpn
  have hd := def_advanceA S hβ H.model.elem.1
    (H.model.trans H.seq) H.table_mem H.mem H.enum_mem
  have hx := ((prefix_iff (S := S) (hβ := hβ) (H.index 0) (H.sub 0)).mp hg.1).1
  obtain ⟨f, hf, hF, q, F, he₁, he₂, he, hs⟩ := partial_sequence (P S hβ).P_mem (pool_mem S hβ)
    hx hy (R := AdvanceA S hβ N L X w e) hd
  subst q₀ y
  have hpool (i : ℕ) : F i ∈ Pool S hβ := by
    have h := apply_mem_codomain hF (zfNat_mem_omega i)
    rw [he] at h
    exact (ZFSet.pair_mem_prod.mp h).2
  have hv' (i : ℕ) : IsNGenericIn M.carrier (P S (H.index i)) N (q i) ∧
      GuardA (P S (H.index i)) N L X (q i) ∧
      Valid (P S hβ) ∅ ∅ N ∅ (stage w i) (zfNat i) (q i) (F i) := by
    induction i with
    | zero => exact ⟨hg, hh, hv⟩
    | succ i ih =>
      have h := H.unpack i (hs i (H.step i ih.1 ih.2.1 (hpool i) ih.2.2))
      exact ⟨h.2.1, h.2.2.1, h.2.2.2.1⟩
  have hstep (i : ℕ) := H.unpack i
    (hs i (H.step i (hv' i).1 (hv' i).2.1 (hpool i) (hv' i).2.2))
  obtain ⟨r, hr, hres⟩ := H.assemble hf hF he (fun i ↦ (hv' i).1.1) (fun i ↦ (hstep i).1)
  exact ⟨r, q, F, hr, hres, rfl, hfirst, fun i ↦ M.model.trans (pool_mem S hβ) (hpool i),
    fun i ↦ (hv' i).2.2, fun i ↦ (hstep i).2.2.2.2.1, fun i ↦ (hstep i).2.2.2.2.2⟩

end Plan

end Run

section Track

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q₀ e c τ L X : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N k₀ w v a γ : ZFSet.{u}} {q F : ℕ → ZFSet.{u}} {H : Plan S hβ θ N w e c τ L X}

open LaverHitting (reflect_relation)

namespace Run

variable (J : Run H p q₀ r q F)

include J

/-- The same comparison of labelled prefixes applies with empty P-point data. -/
theorem labelled : Labelled (S := S) (hβ := hβ) (θ := θ) (N := N) (w := w)
    ⟨H.model, H.index, H.sub, H.grow, H.cof⟩ ∅ ∅ ∅ r q F :=
  ⟨J.mem, J.res, J.internal, J.valid, J.step⟩

/-- Each row table has witnesses in the elementary submodel,
and the common extension also certifies the corresponding hit in X. -/
theorem joint_witness {D : ZFSet.{u}} (hd : D ∈ N) (hu : Good (P S hβ) L D)
    (hv : (P S hβ).Le v r) :
    ∃ z, (P S hβ).Le z v ∧ ∃ s ∈ N, ∃ b ∈ (P S hβ).P, ∃ i ∈ ZFSet.omega,
      (P S hβ).Le z s ∧ (P S hβ).Le z b ∧ ZFSet.pair s i ∈ D ∧ ZFSet.pair b i ∈ X := by
  obtain ⟨n, hn, hnd⟩ := H.enum.2 D hd
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  have he := apply_eq_of_mem (isFunction_of_isFunc H.enum.1) hnd
  subst D
  obtain ⟨a, ha, s, hs, has⟩ :=
    (dense_iff (H.index (i+1)) (H.sub (i+1)) (J.labelled.prefix_mem (i+1))).mp
      (J.valid (i+1)).dense _ (J.labelled.restrict_le hv (i+1))
  obtain ⟨_, _, hzv, hza⟩ := csIterConcat_props S (H.index (i+1)) hβ (H.sub (i+1))
    ha.mem_left hv.mem_left ha
  have hzs := J.labelled.below_choice (i+1) (hzv.trans hv) ha.mem_left hza hs has
  have hsN := ((J.valid (i+1)).labels a hza.mem_right s hs has).2.1
  obtain ⟨b, hb, j, hj, hab, hsi, hbi⟩ := J.recorded i a hza.mem_right s hs has hu
  exact ⟨_, hzv, s, hsN, b, hb, j, hj, hzs, hza.trans hab, hsi, hbi⟩

theorem guard : GuardA (P S hβ) N L X r := by
  intro b₀ hb₀ D hd hu v _ hv
  obtain ⟨z, hz, s, -, b, hb, i, hi, hzs, h⟩ := J.joint_witness hd ⟨b₀, hb₀, hu⟩ hv
  exact ⟨z, hz.mem_left, hz, s, hzs.mem_right, b, hb, i, hi, hzs, h⟩

theorem generic : IsNGenericIn M.carrier (P S hβ) N r := by
  let Q := P S hβ
  refine ⟨J.mem, fun D hd _ hden v hv ↦ ?_⟩
  let Z := ZFSet.pairSep (fun u _ ↦ ∃ d ∈ D, Q.Le u d) Q.P ZFSet.omega
  have hω := elemSubmodel_omega_mem H.model.mem H.model.regular H.model.omega
    H.model.elem.2.2 ⟨_, hd⟩
  let ρ : ℕ → ZFSet.{u} := fun | 0 => D | _ => Q.le
  have hρ (i) : ρ i ∈ N := by cases i <;> [exact hd; exact H.order]
  have he : Z ∈ N := reflect_relation H.model.mem H.model.regular H.model.omega
    H.model.elem.2.2 H.carrier hω
    (Delta0Pred.bex_const M.model.trans (H.model.trans hd) (Q.delta0_le 1 0)).toDefinable
    (PureDelta0.bex 2 (PureDelta0.pair_mem 2 0 4)).toPureFormula hρ (fun _ _ _ _ ↦ Iff.rfl)
  have hE := rows (S := S) hβ H.model H.seq H.levels (zfNat_mem_omega 0)
  have hu : RowTable ZFSet.omega Q (tab L (zfNat 0)) Z := by
    intro t ht m hm
    obtain ⟨a, ha, hat⟩ := hden t ht
    obtain ⟨i, hi, b, hb, hrow⟩ := hE.full a hat.mem_left m hm
    exact ⟨i, hi, b, hb.mem_left, hb.trans hat, hrow,
      ZFSet.mem_pairSep.mpr ⟨_, hb.mem_left, _, hi, rfl, a, ha, hb⟩⟩
  obtain ⟨z, hz, s, hs, _, _, _, _, hzs, _, hd', _⟩ :=
    J.joint_witness he ⟨_, zfNat_mem_omega 0, hu⟩ hv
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
  refine ⟨(J.res 0).trans J.initial, J.generic, fun v hv hvr hvp ↦ ?_⟩
  have ha := res_mem (H.index 0) hv
  have hle := proj_le (H.index 0) hvp (res_mem (H.index 0) hp)
  exact J.labelled.below_choice 0 hvr ha (csIter_le_restrict_self S (H.index 0) hβ (H.sub 0) hv)
    hp (J.first _ (lift_le hβ (H.sub 0) hle))

end Run

end Track

section Limit

open LaverHitting (positive positive_mem name_later reads_later)

variable {M : CTM.{u}} {κ β L c τ : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ}

/-- The limit step, including the empty iteration. -/
theorem extension_limit (hl : Levels L) (hlim : ∀ γ ∈ β, insert γ γ ∈ β)
    (ih : ∀ l (hl : l ∈ insert κ κ), l ∈ β → Extends M S L c τ hl) :
    Extends M S L c τ hβ := by
  intro θ N k q p hθ hr h1 hpow hel hP hL hcN hLN hk hkb hkn hq hg ht hn hhit hpn hp
  have hm : Model M.carrier θ N := ⟨hθ, hr, h1, hel⟩
  have hb := csIter_isOrdinal S hβ
  rcases (csIter_isOrdinal S hk).mem_trichotomous hb with hlt | rfl | hgt
  · obtain ⟨w, hw, hwf, hz, hi, hc⟩ := csIter_limit_cofinal_seq hθ hr hm.omega hel
      (csIter_mem_M S hβ) hb hlim hlt hkn
    obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hel.1 omega_mem hpn hel.2.1
    have hz' : stage w 0 = k := hz
    subst k
    let X := positive (P S hk) τ
    have hx : X ∈ M.carrier := positive_mem _ ht
    have H : Plan S hβ θ N w e c τ L X :=
      ⟨hm, hpow, hP, hL, hcN, hLN, hl, hw, hwf, hi, hc, he, hen, ht, hx,
        fun _ _ h ↦ name_later h hn, fun _ _ h ↦ reads_later h ht hn, ih⟩
    obtain ⟨hK, -, -⟩ := csIter_reflect_stage S hθ hr hβ hpow hel hP hL hk hkb hkn
    have hguard : GuardA (P S hk) N L X q := fun b hb ↦ (hhit b hb).guard hm hK rfl omega_mem
      (hm.trans (tab_mem_submodel hm hLN hb)) (H.reads _ hk (fun _ h ↦ h))
    obtain ⟨r, Q, F, hrun⟩ := H.run hp hpn hg hguard
    refine ⟨r, hrun.master hp, fun b hb ↦ ?_⟩
    have hE := rows (S := S) hβ hm hLN hl hb
    exact (hrun.guard b hb).hitAt hm hpow hP hL rfl hE.index hE.mem hE.full hE.sub hx
      (H.reads _ hβ hkb)
  · refine ⟨q, ⟨res_self hq, hg, fun v _ _ hv ↦ ?_⟩, hhit⟩
    rwa [res_self hp] at hv
  exact (ZFSet.mem_irrefl β (hkb hgt)).elim

/-- For an iteration of limit length it suffices to prove the successor
step of conditional extension. -/
theorem extension_of_succ (S : CSIterSpec M κ) (hl : Levels L) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hsucc : ∀ γ (hγ : γ ∈ κ),
      Extends M S L c τ (ZFSet.mem_insert_of_mem _ hγ) →
      Extends M S L c τ (ZFSet.mem_insert_of_mem _ (hlim γ hγ))) :
    ∀ {α : ZFSet.{u}} (hα : α ∈ insert κ κ), Extends M S L c τ hα := by
  intro α
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    intro hα
    have ha := csIter_isOrdinal S hα
    change Extends M S L c τ hα
    rcases Classical.em (∀ γ ∈ α, insert γ γ ∈ α) with h | h
    · refine extension_limit (S := S) (hβ := hα) hl h (fun δ hδ hd ↦ ?_)
      exact ih δ.rank (hrk ▸ ZFSet.rank_lt_of_mem hd) rfl hδ
    push Not at h
    obtain ⟨γ, hg, hnot⟩ := h
    have heq : α = insert γ γ := by
      rcases (ZFSet.isOrdinal_succ (ha.mem hg)).mem_trichotomous ha with h | h | h
      · exact (hnot h).elim
      · exact h.symm
      rcases ZFSet.mem_insert_iff.mp h with hEq | hlt
      · exact (ZFSet.mem_irrefl α (hEq ▸ hg)).elim
      exact (ZFSet.mem_irrefl α (ha.isTransitive.mem_trans hlt hg)).elim
    subst α
    have hγ := csIter_subset_kappa S hα hg
    change Extends M S L c τ (ZFSet.mem_insert_of_mem _ (hlim γ hγ))
    exact hsucc γ hγ (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hg) rfl
      (ZFSet.mem_insert_of_mem _ hγ))

end Limit

end TopologyByExample.Forcing.LevelHitting
