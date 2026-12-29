/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Maps

/-!
# Uniform finite bounds for bounded abelian groups

The dual of a group killed by N takes its values in N-th roots.
Consequently the index and the number of annihilating characters of
a common kernel are bounded by functions of N and the tuple length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D : Type} [AddCommGroup D] {N : ℕ} [NeZero N] {n : ℕ}

/-- The N-torsion of the circle. -/
abbrev Roots (N : ℕ) := {x : UnitAddCircle // N • x = 0}

scoped instance rootsFinite : Finite (Roots N) :=
  (AddCircle.finite_torsion (1 : ℝ) (NeZero.pos N)).to_subtype

theorem isolated {X : Type} [TopologicalSpace X] {f : X → UnitAddCircle}
    (h : Continuous f) (hf : ∀ x, N • f x = 0) (x : X) :
    ∀ᶠ y in 𝓝 x, f y = f x := by
  let S := {z : UnitAddCircle | N • z = 0} \ {f x}
  have hs : S.Finite := (AddCircle.finite_torsion (1 : ℝ) (NeZero.pos N)).sdiff
  have hx : f x ∈ Sᶜ := fun he ↦ he.2 rfl
  filter_upwards [h.continuousAt (hs.isClosed.isOpen_compl.mem_nhds hx)] with y hy
  exact by_contra fun he ↦ hy ⟨hf y, he⟩

theorem eval_fixed (h : ∀ d : D, N • d = 0) (x : D) (φ : Dual D) :
    ∀ᶠ ψ in 𝓝 φ, ψ x = φ x :=
  isolated (eval_continuous x) (fun ψ ↦ by rw [← map_nsmul, h, map_zero]) φ

theorem index_bound (h : ∀ x : D, N • x = 0) (y : Fin n → Dual D) :
    (K y).FiniteIndex ∧ (K y).index ≤ Nat.card (Fin n → Roots N) := by
  let f (v : (bundle y).range) (i : Fin n) : Roots N :=
    ⟨v.val i, by
      obtain ⟨x, hx⟩ := v.property
      rw [← hx]
      change N • y i x = 0
      rw [← map_nsmul, h, map_zero]⟩
  have hi : Injective f := fun _ _ he ↦ Subtype.ext
    (funext fun i ↦ congrArg Subtype.val (congrFun he i))
  have := Finite.of_injective f hi
  rw [AddSubgroup.finiteIndex_iff, AddSubgroup.index_ker]
  exact ⟨Nat.card_pos.ne', Nat.card_le_card_of_injective f hi⟩

/-- All codes for a character factoring through the tuple. -/
abbrev Code (N n : ℕ) := (Fin n → Roots N) → Roots N

omit [NeZero N] in
theorem annihilator (h : ∀ x : D, N • x = 0) (y : Fin n → Dual D) :
    ∃ a : Code N n → Dual D, ∀ w : Dual D, K y ≤ w.ker → ∃ i, a i = w := by
  classical
  let f (x : D) (i : Fin n) : Roots N := ⟨y i x, by rw [← map_nsmul, h, map_zero]⟩
  let c (w : Dual D) (t : Fin n → Roots N) : Roots N :=
    ⟨w (invFun f t), by rw [← map_nsmul, h, map_zero]⟩
  let W := {w : Dual D | K y ≤ w.ker}
  have he (w : W) (x : D) : (c w.val (f x)).val = w.val x := by
    have hK : invFun f (f x) - x ∈ K y := by
      refine mem_K.mpr fun i ↦ ?_
      rw [map_sub]
      have he : f (invFun f (f x)) = f x := invFun_eq ⟨x, rfl⟩
      exact sub_eq_zero.mpr (congrArg (fun z : Roots N ↦ z.val) (congrFun he i))
    have hw : w.val (invFun f (f x) - x) = 0 := w.property hK
    rw [map_sub] at hw
    exact sub_eq_zero.mp hw
  have hi : Injective (fun w : W ↦ c w.val) := by
    intro w v hw
    apply Subtype.ext
    ext x
    rw [← he, ← he, show c w.val = c v.val from hw]
  exact ⟨Function.extend (fun w : W ↦ c w.val) Subtype.val (fun _ ↦ 0),
    fun w hw ↦ ⟨c w, hi.extend_apply _ _ ⟨w, hw⟩⟩⟩

end TopologyByExample.OpenProblems.Resolved.BohrLocal
