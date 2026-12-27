/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Cyclic

/-!
# A compact Moore space in cylinder coordinates

The bottom of a cylinder is collapsed to one point. At the top we
identify all rotations by seventh roots of unity. An explicit image
realizes this quotient as a compact Hausdorff space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

namespace Moore

/-- The cyclic group of order seven. -/
abbrev D := Cyc 7

/-- Its standard character. -/
abbrev phase := Cyc.phase 7

theorem phase_surj (z : Circle) (h : z ^ 7 = 1) : ∃ d : D, phase d = z := by
  let w : rootsOfUnity 7 Circle := ⟨toUnits z, by ext; simp [h]⟩
  obtain ⟨d,hd⟩ := (bijective_rootsOfUnityAddChar 7).surjective w
  exact ⟨Multiplicative.ofAdd d, congrArg (fun x : rootsOfUnity 7 Circle ↦ (x.val : Circle)) hd⟩

/-- Coordinates detecting the desired boundary identifications. -/
def coords (p : I × Circle) : I × ℂ × ℂ :=
  (p.1, ((p.1 : ℝ) * (1 - (p.1 : ℝ))) • (p.2 : ℂ), (p.1 : ℝ) • ((p.2 : ℂ) ^ 7))

theorem continuous_coords : Continuous coords := by
  unfold coords
  fun_prop

/-- Disk with the boundary quotiented by the group of order seven. -/
abbrev M := range coords

instance : CompactSpace M := isCompact_iff_compactSpace.mp (isCompact_range continuous_coords)

/-- Image of a cylinder coordinate. -/
def point (r : I) (z : Circle) : M := ⟨coords (r,z), mem_range_self (r,z)⟩

theorem continuous_point : Continuous (uncurry point) :=
  continuous_coords.subtype_mk _

theorem onto : Surjective (uncurry point) := by
  rintro ⟨_,⟨⟨r,z⟩,rfl⟩⟩
  exact ⟨(r,z),rfl⟩

theorem zero (z w : Circle) : point 0 z = point 0 w := by
  apply Subtype.ext
  simp [point, coords]

theorem top (d : D) (z : Circle) : point 1 (phase d * z) = point 1 z := by
  apply Subtype.ext
  simp [point, coords, mul_pow, ← Circle.coe_pow, Cyc.power]

theorem eq {r s : I} {z w : Circle} (h : point r z = point s w) :
    r = s ∧ (r = 0 ∨ z = w ∨ r = 1 ∧ ∃ d : D, w = phase d * z) := by
  have hc : coords (r,z) = coords (s,w) := congrArg Subtype.val h
  obtain rfl : r = s := congrArg Prod.fst hc
  refine ⟨rfl,?_⟩
  by_cases h₀ : r = 0
  · exact .inl h₀
  by_cases h₁ : r = 1
  · subst r
    have he : z ^ 7 = w ^ 7 := by
      apply Subtype.ext
      simpa [coords, Circle.coe_pow] using congrArg (fun p ↦ p.2.2) hc
    obtain ⟨d,hd⟩ := phase_surj (w / z) (by rw [div_pow, he, div_self'])
    exact .inr (.inr ⟨rfl,d,by rw [hd, div_mul_cancel]⟩)
  have he : (r : ℝ) * (1 - (r : ℝ)) ≠ 0 := mul_ne_zero (fun h ↦ h₀ (Subtype.ext h))
    (sub_ne_zero.mpr fun h ↦ h₁ (Subtype.ext h.symm))
  exact .inr (.inl (Subtype.ext (smul_right_injective ℂ he (congrArg (fun p ↦ p.2.1) hc))))

/-- Continuity of a map from a compact parameter times the cylinder,
constant on the equivalence classes, suffices for descent. -/
theorem paste {A B : Type} [TopologicalSpace A] [CompactSpace A] [T2Space A]
    [TopologicalSpace B] {f : A × I × Circle → B} (hf : Continuous f)
    (h₀ : ∀ a z w, f (a, 0, z) = f (a, 0, w))
    (h₁ : ∀ a d z, f (a, 1, phase d * z) = f (a, 1, z)) :
    ∃ g : A × M → B, Continuous g ∧ ∀ a r z, g (a, point r z) = f (a,r,z) := by
  have hq : IsQuotientMap (Prod.map (id : A → A) (uncurry point)) :=
    .of_surjective_continuous (Function.surjective_id.prodMap onto)
      (continuous_id.prodMap continuous_point)
  have he (p q : A × I × Circle)
      (h : Prod.map id (uncurry point) p = Prod.map id (uncurry point) q) : f p = f q := by
    rcases p with ⟨a,r,z⟩
    rcases q with ⟨b,s,w⟩
    obtain rfl : a = b := congrArg Prod.fst h
    obtain ⟨rfl,h'⟩ := eq (congrArg Prod.snd h)
    rcases h' with rfl | rfl | ⟨rfl,d,rfl⟩
    · exact h₀ _ _ _
    · rfl
    · exact (h₁ _ _ _).symm
  obtain ⟨g,hg,hg'⟩ := of_quotient hq hf he
  exact ⟨g,hg,fun a r z ↦ hg' (a,r,z)⟩

theorem cases (x : M) : ∃ r z, x = point r z := by
  obtain ⟨⟨r,z⟩,rfl⟩ := onto x
  exact ⟨r,z,rfl⟩

/-- The common point at the bottom. -/
def bottom : M := point 0 1

/-- The Moore space with the trivial action. -/
abbrev base (G : Type) [Group G] : Base G := Base.trivial G M

theorem rotate_exists : ∃ g : Circle × M → M, Continuous g ∧
    ∀ a r z, g (a, point r z) = point r (a * z) := by
  let f : Circle × I × Circle → M := fun p ↦ point p.2.1 (p.1 * p.2.2)
  have h : Continuous f := continuous_point.comp
    (continuous_snd.fst.prodMk (continuous_fst.mul continuous_snd.snd))
  refine paste h (fun _ _ _ ↦ zero _ _) ?_
  intro a d z
  change point 1 (a * (phase d * z)) = point 1 (a * z)
  rw [mul_left_comm,top]

/-- Rotate the circle coordinate on the Moore space. -/
def rotate (z : Circle) (x : M) : M := rotate_exists.choose (z,x)

theorem continuous_rotate : Continuous (uncurry rotate) := rotate_exists.choose_spec.1

theorem rotate_point (a : Circle) (r : I) (z : Circle) :
    rotate a (point r z) = point r (a * z) := rotate_exists.choose_spec.2 _ _ _

theorem rotate_one (x : M) : rotate 1 x = x := by
  obtain ⟨r,z,rfl⟩ := cases x
  rw [rotate_point,one_mul]

end Moore

end TopologyByExample.MaltsevCompact.K
