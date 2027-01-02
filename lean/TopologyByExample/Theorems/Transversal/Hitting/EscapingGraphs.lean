/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Raw
public import TopologyByExample.Theorems.Transversal.Hitting.Closed
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Realising a cofinite row ideal by tests on graphs

Assume 𝔟 = 𝔠. For each set of labels outside the prescribed family and
each function f, take the graph of i ↦ 2 f(i) on an infinite subset of
those labels almost disjoint from all earlier members of the family.
A set converges to the corner exactly when it meets each graph finitely.
To capture a member of the family, only the earlier graphs require thinning.
The odd levels give infinite intersection with every row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set
open Cardinal hiding univ

namespace TopologyByExample.Alpha.RowGraphs

open CardinalCharacteristics TopologyByExample.Alpha.Matrix Triple

variable {B : Set (Set ℕ)}

/-- The stages in the initial ordinal of the continuum. -/
private abbrev Stage := continuum.{0}.ord.ToType

/-- Only a small family of earlier stages needs to be considered at a time. -/
private theorem small (hbc : boundingNumber = 𝔠) (a : Stage) :
    #(Iio a) < boundingNumber := by
  have hs : #Stage = 𝔠 := mk_ord_toType _
  exact (mk_Iio_lt a (by rw [hs, Ordinal.type_toType])).trans_eq (hs.trans hbc.symm)

/-- Include the members of B in the same list as the pairs to be obstructed. -/
private theorem enumeration :
    ∃ (J : Stage → Set ℕ) (f : Stage → ℕ → ℕ), ∀ E g, ∃ a, J a = E ∧ f a = g := by
  have he : #Stage = #(Set ℕ × (ℕ → ℕ)) := by
    simp only [Stage, mk_ord_toType, mk_prod, lift_id, mk_set_nat, mk_arrow, mk_nat,
      aleph0_power_aleph0, continuum_mul_self]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨fun a ↦ (e a).1, fun a ↦ (e a).2, fun E g ↦ ?_⟩
  obtain ⟨a, ha⟩ := e.surjective (E, g)
  exact ⟨a, congrArg Prod.fst ha, congrArg Prod.snd ha⟩

/-- Each obstruction has infinite domain inside the requested set of labels.
At a stage devoted to a member of B the empty domain suffices. -/
private theorem support (hbc : boundingNumber = 𝔠) (h : ClosedBelowBounding B)
    (J : Stage → Set ℕ) (a : Stage) :
    ∃ Z : Set ℕ, (J a ∉ B → Z ⊆ J a ∧ Z.Infinite) ∧
      ∀ b ≤ a, J b ∈ B → (Z ∩ J b).Finite := by
  by_cases ha : J a ∈ B
  · exact ⟨∅, fun hn ↦ (hn ha).elim, fun _ _ _ ↦ finite_empty.inter_of_left _⟩
  let G := B ∩ J '' Iio a
  have hs : #G < boundingNumber :=
    (mk_le_mk_of_subset inter_subset_right).trans_lt (mk_image_le.trans_lt (small hbc a))
  obtain ⟨Z, hz, hi, ho⟩ := h.escape ha inter_subset_left hs
  refine ⟨Z, fun _ ↦ ⟨hz, hi⟩, fun b hb hm ↦ ho _ ⟨hm, ?_⟩⟩
  exact ⟨b, hb.lt_of_ne fun he ↦ ha (he ▸ hm), rfl⟩

/-- A point on the graph, using only the even levels of its row. -/
private def mark (f : ℕ → ℕ) (i : ℕ) : D := (i, 2 * f i)

/-- Each test meets a given row in at most one point. -/
private theorem row_finite (f : ℕ → ℕ) (Z : Set ℕ) (i : ℕ) :
    (row i ∩ mark f '' Z).Finite := by
  refine (finite_singleton (mark f i)).subset ?_
  rintro _ ⟨h, j, -, rfl⟩
  exact congrArg (mark f) (show j = i from h)

/-- A cofinite capture contains a graph on all the requested labels. -/
private theorem select {A : Set D} {E : Set ℕ} (h : ∀ i ∈ E, (row i \ A).Finite) :
    ∃ g : ℕ → ℕ, ∀ i ∈ E, mark g i ∈ A := by
  have ex (i : ℕ) : ∃ k, i ∈ E → (i, 2 * k) ∈ A := by
    by_cases hi : i ∈ E
    · obtain ⟨m, hm⟩ := ((h i hi).image Prod.snd).bddAbove
      refine ⟨m + 1, fun _ ↦ ?_⟩
      by_contra hn
      have : 2 * (m + 1) ≤ m := hm ⟨(i, 2 * (m + 1)), ⟨rfl, hn⟩, rfl⟩
      omega
    exact ⟨0, fun he ↦ (hi he).elim⟩
  choose g hg using ex
  exact ⟨g, hg⟩

/-- Thin against the early graphs, then restrict to the requested rows.
Each later graph meets those rows only finitely often. -/
private theorem capture (hbc : boundingNumber = 𝔠) (f : Stage → ℕ → ℕ)
    (Z : Stage → Set ℕ) {E : Set ℕ} (b : Stage)
    (hl : ∀ a ≥ b, (Z a ∩ E).Finite) :
    E ∈ rowIdeal .cofinite (Raw.origin (range fun a ↦ mark (f a) '' Z a)) row := by
  let T (a : Stage) := mark (f a) '' Z a
  obtain ⟨U, -, hu, hf⟩ := WideDiscrete.thin (s := row) (fun _ ↦ to_countable _)
    (fun a : Iio b ↦ (T a)ᶜ)
    (fun a i ↦ by rw [sdiff_compl]; exact row_finite _ _ _) (small hbc b)
  let A := U ∩ Prod.fst ⁻¹' E
  refine ⟨A, (Raw.converges (range T) A).mpr ?_, fun i hi ↦ ?_⟩
  · rintro _ ⟨a, rfl⟩
    rcases lt_or_ge a b with ha | ha
    · have ht : (U ∩ T a).Finite := by simpa only [sdiff_compl] using hf ⟨a, ha⟩
      exact ht.subset (inter_subset_inter inter_subset_left Subset.rfl)
    refine ((hl a ha).image (mark (f a))).subset ?_
    rintro _ ⟨hx, i, hi, rfl⟩
    exact ⟨i, ⟨hi, hx.2⟩, rfl⟩
  exact (hu i).subset fun z hz ↦ ⟨hz.1, fun hm ↦ hz.2
    ⟨hm, show z.1 ∈ E from (show z.1 = i from hz.1).symm ▸ hi⟩⟩

/-- The odd levels converge and have infinite intersection with every row. -/
private theorem odd_levels (f : Stage → ℕ → ℕ) (Z : Stage → Set ℕ) :
    rowIdeal .infinite (Raw.origin (range fun a ↦ mark (f a) '' Z a)) row = univ := by
  let A := {z : D | z.2 % 2 = 1}
  refine rowIdeal.full_iff_takes.mpr ⟨A, (Raw.converges _ A).mpr ?_, fun i ↦ ?_⟩
  · rintro _ ⟨a, rfl⟩
    refine finite_empty.subset ?_
    rintro _ ⟨h, i, -, rfl⟩
    change 2 * f a i % 2 = 1 at h
    omega
  have hj : Function.Injective (fun n : ℕ ↦ (i, 2 * n + 1)) := by
    intro n m he
    have : 2 * n + 1 = 2 * m + 1 := congrArg Prod.snd he
    omega
  refine (infinite_range_of_injective hj).mono ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨rfl, show (2 * n + 1) % 2 = 1 by omega⟩

/-- Under 𝔟 = 𝔠 any family closed below 𝔟 occurs as the cofinite row ideal
of a disjoint array in a countable Hausdorff almost discrete Fréchet–Urysohn
space, with both weaker row ideals full. -/
theorem display (hbc : boundingNumber = 𝔠) (h : ClosedBelowBounding B) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
      Triple.Ground x ∧ Triple.Displays x B univ univ := by
  obtain ⟨J, f, he⟩ := enumeration
  choose Z hz ho using support hbc h J
  let T := range fun a ↦ mark (f a) '' Z a
  have hr : ∀ i, Avoids T (row i) := by
    rintro i _ ⟨a, rfl⟩
    exact row_finite _ _ _
  have hi := odd_levels f Z
  have hh : rowIdeal .hit (Raw.origin T) row = univ :=
    rowIdeal.full_iff.mpr (rowIdeal.infinite_subset (rowIdeal.full_iff.mp hi))
  refine ⟨_, _, Raw.origin T, Raw.ground T hr, row, Raw.rows T hr, Timing.disjoint_rows,
    Subset.antisymm ?_ ?_, hi, hh⟩
  · rintro E ⟨A, ha, hc⟩
    by_contra hn
    obtain ⟨g, hg⟩ := select hc
    obtain ⟨a, rfl, rfl⟩ := he E g
    obtain ⟨hs, hinf⟩ := hz a hn
    have hj : Function.Injective (mark (f a)) := fun _ _ e ↦ congrArg Prod.fst e
    have ht := (Raw.converges T A).mp ha _ (mem_range_self a)
    refine (hinf.image hj.injOn) (ht.subset ?_)
    rintro _ ⟨i, hi, rfl⟩
    exact ⟨hg i (hs hi), mem_image_of_mem _ hi⟩
  intro E hE
  obtain ⟨b, rfl, -⟩ := he E (fun _ ↦ 0)
  exact capture hbc f Z b fun a hab ↦ ho a b hab hE

end TopologyByExample.Alpha.RowGraphs
