/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceColumn
public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceCodes
public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceListOrder
import TopologyByExample.Forcing.Constructible.Condensation

/-!
# A single formula for the two orders

In the block version of A. Dow's *Compact C-closed spaces need not be sequential*,
an end of a block runs a promise order on the bound from the schedule. At other
coordinates the order is end extension of lists. The test for an exit is a
parameter of the formula.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Iteration

open TopologyByExample.Forcing TransitiveModel

/-- A test may use the ground parameter, generic filter, block, exit and test height. -/
abbrev Test := Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop

/-- The same first-order definition works for all prefix extensions. -/
def Uniform (P : Test.{u}) : Prop :=
  ∀ c g b i j : ℕ, PureFormula fun T ρ ↦ P T (ρ c) (ρ g) (ρ b) (ρ i) (ρ j)

/-- The relation used by the promise order. -/
def tests (P : Test.{u}) (T : Set ZFSet.{u}) (O c G b : ZFSet.{u}) :=
  ZFSet.pairSep (P T c G b) O O

variable {P : Test.{u}} {V : Set ZFSet.{u}}
  {O c G b d i j : ZFSet.{u}}

/-- Reading the test relation as a predicate. -/
theorem tests_iff (hi : i ∈ O) (hj : j ∈ O) :
    ZFSet.pair i j ∈ tests P V O c G b ↔ P V c G b i j := by
  rw [tests, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, _, -, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact h'
  · exact fun h ↦ ⟨i, hi, j, hj, rfl, h⟩

/-- The full test relation is available in the prefix extension. -/
theorem tests_mem [TransitiveModel V] (hP : Uniform P)
    (ho : O ∈ V) (hc : c ∈ V) (hg : G ∈ V) (hb : b ∈ V) :
    tests P V O c G b ∈ V :=
  pairSep_mem (P := P V c G b)
    ((((hP 0 1 2 3 4).toDefinablePred.spec hc).spec hg).spec hb) ho ho

private theorem formula_tests (hP : Uniform P) (r o c g b : ℕ) :
    PureFormula fun T ρ ↦ ρ r = tests P T (ρ o) (ρ c) (ρ g) (ρ b) := by
  have hx := PureFormula.ball r (PureFormula.bex (o+1) (PureFormula.bex (o+2)
    ((PureDelta0.isPair 1 0 2).toPureFormula.and (hP (c+3) (g+3) (b+3) 1 0))))
  have hy := PureFormula.ball o (PureFormula.ball (o+1)
    ((hP (c+2) (g+2) (b+2) 1 0).imp (PureDelta0.pair_mem 1 0 (r+2)).toPureFormula))
  refine (hx.and hy).of_iff fun T _ ρ _ ↦ ?_
  constructor
  · rintro ⟨h, k⟩
    ext z
    rw [tests, ZFSet.mem_pairSep]
    constructor
    · exact h z
    · rintro ⟨i, hi, j, hj, rfl, hp⟩
      exact k i hi j hj hp
  · intro h
    refine ⟨fun z hz ↦ ?_, fun i hi j hj hp ↦ ?_⟩
    · rw [h] at hz
      exact ZFSet.mem_pairSep.mp hz
    change ZFSet.pair i j ∈ ρ r
    rw [h]
    exact ZFSet.mem_pairSep.mpr ⟨i, hi, j, hj, rfl, hp⟩

/-- A singleton in the second column of the request. -/
def Chosen (O σ G b d : ZFSet.{u}) : Prop :=
  d ∈ O ∧ ∀ x ∈ O, Column σ G b x 1 ↔ x = d

/-- The requested bound, with zero for a malformed name. -/
def Limit (O σ G b d : ZFSet.{u}) : Prop :=
  Chosen O σ G b d ∨ d = ∅ ∧ ¬∃ x ∈ O, Chosen O σ G b x

private theorem delta_chosen (o s g b d : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Chosen (ρ o) (ρ s) (ρ g) (ρ b) (ρ d) :=
  (PureDelta0.mem d o).and (PureDelta0.ball o
    ((delta_column (s+1) (g+1) (b+1) 0 1).iff (PureDelta0.eq 0 (d+1))))

/-- Bounded formula for the bound, including the default. -/
theorem delta_limit (o s g b d : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Limit (ρ o) (ρ s) (ρ g) (ρ b) (ρ d) :=
  (delta_chosen o s g b d).or ((PureDelta0.isEmpty d).and
    (PureDelta0.bex o (delta_chosen (o+1) (s+1) (g+1) (b+1) 0)).not)

/-- The limit defaults to zero, so the order is defined even on invalid requests. -/
theorem exists_limit {σ : ZFSet.{u}} (hz : (∅ : ZFSet.{u}) ∈ O) :
    ∃ d ∈ O, Limit O σ G b d := by
  by_cases h : ∃ d ∈ O, Chosen O σ G b d
  · obtain ⟨d, hd, hh⟩ := h
    exact ⟨_, hd, Or.inl hh⟩
  · exact ⟨_, hz, Or.inr ⟨rfl, h⟩⟩

/-- The limit is single valued in every prefix extension. -/
theorem Limit.unique {σ d' : ZFSet.{u}} (h : Limit O σ G b d) (h' : Limit O σ G b d') :
    d = d' := by
  rcases h with h | ⟨rfl, h⟩ <;> rcases h' with h' | ⟨rfl, h'⟩
  · exact (h'.2 _ h.1).mp ((h.2 _ h.1).mpr rfl)
  · exact (h' ⟨d, h.1, h⟩).elim
  · exact (h ⟨d', h'.1, h'⟩).elim
  · rfl

/-- Ground parameters, with a last field available for the test decoder. -/
def pack (O σ L E e A : ZFSet.{u}) :=
  ZFSet.pair O (ZFSet.pair σ (ZFSet.pair L (ZFSet.pair E (ZFSet.pair e A))))

/-- The current stage is the end of block b. -/
def Ending (L O α b : ZFSet.{u}) := ZFSet.pair (ZFSet.pair b O) α ∈ L

private theorem delta_ending (l o a b : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Ending (ρ l) (ρ o) (ρ a) (ρ b) := by
  refine (PureDelta0.bex_pair_mem l ((PureDelta0.isPair (b+2) (o+2) 1).and
    (PureDelta0.eq 0 (a+2)))).of_iff fun ρ ↦ ?_
  constructor
  · rintro ⟨x, y, h, hx, hy⟩
    simp only [envCons_zero, envCons_succ] at hx hy
    rw [hx, hy] at h
    exact h
  · exact fun h ↦ ⟨_, _, h, rfl, rfl⟩

/-- Interpret a comparison after unpacking the ground parameters. -/
def Policy (P : Test.{u}) (T : Set ZFSet.{u}) (O σ L E e c G α p q : ZFSet.{u}) :=
  ((¬∃ b ∈ T, Ending L O α b) ∧ Split.Longer e p q) ∨
    ∃ b ∈ T, Ending L O α b ∧ ∃ d ∈ O, Limit O σ G b d ∧
      ∃ t ∈ T, ZFSet.pair d t ∈ E ∧
        ∃ R ∈ T, R = tests P T O c G b ∧ Promise.Compare t R p q

private theorem formula_policy (hP : Uniform P) (o s l e' e c g a p q : ℕ) :
    PureFormula fun T ρ ↦ Policy P T (ρ o) (ρ s) (ρ l) (ρ e') (ρ e) (ρ c)
      (ρ g) (ρ a) (ρ p) (ρ q) := by
  have he := (delta_ending.{u} (l+1) (o+1) (a+1) 0).toPureFormula
  have hd := (delta_limit.{u} (o+2) (s+2) (g+2) 1 0).toPureFormula
  have ht := (PureDelta0.pair_mem.{u} 1 0 (e'+3)).toPureFormula
  have hr := formula_tests hP 0 (o+4) (c+4) (g+4) 3
  have hq := (Promise.delta_compare.{u} 1 0 (p+4) (q+4)).toPureFormula
  exact ((PureFormula.ex he).not.and (Split.delta_longer e p q).toPureFormula).or
    (PureFormula.ex (he.and (PureFormula.bex (o+1) (hd.and
      (PureFormula.ex (ht.and (PureFormula.ex (hr.and hq))))))))

/-- Comparison in the argument order of the dynamic book. -/
def policy (P : Test.{u}) (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :=
  ∃ p q, ρ 0 = ZFSet.pair p q ∧
    ∃ O w, ρ 3 = ZFSet.pair O w ∧ ∃ σ x, w = ZFSet.pair σ x ∧
      ∃ L y, x = ZFSet.pair L y ∧ ∃ E z, y = ZFSet.pair E z ∧
        ∃ e A, z = ZFSet.pair e A ∧ Policy P T O σ L E e (ρ 3) (ρ 1) (ρ 2) p q

/-- The full comparison is first order. -/
theorem pure_policy (hP : Uniform P) : PureFormula (policy P) :=
  PureFormula.bex_pair 0 (PureFormula.bex_pair 5 (PureFormula.bex_pair 0
    (PureFormula.bex_pair 0 (PureFormula.bex_pair 0 (PureFormula.bex_pair 0
      (formula_policy hP 9 7 5 3 1 15 13 14 11 10))))))

/-- Evaluation on a pair of codes and the packed data. -/
theorem policy_iff {T : Set ZFSet.{u}} {σ L E e A α p q : ZFSet.{u}} :
    policy P T (query (ZFSet.pair p q) G α (pack O σ L E e A)) ↔
      Policy P T O σ L E e (pack O σ L E e A) G α p q := by
  unfold policy
  change (∃ p' q', ZFSet.pair p q = ZFSet.pair p' q' ∧
    ∃ O' w, pack O σ L E e A = ZFSet.pair O' w ∧ ∃ σ' x, w = ZFSet.pair σ' x ∧
      ∃ L' y, x = ZFSet.pair L' y ∧ ∃ E' z, y = ZFSet.pair E' z ∧
        ∃ e' A', z = ZFSet.pair e' A' ∧
          Policy P T O' σ' L' E' e' (pack O σ L E e A) G α p' q') ↔ _
  simp only [pack, ZFSet.pair_inj, and_assoc, exists_and_left, exists_eq_left']

end TopologyByExample.OpenProblems.Resolved.Dow.Iteration
