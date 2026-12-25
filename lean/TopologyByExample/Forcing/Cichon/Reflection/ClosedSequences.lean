/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Closed
public import TopologyByExample.Forcing.Cichon.Reflection.ShortSequences
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Closed forcing adds no short sequences into a ground set

Apply simultaneous settlement to the existence of a decided value at
each index. For the condition in the generic filter, the undecidable
alternative is impossible by directedness. Reading off the values from
that one condition gives the original graph by separation in the ground.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection.ClosedBelow

universe u

open ZFSet TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {κ δ : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem settled_in_generic (hc : ClosedBelow P κ) (hk : κ ∈ M.carrier) (ho : κ.IsOrdinal)
    (hg : IsGeneric P G) (hd : δ ∈ κ) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 M.carrier R)
    (hm : ∀ i ∈ δ, ∀ p ∈ P.P, ∀ r ∈ P.P, P.Le r p → R i p → R i r)
    (ht : ∀ i ∈ δ, ∃ p ∈ G, R i p) : ∃ p ∈ G, ∀ i ∈ δ, R i p := by
  have hq : Definable1 M.carrier (fun p => ∀ i ∈ δ, Settles P R i p) :=
    (DefinablePred.ball_const trans (trans hk hd) (definable_settles P hr)).of_iff
      fun _ _ => Iff.rfl
  obtain ⟨p, hp, hs, _⟩ := hg.meets_definable_denseBelow hg.one_mem hq fun _ hq _ =>
    hc.settle hk ho hd hr hm hq
  refine ⟨p, hp, fun i hi => (hs i hi).resolve_right ?_⟩
  intro hn
  obtain ⟨q, hq, he⟩ := ht i hi
  obtain ⟨r, hrg, hrp, hrq⟩ := hg.directed hp hq
  exact hn r (hg.subset hrg) hrp (hm i hi q (hg.subset hq) r (hg.subset hrg) hrq he)

theorem sequences (hc : ClosedBelow P κ) (hk : κ ∈ M.carrier) (ho : κ.IsOrdinal)
    (hg : IsGeneric P G) : ShortSequences M.carrier (M.extend P hg).carrier κ := by
  refine ⟨hk, subset_genericExtension _ hg.one_mem, ?_⟩
  intro δ Z f hd hz hf hu
  let W := prod δ Z
  have hw : W ∈ M.carrier := prod_mem (trans hk hd) hz
  obtain ⟨E, he, hm, ht⟩ := exists_decisions M P hg hf hw
  let R (i p : ZFSet.{u}) := ∃ x ∈ Z, ∃ z ∈ W, z = pair i x ∧ pair p z ∈ E
  have hr : Definable2 M.carrier R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 2, ∃ z ∈ ρ 3, z = pair (ρ 0) x ∧ pair (ρ 1) z ∈ ρ 4) :=
      PureDelta0.bex 2 (PureDelta0.bex 4
        ((PureDelta0.isPair 2 1 0).and (PureDelta0.pair_mem 3 0 6)))
    exact (h.toDefinable2 (M := M.carrier) [Z, W, E] (by simp [hz, hw, he])).of_iff
      fun _ _ => Iff.rfl
  have hval (i) (hi : i ∈ δ) : ∃ p ∈ G, R i p := by
    obtain ⟨x, hx, _⟩ := hu.2 i hi
    obtain ⟨p, hp, hpx⟩ := (ht _ (hu.1 hx)).mp hx
    exact ⟨p, hp, x, (pair_mem_prod.mp (hu.1 hx)).2, _, hu.1 hx, rfl, hpx⟩
  obtain ⟨p, hp, hs⟩ := hc.settled_in_generic hk ho hg hd hr
    (fun _ _ p _ q _ h ⟨x, hx, z, hz, heq, hv⟩ => ⟨x, hx, z, hz, heq, hm p q z h hv⟩) hval
  have hgraph : f = ZFSet.sep (fun z => pair p z ∈ E) W := by
    ext z
    rw [mem_sep]
    refine ⟨fun hv => ⟨hu.1 hv, ?_⟩, fun ⟨hw, hv⟩ => (ht _ hw).mpr ⟨p, hp, hv⟩⟩
    obtain ⟨i, hi, x, _, rfl⟩ := mem_prod.mp (hu.1 hv)
    obtain ⟨y, _, _, hy, rfl, hpy⟩ := hs i hi
    obtain rfl := (hu.2 _ hi).unique hv ((ht _ hy).mpr ⟨p, hp, hpy⟩)
    exact hpy
  rw [hgraph]
  exact sep_mem_of_definable ((Delta0Pred.pair_mem_const trans nonempty he 0 1).toDefinable.spec
    (trans P.P_mem (hg.subset hp)) |>.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) hw

end TopologyByExample.Forcing.Reflection.ClosedBelow
