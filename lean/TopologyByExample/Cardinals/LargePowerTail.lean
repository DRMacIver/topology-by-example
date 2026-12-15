/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchFrontier

/-!
# Final segments in a cube of smaller weight

For every successor cardinal λ between the continuum and its power set,
choose λ distinct points in the Cantor cube of weight continuum, with λ
points in each basic open set. Refinement by final segments of the chosen
enumeration preserves the countable chain condition and raises the density
to λ while keeping character and Lindelöf degree at most the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set Function

namespace TopologyByExample.Cardinals

/-- Enumerate every finite prescription cofinally often. Encode the index
on infinitely many copies of each coordinate, so that the prescribed finite
changes still leave an injective map. -/
theorem exists_cofinal_cube_embedding {κ μ : Cardinal.{0}} (hm : ℵ₀ ≤ μ) (hk : μ ≤ κ)
    (hs : Order.succ κ ≤ 2 ^ μ) :
    ∃ φ : SuccOrdIdx κ ↪ CantorCube μ, ∀ V : Set (CantorCube μ), IsOpen V → V.Nonempty →
      ∀ α : SuccOrdIdx κ, ∃ β ≥ α, φ β ∈ V := by
  classical
  have hmk : #(SuccOrdIdx κ) ≤ #(CantorCube μ) := by
    rw [mk_succOrdIdx]
    simpa [CantorCube] using hs
  obtain ⟨code⟩ := (Cardinal.le_def _ _).mp hmk
  have hsk := hk.trans (Order.le_succ κ)
  have he : #(SuccOrdIdx κ) = #(SuccOrdIdx κ × CantorCylIdx μ) := by
    rw [mk_prod, lift_id, lift_id, mk_succOrdIdx, mk_cantorCylIdx hm,
      mul_eq_max (hm.trans hsk) hm, max_eq_left hsk]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let cyl := fun α ↦ (e α).2
  have hr : #(μ.out × ℕ) = #μ.out := by
    rw [mk_prod, lift_id, lift_id, mk_out, mk_nat, mul_eq_max hm le_rfl, max_eq_left hm]
  obtain ⟨r⟩ := Cardinal.eq.mp hr
  let φ : SuccOrdIdx κ → CantorCube μ := fun α i ↦
    if hi : i ∈ (cyl α).1 then (cyl α).2 ⟨i, hi⟩ else code α (r.symm i).1
  have hinj : Injective φ := by
    intro α β h
    apply code.injective
    funext i
    have hfin := ((cyl α).1 ∪ (cyl β).1).finite_toSet
    have hj : Injective (fun n : ℕ ↦ r (i, n)) := fun _ _ heq ↦
      congrArg Prod.snd (r.injective heq)
    obtain ⟨n, hn⟩ := (hfin.preimage hj.injOn).exists_notMem
    have hn' : r (i, n) ∉ (cyl α).1 ∧ r (i, n) ∉ (cyl β).1 := by simpa using hn
    simpa [φ, hn'.1, hn'.2] using congrFun h (r (i, n))
  refine ⟨⟨φ, hinj⟩, ?_⟩
  intro V hV ⟨x, hx⟩ α
  obtain ⟨F, t, ht, hsub⟩ := isOpen_pi_iff.mp hV x hx
  let c : CantorCylIdx μ := ⟨F, fun i ↦ x i.val⟩
  let g : SuccOrdIdx κ → SuccOrdIdx κ := fun a ↦ e.symm (a, c)
  have hg : ∃ a, α ≤ g a := by
    by_contra! h
    let f : SuccOrdIdx κ → Iio α := fun a ↦ ⟨g a, h a⟩
    have hf : Injective f := fun _ _ hxy ↦
      congrArg Prod.fst (e.symm.injective (congrArg Subtype.val hxy))
    have hle := (mk_le_of_injective hf).trans (mk_Iio_succOrdIdx_le α)
    rw [mk_succOrdIdx] at hle
    exact (Order.lt_succ κ).not_ge hle
  obtain ⟨a, ha⟩ := hg
  refine ⟨g a, ha, hsub fun i hi ↦ ?_⟩
  change i ∈ F at hi
  change φ (g a) i ∈ t i
  have hv : φ (g a) i = x i := by
    dsimp only [φ]
    rw [show cyl (g a) = c by simp [cyl, g], dite_eq_left (show i ∈ c.1 from hi)]
  exact hv.symm ▸ (ht i hi).2

/-- Any two disjoint nonempty opens in a cofinal final-segment refinement
have disjoint nonempty open witnesses in the ambient space. -/
theorem FinalSegTop.cellularity_le_density_of_cofinal {κ : Cardinal.{0}} {Y : Type}
    [TopologicalSpace Y] {φ : SuccOrdIdx κ → Y}
    (hcof : ∀ V : Set Y, IsOpen V → V.Nonempty → ∀ α : SuccOrdIdx κ, ∃ β ≥ α, φ β ∈ V) :
    cellularity (FinalSegTop κ φ) ≤ density Y := by
  rw [cellularity_le_iff (aleph0_le_density Y)]
  intro S ho hd
  obtain ⟨D, hD, hcard⟩ := (density_le_iff (aleph0_le_density Y)).mp le_rfl
  have h (U : S) : ∃ (x : FinalSegTop κ φ) (V : Set Y) (d : D), IsOpen V ∧ d.val ∈ V ∧
      ∀ y : FinalSegTop κ φ, x.idx ≤ y.idx → φ y.idx ∈ V → y ∈ U.val := by
    obtain ⟨x, hx⟩ := (ho _ U.property).2
    obtain ⟨V, hv, hxv, hsub⟩ := FinalSegTop.isOpen_iff.mp (ho _ U.property).1 x hx
    obtain ⟨d, hdv, hdd⟩ := dense_iff_inter_open.mp hD V hv ⟨_, hxv⟩
    exact ⟨x, V, ⟨d, hdd⟩, hv, hdv, hsub⟩
  choose x V d hv hmem hsub using h
  refine le_trans (mk_le_of_injective (f := d) ?_) hcard
  intro U W he
  by_contra hne
  have hdisj := Set.disjoint_left.mp (hd U.property W.property (fun h ↦ hne (Subtype.ext h)))
  obtain ⟨β, hb, hu, hw⟩ := hcof (V U ∩ V W) ((hv U).inter (hv W))
    ⟨(d U).val, hmem U, he.symm ▸ hmem W⟩ (max (x U).idx (x W).idx)
  exact hdisj (hsub U ⟨β⟩ ((le_max_left _ _).trans hb) hu)
    (hsub W ⟨β⟩ ((le_max_right _ _).trans hb) hw)

/-- Raise density to any successor in the indicated range. A Katětov
summand pins character and Lindelöf degree at the continuum. -/
theorem exists_wideTail {κ : Cardinal.{0}} (hk : 𝔠 ≤ κ)
    (hs : Order.succ κ ≤ 2 ^ (𝔠 : Cardinal.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![ℵ₀, Order.succ κ, Order.succ κ, 𝔠, 𝔠, Order.succ κ] := by
  have hc : (ℵ₀ : Cardinal.{0}) ≤ 𝔠 := aleph0_le_continuum
  obtain ⟨φ, hφ⟩ := exists_cofinal_cube_embedding hc hk hs
  have : Infinite (FinalSegTop κ φ) := FinalSegTop.infinite (hc.trans hk)
  have : T2Space (FinalSegTop κ φ) := FinalSegTop.t2Space_of_injective φ.injective
  have hpow := (Cardinal.cantor (𝔠 : Cardinal.{0})).le
  have : Infinite (KatetovDenseSub 𝔠 𝔠) := KatetovDenseSub.infinite hc le_rfl hpow
  have hsk := hk.trans (Order.le_succ κ)
  have hχ : character (FinalSegTop κ φ) ≤ 𝔠 :=
    FinalSegTop.character_le.trans (CantorCube.character_eq hc).le
  have hL : lindelofDegree (FinalSegTop κ φ) ≤ 𝔠 :=
    FinalSegTop.lindelofDegree_le_weight.trans (CantorCube.weight_eq hc).le
  have hcc : cellularity (FinalSegTop κ φ) ≤ ℵ₀ :=
    (FinalSegTop.cellularity_le_density_of_cofinal hφ).trans
      (CantorCube.density_le_of_le_two_pow le_rfl Cardinal.two_power_aleph0.ge)
  refine ⟨FinalSegTop κ φ ⊕ KatetovDenseSub 𝔠 𝔠, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_katetovDenseSub hc le_rfl hpow]
  fin_cases i <;> simp [classicSixVec, hcc, FinalSegTop.density_eq (hc.trans hk),
    FinalSegTop.weight_eq (hc.trans hk) ((CantorCube.character_eq hc).le.trans hsk), hL, hχ,
    FinalSegTop.card_eq (hc.trans hk), hsk]

end TopologyByExample.Cardinals
