/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Approach
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Splitting sets approaching a convergent sequence

Near each term different from the limit a set approaching the
sequence converges to the term. After absorbing almost all of each
of these pieces, the residual set converges to the limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Motion

variable {X : Type*} [TopologicalSpace X] {x : X} {z : ℕ → X} {T K A : Set X}

/-- A piece isolated within the fibre gives ordinary point convergence. -/
theorem Approaches.piece (h : Approaches K T) {V : Set X} (hv : closure V ∩ K ⊆ {x}) :
    Converges x (T ∩ V) := by
  intro U hu
  have hk : K ⊆ interior U ∪ (closure V)ᶜ := by
    intro p hp
    apply or_iff_not_imp_right.mpr
    intro he
    have he' : p = x := hv ⟨not_not.mp he, hp⟩
    exact he'.symm ▸ mem_interior_iff_mem_nhds.mpr hu
  apply (h _ (isOpen_interior.union isClosed_closure.isOpen_compl) hk).subset
  rintro p ⟨⟨hp, hv'⟩, hu'⟩
  exact ⟨hp, fun e ↦ e.elim (fun h' ↦ hu' (interior_subset h'))
    fun h' ↦ h' (subset_closure hv')⟩

/-- Isolate each term distinct from the limit, allowing repetitions
and allowing the limit itself to occur. -/
theorem patches [T2Space X] (hz : Tendsto z atTop (𝓝 x)) (n : ℕ) :
    ∃ V : Set X, IsOpen V ∧ (z n ≠ x → z n ∈ V) ∧
      closure V ∩ insert x (range z) ⊆ {z n} := by
  by_cases hn : z n = x
  · exact ⟨∅, isOpen_empty, fun h ↦ (h hn).elim,
      by rw [closure_empty, empty_inter]; exact empty_subset _⟩
  let a (j : {j // z j ≠ z n}) := z j.val
  have ht : Tendsto a cofinite (𝓝 x) := by
    rw [← Nat.cofinite_eq_atTop] at hz
    exact hz.comp Subtype.val_injective.tendsto_cofinite
  have he : z n ∉ insert x (range a) := by
    rintro (h | ⟨i, h⟩)
    · exact hn h
    exact i.property h
  obtain ⟨U, V, hu, hv, hs, hm, hd⟩ :=
    ht.isCompact_insert_range_of_cofinite.separation_of_notMem he
  refine ⟨V, hv, fun _ ↦ hm, ?_⟩
  rintro p ⟨hp, hw⟩
  have hs' : V ⊆ Uᶜ := fun _ h ↦ disjoint_left.mp hd.symm h
  have hc : p ∉ U := closure_minimal hs' hu.isClosed_compl hp
  rcases hw with rfl | ⟨j, rfl⟩
  · exact (hc (hs (mem_insert _ _))).elim
  exact by_contra fun h' ↦ hc (hs (.inr ⟨⟨j, h'⟩, rfl⟩))

/-- After covering the isolated pieces modulo finite, all remaining
points converge as a set to the distinguished limit. -/
theorem Approaches.remainder (h : Approaches (insert x (range z)) T)
    (hz : Tendsto z atTop (𝓝 x)) {V : ℕ → Set X} (hv : ∀ n, IsOpen (V n))
    (hm : ∀ n, z n ≠ x → z n ∈ V n) (ha : ∀ n, ((T ∩ V n) \ A).Finite) :
    Converges x (T \ A) := by
  intro U hu
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hz.eventually (ho.mem_nhds hx))
  have hc : insert x (range z) ⊆ W ∪ ⋃ i < N, V i := by
    rintro _ (rfl | ⟨i, rfl⟩)
    · exact .inl hx
    by_cases hi : z i ∈ W
    · exact .inl hi
    exact .inr (mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun he ↦ hi (hn i he),
      hm i (fun he ↦ hi (he ▸ hx))⟩)
  have hf := h _ (ho.union <| isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hv i) hc
  apply (hf.union ((finite_Iio N).biUnion (fun i _ ↦ ha i))).subset
  rintro p ⟨⟨hp, hA⟩, he⟩
  apply or_iff_not_imp_right.mpr
  refine fun h' ↦ ⟨hp, ?_⟩
  rintro (hh | hh)
  · exact he (hw hh)
  obtain ⟨i, hi, hV⟩ := mem_iUnion₂.mp hh
  exact h' (mem_iUnion₂.mpr ⟨i, hi, ⟨hp, hV⟩, hA⟩)

end TopologyByExample.Alpha.Motion
