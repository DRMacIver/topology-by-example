/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Disjoint
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The half property after collapsing a sequence

Half selection at the limit handles the remainders of the disjoint
inputs. The moving test handles all pieces concentrated near the
other terms. Only the moving test uses two indices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] [T2Space X] {x : X} {z : ℕ → X}

namespace Motion

/-- Disjoint selection at the fibre gives uniform pieces covering
infinitely many of the inputs. -/
theorem Half.along (h : Half (insert x (range z))) (hz : Tendsto z atTop (𝓝 x)) :
    HalfAlong x z := by
  intro B hb
  let t (n) := ⋃ i, B n i
  have ht (n) : (t n).Countable := countable_iUnion (hb.count n)
  obtain ⟨A, ha, hf⟩ := h t hb.separate fun n ↦
    ⟨ht n, (hb.uniform n).approaches (mem_insert _ _) (fun _ ↦ .inr (mem_range_self _))
      (hb.converges n)⟩
  choose V hv hm he using patches hz
  let E (i) := (A ∩ V i) ∩ (⋃ n, t n)
  have ht' (i) : Converges (z i) (E i) := (ha.piece (he i)).subset inter_subset_left
  obtain ⟨D, hd, hD⟩ := ha.trim_sequence (B := E) hz
    (fun _ ↦ (countable_iUnion ht).mono inter_subset_right)
    (fun _ ↦ inter_subset_left.trans inter_subset_left) ht'
  refine ⟨D, hd, fun i ↦ (ht' i).subset (hD i).1, hf.mono fun n hn i ↦ ?_⟩
  by_cases hi : z i = x
  · rw [hb.empty n i hi]
    exact finite_empty.sdiff
  have hw := hb.converges n i (V i) ((hv i).mem_nhds (hm i hi))
  apply (((show (t n \ A).Finite from hn).union hw).union (hD i).2).subset
  rintro p ⟨hp, he⟩
  have hp' : p ∈ t n := mem_iUnion.mpr ⟨i, hp⟩
  refine or_iff_not_imp_left.mpr fun h' ↦ ⟨⟨⟨?_, ?_⟩, mem_iUnion.mpr ⟨n, hp'⟩⟩, he⟩
  · exact not_not.mp fun h ↦ h' (.inl ⟨hp', h⟩)
  exact not_not.mp fun h ↦ h' (.inr ⟨hp, h⟩)

/-- Refine the infinite set of inputs once, using half selection at
the distinguished limit to cover their remainders. -/
theorem HalfAlong.half (h : HalfAlong x z) (hz : Tendsto z atTop (𝓝 x))
    (hx : Selects .half x) : Half (insert x (range z)) := by
  intro t ht hs
  obtain ⟨B, hb, he⟩ := exists_arrays hz ht hs
  obtain ⟨D, hd, hD, hi⟩ := h B hb
  let A := ⋃ i, D i
  have ha : Approaches (insert x (range z)) A :=
    hd.approaches (mem_insert _ _) (fun _ ↦ .inr (mem_range_self _)) hD
  have hh : Pairwise (Disjoint on fun n ↦ t n \ A) :=
    fun i j hij ↦ (ht hij).mono sdiff_subset sdiff_subset
  obtain ⟨E, hE, hf⟩ := hx.half_countable hh hi fun n hn ↦
    ⟨(hs n).1.mono sdiff_subset, he n A fun i ↦
      (hn i).subset (sdiff_subset_sdiff_right (subset_iUnion D i))⟩
  refine ⟨A ∪ E, ha.union (of_converges (mem_insert _ _) hE), hf.mono fun n hn ↦ ?_⟩
  exact hn.2.subset fun _ hp ↦ ⟨⟨hp.1, fun h' ↦ hp.2 (.inl h')⟩, fun h' ↦ hp.2 (.inr h')⟩

end Motion

/-- The half level for a single sequence quotient. -/
theorem half_sequence_quotient (hz : Tendsto z atTop (𝓝 x)) :
    Selects .half (Collapse.mk (insert x (range z)) x) ↔
      Selects .half x ∧ Motion.HalfAlong x z := by
  rw [Motion.half_collapse hz.isCompact_insert_range.isClosed (mem_insert _ _)]
  refine ⟨fun h ↦ ⟨?_, h.along hz⟩, fun ⟨hx, ha⟩ ↦ ha.half hz hx⟩
  apply Motion.Half.at_point _ (FirstFibres.collapse hz) rfl
  rwa [collapse_fibre (mem_insert x (range z))]

/-- The moving condition together with the ordinary half property
is equivalent to stability at every collapsed sequence. -/
theorem half_motion : SequenceQuotients .half X ↔
    Space .half X ∧ ∀ (x : X) (z : ℕ → X), Tendsto z atTop (𝓝 x) → Motion.HalfAlong x z := by
  constructor
  · intro h
    exact ⟨⟨fun x ↦ ((half_sequence_quotient tendsto_const_nhds).mp
      (h x (fun _ ↦ x) tendsto_const_nhds)).1⟩, fun x z hz ↦
      ((half_sequence_quotient hz).mp (h x z hz)).2⟩
  exact fun ⟨ho, h⟩ x z hz ↦ (half_sequence_quotient hz).mpr ⟨ho.out _, h x z hz⟩

end TopologyByExample.Alpha
