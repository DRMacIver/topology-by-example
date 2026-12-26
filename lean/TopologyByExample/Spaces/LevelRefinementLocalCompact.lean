/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementTesting

/-!
# Local compactness when the remainder is compact

Local compactness is controlled by the levels containing infinitely
many principal points. The first-coordinate colouring gives a space
with compact tests and no compact neighbourhood at some point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement.Beta

open NovakAccumulation

variable {h : Ultrafilter ℕ → ℕ}

/-- Levels containing infinitely many principal ultrafilters. -/
def large (h : Ultrafilter ℕ → ℕ) : Set ℕ := {n | {p ∈ principals | h p = n}.Infinite}

/-- With bounded free heights, weak local compactness is equivalent to finiteness
of the set of levels with infinitely many principal points. -/
theorem local_iff (hf : (h '' principalsᶜ).Finite) :
    WeaklyLocallyCompactSpace (Space h) ↔ (large h).Finite := by
  constructor
  · intro hw
    obtain ⟨K, hk, hi⟩ := exists_compact_superset (compact_free hf)
    apply (compact_iff.mp hk).2.subset
    intro n hn
    by_contra he
    have hc := (compact_stage hf n).inter_right isOpen_interior.isClosed_compl
      (s := stage h n) (t := (interior K)ᶜ)
    have hm := finite_of_principals hc (fun p hp ↦ by_contra fun hx ↦ hp.2 (hi hx))
    refine hn ((hm.image Space.val).subset ?_)
    rintro p ⟨_, rfl⟩
    refine ⟨⟨p⟩, ⟨.inr (le_refl (h p)), fun hp ↦ ?_⟩, rfl⟩
    exact he ⟨p, ⟨⟨p⟩, interior_subset hp, rfl⟩, rfl⟩
  intro hfin
  obtain ⟨n, hn⟩ := hfin.bddAbove
  let S := {p ∈ principals | n < h p}
  have hs : Small h S := by
    refine small_of_principals (fun _ hp ↦ hp.1) fun m ↦ ?_
    by_cases hm : m ≤ n
    · exact finite_empty.subset fun p hp ↦
        (hp.1.2.not_ge ((le_of_eq hp.2).trans hm)).elim
    have hf : {p ∈ principals | h p = m}.Finite := by
      exact not_not.mp fun he ↦ hm (hn he)
    exact hf.subset fun _ hp ↦ ⟨hp.1.1, hp.2⟩
  have ho : IsOpen (stage h n) := by
    have he : stage h n = ((Space.val : Space h → _) ⁻¹' S)ᶜ := by
      ext p
      simp only [stage, free, S, mem_union, mem_preimage, mem_compl_iff, mem_ofPred_eq]
      exact ⟨fun hx hy ↦ hx.elim (fun e ↦ e hy.1) fun e ↦ hy.2.not_ge e,
        fun hx ↦ or_iff_not_imp_left.mpr fun e ↦ le_of_not_gt fun he ↦ hx ⟨not_not.mp e, he⟩⟩
    rw [he]
    exact hs.isClosed.isOpen_compl
  constructor
  intro p
  by_cases hp : p.val ∈ principals
  · exact ⟨{p}, isCompact_singleton, (isolated hp).mem_nhds rfl⟩
  exact ⟨_, compact_stage hf n, ho.mem_nhds (.inl hp)⟩

/-- Infinitely many large levels prevent local compactness, even with compact remainder. -/
theorem not_weaklyLocallyCompact (hf : (h '' principalsᶜ).Finite) (hl : (large h).Infinite) :
    ¬WeaklyLocallyCompactSpace (Space h) :=
  fun hw ↦ hl ((local_iff hf).mp hw)

/-- Infinitely many large levels force unbounded principal heights. -/
theorem unbounded_of_large (hl : (large h).Infinite) : (h '' principals).Infinite := by
  refine hl.mono fun n hn ↦ ?_
  obtain ⟨p, hp, he⟩ := (show {p ∈ principals | h p = n}.Infinite from hn).nonempty
  exact ⟨p, hp, he⟩

/-- Use the first component of the natural-number pairing as the level. -/
noncomputable def columnHeight (p : Ultrafilter ℕ) := (Nat.unpair (principalHeight p)).1

/-- Every free ultrafilter lies at level zero. -/
theorem columnHeight_bounded : (columnHeight '' principalsᶜ).Finite := by
  rw [show columnHeight = (fun n ↦ (Nat.unpair n).1) ∘ principalHeight from rfl, image_comp]
  exact principalHeight_bounded.image _

/-- There are infinitely many principal ultrafilters on each level. -/
theorem columnHeight_large : (large columnHeight).Infinite := by
  classical
  refine infinite_univ.mono fun n _ ↦ ?_
  let p (j : ℕ) : Ultrafilter ℕ := pure (Nat.pair n j)
  have hi : Injective p :=
    fun _ _ e ↦ (Nat.pair_eq_pair.mp (Ultrafilter.pure_injective e)).2
  apply (infinite_range_of_injective hi).mono
  rintro _ ⟨j, rfl⟩
  have hp : p j ∈ principals := mem_range_self _
  refine ⟨hp, ?_⟩
  rw [columnHeight, principalHeight, ite_eq_left hp]
  dsimp only [p]
  rw [leftInverse_invFun Ultrafilter.pure_injective, Nat.unpair_pair]

end TopologyByExample.LevelRefinement.Beta
