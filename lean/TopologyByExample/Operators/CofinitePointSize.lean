/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.GDeltaProperties
import Mathlib.Tactic.TypeStar

/-!
# Size, π-bases and Gδ points of cofinite-point extensions

Adding a point with cofinite open neighbourhoods preserves countable π-weight.
The singleton of that point can be a Gδ only over a countable space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.CofinitePoint

variable {X : Type*}

/-- Adjoining one point adds one to the cardinal. -/
theorem cardinality (X : Type*) : #(CofinitePoint X) = #X + 1 := by
  let e : CofinitePoint X ≃ Option X := {
    toFun := fun x ↦ match x with
      | .point => none
      | .base y => some y
    invFun := fun x ↦ match x with
      | none => .point
      | some y => .base y
    left_inv := by rintro (_ | _) <;> rfl
    right_inv := by rintro (_ | _) <;> rfl }
  rw [mk_congr e, mk_option]

/-- Adjoining one point preserves and reflects cardinality two to the continuum. -/
theorem powerContinuum_iff : #(CofinitePoint X) = 2 ^ 𝔠 ↔ #X = 2 ^ 𝔠 := by
  rcases finite_or_infinite X with hf | hi
  · have ht : ℵ₀ < 2 ^ 𝔠 := aleph0_le_continuum.trans_lt (cantor _)
    have : Finite (CofinitePoint X) := finite_iff.mpr hf
    exact iff_of_false ((mk_le_aleph0.trans_lt ht).ne) ((mk_le_aleph0.trans_lt ht).ne)
  · rw [cardinality, mk_add_one_eq]

variable [TopologicalSpace X]

/-- A countable π-base passes both ways between a space and its cofinite-point extension. -/
theorem countablePiWeight_iff : CountablePiWeight (CofinitePoint X) ↔ CountablePiWeight X := by
  constructor
  · intro h
    obtain ⟨B, ⟨hb, hr⟩, hc⟩ := h.out
    let C := {s ∈ B | (base ⁻¹' s).Nonempty}
    refine ⟨_, ⟨?_, ?_⟩, (hc.mono (show C ⊆ B from sep_subset ..)).image (preimage base)⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨(hb s hs.1).1.preimage openEmbedding.continuous, hs.2⟩
    · intro U ho hn
      obtain ⟨s, hs, he⟩ := hr _ (openEmbedding.isOpenMap _ ho) (hn.image base)
      obtain ⟨y, hy⟩ := (hb s hs).2
      obtain ⟨x, _, rfl⟩ := he hy
      refine ⟨_, mem_image_of_mem _ (show s ∈ C from ⟨hs, x, hy⟩), ?_⟩
      exact (preimage_mono he).trans (preimage_image_eq _ base_injective).subset
  intro h
  exact CountablePiWeight.extend openEmbedding point (by
    rintro (_ | x)
    · exact .inl rfl
    · exact .inr ⟨x, rfl⟩)

/-- All singletons are Gδ exactly over countable T₁ spaces. -/
theorem gdeltaPoints_iff :
    (∀ x : CofinitePoint X, IsGδ ({x} : Set (CofinitePoint X))) ↔ Countable X ∧ T1Space X := by
  constructor
  · intro h
    refine ⟨?_, t1Space_iff.mp (t1Space_of_gdeltaPoints h)⟩
    obtain ⟨U, ho, he⟩ := (h point).eq_iInter_nat
    have hp (n) : point ∈ U n := mem_iInter.mp (he ▸ mem_singleton point) n
    have hc := countable_iUnion fun n ↦ ((ho n).2 (hp n)).countable
    rw [← compl_iInter, ← he] at hc
    exact countable_iff.mp (countable_univ_iff.mp (by
      simpa using hc.union (countable_singleton (point : CofinitePoint X))))
  rintro ⟨_, h⟩ x
  have : T1Space (CofinitePoint X) := t1Space_iff.mpr h
  simpa only [compl_compl] using ({x} : Set (CofinitePoint X))ᶜ.to_countable.isGδ_compl

end TopologyByExample.CofinitePoint
