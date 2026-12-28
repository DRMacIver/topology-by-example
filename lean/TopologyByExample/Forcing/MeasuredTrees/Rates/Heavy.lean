/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteUnion
public import TopologyByExample.Forcing.MeasuredQSet.Narrow
public import TopologyByExample.Forcing.MeasuredTrees.Decisions
public import TopologyByExample.Forcing.MeasuredTrees.Rates.Bounds

/-!
# Lists of values with large probability

A single decision at column m can predict values at any place q ≥ m.
At each node only the first q + 1 columns contribute. The values with
probability above 2⁻ᑫ therefore still have narrow width. An external point
which avoids these heavy lists eventually has a light tail of failures.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.MeasuredQSet Filter

theorem narrow_succ : Narrow fun q ↦ q + 1 :=
  (narrow_two_pow 1).mono (.of_forall fun q ↦ by
    rw [pow_one]
    exact (Nat.le_succ _).trans Nat.lt_two_pow_self.le)

theorem narrow_exp : Narrow fun q ↦ 2 ^ q :=
  (narrow_two_pow 1).mono (.of_forall fun _ ↦ Nat.pow_le_pow_right two_pos (by simp))

theorem eventually_small (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ i in atTop, 2 * (2⁻¹ : ℝ)^i ≤ ε := by
  have h := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
    (by norm_num)).const_mul 2
  exact (h.eventually_lt_const (by simpa using hε)).mono fun _ hi ↦ hi.le

/-- A union of q + 1 sets of size at most b. -/
theorem encard_until {β : Type} {A : ℕ → Set β} {q b : ℕ}
    (h : ∀ m ≤ q, (A m).encard ≤ b) :
    {v | ∃ m ≤ q, v ∈ A m}.encard ≤ ((q+1) * b : ℕ) := by
  have hs : (Set.Iic q).encard ≤ (↑(q+1) : ℕ∞) := by
    rw [show Set.Iic q = ↑(Finset.range (q+1)) by ext; simp, Set.encard_coe_eq_coe_finsetCard,
      Finset.card_range]
  refine (Set.encard_le_encard ?_).trans (encard_biUnion_le_mul (f := A) hs h)
  rintro v ⟨m, hm, hv⟩
  exact Set.mem_biUnion hm hv

namespace Rows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N θ p : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V} {S : ℕ → ℕ → Prop}
  {β : Type} (K : Rows N (measured hV) S) (T : ℕ × ℕ × ℕ × Str × β → Prop)

/-- Some decision up to place q predicts v at prefix w. -/
def predicts (p : ZFSet.{u}) (q : ℕ) (w : Str) (v : β) : Set Str :=
  {t | ∃ m ≤ q, ∃ a, K.Decides p t 0 m a ∧ T (m,a,q,w,v)}

theorem predicts_mono {q : ℕ} {w t u : Str} {v : β}
    (h : t ∈ K.predicts T p q w v) (ht : t <+: u) : u ∈ K.predicts T p q w v := by
  obtain ⟨m, hm, a, ha, h⟩ := h
  exact ⟨m, hm, a, ha.mono (Set.Subset.refl _) ht, h⟩

/-- Values predicted with probability greater than 2⁻ᑫ. -/
def heavy (p : ZFSet.{u}) (q : ℕ) (w : Str) : Set β :=
  {v | ¬ Low p (K.predicts T p q w v) (2⁻¹ ^ q)}

theorem heavy_occurs (hp : IsCond p) {q : ℕ} {w : Str} {v : β}
    (hv : v ∈ K.heavy T p q w) : ∃ m a, S m a ∧ T (m,a,q,w,v) := by
  by_contra h
  have he : K.predicts T p q w v = ∅ := by
    refine Set.eq_empty_of_forall_notMem ?_
    rintro t ⟨m, -, a, ⟨_, _, hK, _⟩, ht⟩
    exact h ⟨m, a, K.small hK, ht⟩
  apply hv
  intro k
  rw [he, Set.indicator_empty]
  have e := sumAt_mul (C := 0) (f := mass p) (s := []) (k := k)
  simp only [zero_mul] at e
  exact e.trans_le (mul_nonneg (by positivity) hp.pos.le)

theorem heavy_width (hp : p ∈ (measured hV).P) {q b : ℕ} {w : Str}
    (hT : ∀ m a, S m a → {v | T (m,a,q,w,v)}.encard ≤ b) :
    (K.heavy T p q w).encard ≤ ((q+1) * b * 2^q : ℕ) := by
  refine encard_heavy ((mem_measured hV).mp hp).2
    (fun _ _ h _ ↦ K.predicts_mono T h) (fun t ht ↦ ?_) q
  refine encard_until (A := fun m ↦ {v | ∃ a, K.Decides p t 0 m a ∧ T (m,a,q,w,v)}) ?_
  intro m _
  by_cases h : ∃ a, K.Decides p t 0 m a
  · obtain ⟨a, ha⟩ := h
    have hs : S m a := by obtain ⟨_, _, h, _⟩ := ha; exact K.small h
    refine (Set.encard_le_encard ?_).trans (hT _ _ hs)
    rintro v ⟨b, hb, h⟩
    exact hb.unique ha hp ht ▸ h
  have e : {v | ∃ a, K.Decides p t 0 m a ∧ T (m,a,q,w,v)} = ∅ :=
    Set.eq_empty_of_forall_notMem fun _ ⟨a, ha, _⟩ ↦ h ⟨_, ha⟩
  simp [e]

theorem ar_heavy [Primcodable β] (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    {f : ℕ → ZFSet.{u}} (hf : Chosen N (measured hV).P f) (hT : Ar (reals N) T) :
    Ar (reals N) fun p : ℕ × ℕ × Str × β ↦
      p.2.2.2 ∈ K.heavy T (f p.1) p.2.1 p.2.2.1 := by
  classical
  have ha := h.arithClosed
  have hne := h.nonempty
  obtain ⟨hP, F, hF, he⟩ := hf
  obtain ⟨hm, hd⟩ := K.ar_sequence h hp hP
    (R := fun i p ↦ ZFSet.pair i p ∈ F) (fun _ _ ↦ by bdef hne) he
  let A := ℕ × ℕ × Str × β
  let G (p : A) := K.predicts T (f p.1) p.2.1 p.2.2.1 p.2.2.2
  have hG : Ar (reals N) fun p : A × Str ↦ p.2 ∈ G p.1 := by
    obtain ⟨D, hD, eD⟩ : ∃ D, Ar (reals N) D ∧ ∀ i t e m a,
        K.Decides (f i) t e m a ↔ D (i,t,e,m,a) := ⟨_, hd, fun _ _ _ _ _ ↦ Iff.rfl⟩
    simp only [G, predicts, Set.mem_ofPred_eq, eD]
    arith ha [hT, hD]
  let m (p : A) := (G p).indicator (mass (f p.1))
  have h1 : ArR (reals N) fun p : A × Str ↦ m p.1 p.2 :=
    (ArR.ite ha hG (hm.comp ha (f := fun p : A × Str ↦ (p.1.1,p.2)) (by arith ha))
      (ArR.nought ha)).congr fun p ↦ by unfold m; rw [Set.indicator_apply]
  refine Ar.not ha (Ar.all ha (P := fun (p : A) k ↦
    sumAt (m p) [] k ≤ 2⁻¹ ^ p.2.1 * mass (f p.1) []) ?_)
  exact ArR.le ha ((ArR.sumAt ha (f := m) h1).comp ha
    (f := fun p : A × ℕ ↦ (p.1, [], p.2)) (by arith ha))
    (ArR.mul ha ((ArR.halves ha).comp ha (f := fun p : A × ℕ ↦ p.1.2.1) (by arith ha))
      (hm.comp ha (f := fun p : A × ℕ ↦ (p.1.1,[])) (by arith ha)))

end Rows

end TopologyByExample.MeasuredTrees
