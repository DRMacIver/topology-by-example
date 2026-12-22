/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesGchFrontier
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PiBases

/-!
# `TopologyByExample.Cardinals.TinyBundle004`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerTail
section _Consolidated_001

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
end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.Bases
section _Consolidated_002

/-!
# Networks, π-bases and pseudocharacter

Networks pass to continuous images. For π-bases and local π-bases we also
require the map to be open. The resulting inequalities give invariance
under homeomorphisms.

Every point admits an isolating family of open sets exactly when the space
is T₁. We use that hypothesis for the characterization of pseudocharacter by
bounds on the size of such families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Networks -/

/-- A continuous surjection cannot increase network weight. -/
theorem networkWeight_le_of_surjective {f : X → Y} (hc : Continuous f)
    (hs : Function.Surjective f) : networkWeight Y ≤ networkWeight X := by
  rw [networkWeight_le_iff (aleph0_le_networkWeight X)]
  obtain ⟨N, hN, hcard⟩ := exists_network_mk_le_networkWeight X
  refine ⟨Set.image f '' N, ?_, mk_image_le.trans hcard⟩
  intro y V hV hy
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨U, hU, hx, hsub⟩ := hN x _ (hV.preimage hc) hy
  exact ⟨_, mem_image_of_mem _ hU, mem_image_of_mem _ hx, image_subset_iff.mpr hsub⟩

/-- Network weight is invariant under homeomorphisms. -/
theorem networkWeight_homeomorph (e : X ≃ₜ Y) : networkWeight X = networkWeight Y :=
  le_antisymm (networkWeight_le_of_surjective e.symm.continuous e.symm.surjective)
    (networkWeight_le_of_surjective e.continuous e.surjective)

/-- The floored network weight is ℵ₀ exactly when there is a countable network. -/
theorem networkWeight_eq_aleph0_iff : networkWeight X = ℵ₀ ↔ CountableNetwork X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_networkWeight X)]
  refine ⟨fun h ↦ ?_, fun _ ↦ CountableNetwork.weight⟩
  obtain ⟨N, hN, hc⟩ := (networkWeight_le_iff le_rfl).mp h
  exact ⟨N, le_aleph0_iff_set_countable.mp hc, hN⟩

/-! ### π-bases -/

/-- An open continuous surjection cannot increase π-weight. -/
theorem piWeight_le_of_isOpenMap {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (hs : Function.Surjective f) : piWeight Y ≤ piWeight X := by
  rw [piWeight_le_iff (aleph0_le_piWeight X)]
  obtain ⟨B, ⟨hb, hr⟩, hcard⟩ := exists_piBase_mk_le_piWeight X
  refine ⟨Set.image f '' B, ⟨?_, ?_⟩, mk_image_le.trans hcard⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨ho _ (hb U hU).1, (hb U hU).2.image f⟩
  · rintro V hV ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨U, hU, hsub⟩ := hr _ (hV.preimage hc) ⟨x, hy⟩
    exact ⟨_, mem_image_of_mem _ hU, image_subset_iff.mpr hsub⟩

/-- π-weight is invariant under homeomorphisms. -/
theorem piWeight_homeomorph (e : X ≃ₜ Y) : piWeight X = piWeight Y :=
  le_antisymm (piWeight_le_of_isOpenMap e.symm.isOpenMap e.symm.continuous e.symm.surjective)
    (piWeight_le_of_isOpenMap e.isOpenMap e.continuous e.surjective)

/-- The floored π-weight is ℵ₀ exactly when there is a countable π-base. -/
theorem piWeight_eq_aleph0_iff : piWeight X = ℵ₀ ↔ CountablePiWeight X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_piWeight X), CountablePiWeight.iff]

/-! ### Local π-bases -/

open Sapirovskii

/-- An open continuous map cannot increase the π-character at a point. -/
theorem localPiCharacter_le_of_isOpenMap {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (x : X) : localPiCharacter Y (f x) ≤ localPiCharacter X x := by
  rw [localPiCharacter_eq_topPiCharacterAt, topPiCharacterAt_le_iff]
  obtain ⟨B, ⟨hb, hr⟩, hcard⟩ := exists_isLocalPiBase_mk_eq x
  refine ⟨Set.image f '' B, ⟨?_, ?_⟩, mk_image_le.trans_eq hcard⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨ho _ (hb U hU).1, (hb U hU).2.image f⟩
  · intro V hV hx
    obtain ⟨U, hU, hsub⟩ := hr _ (hV.preimage hc) hx
    exact ⟨_, mem_image_of_mem _ hU, image_subset_iff.mpr hsub⟩

/-- Local π-character is invariant under homeomorphisms. -/
theorem localPiCharacter_homeomorph (e : X ≃ₜ Y) (x : X) :
    localPiCharacter X x = localPiCharacter Y (e x) := by
  refine le_antisymm ?_ (localPiCharacter_le_of_isOpenMap e.isOpenMap e.continuous x)
  simpa using localPiCharacter_le_of_isOpenMap e.symm.isOpenMap e.symm.continuous (e x)

/-- An open continuous surjection cannot increase π-character. -/
theorem piCharacter_le_of_isOpenMap {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (hs : Function.Surjective f) : piCharacter Y ≤ piCharacter X := by
  unfold piCharacter
  rw [← hs.iSup_comp (localPiCharacter Y)]
  exact max_le_max_left _ (ciSup_mono bddAbove_of_small
    (localPiCharacter_le_of_isOpenMap ho hc))

/-- π-character is invariant under homeomorphisms. -/
theorem piCharacter_homeomorph (e : X ≃ₜ Y) : piCharacter X = piCharacter Y :=
  congrArg (max ℵ₀) ((iSup_congr (localPiCharacter_homeomorph e)).trans
    (e.surjective.iSup_comp (localPiCharacter Y)))

/-- Bounding π-character by an infinite cardinal amounts to bounding the size
of a local π-base at every point. -/
theorem piCharacter_le_iff {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    piCharacter X ≤ κ ↔ ∀ x : X, ∃ B : Set (Set X), IsLocalPiBase x B ∧ #B ≤ κ := by
  simp only [piCharacter, max_le_iff, and_iff_right hκ, ciSup_le_iff' bddAbove_of_small,
    localPiCharacter_eq_topPiCharacterAt, topPiCharacterAt_le_iff]

/-- The floored π-character is ℵ₀ exactly when every point has a countable local π-base. -/
theorem piCharacter_eq_aleph0_iff : piCharacter X = ℵ₀ ↔ CountablePiCharacter X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_piCharacter X), piCharacter_le_iff le_rfl]
  simp only [le_aleph0_iff_set_countable]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

/-! ### Pseudocharacter -/

/-- Every singleton is an intersection of open sets exactly in T₁ spaces. -/
theorem t1Space_iff_exists_sInter_eq_singleton :
    T1Space X ↔ ∀ x : X, ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} := by
  constructor
  · intro h x
    refine ⟨{u | IsOpen u ∧ x ∈ u}, fun _ hu ↦ hu.1, ?_⟩
    ext y
    rw [mem_sInter, mem_singleton_iff]
    constructor
    · intro hy
      by_contra hne
      exact hy {y}ᶜ ⟨isClosed_singleton.isOpen_compl, Ne.symm hne⟩ rfl
    · rintro rfl _ hu
      exact hu.2
  · intro h
    refine t1Space_iff_exists_open.mpr fun x y hxy ↦ ?_
    obtain ⟨U, ho, hi⟩ := h x
    have hx : x ∈ ⋂₀ U := hi.symm ▸ mem_singleton x
    have hy : y ∉ ⋂₀ U := by rw [hi]; exact Ne.symm hxy
    simp only [mem_sInter, not_forall] at hy
    obtain ⟨u, hu, hu'⟩ := hy
    exact ⟨u, ho u hu, mem_sInter.mp hx u hu, hu'⟩

private theorem pullback_isolating_family (e : X ≃ₜ Y) (x : X) (κ : Cardinal.{u})
    (h : ∃ U : Set (Set Y), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {e x} ∧ #U = κ) :
    ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} ∧ #U = κ := by
  obtain ⟨U, ho, hi, rfl⟩ := h
  refine ⟨Set.preimage e '' U, ?_, ?_, mk_image_eq (preimage_injective.mpr e.surjective)⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (ho u hu).preimage e.continuous
  · rw [sInter_image, ← preimage_sInter, hi]
    ext y
    exact e.injective.eq_iff

/-- Local pseudocharacter is invariant under homeomorphisms. Transporting
the full set of possible sizes also covers the case of no isolating family. -/
theorem localPseudocharacter_homeomorph (e : X ≃ₜ Y) (x : X) :
    localPseudocharacter X x = localPseudocharacter Y (e x) := by
  apply congrArg sInf
  ext κ
  refine ⟨fun h ↦ pullback_isolating_family e.symm (e x) κ ?_,
    pullback_isolating_family e x κ⟩
  simpa only [mem_ofPred_eq, e.symm_apply_apply] using h

/-- Pseudocharacter is invariant under homeomorphisms. -/
theorem pseudocharacter_homeomorph (e : X ≃ₜ Y) :
    pseudocharacter X = pseudocharacter Y :=
  congrArg (max ℵ₀) ((iSup_congr (localPseudocharacter_homeomorph e)).trans
    (e.surjective.iSup_comp (localPseudocharacter Y)))

/-- A least-size family of open sets isolating a given point in a T₁ space. -/
theorem exists_sInter_eq_singleton_mk_eq_localPseudocharacter [T1Space X] (x : X) :
    ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} ∧ #U = localPseudocharacter X x := by
  obtain ⟨U, ho, hi⟩ := t1Space_iff_exists_sInter_eq_singleton.mp (inferInstanceAs (T1Space X)) x
  exact csInf_mem (s := {κ : Cardinal.{u} | ∃ V : Set (Set X),
    (∀ v ∈ V, IsOpen v) ∧ ⋂₀ V = {x} ∧ #V = κ}) ⟨#U, U, ho, hi, rfl⟩

/-- Bounding pseudocharacter by an infinite cardinal amounts to isolating
each point by an intersection of at most that many opens. -/
theorem pseudocharacter_le_iff [T1Space X] {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    pseudocharacter X ≤ κ ↔
      ∀ x : X, ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} ∧ #U ≤ κ := by
  rw [pseudocharacter, max_le_iff, and_iff_right hκ, ciSup_le_iff' bddAbove_of_small]
  refine forall_congr' fun x ↦ ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨U, ho, hi, hcard⟩ := exists_sInter_eq_singleton_mk_eq_localPseudocharacter x
    exact ⟨U, ho, hi, hcard.trans_le h⟩
  · rintro ⟨U, ho, hi, hcard⟩
    exact le_trans (b := #U) (csInf_le (OrderBot.bddBelow _) ⟨U, ho, hi, rfl⟩) hcard

/-- A T₁ space has countable pseudocharacter exactly when its points are Gδ sets. -/
theorem pseudocharacter_eq_aleph0_iff [T1Space X] :
    pseudocharacter X = ℵ₀ ↔ ∀ x : X, IsGδ ({x} : Set X) := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_pseudocharacter X), pseudocharacter_le_iff le_rfl]
  refine forall_congr' fun x ↦ ?_
  simp only [le_aleph0_iff_set_countable]
  exact ⟨fun ⟨U, ho, hi, hc⟩ ↦ ⟨U, ho, hc, hi.symm⟩,
    fun ⟨U, ho, hc, hi⟩ ↦ ⟨U, ho, hi.symm, hc⟩⟩

end TopologyByExample.Cardinals
end

end _Consolidated_002
