/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.AlphaModels.LevelName
import TopologyByExample.Forcing.ProperPreservation.Stages
import TopologyByExample.Forcing.SouslinFree.Countable.Records
import TopologyByExample.Forcing.Iteration.LabelledFusion.Sequence

/-!
# Limit stages for a sequence of relations

The extension property of master conditions for a sequence of relations and a fixed name passes to
limit stages by a labelled fusion.

The argument follows the file on limit stages for one set in `ProperPreservation`, which adapts the
proof for the hitting sets of the Laver model written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
The application of the shared fusion theorem was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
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

/-- Perform the fusion in the ambient model. -/
theorem run (hp : p ∈ (P S hβ).P) (hpn : p ∈ N)
    (hg : IsNGenericIn M.carrier (P S (H.index 0)) N q₀)
    (hh : GuardA (P S (H.index 0)) N L X q₀) :
    ∃ r q F, Run H p q₀ r q F := by
  obtain ⟨y, hy, hv, hfirst⟩ := LaverHitting.start H.model (H.sub 0) hg.1 hp hpn
  have hd := def_advanceA S hβ H.model.elem.1
    (H.model.trans H.seq) H.table_mem H.mem H.enum_mem
  have W : RandomGuess.StageSequence S hβ θ N w := ⟨H.model, H.mem, H.func, H.inc, H.cof⟩
  obtain ⟨r, q, F, K, hq, rfl, -, hrec⟩ :=
    W.labelled_fusion (R := AdvanceA S hβ N L X w e)
      (fun i q _ ↦ GuardA (P S (H.index i)) N L X q)
      (fun i ↦ RecordedA (P S hβ) L X (apply e (zfNat i)))
      hy hg hh hv hd (fun i {_ _} ↦ H.step i) (fun i {_ _ _ _} ↦ H.unpack i)
  exact ⟨r, q, F, K.mem, K.res, hq, hfirst, K.internal, K.valid, K.step, hrec⟩

end Plan

end Run

section Track

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q₀ e c τ L X : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N k₀ w v a γ : ZFSet.{u}} {q F : ℕ → ZFSet.{u}} {H : Plan S hβ θ N w e c τ L X}

namespace Run

variable (J : Run H p q₀ r q F)

include J

/-- The same comparison of labelled prefixes applies with empty P-point data. -/
theorem labelled : Labelled (S := S) (hβ := hβ) (θ := θ) (N := N) (w := w)
    ⟨H.model, H.index, H.sub, H.grow, H.cof⟩ ∅ ∅ ∅ r q F :=
  ⟨J.mem, J.res, J.internal, J.valid, J.step⟩

private theorem recorded_at {b : ZFSet.{u}} (hb : b ∈ ZFSet.omega) (i : ℕ) :
    IndexedRows.Recorded ZFSet.omega (P S hβ) (tab L b) X (apply e (zfNat i)) (F (i + 1)) :=
  fun a ha s hs has hu ↦ J.recorded i a ha s hs has ⟨b, hb, hu⟩

/-- Each row table has witnesses in the elementary submodel,
and the common extension also certifies the corresponding hit in X. -/
theorem joint_witness {D : ZFSet.{u}} (hd : D ∈ N) (hu : Good (P S hβ) L D)
    (hv : (P S hβ).Le v r) :
    ∃ z, (P S hβ).Le z v ∧ ∃ s ∈ N, ∃ b ∈ (P S hβ).P, ∃ i ∈ ZFSet.omega,
      (P S hβ).Le z s ∧ (P S hβ).Le z b ∧ ZFSet.pair s i ∈ D ∧ ZFSet.pair b i ∈ X := by
  obtain ⟨b, hb, hrow⟩ := hu
  exact IndexedRows.joint_witness_of_recorded J.labelled H.enum (J.recorded_at hb) hd hrow hv

theorem guard : GuardA (P S hβ) N L X r := by
  intro b₀ hb₀ D hd hu v _ hv
  obtain ⟨z, hz, s, -, b, hb, i, hi, hzs, h⟩ := J.joint_witness hd ⟨b₀, hb₀, hu⟩ hv
  exact ⟨z, hz.mem_left, hz, s, hzs.mem_right, b, hb, i, hi, hzs, h⟩

theorem generic : IsNGenericIn M.carrier (P S hβ) N r := by
  have hE := rows (S := S) hβ H.model H.seq H.levels (zfNat_mem_omega 0)
  exact IndexedRows.generic_of_recorded J.labelled H.enum (J.recorded_at (zfNat_mem_omega 0))
    H.carrier H.order hE.full

/-- The first continuation is followed whenever its restricted condition
is in use. -/
theorem master (hp : p ∈ (P S hβ).P) : Master (P S hβ) N (stage w 0) q₀ p r :=
  IndexedRows.master_of_first J.labelled J.generic hp J.initial J.first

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
    ∀ {α : ZFSet.{u}} (hα : α ∈ insert κ κ), Extends M S L c τ hα := fun hα ↦
  PartitionForcing.stage_induction_of_limit (C := fun _ h ↦ Extends M S L c τ h)
    (fun γ hγ _ ↦ hsucc γ hγ)
    (fun _ _ hl' ih ↦ extension_limit hl hl' fun k hk h ↦ ih k h hk) S _ hα

end Limit

end TopologyByExample.Forcing.LevelHitting
