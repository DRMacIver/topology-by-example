/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RemainderAttachment
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactTests

/-!
# Compact Hausdorff tests for ultrafilter attachments

If a map from a compact Hausdorff space hits infinitely many isolated naturals,
choose lifts and extend them over the Stone–Čech compactification. Over the
corresponding clopen part of the remainder this gives a section of the attaching
map. The absence of such sections makes the attachment weak Hausdorff, but
prevents compact Hausdorff subspaces from detecting the dense set of naturals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.UltrafilterAttachment

open Point StoneCechRemainder

variable {G K : Type*} [TopologicalSpace G] [TopologicalSpace K]
  {q : G → StoneCechRemainder}

/-- The attachment map has no continuous section over a nonempty clopen set. -/
@[expose] def NoLocalSection (q : G → StoneCechRemainder) : Prop :=
  ∀ A : Set StoneCechRemainder, IsClopen A → A.Nonempty →
    ¬ ∃ s : A → G, Continuous s ∧ ∀ a, q (s a) = a.val

private theorem in_closure {A : Set ℕ} {p : StoneCechRemainder} (hp : p ∈ basicSet A) :
    p.val ∈ closure ((pure : ℕ → Ultrafilter ℕ) '' A) := by
  refine mem_closure_iff.mpr fun U hu hpu ↦ ?_
  obtain ⟨_, ⟨B, rfl⟩, hb, hs⟩ :=
    ultrafilterBasis_is_basis.exists_subset_of_mem_open hpu hu
  obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem
    (inter_mem (show A ∈ p.val from hp) (show B ∈ p.val from hb))
  exact ⟨pure n, hs (by simpa using hn'), n, hn, rfl⟩

/-- Compact Hausdorff test maps hit only finitely many isolated points. -/
theorem finite_trace [CompactSpace K] [T2Space K] (hq : Continuous q)
    (hn : NoLocalSection q) {f : K → Point q} (hf : Continuous f) :
    (nat ⁻¹' range f).Finite := by
  classical
  let A := nat ⁻¹' range f
  by_contra hinf
  obtain ⟨_, k, _⟩ := (show A.Infinite from hinf).nonempty
  have : Nonempty K := ⟨k⟩
  choose! a ha using fun n (h : n ∈ A) ↦ (show ∃ k, f k = nat n from h)
  let g := f ∘ Ultrafilter.extend a
  have hg : Continuous g := hf.comp (continuous_ultrafilter_extend a)
  have hfix : EqOn (proj ∘ g) id (closure ((pure : ℕ → Ultrafilter ℕ) '' A)) := by
    apply EqOn.closure _ ((continuous_proj hq).comp hg) continuous_id
    rintro _ ⟨n, h, rfl⟩
    simp only [Function.comp_apply, g, ultrafilter_extend_pure, ha n h, id_eq, proj]
  apply hn (basicSet A) (isClopen_basicSet _) (basic_nonempty_of_infinite hinf)
  have lift (p : basicSet A) : ∃ z, tip z = g p.val.val := by
    have he : proj (g p.val.val) = p.val.val := hfix (in_closure p.property)
    cases h : g p.val.val with
    | nat n =>
      rw [h] at he
      exact (p.val.property ⟨n, he⟩).elim
    | tip z => exact ⟨z, rfl⟩
  choose s hs using lift
  refine ⟨s, (isClosedEmbedding_tip (q := q)).isEmbedding.continuous_iff.mpr ?_, fun p ↦ ?_⟩
  · rw [show tip ∘ s = fun p ↦ g p.val.val from funext hs]
    exact hg.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  · apply Subtype.ext
    change proj (tip (q := q) (s p)) = p.val.val
    rw [hs p]
    exact hfix (in_closure p.property)

/-- The trace on the attached Hausdorff space is compact and the other trace is finite. -/
theorem weakHausdorffSpace [T2Space G] (hq : Continuous q) (hn : NoLocalSection q) :
    WeakHausdorffSpace (Point q) := by
  constructor
  intro K _ _ _ f hf
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl]
  refine ⟨(isClosedEmbedding_tip.isCompact_preimage (isCompact_range hf)).isClosed.isOpen_compl,
    fun z _ ↦ ?_⟩
  rw [preimage_compl]
  exact Ultrafilter.compl_mem_iff_notMem.mpr (notMem_of_finite _ (finite_trace hq hn hf))

/-- Maps from compact Hausdorff spaces fail to detect that the naturals are not closed. -/
theorem not_kTwo [Nonempty G] (hq : Continuous q) (hn : NoLocalSection q) :
    ¬ CompactlyGeneratedSpace (Point q) := by
  intro h
  have hc : IsClosed (range (nat (q := q))) := by
    apply CompactlyGeneratedSpace.isClosed'
    intro K _ _ _ f hf
    rw [← Set.preimage_inter_range]
    refine IsClosed.preimage hf ?_
    rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, preimage_inter]
    have he : tip ⁻¹' range (nat (q := q)) = ∅ := by ext; simp
    rw [he, empty_inter, compl_empty]
    refine ⟨isOpen_univ, fun z _ ↦ ?_⟩
    rw [preimage_compl]
    exact Ultrafilter.compl_mem_iff_notMem.mpr (notMem_of_finite _
      ((finite_trace hq hn hf).subset fun _ hi ↦ hi.2))
  obtain ⟨z⟩ := ‹Nonempty G›
  obtain ⟨n, he⟩ := hc.closure_subset (denseRange_nat (tip z))
  cases he

/-- In particular the subspace test fails. -/
theorem not_kThree [Nonempty G] (hq : Continuous q) (hn : NoLocalSection q) :
    ¬ CompactTests.KThree (Point q) := by
  intro h
  exact not_kTwo hq hn CompactTests.three_two

end TopologyByExample.UltrafilterAttachment
