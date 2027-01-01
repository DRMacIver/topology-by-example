/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Compression
public import TopologyByExample.Theorems.AlphaRigidity.Boundary

/-!
# Two copies of the levels with common tips

At each prefix the first copy records the function value and the second
records all integers up to that value. Combining the two traces at each
label preserves almost disjointness and the continuous injection of the
punctured compactification into a metrizable space. On each copy the
convergence test is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Alpha.TransversalLevels

open PsiPartitions Orthogonal PrefixIntervals

variable {I : Type} {T : Set Bits}

/-- Use positive tags to leave zero free for the point of convergence. -/
def tag (b : Fin 2) (p : ℕ) : ℕ := Nat.pair (b.val + 1) p

/-- Each copy preserves distinct points. -/
theorem injective_tag (b : Fin 2) : Injective (tag b) :=
  fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2

/-- Points in the tagged copies are positive. -/
theorem tag_pos (b : Fin 2) (p : ℕ) : 0 < tag b p :=
  lt_of_lt_of_le (Nat.succ_pos b.val) (Nat.left_le_pair _ _)

/-- Membership in the tagged union can be tested in the indicated copy. -/
theorem tag_mem {b : Fin 2} {p : ℕ} {t : Fin 2 → Set ℕ} :
    tag b p ∈ ⋃ c, tag c '' t c ↔ p ∈ t b := by
  refine ⟨fun h ↦ ?_, fun h ↦ mem_iUnion.mpr ⟨b, mem_image_of_mem _ h⟩⟩
  obtain ⟨c, q, hq, he⟩ := mem_iUnion.mp h
  obtain ⟨hcb, rfl⟩ := Nat.pair_eq_pair.mp he
  exact (show c = b from Fin.ext (Nat.succ.inj hcb)) ▸ hq

/-- Each label has one tip, with one trace in each of two disjoint copies. -/
def tagged (A : Fin 2 → Data I) : Data I where
  trace i := ⋃ b, tag b '' (A b).trace i
  infinite i := (((A 0).infinite i).image (injective_tag 0).injOn).mono (subset_iUnion _ 0)
  finite i j hij := by
    refine (finite_iUnion fun b ↦ ((A b).finite hij).image (tag b)).subset fun p hp ↦ ?_
    obtain ⟨b, n, hn, rfl⟩ := mem_iUnion.mp hp.1
    exact mem_iUnion.mpr ⟨b, n, ⟨hn, tag_mem.mp hp.2⟩, rfl⟩

/-- On one copy, testing against the combined family just tests against
the original family on that copy. -/
theorem avoids_tag (A : Fin 2 → Data I) (b : Fin 2) (B : Set ℕ) :
    Avoids (range (tagged A).trace) (tag b '' B) ↔ Avoids (range (A b).trace) B := by
  constructor
  · intro h
    rintro _ ⟨i, rfl⟩
    refine ((h _ (mem_range_self i)).preimage (injective_tag b).injOn).subset fun p hp ↦ ?_
    exact ⟨mem_image_of_mem _ hp.1, tag_mem.mpr hp.2⟩
  intro h
  rintro _ ⟨i, rfl⟩
  refine ((h _ (mem_range_self i)).image (tag b)).subset ?_
  rintro _ ⟨⟨p, hp, rfl⟩, hm⟩
  exact ⟨p, ⟨hp, tag_mem.mp hm⟩, rfl⟩

/-- The first interval is a singleton and the second starts at zero. -/
def lower (b : Fin 2) (k : ℕ) : ℕ := if b = 0 then k else 0

/-- Both intervals include the prescribed value. -/
theorem lower_le (b : Fin 2) (k : ℕ) : lower b k ≤ k := by
  unfold lower
  split
  · exact le_rfl
  exact Nat.zero_le _

variable (e : I ↪ T) (f : I → ℕ → ℕ)

/-- The same label and value function on the two copies. -/
def paths : Data I := tagged fun b ↦ family e f (lower_le b)

/-- The Cantor label assigned to each tip is approached along both traces. -/
theorem continuous_injection :
    ∃ g : (paths e f).Space → Bits × Bits, Continuous g ∧ Injective g := by
  apply (paths e f).continuous_injection_of_labels (u := fun p ↦ groundLabel p.unpair.2)
    (Subtype.val_injective.comp e.injective)
  intro i U ho hu
  refine (finite_iUnion fun b ↦
    (limit_groundLabel e f (lower_le b) i U ho hu).image (tag b)).subset fun p hp ↦ ?_
  obtain ⟨b, n, hn, rfl⟩ := mem_iUnion.mp hp.1
  refine mem_iUnion.mpr ⟨b, n, ⟨hn, fun h ↦ hp.2 ?_⟩, rfl⟩
  rw [mem_preimage, tag, Nat.unpair_pair]
  exact h

end TopologyByExample.Alpha.TransversalLevels
