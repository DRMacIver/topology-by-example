/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ArrayFrame

/-!
# Injective squaring in polynomial cohomology

Doubling the multiplicity of every generator takes a basis
monomial to its square. Applied to polynomial cohomology this
detects nonzero classes even in characteristic two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Family

variable {X : SSet.{0}} {I : Type*} {n : ℕ}

/-- Double all multiplicities of a multiset. -/
def double (I : Type*) : Multiset I ↪ Multiset I where
  toFun s := s + s
  inj' := by
    classical
    intro s t e
    apply Multiset.ext.mpr
    intro i
    have h := congrArg (Multiset.count i) e
    simp only [Multiset.count_add] at h
    omega

variable (U : Family X I)

theorem double_deg (s : Multiset I) :
    U.powers.deg (double I s) = U.powers.deg s + U.powers.deg s := by
  simp only [double, Embedding.coeFn_mk, powers, Multiset.map_add, Multiset.sum_add]

theorem double_val (s : Multiset I) :
    U.powers.val (double I s) = sq 0 (U.powers.val s) := by
  simp only [double, Embedding.coeFn_mk, powers, Multiset.map_add, Multiset.prod_add, sq_zero]

theorem square_injective (h : U.powers.Basis) {x : H X} (hx : Pure n x.val)
    (he : x * x = 0) : x = 0 := by
  obtain ⟨s, hs, rfl⟩ := h.spans n x hx
  have ht : U.powers.At (n + n) (s.map (double I)) := by
    intro j hj
    obtain ⟨i, hi, rfl⟩ := mem_map.mp hj
    rw [U.double_deg, hs i hi]
  have hm : U.powers.total (s.map (double I)) = sq 0 (U.powers.total s) := by
    simp only [total, sum_map, U.double_val, map_sum]
  rw [sq_zero, he] at hm
  have e : s = ∅ := by simpa using h.independent _ ht hm
  rw [e, total_empty]

end Family

theorem EM.square_injective {K : Type} {g : K → ℕ} (hg : FiniteDegrees g)
    (hp : ∀ k, 0 < g k) {x : H (EM g)} {n : ℕ}
    (hx : Pure n x.val) (he : x * x = 0) : x = 0 :=
  (frames hp).poly.square_injective ((frames hp).basis hg) hx he

end TopologyByExample.CellLike
