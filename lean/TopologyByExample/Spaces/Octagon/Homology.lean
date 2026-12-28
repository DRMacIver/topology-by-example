/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.BridgeMiddle
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.MayerVietorisNaturality

/-!
# Integral homology of a double mapping cylinder

Transport the Mayer–Vietoris sequence along the deformation retractions
of the two open sides and their overlap. The boundary then takes values
in the homology of the common source. Its naturality tracks maps between
different cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

variable {A X Y : Type} [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]

/-- Integral singular homology. -/
abbrev H (X : Type) [TopologicalSpace X] (n : ℕ) : Type := SingularHomology ℤ X n

/-- The linear map induced on integral homology. -/
def hmap (f : C(X, Y)) (n : ℕ) : H X n →ₗ[ℤ] H Y n := (singularHomologyMap ℤ f n).hom

@[simp]
theorem hmap_id (n : ℕ) (x : H X n) : hmap (.id X) n x = x := by
  rw [hmap, singularHomologyMap_id]
  rfl

theorem hmap_comp (f : C(X, Y)) (g : C(A, X)) (n : ℕ) (z : H A n) :
    hmap (f.comp g) n z = hmap f n (hmap g n z) := by
  rw [hmap, singularHomologyMap_comp]
  rfl

theorem hmap_homotopic {f g : C(X, Y)} (h : f.Homotopic g) (n : ℕ) :
    hmap f n = hmap g n := by rw [hmap, hmap, singularHomologyMap_congr_homotopic ℤ h]

theorem hmap_equiv (e : X ≃ₕ Y) (n : ℕ) : Bijective (hmap e.toFun n) :=
  (homotopyEquivSingularHomologyEquiv ℤ e n).bijective

namespace Bridge

attribute [local instance high] Prod.instModule

variable (f : C(A, X)) (g : C(A, Y))

/-- Identify the homology of the open sides with that of the ends. -/
def ends (n : ℕ) : (H (U f g) n × H (V f g) n) ≃ₗ[ℤ] H X n × H Y n :=
  (homotopyEquivSingularHomologyEquiv ℤ (equivU f g) n).prodCongr
    (homotopyEquivSingularHomologyEquiv ℤ (equivV f g) n)

/-- Identify the homology of the overlap with that of the domain. -/
def seam (n : ℕ) : H ↥(U f g ∩ V f g) n ≃ₗ[ℤ] H A n :=
  homotopyEquivSingularHomologyEquiv ℤ (middle f g) n

theorem out (n : ℕ) (a : H X n) (b : H Y n) :
    hmap (first f g) n a + hmap (last f g) n b =
      mayerVietorisOut ℤ (U f g) (V f g) n ((ends f g n).symm (a, b)) := by
  change _ = hmap (mvInclUToX (U f g)) n (hmap (equivU f g).invFun n a) +
    hmap (mvInclVToX (V f g)) n (hmap (equivV f g).invFun n b)
  rw [← hmap_comp, ← hmap_comp]
  rfl

theorem into (n : ℕ) (z : H A n) :
    ends f g n (mayerVietorisIn ℤ (U f g) (V f g) n ((seam f g n).symm z)) =
      (hmap f n z, -hmap g n z) := by
  change (hmap (equivU f g).toFun n (hmap (mvInclUVToU _ _) n (hmap (middle f g).invFun n z)),
    hmap (equivV f g).toFun n (-hmap (mvInclUVToV _ _) n (hmap (middle f g).invFun n z))) = _
  rw [map_neg, ← hmap_comp, ← hmap_comp, ← hmap_comp, ← hmap_comp]
  have hl : (equivU f g).toFun.comp
      ((mvInclUVToU (U f g) (V f g)).comp (middle f g).invFun) = f := rfl
  have hr : (equivV f g).toFun.comp
      ((mvInclUVToV (U f g) (V f g)).comp (middle f g).invFun) = g :=
    ContinuousMap.ext fun a ↦ equivV_mid f g center a
  exact congrArg₂ (fun l r ↦ (hmap l n z, -hmap r n z)) hl hr

theorem exact_ends (n : ℕ) (a : H X n) (b : H Y n) :
    hmap (first f g) n a + hmap (last f g) n b = 0 ↔
      ∃ z, hmap f n z = a ∧ -hmap g n z = b := by
  rw [out, mayerVietoris_exact_mid ℤ (openU f g) (openV f g) (cover f g)]
  constructor
  · rintro ⟨w, hw⟩
    obtain ⟨z, rfl⟩ := (seam f g n).symm.surjective w
    have h := congrArg (ends f g n) hw
    rw [into, LinearEquiv.apply_symm_apply] at h
    exact ⟨z, congrArg Prod.fst h, congrArg Prod.snd h⟩
  rintro ⟨z, rfl, rfl⟩
  refine ⟨(seam f g n).symm z, (ends f g n).injective ?_⟩
  rw [into, LinearEquiv.apply_symm_apply]

theorem commute (n : ℕ) (z : H A n) :
    hmap (first f g) n (hmap f n z) = hmap (last f g) n (hmap g n z) := by
  have h := (exact_ends f g n _ _).mpr ⟨z, rfl, rfl⟩
  rwa [map_neg, ← sub_eq_add_neg, sub_eq_zero] at h

/-- The connecting homomorphism into the homology of the gluing space. -/
def delta (n : ℕ) : H (Bridge f g) (n + 1) →ₗ[ℤ] H A n :=
  (seam f g n).toLinearMap.comp (mayerVietorisBoundary ℤ (openU f g) (openV f g) (cover f g) n)

theorem exact_source (n : ℕ) (z : H A n) :
    (∃ w, delta f g n w = z) ↔ hmap f n z = 0 ∧ hmap g n z = 0 := by
  rw [← neg_eq_zero (a := hmap g n z), ← Prod.mk.injEq, ← into]
  change _ ↔ ends f g n _ = 0
  rw [map_eq_zero_iff _ (ends f g n).injective,
    mayerVietoris_exact_left ℤ (openU f g) (openV f g) (cover f g)]
  exact exists_congr fun _ ↦ (LinearEquiv.eq_symm_apply _).symm

theorem delta_zero (n : ℕ) (z : H (Bridge f g) (n + 1)) :
    hmap f n (delta f g n z) = 0 ∧ hmap g n (delta f g n z) = 0 :=
  (exact_source f g n _).mp ⟨z, rfl⟩

theorem exact_middle (n : ℕ) (z : H (Bridge f g) (n + 1)) :
    delta f g n z = 0 ↔ ∃ a b, hmap (first f g) (n + 1) a + hmap (last f g) (n + 1) b = z := by
  rw [delta, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap,
    map_eq_zero_iff _ (seam f g n).injective,
    mayerVietoris_exact_right ℤ (openU f g) (openV f g) (cover f g)]
  constructor
  · rintro ⟨w, hw⟩
    obtain ⟨⟨a, b⟩, rfl⟩ := (ends f g (n + 1)).symm.surjective w
    exact ⟨a, b, (out f g _ a b).trans hw⟩
  rintro ⟨a, b, rfl⟩
  exact ⟨_, (out f g _ a b).symm⟩


variable {f g} {A' X' Y' : Type} [TopologicalSpace A'] [TopologicalSpace X'] [TopologicalSpace Y']
  {f' : C(A', X')} {g' : C(A', Y')}

/-- The boundary is natural for maps preserving the two sides and the middle level. -/
theorem delta_natural (p : C(Bridge f g, Bridge f' g')) (k : C(A, A'))
    (hU : MapsTo p (U f g) (U f' g')) (hV : MapsTo p (V f g) (V f' g'))
    (hk : ∀ a, p (mid center a) = mid center (k a)) (n : ℕ) (z : H (Bridge f g) (n + 1)) :
    hmap k n (delta f g n z) = delta f' g' n (hmap p (n + 1) z) := by
  let r := mvRestriction p (hU.inter_inter hV)
  have he : r.comp (middle f g).invFun = (middle f' g').invFun.comp k :=
    ContinuousMap.ext fun a ↦ Subtype.ext (hk a)
  apply (seam f' g' n).symm.injective
  change hmap (middle f' g').invFun n (hmap k n _) = _
  rw [← hmap_comp, ← he, hmap_comp]
  change hmap r n ((seam f g n).symm (seam f g n _)) =
    (seam f' g' n).symm (seam f' g' n _)
  rw [LinearEquiv.symm_apply_apply, LinearEquiv.symm_apply_apply]
  exact mayerVietorisBoundary_naturality ℤ (openU _ _) (openV _ _) (cover _ _)
    (openU _ _) (openV _ _) (cover _ _) p hU hV n z

theorem delta_map (l : C(X, X')) (r : C(Y, Y')) (k : C(A, A'))
    (hl : ∀ a, l (f a) = f' (k a)) (hr : ∀ a, r (g a) = g' (k a))
    (n : ℕ) (z : H (Bridge f g) (n + 1)) :
    hmap k n (delta f g n z) = delta f' g' n (hmap (map l r k hl hr) (n + 1) z) := by
  have h (p : Bridge f g) : height (map l r k hl hr p) = height p := by
    cases p <;> simp
  refine delta_natural _ k ?_ ?_ (fun a ↦ map_mid center a) n z
  · intro p hp
    change height (map l r k hl hr p) < 1
    rw [h]
    exact hp
  · intro p hp
    change 0 < height (map l r k hl hr p)
    rw [h]
    exact hp

end Bridge

end TopologyByExample.CWOctagon
