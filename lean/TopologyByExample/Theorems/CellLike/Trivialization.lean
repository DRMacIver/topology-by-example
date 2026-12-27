/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Principal

/-!
# Trivializing a principal extension

A family of primitives over a simplicial map provides product coordinates
over that map. On each simplex the inverse subtracts the chosen family
from the universal primitives.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Classifier

variable {B E X : SSet.{0}} {K : Type} {g : K → ℕ} {f : E ⟶ B} {n : ℕ}

namespace Principal

variable (P : Principal f g)

/-- A lift of a specified map together with a free fibre parameter. -/
structure Trivialization (u : X ⟶ B) where
  /-- Chosen primitives over the map. -/
  c : K → Co X
  normal : ∀ k, Normal (g k) (c k)
  boundary : ∀ k, d (c k) = pull u (P.a k)
  /-- The actual product map. -/
  map : X ⊗ EM g ⟶ E
  over : map ≫ f = fst _ _ ≫ u
  value : ∀ k, pull map (P.b k) = pull (fst _ _) (c k) + pull (snd _ _) (cocycle g k)

theorem trivialize (u : X ⟶ B) (c : K → Co X)
    (hn : ∀ k, Normal (g k) (c k)) (hd : ∀ k, d (c k) = pull u (P.a k)) :
    ∃ D : P.Trivialization u, D.c = c := by
  let z : K → Co (X ⊗ EM g) :=
    fun k ↦ pull (fst _ _) (c k) + pull (snd _ _) (cocycle g k)
  have hz (k) : Normal (g k) (z k) :=
    ((hn k).pull _).add ((Classifier.normal g True k).pull _)
  have he (k) : d (z k) = pull (fst _ (EM g) ≫ u) (P.a k) := by
    unfold z
    rw [map_add, d_pull, d_pull, hd, Classifier.cycle, map_zero, add_zero, pull_comp]
  obtain ⟨v, ⟨hv, he⟩, _⟩ := P.property _ _ hz he
  exact ⟨⟨c, hn, hd, v, hv, he⟩, rfl⟩

theorem simplex_ext {x y : E _⦋n⦌} (he : f.app _ x = f.app _ y)
    (hb : ∀ k, pull (SSet.yonedaEquiv.symm x) (P.b k) =
      pull (SSet.yonedaEquiv.symm y) (P.b k)) : x = y := by
  refine SSet.yonedaEquiv.symm.injective (P.ext ?_ hb)
  rw [SSet.yonedaEquiv_symm_comp, SSet.yonedaEquiv_symm_comp, he]

namespace Trivialization

variable {P} {u : X ⟶ B} (D : P.Trivialization u)

theorem over_apply (x : X _⦋n⦌) (z : EM g _⦋n⦌) :
    f.app _ (D.map.app _ (x, z)) = u.app _ x :=
  congrArg (fun h : X ⊗ EM g ⟶ B ↦ h.app (Opposite.op ⦋n⦌) (x, z)) D.over

theorem value_apply (x : X _⦋n⦌) (z : EM g _⦋n⦌) (k : K) :
    pull (SSet.yonedaEquiv.symm (D.map.app _ (x, z))) (P.b k) =
      pull (SSet.yonedaEquiv.symm x) (D.c k) + z.val k := by
  rw [← SSet.yonedaEquiv_symm_comp, pull_comp, D.value, map_add,
    ← pull_comp, SSet.yonedaEquiv_symm_comp, ← pull_comp, SSet.yonedaEquiv_symm_comp]
  exact congrArg (_ + ·) (on_simplex z k)

theorem fiber (x : X _⦋n⦌) (y : E _⦋n⦌) (he : f.app _ y = u.app _ x) :
    ∃! z : EM g _⦋n⦌, D.map.app _ (x, z) = y := by
  let t : K → Co (Simplex n) := fun k ↦ pull (SSet.yonedaEquiv.symm x) (D.c k) +
    pull (SSet.yonedaEquiv.symm y) (P.b k)
  have ht : Admissible g True t := by
    intro k
    refine ⟨((D.normal k).pull _).add ((P.normal k).pull _), fun _ ↦ ?_⟩
    unfold t
    rw [map_add, d_pull, d_pull, D.boundary, P.boundary, ← pull_comp, ← pull_comp,
      SSet.yonedaEquiv_symm_comp, SSet.yonedaEquiv_symm_comp, he, twice_zero]
  refine ⟨⟨t, ht⟩, P.simplex_ext ((D.over_apply _ _).trans he.symm) ?_, ?_⟩
  · intro k
    exact (D.value_apply x ⟨t, ht⟩ k).trans (cancel_left _ _)
  · intro z hz
    refine Subtype.ext (funext fun k ↦ ?_)
    have h := D.value_apply x z k
    rw [hz] at h
    change z.val k = t k
    unfold t
    rw [h, cancel_left]

theorem trace {p : ℕ} (u : Simplex p ⟶ B) (D : P.Trivialization u)
    (k : K) (hk : 0 < g k) (i : Fin (p + 1)) :
    pull (along i (EM g) ≫ D.map) (P.b k) = cocycle g k := by
  rw [pull_comp, D.value, map_add, (D.normal k).vertex_zero hk, zero_add,
    ← pull_comp, along_snd, pull_id]

end Trivialization

end Principal

end TopologyByExample.CellLike
