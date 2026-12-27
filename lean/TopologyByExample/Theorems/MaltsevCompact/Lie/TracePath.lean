/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Variation
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.ProjIcc

/-!
# A common logarithm with zero traces on invariant blocks

Suppose a path from the identity has a continuous logarithm of each
block determinant returning to zero. Small increments track all the
logarithms simultaneously. The set of times attainable with arbitrarily
small total chord energy is clopen, so energy minimization produces a
single exponent with the required traces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

open scoped unitInterval

/-- A path with a closed logarithm on each block determinant. -/
structure TracePath (S : Closed ι) (c : Mat ι) where
  /-- The path in the group. -/
  p : I → Mat ι
  cont : Continuous p
  mem : ∀ t, p t ∈ S
  start : p 0 = 1
  finish : p 1 = c
  /-- Continuous logarithms along the path. -/
  L : Block S → I → ℂ
  continuous_log : ∀ B, Continuous (L B)
  init : ∀ B, L B 0 = 0
  last : ∀ B, L B 1 = 0
  lift : ∀ B t, Complex.exp (L B t) = B.χ (p t)

namespace TracePath

variable {S : Closed ι} {c : Mat ι} (P : TracePath S c) (D : IncrementChart S)

/-- The increment between two times of the path. -/
def step (q : I × I) := (P.p q.1)ᴴ * P.p q.2

theorem continuous_step : Continuous P.step :=
  (P.cont.comp continuous_fst).matrix_conjTranspose.mul (P.cont.comp continuous_snd)

theorem step_mem (q : I × I) : P.step q ∈ S := S.mul (S.adj (P.mem _)) (P.mem _)

theorem step_refl (t : I) : P.step (t, t) = 1 := S.left (P.mem _)

theorem step_prod (q : I × I) : P.p q.1 * P.step q = P.p q.2 := by
  rw [step,← mul_assoc, S.right (P.mem _), one_mul]

/-- An increment is allowed and each block logarithm tracks it. -/
def Fits (q : I × I) : Prop :=
  P.step q ∈ D.U ∧ ∀ B : Block S,
    P.L B q.1 + B.tr (localLog (P.step q)) = P.L B q.2

theorem fits_near (t : I) : ∀ᶠ q in 𝓝 (t, t), P.Fits D q := by
  let : LocallyConnectedSpace I :=
    (isQuotientMap_projIcc (h := zero_le_one)).isCoinducing.locallyConnectedSpace
  have h : cost (P.step (t, t)) < D.δ := by simpa [P.step_refl, cost] using D.pos
  have hu := D.nearby P.continuous_step P.step_mem h
  refine hu.and (logs_agree (fun B : Block S ↦ fun q ↦
    P.L B q.1 + B.tr (localLog (P.step q))) (fun B q ↦ P.L B q.2) ?_ ?_)
  · filter_upwards [hu] with q hq B
    refine ⟨((P.continuous_log B).comp continuous_fst).continuousAt.add
      (B.continuous_tr.continuousAt.comp
        ((D.cont _ hq.2).comp P.continuous_step.continuousAt)),
      ((P.continuous_log B).comp continuous_snd).continuousAt,?_⟩
    rw [Complex.exp_add, P.lift, P.lift, D.char hq,← B.char_mul (P.mem _), P.step_prod]
  · intro B
    rw [P.step_refl, log_one, B.tr_zero, add_zero]

/-- Reach a time with arbitrarily small chord energy and all traces prescribed. -/
def At (t : I) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ l : List (Mat ι), D.Allowed l ∧ l.prod = P.p t ∧
    (∀ B : Block S, B.tr (total l) = P.L B t) ∧ energy l < ε

theorem advance {s t : I} (h : P.At D s) (e : P.Fits D (s, t)) : P.At D t := by
  intro ε hε
  obtain ⟨l, hl, el, tl, al⟩ := h _ (half_pos hε)
  obtain ⟨k, hk, ek, tk, ak⟩ := D.subdivide e.1 (half_pos hε)
  refine ⟨l ++ k, D.allowed_append.mpr ⟨hl, hk⟩,?_, fun B ↦ ?_,?_⟩
  · rw [List.prod_append, el, ek]
    exact P.step_prod (s, t)
  · rw [total_append, B.tr_add, tl, tk]
    exact e.2 B
  · rw [energy_append]
    exact (add_lt_add al ak).trans_eq (add_halves _)

theorem locally : IsLocallyConstant (P.At D) := by
  refine (IsLocallyConstant.iff_eventually_eq _).mpr fun t ↦ ?_
  have h₁ : Continuous fun s : I ↦ (t, s) := continuous_const.prodMk continuous_id
  have h₂ : Continuous fun s : I ↦ (s, t) := continuous_id.prodMk continuous_const
  filter_upwards [(h₁.continuousAt (x := t)).tendsto.eventually (P.fits_near D t),
    (h₂.continuousAt (x := t)).tendsto.eventually (P.fits_near D t)] with s he hf
  exact propext ⟨fun h ↦ P.advance D h hf, fun h ↦ P.advance D h he⟩

theorem at_end : P.At D 1 := by
  rw [(P.locally D).apply_eq_of_preconnectedSpace 1 0]
  intro ε hε
  exact ⟨[], by simp [IncrementChart.Allowed], P.start.symm,
    fun B ↦ B.tr_zero.trans (P.init B).symm, hε⟩

include P in
theorem logarithm : ∃ X ∈ S.alg, exp X = c ∧ ∀ B : Block S, B.tr X = 0 := by
  obtain ⟨D⟩ := small_exists S
  obtain ⟨l, hl, hp, ht, he⟩ := P.at_end D _ D.pos
  obtain ⟨X, hx, ex, tx⟩ := IncrementChart.logarithm hl he
  exact ⟨X, hx, ex.trans (hp.trans P.finish), fun B ↦ (tx B).trans ((ht B).trans (P.last B))⟩

end TracePath

end TopologyByExample.MaltsevCompact.Lie
