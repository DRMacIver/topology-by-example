/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ProductWeight
public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Spaces.HomogeneousCellularity.Properties

/-!
# Cantor cubes inside dyadic compacta at regular cardinals

Essential coordinates support a continuous surjection. Conversely a
large family of essential coordinates yields a cube by separating the
images of cylinders and thinning their supports to a Δ-system.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.CompactHausdorff

open Cardinals HomogeneousCellularity

universe u

variable {X I : Type u} [TopologicalSpace X] {f : (I → Bool) → X}

/-- The coordinates on which the value of `f` depends. -/
private def essential (f : (I → Bool) → X) : Set I :=
  {i | ∃ x y, (∀ j, j ≠ i → x j = y j) ∧ f x ≠ f y}

private theorem eq_of_agree [T1Space X] (hf : Continuous f) {x y : I → Bool}
    (ha : ∀ i ∈ essential f, x i = y i) : f x = f y := by
  classical
  by_contra hn
  have h : f ⁻¹' {f y}ᶜ ∈ 𝓝 x := (isClosed_singleton.isOpen_compl.preimage hf).mem_nhds hn
  rw [nhds_pi, Filter.mem_pi'] at h
  obtain ⟨F, t, ht, hs⟩ := h
  have changeFinite (S : Finset I) :
      ∃ z, f z = f y ∧ (∀ i ∈ essential f, z i = x i) ∧ ∀ i ∈ S, z i = x i := by
    induction S using Finset.induction_on with
    | empty => exact ⟨y, rfl, fun i hi ↦ (ha i hi).symm, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
    | @insert a S _ ih =>
      obtain ⟨z, he, hall, hz⟩ := ih
      have hu (i) : update z a (x a) i = x i ↔ i = a ∨ z i = x i := by
        by_cases h : i = a <;> simp [h]
      refine ⟨update z a (x a), ?_, fun i hi ↦ (hu i).mpr (Or.inr (hall i hi)),
        fun i hi ↦ (hu i).mpr ((Finset.mem_insert.mp hi).imp_right (hz i))⟩
      rw [← he]
      by_cases h : a ∈ essential f
      · rw [← hall a h, update_eq_self]
      exact of_not_not fun hn' ↦ h ⟨_, _, fun j hj ↦ update_of_ne hj _ _, hn'⟩
  obtain ⟨z, hz, _, hag⟩ := changeFinite F
  exact (hs (show z ∈ Set.pi (F : Set I) t from fun i hi ↦ by
    rw [hag _ hi]; exact mem_of_mem_nhds (ht i))) hz

private theorem weight_le_essential [CompactSpace X] [T2Space X]
    (hf : Continuous f) (hs : Surjective f) : weight X ≤ max ℵ₀ #(essential f) := by
  classical
  let p (x : essential f → Bool) (i : I) := if hi : i ∈ essential f then x ⟨i, hi⟩ else false
  have hp : Continuous p := by
    refine continuous_pi fun i ↦ ?_
    by_cases hi : i ∈ essential f
    · simp only [p, dite_eq_left hi]
      exact continuous_apply _
    simp only [p, dite_eq_right hi]
    exact continuous_const
  have hsur : Surjective (f ∘ p) := by
    intro x
    obtain ⟨y, rfl⟩ := hs x
    exact ⟨fun i ↦ y i.val, eq_of_agree hf fun i hi ↦ by simp [p, hi]⟩
  refine (Standard.weight_le_networkWeight_of_compact X).trans
    ((networkWeight_le_of_surjective (hf.comp hp) hsur).trans
      ((networkWeight_le_weight _).trans ?_))
  refine weight_pi_le (X := fun _ : essential f ↦ Bool) (le_max_left _ _) ?_ (fun _ ↦ ?_)
  · rw [lift_uzero]
    exact le_max_right _ _
  rw [weight_eq_aleph0_iff.mpr inferInstance, lift_aleph0]
  exact le_max_left _ _

private theorem separated [T2Space X] (hf : Continuous f) (i : I) (hi : i ∈ essential f) :
    ∃ (F : Finset I) (v : Bool → I → Bool),
      (∀ a j, j ≠ i → v a j = v true j) ∧
      ∀ a b, a ≠ b → ∀ z w, (∀ j ∈ F, z j = v a j) → (∀ j ∈ F, w j = v b j) →
        f z ≠ f w := by
  classical
  obtain ⟨x, y, he, hn⟩ := hi
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hn
  have hu := (hU.preimage hf).mem_nhds (show x ∈ f ⁻¹' U from hx)
  have hv := (hV.preimage hf).mem_nhds (show y ∈ f ⁻¹' V from hy)
  rw [nhds_pi, Filter.mem_pi'] at hu hv
  obtain ⟨A, _, ha, hs⟩ := hu
  obtain ⟨B, _, hb, ht⟩ := hv
  have diff (z w : I → Bool) (hz : ∀ j ∈ A ∪ B, z j = x j)
      (hw : ∀ j ∈ A ∪ B, w j = y j) : f z ≠ f w := by
    have hz' : f z ∈ U := hs fun j hj ↦ by
      rw [hz _ (Finset.mem_union_left B hj)]
      exact mem_of_mem_nhds (ha j)
    have hw' : f w ∈ V := ht fun j hj ↦ by
      rw [hw _ (Finset.mem_union_right A hj)]
      exact mem_of_mem_nhds (hb j)
    exact fun h ↦ disjoint_left.mp hd hz' (h.symm ▸ hw')
  refine ⟨A ∪ B, fun a ↦ if a then x else y, ?_, ?_⟩
  · rintro (_ | _) j hj
    · exact (he j hj).symm
    exact rfl
  rintro (_ | _) (_ | _) h z w hz hw
  · exact (h rfl).elim
  · exact (diff w z hw hz).symm
  · exact diff z w hz hw
  exact (h rfl).elim

private theorem glue {J : Type} [T2Space X] (hf : Continuous f)
    (F : J → Finset I) (v : J → Bool → I → Bool)
    (agree : ∀ a b, a ≠ b → ∀ i ∈ F a, i ∈ F b → ∀ p q, v a p i = v b q i)
    (sep : ∀ a p q, p ≠ q → ∀ z w, (∀ j ∈ F a, z j = v a p j) →
      (∀ j ∈ F a, w j = v a q j) → f z ≠ f w) :
    ∃ g : (J → Bool) → X, IsEmbedding g := by
  classical
  have coord (i : I) : ∃ g : (J → Bool) → Bool, Continuous g ∧
      ∀ t a, i ∈ F a → g t = v a (t a) i := by
    by_cases h : ∃ a, i ∈ F a
    · obtain ⟨a, ha⟩ := h
      refine ⟨fun t ↦ v a (t a) i,
        (continuous_of_discreteTopology (f := fun p ↦ v a p i)).comp (continuous_apply a),
        fun t b hb ↦ ?_⟩
      by_cases he : a = b
      · rw [he]
      exact agree a b he i ha hb _ _
    exact ⟨fun _ ↦ false, continuous_const, fun _ a ha ↦ (h ⟨a, ha⟩).elim⟩
  choose g hg he using coord
  let p (t : J → Bool) (i : I) := g i t
  have hp : Continuous p := continuous_pi hg
  have hinj : Injective (f ∘ p) := by
    intro x y h
    funext a
    exact of_not_not fun hn ↦ sep a _ _ hn (p x) (p y)
      (fun j hj ↦ he j x a hj) (fun j hj ↦ he j y a hj) h
  exact ⟨_, ((hf.comp hp).isClosedEmbedding hinj).isEmbedding⟩

private theorem embed {J : Type} [T2Space X] (hf : Continuous f)
    (hr : (#J).IsRegular) (hu : ℵ₀ < #J) (hc : lift.{u} #J ≤ #(essential f)) :
    ∃ g : (J → Bool) → X, IsEmbedding g := by
  classical
  have hreg : (lift.{u} #J).IsRegular := hr.lift
  have hunc : ℵ₀ < lift.{u} #J := by simpa only [lift_aleph0] using lift_lt.{0, u}.mpr hu
  choose! F v he hd using separated hf
  obtain ⟨A, ha, hA, R, hR⟩ := exists_delta_system hreg hunc _ F hc
  let B := A \ (R : Set I)
  have hb : lift.{u} #J ≤ #B := by
    rw [show #B = #A from mk_sdiff_eq_left_of_finite
      (show A.Infinite from fun hf ↦
        (hunc.trans_le hA).not_ge (mk_le_aleph0_iff.mpr hf.countable)) R.finite_toSet]
    exact hA
  let r (i : B) (j : R) := v i.val true j.val
  obtain ⟨p, hp⟩ := exists_fiber_card_ge_of_isRegular hreg
    ((lt_aleph0_of_finite _).trans hunc) hb r
  obtain ⟨e⟩ : Nonempty (J ↪ {i : B // r i = p}) := lift_mk_le'.mp (by
    rw [lift_uzero]
    exact hp)
  let k (a : J) := (e a).val.val
  have hka (a : J) : k a ∈ A := (e a).val.property.1
  have hki : Injective k := fun _ _ h ↦ e.injective (Subtype.ext (Subtype.ext h))
  have root (a : J) (j : I) (hj : j ∈ R) (q) : v (k a) q j = p ⟨j, hj⟩ := by
    have hn : j ≠ k a := fun h ↦ (e a).val.property.2 (show k a ∈ R from h ▸ hj)
    exact (he _ (ha (hka a)) q j hn).trans (congrFun (e a).property ⟨j, hj⟩)
  refine glue hf (fun a ↦ F (k a)) (fun a ↦ v (k a)) ?_ fun a ↦ hd _ (ha (hka a))
  intro a b hn i hi hj q t
  have hiR : i ∈ R := by
    rw [← hR _ (hka a) _ (hka b) (hki.ne hn)]
    exact Finset.mem_inter.mpr ⟨hi, hj⟩
  exact (root a i hiR q).trans (root b i hiR t).symm

/-- Every dyadic compactum of weight at least a regular uncountable
cardinal contains a copy of the Cantor cube at that cardinal. -/
theorem dyadic_cube_of_regular {J : Type} [hD : DyadicSpace X]
    (hr : (#J).IsRegular) (hu : ℵ₀ < #J) (hw : lift.{u} #J ≤ weight X) :
    ∃ g : (J → Bool) → X, IsEmbedding g := by
  rcases hD.out with ⟨hK, hT, he | ⟨I, f, hf, hs⟩⟩
  · have : Finite X := inferInstance
    have : DiscreteTopology X := inferInstance
    rw [weight_eq_aleph0_iff.mpr inferInstance] at hw
    exact ((show ℵ₀ < lift.{u} #J by simpa only [lift_aleph0] using lift_lt.{0, u}.mpr hu).not_ge
      hw).elim
  refine embed hf hr hu ?_
  rcases le_max_iff.mp (hw.trans (weight_le_essential hf hs)) with h | h
  · exact ((show ℵ₀ < lift.{u} #J by simpa only [lift_aleph0] using lift_lt.{0, u}.mpr hu).not_ge
      h).elim
  exact h

end TopologyByExample.CompactHausdorff
