/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.RadialMore

/-!
# Splitting points by locally constant labels

At each marked point of a space we allow one coordinate to vary freely in a second space.
Away from that point the coordinate is prescribed by a locally constant label. Finiteness
of the label sets outside neighbourhoods controls the convergence of sequences near a split
point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.SplitColumns

/-- Distinct marked points, each with its own labelling of the complement. -/
structure Layout (K V I : Type) [TopologicalSpace K] where
  /-- Points whose fibres are split. -/
  z : I → K
  /-- Each point is split at most once. -/
  inj : Injective z
  /-- Prescribed labels, with an unused value at the marked point. -/
  h : I → K → V
  /-- Away from its marked point a label is locally constant. -/
  stable : ∀ i x, x ≠ z i → ∀ᶠ y in 𝓝 x, h i y = h i x
  /-- Only finitely many labels occur outside each neighbourhood of the marked point. -/
  finite : ∀ i U, U ∈ 𝓝 (z i) → (h i '' Uᶜ).Finite

namespace Layout

variable {K V I : Type} [TopologicalSpace K] (d : Layout K V I)

/-- The split space as a subspace of a product. -/
abbrev Space := {a : K × (I → V) // ∀ i, a.1 ≠ d.z i → a.2 i = d.h i a.1}

/-- Collapse the fibres over the marked points. -/
def proj (x : d.Space) : K := x.val.1

/-- The label at a fixed coordinate. -/
def coord (i : I) (x : d.Space) : V := x.val.2 i

/-- Every fibre contains the point with all labels prescribed. -/
theorem surjective_proj : Surjective d.proj :=
  fun x ↦ ⟨⟨(x, fun i ↦ d.h i x), fun _ _ ↦ rfl⟩, rfl⟩

variable [TopologicalSpace V]

/-- The projection is continuous. -/
theorem continuous_proj : Continuous d.proj := continuous_subtypeVal.fst

/-- Each label is continuous on the split space. -/
theorem continuous_coord (i : I) : Continuous (d.coord i) :=
  (continuous_apply i).comp continuous_subtypeVal.snd

omit [TopologicalSpace V] in
private theorem eq_of_proj {x y : d.Space} (hp : d.proj x = d.proj y)
    (hc : ∀ i, d.proj y = d.z i → d.coord i x = d.coord i y) : x = y := by
  refine Subtype.ext (Prod.ext hp (funext fun i ↦ ?_))
  by_cases h : d.proj y = d.z i
  · exact hc i h
  · exact (x.property i (hp ▸ h : d.proj x ≠ d.z i)).trans
      ((congrArg (d.h i) hp).trans (y.property i h).symm)

/-- The split space is a closed subspace of the product of the base and the label spaces. -/
theorem closed [T1Space K] [T1Space V] :
    IsClosed {a : K × (I → V) | ∀ i, a.1 ≠ d.z i → a.2 i = d.h i a.1} := by
  refine isClosed_iff_frequently.mpr fun a ha i hi ↦ ?_
  by_contra h
  have h₁ : ∀ᶠ b : K × (I → V) in 𝓝 a, b.1 ≠ d.z i :=
    continuous_fst.continuousAt.eventually (eventually_ne_nhds hi)
  have h₂ : ∀ᶠ b : K × (I → V) in 𝓝 a, d.h i b.1 = d.h i a.1 :=
    continuous_fst.continuousAt.eventually (d.stable i _ hi)
  have h₃ : ∀ᶠ b : K × (I → V) in 𝓝 a, b.2 i ≠ d.h i a.1 :=
    ((continuous_apply i).comp continuous_snd).continuousAt.eventually (eventually_ne_nhds h)
  obtain ⟨b, hb, hb₁, hb₂, hb₃⟩ := (ha.and_eventually (h₁.and (h₂.and h₃))).exists
  exact hb₃ ((hb i hb₁).trans hb₂)

/-- Splitting a compact base by compact labels preserves compactness. -/
theorem compact [T1Space K] [CompactSpace K] [T1Space V] [CompactSpace V] :
    CompactSpace d.Space :=
  isCompact_iff_compactSpace.mp d.closed.isCompact

/-- The base and at most one label distinguish a point from a compact Hausdorff image. -/
theorem weak [T2Space K] [WeakHausdorffSpace V] : WeakHausdorffSpace d.Space := by
  let : WeakHausdorffSpace K := ⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩
  let : WeakHausdorffSpace (K × V) := weakHausdorff_prod
  constructor
  intro L _ _ _ f hf
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_cases hz : ∃ i, d.proj x = d.z i
  · obtain ⟨i, hi⟩ := hz
    let g := fun y ↦ (d.proj y, d.coord i y)
    have hg : Continuous g := d.continuous_proj.prodMk (d.continuous_coord i)
    have hm := mem_closure_image hg.continuousAt hx
    rw [← range_comp, (WeakHausdorffSpace.isClosed_range (hg.comp hf)).closure_eq] at hm
    obtain ⟨t, ht⟩ := hm
    refine ⟨t, d.eq_of_proj (congrArg (Prod.fst : K × V → K) ht) fun j hj ↦ ?_⟩
    obtain rfl := d.inj (hi.symm.trans hj)
    exact congrArg (Prod.snd : K × V → V) ht
  · have hm := mem_closure_image d.continuous_proj.continuousAt hx
    rw [← range_comp,
      (WeakHausdorffSpace.isClosed_range (d.continuous_proj.comp hf)).closure_eq] at hm
    obtain ⟨t, ht⟩ := hm
    exact ⟨t, d.eq_of_proj ht fun i hi ↦ (hz ⟨i, hi⟩).elim⟩

section

variable [T1Space K]

private theorem tendsto_of_proj {J : Type} {l : Filter J} {f : J → d.Space} {x : d.Space}
    (hp : Tendsto (d.proj ∘ f) l (𝓝 (d.proj x)))
    (hc : ∀ i, d.proj x = d.z i → Tendsto (d.coord i ∘ f) l (𝓝 (d.coord i x))) :
    Tendsto f l (𝓝 x) := by
  refine tendsto_subtype_rng.mpr (hp.prodMk_nhds (tendsto_pi_nhds.mpr fun i ↦ ?_))
  by_cases h : d.proj x = d.z i
  · exact hc i h
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [hp.eventually (eventually_ne_nhds h), hp.eventually (d.stable i _ h)]
      with j hj he
    exact (x.property i h).trans (he.symm.trans ((f j).property i hj).symm)

private theorem seq_of_proj {A : Set d.Space} {x : d.Space} (hx : x ∈ closure A)
    (hp : (𝓝 (d.proj x)).IsCountablyGenerated)
    (hc : ∀ i, d.proj x = d.z i → ∀ y ∈ A, d.coord i y = d.coord i x) :
    x ∈ seqClosure A := by
  have hm := mem_closure_image d.continuous_proj.continuousAt hx
  obtain ⟨u, hu, hmem⟩ := exists_seq_forall_of_frequently (mem_closure_iff_frequently.mp hm)
  choose f hf he using hmem
  refine ⟨f, hf, d.tendsto_of_proj ?_ fun i hi ↦ ?_⟩
  · exact hu.congr (fun n ↦ (he n).symm)
  · exact tendsto_const_nhds.congr (fun n ↦ (hc i hi _ (hf n)).symm)

variable [T1Space V] [FrechetUrysohnSpace V]

private theorem seq_of_other_labels {A : Set d.Space} {x : d.Space} (hx : x ∈ closure A)
    (i : I) (hi : d.proj x = d.z i) (hne : ∀ y ∈ A, d.coord i y ≠ d.coord i x) :
    x ∈ seqClosure A := by
  have hm := mem_closure_image (d.continuous_coord i).continuousAt hx
  obtain ⟨u, hmem, hu⟩ := mem_closure_iff_seq_limit.mp hm
  choose f hf he using hmem
  have ht : Tendsto (d.coord i ∘ f) atTop (𝓝 (d.coord i x)) :=
    hu.congr fun n ↦ (he n).symm
  refine ⟨f, hf, d.tendsto_of_proj ?_ fun j hj ↦ ?_⟩
  · rw [hi]
    refine tendsto_def.mpr fun U hU ↦ ?_
    let E := d.h i '' Uᶜ \ {d.coord i x}
    have hE : IsClosed E := ((d.finite i U hU).subset sdiff_subset).isClosed
    have hnot : d.coord i x ∉ E := fun h ↦ h.2 rfl
    filter_upwards [ht (hE.isOpen_compl.mem_nhds hnot)] with n hn
    change d.proj (f n) ∈ U
    by_contra h
    have h₁ : d.proj (f n) ≠ d.z i := fun heq ↦ h (heq ▸ mem_of_mem_nhds hU)
    exact hn ⟨⟨_, h, ((f n).property i h₁).symm⟩, hne _ (hf n)⟩
  · obtain rfl := d.inj (hi.symm.trans hj)
    exact ht

/-- Above a first-countable point, every closure is witnessed by a sequence. -/
theorem seq {A : Set d.Space} {x : d.Space} (hx : x ∈ closure A)
    (hp : (𝓝 (d.proj x)).IsCountablyGenerated) : x ∈ seqClosure A := by
  by_cases hz : ∃ i, d.proj x = d.z i
  · obtain ⟨i, hi⟩ := hz
    let B := {y ∈ A | d.coord i y = d.coord i x}
    have h : x ∈ closure B ∪ closure (A \ B) := by
      rw [← closure_union]
      exact closure_mono (show A ⊆ B ∪ (A \ B) from fun y hy ↦
        (em (y ∈ B)).imp_right (fun h ↦ ⟨hy, h⟩)) hx
    have lift {D : Set d.Space} (hD : D ⊆ A) : seqClosure D ⊆ seqClosure A := by
      rintro _ ⟨f, hf, ht⟩
      exact ⟨f, fun n ↦ hD (hf n), ht⟩
    rcases h with hb | hc
    · apply lift (show B ⊆ A from fun _ h ↦ h.1)
      refine d.seq_of_proj hb hp fun j hj ↦ ?_
      obtain rfl := d.inj (hi.symm.trans hj)
      exact fun _ h ↦ h.2
    · apply lift (sdiff_subset : A \ B ⊆ A)
      exact d.seq_of_other_labels hc i hi fun _ h he ↦ h.2 ⟨h.1, he⟩
  · exact d.seq_of_proj hx hp fun i hi ↦ (hz ⟨i, hi⟩).elim

end

variable [T2Space K] [CompactSpace K] [T1Space V] [CompactSpace V]

/-- Each closure point of a projection has a lift in the original closure. -/
theorem lift_closure {A : Set d.Space} {x : K} (hx : x ∈ closure (d.proj '' A)) :
    x ∈ d.proj '' closure A := by
  let : CompactSpace d.Space := d.compact
  exact closure_minimal (image_mono subset_closure)
    (isClosed_closure.isCompact.image d.continuous_proj).isClosed hx

variable [FrechetUrysohnSpace V]

/-- Splitting first-countable points of a countably tight space preserves countable tightness. -/
theorem tight [CountablyTightSpace K] (hz : ∀ i, (𝓝 (d.z i)).IsCountablyGenerated) :
    CountablyTightSpace d.Space := by
  constructor
  intro A x hx
  by_cases h : ∃ i, d.proj x = d.z i
  · obtain ⟨i, hi⟩ := h
    obtain ⟨u, hu, ht⟩ := d.seq hx (hi.symm ▸ hz i)
    exact ⟨range u, range_subset_iff.mpr hu, countable_range u,
      mem_closure_of_tendsto ht (Eventually.of_forall mem_range_self)⟩
  · obtain ⟨C, hC, hc, hm⟩ := CountablyTightSpace.out _ _
      (mem_closure_image d.continuous_proj.continuousAt hx)
    choose f hf he using fun t : C ↦ hC t.property
    have : Countable C := hc.to_subtype
    refine ⟨range f, range_subset_iff.mpr hf, countable_range f, ?_⟩
    have hl : C ⊆ d.proj '' range f := fun t ht ↦
      ⟨_, mem_range_self (⟨t, ht⟩ : C), he _⟩
    obtain ⟨y, hy, heq⟩ := d.lift_closure (closure_mono hl hm)
    exact (d.eq_of_proj heq fun i hi ↦ (h ⟨i, hi⟩).elim) ▸ hy

/-- When the base is pseudoradial with at most one point of uncountable character,
splitting first-countable points preserves pseudoradiality. -/
theorem pseudo [RadialMore.Pseudo K] (apex : K) (ha : ∀ i, d.z i ≠ apex)
    (hf : ∀ x, x ≠ apex → (𝓝 x).IsCountablyGenerated) : RadialMore.Pseudo d.Space := by
  constructor
  intro A hA
  have hseq (x : d.Space) (hx : x ∈ closure A) (h : d.proj x ≠ apex) : x ∈ A := by
    obtain ⟨u, hu, ht⟩ := d.seq hx (hf _ h)
    exact hA.mem hu ht
  have hc : IsClosed (d.proj '' A) := by
    apply RadialMore.Pseudo.out
    intro S _ _ _ hs t ht
    have hm := mem_closure_of_tendsto ht (Eventually.of_forall fun s : S ↦ hs s.property)
    obtain ⟨x, hx, he⟩ := d.lift_closure hm
    refine ⟨x, ?_, he⟩
    by_cases h : d.proj x = apex
    · choose f hmem hp using fun s : S ↦ hs s.property
      apply hA.mem hmem
      apply d.tendsto_of_proj
      · rw [he]
        exact ht.congr (fun s ↦ (hp s).symm)
      · exact fun i hi ↦ (ha i (hi.symm.trans h)).elim
    · exact hseq x hx h
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_cases h : d.proj x = apex
  · have hm := mem_closure_image d.continuous_proj.continuousAt hx
    rw [hc.closure_eq] at hm
    obtain ⟨y, hy, he⟩ := hm
    exact (d.eq_of_proj he fun i hi ↦ (ha i (hi.symm.trans h)).elim) ▸ hy
  · exact hseq x hx h

end Layout

end TopologyByExample.SplitColumns
