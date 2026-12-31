/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Space
public import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
public import TopologyByExample.Spaces.MooreLSpace.Oscillation
public import TopologyByExample.Theorems.ClosedRetracts
import Mathlib.Topology.NatEmbedding

/-!
# Pairs of rows from Moore's oscillation function

In the power of the discrete natural numbers indexed by the countable ordinals,
make two rows for each ordinal. Below their index the rows agree and hit the
prescribed open patches used in Moore's argument. From that index onwards,
each coordinate gives distinct labels to all the rows seen so far.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingPairs

noncomputable section

/-- Independent rotations used to visit the patches. -/
def rotation : Ω → UnitAddCircle := exists_linearIndependent_omegaOne.choose

theorem independent : LinearIndependent ℤ rotation :=
  exists_linearIndependent_omegaOne.choose_spec

/-- The same oscillation function as in Moore's L-space. -/
@[expose] def count : Ω → Ω → ℕ := osc OmegaOne.coherentSeq lowerTrace

theorem oscillation : OscHypothesis count :=
  oscHypothesis_of _ _ coherentFTO_coherentSeq lowerTraceAxioms

private theorem exists_colouring :
    ∃ f : UnitAddCircle → ℕ, ∀ n, ∃ U : Set UnitAddCircle,
      IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, f x = n := by
  classical
  obtain ⟨P, hp, ho, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint UnitAddCircle
  refine ⟨fun x ↦ if h : ∃ i, x ∈ P i then h.choose else 0,
    fun i ↦ ⟨P i, ho i, (hp i).nonempty, fun x h ↦ ?_⟩⟩
  have he : ∃ j, x ∈ P j := ⟨i, h⟩
  simp only [dite_eq_left he]
  exact hd.eq (not_disjoint_iff.mpr ⟨x, he.choose_spec, h⟩)

/-- Each colour is constant on a nonempty open patch of the circle. -/
def colour : UnitAddCircle → ℕ := exists_colouring.choose

theorem patch (n : ℕ) : ∃ U : Set UnitAddCircle,
    IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, colour x = n :=
  exists_colouring.choose_spec n

private theorem exists_labels (α : Ω) :
    ∃ f : Iic α × Bool → ℕ, Function.Injective f := by
  have : Countable (Iic α) := (OmegaOne.countable_Iic α).to_subtype
  exact Countable.exists_injective_nat _

/-- The coordinate at α of the row with index β and side ε. -/
def row (p : Ω × Bool) (α : Ω) : ℕ :=
  if h : p.1 ≤ α then (exists_labels α).choose (⟨p.1, h⟩, p.2)
  else colour (count α p.1 • rotation α)

/-- A single late coordinate distinguishes all earlier rows at once. -/
theorem eq_of_coord {p q : Ω × Bool} {α : Ω} (h : p.1 ≤ α) (k : q.1 ≤ α)
    (he : row p α = row q α) : p = q := by
  unfold row at he
  rw [dite_eq_left h, dite_eq_left k] at he
  have h' := (exists_labels α).choose_spec he
  exact Prod.ext (congrArg (fun t : Iic α × Bool ↦ t.1.val) h')
    (congrArg (fun t : Iic α × Bool ↦ t.2) h')

theorem injective_row : Function.Injective row := fun _ _ e ↦
  eq_of_coord (le_max_left _ _) (le_max_right _ _) (congrFun e _)

/-- The rows as a subspace of the product ℕ^ω₁. -/
abbrev Space := ↥(range row)

/-- The two sides of a pair agree strictly below its index. -/
@[expose] def point (p : Ω × Bool) : Space := ⟨row p, mem_range_self p⟩

theorem point_val (p : Ω × Bool) : (point p).val = row p := rfl

theorem row_before {p : Ω × Bool} {α : Ω} (h : α < p.1) :
    row p α = colour (count α p.1 • rotation α) := by
  unfold row
  rw [dite_eq_right h.not_ge]

theorem injective_point : Function.Injective point :=
  fun _ _ h ↦ injective_row (congrArg Subtype.val h)

theorem surjective_point : Function.Surjective point := by
  rintro ⟨_, p, rfl⟩
  exact ⟨p, rfl⟩

theorem nonempty : Nonempty Space := ⟨point (⊥, false)⟩

theorem uncountable : ¬ Countable Space := by
  intro h
  exact not_countable (Function.Injective.countable
    (f := fun β : Ω ↦ point (β, false)) fun _ _ he ↦ congrArg Prod.fst (injective_point he))

/-- A cylinder of exact coordinate values fits inside any open neighbourhood. -/
theorem cylinder {y : Space} {U : Set Space} (hu : IsOpen U) (hy : y ∈ U) :
    ∃ F : Finset Ω, ∀ x : Space, (∀ α ∈ F, x.val α = y.val α) → x ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, A, ha, hs⟩ := isOpen_pi_iff.mp hv y.val hy
  refine ⟨F, fun x he ↦ hs (a := x.val) ?_⟩
  intro α hα
  rw [he α hα]
  exact (ha α hα).2

theorem coord_continuous (α : Ω) : Continuous (fun y : Space ↦ y.val α) :=
  (continuous_apply α).comp continuous_subtypeVal

/-- Bound the indices of the set and the outside point simultaneously. -/
theorem countableSetsClosed : CountableSetsClosed Space := by
  constructor
  intro S hS
  have h := hS.preimage injective_point
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  obtain ⟨p, rfl⟩ := surjective_point x
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable ((h.image Prod.fst).insert p.1)
  refine ⟨{y : Space | y.val a = row p a}, ?_,
    (isOpen_discrete ({row p a} : Set ℕ)).preimage (coord_continuous a), rfl⟩
  intro y hy hys
  obtain ⟨q, rfl⟩ := surjective_point y
  have he : q = p := eq_of_coord (ha (Or.inr (mem_image_of_mem _ hys)))
    (ha (Or.inl rfl)) hy
  exact hx (he ▸ hys)

end

end TopologyByExample.OscillatingPairs
