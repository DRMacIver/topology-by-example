/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Constructions.SumProd

/-!
# Gluing compact pieces

We use two closed embeddings to describe a compact union, and identify two
such unions when the embeddings prescribe the same identifications.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.ConeSquare

variable {K L X Y : Type*} [TopologicalSpace K] [TopologicalSpace L]
  [TopologicalSpace X] [TopologicalSpace Y]

/-- Two continuous images of a compact space with the same point inverses
are canonically homeomorphic when both images are Hausdorff. -/
theorem same_fibres [CompactSpace K] [T2Space X] [T2Space Y]
    {f : K → X} {g : K → Y} (hf : Continuous f) (hs : Surjective f)
    (hg : Continuous g) (ht : Surjective g) (h : ∀ a b, f a = f b ↔ g a = g b) :
    ∃ e : X ≃ₜ Y, ∀ a, e (f a) = g a := by
  obtain ⟨s, he⟩ := hs.hasRightInverse
  let k := g ∘ s
  have hk (a : K) : k (f a) = g a := (h _ _).mp (he _)
  have hc : Continuous k := (hf.isClosedMap.isQuotientMap hf hs).continuous_iff.mpr
    ((show k ∘ f = g from funext hk).symm ▸ hg)
  have hb : Bijective k := by
    refine ⟨fun x y hxy ↦ ?_, fun z ↦ ?_⟩
    · exact (he x).symm.trans (((h _ _).mpr hxy).trans (he y))
    · obtain ⟨a, rfl⟩ := ht z
      exact ⟨f a, hk a⟩
  have : CompactSpace X := isCompact_univ_iff.mp (hs.range_eq ▸ isCompact_range hf)
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective k hb) hc, hk⟩

/-- Two maps whose images cover their common target. -/
def Covers (f : K → X) (g : L → X) : Prop :=
  ∀ x, (∃ a, f a = x) ∨ ∃ b, g b = x

omit [TopologicalSpace K] [TopologicalSpace L] [TopologicalSpace X] in
private theorem Covers.surjective {i : K → X} {j : L → X} (hc : Covers i j) :
    Surjective (Sum.elim i j) := by
  intro x
  rcases hc x with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · exact ⟨.inl a, rfl⟩
  · exact ⟨.inr b, rfl⟩

/-- A compact space covered by two closed pieces is determined by the way
their points coincide. -/
theorem glue [CompactSpace K] [CompactSpace L] [T2Space X] [T2Space Y]
    {f : K → X} {g : L → X} {u : K → Y} {v : L → Y}
    (hf : Continuous f) (hfi : Injective f) (hg : Continuous g) (hgi : Injective g)
    (hfg : Covers f g) (hu : Continuous u) (hui : Injective u) (hv : Continuous v)
    (hvi : Injective v) (huv : Covers u v) (h : ∀ a b, f a = g b ↔ u a = v b) :
    ∃ e : X ≃ₜ Y, (∀ a, e (f a) = u a) ∧ ∀ b, e (g b) = v b := by
  have he (x y : K ⊕ L) :
      Sum.elim f g x = Sum.elim f g y ↔ Sum.elim u v x = Sum.elim u v y := by
    rcases x with x | x <;> rcases y with y | y
    · exact hfi.eq_iff.trans hui.eq_iff.symm
    · exact h x y
    · exact eq_comm.trans ((h y x).trans eq_comm)
    · exact hgi.eq_iff.trans hvi.eq_iff.symm
  obtain ⟨e, he'⟩ := same_fibres (f := Sum.elim f g) (g := Sum.elim u v)
    (continuous_sum_dom.mpr ⟨hf, hg⟩) hfg.surjective
    (continuous_sum_dom.mpr ⟨hu, hv⟩) huv.surjective he
  exact ⟨e, fun a ↦ he' (.inl a), fun b ↦ he' (.inr b)⟩

/-- Attach one copy of the unit interval at each point of a subset. -/
abbrev Arm (A : Set X) := {z : X × I // z.2 = 0 ∨ z.1 ∈ A}

namespace Arm

variable {A : Set X}

/-- Compactness of the union when the attaching set is closed. -/
theorem compact [CompactSpace X] (hA : IsClosed A) : CompactSpace (Arm A) :=
  isCompact_iff_compactSpace.mp
    ((isClosed_eq continuous_snd continuous_const).union (hA.preimage continuous_fst)).isCompact

/-- The copy of the original space. -/
def foot (A : Set X) (x : X) : Arm A := ⟨(x, 0), .inl rfl⟩

/-- The attached cylinder. -/
def bar (A : Set X) (x : A) (t : I) : Arm A := ⟨(x, t), .inr x.property⟩

/-- The foot with an additional factor. -/
def left (A : Set X) (z : X × K) : Arm A × K := (foot A z.1, z.2)

/-- The cylinder with an additional factor. -/
def right (A : Set X) (z : A × I × K) : Arm A × K := (bar A z.1 z.2.1, z.2.2)

/-- The foot is continuously included. -/
theorem continuous_left (A : Set X) : Continuous (left (K := K) A) := by
  unfold left foot
  fun_prop

/-- The cylinder is continuously included. -/
theorem continuous_right (A : Set X) : Continuous (right (K := K) A) := by
  unfold right bar
  fun_prop

omit [TopologicalSpace K] [TopologicalSpace X] in
/-- No identifications are made within the foot. -/
theorem injective_left (A : Set X) : Injective (left (K := K) A) := fun _ _ h ↦
  Prod.ext (congrArg (fun w ↦ w.1.val.1) h) (congrArg (Prod.snd : Arm A × K → K) h)

omit [TopologicalSpace K] [TopologicalSpace X] in
/-- No identifications are made within the cylinder. -/
theorem injective_right (A : Set X) : Injective (right (K := K) A) := fun _ _ h ↦
  Prod.ext (Subtype.ext (congrArg (fun w ↦ w.1.val.1) h))
    (Prod.ext (congrArg (fun w ↦ w.1.val.2) h) (congrArg (Prod.snd : Arm A × K → K) h))

omit [TopologicalSpace K] [TopologicalSpace X] in
/-- These are the two pieces of the union. -/
theorem cover (A : Set X) : Covers (left (K := K) A) (right A) := by
  rintro ⟨⟨⟨x, t⟩, h⟩, k⟩
  change t = 0 ∨ x ∈ A at h
  rcases h with rfl | h
  · exact .inl ⟨(x, k), rfl⟩
  · exact .inr ⟨(⟨x, h⟩, t, k), rfl⟩

/-- Any homeomorphism of the interval times an auxiliary factor fixing
the bottom extends by the identity over the foot. -/
theorem move [CompactSpace X] [T2Space X] [CompactSpace K] [T2Space K]
    (hA : IsClosed A) (d : I × K ≃ₜ I × K) (hd : ∀ k, d (0, k) = (0, k)) :
    ∃ e : Arm A × K ≃ₜ Arm A × K,
      (∀ z, e (left A z) = left A z) ∧
      ∀ a u, e (right A (a, u)) = right A (a, d u) := by
  have : CompactSpace A := isCompact_iff_compactSpace.mp hA.isCompact
  let D := (Homeomorph.refl A).prodCongr d
  have tr (z : X × K) (w : A × I × K) :
      left A z = right A w ↔ left A z = right A (D w) := by
    have he (u : I × K) : left A z = right A (w.1, u) ↔
        z.1 = w.1.val ∧ (0, z.2) = u := by
      constructor
      · intro h
        exact ⟨congrArg (fun p ↦ p.1.val.1) h,
          Prod.ext (congrArg (fun p ↦ p.1.val.2) h) (congrArg (Prod.snd : Arm A × K → K) h)⟩
      · rintro ⟨ha, hu⟩
        rw [← hu]
        exact Prod.ext (Subtype.ext (Prod.ext ha rfl)) rfl
    exact (he w.2).trans ((and_congr_right fun _ ↦ by
      rw [← d.injective.eq_iff (a := (0, z.2)) (b := w.2), hd]).trans (he (d w.2)).symm)
  have hc : Covers (left A) (right A ∘ D) := by
    intro x
    rcases cover A x with h | ⟨w, rfl⟩
    · exact .inl h
    · exact .inr ⟨D.symm w, congrArg (right A) (D.apply_symm_apply _)⟩
  obtain ⟨e, h₁, h₂⟩ := glue (continuous_left A) (injective_left A) (continuous_right A)
    (injective_right A) (cover A) (continuous_left A) (injective_left A)
    ((continuous_right A).comp D.continuous) ((injective_right A).comp D.injective) hc tr
  exact ⟨e, h₁, fun a u ↦ h₂ (a, u)⟩

end Arm

end TopologyByExample.ConeSquare
