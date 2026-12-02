/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingHCovers
public import TopologyByExample.Theorems.CountableClosedMetacompactCover
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.Category
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Local bases, cardinality and countable coverings of Example H

A missing coordinate defeats any countable local basis at a distinguished
point. Closed discrete height levels give countable metacompactness, hence
countable paracompactness by normality. The full function carrier has the
cardinality of a double power set of the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BingExampleH

/-- A spike specifying its centre's singleton coordinate is clopen. -/
theorem isClopen_spike (p : ℝ) (f : Finset Coord) (n : ℕ) (hp : ({p} : Coord) ∈ f) :
    IsClopen (spike (point p) f n) := by
  have ho : IsOpen (spike (point p) f n) := basic_point p (f, n) ▸ isOpen_basic _ _
  have hsub : spike (point p) f n ⊆ yes {p} := by
    intro x hx
    have he := basic_parity (point p) (f, n) (by rwa [basic_point]) hp
    have ht : (point p).value {p} % 2 = 1 := (point_mem_yes p {p}).2 rfl
    exact he.trans ht
  refine ⟨isOpen_compl_iff.1 ?_, ho⟩
  apply isOpen_iff_mem_nhds.2
  intro x hx
  by_cases hxp : x ∈ range point
  · obtain ⟨q, rfl⟩ := hxp
    have hqp : q ≠ p := fun he ↦ hx (Or.inl (congrArg point he))
    have hq : point q ∈ (yes {p})ᶜ := by simpa using hqp
    exact mem_of_superset ((isClopen_yes _).isClosed.isOpen_compl.mem_nhds hq)
      (compl_subset_compl.2 hsub)
  · exact mem_of_superset ((isOpen_singleton_of_not_principal hxp).mem_nhds rfl)
      (singleton_subset_iff.2 hx)

instance : ZeroDimensionalSpace Space := by
  classical
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2
  apply isTopologicalBasis_of_isOpen_of_nhds (s := {s : Set Space | IsClopen s})
    (fun _ h ↦ h.2)
  intro x U hx hU
  obtain ⟨a, -, ha⟩ := (nhds_basis x).mem_iff.1 (hU.mem_nhds hx)
  by_cases hxp : x ∈ range point
  · obtain ⟨p, rfl⟩ := hxp
    let b : Finset Coord × ℕ := (insert {p} a.1, a.2)
    refine ⟨basic (point p) b, ?_, mem_basic_self _ _, ?_⟩
    · rw [basic_point]
      exact isClopen_spike p _ _ (Finset.mem_insert_self _ _)
    · exact (basic_anti _ (a := a) (b := b) (Finset.subset_insert _ _) le_rfl).trans ha
  · exact ⟨{x}, ⟨isClosed_singleton, isOpen_singleton_of_not_principal hxp⟩, rfl,
      singleton_subset_iff.2 hx⟩

instance : HasIsolatedPoint Space :=
  ⟨⟨liftBinary ∅ 0, isOpen_singleton_of_not_principal (liftBinary_not_principal ∅ 0)⟩⟩

/-- Countably many finite parity restrictions cannot form a local basis. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := by
  classical
  intro h
  let := h
  obtain ⟨U, hU⟩ := (𝓝 (point 0)).exists_antitone_basis
  have hb (n : ℕ) := (nhds_point 0).mem_iff.1 (hU.mem n)
  choose a _ ha using hb
  have hc : (⋃ n, ((a n).1 : Set Coord)).Countable :=
    countable_iUnion fun n ↦ (a n).1.finite_toSet.countable
  obtain ⟨q, hq, hqf⟩ : ∃ q ∈ (BingExampleG.point 0).support,
      q ∉ ⋃ n, ((a n).1 : Set Coord) := by
    by_contra hn
    push Not at hn
    exact BingExampleG.not_countable_support_point 0 (hc.mono hn)
  have hn : yes q ∈ 𝓝 (point 0) :=
    (isClopen_yes q).isOpen.mem_nhds ((point_mem_yes 0 q).2 hq)
  obtain ⟨n, -, hn⟩ := hU.toHasBasis.mem_iff.1 hn
  let s := (BingExampleG.point 0).support ∩ ((a n).1 : Set Coord)
  let x := liftBinary s (a n).2
  have hx : x ∈ spike (point 0) (a n).1 (a n).2 := by
    refine Or.inr ⟨liftBinary_high s (a n).2, ?_⟩
    intro r hr
    change (liftBinary s (a n).2).value r % 2 = _
    rw [liftBinary_parity]
    by_cases h : (0 : ℝ) ∈ r <;> simp [s, BingExampleG.point, hr, point, h]
  have hxy := hn (ha n hx)
  have hqn : q ∉ (a n).1 := fun h ↦ hqf (mem_iUnion.2 ⟨n, h⟩)
  have hqs : q ∉ s := fun h ↦ hqn h.2
  change (liftBinary s (a n).2).value q % 2 = 1 at hxy
  rw [liftBinary_parity, ite_eq_right hqs] at hxy
  exact Nat.zero_ne_one hxy

/-- The closed discrete layers, with the distinguished points as the first layer. -/
def closedLayer : ℕ → Set Space
  | 0 => range point
  | n + 1 => level n

/-- Every layer is closed. -/
theorem isClosed_closedLayer (n : ℕ) : IsClosed (closedLayer n) := by
  cases n
  · exact isClosed_principals
  · exact isClosed_level _

/-- Every layer is a discrete subspace. -/
theorem isDiscrete_closedLayer (n : ℕ) : IsDiscrete (closedLayer n) := by
  cases n
  · exact isDiscrete_principals
  · exact isDiscrete_level _

/-- The closed discrete layers cover the space. -/
theorem iUnion_closedLayer : (⋃ n, closedLayer n) = Set.univ := by
  apply eq_univ_of_forall
  intro x
  by_cases hxp : x ∈ range point
  · exact mem_iUnion.2 ⟨0, hxp⟩
  · exact mem_iUnion.2 ⟨x.value ∅ + 1, hxp, le_rfl⟩

instance : CountablyMetacompactSpace Space :=
  countablyMetacompactSpace_of_countable_closed_cover closedLayer isClosed_closedLayer
    iUnion_closedLayer (fun n ↦ by
      let : DiscreteTopology (closedLayer n) :=
        isDiscrete_iff_discreteTopology.1 (isDiscrete_closedLayer n)
      infer_instance)

instance : CountablyParacompactSpace Space :=
  countablyParacompactSpace_of_normal_countablyMetacompact

/-- The exact cardinality of Example H. -/
theorem cardinality : #Space = 2 ^ ((2 : Cardinal) ^ 𝔠) := by
  let e : Space ≃ (Coord → ℕ) := ⟨Space.value, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have he : #Space = (ℵ₀ : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
    simpa only [mk_arrow, mk_nat, Coord, mk_set, mk_real, lift_id] using mk_congr e
  rw [he]
  apply le_antisymm
  · calc
      ℵ₀ ^ (2 ^ 𝔠) ≤ 𝔠 ^ (2 ^ 𝔠) := power_le_power_right aleph0_le_continuum
      _ = ((2 : Cardinal) ^ ℵ₀) ^ ((2 : Cardinal) ^ 𝔠) := by rw [two_power_aleph0]
      _ = (2 : Cardinal) ^ (ℵ₀ * ((2 : Cardinal) ^ 𝔠)) := power_mul.symm
      _ = (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
        rw [mul_eq_right (aleph0_le_continuum.trans (cantor _).le)
          (aleph0_le_continuum.trans (cantor _).le) (by simp)]
  · exact power_le_power_right (by simp)

/-- Example H exceeds the power set of the continuum. -/
theorem not_cardinality_atMost : ¬#Space ≤ 2 ^ 𝔠 := by
  rw [cardinality]
  exact (cantor _).not_ge

end TopologyByExample.BingExampleH
