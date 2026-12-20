/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Separating α₄ from α₃ using orthogonal families

If a maximal almost disjoint family splits into two nowhere maximal families, the
orthogonal of either part defines a convergence relation at a point. The opposite
part supplies a sequence witnessing failure of α₃, while the first part allows
diagonal selections for α₄.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.Alpha.Orthogonal

/-- Sets almost disjoint from a family. -/
def Avoids (A : Set (Set ℕ)) (X : Set ℕ) : Prop := ∀ a ∈ A, (X ∩ a).Finite

/-- The members on which a set has infinite trace. -/
def trace (A : Set (Set ℕ)) (X : Set ℕ) : Set (Set ℕ) := {a ∈ A | (a ∩ X).Infinite}

/-- Orthogonal families, each detecting sets with infinite traces on infinitely many
members of the other family. -/
structure Pair (A B : Set (Set ℕ)) : Prop where
  /-- The second side supplies infinitely many rows. -/
  many : B.Infinite
  /-- The rows are infinite. -/
  infinite : ∀ b ∈ B, b.Infinite
  /-- Across the two families the intersections are finite. -/
  orthogonal : ∀ b ∈ B, Avoids A b
  /-- A set orthogonal to the second family has only finitely many infinite traces
  on the first. -/
  left : ∀ X, Avoids B X → (trace A X).Finite
  /-- The converse implication. -/
  right : ∀ X, Avoids A X → (trace B X).Finite

/-- The neighbourhoods at zero must almost contain every set orthogonal to `A`. -/
@[instance_reducible] def topology (A : Set (Set ℕ)) : TopologicalSpace ℕ where
  IsOpen U := 0 ∈ U → ∀ X, Avoids A X → (X \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv h X hx := by
    rw [sdiff_inter]
    exact (hu h.1 X hx).union (hv h.2 X hx)
  isOpen_sUnion S hs h X hx := by
    obtain ⟨U, hu, h0⟩ := h
    exact (hs U hu h0 X hx).subset (sdiff_subset_sdiff Subset.rfl (subset_sUnion_of_mem hu))

theorem converges_iff (A : Set (Set ℕ)) (X : Set ℕ) :
    @Converges ℕ (topology A) 0 X ↔ Avoids A X := by
  let := topology A
  constructor
  · intro hc a ha
    let U := insert 0 aᶜ
    have ho : IsOpen U := fun _ Y hy ↦ (hy a ha).subset fun _ h ↦
      ⟨h.1, Classical.byContradiction fun hn ↦ h.2 (Or.inr hn)⟩
    apply ((hc U (ho.mem_nhds (mem_insert _ _))).insert 0).subset
    exact fun _ h ↦ or_iff_not_imp_left.mpr fun hn ↦
      ⟨h.1, fun hu ↦ (mem_insert_iff.mp hu).elim hn (fun h' ↦ h' h.2)⟩
  intro h U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact (ho hx X h).subset (sdiff_subset_sdiff Subset.rfl hv)

variable {A B : Set (Set ℕ)}

private theorem transversal (h : Pair A B) (s : ℕ → Set ℕ)
    (hi : ∀ i, (s i).Infinite) (hs : ∀ i, Avoids A (s i)) :
    ∃ Y ⊆ ⋃ i, s i, Y.Infinite ∧ Avoids A Y ∧ Captures s Y .four := by
  let X := ⋃ i, s i
  by_cases ht : (trace A X).Finite
  · let Y := X \ ⋃₀ trace A X
    have hh (i) : (s i ∩ Y).Infinite := by
      have hf := ht.biUnion (t := fun a ↦ s i ∩ a) fun a ha ↦ hs i a ha.1
      apply ((hi i).sdiff hf).mono
      intro z hz
      refine ⟨hz.1, mem_iUnion.mpr ⟨i, hz.1⟩, ?_⟩
      rintro ⟨a, ha, hza⟩
      exact hz.2 (mem_iUnion₂.mpr ⟨a, ha, hz.1, hza⟩)
    refine ⟨Y, sdiff_subset, (hh 0).mono inter_subset_right, fun a ha ↦ ?_,
      infinite_univ.mono fun i _ ↦ (hh i).nonempty⟩
    by_cases hx : (a ∩ X).Finite
    · exact hx.subset fun _ h' ↦ ⟨h'.2, h'.1.1⟩
    exact (finite_empty : (∅ : Set ℕ).Finite).subset fun _ h' ↦
      (h'.1.2 ⟨a, ⟨ha, hx⟩, h'.2⟩).elim
  let f := (show (trace A X).Infinite from ht).natEmbedding _
  let a (i) := (f i).val
  have ha (i) : a i ∈ A := (f i).property.1
  have hf (i) : (a i ∩ X).Infinite := (f i).property.2
  let R (n) := (a n ∩ X) \ ⋃ i ∈ Iic n, s i
  let W := ⋃ n, R n
  have hr (n) : (R n).Infinite := by
    have hfin := (finite_Iic n).biUnion (t := fun i ↦ s i ∩ a n) fun i _ ↦ hs i _ (ha n)
    apply ((hf n).sdiff hfin).mono
    intro z hz
    refine ⟨hz.1, ?_⟩
    intro h'
    obtain ⟨i, hin, hi'⟩ := mem_iUnion₂.mp h'
    exact hz.2 (mem_iUnion₂.mpr ⟨i, hin, hi', hz.1.1⟩)
  have hw : (trace A W).Infinite := by
    have inj : Injective a := fun _ _ h' ↦ f.injective (Subtype.ext h')
    refine (infinite_range_of_injective inj).mono ?_
    rintro _ ⟨n, rfl⟩
    refine ⟨ha n, ?_⟩
    apply (hr n).mono
    exact fun z hz ↦ ⟨hz.1.1, mem_iUnion.mpr ⟨n, hz⟩⟩
  have hm (i) : (s i ∩ W).Finite := by
    refine ((finite_Iio i).biUnion (t := fun n ↦ s i ∩ a n) fun n _ ↦ hs i _ (ha n)).subset ?_
    rintro z ⟨hzi, hzw⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hzw
    exact mem_iUnion₂.mpr ⟨n, mem_Iio.mpr (lt_of_not_ge fun hle ↦
      hn.2 (mem_iUnion₂.mpr ⟨i, hle, hzi⟩)), hzi, hn.1.1⟩
  have hb : ¬ Avoids B W := fun h' ↦ hw (h.left W h')
  unfold Avoids at hb
  push Not at hb
  obtain ⟨b, hb, hinf⟩ := hb
  have hsub : W ∩ b ⊆ X := by
    rintro z ⟨hz, _⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    exact hn.1.2
  refine ⟨W ∩ b, hsub, hinf, fun u hu ↦ (h.orthogonal b hb u hu).subset
    (fun _ h' ↦ ⟨h'.1.2, h'.2⟩), ?_⟩
  intro h'
  apply hinf
  refine (h'.biUnion (t := fun i ↦ s i ∩ W) (fun i _ ↦ hm i)).subset fun z hz ↦ ?_
  obtain ⟨i, hi'⟩ := mem_iUnion.mp (hsub hz)
  exact mem_iUnion₂.mpr ⟨i, ⟨z, hi', hz⟩, hi', hz.1⟩

/-- The topology defined by either part of a partitionable family has α₄. -/
theorem four (h : Pair A B) : @Space .four ℕ (topology A) := by
  let := topology A
  constructor
  intro x s hs _
  by_cases hx : x = 0
  · subst x
    obtain ⟨Y, hy, hi, ha, hc⟩ := transversal h s (fun i ↦ (hs i).2.1)
      (fun i ↦ (converges_iff _ _).mp (hs i).2.2)
    exact ⟨Y, hy, to_countable _, hi, (converges_iff _ _).mpr ha, hc⟩
  have ho : IsOpen {x} := fun hz ↦ (hx (Eq.symm hz)).elim
  exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton x))).elim

/-- Distinct members of the other family cannot be captured infinitely often. -/
theorem not_three (h : Pair A B) : ¬@Space .three ℕ (topology A) := by
  let f := h.many.natEmbedding _
  let s (i) := (f i).val
  have hi : Injective s := fun _ _ h' ↦ f.injective (Subtype.ext h')
  intro h'
  obtain ⟨Y, _, _, _, hy, hc⟩ := h'.out 0 s (fun i ↦
    ⟨to_countable _, h.infinite _ (f i).property,
      (converges_iff _ _).mpr (h.orthogonal _ (f i).property)⟩) (by simp)
  apply hc
  exact ((h.right Y ((converges_iff _ _).mp hy)).preimage hi.injOn).subset
    fun i h'' ↦ ⟨(f i).property, h''⟩

/-- Orthogonal families with the stated trace property give a separation. -/
theorem separation (h : Pair A B) :
    ∃ (X : Type) (_ : TopologicalSpace X), Space .four X ∧ ¬Space .three X :=
  ⟨ℕ, topology A, four h, not_three h⟩

open CardinalCharacteristics

/-- The family fails to be maximal on every subset where its traces form an
infinite family. -/
def NowhereMAD (A : Set (Set ℕ)) : Prop :=
  ∀ X, (trace A X).Infinite → ∃ Y ⊆ X, Y.Infinite ∧ Avoids A Y

private theorem unextendible (h : IsMADFamily A) {Y : Set ℕ} (hy : Y.Infinite)
    (ha : Avoids A Y) : False := by
  have had : CardinalCharacteristics.IsAlmostDisjointFamily (insert Y A) := by
    constructor
    · rintro _ (rfl | ht)
      · exact hy
      exact h.2.1.1 _ ht
    rintro a (rfl | ha') b (rfl | hb') hne
    · exact (hne rfl).elim
    · exact ha _ hb'
    · simpa only [CardinalCharacteristics.AlmostDisjoint, inter_comm b a] using ha _ ha'
    exact h.2.1.2 _ ha' _ hb' hne
  have he := h.2.2 _ had (subset_insert _ _)
  have hm : Y ∈ A := he ▸ mem_insert _ _
  exact hy (by simpa only [inter_self] using ha _ hm)

/-- A split of a maximal almost disjoint family into nowhere maximal halves satisfies
the trace criterion. -/
theorem pair_of_partition (h : IsMADFamily (A ∪ B)) (hd : Disjoint A B)
    (ha : NowhereMAD A) (hb : NowhereMAD B) (hi : B.Infinite) : Pair A B := by
  refine ⟨hi, fun _ h' ↦ h.2.1.1 _ (Or.inr h'), ?_, ?_, ?_⟩
  · intro b hB a hA
    exact h.2.1.2 _ (Or.inr hB) _ (Or.inl hA) (fun he ↦ disjoint_left.mp hd hA (he ▸ hB))
  · intro X hX
    by_contra hbad
    obtain ⟨Y, hy, hy', hY⟩ := ha X hbad
    apply unextendible h hy'
    rintro a (hA | hB)
    · exact hY _ hA
    exact (hX _ hB).subset (inter_subset_inter hy Subset.rfl)
  intro X hX
  by_contra hbad
  obtain ⟨Y, hy, hy', hY⟩ := hb X hbad
  apply unextendible h hy'
  rintro a (hA | hB)
  · exact (hX _ hA).subset (inter_subset_inter hy Subset.rfl)
  exact hY _ hB

end TopologyByExample.Alpha.Orthogonal
