/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.NowhereMadExtension

/-!
# Extending an infinite nowhere MAD family under CH

A countable orthogonal extension of a nowhere MAD family is still nowhere
MAD. For a positive set meeting infinitely many old members in infinite
sets, a diagonal subset can retain these intersections while avoiding
the new members. The original hypothesis applies to this subset.

Under CH we can therefore build a completely separable extension by
processing all subsets of the integers one at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal Set
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.MadExtension

private def Positive (B : Set (Set ℕ)) (X : Set ℕ) : Prop :=
  ∀ F : Finset (Set ℕ), (F : Set (Set ℕ)) ⊆ B → (X \ ⋃ a ∈ F, a).Infinite

private def Orthogonal (B : Set (Set ℕ)) (X : Set ℕ) : Prop :=
  ∀ b ∈ B, AlmostDisjoint X b

private theorem positive_of_orthogonal {B : Set (Set ℕ)} {X : Set ℕ}
    (hi : X.Infinite) (ho : Orthogonal B X) : Positive B X := by
  intro F hF
  have h : (X ∩ ⋃ a ∈ F, a).Finite := by
    rw [inter_iUnion]
    simp_rw [inter_iUnion]
    exact F.finite_toSet.biUnion (fun a ha ↦ ho _ (hF ha))
  exact (hi.sdiff h).mono (by intro x hx; exact ⟨hx.1, fun he ↦ hx.2 ⟨hx.1, he⟩⟩)

private theorem avoid {C : Set (Set ℕ)} (hc : C.Countable) (T : ℕ → Set ℕ)
    (ht : ∀ n, Positive C (T n)) :
    ∃ s : ℕ → ℕ, Orthogonal C (range s) ∧ ∀ n, s n ∈ T n ∧ n < s n := by
  classical
  have : Countable C := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  let F (n : ℕ) : Set (Set ℕ) := Subtype.val '' (e ⁻¹' Iic n)
  have hf (n : ℕ) : (F n).Finite := ((finite_Iic n).preimage he.injOn).image _
  have hi (n : ℕ) : (T n \ ⋃₀ (F n)).Infinite := by
    have hsub : (↑(hf n).toFinset : Set (Set ℕ)) ⊆ C := by
      rw [Finite.coe_toFinset]
      rintro _ ⟨a, _, rfl⟩
      exact a.property
    simpa [sUnion_eq_biUnion] using ht n _ hsub
  choose s hs hgt using fun n ↦ (hi n).exists_gt n
  refine ⟨s, ?_, fun n ↦ ⟨(hs n).1, hgt n⟩⟩
  intro c hc
  let i : C := ⟨c, hc⟩
  refine ((finite_Iio (e i)).image s).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, mem_Iio.mpr (lt_of_not_ge fun h ↦ (hs n).2 ⟨_, ⟨i, h, rfl⟩, hn⟩), rfl⟩

private def Nowhere (B : Set (Set ℕ)) : Prop :=
  ∀ X : Set ℕ, Positive B X → ∃ Y ⊆ X, Y.Infinite ∧ Orthogonal B Y

private theorem extend {B C : Set (Set ℕ)} (hb : CardinalCharacteristics.IsAlmostDisjointFamily B)
    (hn : Nowhere B)
    (hc : C.Countable) (ho : ∀ c ∈ C, Orthogonal B c) : Nowhere (B ∪ C) := by
  classical
  intro X hx
  let D := {b ∈ B | (X ∩ b).Infinite}
  by_cases hd : D.Finite
  · have hp : Positive (D ∪ C) X :=
      fun F hF ↦ hx F (hF.trans (union_subset_union (sep_subset _ _) Subset.rfl))
    obtain ⟨s, hs, ht⟩ := avoid (hd.countable.union hc) (fun _ ↦ X) (fun _ ↦ hp)
    have hsub : range s ⊆ X := range_subset_iff.mpr fun n ↦ (ht n).1
    refine ⟨_, hsub, infinite_of_forall_exists_gt fun n ↦ ⟨_, mem_range_self n, (ht n).2⟩, ?_⟩
    rintro b (h | h)
    · by_cases hi : (X ∩ b).Infinite
      · exact hs b (Or.inl ⟨h, hi⟩)
      exact (not_infinite.mp hi).subset (inter_subset_inter_left _ hsub)
    exact hs b (Or.inr h)
  let b : ℕ ↪ D := Set.Infinite.natEmbedding D hd
  let T (n : ℕ) := X ∩ (b n.unpair.1).val
  have hp (n : ℕ) : Positive C (T n) := by
    let a := b n.unpair.1
    apply positive_of_orthogonal a.property.2
    intro c hc
    have hf : (c ∩ a.val).Finite := ho _ hc _ a.property.1
    exact hf.subset fun _ h ↦ ⟨h.2, h.1.2⟩
  obtain ⟨s, hs, ht⟩ := avoid hc T hp
  have hhit (i : ℕ) : (range s ∩ (b i).val).Infinite := by
    apply infinite_of_forall_exists_gt
    intro n
    have h := ht (Nat.pair i n)
    simp only [T, Nat.unpair_pair] at h
    exact ⟨_, ⟨mem_range_self _, h.1.2⟩, (Nat.right_le_pair i n).trans_lt h.2⟩
  have hpos : Positive B (range s) := by
    intro F hF
    have hi : (range (fun i ↦ (b i).val)).Infinite :=
      infinite_range_of_injective (Subtype.val_injective.comp b.injective)
    obtain ⟨_, ⟨i, rfl⟩, hne⟩ := hi.exists_notMem_finite F.finite_toSet
    change (b i).val ∉ (F : Set (Set ℕ)) at hne
    have hbi : Orthogonal (F : Set _) (range s ∩ (b i).val) := by
      intro a ha
      have hf : ((b i).val ∩ a).Finite :=
        hb.2 _ (b i).property.1 _ (hF ha) (fun he ↦ hne (he.symm ▸ ha))
      exact hf.subset fun _ h ↦ ⟨h.1.2, h.2⟩
    exact (positive_of_orthogonal (hhit i) hbi F Subset.rfl).mono
      (sdiff_subset_sdiff_left inter_subset_left)
  obtain ⟨Y, hy, hi, hyo⟩ := hn _ hpos
  refine ⟨Y, hy.trans (range_subset_iff.mpr fun n ↦ (ht n).1.1), hi, ?_⟩
  rintro c (h | h)
  · exact hyo c h
  exact (show (range s ∩ c).Finite from hs c h).subset (inter_subset_inter hy Subset.rfl)

private theorem finish {A : Set (Set ℕ)} (hi : A.Infinite)
    (ha : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hs : ∀ X : Set ℕ, Positive A X → ∃ a ∈ A, a ⊆ X) : IsCompletelySeparableMAD A := by
  refine ⟨⟨hi, ha, ?_⟩, hs⟩
  intro B hb hsub
  apply Subset.antisymm _ hsub
  intro b h
  by_contra hn
  have ho : Orthogonal A b :=
    fun a ha ↦ hb.2 b h a (hsub ha) (fun e ↦ hn (e.symm ▸ ha))
  obtain ⟨a, ha, hle⟩ := hs b (positive_of_orthogonal (hb.1 b h) ho)
  exact hb.1 a (hsub ha) ((show (b ∩ a).Finite from ho a ha).subset
    (subset_inter hle Subset.rfl))

private theorem extension (hch : (𝔠 : Cardinal.{0}) = ℵ₁) {B : Set (Set ℕ)} (hi : B.Infinite)
    (hb : CardinalCharacteristics.IsAlmostDisjointFamily B) (hn : Nowhere B) :
    ∃ A : Set (Set ℕ), B ⊆ A ∧ IsCompletelySeparableMAD A := by
  classical
  let I := (#(Set ℕ)).ord.ToType
  have hI : #I = #(Set ℕ) := mk_ord_toType _
  obtain ⟨e⟩ := Cardinal.eq.mp hI
  have hc (i : I) : Countable (Iio i) := by
    apply mk_le_aleph0_iff.mp
    apply lt_aleph_one_iff.mp
    have hlt : #(Iio i) < #I := mk_Iio_lt i (by rw [hI, Ordinal.type_toType])
    exact hlt.trans_eq (hI.trans (mk_set_nat.trans hch))
  let P := {a : Set ℕ // Orthogonal B a}
  let prior (i : I) (p : ∀ j < i, P) :=
    {a ∈ range (fun j : Iio i ↦ (p j.val j.property).val) | a.Infinite}
  let Good (i : I) (p : ∀ j < i, P) (a : P) :=
    a.val.Infinite ∧ a.val ⊆ e i ∧ Orthogonal (prior i p) a.val
  have step (i : I) (p : ∀ j < i, P) :
      ∃ a : P, ((∃ b, Good i p b) → Good i p a) ∧ (a.val.Infinite → Good i p a) := by
    by_cases h : ∃ b, Good i p b
    · obtain ⟨b, hb⟩ := h
      exact ⟨b, fun _ ↦ hb, fun _ ↦ hb⟩
    refine ⟨⟨∅, ?_⟩, fun he ↦ (h he).elim, fun he ↦ (he finite_empty).elim⟩
    intro a _
    exact finite_empty.subset inter_subset_left
  choose g hg using step
  let f : I → P := WellFoundedLT.fix g
  let p (i : I) : ∀ j < i, P := fun j _ ↦ f j
  have spec (i : I) : ((∃ b, Good i (p i) b) → Good i (p i) (f i)) ∧
      ((f i).val.Infinite → Good i (p i) (f i)) := by
    have he : f i = g i (p i) := by
      conv_lhs => unfold f; rw [WellFoundedLT.fix_eq]
    rw [he]
    exact hg _ _
  let C := {a ∈ range (fun i ↦ (f i).val) | a.Infinite}
  have had (i j : I) (h : j < i) (hi : (f i).val.Infinite) (hj : (f j).val.Infinite) :
      AlmostDisjoint (f i).val (f j).val :=
    ((spec i).2 hi).2.2 _ ⟨⟨⟨j, h⟩, rfl⟩, hj⟩
  refine ⟨B ∪ C, subset_union_left, finish (hi.mono subset_union_left) ⟨?_, ?_⟩ ?_⟩
  · rintro a (ha | ha)
    · exact hb.1 a ha
    exact ha.2
  · rintro a (ha | ⟨⟨i, rfl⟩, hi⟩) b (hb' | ⟨⟨j, rfl⟩, hj⟩) hne
    · exact hb.2 a ha b hb' hne
    · rw [AlmostDisjoint, inter_comm]
      exact (f j).property a ha
    · exact (f i).property b hb'
    rcases lt_trichotomy i j with h | h | h
    · rw [AlmostDisjoint, inter_comm]
      exact had j i h hj hi
    · exact (hne (h ▸ rfl)).elim
    exact had i j h hi hj
  intro X hx
  obtain ⟨i, rfl⟩ := e.surjective X
  let D := prior i (p i)
  have hdc : D.Countable := (countable_range _).mono (sep_subset _ _)
  have hdo : ∀ d ∈ D, Orthogonal B d := by
    rintro _ ⟨⟨j, rfl⟩, _⟩
    exact (f j.val).property
  have hsub : D ⊆ C := by
    rintro _ ⟨⟨j, rfl⟩, h⟩
    exact ⟨mem_range_self j.val, h⟩
  have hpos : Positive (B ∪ D) (e i) :=
    fun F hF ↦ hx F (hF.trans (union_subset_union Subset.rfl hsub))
  obtain ⟨Y, hy, hi, ho⟩ := extend hb hn hdc hdo _ hpos
  let y : P := ⟨Y, fun b h ↦ ho b (Or.inl h)⟩
  have hgood : Good i (p i) y := ⟨hi, hy, fun d h ↦ ho d (Or.inr h)⟩
  have hf := (spec i).1 ⟨y, hgood⟩
  exact ⟨_, Or.inr ⟨mem_range_self i, hf.1⟩, hf.2.1⟩

/-- TBE-OP-11577 holds under CH, independently of the refinement premise. -/
public theorem of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    NowhereMadExtension.infiniteFamilyExtension :=
  fun _ _ hi hb hn ↦ extension hch hi hb hn

end TopologyByExample.OpenProblems.Resolved.MadExtension
