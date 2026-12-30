/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaRothbergerGame
public import TopologyByExample.Spaces.AlphaRothbergerRecursion
public import TopologyByExample.Theorems.SmallClasses
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Spaces.TraceFanSpace

/-!
# Countable k-Rothberger fans separating the α-properties

Diamond suffices for the first gap. For the other three gaps the
continuum hypothesis already gives the required systems of generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.Alpha.Rothberger

open TraceFan

/-- The matrix plan and the auxiliary families used to realise it. -/
structure Construction where
  /-- The positive and negative requirements and the bounding ideal. -/
  plan : Matrix.Plan
  /-- Sequences of omissions to be protected. -/
  G : I → Family
  /-- Generators for the compact traces. -/
  A : I → Set Y
  /-- The generators satisfy the matrix and avoidance conditions. -/
  system : System plan G A
  /-- The sequences are either enumerated or guessed as required. -/
  choices : (¬Whole plan.yes ∧ Function.Surjective G) ∨ Predicts G

namespace Construction

variable (c : Construction)

/-- The one-point fan associated to a construction. -/
abbrev Fan := Point c.A

/-- Every row converges to the tip, so the tip is not isolated. -/
theorem almostDiscrete : AlmostDiscreteSpace c.Fan := by
  refine ⟨tip c.A, fun ho ↦ ?_, fun x hx ↦ ?_⟩
  · have hc := (c.system.converges_iff (pt c.A '' Matrix.row 0)).mpr
      (by rw [preimage_image_eq _ (pt_injective _)]; exact c.system.rows _)
    have hf := hc _ (ho.mem_nhds rfl)
    refine ((Matrix.row_infinite 0).image (pt_injective c.A).injOn) (hf.subset ?_)
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨mem_image_of_mem _ hy, fun h ↦ by cases h⟩
  cases x with
  | apex => exact (hx rfl).elim
  | isolated y => exact TraceFan.open_pt y

/-- The tip is a point of the fan. -/
theorem nonempty : Nonempty c.Fan := ⟨tip c.A⟩

/-- The tip and a grid point are distinct. -/
theorem nontrivial : Nontrivial c.Fan := ⟨tip c.A, pt c.A (0, 0), fun h ↦ by cases h⟩

/-- The matrix fan separates the two chosen properties. -/
theorem separates : Space c.plan.yes c.Fan ∧ ¬Space c.plan.no c.Fan :=
  ⟨c.system.positive, c.system.negative⟩

/-- The fan satisfies the positive requirement. -/
theorem positive {k : Kind} (hk : c.plan.yes = k) : Space k c.Fan :=
  hk ▸ c.separates.1

/-- The fan fails the negative requirement. -/
theorem negative {k : Kind} (hk : c.plan.no = k) : ¬Space k c.Fan :=
  hk ▸ c.separates.2

/-- Single selections from every sequence of compact covers suffice. -/
theorem kRothberger : CoverGames.Wins .compact .one .sequence c.Fan :=
  c.system.kRothberger c.choices

private def fromCH (p : Matrix.Plan) (hw : ¬Whole p.yes)
    (h : Cardinal.continuum.{0} = Cardinal.aleph 1) : Construction :=
  let G := (schedule h).choose
  let H := exists_system p G h
  ⟨p, G, H.choose, H.choose_spec, Or.inl ⟨hw, fun s ↦
    let ⟨a, _, ha⟩ := (schedule h).choose_spec (Classical.arbitrary I) s
    ⟨a, ha⟩⟩⟩

/-- The double ultrafilter bound with a diamond predictor. -/
def half (h : OrdinalCombinatorics.Diamond) : Construction :=
  let G := (exists_predictor h).choose
  let H := exists_system Matrix.half G h.continuum_hypothesis
  ⟨Matrix.half, G, H.choose, H.choose_spec, Or.inr (exists_predictor h).choose_spec⟩

/-- The first adjacent separation. -/
theorem half_spec (h : OrdinalCombinatorics.Diamond) :
    (half h).plan.yes = .half ∧ (half h).plan.no = .one := ⟨rfl, rfl⟩

variable (h : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- Use the ultrafilter test only within each row. -/
def two : Construction := fromCH Matrix.two (by rintro (h | h) <;> cases h) h

/-- The second adjacent separation. -/
theorem two_spec : (two h).plan.yes = .two ∧ (two h).plan.no = .half := ⟨rfl, rfl⟩

/-- Use the ultrafilter test only on the exceptional indices. -/
def three : Construction := fromCH Matrix.three (by rintro (h | h) <;> cases h) h

/-- The third adjacent separation. -/
theorem three_spec : (three h).plan.yes = .three ∧ (three h).plan.no = .two := ⟨rfl, rfl⟩

/-- Use the finiteness test twice. -/
def four : Construction := fromCH Matrix.four (by rintro (h | h) <;> cases h) h

/-- The fourth adjacent separation. -/
theorem four_spec : (four h).plan.yes = .four ∧ (four h).plan.no = .three := ⟨rfl, rfl⟩

end Construction

end TopologyByExample.Alpha.Rothberger
