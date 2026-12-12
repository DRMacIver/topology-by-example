/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# H-spaces, pointed retracts, products and sums

A section through the unit lets us project the multiplication and both relative unit
homotopies onto a retract. Each factor of a product has such a section.
For a sum it suffices that one summand carry an H-space structure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A retract inherits an H-space structure when its section passes through the unit. -/
theorem admitsHSpace_of_pointed_retract (H : HSpace X) (s : C(Y, X)) (r : C(X, Y))
    (h : Function.LeftInverse r s) (he : s (r H.e) = H.e) : AdmitsHSpaceStructure Y := by
  exact ⟨⟨{
    hmul := ⟨fun p ↦ r (H.hmul (s p.1, s p.2)), by fun_prop⟩
    e := r H.e
    hmul_e_e := by simp [he, H.hmul_e_e]
    eHmul := {
      toContinuousMap := ⟨fun q ↦ r (H.eHmul (q.1, s q.2)), by fun_prop⟩
      map_zero_left := fun y ↦ by simp [he]
      map_one_left := fun y ↦ by simp [h y]
      prop' := fun t y hy ↦ by
        rw [Set.mem_singleton_iff] at hy
        subst y
        change r (H.eHmul (t, s (r H.e))) = r (H.hmul (s (r H.e), s (r H.e)))
        rw [he]
        exact congrArg r (H.eHmul.prop' t H.e (Set.mem_singleton _))
    }
    hmulE := {
      toContinuousMap := ⟨fun q ↦ r (H.hmulE (q.1, s q.2)), by fun_prop⟩
      map_zero_left := fun y ↦ by simp [he]
      map_one_left := fun y ↦ by simp [h y]
      prop' := fun t y hy ↦ by
        rw [Set.mem_singleton_iff] at hy
        subst y
        change r (H.hmulE (t, s (r H.e))) = r (H.hmul (s (r H.e), s (r H.e)))
        rw [he]
        exact congrArg r (H.hmulE.prop' t H.e (Set.mem_singleton _))
    }
  }⟩⟩

/-- Homogeneity lets us arrange for a given section to pass through the unit. -/
theorem admitsHSpace_of_homogeneous_retract [HomogeneousSpace X] [hX : AdmitsHSpaceStructure X]
    (s : C(Y, X)) (r : C(X, Y)) (h : Function.LeftInverse r s) : AdmitsHSpaceStructure Y := by
  obtain ⟨H⟩ := hX.out
  let y := r H.e
  obtain ⟨f, hf⟩ := HomogeneousSpace.out (s y) H.e
  apply admitsHSpace_of_pointed_retract H (f.toContinuousMap.comp s) (r.comp f.symm.toContinuousMap)
  · intro z
    simp [h z]
  · change f (s (r (f.symm H.e))) = H.e
    rw [f.symm_apply_eq.mpr hf.symm, h y, hf]

/-- An arbitrary product admits an H-space structure exactly when all its factors do. -/
theorem pi_admitsHSpaceStructure_iff {ι : Type*} {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] :
    AdmitsHSpaceStructure (∀ i, Z i) ↔ ∀ i, AdmitsHSpaceStructure (Z i) := by
  constructor
  · intro hp i
    classical
    obtain ⟨H⟩ := hp.out
    let s : C(Z i, ∀ j, Z j) := ⟨fun x ↦ Function.update H.e i x, by
      apply continuous_pi
      intro j
      by_cases h : j = i
      · subst j
        simp only [Function.update_self]
        exact continuous_id
      · simp only [Function.update_of_ne h]
        exact continuous_const⟩
    exact admitsHSpace_of_pointed_retract H s ⟨fun g ↦ g i, continuous_apply i⟩
      (fun x ↦ Function.update_self ..) (Function.update_eq_self ..)
  · intro h
    let H (i : ι) : HSpace (Z i) := Classical.choice (h i).out
    exact ⟨⟨{
      hmul := ⟨fun p i ↦ (H i).hmul (p.1 i, p.2 i), continuous_pi fun i ↦ by fun_prop⟩
      e := fun i ↦ (H i).e
      hmul_e_e := funext fun i ↦ (H i).hmul_e_e
      eHmul := {
        toContinuousMap := ⟨fun q i ↦ (H i).eHmul (q.1, q.2 i),
          continuous_pi fun i ↦ by fun_prop⟩
        map_zero_left := fun x ↦ funext fun i ↦ (H i).eHmul.map_zero_left (x i)
        map_one_left := fun x ↦ funext fun i ↦ (H i).eHmul.map_one_left (x i)
        prop' := fun t x hx ↦ by
          rw [Set.mem_singleton_iff] at hx
          subst x
          exact funext fun i ↦ (H i).eHmul.prop' t (H i).e (Set.mem_singleton _)
      }
      hmulE := {
        toContinuousMap := ⟨fun q i ↦ (H i).hmulE (q.1, q.2 i),
          continuous_pi fun i ↦ by fun_prop⟩
        map_zero_left := fun x ↦ funext fun i ↦ (H i).hmulE.map_zero_left (x i)
        map_one_left := fun x ↦ funext fun i ↦ (H i).hmulE.map_one_left (x i)
        prop' := fun t x hx ↦ by
          rw [Set.mem_singleton_iff] at hx
          subst x
          exact funext fun i ↦ (H i).hmulE.prop' t (H i).e (Set.mem_singleton _)
      }
    }⟩⟩

/-- A power indexed by a nonempty set admits an H-space structure iff the base does. -/
theorem power_admitsHSpaceStructure_iff {ι : Type*} [Nonempty ι] :
    AdmitsHSpaceStructure (ι → X) ↔ AdmitsHSpaceStructure X :=
  pi_admitsHSpaceStructure_iff.trans (forall_const ι)

/-- The countable power preserves and reflects admission of an H-space structure. -/
theorem countablePower_admitsHSpaceStructure_iff :
    AdmitsHSpaceStructure (ℕ → X) ↔ AdmitsHSpaceStructure X :=
  power_admitsHSpaceStructure_iff

private theorem continuous_hSpace_sum_right {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : A × (X ⊕ Y) → B} (hl : Continuous fun p : A × X ↦ f (p.1, .inl p.2))
    (hr : Continuous fun p : A × Y ↦ f (p.1, .inr p.2)) : Continuous f := by
  let e : A × (X ⊕ Y) ≃ₜ (A × X) ⊕ (A × Y) := Homeomorph.prodSumDistrib
  have h : Continuous (f ∘ e.symm) := continuous_sum_dom.mpr ⟨hl, hr⟩
  simpa [Function.comp_def] using h.comp e.continuous

private theorem continuous_hSpace_sum_left {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : (X ⊕ Y) × A → B} (hl : Continuous fun p : X × A ↦ f (.inl p.1, p.2))
    (hr : Continuous fun p : Y × A ↦ f (.inr p.1, p.2)) : Continuous f := by
  let e : (X ⊕ Y) × A ≃ₜ (X × A) ⊕ (Y × A) := Homeomorph.sumProdDistrib
  have h : Continuous (f ∘ e.symm) := continuous_sum_dom.mpr ⟨hl, hr⟩
  simpa [Function.comp_def] using h.comp e.continuous

/-- Extend a multiplication to a disjoint sum by returning the first input in the new summand
whenever at least one input belongs to it. -/
theorem sum_admitsHSpaceStructure_of_left (hX : AdmitsHSpaceStructure X) :
    AdmitsHSpaceStructure (X ⊕ Y) := by
  obtain ⟨H⟩ := hX.out
  exact ⟨⟨{
    hmul := ⟨fun p ↦ Sum.elim
      (fun x ↦ Sum.elim (fun z ↦ Sum.inl (H.hmul (x, z))) Sum.inr p.2) Sum.inr p.1, by
        apply continuous_hSpace_sum_left
        · apply continuous_hSpace_sum_right
          · exact continuous_inl.comp H.hmul.continuous
          · exact continuous_inr.comp continuous_snd
        · exact continuous_inr.comp continuous_fst⟩
    e := Sum.inl H.e
    hmul_e_e := congrArg Sum.inl H.hmul_e_e
    eHmul := {
      toContinuousMap := ⟨fun p ↦ Sum.map (fun x ↦ H.eHmul (p.1, x)) id p.2, by
        apply continuous_hSpace_sum_right
        · exact continuous_inl.comp H.eHmul.continuous
        · exact continuous_inr.comp continuous_snd⟩
      map_zero_left := fun z ↦ by
        cases z with
        | inl x => exact congrArg Sum.inl (H.eHmul.map_zero_left x)
        | inr _ => rfl
      map_one_left := fun z ↦ by
        cases z with
        | inl x => exact congrArg Sum.inl (H.eHmul.map_one_left x)
        | inr _ => rfl
      prop' := fun t z hz ↦ by
        rw [Set.mem_singleton_iff] at hz
        subst z
        exact congrArg Sum.inl (H.eHmul.prop' t H.e (Set.mem_singleton _))
    }
    hmulE := {
      toContinuousMap := ⟨fun p ↦ Sum.map (fun x ↦ H.hmulE (p.1, x)) id p.2, by
        apply continuous_hSpace_sum_right
        · exact continuous_inl.comp H.hmulE.continuous
        · exact continuous_inr.comp continuous_snd⟩
      map_zero_left := fun z ↦ by
        cases z with
        | inl x => exact congrArg Sum.inl (H.hmulE.map_zero_left x)
        | inr _ => rfl
      map_one_left := fun z ↦ by
        cases z with
        | inl x => exact congrArg Sum.inl (H.hmulE.map_one_left x)
        | inr _ => rfl
      prop' := fun t z hz ↦ by
        rw [Set.mem_singleton_iff] at hz
        subst z
        exact congrArg Sum.inl (H.hmulE.prop' t H.e (Set.mem_singleton _))
    }
  }⟩⟩

/-- A disjoint sum admits an H-space structure iff at least one summand does. -/
theorem sum_admitsHSpaceStructure_iff :
    AdmitsHSpaceStructure (X ⊕ Y) ↔ AdmitsHSpaceStructure X ∨ AdmitsHSpaceStructure Y := by
  constructor
  · intro h
    obtain ⟨H⟩ := h.out
    cases he : H.e with
    | inl x =>
      left
      exact admitsHSpace_of_pointed_retract H ⟨Sum.inl, continuous_inl⟩
        ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
        (fun _ ↦ rfl) (by rw [he]; rfl)
    | inr y =>
      right
      exact admitsHSpace_of_pointed_retract H ⟨Sum.inr, continuous_inr⟩
        ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
        (fun _ ↦ rfl) (by rw [he]; rfl)
  · rintro (hx | hy)
    · exact sum_admitsHSpaceStructure_of_left hx
    · exact (Homeomorph.admitsHSpaceStructure_iff (Homeomorph.sumComm Y X)).mp
        (sum_admitsHSpaceStructure_of_left hy)

end TopologyByExample
