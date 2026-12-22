/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitExtensions
import Mathlib.Tactic.TypeStar

/-!
# Stabilizers in disjoint doubles

The two copies of a connected rigid order admit only a global exchange,
whereas a disconnected summand allows local exchanges and a nonrigid
summand allows a symmetry supported on either copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended

open Set Sum

variable {X : Type} [TopologicalSpace X]

/-- A disconnected space admits local exchanges of two copies. -/
theorem stabilizers_double_of_disconnected (hd : ¬ PreconnectedSpace X) :
    Stabilizers (X ⊕ X) := by
  classical
  rw [preconnectedSpace_iff_clopen] at hd
  push Not at hd
  obtain ⟨U, hu, h₁, h₂⟩ := hd
  intro x
  let π : X ⊕ X → X := Sum.elim id id
  have hc : Continuous π := continuous_id.sumElim continuous_id
  obtain ⟨S, hs, hx, y, hy⟩ : ∃ S : Set X, IsClopen S ∧ π x ∉ S ∧ S.Nonempty := by
    by_cases h : π x ∈ U
    · exact ⟨Uᶜ, hu.compl, fun h' ↦ h' h, Set.nonempty_compl.mpr h₂⟩
    exact ⟨U, hu, h, h₁⟩
  let f : X ⊕ X → X ⊕ X := (π ⁻¹' S).piecewise (Homeomorph.sumComm X X) id
  have hf : Continuous f := continuous_piecewise
    (by simp [isClopen_iff_frontier_eq_empty.mp (hs.preimage hc)])
    (Homeomorph.sumComm X X).continuous.continuousOn continuous_id.continuousOn
  have hi : Function.Involutive f := by
    intro z
    have hπ : π ((Homeomorph.sumComm X X) z) = π z := by cases z <;> rfl
    have hh : (Homeomorph.sumComm X X) ((Homeomorph.sumComm X X) z) = z := by cases z <;> rfl
    by_cases hz : π z ∈ S <;> simp only [f, piecewise, mem_preimage, hz, hπ, hh, id, ↓reduceIte]
  refine ⟨⟨⟨f, f, hi, hi⟩, hf, hf⟩, piecewise_eq_of_notMem _ _ _ hx, fun he ↦ ?_⟩
  have h : f (inl y) = inl y := DFunLike.congr_fun he _
  have he' : f (inl y) = inr y := piecewise_eq_of_mem _ _ _ (show inl y ∈ π ⁻¹' S from hy)
  exact inl_ne_inr (h.symm.trans he')

/-- An automorphism of one copy fixes every point in the other. -/
theorem stabilizers_double_of_not_rigid (hn : ¬ RigidSpace X) : Stabilizers (X ⊕ X) := by
  have hh : ¬ ∀ e : X ≃ₜ X, e = Homeomorph.refl _ := fun h ↦ hn ⟨h⟩
  obtain ⟨e, he⟩ := not_forall.mp hh
  rintro (x | x)
  · exact ⟨(Homeomorph.refl X).sumCongr e, rfl, fun h ↦
      he (Homeomorph.ext fun y ↦ inr_injective (DFunLike.congr_fun h (inr y)))⟩
  exact ⟨e.sumCongr (Homeomorph.refl X), rfl, fun h ↦
    he (Homeomorph.ext fun y ↦ inl_injective (DFunLike.congr_fun h (inl y)))⟩

/-- A pair of copies has a trivial point stabilizer precisely for a connected
rigid summand, assuming there is a point. -/
theorem stabilizers_double_iff [PartialOrder X] [Topology.IsUpperSet X] [Nonempty X] :
    Stabilizers (X ⊕ X) ↔ ¬ (RigidSpace X ∧ PreconnectedSpace X) := by
  constructor
  · rintro h ⟨hr, hc⟩
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨f, hf, hn⟩ := h (inl x)
    have hmem := FiniteT0.mem_of_isClopen_of_preconnected isClopen_range_inl
      (f.continuous.comp continuous_inl) (y₀ := x) ⟨x, hf.symm⟩
    exact hn (Homeomorph.ext (eq_self_of_sum_self
      (FiniteT0.preconnectedSpace_iff_comparability.mp hc) (rigidSpace_iff.mp hr)
      (preservesOrder_toEquiv f) (fun y ↦ by obtain ⟨z, hz⟩ := hmem y; exact ⟨z, hz.symm⟩)))
  intro h
  by_cases hr : RigidSpace X
  · exact stabilizers_double_of_disconnected (fun hc ↦ h ⟨hr, hc⟩)
  exact stabilizers_double_of_not_rigid hr

/-- Double a nondiscrete input. The resulting space is disconnected, and its
point stabilizers are nontrivial unless the input was both connected and rigid. -/
theorem doubleWord {w v : ℕ} {s : Bool} (hr : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 0 = false ∧ Compact.double w = v ∧
      (!(w.testBit 6 && w.testBit 13)) = s) :
    Realises (wordRow32 v) false s := by
  obtain ⟨hn, rfl, rfl⟩ := hc
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  have : Nonempty A := by
    by_contra! hs
    exact Bool.false_ne_true (hn.symm.trans ((h 0).mp (inferInstanceAs (DiscreteTopology A))))
  rw [← funext (Compact.double_eq w)]
  refine ⟨A ⊕ A, inferInstance, inferInstance, inferInstance, FastSum.double_agrees h hn,
    iff_of_false (fun h ↦ FinitePoset.not_preconnectedSpace_sum h.toPreconnectedSpace)
      Bool.false_ne_true, ?_⟩
  have h6 : RigidSpace A ↔ w.testBit 6 = true := h 6
  have h13 : PreconnectedSpace A ↔ w.testBit 13 = true := h 13
  rw [stabilizers_double_iff, h6, h13, ← Bool.and_eq_true, Bool.not_eq_true', Bool.not_eq_true]

end TopologyByExample.FinitePoset.Extended
