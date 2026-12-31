/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalGridMaximal

/-!
# Compact generation of the ordinal grid

A sequentially closed set containing infinitely many rows or
enlarged columns contains all of both. The compact ordinal interval
then detects the missing endpoint. Its countable ordinals by themselves
cannot reach the endpoint by a sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Topology Filter Cardinal

namespace TopologyByExample.OrdinalGrid

noncomputable section

/-- Continuity on the ordinal interval. Each enlarged column has compact
ordinal trace and no such column contains the endpoint. -/
theorem interval_continuous : Continuous interval := by
  apply presentation.continuous
  rintro (n | y | x)
  · have he : interval ⁻¹' horizontal n = ∅ := by
      refine eq_empty_of_forall_notMem fun a ↦ ?_
      rintro ⟨z, -, hz⟩
      exact cell_ne_interval z a hz
    rw [block, he]
    exact isClosed_empty
  · have he : interval ⁻¹' vertical y =
        (↑) '' (ordAt y) := by
      ext a
      constructor
      · rintro (⟨z, -, hz⟩ | ⟨b, hb, he⟩)
        · exact (cell_ne_interval z a hz).elim
        · exact ⟨b, hb, interval_inj he⟩
      · rintro ⟨b, hb, rfl⟩
        exact base_mem_vertical.mpr hb
    rw [block, he]
    exact ((ord_good y).2.1.image OnePoint.continuous_coe).isClosed
  · exact ((finite_singleton x).preimage interval_inj.injOn).isClosed

private theorem endpoint {A : Set Space} (ha : ∀ a, base a ∈ A)
    (hc : IsClosed (interval ⁻¹' A)) : top ∈ A := by
  have hsub : range ((↑) : OmegaOne → OnePoint OmegaOne) ⊆ interval ⁻¹' A :=
    range_subset_iff.mpr ha
  exact closure_minimal hsub hc (OnePoint.denseRange_coe OnePoint.infty)


/-- No sequence from the complement of the endpoint reaches it,
but the complement is not closed. -/
theorem not_sequential : ¬ SequentialSpace Space := by
  intro h
  have ht := endpoint (A := {top}ᶜ) (fun a he ↦ top_ne_base a (Eq.symm he))
    (complement_seqClosed.isClosed.preimage interval_continuous)
  exact ht rfl

private theorem full_columns {A : Set Space} (ha : IsSeqClosed A)
    (hi : {n | horizontal n ⊆ A}.Infinite) (y : Label) : vertical y ⊆ A := by
  refine presentation.fills (i := .inr (.inl y)) ha ?_
  let v := fun n : ℕ ↦ cell (n, y)
  have hv : Function.Injective v := fun _ _ h ↦ congrArg Prod.fst (cell_inj h)
  refine (hi.image hv.injOn).mono ?_
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨hn (mem_horizontal.mpr rfl), mem_vertical.mpr (.inl rfl)⟩

private theorem full_rows {A : Set Space} (ha : IsSeqClosed A)
    (hi : {y | vertical y ⊆ A}.Infinite) (n : ℕ) : horizontal n ⊆ A := by
  refine presentation.fills (i := .inl n) ha ?_
  let v := fun y : Label ↦ cell (n, y)
  have hv : Function.Injective v := fun _ _ h ↦ congrArg Prod.snd (cell_inj h)
  refine (hi.image hv.injOn).mono ?_
  rintro _ ⟨y, hy, rfl⟩
  exact ⟨hy (mem_vertical.mpr (.inl rfl)), mem_horizontal.mpr rfl⟩

/-- A compact test need only detect one additional point once the
sequential tests have been applied. -/
theorem compactlyGenerated : CompactlyGeneratedSpace Space := by
  refine compactlyGeneratedSpace_of_isClosed fun A h ↦ ?_
  have ha := ClosedBlocks.seqClosed_of_tests h
  by_cases hg : {n | horizontal n ⊆ A}.Finite ∧ {y | vertical y ⊆ A}.Finite
  · refine presentation.closed_of_finite maximal ha ?_
    refine ((hg.1.image (Sum.inl : ℕ → Index)).union
      (hg.2.image fun y ↦ (Sum.inr (.inl y) : Index))).subset ?_
    rintro (n | y | x) ⟨hb, hi⟩
    · exact .inl ⟨n, hb, rfl⟩
    · exact .inr ⟨y, hb, rfl⟩
    · exact (hi (finite_singleton _)).elim
  have hcol : ∀ y, vertical y ⊆ A := by
    apply full_columns ha
    intro hf
    have hr := full_rows ha (fun h' ↦ hg ⟨hf, h'⟩)
    exact infinite_univ (hf.subset fun n _ ↦ hr n)
  have hb (a) : base a ∈ A := by
    apply hcol (code (.inr (.inr (.inl a))))
    rw [base_mem_vertical, ordAt_code]
    exact rfl
  suffices A = Set.univ from this.symm ▸ isClosed_univ
  apply eq_univ_of_forall
  intro x
  rcases cases x with rfl | ⟨a, rfl⟩ | ⟨z, rfl⟩
  · exact endpoint hb (h _ _ interval_continuous)
  · exact hb _
  · exact hcol z.2 (mem_vertical.mpr (.inl rfl))

end

end TopologyByExample.OrdinalGrid
