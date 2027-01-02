/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.UniformPositive
public import TopologyByExample.Theorems.AlphaArity.UniformNegative
public import TopologyByExample.Theorems.AlphaArity.UniformRecursion
import TopologyByExample.Axioms.Bell
import TopologyByExample.Cardinals.TinyBundle008
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# A universal family of countable spaces for products

For each relation on the branches, interpreted as a rule assigning to
each question its permitted answers, construct a countable space. Below
the continuum a product of these spaces has α₄ exactly when every list
of questions admits a common answer. A reserved answer forces failure
of α₃ in each space assigned to a total rule.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Arity.Uniform

open CardinalCharacteristics

variable {J : Type}

/-- A countably tight product of nontrivial Hausdorff spaces has only
countably many factors. -/
theorem countable_of_tight {X : J → Type} [∀ j, TopologicalSpace (X j)]
    [∀ j, Nontrivial (X j)] [∀ j, T2Space (X j)]
    (h : CountablyTightSpace (∀ j, X j)) : Countable J := by
  have emb (j) : ∃ e : Bool → X j, IsEmbedding e := by
    obtain ⟨a, b, hab⟩ := exists_pair_ne (X j)
    let e : Bool → X j := fun t ↦ if t then a else b
    have hi : Injective e := by
      rintro (_ | _) (_ | _) <;> simp [e, hab, hab.symm]
    exact ⟨e, (continuous_of_discreteTopology.isClosedEmbedding hi).isEmbedding⟩
  choose e he using emb
  exact mk_le_aleph0_iff.mp ((Cardinals.Standard.mk_le_tightness_power J Bool).trans
    ((Cardinals.tightness_le_of_isEmbedding (IsEmbedding.piMap he)).trans
      (Cardinals.tightness_eq_aleph0_iff.mpr h).le))

variable {M : Set Record}

/-- The criterion for arbitrary products. Compatibility never compensates
for having at least continuum many factors. -/
theorem Complete.outcome (H : Complete M) (S : J → Rule) :
    Outcome J (Product M S) (#J < 𝔠 ∧ Compatible S) := by
  have ha (j) := H.almostDiscrete (S j)
  have ht (h : CountablyTightSpace (Product M S)) : Countable J :=
    countable_of_tight (X := fun j ↦ Point M (S j)) h
  refine Outcome.of_implications
    ⟨fun h ↦ ⟨(small_of_four h).trans_le boundingNumber_le_continuum, ?_⟩,
      fun h ↦ H.four h.1 h.2⟩ ⟨fun h ↦ ht h.of_strong.countablyTight,
      fun _ ↦ H.fan⟩ ?_ ?_
  · exact by_contra fun hn ↦ (H.incompatible hn).1 h
  · rintro ⟨_, _, hc⟩
    exact H.strong hc
  intro hseq
  have hj := ht CompactHausdorff.sequential_countablyTight
  exact ⟨hj, mk_le_aleph0.trans_lt aleph0_lt_continuum, by_contra fun hn ↦
    (H.incompatible hn).2 (H.fan).of_strong hseq⟩

/-- A total rule gives a strongly Fréchet space. -/
theorem Complete.factor (H : Complete M) {T : Rule} (hT : Total T) :
    StronglyFrechetUrysohn (Point M T) := by
  refine (StronglyFrechetUrysohn.invariant (Homeomorph.piUnique fun _ : Fin 1 ↦
    Point M T)).mp (H.strong ?_)
  intro f
  obtain ⟨t, ht⟩ := hT (f 0)
  exact ⟨t, fun i ↦ (show f 0 = f i from congrArg f (Subsingleton.elim 0 i)) ▸ ht⟩

/-! ## Reserving one answer to force failure of α₃ -/

private def liftRule (e : Branch ↪ Branch) (R : Rule) : Rule :=
  fun b t ↦ ∃ u, R b u ∧ e u = t

private theorem transfer (e : Branch ↪ Branch) (S : J → Rule) :
    Compatible (liftRule e ∘ S) ↔ Compatible S := by
  constructor
  · intro h b
    obtain ⟨t, ht⟩ := h b
    refine ⟨invFun e t, fun j ↦ ?_⟩
    obtain ⟨u, hu, rfl⟩ := ht j
    rwa [leftInverse_invFun e.injective u]
  intro h b
  obtain ⟨t, ht⟩ := h b
  exact ⟨e t, fun j ↦ ⟨t, ht j, rfl⟩⟩

private theorem extra (H : Complete M) (e : Branch ↪ Branch) {t : Branch}
    (ht : ∀ u, e u ≠ t) (R : Rule) : ¬Space .three (Point M (liftRule e R)) := by
  let S : Fin 2 → Rule := fun i ↦ if i.val = 0 then liftRule e R else fun _ u ↦ u = t
  have hn : ¬Compatible S := by
    intro h
    obtain ⟨u, hu⟩ := h fun _ ↦ ∅
    obtain ⟨v, -, hv⟩ := show liftRule e R ∅ u from hu 0
    exact ht v (hv.trans (show u = t from hu 1))
  intro h
  let Y (i : Fin 2) := Point M (S i)
  have h4 : Space .four (Y 1) := (H.factor (T := S 1) fun _ ↦ ⟨t, rfl⟩).alphaFour
  exact (H.incompatible hn).1 ((space_iff (Homeomorph.piFinTwo Y)).mpr (three_four_prod h h4))

/-- One family indexed by all rules, realising every common-answer
criterion simultaneously. Each total rule gives a countable Hausdorff
almost discrete strongly Fréchet space in gap four. -/
theorem realize_rules (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Rule → Type) (_ : ∀ R, TopologicalSpace (X R)),
      (∀ R, Total R → Witness (X R)) ∧
        ∀ (J : Type) (S : J → Rule), Outcome J (∀ j, X (S j)) (#J < 𝔠 ∧ Compatible S) := by
  have he : #(Option Branch) ≤ #Branch := by
    rw [mk_option, Branch, mk_set_nat]
    exact (add_le_add le_rfl (one_le_aleph0.trans aleph0_le_continuum)).trans_eq
      continuum_add_self
  obtain ⟨g⟩ := he
  let e : Branch ↪ Branch :=
    ⟨fun b ↦ g (some b), g.injective.comp (Option.some_injective _)⟩
  have ho (u : Branch) : e u ≠ g none := fun h ↦ Option.some_ne_none _ (g.injective h)
  obtain ⟨M, H⟩ := exists_complete (SetTheory.martinsAxiomSigmaCentred_of_p_eq_c h)
  refine ⟨fun R ↦ Point M (liftRule e R), fun _ ↦ inferInstance, fun R hr ↦ ?_, fun J S ↦ ?_⟩
  · have ha := H.almostDiscrete (liftRule e R)
    refine ⟨inferInstance, inferInstance, ha, H.factor ?_, extra H e ho R⟩
    intro b
    obtain ⟨t, ht⟩ := hr b
    exact ⟨e t, t, ht, rfl⟩
  exact (H.outcome (liftRule e ∘ S)).congr (and_congr_right' (transfer e S))

end TopologyByExample.Alpha.Arity.Uniform
