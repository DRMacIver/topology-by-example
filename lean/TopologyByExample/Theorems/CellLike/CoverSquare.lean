/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ZeroClass

/-!
# Gluing cochains and constants

A degreewise union square allows extension from one side by
zero on the other, when the two prescriptions agree. We also
record the degree-zero criterion for connectedness of a union.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X U V Y : SSet.{0}} {p : ℕ}

/-- A commutative square witnessing a union with specified intersection. -/
structure CoverSquare (i : X ⟶ U) (j : X ⟶ V) (f : U ⟶ Y) (g : V ⟶ Y) : Prop where
  comm : i ≫ f = j ≫ g
  cover : ∀ {n : ℕ} (y : Y _⦋n⦌), (∃ u, f.app _ u = y) ∨ ∃ v, g.app _ v = y
  meet : ∀ {n : ℕ} (u : U _⦋n⦌) (v : V _⦋n⦌), f.app _ u = g.app _ v →
    ∃ x, i.app _ x = u

theorem ScalarZero.normal (h : ScalarZero X) {a : Co X}
    (ha : Normal 0 a) (hd : d a = 0) : a = 0 ∨ a = unitCo X := by
  rcases h.scalar ha.pure.on_cl with hc | hc
  · exact Or.inl (ha.degree_zero_exact hd hc)
  · right
    apply eq_of_sum_zero
    apply (ha.add (Normal.one X)).degree_zero_exact
    · rw [map_add, hd, d_unitCo, add_zero]
    · rw [map_add, hc]
      exact twice_zero _

namespace CoverSquare

variable {i : X ⟶ U} {j : X ⟶ V} {f : U ⟶ Y} {g : V ⟶ Y} (h : CoverSquare i j f g)

include h

theorem ext {a b : Co Y} (hf : pull f a = pull f b) (hg : pull g a = pull g b) :
    a = b := by
  funext z
  obtain ⟨n, y, rfl⟩ := z.mk_surjective
  rcases h.cover y with ⟨u, rfl⟩ | ⟨v, rfl⟩
  · exact congrFun hf (.mk u)
  · exact congrFun hg (.mk v)

theorem glue [Mono f] {a : Co U} (ha : Normal p a) (hi : pull i a = 0) :
    ∃ c, Normal p c ∧ pull f c = a ∧ pull g c = 0 := by
  have he : pull g (extZero f a) = 0 := by
    funext z
    obtain ⟨n, v, rfl⟩ := z.mk_surjective
    rw [pull_mk]
    unfold extZero
    split
    · rename_i h'
      obtain ⟨x, hx⟩ := h.meet _ v h'.choose_spec
      rw [← hx]
      exact congrFun hi (.mk x)
    · rfl
  refine ⟨_, ⟨(ha.pure.ext_zero f).on_normCo, nrm_normCo _⟩, ?_, ?_⟩
  · rw [← normCo_pull, pull_extZero, ha.nrm.normCo_eq]
  · rw [← normCo_pull, he, map_zero]

theorem scalar (hx : ScalarZero X) (hu : ScalarZero U) (hv : ScalarZero V) : ScalarZero Y := by
  constructor
  · intro he
    exact hu.nonzero (by rw [← act_one f, he, map_zero])
  intro a ha
  have e : pull i (pull f a.val) = pull j (pull g a.val) := by
    rw [← pull_comp, ← pull_comp, h.comm]
  have nz : unitCo X ≠ 0 := fun eq ↦ hx.nonzero (show cl (unitCo X) = 0 by rw [eq, map_zero])
  have hn := Normal.from_class ha
  rcases hu.normal (hn.pull f) (by rw [d_pull, a.d_val, map_zero]) with hf | hf <;>
    rcases hv.normal (hn.pull g) (by rw [d_pull, a.d_val, map_zero]) with hg | hg
  · left
    rw [← a.cl_val_eq,
      h.ext (a := a.val) (b := 0) (by rw [hf, map_zero]) (by rw [hg, map_zero]), map_zero]
  · rw [hf, hg, map_zero, pull_unitCo] at e
    exact (nz e.symm).elim
  · rw [hf, hg, map_zero, pull_unitCo] at e
    exact (nz e).elim
  · right
    rw [← a.cl_val_eq, h.ext (a := a.val) (b := unitCo Y)
      (by rw [hf, pull_unitCo]) (by rw [hg, pull_unitCo])]
    rfl

end CoverSquare

end TopologyByExample.CellLike
