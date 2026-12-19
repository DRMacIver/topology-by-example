/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSeamBase

/-!
# The Mayer–Vietoris maps of a finite double mapping cylinder

Use the two comparable retractions to express the open-cover sequence on
the original targets. The relations on their homology are the images of
the pairs formed by the first attaching map and the negative of the second.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWSquare.CylinderMV

open FinitePoset FinitePoset.DoubleCylinder Function CategoryTheory

variable (R : Type) [CommRing R]

/-- Functoriality applied to a class. -/
theorem push {M N P : Type} [TopologicalSpace M] [TopologicalSpace N] [TopologicalSpace P]
    (f : C(N, P)) (g : C(M, N)) (n : ℕ) (x : SingularHomology R M n) :
    singularHomologyMap R f n (singularHomologyMap R g n x) =
      singularHomologyMap R (f.comp g) n x := by
  rw [singularHomologyMap_comp, ConcreteCategory.comp_apply]

variable {A X Y : Type} [PartialOrder A] [PartialOrder X] [PartialOrder Y]
    [TopologicalSpace X] [Topology.IsUpperSet X] [TopologicalSpace Y] [Topology.IsUpperSet Y]
    (f : A →o X) (g : A →o Y)

/-- Inclusion of the first target at the left end. -/
def atLeft : C(X, DoubleCylinder f g) :=
  (mvInclUToX (U f g)).comp (first f g).equiv.invFun

/-- Inclusion of the second target at the right end. -/
def atRight : C(Y, DoubleCylinder f g) :=
  (mvInclVToX (V f g)).comp (second f g).equiv.invFun

/-- Collapse the open cylinders in homology. -/
def ends (n : ℕ) :
    (SingularHomology R (U f g) n × SingularHomology R (V f g) n) ≃ₗ[R]
      SingularHomology R X n × SingularHomology R Y n :=
  (homotopyEquivSingularHomologyEquiv R (first f g).equiv n).prodCongr
    (homotopyEquivSingularHomologyEquiv R (second f g).equiv n)

theorem sum_ends (n : ℕ) (a : SingularHomology R X n) (b : SingularHomology R Y n) :
    singularHomologyMap R (atLeft f g) n a + singularHomologyMap R (atRight f g) n b =
      mayerVietorisOut R (U f g) (V f g) n ((ends R f g n).symm (a, b)) := by
  rw [atLeft, atRight, ← push, ← push]
  rfl

variable [TopologicalSpace A] [Topology.IsUpperSet A]

/-- Identify the overlap with the common source. -/
def middle (n : ℕ) : SingularHomology R A n ≃ₗ[R]
    SingularHomology R (U f g ∩ V f g : Set (DoubleCylinder f g)) n :=
  homotopyEquivSingularHomologyEquiv R (homeomorphOfOrderIso (overlap f g)).toHomotopyEquiv n

theorem relations (n : ℕ) (z : SingularHomology R A n) :
    ends R f g n (mayerVietorisIn R (U f g) (V f g) n (middle R f g n z)) =
      (singularHomologyMap R (continuousMap f) n z,
        -singularHomologyMap R (continuousMap g) n z) := by
  let j := (homeomorphOfOrderIso (overlap f g)).toContinuousMap
  change
    (singularHomologyMap R (first f g).equiv.toFun n
      (singularHomologyMap R (mvInclUVToU _ _) n (singularHomologyMap R j n z)),
    singularHomologyMap R (second f g).equiv.toFun n
      (-singularHomologyMap R (mvInclUVToV _ _) n (singularHomologyMap R j n z))) = _
  rw [map_neg, push, push, push, push]
  rfl

/-- The precise relations between classes from the two ends. -/
theorem exact_ends (n : ℕ) (a : SingularHomology R X n) (b : SingularHomology R Y n) :
    singularHomologyMap R (atLeft f g) n a + singularHomologyMap R (atRight f g) n b = 0 ↔
      ∃ z, singularHomologyMap R (continuousMap f) n z = a ∧
        -singularHomologyMap R (continuousMap g) n z = b := by
  rw [sum_ends, mayerVietoris_exact_mid R (open_left f g) (open_right f g) (cover f g)]
  constructor
  · rintro ⟨w, hw⟩
    obtain ⟨z, rfl⟩ := (middle R f g n).surjective w
    have h := congrArg (ends R f g n) hw
    rw [relations, LinearEquiv.apply_symm_apply] at h
    exact ⟨z, congrArg Prod.fst h, congrArg Prod.snd h⟩
  · rintro ⟨z, rfl, rfl⟩
    refine ⟨middle R f g n z, (ends R f g n).injective ?_⟩
    rw [relations, LinearEquiv.apply_symm_apply]

/-- The two attaching maps have the same composite on homology in the cylinder. -/
theorem commute (n : ℕ) (z : SingularHomology R A n) :
    singularHomologyMap R (atLeft f g) n (singularHomologyMap R (continuousMap f) n z) =
    singularHomologyMap R (atRight f g) n (singularHomologyMap R (continuousMap g) n z) := by
  have h := (exact_ends R f g n _ _).mpr ⟨z, rfl, rfl⟩
  rw [map_neg, ← sub_eq_add_neg, sub_eq_zero] at h
  exact h

/-- The Mayer–Vietoris boundary with values in the domain of the attaching maps. -/
def delta (n : ℕ) : SingularHomology R (DoubleCylinder f g) (n + 1) →ₗ[R]
    SingularHomology R A n :=
  (middle R f g n).symm.toLinearMap.comp (mayerVietorisBoundary R (open_left f g)
    (open_right f g) (cover f g) n)

theorem delta_zero (n : ℕ) (z : SingularHomology R (DoubleCylinder f g) (n + 1)) :
    singularHomologyMap R (continuousMap f) n (delta R f g n z) = 0 ∧
      singularHomologyMap R (continuousMap g) n (delta R f g n z) = 0 := by
  have hz := (mayerVietoris_exact_left R (open_left f g) (open_right f g) (cover f g)
    n _).mpr ⟨z, rfl⟩
  have h := relations R f g n (delta R f g n z)
  simp only [delta, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap,
    LinearEquiv.apply_symm_apply,
    hz, map_zero] at h
  exact ⟨congrArg Prod.fst h.symm, neg_eq_zero.mp (congrArg Prod.snd h.symm)⟩

theorem of_delta_zero (n : ℕ) (z : SingularHomology R (DoubleCylinder f g) (n + 1))
    (hz : delta R f g n z = 0) :
    ∃ a b, singularHomologyMap R (atLeft f g) (n + 1) a +
      singularHomologyMap R (atRight f g) (n + 1) b = z := by
  have h : mayerVietorisBoundary R (open_left f g) (open_right f g) (cover f g) n z = 0 :=
    (middle R f g n).symm.injective (hz.trans (map_zero _).symm)
  obtain ⟨w, hw⟩ := (mayerVietoris_exact_right R (open_left f g) (open_right f g)
    (cover f g) n z).mp h
  obtain ⟨⟨a, b⟩, rfl⟩ := (ends R f g (n + 1)).symm.surjective w
  exact ⟨a, b, (sum_ends R f g _ a b).trans hw⟩

theorem generated (n : ℕ) (hf : Injective (singularHomologyMap R (continuousMap f) n))
    (z : SingularHomology R (DoubleCylinder f g) (n + 1)) :
    ∃ a b, singularHomologyMap R (atLeft f g) (n + 1) a +
      singularHomologyMap R (atRight f g) (n + 1) b = z :=
  of_delta_zero R f g n z (hf ((delta_zero R f g n z).1.trans (map_zero _).symm))

/-- With the source and right end zero in degree n+1, the left end contributes
all homology in that degree provided the preceding attaching map is injective. -/
theorem left_iso (n : ℕ) (hf : Injective (singularHomologyMap R (continuousMap f) n))
    [Subsingleton (SingularHomology R A (n + 1))]
    [Subsingleton (SingularHomology R Y (n + 1))] :
    Bijective (singularHomologyMap R (atLeft f g) (n + 1)) := by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro a ha
    obtain ⟨z, hz, -⟩ := (exact_ends R f g (n + 1) a 0).mp (by rw [ha, map_zero, add_zero])
    rw [← hz, Subsingleton.elim z 0, map_zero]
  · intro x
    obtain ⟨a, b, hab⟩ := generated R f g n hf x
    rw [Subsingleton.elim b 0, map_zero, add_zero] at hab
    exact ⟨a, hab⟩

/-- A bijective first attaching map leaves the second end unchanged, provided
the previous map is injective. -/
theorem right_iso (n : ℕ) (hf : Injective (singularHomologyMap R (continuousMap f) n))
    (hf' : Bijective (singularHomologyMap R (continuousMap f) (n + 1))) :
    Bijective (singularHomologyMap R (atRight f g) (n + 1)) := by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro b hb
    obtain ⟨z, hz, hz'⟩ := (exact_ends R f g (n + 1) 0 b).mp (by rw [hb, map_zero, add_zero])
    rw [← hz', hf'.1 (hz.trans (map_zero _).symm), map_zero, neg_zero]
  · intro x
    obtain ⟨a, b, hab⟩ := generated R f g n hf x
    obtain ⟨z, rfl⟩ := hf'.2 a
    rw [commute, ← map_add] at hab
    exact ⟨_, hab⟩

end TopologyByExample.CWSquare.CylinderMV
