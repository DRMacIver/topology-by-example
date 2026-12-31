/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Theorems.Consolidated.TbeOp0201
import Mathlib.Data.Set.FiniteExhaustion
import Mathlib.Tactic

/-!
# Maps between ideals of almost disjoint families

A tight Katětov-uniform MAD family is Katětov-maximal. We also give a
countable approximation to uniformity by finite-to-one maps which preserve
the ideal in both directions. This uses Lucas Wiman's lemmas on ideals of
almost disjoint families for TBE-OP-0201.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.ProfileKatetov

open RecentProgress3Part2 Solutions.TbeOp0201

variable {A B : Set (Set ℕ)} {x y : Set ℕ} {f : ℕ → ℕ}

/-- Induction on the generators of the ideal. -/
theorem ideal_induction {P : Set ℕ → Prop} (h : InIdeal A x)
    (finite : ∀ s : Set ℕ, s.Finite → P s)
    (row : ∀ s ∈ A, P s) (mono : ∀ s t, s ⊆ t → P t → P s)
    (union : ∀ s t, P s → P t → P (s ∪ t)) : P x := by
  classical
  obtain ⟨F, hf, hs⟩ := h
  have hu : P (⋃ a ∈ F, a) := by
    clear hs
    induction F using Finset.induction_on with
    | empty => simpa using finite _ finite_empty
    | @insert a F ha ih =>
      rw [Finset.set_biUnion_insert]
      exact union _ _ (row _ (hf (Finset.mem_insert_self _ _)))
        (ih (fun _ h ↦ hf (Finset.mem_insert_of_mem h)))
  exact mono x _ (by intro n hn; by_cases h : n ∈ ⋃ a ∈ F, a
                     · exact Or.inr h
                     exact Or.inl ⟨hn, h⟩) (union _ _ (finite _ hs) hu)

/-- The ideal is closed under finite unions. -/
theorem small_union {ι : Type} {S : Set ι} {u : ι → Set ℕ}
    (h : S.Finite) (hu : ∀ i ∈ S, InIdeal A (u i)) : InIdeal A (⋃ i ∈ S, u i) := by
  induction S, h using Set.Finite.induction_on with
  | empty => simpa using inIdeal_of_finite (𝒜 := A) finite_empty
  | @insert x s hx _ ih =>
    rw [biUnion_insert]
    exact (hu _ (mem_insert _ _)).union (ih fun _ hi ↦ hu _ (Or.inr hi))

/-- A finite-to-one map preserving the ideal on generators in both directions. -/
structure Good (A : Set (Set ℕ)) (f : ℕ → ℕ) : Prop where
  /-- Finite sets have finite preimages. -/
  proper : ∀ s : Set ℕ, s.Finite → (f ⁻¹' s).Finite
  /-- Images and preimages of rows are small. -/
  row : ∀ a ∈ A, InIdeal A (f '' a) ∧ InIdeal A (f ⁻¹' a)

/-- Preservation extends to all members of the ideal. -/
theorem Good.small (h : Good A f) (hx : InIdeal A x) :
    InIdeal A (f '' x) ∧ InIdeal A (f ⁻¹' x) := by
  apply ideal_induction (P := fun s ↦ InIdeal A (f '' s) ∧ InIdeal A (f ⁻¹' s)) hx
  · exact fun _ hs ↦ ⟨inIdeal_of_finite (hs.image _), inIdeal_of_finite (h.proper _ hs)⟩
  · exact h.row
  · exact fun _ _ h hh ↦ ⟨hh.1.mono (image_mono h), hh.2.mono (preimage_mono h)⟩
  intro s t hs ht
  rw [image_union, preimage_union]
  exact ⟨hs.1.union ht.1, hs.2.union ht.2⟩

/-- Orthogonality to the rows implies finite intersection with every small set. -/
theorem orthogonal (hx : ∀ a ∈ A, (x ∩ a).Finite) (hy : InIdeal A y) : (x ∩ y).Finite := by
  apply ideal_induction (P := fun a ↦ (x ∩ a).Finite) hy
  · exact fun _ h ↦ h.subset inter_subset_right
  · exact hx
  · exact fun _ _ h hh ↦ hh.subset (inter_subset_inter_right _ h)
  intro s t hs ht
  rw [inter_union_distrib_left]
  exact hs.union ht

private theorem except_finite (ha : IsTightMAD A) (hb : IsMADFamily B)
    (h : ∀ x, InIdeal A x → InIdeal B (f ⁻¹' x)) :
    {b ∈ B | ¬ InIdeal A (f '' b)}.Finite := by
  by_contra hi
  let e := Set.Infinite.natEmbedding _ hi
  let b := fun n ↦ (e n).val
  obtain ⟨y, hy, hh⟩ := ha.2 (fun n ↦ f '' b n) (fun n ↦ (e n).property.2)
  apply not_inIdeal_of_seq (mad_pairwiseAD hb) (B := b)
    (Subtype.val_injective.comp e.injective) (fun n ↦ (e n).property.1) _ (h _ hy)
  intro n hf
  apply hh n
  apply (hf.image f).subset
  rintro _ ⟨hy, k, hk, rfl⟩
  exact ⟨k, ⟨hy, hk⟩, rfl⟩

/-- Reverse a reduction using a positive image on which every row maps into the ideal. -/
theorem reverse_on (hu : IsKatetovUniformMAD A) {D : Set ℕ} (hp : ¬ InIdeal A (f '' D))
    (hrow : ∀ b ∈ B, InIdeal A (f '' (b ∩ D))) : IsKatetovBelowAd B A := by
  let X := f '' D
  have small (s) (hs : InIdeal B s) : InIdeal A (f '' (s ∩ D)) := by
    apply ideal_induction (P := fun s ↦ InIdeal A (f '' (s ∩ D))) hs
    · exact fun _ h ↦ inIdeal_of_finite ((h.subset inter_subset_left).image f)
    · intro a ha
      exact hrow a ha
    · exact fun _ _ h hh ↦ hh.mono (image_mono (inter_subset_inter_left _ h))
    intro s t hs ht
    rw [union_inter_distrib_right, image_union]
    exact hs.union ht
  have pick (x : ℕ) : ∃ n, x ∈ X → n ∈ D ∧ f n = x := by
    by_cases hx : x ∈ X
    · obtain ⟨n, hn, rfl⟩ := hx
      exact ⟨n, fun _ ↦ ⟨hn, rfl⟩⟩
    exact ⟨0, fun h ↦ (hx h).elim⟩
  choose g hg using pick
  obtain ⟨w, hw⟩ := hu.2 X hp
  refine ⟨g ∘ w, fun Y hy ↦ hw (g ⁻¹' Y) ?_⟩
  apply (small Y hy).mono
  exact fun x hx ↦ ⟨g x, ⟨hx.1, (hg x hx.2).1⟩, (hg x hx.2).2⟩

/-- A tight, uniform MAD family is maximal in the Katětov order. -/
theorem maximal (ha : IsTightMAD A) (hu : IsKatetovUniformMAD A) :
    IsKatetovMaximalMAD A := by
  classical
  refine ⟨ha.1, ?_⟩
  rintro B hb ⟨f, hf⟩
  let E := {b ∈ B | ¬ InIdeal A (f '' b)}
  have he : E.Finite := except_finite ha hb hf
  let D := (⋃ b ∈ E, b)ᶜ
  let X := f '' D
  have hp : ¬ InIdeal A X := by
    intro hx
    have hs : InIdeal B D := (show InIdeal B (f ⁻¹' X) from hf X hx).mono
      (subset_preimage_image f D)
    have hs' : InIdeal B (⋃ b ∈ E, b) :=
      small_union (u := id) he (fun _ h ↦ inIdeal_of_mem h.1)
    exact mad_not_inIdeal_univ hb ((hs.union hs').mono (by unfold D; rw [compl_union_self]))
  apply reverse_on hu hp
  intro a ha
  by_cases h : InIdeal A (f '' a)
  · exact h.mono (image_mono inter_subset_left)
  have hn : a ∈ E := ⟨ha, h⟩
  have hem : a ∩ D = ∅ := eq_empty_of_forall_notMem fun _ hx ↦
    hx.2 (mem_iUnion₂.mpr ⟨a, hn, hx.1⟩)
  rw [hem, image_empty]
  exact inIdeal_of_finite finite_empty

open Filter

/-- Countable families admit maps into every set meeting infinitely many rows
infinitely often. Rank each point by the first finite approximation that contains it.
Send each rank into one fixed row outside its approximation. -/
theorem countable_injection (hc : A.Countable) (ha : PairwiseAD A)
    (hx : {a ∈ A | (a ∩ x).Infinite}.Infinite) :
    ∃ f : ℕ → ℕ, Good A f ∧ range f ⊆ x ∧ Function.Injective f := by
  classical
  let E := hc.finiteExhaustion
  let H := fun n ↦ Iic n ∪ ⋃ a ∈ E n, a
  have he (n) : E n ⊆ A := (subset_iUnion (fun i ↦ E i) n).trans E.iUnion_eq.subset
  have hn (n) : InIdeal A (H n) := (inIdeal_of_finite (finite_Iic n)).union
    (small_union (u := id) (E.finite n) (fun _ h ↦ inIdeal_of_mem (he n h)))
  have hm : Monotone H := fun _ _ h ↦
    union_subset_union (Iic_subset_Iic.mpr h) (iUnion₂_mono' fun a hA ↦
      ⟨a, E.mono h hA, Subset.rfl⟩)
  have cov (a) (h : a ∈ A) : ∃ n, a ⊆ H n := by
    have h' : a ∈ ⋃ n, E n := by rwa [E.iUnion_eq]
    obtain ⟨n, hE⟩ := mem_iUnion.mp h'
    exact ⟨n, fun _ hx ↦ Or.inr (mem_iUnion₂.mpr ⟨a, hE, hx⟩)⟩
  have pick (n) : ∃ a ∈ A, ((a ∩ x) \ H n).Infinite := by
    obtain ⟨F, hf, hfin⟩ := hn n
    obtain ⟨a, hA, hao⟩ := hx.exists_notMem_finite F.finite_toSet
    have hh := finite_inter_of_ad ha hf hfin hA.1 hao
    refine ⟨a, hA.1, ?_⟩
    have hi : (a ∩ x).Infinite := hA.2
    apply (hi.sdiff hh).mono
    exact fun _ h ↦ ⟨h.1, fun he ↦ h.2 ⟨he, h.1.1⟩⟩
  choose b hb hi using pick
  have all (i : ℕ) : ∃ n, i ∈ H n := ⟨i, Or.inl (mem_Iic.mpr le_rfl)⟩
  let r := fun i ↦ Nat.find (all i)
  choose next mem gt using fun i k ↦ (hi (r i)).exists_gt k
  let f : ℕ → ℕ := Nat.rec (next 0 0) (fun i a ↦ next (i + 1) a)
  have hf (i) : f i ∈ (b (r i) ∩ x) \ H (r i) := by
    cases i with
    | zero => exact mem 0 0
    | succ i => exact mem (i + 1) (f i)
  have hmono : StrictMono f := strictMono_nat_of_lt_succ fun i ↦ gt (i + 1) (f i)
  refine ⟨f, ⟨fun _ h ↦ h.preimage hmono.injective.injOn, ?_⟩,
    range_subset_iff.mpr fun i ↦ (hf i).1.2, hmono.injective⟩
  intro a ha
  obtain ⟨n, h⟩ := cov a ha
  constructor
  · apply (small_union (u := b) (finite_Iic n) (fun i _ ↦ inIdeal_of_mem (hb i))).mono
    rintro _ ⟨i, hi, rfl⟩
    exact mem_iUnion₂.mpr ⟨r i, Nat.find_min' (all i) (h hi), (hf i).1.1⟩
  apply (hn n).mono
  intro i hi
  have hri : r i ≤ n := le_of_not_gt (fun hl ↦ (hf i).2 (hm hl.le (h hi)))
  exact hm hri (Nat.find_spec (all i))

/-- The map can be used without the injectivity requirement. -/
theorem countable_map (hc : A.Countable) (ha : PairwiseAD A)
    (hx : {a ∈ A | (a ∩ x).Infinite}.Infinite) :
    ∃ f : ℕ → ℕ, Good A f ∧ range f ⊆ x := by
  obtain ⟨f, hf, hr, _⟩ := countable_injection hc ha hx
  exact ⟨f, hf, hr⟩

end TopologyByExample.OpenProblems.Resolved.ProfileKatetov
