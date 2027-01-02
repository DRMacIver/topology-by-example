/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Expanded.Restricted
public import TopologyByExample.Theorems.ScottGames.ScottGame.Supports

/-!
# Distinguished labels using all earlier rows

The labels in a single slim product need only be bounded in rank.
A single set escaping the countable union of column restrictions
produces this stronger conclusion by distributing earlier rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.QuasiTwins

open Cardinal hiding univ
open ScottGame.CoverFamilies

/-- At this column the whole row is caught by the indicated product. -/
def Column (T : Box) (j : ℕ) (z : Label) : Prop :=
  ∀ i : ℕ, (Nat.unpair i).1 = j → z i ∈ T i

/-- An indexed set of rows which no single slim box catches,
even with a separate choice of column per row. -/
def Escapes (z : OmegaOne → Label) : Prop :=
  ∀ T : Box, Slim T → ∃ b, ∀ j, ¬Column T j (z b)

theorem escapes_of_set {X : Type} (f : X → Label) {S : Set X} (hs : #S ≤ ℵ₁)
    (he : ∀ T : Box, Slim T → ∃ x ∈ S, ∀ j, ¬Column T j (f x)) :
    ∃ z, Escapes z := by
  obtain ⟨e⟩ := (hs.trans_eq (show ℵ₁ = #OmegaOne by simp [OmegaOne]))
  let z : OmegaOne → Label :=
    Function.extend e (fun x : S ↦ f x.val) (fun _ _ ↦ 0)
  refine ⟨z, fun T ht ↦ ?_⟩
  obtain ⟨x, hx, hv⟩ := he T ht
  refine ⟨e ⟨x, hx⟩, ?_⟩
  simpa [z, e.injective.extend_apply] using hv

/-- Each label copies on column j the earlier row listed at position j. -/
def spread (z : OmegaOne → Label) (a : OmegaOne) : Label :=
  fun i ↦ z (letter a (Nat.unpair i).1) i

theorem countable_fit {z : OmegaOne → Label} (hz : Escapes z) {T : Box}
    (ht : Slim T) : {a | ∀ i, spread z a i ∈ T i}.Countable := by
  obtain ⟨b, hb⟩ := hz T ht
  refine (OmegaOne.countable_Iio b).mono fun a ha ↦ (show a < b from lt_of_not_ge fun hba ↦ ?_)
  obtain ⟨j, rfl⟩ := occurs hba
  refine hb j fun i hi ↦ ?_
  simpa [spread, hi] using ha i

theorem of_escape {z : OmegaOne → Label} (hz : Escapes z) :
    ¬(range (spread z)).Countable ∧ SlimThin (range (spread z)) := by
  constructor
  · intro hc
    have hf (x : Label) : {a | spread z a = x}.Countable := by
      have h : Slim (fun i ↦ {x i}) := fun i ↦ by
        rw [Finset.card_singleton]
        exact Nat.one_le_pow _ _ (by omega)
      apply (countable_fit hz h).mono
      intro a ha
      change ∀ i, spread z a i ∈ ({x i} : Finset (Alphabet i))
      rw [show spread z a = x from ha]
      exact fun _ ↦ Finset.mem_singleton_self _
    have hu : (univ : Set OmegaOne).Countable :=
      (hc.biUnion (fun x _ ↦ hf x)).mono fun a _ ↦ mem_iUnion₂.mpr
        ⟨_, mem_range_self a, rfl⟩
    have hb := mk_le_aleph0_iff.mpr (countable_univ_iff.mp hu)
    rw [show #OmegaOne = ℵ₁ by simp [OmegaOne]] at hb
    exact aleph0_lt_aleph_one.not_ge hb
  intro T ht
  apply ((countable_fit hz ht).image (spread z)).mono
  rintro _ ⟨⟨a, rfl⟩, h⟩
  exact ⟨a, h, rfl⟩

end TopologyByExample.QuasiTwins
