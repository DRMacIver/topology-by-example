/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Positive
public import TopologyByExample.Spaces.FiniteRows.Games
public import TopologyByExample.Spaces.FiniteRows.Local
public import TopologyByExample.Theorems.FiniteRows.Network
public import TopologyByExample.Spaces.FiniteRows.Limits
public import TopologyByExample.Theorems.FiniteRows.Symmetry
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Door

/-!
# Countable rows indexed by the real line

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open Cardinal CoverGames

/-- A real line's worth of countably infinite rows. -/
abbrev Space := WithTopology (ℝ × ℕ) (topology Prod.fst)

/-- The row containing a point. -/
def label (x : Space) : ℝ := x.ofTopology.1

/-- The canonical point at a specified row and height. -/
def point (r : ℝ) (n : ℕ) : Space := .toTopology _ (r, n)

/-- The defining open-set criterion. -/
theorem rows : Rows label := by
  intro U
  change ((WithTopology.toTopology (topology (Prod.fst : ℝ × ℕ → ℝ)) ⁻¹' U).Nonempty →
    (Prod.fst '' (WithTopology.toTopology _ ⁻¹' U)ᶜ).Finite) ↔ _
  constructor
  · rintro hu ⟨x, hx⟩
    refine (hu ⟨x.ofTopology, hx⟩).subset ?_
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨y.ofTopology, hy, rfl⟩
  · rintro hu ⟨x, hx⟩
    refine (hu ⟨.toTopology _ x, hx⟩).subset ?_
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨.toTopology _ y, hy, rfl⟩

theorem full : range label = Set.univ :=
  eq_univ_of_forall (fun i ↦ ⟨point i 0, rfl⟩)

theorem row_countable (i : ℝ) : (label ⁻¹' {i}).Countable := by
  refine (countable_range (point i)).mono fun x hx ↦ ?_
  obtain rfl : label x = i := hx
  exact ⟨x.ofTopology.2, rfl⟩

theorem all_large : large label = Set.univ := by
  refine eq_univ_of_forall fun i ↦ ?_
  have hi : Injective (point i) := fun _ _ he ↦ congrArg (fun x : Space ↦ x.ofTopology.2) he
  exact (infinite_range_of_injective hi).mono (by rintro _ ⟨_, rfl⟩; exact rfl)

theorem uncountable_labels : ¬(range label).Countable := by
  rw [full, countable_univ_iff]
  exact not_countable

theorem continuum_labels : #(range label) = 𝔠 := by rw [full, mk_univ, mk_real]

theorem infinite_labels : (range label).Infinite := by rw [full]; exact infinite_univ

instance : T1Space Space := rows.t1

theorem hyperconnected : PreirreducibleSpace Space := rows.hyperconnected infinite_labels

theorem coherent : CoherentSpace Space := rows.coherent

theorem nowhere : NowhereLocallyCompactSpace Space :=
  rows.nowhere (by rw [all_large]; exact infinite_univ)

theorem not_cdh : ¬CountableDenseHomogeneousSpace Space :=
  rows.not_cdh infinite_labels (by rw [all_large]; exact univ_nonempty)

theorem not_kLindelof : ¬CountableSubcover .compact Space := by
  intro hl
  exact uncountable_labels ((show range label = large label by rw [full, all_large]).symm ▸
    rows.large_countable hl)

theorem sigma : SigmaCompactSpace Space := rows.sigma_iff.mpr row_countable

theorem network : CountableNetwork Space := rows.network continuum_labels.le row_countable

theorem strategic : Wins .point .one .history Space := rows.strategic row_countable

theorem w_space : WSpace Space := rows.w_space

theorem choquet : StronglyChoquetSpace Space := rows.choquet uncountable_labels

theorem not_gdelta : ¬∀ x : Space, IsGδ ({x} : Set Space) :=
  fun hg ↦ rows.not_gdelta uncountable_labels (point 0 0) (hg _)

theorem not_pi : ¬CountablePiCharacter Space := rows.not_pi uncountable_labels

theorem strongly_two : StronglyTwoHomogeneousSpace Space := rows.strongly_two

theorem strongly_locally : StronglyLocallyHomogeneousSpace Space := rows.strongly_locally

theorem not_arc : ¬ArcConnectedSpace Space := rows.not_arc

theorem injective_paths : InjectivelyPathConnectedSpace Space :=
  rows.injective_paths continuum_labels.ge

theorem local_injective_paths : LocallyInjectivelyPathConnectedSpace Space :=
  rows.local_injective_paths continuum_labels.ge

theorem local_contractible : LocalHomotopy.LocalContractible Space :=
  rows.local_contractible continuum_labels.ge

theorem pointed (x : Space) :
    (ContinuousMap.id Space).HomotopicRel (ContinuousMap.const Space x) {x} :=
  rows.pointed (Rows.parameter continuum_labels.ge) x

theorem contractible : ContractibleSpace Space := rows.contractible continuum_labels.ge

/-- A compact copy of the cofinite topology on the reals. -/
theorem compact_transversal : IsCompact (range (fun r ↦ point r 0)) := by
  refine (rows.compact_iff _).mpr fun i ↦ (finite_singleton (point i 0)).subset ?_
  rintro _ ⟨⟨r, rfl⟩, hr⟩
  exact congrArg (fun r ↦ point r 0) (show r = i from hr)

/-- The compact transversal is dense and has the cofinite topology. -/
theorem transversal :
    let K := range (fun r ↦ point r 0)
    IsCompact K ∧ Dense K ∧ HasCofiniteTopology K := by
  refine ⟨compact_transversal, rows.dense (infinite_labels.mono ?_),
    ⟨rows.compact_cofinite compact_transversal⟩⟩
  rintro _ ⟨x, rfl⟩
  exact ⟨point (label x) 0, mem_range_self _, rfl⟩

/-- The compact transversal meets every row. -/
theorem not_compacts_countable : ¬CompactSetsCountable Space := by
  intro h
  apply uncountable_labels
  refine ((h _ compact_transversal).image label).mono ?_
  rintro _ ⟨x, rfl⟩
  exact ⟨point (label x) 0, mem_range_self _, rfl⟩

/-- A subspace with at least two points is a strong deformation retract
precisely when it meets continuum many rows. -/
theorem retraction (S : Set Space) (hn : S.Nontrivial) :
    (∃ r : ContinuousMap Space Space, (∀ x, r x ∈ S) ∧
      (ContinuousMap.id Space).HomotopicRel r S) ↔ #(label '' S) = 𝔠 := by
  rw [← rows.strong_retract_iff continuum_labels.ge S, rows.retract_iff infinite_labels hn,
    continuum_labels, eq_comm]

/-- The compact transversal is dense and a proper retract. -/
theorem not_closed_retracts : ¬ClosedRetracts Space := by
  intro hc
  let K := range (fun r ↦ point r 0)
  have hs : range label ⊆ label '' K := by
    rintro _ ⟨x, rfl⟩
    exact ⟨point (label x) 0, mem_range_self _, rfl⟩
  obtain ⟨r, hr, he⟩ := rows.retract (mk_le_mk_of_subset hs)
  have hk := hc.out K r r.continuous hr he
  have hd := (rows.dense (infinite_labels.mono hs)).closure_eq
  rw [hk.closure_eq] at hd
  obtain ⟨x, hx⟩ := show point 0 1 ∈ K by rw [hd]; trivial
  exact Nat.zero_ne_one (congrArg (fun y : Space ↦ y.ofTopology.2) hx)

end TopologyByExample.FiniteRows
