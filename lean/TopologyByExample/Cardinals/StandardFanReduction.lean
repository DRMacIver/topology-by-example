/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCofiniteFan
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Tightness of powers of the real cofinite fan

Replacing each point by a nonempty set of representatives in a sequential
fan allows closure witnesses to be transferred in arbitrary powers. At the
vertex we use the continuum many natural numbers in a distance code. A set
of these codes admitting a pointwise bound is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace FanProduct

open CorePowerTransfers NaturalsContinuumPower

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private def ModelsAt (x : X) (y : Y) (R : X → Y → Prop) : Prop :=
  (∀ u, ∃ v, R u v) ∧
  (∀ V, IsOpen V → y ∈ V → IsOpen {u | ∃ v ∈ V, R u v} ∧ ∃ v ∈ V, R x v) ∧
  (∀ U, IsOpen U → x ∈ U → ∃ V, IsOpen V ∧ y ∈ V ∧
    ∀ u v, R u v → v ∈ V → u ∈ U)

private theorem models_power (I : Type) (h : ∀ x : X, ∃ y : Y, ∃ R, ModelsAt x y R) :
    tightness (I → X) ≤ tightness (I → Y) := by
  classical
  choose b R hr using h
  let κ := tightness (I → Y)
  have hk : ℵ₀ ≤ κ := aleph0_le_tightness _
  rw [tightness_le_iff hk]
  intro A x hx
  let B := {z : I → Y | ∃ u ∈ A, ∀ i, R (x i) (u i) (z i)}
  have hb : (fun i ↦ b (x i)) ∈ closure B := by
    rw [mem_closure_iff]
    intro W hw hy
    obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hw _ hy
    let U (i : I) := {u | ∃ v ∈ V i, R (x i) u v}
    have hu (i : I) (hi : i ∈ F) : IsOpen (U i) ∧ x i ∈ U i :=
      (hr (x i)).2.1 (V i) (hv i hi).1 (hv i hi).2
    obtain ⟨u, hU, hA⟩ := mem_closure_iff.mp hx _ (isOpen_set_pi
      (s := U) F.finite_toSet (fun i hi ↦ (hu i hi).1)) (fun i hi ↦ (hu i hi).2)
    have he (i : I) : ∃ v, R (x i) (u i) v ∧ (i ∈ F → v ∈ V i) := by
      by_cases hi : i ∈ F
      · obtain ⟨v, hV, hR⟩ := hU i hi
        exact ⟨v, hR, fun _ ↦ hV⟩
      obtain ⟨v, hR⟩ := (hr (x i)).1 (u i)
      exact ⟨v, hR, fun h ↦ (hi h).elim⟩
    choose z hz hz' using he
    exact ⟨z, hs hz', u, hA, hz⟩
  obtain ⟨D, hd, hd', hy⟩ := (tightness_le_iff hk).mp le_rfl _ _ hb
  have he (z : D) : ∃ u ∈ A, ∀ i, R (x i) (u i) (z.val i) := hd z.property
  choose f hf hR using he
  refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans hd', ?_⟩
  rw [mem_closure_iff]
  intro W hw hx'
  obtain ⟨F, U, hu, hs⟩ := isOpen_pi_iff.mp hw _ hx'
  have he (i : I) : ∃ V, IsOpen V ∧ b (x i) ∈ V ∧
      (i ∈ F → ∀ u v, R (x i) u v → v ∈ V → u ∈ U i) := by
    by_cases hi : i ∈ F
    · obtain ⟨V, ho, hv, ht⟩ := (hr (x i)).2.2 (U i) (hu i hi).1 (hu i hi).2
      exact ⟨V, ho, hv, fun _ ↦ ht⟩
    exact ⟨univ, isOpen_univ, mem_univ _, fun h ↦ (hi h).elim⟩
  choose V ho hv ht using he
  obtain ⟨z, hV, hz⟩ := mem_closure_iff.mp hy _
    (isOpen_set_pi (s := V) F.finite_toSet (fun i _ ↦ ho i)) (fun i _ ↦ hv i)
  exact ⟨_, hs (fun i hi ↦ ht i hi _ _ (hR ⟨z, hz⟩ i) (hV i hi)),
    mem_range_self (⟨z, hz⟩ : D)⟩

private theorem isolated_models (s : Spokes Y ℕ) {x : X} (h : IsOpen ({x} : Set X)) :
    ∃ y : Y, ∃ R, ModelsAt x y R := by
  let R := fun u v ↦ v = s.vertex ∨ u = x ∧ v = s.pt 0 0
  refine ⟨s.pt 0 0, R, fun u ↦ ⟨_, Or.inl rfl⟩, ?_, ?_⟩
  · intro V _ hv
    refine ⟨?_, _, hv, Or.inr ⟨rfl, rfl⟩⟩
    by_cases he : s.vertex ∈ V
    · have ht : {u | ∃ v ∈ V, R u v} = Set.univ :=
        eq_univ_of_forall (fun u ↦ ⟨_, he, Or.inl rfl⟩)
      rw [ht]
      exact isOpen_univ
    have ht : {u | ∃ v ∈ V, R u v} = {x} := by
      ext u
      constructor
      · rintro ⟨v, hV, hv' | ⟨rfl, _⟩⟩
        · exact (he (hv' ▸ hV)).elim
        exact mem_singleton _
      intro hu
      exact ⟨_, hv, Or.inr ⟨hu, rfl⟩⟩
    rwa [ht]
  intro U _ hx
  refine ⟨_, s.isolated 0 0, mem_singleton _, ?_⟩
  rintro u v (rfl | ⟨rfl, _⟩) h'
  · exact (s.ne 0 0 (mem_singleton_iff.mp h').symm).elim
  exact hx

private theorem vertex_models (t : Spokes X ℝ) (s : Spokes Y ℕ) :
    ∃ R, ModelsAt t.vertex s.vertex R := by
  obtain ⟨e⟩ : #ℝ ≤ #unitInterval := mk_real.le.trans_eq mk_unitInterval.symm
  obtain ⟨l⟩ : #(ℝ × unitInterval) ≤ #ℝ := by
    rw [mk_prod, lift_id, lift_id, mk_real, mk_unitInterval, mul_eq_self aleph0_le_continuum]
  let z (r a : ℝ) (i : unitInterval) := s.pt (l (r, i)) (distanceCode (e a) i)
  let R := fun u v ↦ (u = t.vertex ∧ v = s.vertex) ∨
    ∃ r a i, u = t.pt r a ∧ v = z r a i
  refine ⟨R, ?_, ?_, ?_⟩
  · intro u
    rcases t.cases u with rfl | ⟨r, a, rfl⟩
    · exact ⟨_, Or.inl ⟨rfl, rfl⟩⟩
    exact ⟨_, Or.inr ⟨r, a, 0, rfl, rfl⟩⟩
  · intro V ho hv
    refine ⟨t.isOpen_iff.mpr ?_, _, hv, Or.inl ⟨rfl, rfl⟩⟩
    intro _ r
    choose g hg using fun i ↦ (s.isOpen_iff.mp ho hv (l (r, i))).bddAbove
    apply (finite_distance_codes e g).subset
    intro a ha i
    apply hg i
    exact fun h ↦ ha ⟨_, h, Or.inr ⟨r, a, i, rfl, rfl⟩⟩
  intro U ho hu
  let V := {v | ∀ u, R u v → u ∈ U}
  refine ⟨V, s.isOpen_iff.mpr ?_, ?_, fun u v hR hv ↦ hv _ hR⟩
  · intro _ j
    by_cases hj : j ∈ range l
    · obtain ⟨⟨r, i⟩, rfl⟩ := hj
      apply ((t.isOpen_iff.mp ho hu r).image (fun a ↦ distanceCode (e a) i)).subset
      intro n hn
      by_contra he
      apply hn
      rintro u (⟨_, h⟩ | ⟨r', a, i', rfl, h⟩)
      · exact (s.ne _ _ h).elim
      obtain ⟨hl, hn'⟩ := s.inj h
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (l.injective hl)
      exact of_not_not fun h ↦ he ⟨a, h, hn'.symm⟩
    apply (finite_empty (α := ℕ)).subset
    intro n hn
    exfalso
    apply hn
    rintro u (⟨_, h⟩ | ⟨r, a, i, _, h⟩)
    · exact (s.ne _ _ h).elim
    exact (hj ⟨_, (s.inj h).1.symm⟩).elim
  rintro u (⟨rfl, _⟩ | ⟨r, a, i, _, h⟩)
  · exact hu
  exact (s.ne _ _ h.symm).elim

/-- Products of the real cofinite fan have the same tightness as products of
the ordinary sequential fan on continuum many spokes. -/
theorem tightness_power_eq (I : Type) : tightness (I → RealCofiniteFan) =
    tightness (I → CoreProductTransfers.ContinuumSequentialFan) := by
  apply le_antisymm
  · apply models_power
    intro x
    rcases LargeFans.cofinite.cases x with rfl | ⟨r, a, rfl⟩
    · exact ⟨_, vertex_models LargeFans.cofinite LargeFans.seq⟩
    exact isolated_models LargeFans.seq (LargeFans.cofinite.isolated r a)
  obtain ⟨_, he⟩ := exists_embedding_continuumSequentialFan
  exact tightness_le_of_isEmbedding (IsEmbedding.piMap fun _ : I ↦ he)

assert_standard_axioms tightness_power_eq

end FanProduct

/-- The tightness of a countable power is the supremum over its finite powers.
Each basic neighbourhood tests only finitely many coordinates. -/
theorem tightness_nat_power_eq_iSup (X : Type) [TopologicalSpace X] [Nonempty X] :
    tightness (ℕ → X) = ⨆ n : ℕ, tightness (Fin n → X) := by
  classical
  let κ := ⨆ n : ℕ, tightness (Fin n → X)
  have hk (n : ℕ) : tightness (Fin n → X) ≤ κ := le_ciSup bddAbove_of_small n
  have hi := (aleph0_le_tightness _).trans (hk 0)
  let p (n : ℕ) (z : ℕ → X) (i : Fin n) := z i
  have hp (n : ℕ) : Continuous (p n) := continuous_pi fun i ↦ continuous_apply i.val
  apply le_antisymm
  · rw [tightness_le_iff hi]
    intro A x hx
    have he (n : ℕ) : ∃ B ⊆ A, #B ≤ κ ∧ p n x ∈ closure (p n '' B) := by
      have hcl := image_closure_subset_closure_image (hp n) (mem_image_of_mem (p n) hx)
      obtain ⟨D, hd, hb, hc⟩ := (tightness_le_iff hi).mp (hk n) _ _ hcl
      choose f hf hf' using fun d : D ↦ show ∃ u ∈ A, p n u = d.val from hd d.property
      refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans hb, closure_mono ?_ hc⟩
      exact fun d h ↦ ⟨_, mem_range_self (⟨d, h⟩ : D), hf' ⟨d, h⟩⟩
    choose B hb hb' hc using he
    refine ⟨⋃ n, B n, iUnion_subset hb, (mk_iUnion_le _).trans
      ((mul_le_mul' (mk_nat.trans_le hi) (ciSup_le' hb')).trans_eq (mul_eq_self hi)), ?_⟩
    rw [mem_closure_iff]
    intro W hw hx'
    obtain ⟨F, U, hu, hs⟩ := isOpen_pi_iff.mp hw x hx'
    let n := F.sup id + 1
    let S := {i : Fin n | i.val ∈ F}
    have ho := isOpen_set_pi (s := fun i : Fin n ↦ U i)
      (S.toFinite) (fun i hi ↦ (hu _ hi).1)
    obtain ⟨_, hV, y, hy, rfl⟩ := mem_closure_iff.mp (hc n) _ ho (fun _ h ↦ (hu _ h).2)
    refine ⟨y, hs (fun i h ↦ ?_), mem_iUnion.mpr ⟨n, hy⟩⟩
    exact hV ⟨i, Nat.lt_succ_of_le (Finset.le_sup (f := id) h)⟩ h
  apply ciSup_le'
  intro n
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  let e (z : Fin n → X) (i : ℕ) := if h : i < n then z ⟨i, h⟩ else x
  have he : IsEmbedding e := by
    apply Function.LeftInverse.isEmbedding (f := p n)
      (fun z ↦ funext fun i ↦ by simp [p, e, i.isLt]) (hp n)
    apply continuous_pi
    intro i
    by_cases h : i < n
    · simpa [e, h] using (continuous_apply (⟨i, h⟩ : Fin n) :
        Continuous fun z : Fin n → X ↦ z ⟨i, h⟩)
    simp only [e, dite_eq_right h]
    exact continuous_const
  exact tightness_le_of_isEmbedding he

assert_standard_axioms tightness_nat_power_eq_iSup

end TopologyByExample.Cardinals.Standard
