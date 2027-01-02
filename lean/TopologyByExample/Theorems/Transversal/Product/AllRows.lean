/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Unrestricted
public import TopologyByExample.Theorems.Transversal.Inducing.Projection
public import TopologyByExample.Theorems.Transversal.Submatrix
import TopologyByExample.Theorems.AlphaProductsClosed
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Capturing almost all points of every row

This conclusion is insensitive to repetitions, overlaps and passage
to induced topologies. After removing earlier occurrences of a point,
some rows may be finite. These impose no condition on cofinite capture.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {x : X}

/-- The full hypothesis on arbitrary rows yields cofinite capture in every row. -/
def AllRowsAt (x : X) : Prop :=
  ∀ s, Rows x s → HasFull x s → ∃ A, Converges x A ∧ Captures s A .one

theorem AllRowsAt.unrestricted (h : AllRowsAt x) : UnrestrictedFullAt x := by
  intro s hs ht
  obtain ⟨A, ha, hc⟩ := h s hs ht
  exact ⟨A, ha, infinite_univ.mono fun i _ ↦ hc i⟩

omit [TopologicalSpace X] in
private theorem restore {s : ℕ → Set X} {A : Set X}
    (hc : ∀ n, (disjointed s n \ A).Finite) : Captures s A .one := by
  classical
  intro n
  refine ((finite_Iic n).biUnion fun i _ ↦ hc i).subset ?_
  intro a ha
  have he : ∃ i, a ∈ s i := ⟨n, ha.1⟩
  refine mem_iUnion₂.mpr ⟨Nat.find he, Nat.find_min' he ha.1, ?_, ha.2⟩
  rw [disjointed_eq_inter_compl]
  exact ⟨Nat.find_spec he, mem_iInter₂.mpr fun _ h ↦ Nat.find_min he h⟩

/-- An all-row test on disjoint infinite rows can be applied to
possibly finite traces provided the full hypothesis survives reindexing. -/
theorem capture_traces
    (h : ∀ s, Rows x s → Pairwise (Disjoint on s) → HasFull x s →
      ∃ A, Converges x A ∧ Captures s A .one)
    {s : ℕ → Set X} (hs : ∀ i, (s i).Countable ∧ Converges x (s i))
    (ht : ∀ e : ℕ → ℕ, Injective e → HasFull x (s ∘ e)) :
    ∃ A, Converges x A ∧ Captures s A .one := by
  classical
  let d := disjointed s
  let J := {i | (d i).Infinite}
  have sub (i) : d i ⊆ s i := disjointed_le _ _
  have hd (i) := (hs i).2.subset (sub i)
  rcases J.finite_or_infinite with hf | hi
  · refine ⟨⋃ i ∈ J, d i, ?_, restore fun i ↦ ?_⟩
    · intro U hu
      refine (hf.biUnion fun i _ ↦ hd i U hu).subset fun a ha ↦ ?_
      obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp ha.1
      exact mem_iUnion₂.mpr ⟨i, hi, he, ha.2⟩
    by_cases hj : i ∈ J
    · exact finite_empty.subset fun _ ha ↦ (ha.2 (mem_iUnion₂.mpr ⟨i, hj, ha.1⟩)).elim
    exact (not_infinite.mp (show ¬(d i).Infinite from hj)).subset sdiff_subset
  let e := Nat.nth (fun i ↦ (d i).Infinite)
  have he : Injective e := Nat.nth_injective hi
  have hr : Rows x (d ∘ e) :=
    fun i ↦ ⟨(hs _).1.mono (sub _), Nat.nth_mem_of_infinite hi i, hd _⟩
  have hall : HasFull x (d ∘ e) :=
    fun t hsub ↦ ht e he t (fun j ↦ (hsub j).trans (sub (e j)))
  obtain ⟨A, ha, hc⟩ := h _ hr (fun _ _ hij ↦ disjoint_disjointed s (he.ne hij)) hall
  refine ⟨A, ha, restore fun i ↦ ?_⟩
  by_cases hj : i ∈ J
  · obtain ⟨n, rfl⟩ : i ∈ range e := Nat.subset_range_nth hj
    exact hc n
  exact (not_infinite.mp (show ¬(d i).Infinite from hj)).subset sdiff_subset

/-- Disjoint rows suffice, even though all rows must be captured. -/
theorem allRowsAt_iff_disjoint : AllRowsAt x ↔
    ∀ s, Rows x s → Pairwise (Disjoint on s) → HasFull x s →
      ∃ A, Converges x A ∧ Captures s A .one := by
  refine ⟨fun h s hs _ ↦ h s hs, fun h s hs ht ↦ ?_⟩
  exact capture_traces h (fun i ↦ ⟨(hs i).1, (hs i).2.2⟩)
    fun _ he ↦ ht.reindex hs he (fun _ ↦ Subset.rfl)

/-- Cofinite capture of every row lifts along an inducing map
without a bound on the sizes of its fibres. -/
theorem AllRowsAt.of_inducing {f : X → Y} (h : AllRowsAt (f x)) (hf : IsInducing f) :
    AllRowsAt x := by
  intro s hs ht
  have hi (i) : (f '' s i).Countable ∧ Converges (f x) (f '' s i) :=
    ⟨(hs i).1.image _, (hs i).2.2.map hf.continuous⟩
  obtain ⟨A, ha, hc⟩ := capture_traces (allRowsAt_iff_disjoint.mp h) hi
    (fun _ he ↦ (ht.reindex hs he (fun _ ↦ Subset.rfl)).image hf.continuous)
  obtain ⟨B, hb, hl⟩ := hs.lift_inducing hf ha
  exact ⟨B, hb, fun i ↦ (hl i).1 (hc i)⟩

end TopologyByExample.Alpha.Transversal
