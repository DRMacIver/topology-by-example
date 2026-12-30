/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SectionSum.Fixed
public import TopologyByExample.Theorems.SectionSum.Closed
public import TopologyByExample.Theorems.CompactTests

/-!
# The fixed-point property, dense retractions and compact exhaustion

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum

noncomputable section

variable {K : Type} [TopologicalSpace K] {p : Ultrafilter ℕ} {a : ℕ → K}

theorem fixed_point [T2Space K] : FixedPointProperty (Space p a) := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases hn : ∃ x y, f x ≠ f y
  · obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem (fixes_marks hf hn)
    exact ⟨mark p a n, hn⟩
  push Not at hn
  exact ⟨f (mark p a 0), hn _ _⟩

theorem dense_marks : Dense (range (mark p a)) := by
  refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
  obtain ⟨n, h⟩ := Ultrafilter.nonempty_of_mem ((open_iff.mp hv).2 hn)
  exact ⟨mark p a n, h, mem_range_self _⟩

theorem not_closed_retracts [Nontrivial K] : ¬ClosedRetracts (Space p a) := by
  intro h
  let f := mark p a ∘ (@row K p a)
  have hc : Continuous f := by
    apply of_old
    · exact (continuous_of_discreteTopology (f := val ∘ mark p a)).comp continuous_fst
    exact fun _ hv hn ↦ (open_iff.mp hv).2 hn
  have he := h.out (range (mark p a)) f hc (fun _ ↦ mem_range_self _)
    (by rintro _ ⟨_, rfl⟩; rfl)
  obtain ⟨z, hz⟩ := exists_ne (a 0)
  obtain ⟨n, hn⟩ := (closure_minimal (Subset.rfl) he) (dense_marks (put p a (0, z)))
  have h0 : n = 0 := congrArg row hn
  subst n
  exact hz (congrArg (fun x ↦ (val x).2) hn.symm)

theorem hemicompact [CompactSpace K] : CompactTests.Hemicompact (Space p a) := by
  let C (n : ℕ) := put p a '' (Iic n ×ˢ (univ : Set K))
  refine ⟨⟨C, fun n ↦ ((finite_Iic n).isCompact.prod isCompact_univ).image continuous_put,
    fun A ha ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := (finite_rows ha.isCountablyCompact).bddAbove
  exact ⟨n, fun x hx ↦ ⟨val x, ⟨hn (mem_image_of_mem row hx), trivial⟩, rfl⟩⟩

theorem nowhere (hp : (p : Filter ℕ) ≤ cofinite) : NowhereLocallyCompactSpace (Space p a) := by
  refine ⟨fun A ha ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  have h : (row '' A)ᶜ ∈ p := hp (finite_rows ha.isCountablyCompact).compl_mem_cofinite
  obtain ⟨n, h₁, h₂⟩ := Ultrafilter.nonempty_of_mem (inter_mem h
    ((open_iff.mp (isOpen_interior (s := A))).2 ⟨x, hx⟩))
  exact h₁ ⟨mark p a n, interior_subset h₂, rfl⟩

/-- A marked sum of compact rows is hemicompact, but its compact sets have empty interior. -/
theorem compact_rows (hp : (p : Filter ℕ) ≤ cofinite) [CompactSpace K] :
    CompactTests.Hemicompact (Space p a) ∧ NowhereLocallyCompactSpace (Space p a) :=
  ⟨hemicompact, nowhere hp⟩

theorem not_cdh [T2Space K] [SecondCountableTopology K] [∀ x : K, NeBot (𝓝[≠] x)] :
    ¬CountableDenseHomogeneousSpace (Space p a) := by
  intro h
  let B := {x : ℕ × K | x.2 ≠ a x.1}
  have hd : Dense B := by
    refine dense_iff_inter_open.mpr fun W hw ⟨⟨n, x⟩, hx⟩ ↦ ?_
    have hc : Continuous (fun y : K ↦ (n, y)) := continuous_const.prodMk continuous_id
    obtain ⟨y, hy, hne⟩ := dense_iff_inter_open.mp (dense_compl_singleton (a n))
      _ (hw.preimage hc) ⟨x, hx⟩
    exact ⟨(n, y), hy, hne⟩
  obtain ⟨D, hdB, hD, hden⟩ := hd.exists_countable_dense_subset
  have ht : Dense (put p a '' D) :=
    (show Function.Surjective (put p a) from fun x ↦ ⟨val x, rfl⟩).denseRange.dense_image
      continuous_put hden
  obtain ⟨e, he⟩ := h.out _ _ (countable_range _) dense_marks (hD.image _) ht
  have hn : ∃ x y, e x ≠ e y := by
    obtain ⟨x, y, hn⟩ := exists_pair_ne (Space p a)
    exact ⟨x, y, e.injective.ne hn⟩
  obtain ⟨n, hw⟩ := Ultrafilter.nonempty_of_mem (fixes_marks e.continuous hn)
  have hm : mark p a n ∈ e '' range (mark p a) := ⟨_, mem_range_self n, hw⟩
  rw [he] at hm
  obtain ⟨y, hy, he'⟩ := hm
  have heq : y = (n, a n) := congrArg val he'
  subst y
  exact hdB hy rfl

end

end TopologyByExample.SectionSum
