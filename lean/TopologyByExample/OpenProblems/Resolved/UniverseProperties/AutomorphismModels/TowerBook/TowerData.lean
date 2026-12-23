/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.TowerBook.RunModel

/-!
# The formula for the iterands at the limit stages

A stage of an iteration is described by its generic set `s` and its ordinal `α`. The data for a
tower at this stage are a cofinal sequence of earlier stages, the tables of these stages, the
function given by the guess for `α`, and a tower along the earlier stages for this function. At a
stage with such data the iterand is equivalent to the poset of one of these towers; at a stage
without such data it is a fixed relation. This is expressed by one formula with parameters in the
ground model (`exists_iterand_formula`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller

/-- The parameters of the formula for the iterands. -/
structure Params where
  /-- The first uncountable cardinal of the ground model. -/
  O : ZFSet.{u}
  /-- The product of `O` and `ω`. -/
  D : ZFSet.{u}
  /-- The pairs of a stage and a cofinal sequence. -/
  S : ZFSet.{u}
  /-- The pairs of a stage and a name with supports in it of a subset of `ω`. -/
  Q : ZFSet.{u}
  /-- The pairs of a stage and a name with supports in it of a subset of `D`. -/
  Q' : ZFSet.{u}
  /-- The sequence of guesses. -/
  g : ZFSet.{u}
  /-- The set of all `((i, n), t)` such that `t` forces `n` into the real with number `i`. -/
  E : ZFSet.{u}
  /-- The relation used at stages without data for a tower. -/
  R₀ : ZFSet.{u}

/-- The parameters belong to the model. -/
structure Params.In (M : Set ZFSet.{u}) (P : Params.{u}) : Prop where
  O : P.O ∈ M
  D : P.D ∈ M
  S : P.S ∈ M
  Q : P.Q ∈ M
  Q' : P.Q' ∈ M
  g : P.g ∈ M
  E : P.E ∈ M
  R₀ : P.R₀ ∈ M

/-- The set `C` is the table of the subsets of `D` given by names in `Q` for the stages of the
sequence `m`. -/
@[expose] def TableIn (W : Set ZFSet.{u}) (O D Q s m C : ZFSet.{u}) : Prop :=
  ∀ ε ∈ O, ∀ x ∈ W, ZFSet.pair ε x ∈ C ↔ (∀ k ∈ x, k ∈ D) ∧ ∃ ν ∈ W, ZFSet.pair ε ν ∈ m ∧
    ∃ τ ∈ W, ZFSet.pair ν τ ∈ Q ∧ ∀ k ∈ D, k ∈ x ↔ ∃ v ∈ W, ZFSet.pair k v ∈ τ ∧ ∃ t ∈ v, t ∈ s

/-- The table `C` leaves out Cohen reals over all stages. -/
@[expose] def CohenIn (W : Set ZFSet.{u}) (O C : ZFSet.{u}) : Prop :=
  ∀ ε ∈ O, ∃ x : Set ℕ, FilterMiller.Real W x ∧ ∀ D : Set (ℕ × Finset ℕ), FilterMiller.Real W D →
    ZFSet.pair ε (st D) ∈ C → (∀ s : ℕ × Finset ℕ, ∃ s' : ℕ × Finset ℕ, s' ∈ D ∧ s.1 ≤ s'.1 ∧
      ∀ i : ℕ, i < s.1 → (i ∈ s'.2 ↔ i ∈ s.2)) →
        ∃ s : ℕ × Finset ℕ, s ∈ D ∧ ∀ i : ℕ, i < s.1 → (i ∈ x ↔ i ∈ s.2)

/-- The set `x` is the real with number `i`. -/
@[expose] def RealIn (W : Set ZFSet.{u}) (E s i x : ZFSet.{u}) : Prop :=
  ∀ n ∈ (ZFSet.omega : ZFSet.{u}), n ∈ x ↔ ∃ t ∈ s, ∃ p ∈ W, p = ZFSet.pair i n ∧
    ZFSet.pair p t ∈ E

/-- The set `F` is the function on the subsets of `ω` given by the guess for `α`. -/
@[expose] def GuessIn (W : Set ZFSet.{u}) (E g s α F : ZFSet.{u}) : Prop :=
  (∀ z ∈ W, z ∈ F ↔ ∃ x ∈ W, ∃ y ∈ W, z = ZFSet.pair x y ∧
    (∀ k ∈ x, k ∈ (ZFSet.omega : ZFSet.{u})) ∧ (∀ k ∈ y, k ∈ (ZFSet.omega : ZFSet.{u})) ∧
      ∃ i ∈ α, ∃ j ∈ α, (∃ h ∈ W, ZFSet.pair α h ∈ g ∧ ZFSet.pair i j ∈ h) ∧
        RealIn W E s i x ∧ RealIn W E s j y) ∧
  ∀ x ∈ W, (∀ k ∈ x, k ∈ (ZFSet.omega : ZFSet.{u})) → ∃ y ∈ W, ZFSet.pair x y ∈ F ∧
    ∀ y' ∈ W, ZFSet.pair x y' ∈ F → y' = y

/-- Data for a tower at the stage `α` with the generic set `s`. -/
structure TowerData (W : Set ZFSet.{u}) (P : Params.{u}) (s α m C C' F f u : ZFSet.{u}) :
    Prop where
  seq : ZFSet.pair α m ∈ P.S
  table : TableIn W P.O ZFSet.omega P.Q s m C
  table' : TableIn W P.O P.D P.Q' s m C'
  cohen : CohenIn W P.O C
  guess : GuessIn W P.E P.g s α F
  closed : ∀ ε ∈ P.O, ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair ε x ∈ C → ZFSet.pair x y ∈ F →
    ZFSet.pair ε y ∈ C
  run : RunData W P.O C C' F f u

/-- The preorder `R` of `O` is equivalent by `π` to the poset of the tower given by `u`, and `∅` is
a largest element. -/
structure RelData (O R u π : ZFSet.{u}) : Prop where
  top : ∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ R
  total : ∀ p ∈ O, ∃ ξ ∈ O, ∃ i : Idx, ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ π
  surj : ∀ ξ ∈ O, ∀ i : Idx, ∃ p ∈ O, ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ π
  uniq : ∀ p ∈ O, ∀ ξ ∈ O, ∀ ζ ∈ O, ∀ i k : Idx, ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ π →
    ZFSet.pair p (ZFSet.pair ζ (en k)) ∈ π → ξ = ζ ∧ i = k
  le_iff : ∀ p ∈ O, ∀ q ∈ O, ∀ ξ ∈ O, ∀ ζ ∈ O, ∀ i k : Idx,
    ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ π → ZFSet.pair q (ZFSet.pair ζ (en k)) ∈ π →
      (ZFSet.pair q p ∈ R ↔ Extends (cond (stream (copies (rowOf u ζ))) k)
        (cond (stream (copies (rowOf u ξ))) i))

/-- The relation `R` is the iterand of the stage `α`. -/
@[expose] def Iterand (W : Set ZFSet.{u}) (P : Params.{u}) (R s α : ZFSet.{u}) : Prop :=
  (∃ m ∈ W, ∃ C ∈ W, ∃ C' ∈ W, ∃ F ∈ W, ∃ f ∈ W, ∃ u ∈ W, TowerData W P s α m C C' F f u ∧
    ∃ π ∈ W, RelData P.O R u π) ∨
  ((¬ ∃ m ∈ W, ∃ C ∈ W, ∃ C' ∈ W, ∃ F ∈ W, ∃ f ∈ W, ∃ u ∈ W, TowerData W P s α m C C' F f u) ∧
    R = P.R₀)

namespace Unif

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem pair_const {c : ZFSet.{u}} (hc : c ∈ M) (i j : ℕ) :
    UPred M (fun _ ρ ↦ ZFSet.pair (ρ i) (ρ j) ∈ c) :=
  ((pair_mem_def (i + 1) (j + 1) 0).spec hc).of_iff fun _ _ _ _ _ ↦ Iff.rfl

theorem isPair_def (i j k : ℕ) : UPred M (fun _ ρ ↦ ρ k = ZFSet.pair (ρ i) (ρ j)) :=
  .of_pure nonempty (PureDelta0.isPair i j k).toPureFormula

theorem tableIn_def {O D Q : ZFSet.{u}} (hO : O ∈ M) (hD : D ∈ M) (hQ : Q ∈ M) (s m C : ℕ) :
    UPred M (fun N ρ ↦ TableIn N O D Q (ρ s) (ρ m) (ρ C)) := by
  have hne := nonempty (M := M)
  exact .ball_const hO (.all (.iff (pair_mem_def 1 0 (C + 2)) (.and (.ball hne 0 (.mem_const hD 0))
    (.ex (.and (pair_mem_def 2 0 (m + 3)) (.ex (.and (pair_const hQ 1 0) (.ball_const hD (.iff
      (.mem hne 0 3) (.ex (.and (pair_mem_def 1 0 2)
        (.bex hne 0 (.mem hne 0 (s + 7))))))))))))))

theorem cohenIn_def {O : ZFSet.{u}} (hO : O ∈ M) (C : ℕ) :
    UPred M (fun N ρ ↦ CohenIn N O (ρ C)) :=
  .ball_const hO (ex_real (all_real (.imp (pair_st (.var 0) 2 (C + 3)) (.imp
    (all_coded (ex_coded (.and (Term.mem (.var 0) (.var 2)) (.and
      (Term.le (.fst (.var 1)) (.fst (.var 0))) (all_coded (.imp (Term.lt (.var 0) (.fst (.var 2)))
        (.iff (Term.finMem (.var 0) (.snd (.var 1))) (Term.finMem (.var 0) (.snd (.var 2))))))))))
    (ex_coded (.and (Term.mem (.var 0) (.var 1)) (all_coded (.imp
      (Term.lt (.var 0) (.fst (.var 1))) (.iff (Term.mem (.var 0) (.var 3))
        (Term.finMem (.var 0) (.snd (.var 1))))))))))))

theorem realIn_def {E : ZFSet.{u}} (hE : E ∈ M) (s i x : ℕ) :
    UPred M (fun N ρ ↦ RealIn N E (ρ s) (ρ i) (ρ x)) := by
  have hne := nonempty (M := M)
  exact .ball_const omega_mem (.iff (.mem hne 0 (x + 1)) (.bex hne (s + 1) (.ex (.and
    (isPair_def (i + 3) 2 0) (pair_const hE 0 1)))))

theorem subset_omega_def (i : ℕ) :
    UPred M (fun _ ρ ↦ ∀ k ∈ ρ i, k ∈ (ZFSet.omega : ZFSet.{u})) :=
  .ball nonempty i (.mem_const omega_mem 0)

theorem guessIn_def {E g : ZFSet.{u}} (hE : E ∈ M) (hg : g ∈ M) (s α F : ℕ) :
    UPred M (fun N ρ ↦ GuessIn N E g (ρ s) (ρ α) (ρ F)) := by
  have hne := nonempty (M := M)
  refine .and (.all (.iff (.mem hne 0 (F + 1)) (.ex (.ex (.and (isPair_def 1 0 2) (.and
    (subset_omega_def 1) (.and (subset_omega_def 0) (.bex hne (α + 3) (.bex hne (α + 4)
      (.and (.ex (.and (pair_const hg (α + 6) 0) (pair_mem_def 2 1 0)))
        (.and (realIn_def hE (s + 5) 1 3) (realIn_def hE (s + 5) 0 2)))))))))))) ?_
  exact .all (.imp (subset_omega_def 0) (.ex (.and (pair_mem_def 1 0 (F + 2)) (.all (.imp
    (pair_mem_def 2 0 (F + 3)) (.eq hne 0 1))))))

/-- The variables are `u`, `f`, `F`, `C'`, `C`, `m`, `s`, `α`. -/
theorem towerData_def {P : Params.{u}} (hP : P.In M) (s α : ℕ) :
    UPred M (fun N ρ ↦ TowerData N P (ρ s) (ρ α) (ρ 5) (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0)) := by
  have h1 : UPred M (fun N ρ ↦ ∀ ε ∈ P.O, ∀ x ∈ N, ∀ y ∈ N, ZFSet.pair ε x ∈ ρ 4 →
      ZFSet.pair x y ∈ ρ 2 → ZFSet.pair ε y ∈ ρ 4) :=
    .ball_const hP.O (.all (.all (.imp (pair_mem_def 2 1 7) (.imp (pair_mem_def 1 0 5)
      (pair_mem_def 2 0 7)))))
  refine ((pair_const hP.S α 5).and ((tableIn_def hP.O omega_mem hP.Q s 5 4).and
    ((tableIn_def hP.O hP.D hP.Q' s 5 3).and ((cohenIn_def hP.O 4).and
      ((guessIn_def hP.E hP.g s α 2).and (h1.and (runData_def hP.O 4 3 2 1 0))))))).of_iff
        fun N _ _ ρ _ ↦ ?_
  exact ⟨fun ⟨h0, h1, h2, h3, h4, h5, h6⟩ ↦ ⟨h0, h1, h2, h3, h4, h5, h6⟩,
    fun h ↦ ⟨h.seq, h.table, h.table', h.cohen, h.guess, h.closed, h.run⟩⟩

theorem pair_pair_en {α : Type} [Coded α] {t : UFun α} (ht : Term M t) (i j k : ℕ) :
    UPred M (fun N ρ ↦ ZFSet.pair (ρ i) (ZFSet.pair (ρ j) (en (t N ρ))) ∈ ρ k) := by
  have h : UPred M (fun N ρ ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}), de α x = t N ρ ∧
      ∃ q ∈ N, q = ZFSet.pair (ρ j) x ∧ ZFSet.pair (ρ i) q ∈ ρ k) :=
    .bex_const omega_mem (.and ht (.ex (.and (isPair_def (j + 2) 1 0)
      (pair_mem_def (i + 2) 0 (k + 2)))))
  refine h.of_iff fun N _ _ ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, en_mem_omega _, de_en _, _,
    pair_mem (hρ j) (trans omega_mem (en_mem_omega _)), rfl, h⟩⟩
  rintro ⟨x, hx, h1, q, -, rfl, h2⟩
  rwa [← h1, en_de hx]

theorem relData_def {O : ZFSet.{u}} (hO : O ∈ M) (R u π : ℕ) :
    UPred M (fun _ ρ ↦ RelData O (ρ R) (ρ u) (ρ π)) := by
  have h1 : UPred M (fun _ ρ ↦ ∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ ρ R) :=
    .ball_const hO (((pair_mem_def 1 0 (R + 2)).spec (empty_mem M)).of_iff
      fun _ _ _ _ _ ↦ Iff.rfl)
  have h2 : UPred M (fun _ ρ ↦ ∀ p ∈ O, ∃ ξ ∈ O, ∃ i : Idx,
      ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ ρ π) :=
    .ball_const hO (.bex_const hO (ex_coded (pair_pair_en (.var 0) 2 1 (π + 3))))
  have h3 : UPred M (fun _ ρ ↦ ∀ ξ ∈ O, ∀ i : Idx, ∃ p ∈ O,
      ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ ρ π) :=
    .ball_const hO (all_coded (.bex_const hO (pair_pair_en (.var 1) 0 2 (π + 3))))
  have h4 : UPred M (fun _ ρ ↦ ∀ p ∈ O, ∀ q ∈ O, ∀ ξ ∈ O, ∀ ζ ∈ O, ∀ i k : Idx,
      ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ ρ π → ZFSet.pair q (ZFSet.pair ζ (en k)) ∈ ρ π →
        (ZFSet.pair q p ∈ ρ R ↔ Extends (cond (stream (copies (rowOf (ρ u) ζ))) k)
          (cond (stream (copies (rowOf (ρ u) ξ))) i))) :=
    .ball_const hO (.ball_const hO (.ball_const hO (.ball_const hO (all_coded (all_coded
      (.imp (pair_pair_en (.var 1) 5 3 (π + 6)) (.imp (pair_pair_en (.var 0) 4 2 (π + 6))
        (.iff (pair_mem_def 4 5 (R + 6))
          (cond_extends (copies_sterm (rowOf_sterm (u + 6) 2)) (.var 0)
            (copies_sterm (rowOf_sterm (u + 6) 3)) (.var 1))))))))))
  have h5 : UPred M (fun _ ρ ↦ ∀ p ∈ O, ∀ ξ ∈ O, ∀ ζ ∈ O, ∀ i k : Idx,
      ZFSet.pair p (ZFSet.pair ξ (en i)) ∈ ρ π → ZFSet.pair p (ZFSet.pair ζ (en k)) ∈ ρ π →
        ξ = ζ ∧ i = k) :=
    .ball_const hO (.ball_const hO (.ball_const hO (all_coded (all_coded
      (.imp (pair_pair_en (.var 1) 4 3 (π + 5)) (.imp (pair_pair_en (.var 0) 4 2 (π + 5))
        (.and (.eq nonempty 3 2) (Term.eq (.var 1) (.var 0)))))))))
  refine (h1.and (h2.and (h3.and (h5.and h4)))).of_iff fun N _ _ ρ _ ↦ ?_
  exact ⟨fun ⟨h1, h2, h3, h5, h4⟩ ↦ ⟨h1, h2, h3, h5, h4⟩,
    fun h ↦ ⟨h.top, h.total, h.surj, h.uniq, h.le_iff⟩⟩

/-- **The formula for the iterands.** The variables are `R`, `s`, `α`. -/
theorem iterand_def {P : Params.{u}} (hP : P.In M) (R s α : ℕ) :
    UPred M (fun N ρ ↦ Iterand N P (ρ R) (ρ s) (ρ α)) :=
  .or (.ex (.ex (.ex (.ex (.ex (.ex (.and (towerData_def hP (s + 6) (α + 6))
    (.ex (relData_def hP.O (R + 7) 1 0)))))))))
    (.and (.not (.ex (.ex (.ex (.ex (.ex (.ex (towerData_def hP (s + 6) (α + 6)))))))))
      (.eq_const hP.R₀ R))

end Unif

end TopologyByExample.TrivialAutomorphisms
