/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceVote
import TopologyByExample.Forcing.Constructible.Condensation

/-!
# Defining the exit tests in all prefix extensions

For the list formulation of A. Dow's *Compact C-closed spaces need not be sequential*,
we define the branch and the pass relation in the language of sets. The test in
the iteration and that in the final extension use the same recursion.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Vote

open TopologyByExample.Forcing TransitiveModel Iteration

/-- Exit i passes level j if the recursion omits j from the mismatch set. -/
def Pass (T : Set ZFSet.{u}) (O σ L e A G r i j : ZFSet.{u}) :=
  ∃ Y ∈ T, Bits.Solves (step σ L e A G r i) O Y ∧ j ∉ Y

/-- The branch at a request, read as a set of ordinals. -/
def path (O σ G b : ZFSet.{u}) := ZFSet.sep (fun x ↦ Column σ G b x 0) O

/-- The actual test for the order formula. -/
def test : Test.{u} := fun T c G b i j ↦
  ∃ O w, c = ZFSet.pair O w ∧ ∃ σ x, w = ZFSet.pair σ x ∧
    ∃ L y, x = ZFSet.pair L y ∧ ∃ E z, y = ZFSet.pair E z ∧
      ∃ e A, z = ZFSet.pair e A ∧ ∃ r ∈ T, r = path O σ G b ∧ Pass T O σ L e A G r i j

variable {V : Set ZFSet.{u}} {O σ L e E A G b i j r : ZFSet.{u}}

/-- The pass relation is first order. -/
theorem formula_pass (o σ l e a g r i j : ℕ) :
    PureFormula fun T ρ ↦ Pass T (ρ o) (ρ σ) (ρ l) (ρ e) (ρ a) (ρ g) (ρ r) (ρ i) (ρ j) :=
  PureFormula.ex ((PureDelta0.ball (o+1) ((PureDelta0.mem 0 1).iff
    (delta_step (σ+2) (l+2) (e+2) (a+2) (g+2) (r+2) (i+2) 0 1))).and
      (PureDelta0.mem (j+1) 0).not).toPureFormula

/-- A bounded formula for the scheduled branch. -/
theorem delta_path (r o s g b : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ r = path (ρ o) (ρ s) (ρ g) (ρ b) := by
  refine ((PureDelta0.subset r o).and (PureDelta0.ball o ((PureDelta0.mem 0 (r+1)).iff
    (delta_column (s+1) (g+1) (b+1) 0 0)))).of_iff fun ρ ↦ ?_
  constructor
  · rintro ⟨hs, h⟩
    ext x
    rw [path, ZFSet.mem_sep]
    exact ⟨fun hx ↦ ⟨hs hx, (h x (hs hx)).mp hx⟩, fun ⟨hx, hc⟩ ↦ (h x hx).mpr hc⟩
  · intro h
    refine ⟨h.symm ▸ (show path (ρ o) (ρ s) (ρ g) (ρ b) ⊆ ρ o from
      fun _ hx ↦ (ZFSet.mem_sep.mp hx).1), fun x hx ↦ ?_⟩
    change x ∈ ρ r ↔ Column (ρ s) (ρ g) (ρ b) x 0
    rw [h, path, ZFSet.mem_sep, and_iff_right hx]

/-- This is an admissible test for the dynamic book. -/
theorem uniform : Uniform test.{u} := by
  intro c g b i j
  exact PureFormula.bex_pair c (PureFormula.bex_pair 0 (PureFormula.bex_pair 0
    (PureFormula.bex_pair 0 (PureFormula.bex_pair 0 (PureFormula.ex
      ((delta_path 0 10 8 (g+11) (b+11)).toPureFormula.and
        (formula_pass 10 8 6 2 1 (g+11) 0 (i+11) (j+11))))))))

/-- The branch read from a request is internal. -/
theorem path_mem [TransitiveModel V] (ho : O ∈ V) (hs : σ ∈ V) (hg : G ∈ V) (hb : b ∈ V) :
    path O σ G b ∈ V :=
  sep_mem_of_definable (P := fun x ↦ Column σ G b x 0)
    ((delta_column 1 2 3 0 0).toDefinable1 (M := V) [σ, G, b] (by simp [hs, hg, hb])) ho

/-- The test reduces to the pass relation on the scheduled branch. -/
theorem test_iff [TransitiveModel V] (ho : O ∈ V) (hs : σ ∈ V) (hg : G ∈ V) (hb : b ∈ V) :
    test V (pack O σ L E e A) G b i j ↔ Pass V O σ L e A G (path O σ G b) i j := by
  have hm := path_mem ho hs hg hb
  simp only [test, pack, ZFSet.pair_inj, and_assoc, exists_and_left, exists_eq_left']
  exact ⟨fun ⟨_, _, h, hp⟩ ↦ h ▸ hp, fun hp ↦ ⟨_, hm, rfl, hp⟩⟩

/-- A full set of mismatch bits belongs to each model containing the inputs. -/
theorem solution [TransitiveModel V] (h : ZFSet.IsOrdinal O) (ho : O ∈ V) (hs : σ ∈ V)
    (hl : L ∈ V) (he : e ∈ V) (ha : A ∈ V) (hg : G ∈ V) (hr : r ∈ V) (hi : i ∈ V) :
    ∃ Y ∈ V, Y ⊆ O ∧ Bits.Solves (step σ L e A G r i) O Y := by
  apply Bits.solve h ho earlier
  exact (delta_step 2 3 4 5 6 7 8 0 1).toDefinable2 (M := V) [σ, L, e, A, G, r, i]
    (by simp [hs, hl, he, ha, hg, hr, hi])

/-- No exit passes the test at its own level. -/
theorem fails_self (hi : i ∈ O) : ¬Pass V O σ L e A G r i i := by
  rintro ⟨Y, -, hy, hf⟩
  exact hf ((hy i hi).mpr (Or.inl rfl))

/-- Once a mismatch set is available the test can be evaluated on it. -/
theorem pass_iff {Y : ZFSet.{u}} (ho : ZFSet.IsOrdinal O) (hj : j ∈ O)
    (hm : Y ∈ V) (hy : Bits.Solves (step σ L e A G r i) O Y) :
    Pass V O σ L e A G r i j ↔ j ∉ Y := by
  constructor
  · rintro ⟨Z, -, hz, h⟩
    exact mt (Bits.agrees ho earlier hy hz (fun _ _ ↦ Iff.rfl) j hj).mp h
  · exact fun h ↦ ⟨_, hm, hy, h⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Vote
