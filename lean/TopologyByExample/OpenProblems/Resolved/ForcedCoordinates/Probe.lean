/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ForcedCoordinates.Narrow
import Mathlib.GroupTheory.Perm.Support
import Mathlib.Tactic

/-!
# The observations are continuous in every Hausdorff group topology

Two overlapping transpositions in a single fiber do not commute. If
conjugating the first by a group element moves that fiber off itself,
the permutations commute. Noncommutation is open, so the stabilizer
of each fiber is a neighborhood of the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.ForcedCoordinates

open Equiv

/-- Exchange two labels over zero at just one index. -/
def probe (i : OmegaOne) (a b : Fin 3) : G := by
  classical
  let t : Perm (Z i) := swap (0, a) (0, b)
  let f : ∀ j, Perm (Z j) := Pi.mulSingle i t
  refine (⟨f, 0, fun j z ↦ ?_⟩, 1)
  rw [map_zero, zero_add]
  by_cases h : j = i
  · subst j
    simp only [f, Pi.mulSingle_eq_same, t, swap_apply_def]
    split
    · next he => rw [he]
    split
    · next he => rw [he]
    rfl
  rw [show f j = 1 from Pi.mulSingle_eq_of_ne h _]
  rfl

theorem probe_here (i : OmegaOne) (a b : Fin 3) :
    move i (probe i a b) = swap (0, a) (0, b) := by
  classical
  exact Pi.mulSingle_eq_same _ _

theorem probe_elsewhere {i j : OmegaOne} (h : j ≠ i) (a b : Fin 3) :
    move j (probe i a b) = 1 := by
  classical
  exact Pi.mulSingle_eq_of_ne h _

theorem probe_overlap (i : OmegaOne) :
    ¬ Commute (probe i 0 1) (probe i 1 2) := by
  intro h
  have he := congrArg (move i) h.eq
  rw [map_mul, map_mul, probe_here, probe_here] at he
  have := DFunLike.congr_fun he (0, 0)
  simp [Perm.mul_apply, swap_apply_def] at this

theorem probe_disjoint (g : G) (i : OmegaOne) (h : readAt i (word g) ≠ 0) :
    Commute (g * probe i 0 1 * g⁻¹) (probe i 1 2) := by
  change _ * _ = _ * _
  apply Prod.ext
  · apply Subtype.ext
    funext j
    change move j (_ * _) = move j (_ * _)
    simp only [map_mul, map_inv]
    by_cases e : j = i
    · subst j
      rw [probe_here, probe_here]
      apply Perm.Disjoint.commute
      intro z
      by_cases hz : z.1 = 0
      · left
        let y := (move i g)⁻¹ z
        have hy : y.1 ≠ 0 := by
          intro hy
          have ht : (move i g y).1 = readAt i (word g) + y.1 := acts g i _
          rw [hy, add_zero] at ht
          exact h (ht.symm.trans (by simpa [y] using hz))
        have hs : swap ((0, 0) : Z i) (0, 1) y = y := swap_apply_of_ne_of_ne
          (fun e ↦ hy (congrArg Prod.fst e)) (fun e ↦ hy (congrArg Prod.fst e))
        rw [Perm.mul_apply, Perm.mul_apply, hs]
        simp [y]
      exact Or.inr (swap_apply_of_ne_of_ne
        (fun e ↦ hz (congrArg Prod.fst e)) (fun e ↦ hz (congrArg Prod.fst e)))
    rw [probe_elsewhere e, probe_elsewhere e]
    simp
  simp [probe]

theorem readAt_locally (t : TopologicalSpace G) [@IsTopologicalGroup G t _] [@T2Space G t]
    (g : G) (i : OmegaOne) : ∀ᶠ h in @nhds G t g, readAt i (word h) = readAt i (word g) := by
  let := t
  let A (x : G) := g⁻¹ * x * probe i 0 1 * (g⁻¹ * x)⁻¹
  let B := probe i 1 2
  have ho : IsOpen {x : G | A x * B ≠ B * A x} :=
    isOpen_ne_fun (by unfold A; fun_prop) (by unfold A; fun_prop)
  have hg : A g * B ≠ B * A g := by
    simpa [A, B] using show probe i 0 1 * B ≠ B * probe i 0 1 from probe_overlap i
  filter_upwards [ho.mem_nhds hg] with x hx
  have he : readAt i (word (g⁻¹ * x)) = 0 :=
    by_contradiction fun hn ↦ hx (probe_disjoint _ i hn).eq
  have h' := word_mul g (g⁻¹ * x) i
  simpa [he] using h'

end TopologyByExample.OpenProblems.Resolved.ForcedCoordinates
