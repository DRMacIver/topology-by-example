/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.TreePoset.Fusion
public import TopologyByExample.OpenProblems.Resolved.TightModel.IndexSets

/-!
# Simultaneous thinning by internal dependent choice

Each step chooses an infinite subset and one later entry in it. The
range of the chosen entries is almost included in every step.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead

namespace Indices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y L U W T R I f g a b x y z k m n p q r s t α β δ θ K : ZFSet.{u}}

/-- A state records the retained indices and the last point selected. -/
def states (U : ZFSet.{u}) := ZFSet.sep (fun s ↦ ∃ A ∈ U, ∃ n ∈ A, s = ZFSet.pair A n)
  (ZFSet.prod U ZFSet.omega)

/-- The state space is internal. -/
theorem states_mem (hu : U ∈ V) : states U ∈ V :=
  sep_mem_of_definable (by zfdef) (prod_mem hu omega_mem)

/-- Take a new state. -/
theorem state (hs : U ⊆ pool V) (ha : A ∈ U) (hn : n ∈ A) : ZFSet.pair A n ∈ states U :=
  ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, (mem_pool.mp (hs ha)).2.1 hn⟩,
    A, ha, n, hn, rfl⟩

/-- One of the tasks is solved by the next set. -/
def step (U : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) (w s t : ZFSet.{u}) : Prop :=
  ∃ A ∈ U, ∃ i ∈ A, ∃ B ∈ U, ∃ j ∈ B,
    s = ZFSet.pair A i ∧ t = ZFSet.pair B j ∧ B ⊆ A ∧ i ∈ j ∧ P w B

/-- An increasing sequence of indices gives an infinite set of indices. -/
theorem of_enum {a : ℕ → ZFSet.{u}} (he : ∀ x, x ∈ B ↔ ∃ n, x = a n)
    (hw : ∀ n, a n ∈ ZFSet.omega) (hu : ∀ n, a n ∈ a (n + 1)) : Long B := by
  choose f hf using fun i ↦ mem_omega_iff.mp (hw i)
  have hm : StrictMono f := strictMono_nat_of_lt_succ fun i ↦
    zfNat_mem_iff.mp (by rw [← hf, ← hf]; exact hu _)
  constructor
  · intro x hx
    obtain ⟨n, rfl⟩ := (he _).mp hx
    exact hw _
  intro x hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
  exact ⟨_, (he _).mpr ⟨n+1, rfl⟩, by
    rw [hf]
    exact zfNat_mem_iff.mpr ((hm.id_le n).trans_lt (hm (Nat.lt_succ_self n)))⟩

/-- Simultaneous diagonalization in the model. Each task is met on
a genuine superset of a tail of the same infinite set. -/
theorem diagonal (hu : U ∈ V) (hs : U ⊆ pool V) (ha : A ∈ U)
    (hw : W ∈ V) (hc : IsCountableIn V W) (hne : ∃ i, i ∈ W)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V P)
    (h : ∀ i ∈ W, ∀ B ∈ U, ∃ X ∈ U, X ⊆ B ∧ P i X) :
    ∃ B ∈ pool V, B ⊆ A ∧ ∀ i ∈ W, ∃ X ∈ U, P i X ∧ AlmostSub B X := by
  obtain ⟨a, ha', -⟩ := (mem_pool.mp (hs ha)).2.2 _ (zfNat_mem_omega 0)
  obtain ⟨w, hw'⟩ := hne
  have hd' : Definable3 V (step U P) := by unfold step; zfdef [hd]
  have ht (i) (hi : i ∈ W) (s) (hx : s ∈ states U) :
      ∃ t ∈ states U, step U P i s t := by
    obtain ⟨-, B, hb, n, hn, rfl⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨X, hx, hxb, hp⟩ := h i hi B hb
    obtain ⟨m, hm, he⟩ := (mem_pool.mp (hs hx)).2.2 _ ((mem_pool.mp (hs hb)).2.1 hn)
    exact ⟨_, state hs hx hm, _, hb, _, hn, _, hx, _, hm, rfl, rfl, hxb, he, hp⟩
  obtain ⟨f, hf, -, r, I, hr, hx, hz, hstep, hfreq⟩ := TreePoset.exists_run (states_mem hu)
    (state hs ha ha') hw hc hw' hd' ht
  choose X hX k hk he using fun n ↦ (ZFSet.mem_sep.mp (hx n)).2
  have hh (n) : X (n+1) ⊆ X n ∧ k n ∈ k (n+1) ∧ P (I n) (X (n+1)) := by
    obtain ⟨_, _, _, _, _, _, _, _, h₁, h₂, hh⟩ := hstep n
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h₁.symm.trans (he n))
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h₂.symm.trans (he (n+1)))
    exact hh
  have hanti {i j : ℕ} (h : i ≤ j) : X j ⊆ X i := by
    induction h with
    | refl => exact fun _ h ↦ h
    | step _ ih => exact fun _ h ↦ ih ((hh _).1 h)
  have hr' (x) : x ∈ ran (ran f) ↔ ∃ n, x = k n := by
    rw [mem_ran]
    constructor
    · rintro ⟨y, hy⟩
      obtain ⟨n, h⟩ := (hr _).mp hy
      exact ⟨n, (ZFSet.pair_inj.mp (h.trans (he n))).2⟩
    rintro ⟨n, rfl⟩
    exact ⟨_, (hr _).mpr ⟨n, (he n).symm⟩⟩
  refine ⟨_, mem_pool.mpr ⟨ran_mem (ran_mem hf), of_enum hr'
    (fun n ↦ (mem_pool.mp (hs (hX n))).2.1 (hk n)) (fun n ↦ (hh n).2.1)⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨n, rfl⟩ := (hr' _).mp hx
    rw [← (ZFSet.pair_inj.mp ((he 0).symm.trans hz)).1]
    exact hanti (Nat.zero_le n) (hk n)
  intro i hi
  obtain ⟨n, _, hn⟩ := hfreq i hi 0
  refine ⟨_, hX (n+1), hn ▸ (hh n).2.2, ((Set.finite_lt_nat (n+1)).image k).subset ?_⟩
  rintro x ⟨hx, hno⟩
  obtain ⟨m, rfl⟩ := (hr' _).mp hx
  exact ⟨m, lt_of_not_ge fun h ↦ hno (hanti h (hk m)), rfl⟩

end Indices

end TopologyByExample.Forcing.LevelSelection
