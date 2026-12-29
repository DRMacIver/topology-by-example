/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerProduct
public import TopologyByExample.Theorems.UniverseProperties.CompactConcentration
import TopologyByExample.Theorems.UniverseProperties.ConcentratedDiagonal
import TopologyByExample.Theorems.FreeSelectionWords
import TopologyByExample.Theorems.LeafBundle006

/-!
# Separating two Menger sets by a compact cover

Assume `𝔡 = 𝔠`. If Menger spaces have Menger products, any two disjoint Menger subspaces of
a compact metrizable space admit a cover of the space by fewer than `𝔡` compact sets, each
missing at least one of the subspaces.

Suppose there is no such cover. Enlarge each set by taking its product with the binary
matrices having an empty row. Enumerate the compact sets missing one enlarged set, and at
each stage choose a point outside the compact sets so far, whose matrix is the graph of a
function above a prescribed target. First choose the other coordinate by avoiding projections
of the compact sets restricted to matrices with an empty row. The fibres there have uniform
bounds on the first hit in each row. A graph escaping these bounds gives the required point.

The chosen points concentrate on each enlarged set. Adjoining them gives two Menger spaces,
but their intersection codes a dominating family and prevents their product from being Menger.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace

namespace TopologyByExample.CoverGames

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X]

/-- Every two disjoint Menger subspaces of a compact metrizable space admit a cover of the
ambient space by fewer than `𝔡` compact sets, each missing at least one of the subspaces. -/
@[expose] def MengerCompactSeparation : Prop :=
  ∀ (P : Type) [TopologicalSpace P] [CompactSpace P] [MetrizableSpace P] (A B : Set P),
    Wins .point .fin .sequence A → Wins .point .fin .sequence B → Disjoint A B →
      ∃ (κ : Type) (L : κ → Set P), #κ < dominatingNumber ∧
        (∀ i, IsCompact (L i) ∧ (Disjoint (L i) A ∨ Disjoint (L i) B)) ∧ ∀ x, ∃ i, x ∈ L i

/-- In a separating compact cover, the members missing the second set cover the first. -/
theorem MengerCompactSeparation.exists_hull [CompactSpace X] [MetrizableSpace X]
    (hs : MengerCompactSeparation) {A B : Set X} (hA : Wins .point .fin .sequence A)
    (hB : Wins .point .fin .sequence B) (hd : Disjoint A B) :
    ∃ (κ : Type) (L : κ → Set X), #κ < dominatingNumber ∧
      (∀ i, IsCompact (L i) ∧ Disjoint (L i) B) ∧ ∀ x ∈ A, ∃ i, x ∈ L i := by
  obtain ⟨ι, K, hi, hK, hc⟩ := hs X A B hA hB hd
  let I := {i | Disjoint (K i) B}
  refine ⟨I, fun i ↦ K i.val, (mk_set_le I).trans_lt hi, fun i ↦
    ⟨(hK _).1, i.property⟩, fun x hx ↦ ?_⟩
  obtain ⟨i, h⟩ := hc x
  exact ⟨⟨i, (hK i).2.resolve_left fun hd ↦ disjoint_left.mp hd h hx⟩, h⟩

private theorem compact_list [T2Space X] [SecondCountableTopology X]
    (hd : dominatingNumber = 𝔠) (A B : Set X) :
    ∃ K : DominatingIndex → Set X, (∀ i, IsCompact (K i) ∧
      (Disjoint (K i) A ∨ Disjoint (K i) B)) ∧
      ∀ L, IsCompact L → (Disjoint L A ∨ Disjoint L B) → L ∈ range K := by
  classical
  let S := {K : Set X | IsCompact K ∧ (Disjoint K A ∨ Disjoint K B)}
  let t (K : S) : Set (countableBasis X) := {U | U.val ⊆ K.valᶜ}
  have ht : Function.Injective t := by
    have sub {K L : S} (h : t K ⊆ t L) : K.valᶜ ⊆ L.valᶜ := by
      intro x hx
      obtain ⟨U, hU, hxU, hUK⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
        hx K.property.1.isClosed.isOpen_compl
      exact h (show (⟨U, hU⟩ : countableBasis X) ∈ t K from hUK) hxU
    intro K L h
    exact Subtype.ext (compl_injective (Subset.antisymm (sub h.subset) (sub h.symm.subset)))
  have hle : #S ≤ #DominatingIndex := by
    refine (mk_le_of_injective ht).trans ?_
    rw [mk_set, cardinal_dominatingIndex, hd, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero (mk_le_aleph0_iff.mpr (countable_countableBasis X))
  obtain ⟨e⟩ := (le_def _ _).mp hle
  have : Nonempty S := ⟨⟨∅, isCompact_empty, Or.inl (empty_disjoint _)⟩⟩
  refine ⟨fun i ↦ (Function.invFun e i).val, fun i ↦ (Function.invFun e i).property,
    fun L hL h ↦ ⟨e ⟨L, hL, h⟩, ?_⟩⟩
  simp only [Function.leftInverse_invFun e.injective _]

private abbrev MatrixSpace := ℕ × ℕ → Bool

private def blank (n : ℕ) : Set MatrixSpace := {z | ∀ k, z (n, k) = false}

private theorem closed_blank (n : ℕ) : IsClosed (blank n) := by
  simp only [blank, ofPred_forall]
  exact isClosed_iInter fun k ↦ isClosed_eq (continuous_apply (n, k)) continuous_const

private def expand (A : Set X) : Set (X × MatrixSpace) := A ×ˢ ⋃ n, blank n

private theorem small_prod_nat {ι : Type} (hi : #ι < dominatingNumber) :
    #(ι × ℕ) < dominatingNumber := by
  rw [mk_prod, lift_id, lift_id, mk_nat]
  exact mul_lt_of_lt aleph0_lt_dominatingNumber.le hi aleph0_lt_dominatingNumber

private theorem avoid_fibres {κ : Type} (hκ : #κ < dominatingNumber)
    {K : κ → Set (X × MatrixSpace)} (hK : ∀ i, IsClosed (K i)) (x : X)
    (hx : ∀ i n, ∀ z ∈ blank n, (x, z) ∉ K i) (g : ℕ → ℕ) :
    ∃ f : ℕ → ℕ, (∀ n, g n ≤ f n) ∧ ∀ i, (x, graphMatrix f) ∉ K i := by
  let F (i : κ) : Set MatrixSpace := {z | (x, z) ∈ K i}
  have hF (i : κ) : IsCompact (F i) :=
    ((hK i).preimage (continuous_const.prodMk continuous_id)).isCompact
  let U (p : ℕ × ℕ) : Set MatrixSpace := {z | z p = true}
  have ho (p) : IsOpen (U p) :=
    (isOpen_discrete ({true} : Set Bool)).preimage (show Continuous (fun z : MatrixSpace ↦ z p)
      from continuous_apply p)
  have hc (i n) : ∀ z ∈ F i, ∃ k, z ∈ U (n, k) := by
    intro z hz
    by_contra h
    exact hx i n z (fun k ↦ Bool.eq_false_iff.mpr fun he ↦ h ⟨k, he⟩) hz
  choose f hf using fun i n ↦ bound_open_hits (hF i) (fun k ↦ U (n, k))
    (fun k ↦ ho (n, k)) (hc i n)
  obtain ⟨b, hb⟩ := exists_exceeding hκ f
  refine ⟨fun n ↦ max (g n) (b n), fun _ ↦ le_max_left .., fun i h ↦ ?_⟩
  obtain ⟨n, hn⟩ := hb i
  obtain ⟨k, hk, he⟩ := hf i n _ h
  change decide (max (g n) (b n) = k) = true at he
  exact hn.not_ge ((le_max_right _ _).trans ((of_decide_eq_true he).le.trans hk))

private theorem avoid_previous {A B : Set X}
    (h : ¬∃ (ι : Type) (L : ι → Set X), #ι < dominatingNumber ∧
      (∀ i, IsCompact (L i) ∧ (Disjoint (L i) A ∨ Disjoint (L i) B)) ∧ ∀ x, ∃ i, x ∈ L i)
    [T2Space X] {κ : Type} (hκ : #κ < dominatingNumber) {K : κ → Set (X × MatrixSpace)}
    (hK : ∀ i, IsCompact (K i) ∧ (Disjoint (K i) (expand A) ∨ Disjoint (K i) (expand B)))
    (g : ℕ → ℕ) :
    ∃ x : X, ∃ f : ℕ → ℕ, (∀ n, g n ≤ f n) ∧ ∀ i, (x, graphMatrix f) ∉ K i := by
  let L (p : κ × ℕ) := Prod.fst '' (K p.1 ∩ Prod.snd ⁻¹' blank p.2)
  have hL (p : κ × ℕ) : IsCompact (L p) ∧ (Disjoint (L p) A ∨ Disjoint (L p) B) := by
    have dis {S : Set X} (h : Disjoint (K p.1) (expand S)) : Disjoint (L p) S := by
      refine disjoint_left.mpr ?_
      rintro _ ⟨z, ⟨hz, hb⟩, rfl⟩ hx
      exact disjoint_left.mp h hz ⟨hx, mem_iUnion.mpr ⟨p.2, hb⟩⟩
    exact ⟨((hK p.1).1.inter_right ((closed_blank _).preimage continuous_snd)).image
      continuous_fst, (hK p.1).2.imp dis dis⟩
  have hmiss : ¬∀ x, ∃ p, x ∈ L p := fun hc ↦ h ⟨_, L, small_prod_nat hκ, hL, hc⟩
  push Not at hmiss
  obtain ⟨x, hx⟩ := hmiss
  exact ⟨x, avoid_fibres hκ (fun i ↦ (hK i).1.isClosed) x
    (fun i n z hz h ↦ hx (i, n) ⟨(x, z), ⟨h, hz⟩, rfl⟩) g⟩

private theorem menger_expand {A : Set X} (hA : Wins .point .fin .sequence A) :
    Wins .point .fin .sequence (expand A) := by
  let f (i : ℕ) (p : A × blank i) : expand A :=
    ⟨(p.1.val, p.2.val), p.1.property, mem_iUnion.mpr ⟨i, p.2.property⟩⟩
  refine point_selection_of_iUnion_range f ?_ ?_ ?_
  · intro i
    exact Continuous.subtype_mk
      ((continuous_subtypeVal.comp continuous_fst).prodMk
        (continuous_subtypeVal.comp continuous_snd)) _
  · refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp p.property.2
    exact mem_iUnion.mpr ⟨i, (⟨_, p.property.1⟩, ⟨_, hi⟩), rfl⟩
  intro i
  have : CompactSpace (blank i) := isCompact_iff_compactSpace.mp (closed_blank i).isCompact
  exact SatX3.wins_prod_compact hA

private theorem menger_enlargement [CompactSpace X] [SecondCountableTopology X]
    {A : Set X} (hA : Wins .point .fin .sequence A)
    {z : DominatingIndex → X × MatrixSpace}
    (h : ∀ L, IsCompact L → Disjoint L (expand A) → ∃ a, ∀ b ≥ a, z b ∉ L) :
    Wins .point .fin .sequence ↥(expand A ∪ range z) := by
  refine menger_of_concentration (menger_expand hA) ?_
  intro U ho hu
  obtain ⟨a, ha⟩ := h Uᶜ ho.isClosed_compl.isCompact
    (disjoint_left.mpr fun x hx he ↦ hx (hu he))
  have hsub : range z \ U ⊆ z '' Iio a := by
    rintro _ ⟨⟨b, rfl⟩, hb⟩
    exact ⟨b, lt_of_not_ge fun hge ↦ ha b hge hb, rfl⟩
  exact (mk_le_mk_of_subset hsub).trans_lt
    (mk_image_le.trans_lt (cardinal_initial_dominatingIndex a))

/-- With `𝔡 = 𝔠`, Menger productivity gives compact separation of disjoint Menger subspaces. -/
theorem MengerProductive.compactSeparation (hm : MengerProductive) (hd : dominatingNumber = 𝔠) :
    MengerCompactSeparation := by
  classical
  intro X _ _ _ P Q hP hQ hpq
  by_contra h
  let A := expand P
  let B := expand Q
  obtain ⟨K, hK, hL⟩ := compact_list hd A B
  obtain ⟨g, hg⟩ := exists_indexed_dominating
  choose x f hf havoid using fun i ↦ avoid_previous h (cardinal_closed_initial_dominatingIndex i)
    (fun j ↦ hK j.val) (g i)
  let z (i : DominatingIndex) := (x i, graphMatrix (f i))
  have htail (L : Set (X × MatrixSpace)) (hc : IsCompact L)
      (he : Disjoint L A ∨ Disjoint L B) : ∃ a, ∀ b ≥ a, z b ∉ L := by
    obtain ⟨a, rfl⟩ := hL L hc he
    exact ⟨a, fun b hb ↦ havoid b ⟨a, hb⟩⟩
  have hA := menger_enlargement hP (fun L hc he ↦ htail L hc (Or.inl he))
  have hB := menger_enlargement hQ (fun L hc he ↦ htail L hc (Or.inr he))
  refine not_menger_product_of_graphs ?_ ?_ (hm.product hA hB)
  · intro y hy hz
    have hr : y ∈ range z := by
      by_contra hn
      exact disjoint_left.mp hpq (hy.resolve_right hn).1 (hz.resolve_right hn).1
    obtain ⟨i, rfl⟩ := hr
    exact ⟨f i, rfl⟩
  · intro b
    obtain ⟨_, ⟨i, rfl⟩, hbi⟩ := hg b
    exact ⟨z i, Or.inr (mem_range_self i), Or.inr (mem_range_self i), f i, rfl,
      hbi.trans (Eventually.of_forall (hf i))⟩

/-- With `𝔡 = 𝔠`, Menger productivity gives a cover by fewer than `𝔡` compact sets separating
any two disjoint unions of fewer than `𝔡` compact sets in a compact metrizable space. -/
theorem MengerProductive.exists_separating_compacts [CompactSpace X] [MetrizableSpace X]
    (hm : MengerProductive) (hd : dominatingNumber = 𝔠) {ι : Type}
    (hi : #ι < dominatingNumber) {P Q : ι → Set X}
    (hP : ∀ i, IsCompact (P i)) (hQ : ∀ i, IsCompact (Q i))
    (hpq : Disjoint (⋃ i, P i) (⋃ i, Q i)) :
    ∃ (κ : Type) (L : κ → Set X), #κ < dominatingNumber ∧
      (∀ i, IsCompact (L i) ∧ (Disjoint (L i) (⋃ j, P j) ∨ Disjoint (L i) (⋃ j, Q j))) ∧
      ∀ x, ∃ i, x ∈ L i :=
  hm.compactSeparation hd X _ _ (menger_of_small_compact_union hi hP)
    (menger_of_small_compact_union hi hQ) hpq

end TopologyByExample.CoverGames
