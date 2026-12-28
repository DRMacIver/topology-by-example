/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Data.Nat.Nth
import Mathlib.Data.Nat.Pairing

/-!
# Close pairs for two finitary coarse structures

Consider all relations covered by finitely many graphs of partial bijections.
Requiring those bijections to be increasing leaves the close pairs unchanged
because any two infinite subsets of the naturals are order isomorphic.
It excludes a permutation reversing arbitrarily long finite blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.IncreasingEntourages

open QagtPartQ3

private abbrev Rel := Set (ℕ × ℕ)

private def respects (T : ℕ → ℕ → Prop) (E : Rel) : Prop :=
  ∀ a b c d, (a, b) ∈ E → (c, d) ∈ E → (T a c ↔ T b d)

private def coarse (T : ℕ → ℕ → Prop) : Set Rel :=
  {E | ∃ (ι : Type) (_ : Finite ι) (R : ι → Rel), (∀ i, respects T (R i)) ∧
    ∀ a b, (a, b) ∈ E → ∃ i, (a, b) ∈ R i}

private theorem basic {T : ℕ → ℕ → Prop} {E : Rel} (h : respects T E) : E ∈ coarse T :=
  ⟨Unit, inferInstance, fun _ ↦ E, fun _ ↦ h, fun _ _ he ↦ ⟨(), he⟩⟩

private theorem of_finite {T : ℕ → ℕ → Prop} (ht : ∀ n, T n n)
    {E : Rel} (he : E.Finite) : E ∈ coarse T := by
  refine ⟨E, he, fun p ↦ {p.val}, ?_, fun a b h ↦ ⟨⟨(a, b), h⟩, rfl⟩⟩
  intro p a b c d h k
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Eq.trans h (Eq.symm k))
  exact iff_of_true (ht _) (ht _)

private theorem closed {T : ℕ → ℕ → Prop} (ht : ∀ n, T n n) :
    IsCoarseStructureOn ℕ (coarse T) := by
  refine ⟨basic ?_, ?_, ?_, ?_, ?_, fun _ _ ↦ of_finite ht (finite_singleton _)⟩
  · rintro a b c d (h : a = b) (k : c = d)
    rw [h, k]
  · rintro E ⟨ι, hi, R, hr, he⟩ F hf
    exact ⟨ι, hi, R, hr, fun a b h ↦ he _ _ (hf h)⟩
  · rintro E ⟨ι, hi, R, hr, he⟩ F ⟨κ, hk, S, hs, hf⟩
    refine ⟨ι ⊕ κ, inferInstance, Sum.elim R S, Sum.rec hr hs, ?_⟩
    rintro a b (h | h)
    · obtain ⟨i, hi⟩ := he a b h
      exact ⟨Sum.inl i, hi⟩
    obtain ⟨j, hj⟩ := hf a b h
    exact ⟨Sum.inr j, hj⟩
  · rintro E ⟨ι, hi, R, hr, he⟩
    refine ⟨ι, hi, fun i ↦ {p | (p.2, p.1) ∈ R i}, ?_, fun a b h ↦ he b a h⟩
    exact fun i _ _ _ _ h k ↦ (hr i _ _ _ _ h k).symm
  · rintro E ⟨ι, hi, R, hr, he⟩ F ⟨κ, hk, S, hs, hf⟩
    refine ⟨ι × κ, inferInstance,
      fun ij ↦ {p | ∃ z, (p.1, z) ∈ R ij.1 ∧ (z, p.2) ∈ S ij.2}, ?_, ?_⟩
    · rintro ⟨i, j⟩ a b c d ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
      exact (hr i a x c y hx hy).trans (hs j x b y d hx' hy')
    rintro a b ⟨x, hx, hx'⟩
    obtain ⟨i, hi⟩ := he a x hx
    obtain ⟨j, hj⟩ := hf x b hx'
    exact ⟨(i, j), x, hi, hj⟩

private theorem section_bound {ι : Type} [Finite ι] {s : Set ℕ}
    (f : s → ι) (hf : Function.Injective f) :
    s.Finite ∧ s.ncard ≤ Nat.card ι :=
  ⟨Finite.of_injective _ hf, Nat.card_le_card_of_injective f hf⟩

private theorem finitary {T : ℕ → ℕ → Prop} (ht : ∀ n, T n n)
    (ha : ∀ {a b}, T a b → T b a → a = b) : IsFinitaryCoarseNat (coarse T) := by
  refine ⟨closed ht, ?_⟩
  rintro E ⟨ι, hi, R, hr, he⟩
  refine ⟨Nat.card ι, fun x ↦ ?_⟩
  have h₁ (y : {y | (x, y) ∈ E}) := he x y y.property
  have h₂ (y : {y | (y, x) ∈ E}) := he y x y.property
  choose f hf using h₁
  choose g hg using h₂
  have hm : Function.Injective f := by
    intro a b h
    have hb := hf b
    rw [← h] at hb
    exact Subtype.ext (ha ((hr _ _ _ _ _ (hf a) hb).mp (ht x))
      ((hr _ _ _ _ _ hb (hf a)).mp (ht x)))
  have hn : Function.Injective g := by
    intro a b h
    have hb := hg b
    rw [← h] at hb
    exact Subtype.ext (ha ((hr _ _ _ _ _ (hg a) hb).mpr (ht x))
      ((hr _ _ _ _ _ hb (hg a)).mpr (ht x)))
  exact ⟨(section_bound f hm).1, (section_bound f hm).2, section_bound g hn⟩

private theorem by_order {A B : Set ℕ} (ha : A.Infinite) (hb : B.Infinite)
    {T : ℕ → ℕ → Prop} (ht : ∀ n, T n n)
    (hT : ∀ {f : ℕ → ℕ}, StrictMono f → ∀ n m, T (f n) (f m) ↔ T n m) :
    ∃ E ∈ coarse T, (∀ a ∈ A, ∃ b ∈ B, (b, a) ∈ E) ∧
      ∀ b ∈ B, ∃ a ∈ A, (a, b) ∈ E := by
  let f := Nat.nth (· ∈ A)
  let g := Nat.nth (· ∈ B)
  have hf : StrictMono f := Nat.nth_strictMono ha
  have hg : StrictMono g := Nat.nth_strictMono hb
  let R : Rel := {p | ∃ n, p.1 = f n ∧ p.2 = g n}
  have hr : R ∈ coarse T := by
    apply basic
    rintro a b c d ⟨i, rfl, rfl⟩ ⟨j, rfl, rfl⟩
    exact (hT hf i j).trans (hT hg i j).symm
  have hc := closed ht
  refine ⟨_, hc.2.2.1 R hr _ (hc.2.2.2.1 R hr), ?_, ?_⟩
  · intro a h
    obtain ⟨i, rfl⟩ := Nat.subset_range_nth (p := (· ∈ A)) h
    exact ⟨g i, Nat.nth_mem_of_infinite hb i, Or.inr ⟨i, rfl, rfl⟩⟩
  intro b h
  obtain ⟨i, rfl⟩ := Nat.subset_range_nth (p := (· ∈ B)) h
  exact ⟨f i, Nat.nth_mem_of_infinite ha i, Or.inl ⟨i, rfl, rfl⟩⟩

private theorem same :
    AreDeltaEquivCoarseNat (coarse (· ≤ ·)) (coarse Eq) := by
  intro A B
  constructor
  · rintro ⟨E, ⟨ι, hi, R, hr, he⟩, h, k⟩
    refine ⟨E, ⟨ι, hi, R, ?_, he⟩, h, k⟩
    intro i a b c d h₁ h₂
    rw [le_antisymm_iff, le_antisymm_iff (a := b)]
    exact and_congr (hr i _ _ _ _ h₁ h₂) (hr i _ _ _ _ h₂ h₁)
  rintro ⟨E, he, h, k⟩
  obtain ⟨m, hm⟩ := (finitary (T := Eq) (fun _ ↦ rfl) (fun h _ ↦ h)).2 E he
  have ha (hb : B.Finite) : A.Finite := by
    refine (hb.biUnion fun b _ ↦ (hm b).1).subset ?_
    intro a ha
    obtain ⟨b, hb, he⟩ := h a ha
    exact mem_biUnion hb he
  have hb (ha : A.Finite) : B.Finite := by
    refine (ha.biUnion fun a _ ↦ (hm a).1).subset ?_
    intro b hb
    obtain ⟨a, ha, he⟩ := k b hb
    exact mem_biUnion ha he
  rcases A.finite_or_infinite with hf | hi
  · have hfin := (hf.prod (hb hf)).union ((hb hf).prod hf)
    refine ⟨_, of_finite le_refl hfin, ?_, ?_⟩
    · intro a ha
      obtain ⟨b, hb, _⟩ := h a ha
      exact ⟨b, hb, Or.inr ⟨hb, ha⟩⟩
    intro b hb
    obtain ⟨a, ha, _⟩ := k b hb
    exact ⟨a, ha, Or.inl ⟨ha, hb⟩⟩
  exact by_order hi (fun hf ↦ hi (ha hf)) le_refl (fun hf _ _ ↦ hf.le_iff_le)

private def reverseBlocks : Rel :=
  {p | ∃ n i j, i + j = n ∧ p.1 = Nat.pair n i ∧ p.2 = Nat.pair n j}

private theorem arbitrary : reverseBlocks ∈ coarse Eq := by
  apply basic
  rintro a b c d ⟨n, i, j, h, rfl, rfl⟩ ⟨m, k, l, g, rfl, rfl⟩
  rw [Nat.pair_eq_pair, Nat.pair_eq_pair]
  omega

private theorem excluded : reverseBlocks ∉ coarse (· ≤ ·) := by
  rintro ⟨ι, hι, R, hr, he⟩
  let n := Nat.card ι
  have h (i : Fin (n + 1)) :
      ∃ j, (Nat.pair n i, Nat.pair n (n - i)) ∈ R j :=
    he _ _ ⟨n, i, n - i, by omega, rfl, rfl⟩
  choose f hf using h
  have hne (i j : Fin (n + 1)) (hij : i < j) : f i ≠ f j := by
    intro heq
    have hj := hf j
    rw [← heq] at hj
    have hle := (hr _ _ _ _ _ (hf i) hj).mp (Nat.pair_lt_pair_right n hij).le
    exact hle.not_gt (Nat.pair_lt_pair_right n (by omega))
  have hinj : Function.Injective f := by
    intro i j h
    exact (lt_trichotomy i j).resolve_left (fun h' ↦ hne i j h' h) |>.resolve_right
      (fun h' ↦ hne j i h' h.symm)
  have hcard := Nat.card_le_card_of_injective f hinj
  rw [Nat.card_fin] at hcard
  exact Nat.not_succ_le_self n hcard

/-- TBE-OP-2106. Distinct finitary coarse structures with identical close pairs. -/
public theorem proved : BanakhProtasovDistinctDeltaEquivFinitaryCoarseZfc := by
  refine ⟨coarse (· ≤ ·), coarse Eq, finitary le_refl le_antisymm,
    finitary (fun _ ↦ rfl) (fun h _ ↦ h), same, ?_⟩
  intro h
  exact excluded (h.symm ▸ arbitrary)

end TopologyByExample.OpenProblems.Resolved.IncreasingEntourages
