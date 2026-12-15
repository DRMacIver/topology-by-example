/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardProducts
public import TopologyByExample.Spaces.NaturalsSupercontinuumPower
public import TopologyByExample.Spaces.RealsContinuumPower
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Large powers of the discrete naturals

A closed discrete family of size 𝔠 in ℕ^𝔠 yields one of size 2^𝔠 in
ℕ^(2^𝔠). The new codes record a coordinate witnessing disagreement
with each alternative. Bounded alphabets suffice to compute density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace NatPower

open NaturalsContinuumPower

private abbrev Index := unitInterval ⊕ (Set unitInterval × unitInterval)

private theorem mk_index : #Index ≤ #(Set unitInterval) := by
  simp only [mk_sum, mk_prod, lift_id, mk_set, mk_unitInterval]
  have hc := aleph0_le_continuum.trans (cantor 𝔠).le
  exact (add_le_add (cantor 𝔠).le
    ((mul_le_mul' le_rfl (cantor 𝔠).le).trans_eq (mul_eq_self hc))).trans_eq (add_eq_self hc)

private theorem exists_coord (A B : Set unitInterval) :
    ∃ i, (i ∈ A ↔ i ∈ B) → A = B := by
  by_contra! h
  have he : A = B := Set.ext (fun i ↦ (h i).1)
  exact (h 0).2 he

private def coord (A B : Set unitInterval) := (exists_coord A B).choose

private def code (A : Set unitInterval) : Index → ℕ := by
  classical
  exact Sum.elim (fun i ↦ if i ∈ A then 1 else 0) (fun p ↦ distanceCode (coord A p.1) p.2)

private theorem code_one {A : Set unitInterval} {i : unitInterval} :
    code A (.inl i) = 1 ↔ i ∈ A := by
  classical
  simp [code]

private theorem injective : Function.Injective code :=
  fun _ _ he ↦ Set.ext (fun _ ↦ code_one.symm.trans (he ▸ code_one))

/-- A coordinate in the block addressed by a possible limit and one bit
of the original subset suffice to isolate a single candidate. -/
private theorem isolate {y : Index → ℕ} (hy : y ∈ closure (range code)) :
    ∃ U, IsOpen U ∧ y ∈ U ∧ U ∩ range code = {y} := by
  let B := {i | y (.inl i) = 1}
  let block (x : Index → ℕ) (j : unitInterval) := x (.inr (B, j))
  have hc : Continuous block := continuous_pi (fun _ ↦ continuous_apply _)
  have hr : block y ∈ range distanceCode := by
    refine (closure_minimal ?_ (isClosed_range_distanceCode.preimage hc)) hy
    rintro _ ⟨A, rfl⟩
    exact ⟨coord A B, rfl⟩
  obtain ⟨i, hi⟩ := hr
  have hz : y (.inr (B, i)) = 0 :=
    (congrFun hi i).symm.trans ((distanceCode_eq_zero_iff i i).mpr rfl)
  classical
  let F : Finset Index := {.inl i, .inr (B, i)}
  let U := DiscreteNaturalsPower.cylinder y F
  have ho : IsOpen U := DiscreteNaturalsPower.isOpen_cylinder _ _
  have hu : y ∈ U := DiscreteNaturalsPower.mem_cylinder _ _
  have hs : U ∩ range code ⊆ {code B} := by
    rintro _ ⟨hx, A, rfl⟩
    have hx := DiscreteNaturalsPower.mem_cylinder_iff.mp hx
    have hδ : coord A B = i := (distanceCode_eq_zero_iff _ _).mp
      ((hx (.inr (B, i)) (by simp [F])).trans hz)
    have he : i ∈ A ↔ i ∈ B := code_one.symm.trans
      (Iff.of_eq (congrArg (· = 1) (hx (.inl i) (by simp [F]))))
    have hAB : A = B := (exists_coord A B).choose_spec (by
      change coord A B ∈ A ↔ coord A B ∈ B
      rw [hδ]
      exact he)
    exact congrArg code hAB
  have he : y = code B := by
    by_contra hn
    obtain ⟨z, ⟨hzU, hzB⟩, hzC⟩ := mem_closure_iff.mp hy _
      (ho.inter isClosed_singleton.isOpen_compl) ⟨hu, hn⟩
    exact hzB (hs ⟨hzU, hzC⟩)
  rw [← he] at hs
  exact ⟨U, ho, hu, Subset.antisymm hs (singleton_subset_iff.mpr
    ⟨hu, he.symm ▸ mem_range_self _⟩)⟩

private theorem closed_code : IsClosed (range code) := by
  rw [← closure_subset_iff_isClosed]
  intro y hy
  obtain ⟨U, _, _, he⟩ := isolate hy
  exact (show y ∈ U ∩ range code from he.symm ▸ mem_singleton _).2

private theorem discrete_code : IsDiscrete (range code) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro y hy
  obtain ⟨U, ho, _, he⟩ := isolate (subset_closure hy)
  exact ⟨U, ho, he⟩

theorem extent_super : (2 : Cardinal.{0}) ^ 𝔠 ≤ extent NaturalsSupercontinuumPower := by
  obtain ⟨e⟩ := mk_index
  obtain ⟨_, he⟩ := DiscreteNaturalsPower.exists_isClosedEmbedding e
  refine le_trans ?_ (extent_le_of_isClosedEmbedding he)
  rw [← mk_unitInterval, ← mk_set, ← mk_range_eq _ injective]
  exact mk_le_extent closed_code discrete_code

open DiscreteNaturalsPower

private theorem density_aux : density (Set ℝ → ℕ) ≤ logPower := by
  have hκ := aleph0_lt_aleph_one.le.trans aleph_one_le_logPower
  choose D hd hb using fun n : ℕ ↦ (density_le_iff hκ).mp (density_power (Fin (n + 2))).le
  let f (n : ℕ) (x : Set ℝ → Fin (n + 2)) (i : Set ℝ) := (x i).val
  have hc (n : ℕ) : Continuous (f n) :=
    continuous_pi fun i ↦ continuous_of_discreteTopology.comp (continuous_apply i)
  rw [density_le_iff hκ]
  refine ⟨⋃ n, f n '' D n, ?_, (mk_iUnion_le _).trans
    ((mul_le_mul' (mk_nat.trans_le hκ) (ciSup_le' fun n ↦
      mk_image_le.trans (hb n))).trans_eq (mul_eq_self hκ))⟩
  rw [dense_iff_inter_open]
  intro U ho ⟨x, hx⟩
  obtain ⟨F, hs⟩ := exists_cylinder ho hx
  let n := F.sup x
  have hu : (f n ⁻¹' U).Nonempty := by
    refine ⟨fun i ↦ ⟨min (x i) n, lt_of_le_of_lt (min_le_right _ _) (by omega)⟩, hs ?_⟩
    rw [DiscreteNaturalsPower.mem_cylinder_iff]
    intro i hi
    exact min_eq_left (Finset.le_sup (f := x) hi)
  obtain ⟨z, hz, hz'⟩ := (hd n).inter_open_nonempty _ (ho.preimage (hc n)) hu
  exact ⟨_, hz, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hz'⟩⟩

theorem density_super : density NaturalsSupercontinuumPower = logPower := by
  apply le_antisymm
  · obtain ⟨e⟩ : Nonempty (Set unitInterval ≃ Set ℝ) := by
      apply Cardinal.eq.mp
      rw [mk_set, mk_set, mk_unitInterval, mk_real]
    exact (density_homeomorph (Homeomorph.piCongrLeft (Y := fun _ ↦ ℕ) e)).trans_le density_aux
  unfold logPower
  apply csInf_le'
  have ht := mk_le_tightness_power (Set unitInterval) ℕ
  rw [mk_set, mk_unitInterval] at ht
  exact ht.trans ((tightness_le_character _).trans
    ((character_le_weight _).trans (weight_le_two_pow_density _)))

theorem weight_super : weight NaturalsSupercontinuumPower ≤ 2 ^ 𝔠 :=
  weight_power_le (by rw [mk_set, mk_unitInterval]) ((weight_eq_aleph0_iff.mpr
    inferInstance).trans_le (aleph0_le_continuum.trans (cantor 𝔠).le))

theorem piCharacter_super : (2 : Cardinal.{0}) ^ 𝔠 ≤ piCharacter NaturalsSupercontinuumPower := by
  simpa only [mk_set, mk_unitInterval] using (coords_le_power (Set unitInterval) ℕ).2.1

theorem pseudocharacter_super :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ pseudocharacter NaturalsSupercontinuumPower := by
  simpa only [mk_set, mk_unitInterval] using (coords_le_power (Set unitInterval) ℕ).2.2

theorem tightness_super : (2 : Cardinal.{0}) ^ 𝔠 ≤ tightness NaturalsSupercontinuumPower := by
  simpa only [mk_set, mk_unitInterval] using mk_le_tightness_power (Set unitInterval) ℕ

theorem piCharacter_nat : 𝔠 ≤ piCharacter NaturalsContinuumPower :=
  mk_unitInterval.ge.trans (coords_le_power unitInterval ℕ).2.1

theorem pseudocharacter_nat : 𝔠 ≤ pseudocharacter NaturalsContinuumPower :=
  mk_unitInterval.ge.trans (coords_le_power unitInterval ℕ).2.2

theorem tightness_nat : 𝔠 ≤ tightness NaturalsContinuumPower :=
  mk_unitInterval.ge.trans (mk_le_tightness_power unitInterval ℕ)

theorem extent_real : 𝔠 ≤ extent RealsContinuumPower :=
  (continuum_le_extent_of_exists_closed_discrete closedDiscreteContinuum).trans
    (extent_le_of_isClosedEmbedding RealsContinuumPower.isClosedEmbedding_naturals)

theorem piCharacter_real : 𝔠 ≤ piCharacter RealsContinuumPower :=
  mk_unitInterval.ge.trans (coords_le_power unitInterval ℝ).2.1

theorem pseudocharacter_real : 𝔠 ≤ pseudocharacter RealsContinuumPower :=
  mk_unitInterval.ge.trans (coords_le_power unitInterval ℝ).2.2

theorem tightness_real : 𝔠 ≤ tightness RealsContinuumPower :=
  mk_unitInterval.ge.trans (mk_le_tightness_power unitInterval ℝ)

assert_standard_axioms extent_super
assert_standard_axioms density_super
assert_standard_axioms extent_real

end NatPower

end TopologyByExample.Cardinals.Standard
