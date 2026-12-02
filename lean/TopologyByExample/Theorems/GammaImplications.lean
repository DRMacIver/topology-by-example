/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallSelection
public import TopologyByExample.Theorems.SelectionSequences

/-!
# Gamma-cover implications and small-cardinal selections

Increasing finite unions of a countable cover without finite subcovers form
a gamma cover. Consequently single selection from gamma covers gives the
corresponding finite-union selection from open covers on Lindelöf spaces.
Below the bounding number one can select a gamma family from gamma covers;
below the dominating number one can select an open cover from gamma covers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X]

/-- The finite initial unions of an enumerated cover form a gamma cover. -/
theorem gammaCovers_initial_unions {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰)
    (hn : NoFiniteSubcover 𝒰) {U : ℕ → Set X} (hU : ∀ n, U n ∈ 𝒰)
    (hc : ∀ x, ∃ n, x ∈ U n) :
    range (fun k ↦ ⋃₀ (↑(initialSelection U k) : Set (Set X))) ∈ gammaCovers X := by
  have hF (k : ℕ) := initialSelection_subset hU k
  have hg := isGammaCover_range_of_eventually
    (fun k ↦ ⋃₀ (↑(initialSelection U k) : Set (Set X)))
    (fun k ↦ hn _ (hF k)) (by
      intro x
      obtain ⟨j, hx⟩ := hc x
      filter_upwards [eventually_ge_atTop j] with k hk
      exact mem_sUnion_initialSelection hk hx)
  refine ⟨⟨hg.toIsCover, ?_⟩, hg⟩
  rintro _ ⟨k, rfl⟩
  exact isOpen_sUnion_selection h𝒰 (hF k)

/-- Single gamma-cover selection yields finite-union selection from open covers. -/
theorem uFinite_open_of_sOne_gamma [LindelofSpace X] {ℬ : Set (Set (Set X))}
    (h : SOne (gammaCovers X) ℬ) : UFinite (openCovers X) ℬ := by
  intro 𝒰 h𝒰 hn
  choose U hU hc using fun n ↦ (h𝒰 n).exists_enumeration
  let V (n k : ℕ) := ⋃₀ (↑(initialSelection (U n) k) : Set (Set X))
  have hV (n : ℕ) : range (V n) ∈ gammaCovers X :=
    gammaCovers_initial_unions (h𝒰 n) (hn n) (hU n) (hc n)
  obtain ⟨W, hW, hout⟩ := h (fun n ↦ range (V n)) hV
  choose k hk using hW
  refine ⟨fun n ↦ initialSelection (U n) (k n),
    fun n ↦ initialSelection_subset (hU n) _, ?_⟩
  have he : (fun n ↦ V n (k n)) = W := funext hk
  change range (fun n ↦ V n (k n)) ∈ ℬ
  rwa [he]

/-- On Lindelöf spaces, single gamma-to-gamma selection implies Hurewicz selection. -/
theorem hurewicz_of_sOne_gamma_gamma [LindelofSpace X]
    (h : SOne (gammaCovers X) (gammaCovers X)) : Hurewicz X :=
  uFinite_open_of_sOne_gamma h

/-- On Lindelöf spaces, single gamma-to-open selection implies Menger selection. -/
theorem menger_of_sOne_gamma_open [LindelofSpace X]
    (h : SOne (gammaCovers X) (openCovers X)) : Menger X :=
  menger_of_uFinite_open_open (uFinite_open_of_sOne_gamma h)

omit [TopologicalSpace X] in
/-- Each gamma cover admits a distinct countable sequence of its members. -/
theorem IsGammaCover.exists_injective_sequence {𝒰 : Set (Set X)} (h𝒰 : IsGammaCover 𝒰) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ Function.Injective U := by
  let e := h𝒰.infinite.natEmbedding 𝒰
  exact ⟨fun n ↦ (e n).val, fun n ↦ (e n).property,
    Subtype.val_injective.comp e.injective⟩

/-- Below b, single selections from gamma covers can still form a gamma cover. -/
theorem sOne_gamma_gamma_of_cardinal_lt_boundingNumber (hX : #X < boundingNumber) :
    SOne (gammaCovers X) (gammaCovers X) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hi using fun n ↦ (h𝒰 n).2.exists_injective_sequence
  have he (x : X) (n : ℕ) : ∃ k, ∀ m ≥ k, x ∈ U n m :=
    eventually_atTop.mp ((h𝒰 n).2.eventually_mem_of_injective (hU n) (hi n) x)
  choose f hf using he
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (mk_range_le.trans_lt hX :
    #(range f) < boundingNumber)
  have hc (x : X) : ∀ᶠ n in atTop, x ∈ U n (g n) := by
    filter_upwards [hg (f x) (mem_range_self x)] with n hn
    exact hf x n (g n) hn
  have hproper (n : ℕ) : U n (g n) ≠ Set.univ := fun h ↦
    (h𝒰 n).1.not_univ (h ▸ hU n (g n))
  have hγ := isGammaCover_range_of_eventually (fun n ↦ U n (g n)) hproper hc
  refine ⟨fun n ↦ U n (g n), fun n ↦ hU n (g n), ⟨⟨hγ.toIsCover, ?_⟩, hγ⟩⟩
  rintro _ ⟨n, rfl⟩
  exact (h𝒰 n).1.isOpen _ (hU n (g n))

/-- Below d, single selections from gamma covers can cover the space. -/
theorem sOne_gamma_open_of_cardinal_lt_dominatingNumber (hX : #X < dominatingNumber) :
    SOne (gammaCovers X) (openCovers X) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hi using fun n ↦ (h𝒰 n).2.exists_injective_sequence
  have he (x : X) (n : ℕ) : ∃ k, ∀ m ≥ k, x ∈ U n m :=
    eventually_atTop.mp ((h𝒰 n).2.eventually_mem_of_injective (hU n) (hi n) x)
  choose f hf using he
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt (mk_range_le.trans_lt hX :
    #(range f) < dominatingNumber)
  refine ⟨fun n ↦ U n (g n), fun n ↦ hU n (g n), ⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩⟩
  · intro x
    have hex : ∃ n, f x n ≤ g n := by
      by_contra! h
      exact hg (f x) (mem_range_self x) (Eventually.of_forall fun n ↦ (h n).le)
    obtain ⟨n, hn⟩ := hex
    exact ⟨_, mem_range_self n, hf x n (g n) hn⟩
  · rintro ⟨n, hn⟩
    exact (h𝒰 n).1.not_univ (hn ▸ hU n (g n))
  · rintro _ ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hU n (g n))

end TopologyByExample.SelectionPrinciples
