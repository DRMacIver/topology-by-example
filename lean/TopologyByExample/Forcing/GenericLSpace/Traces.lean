/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Traces
public import TopologyByExample.Forcing.Poset.Meets
public import TopologyByExample.Forcing.RandomTreeIteration.Step
import TopologyByExample.Forcing.Souslin.Levels

/-!
# Posets with countably many traces keep catching sequences

The trace of a condition `p` on a set `K` of conditions consists of the members of `K` which are
compatible with `p`. We consider posets on `ω₁` which have only countably many traces on each
countable set. This includes the countable posets and the posets which specialise a tree with
countable antichains by finite functions.

Let `r` be a relation between `ω₁` and a countable set `I` whose rows catch a family `E` of subsets
of `I`. We show that this remains true after forcing with a ccc poset which has countably many
traces. Let `Y` be a name for an unbounded set. By the countable chain condition there is a
countable set `K` which contains, for each `i ∈ I`, enough conditions deciding whether `i` belongs
to a row with index in `Y`. Uncountably many ordinals are forced into `Y` by conditions with one
trace on `K`, and the rows of these ordinals cover some `e ∈ E`. Let `p` be one of the conditions.
If some `q ≤ p` forced that `i ∈ e` is not covered, then a member of `K` compatible with `p` would
do so. But it is also compatible with a condition which forces an index of a row containing `i`
into `Y`. So `p` forces that `e` is covered.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If every condition below one of colour `n` is compatible with all conditions of colour `n`, then
there are countably many traces. -/
theorem Coloured.countableTraces {N : Set ZFSet.{u}} [TransitiveModel N] {R c : ZFSet.{u}}
    (hc : c ∈ N) (h : Coloured (aleph1In N) R c)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) :
    CountableTraces (aleph1In N) R := by
  have hW := aleph1In_mem (M := N)
  have hsame {n p q κ : ZFSet.{u}} (hp : ZFSet.pair p n ∈ c) (hq : ZFSet.pair q n ∈ c)
      (hm : Meets (aleph1In N) R κ p) : Meets (aleph1In N) R κ q := by
    obtain ⟨ρ, hρ, hρk, hρp⟩ := hm
    obtain ⟨hpW, hn⟩ := ZFSet.pair_mem_prod.mp (h.func.1 hp)
    obtain ⟨σ, hσ, h1, h2⟩ := h.compat ρ hρ p hpW hρp n hn hp q
      (ZFSet.pair_mem_prod.mp (h.func.1 hq)).1 hq
    exact ⟨σ, hσ, htr _ _ _ h1 hρk, h2⟩
  obtain ⟨δ', hδ', hb⟩ := exists_countable_bound (N := N) omega_mem isCountableIn_omega
    (R := fun n γ ↦ (∃ ζ ∈ aleph1In N, ZFSet.pair ζ n ∈ c) → ZFSet.pair γ n ∈ c)
    ((((PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 4)).imp
      (PureDelta0.pair_mem 1 0 3)).toDefinable2 (M := N) [aleph1In N, c]
        (by simp [hW, hc])).of_iff fun _ _ ↦ Iff.rfl) fun n _ ↦ by
      by_cases h : ∃ ζ ∈ aleph1In N, ZFSet.pair ζ n ∈ c
      · exact ⟨h.choose, h.choose_spec.1, fun _ ↦ h.choose_spec.2⟩
      · exact ⟨∅, omega_subset_alephNatIn 1 (zfNat_mem_omega 0), fun h' ↦ (h h').elim⟩
  refine fun δ _ ↦ ⟨δ', hδ', fun ζ hζ ↦ ?_⟩
  obtain ⟨n, hn, -⟩ := h.func.2 ζ hζ
  obtain ⟨ζ', hζ', h'⟩ := hb n (ZFSet.pair_mem_prod.mp (h.func.1 hn)).2
  exact ⟨ζ', hζ', fun κ _ ↦ ⟨hsame hn (h' ⟨ζ, hζ, hn⟩), hsame (h' ⟨ζ, hζ, hn⟩) hn⟩⟩

section Table

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The condition `q` puts the index of a row containing `i` into the set given by the
table `T`. -/
private def Puts (W r T i q : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ W, ZFSet.pair q ξ ∈ T ∧ ZFSet.pair ξ i ∈ r

/-- The condition `q` decides whether `i` is covered. -/
private def Reads (W r R T i q : ZFSet.{u}) : Prop :=
  Puts W r T i q ∨ ∀ ρ ∈ W, ZFSet.pair ρ q ∈ R → ¬ Puts W r T i ρ

private theorem pureDelta0_puts (W r T i q : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Puts (ρ W) (ρ r) (ρ T) (ρ i) (ρ q)) :=
  PureDelta0.bex W ((PureDelta0.pair_mem (q + 1) 0 (T + 1)).and
    (PureDelta0.pair_mem 0 (i + 1) (r + 1)))

private theorem pureDelta0_reads (W r R T i q : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Reads (ρ W) (ρ r) (ρ R) (ρ T) (ρ i) (ρ q)) :=
  (pureDelta0_puts W r T i q).or (PureDelta0.ball W ((PureDelta0.pair_mem 0 (q + 1) (R + 1)).imp
    (pureDelta0_puts (W + 1) (r + 1) (T + 1) (i + 1) 0).not))

/-- Countably many conditions suffice to decide which members of `I` are covered. -/
private theorem exists_readers (Q : ForcingPoset N) (hQ : Q.P = aleph1In N) (hccc : HasCCC N Q)
    {I r T : ZFSet.{u}} (hI : I ∈ N) (hIc : IsCountableIn N I) (hr : r ∈ N) (hT : T ∈ N) :
    ∃ α ∈ aleph1In N, ∀ i ∈ I, ∀ ζ ∈ aleph1In N, ∃ k ∈ α, Reads (aleph1In N) r Q.le T i k ∧
      ∃ ρ ∈ aleph1In N, ZFSet.pair ρ k ∈ Q.le ∧ ZFSet.pair ρ ζ ∈ Q.le := by
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hR : Definable2 N (fun i γ ↦ ∀ ζ ∈ aleph1In N, ∃ k ∈ γ, Reads (aleph1In N) r Q.le T i k ∧
      ∃ ρ ∈ aleph1In N, ZFSet.pair ρ k ∈ Q.le ∧ ZFSet.pair ρ ζ ∈ Q.le) :=
    ((PureDelta0.ball 2 (PureDelta0.bex 2 ((pureDelta0_reads 4 5 6 7 2 0).and
      (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 7).and
        (PureDelta0.pair_mem 0 2 7)))))).toDefinable2 (M := N) [aleph1In N, r, Q.le, T]
          (by simp [hW, hr, Q.le_mem, hT])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨α, hα, h⟩ := exists_countable_bound hI hIc hR fun i hi ↦ by
    have hD : ZFSet.sep (Reads (aleph1In N) r Q.le T i) (aleph1In N) ∈ N := sep_mem_of_definable
      (((pureDelta0_reads 1 2 3 4 5 0).toDefinable1 (M := N) [aleph1In N, r, Q.le, T, i]
        (by simp [hW, hr, Q.le_mem, hT, trans hI hi])).of_iff fun _ _ ↦ Iff.rfl) hW
    obtain ⟨A, hA, hAD, hAm⟩ := exists_max_antichain_in_subset Q hD
      (hQ.symm ▸ ZFSet.sep_subset)
    obtain ⟨hAN, hAa⟩ := (mem_antichainsIn Q).mp hA
    have hAc := hccc A hAN hAa
    have hAW : A ⊆ aleph1In N := hQ ▸ hAa.1
    obtain ⟨γ, hγ, hAγ⟩ : ∃ γ ∈ aleph1In N, A ⊆ γ := by
      obtain ⟨γ, hγ, h⟩ := exists_countable_bound (I := A) hAN hAc
        (R := fun a γ ↦ a = γ) (((PureDelta0.eq 0 1).toDefinable2 (M := N) []
          (by simp)).of_iff fun _ _ ↦ Iff.rfl) fun a ha ↦ ⟨a, hAW ha, rfl⟩
      exact ⟨γ, hγ, fun a ha ↦ by obtain ⟨_, h, rfl⟩ := h a ha; exact h⟩
    refine ⟨γ, hγ, fun ζ hζ ↦ ?_⟩
    obtain ⟨θ, hθ, hθζ, hθr⟩ : ∃ θ ∈ aleph1In N, ZFSet.pair θ ζ ∈ Q.le ∧
        Reads (aleph1In N) r Q.le T i θ := by
      by_cases h : ∃ ρ ∈ aleph1In N, ZFSet.pair ρ ζ ∈ Q.le ∧ Puts (aleph1In N) r T i ρ
      · obtain ⟨ρ, hρ, h1, h2⟩ := h
        exact ⟨ρ, hρ, h1, .inl h2⟩
      · exact ⟨ζ, hζ, Q.le_refl ζ (hQ ▸ hζ), .inr fun ρ hρ h1 h2 ↦ h ⟨ρ, hρ, h1, h2⟩⟩
    obtain ⟨k, hk, ρ, hρ, hρθ, hρk⟩ := hAm θ (ZFSet.mem_sep.mpr ⟨hθ, hθr⟩)
    exact ⟨k, hAγ hk, (ZFSet.mem_sep.mp (hAD hk)).2, ρ, hQ ▸ hρ, hρk, Q.le_trans hρθ hθζ⟩
  refine ⟨α, hα, fun i hi ζ hζ ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := h i hi
  obtain ⟨k, hk, h⟩ := h ζ hζ
  exact ⟨k, (hWo.mem hα).isTransitive _ hγ hk, h⟩

/-- A ccc poset with countably many traces keeps catching families of subsets of a countable set. -/
theorem CountableTraces.keepsCatching (Q : ForcingPoset N) (hQ : Q.P = aleph1In N)
    (hccc : HasCCC N Q) {I r E : ZFSet.{u}} (hI : I ∈ N) (hIc : IsCountableIn N I) (hr : r ∈ N)
    (hE : ∀ e ∈ E, e ⊆ I) (htrace : CountableTraces (aleph1In N) Q.le)
    (h : Catches (aleph1In N) r E N) : KeepsCatching N (aleph1In N) Q.le r E := by
  intro T hT hTd η hη
  have hW := aleph1In_mem (M := N)
  have hηN := trans hW hη
  have hR := Q.le_mem
  obtain ⟨α, hα, hread⟩ := exists_readers Q hQ hccc hI hIc hr hT
  obtain ⟨δ, hδ, hδt⟩ := htrace α hα
  let A := ZFSet.sep (fun ξ ↦ ∃ z ∈ aleph1In N, ZFSet.pair z η ∈ Q.le ∧ ZFSet.pair z ξ ∈ T)
    (aleph1In N)
  have hA : A ∈ N := sep_mem_of_definable
    (((PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 5))).toDefinable1
      (M := N) [aleph1In N, η, Q.le, T] (by simp [hW, hηN, hR, hT])).of_iff fun _ _ ↦ Iff.rfl) hW
  by_cases hu : ∀ β ∈ aleph1In N, ∃ ξ ∈ A, β ∈ ξ
  swap
  · push Not at hu
    obtain ⟨γ, hγ, hb⟩ := hu
    exact ⟨η, hη, Q.le_refl η (hQ ▸ hη), .inr ⟨γ, hγ, fun ζ hζ hζη ξ hξ hζξ ↦
      hb ξ (ZFSet.mem_sep.mpr ⟨hξ, ζ, hζ, hζη, hζξ⟩)⟩⟩
  -- One trace is enough.
  have hRn : Definable2 N (fun n ξ ↦ ∃ z ∈ aleph1In N, (∀ κ ∈ α, Meets (aleph1In N) Q.le κ z ↔
      Meets (aleph1In N) Q.le κ n) ∧ ZFSet.pair z η ∈ Q.le ∧ ZFSet.pair z ξ ∈ T) :=
    ((PureDelta0.bex 2 ((PureDelta0.ball 4 ((pureDelta0_meets 4 7 0 1).iff
      (pureDelta0_meets 4 7 0 2))).and ((PureDelta0.pair_mem 0 5 6).and
        (PureDelta0.pair_mem 0 2 7)))).toDefinable2 (M := N) [aleph1In N, α, η, Q.le, T]
          (by simp [hW, trans hW hα, hηN, hR, hT])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨n, hn, hnu⟩ := exists_unbounded_piece (N := N) (trans hW hδ)
    (isCountableIn_of_mem_aleph1In hδ) hA hRn hu
    ZFSet.sep_subset fun ξ hξ ↦ by
      obtain ⟨-, z, hz, h1, h2⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨n, hn, h⟩ := hδt z hz
      exact ⟨n, hn, z, hz, h, h1, h2⟩
  have hnN : n ∈ N := trans (trans hW hδ) hn
  obtain ⟨-, -, ⟨p, hp, hpn, hpη, -⟩, -⟩ := hnu η hη
  obtain ⟨e, he, hcov⟩ := h _ (sep_mem_of_definable (.of_iff (hRn.spec hnN) fun _ _ ↦ Iff.rfl) hA)
    (fun _ h ↦ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h).1).1) fun β hβ ↦ by
      obtain ⟨ξ, hξ, h1, h2⟩ := hnu β hβ
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h1⟩, h2⟩
  refine ⟨p, hp, hpη, .inl ⟨e, he, fun i hi q hq hqp ↦ ?_⟩⟩
  obtain ⟨k, hk, hkr, ρ, hρ, hρk, hρq⟩ := hread i (hE e he hi) q hq
  rcases hkr with ⟨ξ, hξ, h1, h2⟩ | hno
  · exact ⟨ρ, hρ, hρq, ξ, hξ, hTd _ _ _ hρk h1, h2⟩
  · obtain ⟨ξ, hξ, hri⟩ := hcov i hi
    obtain ⟨hξA, z, hz, hzn, -, hzT⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨σ, hσ, hσk, hσz⟩ := (hzn k hk).mpr ((hpn k hk).mp ⟨ρ, hρ, hρk, Q.le_trans hρq hqp⟩)
    exact (hno σ hσ hσk ⟨ξ, (ZFSet.mem_sep.mp hξA).1, hTd _ _ _ hσz hzT, hri⟩).elim

end Table

end TopologyByExample.Forcing
