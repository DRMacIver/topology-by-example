/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpProjectiveProjection
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems
import Mathlib.Topology.Baire.Lemmas

/-!
# Full countable projections imply pseudocompleteness

Use open cylinders bounded on each specified coordinate. For a nested
sequence, only countably many coordinates appear. Each of them has an
ultrafilter limit, which can be realized simultaneously. Openness of
the projection places this realization in the required closures.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Filter TopologicalSpace
open TopologyByExample.CpIntervalPseudocompact

namespace TopologyByExample.OpenProblems.Resolved.CpProjective

open TkachukCpOpenProblems

variable {X I : Type} [TopologicalSpace X] {e : X → I → ℝ}

private def bounded (e : X → I → ℝ) (U : Set X) : Prop :=
  ∃ F : Finset I,
    (∀ x ∈ U, ∀ y, (∀ i ∈ F, e x i = e y i) → y ∈ U) ∧
    ∀ i ∈ F, ∃ K : Set ℝ, IsCompact K ∧ ∀ x ∈ U, e x i ∈ K

private theorem refine_open (he : IsInducing e) {W : Set X} (ho : IsOpen W)
    (hn : W.Nonempty) : ∃ U, (IsOpen U ∧ U.Nonempty ∧ bounded e U) ∧ U ⊆ W := by
  obtain ⟨B, hb, rfl⟩ := he.isOpen_iff.mp ho
  obtain ⟨x, hx⟩ := hn
  obtain ⟨s, v, hv, hs⟩ := isOpen_pi_iff.mp hb (e x) hx
  let u (i : I) := v i ∩ Ioo (e x i - 1) (e x i + 1)
  have hu : IsOpen ((s : Set I).pi u) :=
    isOpen_set_pi s.finite_toSet fun i hi ↦ (hv i hi).1.inter isOpen_Ioo
  refine ⟨e ⁻¹' (s : Set I).pi u, ⟨hu.preimage he.continuous,
    ⟨x, fun i hi ↦ ⟨(hv i hi).2, sub_lt_self _ zero_lt_one, lt_add_one _⟩⟩, s,
    fun a ha b heq i hi ↦ ?_, fun i hi ↦ ?_⟩,
    fun _ h ↦ hs fun i hi ↦ (h i hi).1⟩
  · exact heq i hi ▸ ha i hi
  · exact ⟨_, isCompact_Icc, fun _ h ↦ Ioo_subset_Icc_self (h i hi).2⟩

/-- A subspace of a real product realizing all countable projections
is pseudocomplete. -/
public theorem pseudo_of_full (he : IsInducing e) (hf : Full e) : IsPseudocomplete X := by
  refine ⟨fun _ ↦ {U | IsOpen U ∧ U.Nonempty ∧ bounded e U},
    fun _ ↦ ⟨fun _ h ↦ ⟨h.1, h.2.1⟩, fun _ ho hn ↦ refine_open he ho hn⟩,
    fun U hU hcl ↦ ?_⟩
  have hanti : Antitone U := antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hcl n)
  choose x hx using fun n ↦ (hU n).2.1
  choose F hdep hk using fun n ↦ (hU n).2.2
  let S := ⋃ n, (F n : Set I)
  have hs : S.Countable := countable_iUnion fun n ↦ (F n).countable_toSet
  let l : Ultrafilter ℕ := Ultrafilter.of atTop
  let z (n : ℕ) := project e S (x n)
  have tail (n : ℕ) : ∀ᶠ m in (l : Filter ℕ), x m ∈ U n :=
    ((eventually_ge_atTop n).filter_mono (Ultrafilter.of_le _)).mono fun m h ↦
      hanti h (hx m)
  have ht (i : S) : ∃ r : ℝ, Tendsto (fun n ↦ z n i) (l : Filter ℕ) (𝓝 r) := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp i.property
    obtain ⟨K, hK, hlim⟩ := hk n i.val hn
    obtain ⟨r, -, hr⟩ := hK.ultrafilter_le_nhds (l.map fun m ↦ z m i)
      (le_principal_iff.mpr ((tail n).mono fun m hm ↦ hlim _ hm))
    exact ⟨r, hr⟩
  choose u hu using ht
  obtain ⟨a, ha⟩ := hf S hs u
  have ht' : Tendsto z (l : Filter ℕ) (𝓝 (project e S a)) := by
    rw [ha]
    exact tendsto_pi_nhds.mpr hu
  have hmem (n : ℕ) : a ∈ closure (U n) := by
    have h : project e S a ∈ closure (project e S '' U n) :=
      mem_closure_of_tendsto ht' ((tail n).mono fun _ hm ↦ mem_image_of_mem _ hm)
    refine closure_mono ?_ ((isOpenMap_project he hf hs).preimage_closure_subset_closure_preimage
      (s := project e S '' U n) h)
    rintro b ⟨c, hc, hbc⟩
    exact hdep n c hc b fun i hi ↦ congrFun hbc ⟨i, mem_iUnion.mpr ⟨n, hi⟩⟩
  exact ⟨a, mem_iInter.mpr fun n ↦ hcl n (hmem (n + 1))⟩

/-- A regular pseudocomplete space is Baire. -/
public theorem baire_of_pseudo [RegularSpace X] (h : IsPseudocomplete X) :
    BaireSpace X := by
  obtain ⟨B, hb, hfin⟩ := h
  refine ⟨fun O ho hd x ↦ mem_closure_iff.mpr fun V hv hx ↦ ?_⟩
  let good (n : ℕ) (U : Set X) := U ∈ B n ∧ U ⊆ O n
  have init : ∃ U, good 0 U ∧ U ⊆ V := by
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (hd 0 x) V hv hx
    obtain ⟨U, hU, hs⟩ := (hb 0).2 _ (hv.inter (ho 0)) ⟨y, hy, hy'⟩
    exact ⟨U, ⟨hU, hs.trans inter_subset_right⟩, hs.trans inter_subset_left⟩
  have step (n : ℕ) (U : Set X) (hU : good n U) :
      ∃ W, good (n + 1) W ∧ closure W ⊆ U := by
    obtain ⟨hu, y, hy⟩ := (hb n).1 U hU.1
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (hd (n + 1) y) U hu hy
    obtain ⟨W, hw, hs⟩ := exists_mem_closure_subset (hb (n + 1)).2
      (hu.inter (ho (n + 1))) ⟨z, hz, hz'⟩
    exact ⟨W, ⟨hw, subset_closure.trans (hs.trans inter_subset_right)⟩,
      hs.trans inter_subset_left⟩
  let next (n : ℕ) (s : {U // good n U}) : {U // good (n + 1) U} :=
    ⟨(step n s.val s.property).choose, (step n s.val s.property).choose_spec.1⟩
  let seq : ∀ n, {U // good n U} :=
    fun n ↦ Nat.rec ⟨init.choose, init.choose_spec.1⟩ next n
  have hcl (n : ℕ) : closure (seq (n + 1)).val ⊆ (seq n).val :=
    (step n _ (seq n).property).choose_spec.2
  obtain ⟨a, ha⟩ := hfin (fun n ↦ (seq n).val) (fun n ↦ (seq n).property.1) hcl
  rw [mem_iInter] at ha
  exact ⟨a, init.choose_spec.2 (ha 0), mem_iInter.mpr fun n ↦ (seq n).property.2 (ha n)⟩

end TopologyByExample.OpenProblems.Resolved.CpProjective
