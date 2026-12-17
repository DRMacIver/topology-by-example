/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Cardinals.SpacesAdvanced
public import TopologyByExample.Cardinals.SparseTwin002
public import TopologyByExample.Cardinals.TinyBundle004
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.StoneCechRemainder
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.TinyBundle005`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerPlateauBase
section _Consolidated_001

/-!
# Separable cubes at intermediate indices

For an infinite θ at most the continuum the cube of weight θ is separable.
We use this both in the final-segment refinement and in adjoining a large
independent family of tests at a point of a separable Lindelöf space of size θ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set Function Filter
open scoped Topology

namespace TopologyByExample.Cardinals

/-- A ccc example of any successor density above θ and at most its power set,
with Lindelöf degree and character θ. -/
theorem exists_plateauTail {θ κ : Cardinal.{0}} (hc : ℵ₀ ≤ θ) (hθ : θ ≤ 𝔠) (hk : θ ≤ κ)
    (hs : Order.succ κ ≤ 2 ^ θ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ κ, Order.succ κ, θ, θ, Order.succ κ] := by
  obtain ⟨φ, hφ⟩ := exists_cofinal_cube_embedding hc hk hs
  have : Infinite (FinalSegTop κ φ) := FinalSegTop.infinite (hc.trans hk)
  have : T2Space (FinalSegTop κ φ) := FinalSegTop.t2Space_of_injective φ.injective
  have hpow := (Cardinal.cantor θ).le
  have : Infinite (KatetovDenseSub θ θ) := KatetovDenseSub.infinite hc le_rfl hpow
  have hsk := hk.trans (Order.le_succ κ)
  have hχ : character (FinalSegTop κ φ) ≤ θ :=
    FinalSegTop.character_le.trans (CantorCube.character_eq hc).le
  have hL : lindelofDegree (FinalSegTop κ φ) ≤ θ :=
    FinalSegTop.lindelofDegree_le_weight.trans (CantorCube.weight_eq hc).le
  have hcc : cellularity (FinalSegTop κ φ) ≤ ℵ₀ :=
    (FinalSegTop.cellularity_le_density_of_cofinal hφ).trans
      (CantorCube.density_le_of_le_two_pow le_rfl (hθ.trans Cardinal.two_power_aleph0.ge))
  refine ⟨FinalSegTop κ φ ⊕ KatetovDenseSub θ θ, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_katetovDenseSub hc le_rfl hpow]
  fin_cases i <;> simp [classicSixVec, hcc, FinalSegTop.density_eq (hc.trans hk),
    FinalSegTop.weight_eq (hc.trans hk) ((CantorCube.character_eq hc).le.trans hsk), hL, hχ,
    FinalSegTop.card_eq (hc.trans hk), hsk]

/-- The independent apex over the union of a countable dense set, the zero
function and the single-coordinate indicators in the Cantor cube. -/
theorem exists_plateauApex {θ : Cardinal.{0}} (hθ : ℵ₀ ≤ θ) (hc : θ ≤ 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, ℵ₀, 2 ^ θ, ℵ₀, 2 ^ θ, θ] := by
  classical
  let D := countableDenseCubeSet θ hc
  obtain ⟨hd, hm⟩ := CountableDenseCube.dense_spec θ hc
  let e (i : θ.out) : CantorCube θ := fun j ↦ decide (j = i)
  let z : CantorCube θ := fun _ ↦ false
  let Y := D ∪ insert z (range e)
  have he : Injective e := by
    intro i j h
    simpa [e] using congrFun h i
  have hy : #Y = θ := by
    refine le_antisymm ?_ ?_
    · have hr : #(range e) ≤ θ := mk_range_le.trans (mk_out θ).le
      have hi : #(insert z (range e) : Set (CantorCube θ)) ≤ θ := mk_insert_le.trans
        ((add_le_add hr (one_le_aleph0.trans hθ)).trans (add_eq_self hθ).le)
      exact (mk_union_le _ _).trans
        ((add_le_add (hm.trans hθ) hi).trans (add_eq_self hθ).le)
    · have hs : range e ⊆ Y := (subset_insert _ _).trans subset_union_right
      exact (mk_out θ).ge.trans ((mk_range_eq e he).ge.trans (mk_le_mk_of_subset hs))
  have : Infinite Y := aleph0_le_mk_iff.mp (hθ.trans hy.ge)
  have hL : lindelofDegree Y = ℵ₀ := by
    have ht' : Tendsto (fun i j : θ.out ↦ decide (j = i)) cofinite
        (𝓝 (fun _ : θ.out ↦ false)) := by
      rw [tendsto_pi_nhds]
      intro i
      apply tendsto_const_nhds.congr'
      filter_upwards [show {i}ᶜ ∈ (cofinite : Filter θ.out) by simp] with j hj
      have hne : i ≠ j := fun h ↦ hj (mem_singleton_iff.mpr h.symm)
      simp [hne]
    have ht : Tendsto e cofinite (𝓝 z) := ht'
    have hD : D.Countable := le_aleph0_iff_set_countable.mp hm
    exact lindelofDegree_eq_aleph0_iff.mpr (isLindelof_iff_lindelofSpace.mp
      (hD.isLindelof.union ht.isCompact_insert_range_of_cofinite.isLindelof))
  have hdY : density Y = ℵ₀ := by
    let E : Set Y := Subtype.val ⁻¹' D
    have hdE : Dense E := by
      rw [dense_iff_inter_open]
      rintro W hw ⟨x, hx⟩
      obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
      obtain ⟨y, hyv, hyd⟩ := hd.inter_open_nonempty V hv ⟨x.val, hx⟩
      exact ⟨⟨y, Or.inl hyd⟩, hyv, hyd⟩
    have hE : #E ≤ ℵ₀ := by
      rw [← mk_image_eq_of_injOn _ E Subtype.val_injective.injOn]
      exact (mk_le_mk_of_subset (image_preimage_subset _ _)).trans hm
    exact le_antisymm ((density_le_of_dense hdE).trans (max_le le_rfl hE)) (aleph0_le_density _)
  let w : DiscreteWitness Y :=
    { idx := θ.out
      pt := fun i ↦ ⟨e i, Or.inr (Or.inr (mem_range_self i))⟩
      openSet := fun i ↦ {x | x.val i = true}
      isOpen_openSet := fun i ↦ isOpen_induced_iff.mpr
        ⟨{f : CantorCube θ | f i = true}, IsOpen.preimage
          (continuous_apply i : Continuous fun f : CantorCube θ ↦ f i)
          (isOpen_discrete ({true} : Set Bool)), rfl⟩
      mem_openSet_iff := by
        intro i j
        change decide (j = i) = true ↔ i = j
        simp [eq_comm]
      mk_idx_eq := (mk_out θ).trans hy.symm
      infinite := inferInstance }
  refine ⟨IndepTailApex Y w, inferInstance, inferInstance, inferInstance, ?_⟩
  have hcell := le_antisymm ((cellularity_le_density Y).trans hdY.le) (aleph0_le_cellularity _)
  rw [classicSixVec_indepTailApex, hcell, hdY, hL, card_eq_mk, hy]

end TopologyByExample.Cardinals
end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.Density
section _Consolidated_002

/-!
# Density and local π-bases

Local π-bases at the points of a dense set give a π-base. Together with the
reverse inequalities this computes π-weight from density and π-character.

The Sorgenfrey line illustrates the difference between π-weight and network
weight. It is hereditarily separable but each network has at least as many
members as the line has points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

/-- Local π-bases at points of a dense set give a π-base of the same infinite bound. -/
theorem piWeight_le_of_density_piCharacter {X : Type u} [TopologicalSpace X]
    {κ : Cardinal.{u}} (hd : density X ≤ κ) (hp : piCharacter X ≤ κ) : piWeight X ≤ κ := by
  have hκ := (aleph0_le_density X).trans hd
  obtain ⟨D, hD, hcard⟩ := (density_le_iff hκ).mp hd
  choose B hB hBcard using (piCharacter_le_iff hκ).mp hp
  rw [piWeight_le_iff hκ]
  refine ⟨⋃ x : D, B x, ⟨?_, ?_⟩, ?_⟩
  · intro b hb
    obtain ⟨x, hx⟩ := mem_iUnion.mp hb
    exact (hB x).1 b hx
  · intro U hU hne
    obtain ⟨x, hxU, hxD⟩ := hD.inter_open_nonempty U hU hne
    obtain ⟨b, hb, hsub⟩ := (hB x).2 U hU hxU
    exact ⟨b, mem_iUnion.mpr ⟨⟨x, hxD⟩, hb⟩, hsub⟩
  · calc
      #(⋃ x : D, B x) ≤ #D * ⨆ x : D, #(B x) := mk_iUnion_le _
      _ ≤ κ * κ := mul_le_mul' hcard (ciSup_le' fun x ↦ hBcard x)
      _ = κ := Cardinal.mul_eq_self hκ

/-- π-weight is the maximum of density and π-character. -/
theorem piWeight_eq_max_density_piCharacter (X : Type u) [TopologicalSpace X] :
    piWeight X = max (density X) (piCharacter X) :=
  le_antisymm (piWeight_le_of_density_piCharacter (le_max_left _ _) (le_max_right _ _))
    (max_le (density_le_piWeight X) (piCharacter_le_piWeight X))

/-- Density and character together bound π-weight. -/
theorem piWeight_le_max_density_character (X : Type u) [TopologicalSpace X] :
    piWeight X ≤ max (density X) (character X) :=
  (piWeight_eq_max_density_piCharacter X).trans_le
    (max_le_max le_rfl (piCharacter_le_character X))

/-- If every principal upper set of a partial order is open, each point
requires a distinct network member for that set. -/
theorem card_le_networkWeight_of_isOpen_Ici {X : Type u} [TopologicalSpace X] [PartialOrder X]
    (ho : ∀ x : X, IsOpen (Ici x)) : card X ≤ networkWeight X := by
  refine max_le (aleph0_le_networkWeight X) ?_
  obtain ⟨N, hN, hcard⟩ := exists_network_mk_le_networkWeight X
  choose f hf hx hsub using fun x : X ↦ hN x (Ici x) (ho x) self_mem_Ici
  have hinj : Function.Injective f := by
    intro x y hxy
    exact le_antisymm (hsub x (hxy.symm ▸ hx y)) (hsub y (hxy ▸ hx x))
  exact (mk_le_of_injective (hinj.codRestrict hf)).trans hcard

/-! ## The Sorgenfrey line -/

open scoped SorgenfreyLine

/-- The initial points of the open upper rays require distinct network members. -/
theorem sorgenfrey_card_le_networkWeight : card ℝₗ ≤ networkWeight ℝₗ :=
  card_le_networkWeight_of_isOpen_Ici SorgenfreyLine.isOpen_Ici

/-- The network weight of the Sorgenfrey line is the continuum. -/
theorem sorgenfrey_networkWeight : networkWeight ℝₗ = 𝔠 := by
  rw [le_antisymm (networkWeight_le_card ℝₗ) sorgenfrey_card_le_networkWeight]
  change max ℵ₀ (#ℝ) = 𝔠
  rw [Cardinal.mk_real, max_eq_right Cardinal.aleph0_lt_continuum.le]

/-- Every subspace of the Sorgenfrey line is separable. Choose a point in
each nonempty trace of a rational interval, and add the greatest element of
each rational initial cut that has one. -/
theorem sorgenfrey_hereditarilySeparableSpace : HereditarilySeparableSpace ℝₗ := by
  refine ⟨fun Y ↦ ?_⟩
  let A (p : ℚ × ℚ) := {x : Y | (p.1 : ℝₗ) < x.val ∧ x.val < (p.2 : ℝₗ)}
  let I := {p : ℚ × ℚ // (A p).Nonempty}
  choose f hf using fun i : I ↦ i.property
  let C (q : ℚ) := {x : Y | x.val < (q : ℝₗ)}
  let E (q : ℚ) := {x : Y | IsGreatest (C q) x}
  have hE (q : ℚ) : (E q).Countable := by
    apply Set.Subsingleton.countable
    intro x hx y hy
    exact IsGreatest.unique hx hy
  refine ⟨⟨range f ∪ ⋃ q, E q, (countable_range f).union (countable_iUnion hE),
    dense_iff_inter_open.2 ?_⟩⟩
  intro U hU ⟨x, hx⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨y, hxy, hsub⟩ := SorgenfreyLine.isOpen_iff.mp hV x.val hx
  obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hxy
  by_cases h : ∃ z : Y, x.val < z.val ∧ z.val < (q : ℝₗ)
  · obtain ⟨z, hxz, hzq⟩ := h
    obtain ⟨p, hxp, hpz⟩ := exists_rat_btwn hxz
    let i : I := ⟨(p, q), z, hpz, hzq⟩
    exact ⟨f i, hsub ⟨(hxp.trans (hf i).1).le, (hf i).2.trans hqy⟩,
      Or.inl (mem_range_self i)⟩
  · refine ⟨x, hx, Or.inr (mem_iUnion.2 ⟨q, hxq, ?_⟩)⟩
    intro z hz
    exact le_of_not_gt fun hxz ↦ h ⟨z, hxz, hz⟩

/-- The hereditary density of the Sorgenfrey line is countable. -/
theorem sorgenfrey_hereditaryDensity : hereditaryDensity ℝₗ = ℵ₀ :=
  hereditaryDensity_countable_iff.mpr sorgenfrey_hereditarilySeparableSpace

end TopologyByExample.Cardinals
end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.StandardStoneCofinality
section _Consolidated_003

/-!
# `TopologyByExample.Cardinals.StandardStoneCofinality`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.StandardStoneMatrix
section _Consolidated_001

/-!
# An independent matrix of clopen sets in the natural number remainder

For each length use all maps from binary strings of that length to themselves.
A pair of infinite strings selects those maps taking the first prefix to the
second. In a fixed row distinct columns have only finitely many codes in
common. Finitely many choices in distinct rows admit a common code at every
sufficiently large length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace Matrix

open Filter StoneCechRemainder

private abbrev Bits := ℕ → Bool
private abbrev Block (n : ℕ) := Fin n → Bool
private abbrev Code := Σ n : ℕ, Block n → Block n

private def initialBits (n : ℕ) (x : Bits) : Block n := fun i ↦ x i.val

private def code : Code → ℕ := (Countable.exists_injective_nat Code).choose

private theorem code_inj : Function.Injective code :=
  (Countable.exists_injective_nat Code).choose_spec

private def entry (x y : Bits) : Set ℕ :=
  code '' {p | p.2 (initialBits p.1 x) = initialBits p.1 y}

private theorem disjoint {x y z : Bits} (h : y ≠ z) :
    Disjoint (basicSet (entry x y)) (basicSet (entry x z)) := by
  obtain ⟨k, hk⟩ := Function.ne_iff.mp h
  apply disjoint_basic_of_finite_inter
  have hf : (⋃ n ∈ Iic k, range (fun f ↦ code ⟨n, f⟩)).Finite :=
    (finite_Iic k).biUnion fun n _ ↦ finite_range _
  apply hf.subset
  rintro _ ⟨⟨⟨n, f⟩, hn, rfl⟩, p, hp, he⟩
  obtain rfl := code_inj he
  have heq : initialBits n y = initialBits n z := Eq.trans (Eq.symm hn) hp
  have hnk : n ≤ k := le_of_not_gt fun hkn ↦ hk (congrFun heq ⟨k, hkn⟩)
  exact mem_iUnion₂.mpr ⟨n, hnk, f, rfl⟩

private theorem intersect {I : Type} (x y : I → Bits) (hx : Function.Injective x)
    (F : Finset I) : (⋂ i ∈ F, basicSet (entry (x i) (y i))).Nonempty := by
  classical
  have he : ∀ᶠ n in atTop, ∀ i j : F, initialBits n (x i) = initialBits n (x j) → i = j := by
    refine eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦ ?_
    by_cases h : i = j
    · exact Eventually.of_forall fun _ _ ↦ h
    obtain ⟨k, hk⟩ := Function.ne_iff.mp (hx.ne (Subtype.val_injective.ne h))
    exact (eventually_gt_atTop k).mono fun n hn hpre ↦
      (hk (congrFun hpre ⟨k, hn⟩)).elim
  obtain ⟨N, hN⟩ := eventually_atTop.mp he
  let f (k : ℕ) : Block (N + k) → Block (N + k) :=
    Function.extend (fun i : F ↦ initialBits (N + k) (x i))
      (fun i ↦ initialBits (N + k) (y i)) id
  let g := fun k ↦ code ⟨N + k, f k⟩
  have hg : Function.Injective g := fun _ _ h ↦
    Nat.add_left_cancel (congrArg Sigma.fst (code_inj h))
  obtain ⟨u, hu⟩ := basic_nonempty_of_infinite (infinite_range_of_injective hg)
  refine ⟨u, mem_iInter₂.mpr fun i hi ↦ ?_⟩
  apply Filter.mem_of_superset hu
  rintro _ ⟨k, rfl⟩
  refine ⟨⟨N + k, f k⟩, ?_, rfl⟩
  have h : Function.Injective (fun j : F ↦ initialBits (N + k) (x j)) :=
    fun a b ↦ hN _ (Nat.le_add_right _ _) a b
  exact h.extend_apply (fun i ↦ initialBits (N + k) (y i)) id ⟨i, hi⟩

/-- Each row consists of continuum many disjoint clopens. Every transversal
has a common point by compactness. -/
theorem exists_matrix {I : Type} (hi : #I = 𝔠) :
    ∃ U : I → I → Set StoneCechRemainder, (∀ i j, IsOpen (U i j)) ∧
      (∀ i, Pairwise (fun j k ↦ Disjoint (U i j) (U i k))) ∧
      ∀ f : I → I, ∃ x, ∀ i, x ∈ U i (f i) := by
  obtain ⟨e⟩ : Nonempty (I ≃ Bits) := Cardinal.eq.mp (by
    rw [hi, show Bits = (ℕ → Bool) from rfl, mk_arrow, lift_id, lift_id, mk_bool, mk_nat,
      two_power_aleph0])
  refine ⟨fun i j ↦ basicSet (entry (e i) (e j)), fun _ _ ↦ (isClopen_basicSet _).isOpen,
    fun _ _ _ h ↦ disjoint (e.injective.ne h), fun f ↦ ?_⟩
  obtain ⟨x, hx⟩ := CompactSpace.iInter_nonempty (fun i ↦
    (isClopen_basicSet (entry (e i) (e (f i)))).isClosed)
    (intersect e (e ∘ f) e.injective)
  exact ⟨x, mem_iInter.mp hx⟩

assert_standard_axioms exists_matrix

end Matrix

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.StandardStoneCofinality
section _Consolidated_002

/-!
# A lower bound for the π-character of the natural number remainder

Bell and Kunen's lower bound uses a diagonal choice of a transversal of
an independent matrix. The initial segments of the chosen enumeration
of the base cannot supply a local π-base at the resulting point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- Each row contains a set avoiding all the earlier nonempty basic
sets as subsets. A point in the intersection of these choices therefore
requires cofinally many basic sets to witness its local π-character. -/
theorem cof_le_piCharacter_of_matrix {X I : Type u} [TopologicalSpace X]
    [LinearOrder I] [WellFoundedLT I] (hi : ord #I = Ordinal.type ((· < ·) : I → I → Prop))
    (B : I → Set X) (hb : ∀ V : Set X, IsOpen V → V.Nonempty →
      ∃ i, (B i).Nonempty ∧ B i ⊆ V)
    (U : I → I → Set X) (ho : ∀ i j, IsOpen (U i j))
    (hd : ∀ i, Pairwise (fun j k ↦ Disjoint (U i j) (U i k)))
    (ht : ∀ f : I → I, ∃ x, ∀ i, x ∈ U i (f i)) :
    Order.cof I ≤ piCharacter X := by
  classical
  have hr (i : I) : ∃ j, ∀ k, (B k).Nonempty → B k ⊆ U i j → i ≤ k := by
    have he (k : Iio i) : ∃ j, ∀ l, (B k).Nonempty → B k ⊆ U i l → l = j := by
      by_cases h : ∃ j, (B k).Nonempty ∧ B k ⊆ U i j
      · obtain ⟨j, ⟨x, hx⟩, hj⟩ := h
        exact ⟨j, fun l _ hl ↦ by_contra fun hne ↦
          disjoint_left.mp (hd i hne) (hl hx) (hj hx)⟩
      · exact ⟨i, fun l hn hs ↦ (h ⟨l, hn, hs⟩).elim⟩
    choose g hg using he
    obtain ⟨j, hj⟩ := not_forall.mp
      (fun h ↦ (mk_Iio_lt i hi).not_ge (mk_le_of_surjective h) : ¬ Function.Surjective g)
    refine ⟨j, fun k hn hs ↦ le_of_not_gt fun hk ↦ ?_⟩
    exact hj ⟨⟨k, hk⟩, (hg ⟨k, hk⟩ _ hn hs).symm⟩
  choose f hf using hr
  obtain ⟨x, hx⟩ := ht f
  obtain ⟨C, ⟨hC, hs⟩, hc⟩ := (piCharacter_le_iff
    (X := X) (aleph0_le_piCharacter _)).mp le_rfl x
  choose k hk hkC using fun c : C ↦ hb c.val (hC _ c.property).1 (hC _ c.property).2
  refine (Order.cof_le (s := range k) ?_).trans (mk_range_le.trans hc)
  intro i
  obtain ⟨c, hm, hsub⟩ := hs _ (ho _ _) (hx i)
  exact ⟨k ⟨c, hm⟩, mem_range_self _, hf i _ (hk _) ((hkC _).trans hsub)⟩

open StoneCechRemainder

/-- Bell and Kunen's lower bound for the π-character of ℕ*. -/
theorem remainder_piCharacter : (𝔠 : Cardinal.{0}).ord.cof ≤ piCharacter StoneCechRemainder := by
  let I := (𝔠 : Cardinal.{0}).ord.ToType
  obtain ⟨e⟩ : Nonempty (I ≃ Set ℕ) := Cardinal.eq.mp (by rw [mk_set_nat, mk_ord_toType])
  obtain ⟨U, ho, hd, ht⟩ := Matrix.exists_matrix (I := I) (mk_ord_toType _)
  rw [← Ordinal.cof_toType]
  refine cof_le_piCharacter_of_matrix (by simp) (basicSet ∘ e) ?_ U ho hd ht
  rintro V hV ⟨x, hx⟩
  obtain ⟨_, ⟨A, rfl⟩, hm, hs⟩ := isTopologicalBasis_basic.exists_subset_of_mem_open hx hV
  exact ⟨e.symm A, by simpa using (show (basicSet A).Nonempty from ⟨x, hm⟩),
    by simpa using hs⟩

/-- For regular continuum the lower bound is attained. -/
theorem remainder_piCharacter_of_regular (h : (𝔠 : Cardinal.{0}).IsRegular) :
    piCharacter StoneCechRemainder = 𝔠 := by
  refine le_antisymm ?_ (h.cof_ord ▸ remainder_piCharacter)
  refine (piCharacter_le_piWeight _).trans ((piWeight_le_weight _).trans ?_)
  rw [weight_le_iff aleph0_le_continuum]
  exact ⟨_, isTopologicalBasis_basic, mk_range_le.trans_eq mk_set_nat⟩

/-- The cofinality of the continuum is uncountable. -/
theorem aleph_one_le_cofContinuum : ℵ₁ ≤ (𝔠 : Cardinal.{0}).ord.cof :=
  aleph_one_le_iff.mpr (lt_cof_ord_power le_rfl (by norm_num : (1 : Cardinal.{0}) < 2))

assert_standard_axioms remainder_piCharacter
assert_standard_axioms remainder_piCharacter_of_regular
assert_standard_axioms aleph_one_le_cofContinuum

end TopologyByExample.Cardinals.Standard

end
end _Consolidated_002

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.StandardStoneCompact
section _Consolidated_004

/-!
# Character of a compact Hausdorff space

Shrink each member of an isolating family at a point. Compactness ensures
that the finite intersections of the resulting neighbourhoods form a local base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- Character is bounded by pseudocharacter in a compact Hausdorff space. -/
theorem character_le_pseudocharacter_of_compact (X : Type u) [TopologicalSpace X]
    [CompactSpace X] [T2Space X] : character X ≤ pseudocharacter X := by
  have hk := aleph0_le_pseudocharacter X
  rw [character_le_iff hk]
  intro x
  obtain ⟨B, ho, he, hb⟩ := (pseudocharacter_le_iff (X := X) hk).mp le_rfl x
  have hx : x ∈ ⋂₀ B := he.symm ▸ mem_singleton x
  have hr (b : B) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ b.val := by
    obtain ⟨V, hV, hxV, hs⟩ :=
      isCompact_singleton.exists_isOpen_closure_subset
        (by simpa [nhdsSet_singleton] using
          (ho b.val b.property).mem_nhds (mem_sInter.mp hx _ b.property))
    exact ⟨V, hV, hxV rfl, hs⟩
  choose V hv hxv hs using hr
  let W := fun F : Finset B ↦ ⋂ b ∈ F, V b
  refine ⟨range W, ?_, ?_, mk_range_le.trans
    ((mk_finset_le_max_aleph0 B).trans (max_le hk hb))⟩
  · rintro _ ⟨F, rfl⟩
    exact ⟨isOpen_biInter_finset fun b _ ↦ hv b, mem_iInter₂.mpr fun b _ ↦ hxv b⟩
  intro U hU hxU
  have hcov : Uᶜ ⊆ ⋃ b, (closure (V b))ᶜ := by
    intro y hy
    by_contra h
    have hm : y ∈ ⋂₀ B := mem_sInter.mpr fun b hB ↦ hs ⟨b, hB⟩ (by
      by_contra hn
      exact h (mem_iUnion.mpr ⟨⟨b, hB⟩, hn⟩))
    rw [he, mem_singleton_iff] at hm
    exact hy (hm.symm ▸ hxU)
  obtain ⟨F, hF⟩ := hU.isClosed_compl.isCompact.elim_finite_subcover
    (fun b ↦ (closure (V b))ᶜ) (fun _ ↦ isClosed_closure.isOpen_compl) hcov
  refine ⟨W F, mem_range_self F, fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨b, hB, hY⟩ := mem_iUnion₂.mp (hF hn)
  exact hY (subset_closure (mem_iInter₂.mp hy b hB))

assert_standard_axioms character_le_pseudocharacter_of_compact

end TopologyByExample.Cardinals.Standard
end

end _Consolidated_004
