/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Join
public import TopologyByExample.Theorems.ScottGames.ScottGame.CompactOpen

/-!
# Winning without a countable base on the complete lattices

At any positive height stay off the bottom point. All replies
then have countable support. At height one, uncountably many
singletons witness failure of countable character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.SequentialScott.Tokens

namespace TopologyByExample.ScottGame.Columns

variable {P : System}

theorem converges {ι : Type} {f : Filter ι} {y : ι → X P} {x : X P}
    (hh : ∀ s : ℚ, 0 < (s : ℝ) → (s : ℝ) < x.ht → ∀ᶠ i in f, (s : ℝ) < (y i).ht)
    (hm : ∀ a ∉ x.E, ∀ᶠ i in f, a ∉ (y i).E) : Tendsto y f (𝓝 x) := by
  apply tendsto_nhds.mpr
  intro U ho hx
  rcases x.pos.eq_or_lt with he | he
  · exact Eventually.of_forall fun i ↦ (scott_open.mp ho).1 (least he.symm _) hx
  obtain ⟨t, F, ht, h, he⟩ := basis ho hx he
  exact ((hh t ht h.1).and ((eventually_all_finset F).mpr fun a ha ↦
    hm a (h.2 a ha))).mono fun _ hi ↦ he hi

instance : WSpace (X P) := by
  apply wSpace_iff.mpr
  intro x
  rcases x.pos.eq_or_lt with he | he
  · exact ⟨fun _ _ ↦ univ, fun _ _ ↦ ⟨isOpen_univ, subset_univ _⟩,
      fun _ _ _ ho hx ↦ Eventually.of_forall fun _ ↦ (scott_open.mp ho).1
        (least he.symm _) (singleton_subset_iff.mp hx)⟩
  let H := {s : ℚ | 0 < (s : ℝ) ∧ (s : ℝ) < x.ht}
  let B := high P '' H ∪ miss P '' x.Eᶜ
  apply local_tests (open_high P 0 (by simp)) (x := x) (by simpa [high]) B
  · rintro _ (⟨s, hs, rfl⟩ | ⟨a, ha, rfl⟩)
    · exact ⟨open_high _ _ hs.1.le, hs.2⟩
    exact ⟨open_miss _ _, ha⟩
  · intro y hy
    have hp : 0 < y.ht := by simpa [high] using hy
    apply ((countable_range (high P)).union ((y.countable hp).image (miss P))).mono
    rintro _ ⟨(⟨s, _, rfl⟩ | ⟨a, _, rfl⟩), hn⟩
    · exact Or.inl (mem_range_self _)
    exact Or.inr (mem_image_of_mem _ (not_not.mp hn))
  intro z _ h
  exact converges (fun s hs h' ↦ h _ (Or.inl (mem_image_of_mem _ (show s ∈ H from ⟨hs, h'⟩))))
    fun a ha ↦ h _ (Or.inr (mem_image_of_mem _ ha))

/-- The greatest point, with no occupied coordinates. -/
def apex (P : System) : X P :=
  ⟨1, ∅, zero_le_one, le_rfl, fun h ↦ (one_ne_zero h).elim,
    fun t _ _ ↦ P.restrict le_rfl (empty_subset _) (P.one t (Classical.arbitrary _)),
    fun _ h ↦ h.elim⟩

/-- A test point just below the greatest point, carrying one coordinate. -/
def single (P : System) [Free P] (a : OmegaOne) : X P :=
  ⟨1, {a}, zero_le_one, le_rfl, fun h ↦ (one_ne_zero h).elim, fun t _ _ ↦ P.one t a,
    fun b hb j ↦ by rw [Free.trivial_rule]; exact hb⟩

theorem many [Free P] (U : ℕ → Set (X P)) (hu : ∀ n, U n ∈ 𝓝 (apex P)) :
    ∃ a, ∀ n, single P a ∈ U n := by
  choose s F _ hp h using fun n ↦ basis isOpen_interior
    (mem_interior_iff_mem_nhds.mpr (hu n)) (show 0 < (apex P).ht from zero_lt_one)
  have hc := countable_iUnion fun n ↦ (F n).finite_toSet.countable
  obtain ⟨a, _, ha⟩ := not_subset.mp
    (show ¬(univ : Set OmegaOne) ⊆ ⋃ n, (F n : Set OmegaOne) from
      fun he ↦ not_countable_univ (hc.mono he))
  refine ⟨a, fun n ↦ interior_subset (h n ⟨(hp n).1, fun z hz he ↦ ?_⟩)⟩
  have : z = a := he
  exact ha (mem_iUnion.mpr ⟨n, this ▸ hz⟩)

theorem not_first (P : System) [Free P] : ¬FirstCountableTopology (X P) := by
  intro h
  obtain ⟨U, hu⟩ := exists_antitone_basis (𝓝 (apex P))
  obtain ⟨a, ha⟩ := many U hu.mem
  obtain ⟨n, hn⟩ := hu.mem_iff.mp ((open_miss P a).mem_nhds
    (show apex P ∈ miss P a from notMem_empty _))
  exact hn (ha n) (mem_singleton _)

theorem not_td (P : System) [Free P] : ¬TDSpace (X P) := by
  intro h
  obtain ⟨U, Z, hu, hz, he⟩ := h.isLocallyClosed_singleton (apex P)
  obtain ⟨hx, ha⟩ := (he ▸ mem_singleton (apex P) : apex P ∈ U ∩ Z)
  obtain ⟨a, h⟩ := many (fun _ ↦ U) fun _ ↦ hu.mem_nhds hx
  have hm : single P a ∈ Z := closure_minimal (singleton_subset_iff.mpr ha) hz
    (FirstCountableScott.specLE_iff_le.mpr (show single P a ≤ apex P from
      ⟨le_rfl, empty_subset _⟩))
  have eq : single P a = apex P := mem_singleton_iff.mp
    (he.symm ▸ (show single P a ∈ U ∩ Z from ⟨h 0, hm⟩))
  have hmem : a ∈ (single P a).E := mem_singleton _
  rw [eq] at hmem
  exact hmem

theorem not_prespectral (P : System) [Free P] : ¬PrespectralSpace (X P) :=
  fun _ ↦ not_first P first_of_compact_open

end TopologyByExample.ScottGame.Columns
