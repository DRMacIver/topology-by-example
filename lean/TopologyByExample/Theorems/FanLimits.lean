/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Theorems.FiniteRemainder
public import TopologyByExample.Theorems.NetworkExtensions
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Theorems.LeafBundle012
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Fan compactifications and their convergent sums

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set TopologicalSpace Topology OnePoint

namespace TopologyByExample

namespace OpcSequentialFan

/-- The only possible nonisolated points are the vertex and the point at infinity. -/
theorem hereditarilyParacompact : HereditarilyParacompactSpace (OnePoint SequentialFan) := by
  apply hereditarilyParacompact_of_finite_and_isolated
    (finite_singleton (SequentialFan.vertex : OnePoint SequentialFan) |>.insert ∞)
  intro x hx
  by_contra hn
  exact hx (ConvergingSequenceNonHausdorff.opcSequentialFan_eq_of_not_isOpen hn)

/-- Lift the fan k-network and close it under finite unions and complements. -/
theorem countableKNetwork : CountableKNetwork (OnePoint SequentialFan) := by
  have : CountableKNetwork SequentialFan := SequentialFan.countableKNetwork
  have : KCSpace (OnePoint SequentialFan) := DomainTheorySeedValues.opcSequentialFan_kcSpace
  exact .onePoint

end OpcSequentialFan

namespace ConvergingSequenceNonHausdorff

private abbrev Y := OnePoint SequentialFan
private abbrev Z := OnePoint (Y × ℕ)

/-- Any subspace has a locally finite open refinement of order at most two.
Use a tail for infinity, then two special points in each remaining row,
then singleton sets for all still uncovered points. -/
private lemma refineRows (S : Set Z) {ι : Type} (U : ι → Set S) (ho : ∀ i, IsOpen (U i))
    (hc : (⋃ i, U i) = univ) :
    ∃ (W : S → Set S) (a : S → ι), (∀ x, IsOpen (W x)) ∧ (⋃ x, W x) = univ ∧
      LocallyFinite W ∧ (∀ x, W x ⊆ U (a x)) ∧
      ∀ x, {y | x ∈ W y}.Finite ∧ {y | x ∈ W y}.ncard ≤ 2 := by
  classical
  choose a ha using iUnion_eq_univ_iff.mp hc
  let f : S → Z := Subtype.val
  have ht : ∃ T : Set S, IsClopen T ∧ (T.Nonempty → ∞ ∈ S) ∧
      ∀ x : S, f x = ∞ → x ∈ T ∧ T ⊆ U (a x) := by
    by_cases h : ∞ ∈ S
    · let x : S := ⟨∞, h⟩
      obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (ho (a x))
      have hi : ∞ ∈ V := show x ∈ _ from he.symm ▸ ha x
      obtain ⟨n, _, hn⟩ := hasBasis_nhds_infty.mem_iff.mp (hv.mem_nhds hi)
      refine ⟨f ⁻¹' tail n, (isClopen_tail n).preimage continuous_subtypeVal,
        fun _ ↦ h, fun y hy ↦ ?_⟩
      have hyx : y = x := Subtype.ext hy
      subst y
      exact ⟨infty_mem_tail _, he ▸ preimage_mono hn⟩
    exact ⟨∅, isClopen_empty, fun he ↦ he.elim fun _ h ↦ h.elim,
      fun x hx ↦ (h (hx ▸ x.property)).elim⟩
  obtain ⟨T, ht, htS, hT⟩ := ht
  let R (n : ℕ) : Set S := (f ⁻¹' range (incl n)) ∩ Tᶜ
  have hro (n : ℕ) : IsOpen (R n) :=
    (((isOpenMap_incl n).isOpen_range).preimage continuous_subtypeVal).inter ht.1.isOpen_compl
  let Q (x : S) : Set S := if f x = ∞ then T else
    if IsOpen ({x} : Set S) then ∅ else
      ⋃ n, ⋃ (_ : x ∈ R n), R n ∩ U (a x)
  have hqo (x : S) : IsOpen (Q x) := by
    unfold Q
    split
    · exact ht.2
    split
    · exact isOpen_empty
    exact isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ (hro n).inter (ho _)
  have hqs (x : S) : Q x ⊆ U (a x) := by
    unfold Q
    split
    · exact (hT x ‹_›).2
    split
    · exact empty_subset _
    exact iUnion₂_subset fun _ _ ↦ inter_subset_right
  have hrow (x : S) (hx : x ∉ T) : ∃ n, x ∈ R n := by
    obtain ⟨⟨y,n⟩, he⟩ := ne_infty_iff_exists.mp (show f x ≠ ∞ from fun h ↦ hx (hT _ h).1)
    exact ⟨n, ⟨y, he⟩, hx⟩
  have hri {x : S} {n m : ℕ} (hx : x ∈ R n) (hx' : x ∈ R m) : n = m := by
    obtain ⟨y, hy⟩ := hx.1
    obtain ⟨z, hz⟩ := hx'.1
    exact congrArg Prod.snd (coe_injective (hy.trans hz.symm))
  have hi (x : S) (hx : x ∉ ⋃ y, Q y) : IsOpen ({x} : Set S) := by
    by_contra h
    by_cases he : f x = ∞
    · exact hx (mem_iUnion.mpr ⟨x, by rw [show Q x = T by simp [Q, he]]; exact (hT x he).1⟩)
    have hxT : x ∉ T := by
      intro hxT
      by_cases hS : ∞ ∈ S
      · let y : S := ⟨∞, hS⟩
        exact hx (mem_iUnion.mpr ⟨y, by simpa [Q, show f y = ∞ from rfl] using hxT⟩)
      exact hS (htS ⟨x, hxT⟩)
    obtain ⟨n, hn⟩ := hrow x hxT
    apply hx
    refine mem_iUnion.mpr ⟨x, ?_⟩
    simp only [Q, he, h, ↓reduceIte]
    exact mem_iUnion₂.mpr ⟨n, hn, hn, ha x⟩
  have hsmall (x : S) : ∃ V ∈ 𝓝 x, ∃ E : Set Z, E.Finite ∧ E.ncard ≤ 2 ∧
      ∀ y, (Q y ∩ V).Nonempty → f y ∈ E := by
    by_cases hx : x ∈ T
    · refine ⟨T, ht.2.mem_nhds hx, {∞}, finite_singleton _, by simp, ?_⟩
      rintro y ⟨z,hz,hzt⟩
      by_contra h
      simp only [Q, (show f y ≠ ∞ from h), ↓reduceIte] at hz
      split at hz
      · exact hz.elim
      obtain ⟨n, _, hzr, _⟩ := mem_iUnion₂.mp hz
      exact hzr.2 hzt
    obtain ⟨n, hn⟩ := hrow x hx
    refine ⟨R n, (hro n).mem_nhds hn, {incl n ∞, incl n SequentialFan.vertex},
      (finite_singleton _).insert _, (ncard_insert_le _ _).trans (by simp), ?_⟩
    rintro y ⟨z,hz,hzr⟩
    unfold Q at hz
    split at hz
    · exact (hzr.2 hz).elim
    split at hz
    · exact hz.elim
    obtain ⟨k, hy, hz, _⟩ := mem_iUnion₂.mp hz
    have hkn := hri hz hzr
    subst k
    obtain ⟨b, hb⟩ := hy.1
    have hb' : ¬IsOpen ({b} : Set Y) := by
      intro ho
      apply ‹¬IsOpen ({y} : Set S)›
      have h := ((isOpenMap_incl n) _ ho).preimage (continuous_subtypeVal (p := fun z ↦ z ∈ S))
      rw [image_singleton, hb] at h
      exact (show f ⁻¹' {f y} = {y} by ext; exact Subtype.ext_iff.symm) ▸ h
    rw [← hb]
    rcases opcSequentialFan_eq_of_not_isOpen hb' with rfl|rfl
    · exact Or.inl rfl
    exact Or.inr rfl
  let W (x : S) := if x ∈ ⋃ y, Q y then Q x else {x}
  have hwo (x : S) : IsOpen (W x) := by
    unfold W
    split
    · exact hqo x
    exact hi _ ‹_›
  have hsub (x : S) : Q x ⊆ W x := by
    unfold W
    split
    · exact subset_rfl
    intro y hy
    have h : x ∉ ⋃ y, Q y := ‹_›
    have he : f x ≠ ∞ := fun he ↦
      h (mem_iUnion.mpr ⟨x, by simpa [Q, he] using (hT x he).1⟩)
    simp [Q, he, hi x h] at hy
  have hcov : (⋃ x, W x) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : x ∈ ⋃ y, Q y
    · exact iUnion_mono hsub h
    exact mem_iUnion.mpr ⟨x, by simp only [W, h, ↓reduceIte]; exact rfl⟩
  have hW (x : S) : ∃ V ∈ 𝓝 x, ∃ E : Set S, E.Finite ∧ E.ncard ≤ 2 ∧
      ∀ y, (W y ∩ V).Nonempty → y ∈ E := by
    by_cases hx : x ∈ ⋃ y, Q y
    · obtain ⟨V, hv, E, he, hc, hm⟩ := hsmall x
      refine ⟨V ∩ ⋃ y, Q y, Filter.inter_mem hv ((isOpen_iUnion hqo).mem_nhds hx),
        f ⁻¹' E, he.preimage Subtype.val_injective.injOn, ?_, ?_⟩
      · exact (ncard_le_ncard_of_injOn f (mapsTo_preimage _ _) Subtype.val_injective.injOn
          he).trans hc
      rintro y ⟨z, hz, hzv,hzq⟩
      unfold W at hz
      split at hz
      · exact hm y ⟨z,hz,hzv⟩
      exact (‹y ∉ ⋃ z, Q z› ((mem_singleton_iff.mp hz) ▸ hzq)).elim
    refine ⟨{x}, (hi x hx).mem_nhds rfl, {x}, finite_singleton _, by simp, ?_⟩
    rintro y ⟨z, hz, hze⟩
    have : z = x := hze
    subst z
    unfold W at hz
    split at hz
    · exact (hx (mem_iUnion.mpr ⟨y,hz⟩)).elim
    exact (mem_singleton_iff.mp hz).symm
  refine ⟨W, a, hwo, hcov, ?_, ?_, ?_⟩
  · intro x
    obtain ⟨V,hv,E,he,_,hm⟩ := hW x
    exact ⟨V,hv,he.subset fun y hy ↦ hm y hy⟩
  · intro x
    unfold W
    split
    · exact hqs x
    exact singleton_subset_iff.mpr (ha x)
  intro x
  obtain ⟨V,hv,E,he,hc,hm⟩ := hW x
  have hs : {y | x ∈ W y} ⊆ E := fun y hy ↦ hm y ⟨x, hy, mem_of_mem_nhds hv⟩
  exact ⟨he.subset hs, (ncard_le_ncard hs he).trans hc⟩

/-- The refinement works in every subspace, including those omitting infinity. -/
theorem hereditarilyParacompact :
    HereditarilyParacompactSpace (OnePoint (OnePoint SequentialFan × ℕ)) := by
  refine ⟨fun S ↦ ⟨fun ι U ho hc ↦ ?_⟩⟩
  obtain ⟨W, a, hw, hcov, hlf, hs, _⟩ := refineRows S U ho hc
  exact ⟨S, W, hw, hcov, hlf, fun x ↦ ⟨_, hs x⟩⟩


/-- Group the refinement by the original labels to obtain an open shrinking. -/
theorem dimAtMostOne : DimAtMostOneSpace (OnePoint (OnePoint SequentialFan × ℕ)) := by
  apply (Homeomorph.dimAtMostOneSpace_iff (Homeomorph.Set.univ Z)).mp
  constructor
  intro m U ho hc
  obtain ⟨W, a, hw, hcov, _, hs, hm⟩ := refineRows _ U ho hc
  let V (i : Fin m) := ⋃ y, ⋃ (_ : a y = i), W y
  refine ⟨V, fun i ↦ isOpen_iUnion fun y ↦ isOpen_iUnion fun _ ↦ hw y, ?_, ?_, ?_⟩
  · intro i x hx
    obtain ⟨y, rfl, hy⟩ := mem_iUnion₂.mp hx
    exact hs y hy
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy⟩ := iUnion_eq_univ_iff.mp hcov x
    exact mem_iUnion.mpr ⟨a y, mem_iUnion₂.mpr ⟨y, rfl, hy⟩⟩
  intro x
  have ht : {i | x ∈ V i} ⊆ a '' {y | x ∈ W y} := by
    intro i hi
    obtain ⟨y, he, hy⟩ := mem_iUnion₂.mp hi
    exact ⟨y, hy, he⟩
  exact (ncard_le_ncard ht).trans ((ncard_image_le (hm x).1).trans (hm x).2)

/-- Keep the fan k-networks row by row and add tail neighbourhoods at infinity. -/
theorem countableKNetwork : CountableKNetwork (OnePoint (OnePoint SequentialFan × ℕ)) := by
  have : CountableKNetwork Y := OpcSequentialFan.countableKNetwork
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.pseudobase (X := Y)
  let M := insert ∅ (range tail)
  let L (n : ℕ) := Set.image (incl n) '' N
  constructor
  refine ⟨M ∪ ⋃ n, L n, ((countable_range tail).insert ∅).union
    (countable_iUnion fun n ↦ hc.image _), ?_⟩
  intro K hk U ho hs
  obtain ⟨T, ht, hto, htu, hkt⟩ : ∃ T ∈ M, IsOpen T ∧ T ⊆ U ∧ ∞ ∉ K \ T := by
    by_cases h : ∞ ∈ K
    · obtain ⟨n, _, hn⟩ := hasBasis_nhds_infty.mem_iff.mp (ho.mem_nhds (hs h))
      exact ⟨_, Or.inr (mem_range_self n), (isClopen_tail _).2, hn,
        fun hi ↦ hi.2 (infty_mem_tail _)⟩
    exact ⟨_, Or.inl rfl, isOpen_empty, empty_subset _, fun hi ↦ h hi.1⟩
  have hkc : IsCompact (K \ T) := hk.inter_right hto.isClosed_compl
  have hcov : K \ T ⊆ ⋃ n, range (incl n) := by
    intro x hx
    obtain ⟨⟨y,n⟩, he⟩ := ne_infty_iff_exists.mp (show x ≠ ∞ from fun h ↦ hkt (h ▸ hx))
    exact mem_iUnion.mpr ⟨n, y, he⟩
  obtain ⟨F, hf⟩ := hkc.elim_finite_subcover _ (fun n ↦ (isOpenMap_incl n).isOpen_range) hcov
  have hr (n : ℕ) : ∃ A ∈ L n, (K \ T) ∩ range (incl n) ⊆ A ∧ A ⊆ U := by
    have he : IsOpenEmbedding (incl n) :=
      IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_incl n) (incl_injective n)
        (isOpenMap_incl n)
    have hk' : IsCompact (incl n ⁻¹' (K \ T)) := by
      rw [he.isEmbedding.isCompact_iff, image_preimage_eq_inter_range]
      exact hkc.inter_right (isClosed_range_incl n)
    obtain ⟨A, ha, hka, hau⟩ := hn _ hk' _ (ho.preimage (continuous_incl n))
      (preimage_mono (sdiff_subset.trans hs))
    refine ⟨_, mem_image_of_mem _ ha, ?_, image_subset_iff.mpr hau⟩
    rw [← image_preimage_eq_inter_range]
    exact image_mono hka
  choose A ha hka hau using hr
  refine ⟨insert T (A '' (F : Set ℕ)), ?_, (F.finite_toSet.image A).insert _, ?_, ?_⟩
  · rintro _ (rfl | ⟨n,_,rfl⟩)
    · exact Or.inl ht
    exact Or.inr (mem_iUnion.mpr ⟨_,ha n⟩)
  · intro x hx
    by_cases h : x ∈ T
    · exact mem_sUnion.mpr ⟨_, Or.inl rfl, h⟩
    obtain ⟨n, hn, hn'⟩ := mem_iUnion₂.mp (hf ⟨hx,h⟩)
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem _ hn), hka n ⟨⟨hx,h⟩,hn'⟩⟩
  refine sUnion_subset ?_
  rintro _ (rfl | ⟨n,_,rfl⟩)
  · exact htu
  exact hau n

end ConvergingSequenceNonHausdorff
end TopologyByExample
