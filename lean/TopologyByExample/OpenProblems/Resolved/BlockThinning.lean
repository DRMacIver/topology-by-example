/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Data.Set.Card

/-!
# Block decompositions of a singular cardinal, and thinning

A set `P` of singular cardinality `β` is divided into blocks indexed by a well-ordered set `M` of
regular cardinality `cof β`. The size of each block is a regular cardinal which is larger than `#M`
and larger than the union of the previous blocks. Every function on `P` becomes constant, or
injective, or an injective function of the block index, on a subset which is still large.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FinitePowerDrop

/-- A block decomposition of a set of cardinality `β`. -/
structure Blocks (β : Cardinal.{0}) where
  /-- The index set of the blocks. -/
  M : Type
  /-- The order of the index set. -/
  [order : LinearOrder M]
  /-- The set which is decomposed. -/
  P : Type
  /-- The index of the block of a point. -/
  π : P → M
  /-- The sizes of the blocks. -/
  size : M → Cardinal.{0}
  regular_index : (#M).IsRegular
  mk_Iio_lt : ∀ i : M, #(Iio i) < #M
  regular : ∀ i, (size i).IsRegular
  lt_size : ∀ i, #M < size i
  mk_block : ∀ i, #{b | π b = i} = size i
  mk_before : ∀ i, #{b | π b < i} < size i
  mk_points : #P = β
  reach : ∀ γ < β, ∃ i, ∀ j, i ≤ j → γ < size j

attribute [instance] Blocks.order

/-- A function on a set of regular cardinality is constant or injective on a subset of the same
cardinality. -/
theorem exists_const_or_injOn {A Z : Type} {S : Set A} (hS : (#S).IsRegular) (f : A → Z) :
    ∃ S' ⊆ S, #S' = #S ∧ ((∃ z, ∀ s ∈ S', f s = z) ∨ InjOn f S') := by
  rcases (mk_image_le (f := f) (s := S)).lt_or_eq with h | h
  · by_contra! hcon
    have h1 : S ⊆ ⋃ z ∈ f '' S, S ∩ f ⁻¹' {z} := fun s hs ↦
      mem_iUnion₂.2 ⟨f s, mem_image_of_mem f hs, hs, rfl⟩
    have h2 : #(⋃ z ∈ f '' S, S ∩ f ⁻¹' {z} : Set A) < #S := by
      rw [card_biUnion_lt_iff_forall_of_isRegular hS h]
      intro z _
      refine lt_of_le_of_ne (mk_le_mk_of_subset inter_subset_left) fun h3 ↦ ?_
      obtain ⟨s, hs, hsz⟩ := (hcon _ inter_subset_left h3).1 z
      exact hsz hs.2
    exact absurd (mk_le_mk_of_subset h1) (not_le.2 h2)
  · obtain ⟨S', hS', hinj, him⟩ := (surjOn_image f S).exists_subset_injOn_image_eq
    refine ⟨S', hS', ?_, Or.inr hinj⟩
    rw [← mk_image_eq_of_injOn f S' hinj, him, h]

namespace Blocks

variable {β : Cardinal.{0}} (S : Blocks β) {Z : Type}

/-- The set `D` meets each block with index in `I` in a set of full size, it is contained in the
union of these blocks, and there are as many of them as possible. -/
def Large (D : Set S.P) (I : Set S.M) : Prop :=
  #I = #S.M ∧ (∀ b ∈ D, S.π b ∈ I) ∧ ∀ i ∈ I, #(D ∩ {b | S.π b = i} : Set S.P) = S.size i

/-- On `D` the function `f` is constant, or injective, or an injective function of the index. -/
def Simple (f : S.P → Z) (D : Set S.P) (I : Set S.M) : Prop :=
  (∃ z, ∀ b ∈ D, f b = z) ∨ InjOn f D ∨ ∃ g : S.M → Z, InjOn g I ∧ ∀ b ∈ D, f b = g (S.π b)

variable {S}

theorem Simple.mono {f : S.P → Z} {D D' : Set S.P} {I I' : Set S.M} (h : S.Simple f D I)
    (hD : D' ⊆ D) (hI : I' ⊆ I) : S.Simple f D' I' := by
  rcases h with ⟨z, hz⟩ | h | ⟨g, hg, h⟩
  · exact Or.inl ⟨z, fun b hb ↦ hz b (hD hb)⟩
  · exact Or.inr (Or.inl (h.mono hD))
  · exact Or.inr (Or.inr ⟨g, hg.mono hI, fun b hb ↦ h b (hD hb)⟩)

variable (S)

theorem large_univ : S.Large univ univ :=
  ⟨mk_univ, fun _ _ ↦ mem_univ _, fun i _ ↦ by rw [univ_inter, S.mk_block]⟩

variable {S}

theorem large_iUnion {I : Set S.M} (hI : #I = #S.M) {C : S.M → Set S.P}
    (hC : ∀ i ∈ I, C i ⊆ {b | S.π b = i}) (hC' : ∀ i ∈ I, #(C i) = S.size i) :
    S.Large (⋃ i ∈ I, C i) I := by
  refine ⟨hI, fun b hb ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨i, hi, hb⟩ := mem_iUnion₂.1 hb
    have h : S.π b = i := hC i hi hb
    rwa [h]
  · rw [← hC' i hi]
    congr 2
    ext b
    constructor
    · rintro ⟨hb, hbi⟩
      obtain ⟨j, hj, hb⟩ := mem_iUnion₂.1 hb
      have h1 : S.π b = j := hC j hj hb
      have h2 : S.π b = i := hbi
      rwa [← h2, h1]
    · exact fun hb ↦ ⟨mem_iUnion₂.2 ⟨i, hi, hb⟩, hC i hi hb⟩

/-- One thinning step. -/
theorem Large.exists_simple {D : Set S.P} {I : Set S.M} (h : S.Large D I) (f : S.P → Z) :
    ∃ D' ⊆ D, ∃ I' ⊆ I, S.Large D' I' ∧ S.Simple f D' I' := by
  classical
  obtain ⟨hI, -, hD⟩ := h
  have h1 (i : S.M) : ∃ E ⊆ D ∩ {b | S.π b = i}, i ∈ I → #E = S.size i ∧
      ((∃ z, ∀ b ∈ E, f b = z) ∨ InjOn f E) := by
    by_cases hi : i ∈ I
    · have h2 := hD i hi
      obtain ⟨E, hE, hE', h3⟩ := exists_const_or_injOn (h2 ▸ S.regular i) f
      exact ⟨E, hE, fun _ ↦ ⟨hE'.trans h2, h3⟩⟩
    · exact ⟨∅, empty_subset _, fun h ↦ absurd h hi⟩
  choose E hE hE' using h1
  let Ic : Set S.M := {i ∈ I | ∃ z, ∀ b ∈ E i, f b = z}
  let Ii : Set S.M := {i ∈ I | InjOn f (E i)}
  have hcov : I ⊆ Ic ∪ Ii := fun i hi ↦ (hE' i hi).2.imp (⟨hi, ·⟩) (⟨hi, ·⟩)
  have hor : #Ic = #S.M ∨ #Ii = #S.M := by
    by_contra! hcon
    have h2 := add_lt_of_lt S.regular_index.aleph0_le (lt_of_le_of_ne (mk_set_le Ic) hcon.1)
      (lt_of_le_of_ne (mk_set_le Ii) hcon.2)
    exact absurd (hI ▸ (mk_le_mk_of_subset hcov).trans (mk_union_le _ _)) (not_le.2 h2)
  rcases hor with hc | hi
  · have hz (i : S.M) : ∃ z : Option Z, i ∈ Ic → ∀ b ∈ E i, some (f b) = z := by
      by_cases hi : i ∈ Ic
      · obtain ⟨z, hz⟩ := hi.2
        exact ⟨some z, fun _ b hb ↦ congrArg some (hz b hb)⟩
      · exact ⟨none, fun h ↦ absurd h hi⟩
    choose z hz using hz
    obtain ⟨I', hI', hIc, h3⟩ := exists_const_or_injOn (hc ▸ S.regular_index) z
    have hI'I : I' ⊆ I := hI'.trans (sep_subset _ _)
    have hL : S.Large (⋃ i ∈ I', E i) I' := large_iUnion (hIc.trans hc)
      (fun i _ ↦ (hE i).trans inter_subset_right) fun i hi ↦ (hE' i (hI'I hi)).1
    refine ⟨_, iUnion₂_subset fun i _ ↦ (hE i).trans inter_subset_left, I', hI'I, hL, ?_⟩
    have hv (b) (hb : b ∈ ⋃ i ∈ I', E i) : some (f b) = z (S.π b) := by
      obtain ⟨i, hi, hb⟩ := mem_iUnion₂.1 hb
      have h4 : S.π b = i := (hE i hb).2
      rw [h4]
      exact hz i (hI' hi) b hb
    have hne (i) (hi : i ∈ I') : ∃ b ∈ E i, S.π b = i := by
      have h4 : (E i).Nonempty := by
        rw [← nonempty_coe_sort, ← mk_ne_zero_iff, (hE' i (hI'I hi)).1]
        exact (S.regular i).pos.ne'
      exact ⟨_, h4.some_mem, (hE i h4.some_mem).2⟩
    rcases h3 with ⟨w, hw⟩ | h3
    · left
      obtain ⟨i, hi⟩ : I'.Nonempty := by
        rw [← nonempty_coe_sort, ← mk_ne_zero_iff, hIc, hc]
        exact S.regular_index.pos.ne'
      obtain ⟨b, hb, hbi⟩ := hne i hi
      refine ⟨f b, fun b' hb' ↦ Option.some_injective _ ?_⟩
      rw [hv b' hb', hw _ (hL.2.1 b' hb'), hz i (hI' hi) b hb, hw i hi]
    · right; right
      obtain ⟨b₀⟩ : Nonempty S.P := by
        obtain ⟨i⟩ : Nonempty S.M := mk_ne_zero_iff.1 S.regular_index.pos.ne'
        have h4 : #{b | S.π b = i} ≠ 0 := by
          rw [S.mk_block]
          exact (S.regular i).pos.ne'
        exact (mk_ne_zero_iff.1 h4).map Subtype.val
      refine ⟨fun i ↦ (z i).getD (f b₀), fun i hi j hj hij ↦ h3 hi hj ?_, fun b hb ↦ ?_⟩
      · obtain ⟨b, hb, -⟩ := hne i hi
        obtain ⟨b', hb', -⟩ := hne j hj
        have h5 : (z i).getD (f b₀) = (z j).getD (f b₀) := hij
        rw [← hz i (hI' hi) b hb, ← hz j (hI' hj) b' hb'] at h5 ⊢
        exact congrArg some h5
      · change f b = (z (S.π b)).getD (f b₀)
        rw [← hv b hb]
        rfl
  · let C (i : S.M) : Set S.P := E i \ f ⁻¹' (f '' {b | S.π b < i})
    have hIi : Ii ⊆ I := sep_subset _ _
    have hL : S.Large (⋃ i ∈ Ii, C i) Ii := by
      refine large_iUnion hi (fun i _ ↦ sdiff_subset.trans ((hE i).trans inter_subset_right))
        fun i hi ↦ le_antisymm ?_ (not_lt.1 fun hlt ↦ ?_)
      · exact (mk_le_mk_of_subset sdiff_subset).trans (hE' i (hIi hi)).1.le
      · have h2 : #(E i ∩ f ⁻¹' (f '' {b | S.π b < i}) : Set S.P) < S.size i := by
          rw [← mk_image_eq_of_injOn f _ (hi.2.mono inter_subset_left)]
          exact ((mk_le_mk_of_subset (image_subset_iff.2 inter_subset_right)).trans
            mk_image_le).trans_lt (S.mk_before i)
        have h3 := add_lt_of_lt (S.regular i).aleph0_le hlt h2
        have h4 : E i ⊆ C i ∪ E i ∩ f ⁻¹' (f '' {b | S.π b < i}) := by
          rw [sdiff_union_inter]
        exact absurd ((hE' i (hIi hi)).1 ▸ (mk_le_mk_of_subset h4).trans (mk_union_le _ _))
          (not_le.2 h3)
    refine ⟨_, iUnion₂_subset fun i _ ↦ sdiff_subset.trans ((hE i).trans inter_subset_left),
      Ii, hIi, hL, Or.inr (Or.inl fun b hb b' hb' hbb ↦ ?_)⟩
    obtain ⟨i, hi, hb⟩ := mem_iUnion₂.1 hb
    obtain ⟨j, hj, hb'⟩ := mem_iUnion₂.1 hb'
    have h1 : S.π b = i := (hE i hb.1).2
    have h2 : S.π b' = j := (hE j hb'.1).2
    rcases lt_trichotomy i j with hij | rfl | hij
    · exact absurd ⟨b, by simpa [h1] using hij, hbb⟩ hb'.2
    · exact hi.2 hb.1 hb'.1 hbb
    · exact absurd ⟨b', by simpa [h2] using hij, hbb.symm⟩ hb.2

/-- Thinning for finitely many functions. -/
theorem Large.exists_forall_simple {n : ℕ} (f : Fin n → S.P → Z) {D : Set S.P} {I : Set S.M}
    (h : S.Large D I) : ∃ D' ⊆ D, ∃ I' ⊆ I, S.Large D' I' ∧ ∀ r, S.Simple (f r) D' I' := by
  induction n generalizing D I with
  | zero => exact ⟨D, Subset.rfl, I, Subset.rfl, h, fun r ↦ r.elim0⟩
  | succ n ih =>
    obtain ⟨D₁, hD₁, I₁, hI₁, h₁, hs₁⟩ := h.exists_simple (f 0)
    obtain ⟨D₂, hD₂, I₂, hI₂, h₂, hs₂⟩ := ih (fun r ↦ f r.succ) h₁
    exact ⟨D₂, hD₂.trans hD₁, I₂, hI₂.trans hI₁, h₂,
      Fin.cases (hs₁.mono hD₂ hI₂) hs₂⟩

end Blocks

end TopologyByExample.OpenProblems.Resolved.FinitePowerDrop

end
