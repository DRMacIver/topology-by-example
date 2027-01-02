/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Cofinite
public import TopologyByExample.Theorems.Transversal.Hitting.Obstruction

/-!
# Prescribing three row ideals by a cofinite scale

The closure assumption concerns only the first ideal. Meagre restrictions
are required for the first and second. There is no regularity assumption
on the third. In particular the criterion applies to analytic or coanalytic
first and second ideals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation MeasureTheory TallIdeal

namespace RowGraphs

open Triple TopologyByExample.Alpha.Matrix

variable {B H T : Set (Set ℕ)} {X : Set (ℕ → ℕ)}

/-- All sets on which the assigned function fails to bound the test. -/
private def failures (g : B → ℕ → ℕ) (f : ℕ → ℕ) : Set (Set ℕ) :=
  range fun E : B ↦ {n ∈ E.val | g E n < f n}

/-- Avoidance for a small subfamily suffices on a suitable positive set. -/
private theorem avoid_scale (hs : CofiniteScale X) (g : B ↪ X)
    (hb : ClosedBelowBounding B) (hi : B ⊆ H) (hl : WeakLaw H) (hm : MeagreRestrictions H) :
    AvoidsBranches (failures fun E ↦ g E) H := by
  intro f D hd c
  obtain ⟨W, hw, hp, L, hc, hf⟩ := hs.on_positive hl hm f hd
  let A := {E : B | (g E).val ∈ L}
  let K := Subtype.val '' A
  have hk : #K < boundingNumber := by
    apply mk_image_le.trans_lt
    rw [← mk_image_eq (s := A) (Subtype.val_injective.comp g.injective)]
    exact (mk_le_mk_of_subset (show (Subtype.val ∘ g) '' A ⊆ L from
      image_subset_iff.mpr fun _ h ↦ h)).trans_lt hc
  have hsub : K ⊆ B := image_subset_iff.mpr fun E _ ↦ E.property
  obtain ⟨Z, hz, hz', ho, ht⟩ := avoid_branches hk ((hb K hsub hk).trans hi) hl hp c
  refine ⟨Z, hz.trans hw, hz', ?_, ht⟩
  rintro _ ⟨E, rfl⟩
  by_cases he : (g E).val ∈ L
  · exact (ho E.val ⟨E, he, rfl⟩).subset fun _ h ↦ ⟨h.1, h.2.1⟩
  exact (hf _ (g E).property he).subset fun _ h ↦ ⟨hz h.1, h.2.2⟩

/-- The scale gives realisation on a countable Hausdorff almost discrete
Fréchet–Urysohn space. -/
theorem CofiniteScale.display (hs : CofiniteScale X) (hc : #B ≤ #X) (hn : Nested B H T)
    (hb : ClosedBelowBounding B) (hB : MeagreRestrictions B) (hH : MeagreRestrictions H) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Ground y ∧ Displays y B H T := by
  obtain ⟨g⟩ : Nonempty (B ↪ X) := hc
  have h₁ := avoid_scale hs g hb Subset.rfl hn.cofinite hB
  have h₂ := avoid_scale hs g hb hn.first hn.infinite hH
  let G := failures (B := B) fun E ↦ g E
  have hl (f) : orth (orth (G f)) ⊆ B := by
    intro D hd
    by_contra h
    obtain ⟨Z, hz, hi, ho, -⟩ := h₁ f D h (fun _ ↦ ∅)
    exact hi ((hd Z ho).subset (subset_inter hz Subset.rfl))
  have ht (E) (he : E ∈ B) : ∃ u : ℕ → ℕ, ∀ f : ℕ → ℕ, {n ∈ E | u n < f n} ∈ orth (orth (G f)) :=
    ⟨g ⟨E, he⟩, fun _ Z hz ↦ inter_comm Z _ ▸ hz _ (mem_range_self (⟨E, he⟩ : B))⟩
  have hn' : Nested B H H := ⟨hn.cofinite, hn.infinite, hn.infinite, hn.first, Subset.rfl⟩
  obtain ⟨_, _, _, -, hd⟩ := display_of_avoid hn' hl ht h₂ h₂
  obtain ⟨_, p⟩ := of_display hd
  exact presents_iff.mp (p.enlarge hn.hit hn.second)

/-- For analytic or coanalytic first and second ideals the small-family
closure condition is exact if the scale is sufficiently large. -/
theorem CofiniteScale.display_iff (hs : CofiniteScale X) (hc : #B ≤ #X)
    (hB : AnalyticSet (codes B) ∨ AnalyticSet (codes B)ᶜ)
    (hH : AnalyticSet (codes H) ∨ AnalyticSet (codes H)ᶜ) :
    (∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Ground y ∧ Displays y B H T) ↔
      Nested B H T ∧ ClosedBelowBounding B := by
  constructor
  · rintro ⟨_, _, _, _, hd⟩
    exact ⟨hd.nested, hd.closed⟩
  rintro ⟨hn, hb⟩
  exact hs.display hc hn hb (meagreRestrictions_of_analytic hn.cofinite hB)
    (meagreRestrictions_of_analytic hn.infinite hH)

/-- Under the Cohen trace hypotheses not even the fixed block ideal
can occur, so a scale of size continuum is impossible. -/
theorem no_large_scale (h : SetTheory.CohenRowTraces.Hypothesis)
    (hs : CofiniteScale X) : #X < 𝔠 := by
  by_contra! hn
  have hc : #occupancy ≤ #X := (mk_set_le _).trans (by simpa using hn)
  have ha : AnalyticSet (codes occupancy) := by
    have : PolishSpace (ℕ → Bool) := {}
    obtain ⟨F, hf, he⟩ := occupancy_fSigma
    rw [he]
    exact AnalyticSet.iUnion fun n ↦ (hf n).analyticSet
  have ho := occupancy_weakLaw
  obtain ⟨_, _, _, _, _, hr, _, he, -⟩ :=
    (hs.display_iff hc (.inl ha) (.inl ha) (T := occupancy)).mpr
      ⟨⟨ho, ho, ho, Subset.rfl, Subset.rfl⟩, cohen_closed h _ ho⟩
  exact (occupancy_no_rows h).2 _ _ _ hr he

end RowGraphs

end TopologyByExample.Alpha
