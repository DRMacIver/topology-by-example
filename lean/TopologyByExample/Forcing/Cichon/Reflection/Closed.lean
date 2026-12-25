/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer015
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Layer027

/-!
# Closing a descending construction below a given length

For any forcing that is closed under short descending sequences,
a short list of monotone predicates can be settled below a single
condition. The list and the construction are internal to the ground.
This is the settling argument used for the power collapse, with the
poset and length both arbitrary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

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

end TopologyByExample.Forcing.Reflection
