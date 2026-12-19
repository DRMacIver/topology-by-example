/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
public import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# Second countability of closed Suslinian subsets

Suppose the ambient compactum admits monotone metrizable quotients saturating any countable
family of open sets. If a fixed closed subset fails second countability, we can choose one
nontrivial fibre inside it at each countable ordinal, requiring all later fibres to lie strictly
inside any earlier fibre they meet. The Suslinian hypothesis gives the countable chain
condition on the set of chosen fibres with the lower set topology. Under Martin's axiom
the principal lower sets then yield an uncountable strictly descending chain of closed sets,
contradicting hereditary Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Crossing

private theorem intersecting_subfamily {X : Type}
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1))
    (K : OmegaOne → Set X) (hne : ∀ i, (K i).Nonempty)
    (hnest : ∀ i j, (K i ∩ K j).Nonempty → K i ⊆ K j ∨ K j ⊆ K i)
    (hsmall : ∀ 𝒞 ⊆ range K, 𝒞.PairwiseDisjoint id → 𝒞.Countable) :
    ∃ I : Set OmegaOne, ¬ I.Countable ∧ ∀ i ∈ I, ∀ j ∈ I, (K i ∩ K j).Nonempty := by
  classical
  let := Topology.lowerSet (range K)
  have hccc : ∀ S : Set (Set (range K)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
    intro S hS hd
    choose p hp using fun U : S ↦ (hS U.val U.property).2
    let A (U : S) : Set X := (p U).val
    have hdis : ∀ U V : S, U ≠ V → Disjoint (A U) (A V) := by
      intro U V hne'
      by_contra hn
      have hu : IsLowerSet U.val := (hS _ U.property).1
      have hv : IsLowerSet V.val := (hS _ V.property).1
      obtain ⟨i, hi⟩ := (p U).property
      obtain ⟨j, hj⟩ := (p V).property
      have hcomp : p U ≤ p V ∨ p V ≤ p U := by
        change A U ⊆ A V ∨ A V ⊆ A U
        change K i = A U at hi
        change K j = A V at hj
        rw [← hi, ← hj]
        exact hnest _ _ (by rw [hi, hj]; exact not_disjoint_iff.mp hn)
      have hsep := disjoint_left.mp (hd U.property V.property (fun h ↦ hne' (Subtype.ext h)))
      rcases hcomp with h | h
      · exact hsep (hp U) (hv h (hp V))
      · exact hsep (hu h (hp U)) (hp V)
    have hAc : (range A).Countable := by
      apply hsmall _ (by rintro _ ⟨U, rfl⟩; exact (p U).property)
      rintro _ ⟨U, rfl⟩ _ ⟨V, rfl⟩ h
      exact hdis U V (fun e ↦ h (congrArg A e))
    have hinj : Function.Injective A := by
      intro U V h
      by_contra hne'
      have he : A U = ∅ := disjoint_self.mp (h.symm ▸ hdis U V hne' : Disjoint (A U) (A U))
      obtain ⟨i, hi⟩ := (p U).property
      exact (hne i).ne_empty (hi.trans he)
    exact countable_coe_iff.mp <| countable_univ_iff.mp <|
      countable_of_injective_of_countable_image hinj.injOn (by rwa [image_univ])
  let W (i : OmegaOne) : Set (range K) := Iic ⟨K i, mem_range_self i⟩
  obtain ⟨I, hI, hmeet⟩ := CompactHausdorff.maAlephOne_ccc_caliber_omegaOne_univ hMA hccc
    (W := W) (fun i ↦ IsLowerSet.Iic (⟨K i, mem_range_self i⟩ : range K))
    (fun _ ↦ nonempty_Iic)
  refine ⟨I, hI, fun i hi j hj ↦ ?_⟩
  obtain ⟨a, ha⟩ := hmeet {i, j} (by
    intro k hk
    simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hk
    rcases hk with rfl | rfl <;> assumption)
  have h₁ : a.val ⊆ K i := mem_iInter₂.mp ha i (by simp)
  have h₂ : a.val ⊆ K j := mem_iInter₂.mp ha j (by simp)
  obtain ⟨k, hk⟩ := a.property
  exact (hne k).mono (hk.subset.trans (subset_inter h₁ h₂))

private theorem no_strict_chain {X : Type} [TopologicalSpace X] [HereditarilyLindelofSpace X]
    (K : OmegaOne → Set X) (hc : ∀ i, IsClosed (K i))
    (I : Set OmegaOne) (hI : ¬ I.Countable)
    (hdec : ∀ i ∈ I, ∀ j ∈ I, i < j → K j ⊂ K i) : False := by
  obtain ⟨T, hTc, he⟩ := eq_closed_inter_countable (fun i : I ↦ K i.val) fun i ↦ hc i.val
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hTc.image Subtype.val)
  have hex (a : OmegaOne) : ∃ i ∈ I, a < i := by
    by_contra! h
    exact hI ((OmegaOne.countable_Iic a).mono fun i hi ↦ h i hi)
  obtain ⟨i, hi, hbi⟩ := hex b
  obtain ⟨j, hj, hij⟩ := hex i
  apply (hdec i hi j hj hij).2
  refine subset_trans ?_ (iInter_subset (fun k : I ↦ K k.val) ⟨j, hj⟩)
  rw [← he]
  exact subset_iInter₂ fun k hk ↦
    (hdec _ k.property _ hi (lt_of_le_of_lt (hb (mem_image_of_mem _ hk)) hbi)).1

variable {X : Type} [TopologicalSpace X]

private theorem thin_fibres [CompactSpace X] [T2Space X] {F : Set X}
    (hproj : ∀ 𝒜 : Set (Set X), 𝒜.Countable → (∀ U ∈ 𝒜, IsOpen U) →
      ∃ f : X → (ℕ → ℝ), Continuous f ∧ (∀ y, IsPreconnected (f ⁻¹' {y})) ∧
        ∀ U ∈ 𝒜, ∀ x z, f x = f z → x ∈ U → z ∈ U)
    (hF : IsClosed F) (hbad : ¬ SecondCountableTopology F) :
    ∃ K : OmegaOne → Set X,
      (∀ i, K i ⊆ F ∧ IsCompact (K i) ∧ IsConnected (K i) ∧ (K i).Nontrivial) ∧
      ∀ i j, i < j → (K i ∩ K j).Nonempty → K j ⊂ K i := by
  classical
  let L := {K : Set X // K ⊆ F ∧ IsCompact K ∧ IsConnected K ∧ K.Nontrivial}
  choose a ha using fun K : L ↦ K.property.2.2.1.nonempty
  have next (i : OmegaOne) (p : ∀ j < i, L) :
      ∃ Q : L, ∀ j (h : j < i), ((p j h).val ∩ Q.val).Nonempty → Q.val ⊂ (p j h).val := by
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    let A (j : Iio i) := (p j.val j.property).valᶜ
    let B (j : Iio i) := ({a (p j.val j.property)} : Set X)ᶜ
    let 𝒜 := insert Fᶜ (range A ∪ range B)
    have hcnt : 𝒜.Countable := ((countable_range A).union (countable_range B)).insert _
    have hop : ∀ U ∈ 𝒜, IsOpen U := by
      rintro U (rfl | (⟨j, rfl⟩ | ⟨j, rfl⟩))
      · exact hF.isOpen_compl
      · exact (p j.val j.property).property.2.1.isClosed.isOpen_compl
      · exact isClosed_singleton.isOpen_compl
    obtain ⟨f, hf, hp, hs⟩ := hproj 𝒜 hcnt hop
    have : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
    have hn : ¬ Function.Injective (fun x : F ↦ f x.val) := by
      intro h
      have he := (hf.comp continuous_subtypeVal).isClosedEmbedding h
      exact hbad he.isEmbedding.secondCountableTopology
    unfold Function.Injective at hn
    push Not at hn
    obtain ⟨x, y, he, hne⟩ := hn
    let C := f ⁻¹' {f x.val}
    have hnon : C.Nontrivial :=
      ⟨x.val, rfl, y.val, he.symm, fun h ↦ hne (Subtype.ext h)⟩
    have hc : IsCompact C := (isClosed_singleton.preimage hf).isCompact
    have hsub : ∀ D : Set X, Dᶜ ∈ 𝒜 → (D ∩ C).Nonempty → C ⊆ D := by
      rintro D hd ⟨z, hz, hz'⟩ w hw
      by_contra hn
      exact hs _ hd w z (Eq.trans hw (Eq.symm hz')) hn hz
    have hsF : C ⊆ F := hsub F (mem_insert _ _) ⟨x.val, x.property, rfl⟩
    refine ⟨⟨C, hsF, hc, ⟨hnon.nonempty, hp _⟩, hnon⟩, fun j hj hmeet ↦ ?_⟩
    have hA : A ⟨j, hj⟩ ∈ 𝒜 := mem_insert_of_mem _ (Or.inl (mem_range_self _))
    have hB : B ⟨j, hj⟩ ∈ 𝒜 := mem_insert_of_mem _ (Or.inr (mem_range_self _))
    refine ⟨hsub _ hA hmeet, fun h ↦ ?_⟩
    have hs' : C ⊆ {a (p j hj)} :=
      hsub _ hB ⟨a (p j hj), rfl, h (ha (p j hj))⟩
    exact hnon.not_subsingleton (subsingleton_of_subset_singleton hs')
  let step (i : OmegaOne) (p : ∀ j < i, L) : L := (next i p).choose
  let seq : OmegaOne → L := wellFounded_lt.fix step
  have hseq (i : OmegaOne) : seq i = step i (fun j _ ↦ seq j) := wellFounded_lt.fix_eq step i
  refine ⟨fun i ↦ (seq i).val, fun i ↦ (seq i).property, ?_⟩
  intro i j hij
  dsimp only
  rw [hseq j]
  exact (next j (fun k _ ↦ seq k)).choose_spec i hij

/-- A closed Suslinian subset of a perfectly normal compact Hausdorff space has a countable
base under Martin's axiom if countably many open sets can be saturated simultaneously by
a metrizable quotient with connected fibres. -/
theorem secondCountable_of_suslinian [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X]
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1))
    (hproj : ∀ 𝒜 : Set (Set X), 𝒜.Countable → (∀ U ∈ 𝒜, IsOpen U) →
      ∃ f : X → (ℕ → ℝ), Continuous f ∧ (∀ y, IsPreconnected (f ⁻¹' {y})) ∧
        ∀ U ∈ 𝒜, ∀ x z, f x = f z → x ∈ U → z ∈ U)
    {F : Set X} (hF : IsClosed F)
    (hSus : ∀ 𝒞 : Set (Set X), (∀ K ∈ 𝒞, K ⊆ F ∧ IsCompact K ∧ IsConnected K ∧
        K.Nontrivial) → 𝒞.PairwiseDisjoint id → 𝒞.Countable) :
    SecondCountableTopology F := by
  by_contra hbad
  obtain ⟨K, hK, hnest⟩ := thin_fibres hproj hF hbad
  have hc : ∀ i j, (K i ∩ K j).Nonempty → K i ⊆ K j ∨ K j ⊆ K i := by
    intro i j h
    rcases lt_trichotomy i j with hlt | rfl | hlt
    · exact Or.inr (hnest i j hlt h).1
    · exact Or.inl subset_rfl
    · exact Or.inl (hnest j i hlt (inter_comm _ _ ▸ h)).1
  obtain ⟨I, hI, hmeet⟩ := intersecting_subfamily hMA K
    (fun i ↦ (hK i).2.2.1.nonempty) hc (fun 𝒞 h ↦ hSus 𝒞 (by
      intro C hC
      obtain ⟨i, rfl⟩ := h hC
      exact hK i))
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact no_strict_chain K (fun i ↦ (hK i).2.1.isClosed) I hI
    (fun i hi j hj hij ↦ hnest i j hij (hmeet i hi j hj))

end TopologyByExample.Crossing
