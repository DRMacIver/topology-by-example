/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Audit
public import TopologyByExample.Wip.FiniteT0FullCode
public import TopologyByExample.Wip.FiniteT0FullUpperBoundEasy
public import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionRules
public import TopologyByExample.Wip.FiniteT0FullHurewiczStatement

/-!
# The exclusion rules of the 32-coordinate upper bound, as clauses on rows

An exclusion rule over the finite T₀ properties is read as a clause over the 32 coordinates
(`ExclusionRule.clause32`): its premises with their signs reversed, and its conclusion. Every row
realised by a finite T₀ space satisfies the clause of a sound rule
(`ExclusionRule.satisfies_clause32`).

`provedRules32` collects the unconditional rules: those of the finite T₀ audit
(`provedRules`, `projectedClauseRules`), the easy homotopy rules (`FullUpperBoundEasy.easyRules`)
and the rules from Hatcher's Proposition 2.45 (`asphericalTorsionRules`). The Hurewicz rule
(`hurewiczRule`) is kept apart: it holds given `FiniteHurewiczAcyclic`. `ruleExport` serializes
both groups for `tools/gen_finite_t0_upper_bound_full.py`.

## Main results

* `ExclusionRule.satisfies_clause32`
* `provedClauses_sound`, `hurewiczClause_sound`
* `coveredBy_sound`: a clause containing a sound clause is satisfied by every realised row.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

/-- The coordinate of a property among the 32; inverse to `coordinate`. -/
def Property.index32 : Property → Fin 32
  | .discrete => 0 | .indiscrete => 1 | .empty => 2 | .sizeOne => 3 | .almostDiscrete => 4
  | .uniquelyHomogeneous => 5 | .rigid => 6 | .abelianHomeomorphismGroup => 7 | .normal => 8
  | .completelyNormal => 9 | .semiregular => 10 | .extremallyDisconnected => 11
  | .dimAtMostOne => 12 | .connected => 13 | .hereditarilyConnected => 14
  | .hyperconnected => 15 | .ultraconnected => 16 | .biconnected => 17
  | .hasDispersionPoint => 18 | .fixedPointProperty => 19
  | .homeomorphismFixedPointProperty => 20 | .hSpace => 21 | .simplyConnected => 22
  | .aspherical => 23 | .abelianFundamentalGroup => 24 | .finiteFundamentalGroup => 25
  | .torsionFreeFundamentalGroup => 26 | .acyclic => 27 | .rationallyAcyclic => 28
  | .torsionFreeHomology => 29 | .trivialFirstHomology => 30 | .eulerCharacteristicZero => 31

@[simp] theorem coordinate_index32 (p : Property) : coordinate p.index32 = p := by
  cases p <;> rfl

/-- The clause over the 32 coordinates of an exclusion rule: its conclusion, and its premises
with their signs reversed. -/
def ExclusionRule.clause32 {input : Prop} (R : ExclusionRule input) :
    List (Slices.Sparse.Literal 32) :=
  (R.conclusion.1.index32, R.conclusion.2) :: R.premises.map fun l ↦ (l.1.index32, !l.2)

/-- Every realised row satisfies the clause of a rule whose input holds. -/
theorem ExclusionRule.satisfies_clause32 {input : Prop} (R : ExclusionRule.{0} input)
    (hi : input) {r : Slices.Row 32} (hr : r ∈ realisedRows) :
    Slices.Sparse.Satisfies R.clause32 r := by
  obtain ⟨X, _, _, _, hX⟩ := hr
  have key (l : Literal) : l.holds X ↔ r l.1.index32 = l.2 := by
    rcases l with ⟨p, b⟩
    have := hX p.index32
    rw [coordinate_index32] at this
    cases b <;> cases h : r p.index32 <;> simp_all [Literal.holds]
  by_contra hns
  simp only [Slices.Sparse.Satisfies, clause32, List.mem_cons, List.mem_map,
    exists_eq_or_imp, not_or, not_exists, not_and] at hns
  have hc := R.sound X hi fun l hl ↦ (key l).mpr (by
    have := hns.2 _ ⟨l, hl, rfl⟩
    generalize r l.1.index32 = a at this ⊢
    generalize l.2 = b at this ⊢
    cases a <;> cases b <;> simp at this ⊢)
  exact hns.1 ((key _).mp hc)

/-- The unconditional rules of the 32-coordinate upper bound. -/
def provedRules32 : List (ExclusionRule.{0} True) :=
  provedRules.{0} ++ projectedClauseRules ++ FullUpperBoundEasy.easyRules.{0} ++
    asphericalTorsionRules.{0}

/-- The clauses of the unconditional rules. -/
def provedClauses : List (List (Slices.Sparse.Literal 32)) :=
  provedRules32.map ExclusionRule.clause32

/-- The clause of the Hurewicz rule: acyclic and simply connected imply aspherical. -/
def hurewiczClause : List (Slices.Sparse.Literal 32) :=
  hurewiczRule.{0}.clause32

theorem provedClauses_sound : ∀ c ∈ provedClauses, ∀ r ∈ realisedRows,
    Slices.Sparse.Satisfies c r := by
  intro c hc r hr
  obtain ⟨R, -, rfl⟩ := List.mem_map.mp hc
  exact R.satisfies_clause32 trivial hr

theorem hurewiczClause_sound (h : FiniteHurewiczAcyclic.{0}) : ∀ r ∈ realisedRows,
    Slices.Sparse.Satisfies hurewiczClause r :=
  fun _ hr ↦ hurewiczRule.satisfies_clause32 h hr

/-- `cl` contains one of the clauses of `L`, checked by evaluation. -/
def coveredBy (L : List (List (Slices.Sparse.Literal 32)))
    (cl : List (Slices.Sparse.Literal 32)) : Bool :=
  L.any fun c ↦ c.all fun l ↦ decide (l ∈ cl)

/-- A clause containing a clause satisfied by every realised row is satisfied by every
realised row. -/
theorem coveredBy_sound {L : List (List (Slices.Sparse.Literal 32))}
    (hL : ∀ c ∈ L, ∀ r ∈ realisedRows, Slices.Sparse.Satisfies c r)
    {cl : List (Slices.Sparse.Literal 32)} (h : coveredBy L cl = true) :
    ∀ r ∈ realisedRows, Slices.Sparse.Satisfies cl r := by
  intro r hr
  obtain ⟨c, hc, hsub⟩ := List.any_eq_true.mp h
  obtain ⟨l, hl, hlr⟩ := hL c hc r hr
  exact ⟨l, of_decide_eq_true (List.all_eq_true.mp hsub l hl), hlr⟩

assert_standard_axioms provedClauses_sound
assert_standard_axioms hurewiczClause_sound

/-- The rules of the 32-coordinate upper bound, serialized like `auditExport`: the unconditional
rules, and the Hurewicz rule with its input. -/
def ruleExport : Lean.Json :=
  Lean.Json.mkObj [("format", Lean.toJson ("finite-t0-lean-clauses-v1" : String)),
    ("groups", Lean.toJson [exportGroup [] provedRules32,
      exportGroup ["FiniteHurewiczAcyclic"] [hurewiczRule.{0}]])]

end TopologyByExample.FinitePoset
