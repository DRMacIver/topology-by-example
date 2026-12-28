/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Bridge
import Mathlib.Analysis.Complex.Tietze

/-!
# Equivariant extension of linear maps over a closed subspace

Extend the maps between ambient complex vector spaces by Tietze.
A finite group average preserves their prescribed restriction and makes
the extension equivariant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

open Topology

namespace Rep

variable {V W : Rep G} [Fintype G]

/-- The sum over translates of an ambient map. -/
def symmetrize (a : X → V →L[ℂ] W) (x : X) : V →L[ℂ] W :=
  ∑ g : G, (W.act g⁻¹).comp ((a (X.act g x)).comp (V.act g))

theorem continuous_symmetrize {a : X → V →L[ℂ] W} (h : Continuous a) :
    Continuous (symmetrize a) :=
  continuous_finsetSum _ fun g _ ↦ continuous_const.clm_comp
    ((h.comp (X.cont g)).clm_comp continuous_const)

theorem symmetrize_apply (a : X → V →L[ℂ] W) (x : X) (v : V) :
    symmetrize a x v = ∑ g : G, W.act g⁻¹ (a (X.act g x) (V.act g v)) := by
  simp [symmetrize]

theorem symmetrize_equiv (a : X → V →L[ℂ] W) (g : G) (x : X) (v : V) :
    symmetrize a (X.act g x) (V.act g v) = W.act g (symmetrize a x v) := by
  rw [symmetrize_apply, symmetrize_apply, map_sum]
  refine Fintype.sum_equiv (Equiv.mulRight g) _ _ (fun k ↦ ?_)
  simp only [Equiv.coe_mulRight, ← X.mul, ← V.mul, ← W.mul, mul_inv_rev, mul_inv_cancel_left]

theorem symmetrize_eq {a : X → V →L[ℂ] W} (x : X) (v : V)
    (h : ∀ g, a (X.act g x) (V.act g v) = W.act g (a x v)) :
    symmetrize a x v = (Fintype.card G : ℂ) • a x v := by
  rw [symmetrize_apply]
  simp only [h, ← W.mul, inv_mul_cancel, W.unit, Finset.sum_const, Finset.card_univ,
    Nat.cast_smul_eq_nsmul]

end Rep

variable [Finite G]

theorem extend_equiv {V W : Rep G} (i : Base.Map Y X) (hi : Injective i)
    (a : Y → V →L[ℂ] W) (hc : Continuous a)
    (he : ∀ g y v, a (Y.act g y) (V.act g v) = W.act g (a y v)) :
    ∃ f : (Bundle.full X V).Arrow (Bundle.full X W), ∀ y v, f.a (i y) v = a y v := by
  let := Fintype.ofFinite G
  have ht : IsClosedEmbedding i := i.cont.isClosedEmbedding hi
  let : TietzeExtension.{0,0} (V →L[ℂ] W) := TietzeExtension.of_tvs ℂ
  obtain ⟨b, hb⟩ := ContinuousMap.exists_extension ht (⟨a,hc⟩ : C(Y, V →L[ℂ] W))
  have e (y) : b (i y) = a y := DFunLike.congr_fun hb y
  let c := (Fintype.card G : ℂ)⁻¹
  let f : (Bundle.full X V).Arrow (Bundle.full X W) := {
    a x := c • Rep.symmetrize b x
    cont := (continuous_const (y := c)).smul (Rep.continuous_symmetrize b.continuous)
    maps := fun _ _ _ ↦ rfl
    equiv := fun g x v _ ↦ (congrArg (c • ·) (Rep.symmetrize_equiv b g x v)).trans
      (map_smul _ _ _).symm }
  refine ⟨f, fun y v ↦ ?_⟩
  change c • Rep.symmetrize b (i y) v = _
  have h (g) : b (X.act g (i y)) (V.act g v) = W.act g (b (i y) v) := by
    rw [← i.equiv, e, e, he]
  rw [Rep.symmetrize_eq (i y) v h, inv_smul_smul₀ (by exact_mod_cast Fintype.card_ne_zero), e]

end TopologyByExample.MaltsevCompact.K
