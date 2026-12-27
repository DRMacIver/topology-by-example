/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachTietze
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Tietze extension from the base and sides of a cylinder

For a closed subset of a normal space and a compact second-countable
Hausdorff parameter space, extend a map from the vertical part by currying
and then correct its values along the base. The product need not be normal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NormalHomotopy

variable {X K : Type*}

/-- The given part of a parametrised family, with initial parameter p. -/
def face (A : Set X) (p : K) : Set (X × K) :=
  (A ×ˢ (univ : Set K)) ∪ ((univ : Set X) ×ˢ {p})

theorem mem_face {A : Set X} {p : K} {z : X × K} :
    z ∈ face A p ↔ z.1 ∈ A ∨ z.2 = p := by simp [face]

variable [TopologicalSpace X] [TopologicalSpace K] {A : Set X}

theorem isClosed_face [T1Space K] (hA : IsClosed A) (p : K) :
    IsClosed (face A p) :=
  (hA.prod isClosed_univ).union (isClosed_univ.prod isClosed_singleton)

variable [NormalSpace X] [CompactSpace K] [T2Space K] [SecondCountableTopology K]

/-- Maps to separable real Banach spaces extend from the base and sides
of any such cylinder, even if the whole cylinder is nonnormal. -/
theorem extend_banach {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] [SeparableSpace E] (hA : IsClosed A) {p : K} (f : C(face A p, E)) :
    ∃ g : C(X × K, E), ∀ a : face A p, g a = f a := by
  let i : C(A × K, face A p) :=
    ⟨fun z ↦ ⟨(z.1.val, z.2), mem_face.mpr (.inl z.1.property)⟩, by fun_prop⟩
  let j : C(X, face A p) := ⟨fun x ↦ ⟨(x, p), mem_face.mpr (.inr rfl)⟩, by fun_prop⟩
  have := BanachExtension.tietze C(K, E)
  obtain ⟨F, hF⟩ := (f.comp i).curry.exists_restrict_eq hA
  let k : C(X × K, X × K) := ⟨fun z ↦ (z.1, p), by fun_prop⟩
  refine ⟨F.uncurry - F.uncurry.comp k + (f.comp j).comp (.fst), ?_⟩
  rintro ⟨⟨x, t⟩, h⟩
  change F x t - F x p + f (j x) = _
  rcases mem_face.mp h with hx | he
  · have heq (s : K) : F x s = f (i (⟨x, hx⟩, s)) :=
      DFunLike.congr_fun (DFunLike.congr_fun hF ⟨x, hx⟩) s
    rw [heq, heq]
    change _ - f (j x) + f (j x) = _
    rw [sub_add_cancel]
    rfl
  · change t = p at he
    subst t
    rw [sub_self, zero_add]
    rfl

open unitInterval

/-- Maps to arbitrary powers of the unit interval extend across the cylinder. -/
theorem extend_cube {J : Type*} (hA : IsClosed A) {p : K} (f : C(face A p, J → I)) :
    ∃ g : C(X × K, J → I), ∀ a : face A p, g a = f a := by
  let F (i : J) : C(face A p, ℝ) := ⟨fun a ↦ f a i, by fun_prop⟩
  choose g hg using fun i ↦ extend_banach hA (F i)
  refine ⟨⟨fun x i ↦ projIcc 0 1 zero_le_one (g i x),
    continuous_pi fun i ↦ continuous_projIcc.comp (g i).continuous⟩, fun a ↦ ?_⟩
  funext i
  change projIcc 0 1 zero_le_one (g i a) = f a i
  rw [hg]
  exact projIcc_val zero_le_one (f a i)

/-- Maps to arbitrary powers of the real line extend across the cylinder. -/
theorem extend_power {J : Type*} (hA : IsClosed A) {p : K} (f : C(face A p, J → ℝ)) :
    ∃ g : C(X × K, J → ℝ), ∀ a : face A p, g a = f a := by
  let F (i : J) : C(face A p, ℝ) := ⟨fun a ↦ f a i, by fun_prop⟩
  choose g hg using fun i ↦ extend_banach hA (F i)
  exact ⟨⟨fun x i ↦ g i x, continuous_pi fun i ↦ (g i).continuous⟩, fun a ↦
    funext fun i ↦ hg i a⟩

end TopologyByExample.NormalHomotopy
