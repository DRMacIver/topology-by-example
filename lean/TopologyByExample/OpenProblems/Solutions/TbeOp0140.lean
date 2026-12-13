/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0022.Transfer
public import TopologyByExample.OpenProblems.Solutions.TbeOp0023
public import TopologyByExample.Axioms.Independence.CH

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
