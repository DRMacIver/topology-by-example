/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.SetTheory.Ordinal.FixedPointApproximants
public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.Basic

/-!
# Self-supporting sets of splitting nodes and the open-game dichotomy

For a Miller tree `q` and a set `S ⊆ ℕ`, a set `W` of splitting nodes of `q` is *self-supporting
for `S`* if every node of `W` has infinitely many immediate successors in `S` lying below some
node of `W`. Such a nonempty `W` is the trace of a winning strategy for the player who keeps
choosing splitting values in `S` above the opponent's bounds. We show:

* for every `S`, either `S` or its complement has a nonempty self-supporting set;
* if `S` has none, a single bound `H` on nodes catches, along every branch, almost all splitting
  values lying in `S` (they are below `H`). This replaces the Gale–Stewart theorem: the bound is
  read off from the ordinal ranks of the least fixed point of the corresponding derivative.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

/-- `W` is a set of splitting nodes of `q`, each having infinitely many successors in `S` lying
below some member of `W`. -/
def SelfSupp (q : Set (List ℕ)) (S : Set ℕ) (W : Set (List ℕ)) : Prop :=
  W ⊆ Split q ∧ ∀ s ∈ W, {k | k ∈ S ∧ ∃ t ∈ W, s ++ [k] <+: t}.Infinite

/-- `q` has a nonempty self-supporting set of splitting nodes for `S`. -/
def Good (q : Set (List ℕ)) (S : Set ℕ) : Prop :=
  ∃ W : Set (List ℕ), W.Nonempty ∧ SelfSupp q S W

theorem Good.mono {q q' : Set (List ℕ)} {S : Set ℕ} (h : q ⊆ q') (hg : Good q S) :
    Good q' S := by
  obtain ⟨W, hne, hWs, hWi⟩ := hg
  exact ⟨W, hne, fun s hs => split_mono h (hWs hs), hWi⟩

/-- For every `S`, one of `S` and its complement is good. -/
theorem good_or_good_compl {q : Set (List ℕ)} (hq : IsMiller q) (S : Set ℕ) :
    Good q S ∨ Good q Sᶜ := by
  classical
  set B := {s | s ∈ Split q ∧ (succSet q s ∩ S).Infinite} with hB
  by_cases hall : ∀ t ∈ q, ∃ s ∈ B, t <+: s
  · left
    obtain ⟨s₀, hs₀, -⟩ := hall [] hq.tree.1
    refine ⟨B, ⟨s₀, hs₀⟩, fun s hs => hs.1, fun s hs => hs.2.mono ?_⟩
    rintro k ⟨hkq, hkS⟩
    obtain ⟨t, ht, hst⟩ := hall _ hkq
    exact ⟨hkS, t, ht, hst⟩
  · right
    push Not at hall
    obtain ⟨t, htq, ht⟩ := hall
    obtain ⟨s₀, hs₀, hts₀⟩ := hq.ext t htq
    refine ⟨{s | s ∈ Split q ∧ t <+: s}, ⟨s₀, hs₀, hts₀⟩, fun s hs => hs.1, ?_⟩
    rintro s ⟨hs, hts⟩
    have hfin : (succSet q s ∩ S).Finite := by
      by_contra hinf
      exact ht s ⟨hs, hinf⟩ hts
    have hinf : (succSet q s \ (succSet q s ∩ S)).Infinite := hs.2.sdiff hfin
    refine hinf.mono ?_
    rintro k ⟨hkq, hkS⟩
    obtain ⟨u, hu, hsu⟩ := hq.ext _ hkq
    exact ⟨fun h => hkS ⟨hkq, h⟩, u, ⟨hu, hts.trans ((List.prefix_append _ _).trans hsu)⟩, hsu⟩

/-- **The dichotomy.** If `q` is not good for `S`, a single bound catches almost all splitting
values in `S` along every branch. -/
theorem exists_bound_of_not_good {q : Set (List ℕ)} (_hq : IsMiller q) {S : Set ℕ}
    (h : ¬ Good q S) : ∃ H : List ℕ → ℕ, ∀ f, IsBranch q f →
      ∀ᶠ n in atTop, pre f n ∈ Split q → f n ∈ S → f n < H (pre f n) := by
  classical
  let Φ : Set (List ℕ) →o Set (List ℕ) :=
    ⟨fun R => {s | s ∈ Split q ∧ {k | k ∈ S ∧ ∃ t ∈ Split q, s ++ [k] <+: t ∧ t ∉ R}.Finite},
      fun R R' hRR' s hs => ⟨hs.1, hs.2.subset fun k hk => by
        obtain ⟨t, ht, hst, htR⟩ := hk.2
        exact ⟨hk.1, t, ht, hst, fun h => htR (hRR' h)⟩⟩⟩
  -- every splitting node lies in the least fixed point
  have hL : Split q ⊆ Φ.lfp := by
    intro s hs
    by_contra hsL
    refine h ⟨Split q \ Φ.lfp, ⟨s, hs, hsL⟩, sdiff_subset, ?_⟩
    rintro s' ⟨hs', hs'L⟩
    rw [← Φ.map_lfp] at hs'L
    have hinf : ¬ {k | k ∈ S ∧ ∃ t ∈ Split q, s' ++ [k] <+: t ∧ t ∉ Φ.lfp}.Finite :=
      fun hf => hs'L ⟨hs', hf⟩
    refine Set.Infinite.mono ?_ hinf
    rintro k ⟨hk, t, ht, hst, htL⟩
    exact ⟨hk, t, ⟨ht, htL⟩, hst⟩
  have hmemA : ∀ a t, t ∈ OrdinalApprox.lfpApprox Φ ⊥ a →
      ∃ b < a, t ∈ Φ (OrdinalApprox.lfpApprox Φ ⊥ b) := by
    intro a t ht
    rw [OrdinalApprox.lfpApprox] at ht
    simpa using ht
  have hne : ∀ s ∈ Split q, {a | s ∈ Φ (OrdinalApprox.lfpApprox Φ ⊥ a)}.Nonempty := by
    intro s hs
    refine ⟨Cardinal.ord (Order.succ (Cardinal.mk (Set (List ℕ)))), ?_⟩
    change s ∈ Φ (OrdinalApprox.lfpApprox Φ ⊥ (Cardinal.ord (Order.succ (Cardinal.mk _))))
    rw [OrdinalApprox.lfpApprox_ord_eq_lfp, Φ.map_lfp]
    exact hL hs
  -- the rank of a splitting node
  let ρ : List ℕ → Ordinal.{0} := fun s => sInf {a | s ∈ Φ (OrdinalApprox.lfpApprox Φ ⊥ a)}
  have hρ : ∀ s ∈ Split q, s ∈ Φ (OrdinalApprox.lfpApprox Φ ⊥ (ρ s)) :=
    fun s hs => csInf_mem (hne s hs)
  have hρle : ∀ s a, s ∈ Φ (OrdinalApprox.lfpApprox Φ ⊥ a) → ρ s ≤ a :=
    fun s a h => csInf_le' h
  have hb : ∀ s ∈ Split q, ∃ N, ∀ k, k ∈ S →
      (∃ t ∈ Split q, s ++ [k] <+: t ∧ t ∉ OrdinalApprox.lfpApprox Φ ⊥ (ρ s)) → k < N := by
    intro s hs
    obtain ⟨N, hN⟩ := (hρ s hs).2.bddAbove
    exact ⟨N + 1, fun k hk hex => Nat.lt_succ_of_le (hN ⟨hk, hex⟩)⟩
  choose! H hH using hb
  refine ⟨H, fun f _ => ?_⟩
  have key : ∀ s ∈ Split q, ∀ k ∈ S, H s ≤ k → ∀ t ∈ Split q, s ++ [k] <+: t → ρ t < ρ s := by
    intro s hs k hk hHk t ht hst
    have htA : t ∈ OrdinalApprox.lfpApprox Φ ⊥ (ρ s) := by
      by_contra htA
      exact absurd (hH s hs k hk ⟨t, ht, hst, htA⟩) (not_lt.2 hHk)
    obtain ⟨b, hb, htb⟩ := hmemA _ _ htA
    exact (hρle t b htb).trans_lt hb
  have hBad : {n | pre f n ∈ Split q ∧ f n ∈ S ∧ H (pre f n) ≤ f n}.Finite := by
    by_contra hinf
    obtain ⟨n₀, hn₀, hmin⟩ := (InvImage.wf (fun n => ρ (pre f n)) wellFounded_lt).has_min _
      (Set.Infinite.nonempty hinf)
    obtain ⟨m, hm, hnm⟩ := Set.Infinite.exists_gt hinf n₀
    apply hmin m hm
    exact key _ hn₀.1 _ hn₀.2.1 hn₀.2.2 _ hm.1 (by rw [← pre_succ]; exact pre_prefix f hnm)
  rw [← Nat.cofinite_eq_atTop]
  refine Filter.eventually_cofinite.2 (hBad.subset fun n hn => ?_)
  by_contra hnB
  exact hn fun h1 h2 => lt_of_not_ge fun h3 => hnB ⟨h1, h2, h3⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0201
