/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphCuts

/-!
# Trimming the local bases of a vertex family

If all countable parts of a family admit disjoint open expansions,
the first neighbourhoods may be chosen with closure missing every
other member of the family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X]

/-- A decreasing neighbourhood basis at every vertex with a first term
that does not accumulate at any other vertex. -/
structure LocalBases (D : Set X) where
  /-- Neighbourhoods in the original space. -/
  U : D → ℕ → Set X
  /-- Each point belongs to every term of its sequence. -/
  mem (x : D) (n : ℕ) : x.val ∈ U x n
  /-- The neighbourhoods are open. -/
  isOpen (x : D) (n : ℕ) : IsOpen (U x n)
  /-- The sequences decrease. -/
  anti (x : D) : Antitone (U x)
  /-- The sequences are local bases. -/
  basis (x : D) (W : Set X) : IsOpen W → x.val ∈ W → ∃ n, U x n ⊆ W
  /-- The sequence at a second vertex eventually avoids the first term. -/
  apart (x y : D) : x ≠ y → ∃ n, Disjoint (U x 0) (U y n)

namespace LocalBases

variable {D : Set X}

private theorem trim (hs : ∀ S : Set D, S.Countable → Expands (Subtype.val '' S))
    (U : D → ℕ → Set X)
    (hb : ∀ x : D, (𝓝 x.val).HasAntitoneBasis (U x)) (x : D) :
    ∃ k, ∀ y : D, x ≠ y → ∃ n, Disjoint (U x k) (U y n) := by
  by_contra! hn
  choose y hy hd using hn
  let S := insert x (range y)
  obtain ⟨W, hw, hW⟩ := hs S ((countable_range y).insert x)
  let i : Subtype.val '' S := ⟨x.val, x, mem_insert _ _, rfl⟩
  obtain ⟨k, _, hk⟩ := (hb x).toHasBasis.mem_iff.mp ((hw i).1.mem_nhds (hw i).2)
  let j : Subtype.val '' S :=
    ⟨(y k).val, y k, mem_insert_of_mem _ (mem_range_self k), rfl⟩
  obtain ⟨n, _, hm⟩ := (hb (y k)).toHasBasis.mem_iff.mp ((hw j).1.mem_nhds (hw j).2)
  have he : i ≠ j := fun h ↦ hy k (Subtype.ext (congrArg (fun p : Subtype.val '' S ↦ p.val) h))
  exact hd k n ((hW he).mono hk hm)

/-- Countable separation suffices to trim the local bases simultaneously. -/
theorem exists_of_countable [FirstCountableTopology X]
    (hs : ∀ S : Set D, S.Countable → Expands (Subtype.val '' S)) :
    Nonempty (LocalBases D) := by
  choose U hu hb using fun x : D ↦ (nhds_basis_opens x.val).exists_antitone_subbasis
  choose k hk using trim hs U hb
  refine ⟨⟨fun x n ↦ U x (max n (k x)), fun x n ↦ (hu x _).1,
    fun x n ↦ (hu x _).2, fun x _ _ h ↦ (hb x).antitone (max_le_max h le_rfl),
    ?_, ?_⟩⟩
  · intro x W hw hx
    obtain ⟨n, _, hn⟩ := (hb x).toHasBasis.mem_iff.mp (hw.mem_nhds hx)
    exact ⟨n, ((hb x).antitone (le_max_left _ _)).trans hn⟩
  intro x y h
  obtain ⟨n, hn⟩ := hk x y h
  exact ⟨n, hn.mono ((hb x).antitone (le_max_right _ _)) ((hb y).antitone (le_max_left _ _))⟩

end LocalBases

end TopologyByExample.MooreGraphs
