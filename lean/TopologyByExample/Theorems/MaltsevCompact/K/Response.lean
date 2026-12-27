/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Impulse

/-!
# The continuous response of a pencil to an impulse

Uniqueness implies complex linearity. For continuity, the graph of a
solution with impulse in a continuous bounded family is a compact set in
the topology of pointwise convergence. Under the group action the entry
at time i transforms with the i-th power of the circle character.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

namespace Pencil

variable (L : Pencil χ E F)

theorem exists_solution (x : X) (y : F.V) : ∃ u, L.Impulse x (F.p x y) u := by
  obtain ⟨ε, -, h⟩ := L.solve_uniform
  obtain ⟨u, hu, -⟩ := h x _ (F.idem x y)
  exact ⟨u, hu⟩

/-- The bounded solution for the projection of an arbitrary impulse. -/
def sol (x : X) (y : F.V) := (L.exists_solution x y).choose

theorem solution (x : X) (y : F.V) : L.Impulse x (F.p x y) (L.sol x y) :=
  (L.exists_solution x y).choose_spec

/-- The i-th entry in the unique solution with the given projected impulse. -/
def response (i : ℤ) (x : X) : F.V →L[ℂ] E.V :=
  LinearMap.toContinuousLinearMap {
    toFun := fun y ↦ L.sol x y i
    map_add' := fun y z ↦ congrFun ((L.solution x (y + z)).unique
      (v := fun i ↦ L.sol x y i + L.sol x z i)
      (by rw [map_add]; exact (L.solution x y).add (L.solution x z))) i
    map_smul' := fun c y ↦ congrFun ((L.solution x (c • y)).unique
      (v := fun i ↦ c • L.sol x y i)
      (by rw [map_smul]; exact (L.solution x y).smul c)) i }

theorem impulse (x : X) (y : F.V) : L.Impulse x (F.p x y) (fun i ↦ L.response i x y) :=
  L.solution x y

theorem response_fixed (i : ℤ) (x : X) (y : F.V) :
    E.p x (L.response i x y) = L.response i x y := (L.impulse x y).fixed i

theorem of_fixed (x : X) (y : F.V) (hy : F.p x y = y) :
    L.Impulse x y (fun i ↦ L.response i x y) := by
  have h := L.impulse x y
  rwa [hy] at h

private theorem bound (y : F.V) : ∃ R : ℝ, ∀ x i, ‖L.response i x y‖ ≤ R := by
  obtain ⟨ε, hε, hu⟩ := L.solve_uniform
  obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn
    (F.cont.clm_apply (continuous_const (y := y))).continuousOn
  refine ⟨M / ε, fun x i ↦ ?_⟩
  obtain ⟨u, h, hb⟩ := hu x _ (F.idem x y)
  rw [show L.response i x y = u i from congrFun ((L.impulse x y).unique h) i]
  exact (hb i).trans (div_le_div_of_nonneg_right (hM _ (mem_univ _)) hε.le)

theorem continuous_response (j : ℤ) : Continuous (L.response j) := by
  apply continuous_clm_apply.mpr
  intro y
  obtain ⟨R, hR⟩ := L.bound y
  let D := X × (ℤ → E.V)
  let S := (univ : Set X) ×ˢ {u : ℤ → E.V | ∀ i, u i ∈ Metric.closedBall 0 R}
  have hs : IsCompact S :=
    isCompact_univ.prod (isCompact_pi_infinite fun _ ↦ isCompact_closedBall _ _)
  let T := fun i ↦ {p : D | E.p p.1 (p.2 i) = p.2 i ∧
    L.A.a p.1 (p.2 i) + L.B.a p.1 (p.2 (i + 1)) = if i = 0 then F.p p.1 y else 0}
  have ev (i : ℤ) : Continuous (fun p : D ↦ p.2 i) :=
    (continuous_apply i).comp continuous_snd
  have ht (i) : IsClosed (T i) := by
    refine (isClosed_eq ((E.cont.comp continuous_fst).clm_apply (ev i)) (ev i)).inter
      (isClosed_eq (((L.A.cont.comp continuous_fst).clm_apply (ev i)).add
        ((L.B.cont.comp continuous_fst).clm_apply (ev (i + 1)))) ?_)
    by_cases hi : i = 0
    · simp only [hi, ↓reduceIte]
      exact (F.cont.comp continuous_fst).clm_apply continuous_const
    · simp only [hi, ↓reduceIte]
      exact continuous_const
  refine continuous_iff_isClosed.mpr fun C hC ↦ ?_
  have hc := (((hs.inter_right (isClosed_iInter ht)).inter_right
    (hC.preimage (ev j))).image continuous_fst).isClosed
  have he : (fun x ↦ L.response j x y) ⁻¹' C =
      Prod.fst '' (S ∩ (⋂ i, T i) ∩ (fun p : D ↦ p.2 j) ⁻¹' C) := by
    ext x
    constructor
    · intro h
      exact ⟨(x, fun i ↦ L.response i x y), ⟨⟨⟨mem_univ _,
        fun i ↦ by simpa [Metric.mem_closedBall] using hR x i⟩,
        mem_iInter.mpr (fun i ↦ ⟨(L.impulse x y).fixed i, (L.impulse x y).equation i⟩)⟩, h⟩, rfl⟩
    · rintro ⟨⟨x, u⟩, ⟨⟨⟨-, hb⟩, hu⟩, h⟩, rfl⟩
      have e : L.Impulse x (F.p x y) u := ⟨fun i ↦ (mem_iInter.mp hu i).1,
        ⟨R, fun i ↦ by simpa [Metric.mem_closedBall] using hb i⟩, fun i ↦ (mem_iInter.mp hu i).2⟩
      exact show L.response j x y ∈ C from (congrFun (e.unique (L.impulse x y)) j) ▸
        (show u j ∈ C from h)
  rw [he]
  exact hc

theorem B_equiv (g : G) (x : X) (v : E.V) (hv : E.p x v = v) :
    (χ g : ℂ) • L.B.a (X.act g x) (E.V.act g v) = F.V.act g (L.B.a x v) := by
  rw [← map_smul]
  exact L.B.equiv g x v hv

theorem response_equiv (g : G) (x : X) (y : F.V) (j : ℤ) :
    L.response j (X.act g x) (F.V.act g y) = (χ g : ℂ) ^ j • E.V.act g (L.response j x y) := by
  refine congrFun ((L.impulse (X.act g x) (F.V.act g y)).unique
    (v := fun i ↦ (χ g : ℂ) ^ i • E.V.act g (L.response i x y)) ?_) j
  obtain ⟨R, hR⟩ := (L.impulse x y).bounded
  refine ⟨fun i ↦ by rw [map_smul, E.equiv, L.response_fixed],
    ⟨‖E.V.act g‖ * R, fun i ↦ ?_⟩, fun i ↦ ?_⟩
  · rw [norm_smul, norm_zpow, Circle.norm_coe, one_zpow, one_mul]
    exact ((E.V.act g).le_opNorm _).trans (mul_le_mul_of_nonneg_left (hR i) (norm_nonneg _))
  · rw [map_smul, map_smul, zpow_add₀ (Circle.coe_ne_zero _), zpow_one, mul_smul,
      L.B_equiv _ _ _ (L.response_fixed _ _ _), L.A.equiv _ _ _ (L.response_fixed _ _ _),
      ← smul_add, ← map_add, (L.impulse x y).equation]
    split
    · subst i
      rw [zpow_zero, one_smul, F.equiv]
    · rw [map_zero, smul_zero]

end Pencil

end TopologyByExample.MaltsevCompact.K
