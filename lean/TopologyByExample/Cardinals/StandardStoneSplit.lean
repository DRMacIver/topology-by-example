/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneValues
public import TopologyByExample.Cardinals.StandardStoneCompact
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.BetaNWithOpenPointOverTwoUltrafilters
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Doubling a free ultrafilter and adjoining a point over two ultrafilters

Each space contains an embedded copy of βℕ. The upper bounds follow by
lifting clopen bases or singleton π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open TopologicalSpace

/-- A continuous injection pulls an isolating family back to an isolating family. -/
theorem pseudocharacter_le_of_injective {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [T1Space X] [T1Space Y] {f : X → Y}
    (hc : Continuous f) (hi : Function.Injective f) :
    pseudocharacter X ≤ pseudocharacter Y := by
  have hk := aleph0_le_pseudocharacter Y
  rw [pseudocharacter_le_iff hk]
  intro x
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff (X := Y) hk).mp le_rfl (f x)
  refine ⟨Set.preimage f '' B, ?_, ?_, mk_image_le.trans hb⟩
  · rintro _ ⟨V, hv, rfl⟩
    exact (ho _ hv).preimage hc
  rw [sInter_image, ← preimage_sInter, he]
  ext y
  exact hi.eq_iff

private theorem beta_size : #(Ultrafilter ℕ) = 2 ^ 𝔠 := by
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]

private theorem beta_inf : ℵ₀ ≤ (2 ^ 𝔠 : Cardinal.{0}) :=
  aleph0_le_continuum.trans (cantor _).le

section Double

open DoubleUltrafilter WithOrigins

private theorem sheet : IsOpenEmbedding (chart false : Ultrafilter ℕ → Space) :=
  isOpenEmbedding_chart _

theorem doubleUltra_size : #Space = 2 ^ 𝔠 := by
  refine le_antisymm ?_ (beta_size.ge.trans (mk_le_of_injective sheet.injective))
  have h : Function.Surjective (fun p : Ultrafilter ℕ × Bool ↦ (mk p.1 p.2 : Space)) := by
    intro x
    obtain ⟨y, i, rfl⟩ := exists_mk x
    exact ⟨(y, i), rfl⟩
  refine (mk_le_of_surjective h).trans ?_
  rw [mk_prod, lift_id, lift_id, beta_size]
  exact (mul_le_mul' le_rfl (mk_le_aleph0.trans beta_inf)).trans_eq (mul_eq_self beta_inf)

theorem doubleUltra_spread : 𝔠 ≤ spread Space :=
  beta_nat_spread.trans (spread_le_of_isEmbedding sheet.isEmbedding)

theorem doubleUltra_tightness : 𝔠 ≤ tightness Space :=
  beta_nat_tightness.trans (tightness_le_of_isEmbedding sheet.isEmbedding)

theorem doubleUltra_pseudocharacter : 𝔠 ≤ pseudocharacter Space :=
  beta_nat_tightness.trans ((tightness_le_character _).trans
    ((character_le_pseudocharacter_of_compact _).trans
      (pseudocharacter_le_of_injective sheet.continuous sheet.injective)))

theorem doubleUltra_weight : weight Space ≤ 𝔠 := by
  have h : weight (Ultrafilter ℕ) ≤ 𝔠 := by
    simpa only [mk_nat, two_power_aleph0] using weight_ultrafilter_le ℕ
  obtain ⟨B, hb, hc⟩ := (weight_le_iff aleph0_le_continuum).mp h
  let V := fun p : Bool × B ↦ (chart p.1 '' p.2.val : Set Space)
  refine (weight_le_iff aleph0_le_continuum).mpr
    ⟨range V, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpenMap_chart p.1 _ (hb.isOpen p.2.property)
  · intro x U hx ho
    obtain ⟨y, i, rfl⟩ := exists_mk x
    obtain ⟨b, hB, hy, hs⟩ := hb.exists_subset_of_mem_open
      (show y ∈ chart i ⁻¹' U from hx) (ho.preimage (continuous_chart i))
    exact ⟨_, mem_range_self (i, (⟨b, hB⟩ : B)), mem_image_of_mem _ hy,
      image_subset_iff.mpr hs⟩
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) hc).trans_eq
    (mul_eq_self aleph0_le_continuum)

theorem doubleUltra_piWeight : piWeight Space ≤ ℵ₀ := by
  let V := fun p : Bool × ℕ ↦ (chart p.1 '' {pure p.2} : Set Space)
  refine (piWeight_le_iff le_rfl).mpr ⟨range V, ⟨?_, ?_⟩, mk_range_le.trans mk_le_aleph0⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨isOpenMap_chart p.1 _ (isOpen_singleton_pure ℕ p.2),
      (singleton_nonempty _).image _⟩
  intro U ho hn
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, i, rfl⟩ := exists_mk x
  obtain ⟨_, hm, n, rfl⟩ := dense_iff_inter_open.mp denseRange_pure _
    (ho.preimage (continuous_chart i)) ⟨y, hx⟩
  exact ⟨_, mem_range_self (i, n), image_subset_iff.mpr (singleton_subset_iff.mpr hm)⟩

end Double

open BetaNWithOpenPoint

private theorem embedding_pt : IsEmbedding pt := by
  refine ⟨isInducing_iff_nhds.mpr (fun x ↦ le_antisymm
    (Filter.tendsto_iff_comap.mp (continuous_pt.tendsto x)) ?_), fun _ _ h ↦ pt.inj h⟩
  intro U hU
  obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hU
  exact Filter.mem_comap.mpr ⟨_, (isOpen_ext (b := True) ho (fun _ ↦ trivial)).mem_nhds hx, hs⟩

theorem betaOpen_size : #BetaNWithOpenPoint = 2 ^ 𝔠 := by
  refine le_antisymm ?_ (beta_size.ge.trans (mk_le_of_injective embedding_pt.injective))
  have he : Set.univ ⊆ range pt ∪ {r} := by
    rintro (x | _) _
    exacts [Or.inl (mem_range_self x), Or.inr rfl]
  rw [← mk_univ]
  exact (mk_le_mk_of_subset he).trans ((mk_union_le _ _).trans
    ((add_le_add (mk_range_le.trans_eq beta_size)
      ((le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans beta_inf)).trans_eq
        (add_eq_self beta_inf)))

theorem betaOpen_spread : 𝔠 ≤ spread BetaNWithOpenPoint :=
  beta_nat_spread.trans (spread_le_of_isEmbedding embedding_pt)

theorem betaOpen_tightness : 𝔠 ≤ tightness BetaNWithOpenPoint :=
  beta_nat_tightness.trans (tightness_le_of_isEmbedding embedding_pt)

private def liftOpen (A : Set (Ultrafilter ℕ)) := BetaNWithOpenPoint.ext A
  (betaNP ∈ A ∨ betaNQ ∈ A)

theorem betaOpen_weight : weight BetaNWithOpenPoint ≤ 𝔠 := by
  have h : weight (Ultrafilter ℕ) ≤ 𝔠 := by
    simpa only [mk_nat, two_power_aleph0] using weight_ultrafilter_le ℕ
  obtain ⟨B, hb, hc⟩ := (weight_le_iff aleph0_le_continuum).mp h
  refine (weight_le_iff aleph0_le_continuum).mpr
    ⟨insert {r} (liftOpen '' B), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ (rfl | ⟨A, hA, rfl⟩)
    · exact isOpen_singleton_r
    exact isOpen_ext (hb.isOpen hA) id
  · intro x U hx ho
    cases x with
    | r => exact ⟨_, mem_insert _ _, mem_singleton _, singleton_subset_iff.mpr hx⟩
    | pt x =>
      obtain ⟨V, hV, hxV, hs⟩ := hb.exists_subset_of_mem_open
        (show x ∈ pt ⁻¹' U from hx) ho.1
      refine ⟨liftOpen V, mem_insert_of_mem _ (mem_image_of_mem _ hV), hxV, ?_⟩
      rintro (y | _) hy
      · exact hs hy
      exact ho.2 (Or.imp (fun h ↦ hs h) (fun h ↦ hs h) hy)
  exact mk_insert_le.trans ((add_le_add (mk_image_le.trans hc)
    (one_lt_aleph0.le.trans aleph0_le_continuum)).trans_eq (add_eq_self aleph0_le_continuum))

theorem betaOpen_piWeight : piWeight BetaNWithOpenPoint ≤ ℵ₀ := by
  let g := fun n : ℕ ↦ liftOpen {pure n}
  refine (piWeight_le_iff le_rfl).mpr ⟨insert {r} (range g), ⟨?_, ?_⟩,
    le_aleph0_iff_set_countable.mpr ((countable_range _).insert _)⟩
  · rintro _ (rfl | ⟨n, rfl⟩)
    · exact ⟨isOpen_singleton_r, singleton_nonempty _⟩
    exact ⟨isOpen_ext (isOpen_singleton_pure ℕ n) id, pt (pure n), rfl⟩
  rintro U ho ⟨x | _, hx⟩
  · obtain ⟨_, hm, n, rfl⟩ := dense_iff_inter_open.mp denseRange_pure _ ho.1 ⟨x, hx⟩
    refine ⟨g n, mem_insert_of_mem _ (mem_range_self _), ?_⟩
    rintro (y | _) hy
    · exact singleton_subset_iff.mpr hm hy
    have hs := singleton_subset_iff.mpr hm
    exact ho.2 (Or.imp (fun h ↦ hs h) (fun h ↦ hs h) hy)
  exact ⟨_, mem_insert _ _, singleton_subset_iff.mpr hx⟩

assert_standard_axioms betaOpen_weight
assert_standard_axioms betaOpen_piWeight
assert_standard_axioms doubleUltra_pseudocharacter
assert_standard_axioms doubleUltra_weight

end TopologyByExample.Cardinals.Standard
