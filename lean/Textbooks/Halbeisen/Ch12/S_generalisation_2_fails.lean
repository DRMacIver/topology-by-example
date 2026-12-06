/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch12

/-!
# Halbeisen 12.S.generalisation_2_fails: a two-colouring of the two-block finite partitions

The item states that the finite-colour form of the dual Ramsey statement (Generalisation 2) fails, already
for two blocks. It exhibits a two-colouring of the finite partitions with two blocks, and asserts that for
every infinite partition `X` of `ω` the family `(X)^(2)` of two-block finite partitions coarser than `X`
contains both colours. The colouring is given explicitly in the book, so it is a named object here
(`dichromaticColouring`), and the existence statement is derived from the claim about it.

The two-block finite partitions are `omegaFiniteNBlocks 2` and the family `(X)^(2)` is
`xFiniteNBlocks X 2`. The colouring is a total function on `Set (Set ℕ)`, and only its values on
`omegaFiniteNBlocks 2` matter. The book labels the two blocks of a pair `{s₀, s₁}` and writes the
colour in terms of `s₀`. The formalisation reads `s₀` as the block containing `0`, which is the only
reading under which the value does not depend on how the pair is labelled. Blocks of a finite partition
are nonempty and finite, so `sSup` on `ℕ` is their maximum. The notion "dichromatic" has no glossary
entry and is unfolded in the local definition `IsDichromatic` as "both colours occur".

The book leaves the dichromatic claim to the reader; the proof below supplies it: for each infinite
partition the two-block partitions cut at a point just above a block of `X` realise both colours.

Not formalized: none.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

-- LOCAL DEF
open Classical in
/-- Halbeisen 12.S.generalisation_2_fails (local notion). The two-colouring of the finite partitions with two
blocks used in the item. A partition `S` gets colour `0` when the block containing `0` has a smaller maximum
than the other block, and colour `1` otherwise. -/
noncomputable def dichromaticColouring (S : Set (Set ℕ)) : Fin 2 :=
  if ∃ s₀ ∈ S, 0 ∈ s₀ ∧ ∀ s₁ ∈ S, s₁ ≠ s₀ → sSup s₀ < sSup s₁ then 0 else 1

-- LOCAL DEF
/-- Halbeisen 12.S.generalisation_2_fails (local notion). A colouring of a family is dichromatic on a
subfamily when the subfamily contains members of both colours. -/
def IsDichromatic {α : Type u} (π : α → Fin 2) (A : Set α) : Prop :=
  (∃ a ∈ A, π a = 0) ∧ (∃ a ∈ A, π a = 1)

/-- The blocks of a partition `X` of the whole of `ℕ` are each either inside a given block `Y` of `X` or
disjoint from it. -/
private theorem blockSat {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) {Y : Set ℕ} (hY : Y ∈ X) :
    ∀ x ∈ X, x ⊆ Y ∨ Disjoint x Y := by
  intro x hx
  by_cases hxY : x = Y
  · rw [hxY]
    exact Or.inl subset_rfl
  · exact Or.inr (hX.1.1.2 x hx Y hY hxY)

/-- A saturated set `V` (a union of blocks of a covering family `X`) meets an arbitrary set `I` in the
union of the traces on `I` of the blocks of `X` inside `V`. -/
private theorem trace_eq {X : Set (Set ℕ)} (hcov : ⋃₀ X = Set.univ) {V : Set ℕ}
    (hsat : ∀ x ∈ X, x ⊆ V ∨ Disjoint x V) (I : Set ℕ) :
    V ∩ I = ⋃₀ ((fun q => q ∩ I) '' {x ∈ X | x ⊆ V}) := by
  ext w
  constructor
  · rintro ⟨hwV, hwI⟩
    have hw : w ∈ ⋃₀ X := by
      rw [hcov]
      exact Set.mem_univ w
    obtain ⟨x, hx, hwx⟩ := Set.mem_sUnion.mp hw
    have hxV : x ⊆ V := (hsat x hx).resolve_right (fun hd => Set.disjoint_left.mp hd hwx hwV)
    exact Set.mem_sUnion.mpr ⟨x ∩ I, ⟨x, ⟨hx, hxV⟩, rfl⟩, hwx, hwI⟩
  · intro hw
    obtain ⟨t, ⟨x, ⟨hx, hxV⟩, rfl⟩, hwt⟩ := Set.mem_sUnion.mp hw
    exact ⟨hxV hwt.1, hwt.2⟩

/-- The largest element of a nonempty set of naturals below `z + 1` that avoids `z` is below `z`, while
the complementary set contains `z` and so has largest element at least `z`. -/
private theorem sSup_split {W : Set ℕ} {z : ℕ} (hz : z ∉ W) (hne : (W ∩ Set.Iio (z + 1)).Nonempty) :
    sSup (W ∩ Set.Iio (z + 1)) < z ∧ z ≤ sSup (Wᶜ ∩ Set.Iio (z + 1)) := by
  have hbdd : BddAbove (W ∩ Set.Iio (z + 1)) :=
    ((Set.finite_Iio (z + 1)).subset Set.inter_subset_right).bddAbove
  have hbdd2 : BddAbove (Wᶜ ∩ Set.Iio (z + 1)) :=
    ((Set.finite_Iio (z + 1)).subset Set.inter_subset_right).bddAbove
  have hmem := Nat.sSup_mem hne hbdd
  refine ⟨?_, le_csSup hbdd2 ⟨hz, Set.mem_Iio.mpr (by omega)⟩⟩
  have h1 : sSup (W ∩ Set.Iio (z + 1)) < z + 1 := hmem.2
  have h2 : sSup (W ∩ Set.Iio (z + 1)) ∈ W := hmem.1
  have hne' : sSup (W ∩ Set.Iio (z + 1)) ≠ z := fun h => hz (by rw [← h]; exact h2)
  omega

/-- If the first block has the smaller maximum (with `0` in the first block) the colour is `0`. -/
private theorem colour_zero {A B : Set ℕ} (h0 : 0 ∈ A) (hlt : sSup A < sSup B) :
    dichromaticColouring {A, B} = 0 := by
  unfold dichromaticColouring
  split_ifs with h'
  · rfl
  · exfalso
    exact h' ⟨A, Set.mem_insert _ _, h0, fun s₁ hs₁ hne => by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hs₁
      rcases hs₁ with e | e
      · exact absurd e hne
      · rw [e]
        exact hlt⟩

/-- If the first block (containing `0`) has the larger maximum the colour is `1`. -/
private theorem colour_one {A B : Set ℕ} (hdisj : Disjoint A B) (h0 : 0 ∈ A)
    (hlt : sSup B < sSup A) : dichromaticColouring {A, B} = 1 := by
  unfold dichromaticColouring
  split_ifs with h'
  · exfalso
    obtain ⟨s₀, hs₀, h0s, h⟩ := h'
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hs₀
    rcases hs₀ with e | e
    · rw [e] at h
      have hBA : B ≠ A := fun e' => by
        rw [e'] at hlt
        exact lt_irrefl _ hlt
      have hAB := h B (Set.mem_insert_of_mem _ rfl) hBA
      exact lt_asymm hlt hAB
    · rw [e] at h0s
      exact Set.disjoint_left.mp hdisj h0 h0s
  · rfl

/-- For a block-saturated set `W` with `z ∉ W` and `W ∩ [0, z]` nonempty, the two-block partition
`{W ∩ [0, z], Wᶜ ∩ [0, z]}` (with `[0, z]` written as `Iio (z + 1)`) lies in `(X)^(2)`. -/
private theorem mem_xFiniteNBlocks_two {X : Set (Set ℕ)} (hX : X ∈ omegaInfPartitions) {W : Set ℕ}
    (hsat : ∀ x ∈ X, x ⊆ W ∨ Disjoint x W) {z : ℕ} (hz : z ∉ W)
    (hne : (W ∩ Set.Iio (z + 1)).Nonempty) :
    ({W ∩ Set.Iio (z + 1), Wᶜ ∩ Set.Iio (z + 1)} : Set (Set ℕ)) ∈ xFiniteNBlocks X 2 := by
  have hcov : ⋃₀ X = Set.univ := hX.1.2
  have hdomX : partitionDom X = Set.univ := hX.1.2
  have hsatC : ∀ x ∈ X, x ⊆ Wᶜ ∨ Disjoint x Wᶜ := fun x hx =>
    (hsat x hx).elim (fun h => Or.inr (Set.disjoint_compl_right_iff_subset.mpr h))
      (fun h => Or.inl (Set.subset_compl_iff_disjoint_right.mpr h))
  have hdom : partitionDom ({W ∩ Set.Iio (z + 1), Wᶜ ∩ Set.Iio (z + 1)} : Set (Set ℕ)) =
      Set.Iio (z + 1) := by
    unfold partitionDom
    rw [Set.sUnion_pair]
    ext w
    simp only [Set.mem_union, Set.mem_inter_iff, Set.mem_compl_iff, Set.mem_Iio]
    by_cases hw : w < z + 1 <;> by_cases hW : w ∈ W <;> simp [hw, hW]
  have hBne : (Wᶜ ∩ Set.Iio (z + 1)).Nonempty := ⟨z, hz, Set.mem_Iio.mpr (by omega)⟩
  have hAB : W ∩ Set.Iio (z + 1) ≠ Wᶜ ∩ Set.Iio (z + 1) := fun h => by
    obtain ⟨a, haW, haI⟩ := hne
    have ha : a ∈ Wᶜ ∩ Set.Iio (z + 1) := h ▸ ⟨haW, haI⟩
    exact ha.1 haW
  refine ⟨⟨⟨⟨?_, ?_⟩, ⟨z + 1, hdom⟩⟩, ?_⟩, ?_⟩
  · intro h
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at h
    rcases h with e | e
    · obtain ⟨a, ha⟩ := hne
      rw [← e] at ha
      simp at ha
    · obtain ⟨a, ha⟩ := hBne
      rw [← e] at ha
      simp at ha
  · intro p hp q hq hpq
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp hq
    rcases hp with rfl | rfl <;> rcases hq with rfl | rfl
    · exact absurd rfl hpq
    · exact Set.disjoint_left.mpr fun a ha hb => hb.1 ha.1
    · exact Set.disjoint_left.mpr fun a ha hb => ha.1 hb.1
    · exact absurd rfl hpq
  · rw [Set.encard_pair hAB]
    norm_num
  · unfold IsCoarserThan
    intro p hp
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
    rcases hp with rfl | rfl
    · refine ⟨{x ∈ X | x ⊆ W}, fun x hx => hx.1, ?_⟩
      rw [hdomX, hdom, Set.inter_univ]
      exact trace_eq hcov hsat _
    · refine ⟨{x ∈ X | x ⊆ Wᶜ}, fun x hx => hx.1, ?_⟩
      rw [hdomX, hdom, Set.inter_univ]
      exact trace_eq hcov hsatC _

/-- Halbeisen 12.S.generalisation_2_fails. For every infinite partition `X` of `ω`, the two-block finite
partitions coarser than `X` realise both colours under the colouring `dichromaticColouring`. -/
theorem dichromatic_xFiniteNBlocks_two (X : Set (Set ℕ)) (hX : X ∈ omegaInfPartitions) :
    IsDichromatic dichromaticColouring (xFiniteNBlocks X 2) := by
  have hpart : IsPartition X := hX.1.1
  have hcov : ⋃₀ X = Set.univ := hX.1.2
  obtain ⟨X₀, hX₀, h0X₀⟩ : ∃ Y ∈ X, (0 : ℕ) ∈ Y := by
    have h : (0 : ℕ) ∈ ⋃₀ X := by
      rw [hcov]
      exact Set.mem_univ 0
    exact Set.mem_sUnion.mp h
  obtain ⟨X₁, hX₁, hne10⟩ : ∃ Y ∈ X, Y ≠ X₀ := by
    by_contra h
    push Not at h
    exact hX.2 (Set.Finite.subset (Set.finite_singleton X₀)
      (fun Y hY => Set.mem_singleton_iff.mpr (h Y hY)))
  have hdisj10 : Disjoint X₁ X₀ := hpart.2 X₁ hX₁ X₀ hX₀ hne10
  have hyne : X₁.Nonempty := by
    refine Set.ne_empty_iff_nonempty.mp (fun e => hpart.1 ?_)
    rw [← e]
    exact hX₁
  obtain ⟨y, hy⟩ := hyne
  -- Colour 0: the block of `0`, cut at `y + 1`, where `y` lies outside it.
  have hyX0 : y ∉ X₀ := fun h => Set.disjoint_left.mp hdisj10 hy h
  have S0 := mem_xFiniteNBlocks_two hX (blockSat hX hX₀) hyX0
    ⟨0, h0X₀, Set.mem_Iio.mpr (by omega)⟩
  have c0 : dichromaticColouring ({X₀ ∩ Set.Iio (y + 1), X₀ᶜ ∩ Set.Iio (y + 1)} : Set (Set ℕ)) = 0 :=
    colour_zero ⟨h0X₀, Set.mem_Iio.mpr (by omega)⟩
      (lt_of_lt_of_le (sSup_split hyX0 ⟨0, h0X₀, Set.mem_Iio.mpr (by omega)⟩).1
        (sSup_split hyX0 ⟨0, h0X₀, Set.mem_Iio.mpr (by omega)⟩).2)
  -- Colour 1: the block `X₁` (not containing `0`) cut at `z + 1`, where `z` lies outside `X₁` above
  -- some element of `X₁`. Such `z` exists because `X` is infinite.
  have h0X₁ : (0 : ℕ) ∉ X₁ := fun h => Set.disjoint_left.mp hdisj10 h h0X₀
  obtain ⟨z, hzX1, hzgt⟩ : ∃ z, z ∉ X₁ ∧ y < z := by
    by_contra hcon
    push Not at hcon
    apply hX.2
    have hsub : X ⊆ insert X₁ (𝒫 (Set.Iic y)) := by
      intro Y hY
      by_cases hYX : Y = X₁
      · rw [hYX]
        exact Set.mem_insert _ _
      · refine Set.mem_insert_of_mem _ ((Set.mem_powerset_iff _ _).mpr ?_)
        intro z hz
        have hzX1 : z ∉ X₁ := fun h => Set.disjoint_left.mp (hpart.2 Y hY X₁ hX₁ hYX) hz h
        exact hcon z hzX1
    exact Set.Finite.subset (Set.Finite.insert _ (Set.finite_Iic y).powerset) hsub
  have hne1 : (X₁ ∩ Set.Iio (z + 1)).Nonempty := ⟨y, hy, Set.mem_Iio.mpr (by omega)⟩
  have S1 := mem_xFiniteNBlocks_two hX (blockSat hX hX₁) hzX1 hne1
  have c1 : dichromaticColouring ({X₁ ∩ Set.Iio (z + 1), X₁ᶜ ∩ Set.Iio (z + 1)} : Set (Set ℕ)) = 1 := by
    rw [Set.pair_comm]
    exact colour_one (Set.disjoint_left.mpr fun a ha hb => ha.1 hb.1) ⟨h0X₁, Set.mem_Iio.mpr (by omega)⟩
      (lt_of_lt_of_le (sSup_split hzX1 hne1).1 (sSup_split hzX1 hne1).2)
  unfold IsDichromatic
  exact ⟨⟨_, S0, c0⟩, ⟨_, S1, c1⟩⟩

/-- Halbeisen 12.S.generalisation_2_fails (existential form). There is a two-colouring of the finite
partitions with two blocks such that, for every infinite partition `X` of `ω`, the family `(X)^(2)` realises
both colours. -/
theorem exists_dichromatic_colouring_xFiniteNBlocks_two :
    ∃ π : Set (Set ℕ) → Fin 2, ∀ X ∈ omegaInfPartitions, IsDichromatic π (xFiniteNBlocks X 2) :=
  ⟨dichromaticColouring, dichromatic_xFiniteNBlocks_two⟩

end Halbeisen
