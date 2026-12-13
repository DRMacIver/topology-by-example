/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.CrossRatio
public import TopologyByExample.OpenProblems.HomeomorphismProfiles

/-!
# Compact-open continuity for the orbit and its labelled subgroups

Each self-homeomorphism acts on every complex coordinate by a fractional linear
transformation. The three-point formulas give joint continuity of evaluation and
inverse evaluation, which suffices for the compact-open group operations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open RecentProgress3Part1

attribute [local instance] orbitTopology

theorem orbit_embedding : IsEmbedding fun a : orbitGroup ↦ pt a :=
  .induced orbit_valid.1.injective

theorem orbit_strong : Strong label := strong_label orbit_embedding

theorem coord_injective (j : Bool) : Function.Injective fun a : orbitGroup ↦ pt a j :=
  fun a b he ↦ Subtype.ext
    ((orbit_valid.1.freeAt_zero j).eq_of_frac_eq a.property b.property he)

variable {I X : Type} [Group X] [TopologicalSpace X]

/-- A uniquely homogeneous group whose topology and multiplication are given
coordinatewise by the orbit construction. -/
structure System (p : I → X →* orbitGroup) : Prop where
  left : IsLeftTopologicalGroup X
  unique : IsUniquelyHomogeneous X
  inducing : IsInducing (fun x i ↦ p i x)
  contains : ∀ (i : I) (a : label.ker), ∃ x, p i x = a.val

variable {p : I → X →* orbitGroup}

theorem System.continuous (h : System p) (i : I) : Continuous (p i) :=
  (continuous_apply i).comp h.inducing.continuous

theorem System.coord_continuous (h : System p) (i : I) (j : Bool) :
    Continuous (fun x ↦ pt (p i x) j) :=
  (continuous_apply j).comp (orbit_embedding.continuous.comp (h.continuous i))

theorem System.translate (h : System p) (f : X ≃ₜ X) (x : X) : f x = f 1 * x := by
  have he : f = leftShift h.left (f 1) :=
    (h.unique 1 (f 1)).unique rfl (mul_one _)
  exact Homeomorph.ext_iff.mp he x

theorem System.coord_frac (h : System p) (i : I) (j : Bool) (f : X ≃ₜ X) (x : X) :
    pt (p i (f x)) j = frac (p i (f 1)) j (pt (p i x) j) := by
  rw [h.translate f x, map_mul, Subgroup.coe_mul, orbit_valid.1.pt_mul (p i x).property]
  rfl

theorem System.references (h : System p) (i : I) (j : Bool) :
    ∃ a b c : X, ∀ f : X ≃ₜ X,
      Triple (pt (p i (f a)) j) (pt (p i (f b)) j) (pt (p i (f c)) j) := by
  obtain ⟨u, v, huv⟩ := label_noncomm
  have hn : u.val * v.val ≠ v.val * u.val := fun he ↦ huv (Subtype.ext he)
  obtain ⟨a, ha⟩ := h.contains i u
  obtain ⟨b, hb⟩ := h.contains i v
  refine ⟨a, b, 1, ?_⟩
  intro f
  have hi : Function.Injective (fun x : orbitGroup ↦ pt (p i (f 1) * x) j) :=
    (coord_injective j).comp (show Function.Injective (fun x ↦ p i (f 1) * x) from
      fun _ _ he ↦ mul_left_cancel he)
  have he (x : X) : p i (f x) = p i (f 1) * p i x :=
    (congrArg (p i) (h.translate f x)).trans (map_mul _ _ _)
  rw [he 1, he a, he b, ha, hb, map_one (p i)]
  have huv : u.val ≠ v.val := fun e ↦ hn (by rw [e])
  have hu : u.val ≠ 1 := fun e ↦ hn (by rw [e, one_mul, mul_one])
  have hv : v.val ≠ 1 := fun e ↦ hn (by rw [e, one_mul, mul_one])
  exact ⟨hi.ne huv, hi.ne hu, hi.ne hv⟩

variable {Z : Type} [TopologicalSpace Z]

theorem System.fourth (h : System p) (i : I) (j : Bool)
    {F : Z → (X ≃ₜ X)} (hf : ∀ x, Continuous fun z ↦ F z x)
    {x : Z → X} (hx : Continuous x) :
    Continuous (fun z ↦ pt (p i (F z (x z))) j) ∧
      Continuous (fun z ↦ pt (p i ((F z).symm (x z))) j) := by
  obtain ⟨a, b, c, ht⟩ := h.references i j
  let u := fun x ↦ pt (p i x) j
  have hu : Continuous u := h.coord_continuous i j
  have ht₀ : Triple (u a) (u b) (u c) := ht (Homeomorph.refl X)
  have he (f : X ≃ₜ X) (x : X) :
      Balanced (u a) (u b) (u c) (u x) (u (f a)) (u (f b)) (u (f c)) (u (f x)) := by
    have hd (y : X) : den (p i (f 1)) j (u y) ≠ 0 :=
      orbit_valid.1.den_pt (p i (f 1)).property (p i y).property j
    unfold u
    rw [h.coord_frac i j f a, h.coord_frac i j f b, h.coord_frac i j f c, h.coord_frac i j f x]
    exact balanced_frac (hd a) (hd b) (hd c) (hd x)
  constructor
  · exact continuous_fourth continuous_const continuous_const continuous_const
      (hu.comp hx) (hu.comp (hf a)) (hu.comp (hf b)) (hu.comp (hf c))
      (fun _ ↦ ht₀) (fun z ↦ ht (F z)) (fun z ↦ he (F z) (x z))
  · apply continuous_fourth (hu.comp (hf a)) (hu.comp (hf b)) (hu.comp (hf c)) (hu.comp hx)
      continuous_const continuous_const continuous_const
      (fun z ↦ ht (F z)) (fun _ ↦ ht₀)
    intro z
    simpa only [Homeomorph.apply_symm_apply, Function.comp_apply] using
      (he (F z) ((F z).symm (x z))).symm

theorem System.evaluate (h : System p) {F : Z → (X ≃ₜ X)}
    (hf : ∀ x, Continuous fun z ↦ F z x) {x : Z → X} (hx : Continuous x) :
    Continuous (fun z ↦ F z (x z)) ∧ Continuous (fun z ↦ (F z).symm (x z)) := by
  constructor
  · apply h.inducing.continuous_iff.mpr
    apply continuous_pi
    intro i
    exact orbit_embedding.toIsInducing.continuous_iff.mpr
      (continuous_pi fun j ↦ (h.fourth i j hf hx).1)
  · apply h.inducing.continuous_iff.mpr
    apply continuous_pi
    intro i
    exact orbit_embedding.toIsInducing.continuous_iff.mpr
      (continuous_pi fun j ↦ (h.fourth i j hf hx).2)

theorem System.compactOpen (h : System p) : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have he : IsInducing (Homeomorph.toContinuousMap (α := X) (β := X)) := .induced _
  have hf (x : X) : Continuous fun f : X ≃ₜ X ↦ f x := he.continuous.eval_const x
  constructor
  · apply he.continuous_iff.mpr
    apply ContinuousMap.continuous_of_continuous_uncurry
    let A := ((X ≃ₜ X) × (X ≃ₜ X)) × X
    have h₁ (x : X) : Continuous fun t : A ↦ t.1.1 x :=
      (hf x).comp (continuous_fst.comp continuous_fst)
    have h₂ (x : X) : Continuous fun t : A ↦ t.1.2 x :=
      (hf x).comp (continuous_snd.comp continuous_fst)
    exact (h.evaluate (F := fun t : A ↦ t.1.2) h₂
      (h.evaluate (F := fun t : A ↦ t.1.1) h₁ continuous_snd).1).1
  · apply he.continuous_iff.mpr
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact (h.evaluate (F := fun t : (X ≃ₜ X) × X ↦ t.1)
      (fun x ↦ (hf x).comp continuous_fst) continuous_snd).2

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
