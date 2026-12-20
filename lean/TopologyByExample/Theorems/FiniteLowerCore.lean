/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.FiniteLower
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# Core compactness and separation of finite lower hyperspaces

Finite nonempty subsets with the lower Vietoris topology preserve and reflect
core compactness. They preserve second countability, and over a T₁ space
they are Tᴅ with specialization given by inclusion.

The Tᴅ and core compactness proofs adapt the Adaptive section of
`OpenProblems.Resolved.MultiCatLayer049`, written by Codex (OpenAI GPT-6) under
the direction of Evgenii Pavlov and consolidated by Antigravity (Google's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FiniteLower

variable {E : Type*} [TopologicalSpace E]

local notation "X" => FiniteLower E

/-- Over a T₁ space, specialization is inclusion of finite sets. -/
theorem specLE_iff [T1Space E] {A B : X} : SpecLE A B ↔ A.val ⊆ B.val := by
  refine ⟨fun h x hx ↦ ?_, upward⟩
  by_contra hn
  obtain ⟨_, hy, he⟩ := specLE_iff_forall_isOpen.mp h _
    (open_hit B.val.finite_toSet.isClosed.isOpen_compl) ⟨x, hx, hn⟩
  exact he hy

/-- Hits of the elements of any basis generate the lower Vietoris topology. -/
theorem generateFrom_hits {B : Set (Set E)} (hB : IsTopologicalBasis B) :
    (inferInstance : TopologicalSpace X) = generateFrom (hit '' B) := by
  change generateFrom (generators E) = _
  refine le_antisymm (generateFrom_anti ?_) (le_generateFrom ?_)
  · rintro _ ⟨V, hv, rfl⟩
    exact ⟨V, hB.isOpen hv, rfl⟩
  rintro _ ⟨U, hu, rfl⟩
  let _ : TopologicalSpace X := generateFrom (hit '' B)
  apply isOpen_iff_forall_mem_open.mpr
  rintro A ⟨x, hx, hxU⟩
  obtain ⟨V, hv, hxV, hVU⟩ := hB.exists_subset_of_mem_open hxU hu
  refine ⟨_, ?_, isOpen_generateFrom_of_mem (mem_image_of_mem hit hv), x, hx, hxV⟩
  rintro _ ⟨y, hy, hyV⟩
  exact ⟨y, hy, hVU hyV⟩

instance [SecondCountableTopology E] : SecondCountableTopology X :=
  ⟨_, (countable_countableBasis E).image hit,
    generateFrom_hits (isBasis_countableBasis E)⟩

instance [T1Space E] : TDSpace X where
  isLocallyClosed_singleton A := by
    classical
    let test := fun x ↦ hit ((A.val.erase x : Finset E) : Set E)ᶜ
    refine ⟨⋂ x ∈ A.val, test x, (hit (A.val : Set E)ᶜ)ᶜ,
      isOpen_biInter_finset (fun x _ ↦ open_hit (A.val.erase x).finite_toSet.isClosed.isOpen_compl),
      (open_hit A.val.finite_toSet.isClosed.isOpen_compl).isClosed_compl, ?_⟩
    ext B
    constructor
    · rintro rfl
      exact ⟨mem_iInter₂.mpr fun x hx ↦ ⟨x, hx, Finset.notMem_erase _ _⟩,
        fun ⟨_, hx, h⟩ ↦ h hx⟩
    rintro ⟨h, h'⟩
    have hba : B.val ⊆ A.val := fun x hx ↦ by_contra fun he ↦ h' ⟨x, hx, he⟩
    refine mem_singleton_iff.mpr (FiniteLower.ext (Finset.Subset.antisymm hba ?_))
    intro x hx
    obtain ⟨y, hy, he⟩ := mem_iInter₂.mp h x hx
    have hxy : y = x := by_contra fun hn ↦ he (Finset.mem_erase.mpr ⟨hn, hba hy⟩)
    exact hxy ▸ hy

/-- Pull covers back along a continuous map and then enlarge the covered set
upwards. This handles both the singleton and the binary union maps. -/
private theorem lift_way {Y : Type*} [TopologicalSpace Y] {f : Y → X}
    (hf : Continuous f) {V U : Set Y} (h : WayBelowOpen V U) {V' U' : Set X}
    (ho' : IsOpen U') (hU : MapsTo f U U')
    (hV : ∀ A ∈ V', ∃ y ∈ V, (f y).val ⊆ A.val) : WayBelowOpen V' U' := by
  have extend : ∀ W, IsOpen W → MapsTo f V W → V' ⊆ W := by
    intro W ho hm A ha
    obtain ⟨y, hy, he⟩ := hV A ha
    exact specLE_iff_forall_isOpen.mp (upward he) W ho (hm hy)
  refine ⟨extend _ ho' fun y hy ↦ hU (h.1 hy), fun 𝒰 ho hc ↦ ?_⟩
  have hc' : U ⊆ ⋃₀ (preimage f '' 𝒰) := by
    intro y hy
    obtain ⟨W, hw, hyw⟩ := hc (hU hy)
    exact ⟨_, ⟨W, hw, rfl⟩, hyw⟩
  have hs := h.2 _ (by rintro _ ⟨W, hw, rfl⟩; exact (ho W hw).preimage hf) hc'
  obtain ⟨ℱ, hsub, hfin, hcov⟩ :=
    (exists_subset_image_finite_and (p := fun t ↦ V ⊆ ⋃₀ t)).mp hs
  refine ⟨ℱ, hsub, hfin, extend _ (isOpen_sUnion fun W hw ↦ ho W (hsub hw)) ?_⟩
  intro y hy
  obtain ⟨_, ⟨W, hw, rfl⟩, hyw⟩ := hcov hy
  exact ⟨W, hw, hyw⟩

private theorem shrink_wayBelow_hit [CoreCompactSpace E] {U : Set E} (ho : IsOpen U)
    (A : X) (ha : A ∈ hit U) :
    ∃ W, IsOpen W ∧ A ∈ W ∧ WayBelowOpen W (hit U) := by
  obtain ⟨x, hx, hu⟩ := ha
  obtain ⟨V, hv, hxv, h⟩ := CoreCompactSpace.exists_wayBelowOpen U ho x hu
  refine ⟨hit V, open_hit hv, ⟨x, hx, hxv⟩, lift_way cont_one h (open_hit ho) ?_ ?_⟩
  · exact fun y hy ↦ ⟨y, Finset.mem_singleton_self _, hy⟩
  · rintro B ⟨y, hy, hyv⟩
    exact ⟨y, hyv, Finset.singleton_subset_iff.mpr hy⟩

instance [CoreCompactSpace E] : CoreCompactSpace X where
  exists_wayBelowOpen U h := by
    classical
    change GenerateOpen (generators E) U at h
    induction h with
    | basic W hW =>
      obtain ⟨V, ho, rfl⟩ := hW
      exact shrink_wayBelow_hit ho
    | univ =>
      have hu : (univ : Set X) = hit univ := by
        ext A
        simpa only [mem_univ, hit, and_true, mem_ofPred_eq, true_iff, Finset.Nonempty] using A.ne
      rw [hu]
      exact shrink_wayBelow_hit isOpen_univ
    | inter U V hU hV i j =>
      intro A ha
      obtain ⟨U', ho, hu, hi⟩ := i _ ha.1
      obtain ⟨V', ht, hv, hj⟩ := j _ ha.2
      have ou : IsOpen U := hU
      have ov : IsOpen V := hV
      refine ⟨_, ho.inter ht, ⟨hu, hv⟩, lift_way cont_join (hi.prod hj) (ou.inter ov) ?_ ?_⟩
      · intro p hp
        exact ⟨specLE_iff_forall_isOpen.mp
          (upward (A := p.1) (B := join p) Finset.subset_union_left) _ ou hp.1,
          specLE_iff_forall_isOpen.mp
          (upward (A := p.2) (B := join p) Finset.subset_union_right) _ ov hp.2⟩
      · exact fun B hb ↦ ⟨(B, B), hb, (Finset.union_self _).le⟩
    | sUnion S _ i =>
      intro A ha
      obtain ⟨V, hv, hV⟩ := mem_sUnion.mp ha
      obtain ⟨W, ho, hw, he⟩ := i V hv A hV
      exact ⟨W, ho, hw, WayBelowOpen.mono subset_rfl he (subset_sUnion_of_mem hv)⟩

/-- If a finite lower hyperspace is core compact then so is the ground space. -/
theorem coreCompact_of_finiteLower [CoreCompactSpace X] : CoreCompactSpace E where
  exists_wayBelowOpen U hU x hx := by
    obtain ⟨V, hv, hxV, h⟩ := CoreCompactSpace.exists_wayBelowOpen (hit U) (open_hit hU)
      (one x) ⟨x, Finset.mem_singleton_self _, hx⟩
    have pull {x : E} {W : Set E} (h : one x ∈ hit W) : x ∈ W := by
      obtain ⟨y, hy, hw⟩ := h
      exact Finset.mem_singleton.mp hy ▸ hw
    refine ⟨_, hv.preimage cont_one, hxV, fun _ hy ↦ pull (h.1 hy), fun 𝒰 ho hc ↦ ?_⟩
    have hc' : hit U ⊆ ⋃₀ (hit '' 𝒰) := by
      rintro A ⟨y, hy, hyU⟩
      obtain ⟨W, hw, hyw⟩ := hc hyU
      exact ⟨_, ⟨W, hw, rfl⟩, y, hy, hyw⟩
    have hs := h.2 _ (by rintro _ ⟨W, hw, rfl⟩; exact open_hit (ho W hw)) hc'
    obtain ⟨ℱ, hsub, hfin, hcov⟩ :=
      (exists_subset_image_finite_and (p := fun t ↦ V ⊆ ⋃₀ t)).mp hs
    refine ⟨ℱ, hsub, hfin, fun y hy ↦ ?_⟩
    obtain ⟨_, ⟨W, hw, rfl⟩, hyw⟩ := hcov hy
    exact ⟨W, hw, pull hyw⟩

/-- The finite lower hyperspace is core compact exactly when the ground space is. -/
theorem coreCompactSpace_iff : CoreCompactSpace X ↔ CoreCompactSpace E :=
  ⟨fun _ ↦ coreCompact_of_finiteLower, fun _ ↦ inferInstance⟩

/-- For a T₁ ground space even the hits of arbitrary subsets are Scott-open. -/
theorem isScottOpenSpec_hit [T1Space E] (S : Set E) : IsScottOpenSpec (hit S) := by
  classical
  refine ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩
  · rintro A ⟨x, hx, hS⟩ B h
    exact ⟨x, specLE_iff.mp h hx, hS⟩
  rintro D ⟨A, ha⟩ _ F hf ⟨x, hx, hs⟩
  by_contra hn
  have hb : ∀ B ∈ D, B.val ⊆ F.val.erase x := by
    intro B hB y hy
    refine Finset.mem_erase.mpr ⟨?_, specLE_iff.mp (hf.1 B hB) hy⟩
    exact fun he ↦ hn ⟨B, hB, y, hy, he.symm ▸ hs⟩
  let G : X := ⟨F.val.erase x, A.ne.mono (hb A ha)⟩
  exact Finset.notMem_erase x F.val
    (specLE_iff.mp (hf.2 G fun B hB ↦ upward (hb B hB)) hx)

/-- A finite lower hyperspace over a T₁ space can be Scott only over a discrete base. -/
theorem discrete_of_scott [T1Space E] [ScottTopologySpace X] : DiscreteTopology E := by
  apply discreteTopology_iff_forall_isOpen.mpr
  intro S
  have ho := (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr (isScottOpenSpec_hit S)
  simpa only [preimage, hit, one, mem_ofPred_eq, Finset.mem_singleton, exists_eq_left,
    ofPred_mem_eq] using ho.preimage cont_one

/-- The finite sets form an unbounded directed family when the ground space is infinite. -/
theorem not_dSpace [T1Space E] [Infinite E] : ¬ DSpace X := by
  classical
  intro h
  have hd : DirectedOn SpecLE (univ : Set X) := fun A _ B _ ↦
    ⟨join (A, B), trivial, upward Finset.subset_union_left, upward Finset.subset_union_right⟩
  obtain ⟨A, hA, _⟩ := DSpace.exists_lub_and_mem_closure _ univ_nonempty hd
  obtain ⟨x, hx⟩ := A.val.exists_notMem
  exact hx (specLE_iff.mp (hA.1 (one x) trivial) (Finset.mem_singleton_self x))

/-- For a countably infinite T₁ base, hitting the complement of each finite set
gives countably many dense opens with empty intersection. -/
theorem not_baireSpace [T1Space E] [Countable E] [Infinite E] : ¬ BaireSpace X := by
  intro h
  have ho (F : X) := open_hit F.val.finite_toSet.isClosed.isOpen_compl
  have hd (F : X) : Dense (hit (F.val : Set E)ᶜ) := by
    obtain ⟨x, hx⟩ := F.val.exists_notMem
    exact (ho F).dense ⟨one x, x, Finset.mem_singleton_self _, hx⟩
  obtain ⟨A, ha⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  obtain ⟨x, hx, he⟩ := mem_iInter.mp ha A
  exact he hx

end TopologyByExample.FiniteLower
