/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldOriginObstructions
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Order.IsLocallyClosed

/-!
# Compact fibre tails and club guessing

This module proves the combinatorial separation step needed for Good's surface.
The geometric input says that every fixed compact part of each sufficiently
late selected ladder fibre lies in any prescribed neighbourhood of the new
origin. Under that input, disjoint closed sets cannot both meet uncountably many
fibres. Existence of maps satisfying this input remains a separate construction
obligation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- A nonzero limit stage, regarded as a positive index. -/
def positiveLimit (G : ClubGuessingStarSequence) (a : LimitStage) : PositiveIndex :=
  ⟨a.val, (zero_le ((G.ladder a).point 0)).trans_lt ((G.ladder a).below 0)⟩

/-- Every ladder point after the zeroth is positive. -/
def positiveLadder (G : ClubGuessingStarSequence) (a : LimitStage) (j : ℕ) : PositiveIndex :=
  ⟨(G.ladder a).point (j + 1), (zero_le ((G.ladder a).point j)).trans_lt
    ((G.ladder a).strictMono (Nat.lt_succ_self j))⟩

/-- The precise fibre-containment input supplied by controlled attachments. -/
structure FibreControl {G : ClubGuessingStarSequence} {S : StationaryLevels}
    (P : OriginProfile G S) (X : Type*) [TopologicalSpace X] where
  /-- The points on each positive fibre. -/
  point : PositiveIndex → Fibre → X
  /-- The origins have at least the continuity of the constructed ordinal topology. -/
  continuousOrigin : Continuous (fun a : P.PositiveSpace ↦ point ⟨a.val, a.property⟩ icoZero)
  /-- A fixed compact fibre portion is eventually swallowed along the selected ladder. -/
  compactTail : ∀ (a : LimitStage) (K : Set Fibre), IsCompact K →
    ∀ U ∈ 𝓝 (point (positiveLimit G a) icoZero), ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        point (positiveLadder G a j) '' K ⊆ U

namespace FibreControl

variable {G : ClubGuessingStarSequence} {S : StationaryLevels}
variable {P : OriginProfile G S}
variable {X : Type*} [TopologicalSpace X] (F : FibreControl P X)

/-- The indices of fibres met by a set. -/
def fibreIndices (C : Set X) : Set Index :=
  {a | ∃ h : zero < a, ∃ t : Fibre, F.point ⟨a, h⟩ t ∈ C}

/-- The ordinal trace of a set on the positive origins, extended by excluding zero. -/
def originTrace (C : Set X) : Set (P.Space) :=
  Subtype.val '' ((fun a : P.PositiveSpace ↦ F.point ⟨a.val, a.property⟩ icoZero) ⁻¹' C)

/-- A closed set has a closed ordinal trace because the deleted point is isolated. -/
theorem isClosed_originTrace {C : Set X} (hC : IsClosed C) : IsClosed (F.originTrace C) :=
  (P.isClosedEmbedding_positive).isClosedMap _ (hC.preimage F.continuousOrigin)

/-- Cofinal intersection on one level makes the new origin a limit point of the set. -/
theorem origin_mem_closure_of_hits {C : Set X} {A : Set Index} (a : LimitStage) (n : ℕ)
    (ha : S.level a = n + 1) (hA : ∀ b ∈ A, S.level b = n)
    {K : Set Fibre} (hK : IsCompact K)
    (hAC : ∀ b ∈ A, ∃ h : zero < b, ∃ t ∈ K, F.point ⟨b, h⟩ t ∈ C)
    (hh : (G.ladder a).HitsCofinally A) :
    F.point (positiveLimit G a) icoZero ∈ closure C := by
  rw [mem_closure_iff]
  intro U hU haU
  obtain ⟨k, hk⟩ := F.compactTail a K hK U (hU.mem_nhds haU)
  obtain ⟨j, hj, hjA⟩ := hh ((G.ladder a).point k) ((G.ladder a).below k)
  have hkj : k < j := (G.ladder a).strictMono.lt_iff_lt.1 hj
  obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
  obtain ⟨hpos, t, ht, htC⟩ := hAC _ hjA
  refine ⟨F.point (positiveLadder G a i) t, ?_, htC⟩
  exact hk i (by omega) (by rw [hA _ hjA, ha]) (mem_image_of_mem _ ht)

/-- Uncountably many intersected fibres force uncountably many origins into a closed set. -/
theorem uncountable_originTrace {C : Set X} (hC : IsClosed C)
    (hCI : ¬(F.fibreIndices C).Countable) : ¬(F.originTrace C).Countable := by
  let : LocallyCompactSpace Fibre := isLocallyClosed_Ico.locallyCompactSpace
  obtain ⟨K, hKc, hKcover⟩ := SigmaCompactSpace.exists_compact_covering (X := Fibre)
  let A : ℕ → Set Index := fun m ↦
    {a | ∃ h : zero < a, ∃ t ∈ K m, F.point ⟨a, h⟩ t ∈ C}
  have hAunc : ∃ m, ¬(A m).Countable := by
    by_contra! hc
    apply hCI
    apply (countable_iUnion hc).mono
    rintro a ⟨ha, t, htC⟩
    obtain ⟨m, hm⟩ := mem_iUnion.1 (hKcover.symm ▸ mem_univ t)
    exact mem_iUnion.2 ⟨m, ha, t, hm, htC⟩
  obtain ⟨m, hm⟩ := hAunc
  have hn : ∃ n, ¬{a ∈ A m | S.level a = n}.Countable := by
    by_contra! hc
    apply hm
    have hu : (⋃ n, {a ∈ A m | S.level a = n}).Countable := countable_iUnion hc
    apply hu.mono
    intro a ha
    exact mem_iUnion_of_mem (S.level a)
      (show a ∈ {b ∈ A m | S.level b = S.level a} from ⟨ha, rfl⟩)
  obtain ⟨n, hn⟩ := hn
  obtain ⟨D, hD, hDA⟩ := G.guesses {a ∈ A m | S.level a = n} hn
  apply uncountable_of_isStationary
  apply (isStationary_inter_club (S.stationary (n + 1)) hD).mono
  intro a ha
  obtain ⟨halim, hh⟩ := hDA a ha.2
  have hc : F.point (positiveLimit G ⟨a, halim⟩) icoZero ∈ C := by
    apply hC.closure_subset
    exact F.origin_mem_closure_of_hits (A := {a ∈ A m | S.level a = n})
      ⟨a, halim⟩ n ha.1 (fun _ hb ↦ hb.2)
      (hKc m) (fun _ hb ↦ hb.1) hh
  exact ⟨⟨P.ofIndex a, (positiveLimit G ⟨a, halim⟩).property⟩, hc, rfl⟩

/-- Two closed sets meeting uncountably many fibres must intersect. -/
theorem closed_inter_nonempty {C D : Set X} (hC : IsClosed C) (hD : IsClosed D)
    (hCI : ¬(F.fibreIndices C).Countable) (hDI : ¬(F.fibreIndices D).Countable) :
    (C ∩ D).Nonempty := by
  obtain ⟨a, ⟨b, hb, hba⟩, c, hc, hca⟩ := P.closed_inter_nonempty
    (F.isClosed_originTrace hC) (F.isClosed_originTrace hD)
    (F.uncountable_originTrace hC hCI) (F.uncountable_originTrace hD hDI)
  have he : b = c := Subtype.ext (hba.trans hca.symm)
  subst c
  exact ⟨F.point ⟨b.val, b.property⟩ icoZero, hb, hc⟩

/-- In a disjoint closed pair, one member meets only boundedly many fibres. -/
theorem bounded_fibres_of_disjoint_closed {C D : Set X}
    (hC : IsClosed C) (hD : IsClosed D) (hCD : Disjoint C D) :
    (∃ b : Index, F.fibreIndices C ⊆ Iio b) ∨
      (∃ b : Index, F.fibreIndices D ⊆ Iio b) := by
  by_cases hCI : (F.fibreIndices C).Countable
  · exact Or.inl (exists_bound_of_countable hCI)
  · have hDI : (F.fibreIndices D).Countable := by
      by_contra hDI
      obtain ⟨x, hxC, hxD⟩ := F.closed_inter_nonempty hC hD hCI hDI
      exact disjoint_left.1 hCD hxC hxD
    exact Or.inr (exists_bound_of_countable hDI)

end FibreControl

end TopologyByExample.GoodManifold
