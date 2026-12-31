/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.SeparationQuotient.Basic

/-!
# Countable covers in an ω-narrow group

Choose small neighborhoods and countable translating covers on each side. Their
common refinement controls both left and right quotients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NarrowRefinement

open TopologicalSpace

/-- Open identity neighborhoods in the original group. -/
abbrev N (G : Type) [Group G] [TopologicalSpace G] :=
  {U : Set G // IsOpen U ∧ (1 : G) ∈ U}

variable {G : Type} [Group G] [TopologicalSpace G]

/-- The entire group as an identity neighborhood. -/
def whole (G : Type) [Group G] [TopologicalSpace G] : N G :=
  ⟨univ, isOpen_univ, mem_univ _⟩

instance : Nonempty (N G) := ⟨whole G⟩

/-- Intersect two identity neighborhoods. -/
def both (U V : N G) : N G :=
  ⟨U.val ∩ V.val, U.property.1.inter V.property.1, U.property.2, V.property.2⟩

variable [IsTopologicalGroup G]

theorem exists_small (U : N G) :
    ∃ V : N G, (∀ x ∈ V.val, x⁻¹ ∈ V.val) ∧
      ∀ x ∈ V.val, ∀ y ∈ V.val, x * y ∈ U.val := by
  obtain ⟨W, ho, h, hw⟩ := exists_open_nhds_one_split (U.property.1.mem_nhds U.property.2)
  refine ⟨⟨W ∩ (fun x : G ↦ x⁻¹) ⁻¹' W, ho.inter (ho.preimage continuous_inv),
    h, by simpa using h⟩, ?_, fun _ ha _ hb ↦ hw _ ha.1 _ hb.1⟩
  exact fun x hx ↦ ⟨hx.2, by simpa using hx.1⟩

/-- A symmetric neighborhood whose square lies in U. -/
def small (U : N G) : N G := Classical.choose (exists_small U)

theorem inv_small {U : N G} {x : G} (hx : x ∈ (small U).val) : x⁻¹ ∈ (small U).val :=
  (Classical.choose_spec (exists_small U)).1 x hx

theorem mul_small {U : N G} {x y : G} (hx : x ∈ (small U).val)
    (hy : y ∈ (small U).val) : x * y ∈ U.val :=
  (Classical.choose_spec (exists_small U)).2 x hx y hy

theorem small_subset (U : N G) : (small U).val ⊆ U.val :=
  fun x hx ↦ by simpa using mul_small hx (small U).property.2

theorem triple {U : N G} {x y : G} (hx : x ∈ (small (small U)).val)
    (hy : y ∈ (small U).val) : x * y ∈ U.val :=
  mul_small (small_subset _ hx) hy

variable (h : IsOmegaNarrowGroup G)

include h in
theorem centers (U : N G) :
    ∃ c : ℕ → G, ∀ x, ∃ n, ∃ u ∈ (small U).val, c n * u = x := by
  obtain ⟨D, hd, hu⟩ := h.2 _ (small U).property.1 (small U).property.2
  obtain ⟨g, hg, _⟩ := iUnion₂_eq_univ_iff.mp hu 1
  obtain ⟨c, rfl⟩ := hd.exists_eq_range ⟨g, hg⟩
  refine ⟨c, fun x ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hx⟩ := iUnion₂_eq_univ_iff.mp hu x
  exact ⟨n, hx⟩

/-- Centers of a countable translating cover. -/
def anchor (h : IsOmegaNarrowGroup G) (U : N G) : ℕ → G :=
  Classical.choose (centers h U)

/-- A cell of the left translating cover. -/
def cell (h : IsOmegaNarrowGroup G) (U : N G) (n : ℕ) : Set G :=
  (fun u ↦ anchor h U n * u) '' (small U).val

theorem covered (U : N G) (x : G) : ∃ n, x ∈ cell h U n :=
  Classical.choose_spec (centers h U) x

theorem close {h : IsOmegaNarrowGroup G} {U : N G} {n : ℕ} {x y : G}
    (hx : x ∈ cell h U n) (hy : y ∈ cell h U n) : x⁻¹ * y ∈ U.val := by
  obtain ⟨u, hu, rfl⟩ := hx
  obtain ⟨v, hv, rfl⟩ := hy
  simpa only [mul_inv_rev, mul_assoc, inv_mul_cancel_left] using mul_small (inv_small hu) hv

theorem covered_right (U : N G) (x : G) :
    ∃ n, ∃ u ∈ (small U).val, x = u * (anchor h U n)⁻¹ := by
  obtain ⟨n, u, hu, he⟩ := covered h U x⁻¹
  exact ⟨n, u⁻¹, inv_small hu, by simp [← mul_inv_rev, he]⟩

/-- One of the neighborhoods used to control conjugation. -/
def guard (h : IsOmegaNarrowGroup G) (U : N G) (n : ℕ) : N G :=
  let c := anchor h (small U) n
  ⟨(fun x ↦ c⁻¹ * x * c) ⁻¹' (small (small U)).val,
    (small (small U)).property.1.preimage (by fun_prop),
    by simpa using (small (small U)).property.2⟩

theorem conjugate (U : N G) (g : G) :
    ∃ n, ∀ x ∈ (guard h U n).val, g * x * g⁻¹ ∈ U.val := by
  obtain ⟨n, u, hu, rfl⟩ := covered_right h (small U) g
  refine ⟨n, fun x hx ↦ ?_⟩
  let c := anchor h (small U) n
  have hx' : c⁻¹ * x * c ∈ (small (small U)).val := hx
  have he := mul_small (mul_small hu hx') (small_subset _ (inv_small hu))
  simpa only [c, mul_inv_rev, inv_inv, mul_assoc] using he

/-- One coloring simultaneously controls both quotients. -/
def color (h : IsOmegaNarrowGroup G) (U : N G) (x : G) : ℕ :=
  Nat.pair (Classical.choose (covered h U x)) (Classical.choose (covered h U x⁻¹))

theorem both_close {h : IsOmegaNarrowGroup G} {U : N G} {x y : G}
    (he : color h U x = color h U y) : x⁻¹ * y ∈ U.val ∧ x * y⁻¹ ∈ U.val := by
  obtain ⟨h₁, h₂⟩ := Nat.pair_eq_pair.mp he
  constructor
  · exact close (h₁ ▸ Classical.choose_spec (covered h U x))
      (Classical.choose_spec (covered h U y))
  · have hh := close (h₂ ▸ Classical.choose_spec (covered h U x⁻¹))
      (Classical.choose_spec (covered h U y⁻¹))
    simpa using hh

end TopologyByExample.OpenProblems.Resolved.NarrowRefinement
