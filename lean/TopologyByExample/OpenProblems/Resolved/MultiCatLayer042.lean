/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer041
public import Mathlib.SetTheory.ZFC.Ordinal

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer042`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0562/Tests.lean
section _Consolidated_001

/-!
# The binary tests of an internal resolution

At a stage assigned to an earlier ordinal `α` and a set `S` of natural numbers,
the test uses the new bit on the fibre of its centre over `α`. Off that fibre
it checks whether the first failed test below `α` has a number in `S`.
A fixed injection into the natural numbers orders the earlier tests.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
  {𝒮 E L X R κ p x i α e S n : ZFSet.{0}}

/-- Equality on the coordinates before `α`. -/
def Agree (α p x : ZFSet.{0}) := ∀ j ∈ α, j ∈ p ↔ j ∈ x

/-- The number of the first failed test, in the ordering given by `e`. -/
def First (M : Set ZFSet.{0}) (R α e p x n : ZFSet.{0}) : Prop :=
  (∃ j ∈ α, ZFSet.pair j n ∈ e ∧ ¬ Match M R j p x) ∧
    ∀ j ∈ α, ∀ m ∈ n, ZFSet.pair j m ∈ e → Match M R j p x

/-- The binary value at a stage assigned to `(α,S)`. -/
def Value (M : Set ZFSet.{0}) (R i α e S p x : ZFSet.{0}) : Prop :=
  (Agree α p x ∧ i ∈ x) ∨ (¬ Agree α p x ∧ ∃ n ∈ S, First M R α e p x n)

/-- The rule holds at this stage for every centre and every point. -/
def Assigned (M : Set ZFSet.{0}) (X R i α e S : ZFSet.{0}) : Prop :=
  ∀ p ∈ X, ∀ x ∈ X, Test M R i p x ↔ Value M R i α e S p x

/-- An ordinary bit test independent of its centre. -/
def Ordinary (M : Set ZFSet.{0}) (X R i : ZFSet.{0}) : Prop :=
  ∀ p ∈ X, ∀ x ∈ X, Test M R i p x ↔ i ∈ x

private def Label (M : Set ZFSet.{0}) (L i α S : ZFSet.{0}) :=
  ∃ z ∈ M, z = ZFSet.pair α S ∧ ZFSet.pair i z ∈ L

private def Rule (M : Set ZFSet.{0}) (L E 𝒮 i R p x : ZFSet.{0}) :=
  (i ∈ x ∧ ¬ ∃ α ∈ i, ∃ S ∈ 𝒮, Label M L i α S) ∨
    ∃ α ∈ i, ∃ S ∈ 𝒮, Label M L i α S ∧
      ∃ e ∈ M, ZFSet.pair α e ∈ E ∧ Value M R i α e S p x

/-- Agreement on an initial segment is definable. -/
theorem agree_definable (a p x : ℕ) :
    DefinablePred M (fun ρ ↦ Agree (ρ a) (ρ p) (ρ x)) :=
  (Delta0Pred.ball trans a ((Delta0Pred.mem nonempty 0 (p + 1)).iff
    (Delta0Pred.mem nonempty 0 (x + 1)))).toDefinable

private theorem match_definable (r i p x : ℕ) :
    DefinablePred M (fun ρ ↦ Match M (ρ r) (ρ i) (ρ p) (ρ x)) :=
  ((Delta0Pred.pair_mem trans nonempty (i + 1) 0 (r + 1)).and
    (Delta0Pred.pair_mem trans nonempty (p + 1) (x + 1) 0)).toDefinable.ex.iff
    (DefinablePred.mem nonempty i p)

/-- The relation giving the first failure is definable. -/
theorem first_definable (r a e p x n : ℕ) :
    DefinablePred M (fun ρ ↦ First M (ρ r) (ρ a) (ρ e) (ρ p) (ρ x) (ρ n)) :=
  (DefinablePred.bex trans a
    ((Delta0Pred.pair_mem trans nonempty 0 (n + 1) (e + 1)).toDefinable.and
      (match_definable (r + 1) 0 (p + 1) (x + 1)).not)).and
    (DefinablePred.ball trans a (DefinablePred.ball trans (n + 1)
      ((Delta0Pred.pair_mem trans nonempty 1 0 (e + 2)).toDefinable.imp
        (match_definable (r + 2) 1 (p + 2) (x + 2)))))

private theorem value_definable (r i a e s p x : ℕ) :
    DefinablePred M (fun ρ ↦ Value M (ρ r) (ρ i) (ρ a) (ρ e) (ρ s) (ρ p) (ρ x)) :=
  ((agree_definable a p x).and (DefinablePred.mem nonempty i x)).or
    ((agree_definable a p x).not.and (DefinablePred.bex trans s
      (first_definable (r + 1) (a + 1) (e + 1) (p + 1) (x + 1) 0)))

private theorem label_definable (hl : L ∈ M) (i a s : ℕ) :
    DefinablePred M (fun ρ ↦ Label M L (ρ i) (ρ a) (ρ s)) :=
  ((Delta0Pred.isPair trans nonempty (a + 1) (s + 1) 0).and
    (Delta0Pred.pair_mem_const trans nonempty hl (i + 1) 0)).toDefinable.ex

private theorem rule_definable (hl : L ∈ M) (he : E ∈ M) (hs : 𝒮 ∈ M) (i r p x : ℕ) :
    DefinablePred M (fun ρ ↦ Rule M L E 𝒮 (ρ i) (ρ r) (ρ p) (ρ x)) :=
  ((DefinablePred.mem nonempty i x).and (DefinablePred.bex trans i
    (DefinablePred.bex_const trans hs (label_definable hl (i + 2) 1 0))).not).or
    (DefinablePred.bex trans i (DefinablePred.bex_const trans hs
      ((label_definable hl (i + 2) 1 0).and (DefinablePred.ex
        ((Delta0Pred.pair_mem_const trans nonempty he 2 0).toDefinable.and
          (value_definable (r + 3) (i + 3) 2 0 1 (p + 3) (x + 3)))))))

/-- Construct all the tests inside the model, one binary relation per stage. -/
private theorem recursive_tests (hk : κ ∈ M) (ho : κ.IsOrdinal) (hx : X ∈ M)
    (hl : L ∈ M) (he : E ∈ M) (hs : 𝒮 ∈ M) :
    ∃ R ∈ M, ∀ i ∈ κ, ∀ p ∈ X, ∀ x ∈ X,
      Test M R i p x ↔ Rule M L E 𝒮 i (restrict R i) p x := by
  let Step := fun i r (D : ZFSet.{0}) ↦ ∀ p ∈ X, ∀ x ∈ X, ZFSet.pair p x ∈ D ↔ Rule M L E 𝒮 i r p x
  have hd : Definable3 M Step := DefinablePred.ball_const trans hx
    (DefinablePred.ball_const trans hx ((Delta0Pred.pair_mem trans nonempty 1 0 4).toDefinable.iff
      (rule_definable hl he hs 2 3 1 0)))
  have ht := prod_mem hx hx
  have hzero : (∅ : ZFSet.{0}) ∈ powersetIn M (X.prod X) :=
    (mem_powersetIn ht).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩
  obtain ⟨R, hR, hstep⟩ := exists_ord_seq_of_step hk ho (powersetIn_mem ht) hzero hd
    (fun i hi r hr _ _ ↦ by
      have hdef : Definable2 M (Rule M L E 𝒮 i r) :=
        ((rule_definable hl he hs 0 1 2 3).spec (trans hk hi)).spec hr
      refine ⟨ZFSet.pairSep (Rule M L E 𝒮 i r) X X, (mem_powersetIn ht).mpr
        ⟨pairSep_mem hdef hx hx, ?_⟩, fun p hp x hx' ↦ ?_⟩
      · intro z hz
        obtain ⟨p, hp, x, hx', rfl, _⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hp, hx'⟩
      · rw [ZFSet.mem_pairSep]
        refine ⟨?_, fun h ↦ ⟨p, hp, x, hx', rfl, h⟩⟩
        rintro ⟨q, _, y, _, hxy, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_injective hxy
        exact h)
  obtain ⟨hr, hfun⟩ := (TransitiveModel.mem_funsIn hk (powersetIn_mem ht)).mp hR
  refine ⟨R, hr, fun i hi p hp x hx' ↦ ?_⟩
  rw [← hstep i hi p hp x hx']
  exact ⟨fun ⟨D, _, hD, h⟩ ↦ (apply_eq_of_mem (isFunction_of_isFunc hfun) hD).symm ▸ h,
    fun h ↦ ⟨_, trans (powersetIn_mem ht) (apply_mem_codomain hfun hi),
      pair_apply_mem (isFunction_of_isFunc hfun) ((dom_eq_of_isFunc hfun).symm ▸ hi), h⟩⟩

omit [TransitiveModel M] in
/-- Only the outcomes of tests below `α` enter the first-failure predicate. -/
theorem first_congr {R' p' x' : ZFSet.{0}}
    (h : ∀ j ∈ α, Match M R j p x ↔ Match M R' j p' x') :
    First M R α e p x n ↔ First M R' α e p' x' n :=
  and_congr (exists_congr fun j ↦ and_congr_right fun hj ↦ and_congr_right
    fun _ ↦ not_congr (h j hj)) (forall_congr' fun j ↦ forall_congr' fun hj ↦
      forall_congr' fun _ ↦ forall_congr' fun _ ↦ imp_congr_right fun _ ↦ h j hj)

omit [TransitiveModel M] in
private theorem value_restrict (hi : i.IsOrdinal) (ha : α ∈ i) :
    Value M (restrict R i) i α e S p x ↔ Value M R i α e S p x := by
  refine or_congr Iff.rfl (and_congr Iff.rfl (exists_congr fun n ↦
    and_congr Iff.rfl (first_congr fun j hj ↦ ?_)))
  refine iff_congr ?_ Iff.rfl
  exact ⟨fun ⟨D, hd, h, hpx⟩ ↦ ⟨D, hd, (pair_mem_restrict.mp h).1, hpx⟩,
    fun ⟨D, hd, h, hpx⟩ ↦ ⟨D, hd, pair_mem_restrict.mpr ⟨h, hi.mem_trans hj ha⟩, hpx⟩⟩

/-- Each stage is either an ordinary bit test or is assigned to an earlier
stage, with a chosen ordering and a set of numbers. -/
def Stages (M : Set ZFSet.{0}) [TransitiveModel M] (κ R : ZFSet.{0}) : Prop :=
  ∀ i ∈ κ, Ordinary M (powersetIn M κ) R i ∨ ∃ α ∈ i, ∃ e ∈ M, IsInjection α ZFSet.omega e ∧
    ∃ S, Assigned M (powersetIn M κ) R i α e S

/-- The model contains a sequence of tests with every required assignment,
and uncountably many ordinary stages. -/
theorem exists_tests (hs : 𝒮 ∈ M) (hsmall : HasInjectionIn M 𝒮 (aleph1In M))
    (he : E ∈ M) (hen : ∀ α ∈ aleph1In M, ∃ e ∈ M, ZFSet.pair α e ∈ E ∧
      IsInjection α ZFSet.omega e ∧ ∀ e', ZFSet.pair α e' ∈ E → e' = e) :
    let κ := aleph1In M
    let X := powersetIn M κ
    ∃ R ∈ M, Stages M κ R ∧
      (∀ α ∈ κ, ∃ e ∈ M, IsInjection α ZFSet.omega e ∧
        ∀ S ∈ 𝒮, ∃ i ∈ κ, Assigned M X R i α e S) ∧
      ∃ I ∈ M, I ⊆ κ ∧ ¬ IsCountableIn M I ∧ ∀ i ∈ I, Ordinary M X R i := by
  intro κ X
  have hk : κ ∈ M := aleph1In_mem
  have ho : κ.IsOrdinal := isOrdinal_aleph1In
  obtain ⟨L, hl, hu, hsched, I, hi, his, hI, hplain⟩ := exists_schedule hs hsmall
  obtain ⟨R, hr, hra⟩ := recursive_tests hk ho (powersetIn_mem hk) hl he hs
  have ordinary : ∀ i ∈ κ, (∀ α ∈ i, ∀ S ∈ 𝒮, ZFSet.pair i (ZFSet.pair α S) ∉ L) →
      Ordinary M X R i := by
    intro i hi' hn p hp x hx
    have hno : ¬ ∃ α ∈ i, ∃ S ∈ 𝒮, Label M L i α S := by
      rintro ⟨α, ha, S, hS, z, _, rfl, hz⟩
      exact hn α ha S hS hz
    rw [hra i hi' p hp x hx]
    refine ⟨?_, fun h ↦ Or.inl ⟨h, hno⟩⟩
    rintro (⟨h, _⟩ | ⟨α, ha, S, hS, hz, _⟩)
    · exact h
    · exact (hno ⟨α, ha, S, hS, hz⟩).elim
  have assigned : ∀ i ∈ κ, ∀ α ∈ i, ∀ S ∈ 𝒮, ZFSet.pair i (ZFSet.pair α S) ∈ L →
      ∀ e ∈ M, ZFSet.pair α e ∈ E → Assigned M X R i α e S := by
    intro i hi' α ha S hS hlabel e heM hae p hp x hx
    have hz : Label M L i α S := ⟨_, pair_mem (trans (trans hk hi') ha) (trans hs hS), rfl,
      hlabel⟩
    obtain ⟨e₀, _, _, _, heq⟩ := hen α (ho.mem_trans ha hi')
    rw [hra i hi' p hp x hx, ← value_restrict (ho.mem hi') ha]
    refine ⟨?_, fun h ↦ Or.inr ⟨α, ha, S, hS, hz, e, heM, hae, h⟩⟩
    rintro (⟨_, hno⟩ | ⟨γ, hg, T, hT, ⟨z, _, rfl, hlabel'⟩, e', _, he', hval⟩)
    · exact (hno ⟨α, ha, S, hS, hz⟩).elim
    · obtain ⟨rfl, rfl⟩ := hu i hi' α ha S hS γ hg T hT hlabel hlabel'
      rwa [(heq e hae).trans (heq e' he').symm]
  have classify : ∀ i ∈ κ, Ordinary M X R i ∨
      ∃ α ∈ i, ∃ S ∈ 𝒮, ZFSet.pair i (ZFSet.pair α S) ∈ L ∧
        ∃ e ∈ M, IsInjection α ZFSet.omega e ∧ Assigned M X R i α e S := by
    intro i hi'
    by_cases hlab : ∃ α ∈ i, ∃ S ∈ 𝒮, ZFSet.pair i (ZFSet.pair α S) ∈ L
    · obtain ⟨α, ha, S, hS, hlabel⟩ := hlab
      obtain ⟨e, heM, hae, hinj, _⟩ := hen α (ho.mem_trans ha hi')
      exact Or.inr ⟨α, ha, S, hS, hlabel, e, heM, hinj, assigned i hi' α ha S hS hlabel e heM hae⟩
    · exact Or.inl (ordinary i hi' fun α ha S hS h ↦ hlab ⟨α, ha, S, hS, h⟩)
  refine ⟨R, hr, ?_, ?_, I, hi, his, hI, ?_⟩
  · intro i hi'
    rcases classify i hi' with h | ⟨α, ha, S, _, _, e, heM, hinj, h⟩
    · exact Or.inl h
    · exact Or.inr ⟨α, ha, e, heM, hinj, S, h⟩
  · intro α ha
    obtain ⟨e, heM, hae, hinj, _⟩ := hen α ha
    refine ⟨e, heM, hinj, fun S hS ↦ ?_⟩
    obtain ⟨i, hi', hai, hlab⟩ := hsched α ha S hS
    exact ⟨i, hi', assigned i hi' α hai S hS hlab e heM hae⟩
  · intro i hi'
    rcases classify i (his hi') with h | ⟨α, ha, S, hS, hlab, e, _, _, h⟩
    · exact h
    · obtain rfl := hplain i hi' α ha S hS hlab
      intro p hp x hx
      have hsame : Agree ∅ p x := fun j hj ↦ (ZFSet.notMem_empty j hj).elim
      simpa only [Value, hsame, true_and, not_true_eq_false, false_and, or_false] using h p hp x hx

/-- The centre of a test matters only through the bits strictly before that
stage. This is the hypothesis needed by the compactness argument. -/
theorem Stages.triangular (h : Stages M κ R) (ho : κ.IsOrdinal) : Triangular M κ R := by
  intro i
  induction i using ZFSet.mem_wf.induction with
  | h i ih =>
    intro hi p hp q hq he x hx
    rcases h i hi with h₀ | ⟨α, ha, e, _, _, S, h₁⟩
    · exact (h₀ p hp x hx).trans (h₀ q hq x hx).symm
    rw [h₁ p hp x hx, h₁ q hq x hx]
    have hsame : Agree α p x ↔ Agree α q x := forall_congr' fun j ↦
      forall_congr' fun hj ↦ iff_congr (he j ((ho.mem hi).mem_trans hj ha)) Iff.rfl
    refine or_congr (and_congr hsame Iff.rfl) (and_congr (not_congr hsame)
      (exists_congr fun n ↦ and_congr Iff.rfl (first_congr fun j hj ↦ ?_)))
    have hji := (ho.mem hi).mem_trans hj ha
    exact iff_congr (ih j hji (ho.mem_trans hji hi) p hp q hq
      (fun k hk ↦ he k ((ho.mem hi).mem_trans hk hji)) x hx) (he j hji)

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end

end _Consolidated_001
