/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Translate

/-!
# The sequence of labels given by a generic set

A generic set determines a sequence of conditions, tables and demands, each refining its
predecessor. The demands made at some step are met by the generic interpretation of the table of
this step, since the conditions decide more and more good values and earlier rows are not changed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

namespace Relative

/-- A sequence of conditions `s i` in the generic set `G`, tables `D i` and demands `Z i` on their
first `d i` rows, in which the step `i` fulfils the task `t i`. -/
structure Thread {M : CTM.{u}} (T : TestSystem.{u}) (bad : ZFSet.{u} → ZFSet.{u} → Prop)
    (R : ZFSet.{u}) (Q : ForcingPoset M.carrier) (G : Set ZFSet.{u})
    (s W D Z t : ℕ → ZFSet.{u}) (d : ℕ → ℕ) : Prop where
  mem : ∀ i, s i ∈ G
  table : ∀ i, Table Q grid T.A (W i) (D i)
  demand : ∀ i, Demand (zfNat (d i)) (Z i)
  succ : ∀ i, d (i + 1) = d i + 1
  sub : ∀ i, Z i ⊆ Z (i + 1)
  rows : ∀ i, SameRows (zfNat (d i)) (D i) (D (i + 1))
  safe : ∀ i : ℕ, ∀ e < i, ∀ m < i, ZFSet.pair (zfNat e) (zfNat m) ∈ Z i →
    ∃ a, ZFSet.pair (s (i + 1)) (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D (i + 1) ∧
      ∀ w ∈ G, ¬ bad w a
  done : ∀ i, Done T R Q (t i) (zfNat i) (zfNat (d i)) (D (i + 1)) (s (i + 1))

namespace Thread

variable {M : CTM.{u}} {T : TestSystem.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {bad : ZFSet.{u} → ZFSet.{u} → Prop} {s W D Z t : ℕ → ZFSet.{u}} {d : ℕ → ℕ}
  {R K ρ w a z : ZFSet.{u}}
  (H : Thread T bad R Q G s W D Z t d)

include H

theorem sub_of_le {i j : ℕ} (h : i ≤ j) : Z i ⊆ Z j := by
  induction h with
  | refl => exact fun _ h ↦ h
  | step _ ih => exact fun _ h ↦ H.sub _ (ih h)

theorem le_of_le {i j : ℕ} (h : i ≤ j) : d i ≤ d j := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ih.trans ((H.succ _).symm ▸ Nat.le_succ _)

theorem rows_of_le {i j : ℕ} (h : i ≤ j) : SameRows (zfNat (d i)) (D i) (D j) := by
  induction h with
  | refl => exact fun _ _ _ _ _ ↦ Iff.rfl
  | @step j hij ih =>
    refine fun r e he m a ↦ (ih r e he m a).trans (H.rows j r e ?_ m a)
    obtain ⟨n, hn, rfl⟩ := mem_zfNat.mp he
    exact zfNat_mem_iff.mpr (hn.trans_le (H.le_of_le hij))

/-- The demands are met in the generic extension. -/
theorem free (hG : IsGeneric Q G) (i : ℕ) (hz : z ∈ Z i) (hw : w ∈ G)
    (ha : ZFSet.pair w (ZFSet.pair z a) ∈ D i) : ¬ bad w a := by
  obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp ((H.demand i).sub hz)
  obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  let l := max i (max (e + 1) (m + 1))
  have hil : i ≤ l := le_max_left _ _
  have hel : e < l := lt_of_lt_of_le (Nat.lt_succ_self e)
    ((le_max_left _ _).trans (le_max_right _ _))
  have hml : m < l := lt_of_lt_of_le (Nat.lt_succ_self m)
    ((le_max_right _ _).trans (le_max_right _ _))
  obtain ⟨b, h1, hb⟩ := H.safe l e hel m hml (H.sub_of_le hil hz)
  have h2 := (H.rows_of_le (hil.trans (Nat.le_succ l)) w _ ((H.demand i).row _ _ hz) _ a).mp ha
  obtain ⟨v, -, hv, hv'⟩ := hG.directed hw (H.mem (l + 1))
  obtain rfl := (H.table (l + 1)).unique ((H.table _).down hv h2) ((H.table _).down hv' h1)
  exact hb w hw

/-- Names of sequences which occur as tasks are avoided. -/
theorem avoid (hG : IsGeneric Q G) {i : ℕ} (hi : t i = K) (hρ : ρ ∈ R)
    (hK : Table Q ZFSet.omega T.A ρ K) : ∃ k : ℕ, ∀ m ≥ k, ∀ w ∈ G, ∀ a,
      ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ K → ¬ bad w a := by
  subst hi
  have hc : zfNat.{u} (d i) ∈ zfNat (d (i + 1)) :=
    zfNat_mem_iff.mpr ((H.succ i).symm ▸ Nat.lt_succ_self _)
  obtain ⟨k, hk, h⟩ := (H.demand (i + 1)).bound _ hc
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  refine ⟨k, fun m hm w hw a ha ↦ H.free hG (i + 1) ((h _ (zfNat_mem_omega m)).mpr
    fun h ↦ (zfNat_mem_iff.mp h).not_ge hm) hw (((H.done i).row ⟨ρ, hρ, hK⟩ w _ a).mpr ha)⟩

/-- Names of sequences which occur as tasks are caught. -/
theorem catch_ {i k : ℕ} (hi : t i = K) (hik : k ≤ i) (hK : Table Q ZFSet.omega T.B T.U K) :
    ∃ n ≥ k, ∃ b ∈ T.hit, ∃ w ∈ G, ZFSet.pair w (ZFSet.pair (zfNat n) b) ∈ K := by
  subst hi
  obtain ⟨n, hn, h1, b, hb, h2⟩ := (H.done i).catch_ hK
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨n, hik.trans (not_lt.mp fun h ↦ h1 (zfNat_mem_iff.mpr h)), b, hb, _, H.mem _, h2⟩

end Thread

end Relative

/-- A sequence of conditions `s i` in the generic set `G`, tables `D i` and demands `Z i` on their
first `d i` rows, in which the step `i` fulfils the task `t i`. -/
structure Thread {M : CTM.{u}} (T : TestSystem.{u}) (R : ZFSet.{u}) (Q : ForcingPoset M.carrier)
    (G : Set ZFSet.{u}) (s W D Z t : ℕ → ZFSet.{u}) (d : ℕ → ℕ) : Prop where
  mem : ∀ i, s i ∈ G
  table : ∀ i, Table Q grid T.A (W i) (D i)
  demand : ∀ i, Demand (zfNat (d i)) (Z i)
  succ : ∀ i, d (i + 1) = d i + 1
  sub : ∀ i, Z i ⊆ Z (i + 1)
  rows : ∀ i, SameRows (zfNat (d i)) (D i) (D (i + 1))
  safe : ∀ i, Safe T.bad (D (i + 1)) (Z i) (zfNat i) (s (i + 1))
  done : ∀ i, Done T R Q (t i) (zfNat i) (zfNat (d i)) (D (i + 1)) (s (i + 1))

namespace Thread

variable {M : CTM.{u}} {T : TestSystem.{u}} {Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {s W D Z t : ℕ → ZFSet.{u}} {d : ℕ → ℕ} {R K ρ w a z : ZFSet.{u}}
  (H : Thread T R Q G s W D Z t d)

include H

/-- A sequence for a set of bad tests in the model is a special case. -/
theorem relative : Relative.Thread T (fun _ a ↦ a ∈ T.bad) R Q G s W D Z t d where
  mem := H.mem
  table := H.table
  demand := H.demand
  succ := H.succ
  sub := H.sub
  rows := H.rows
  safe i e he m hm hz := by
    obtain ⟨a, ha, h⟩ := H.safe i _ (zfNat_mem_iff.mpr he) _ (zfNat_mem_iff.mpr hm) hz
    exact ⟨a, h, fun _ _ ↦ ha⟩
  done := H.done

/-- The demands are met in the generic extension. -/
theorem free (hG : IsGeneric Q G) (i : ℕ) (hz : z ∈ Z i) (hw : w ∈ G)
    (ha : ZFSet.pair w (ZFSet.pair z a) ∈ D i) : a ∉ T.bad :=
  H.relative.free hG i hz hw ha

/-- Names of sequences which occur as tasks are avoided. -/
theorem avoid (hG : IsGeneric Q G) {i : ℕ} (hi : t i = K) (hρ : ρ ∈ R)
    (hK : Table Q ZFSet.omega T.A ρ K) : ∃ k : ℕ, ∀ m ≥ k, ∀ w ∈ G, ∀ a,
      ZFSet.pair w (ZFSet.pair (zfNat m) a) ∈ K → a ∉ T.bad :=
  H.relative.avoid hG hi hρ hK

/-- Names of sequences which occur as tasks are caught. -/
theorem catch_ {i k : ℕ} (hi : t i = K) (hik : k ≤ i) (hK : Table Q ZFSet.omega T.B T.U K) :
    ∃ n ≥ k, ∃ b ∈ T.hit, ∃ w ∈ G, ZFSet.pair w (ZFSet.pair (zfNat n) b) ∈ K :=
  H.relative.catch_ hi hik hK

end Thread

/-- A condition is generic over the submodel if in every generic extension given by it each dense
set of the submodel has a member above a condition which lies in the submodel and in the generic
set. -/
theorem isNGeneric_of_generic {M : CTM.{u}} {Q : ForcingPoset M.carrier} {θ N r : ZFSet.{u}}
    (hm : Model M.carrier θ N) (hQN : Has N Q) (hr : r ∈ Q.P)
    (h : ∀ G, IsGeneric Q G → r ∈ G → ∀ X ∈ N, (∀ r ∈ Q.P, ∃ d ∈ X, Q.Le d r) →
      ∃ p ∈ N, p ∈ G ∧ ∃ d ∈ X, Q.Le p d) : IsNGenericIn M.carrier Q N r := by
  refine ⟨hr, fun X hX _ hd v hv ↦ ?_⟩
  obtain ⟨G, hG, hvG⟩ := exists_generic M Q hv.mem_left
  obtain ⟨p, hpN, hp, hpd⟩ := h G hG (hG.upward hvG hr hv) X hX hd
  have hne : ∃ a, a ∈ N := ⟨_, hpN⟩
  have hQo := hQN.order
  obtain ⟨d, hdN, hd⟩ := hm.pick (sep_mem_model hm hX (R := fun d ↦ ZFSet.pair p d ∈ Q.le)
    (by bdef hne)) (by
      obtain ⟨d, h1, h2⟩ := hpd
      exact ⟨d, ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩)
  obtain ⟨hdX, hpd⟩ := ZFSet.mem_sep.mp hd
  obtain ⟨u, -, h1, h2⟩ := hG.directed hvG hp
  exact ⟨d, ZFSet.mem_inter.mpr ⟨hdX, hdN⟩, u, h1.mem_left, h1, h2.trans hpd⟩

end TopologyByExample.Forcing.RandomGuess
