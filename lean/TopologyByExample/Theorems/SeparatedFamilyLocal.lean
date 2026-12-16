/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Denumerable
public import TopologyByExample.Theorems.LocalParovicenko
public import TopologyByExample.Theorems.SparseTwin040
public import TopologyByExample.Theorems.StoneCechRemainderCopies

/-!
# `TopologyByExample.Theorems.SeparatedFamilyLocal`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SeparatedSequenceClosure
section _Consolidated_001

/-!
# Closures of countable clopen-separated families

Countable clopen separation extends every subset of the discrete family to a
clopen of the ambient space. Its closure is therefore the full ultrafilter
compactification of the indexing set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X ι : Type*} [TopologicalSpace X]

/-- Every subset of a countable clopen-separated family is cut out by an ambient clopen. -/
theorem exists_clopen_trace [Countable ι] [Nonempty ι] (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) (S : Set ι) :
    ∃ C : Clopens X, f ⁻¹' (C : Set X) = S := by
  classical
  let L (i : ι) : Clopens X := if i ∈ S then U i else ⊥
  let R (i : ι) : Clopens X := if i ∈ S then ⊥ else U i
  have hd : Disjoint (⋃ i, (L i : Set X)) (⋃ j, (R j : Set X)) := by
    apply disjoint_iUnion_left.mpr
    intro i
    apply disjoint_iUnion_right.mpr
    intro j
    by_cases hi : i ∈ S
    · by_cases hj : j ∈ S
      · simp [R, hj]
      · have hij : i ≠ j := fun he ↦ hj (he ▸ hi)
        simpa only [L, R, ite_eq_left hi, ite_eq_right hj] using hU hij
    · simp [L, hi]
  obtain ⟨C, hLC, hRC⟩ := hS.indexed L R hd
  refine ⟨C, ?_⟩
  ext i
  constructor
  · intro hiC
    by_contra hi
    have hiR : f i ∈ R i := by simpa only [R, ite_eq_right hi] using hf i
    exact hRC (mem_iUnion.mpr ⟨i, hiR⟩) hiC
  · intro hi
    have hiL : f i ∈ L i := by simpa only [L, ite_eq_left hi] using hf i
    exact hLC (mem_iUnion.mpr ⟨i, hiL⟩)

variable [CompactSpace X] [T2Space X]

/-- The extended value belongs to a clopen exactly when its inverse image
belongs to the ultrafilter. -/
theorem extend_mem_clopen_iff (f : ι → X) (u : Ultrafilter ι) (C : Clopens X) :
    Ultrafilter.extend f u ∈ C ↔ f ⁻¹' (C : Set X) ∈ u := by
  have ht : Tendsto f (u : Filter ι) (𝓝 (Ultrafilter.extend f u)) :=
    ultrafilter_extend_eq_iff.mp rfl
  exact ⟨fun h ↦ ht (C.isOpen.mem_nhds h), fun h ↦ C.isClosed.mem_of_tendsto ht h⟩

/-- The extension of a countable clopen-separated family is a closed embedding. -/
theorem isClosedEmbedding_extend [Countable ι] [Nonempty ι] (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) :
    IsClosedEmbedding (Ultrafilter.extend f) := by
  apply (continuous_ultrafilter_extend f).isClosedEmbedding
  intro u v huv
  apply Ultrafilter.ext
  intro S
  obtain ⟨C, hC⟩ := exists_clopen_trace hS f U hf hU S
  rw [← hC, ← extend_mem_clopen_iff, ← extend_mem_clopen_iff, huv]

/-- The extension has exactly the closure of the original family's image as its range. -/
theorem range_extend_eq_closure (f : ι → X) : range (Ultrafilter.extend f) = closure (range f) := by
  apply Subset.antisymm
  · rintro _ ⟨u, rfl⟩
    have ht : Tendsto f (u : Filter ι) (𝓝 (Ultrafilter.extend f u)) :=
      ultrafilter_extend_eq_iff.mp rfl
    exact mem_closure_of_tendsto ht (Filter.Eventually.of_forall mem_range_self)
  · apply closure_minimal
    · rintro _ ⟨i, rfl⟩
      exact ⟨pure i, ultrafilter_extend_pure f i⟩
    · exact (isCompact_range (continuous_ultrafilter_extend f)).isClosed

/-- A countable clopen-separated family's closure is homeomorphic to its ultrafilter space. -/
def closureHomeomorph [Countable ι] [Nonempty ι] (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) :
    Ultrafilter ι ≃ₜ closure (range f) := by
  let g : Ultrafilter ι → closure (range f) := fun u ↦
    ⟨Ultrafilter.extend f u, (range_extend_eq_closure f) ▸ mem_range_self u⟩
  have hg : Continuous g := (continuous_ultrafilter_extend f).subtype_mk _
  have hi : Function.Injective g := fun u v h ↦
    (isClosedEmbedding_extend hS f U hf hU).injective (congrArg Subtype.val h)
  have hs : Function.Surjective g := by
    intro y
    have hy : y.val ∈ range (Ultrafilter.extend f) := by
      rw [range_extend_eq_closure]
      exact y.property
    obtain ⟨u, hu⟩ := hy
    exact ⟨u, Subtype.ext hu⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g ⟨hi, hs⟩) hg

/-- The closure identification agrees with the original family on principal ultrafilters. -/
@[simp] theorem closureHomeomorph_pure [Countable ι] [Nonempty ι] (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) (i : ι) :
    (closureHomeomorph hS f U hf hU (pure i)).val = f i := ultrafilter_extend_pure f i

end TopologyByExample.ClopenPatterns

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SeparatedSequenceRemainder
section _Consolidated_002

/-!
# Remainders of countable clopen-separated families

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- The remainder of a clopen-separated sequence is a copy of the canonical remainder. -/
def sequenceRemainderHomeomorph (hS : CountableSeparation X)
    (f : ℕ → X) (U : ℕ → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) :
    StoneCechRemainder ≃ₜ ↥(closure (range f) \ range f) := by
  have hi := (isClosedEmbedding_extend hS f U hf hU).injective
  have hfree (u : StoneCechRemainder) : Ultrafilter.extend f u.val ∉ range f := by
    rintro ⟨n, hn⟩
    have he : Ultrafilter.extend f (pure n) = Ultrafilter.extend f u.val := by
      rw [ultrafilter_extend_pure]
      exact hn
    exact u.property ⟨n, hi he⟩
  let g : StoneCechRemainder → ↥(closure (range f) \ range f) := fun u ↦
    ⟨Ultrafilter.extend f u.val,
      ⟨(range_extend_eq_closure f) ▸ mem_range_self u.val, hfree u⟩⟩
  have hg : Continuous g :=
    ((continuous_ultrafilter_extend f).comp continuous_subtypeVal).subtype_mk _
  have hgi : Function.Injective g := fun u v h ↦ Subtype.ext (hi (congrArg Subtype.val h))
  have hgs : Function.Surjective g := by
    intro y
    have hy : y.val ∈ range (Ultrafilter.extend f) := by
      rw [range_extend_eq_closure]
      exact y.property.1
    obtain ⟨u, hu⟩ := hy
    have hup : u ∉ range (pure : ℕ → Ultrafilter ℕ) := by
      rintro ⟨n, rfl⟩
      exact y.property.2 ⟨n, (ultrafilter_extend_pure f n).symm.trans hu⟩
    exact ⟨⟨u, hup⟩, Subtype.ext hu⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g ⟨hgi, hgs⟩) hg

/-- Any countably infinite clopen-separated family has a remainder homeomorphic to N*. -/
theorem exists_homeomorph_countable_remainder {ι : Type*} [Countable ι] [Infinite ι]
    (hS : CountableSeparation X) (f : ι → X) (U : ι → Clopens X)
    (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X)) :
    Nonempty (StoneCechRemainder ≃ₜ ↥(closure (range f) \ range f)) := by
  let e : ℕ ≃ ι := Classical.choice inferInstance
  have hU' : Pairwise fun i j ↦ Disjoint (U (e i) : Set X) (U (e j) : Set X) :=
    fun _ _ h ↦ hU (e.injective.ne h)
  have he : range (f ∘ e) = range f := e.surjective.range_comp f
  have hs : closure (range (f ∘ e)) \ range (f ∘ e) = closure (range f) \ range f := by rw [he]
  exact ⟨(sequenceRemainderHomeomorph hS (f ∘ e) (U ∘ e) (fun i ↦ hf (e i)) hU').trans
    (Homeomorph.setCongr hs)⟩

end TopologyByExample.ClopenPatterns

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.SeparatedFamilyRemainder
section _Consolidated_003

/-!
# Remainders of arbitrary clopen-separated families

The original family is open in its closure. Remainders of subfamilies lie
in the full remainder, and a neighborhood missing a tail sees only the
initial subfamily remainder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X ι : Type*} [TopologicalSpace X] [T1Space X]
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X))

include hf hU

omit [T1Space X] in
/-- Clopen separation makes the indexed family injective. -/
theorem separated_family_injective : Function.Injective f := by
  intro i j he
  by_contra hij
  exact disjoint_left.mp (hU hij) (hf i) (he.symm ▸ hf j)

/-- A clopen piece meets the closure of the family in just its own selected point. -/
theorem eq_of_mem_closure_range_of_mem_piece (i : ι) {x : X}
    (hx : x ∈ closure (range f)) (hxU : x ∈ U i) : x = f i := by
  have hs : range f ⊆ {f i} ∪ (U i : Set X)ᶜ := by
    rintro _ ⟨j, rfl⟩
    by_cases hji : j = i
    · exact Or.inl (hji ▸ rfl)
    · exact Or.inr fun h ↦ disjoint_left.mp (hU hji) (hf j) h
  have hc := closure_minimal hs (isClosed_singleton.union (U i).isClopen.compl.isClosed)
  rcases hc hx with h | h
  · exact h
  · exact (h hxU).elim

/-- The remainder of a clopen-separated family is the closed part outside all its pieces. -/
theorem separated_remainder_eq :
    closure (range f) \ range f = closure (range f) ∩ (⋃ i, (U i : Set X))ᶜ := by
  ext x
  constructor
  · rintro ⟨hx, hxn⟩
    refine ⟨hx, ?_⟩
    intro hm
    obtain ⟨i, hi⟩ := mem_iUnion.mp hm
    exact hxn ⟨i, (eq_of_mem_closure_range_of_mem_piece f U hf hU i hx hi).symm⟩
  · rintro ⟨hx, hxn⟩
    refine ⟨hx, ?_⟩
    rintro ⟨i, rfl⟩
    exact hxn (mem_iUnion.mpr ⟨i, hf i⟩)

/-- The remainder of a clopen-separated family is closed in the ambient space. -/
theorem isClosed_separated_remainder : IsClosed (closure (range f) \ range f) := by
  rw [separated_remainder_eq f U hf hU]
  exact isClosed_closure.inter (isOpen_iUnion fun i ↦ (U i).isOpen).isClosed_compl

omit [T1Space X] in
/-- A family point in the closure of a subfamily must already belong to that subfamily. -/
theorem mem_index_of_mem_closure_image {J : Set ι} {i : ι}
    (hi : f i ∈ closure (f '' J)) : i ∈ J := by
  by_contra hn
  have hs : f '' J ⊆ (U i : Set X)ᶜ := by
    rintro _ ⟨j, hj, rfl⟩ hju
    have hji : j ≠ i := fun he ↦ hn (he ▸ hj)
    exact disjoint_left.mp (hU hji) (hf j) hju
  exact closure_minimal hs (U i).isClopen.compl.isClosed hi (hf i)

omit [T1Space X] in
/-- The remainder of any subfamily lies in the remainder of the full family. -/
theorem subfamily_remainder_subset (J : Set ι) :
    closure (f '' J) \ f '' J ⊆ closure (range f) \ range f := by
  rintro x ⟨hx, hxn⟩
  refine ⟨closure_mono (image_subset_range f J) hx, ?_⟩
  rintro ⟨i, rfl⟩
  exact hxn (mem_image_of_mem f (mem_index_of_mem_closure_image f U hf hU hx))

omit [T1Space X] in
/-- Outside a closed set containing the tail, the full and initial remainders agree. -/
theorem local_remainder_eq {J : Set ι} {C : Set X} (hC : IsClosed C)
    (htail : ∀ i ∉ J, f i ∈ C) :
    (closure (range f) \ range f) ∩ Cᶜ = (closure (f '' J) \ f '' J) ∩ Cᶜ := by
  ext x
  constructor
  · rintro ⟨⟨hx, hxn⟩, hxC⟩
    have hs : range f ⊆ closure (f '' J) ∪ C := by
      rintro _ ⟨i, rfl⟩
      by_cases hi : i ∈ J
      · exact Or.inl (subset_closure (mem_image_of_mem f hi))
      · exact Or.inr (htail i hi)
    have hc := closure_minimal hs (isClosed_closure.union hC)
    refine ⟨⟨(hc hx).resolve_right hxC, fun hm ↦ hxn (image_subset_range f J hm)⟩, hxC⟩
  · rintro ⟨hx, hxC⟩
    exact ⟨subfamily_remainder_subset f U hf hU J hx, hxC⟩

omit hf hU [TopologicalSpace X] [T1Space X] in
/-- The selected points of a subfamily are indexed by the corresponding subtype. -/
theorem range_subfamily (J : Set ι) : range (fun j : J ↦ f j.val) = f '' J := by
  ext x
  constructor
  · rintro ⟨j, rfl⟩
    exact mem_image_of_mem f j.property
  · rintro ⟨j, hj, rfl⟩
    exact ⟨⟨j, hj⟩, rfl⟩

end TopologyByExample.ClopenPatterns

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.SeparatedFamilyLocal
section _Consolidated_004

/-!
# Local remainder models from countable subfamilies

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

universe u v

variable {X : Type u} {ι : Type v} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Away from a closed tail, a separated family's remainder has an open model
in a countable subfamily's remainder. -/
theorem exists_local_remainder_model (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X))
    {J : Set ι} (hJ : J.Countable) (C : Clopens X) (htail : ∀ i ∉ J, f i ∈ C)
    (x : ↥(closure (range f) \ range f)) (hxC : x.val ∉ C) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (g : Y → ↥(closure (range f) \ range f)),
      IsOpenEmbedding g ∧ InfiniteGdeltaInterior Y ∧ x ∈ range g := by
  let R := closure (range f) \ range f
  let Q := closure (f '' J) \ f '' J
  have hlocal : R ∩ (C : Set X)ᶜ = Q ∩ (C : Set X)ᶜ :=
    local_remainder_eq f U hf hU C.isClosed htail
  have hxQ : x.val ∈ Q := by
    have hx : x.val ∈ R ∩ (C : Set X)ᶜ := ⟨x.property, hxC⟩
    exact (hlocal ▸ hx).1
  let : Countable J := hJ.to_subtype
  have hJinf : Infinite J := by
    rcases finite_or_infinite J with h | h
    · let : Finite J := h
      have hfin : (f '' J).Finite := by
        rw [← range_subfamily f J]
        exact finite_range _
      exact (hxQ.2 (hfin.isClosed.closure_eq ▸ hxQ.1)).elim
    · exact h
  let : Infinite J := hJinf
  have hpair : Pairwise fun i j : J ↦ Disjoint (U i.val : Set X) (U j.val : Set X) :=
    fun _ _ h ↦ hU (Subtype.val_injective.ne h)
  obtain ⟨e⟩ := exists_homeomorph_countable_remainder hS (fun j : J ↦ f j.val)
    (fun j : J ↦ U j.val) (fun j ↦ hf j.val) hpair
  have he : closure (range (fun j : J ↦ f j.val)) \ range (fun j : J ↦ f j.val) = Q := by
    rw [range_subfamily]
  let eQ : StoneCechRemainder ≃ₜ Q := e.trans (Homeomorph.setCongr he)
  have hGQ : InfiniteGdeltaInterior Q :=
    StoneCechRemainder.infiniteGdeltaInterior.of_isOpenEmbedding eQ.symm.isOpenEmbedding
  let O := Q ∩ (C : Set X)ᶜ
  have hOQ : O ⊆ Q := inter_subset_left
  have hOR : O ⊆ R := fun y hy ↦ subfamily_remainder_subset f U hf hU J hy.1
  have hopenQ : IsOpen ((Subtype.val : Q → X) ⁻¹' O) := by
    have heq : (Subtype.val : Q → X) ⁻¹' O = Subtype.val ⁻¹' (C : Set X)ᶜ := by
      ext y
      exact and_iff_right y.property
    rw [heq]
    exact C.isClopen.compl.isOpen.preimage continuous_subtypeVal
  have hopenR : IsOpen ((Subtype.val : R → X) ⁻¹' O) := by
    have heq : (Subtype.val : R → X) ⁻¹' O = Subtype.val ⁻¹' (C : Set X)ᶜ := by
      ext y
      constructor
      · exact fun h ↦ h.2
      · intro hy
        change y.val ∈ Q ∩ (C : Set X)ᶜ
        rw [← hlocal]
        exact ⟨y.property, hy⟩
    rw [heq]
    exact C.isClopen.compl.isOpen.preimage continuous_subtypeVal
  have hiQ : IsOpenEmbedding (inclusion hOQ) := IsOpenEmbedding.inclusion hOQ hopenQ
  have hiR : IsOpenEmbedding (inclusion hOR) := IsOpenEmbedding.inclusion hOR hopenR
  refine ⟨↥O, inferInstance, inclusion hOR, hiR, hGQ.of_isOpenEmbedding hiQ, ?_⟩
  exact ⟨⟨x.val, hxQ, hxC⟩, Subtype.ext rfl⟩

end TopologyByExample.ClopenPatterns

end
end _Consolidated_004
