/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Theorems.Compactness

/-!
# TBE-OP-5202: T1, connected, separable, not Lindelöf, countably compact, weakly locally compact

We prove the row using `FRCofinite`, obtained by gluing `CofiniteTopology ℝ` to
`FranklinRajagopalan` along `ℕ` (identifying `nat n` with `(n : ℝ)`). The cofinite line is a dense
open compact connected separable subspace, so `FRCofinite` is connected and separable; every tower
index `i` has the open compact neighbourhood `ℝ ∪ f '' downSet i`, giving weak local compactness;
the space is a union of two sequentially compact images, hence countably compact; it is `T₁`; and
the open cover `{ℝ ∪ inr '' Iic i}` has no countable subcover. A short argument; not claimed as
new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5202

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private inductive FRCofinite : Type
  | real : _root_.CofiniteTopology ℝ → FRCofinite
  | idx : FranklinRajagopalan.Index → FRCofinite

namespace FRCofinite

private def ofFR : FranklinRajagopalan → FRCofinite
  | Sum.inl n => .real (_root_.CofiniteTopology.of (n : ℝ))
  | Sum.inr i => .idx i

private instance : TopologicalSpace FRCofinite where
  IsOpen U := IsOpen (real ⁻¹' U) ∧ IsOpen (ofFR ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, isOpen_univ⟩
  isOpen_inter _ _ h₁ h₂ := ⟨h₁.1.inter h₂.1, h₁.2.inter h₂.2⟩
  isOpen_sUnion S hS :=
    ⟨by rw [Set.preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (hS U hU).1,
     by rw [Set.preimage_sUnion]; exact isOpen_biUnion fun U hU ↦ (hS U hU).2⟩

private theorem continuous_real : Continuous real := continuous_def.2 fun _ hU ↦ hU.1

private theorem continuous_ofFR : Continuous ofFR := continuous_def.2 fun _ hU ↦ hU.2

private theorem real_injective : Function.Injective real := fun _ _ h ↦ by cases h; rfl

private theorem ofFR_injective : Function.Injective ofFR := by
  intro a b hab
  rcases a with m | i <;> rcases b with n | j
  · simp only [ofFR, real.injEq] at hab
    have hmn : (m : ℝ) = (n : ℝ) := congrArg _root_.CofiniteTopology.of.symm hab
    exact congrArg Sum.inl (Nat.cast_injective hmn)
  · simp [ofFR] at hab
  · simp [ofFR] at hab
  · simp only [ofFR, idx.injEq] at hab
    exact congrArg Sum.inr hab

private theorem t1Space : T1Space FRCofinite := by
  refine ⟨fun p ↦ ?_⟩
  rw [← isOpen_compl_iff]
  refine ⟨?_, ?_⟩
  · rcases p with r | i
    · have heq : real ⁻¹' ({real r}ᶜ : Set FRCofinite) = {r}ᶜ := by
        ext x; simp [real_injective.eq_iff]
      rw [heq]
      exact isClosed_singleton.isOpen_compl
    · have heq : real ⁻¹' ({idx i}ᶜ : Set FRCofinite) = Set.univ := by ext x; simp
      rw [heq]
      exact isOpen_univ
  · have hsub : (ofFR ⁻¹' ({p} : Set FRCofinite)).Subsingleton := fun a ha b hb ↦
      ofFR_injective (ha.trans hb.symm)
    rw [Set.preimage_compl]
    exact hsub.finite.isClosed.isOpen_compl

private theorem denseRange_real : DenseRange real := by
  rw [DenseRange, dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨p, hpU⟩ := hUne
  rcases p with r | i
  · exact ⟨real r, hpU, ⟨r, rfl⟩⟩
  · have hi : FranklinRajagopalan.index i ∈ ofFR ⁻¹' U := hpU
    obtain ⟨q, hqU, ⟨n, rfl⟩⟩ :=
      FranklinRajagopalan.dense_range_nat.inter_open_nonempty _ hUo.2 ⟨_, hi⟩
    exact ⟨real (_root_.CofiniteTopology.of (n : ℝ)), hqU, ⟨_, rfl⟩⟩

private theorem preconnectedSpace : PreconnectedSpace FRCofinite :=
  denseRange_real.preconnectedSpace continuous_real

private theorem separableSpace : TopologicalSpace.SeparableSpace FRCofinite :=
  have : TopologicalSpace.SeparableSpace (_root_.CofiniteTopology ℝ) := CofiniteReal.separableSpace
  denseRange_real.separableSpace continuous_real

private theorem seqCompactSpace : SeqCompactSpace FRCofinite := by
  have : SeqCompactSpace (_root_.CofiniteTopology ℝ) := CofiniteReal.seqCompactSpace
  have h1 : IsSeqCompact (Set.range real) :=
    isSeqCompact_univ.image continuous_real.seqContinuous |> fun h ↦ by simpa using h
  have h2 : IsSeqCompact (Set.range ofFR) :=
    isSeqCompact_univ.image continuous_ofFR.seqContinuous |> fun h ↦ by simpa using h
  have huniv : (Set.univ : Set FRCofinite) = Set.range real ∪ Set.range ofFR := by
    ext p
    rcases p with r | i
    · exact ⟨fun _ ↦ Or.inl ⟨r, rfl⟩, fun _ ↦ trivial⟩
    · exact ⟨fun _ ↦ Or.inr ⟨FranklinRajagopalan.index i, rfl⟩, fun _ ↦ trivial⟩
  rw [seqCompactSpace_iff, huniv]
  exact h1.union h2

private noncomputable def openPatch (i : FranklinRajagopalan.Index) : Set FRCofinite :=
  Set.range real ∪ ofFR '' FranklinRajagopalan.downSet i

private theorem ofFR_preimage_range_real :
    ofFR ⁻¹' Set.range real = Set.range FranklinRajagopalan.nat := by
  ext x
  rcases x with n | j
  · exact ⟨fun _ ↦ ⟨n, rfl⟩, fun _ ↦ ⟨_root_.CofiniteTopology.of (n : ℝ), rfl⟩⟩
  · constructor
    · rintro ⟨_, h⟩; cases h
    · rintro ⟨_, h⟩; cases h

private theorem isOpen_openPatch (i : FranklinRajagopalan.Index) : IsOpen (openPatch i) := by
  refine ⟨?_, ?_⟩
  · have heq : real ⁻¹' openPatch i = Set.univ := by
      ext r; simp [openPatch]
    rw [heq]
    exact isOpen_univ
  · rw [openPatch, Set.preimage_union, ofFR_preimage_range_real, ofFR_injective.preimage_image]
    exact FranklinRajagopalan.isOpen_range_nat.union (FranklinRajagopalan.isOpen_downSet i)

private theorem isCompact_openPatch (i : FranklinRajagopalan.Index) : IsCompact (openPatch i) :=
  (isCompact_range continuous_real).union
    ((FranklinRajagopalan.isCompact_downSet i).image continuous_ofFR)

private theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace FRCofinite := by
  refine ⟨fun p ↦ ?_⟩
  rcases p with r | i
  · have hopen : IsOpen (Set.range real) := by
      refine ⟨?_, ?_⟩
      · have heq : real ⁻¹' Set.range real = Set.univ := by ext x; simp
        rw [heq]
        exact isOpen_univ
      · rw [ofFR_preimage_range_real]
        exact FranklinRajagopalan.isOpen_range_nat
    exact ⟨Set.range real, isCompact_range continuous_real, hopen.mem_nhds ⟨r, rfl⟩⟩
  · exact ⟨openPatch i, isCompact_openPatch i,
      (isOpen_openPatch i).mem_nhds
        (Or.inr ⟨FranklinRajagopalan.index i, FranklinRajagopalan.index_mem_downSet_self i, rfl⟩)⟩

private theorem not_lindelofSpace : ¬LindelofSpace FRCofinite := by
  intro hL
  obtain ⟨i₀⟩ := (inferInstance : Nonempty FranklinRajagopalan.Index)
  have hcov : (Set.univ : Set FRCofinite) ⊆ ⋃ i : FranklinRajagopalan.Index, openPatch i := by
    intro p _
    rcases p with r | i
    · exact Set.mem_iUnion.2 ⟨i₀, Or.inl ⟨r, rfl⟩⟩
    · exact Set.mem_iUnion.2 ⟨i, Or.inr ⟨FranklinRajagopalan.index i,
        FranklinRajagopalan.index_mem_downSet_self i, rfl⟩⟩
  obtain ⟨S, hScnt, hScov⟩ :=
    isLindelof_univ.elim_countable_subcover openPatch isOpen_openPatch hcov
  have hcomp : IsCompact (closure (FranklinRajagopalan.index '' S)) :=
    FranklinRajagopalan.isCompact_closure_image_index hScnt
  obtain ⟨α, hα⟩ := FranklinRajagopalan.exists_forall_le_of_isCompact hcomp
  obtain ⟨j₀, hj₀⟩ := exists_gt α
  obtain ⟨i, hiS, hj₀i⟩ := Set.mem_iUnion₂.1 (hScov (Set.mem_univ (idx j₀)))
  rcases hj₀i with ⟨_, h⟩ | ⟨y, hy, hyj⟩
  · cases h
  · have hy' : y = FranklinRajagopalan.index j₀ := ofFR_injective hyj
    have hj₀le : j₀ ≤ i := FranklinRajagopalan.index_mem_downSet.1 (hy' ▸ hy)
    have hile : i ≤ α := hα i (subset_closure ⟨i, hiS, rfl⟩)
    exact not_lt_of_ge (hj₀le.trans hile) hj₀

end FRCofinite

/-- TBE-OP-5202 holds: `FRCofinite` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x067T1AndConnectedAndSeparableAndNotLindelofAndCounH9646D6 := by
  have : SeqCompactSpace FRCofinite := FRCofinite.seqCompactSpace
  exact ⟨FRCofinite, inferInstance,
    FRCofinite.preconnectedSpace,
    inferInstance,
    FRCofinite.not_lindelofSpace,
    FRCofinite.separableSpace,
    FRCofinite.t1Space,
    FRCofinite.weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5202
