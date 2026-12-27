/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Collapse.ShortSequences
public import TopologyByExample.Forcing.Preservation.CountablyClosed
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Forcing closed under short descending sequences

A poset of `M` is closed below `κ` when every descending sequence in `M` of length less than `κ`
has a lower bound.

* `ClosedBelow.settle`: one condition decides fewer than `κ` monotone predicates at once.
* `ClosedBelow.sequences`: the forcing adds no sequence of length less than `κ` of elements of a
  ground-model set. A condition in the generic filter that settles the existence of a value at
  each index determines the whole graph, which is then obtained by separation in the ground.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open ZFSet TransitiveModel

/-- Every descending sequence in the model with length below κ has a lower bound. -/
def ClosedBelow {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    (κ : ZFSet.{u}) : Prop :=
  ∀ δ ∈ κ, ∀ f ∈ M, IsFunc δ P.P f →
    (∀ i ∈ δ, ∀ j ∈ i, P.Le (apply f i) (apply f j)) →
    ∃ p ∈ P.P, ∀ i ∈ δ, P.Le p (apply f i)

namespace ClosedBelow

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
variable {κ δ q : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

theorem sigma (hc : ClosedBelow P κ) (hw : omega ∈ κ) : IsSigmaClosed M P := by
  intro f hf hu hd
  have hle (i j : ℕ) (h : j ≤ i) : P.Le (apply f (zfNat i)) (apply f (zfNat j)) := by
    induction h with
    | refl => exact .refl (apply_mem_codomain hu (zfNat_mem_omega _))
    | step h ih => exact (hd _).trans ih
  have hs : ∀ i ∈ omega, ∀ j ∈ i, P.Le (apply f i) (apply f j) := by
    intro i hi j hj
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hj hi)
    exact hle a b (zfNat_mem_iff.mp hj).le
  obtain ⟨p, hp, he⟩ := hc _ hw _ hf hu hs
  exact ⟨p, hp, fun n => he _ (zfNat_mem_omega n)⟩

private theorem bound (hc : ClosedBelow P κ) (hd : δ ∈ κ) (hq : q ∈ P.P)
    {f : ZFSet.{u}} (hf : f ∈ M) (hu : IsFunc δ P.P f)
    (h : (∀ i ∈ δ, P.Le (apply f i) q) ∧ ∀ i ∈ δ, ∀ j ∈ i, P.Le (apply f i) (apply f j)) :
    ∃ p ∈ P.P, P.Le p q ∧ ∀ i ∈ δ, P.Le p (apply f i) := by
  rcases eq_empty_or_nonempty δ with rfl | ⟨i, hi⟩
  · exact ⟨q, hq, .refl hq, fun _ hi => (notMem_empty _ hi).elim⟩
  obtain ⟨p, hp, he⟩ := hc _ hd _ hf hu h.2
  exact ⟨p, hp, (he _ hi).trans (h.1 _ hi), he⟩

/-- The predicate holds or cannot hold at any stronger condition. -/
def Settles (P : ForcingPoset M) (R : ZFSet.{u} → ZFSet.{u} → Prop) (i p : ZFSet.{u}) : Prop :=
  R i p ∨ ∀ r ∈ P.P, P.Le r p → ¬ R i r

theorem definable_settles (P : ForcingPoset M) (hr : Definable2 M R) :
    Definable2 M (Settles P R) :=
  (hr.or (DefinablePred.ball_const trans P.P_mem
    ((Delta0Pred.pair_mem_const trans nonempty P.le_mem 0 2).toDefinable.imp
      (hr.reindex (fun | 0 => 1 | _ => 0)).not))).of_iff fun _ _ => Iff.rfl

/-- A single extension settles a short list of predicates inherited by stronger conditions. -/
theorem settle (hc : ClosedBelow P κ) (hk : κ ∈ M) (ho : κ.IsOrdinal)
    (hd : δ ∈ κ) (hr : Definable2 M R)
    (hm : ∀ i ∈ δ, ∀ p ∈ P.P, ∀ r ∈ P.P, P.Le r p → R i p → R i r) (hq : q ∈ P.P) :
    ∃ p ∈ P.P, P.Le p q ∧ ∀ i ∈ δ, Settles P R i p := by
  let Step (i f p : ZFSet.{u}) := P.Le p q ∧
    (∀ j ∈ i, ∀ r ∈ P.P, pair j r ∈ f → P.Le p r) ∧ Settles P R i p
  have hs : Definable3 M Step := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => pair (ρ 2) (ρ 3) ∈ ρ 5 ∧
        ∀ j ∈ ρ 0, ∀ r ∈ ρ 4, pair j r ∈ ρ 1 → pair (ρ 2) r ∈ ρ 5) :=
      (PureDelta0.pair_mem 2 3 5).and (PureDelta0.ball 0 (PureDelta0.ball 5
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.pair_mem 4 0 7))))
    exact ((h.toDefinable3 (M := M) [q, P.P, P.le]
      (by simp [P.P_mem, P.le_mem, trans P.P_mem hq])).and
        ((definable_settles P hr).reindex (fun | 0 => 0 | _ => 2))).of_iff fun _ _ => and_assoc
  have hprev {α f : ZFSet.{u}} (ha : α.IsOrdinal) (hu : IsFunc α P.P f)
      (he : ∀ i ∈ α, Step i (restrict f i) (apply f i)) :
      (∀ i ∈ α, P.Le (apply f i) q) ∧ ∀ i ∈ α, ∀ j ∈ i, P.Le (apply f i) (apply f j) := by
    refine ⟨fun i hi => (he i hi).1, fun i hi j hj => ?_⟩
    have hj' := ha.isTransitive.mem_trans hj hi
    have hz := pair_apply_mem (isFunction_of_isFunc hu) ((dom_eq_of_isFunc hu).symm ▸ hj')
    exact (he _ hi).2.1 _ hj _ (apply_mem_codomain hu hj') (pair_mem_restrict.mpr ⟨hz, hj⟩)
  have hδ := ho.mem hd
  have hdM := trans hk hd
  obtain ⟨f, hf, he⟩ := exists_ord_seq_of_step hdM hδ P.P_mem hq hs fun i hi f hf hu he => by
    obtain ⟨p, hp, hpq, hpf⟩ := hc.bound (ho.isTransitive.mem_trans hi hd) hq hf hu
      (hprev (hδ.mem hi) hu he)
    have hsub {r} (hrp : P.Le r p) : ∀ j ∈ i, ∀ s ∈ P.P, pair j s ∈ f → P.Le r s := by
      intro j hj s _ hj'
      rw [← apply_eq_of_mem (isFunction_of_isFunc hu) hj']
      exact hrp.trans (hpf j hj)
    by_cases h : ∃ r ∈ P.P, P.Le r p ∧ R i r
    · obtain ⟨r, hr, hrp, he⟩ := h
      exact ⟨r, hr, hrp.trans hpq, hsub hrp, Or.inl he⟩
    · exact ⟨p, hp, hpq, hsub (.refl hp), Or.inr
        (fun r hr hrp he => h ⟨r, hr, hrp, he⟩)⟩
  obtain ⟨hf, hu⟩ := (mem_funsIn hdM P.P_mem).mp hf
  obtain ⟨p, hp, hpq, hpf⟩ := hc.bound hd hq hf hu (hprev hδ hu he)
  refine ⟨p, hp, hpq, fun i hi => ?_⟩
  exact (he _ hi).2.2.imp (hm i hi _ (apply_mem_codomain hu hi) p hp (hpf i hi))
    fun h r hr hrp => h r hr (hrp.trans (hpf i hi))

end ClosedBelow

namespace ClosedBelow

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

end ClosedBelow

end TopologyByExample.Forcing
