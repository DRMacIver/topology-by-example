/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrderRetract
import TopologyByExample.Theorems.ArtinianFenceFamily
import Mathlib.Tactic.TypeStar

/-!
# Finite retracts across a partition into two ordered sets

Suppose one part is well-partially-ordered and the other is dually
well-partially-ordered. Finite bases in the product with the second order
reversed suffice to make the two finite retractions respect the comparisons
between parts, whatever these comparisons are.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace OrderDual

namespace TopologyByExample.ArtinianSpace

variable {P : Type*} [PartialOrder P]

/-- A finite retraction on a well-partial-order can also reflect each comparison
from a marked point, so that the preimage of its principal upper set is unchanged. -/
theorem retract_reflecting_marks [WellQuasiOrderedLE P] {M : Set P} (hM : M.Finite) :
    ∃ f : P → P, (range f).Finite ∧ Monotone f ∧ (∀ x, f (f x) = f x) ∧
      (∀ x ∈ M, f x = x) ∧ ∀ m ∈ M, ∀ x, m ≤ f x → m ≤ x := by
  let : TopologicalSpace P := Topology.lowerSet P
  have : ArtinianSpace P := lowerSet_iff.mpr inferInstance
  have : T0Space P := (t0Space_iff_inseparable _).mpr fun _ _ h ↦ le_antisymm
    (Topology.IsLowerSet.specializes_iff_le.mp h.specializes)
    (Topology.IsLowerSet.specializes_iff_le.mp h.symm.specializes)
  obtain ⟨F⟩ := NeighbourhoodFamily.exists_family hM
  obtain ⟨G, -, hsplit⟩ := F.split hM
  obtain ⟨f, hf, -⟩ := G.realizes hM (finite_empty (α := P))
  refine ⟨f, hf.finite, Topology.IsLowerSet.monotone_iff_continuous.mpr f.continuous,
    hf.idem, hf.fixes, fun m hm x hx ↦ ?_⟩
  apply Topology.IsLowerSet.specializes_iff_le.mp
  exact hsplit x m hm fun U hu h ↦ (Topology.IsLowerSet.specializes_iff_le.mpr hx).mem_open
    (G.good _ hu).1 (hf.stays U hu x h)

private theorem generators [WellQuasiOrderedLE P] (U : Set P) :
    ∃ E : Set P, E.Finite ∧ E ⊆ U ∧ ∀ x ∈ U, ∃ e ∈ E, e ≤ x := by
  let : TopologicalSpace P := Topology.lowerSet P
  have : ArtinianSpace P := lowerSet_iff.mpr inferInstance
  obtain ⟨E, hs, he, hd⟩ := finite_dense U
  refine ⟨E, he, hs, fun x hx ↦ ?_⟩
  obtain ⟨e, hel, hem⟩ := mem_closure_iff.mp (hd hx) (Iic x)
    (Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr (IsLowerSet.Iic x)) le_rfl
  exact ⟨e, hem, hel⟩

/-- If one part of a partition is well-partially-ordered and the other is
dually well-partially-ordered, every finite subset lies in a finite retract.
The partition imposes no conditions on the order between the two parts. -/
theorem finite_retract_of_partition (A : Set P) [WellQuasiOrderedLE ↥A]
    [WellQuasiOrderedLE (↥(Aᶜ))ᵒᵈ] {D : Set P} (hD : D.Finite) :
    ∃ S : Set P, S.Finite ∧ D ⊆ S ∧ ∃ r : P → S, Monotone r ∧ ∀ s : S, r s.val = s := by
  classical
  let B := (↥(Aᶜ))ᵒᵈ
  let j (b : B) := (ofDual b).val
  have hj : Function.Injective j := fun x y h ↦ Subtype.ext h
  obtain ⟨L, hl, hsl, hgl⟩ := generators {p : A × B | j p.2 ≤ p.1.val}
  obtain ⟨N, hn, hsn, hgn⟩ := generators {p : A × B | ¬ p.1.val ≤ j p.2}
  let M := L ∪ N
  have hm : M.Finite := hl.union hn
  obtain ⟨f, hf, mf, ef, ff, rf⟩ := retract_reflecting_marks
    ((hD.preimage (Subtype.val_injective (p := (· ∈ A))).injOn).union (hm.image Prod.fst))
  obtain ⟨g, hg, mg, eg, fg, rg⟩ := retract_reflecting_marks
    ((hD.preimage hj.injOn).union (hm.image Prod.snd))
  let t (x : P) := if hx : x ∈ A then (f ⟨x, hx⟩).val else j (g (toDual ⟨x, hx⟩))
  have ha (a : A) : t a.val = (f a).val := by simp [t, a.property]
  have hb (b : B) : t (j b) = j (g b) := by
    have h : j b ∉ A := (ofDual b).property
    unfold t
    rw [dite_eq_right h]
    rfl
  have cases (x : P) : (∃ a : A, x = a.val) ∨ ∃ b : B, x = j b := by
    by_cases hx : x ∈ A
    · exact Or.inl ⟨⟨x, hx⟩, rfl⟩
    exact Or.inr ⟨toDual ⟨x, hx⟩, rfl⟩
  have ht : Monotone t := by
    intro x y h
    rcases cases x with ⟨a, rfl⟩ | ⟨b, rfl⟩ <;> rcases cases y with ⟨c, rfl⟩ | ⟨d, rfl⟩
    · rw [ha, ha]
      exact mf (show a ≤ c from h)
    · rw [ha, hb]
      by_contra hn'
      obtain ⟨p, hp, hle⟩ := hgn (f a, g d) hn'
      have hp' : p ∈ M := Or.inr hp
      have h₁ : p.1 ≤ a := rf _ (Or.inr (mem_image_of_mem _ hp')) _ hle.1
      have h₂ : j d ≤ j p.2 := rg _ (Or.inr (mem_image_of_mem _ hp')) _ hle.2
      exact hsn hp ((show p.1.val ≤ a.val from h₁).trans (h.trans h₂))
    · rw [hb, ha]
      obtain ⟨p, hp, hle⟩ := hgl (c, b) h
      have hp' : p ∈ M := Or.inl hp
      have h₁ : p.1 ≤ f c := (ff _ (Or.inr (mem_image_of_mem _ hp'))).ge.trans (mf hle.1)
      have h₂ : p.2 ≤ g b := (fg _ (Or.inr (mem_image_of_mem _ hp'))).ge.trans (mg hle.2)
      exact (show j (g b) ≤ j p.2 from h₂).trans ((show j p.2 ≤ p.1.val from hsl hp).trans h₁)
    · rw [hb, hb]
      exact mg (show d ≤ b from h)
  have hfin : (range t).Finite := by
    apply ((hf.image Subtype.val).union (hg.image j)).subset
    rintro _ ⟨x, rfl⟩
    rcases cases x with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · exact Or.inl ⟨_, mem_range_self a, (ha a).symm⟩
    · exact Or.inr ⟨_, mem_range_self b, (hb b).symm⟩
  refine ⟨range t, hfin, ?_, fun x ↦ ⟨t x, mem_range_self x⟩, fun _ _ h ↦ ht h, ?_⟩
  · intro x hx
    refine ⟨x, ?_⟩
    rcases cases x with ⟨a, rfl⟩ | ⟨b, rfl⟩
    · rw [ha, ff a (Or.inl hx)]
    · rw [hb, fg b (Or.inl hx)]
  rintro ⟨_, x, rfl⟩
  apply Subtype.ext
  change t (t x) = t x
  rcases cases x with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · rw [ha, ha, ef]
  · rw [hb, hb, eg]

end TopologyByExample.ArtinianSpace
