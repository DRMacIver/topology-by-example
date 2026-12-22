/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StageCover
public import TopologyByExample.Theorems.LocalProperties
import Mathlib.Basic.Finite.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Order.Interval.Finset.Nat

/-!
# Finite open neighbourhoods of staged labellings

An upper bound on the height leaves finitely many stages and finitely many
positions in the word. Prescribing one label then forces all other labels
to lie in a fixed finite set by the ratio condition. These restrictions are
open and give a countable cover by finite open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.StageLabels

open Stage

variable {G : Type*} [Group G] [Countable G]

private theorem finite_stages (m : ℕ) : {s : Stage | height s ≤ m}.Finite := by
  refine (((finite_Iic m).image v).union ((finite_Iic m).image e)).subset ?_
  rintro (n | n) hn
  · exact Or.inl ⟨n, hn, rfl⟩
  · exact Or.inr ⟨n, hn, rfl⟩

private def test (m i : ℕ) (a : G) : Set (Total G) :=
  {x | height x.val.2 ≤ m ∧ x.val.1.val.val i = some a}

private theorem open_test (m i : ℕ) (a : G) : IsOpen (test m i a) := by
  have h₁ : Continuous (fun x : Total G ↦ x.val.1) := continuous_subtypeVal.fst
  have h₂ : Continuous (fun x : Total G ↦ x.val.2) := continuous_subtypeVal.snd
  exact ((open_height_le m).preimage h₂).inter ((FiniteLabels.open_slice i a).preimage h₁)

private theorem finite_test (m i : ℕ) (a : G) : (test m i a).Finite := by
  let A := insert none (some '' ((a * ·) '' RatioBlocks.D G m))
  have ha : A.Finite := (((RatioBlocks.finite m).image _).image _).insert _
  have hw : {w : Fin (m + 1) → Option G | ∀ j, w j ∈ A}.Finite :=
    Set.Finite.pi' fun _ ↦ ha
  let f (x : Total G) := (x.val.2, fun j : Fin (m + 1) ↦ x.val.1.val.val j)
  refine Set.Finite.of_injOn (f := f) ?_ ?_ ((finite_stages m).prod hw)
  · intro x hx
    refine ⟨hx.1, fun j ↦ ?_⟩
    change x.val.1.val.val j ∈ A
    cases he : x.val.1.val.val j with
    | none => exact mem_insert _ _
    | some b =>
      have h := (x.property.mono hx.1).ratios a ⟨i, hx.2⟩ b ⟨j, he⟩
      exact Or.inr (mem_image_of_mem _ ⟨a⁻¹ * b, h, mul_inv_cancel_left a b⟩)
  · intro x hx y hy he
    refine Subtype.ext (Prod.ext ?_ (congrArg Prod.fst he))
    refine Subtype.ext (PartialLabels.Total.ext (funext fun j ↦ ?_))
    rcases le_or_gt j m with hj | hj
    · exact congrFun (congrArg Prod.snd he) ⟨j, Nat.lt_succ_of_le hj⟩
    · exact ((x.property.mono hx.1).bound j hj).trans ((y.property.mono hy.1).bound j hj).symm

/-- Each word carries a label that can be fixed in a finite open neighbourhood. -/
theorem total_finite_open (x : Total G) : ∃ U : Set (Total G), x ∈ U ∧ IsOpen U ∧ U.Finite := by
  obtain ⟨i, a, ha⟩ := x.val.1.val.nonblank
  exact ⟨test (height x.val.2) i a, ⟨le_rfl, ha⟩, open_test .., finite_test ..⟩

/-- The staged labellings form a locally finite space. -/
theorem total_locallyFinite : LocallyFiniteSpace (Total G) := by
  constructor
  intro x
  obtain ⟨U, hx, ho, hf⟩ := total_finite_open x
  exact ⟨U, ho.mem_nhds hx, hf⟩

/-- A compact set of staged labellings is covered by finitely many finite sets. -/
theorem finite_of_compact {K : Set (Total G)} (hk : IsCompact K) : K.Finite := by
  choose U hu hf using (total_locallyFinite (G := G)).out
  obtain ⟨t, -, ht⟩ := hk.elim_nhds_subcover U fun x _ ↦ hu x
  exact (t.finite_toSet.biUnion fun x _ ↦ hf x).subset ht

/-- The images of finite open neighbourhoods are finite open neighbourhoods of orbits. -/
theorem finite_open (x : Space G) : ∃ U : Set (Space G), x ∈ U ∧ IsOpen U ∧ U.Finite := by
  obtain ⟨y, rfl⟩ := quotient_covering.surjective x
  obtain ⟨U, hy, ho, hf⟩ := total_finite_open y
  exact ⟨project '' U, mem_image_of_mem _ hy,
    quotient_covering.isCoveringMap.isOpenMap U ho, hf.image _⟩

/-- The orbit space is locally finite. -/
theorem locallyFinite : LocallyFiniteSpace (Space G) := by
  constructor
  intro x
  obtain ⟨U, hx, ho, hf⟩ := finite_open x
  exact ⟨U, ho.mem_nhds hx, hf⟩

/-- There are countably many choices of height bound, position and label. -/
theorem total_countable : Countable (Total G) := by
  apply countable_univ_iff.mp
  refine (countable_iUnion fun m ↦ countable_iUnion fun i ↦
    countable_iUnion fun a : G ↦ (finite_test m i a).countable).mono fun x _ ↦ ?_
  obtain ⟨i, a, ha⟩ := x.val.1.val.nonblank
  exact mem_iUnion₂.mpr ⟨height x.val.2, i, mem_iUnion.mpr ⟨a, le_rfl, ha⟩⟩

/-- The orbit space is a quotient of a countable set. -/
theorem countable : Countable (Space G) := by
  have : Countable (Total G) := total_countable
  exact quotient_covering.surjective.countable

end TopologyByExample.StageLabels
