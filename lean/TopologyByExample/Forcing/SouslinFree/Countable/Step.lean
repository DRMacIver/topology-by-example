/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitGeneric
public import TopologyByExample.Forcing.SouslinFree.Countable.Labels
public import TopologyByExample.Forcing.SouslinFree.Countable.Mix

/-!
# Advancing a hitting master along a cofinal sequence

At stage n the labels record witnesses for the nth table of the submodel.
The next prefix still satisfies the hitting requirement and decides which
of the new labels must be followed.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open PPointLimit PPointLimit.Setup TransitiveModel
open LaverHitting (Reads)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J N E X w e q q' F F' : ZFSet.{u}}

theorem def_useful (Q : ForcingPoset V) (hj : J ∈ V) (hE : E ∈ V) (hx : X ∈ V) :
    Definable3 V (Useful J Q E X) := by
  have ht := trans (M := V)
  have he := nonempty (M := V)
  exact (definable_rowTable Q hj hE).imp (Delta0Pred.bex_const ht Q.P_mem
    (Delta0Pred.bex_const ht omega_mem ((Q.delta0_le 3 1).and
      ((Delta0Pred.pair_mem ht he 4 0 2).and
        (Delta0Pred.pair_mem_const ht he hx 1 0))))).toDefinable

theorem def_recorded (Q : ForcingPoset V) (hj : J ∈ V) (hE : E ∈ V) (hx : X ∈ V) :
    Definable2 V (Recorded J Q E X) := by
  have ht := trans (M := V)
  exact DefinablePred.ball_const ht Q.P_mem (DefinablePred.ball_const ht Q.P_mem
    ((Delta0Pred.pair_mem ht nonempty 1 0 3).toDefinable.imp
      ((def_useful Q hj hE hx).reindex (fun | 0 => 2 | 1 => 1 | _ => 0))))

variable {M : CTM.{u}} {κ β θ τ c k₀ : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ}

/-- A transition keeping the next guard and recording the current table. -/
def AdvanceHit (J : ZFSet.{u}) (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (N E X w e n q F q' F' : ZFSet.{u}) : Prop :=
  Advance S hβ ∅ ∅ N ∅ w n q F q' F' ∧
    (∃ l ∈ β, ZFSet.pair (insert n n) l ∈ w ∧ GuardAt J S N E X l q') ∧
      ∃ D ∈ N, ZFSet.pair n D ∈ e ∧ Recorded J (P S hβ) E X D F'

theorem def_advance_hit (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ)
    (hj : J ∈ M.carrier) (hn : N ∈ M.carrier) (hE : E ∈ M.carrier) (hx : X ∈ M.carrier)
    (hw : w ∈ M.carrier)
    (he : e ∈ M.carrier) :
    DefinablePred M.carrier
      (fun ρ ↦ AdvanceHit J S hβ N E X w e (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have ht := M.model.trans
  have hne := nonempty (M := M.carrier)
  have h0 := empty_mem M.carrier
  have hg := (def_guard_at S hj hn hE hx).reindex (fun | 0 => 0 | _ => 5)
  have h := DefinablePred.ex
    ((Delta0Pred.isSucc ht hne 1 0).toDefinable.and
      (DefinablePred.bex_const ht (csIter_mem_M S hβ)
        ((Delta0Pred.pair_mem_const ht hne hw 1 0).toDefinable.and hg)))
  have hr := DefinablePred.bex_const ht hn
    ((Delta0Pred.pair_mem_const ht hne he 1 0).toDefinable.and
    ((def_recorded (P S hβ) hj hE hx).reindex (fun | 0 => 0 | _ => 5)))
  refine ((def_advance S hβ h0 h0 hn h0 hw).and (h.and hr)).of_iff fun ρ hρ ↦
    and_congr Iff.rfl (and_congr ?_ Iff.rfl)
  simp only [envCons_zero, envCons_succ, Function.comp_apply]
  exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨_, insert_mem (hρ 0) (hρ 0), rfl, h⟩⟩

/-- All parameters of one fusion, including the enumeration of requirements. -/
structure Plan (J : ZFSet.{u}) (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (θ N w e c τ E X : ZFSet.{u}) : Prop where
  model : Model M.carrier θ N
  power : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ
  carrier : (P S hβ).P ∈ N
  order : (P S hβ).le ∈ N
  param : c ∈ N
  mem : w ∈ M.carrier
  func : ZFSet.IsFunc ZFSet.omega (N ∩ β) w
  inc : ∀ i : ℕ, stage w i ∈ stage w (i+1)
  cof : ∀ γ ∈ N, γ ∈ β → ∃ i : ℕ, γ ∈ stage w i
  enum_mem : e ∈ M.carrier
  enum : IsSurjection ZFSet.omega N e
  name_mem : τ ∈ M.carrier
  table_mem : X ∈ M.carrier
  names : ∀ k (hk : k ∈ insert κ κ), stage w 0 ⊆ k → IsName (P S hk).P τ
  rows : ∀ k (hk : k ∈ insert κ κ), stage w 0 ⊆ k → Rows J S hk N E
  reads : ∀ k (hk : k ∈ insert κ κ), stage w 0 ⊆ k → Reads (P S hk) X τ
  earlier : ∀ l (hl : l ∈ insert κ κ), l ∈ β → ExtendsAt J M S E c τ hl

namespace Plan

variable (H : Plan J S hβ θ N w e c τ E X)

include H

theorem info (i : ℕ) : stage w i ∈ N ∧ stage w i ∈ β :=
  ZFSet.mem_inter.mp (apply_mem_codomain H.func (zfNat_mem_omega i))

theorem index (i : ℕ) : stage w i ∈ insert κ κ :=
  ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ (H.info i).2)

theorem sub (i : ℕ) : stage w i ⊆ β :=
  (csIter_isOrdinal S hβ).isTransitive _ (H.info i).2

theorem grow (i : ℕ) : stage w i ⊆ stage w (i+1) :=
  ((csIter_isOrdinal S hβ).mem (H.info (i+1)).2).isTransitive _ (H.inc i)

theorem mono {i j : ℕ} (hij : i ≤ j) : stage w i ⊆ stage w j := by
  induction hij with
  | refl => exact fun _ h ↦ h
  | @step j _ ih => exact fun _ h ↦ H.grow j (ih h)

theorem entry (i : ℕ) : ZFSet.pair (zfNat i) (stage w i) ∈ w :=
  pair_apply_mem (isFunction_of_isFunc H.func) ((dom_eq_of_isFunc H.func).symm ▸ zfNat_mem_omega i)

theorem step (i : ℕ) (hq : IsNGenericIn M.carrier (P S (H.index i)) N q)
    (hg : Guard J (P S (H.index i)) N E X q)
    (hf : F ∈ Pool S hβ) (hv : Valid (P S hβ) ∅ ∅ N ∅ (stage w i) (zfNat i) q F) :
    ∃ q' ∈ (P S hβ).P, ∃ F' ∈ Pool S hβ, AdvanceHit J S hβ N E X w e (zfNat i) q F q' F' := by
  let D := apply e (zfNat i)
  have hd : D ∈ N := apply_mem_codomain H.enum.1 (zfNat_mem_omega i)
  have hD := H.model.trans hd
  have ht := M.model.trans
  have h0 := empty_mem M.carrier
  have hE := H.rows _ (H.index i) (H.mono (Nat.zero_le _))
  have hEm := H.model.trans hE.mem
  have hqM := ht (P S (H.index i)).P_mem hq.1
  have hn := def_next (P S hβ) h0 h0 H.model.elem.1 h0 (csIter_mem_M S (H.index i))
    (csIter_mem_M S (H.index (i+1))) (ht omega_mem (zfNat_mem_omega (i+1)))
    hqM (ht (pool_mem S hβ) hf)
  have hu := (def_useful (P S hβ) (H.model.trans hE.index) hEm H.table_mem).spec hD
  have hdef : Definable2 M.carrier (fun t s ↦ Next (P S hβ) ∅ ∅ N ∅ (stage w i)
      (stage w (i+1)) (zfNat (i+1)) q F t s ∧ Useful J (P S hβ) E X D t s) := hn.and hu
  obtain ⟨hK, hKl, hpow⟩ := csIter_reflect_stage S H.model.mem H.model.regular hβ H.power
    H.model.elem H.carrier H.order (H.index i) (H.sub i) (H.info i).1
  obtain ⟨A, hA, ha, hden, hlow, f, hf, hF, hn⟩ :=
    labelled_antichain hdef (P S hβ).P_mem hq.1 fun _ hx ↦
      next_useful H.model (H.sub i) (H.sub (i+1)) (H.index (i+1)) (H.info i).1
        H.carrier H.order hK hKl hd hq hE hg hv hx
  have hh := hg.hitAt H.model hpow hK hKl rfl hE.index hE.mem hE.full hE.sub H.table_mem
    (H.reads _ (H.index i) (H.mono (Nat.zero_le _)))
  obtain ⟨u, he, hg', heq, hb⟩ := mix_guard (H.earlier _ (H.index (i+1)) (H.info (i+1)).2)
    H.model H.power H.carrier H.order H.param (H.grow i) (H.sub (i+1)) (H.info i).1 (H.info (i+1)).1
    hq H.name_mem (H.names _ (H.index i) (H.mono (Nat.zero_le _))) hE hh H.table_mem
    (H.reads _ (H.index (i+1)) (H.mono (Nat.zero_le _))) hA ha hden hlow hf hF
    (fun a h ↦ (hn a h).1.2.2.1) (fun a h ↦ (hn a h).1.2.1)
  obtain ⟨F', hf', hv', hprog, hrec⟩ := record_useful (H.grow i) (H.sub (i+1)) hq.1 he.1 heq
    hA ha hden hf hF hn hb
  have hep := ((prefix_iff (S := S) (hβ := hβ) (H.index (i+1)) (H.sub _)).mp he.1).1
  exact ⟨u, hep, F', hf', ⟨_, zfNat_mem_omega (i+1), rfl, _, (H.info i).2, H.entry i,
    _, (H.info (i+1)).2, H.entry (i+1), heq.symm, ⟨_, he⟩, hv', hprog⟩,
    ⟨_, (H.info (i+1)).2, H.entry (i+1), _, hg'⟩, D, hd, pair_apply_mem
      (isFunction_of_isFunc H.enum.1) ((dom_eq_of_isFunc H.enum.1).symm ▸ zfNat_mem_omega i), hrec⟩

theorem unpack (i : ℕ) (h : AdvanceHit J S hβ N E X w e (zfNat i) q F q' F') :
    restrict q' (stage w i) = q ∧ IsNGenericIn M.carrier (P S (H.index (i+1))) N q' ∧
      Guard J (P S (H.index (i+1))) N E X q' ∧
      Valid (P S hβ) ∅ ∅ N ∅ (stage w (i+1)) (zfNat (i+1)) q' F' ∧
      Progress (P S hβ) (stage w i) (stage w (i+1)) q F q' F' ∧
      Recorded J (P S hβ) E X (apply e (zfNat i)) F' := by
  obtain ⟨⟨m, -, rfl, k, -, hk, l, -, hl, heq, ⟨_, hg⟩, hv, hp⟩,
    ⟨l', _, hl', _, hg'⟩, D, _, hd, hr⟩ := h
  have he₁ : stage w i = k := apply_eq_of_mem (isFunction_of_isFunc H.func) hk
  have he₂ : stage w (i+1) = l := apply_eq_of_mem (isFunction_of_isFunc H.func) hl
  have he₃ : stage w (i+1) = l' := apply_eq_of_mem (isFunction_of_isFunc H.func) hl'
  have he₄ := apply_eq_of_mem (isFunction_of_isFunc H.enum.1) hd
  subst k l l' D
  exact ⟨heq.symm, hg, hg', hv, hp, hr⟩

end Plan

end TopologyByExample.Forcing.IndexedRows
