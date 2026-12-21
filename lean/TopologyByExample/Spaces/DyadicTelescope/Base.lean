/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGDegreeSphere
public import TopologyByExample.Spaces.CWManifoldBase
public import Mathlib.Topology.Maps.Proper.CompactlyGenerated

/-!
# The telescope of a degree-two map on the five-sphere

Map each cylinder in a Euclidean space, using the height, a straight-line
interpolation from the identity to the attaching map, and a copy of the
original sphere scaled down to zero at both ends. Height makes the map
from the disjoint union proper.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.DyadicTelescope

/-- The ambient vector space for the spheres. -/
abbrev E := EuclideanSpace ℝ (Fin 6)

/-- The cross section at integral heights. -/
abbrev S := EuclSphere 5

/-- Reflection through a hyperplane perpendicular to the input. -/
def step : C(S, S) := CWGDegree.turn (CWManifolds.euclSphereSouthPole 5)

/-- The parameters for the successive cylinders. -/
abbrev Params := ℕ × I × S

/-- The last component separates points away from the seams. -/
def code (a : Params) : ℝ × E × E :=
  let s := a.2.1.val
  let x := a.2.2
  (a.1 + s, (1 - s) • x.val + s • (step x).val, (s * (1 - s)) • x.val)

/-- Telescope with its Euclidean subspace topology. -/
abbrev Space := range code

/-- Parametrise the whole space by cylinders. -/
def proj (a : Params) : Space := ⟨code a, mem_range_self a⟩

/-- The point at height `n + s` on the cylinder over `x`. -/
def pt (n : ℕ) (s : I) (x : S) := proj (n, s, x)

/-- The first Euclidean coordinate. -/
def height : C(Space, ℝ) := ⟨fun x ↦ x.val.1, continuous_subtypeVal.fst⟩

@[simp] theorem height_pt (n : ℕ) (s : I) (x : S) :
    height (pt n s x) = (n : ℝ) + s := rfl

/-- Each outgoing end is identified with its image at the next level. -/
theorem seam (n : ℕ) (x : S) : pt n 1 x = pt (n + 1) 0 (step x) := by
  apply Subtype.ext
  simp [pt, proj, code]

theorem continuous_code : Continuous code := by
  have : Continuous (fun a : Params ↦ (a.1 : ℝ)) :=
    (continuous_of_discreteTopology (f := Nat.cast (R := ℝ))).comp continuous_fst
  unfold code
  fun_prop

theorem continuous_proj : Continuous proj := continuous_code.subtype_mk _

theorem continuous_pt (n : ℕ) : Continuous (fun z : I × S ↦ pt n z.1 z.2) :=
  continuous_proj.comp (continuous_const.prodMk continuous_id)

theorem surjective_proj : Surjective proj := by
  rintro ⟨_, a, rfl⟩
  exact ⟨a, rfl⟩

theorem proper : IsProperMap code := by
  refine isProperMap_iff_isCompact_preimage.mpr ⟨continuous_code, fun K hK ↦ ?_⟩
  obtain ⟨r, hr⟩ := (hK.image (continuous_fst (X := ℝ) (Y := E × E))).bddAbove
  obtain ⟨N, hN⟩ := exists_nat_gt r
  refine ((finite_Iic N).isCompact.prod (isCompact_univ (X := I × S))).of_isClosed_subset
    (hK.isClosed.preimage continuous_code) ?_
  rintro ⟨n, s, x⟩ hx
  have he : (n : ℝ) + s.val ≤ r := hr ⟨code (n, s, x), hx, rfl⟩
  have hn : (n : ℝ) ≤ N := by linarith [s.property.1]
  exact ⟨show n ≤ N by exact_mod_cast hn, mem_univ _⟩

theorem closed : IsClosed (range code) := proper.isClosedMap.isClosed_range

theorem quotient : IsQuotientMap proj := by
  refine IsClosedMap.isQuotientMap ?_ continuous_proj surjective_proj
  intro U hu
  have eq : proj '' U = Subtype.val ⁻¹' (code '' U) := by
    ext y
    exact ⟨fun ⟨a, ha, he⟩ ↦ ⟨a, ha, congrArg Subtype.val he⟩,
      fun ⟨a, ha, he⟩ ↦ ⟨a, ha, Subtype.ext he⟩⟩
  rw [eq]
  exact (proper.isClosedMap _ hu).preimage continuous_subtypeVal

private theorem inside {m n : ℕ} {s t : I} {x y : S} (hs : s ≠ 1) (ht : t ≠ 1)
    (h : pt m s x = pt n t y) : m = n ∧ s = t ∧ x = y := by
  have he := congrArg height h
  rw [height_pt, height_pt] at he
  have h₁ : s.val < 1 := lt_of_le_of_ne s.property.2 (fun e ↦ hs (Subtype.ext e))
  have h₂ : t.val < 1 := lt_of_le_of_ne t.property.2 (fun e ↦ ht (Subtype.ext e))
  have hn : m = n := by
    have hmn : (m : ℝ) < ↑(n + 1) := by push_cast; linarith [s.property.1]
    have hnm : (n : ℝ) < ↑(m + 1) := by push_cast; linarith [t.property.1]
    exact le_antisymm (Nat.le_of_lt_succ (by exact_mod_cast hmn))
      (Nat.le_of_lt_succ (by exact_mod_cast hnm))
  subst n
  have hst := Subtype.ext (add_left_cancel he) (p := fun r : ℝ ↦ r ∈ I)
  subst t
  refine ⟨rfl, rfl, Subtype.ext ?_⟩
  by_cases h0 : s.val = 0
  · have e := congrArg (fun p : Space ↦ p.val.2.1) h
    simpa [pt, proj, code, h0] using e
  · exact smul_right_injective E (mul_ne_zero h0 (sub_ne_zero.mpr h₁.ne'))
      (congrArg (fun p : Space ↦ p.val.2.2) h)

/-- Agreement across successive seams suffices for descent to the telescope. -/
theorem compatible {Y : Type*} (g : Params → Y)
    (hg : ∀ n x, g (n, 1, x) = g (n + 1, 0, step x))
    {a b : Params} (h : proj a = proj b) : g a = g b := by
  have norm (a : Params) : ∃ n s x, s ≠ (1 : I) ∧ proj a = pt n s x ∧ g a = g (n, s, x) := by
    rcases a with ⟨n, s, x⟩
    by_cases e : s = 1
    · subst s
      exact ⟨_, _, _, zero_ne_one, seam n x, hg n x⟩
    · exact ⟨n, s, x, e, rfl, rfl⟩
  obtain ⟨m, s, x, hs, ha, ga⟩ := norm a
  obtain ⟨n, t, y, ht, hb, gb⟩ := norm b
  obtain ⟨rfl, rfl, rfl⟩ := inside hs ht (ha.symm.trans (h.trans hb))
  exact ga.trans gb.symm

end TopologyByExample.DyadicTelescope
