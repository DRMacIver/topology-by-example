/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Mayer
public import TopologyByExample.Theorems.CellLike.ExactLifting

/-!
# Injectivity on both projections of the connecting correspondence

For a union of two acyclic pieces, a pair vanishes on either
side exactly when it vanishes on the other.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace CoverSquare

variable {X U V Y : SSet.{0}} {i : X ⟶ U} {j : X ⟶ V} {f : U ⟶ Y} {g : V ⟶ Y}
  {p q : ℕ} {x x' : H X} {y y' : H Y} {h : CoverSquare i j f g}

namespace Link

variable (u : h.Link p x y)

include u

theorem right_zero [Mono i] [Mono f] (hx : x = 0) : y = 0 := by
  have hc := u.start.trans hx
  have he : ∃ z, Normal p z ∧ d z = 0 ∧ pull i z = pull i u.b := by
    by_cases hp : 0 < p
    · exact (u.piece.pull i).adjust i u.closed hc hp
    have hp' := Nat.eq_zero_of_not_pos hp
    have hz := (show Normal 0 (pull i u.b) by rw [← hp']; exact u.piece.pull i)
    exact ⟨0, Normal.zero _, map_zero _, by rw [map_zero, hz.degree_zero_exact u.closed hc]⟩
  obtain ⟨z, hz, hd, hi⟩ := he
  obtain ⟨c, _, hf, hg⟩ := h.glue (u.piece.add hz) (by rw [map_add, hi, twice_zero])
  have hd' : d c = u.a := by
    apply h.ext
    · rw [← d_pull, hf, map_add, u.primitive, hd, add_zero]
    · rw [← d_pull, hg, map_zero, u.vanishes]
  rw [← u.finish, ← hd', cl_d]

theorem left_zero (hu : Acyclic U) (hv : Acyclic V) (hy : y = 0) : x = 0 := by
  by_cases hp : 0 < p
  · obtain ⟨c, hc, hd⟩ := u.union.primitive u.cycle (u.finish.trans hy)
    have hd₁ : d (u.b + pull f c) = 0 := by
      rw [map_add, u.primitive, d_pull, hd, twice_zero]
    have hd₂ : d (pull g c) = 0 := by rw [d_pull, hd, u.vanishes]
    have e₁ := hu.zero (u.piece.add (hc.pull f)).pure.on_cl hp
    have e₂ := hv.zero (hc.pull g).pure.on_cl hp
    have he := congrArg (act i) e₁
    have he' := congrArg (act j) e₂
    rw [act_cl _ hd₁, map_add, ← pull_comp, h.comm, pull_comp, map_add, u.start,
      ← act_cl _ hd₂, he', map_zero, add_zero, map_zero] at he
    exact he
  · exact u.reduced (Nat.eq_zero_of_not_pos hp)

theorem left (hu : Acyclic U) (hv : Acyclic V) (v : h.Link p x' y) : x = x' :=
  eq_of_sum_zero ((u.add v).left_zero hu hv (twice_zero _))

theorem right [Mono i] [Mono f] (v : h.Link p x y') : y = y' :=
  eq_of_sum_zero ((u.add v).right_zero (twice_zero _))

end Link

end CoverSquare

end TopologyByExample.CellLike
