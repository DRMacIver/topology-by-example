/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SchreierCodes

/-!
# Trapping selections on a set with prescribed gaps

Pass to all tails of each test and intersect its blocks with the
given set. The gaps then ensure that the common eventual bound on
the functions suffices even though each has its own cutoff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Schreier

open Set Cardinal Filter CardinalCharacteristics


variable {J : Set (Set ℕ)}

/-- All sufficiently rapid selections from S end up in one member
of the given family. -/
def TrapsOn (J : Set (Set ℕ)) (S : Set ℕ) : Prop :=
  ∃ d : ℕ → ℕ, ∀ g : ℕ → ℕ, (∀ i, d i < g i) → (∀ i, g i ∈ S) →
    ∃ B ∈ J, ∃ N, ∀ n ≥ N, g n ∈ B

/-- If the original family captures all tests, reflect directly to a
small family. -/
theorem Principles.traps_univ (h : Principles) (hc : Captures J) : TrapsOn J univ := by
  obtain ⟨I, hi, f, hh⟩ := h.1.reflect (fun i : J ↦ fun a ↦ a.val ⊆ i.val)
    (fun _ _ _ _ he ha hb ↦ he.symm ▸ union_subset ha hb) (fun W hw ↦ by
      obtain ⟨B, hb, he⟩ := hc W hw
      exact ⟨⟨B, hb⟩, he⟩)
  obtain ⟨d, hd⟩ := h.2.1 (range (fun i ↦ (f i).val)) (mk_range_le.trans hi) (by
    intro W hw
    obtain ⟨i, hh⟩ := hh W hw
    exact ⟨_, mem_range_self i, hh⟩)
  refine ⟨d, fun g hg _ ↦ ?_⟩
  obtain ⟨_, ⟨i, rfl⟩, hh⟩ := hd g hg
  exact ⟨_, (f i).property, hh⟩

/-- Intersecting a block with a set again gives a block. -/
def Block.cut (S : Set ℕ) (a : Block) : Block :=
  ⟨a.val ∩ S, fun i hi ↦
    (mk_le_mk_of_subset inter_subset_left).trans (a.property i hi.1)⟩

private theorem capture_fast {I : Type} (B : I → Set ℕ) (g : I → ℕ → ℕ)
    (hh : ∀ W : ℕ → Set Block, (∀ n, Late (W n)) →
      ∃ i, ∀ n, ∃ a ∈ W n, Fast (g i) a.val → a.val ⊆ B i)
    {r : ℕ → ℕ} (hg : ∀ i, g i ≤ᶠ[atTop] r) {S : Set ℕ} (hs : Fast r S) :
    Captures (range fun i ↦ B i ∪ Sᶜ) := by
  intro W hw
  let U (k : ℕ) := Block.cut S '' {a ∈ W (Nat.unpair k).1 | Above a (Nat.unpair k).2}
  have hu (k) : Late (U k) := by
    intro m
    obtain ⟨a, ha, he⟩ := hw (Nat.unpair k).1 (max m (Nat.unpair k).2)
    exact ⟨_, ⟨a, ⟨ha, fun j hj ↦ lt_of_le_of_lt (le_max_right ..) (he j hj)⟩, rfl⟩,
      fun j hj ↦ lt_of_le_of_lt (le_max_left ..) (he j hj.1)⟩
  obtain ⟨i, hi⟩ := hh U hu
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hg i)
  refine ⟨_, mem_range_self i, fun n ↦ ?_⟩
  have he := hi (Nat.pair n N)
  simp only [U, Nat.unpair_pair] at he
  obtain ⟨_, ⟨a, ⟨ha, ht⟩, rfl⟩, hb⟩ := he
  have hf : Fast (g i) (Block.cut S a).val :=
    fun j hj k hk hjk ↦ (hn j (ht j hj.1).le).trans_lt (hs j hj.2 k hk.2 hjk)
  exact ⟨a, ha, fun j hj ↦ or_iff_not_imp_right.mpr fun hn ↦
    hb hf ⟨hj, not_not.mp hn⟩⟩

/-- If the family is merely ω-hitting, obtain the bound on selections
from any set with sufficiently large gaps. -/
theorem Principles.traps_fast (h : Principles) (hj : Alpha.OmegaHitting J) :
    ∃ r : ℕ → ℕ, ∀ S, Fast r S → TrapsOn J S := by
  obtain ⟨I, hi, f, hh⟩ := h.1.reflect
    (fun p : J × (ℕ → ℕ) ↦ fun a ↦ Fast p.2 a.val → a.val ⊆ p.1.val)
    (by
      intro i a b e he ha hb hf
      rw [he] at hf ⊢
      exact union_subset (ha (hf.mono subset_union_left)) (hb (hf.mono subset_union_right)))
    (catches_fast hj)
  let g (i) := (f i).2
  let B (i) := (f i).1.val
  have hlt : #I < boundingNumber :=
    hi.trans_lt (lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm h.2.2))
  obtain ⟨r, hr⟩ := isEventuallyBounded_of_cardinal_lt (F := range g)
    (mk_range_le.trans_lt hlt)
  refine ⟨r, fun S hs ↦ ?_⟩
  obtain ⟨d, hd⟩ := h.2.1 _ (mk_range_le.trans hi)
    (capture_fast B g hh (fun i ↦ hr _ (mem_range_self i)) hs)
  refine ⟨d, fun y hy hys ↦ ?_⟩
  obtain ⟨_, ⟨i, rfl⟩, N, hn⟩ := hd y hy
  exact ⟨B i, (f i).1.property, N, fun n hle ↦
    (hn n hle).resolve_right (fun he ↦ he (hys n))⟩

end TopologyByExample.Schreier
