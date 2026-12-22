/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleOmissions
public import TopologyByExample.Theorems.ArtinianMarkedTailMotion
import TopologyByExample.Theorems.ArtinianHSpace
import TopologyByExample.Theorems.ArtinianQuotient
import TopologyByExample.Theorems.SpecializationContractions
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Unmarked closed points left below the tails

In the disjoint union of a marked suspension and an unmarked rigid
component, place tails at the two poles. The rigid component can be chosen
noncontractible. It then has two closed points with a common generalisation,
neither of which receives a tail. These points witness failure of
pseudonormality even after the marked poles cease to be closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Poles

open Set FastCap Moving FrameOrder Decoration FiniteT0 MarkedFibres Sum IndependentProjection

variable {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  [Finite X] {P : X → Prop} {r : Slices.Row 32} {p : Bool}

private theorem motion {D : Prop} (f : Body X r p false) (a : Action P True)
    (h : Marks P False True False D) (hc : ¬PreconnectedSpace X) :
    Motion P False True False D False := by
  obtain ⟨x, hx⟩ := h.present
  obtain ⟨z, b, c, l, k, mb, mc, ne, hb⟩ := h.conflict
  obtain ⟨y, _, my⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := x) trivial
  have hy : IsMax y := fun _ l ↦ my.2 trivial l
  refine ⟨f.four h, h.omitted,
    ⟨toHomeomorph a.e a.order, fun he ↦ a.move x hx (DFunLike.congr_fun he x), a.keep, a.move⟩,
    ⟨y, (isOpen_singleton_iff_isMax y).mpr hy,
      fun q ↦ h.separate y hy ((isClosed_singleton_iff_isMin _).mp q), False.elim⟩,
    ⟨z, b, c, Topology.IsUpperSet.specializes_iff_le.mpr l,
      Topology.IsUpperSet.specializes_iff_le.mpr k, (isClosed_singleton_iff_isMin _).mpr mb,
      (isClosed_singleton_iff_isMin _).mpr mc, ne, hb⟩,
    fun _ k t ↦ h.high.mp ⟨_, (isOpen_singleton_iff_isMax _).mp k, t⟩,
    fun _ _ _ ↦ trivial, ?_, ?_, iff_false_intro (fun k ↦ hc k.1)⟩
  · simpa only [Topology.IsUpperSet.specializes_iff_le, isClosed_singleton_iff_isMin,
      Separated] using h.cwh
  simpa only [isClosed_singleton_iff_isMin] using h.kernel

private theorem conflict [Nonempty X] [PreconnectedSpace X] {k : Kind} (g : Signature X k)
    (hr : k.unitSign = false) :
    ∃ x y z : X, IsMin y ∧ IsMin z ∧ y ≤ x ∧ z ≤ x ∧ y ≠ z := by
  have hn : ¬NormalSpace X := by
    intro hn
    have : CompactSpace X := ⟨(toFinite _).isCompact⟩
    have : AdmitsHSpaceStructure X := admitsHSpace_of_alexandrov_normal_compact
    exact Bool.false_ne_true (hr.symm.trans
      (g.unit.mp (FiniteOpens.contractible FiniteOpens.of_finite)))
  rw [normalSpace_iff_unique_minimum_below] at hn
  push Not at hn
  exact hn

/-- All marked closed points receive tails. One unmarked closed point
sharing a generalisation with another closed point is left over. -/
def Retained (w : ℕ) (p : Bool) : Prop :=
  ∃ (f : Bool) (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X)
    (P : X → Prop) (S : Set X),
    Body X (unpack w f) p false ∧ Motion P False True False False False ∧
    Controlled P ∧ S.Nonempty ∧ UpperTails.Sites P S False ∧
    ∃ x y z : X, x ⤳ y ∧ x ⤳ z ∧ IsClosed ({y} : Set X) ∧ IsClosed ({z} : Set X) ∧
      y ≠ z ∧ y ∉ S

/-- Use two connected components with the second noncontractible and rigid. -/
theorem retainedWord (k r : Kind) {w : ℕ} {p : Bool}
    (h : Matches (k.target.sum r.target) w p ∧ r.unitSign = false) : Retained w p := by
  obtain ⟨Y, _, _, _, _, _, _, g, hd, hy, hs⟩ := rigid r
  obtain ⟨X, _, _, _, hx, hm⟩ := prepare k (Nat.card Y)
  have := Suspension.connectedSpace (V := X)
  have hc := lt_of_lt_of_le hm (Nat.card_le_card_of_injective
    (Suspension.of : X → Suspension X) (fun _ _ ↦ Suspension.of.inj))
  let a := sumAction hc hx.action (unmarked hy)
  obtain ⟨x, y, z, my, mz, ly, lz, ne⟩ := conflict g h.2
  have hb := sumMarks (minima (X := X)) hs (fun _ ↦ False.elim)
    (iff_false_intro (fun l ↦ l y my))
  have : T0Space (Suspension X ⊕ Y) := t0Space_of_isUpperSet
  obtain ⟨f, hf⟩ := (hx.fits.sum g hd).body
  have hm := motion hf a hb not_preconnectedSpace_sum
  let P := Sum.elim (IsMin (α := Suspension X)) (fun _ : Y ↦ False)
  let S := {x | IsClosed ({x} : Set (Suspension X ⊕ Y)) ∧ P x}
  obtain ⟨_, b, _, _, _, hcl, _, _, hpb⟩ := hm.low
  obtain ⟨e, he, hk, hm'⟩ := hm.move
  have eq : (k.target.sum r.target).row f = unpack w f := funext (h.1.2 f)
  refine ⟨f, Suspension X ⊕ Y, inferInstance, inferInstance, inferInstance, P, S,
    eq ▸ h.1.1 ▸ hf, hm, a.controlled trivial, ⟨b, hcl, hpb trivial⟩,
    ⟨fun _ l ↦ l.1, fun _ l ↦ l.2, ⟨e, he, hk, hm', ?_⟩,
      fun _ c n t ↦ n ⟨c, t⟩, False.elim⟩, inr x, inr y, inr z,
    Topology.IsUpperSet.specializes_iff_le.mpr (inr_le_inr_iff.mpr ly),
    Topology.IsUpperSet.specializes_iff_le.mpr (inr_le_inr_iff.mpr lz),
    (isClosed_singleton_iff_isMin _).mpr (isMin_inr_iff.mpr my),
    (isClosed_singleton_iff_isMin _).mpr (isMin_inr_iff.mpr mz),
    fun l ↦ ne (inr_injective l), fun l ↦ l.2⟩
  intro t
  change IsClosed ({t} : Set _) ∧ P t ↔ IsClosed ({e t} : Set _) ∧ P (e t)
  refine and_congr ?_ (hk t).symm
  rw [← image_singleton, e.isClosedEmbedding.isClosed_iff_image_isClosed]

/-- A marked space with Euler characteristic minus two in which
all closed points are marked. -/
def NegativeTwo (w : ℕ) (p : Bool) : Prop :=
  ∃ (f : Bool) (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X)
    (P : X → Prop), Body X (unpack w f) p false ∧ Motion P False True False True False ∧
    Controlled P ∧ HasEuler X (-2)

/-- The exact Euler value allows cancellation against a discrete pair. -/
theorem negativeTwoWord (k r : Kind) {w : ℕ} {p : Bool}
    (h : Matches (k.target.sum r.target) w p ∧ (k.target.sum r.target).euler = -2) :
    NegativeTwo w p := by
  obtain ⟨X, _, _, _, _, P, f, ⟨a⟩, m, -⟩ := apart k r
  obtain ⟨b, hf⟩ := f.body
  have hn : ¬PreconnectedSpace X := fun hc ↦ Bool.false_ne_true (f.connected.mp hc)
  have eq : (k.target.sum r.target).row b = unpack w b := funext (h.1.2 b)
  exact ⟨b, X, inferInstance, inferInstance, t0Space_of_isUpperSet, P,
    eq ▸ h.1.1 ▸ hf, motion hf a m hn, a.controlled trivial, h.2 ▸ f.euler⟩

open ContinuousMap UpperTails

/-- The Euler characteristic of a space over the extended order is cancelled
by adding a discrete two-point space. -/
theorem cancelTwo {X T Y : Type} [TopologicalSpace X] [TopologicalSpace T] [TopologicalSpace Y]
    {S : Set X} (h : HasEuler X (-2)) (e : SeparationQuotient Y ≃ₜ UpperTails.Space S T) :
    EulerCharacteristicZeroSpace (Y ⊕ Fin 2) := by
  let r : C(UpperTails.Space S T, X) := ⟨project, continuous_project⟩
  let i : C(X, UpperTails.Space S T) := ⟨old, old_open.continuous⟩
  have hi : (i.comp r).Homotopic (ContinuousMap.id _) := by
    refine SpecializationContractions.homotopic_of_specializes ?_
    rintro (x | ⟨j, t⟩)
    · exact specializes_rfl
    exact across _ _
  let f : UpperTails.Space S T ≃ₕ X := ⟨r, i, hi, by
    rw [show r.comp i = ContinuousMap.id X from ContinuousMap.ext fun _ ↦ rfl]⟩
  obtain ⟨q⟩ := LocalHomotopy.separationEquiv Y
  have hy := h.of_homotopyEquiv ((q.trans e.toHomotopyEquiv).trans f)
  apply hasEuler_zero_iff.mp
  simpa using hy.sum (finEuler 2)

end TopologyByExample.FinitePoset.Extended.Poles
