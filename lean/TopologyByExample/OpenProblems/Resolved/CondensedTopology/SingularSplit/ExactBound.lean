/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ExactLine
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitRead

/-!
# The exact lower bound in the ambient universe

Every smaller family of open subsets of Cantor space misses an
injective sequence. For infinite families this follows by transferring
a hypothetical splitting family back to the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Exact

open Forcing Forcing.TransitiveModel

open Forcing.CantorTree Forcing.UniverseCode
open Filter Set Function Topology
open Cardinal hiding univ

theorem unsplit {ι : Type} (W : ι → Set (ℕ → Bool)) (hw : ∀ i, IsOpen (W i))
    (hι : #ι < openSplittingNumber) :
    ∃ f : ℕ → ℕ → Bool, Injective f ∧ ∀ i, (∀ᶠ n in atTop, f n ∉ W i) ∨
      ∀ᶠ n in atTop, f n ∈ W i := by
  classical
  cases finite_or_infinite ι with
  | inl hi =>
    let x : ℕ → Bool := fun _ ↦ true
    let g (n : ℕ) (i : ι) := decide (flipAt x n ∈ W i)
    obtain ⟨y, φ, hφ, hy⟩ := CompactSpace.tendsto_subseq g
    refine ⟨flipAt x ∘ φ, (flipAt_injective x).comp hφ.injective, fun i ↦ ?_⟩
    have he : ∀ᶠ n in atTop, g (φ n) i = y i :=
      (tendsto_pi_nhds.1 hy i).eventually
        (isOpen_discrete _ |>.mem_nhds (show y i ∈ ({y i} : Set Bool) from rfl))
    cases h : y i
    · exact .inl (he.mono fun n hn ↦ by simpa [g] using hn.trans h)
    exact .inr (he.mono fun n hn ↦ by simpa [g] using hn.trans h)
  | inr hi =>
    by_contra hn
    have hs : OpenSplit.CantorSplit ι := by
      refine ⟨fun i _ ↦ W i, fun i _ ↦ hw i, fun f _ hf _ ↦ ?_⟩
      by_contra h
      apply hn
      refine ⟨f, hf, fun i ↦ ?_⟩
      by_cases he : ∀ᶠ n in atTop, f n ∉ W i
      · exact .inl he
      exact .inr (by_contra fun ho ↦ h ⟨i, 0, he, fun u ↦ ho (u.mono fun _ hu ↦ not_not.1 hu)⟩)
    obtain ⟨B, hb, hc⟩ := lineFamily hs (aleph0_le_mk ι)
    exact hι.not_ge ((show openSplittingNumber ≤ #B from csInf_le' ⟨B, hb, rfl⟩).trans hc)

theorem lower_code {κ : ZFSet.{0}} (hk : ZFSet.card κ = openSplittingNumber) :
    Lower univ κ := by
  intro A _ hs hn
  obtain ⟨ι, ⟨c⟩⟩ := UniverseCode.exists_type A
  let W (i : ι) := {x | ¬ Avoids (c.enc i) (cantor.enc x)}
  have ho (i : ι) : IsOpen (W i) := by
    refine isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
    change ¬ Avoids (c.enc i) (cantor.enc x) at hx
    unfold Avoids at hx
    push Not at hx
    obtain ⟨s, hs', h⟩ := hx
    exact ⟨basic s, fun _ h' ha ↦ ha s hs' h',
      isOpen_basic (mem_powersetIn_univ.1 (hs (c.mem i)) hs'), h⟩
  have hι : #ι < openSplittingNumber := by
    rw [← c.card_eq, ← hk]
    exact lt_of_not_ge fun h ↦ hn (hasInjectionIn_univ_iff.2 h)
  obtain ⟨f, hf, hu⟩ := unsplit W ho hι
  refine ⟨nat.graph cantor f, mem_univ _, Forcing.OpenSplit.code_inj hf, fun K hK ↦ ?_⟩
  obtain ⟨i, rfl⟩ := (c.mem_iff K).1 hK
  rcases hu i with h | h
  · obtain ⟨m, hm⟩ := eventually_atTop.1 h
    refine .inl ⟨_, nat.mem m, fun n hn hmn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := (nat.mem_iff n).1 hn
    rw [nat.apply_graph]
    exact not_not.1 (hm n (zfNat_mem_iff.1 hmn).le)
  obtain ⟨m, hm⟩ := eventually_atTop.1 h
  refine .inr ⟨_, nat.mem m, fun n hn hmn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := (nat.mem_iff n).1 hn
  rw [nat.apply_graph]
  exact hm n (zfNat_mem_iff.1 hmn).le

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Exact
