/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Double
import TopologyByExample.Theorems.ConeSquare.TiltCube

/-!
# Attaching an interval over a Hilbert cube factor

For a closed inclusion of one compact Hilbert cube factor into another,
the mapping cylinder is a Hilbert cube factor. This is the special case
of West's intermediate sum theorem needed for finite flag cones.

We add a second cylinder along the entire base. The two cylinders meet
along their bottom faces so their union is a Hilbert cube factor by
unknotting. Then we collapse the extra cylinder by tilting.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open Unknot

namespace Arm

variable {X : Type*} [TopologicalSpace X] {A : Set X}

private def base (A : Set X) := range (foot A)

private def axis (A : Set X) (x : X) : base A := ⟨foot A x, x, rfl⟩

private theorem continuous_axis (A : Set X) : Continuous (axis A) := by
  unfold axis foot
  fun_prop

omit [TopologicalSpace X] in
private theorem injective_axis (A : Set X) : Injective (axis A) :=
  fun _ _ h ↦ congrArg (fun z : base A ↦ z.val.val.1) h

private theorem axis_homeomorph [CompactSpace X] [T2Space X] (A : Set X) :
    Nonempty (X ≃ₜ base A) := by
  have hs : Surjective (axis A) := by
    rintro ⟨_, x, rfl⟩
    exact ⟨x, rfl⟩
  exact ⟨((continuous_axis A).isClosedEmbedding (injective_axis A)).isEmbedding
    |>.toHomeomorphOfSurjective hs⟩

private def lower (A : Set X) := left (base A) ∘ right (K := Q) A

omit [TopologicalSpace X] in
private theorem pieces (A : Set X) : Covers (lower A) (right (base A)) := by
  intro y
  rcases cover (base A) y with ⟨z, rfl⟩ | h
  · rcases cover A z with ⟨x, rfl⟩ | ⟨w, rfl⟩
    · exact .inr ⟨(axis A x.1, 0, x.2), rfl⟩
    · exact .inl ⟨w, rfl⟩
  · exact .inr h

omit [TopologicalSpace X] in
private theorem seam (a : A × I × Q) (b : base A × I × Q) :
    lower A a = right (base A) b ↔
      ∃ z : A × Q, (z.1, (0 : I), z.2) = a ∧ (axis A z.1, (0 : I), z.2) = b := by
  constructor
  · intro h
    have he : bar A a.1 a.2.1 = b.1.val :=
      congrArg (fun z : Arm (base A) × Q ↦ z.1.val.1) h
    have ht : (0 : I) = b.2.1 :=
      congrArg (fun z : Arm (base A) × Q ↦ z.1.val.2) h
    have hq := congrArg Prod.snd h
    obtain ⟨x, hx⟩ := b.1.property
    have ha : (0 : I) = a.2.1 := congrArg (fun z : Arm A ↦ z.val.2) (hx.trans he.symm)
    refine ⟨(a.1, a.2.2), Prod.ext rfl (Prod.ext ha rfl), Prod.ext ?_ (Prod.ext ht hq)⟩
    have hb : (axis A a.1.val).val = bar A a.1 a.2.1 := Subtype.ext (Prod.ext rfl ha)
    exact Subtype.ext (hb.trans he)
  · rintro ⟨z, rfl, rfl⟩
    rfl

private theorem z_bottom {K L : Type*} [TopologicalSpace K] [TopologicalSpace L]
    [CompactSpace K] [CompactSpace L] [T2Space L] {f : K → L × I × Q}
    (hf : Continuous f) (h : ∀ x, (f x).2.1 = 0) : IsZSet (range f) := by
  refine z_ends (isCompact_range hf).isClosed continuous_snd.fst
    (continuous_snd.fst.prodMk (continuous_fst.prodMk continuous_snd.snd.snd))
    (fun _ ↦ rfl) (fun _ _ ↦ rfl) ?_
  rintro _ ⟨x, rfl⟩
  exact .inl (h x)

private theorem double_factor [CompactSpace X] [T2Space X] (ha : IsClosed A)
    (hb : IsClosed (base A)) (hA : IsFactor A) (hB : IsFactor (base A)) :
    IsFactor (Arm (base A)) := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  have : CompactSpace (Arm A) := compact ha
  have : CompactSpace (base A) := isCompact_iff_compactSpace.mp hb.isCompact
  let i := fun z : A × Q ↦ (z.1, (0 : I), z.2)
  let j := fun z : A × Q ↦ (axis A z.1.val, (0 : I), z.2)
  have hi : Continuous i := continuous_fst.prodMk (continuous_const.prodMk continuous_snd)
  have hj : Continuous j := ((continuous_axis A).comp continuous_fst.subtypeVal).prodMk
    (continuous_const.prodMk continuous_snd)
  have hii : Injective i := by
    intro x y h
    have hx := congrArg Prod.fst h
    have hy := congrArg (fun z : A × I × Q ↦ z.2.2) h
    exact Prod.ext hx hy
  have hji : Injective j := by
    intro x y h
    have hx := congrArg Prod.fst h
    have hy := congrArg (fun z : base A × I × Q ↦ z.2.2) h
    exact Prod.ext (Subtype.ext (injective_axis A hx)) hy
  have h : IsCube (I × Q) := ⟨head.symm⟩
  exact IsCube.double hA (hA.absorb h) (hB.absorb h)
    ((continuous_left (base A)).comp (continuous_right A))
    ((injective_left (base A)).comp (injective_right A))
    (continuous_right (base A)) (injective_right (base A)) (pieces A)
    hi hii (z_bottom hi (fun _ ↦ rfl)) hj hji (z_bottom hj (fun _ ↦ rfl)) seam

/-- The mapping cylinder of a closed inclusion between compact metrizable
Hilbert cube factors is a Hilbert cube factor. -/
theorem factor [CompactSpace X] [MetrizableSpace X] (ha : IsClosed A)
    (hX : IsFactor X) (hA : IsFactor A) : IsFactor (Arm A) := by
  let := metrizableSpaceMetric X
  have : CompactSpace (Arm A) := compact ha
  have hb : IsClosed (base A) := (isCompact_range (show Continuous (foot A) by
    unfold foot
    fun_prop)).isClosed
  obtain ⟨e⟩ := axis_homeomorph A
  have hB := hX.of_homeomorph e.symm
  exact factor_of_arm hb hB (double_factor ha hb hA hB)

end Arm

end TopologyByExample.ConeSquare
