/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.BoundaryStep
public import TopologyByExample.Forcing.PointChains.Formula.Terms

/-!
# A formula for the fixed clopen algebra condition

Store the ground space and its family of exceptions in a single parameter.
The cover test for a family of clopens is absolute for the finite
subfamilies used here.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel TreePoset FarRelationRows CaptureFormula
open PointProduct.Single.Formula (term_fst term_snd)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A : Boundary.{u}}

/-- A single parameter for the ground space and its exceptions. -/
def key (A : Boundary.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair (ZFSet.pair A.T.K A.T.X) (ZFSet.pair A.T.R A.T.B))
    (ZFSet.pair A.T.tails A.J)

theorem Ready.key_mem (h : A.Ready V) : A.key ∈ V :=
  pair_mem (pair_mem (pair_mem h.mem.k_mem h.mem.x_mem) (pair_mem h.mem.r_mem h.mem.b_mem))
    (pair_mem h.mem.tails_mem h.exceptions)

/-- Recover the ground data from a parameter. -/
def read (z : ZFSet.{u}) : Boundary.{u} :=
  ⟨⟨fst (fst (fst z)), snd (fst (fst z)), fst (snd (fst z)), snd (snd (fst z)),
    fst (snd z)⟩, snd (snd z)⟩

@[simp] theorem read_key (A : Boundary.{u}) : read A.key = A := by simp [key, read]

private theorem uniform_components : Uniform.{u} fun V _ ρ ↦
    (Boundary.mk ⟨ρ 0, ρ 1, ρ 2, ρ 3, ρ 4⟩ (ρ 5)).Holds V := by
  have h : Uniform.{u} fun V _ ρ ↦ ∀ E ∈ V,
      (E ⊆ ρ 3 ∧ ∀ b ∈ E, ∀ F ∈ finSubsetsIn V (ρ 3),
        b ⊆ ZFSet.sUnion F → ∃ c ∈ F, c ∈ E) →
      ∀ p ∈ ρ 2, (∀ U ∈ ρ 3, p ∈ U → ∀ J ∈ ρ 5, ∃ b ∈ E, b ⊆ U \ J) →
        ∃ a ∈ aleph1In V, ∀ x ∈ ρ 1, ZFSet.pair (ZFSet.pair p a) x ∈ ρ 4 →
          ∀ b ∈ ρ 3, x ∈ b → b ∈ E := by
    uform_auto
  refine h.of_iff fun V _ ρ hρ ↦ forall_congr' fun E ↦ forall_congr' fun _ ↦ ?_
  exact imp_congr (hit_iff (A := ⟨⟨ρ 0, ρ 1, ρ 2, ρ 3, ρ 4⟩, ρ 5⟩) (hρ 3)).symm Iff.rfl

theorem uniform_read : Uniform.{u} fun V _ ρ ↦ (read (ρ 0)).Holds V :=
  uniform_components.substitute (.cons (term_fst (term_fst (term_fst (.var 0))))
    (.cons (term_snd (term_fst (term_fst (.var 0))))
      (.cons (term_fst (term_snd (term_fst (.var 0))))
        (.cons (term_snd (term_snd (term_fst (.var 0))))
          (.cons (term_fst (term_snd (.var 0))) (.last (term_snd (term_snd (.var 0)))))))))

end TopologyByExample.Forcing.Tracked.Boundary
