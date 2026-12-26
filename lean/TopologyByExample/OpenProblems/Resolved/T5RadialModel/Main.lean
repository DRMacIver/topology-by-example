/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Cover
import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems

/-!
# Radiality from countable adherence and sequentiality on separable compacta

Adapt the minimal-family proof in the CompactRadiality section of
`FrontierMinedCompactHausdorff`. The countable-cover lemma replaces the use of
uncountable collectionwise Hausdorffness. The sequentiality principle needed
here is restricted to separable completely normal compacta, a consequence of
the Moore–Mrówka assertion in the model of Dow and Eisworth, *CH and the
Moore–Mrowka problem*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.CompactHausdorff.Radiality

/-- The separable, completely normal case of the Moore–Mrówka assertion. -/
@[expose] def SeparableSequentiality : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] [SeparableSpace X], CountablyTightSpace X → SequentialSpace X

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] {A : Set X} {x : X}

/-- Ordinary sequences suffice on the closure of each countable set. -/
theorem countable_limits (h : Separation) (hs : SeparableSequentiality)
    (B : Set X) (hb : B.Countable) : closure B ⊆ seqClosure B := by
  intro x hx
  let K := closure B
  let D := (Subtype.val : K → X) ⁻¹' B
  have hi : Subtype.val '' D = B := image_preimage_eq_of_subset (by
    rw [Subtype.range_val]
    exact subset_closure)
  have hd : Dense D := by
    intro y
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, hi]
    exact y.property
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have : CompletelyNormalSpace K := IsEmbedding.subtypeVal.isInducing.completelyNormalSpace
  have : SeparableSpace K := ⟨D, hb.preimage Subtype.val_injective, hd⟩
  have : SequentialSpace K := hs K (separable_tight h)
  have : FrechetUrysohnSpace K := compact_t2_completelyNormal_sequential_frechetUrysohn
  let y : K := ⟨x, hx⟩
  obtain ⟨f, hf, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure D (hd y)
  exact ⟨fun n ↦ (f n).val, hf, continuous_subtypeVal.continuousAt.tendsto.comp ht⟩

omit [CompletelyNormalSpace X] [T2Space X] in
private theorem test_limit {I : Type} [LinearOrder I] [Nonempty I]
    (C : I → Set X) (hc : ∀ i, IsClosed (C i)) (f : I → X) (hf : ∀ i, f i ∈ A)
    (ht : ∀ i j, i ≤ j → f j ∈ C i)
    (hs : ∀ y ∈ closure A, (∀ i, y ∈ C i) → y = x) : Tendsto f atTop (𝓝 x) := by
  classical
  rw [tendsto_nhds]
  intro U ho hx
  have hk := (isClosed_closure (s := A) |>.inter ho.isClosed_compl).isCompact
  obtain ⟨t, h⟩ := hk.elim_finite_subcover (fun i ↦ (C i)ᶜ)
    (fun i ↦ (hc i).isOpen_compl) (by
      rintro y ⟨hy, hn⟩
      by_contra hm
      exact hn ((hs y hy fun i ↦ by
        by_contra hi
        exact hm (mem_iUnion.mpr ⟨i, hi⟩)).symm ▸ hx))
  obtain ⟨b, hb⟩ := t.finite_toSet.bddAbove
  filter_upwards [eventually_ge_atTop b] with j hj
  by_contra hn
  obtain ⟨i, hi, hn'⟩ := mem_iUnion₂.mp (h ⟨subset_closure (hf j), hn⟩)
  exact hn' (ht i j ((hb hi).trans hj))

/-- The uncountable part of radiality needs only the separation hypothesis. -/
theorem long_sequence (he : Separation) (hx : x ∈ closure A)
    (h : ∀ B ⊆ A, B.Countable → x ∉ closure B) :
    ∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I) (_ : Nonempty I) (f : I → X),
      (∀ i, f i ∈ A) ∧ Tendsto f atTop (𝓝 x) := by
  classical
  let P : Set (Set (Set X)) := {s | (∀ a ∈ s, a ⊆ A ∧ x ∉ closure a) ∧ x ∈ closure (⋃₀ s)}
  have hne : P.Nonempty := by
    refine ⟨(fun a ↦ {a}) '' A, ?_, ?_⟩
    · rintro _ ⟨a, ha, rfl⟩
      exact ⟨singleton_subset_iff.mpr ha, h _ (singleton_subset_iff.mpr ha) (countable_singleton _)⟩
    · exact closure_mono (fun a ha ↦ mem_sUnion.mpr ⟨{a}, mem_image_of_mem _ ha, rfl⟩) hx
  let sizes := (fun t : Set (Set X) ↦ #t) '' P
  obtain ⟨s, hs, heq⟩ := wellFounded_lt.min_mem sizes (hne.image _)
  have hmin (t) (ht : t ∈ P) : #s ≤ #t := by
    change #s = _ at heq
    rw [heq]
    exact WellFoundedLT.min_le (mem_image_of_mem (fun t : Set (Set X) ↦ #t) ht)
  let B := ⋃₀ s
  have hb : B ⊆ A := sUnion_subset fun a ha ↦ (hs.1 a ha).1
  have noCover {J : Type} [Countable J] (L : J → Set X) (hl : ∀ j, x ∉ closure (L j))
      (ha : B ⊆ ⋃ j, closure (L j)) : False := by
    obtain ⟨D, hd, hc, hxd⟩ := covered he hs.2 (fun j ↦ closure (L j))
      (fun _ ↦ isClosed_closure) hl ha
    exact h D (hd.trans hb) hc hxd
  have hunc : ¬ s.Countable := by
    intro hc
    have := hc.to_subtype
    apply noCover (fun i : s ↦ i.val) (fun i ↦ (hs.1 i i.property).2)
    intro y hy
    obtain ⟨a, ha, hy⟩ := mem_sUnion.mp hy
    exact mem_iUnion.mpr ⟨⟨a, ha⟩, subset_closure hy⟩
  have hinf : ℵ₀ < #s := lt_of_not_ge (fun hle ↦ hunc (le_aleph0_iff_set_countable.mp hle))
  let I := (#s).ord.ToType
  have hi : #I = #s := by simp only [mk_toType, card_ord, I]
  have : Nonempty I := Cardinal.mk_ne_zero_iff.mp (hi ▸ (aleph0_pos.trans hinf).ne')
  let e : I ≃ s := Classical.choice (Cardinal.eq.mp hi)
  have small (i : I) : #(Iic i) < #s := by
    have hio : #(Iio i) < #s := by simpa [I] using mk_Iio_lt i (by simp [I])
    rw [show Iic i = insert i (Iio i) by ext; simp only [mem_Iic, le_iff_eq_or_lt, insert_Iio]]
    exact mk_insert_le.trans_lt (add_lt_of_lt hinf.le hio (one_lt_aleph0.trans hinf))
  let L (i : I) := ⋃₀ ((fun j ↦ (e j).val) '' Iic i)
  have hL (i : I) : x ∉ closure (L i) := by
    intro hm
    apply (mk_image_le.trans_lt (small i)).not_ge
    refine hmin _ ⟨?_, hm⟩
    rintro _ ⟨j, _, rfl⟩
    exact hs.1 _ (e j).property
  choose C hc hcc hcs using fun i ↦
    exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds (hL i))
  let F := closure B ∩ ⋂ i, C i
  have hfin : F.Finite := by
    by_contra hin
    obtain ⟨D, hd, hdc, y, hy, hyd⟩ := sample (isClosed_closure.inter
      (isClosed_iInter hcc)) (inter_subset_left (t := ⋂ i, C i)) hin
    have hd' (z : D) : ∃ i, z.val ∈ (e i).val := by
      obtain ⟨a, ha, hz⟩ := mem_sUnion.mp (hd z.property)
      exact ⟨e.symm ⟨a, ha⟩, by simpa only [Equiv.apply_symm_apply] using hz⟩
    choose f hf using hd'
    by_cases hbd : BddAbove (range f)
    · obtain ⟨i, hi⟩ := hbd
      apply hcs i (mem_iInter.mp hy.2 i)
      apply closure_mono _ hyd
      intro z hz
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ (show f ⟨z,hz⟩ ∈ Iic i from
        hi (mem_range_self _)), hf ⟨z,hz⟩⟩
    have := hdc.to_subtype
    apply noCover (fun z ↦ L (f z)) (fun z ↦ hL (f z))
    intro z hz
    obtain ⟨a, ha, ha'⟩ := mem_sUnion.mp hz
    obtain ⟨i, hi⟩ := e.surjective ⟨a, ha⟩
    obtain ⟨_, ⟨w, rfl⟩, hw⟩ := not_bddAbove_iff.mp hbd i
    exact mem_iUnion.mpr ⟨w, subset_closure (mem_sUnion.mpr
      ⟨_, mem_image_of_mem _ (show i ∈ Iic (f w) from hw.le), by simpa only [hi] using ha'⟩)⟩
  obtain ⟨T, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset
    (show (F \ {x})ᶜ ∈ 𝓝 x from hfin.sdiff.isClosed.isOpen_compl.mem_nhds (by simp))
  let W (i : I) := C i ∩ T
  have hw (i : I) : ∃ z ∈ B, ∀ j ≤ i, z ∈ W j := by
    by_contra hno
    push Not at hno
    let a (j : I) := B \ W j
    apply (mk_image_le (f := a) |>.trans_lt (small i)).not_ge
    apply hmin (a '' Iic i)
    constructor
    · rintro _ ⟨j, _, rfl⟩
      exact ⟨sdiff_subset.trans hb, fun hm ↦
        (mem_closure_iff_nhds.mp hm _ (inter_mem (hc j) ht)).elim fun _ hz ↦ hz.2.2 hz.1⟩
    · apply closure_mono _ hs.2
      intro z hz
      obtain ⟨j, hj, hm⟩ := hno z hz
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem a hj, hz, hm⟩
  choose f hf hft using hw
  refine ⟨I, inferInstance, inferInstance, inferInstance, f, fun i ↦ hb (hf i),
    test_limit W (fun i ↦ (hcc i).inter htc) f hf (fun i j h ↦ hft j i h) ?_⟩
  intro y hy hyw
  obtain ⟨i⟩ := ‹Nonempty I›
  by_contra hne
  exact hts (hyw i).2 ⟨⟨hy, mem_iInter.mpr fun j ↦ (hyw j).1⟩, hne⟩

/-- The two sufficient conditions for radiality concern disjoint families and
the separable countably tight case of sequentiality. -/
theorem radial (he : Separation) (hs : SeparableSequentiality) : RadialSpace X := by
  apply RadialSpace.of_net.{0, 0}
  intro A x hx
  by_cases h : ∃ B ⊆ A, B.Countable ∧ x ∈ closure B
  · obtain ⟨B, hb, hc, hm⟩ := h
    obtain ⟨f, hf, ht⟩ := countable_limits he hs B hc hm
    exact ⟨ℕ, inferInstance, inferInstance, inferInstance, f, fun i ↦ hb (hf i), ht⟩
  push Not at h
  obtain ⟨I, _, _, _, f, hf, ht⟩ := long_sequence he hx h
  exact ⟨I, inferInstance, inferInstance, inferInstance, f, hf, ht⟩

end TopologyByExample.CompactHausdorff.Radiality
