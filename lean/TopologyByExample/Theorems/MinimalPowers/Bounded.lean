/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Coordinates
public import TopologyByExample.Theorems.MinimalPowers.Dual

/-!
# The ideal of sets with a uniform bound on primary exponents

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {K : Type} [CommGroup K] [TopologicalSpace K] {p : ℕ}

open OpenProblems.Solutions.TbeOp0898

variable [IsTopologicalGroup K] [CompactSpace K] [T2Space K] {G : Subgroup K}

variable {J : Type} (ι : Dual K →+ J →₀ ℚ)

/-- The point defined by a homomorphism on a projection of the character group. -/
def onCoordinates (S : Set J) (f : (J →₀ ℚ) →+ roots p) : K :=
  point (((roots p).subtype.comp f).comp ((project S).comp ι))

omit [IsTopologicalGroup K] [T2Space K] in
@[simp] theorem ev_onCoordinates (S : Set J) (f : (J →₀ ℚ) →+ roots p) (a : Dual K) :
    ev (onCoordinates ι S f) a = (f (project S (ι a))).val := ev_point _ _

omit [IsTopologicalGroup K] [T2Space K] in
theorem primary_onCoordinates (S : Set J) (f : (J →₀ ℚ) →+ roots p) :
    Primary p (onCoordinates ι S f) :=
  primary_iff.mpr fun a ↦ (ev_onCoordinates ι S f a).symm ▸ (f _).property

/-- A single exponent suffices throughout the given coordinates. -/
def Bounded (G : Subgroup K) (p : ℕ) (S : Set J) : Prop :=
  ∃ n : ℕ, ∀ f : (J →₀ ℚ) →+ roots p, (onCoordinates ι S f) ^ (p ^ n) ∈ G

variable {ι} {S T : Set J}

theorem Bounded.mono (h : Bounded ι G p T) (hs : S ⊆ T) : Bounded ι G p S := by
  obtain ⟨n, hn⟩ := h
  refine ⟨n, fun f ↦ ?_⟩
  have he : onCoordinates ι S f = onCoordinates ι T (f.comp (project S)) := by
    apply eq_of_ev
    intro a
    simp only [ev_onCoordinates, AddMonoidHom.comp_apply, project_mono hs]
  rw [he]
  exact hn _

omit [IsTopologicalGroup K] [T2Space K] [CompactSpace K] [TopologicalSpace K] in
theorem later_mem {x : K} {m n : ℕ} (h : x ^ (p ^ m) ∈ G) (hm : m ≤ n) :
    x ^ (p ^ n) ∈ G := by
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hm
  rw [pow_add, pow_mul]
  exact G.pow_mem h _

theorem Bounded.union (h : Bounded ι G p S) (k : Bounded ι G p T) :
    Bounded ι G p (S ∪ T) := by
  obtain ⟨n, hn⟩ := h
  obtain ⟨m, hm⟩ := k
  refine ⟨max n m, fun f ↦ ?_⟩
  have he : onCoordinates ι (S ∪ T) f =
      onCoordinates ι S f * onCoordinates ι T (f.comp (project Sᶜ)) := by
    apply eq_of_ev
    intro a
    have em (x y : K) : ev (x * y) a = ev x a + ev y a :=
      congrArg Additive.ofMul (map_mul a.toMul x y)
    rw [em]
    simp only [ev_onCoordinates, AddMonoidHom.comp_apply, project_union, map_add,
      AddSubgroup.coe_add]
  rw [he, mul_pow]
  exact G.mul_mem (later_mem (hn _) (le_max_left _ _)) (later_mem (hm _) (le_max_right _ _))

end TopologyByExample.MinimalPowers
