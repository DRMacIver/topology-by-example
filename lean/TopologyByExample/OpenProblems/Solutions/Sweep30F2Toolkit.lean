/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesOperators2

/-!
# Transfer lemmas for sums, products, wedges, and rigid attachments in SWEEP30 F2

Short general transfer lemmas for topological sums, products, closed-point wedges, and rigid
attachments, used across the Polish-space open-row witnesses of worker F2. Several of the basic
sum and product lemmas duplicate lemmas from pull request #358 (same contributor). All
arguments are short and standard; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit

open TopologyByExample TopologyByExample.PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### General dimension, retraction, and closed-embedding transfers -/

/-- A second-countable completely normal space that is not weakly infinite-dimensional is not
countable-dimensional. Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_countableDimensional_of_not_weaklyInfiniteDimensional [SecondCountableTopology X]
    [CompletelyNormalSpace X] (h : ¬WeaklyInfiniteDimensionalSpace X) :
    ¬CountableDimensionalSpace X := fun _ ↦
  h countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- A second-countable regular T₁ space that is not countable-dimensional is not
finite-dimensional. -/
theorem not_finiteDimensional_of_not_countableDimensional [SecondCountableTopology X]
    [RegularSpace X] [T1Space X] (h : ¬CountableDimensionalSpace X) :
    ¬FiniteDimensionalSpace X := fun _ ↦
  h finiteDimensional_secondCountable_regular_t1_countableDimensional

/-- A space that is not finite-dimensional does not have covering dimension at most one. -/
theorem not_dimAtMostOne_of_not_finiteDimensional (h : ¬FiniteDimensionalSpace X) :
    ¬DimAtMostOneSpace X := fun ⟨h1⟩ ↦ h ⟨1, h1⟩

/-- If `X` is a retract of `Y` and `X` is not contractible, then `Y` is not contractible. -/
theorem not_contractible_of_retract {i : X → Y} {r : Y → X} (hi : Continuous i) (hr : Continuous r)
    (hri : LeftInverse r i) (hX : ¬ContractibleSpace X) : ¬ContractibleSpace Y := by
  intro _
  obtain ⟨y₀, ⟨H⟩⟩ := id_nullhomotopic Y
  apply hX
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨r y₀, ⟨{
    toFun := fun p ↦ r (H (p.1, i p.2))
    continuous_toFun := hr.comp (H.continuous.comp (continuous_fst.prodMk (hi.comp continuous_snd)))
    map_zero_left := fun x ↦ by simp [hri x]
    map_one_left := fun x ↦ by simp }⟩⟩

/-- A closed subspace of a `σ`-compact space is `σ`-compact. -/
theorem sigmaCompact_of_isClosedEmbedding {f : X → Y} (hf : IsClosedEmbedding f)
    [SigmaCompactSpace Y] : SigmaCompactSpace X := by
  obtain ⟨K, hKc, hKcov⟩ := SigmaCompactSpace.exists_compact_covering (X := Y)
  refine ⟨⟨fun n ↦ f ⁻¹' K n, fun n ↦ hf.isCompact_preimage (hKc n), ?_⟩⟩
  rw [← preimage_iUnion, hKcov, preimage_univ]

/-- A closed subspace of a locally compact space is locally compact. -/
theorem locallyCompact_of_isClosedEmbedding {f : X → Y} (hf : IsClosedEmbedding f)
    [LocallyCompactSpace Y] : LocallyCompactSpace X :=
  hf.locallyCompactSpace

/-- Countable dimensionality pulls back along any topological embedding. -/
theorem countableDimensional_of_isEmbedding {f : X → Y} (hf : IsEmbedding f)
    [CountableDimensionalSpace Y] : CountableDimensionalSpace X := by
  obtain ⟨A, hAcov, hAzd⟩ := CountableDimensionalSpace.out (X := Y)
  refine ⟨fun n ↦ f ⁻¹' A n, ?_, fun n ↦ ?_⟩
  · rw [← preimage_iUnion, hAcov, preimage_univ]
  · have _ : ZeroDimensionalSpace (A n) := hAzd n
    let fn : (f ⁻¹' A n) → A n := fun x ↦ ⟨f x.val, x.property⟩
    have hfn : IsInducing fn := by
      rw [← IsInducing.subtypeVal.of_comp_iff]
      exact (hf.comp IsEmbedding.subtypeVal).isInducing
    exact zeroDimensionalSpace_of_isInducing hfn

/-- A countable union of countable-dimensional subspaces is countable-dimensional. -/
theorem countableDimensional_of_iUnion {A : ℕ → Set X} (hcov : (⋃ n, A n) = univ)
    (hcd : ∀ n, CountableDimensionalSpace (A n)) : CountableDimensionalSpace X := by
  classical
  have hex : ∀ n, ∃ B : ℕ → Set (A n), (⋃ k, B k) = univ ∧ ∀ k, ZeroDimensionalSpace (B k) :=
    fun n ↦ (hcd n).out
  choose B hBcov hBzd using hex
  let piece : ℕ → Set X := fun m ↦
    let p := Nat.unpair m
    Subtype.val '' B p.1 p.2
  refine ⟨piece, ?_, fun m ↦ ?_⟩
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true, piece]
    have hx : x ∈ ⋃ n, A n := hcov ▸ mem_univ x
    obtain ⟨n, hxn⟩ := mem_iUnion.1 hx
    have hx' : (⟨x, hxn⟩ : A n) ∈ ⋃ k, B n k := hBcov n ▸ mem_univ _
    obtain ⟨k, hxk⟩ := mem_iUnion.1 hx'
    refine ⟨Nat.pair n k, ?_⟩
    rw [Nat.unpair_pair]
    exact ⟨⟨x, hxn⟩, hxk, rfl⟩
  · set p := Nat.unpair m
    have _ : ZeroDimensionalSpace (B p.1 p.2) := hBzd p.1 p.2
    let invF : piece m → B p.1 p.2 := fun z ↦
      have hz : ∃ a ∈ B p.1 p.2, a.val = z.val := z.property
      ⟨hz.choose, hz.choose_spec.1⟩
    have hval : ∀ z : piece m, (invF z).val.val = z.val := fun z ↦
      (z.property : ∃ a ∈ B p.1 p.2, a.val = z.val).choose_spec.2
    have hind : IsInducing invF := by
      rw [← (IsInducing.subtypeVal.comp IsInducing.subtypeVal).of_comp_iff]
      have hcomp : (((Subtype.val : A p.1 → X) ∘ (Subtype.val : B p.1 p.2 → A p.1)) ∘ invF) =
          (Subtype.val : piece m → X) := funext hval
      rw [hcomp]
      exact IsInducing.subtypeVal
    exact zeroDimensionalSpace_of_isInducing hind

/-- Covering dimension at most `n` is inherited by closed subspaces. -/
theorem coveringDimLe_of_isClosedEmbedding {f : X → Y} (hf : IsClosedEmbedding f) {n : ℕ}
    (hY : CoveringDimLe Y n) : CoveringDimLe X n := by
  intro m U hUo hUcov
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · have _ : IsEmpty X := ⟨fun x ↦ by
      have : x ∈ ⋃ i : Fin 0, U i := hUcov ▸ mem_univ x
      simp at this⟩
    exact coveringDimLe_of_isEmpty n 0 U hUo hUcov
  have hex : ∀ i : Fin m, ∃ W : Set Y, IsOpen W ∧ f ⁻¹' W = U i :=
    fun i ↦ hf.isInducing.isOpen_iff.1 (hUo i)
  choose W hWo hWpre using hex
  let W' : Fin m → Set Y := fun i ↦ W i ∪ (range f)ᶜ
  have hW'o : ∀ i, IsOpen (W' i) := fun i ↦ (hWo i).union hf.isClosed_range.isOpen_compl
  have hW'cov : (⋃ i, W' i) = univ := by
    ext y
    simp only [mem_iUnion, mem_univ, iff_true, W']
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      have hx : x ∈ ⋃ i, U i := hUcov ▸ mem_univ x
      obtain ⟨i, hi⟩ := mem_iUnion.1 hx
      have hxW : x ∈ f ⁻¹' W i := by rw [hWpre i]; exact hi
      exact ⟨i, Or.inl hxW⟩
    · exact ⟨⟨0, hm⟩, Or.inr hy⟩
  obtain ⟨V, hVo, hVW, hVcov, hord⟩ := hY m W' hW'o hW'cov
  refine ⟨fun i ↦ f ⁻¹' V i, fun i ↦ (hVo i).preimage hf.continuous, ?_, ?_, ?_⟩
  · intro i x hx
    have hmem : f x ∈ W' i := hVW i hx
    rcases hmem with hW | hnc
    · rw [← hWpre i]; exact hW
    · exact (hnc ⟨x, rfl⟩).elim
  · rw [← preimage_iUnion, hVcov, preimage_univ]
  · intro x
    exact hord (f x)

/-- Finite dimensionality is inherited by closed subspaces. -/
theorem finiteDimensional_of_isClosedEmbedding {f : X → Y} (hf : IsClosedEmbedding f)
    [FiniteDimensionalSpace Y] : FiniteDimensionalSpace X := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := Y)
  exact ⟨n, coveringDimLe_of_isClosedEmbedding hf hn⟩

/-- An infinite separable T₁ space admits an injective sequence with dense range. -/
theorem exists_dense_injection [SeparableSpace X] [T1Space X] [Infinite X] :
    ∃ d : ℕ → X, Injective d ∧ Dense (range d) := by
  obtain ⟨S, hSc, hSd⟩ := exists_countable_dense X
  have _ : Countable S := hSc.to_subtype
  have _ : Infinite S := hSd.infinite.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ S) := nonempty_equiv_of_countable
  exact ⟨Subtype.val ∘ e, Subtype.val_injective.comp e.injective,
    by simpa [range_comp, e.surjective.range_eq] using hSd⟩

/-! ### Sum transfer lemmas -/

/-- A sum of locally connected spaces is locally connected. Duplicates a lemma pending in pull
request #358 (same contributor). -/
theorem locallyConnected_sum [LocallyConnectedSpace X] [LocallyConnectedSpace Y] :
    LocallyConnectedSpace (X ⊕ Y) := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  rintro (x | y) U hU
  · obtain ⟨V, hVU, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
      inferInstance x (Sum.inl ⁻¹' U) (continuous_inl.continuousAt.preimage_mem_nhds hU)
    exact ⟨Sum.inl '' V, by simpa using hVU, isOpenMap_inl _ hVo, ⟨x, hxV, rfl⟩,
      hVc.image _ continuous_inl.continuousOn⟩
  · obtain ⟨V, hVU, hVo, hyV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
      inferInstance y (Sum.inr ⁻¹' U) (continuous_inr.continuousAt.preimage_mem_nhds hU)
    exact ⟨Sum.inr '' V, by simpa using hVU, isOpenMap_inr _ hVo, ⟨y, hyV, rfl⟩,
      hVc.image _ continuous_inr.continuousOn⟩

/-- A sum with a left summand that is not locally connected is not locally connected. Duplicates a
lemma from pull request #358 (same contributor). -/
theorem not_locallyConnected_sum_left (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (X ⊕ Y) := fun _ ↦
  h (IsOpenEmbedding.inl : IsOpenEmbedding (Sum.inl : X → X ⊕ Y)).locallyConnectedSpace

/-- A sum with a right summand that is not locally connected is not locally connected. Duplicates a
lemma from pull request #358 (same contributor). -/
theorem not_locallyConnected_sum_right (h : ¬LocallyConnectedSpace Y) :
    ¬LocallyConnectedSpace (X ⊕ Y) := fun _ ↦
  h (IsOpenEmbedding.inr : IsOpenEmbedding (Sum.inr : Y → X ⊕ Y)).locallyConnectedSpace

/-- A sum of totally path-disconnected spaces is totally path-disconnected. Duplicates a lemma
from pull request #358 (same contributor). -/
theorem totallyPathDisconnected_sum [TotallyPathDisconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] : TotallyPathDisconnectedSpace (X ⊕ Y) := by
  refine ⟨fun a b ⟨γ⟩ ↦ ?_⟩
  have hconst : ∀ t, (γ t).isLeft = (γ 0).isLeft := fun t ↦
    (continuous_isLeft.comp γ.continuous).isConst_of_preconnectedSpace.eq t 0
  have hb := hconst 1
  simp only [Path.source, Path.target] at hb
  rcases a with x | y <;> rcases b with x' | y'
  · let φ : X ⊕ Y → X := Sum.elim id fun _ ↦ x
    have hφ : Continuous φ := continuous_id.sumElim continuous_const
    rw [TotallyPathDisconnectedSpace.eq_of_joined x x' ⟨(γ.map hφ).cast rfl rfl⟩]
  · simp at hb
  · simp at hb
  · let φ : X ⊕ Y → Y := Sum.elim (fun _ ↦ y) id
    have hφ : Continuous φ := continuous_const.sumElim continuous_id
    rw [TotallyPathDisconnectedSpace.eq_of_joined y y' ⟨(γ.map hφ).cast rfl rfl⟩]

/-- A sum with a left summand that is not totally path-disconnected is not totally
path-disconnected. -/
theorem not_totallyPathDisconnected_sum_left (h : ¬TotallyPathDisconnectedSpace X) :
    ¬TotallyPathDisconnectedSpace (X ⊕ Y) := fun hsum ↦
  h ⟨fun _ _ ⟨γ⟩ ↦ Sum.inl_injective (hsum.eq_of_joined _ _ ⟨γ.map continuous_inl⟩)⟩

/-- A sum with a right summand that is not totally path-disconnected is not totally
path-disconnected. -/
theorem not_totallyPathDisconnected_sum_right (h : ¬TotallyPathDisconnectedSpace Y) :
    ¬TotallyPathDisconnectedSpace (X ⊕ Y) := fun hsum ↦
  h ⟨fun _ _ ⟨γ⟩ ↦ Sum.inr_injective (hsum.eq_of_joined _ _ ⟨γ.map continuous_inr⟩)⟩

/-- A sum with a left summand that is not totally disconnected is not totally disconnected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_totallyDisconnected_sum_left (h : ¬TotallyDisconnectedSpace X) :
    ¬TotallyDisconnectedSpace (X ⊕ Y) := fun _ ↦
  h ⟨(IsEmbedding.inl : IsEmbedding (Sum.inl : X → X ⊕ Y)).isTotallyDisconnected
    (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩

/-- A sum with a right summand that is not totally disconnected is not totally disconnected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_totallyDisconnected_sum_right (h : ¬TotallyDisconnectedSpace Y) :
    ¬TotallyDisconnectedSpace (X ⊕ Y) := fun _ ↦
  h ⟨(IsEmbedding.inr : IsEmbedding (Sum.inr : Y → X ⊕ Y)).isTotallyDisconnected
    (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩

/-- A sum of totally separated spaces is totally separated. -/
theorem totallySeparated_sum [TotallySeparatedSpace X] [TotallySeparatedSpace Y] :
    TotallySeparatedSpace (X ⊕ Y) := by
  refine ⟨fun a _ b _ hab ↦ ?_⟩
  rcases a with x | y <;> rcases b with x' | y'
  · obtain ⟨U, V, hUo, hVo, hxU, hx'V, hcov, hdisj⟩ :=
      TotallySeparatedSpace.isTotallySeparated_univ (x := x) trivial (y := x') trivial
        (fun h ↦ hab (congrArg Sum.inl h))
    refine ⟨Sum.inl '' U, Sum.inl '' V ∪ range Sum.inr, isOpenMap_inl _ hUo,
      (isOpenMap_inl _ hVo).union isOpen_range_inr, ⟨x, hxU, rfl⟩, Or.inl ⟨x', hx'V, rfl⟩, ?_, ?_⟩
    · rintro (u | v) _
      · rcases hcov (mem_univ u) with huU | huV
        · exact Or.inl ⟨u, huU, rfl⟩
        · exact Or.inr (Or.inl ⟨u, huV, rfl⟩)
      · exact Or.inr (Or.inr ⟨v, rfl⟩)
    · rw [disjoint_left]
      rintro _ ⟨u, huU, rfl⟩ (⟨v, hvV, huv⟩ | ⟨v, hv⟩)
      · exact Set.disjoint_left.1 hdisj huU (Sum.inl_injective huv ▸ hvV)
      · exact Sum.inl_ne_inr hv.symm
  · exact ⟨range Sum.inl, range Sum.inr, isOpen_range_inl, isOpen_range_inr, ⟨x, rfl⟩, ⟨y', rfl⟩,
      fun z _ ↦ by cases z <;> simp, disjoint_left.2 fun _ ⟨_, h1⟩ ⟨_, h2⟩ ↦
        Sum.inl_ne_inr (h1.trans h2.symm)⟩
  · exact ⟨range Sum.inr, range Sum.inl, isOpen_range_inr, isOpen_range_inl, ⟨y, rfl⟩, ⟨x', rfl⟩,
      fun z _ ↦ by cases z <;> simp, disjoint_left.2 fun _ ⟨_, h1⟩ ⟨_, h2⟩ ↦
        Sum.inl_ne_inr (h2.trans h1.symm)⟩
  · obtain ⟨U, V, hUo, hVo, hyU, hy'V, hcov, hdisj⟩ :=
      TotallySeparatedSpace.isTotallySeparated_univ (x := y) trivial (y := y') trivial
        (fun h ↦ hab (congrArg Sum.inr h))
    refine ⟨Sum.inr '' U, Sum.inr '' V ∪ range Sum.inl, isOpenMap_inr _ hUo,
      (isOpenMap_inr _ hVo).union isOpen_range_inl, ⟨y, hyU, rfl⟩, Or.inl ⟨y', hy'V, rfl⟩, ?_, ?_⟩
    · rintro (u | v) _
      · exact Or.inr (Or.inr ⟨u, rfl⟩)
      · rcases hcov (mem_univ v) with hvU | hvV
        · exact Or.inl ⟨v, hvU, rfl⟩
        · exact Or.inr (Or.inl ⟨v, hvV, rfl⟩)
    · rw [disjoint_left]
      rintro _ ⟨u, huU, rfl⟩ (⟨v, hvV, huv⟩ | ⟨v, hv⟩)
      · exact Set.disjoint_left.1 hdisj huU (Sum.inr_injective huv ▸ hvV)
      · exact Sum.inl_ne_inr hv

/-- A sum with a left summand that is not totally separated is not totally separated. -/
theorem not_totallySeparated_sum_left (h : ¬TotallySeparatedSpace X) :
    ¬TotallySeparatedSpace (X ⊕ Y) := fun _ ↦ by
  apply h
  refine ⟨fun x _ x' _ hxx' ↦ ?_⟩
  obtain ⟨U, V, hUo, hVo, hxU, hx'V, hcov, hdisj⟩ :=
    TotallySeparatedSpace.isTotallySeparated_univ (x := (Sum.inl x : X ⊕ Y)) trivial
      (y := (Sum.inl x' : X ⊕ Y)) trivial (fun he ↦ hxx' (Sum.inl_injective he))
  exact ⟨Sum.inl ⁻¹' U, Sum.inl ⁻¹' V, hUo.preimage continuous_inl, hVo.preimage continuous_inl,
    hxU, hx'V, fun z _ ↦ hcov (mem_univ (Sum.inl z)), hdisj.preimage Sum.inl⟩

/-- A sum with a right summand that is not zero-dimensional is not zero-dimensional. -/
theorem not_zeroDimensional_sum_right (h : ¬ZeroDimensionalSpace Y) :
    ¬ZeroDimensionalSpace (X ⊕ Y) := fun _ ↦
  h (zeroDimensionalSpace_of_isInducing
    (IsEmbedding.inr : IsEmbedding (Sum.inr : Y → X ⊕ Y)).isInducing)

/-- A sum of locally compact spaces is locally compact. Duplicates a lemma pending in pull request
#358 (same contributor). -/
theorem locallyCompact_sum [LocallyCompactSpace X] [LocallyCompactSpace Y] :
    LocallyCompactSpace (X ⊕ Y) := by
  refine ⟨?_⟩
  rintro (x | y) n hn
  · obtain ⟨s, hs, hsn, hsc⟩ := LocallyCompactSpace.local_compact_nhds x (Sum.inl ⁻¹' n)
      (continuous_inl.continuousAt.preimage_mem_nhds hn)
    exact ⟨Sum.inl '' s, isOpenMap_inl.image_mem_nhds hs, by simpa using hsn,
      hsc.image continuous_inl⟩
  · obtain ⟨s, hs, hsn, hsc⟩ := LocallyCompactSpace.local_compact_nhds y (Sum.inr ⁻¹' n)
      (continuous_inr.continuousAt.preimage_mem_nhds hn)
    exact ⟨Sum.inr '' s, isOpenMap_inr.image_mem_nhds hs, by simpa using hsn,
      hsc.image continuous_inr⟩

/-- A sum of `σ`-compact spaces is `σ`-compact. -/
theorem sigmaCompact_sum [SigmaCompactSpace X] [SigmaCompactSpace Y] :
    SigmaCompactSpace (X ⊕ Y) := by
  obtain ⟨K, hKc, hKcov⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  obtain ⟨L, hLc, hLcov⟩ := SigmaCompactSpace.exists_compact_covering (X := Y)
  refine ⟨⟨fun n ↦ Sum.inl '' K n ∪ Sum.inr '' L n,
    fun n ↦ ((hKc n).image continuous_inl).union ((hLc n).image continuous_inr), ?_⟩⟩
  ext (x | y)
  · simp only [mem_iUnion, mem_union, mem_image, mem_univ, iff_true]
    have hx : x ∈ ⋃ n, K n := hKcov ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact ⟨n, Or.inl ⟨x, hn, rfl⟩⟩
  · simp only [mem_iUnion, mem_union, mem_image, mem_univ, iff_true]
    have hy : y ∈ ⋃ n, L n := hLcov ▸ mem_univ y
    obtain ⟨n, hn⟩ := mem_iUnion.1 hy
    exact ⟨n, Or.inr ⟨y, hn, rfl⟩⟩

/-- A sum with a left summand that is not compact is not compact. Duplicates a lemma pending in
pull request #358 (same contributor). -/
theorem not_compact_sum_left (h : ¬CompactSpace X) : ¬CompactSpace (X ⊕ Y) := fun _ ↦
  h (IsClosedEmbedding.inl : IsClosedEmbedding (Sum.inl : X → X ⊕ Y)).compactSpace

/-- A sum with a right summand that is not compact is not compact. Duplicates a lemma pending in
pull request #358 (same contributor). -/
theorem not_compact_sum_right (h : ¬CompactSpace Y) : ¬CompactSpace (X ⊕ Y) := fun _ ↦
  h (IsClosedEmbedding.inr : IsClosedEmbedding (Sum.inr : Y → X ⊕ Y)).compactSpace

/-- A disjoint sum of two nonempty spaces does not have the fixed-point property. -/
theorem not_fixedPointProperty_sum [Nonempty X] [Nonempty Y] :
    ¬FixedPointProperty (X ⊕ Y) := by
  intro h
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  let f : X ⊕ Y → X ⊕ Y := Sum.elim (fun _ ↦ Sum.inr y₀) (fun _ ↦ Sum.inl x₀)
  have hf : Continuous f := continuous_const.sumElim continuous_const
  obtain ⟨z, hz⟩ := h.out f hf
  cases z <;> simp [f] at hz

/-- If `X` is nonempty and zero-dimensional while `Y` is regular and not zero-dimensional, then
`X ⊕ Y` is not homogeneous. -/
theorem not_homogeneous_sum_zeroDim_notZeroDim [Nonempty X] [ZeroDimensionalSpace X]
    [RegularSpace Y] (hY : ¬ZeroDimensionalSpace Y) : ¬HomogeneousSpace (X ⊕ Y) := by
  intro _
  apply hY
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s (hs : IsClopen s) ↦ hs.isOpen)
    fun y W hyW hWo ↦ ?_
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (Sum.inl x₀ : X ⊕ Y) (Sum.inr y)
  let U : Set Y := Sum.inr ⁻¹' (h '' range Sum.inl)
  have hUo : IsOpen U := (h.isOpenMap _ isOpen_range_inl).preimage continuous_inr
  have hyU : y ∈ U := by
    change Sum.inr y ∈ h '' range Sum.inl
    exact ⟨Sum.inl x₀, ⟨x₀, rfl⟩, hh⟩
  obtain ⟨F, hFn, _, hFsub⟩ := exists_mem_nhds_isClosed_subset ((hWo.inter hUo).mem_nhds ⟨hyW, hyU⟩)
  have hV_open : IsOpen (h.symm '' (Sum.inr '' (interior F))) :=
    h.symm.isOpenMap _ (isOpenMap_inr _ isOpen_interior)
  have hpre_open : IsOpen (Sum.inl ⁻¹' (h.symm '' (Sum.inr '' interior F))) :=
    hV_open.preimage continuous_inl
  have hx₀_mem : x₀ ∈ Sum.inl ⁻¹' (h.symm '' (Sum.inr '' interior F)) := by
    refine ⟨Sum.inr y, ⟨y, mem_interior_iff_mem_nhds.2 hFn, rfl⟩, ?_⟩
    rw [← hh, h.symm_apply_apply]
  obtain ⟨C, hCcl, hx₀C, hCsub⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 inferInstance).exists_subset_of_mem_open
      hx₀_mem hpre_open
  let D : Set Y := Sum.inr ⁻¹' (h '' (Sum.inl '' C))
  have hyD : y ∈ D := by
    change Sum.inr y ∈ h '' (Sum.inl '' C)
    exact ⟨Sum.inl x₀, ⟨x₀, hx₀C, rfl⟩, hh⟩
  have hDsubF : D ⊆ F := by
    rintro z ⟨_, ⟨x, hxC, rfl⟩, hz⟩
    obtain ⟨w, ⟨u, hu, rfl⟩, hwu⟩ := hCsub hxC
    have hzx : (Sum.inr u : X ⊕ Y) = Sum.inr z := by
      rw [← hz]
      exact h.symm_apply_eq.1 hwu
    exact interior_subset (Sum.inr_injective hzx ▸ hu)
  have hDopen : IsOpen D :=
    (h.isOpenMap _ (isOpenMap_inl _ hCcl.isOpen)).preimage continuous_inr
  have hDclosed : IsClosed D :=
    (h.isClosedMap _ (IsClosedEmbedding.inl.isClosedMap _ hCcl.isClosed)).preimage continuous_inr
  exact ⟨D, ⟨hDclosed, hDopen⟩, hyD, hDsubF.trans (hFsub.trans inter_subset_left)⟩

/-- Any preconnected subset of `X ⊕ Y` lies inside one of the two summands. -/
private theorem preconnected_sum_subset {s : Set (X ⊕ Y)} (hs : IsPreconnected s) :
    s ⊆ range Sum.inl ∨ s ⊆ range Sum.inr := by
  by_contra h
  push Not at h
  obtain ⟨h1, h2⟩ := h
  obtain ⟨a, ha, ha_not⟩ := not_subset.1 h1
  obtain ⟨b, hb, hb_not⟩ := not_subset.1 h2
  have ha_inr : a ∈ range Sum.inr := by
    cases a with
    | inl x => exact (ha_not ⟨x, rfl⟩).elim
    | inr y => exact ⟨y, rfl⟩
  have hb_inl : b ∈ range Sum.inl := by
    cases b with
    | inl x => exact ⟨x, rfl⟩
    | inr y => exact (hb_not ⟨y, rfl⟩).elim
  obtain ⟨z, _, ⟨x, hx⟩, ⟨y, hy⟩⟩ := hs (range Sum.inl) (range Sum.inr)
    isOpen_range_inl isOpen_range_inr (fun z _ ↦ by cases z <;> simp)
    ⟨b, hb, hb_inl⟩ ⟨a, ha, ha_inr⟩
  exact Sum.inl_ne_inr (hx.trans hy.symm)

/-- If `X` and `Y` are nonempty connected rigid spaces that are not homeomorphic, then `X ⊕ Y` is
rigid. -/
theorem rigid_sum_of_connected_not_homeomorph [Nonempty X]
    [PreconnectedSpace X] [PreconnectedSpace Y] [RigidSpace X] [RigidSpace Y]
    (hneq : ¬Nonempty (X ≃ₜ Y)) : RigidSpace (X ⊕ Y) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hL : h '' range Sum.inl ⊆ range Sum.inl := by
    rcases preconnected_sum_subset
      ((isPreconnected_range continuous_inl).image h h.continuous.continuousOn) with hsub | hsub
    · exact hsub
    · exfalso
      have hR : h.symm '' range Sum.inr ⊆ range Sum.inl := by
        rcases preconnected_sum_subset
          ((isPreconnected_range continuous_inr).image h.symm
            h.symm.continuous.continuousOn) with h1 | h2
        · exact h1
        · obtain ⟨y, hy⟩ := hsub ⟨Sum.inl x₀, ⟨x₀, rfl⟩, rfl⟩
          have : Sum.inl x₀ ∈ h.symm '' range Sum.inr :=
            ⟨Sum.inr y, ⟨y, rfl⟩, by rw [hy, h.symm_apply_apply]⟩
          obtain ⟨y', hy'⟩ := h2 this
          exact (Sum.inl_ne_inr hy'.symm).elim
      let toF : X → Y := fun x ↦ (hsub ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose
      let invF : Y → X := fun y ↦ (hR ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩).choose
      have htoF : ∀ x, Sum.inr (toF x) = h (Sum.inl x) :=
        fun x ↦ (hsub ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose_spec
      have hinvF : ∀ y, Sum.inl (invF y) = h.symm (Sum.inr y) :=
        fun y ↦ (hR ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩).choose_spec
      refine hneq ⟨{
        toFun := toF
        invFun := invF
        left_inv := fun x ↦ Sum.inl_injective (by rw [hinvF, htoF, h.symm_apply_apply])
        right_inv := fun y ↦ Sum.inr_injective (by rw [htoF, hinvF, h.apply_symm_apply])
        continuous_toFun := IsEmbedding.inr.continuous_iff.2 (by
          have : (Sum.inr ∘ toF) = (h ∘ Sum.inl) := funext htoF
          rw [this]; exact h.continuous.comp continuous_inl)
        continuous_invFun := IsEmbedding.inl.continuous_iff.2 (by
          have : (Sum.inl ∘ invF) = (h.symm ∘ Sum.inr) := funext hinvF
          rw [this]; exact h.symm.continuous.comp continuous_inr) }⟩
  have hL_symm : h.symm '' range Sum.inl ⊆ range Sum.inl := by
    rcases preconnected_sum_subset
      ((isPreconnected_range continuous_inl).image h.symm
        h.symm.continuous.continuousOn) with h1 | h2
    · exact h1
    · obtain ⟨x', hx'⟩ := hL ⟨Sum.inl x₀, ⟨x₀, rfl⟩, rfl⟩
      have : Sum.inl x₀ ∈ h.symm '' range Sum.inl :=
        ⟨Sum.inl x', ⟨x', rfl⟩, by rw [hx', h.symm_apply_apply]⟩
      obtain ⟨y', hy'⟩ := h2 this
      exact (Sum.inl_ne_inr hy'.symm).elim
  have hR : h '' range Sum.inr ⊆ range Sum.inr := by
    rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
    cases hz : h (Sum.inr y) with
    | inr y' => exact ⟨y', rfl⟩
    | inl x' =>
      obtain ⟨x'', hx''⟩ := hL_symm ⟨Sum.inl x', ⟨x', rfl⟩, rfl⟩
      have : h.symm (Sum.inl x') = Sum.inr y := by rw [← hz, h.symm_apply_apply]
      exact (Sum.inl_ne_inr (hx''.trans this)).elim
  have hR_symm : h.symm '' range Sum.inr ⊆ range Sum.inr := by
    rintro _ ⟨_, ⟨y, rfl⟩, rfl⟩
    cases hz : h.symm (Sum.inr y) with
    | inr y' => exact ⟨y', rfl⟩
    | inl x' =>
      obtain ⟨x'', hx''⟩ := hL ⟨Sum.inl x', ⟨x', rfl⟩, rfl⟩
      have : h (Sum.inl x') = Sum.inr y := by rw [← hz, h.apply_symm_apply]
      exact (Sum.inl_ne_inr (hx''.trans this)).elim
  let toX : X → X := fun x ↦ (hL ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose
  let invX : X → X := fun x ↦ (hL_symm ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose
  have htoX : ∀ x, Sum.inl (toX x) = h (Sum.inl x) :=
    fun x ↦ (hL ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose_spec
  have hinvX : ∀ x, Sum.inl (invX x) = h.symm (Sum.inl x) :=
    fun x ↦ (hL_symm ⟨Sum.inl x, ⟨x, rfl⟩, rfl⟩).choose_spec
  let fX : X ≃ₜ X :=
    { toFun := toX
      invFun := invX
      left_inv := fun x ↦ Sum.inl_injective (by rw [hinvX, htoX, h.symm_apply_apply])
      right_inv := fun x ↦ Sum.inl_injective (by rw [htoX, hinvX, h.apply_symm_apply])
      continuous_toFun := IsEmbedding.inl.continuous_iff.2 (by
        have : (Sum.inl ∘ toX) = (h ∘ Sum.inl) := funext htoX
        rw [this]; exact h.continuous.comp continuous_inl)
      continuous_invFun := IsEmbedding.inl.continuous_iff.2 (by
        have : (Sum.inl ∘ invX) = (h.symm ∘ Sum.inl) := funext hinvX
        rw [this]; exact h.symm.continuous.comp continuous_inl) }
  let toY : Y → Y := fun y ↦ (hR ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩).choose
  let invY : Y → Y := fun y ↦ (hR_symm ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩).choose
  have htoY : ∀ y, Sum.inr (toY y) = h (Sum.inr y) :=
    fun y ↦ (hR ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩).choose_spec
  have hinvY : ∀ y, Sum.inr (invY y) = h.symm (Sum.inr y) :=
    fun y ↦ (hR_symm ⟨Sum.inr y, ⟨y, rfl⟩, rfl⟩).choose_spec
  let fY : Y ≃ₜ Y :=
    { toFun := toY
      invFun := invY
      left_inv := fun y ↦ Sum.inr_injective (by rw [hinvY, htoY, h.symm_apply_apply])
      right_inv := fun y ↦ Sum.inr_injective (by rw [htoY, hinvY, h.apply_symm_apply])
      continuous_toFun := IsEmbedding.inr.continuous_iff.2 (by
        have : (Sum.inr ∘ toY) = (h ∘ Sum.inr) := funext htoY
        rw [this]; exact h.continuous.comp continuous_inr)
      continuous_invFun := IsEmbedding.inr.continuous_iff.2 (by
        have : (Sum.inr ∘ invY) = (h.symm ∘ Sum.inr) := funext hinvY
        rw [this]; exact h.symm.continuous.comp continuous_inr) }
  have hfX : fX = Homeomorph.refl X := RigidSpace.out fX
  have hfY : fY = Homeomorph.refl Y := RigidSpace.out fY
  ext z
  cases z with
  | inl x =>
    have hx : toX x = x := congrArg (fun g : X ≃ₜ X ↦ g x) hfX
    exact (htoX x).symm.trans (congrArg Sum.inl hx)
  | inr y =>
    have hy : toY y = y := congrArg (fun g : Y ≃ₜ Y ↦ g y) hfY
    exact (htoY y).symm.trans (congrArg Sum.inr hy)

/-! ### Product transfer lemmas -/

/-- A factor of a locally connected product with a nonempty other factor is locally connected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem locallyConnected_of_prod_left [Nonempty Y] [LocallyConnectedSpace (X × Y)] :
    LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨V, hVU, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
    inferInstance (x, y) (U ×ˢ univ) (prod_mem_nhds hU Filter.univ_mem)
  refine ⟨Prod.fst '' V, ?_, isOpenMap_fst _ hVo, ⟨_, hxV, rfl⟩,
    hVc.image _ continuous_fst.continuousOn⟩
  rintro _ ⟨p, hp, rfl⟩
  exact (hVU hp).1

/-- A product with a left factor that is not locally connected is not locally connected. Duplicates
a lemma from pull request #358 (same contributor). -/
theorem not_locallyConnected_prod_left [Nonempty Y] (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (X × Y) := fun _ ↦ h (locallyConnected_of_prod_left (Y := Y))

/-- A product with a right factor that is not locally connected is not locally connected. Duplicates
a lemma from pull request #358 (same contributor). -/
theorem not_locallyConnected_prod_right [Nonempty X] (h : ¬LocallyConnectedSpace Y) :
    ¬LocallyConnectedSpace (X × Y) := fun _ ↦ by
  have _ : LocallyConnectedSpace (Y × X) :=
    (Homeomorph.prodComm X Y).symm.isOpenEmbedding.locallyConnectedSpace
  exact h (locallyConnected_of_prod_left (Y := X))

/-- A product of totally path-disconnected spaces is totally path-disconnected. Duplicates a lemma
from pull request #358 (same contributor). -/
theorem totallyPathDisconnected_prod [TotallyPathDisconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] : TotallyPathDisconnectedSpace (X × Y) := by
  refine ⟨fun a b ⟨γ⟩ ↦ Prod.ext ?_ ?_⟩
  · exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨γ.map continuous_fst⟩
  · exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨γ.map continuous_snd⟩

/-- A product with a noncompact left factor and nonempty right factor is not compact. -/
theorem not_compact_prod_left [Nonempty Y] (h : ¬CompactSpace X) : ¬CompactSpace (X × Y) :=
  fun _ ↦ h ⟨by simpa using (isCompact_univ (X := X × Y)).image continuous_fst⟩

/-- A product with a nonempty left factor and noncompact right factor is not compact. Duplicates a
lemma from pull request #358 (same contributor). -/
theorem not_compact_prod_right [Nonempty X] (h : ¬CompactSpace Y) : ¬CompactSpace (X × Y) :=
  fun _ ↦ h ⟨by simpa using (isCompact_univ (X := X × Y)).image continuous_snd⟩

/-- A product with a non-preconnected left factor and nonempty right factor is not preconnected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_preconnected_prod_left [Nonempty Y] (h : ¬PreconnectedSpace X) :
    ¬PreconnectedSpace (X × Y) := fun _ ↦
  h ⟨by simpa using (isPreconnected_univ (α := X × Y)).image _ continuous_fst.continuousOn⟩

/-- A product with a nonempty left factor and non-preconnected right factor is not preconnected.
Duplicates a lemma from pull request #358 (same contributor). -/
theorem not_preconnected_prod_right [Nonempty X] (h : ¬PreconnectedSpace Y) :
    ¬PreconnectedSpace (X × Y) := fun _ ↦
  h ⟨by simpa using (isPreconnected_univ (α := X × Y)).image _ continuous_snd.continuousOn⟩

/-- A product of a nontrivial space and a nontrivial preconnected space is not biconnected. -/
theorem not_biconnected_prod [PreconnectedSpace Y]
    [Nontrivial X] [Nontrivial Y] : ¬BiconnectedSpace (X × Y) := by
  intro _
  obtain ⟨x₁, x₂, hx⟩ := exists_pair_ne X
  obtain ⟨y₁, y₂, hy⟩ := exists_pair_ne Y
  have h1 : IsPreconnected (({x₁} : Set X) ×ˢ (univ : Set Y)) :=
    isPreconnected_singleton.prod isPreconnected_univ
  have h2 : IsPreconnected (({x₂} : Set X) ×ˢ (univ : Set Y)) :=
    isPreconnected_singleton.prod isPreconnected_univ
  have hdisj : Disjoint (({x₁} : Set X) ×ˢ (univ : Set Y)) (({x₂} : Set X) ×ˢ (univ : Set Y)) := by
    rw [disjoint_left]
    rintro p hp1 hp2
    exact hx (hp1.1.symm.trans hp2.1)
  rcases BiconnectedSpace.subsingleton_or_subsingleton h1 h2 hdisj with hs | hs
  · have hEq : (x₁, y₁) = (x₁, y₂) :=
      hs (show (x₁, y₁) ∈ ({x₁} : Set X) ×ˢ univ from ⟨rfl, trivial⟩)
        (show (x₁, y₂) ∈ ({x₁} : Set X) ×ˢ univ from ⟨rfl, trivial⟩)
    exact hy (congrArg Prod.snd hEq)
  · have hEq : (x₂, y₁) = (x₂, y₂) :=
      hs (show (x₂, y₁) ∈ ({x₂} : Set X) ×ˢ univ from ⟨rfl, trivial⟩)
        (show (x₂, y₂) ∈ ({x₂} : Set X) ×ˢ univ from ⟨rfl, trivial⟩)
    exact hy (congrArg Prod.snd hEq)

/-- A product with a nonempty left factor and non-punctiform right factor is not punctiform. -/
theorem not_punctiform_prod_right [Nonempty X] (hY : ¬PunctiformSpace Y) :
    ¬PunctiformSpace (X × Y) := by
  intro _
  obtain ⟨x₀⟩ := ‹Nonempty X›
  apply hY
  refine ⟨fun K hKc hKconn y₁ hy₁ y₂ hy₂ ↦ ?_⟩
  have hsub := PunctiformSpace.out ((fun y : Y ↦ (x₀, y)) '' K)
    (hKc.image (continuous_const.prodMk continuous_id))
    (hKconn.image _ (continuous_const.prodMk continuous_id).continuousOn)
  exact congrArg Prod.snd (hsub ⟨y₁, hy₁, rfl⟩ ⟨y₂, hy₂, rfl⟩)

/-- A discrete space with two distinct points is not preconnected. Duplicates a lemma pending in
pull request #358 (same contributor). -/
theorem not_preconnected_of_discrete {D : Type*} [TopologicalSpace D] [DiscreteTopology D]
    {a b : D} (hab : a ≠ b) : ¬PreconnectedSpace D := fun _ ↦
  hab (continuous_id.isConst_of_preconnectedSpace a b)

/-! ### Closed-point wedge transfer lemmas -/

/-- The quotient map `X ⊕ Y → WedgeAt X Y x₀ y₀` is continuous and surjective. -/
private theorem wedgeAt_continuous_surjective {x₀ : X} {y₀ : Y} :
    ∃ q : X ⊕ Y → WedgeAt X Y x₀ y₀, Continuous q ∧ Surjective q := by
  refine ⟨Sum.elim WedgeAt.inl WedgeAt.inr,
    WedgeAt.continuous_inl.sumElim WedgeAt.continuous_inr, fun z ↦ ?_⟩
  cases z with
  | glue => exact ⟨Sum.inl x₀, WedgeAt.inl_base⟩
  | left x => exact ⟨Sum.inl x.val, WedgeAt.inl_of_ne x.property⟩
  | right y => exact ⟨Sum.inr y.val, WedgeAt.inr_of_ne y.property⟩

/-- A closed-point wedge of separable spaces is separable. -/
theorem wedge_separableSpace [HasClosedPoint X] [HasClosedPoint Y]
    [SeparableSpace X] [SeparableSpace Y] : SeparableSpace (ClosedPointWedge X Y) := by
  obtain ⟨q, hqc, hqs⟩ := wedgeAt_continuous_surjective
    (x₀ := ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint X))
    (y₀ := ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint Y))
  have _ : SeparableSpace (WedgeAt X Y
      (ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint X))
      (ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint Y))) :=
    hqs.denseRange.separableSpace hqc
  exact (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.surjective.denseRange.separableSpace
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.continuous

/-- A closed-point wedge of compact spaces is compact. -/
theorem wedge_compactSpace [HasClosedPoint X] [HasClosedPoint Y]
    [CompactSpace X] [CompactSpace Y] : CompactSpace (ClosedPointWedge X Y) := by
  obtain ⟨q, hqc, hqs⟩ := wedgeAt_continuous_surjective
    (x₀ := ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint X))
    (y₀ := ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint Y))
  have _ : CompactSpace (WedgeAt X Y
      (ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint X))
      (ClosedPointWedge.canonicalBasepoint (inferInstance : HasClosedPoint Y))) :=
    ⟨by rw [← hqs.range_eq]; exact isCompact_range hqc⟩
  exact (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.compactSpace

/-- If the right summand is not `σ`-compact, the closed-point wedge is not `σ`-compact. -/
theorem wedge_not_sigmaCompact_right [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    (hnot : ¬SigmaCompactSpace Y) : ¬SigmaCompactSpace (ClosedPointWedge X Y) := fun _ ↦ by
  have he : IsClosedEmbedding (WedgeAt.inr (X := X) (Y := Y)
      (x₀ := ClosedPointWedge.canonicalBasepoint hX)
      (y₀ := ClosedPointWedge.canonicalBasepoint hY)) :=
    WedgeAt.isClosedEmbedding_inr (ClosedPointWedge.isClosed_canonicalBasepoint hX)
  have he' : IsClosedEmbedding
      ((ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm ∘
        WedgeAt.inr (X := X) (Y := Y)
          (x₀ := ClosedPointWedge.canonicalBasepoint hX)
          (y₀ := ClosedPointWedge.canonicalBasepoint hY)) :=
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.isClosedEmbedding.comp he
  exact hnot (sigmaCompact_of_isClosedEmbedding he')

/-- If the right summand is not locally compact, the closed-point wedge is not locally compact. -/
theorem wedge_not_locallyCompact_right [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    (hnot : ¬LocallyCompactSpace Y) : ¬LocallyCompactSpace (ClosedPointWedge X Y) := fun _ ↦ by
  have he : IsClosedEmbedding (WedgeAt.inr (X := X) (Y := Y)
      (x₀ := ClosedPointWedge.canonicalBasepoint hX)
      (y₀ := ClosedPointWedge.canonicalBasepoint hY)) :=
    WedgeAt.isClosedEmbedding_inr (ClosedPointWedge.isClosed_canonicalBasepoint hX)
  have he' : IsClosedEmbedding
      ((ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm ∘
        WedgeAt.inr (X := X) (Y := Y)
          (x₀ := ClosedPointWedge.canonicalBasepoint hX)
          (y₀ := ClosedPointWedge.canonicalBasepoint hY)) :=
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.isClosedEmbedding.comp he
  exact hnot (locallyCompact_of_isClosedEmbedding he')

/-- Removing `glue` disconnects `WedgeAt X Y x₀ y₀` when both summands are nontrivial and have
closed basepoints, whereas removing a non-basepoint `x ∈ X` with preconnected complement in `X`
leaves `WedgeAt X Y x₀ y₀` preconnected (when `Y` is preconnected); hence the wedge is not
homogeneous. -/
theorem wedge_not_homogeneous_of_nonCutPoint_left [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [Nontrivial X] [Nontrivial Y] [PreconnectedSpace Y]
    (hnc : ∃ x : X, x ≠ ClosedPointWedge.canonicalBasepoint hX ∧ IsPreconnected ({x}ᶜ : Set X)) :
    ¬HomogeneousSpace (ClosedPointWedge X Y) := by
  intro _
  set x₀ := ClosedPointWedge.canonicalBasepoint hX
  set y₀ := ClosedPointWedge.canonicalBasepoint hY
  have _ : HomogeneousSpace (WedgeAt X Y x₀ y₀) :=
    Homeomorph.homogeneousSpace_of_homeomorph (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))
  obtain ⟨x, hxne, hxconn⟩ := hnc
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) x)
    (WedgeAt.glue : WedgeAt X Y x₀ y₀)
  have hcomp_conn : IsPreconnected (({WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) x}ᶜ) :
      Set (WedgeAt X Y x₀ y₀)) := by
    have hL : IsPreconnected (WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) '' ({x}ᶜ : Set X)) :=
      hxconn.image _ WedgeAt.continuous_inl.continuousOn
    have hR : IsPreconnected (range (WedgeAt.inr (X := X) (x₀ := x₀) (y₀ := y₀))) :=
      isPreconnected_range WedgeAt.continuous_inr
    have hunion : IsPreconnected
        (WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) '' ({x}ᶜ : Set X) ∪
          range (WedgeAt.inr (X := X) (x₀ := x₀) (y₀ := y₀))) :=
      hL.union WedgeAt.glue ⟨x₀, hxne.symm, WedgeAt.inl_base⟩ ⟨y₀, WedgeAt.inr_base⟩ hR
    have heq : WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) '' ({x}ᶜ : Set X) ∪
        range (WedgeAt.inr (X := X) (x₀ := x₀) (y₀ := y₀)) =
        {WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) x}ᶜ := by
      ext z
      cases z with
      | glue =>
        simp only [mem_union, mem_image, mem_compl_iff, mem_singleton_iff, mem_range]
        refine ⟨fun _ hEq ↦ hxne (WedgeAt.inl_injective (hEq.symm.trans WedgeAt.inl_base.symm)),
          fun _ ↦ Or.inr ⟨y₀, WedgeAt.inr_base⟩⟩
      | left a =>
        simp only [mem_union, mem_image, mem_compl_iff, mem_singleton_iff, mem_range]
        constructor
        · rintro (⟨u, hux, hu⟩ | ⟨v, hv⟩)
          · intro hEq
            have : u = x := WedgeAt.inl_injective (hu.trans hEq)
            exact hux this
          · by_cases hv0 : v = y₀
            · rw [hv0, WedgeAt.inr_base] at hv; cases hv
            · rw [WedgeAt.inr_of_ne hv0] at hv; cases hv
        · intro hne
          refine Or.inl ⟨a.val, fun hEq ↦ hne ?_, WedgeAt.inl_of_ne a.property⟩
          rw [← hEq, WedgeAt.inl_of_ne a.property]
      | right b =>
        simp only [mem_union, mem_image, mem_compl_iff, mem_singleton_iff, mem_range]
        refine ⟨fun _ hEq ↦ ?_, fun _ ↦ Or.inr ⟨b.val, WedgeAt.inr_of_ne b.property⟩⟩
        rw [WedgeAt.inl_of_ne hxne] at hEq
        cases hEq
    rwa [heq] at hunion
  have hglue_conn : IsPreconnected (({WedgeAt.glue}ᶜ) : Set (WedgeAt X Y x₀ y₀)) := by
    have himg : h '' ({WedgeAt.inl (Y := Y) (x₀ := x₀) (y₀ := y₀) x}ᶜ) = {WedgeAt.glue}ᶜ := by
      ext z
      simp only [mem_image, mem_compl_iff, mem_singleton_iff]
      constructor
      · rintro ⟨w, hwx, rfl⟩ hzg
        exact hwx (h.injective (hzg.trans hh.symm))
      · intro hzg
        exact ⟨h.symm z, fun hEq ↦ hzg (by rw [← h.apply_symm_apply z, hEq, hh]),
          h.apply_symm_apply z⟩
    rw [← himg]
    exact hcomp_conn.image h h.continuous.continuousOn
  obtain ⟨x₁, hx₁⟩ := exists_ne x₀
  obtain ⟨y₁, hy₁⟩ := exists_ne y₀
  let U : Set (WedgeAt X Y x₀ y₀) := WedgeAt.inl '' ({x₀}ᶜ : Set X)
  let V : Set (WedgeAt X Y x₀ y₀) := WedgeAt.inr '' ({y₀}ᶜ : Set Y)
  have hUo : IsOpen U :=
    WedgeAt.isOpen_image_inl_of_notMem
      (ClosedPointWedge.isClosed_canonicalBasepoint hX).isOpen_compl (by simp)
  have hVo : IsOpen V :=
    WedgeAt.isOpen_image_inr_of_notMem
      (ClosedPointWedge.isClosed_canonicalBasepoint hY).isOpen_compl (by simp)
  have hcov : ({WedgeAt.glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) ⊆ U ∪ V := by
    intro z hz
    cases z with
    | glue => exact (hz rfl).elim
    | left a => exact Or.inl ⟨a.val, a.property, WedgeAt.inl_of_ne a.property⟩
    | right b => exact Or.inr ⟨b.val, b.property, WedgeAt.inr_of_ne b.property⟩
  have hneU : (({WedgeAt.glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) ∩ U).Nonempty :=
    ⟨WedgeAt.inl x₁, fun hEq ↦ hx₁ (WedgeAt.inl_injective (hEq.trans WedgeAt.inl_base.symm)),
      ⟨x₁, hx₁, rfl⟩⟩
  have hneV : (({WedgeAt.glue}ᶜ : Set (WedgeAt X Y x₀ y₀)) ∩ V).Nonempty :=
    ⟨WedgeAt.inr y₁, fun hEq ↦ hy₁ (WedgeAt.inr_injective (hEq.trans WedgeAt.inr_base.symm)),
      ⟨y₁, hy₁, rfl⟩⟩
  obtain ⟨z, _, ⟨u, hu, hzu⟩, ⟨v, hv, hzv⟩⟩ := hglue_conn U V hUo hVo hcov hneU hneV
  exact hu (WedgeAt.inl_eq_inr_iff.1 (hzu.trans hzv.symm)).1

/-- Swapped-summand version of `wedge_not_homogeneous_of_nonCutPoint_left`. -/
theorem wedge_not_homogeneous_of_nonCutPoint_right [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [Nontrivial X] [Nontrivial Y] [PreconnectedSpace X]
    (hnc : ∃ y : Y, y ≠ ClosedPointWedge.canonicalBasepoint hY ∧ IsPreconnected ({y}ᶜ : Set Y)) :
    ¬HomogeneousSpace (ClosedPointWedge X Y) := by
  intro _
  set x₀ := ClosedPointWedge.canonicalBasepoint hX
  set y₀ := ClosedPointWedge.canonicalBasepoint hY
  have e : ClosedPointWedge X Y ≃ₜ ClosedPointWedge Y X :=
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).trans
      ((WedgeAt.swapHomeomorph (x₀ := x₀) (y₀ := y₀)).trans
        (ClosedPointWedge.equivWedgeAt (X := Y) (Y := X)).symm)
  have _ : HomogeneousSpace (ClosedPointWedge Y X) := Homeomorph.homogeneousSpace_of_homeomorph e
  exact wedge_not_homogeneous_of_nonCutPoint_left (X := Y) (Y := X) hnc inferInstance

/-! ### `RigidAttachment` transfer lemmas -/

/-- If `K` is not contractible, then `RigidAttachment K d` is not contractible. -/
theorem rigidAttachment_not_contractible {K : Type} [TopologicalSpace K] {d : ℕ → K}
    (hK : ¬ContractibleSpace K) : ¬ContractibleSpace (RigidAttachment K d) :=
  not_contractible_of_retract (RigidAttachment.isClosedEmbedding_baseIncl (d := d)).continuous
    RigidAttachment.baseRetract.continuous RigidAttachment.baseRetract_baseIncl hK

/-- If `K` is not finite-dimensional, then `RigidAttachment K d` is not finite-dimensional. -/
theorem rigidAttachment_not_finiteDimensional {K : Type} [TopologicalSpace K] {d : ℕ → K}
    (hK : ¬FiniteDimensionalSpace K) : ¬FiniteDimensionalSpace (RigidAttachment K d) := fun _ ↦
  hK (finiteDimensional_of_isClosedEmbedding (RigidAttachment.isClosedEmbedding_baseIncl (d := d)))

/-- If `K` is not totally path-disconnected, then `RigidAttachment K d` is not totally
path-disconnected. -/
theorem rigidAttachment_not_totallyPathDisconnected {K : Type} [TopologicalSpace K] {d : ℕ → K}
    (hK : ¬TotallyPathDisconnectedSpace K) :
    ¬TotallyPathDisconnectedSpace (RigidAttachment K d) := fun hR ↦
  hK ⟨fun _ _ ⟨γ⟩ ↦
    (RigidAttachment.isClosedEmbedding_baseIncl (d := d)).injective
      (hR.eq_of_joined _ _
        ⟨γ.map (RigidAttachment.isClosedEmbedding_baseIncl (d := d)).continuous⟩)⟩

/-- `RigidAttachment K d` is countable-dimensional whenever `K` is countable-dimensional. -/
theorem rigidAttachment_countableDimensional {K : Type} [TopologicalSpace K]
    [CountableDimensionalSpace K] {d : ℕ → K} :
    CountableDimensionalSpace (RigidAttachment K d) := by
  let A : ℕ → Set (RigidAttachment K d)
    | 0 => range (RigidAttachment.baseIncl (d := d))
    | n + 1 => {x : RigidAttachment K d |
        x.val.1 = d n ∧ x.val.2 0 = 0 ∧
          0 < (x.val.2 (RigidAttachmentsConstruction.stemEdge n) : ℝ) ∧
          RigidDendriteConstruction.IsDendritePoint
            (RigidAttachmentsConstruction.unshift n x.val.2)}
  refine countableDimensional_of_iUnion (A := A) ?_ ?_
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    rcases x.property with h0 | ⟨n, h1, hsub⟩
    · exact ⟨0, x.val.1, Subtype.ext (Prod.ext rfl h0.symm)⟩
    · rcases hsub with h0 | ⟨hz0, hpos, hdend⟩
      · exact ⟨0, x.val.1, Subtype.ext (Prod.ext rfl h0.symm)⟩
      · exact ⟨n + 1, h1, hz0, hpos, hdend⟩
  · intro m
    cases m with
    | zero =>
      have e : K ≃ₜ A 0 := (RigidAttachment.isClosedEmbedding_baseIncl (d := d)).toHomeomorph
      exact (Homeomorph.countableDimensionalSpace_iff e).1 inferInstance
    | succ n =>
      have _ : DimAtMostOneSpace RigidDendrite := RigidDendrite.dimAtMostOneSpace
      have _ : SecondCountableTopology RigidDendrite := RigidDendrite.secondCountableTopology
      have _ : CountableDimensionalSpace RigidDendrite :=
        dimAtMostOne_secondCountable_regular_t1_countableDimensional
      let φ : A (n + 1) → RigidDendrite := fun x ↦
        ⟨RigidAttachmentsConstruction.unshift n x.val.val.2, x.property.2.2.2⟩
      have hφ_cont : Continuous φ := by
        refine Continuous.subtype_mk (continuous_pi fun e ↦ ?_) _
        by_cases he : e = 0
        · subst he
          simp only [RigidAttachmentsConstruction.unshift, Function.update_self]
          exact continuous_const
        · simp only [RigidAttachmentsConstruction.unshift, Function.update_of_ne he]
          exact (continuous_apply e).comp (continuous_snd.comp
            (continuous_subtypeVal.comp continuous_subtypeVal))
      have hφ_inj : Injective φ := by
        intro x y hxy
        apply Subtype.ext; apply Subtype.ext
        refine Prod.ext (x.property.1.trans y.property.1.symm) ?_
        funext e
        by_cases he : e = 0
        · subst he; exact x.property.2.1.trans y.property.2.1.symm
        · have := congrFun (congrArg Subtype.val hxy) e
          simpa [φ, RigidAttachmentsConstruction.unshift, Function.update_of_ne he] using this
      let ψ : RigidDendrite → K × (ℕ → I) := fun y ↦ (d n, Function.update y.val 0 0)
      have hψ_cont : Continuous ψ := continuous_const.prodMk (continuous_pi fun e ↦ by
        by_cases he : e = 0
        · subst he
          simp only [Function.update_self]
          exact continuous_const
        · simp only [Function.update_of_ne he]
          exact (continuous_apply e).comp continuous_subtypeVal)
      have hψφ : ∀ x : A (n + 1), ψ (φ x) = x.val.val := fun x ↦ by
        refine Prod.ext x.property.1.symm ?_
        funext e
        by_cases he : e = 0
        · subst he; simpa [ψ, φ] using x.property.2.1.symm
        · simp [ψ, φ, RigidAttachmentsConstruction.unshift, Function.update_of_ne he]
      have hφ_ind : IsInducing φ := by
        refine IsInducing.of_comp hφ_cont hψ_cont ?_
        have hcomp : ψ ∘ φ = (Subtype.val : RigidAttachment K d → K × (ℕ → I)) ∘
            (Subtype.val : A (n + 1) → RigidAttachment K d) := funext hψφ
        rw [hcomp]
        have h1 : IsInducing (Subtype.val : RigidAttachment K d → K × (ℕ → I)) := ⟨rfl⟩
        have h2 : IsInducing (Subtype.val : A (n + 1) → RigidAttachment K d) :=
          IsInducing.subtypeVal
        exact h1.comp h2
      exact countableDimensional_of_isEmbedding ⟨hφ_ind, hφ_inj⟩

end TopologyByExample.OpenProblems.Solutions.Sweep30F2Toolkit
