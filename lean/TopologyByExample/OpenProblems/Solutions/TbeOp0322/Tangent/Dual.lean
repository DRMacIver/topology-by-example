/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Escape
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Normed.Operator.Banach

/-!
# Bounded additive functionals on infinitesimal paths

Along a filter at the identity, use the length of the index as unit of length. A path
has length at most a fixed multiple of this unit, eventually. Keep the bound as part of
the data. This lets us work in a sup norm space without constructing a quotient by
paths of vanishing relative length. Additivity forces the value of a functional to be
independent of the choice of bound, and the norm automatically controls every valid bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322.Tangent

open Filter Set Topology
open scoped ENNReal

noncomputable section

variable {G : Type} [Group G] [TopologicalSpace G] (L : EscapeLength G) (u : Filter G)

/-- A path and a positive bound on its length relative to the length of its argument. -/
structure Path where
  /-- Path values. -/
  val : G → G
  /-- An upper bound on the relative length. -/
  radius : ℝ
  /-- The bound is strictly positive. -/
  pos : 0 < radius
  /-- The bound holds eventually along the given filter. -/
  bound : ∀ᶠ i in u, L (val i) ≤ radius * L i

/-- Bounded coordinates, normalized by the radius. -/
abbrev Coordinates := ↥(lp (fun _ : Path L u => ℂ) ∞)

variable {L u}

/-- Evaluate a coordinate after restoring its scale. -/
def read (p : Path L u) : Coordinates L u →L[ℂ] ℂ :=
  (p.radius : ℂ) • lp.evalCLM ℂ (fun _ : Path L u => ℂ) ∞ p

theorem read_apply (p : Path L u) (F : Coordinates L u) :
    read p F = (p.radius : ℂ) * F p := rfl

theorem norm_read (p : Path L u) (F : Coordinates L u) :
    ‖read p F‖ = p.radius * ‖F p‖ := by
  rw [read_apply, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos p.pos]

variable (L u)

/-- The relations on coordinates express additivity on germs of paths. -/
def dual : Submodule ℂ (Coordinates L u) where
  carrier := { F | ∀ p q r : Path L u, (∀ᶠ i in u, r.val i = p.val i * q.val i) →
    read r F = read p F + read q F }
  zero_mem' := by simp
  add_mem' := by
    intro F F' h k p q r e
    rw [map_add, h p q r e, k p q r e, map_add, map_add, add_add_add_comm]
  smul_mem' := by
    intro c F h p q r e
    rw [map_smul, h p q r e, map_smul, map_smul, smul_add]

instance : CompleteSpace (dual L u) := by
  have hc : IsClosed (dual L u : Set (Coordinates L u)) := by
    change IsClosed { F : Coordinates L u | ∀ p q r : Path L u,
      (∀ᶠ i in u, r.val i = p.val i * q.val i) → read r F = read p F + read q F }
    simp only [ofPred_forall]
    exact isClosed_iInter fun p => isClosed_iInter fun q => isClosed_iInter fun r =>
      isClosed_iInter fun _ => isClosed_eq (read r).continuous
        ((read p).continuous.add (read q).continuous)
  exact hc.isComplete.completeSpace_coe

variable {L u}

/-- Value of an additive functional on a path. -/
def value (F : dual L u) (p : Path L u) : ℂ := read p F.val

theorem value_mul (F : dual L u) (p q r : Path L u)
    (e : ∀ᶠ i in u, r.val i = p.val i * q.val i) :
    value F r = value F p + value F q := F.property p q r e

theorem value_congr (F : dual L u) {p q : Path L u} (e : p.val =ᶠ[u] q.val) :
    value F p = value F q := by
  let o : Path L u := ⟨fun _ => 1, 1, one_pos, Eventually.of_forall fun i => by
    simpa only [L.one, one_mul] using L.nonneg i⟩
  have h := value_mul F o o o (Eventually.of_forall fun i => (one_mul _).symm)
  have ho : value F o = 0 := by simpa using h.symm
  rw [value_mul F q o p (e.mono fun i hi => hi.trans (mul_one _).symm), ho, add_zero]

theorem value_bound (F : dual L u) (p : Path L u) : ‖value F p‖ ≤ p.radius * ‖F‖ := by
  rw [value, norm_read]
  exact mul_le_mul_of_nonneg_left (lp.norm_apply_le_norm ENNReal.top_ne_zero F.val p) p.pos.le

theorem dual_norm_le {F : dual L u} {C : ℝ} (hC : 0 ≤ C)
    (h : ∀ p, ‖value F p‖ ≤ p.radius * C) : ‖F‖ ≤ C := by
  refine lp.norm_le_of_forall_le (f := F.val) hC fun p => ?_
  apply le_of_mul_le_mul_left _ p.pos
  rw [← norm_read]
  exact h p

@[ext]
theorem dual_ext {F F' : dual L u} (h : ∀ p, value F p = value F' p) : F = F' := by
  apply Subtype.ext
  ext p
  exact mul_left_cancel₀ (show (p.radius : ℂ) ≠ 0 by exact_mod_cast p.pos.ne') (h p)

theorem value_add (F F' : dual L u) (p : Path L u) :
    value (F + F') p = value F p + value F' p := map_add (read p) F.val F'.val

theorem value_sub (F F' : dual L u) (p : Path L u) :
    value (F - F') p = value F p - value F' p := map_sub (read p) F.val F'.val

theorem value_smul (c : ℂ) (F : dual L u) (p : Path L u) :
    value (c • F) p = c • value F p := map_smul (read p) c F.val

/-- A linearly bounded additive function determines an element of the dual. -/
theorem exists_value (f : Path L u → ℂ) (C : ℝ)
    (hf : ∀ p, ‖f p‖ ≤ p.radius * C)
    (ha : ∀ p q r : Path L u, (∀ᶠ i in u, r.val i = p.val i * q.val i) →
      f r = f p + f q) :
    ∃ F : dual L u, ∀ p, value F p = f p := by
  let F : Coordinates L u := ⟨fun p => f p / p.radius, memℓp_infty_iff.mpr (by
    refine ⟨C, ?_⟩
    rintro _ ⟨p, rfl⟩
    dsimp only
    rw [norm_div, Complex.norm_real, Real.norm_eq_abs, abs_of_pos p.pos, div_le_iff₀ p.pos,
      mul_comm]
    exact hf p)⟩
  have e (p : Path L u) : read p F = f p :=
    mul_div_cancel₀ _ (show (p.radius : ℂ) ≠ 0 by exact_mod_cast p.pos.ne')
  refine ⟨⟨F, ?_⟩, e⟩
  intro p q r he
  rw [e, e, e, ha p q r he]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0322.Tangent
