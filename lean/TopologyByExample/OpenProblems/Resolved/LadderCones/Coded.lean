/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderCones.Consistent
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Ladders with at most continuum many indices

This strengthens the ladder principle of `LadderCones.Sentence`, due to Deklan
Webster, by a relation `J` whose sections are distinct subsets of ω, one for each
index. In the ground model such a relation exists for the countable ordinals,
since `ℵ₁ ≤ 𝔠`. The assertion that its sections are distinct has only bounded
quantifiers, so it still holds in the generic extension. The index set therefore
has at most continuum many elements there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.LadderCones

open Forcing Set Cardinal

/-- The sections of the relation `J` distinguish the elements of `O`. -/
def Codes (w O J : ZFSet.{0}) : Prop :=
  ∀ a ∈ O, ∀ b ∈ O, (∀ n ∈ w, ZFSet.pair a n ∈ J ↔ ZFSet.pair b n ∈ J) → a = b

open PureDelta0 in
theorem codes_def (w O J : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ Codes (ρ w) (ρ O) (ρ J) :=
  ball O (ball (O + 1) ((ball (w + 2)
    ((pair_mem 2 0 (J + 3)).iff (pair_mem 1 0 (J + 3)))).imp (eq 1 0)))

theorem exists_codes_oc : ∃ J, Codes ZFSet.omega Oc J := by
  have h : #Om ≤ #(Set ℕ) := by
    rw [mk_set_nat]
    simpa [Om] using aleph_one_le_continuum.{0}
  obtain ⟨f⟩ := (Cardinal.le_def _ _).mp h
  let c : Om × ℕ → ZFSet.{0} := fun p ↦ ZFSet.pair (oc p.1) (zfNat p.2)
  have hc : Function.Injective c := by
    rintro ⟨a, m⟩ ⟨b, n⟩ he
    simp only [c, ZFSet.pair_inj, oc_inj, nat_inj] at he
    exact Prod.ext he.1 he.2
  let J := cset c (fun p ↦ p.2 ∈ f p.1)
  have hJ : ∀ a n, ZFSet.pair (oc a) (zfNat n) ∈ J ↔ n ∈ f a :=
    fun a n ↦ cset_mem hc (x := (a, n)) (R := fun p ↦ p.2 ∈ f p.1)
  refine ⟨J, ?_⟩
  simp only [Codes, forall_oc, forall_om, oc_inj, hJ]
  exact fun a b hab ↦ f.injective (Set.ext hab)

/-- A set whose elements have distinct codes by subsets of ω has at most continuum many
elements. -/
theorem Codes.card_le {O J : ZFSet.{0}} (h : Codes ZFSet.omega O J) :
    #(Shrink.{0} O) ≤ 𝔠 := by
  let e := (equivShrink.{0} O).symm
  let f : Shrink.{0} O → Set ℕ := fun a ↦ {n | ZFSet.pair (e a).val (zfNat n) ∈ J}
  rw [← mk_set_nat]
  apply mk_le_of_injective (f := f)
  intro a b hab
  apply e.injective
  exact Subtype.ext (h _ (e a).property _ (e b).property
    (forall_om.mpr fun n ↦ Set.ext_iff.mp hab n))

/-- A forcing construction with codes for its indices. -/
def CodedForcingIn (T : Set ZFSet.{0}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ P ∈ T, ∃ L ∈ T, ∃ o ∈ T, ∃ O ∈ T, ∃ H ∈ T,
    ForcingAt T w P L o O H ∧ ∃ J ∈ T, Codes w O J

/-- The ladder principle with codes for its indices. -/
def CodedLadderIn (T : Set ZFSet.{0}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ O ∈ T, ∃ Q ∈ T, LadderAt T w O Q ∧ ∃ J ∈ T, Codes w O J

open PureFormula PureDelta0 in
theorem codedForcing_def : PureFormula fun (T : Set ZFSet.{0}) _ ↦ CodedForcingIn T :=
  ex ((isOmega 0).toPureFormula.and (ex (ex (ex (ex (ex
    ((forcingAt_def 5 4 3 2 1 0).and (ex (codes_def 6 2 0).toPureFormula))))))))

open PureFormula PureDelta0 in
theorem codedLadder_def : PureFormula fun (T : Set ZFSet.{0}) _ ↦ CodedLadderIn T :=
  ex ((isOmega 0).toPureFormula.and (ex (ex
    ((ladderAt_def 2 1 0).and (ex (codes_def 3 2 0).toPureFormula)))))

theorem codedForcing_univ : CodedForcingIn univ := by
  obtain ⟨P, L, o, H, h⟩ := forcingAt_oc
  obtain ⟨J, hJ⟩ := exists_codes_oc
  exact ⟨_, trivial, rfl, P, trivial, L, trivial, o, trivial, Oc, trivial, H, trivial,
    h, J, trivial, hJ⟩

theorem exists_coded_ladder_model (M : CTM.{0}) (hM : CodedForcingIn M.carrier) :
    ∃ N : CTM.{0}, CodedLadderIn N.carrier := by
  obtain ⟨w, hw, hwo, P, hP, L, hL, o, ho, O, hO, H, hH, h, J, hJ, hc⟩ := hM
  obtain ⟨N, hs, Q, hQ, hN⟩ := exists_ladder_extension M hw hwo hP hL ho hO hH h
  exact ⟨N, w, hs hw, hwo, O, hs hO, Q, hQ, hN, J, hs hJ, hc⟩

/-- The coded ladder principle in the universe. -/
def CodedLadderPrinciple : Prop := CodedLadderIn univ

/-- The coded ladder principle is consistent with ZFC. -/
theorem nonempty_consistent_codedLadder :
    Nonempty (ConsistentWithZFC CodedLadderPrinciple) := by
  obtain ⟨φ, hφ, h⟩ := exists_sentence_of_def codedLadder_def
  obtain ⟨ψ, hψ, h'⟩ := exists_sentence_of_def codedForcing_def
  obtain ⟨M, hM⟩ := exists_ctm_equiv (univ : Set ZFSet.{0})
  have : TransitiveModel M.carrier := M.model
  obtain ⟨N, hN⟩ := exists_coded_ladder_model M
    ((h' _).1 ((hM ψ hψ).2 ((h' _).2 codedForcing_univ)))
  have : TransitiveModel N.carrier := N.model
  exact ⟨⟨φ, hφ, h _, N, (h _).2 hN⟩⟩

/-- A certificate for the consistency of the coded ladder principle. -/
noncomputable def codedLadderConsistentWithZFC : ConsistentWithZFC CodedLadderPrinciple :=
  nonempty_consistent_codedLadder.some

end TopologyByExample.LadderCones
