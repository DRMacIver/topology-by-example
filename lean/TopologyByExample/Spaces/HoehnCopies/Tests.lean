/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Chart
public import TopologyByExample.Spaces.Hoehn.Fold
import Mathlib.Order.Filter.Finite
import Mathlib.Tactic.Linarith

/-!
# Keeping earlier projections apart

At each stage we can read the distances of all earlier projections from
the pair of points on the current star. Compactness gives a single
positive tolerance in the plane that controls all these distances and
also separates the finitely many drawings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn Filter

/-- Prefixes at level `n` of the binary tree. -/
abbrev Code (n : ℕ) := Fin n → Bool

/-- The initial segment of an infinite address. -/
def address (n : ℕ) (c : ℕ → Bool) : Code n := fun i ↦ c i.val

variable {n : ℕ}

/-- Drop the last entry. -/
def parent (a : Code (n + 1)) : Code n := fun i ↦ a i.castSucc

/-- Read the last entry. -/
def bit (a : Code (n + 1)) := a (Fin.last n)

theorem code_eq {a b : Code (n + 1)} (h : parent a = parent b) (g : bit a = bit b) :
    a = b := by
  funext i
  refine Fin.lastCases ?_ (fun j ↦ ?_) i
  · exact g
  · exact congrFun h j

/-- Desired accuracy for projections at level `n`. -/
def mesh (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

theorem mesh_pos (n : ℕ) : 0 < mesh n := by unfold mesh; positivity

theorem mesh_small {ε : ℝ} (h : 0 < ε) : ∃ N : ℕ, ∀ n ≥ N, 3 * mesh n < ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt (3 / ε)
  refine ⟨N, fun n hn ↦ ?_⟩
  have h' : (N : ℝ) ≤ n := by exact_mod_cast hn
  rw [mesh, ← mul_div_assoc, div_lt_iff₀ (by positivity)]
  nlinarith [(div_lt_iff₀ h).mp hN]

/-- A continuous upper bound on distances that vanishes on the diagonal. -/
structure Test where
  /-- Bound assigned to a pair of points. -/
  fn : T × T → ℝ
  /-- Continuity of this bound. -/
  cont : Continuous fn
  /-- The diagonal is sent to zero. -/
  diag : ∀ x, fn (x, x) = 0
  /-- The bound includes the present distance. -/
  bound : ∀ x y, dist x y ≤ fn (x, y)

/-- At the root we test only the distance on the star. -/
def Test.start : Test :=
  ⟨fun z ↦ dist z.1 z.2, continuous_fst.dist continuous_snd, dist_self, fun _ _ ↦ le_rfl⟩

/-- Carry the old test forward along a fold and include the new distance. -/
def Test.step (Q : Test) (k : ℕ) : Test where
  fn z := max (dist z.1 z.2) (Q.fn (fold k z.1, fold k z.2))
  cont := (continuous_fst.dist continuous_snd).max (Q.cont.comp
    (((continuous_fold k).comp continuous_fst).prodMk ((continuous_fold k).comp continuous_snd)))
  diag x := by simp [Q.diag]
  bound _ _ := le_max_left _ _

/-- Distinct labels give disjoint drawings. -/
def Separate (F : Code n → Chart) : Prop :=
  ∀ i j x y, (F i).draw x = (F j).draw y → i = j

/-- A finite family of drawings with a common tolerance in the plane. -/
structure Stage (n : ℕ) where
  /-- The drawings. -/
  chart : Code n → Chart
  /-- The current distance test. -/
  test : Test
  /-- Error reserved for all later refinements. -/
  radius : ℝ
  /-- The error budget is positive. -/
  pos : 0 < radius
  /-- The error budgets go to zero. -/
  small : radius ≤ mesh n
  /-- Overlap of two closed discs forces agreement of the labels and
  closeness in all earlier projections. -/
  control : ∀ i j x y, dist ((chart i).draw x) ((chart j).draw y) ≤ 2 * radius →
    i = j ∧ test.fn (x, y) < mesh n

namespace Stage

private theorem tolerance {F : Code n → Chart} (hf : Separate F) (Q : Test) (i j : Code n) :
    ∀ᶠ r : ℝ in 𝓝[>] 0, ∀ x y, dist ((F i).draw x) ((F j).draw y) ≤ 2 * r →
      i = j ∧ Q.fn (x, y) < mesh n := by
  let K : Set (T × T) := {z | i ≠ j ∨ mesh n ≤ Q.fn z}
  let D : T × T → ℝ := fun z ↦ dist ((F i).draw z.1) ((F j).draw z.2)
  have hk : IsClosed K := isClosed_const.union (isClosed_le continuous_const Q.cont)
  have hc : Continuous D :=
    ((F i).draw_cont.comp continuous_fst).dist ((F j).draw_cont.comp continuous_snd)
  have hgood (x y : T) (h : (x, y) ∉ K) : i = j ∧ Q.fn (x, y) < mesh n :=
    ⟨Classical.byContradiction fun h' ↦ h (.inl h'), lt_of_not_ge fun h' ↦ h (.inr h')⟩
  by_cases h : K.Nonempty
  · obtain ⟨⟨x, y⟩, hxy, hm⟩ := hk.isCompact.exists_isMinOn h hc.continuousOn
    have hp : 0 < D (x, y) := by
      apply dist_pos.mpr
      intro he
      have hij := hf i j x y he
      subst j
      have hxy' : x = y := (F i).draw_inj he
      subst y
      exact hxy.elim (fun g ↦ g rfl) (fun g ↦ (mesh_pos n).not_ge ((Q.diag x) ▸ g))
    filter_upwards [mem_nhdsWithin_of_mem_nhds (gt_mem_nhds (half_pos hp))] with r hr
    change r < D (x, y) / 2 at hr
    exact fun u v huv ↦ hgood u v fun h' ↦
      (show 2 * r < D (x, y) by linarith).not_ge ((hm h').trans huv)
  exact Eventually.of_forall fun _ u v _ ↦ hgood u v fun h' ↦ h ⟨_, h'⟩

/-- Shrink the tolerance after the charts and distance test have been fixed. -/
theorem make {F : Code n → Chart} (hf : Separate F) (Q : Test) {δ : ℝ} (hδ : 0 < δ) :
    ∃ A : Stage n, A.chart = F ∧ A.test = Q ∧ A.radius ≤ δ := by
  have h : ∀ᶠ r : ℝ in 𝓝[>] 0, ∀ i j x y, dist ((F i).draw x) ((F j).draw y) ≤ 2 * r →
      i = j ∧ Q.fn (x, y) < mesh n :=
    eventually_all.mpr fun i ↦ eventually_all.mpr (tolerance hf Q i)
  obtain ⟨r, hr, hr', hsmall⟩ := (h.and (eventually_mem_nhdsWithin.and
    (mem_nhdsWithin_of_mem_nhds (gt_mem_nhds (lt_min (mesh_pos n) hδ))))).exists
  obtain ⟨hm, hd⟩ := lt_min_iff.mp hsmall
  exact ⟨⟨F, Q, r, hr', hm.le, hr⟩, rfl, rfl, hd.le⟩

end Stage

end TopologyByExample.HoehnCopies
