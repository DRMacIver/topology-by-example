/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.SharpGraphs.PrimePieces
import TopologyByExample.Theorems.HomeomorphismPieces.CutPoint

/-!
# Two uniquely homogeneous graphs joined at infinity

We join a uniquely homogeneous graph of exponent two and one of exponent three at a new point. The
result is a connected metrizable space with three orbits: the two graphs and the new point, which
is not isolated. The homeomorphism group is the product of the two homeomorphism groups. So it is
an uncountable abelian group of exponent six.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.JoinedGraphs

open PrimePieces CutPoint FrontierMined

/-- There is a connected metrizable space with finitely many orbits, not all of them open, and with
an uncountable abelian torsion homeomorphism group. -/
theorem exists_space : ∃ (X : Type) (_ : MetricSpace X), PreconnectedSpace X ∧
    AbelianHomeomorphismGroup X ∧ TorsionHomeomorphismGroup X ∧ ¬CountableHomeomorphismGroup X ∧
    FinitelyManyOrbitsSpace X ∧ ¬HomogeneousSpace X ∧ ¬OpenOrbitsSpace X := by
  let pr (i : Bool) : ℕ := if i then 2 else 3
  have hpr (i : Bool) : (pr i).Prime := by
    cases i
    · exact Nat.prime_three
    · exact Nat.prime_two
  have hinj : Injective pr := by decide
  choose A mA hA using fun i ↦ exists_piece (pr i) (hpr i)
  have (i : Bool) := (hA i).conn
  have := (hA true).unc
  choose φ h0 hφ using fun i ↦ (hA i).height
  obtain ⟨X, _, o, e, hX, ho, he, hcov, hne, hf, hr⟩ := exists_join (fun i ↦ (hA i).noCut)
    (fun i j ⟨h⟩ ↦ hinj ((hA i).unique (hpr i) (hpr j) (hA j) h)) φ h0 hφ
  have hmove (i : Bool) (x y : A i) : ∃ f : X ≃ₜ X, f (e i x) = e i y := by
    obtain ⟨g, hg, -⟩ := (hA i).uh.out x y
    obtain ⟨f, hf⟩ := hr (Function.update (fun _ ↦ .refl _) i g)
    exact ⟨f, by rw [hf, Function.update_self, hg]⟩
  have horb : {y : X | ∃ h : X ≃ₜ X, h o = y} = {o} := by
    ext y
    exact ⟨fun ⟨h, hh⟩ ↦ hh.symm.trans (hf h).1, fun h ↦ ⟨.refl _, h.symm⟩⟩
  refine ⟨X, inferInstance, hX, ⟨fun f g ↦ ?_⟩, ⟨fun f ↦ ⟨6, by norm_num, funext fun x ↦ ?_⟩⟩,
    fun h ↦ ?_, ⟨?_⟩, fun h ↦ ?_, fun h ↦ ho (horb ▸ h.out o)⟩
  · obtain ⟨hfo, r, hr⟩ := hf f
    obtain ⟨hgo, s, hs⟩ := hf g
    ext x
    change g (f x) = f (g x)
    rcases hcov x with rfl | ⟨i, y, rfl⟩
    · rw [hfo, hgo, hfo]
    · rw [hr, hs, hs, hr]
      exact congrArg (e i) (DFunLike.congr_fun ((hA i).abel.out (r i) (s i)) y)
  · obtain ⟨hfo, r, hr⟩ := hf f
    rcases hcov x with rfl | ⟨i, y, rfl⟩
    · exact iterate_fixed hfo 6
    · have h1 : ∀ n, f^[n] (e i y) = e i ((r i)^[n] y) := fun n ↦ by
        induction n with
        | zero => rfl
        | succ n ih => rw [iterate_succ_apply', iterate_succ_apply', ih, hr]
      have h2 : ((r i : A i → A i)^[6]) = id := by
        obtain ⟨m, hm⟩ : pr i ∣ 6 := by
          cases i
          · exact ⟨2, rfl⟩
          · exact ⟨3, rfl⟩
        rw [hm, iterate_mul, (hA i).exponent, iterate_id]
      rw [h1, h2]
      rfl
  · have := h.out
    obtain ⟨x₀⟩ : Nonempty (A true) := inferInstance
    choose f hf using hmove true x₀
    refine not_countable (α := A true) (Injective.countable (f := f) fun y z hyz ↦ ?_)
    exact he true ((hf y).symm.trans ((DFunLike.congr_fun hyz _).trans (hf z)))
  · refine Finite.of_surjective (fun b : Option Bool ↦ (⟦b.elim o fun i ↦
      e i (Classical.arbitrary _)⟧ : Quotient (homeoOrbitSetoid X))) ?_
    refine Quotient.ind fun x ↦ ?_
    rcases hcov x with rfl | ⟨i, y, rfl⟩
    · exact ⟨none, rfl⟩
    · obtain ⟨f, hf⟩ := hmove i (Classical.arbitrary _) y
      exact ⟨some i, Quotient.sound ⟨f, hf⟩⟩
  · obtain ⟨f, hf'⟩ := h.out o (e true (Classical.arbitrary _))
    exact hne _ _ (hf'.symm.trans (hf f).1)

/-- **TBE-OP-11515**: some connected Hausdorff space has finitely many, but at least two, orbits,
and its homeomorphism group is abelian and uncountable. -/
theorem op11515 : HomeomorphismObstructionRowMUA11515 := by
  obtain ⟨X, _, hX, ha, ht, hc, hf, hh, ho⟩ := exists_space
  exact ⟨X, inferInstance, inferInstance, hc, ha, hh, hf, inferInstance, hX⟩

/-- **TBE-OP-11516**: some connected Hausdorff space has finitely many, but at least two, orbits,
and its homeomorphism group is torsion and uncountable. -/
theorem op11516 : HomeomorphismObstructionRowMUA11516 := by
  obtain ⟨X, _, hX, ha, ht, hc, hf, hh, ho⟩ := exists_space
  exact ⟨X, inferInstance, inferInstance, hc, ht, hh, hf, inferInstance, hX⟩

/-- **TBE-OP-11519**: some metrizable space has finitely many orbits, which are not all open, and
its homeomorphism group is torsion. -/
theorem op11519 : HomeomorphismObstructionRowMUA11519 := by
  obtain ⟨X, _, hX, ha, ht, hc, hf, hh, ho⟩ := exists_space
  exact ⟨X, inferInstance, inferInstance, ht, hf, ho, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.JoinedGraphs
