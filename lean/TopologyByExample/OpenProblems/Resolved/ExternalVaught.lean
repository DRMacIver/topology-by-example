/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Palomar.Solution
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Instances.Shrink
import Mathlib.Topology.Perfect
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.Resolved.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer033

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.ExternalVaught`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0023.lean
section _Consolidated_001

/-!
# The infinitary counterexample yields a Polish permutation action

The Boolean coordinates in the independent challenge are the coordinates of the action.
Its syntax is purely relational, so the two atomic cases reduce to relations and equality
on tuple entries. The closure theorems for admissible predicates then apply recursively.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open PalomarChallenge FirstOrder.Language
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.TierS.Op0023

variable {R : ℕ → Type 1} {n : ℕ}

private theorem term_var (t : (language R).Term (Empty ⊕ Fin n)) :
    ∃ i : Fin n, t = .var (.inr i) := by
  cases t with
  | var i =>
    cases i with
    | inl a => exact isEmptyElim a
    | inr i => exact ⟨i, rfl⟩
  | func f _ => exact isEmptyElim f

/-- Truth in the coded structures respects relabelling and can be made clopen. -/
theorem admissible_realize [Countable (Σ k, R k)] (φ : (language R).BoundedFormulaω Empty n) :
    Admissible (fun a (c : Tables R) =>
      letI := structureOfCode R c
      BoundedFormulaInf.Realize (M := ℕ) φ Empty.elim a) := by
  induction φ with
  | falsum => exact Admissible.falsum
  | equal t s =>
    obtain ⟨i, rfl⟩ := term_var t
    obtain ⟨j, rfl⟩ := term_var s
    exact Admissible.equal i j
  | rel r t =>
    choose args ht using fun i => term_var (t i)
    rw [funext ht]
    exact Admissible.rel (R := R) r args
  | imp _ _ hp hq => exact hp.imp hq
  | all _ hp => exact hp.all
  | iSup _ h => exact Admissible.iSup h
  | iInf _ h => exact Admissible.iInf h

/-- The independent infinitary counterexample refutes the topological Vaught conjecture
for the infinite symmetric group. -/
theorem not_vaught : ¬ TopologicalVaughtConjectureSInfinity := by
  obtain ⟨R, hR, φ, hcard, _, hthin⟩ := independent_challenge
  apply not_vaught_of_thin (admissible_realize φ) (modelSetoid R φ)
  · intro c d h
    exact (orbit_iff c.val d.val).mp h
  · intro h
    have hle := Cardinal.mk_le_aleph0_iff.mpr h
    exact Cardinal.aleph0_lt_aleph_one.not_ge (hcard.symm.trans_le hle)
  · rintro ⟨D, hd, hp, hm, ht⟩
    exact hthin ⟨D, hd, hp, hm, fun c hc d hd' hcd he =>
      ht c hc d hd' hcd ((orbit_iff c d).mpr he)⟩

end TopologyByExample.TierS.Op0023

end
end _Consolidated_001

-- Source: TbeOp0022.lean
section _Consolidated_002

/-!
# Refutation of the topological Vaught conjecture

The permutation action refuting the dichotomy for the infinite symmetric group also
refutes the dichotomy for general Polish group actions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.TierS.Op0022

/-- Some continuous Polish group action has uncountably many orbits but admits no
continuous Cantor family of pairwise inequivalent points. -/
theorem not_vaught : ¬ TopologicalVaughtConjecture :=
  fun h => Op0023.not_vaught (vaught_sInfinity_of_vaught h)

end TopologyByExample.TierS.Op0022

end
end _Consolidated_002

-- Source: TbeOp0140.lean
section _Consolidated_003

/-!
# The weak topological Vaught conjecture is equivalent to CH

The infinitary counterexample of Ackerman, Freer and Knight, Theorem 4.36,
gives a sentence with exactly `ℵ₁` isomorphism classes of models on `ℕ`, via
`PalomarChallenge.independent_challenge`. We adapt the Polish
action construction for TBE-OP-0023 to count these classes via both directions
of the orbit correspondence. The reverse implication from CH uses only choice.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0140

open Cardinal PalomarChallenge TopologyByExample.TierS.Op0023 TopologyByExample.TierS.Op0022
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook TopologyByExample.Forcing

attribute [local instance] sInfinityTop

/-- CH supplies the orbit representatives by choice for any such action. -/
theorem of_ch (h : continuum.{0} = aleph 1) : WeakTopologicalVaughtConjecture := by
  intro G X _ _ _ act _ _ _ ha
  let s : Setoid X := {
    r := fun x y => ∃ g, act g x = y
    iseqv := {
      refl := fun x => ⟨1, ha.2.1 x⟩
      symm := by
        rintro x _ ⟨g, rfl⟩
        exact ⟨g⁻¹, by rw [← ha.2.2, inv_mul_cancel, ha.2.1]⟩
      trans := by
        rintro x _ _ ⟨g, rfl⟩ ⟨k, rfl⟩
        exact ⟨k * g, ha.2.2 k g x⟩ } }
  by_cases hc : Countable (Quotient s)
  · left
    refine ⟨range (@Quotient.out _ s), countable_range _, fun x => ?_⟩
    exact ⟨_, mem_range_self (Quotient.mk s x),
      Quotient.exact (Quotient.out_eq (Quotient.mk s x)).symm⟩
  right
  have hle : #ℝ ≤ #(Quotient s) := by
    rw [mk_real, h, aleph_one_le_iff, ← not_le, mk_le_aleph0_iff]
    exact hc
  obtain ⟨e⟩ := (le_def _ _).mp hle
  let f : ℝ → X := fun r => (e r).out
  refine ⟨range f, (mk_range_eq f (Quotient.out_injective.comp e.injective)).trans mk_real, ?_⟩
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy he
  have hq : Quotient.mk s (e x).out = Quotient.mk s (e y).out := Quotient.sound he
  rw [Quotient.out_eq, Quotient.out_eq] at hq
  exact hxy (congrArg f (e.injective hq))

/-- The model space of an admissible sentence, transported into the small universe.
The orbits are exactly those of relabelling on the original model space. -/
theorem model_action {R : ℕ → Type 1} [Countable (Σ k, R k)]
    {F : (Fin 0 → ℕ) → Tables R → Prop}
    (hf : Admissible F) :
    ∃ (X : Type) (_ : TopologicalSpace X) (e : X ≃ {c : Tables R // F Fin.elim0 c})
      (act : Equiv.Perm ℕ → X → X), PolishSpace X ∧ IsContinuousGroupAction act ∧
      ∀ x y, (∃ g, act g x = y) ↔ (∃ g, relabel g (e x).val = (e y).val) := by
  obtain ⟨u, _, hp, ha, hc⟩ := hf.refinement
  let := u
  let Y := {c : Tables R // F Fin.elim0 c}
  have hY : PolishSpace Y := (hc Fin.elim0).1.polishSpace
  let e : Shrink.{0} Y ≃ₜ Y := (Shrink.homeomorph.{0} Y).symm
  have hstable (g : Equiv.Perm ℕ) (y : Y) : F Fin.elim0 (relabel g y.val) := by
    rw [hf.equivariant, Subsingleton.elim (g.symm ∘ Fin.elim0) (Fin.elim0 : Fin 0 → ℕ)]
    exact y.property
  let act := fun (g : Equiv.Perm ℕ) (x : Shrink.{0} Y) =>
    e.symm ⟨relabel g (e x).val, hstable g (e x)⟩
  have hact (g : Equiv.Perm ℕ) (x : Shrink.{0} Y) :
      (e (act g x)).val = relabel g (e x).val := by simp [act]
  refine ⟨Shrink.{0} Y, inferInstance, e.toEquiv, act, e.isClosedEmbedding.polishSpace,
    ⟨?_, ?_, ?_⟩, ?_⟩
  · have hr : Continuous (uncurry (relabel (R := R))) := ha
    have hy : Continuous (fun x : Shrink.{0} Y => (e x).val) :=
      continuous_subtypeVal.comp e.continuous
    exact e.symm.continuous.comp ((hr.comp
      (continuous_fst.prodMk (hy.comp continuous_snd))).subtype_mk fun p =>
        hstable p.1 (e p.2))
  · intro x
    exact e.injective (Subtype.ext ((hact 1 x).trans (relabel_one _)))
  · intro g k x
    apply e.injective
    apply Subtype.ext
    rw [hact, hact, hact, relabel_mul]
  · intro x y
    constructor
    · rintro ⟨g, rfl⟩
      exact ⟨g, (hact g x).symm⟩
    · rintro ⟨g, hg⟩
      exact ⟨g, e.injective (Subtype.ext ((hact g x).trans hg))⟩

/-- The weak dichotomy applied to the infinitary counterexample bounds the continuum. -/
theorem ch_of_weak (h : WeakTopologicalVaughtConjecture) :
    continuum.{0} = aleph 1 := by
  obtain ⟨R, hR, φ, hcard, _, _⟩ := independent_challenge
  obtain ⟨X, t, e, act, hX, ha, he⟩ := model_action (admissible_realize φ)
  let q : X → IsoClasses R φ := fun x => Quotient.mk (modelSetoid R φ) (e x)
  have hq : Surjective q := Quotient.mk_surjective.comp e.surjective
  have horb (x y : X) : (∃ g, act g x = y) ↔ q x = q y := by
    rw [he, orbit_iff]
    exact ⟨fun w => Quotient.sound w, fun w => Quotient.exact w⟩
  rcases h _ _ act sInfinity_topologicalGroup sInfinity_polish hX ha with
      ⟨C, hC, hmeet⟩ | ⟨T, hT, hsep⟩
  · have := hC.to_subtype
    have hsurj : Surjective (fun c : C => q c.val) := by
      intro y
      obtain ⟨x, rfl⟩ := hq y
      obtain ⟨c, hc, heq⟩ := hmeet x
      exact ⟨⟨c, hc⟩, ((horb x c).mp heq).symm⟩
    have hle := mk_le_aleph0_iff.mpr hsurj.countable
    exact (aleph0_lt_aleph_one.not_ge (hcard.symm.trans_le hle)).elim
  · have hi : Injective (fun x : T => q x.val) := by
      intro x y hxy
      exact Subtype.ext (by_contra fun hne =>
        hsep x.val x.property y.val y.property hne ((horb _ _).mpr hxy))
    have hle := lift_mk_le'.mpr ⟨⟨_, hi⟩⟩
    rw [hT, hcard] at hle
    apply le_antisymm _ aleph_one_le_continuum
    apply (Cardinal.lift_le.{1}).mp
    simpa using hle

/-- TBE-OP-0140 is equivalent to the continuum hypothesis. -/
theorem iff_ch : WeakTopologicalVaughtConjecture ↔ continuum.{0} = aleph 1 :=
  ⟨ch_of_weak, of_ch⟩

/-- The CH sentence expresses TBE-OP-0140 in the ambient universe and holds in one
countable transitive model of ZFC while failing in another. -/
def independentOfZFC : IndependentOfZFC WeakTopologicalVaughtConjecture :=
  chIndependentOfZFC.congr iff_ch.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0140

end
end _Consolidated_003

-- Source: TbeOp0036.lean
section _Consolidated_004

/-!
# Refutation of Solecki's formulation of the topological Vaught conjecture

A Borel reduction of Cantor equality to the orbit relation would give a continuous Cantor
family of pairwise distinct orbits for the action refuting the topological Vaught conjecture.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.TierS.Op0036

/-- A continuous action of a Polish group on a Polish space can have uncountably many
orbits without admitting a Borel reduction of Cantor equality to its orbit relation. -/
theorem not_vaught : ¬ SoleckiTopologicalVaughtConjecture :=
  fun h => Op0022.not_vaught (vaught_of_solecki h)

end TopologyByExample.TierS.Op0036

end
end _Consolidated_004
