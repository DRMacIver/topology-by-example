/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Faithfulness

/-!
# A first-order sentence on Cantor cube images for TBE-OP-0562

The topology and its carrier are variables. A family of opens in the topology
gives a map from a closed subset onto a Cantor cube when its traces there are
clopen and realize every membership pattern. The two bounds on the number of
coordinates are uncountability and cardinality at least the continuum.

An infinite set almost contained in every neighbourhood of one point
represents a nontrivial convergent sequence. All subsets, injections and
families quantified over belong to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing ZFFormula PerfectNormal

/-- Two distinct points have disjoint open neighbourhoods. -/
def hausdorffF (x t : ℕ) : ZFFormula :=
  ball x (ball (x + 1) ((ZFFormula.not (.eq 1 0)).imp
    (bex (t + 2) (bex (t + 3) (.and (.mem 3 1) (.and (.mem 2 0)
      (ball (x + 4) (.not (.and (.mem 0 2) (.mem 0 1))))))))))

/-- Injection into some natural number. -/
def finiteSetF (a w : ℕ) : ZFFormula :=
  bex w (hasInjectionF (a + 1) 0)

/-- An infinite set with only finitely many members outside each neighbourhood. -/
def convergesF (x t w : ℕ) : ZFFormula :=
  bex x (.ex (.and (subset 0 (x + 2)) (.and (.not (finiteSetF 0 (w + 2)))
    (ball (t + 2) ((ZFFormula.mem 2 0).imp
      (.ex (.and (subset 0 2) (.and (finiteSetF 0 (w + 4))
        (ball 2 ((ZFFormula.mem 0 2).or (.mem 0 1)))))))))))

/-- For each `U` in the family `d`, an open agrees with its complement off `o`. -/
def complementsF (x t d o : ℕ) : ZFFormula :=
  ball d (bex (t + 1) (ball (x + 2) ((ZFFormula.not (.mem 0 (o + 3))).imp
    ((ZFFormula.mem 0 1).iff (.not (.mem 0 2))))))

/-- Every membership pattern on `d` is realized outside `o`. -/
def patternsF (x d o : ℕ) : ZFFormula :=
  all ((subset 0 (d + 1)).imp (bex (x + 1) (.and (.not (.mem 0 (o + 2)))
    (ball (d + 2) ((ZFFormula.mem 1 0).iff (.mem 0 2))))))

/-- An internal family of coordinates for a map onto a Cantor cube. -/
def familyF (x t d : ℕ) : ZFFormula :=
  .and (subset d t) (bex t (.and (complementsF (x + 1) (t + 1) (d + 1) 0)
    (patternsF (x + 1) (d + 1) 0)))

/-- A cube image of weight at least `𝔠` if `large`, otherwise of uncountable weight. -/
def cubeF (x t w p : ℕ) (large : Bool) : ZFFormula :=
  .ex (.and (familyF (x + 1) (t + 1) 0)
    (if large then hasInjectionF (p + 1) 0 else .not (hasInjectionF 0 (w + 1))))

/-- A compact Hausdorff space without nontrivial convergent sequences has the
larger cube image on some closed subset if it has the smaller one on any. -/
def sentence : ZFFormula :=
  .ex (.and (isOmega 0) (.ex (.and (isPowersetF 1 0)
    (all (all ((topologyF 1 0).imp ((compactF 1 0 3 false).imp ((hausdorffF 1 0).imp
      ((ZFFormula.not (convergesF 1 0 3)).imp ((cubeF 1 0 3 2 false).imp
        (cubeF 1 0 3 2 true)))))))))))

/-- The topological statement has no free variables. -/
theorem sentence_closed : sentence.IsSentence := rfl

/-- Hausdorff separation within the given carrier. -/
def HausdorffIn (X T : ZFSet.{0}) : Prop :=
  ∀ a ∈ X, ∀ b ∈ X, a ≠ b → ∃ U ∈ T, ∃ V ∈ T, a ∈ U ∧ b ∈ V ∧
    ∀ y ∈ X, ¬ (y ∈ U ∧ y ∈ V)

/-- Internal semantic version of the sequence condition. -/
def ConvergesIn (M : Set ZFSet.{0}) (X T : ZFSet.{0}) : Prop :=
  ∃ p ∈ X, ∃ A ∈ M, A ⊆ X ∧ (¬ ∃ n ∈ ZFSet.omega, HasInjectionIn M A n) ∧
    ∀ U ∈ T, p ∈ U → ∃ F ∈ M, F ⊆ A ∧ (∃ n ∈ ZFSet.omega, HasInjectionIn M F n) ∧
      ∀ y ∈ A, y ∈ U ∨ y ∈ F

/-- Clopen coordinates and all their patterns on the complement of `O`. -/
def FamilyIn (M : Set ZFSet.{0}) (X T D : ZFSet.{0}) : Prop :=
  D ⊆ T ∧ ∃ O ∈ T,
    (∀ U ∈ D, ∃ V ∈ T, ∀ q ∈ X, q ∉ O → (q ∈ V ↔ q ∉ U)) ∧
    ∀ A ∈ M, A ⊆ D → ∃ q ∈ X, q ∉ O ∧ ∀ U ∈ D, q ∈ U ↔ U ∈ A

/-- The domain of the map can be any closed subset of the carrier. -/
def CubeIn (M : Set ZFSet.{0}) (X T P : ZFSet.{0}) (large : Bool) : Prop :=
  ∃ D ∈ M, FamilyIn M X T D ∧
    if large then HasInjectionIn M P D else ¬ IsCountableIn M D

variable {M : Set ZFSet.{0}} [TransitiveModel M] {ρ : ℕ → ZFSet.{0}} {x t d w p : ℕ}

private theorem realize_hausdorff (hx : ρ x ∈ M) (ht : ρ t ∈ M) :
    Realize M (hausdorffF x t) ρ ↔ HausdorffIn (ρ x) (ρ t) := by
  have tr := TransitiveModel.trans (M := M)
  simp (disch := first | assumption | simp only [envCons_zero, envCons_succ]; assumption)
    only [hausdorffF, HausdorffIn, realize_not, realize_eq, realize_and, realize_mem,
      realize_ball_of_transitive tr, realize_bex_of_transitive tr, realize_imp,
      envCons_zero, envCons_succ, ne_eq]

private theorem realize_finite {a : ℕ} (ha : ρ a ∈ M) (hw : ρ w = ZFSet.omega) :
    Realize M (finiteSetF a w) ρ ↔ ∃ n ∈ ZFSet.omega, HasInjectionIn M (ρ a) n := by
  have tr := TransitiveModel.trans (M := M)
  have hw' : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [finiteSetF, realize_bex_of_transitive tr hw', ← hw]
  exact exists_congr fun n ↦ and_congr_right fun hn ↦
    realize_hasInjectionF tr (by exact ha) (tr hw' hn)

private theorem realize_converges (hx : ρ x ∈ M) (ht : ρ t ∈ M) (hw : ρ w = ZFSet.omega) :
    Realize M (convergesF x t w) ρ ↔ ConvergesIn M (ρ x) (ρ t) := by
  have tr := TransitiveModel.trans (M := M)
  rw [convergesF, ConvergesIn, realize_bex_of_transitive tr hx]
  refine exists_congr fun q ↦ and_congr_right fun _ ↦ ?_
  rw [realize_ex]
  refine exists_congr fun A ↦ and_congr_right fun ha ↦ ?_
  rw [realize_and, realize_subset tr ha, realize_and, realize_not,
    realize_finite ha (by exact hw), realize_ball_of_transitive tr (by exact ht)]
  refine and_congr Iff.rfl (and_congr Iff.rfl (forall_congr' fun U ↦ imp_congr_right fun _ ↦ ?_))
  rw [realize_imp, realize_mem, realize_ex]
  refine imp_congr Iff.rfl (exists_congr fun F ↦ and_congr_right fun hf ↦ ?_)
  rw [realize_and, realize_subset tr hf, realize_and, realize_finite hf (by exact hw),
    realize_ball_of_transitive tr (by exact ha)]
  simp only [realize_or, realize_mem, envCons_zero, envCons_succ]

private theorem realize_family (hx : ρ x ∈ M) (ht : ρ t ∈ M) (hd : ρ d ∈ M) :
    Realize M (familyF x t d) ρ ↔ FamilyIn M (ρ x) (ρ t) (ρ d) := by
  have tr := TransitiveModel.trans (M := M)
  rw [familyF, FamilyIn, realize_and, realize_subset tr hd, realize_bex_of_transitive tr ht]
  refine and_congr Iff.rfl (exists_congr fun O ↦ and_congr_right fun _ ↦ ?_)
  rw [realize_and, patternsF, realize_all]
  refine and_congr ?_ (forall_congr' fun A ↦ imp_congr_right fun ha ↦ ?_)
  · simp (disch := first | assumption | simp only [envCons_zero, envCons_succ]; assumption)
      only [complementsF, realize_ball_of_transitive tr, realize_bex_of_transitive tr,
        realize_imp, realize_not, realize_mem, realize_iff, envCons_zero, envCons_succ]
  · rw [realize_imp, realize_subset tr ha, realize_bex_of_transitive tr (by exact hx)]
    simp (disch := first | assumption | simp only [envCons_zero, envCons_succ]; assumption)
      only [realize_and, realize_not, realize_mem, realize_iff, realize_ball_of_transitive tr,
        envCons_zero, envCons_succ]

private theorem realize_cube (large : Bool) (hx : ρ x ∈ M) (ht : ρ t ∈ M)
    (hw : ρ w = ZFSet.omega) (hp : ρ p ∈ M) :
    Realize M (cubeF x t w p large) ρ ↔ CubeIn M (ρ x) (ρ t) (ρ p) large := by
  have tr := TransitiveModel.trans (M := M)
  have hw' : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [cubeF, CubeIn, realize_ex]
  refine exists_congr fun D ↦ and_congr_right fun hd ↦ ?_
  rw [realize_and, realize_family (by exact hx) (by exact ht) hd]
  refine and_congr Iff.rfl ?_
  cases large
  · simp only [ite_false, Bool.false_eq_true, realize_not]
    rw [realize_hasInjectionF tr hd (by exact hw')]
    simp only [IsCountableIn, envCons_succ, envCons_zero, hw]
  · simp only [ite_true]
    exact realize_hasInjectionF tr (by exact hp) hd

/-- Semantics of the cube-image statement in a transitive model of ZFC. -/
theorem satisfies_sentence :
    Satisfies M sentence ↔
    ∀ X ∈ M, ∀ T ∈ M, IsTopologyIn M X T → CompactIn M X T false → HausdorffIn X T →
      ¬ ConvergesIn M X T → CubeIn M X T (TransitiveModel.powersetIn M ZFSet.omega) false →
      CubeIn M X T (TransitiveModel.powersetIn M ZFSet.omega) true := by
  have tr := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega ∈ M := TransitiveModel.omega_mem
  have hp := TransitiveModel.powersetIn_mem hw
  let ρ := envCons (TransitiveModel.powersetIn M ZFSet.omega)
    (envCons ZFSet.omega (fun _ ↦ (∅ : ZFSet.{0})))
  let body : ZFFormula :=
    (topologyF 1 0).imp ((compactF 1 0 3 false).imp ((hausdorffF 1 0).imp
      ((ZFFormula.not (convergesF 1 0 3)).imp ((cubeF 1 0 3 2 false).imp (cubeF 1 0 3 2 true)))))
  have aux : Satisfies M sentence ↔ Realize M (all (all body)) ρ := by
    unfold Satisfies sentence
    constructor
    · rintro ⟨W, hW, he, P, hP, hP', h⟩
      rw [realize_isOmega_iff tr hW] at he
      change W = ZFSet.omega at he
      subst W
      rw [realize_isPowersetF (by exact hw) hP] at hP'
      change P = TransitiveModel.powersetIn M ZFSet.omega at hP'
      subst P
      exact h
    · intro h
      exact ⟨_, hw, (realize_isOmega_iff tr hw).mpr rfl, _, hp,
        (realize_isPowersetF (by exact hw) hp).mpr rfl, h⟩
  rw [aux, realize_all]
  refine forall_congr' fun X ↦ imp_congr_right fun hx ↦ ?_
  rw [realize_all]
  refine forall_congr' fun T ↦ imp_congr_right fun ht ↦ ?_
  simp only [body, realize_imp, realize_not]
  rw [realize_topologyF (by exact hx) ht, realize_compactF false (by exact hx) rfl,
    realize_hausdorff (by exact hx) ht, realize_converges (by exact hx) ht rfl,
    realize_cube false (by exact hx) ht rfl (by exact hp),
    realize_cube true (by exact hx) ht rfl (by exact hp)]
  rfl

/-- Under internal CH the same family of clopens suffices for both bounds.
All cardinal comparisons and both maps are interpreted in the model. -/
theorem satisfies_sentence_of_ch (h : CHIn M) : Satisfies M sentence := by
  rw [satisfies_sentence]
  rintro X _ T _ _ _ _ _ ⟨D, hd, hD, hsize⟩
  have hw : ZFSet.omega ∈ M := TransitiveModel.omega_mem
  have hle : HasInjectionIn M (aleph1In M) D :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hd hw hsize
  exact ⟨D, hd, hD, hasInjectionIn_trans (TransitiveModel.powersetIn_mem hw) aleph1In_mem hd h hle⟩

/-- A countable transitive model satisfies the topological sentence. -/
theorem model : ∃ N : CTM.{0}, Satisfies N.carrier sentence := by
  obtain ⟨N, hN⟩ := chIndependentOfZFC.model
  exact ⟨N, satisfies_sentence_of_ch (satisfies_chSentence_iff.mp hN)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0562
