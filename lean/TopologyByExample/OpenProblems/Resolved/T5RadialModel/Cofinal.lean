/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Number
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Witness

/-!
# Ordinary subsequences on cofinal domains

Enumerate a countable limit ordinal and recursively pass each bound
while staying in the specified cofinal set. Strict increase lets us
translate eventual assertions back to ordinal tails.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable

open TransitiveModel

open Set Filter

variable {δ A : ZFSet.{0}}

/-- A strictly increasing cofinal sequence in a subset of an ordinal. -/
structure Trace (δ A : ZFSet.{0}) (u : ℕ → ZFSet.{0}) : Prop where
  /-- Terms belong to the specified set. -/
  mem : ∀ n, u n ∈ A
  /-- Their ranks strictly increase. -/
  mono : StrictMono fun n ↦ (u n).rank
  /-- The terms eventually pass every bound. -/
  high : ∀ ε ∈ δ, ∀ᶠ n in atTop, ε ∈ u n

/-- Every cofinal subset of a countable nonzero limit has such a sequence. -/
theorem trace (hd : δ ∈ first) (hl : IsLimitOrdinal δ) (ha : Cofinal δ A) :
    ∃ u, Trace δ A u := by
  classical
  have hc := countable_iff.mp (isCountableIn_of_mem_aleph1In hd)
  obtain ⟨e, he⟩ := hc.exists_eq_range (nonempty_limit hl)
  have hem (n) : e n ∈ δ := (Set.ext_iff.mp he _).mpr (mem_range_self n)
  have next (n : ℕ) (x : ↥δ) : ∃ y : ↥δ, y.val ∈ A ∧ x.val ∈ y.val ∧ e n ∈ y.val := by
    rcases (hl.1.mem x.property).subset_total (hl.1.mem (hem n)) with h | h
    · obtain ⟨y, hy, h'⟩ := ha.2 _ (hem n)
      have ho := hl.1.mem (ha.1 hy)
      rcases ((hl.1.mem x.property).subset_iff_eq_or_mem (hl.1.mem (hem n))).mp h with he' | hm
      · exact ⟨⟨_, ha.1 hy⟩, hy, he'.symm ▸ h', h'⟩
      exact ⟨⟨_, ha.1 hy⟩, hy, ho.isTransitive _ h' hm, h'⟩
    obtain ⟨y, hy, h'⟩ := ha.2 _ x.property
    have ho := hl.1.mem (ha.1 hy)
    rcases ((hl.1.mem (hem n)).subset_iff_eq_or_mem (hl.1.mem x.property)).mp h with he' | hm
    · exact ⟨⟨_, ha.1 hy⟩, hy, h', he'.symm ▸ h'⟩
    exact ⟨⟨_, ha.1 hy⟩, hy, h', ho.isTransitive _ h' hm⟩
  choose f hf using next
  let v : ℕ → ↥δ := Nat.rec ⟨e 0, hem 0⟩ f
  let u (n : ℕ) := (v (n+1)).val
  have hu (n) : u n ∈ A ∧ (v n).val ∈ u n ∧ e n ∈ u n := hf n (v n)
  have hs (n) : u n ∈ u (n+1) := (hu (n+1)).2.1
  refine ⟨u, fun n ↦ (hu n).1, strictMono_nat_of_lt_succ
    (fun n ↦ ZFSet.rank_lt_of_mem (hs n)), fun ε hε ↦ ?_⟩
  obtain ⟨n, rfl⟩ := (Set.ext_iff.mp he ε).mp hε
  refine eventually_atTop.mpr ⟨n, fun m hm ↦ ?_⟩
  induction m, hm using Nat.le_induction with
  | base => exact (hu n).2.2
  | succ m _ ih => exact (hl.1.mem (ha.1 (hu _).1)).isTransitive _ (hs m) ih

variable {u : ℕ → ZFSet.{0}}

/-- Every subsequence remains cofinal. -/
theorem Trace.comp (h : Trace δ A u) {φ : ℕ → ℕ} (hf : StrictMono φ) :
    Trace δ A (u ∘ φ) :=
  ⟨fun n ↦ h.mem (φ n), h.mono.comp hf, fun _ he ↦ hf.tendsto_atTop.eventually (h.high _ he)⟩

/-- The list does not repeat an index. -/
theorem Trace.inj (h : Trace δ A u) : Function.Injective u :=
  fun _ _ he ↦ h.mono.injective (congrArg ZFSet.rank he)

/-- The range is cofinal. -/
theorem Trace.cofinal (h : Trace δ A u) (hs : A ⊆ δ) :
    Cofinal δ (ZFSet.range u) ∧ ZFSet.range u ⊆ A := by
  have hsub : ZFSet.range u ⊆ A := by
    intro x hx
    obtain ⟨n, rfl⟩ := ZFSet.mem_range.mp hx
    exact h.mem n
  refine ⟨⟨fun _ h ↦ hs (hsub h), fun ε he ↦ ?_⟩, hsub⟩
  obtain ⟨n, hn⟩ := (h.high ε he).exists
  exact ⟨_, ZFSet.mem_range.mpr ⟨n, rfl⟩, hn⟩

end TopologyByExample.Forcing.IncidenceTable
