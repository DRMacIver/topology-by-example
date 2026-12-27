/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CupI

/-!
# Local degree bounds and the zeroth square

On normalized cochains of degree p, the square defined by the p-th
higher cup product is the identity. Evaluate it on a p-simplex, take
a primitive there, and use the transgression identity on the faces.
This also proves instability below the bottom degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

variable {X : SSet.{0}} {p q i : ℕ} {a b : Co X}

theorem F_cases (r : F) : r = 0 ∨ r = 1 := by
  exact (by decide : ∀ t : Fin 2, t = 0 ∨ t = 1) r

/-- Evaluation on the model corresponding to a simplex. -/
theorem pull_top (a : Co X) (x : X.S) :
    pull (SSet.yonedaEquiv.symm x.simplex) a (Op.top x.dim) = a x := by
  obtain ⟨n, x, rfl⟩ := x.mk_surjective
  simp only [Op.top, pull_mk, SSet.yonedaEquiv_symm_app_id]

theorem Simplex.top_map (x : (Simplex p).S) :
    (Simplex p).map (SSet.stdSimplex.objEquiv x.simplex).op (Op.top p).simplex = x.simplex := by
  change (SSet.yonedaEquiv.symm (SSet.yonedaEquiv (𝟙 (Simplex p)))).app _ x.simplex = _
  rw [SSet.yonedaEquiv.symm_apply_apply]
  rfl

theorem Simplex.high_degenerate (x : (Simplex p).S) (hx : p < x.dim) :
    x.simplex ∈ (Simplex p).degenerate x.dim :=
  ⟨p, hx, SSet.stdSimplex.objEquiv x.simplex, (Op.top p).simplex, top_map x⟩

theorem Simplex.high_zero {a : Co (Simplex p)} (ha : Pure q a) (h : Nrm a)
    (hp : p < q) : a = 0 := by
  funext x
  by_cases hx : x.dim = q
  · exact h _ (high_degenerate x (by omega))
  · exact ha _ hx

theorem Simplex.cycle_top {a : Co (Simplex p)} (ha : Pure p a) (h : Nrm a) :
    d a = 0 := high_zero ha.d h.d (Nat.lt_succ_self _)

theorem Simplex.fill {a : Co (Simplex p)} (h : Pure (q + 1) a) (hn : Nrm a) (ha : d a = 0) :
    ∃ b, Pure q b ∧ Nrm b ∧ d b = a := by
  refine ⟨normCo (Simplex.hom a), h.hom.on_normCo, nrm_normCo _, ?_⟩
  have he := Simplex.contraction a
  rw [ha, map_zero, zero_add, h.retract_zero, add_zero] at he
  rw [d_normCo, he, hn.normCo_eq]

theorem cupI_local_right (i : ℕ) (a : Co X) (hb : Pure q b) (hn : Nrm b)
    (x : X.S) (hx : x.dim < q) : cupI i a b x = 0 := by
  let f := SSet.yonedaEquiv.symm x.simplex
  have he : pull f b = 0 := Simplex.high_zero (hb.pull f) (hn.pull f) hx
  rw [← pull_top (cupI i a b) x, ← cupI_pull, he, map_zero, Pi.zero_apply]

theorem cupI_local_left (i : ℕ) (b : Co X) (ha : Pure p a) (hn : Nrm a)
    (x : X.S) (hx : x.dim < p) : cupI i a b x = 0 := by
  let f := SSet.yonedaEquiv.symm x.simplex
  have he : pull f a = 0 := Simplex.high_zero (ha.pull f) (hn.pull f) hx
  rw [← pull_top (cupI i a b) x, ← cupI_pull, he, map_zero, LinearMap.zero_apply, Pi.zero_apply]

theorem cupI_unstable (ha : Pure p a) (hn : Nrm a) (hi : p < i) : cupI i a a = 0 := by
  funext x
  by_cases hx : x.dim < p
  · exact cupI_local_left i a ha hn _ hx
  · exact cupI_degree i ha ha x (by omega)

/-- The degree-preserving square on normalized cochains is the identity. -/
theorem cupI_bottom (ha : Pure p a) (hn : Nrm a) : cupI p a a = a := by
  induction p generalizing X with
  | zero =>
    funext x
    by_cases hx : x.dim = 0
    · obtain ⟨n, x, rfl⟩ := x.mk_surjective
      change n = 0 at hx
      subst n
      rw [cupI_zero, ha.cup_mk ha x rfl, slice_self]
      rcases F_cases (a (.mk x)) with h | h <;> simp [h]
    · rw [cupI_degree _ ha ha x (by omega), ha x hx]
  | succ p ih =>
    funext x
    by_cases hx : x.dim = p + 1
    · let f := SSet.yonedaEquiv.symm x.simplex
      obtain ⟨b, hb, hbn, hdb⟩ := Simplex.fill (ha.pull f) (hn.pull f)
        (Simplex.cycle_top (a := pull f a) (fun y hy ↦ ha.pull f y (by omega)) (hn.pull f))
      rw [← pull_top (cupI _ _ _) x, ← pull_top a x, ← cupI_pull]
      change cupI (p + 1) (pull f a) (pull f a) (Op.top x.dim) = _
      rw [← hdb, ← d_transgress]
      refine d_eq_on _ fun y hy ↦ ?_
      rw [transgress, Pi.add_apply, ih hb hbn, hdb,
        cupI_local_right _ _ (ha.pull f) (hn.pull f) y (by rw [Op.top_dim] at hy; omega), add_zero]
    · rw [cupI_degree _ ha ha x (by omega), ha x hx]

end TopologyByExample.CellLike
