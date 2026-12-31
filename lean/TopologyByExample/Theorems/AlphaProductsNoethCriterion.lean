/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedBlocks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.WeakBaseLimits

/-!
# The Fréchet test for almost disjoint closed blocks

In a space with an almost disjoint closed subbasis, an infinite subset
of a block converges to every point of that block. A set meeting
infinitely many blocks infinitely must contain an infinite set missing
each block up to finitely many points if the space is Fréchet and has a
point on no infinite block. This test also suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.ClosedBlocks.Presentation

variable {X I : Type*} [TopologicalSpace X] {B : I → Set X}

/-- The infinite traces are the only obstruction to a convergent set. -/
theorem converges_iff (h : Presentation B) {x : X} {A : Set X} :
    Alpha.Converges x A ↔ ∀ i, x ∉ B i → (A ∩ B i).Finite := by
  constructor
  · intro ht i hi
    exact (ht _ ((h.closed i).isOpen_compl.mem_nhds hi)).subset fun _ hz ↦
      ⟨hz.1, fun hn ↦ hn hz.2⟩
  intro hs U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨F, hf, hm, he⟩ := h.basic ho hx
  refine (hf.biUnion fun i hi ↦ hs i (hm i hi)).subset fun z hz ↦ ?_
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (he (show z ∈ Vᶜ from fun h ↦ hz.2 (hv h)))
  exact mem_iUnion₂.mpr ⟨i, hi, hz.1, hzi⟩

/-- Any infinite set that meets each block finitely witnesses hyperconnectedness. -/
theorem hyperconnected (h : Presentation B) {T : Set X} (hi : T.Infinite)
    (hf : ∀ i, (T ∩ B i).Finite) : PreirreducibleSpace X := by
  have hv (x : X) : Alpha.Converges x T := h.converges_iff.mpr fun i _ ↦ hf i
  constructor
  rintro U V hu hv' ⟨x, -, hx⟩ ⟨y, -, hy⟩
  obtain ⟨z, hzt, hz⟩ := hi.exists_notMem_finite
    (((hv x) _ (hu.mem_nhds hx)).union ((hv y) _ (hv'.mem_nhds hy)))
  exact ⟨z, trivial, by_contra fun hn ↦ hz (.inl ⟨hzt, hn⟩),
    by_contra fun hn ↦ hz (.inr ⟨hzt, hn⟩)⟩

/-- Infinite traces on infinitely many blocks force an infinite subset
with only finite traces. -/
@[expose] def Escape (B : I → Set X) : Prop :=
  ∀ A : Set X, {i | (A ∩ B i).Infinite}.Infinite →
    ∃ T ⊆ A, T.Infinite ∧ ∀ i, (T ∩ B i).Finite

/-- The trace test suffices at every point, including points lying on
arbitrarily many infinite blocks. -/
theorem frechet [T1Space X] (h : Presentation B) (he : Escape B) :
    FrechetUrysohnSpace X := by
  constructor
  intro A x hx
  by_cases hm : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ hm, tendsto_const_nhds⟩
  suffices ∃ T ⊆ A, T.Infinite ∧ Alpha.Converges x T by
    obtain ⟨T, ht, hi, hc⟩ := this
    obtain ⟨f, -, hf, hv⟩ := Alpha.tendsto_of_infinite hc hi
    exact ⟨f, fun n ↦ ht (hf n), hv⟩
  let H := {i | (A ∩ B i).Infinite}
  by_cases hi : ∃ i ∈ H, x ∈ B i
  · obtain ⟨i, hi, hxi⟩ := hi
    refine ⟨A ∩ B i, inter_subset_left, hi, h.converges_iff.mpr fun j hj ↦ ?_⟩
    exact (h.small (show i ≠ j from fun e ↦ hj (e ▸ hxi))).subset
      (inter_subset_inter inter_subset_right Subset.rfl)
  by_cases hf : H.Finite
  · let C := ⋃ i ∈ H, B i
    have hn : x ∉ C := by
      intro hx'
      obtain ⟨i, hi', hxi⟩ := mem_iUnion₂.mp hx'
      exact hi ⟨i, hi', hxi⟩
    refine ⟨A \ C, sdiff_subset, ?_, h.converges_iff.mpr fun i _ ↦ ?_⟩
    · intro hfin
      have hc : IsClosed (C ∪ (A \ C)) := (hf.isClosed_biUnion fun i _ ↦ h.closed i).union
        hfin.isClosed
      have hsub : A ⊆ C ∪ (A \ C) := fun z hz ↦
        or_iff_not_imp_left.mpr fun h ↦ ⟨hz, h⟩
      exact (closure_minimal hsub hc hx).elim hn fun h ↦ hm h.1
    by_cases h' : i ∈ H
    · exact finite_empty.subset fun z hz ↦ (hz.1.2 (mem_iUnion₂.mpr ⟨i, h', hz.2⟩)).elim
    exact (not_infinite.mp h').subset (inter_subset_inter sdiff_subset Subset.rfl)
  obtain ⟨T, ht, hti, hf'⟩ := he A hf
  exact ⟨T, ht, hti, h.converges_iff.mpr fun i _ ↦ hf' i⟩

/-- If some point lies on no infinite block then the test is also necessary. -/
theorem frechet_iff [T1Space X] (h : Presentation B) (o : X)
    (ho : ∀ i, o ∈ B i → (B i).Finite) : FrechetUrysohnSpace X ↔ Escape B := by
  refine ⟨fun _ A ha ↦ ?_, h.frechet⟩
  have hc : o ∈ closure (A \ {o}) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨V, hv, hop, hv'⟩ := mem_nhds_iff.mp hu
    obtain ⟨F, hf, -, hF⟩ := h.basic hop hv'
    obtain ⟨i, hi, hn⟩ := ha.exists_notMem_finite hf
    have hfin := hf.biUnion fun j hj ↦ h.small (show i ≠ j from fun he ↦ hn (he.symm ▸ hj))
    obtain ⟨z, hz, hu'⟩ := (show (A ∩ B i).Infinite from hi).exists_notMem_finite (hfin.insert o)
    refine ⟨z, hv ?_, hz.1, fun he ↦ hu' (.inl he)⟩
    by_contra hn'
    obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hF hn')
    exact hu' (.inr (mem_iUnion₂.mpr ⟨j, hj, hz.2, hm⟩))
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hc
  refine ⟨range u, range_subset_iff.mpr fun n ↦ (hu n).1, ?_, fun i ↦ ?_⟩
  · intro hf
    obtain ⟨j, hj⟩ := hf.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦
      mem_range_self n)
    exact (hu j).2 hj
  by_cases hi : o ∈ B i
  · exact (ho i hi).subset inter_subset_right
  exact h.converges_iff.mp (WeakLimits.range_converges ht) i hi

end TopologyByExample.ClosedBlocks.Presentation
