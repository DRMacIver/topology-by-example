/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.MakeArray
public import TopologyByExample.Forcing.Capture.Signs.Small.Slots

/-!
# Measurable enumerations without repetitions

Keep the first occurrence of each variable in the admissible pool.
The presence of all the basic variables ensures that the resulting
list is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

open Language

variable {W : ZFSet.{u}}

/-- Keep the first occurrence of each admissible variable. -/
def Keep (W f t i : ZFSet.{u}) := ∃ x ∈ W, First f t i x

/-- Retained positions are exactly the first occurrences of the specified values. -/
theorem keep_iff (hf : Array S B f) (ht : t ∈ S) (n : ℕ) :
    Language.selected (Keep W f) t n ↔ seq f t n ∈ W ∧ First f t (zfNat n) (seq f t n) := by
  constructor
  · rintro ⟨x, hx, he⟩
    obtain rfl := (hf.at_iff ht (zfNat_mem_omega n)).mp he.1
    exact ⟨hx, he⟩
  exact fun h ↦ ⟨_, h.1, h.2⟩

/-- Each retained value occurs at a retained position. -/
theorem retained (hf : Array S B f) (ht : t ∈ S) (hx : x ∈ Set.range (seq f t)) (hw : x ∈ W) :
    ∃ n, Language.selected (Keep W f) t n ∧ seq f t n = x := by
  obtain ⟨n, hn⟩ := first_of_seq hf ht hx
  exact ⟨n, ⟨_, hw, hn⟩, (hf.at_iff ht (zfNat_mem_omega _)).mp hn.1⟩

/-- Keeping all natural numbers gives infinitely many retained positions. -/
theorem infinitely_many (hf : Array S B f) (ht : t ∈ S) (hw : ZFSet.omega ⊆ W)
    (hn : ∀ n, zfNat n ∈ Set.range (seq f t)) :
    (Set.ofPred (Language.selected (Keep W f) t)).Infinite := by
  intro h
  refine (Set.infinite_range_of_injective zfNat_injective)
    ((h.image (seq f t)).subset ?_)
  rintro _ ⟨n, rfl⟩
  exact retained hf ht (hn n) (hw (zfNat_mem_omega n))

/-- Listing all the retained items without repetitions. -/
theorem enumerate (F : Frame V S X B) (hs : Stored V S B)
    (hf : Array S B f) (hw : W ∈ B) (hω : ZFSet.omega ⊆ W)
    (hn : ∀ t ∈ S, ∀ n, zfNat n ∈ Set.range (seq f t)) :
    ∃ g, Array S B g ∧ ∀ t ∈ S, Function.Injective (seq g t) ∧
      ∀ x, x ∈ Set.range (seq g t) ↔ x ∈ W ∧ x ∈ Set.range (seq f t) := by
  let m := language F
  let := numerical F hs
  have a := F.alg
  have hω' := F.naturals
  have hk : Binary S B (Keep W f) := by
    unfold Keep First
    trace_def a [binary_row a hf.mem]
  let G t n x := ∃ i ∈ ZFSet.omega, (Keep W f t i ∧ m.Count (Keep W f) t i n) ∧
    row f (ZFSet.pair t i) x
  have hG : Ternary S B G := by
    have hc : Ternary S B (m.Count (Keep W f)) := count_test (m := m) hk
    unfold G
    trace_def a [binary_row a hf.mem, hk, hc]
  let p t := Language.selected (Keep W f) t
  have hi (t) (ht : t ∈ S) : (Set.ofPred (p t)).Infinite :=
    infinitely_many hf ht hω (hn t ht)
  have hiff t (ht : t ∈ S) n x : G t (zfNat n) x ↔ seq f t (Nat.nth (p t) n) = x := by
    constructor
    · rintro ⟨i, hi', hh, he⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi'
      rw [(nth_iff m (hi t ht) i n).mp hh]
      exact (hf.at_iff ht hi').mp he
    exact fun he ↦ ⟨_, zfNat_mem_omega _, (nth_iff m (hi t ht) _ n).mpr rfl,
      (hf.at_iff ht (zfNat_mem_omega _)).mpr he⟩
  have hl : Listing S B G := by
    refine ⟨hG, fun t ht i h ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp h
    exact ⟨_, ⟨hf.seq_mem ht _, (hiff t ht n _).mpr rfl⟩,
      fun _ h ↦ ((hiff t ht n _).mp h.2).symm⟩
  obtain ⟨g, hg, hh⟩ := array_of_listing a hω' hl
  refine ⟨_, hg, fun t ht ↦ ?_⟩
  have eq n : seq f t (Nat.nth (p t) n) = seq g t n :=
    (hiff t ht n _).mp (hh t ht _ (zfNat_mem_omega n))
  have he (n) := (keep_iff (W := W) hf ht _).mp (Nat.nth_mem_of_infinite (hi t ht) n)
  constructor
  · intro i j e
    have e' := (eq i).trans (e.trans (eq j).symm)
    have hi' := (he i).2
    rw [e'] at hi'
    exact Nat.nth_injective (hi t ht) (zfNat_injective
      (First.unique (zfNat_mem_omega _) (zfNat_mem_omega _) hi' (he j).2))
  intro x
  constructor
  · rintro ⟨n, rfl⟩
    exact ⟨eq n ▸ (he n).1, _, eq n⟩
  · rintro ⟨hx, hy⟩
    obtain ⟨n, hp, rfl⟩ := retained hf ht hy hx
    have hn : n ∈ Set.range (Nat.nth (p t)) := by
      rw [Nat.range_nth_of_infinite (hi t ht)]
      exact hp
    obtain ⟨i, rfl⟩ := hn
    exact ⟨_, (eq i).symm⟩

end Germ

end TopologyByExample.Forcing.CaptureSmall
