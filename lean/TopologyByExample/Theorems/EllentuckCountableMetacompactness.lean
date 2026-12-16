/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Data.Finset.Preimage
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Nat
import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Spaces.Ellentuck
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.SparseTwin044

/-!
# `TopologyByExample.Theorems.EllentuckCountableMetacompactness`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.EllentuckVanDouwen
section _Consolidated_001

/-!
# The Ellentuck space and van Douwen's space Ω

Each space embeds as a closed subspace of the other. In particular, their
countable metacompactness questions are equivalent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- Van Douwen's Ω consists of all subsets of the natural numbers. -/
def VanDouwenOmega := Set ℕ

namespace VanDouwenOmega

/-- The subset represented by a point of Ω. -/
def val (A : VanDouwenOmega) : Set ℕ := A

/-- Retain all even numbers and record the complement of the argument on the odd numbers. -/
def toEllentuck (A : VanDouwenOmega) : Ellentuck := Ellentuck.code (val A)ᶜ

instance : TopologicalSpace VanDouwenOmega := .induced toEllentuck inferInstance

/-- A basic neighbourhood consists of supersets that miss a specified finite set. -/
def basic (A : VanDouwenOmega) (s : Finset ℕ) : Set VanDouwenOmega :=
  {B | val A ⊆ val B ∧ (s : Set ℕ) ⊆ (val B)ᶜ}

private def odd (n : ℕ) : ℕ := 2 * n + 1

private theorem odd_injective : Function.Injective odd := by
  intro a b h
  unfold odd at h
  omega

private theorem code_subset_iff {A B : Set ℕ} :
    Ellentuck.val (Ellentuck.code A) ⊆ Ellentuck.val (Ellentuck.code B) ↔ A ⊆ B := by
  constructor
  · intro h n hn
    exact (Ellentuck.odd_mem_code B n).mp (h ((Ellentuck.odd_mem_code A n).mpr hn))
  · intro h
    exact union_subset_union_right _ (image_mono h)

private theorem stem_subset_iff {s : Finset ℕ} {A : Set ℕ} :
    (s : Set ℕ) ⊆ Ellentuck.val (Ellentuck.code A) ↔
      (s.preimage odd odd_injective.injOn : Set ℕ) ⊆ A := by
  constructor
  · intro h n hn
    exact (Ellentuck.odd_mem_code A n).mp (h ((Finset.mem_preimage (f := odd)).mp hn))
  · intro h k hk
    by_cases he : k % 2 = 0
    · exact Or.inl ⟨k / 2, by dsimp; omega⟩
    · have ho : odd (k / 2) = k := by unfold odd; omega
      rw [← ho]
      apply (Ellentuck.odd_mem_code A _).mpr
      apply h
      apply Finset.mem_preimage.mpr
      simpa only [ho, Finset.mem_coe] using hk

private theorem preimage_basic (A : VanDouwenOmega) (s : Finset ℕ) :
    toEllentuck ⁻¹' Ellentuck.basic s (Ellentuck.val (toEllentuck A)) =
      basic A (s.preimage odd odd_injective.injOn) := by
  ext B
  change (_ ∧ _) ↔ (_ ∧ _)
  unfold toEllentuck
  rw [stem_subset_iff, code_subset_iff, compl_subset_compl]
  exact and_comm

private theorem preimage_image_odd (s : Finset ℕ) :
    (s.image odd).preimage odd odd_injective.injOn = s := by
  ext k
  simp [odd_injective.eq_iff]

/-- The defining neighbourhoods of Ω allow every finite forbidden set disjoint from the point. -/
theorem hasBasis (A : VanDouwenOmega) :
    (𝓝 A).HasBasis (fun s : Finset ℕ ↦ (s : Set ℕ) ⊆ (val A)ᶜ) (basic A) := by
  rw [nhds_induced]
  have h := (Ellentuck.hasBasis (toEllentuck A)).comap toEllentuck
  constructor
  intro U
  rw [h.mem_iff]
  constructor
  · rintro ⟨s, hs, hU⟩
    exact ⟨_, stem_subset_iff.mp hs, (preimage_basic A s) ▸ hU⟩
  · rintro ⟨s, hs, hU⟩
    refine ⟨s.image odd, stem_subset_iff.mpr ?_, ?_⟩
    · simpa only [preimage_image_odd] using hs
    · simpa only [preimage_basic, preimage_image_odd] using hU

private theorem range_toEllentuck :
    range toEllentuck = {B | range (fun n : ℕ ↦ 2 * n) ⊆ Ellentuck.val B} := by
  ext B
  constructor
  · rintro ⟨A, rfl⟩
    exact subset_union_left
  · intro hB
    let D : Set ℕ := odd ⁻¹' Ellentuck.val B
    refine ⟨(Dᶜ : Set ℕ), Ellentuck.val_injective ?_⟩
    change Ellentuck.val (Ellentuck.code Dᶜᶜ) = Ellentuck.val B
    rw [compl_compl]
    apply subset_antisymm (union_subset hB (image_preimage_subset _ _))
    intro k hk
    by_cases he : k % 2 = 0
    · exact Or.inl ⟨k / 2, by dsimp; omega⟩
    · have ho : odd (k / 2) = k := by unfold odd; omega
      exact Or.inr ⟨k / 2, show odd (k / 2) ∈ Ellentuck.val B by simpa only [ho] using hk, ho⟩

/-- The copy of Ω in the Ellentuck space consists of the sets containing all even numbers. -/
theorem isClosedEmbedding_toEllentuck : IsClosedEmbedding toEllentuck := by
  refine ⟨⟨⟨rfl⟩, fun A B h ↦ ?_⟩, ?_⟩
  · change val A = val B
    exact compl_injective (Ellentuck.code_injective h)
  · rw [range_toEllentuck, ← isOpen_compl_iff]
    intro B hB
    exact ⟨∅, by simp, fun C hC h ↦ hB (h.trans hC.2)⟩

/-- Complement embeds the Ellentuck space into Ω. -/
def ofEllentuck (B : Ellentuck) : VanDouwenOmega := ((Ellentuck.val B)ᶜ : Set ℕ)

private theorem preimage_basic_ofEllentuck (B : Ellentuck) (s : Finset ℕ) :
    ofEllentuck ⁻¹' basic (ofEllentuck B) s = Ellentuck.basic s (Ellentuck.val B) := by
  ext C
  change ((Ellentuck.val B)ᶜ ⊆ (Ellentuck.val C)ᶜ ∧ (s : Set ℕ) ⊆ (Ellentuck.val C)ᶜᶜ) ↔ (_ ∧ _)
  rw [compl_compl, compl_subset_compl]
  exact and_comm

private theorem range_ofEllentuck :
    range ofEllentuck = {A | (val A)ᶜ.Infinite} := by
  ext A
  constructor
  · rintro ⟨B, rfl⟩
    change (Ellentuck.val B)ᶜᶜ.Infinite
    simpa only [compl_compl] using Ellentuck.infinite_val B
  · intro hA
    refine ⟨⟨(val A)ᶜ, hA⟩, ?_⟩
    exact compl_compl (val A)

/-- The copy of the Ellentuck space in Ω consists of the points with infinite complement. -/
theorem isClosedEmbedding_ofEllentuck : IsClosedEmbedding ofEllentuck := by
  refine ⟨⟨isInducing_iff_nhds.mpr fun B ↦ ?_,
    fun _ _ h ↦ Ellentuck.val_injective (compl_injective h)⟩, ?_⟩
  · apply (Ellentuck.hasBasis B).eq_of_same_basis
    have h := (hasBasis (ofEllentuck B)).comap ofEllentuck
    simp only [preimage_basic_ofEllentuck] at h
    simpa only [ofEllentuck, val, compl_compl] using h
  · rw [range_ofEllentuck, ← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro A hA
    have hF : (val A)ᶜ.Finite := not_infinite.mp hA
    apply (hasBasis A).mem_iff.mpr
    refine ⟨∅, by simp, fun B hB ↦ ?_⟩
    exact fun h ↦ hF.not_infinite (h.mono (compl_subset_compl.mpr hB.1))

/-- The Ellentuck space is countably metacompact if and only if van Douwen's Ω is. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace Ellentuck ↔ CountablyMetacompactSpace VanDouwenOmega :=
  ⟨fun _ ↦ isClosedEmbedding_toEllentuck.countablyMetacompactSpace,
    fun _ ↦ isClosedEmbedding_ofEllentuck.countablyMetacompactSpace⟩

end VanDouwenOmega
end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.EllentuckCountableMetacompactness
section _Consolidated_002

/-!
# The Ellentuck space is not countably metacompact

The Ellentuck space, and hence van Douwen's space `Ω`, is not countably metacompact.

Identify the natural numbers with pairs. Label graphs by natural numbers so
that every colour is nonmeagre in Baire space and changing finitely many
values cannot change the label. Partial graphs containing a tail of a graph
of label at least n form a closed set F n. Their intersection is empty.

Given open supersets U n of F n, we grow a finite stem inside a shrinking
reservoir. For each stage, stem and cutoff we fix a finite block witnessing
openness for a nonmeagre set of graphs. We keep infinitely many blocks
available for every stage and stem. This is possible because a generic graph
matches infinitely many of any one of these sequences of available blocks.
The union of the stems then belongs to every U n.

## Main results

* `TopologyByExample.EllentuckCountableMetacompactness.eventually_infinite_matches`: along any
  infinite set of indices, a residual set of functions `ℕ → ℕ` matches infinitely many
  prescribed finite blocks.
* `TopologyByExample.EllentuckCountableMetacompactness.exists_nonmeagre_colours`: Baire space has
  countably many nonmeagre colours separated by eventual equality.
* `TopologyByExample.EllentuckCountableMetacompactness.exists_closed_partial_graphs`: the
  corresponding decreasing closed sets of partial graphs in the Ellentuck space.
* `TopologyByExample.Ellentuck.not_countablyMetacompactSpace`
* `TopologyByExample.VanDouwenOmega.not_countablyMetacompactSpace`

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample

namespace EllentuckCountableMetacompactness

/-! ### Matching infinitely many finite blocks in Baire space -/

/-- Along any fixed infinite set of indices, a residual set of functions matches
infinitely many prescribed blocks. The blocks may overlap. -/
public theorem eventually_infinite_matches (T : ℕ → Finset ℕ) (low : ∀ i j, j ∈ T i → i ≤ j)
    (b : ℕ → ℕ → ℕ) (s : Set ℕ) (hs : s.Infinite) :
    ∀ᶠ f : ℕ → ℕ in residual (ℕ → ℕ), {i | i ∈ s ∧ ∀ j ∈ T i, f j = b i j}.Infinite := by
  simp only [Set.infinite_iff_exists_gt, mem_ofPred_eq, eventually_countable_forall]
  intro n
  apply residual_of_dense_open
  · rw [isOpen_pi_iff]
    rintro f ⟨i, ⟨hi, hf⟩, hn⟩
    refine ⟨T i, fun j ↦ {b i j}, fun j hj ↦ ⟨isOpen_discrete _, hf j hj⟩, ?_⟩
    exact fun g hg ↦ ⟨i, ⟨hi, fun j hj ↦ hg j hj⟩, hn⟩
  · rw [dense_iff_inter_open]
    rintro U hU ⟨f, hf⟩
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hU f hf
    obtain ⟨i, hi, hlarge⟩ := hs.exists_gt (max n (I.sup id))
    refine ⟨fun j ↦ if i ≤ j then b i j else f j, hsub ?_,
      i, ⟨hi, fun j hj ↦ ite_eq_left (low i j hj)⟩, (le_max_left _ _).trans_lt hlarge⟩
    intro j hj
    have hj' : j < i := (Finset.le_sup (f := id) hj).trans_lt
      ((le_max_right _ _).trans_lt hlarge)
    simpa only [ite_eq_right hj'.not_ge] using (hu j hj).2

/-! ### Closed families of partial graphs in the Ellentuck space -/

private def singleValued (A : Ellentuck) : Prop :=
  ∀ i j k, Nat.pair i j ∈ Ellentuck.val A → Nat.pair i k ∈ Ellentuck.val A → j = k

/-- A partial graph can contain tails of graphs with at most one label. Taking only
labels at least n therefore gives decreasing closed sets with empty intersection. -/
public theorem exists_closed_partial_graphs (C : ℕ → Set (ℕ → ℕ))
    (hC : ∀ n m f g, f ∈ C n → g ∈ C m → (∀ᶠ i in atTop, f i = g i) → n = m) :
    ∃ F : ℕ → Set Ellentuck, (∀ n, IsClosed (F n)) ∧ Antitone F ∧ (⋂ n, F n) = ∅ ∧
      ∀ n f, f ∈ C n → ∀ A : Ellentuck,
        (∀ᶠ i in atTop, Nat.pair i (f i) ∈ Ellentuck.val A) →
        (∀ i j k, Nat.pair i j ∈ Ellentuck.val A → Nat.pair i k ∈ Ellentuck.val A → j = k) →
        A ∈ F n := by
  let F (n : ℕ) : Set Ellentuck := {A | singleValued A ∧
    ∃ m ≥ n, ∃ f ∈ C m, ∀ᶠ i in atTop, Nat.pair i (f i) ∈ Ellentuck.val A}
  refine ⟨F, ?_, ?_, ?_, fun n f hf A hA h ↦ ⟨h, n, le_rfl, f, hf, hA⟩⟩
  · intro n
    apply isOpen_compl_iff.mp
    intro A hA
    by_cases ha : singleValued A
    · refine ⟨∅, by simp, ?_⟩
      rintro B hB ⟨_, m, hm, f, hf, htail⟩
      exact hA ⟨ha, m, hm, f, hf, htail.mono (fun _ hi ↦ hB.2 hi)⟩
    · unfold singleValued at ha
      push Not at ha
      obtain ⟨i, j, k, hj, hk, hne⟩ := ha
      refine ⟨{Nat.pair i j, Nat.pair i k}, by simp [insert_subset_iff, hj, hk], ?_⟩
      intro B hB hmem
      exact hne (hmem.1 i j k (hB.1 (by simp)) (hB.1 (by simp)))
  · rintro n m hnm A ⟨hA, l, hl, hf⟩
    exact ⟨hA, l, hnm.trans hl, hf⟩
  · apply eq_empty_iff_forall_notMem.mpr
    intro A hA
    obtain ⟨ha, m, _, f, hf, ht⟩ := mem_iInter.mp hA 0
    obtain ⟨_, l, hl, g, hg, hu⟩ := mem_iInter.mp hA (m + 1)
    have he : m = l := hC m l f g hf hg (by
      filter_upwards [ht, hu] with i hi hj
      exact ha i _ _ hi hj)
    exact (Nat.lt_irrefl m) (he.symm ▸ hl)

/-! ### Nonmeagre colours invariant under finite changes -/

private def code : ℕ ≃ ℤ := Equiv.intEquivNat.symm

private def offsets : Setoid (ℕ → ℕ) where
  r f g := ∃ k : ℤ, ∀ᶠ i in atTop, code (f i) = code (g i) + k
  iseqv := by
    constructor
    · exact fun _ ↦ ⟨0, Eventually.of_forall fun _ ↦ (add_zero _).symm⟩
    · rintro f g ⟨k, hk⟩
      refine ⟨-k, ?_⟩
      filter_upwards [hk] with i hi
      omega
    · rintro f g h ⟨k, hk⟩ ⟨l, hl⟩
      refine ⟨l + k, ?_⟩
      filter_upwards [hk, hl] with i hi hj
      omega

private noncomputable def rep (f : ℕ → ℕ) := (Quotient.mk offsets f).out

private theorem rep_eq {f g : ℕ → ℕ} (k : ℤ)
    (h : ∀ᶠ i in atTop, code (f i) = code (g i) + k) : rep f = rep g :=
  congrArg Quotient.out (Quotient.sound (s := offsets) ⟨k, h⟩)

private def colour (k : ℤ) : Set (ℕ → ℕ) :=
  {f | ∀ᶠ i in atTop, code (f i) = code (rep f i) + k}

private noncomputable def shift (k : ℤ) : (ℕ → ℕ) ≃ₜ (ℕ → ℕ) :=
  Homeomorph.piCongrRight fun _ ↦
    Homeomorph.ofDiscrete ((code.trans (Equiv.addRight k)).trans code.symm)

private theorem nonmeagre (k : ℤ) : ¬ IsMeagre (colour k) := by
  intro hk
  have hall (j : ℤ) : IsMeagre (colour j) := by
    let e := shift (k - j)
    refine (hk.preimage_of_isOpenMap e.continuous e.isOpenMap).mono ?_
    intro f hf
    have he : ∀ᶠ i in atTop, code (e f i) = code (f i) + (k - j) :=
      Eventually.of_forall fun i ↦ code.apply_symm_apply (code (f i) + (k - j))
    change ∀ᶠ i in atTop, code (e f i) = code (rep (e f) i) + k
    rw [rep_eq _ he]
    change ∀ᶠ i in atTop, code (f i) = code (rep f i) + j at hf
    filter_upwards [he, hf] with i hi hj
    omega
  apply not_isMeagre_of_isOpen (isOpen_univ (X := ℕ → ℕ)) univ_nonempty
  refine (isMeagre_iUnion hall).mono fun f _ ↦ mem_iUnion.mpr ?_
  exact Quotient.exact (Quotient.out_eq (Quotient.mk offsets f)).symm

/-- Baire space has countably many nonmeagre colours separated by eventual equality. -/
public theorem exists_nonmeagre_colours :
    ∃ C : ℕ → Set (ℕ → ℕ), (∀ n, ¬ IsMeagre (C n)) ∧
      (∀ n m f g, f ∈ C n → g ∈ C m → (∀ᶠ i in atTop, f i = g i) → n = m) := by
  refine ⟨fun n ↦ colour (code n), fun n ↦ nonmeagre _, ?_⟩
  intro n m f g hf hg h
  have hr : rep f = rep g := rep_eq 0 (h.mono fun _ hi ↦ by simp [hi])
  change ∀ᶠ i in atTop, code (f i) = code (rep f i) + code n at hf
  change ∀ᶠ i in atTop, code (g i) = code (rep g i) + code m at hg
  obtain ⟨i, hi, hj, he⟩ := (hf.and (hg.and h)).exists
  rw [he, hr, hj] at hi
  exact code.injective (add_left_cancel hi.symm)

/-! ### Growing a stem inside every enlargement -/

private def tail (i : ℕ) (f : ℕ → ℕ) : Set ℕ :=
  {k | ∃ j ≥ i, Nat.pair j (f j) = k}

private def functional (s : Set ℕ) : Prop :=
  ∀ i j k, Nat.pair i j ∈ s → Nat.pair i k ∈ s → j = k

private def legal (p : Finset ℕ) (i : ℕ) : Prop :=
  functional ↑p ∧ ∀ k ∈ p, k < i

/-- The old stem and the new graph use disjoint sets of arguments. -/
private theorem extend {p : Finset ℕ} {i : ℕ} (hp : legal p i) (f : ℕ → ℕ) :
    functional (↑p ∪ tail i f) := by
  have ht (a b : ℕ) (h : Nat.pair a b ∈ tail i f) : i ≤ a ∧ f a = b := by
    obtain ⟨j, hj, he⟩ := h
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
    exact ⟨hj, rfl⟩
  have hs (a b : ℕ) (h : Nat.pair a b ∈ p) : a < i :=
    lt_of_le_of_lt (Nat.left_le_pair a b) (hp.2 _ h)
  rintro a b c (hb | hb) (hc | hc)
  · exact hp.1 _ _ _ hb hc
  · exact ((hs _ _ hb).not_ge (ht _ _ hc).1).elim
  · exact ((hs _ _ hc).not_ge (ht _ _ hb).1).elim
  · exact (ht _ _ hb).2.symm.trans (ht _ _ hc).2

private def good (U : Set Ellentuck) (p : Finset ℕ) (i : ℕ) (b : Finset ℕ)
    (f : ℕ → ℕ) : Prop :=
  b.Nonempty ∧ ↑b ⊆ tail i f ∧
    (legal p i → Ellentuck.basic (p ∪ b) (↑p ∪ tail i f) ⊆ U)

/-- Countably many choices of the witnessing block suffice to cover a colour. -/
private theorem findBlock (U : Set Ellentuck) (ho : IsOpen U)
    (C : Set (ℕ → ℕ)) (hc : ¬ IsMeagre C)
    (hu : ∀ f ∈ C, ∀ A : Ellentuck,
      (∀ᶠ j in atTop, Nat.pair j (f j) ∈ Ellentuck.val A) → functional (Ellentuck.val A) →
      A ∈ U) (p : Finset ℕ) (i : ℕ) :
    ∃ b, ¬ IsMeagre {f | good U p i b f} := by
  by_contra! h
  apply hc
  refine (isMeagre_iUnion h).mono fun f hf ↦ mem_iUnion.mpr ?_
  let a := Nat.pair i (f i)
  have ha : a ∈ tail i f := ⟨i, le_rfl, rfl⟩
  by_cases hp : legal p i
  · have hinf : (↑p ∪ tail i f : Set ℕ).Infinite := by
      rw [Set.infinite_iff_exists_gt]
      intro n
      let j := max i (n + 1)
      exact ⟨Nat.pair j (f j), .inr ⟨j, le_max_left _ _, rfl⟩,
        (le_max_right i (n + 1)).trans (Nat.left_le_pair j _)⟩
    let A : Ellentuck := ⟨_, hinf⟩
    have hA : A ∈ U := hu f hf A (by
      filter_upwards [eventually_ge_atTop i] with j hj
      exact .inr ⟨j, hj, rfl⟩) (extend hp f)
    obtain ⟨s, hs, hsu⟩ := ho A hA
    refine ⟨insert a (s \ p), Finset.insert_nonempty _ _, ?_, ?_⟩
    · intro k hk
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact ha
      obtain ⟨hks, hkp⟩ := Finset.mem_sdiff.mp hk
      exact (show k ∈ (↑p ∪ tail i f : Set ℕ) from hs hks).resolve_left hkp
    · intro _ y hy
      refine hsu ⟨fun k hk ↦ hy.1 ?_, hy.2⟩
      by_cases hkp : k ∈ p
      · exact Finset.mem_union_left _ hkp
      exact Finset.mem_union_right _ (Finset.mem_insert_of_mem
        (Finset.mem_sdiff.mpr ⟨hk, hkp⟩))
  · exact ⟨{a}, Finset.singleton_nonempty _, by simpa using ha, fun he ↦ (hp he).elim⟩

private abbrev Blocks := ℕ → Finset ℕ → ℕ → Finset ℕ

private def rich (B : Blocks) (S : Set ℕ) : Prop :=
  ∀ n p, {i | (B n p i : Set ℕ) ⊆ S}.Infinite

/-- A nonmeagre set meets each residual set. -/
private theorem pick {P Q : (ℕ → ℕ) → Prop} (h : ¬ IsMeagre {f | P f})
    (hq : ∀ᶠ f in residual (ℕ → ℕ), Q f) : ∃ f, P f ∧ Q f := by
  by_contra! h'
  apply h
  filter_upwards [hq] with f hf
  exact fun hp ↦ h' f hp hf

variable {B : Blocks} {U : ℕ → Set Ellentuck}

/-- Intersecting the reservoir with a generic graph preserves all the supplies of blocks. -/
private theorem preserve (hB : ∀ n p i, ¬ IsMeagre {f | good (U n) p i (B n p i) f})
    {S : Set ℕ} (hs : rich B S) (k : ℕ) :
    ∀ᶠ f in residual (ℕ → ℕ), rich B (S ∩ tail k f) := by
  unfold rich
  apply eventually_countable_forall.mpr
  intro n
  apply eventually_countable_forall.mpr
  intro p
  have hex (i : ℕ) : ∃ f, (B n p i : Set ℕ) ⊆ tail i f := by
    obtain ⟨f, hf, _⟩ := pick (hB n p i) (eventually_true _)
    exact ⟨f, hf.2.1⟩
  choose b hb using hex
  let T (i : ℕ) := (B n p i).image (fun a ↦ (Nat.unpair a).1)
  have low (i j : ℕ) (hj : j ∈ T i) : i ≤ j := by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hj
    obtain ⟨l, hl, rfl⟩ := hb i ha
    simpa using hl
  filter_upwards [eventually_infinite_matches T low b _ (hs n p)] with f hf
  rw [Set.infinite_iff_exists_gt]
  intro m
  obtain ⟨i, ⟨hi, he⟩, him⟩ := hf.exists_gt (max k m)
  refine ⟨i, ?_, lt_of_le_of_lt (le_max_right _ _) him⟩
  intro a ha
  refine ⟨hi ha, ?_⟩
  obtain ⟨j, hj, rfl⟩ := hb i ha
  have hjT : j ∈ T i := Finset.mem_image.mpr ⟨_, ha, by simp⟩
  exact ⟨j, (le_max_left _ _).trans (him.le.trans hj), by rw [he j hjT]⟩

private structure State (B : Blocks) where
  p : Finset ℕ
  S : Set ℕ
  graph : functional ↑p
  sub : ↑p ⊆ S
  supply : rich B S

/-- Extend the stem past n, keeping its whole basic neighbourhood inside U n. -/
private theorem step (hB : ∀ n p i, ¬ IsMeagre {f | good (U n) p i (B n p i) f})
    (n : ℕ) (a : State B) :
    ∃ b : State B, a.p ⊆ b.p ∧ b.S ⊆ a.S ∧ (∃ m ∈ b.p, n < m) ∧
      Ellentuck.basic b.p b.S ⊆ U n := by
  obtain ⟨k, hk⟩ := a.p.finite_toSet.bddAbove
  obtain ⟨i, hi, hin⟩ := (a.supply n a.p).exists_gt (max k n)
  have hp : legal a.p i :=
    ⟨a.graph, fun m hm ↦ lt_of_le_of_lt ((hk hm).trans (le_max_left _ _)) hin⟩
  obtain ⟨f, ⟨hne, htail, hu⟩, hf⟩ := pick (hB n a.p i) (preserve hB a.supply i)
  let q := a.p ∪ B n a.p i
  let D : Set ℕ := ↑a.p ∪ tail i f
  have hq : ↑q ⊆ D := by
    simp only [q, Finset.coe_union]
    exact union_subset_union_right _ htail
  have hs : ↑q ⊆ a.S ∩ D := by
    apply subset_inter _ hq
    simp only [q, Finset.coe_union]
    exact union_subset a.sub hi
  have hr : rich B (a.S ∩ D) := fun l p ↦
    Set.Infinite.mono (fun _ ht m hm ↦ ⟨(ht hm).1, .inr (ht hm).2⟩) (hf l p)
  have hg : functional ↑q := fun l j m hj hm ↦ extend hp f l j m (hq hj) (hq hm)
  refine ⟨⟨q, a.S ∩ D, hg, hs, hr⟩, Finset.subset_union_left, inter_subset_left, ?_, ?_⟩
  · obtain ⟨m, hm⟩ := hne
    refine ⟨m, Finset.mem_union_right _ hm, ?_⟩
    obtain ⟨j, hj, rfl⟩ := htail hm
    exact lt_of_lt_of_le (lt_of_le_of_lt (le_max_right _ _) hin)
      (hj.trans (Nat.left_le_pair _ _))
  · intro y hy
    exact hu hp ⟨hy.1, hy.2.trans inter_subset_right⟩

/-- The increasing union is infinite and lies inside every chosen neighbourhood. -/
private theorem meet (hB : ∀ n p i, ¬ IsMeagre {f | good (U n) p i (B n p i) f}) :
    (⋂ n, U n).Nonempty := by
  choose next hnext using step hB
  let start : State B :=
    ⟨∅, univ, by simp [functional], subset_univ _, by simp [rich, Set.infinite_univ]⟩
  let u : ℕ → State B := Nat.rec start next
  have hm : Monotone (fun n ↦ (u n).p) :=
    monotone_nat_of_le_succ fun n ↦ (hnext n (u n)).1
  have ha : Antitone (fun n ↦ (u n).S) :=
    antitone_nat_of_succ_le fun n ↦ (hnext n (u n)).2.1
  let Y : Set ℕ := ⋃ n, ((u n).p : Set ℕ)
  have hi : Y.Infinite := by
    rw [Set.infinite_iff_exists_gt]
    intro n
    obtain ⟨m, hm', hmn⟩ := (hnext n (u n)).2.2.1
    exact ⟨m, mem_iUnion.mpr ⟨n + 1, hm'⟩, hmn⟩
  have hs (i : ℕ) : Y ⊆ (u i).S := by
    apply iUnion_subset
    intro j
    rcases le_total i j with h | h
    · exact (u j).sub.trans (ha h)
    · exact (Finset.coe_subset.mpr (hm h)).trans (u i).sub
  refine ⟨⟨Y, hi⟩, mem_iInter.mpr fun n ↦ (hnext n (u n)).2.2.2 ?_⟩
  exact ⟨subset_iUnion (fun j ↦ ((u j).p : Set ℕ)) (n + 1), hs (n + 1)⟩

end EllentuckCountableMetacompactness

open EllentuckCountableMetacompactness in
/-- The Ellentuck space is not countably metacompact. -/
public theorem Ellentuck.not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace Ellentuck := by
  intro _
  obtain ⟨C, hc, he⟩ := exists_nonmeagre_colours
  obtain ⟨F, hf, hm, hz, hg⟩ := exists_closed_partial_graphs C he
  obtain ⟨U, ho, hu, hem⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hf hm hz
  choose B hb using fun n ↦ findBlock (U n) (ho n) (C n) (hc n)
    (fun f hcf A ht ha ↦ hu n (hg n f hcf A ht ha))
  exact (meet hb).ne_empty hem

/-- Van Douwen's space `Ω` is not countably metacompact. -/
public theorem VanDouwenOmega.not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace VanDouwenOmega :=
  fun h ↦ Ellentuck.not_countablyMetacompactSpace
    (VanDouwenOmega.countablyMetacompactSpace_iff.mpr h)

end TopologyByExample

end _Consolidated_002
