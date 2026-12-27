/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Selection
import all TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider

/-!
# Stationary selections from discrete expansions

We use the small open subspace case of Balogh's Σ and the collectionwise Hausdorff
principle LCN(ℵ₁) of Dow and Tall, *Normality versus paracompactness in locally compact
spaces*, Theorems 3.12 and 4.5. Normality shrinks a disjoint expansion to a discrete one.
The selection then meets each Lindelöf piece in countably many indices.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

variable {X Y I : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- An indexed family of points is discrete as a family of singletons.
The neighbourhood condition applies at every point of the ambient space. -/
def DiscretePoints {J : Type} (y : J → Y) : Prop :=
  ∀ x : Y, ∃ V : Set Y, IsOpen V ∧ x ∈ V ∧ {a | y a ∈ V}.Subsingleton

/-- The open subspace case of Σ. The open cover by Lindelöf sets permits a cover
by the same number of pairs of nested open sets, with the smaller closure inside
the larger open set. The latter may be taken inside the original cover member. -/
def Sigma : Prop :=
  ∀ (K : Type) [TopologicalSpace K] [CompactSpace K] [T2Space K] [CountablyTightSpace K]
    (W : Type) [TopologicalSpace W] (e : W → K), IsOpenEmbedding e →
    ∀ (J : Type), #J ≤ ℵ₁ → ∀ U : J → Set W,
    (∀ j, IsOpen (U j)) → (∀ j, IsLindelof (U j)) → ⋃ j, U j = Set.univ →
    ∀ S : Set Idx, ∀ y : S → W, Injective y → (∀ j, {a | y a ∈ U j}.Countable) →
    ∃ E : ℕ → Set Idx, (∀ n, E n ⊆ S) ∧ S ⊆ ⋃ n, E n ∧
      ∀ n (h : E n ⊆ S), DiscretePoints (fun a : E n ↦ y ⟨a.val, h a.property⟩)

/-- The ℵ₁-collectionwise Hausdorff property for locally compact normal Hausdorff
spaces, expressed for faithfully indexed discrete families of singletons. -/
def LCN : Prop :=
  ∀ (W : Type) [TopologicalSpace W] [T2Space W] [LocallyCompactSpace W] [NormalSpace W]
    (J : Type), #J ≤ ℵ₁ → ∀ y : J → W, DiscretePoints y →
    ∃ V : J → Set W, (∀ j, IsOpen (V j)) ∧ (∀ j, y j ∈ V j) ∧
      Pairwise fun a b ↦ Disjoint (V a) (V b)

/-- A stationary set cannot be covered by countably many nonstationary sets. -/
theorem stationary_piece {S : Set Idx} (hs : IsStationary S)
    {E : ℕ → Set Idx} (he : S ⊆ ⋃ n, E n) : ∃ n, IsStationary (E n) := by
  by_contra! hn
  choose C hc hd using fun n ↦ not_isStationary_iff.mp (hn n)
  have hlt : Cardinal.lift.{0} #ℕ < Cardinal.lift.{0} (Order.cof Idx) := by
    simpa only [lift_id, mk_nat, Idx, OrdinalCombinatorics.OmegaOne, RudinDowker.cof_index,
      Nat.cast_zero, zero_add] using aleph0_lt_aleph_one
  obtain ⟨a, ha, hac⟩ := hs (IsClub.iInter omegaOne_cof_ne_aleph0 hlt hc)
  obtain ⟨n, han⟩ := mem_iUnion.mp (he ha)
  exact disjoint_left.mp (hd n) han (mem_iInter.mp hac n)

/-- Local countability of indexed points implies countable incidence on
every Lindelöf subset. -/
theorem count_lindelof {J : Type} {p : J → Y}
    (hp : ∀ x : Y, ∃ V : Set Y, IsOpen V ∧ x ∈ V ∧ {a | p a ∈ V}.Countable)
    {L : Set Y} (hl : IsLindelof L) : {a | p a ∈ L}.Countable := by
  choose V ho hv hc using hp
  obtain ⟨T, ht, hsub⟩ := hl.elim_countable_subcover V ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hv x⟩)
  refine (ht.biUnion (t := fun x _ ↦ {a | p a ∈ V x}) fun x _ ↦ hc x).mono ?_
  intro a ha
  obtain ⟨x, hx, hax⟩ := mem_iUnion₂.mp (hsub ha)
  exact mem_iUnion₂.mpr ⟨x, hx, hax⟩

/-- Shrink a disjoint expansion and select inside prescribed adhering sets. -/
theorem LCN.select (h : LCN) [T2Space Y] [LocallyCompactSpace Y] [NormalSpace Y]
    {J : Type} (hj : #J ≤ ℵ₁) {y : J → Y} (hd : DiscretePoints y)
    {Z : J → Set Y} (hz : ∀ j, y j ∈ closure (Z j)) :
    ∃ p : J → Y, (∀ j, p j ∈ Z j) ∧ ∀ L : Set Y, IsLindelof L → {j | p j ∈ L}.Countable := by
  obtain ⟨V, ho, hv, hdis⟩ := h Y J hj y hd
  have hsing : ∀ x : Y, ∃ W : Set Y, IsOpen W ∧ x ∈ W ∧
      {j | (({y j} : Set Y) ∩ W).Nonempty}.Subsingleton := by
    simpa only [singleton_inter_nonempty, DiscretePoints] using hd
  obtain ⟨O, hop, hmem, -, hlocal⟩ := normal_discrete_expansion_of_pairwiseDisjoint
    (K := fun j ↦ {y j}) (fun _ ↦ isClosed_singleton) hsing ho
    (fun j ↦ singleton_subset_iff.mpr (hv j)) hdis
  choose p hp hpz using fun j ↦ mem_closure_iff.mp (hz j) (O j) (hop j) (hmem j rfl)
  refine ⟨p, hpz, fun _ hl ↦ count_lindelof ?_ hl⟩
  intro x
  obtain ⟨W, hw, hx, hs⟩ := hlocal x
  refine ⟨W, hw, hx, hs.countable.mono ?_⟩
  exact fun j hj ↦ ⟨p j, hp j, hj⟩

private theorem preimage_adheres {W : Set Y} (hw : IsOpen W) (x : W) (Z : Set Y)
    (hx : x.val ∈ closure Z) : x ∈ closure (Subtype.val ⁻¹' Z : Set W) := by
  refine mem_closure_iff.mpr fun V ho hv ↦ ?_
  obtain ⟨_, ⟨y, hy, rfl⟩, hz⟩ := mem_closure_iff.mp hx _
    (hw.isOpenMap_subtypeVal _ ho) (mem_image_of_mem _ hv)
  exact ⟨y, hy, hz⟩

/-- Apply Σ in the small open union and expand one stationary part there. -/
theorem selection_of_sigma [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    [T2Space Y] [CompletelyNormalSpace Y] (hs : Sigma) (hlcn : LCN)
    {e : Y → X} (he : IsOpenEmbedding e) (U : I → Set Y)
    (ho : ∀ i, IsOpen (U i)) (hl : ∀ i, IsLindelof (U i)) : Selection U := by
  classical
  intro B hb S hS y hy hmem hcnt Z hz
  let W := part U B
  have hw : IsOpen W := open_part ho B
  have hw' := he.comp hw.isOpenEmbedding_subtypeVal
  have : LocallyCompactSpace W := hw'.locallyCompactSpace
  let V (i : B) : Set W := Subtype.val ⁻¹' U i.val
  have hvo (i : B) : IsOpen (V i) := (ho _).preimage continuous_subtypeVal
  have hvl (i : B) : IsLindelof (V i) := by
    have hsub : U i.val ⊆ range (Subtype.val : W → Y) := by
      rw [Subtype.range_coe]
      exact subset_biUnion_of_mem i.property
    unfold V
    rw [IsInducing.subtypeVal.isLindelof_iff, image_preimage_eq_of_subset hsub]
    exact hl _
  have hvc : ⋃ i, V i = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp x.property
    exact mem_iUnion.mpr ⟨⟨i, hi⟩, hxi⟩
  let z (a : S) : W := ⟨y a.val, hmem _ a.property⟩
  have hinj : Injective z := fun a b h ↦
    Subtype.ext (hy a.property b.property (congrArg Subtype.val h))
  have hct (i : B) : {a | z a ∈ V i}.Countable := by
    refine ((hcnt _ i.property).preimage (Subtype.val_injective (p := (· ∈ S)))).mono ?_
    exact fun a ha ↦ ⟨a.property, ha⟩
  obtain ⟨E, hE, hc, hd⟩ := hs X W _ hw' B hb V hvo hvl hvc S z hinj hct
  obtain ⟨n, hn⟩ := stationary_piece hS hc
  obtain ⟨p, hp, hpc⟩ := hlcn.select ((mk_subtype_le _).trans_eq card_index)
    (hd n (hE n)) (Z := fun a ↦ Subtype.val ⁻¹' Z a.val)
    (fun a ↦ preimage_adheres hw _ _ (hz _ (hE n a.property)))
  let q (a : Idx) := if h : a ∈ E n then (p ⟨a, h⟩).val else y a
  refine ⟨E n, hE n, hn, q, ?_, ?_⟩
  · intro a ha
    simp only [q, dite_eq_left ha]
    exact hp ⟨a, ha⟩
  · intro i hi
    refine ((hpc _ (hvl ⟨i, hi⟩)).image Subtype.val).mono ?_
    rintro a ⟨ha, hqa⟩
    simp only [q, dite_eq_left ha] at hqa
    exact ⟨⟨a, ha⟩, hqa, rfl⟩

private theorem tight_subspace [ht : CountablyTightSpace X] (Y : Set X) :
    CountablyTightSpace Y := by
  constructor
  intro A x hx
  let e : Y → X := Subtype.val
  have he : IsInducing e := IsInducing.subtypeVal
  rw [he.closure_eq_preimage_closure_image] at hx
  obtain ⟨C, hc, hcc, hcx⟩ := ht.out _ (e x) hx
  refine ⟨e ⁻¹' C, ?_, hcc.preimage Subtype.val_injective, ?_⟩
  · intro y hy
    obtain ⟨z, hz, heq⟩ := hc hy
    exact (show z = y from Subtype.ext heq) ▸ hz
  · rw [he.closure_eq_preimage_closure_image, image_preimage_eq_of_subset
      (hc.trans (image_subset_range e A))]
    exact hcx

/-- The topological reduction for all open subspaces. It suffices to obtain
selection for one Lindelöf open cover of each open subspace. -/
theorem hereditary_of_selection [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    [CompletelyNormalSpace X] (hr : Reflection)
    (h : ∀ Y : Set X, IsOpen Y → ∀ U : Y → Set Y, (∀ i, IsOpen (U i)) →
      (∀ i, IsLindelof (U i)) → Selection U) :
    HereditarilyParacompactSpace X := by
  apply hereditarilyParacompactSpace_iff_open_paracompact.mpr
  intro Y hy
  have := tight_subspace Y
  have := hy.locallyCompactSpace
  choose U ho hu hσ using (exists_open_sigmaCompact_nhds (X := Y))
  have hl (i : Y) : IsLindelof (U i) := by
    obtain ⟨K, hk, he⟩ := hσ i
    rw [← he]
    exact isLindelof_iUnion_isCompact hk
  exact paracompact_of_selection hr (h Y hy U ho hl)
    (eq_univ_of_forall fun i ↦ mem_iUnion.mpr ⟨i, hu i⟩) ho hl

/-- Three separate inputs to the Dow–Tall argument. -/
def Principles : Prop := Reflection ∧ Sigma ∧ LCN

/-- Under the three principles, countably tight completely normal compact Hausdorff
spaces are hereditarily paracompact. -/
theorem hereditary [CompactSpace X] [T2Space X] [CountablyTightSpace X]
    [CompletelyNormalSpace X] (h : Principles) : HereditarilyParacompactSpace X :=
  hereditary_of_selection h.1 fun _ hy ↦
    selection_of_sigma h.2.1 h.2.2 hy.isOpenEmbedding_subtypeVal

end TopologyByExample.TightReflection
