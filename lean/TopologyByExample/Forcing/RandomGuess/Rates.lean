/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Basic
public import TopologyByExample.Forcing.RandomGuess.Tables

/-!
# Systems of tests with several rates

We generalise the notions for a system of tests. Instead of one notion of smallness for the tests
which should be avoided there is a set `R` of rates. Each rate is a set of pairs of a number `m` and
a test. A double sequence has one rate, but the rows of a table of names may have different rates.
The field `W` of the system is not used. The original notions are the case in which `W` is the only
rate.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel

variable {T : TestSystem.{u}} {R N W D g r z : ZFSet.{u}}

/-- Double sequences in `N` which have a rate in `R` avoid the bad tests, sequences in `N` are
caught infinitely often, and the trace of `N` on `X` is the given one. -/
structure GoodR (T : TestSystem.{u}) (R N : ZFSet.{u}) : Prop where
  avoid : ∀ ρ ∈ R, ∀ g ∈ N, ZFSet.IsFunc grid T.A g →
    (∀ i m : ℕ, ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat i) (zfNat m))) ∈ ρ) →
      ∃ k : ℕ, ∀ i ≥ k, T.Free g i i
  catch_ : ∀ t ∈ N, T.Single t → ∀ k : ℕ, ∃ n ≥ k, apply t (zfNat n) ∈ T.hit
  trace : ∀ x ∈ T.X, x ∈ N ↔ x ∈ T.K

/-- Each row of the set `W` of pairs of a place `(e, m)` and a test has a rate in `R`. -/
def Rated (R W : ZFSet.{u}) : Prop := ∀ e ∈ ZFSet.omega, ∃ ρ ∈ R, ∀ m a,
  ZFSet.pair (ZFSet.pair e m) a ∈ W → ZFSet.pair m a ∈ ρ

/-- With one rate the notions agree. -/
theorem goodR_singleton : GoodR T {T.W} N ↔ T.Good N := by
  refine ⟨fun h ↦ ⟨fun g hg hd ↦ ?_, h.catch_, h.trace⟩, fun h ↦ ⟨fun ρ hρ g hg h1 h2 ↦ ?_,
    h.catch_, h.trace⟩⟩
  · exact h.avoid _ (ZFSet.mem_singleton.mpr rfl) g hg hd.func hd.small
  · obtain rfl := ZFSet.mem_singleton.mp hρ
    exact h.avoid g hg ⟨h1, h2⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

/-- The sequence `r` of conditions below its first term interprets the first `c` rows of the table
`D` as those of `g`, and each row of `g` has a rate in `R`. -/
structure InterpretsR (T : TestSystem.{u}) (R : ZFSet.{u}) (Q : ForcingPoset V) (D : ZFSet.{u})
    (c : ℕ) (r g : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc ZFSet.omega Q.P r
  below : ∀ i : ℕ, Q.Le (apply r (zfNat i)) (apply r (zfNat 0))
  value : ZFSet.IsFunc grid T.A g
  rate : ∀ e : ℕ, ∃ ρ ∈ R, ∀ m : ℕ,
    ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat e) (zfNat m))) ∈ ρ
  decides : ∀ i : ℕ, ∀ e < c, ∀ m < i, ZFSet.pair (apply r (zfNat i))
    (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m))
      (apply g (ZFSet.pair (zfNat e) (zfNat m)))) ∈ D

/-- Below `q` the extension of `N` is forced to be good, and the first `c` names avoid the bad tests
from the given thresholds on. -/
def KeepsAtR (M : CTM.{u}) (T : TestSystem.{u}) (R : ZFSet.{u}) (Q : ForcingPoset M.carrier)
    (N D : ZFSet.{u}) (c : ℕ) (n : ℕ → ℕ) (q : ZFSet.{u}) : Prop :=
  ∀ G, IsGeneric Q G → q ∈ G → GoodR T R (genericSubmodel Q N G) ∧
    ∀ e < c, ∀ m ≥ n e, ∀ p ∈ G, ∀ a,
      ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) a) ∈ D → a ∉ T.bad

/-- **The one-step property for a set of rates.** -/
def OneStepR (M : CTM.{u}) (T : TestSystem.{u}) (R : ZFSet.{u}) (Q : ForcingPoset M.carrier)
    (z : ZFSet.{u}) : Prop :=
  ∀ {θ N W D r g : ZFSet.{u}} {c : ℕ} {n : ℕ → ℕ}, θ ∈ M.carrier →
    IsRegularCardinalIn M.carrier θ → aleph1In M.carrier ∈ θ →
    powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ →
    IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ) →
    Q.P ∈ N → Q.le ∈ N → z ∈ N → T.Mem N → R ∈ N → GoodR T R N → D ∈ N → W ∈ N →
    Table Q grid T.A W D → Rated R W → r ∈ N → g ∈ N →
    InterpretsR T R Q D c r g → (∀ e < c, T.Free g e (n e)) →
    ∃ q, Q.Le q (apply r (zfNat 0)) ∧ IsNGenericIn M.carrier Q N q ∧ KeepsAtR M T R Q N D c n q

/-- The one-step property for a system is the case of one rate. -/
theorem OneStep.rates {M : CTM.{u}} {Q : ForcingPoset M.carrier} (h : OneStep M T Q z) :
    OneStepR M T {T.W} Q z := by
  intro θ N W D r g c n h1 h2 h3 h4 h5 h6 h7 h8 h9 _ h10 h11 _ h12 h13 h14 h15 h16 h17
  have hD : NameTable T Q D := by
    refine ⟨h12.sub, h12.down, h12.unique, fun {p a e m} hp ↦ ?_, fun p hp e m ↦ ?_⟩
    · obtain ⟨ρ, hρ, h⟩ := h13 _ (zfNat_mem_omega e)
      obtain rfl := ZFSet.mem_singleton.mp hρ
      exact h _ _ (h12.small hp)
    · exact h12.dense p hp _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩)
  have hi : Interprets T Q D c r g := by
    refine ⟨h16.func, h16.below, ⟨h16.value, fun i m ↦ ?_⟩, h16.decides⟩
    obtain ⟨ρ, hρ, h⟩ := h16.rate i
    obtain rfl := ZFSet.mem_singleton.mp hρ
    exact h m
  obtain ⟨q, h18, h19, h20⟩ := h h1 h2 h3 h4 h5 h6 h7 h8 h9 (goodR_singleton.mp h10) h11 hD h14 h15
    hi h17
  exact ⟨q, h18, h19, fun G hG hq ↦ ⟨goodR_singleton.mpr (h20 G hG hq).1, (h20 G hG hq).2⟩⟩

end TopologyByExample.Forcing.RandomGuess
