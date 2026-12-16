/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Finset
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin007

/-!
# `TopologyByExample.Theorems.LindelofCharacterBound`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CoveringDegree
section _Consolidated_001

/-!
# Cardinal bounds for open subcovers

The Lindelöf degree is the least infinite cardinal bounding the size of an
open subcover. Relative covering bounds keep ambient open sets, which makes
closed-subspace inheritance available without changing carriers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.CardinalFunctions

universe u
variable {X : Type u} [TopologicalSpace X] {S : Set X} {κ μ : Cardinal.{u}}

/-- Every ambient open cover of a set has a subcover with at most `κ` members. -/
def HasCoverBound (S : Set X) (κ : Cardinal.{u}) : Prop :=
  ∀ B : Set (Set X), (∀ U ∈ B, IsOpen U) → S ⊆ ⋃₀ B →
    ∃ C ⊆ B, #C ≤ κ ∧ S ⊆ ⋃₀ C

/-- A larger cardinal is also a covering bound. -/
theorem HasCoverBound.mono (h : HasCoverBound S κ) (hκμ : κ ≤ μ) :
    HasCoverBound S μ := by
  intro B hB hSB
  obtain ⟨C, hCB, hC, hSC⟩ := h B hB hSB
  exact ⟨C, hCB, hC.trans hκμ, hSC⟩

/-- The set-family covering bound also selects a small subset of an indexing type. -/
theorem HasCoverBound.indexed {ι : Type u} (h : HasCoverBound S κ)
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hcov : S ⊆ ⋃ i, U i) :
    ∃ I : Set ι, #I ≤ κ ∧ S ⊆ ⋃ i ∈ I, U i := by
  classical
  obtain ⟨C, hCU, hC, hcovC⟩ := h (range U)
    (fun V ⟨i, hi⟩ => hi ▸ hU i) (by simpa only [sUnion_range] using hcov)
  choose f hf using fun V : C => hCU V.property
  refine ⟨range f, mk_range_le.trans hC, ?_⟩
  intro x hx
  obtain ⟨V, hVC, hxV⟩ := hcovC hx
  apply mem_iUnion₂.mpr
  refine ⟨f ⟨V, hVC⟩, mem_range_self _, ?_⟩
  simpa only [hf ⟨V, hVC⟩] using hxV

/-- A cover of a nonempty set has a subcover enumerated by a representative of its bound. -/
theorem HasCoverBound.enumerated {ι : Type u} (h : HasCoverBound S κ) (hS : S.Nonempty)
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hcov : S ⊆ ⋃ i, U i) :
    ∃ f : κ.out → ι, S ⊆ ⋃ i, U (f i) := by
  classical
  obtain ⟨I, hI, hcovI⟩ := h.indexed U hU hcov
  have : Nonempty I := by
    obtain ⟨x, hx⟩ := hS
    obtain ⟨i, hi, _⟩ := mem_iUnion₂.mp (hcovI hx)
    exact ⟨⟨i, hi⟩⟩
  obtain ⟨e⟩ : Nonempty (I ↪ κ.out) := by
    apply (Cardinal.le_def I κ.out).mp
    simpa only [mk_out] using hI
  let g : κ.out → I := Function.invFun e
  have hg : Function.Surjective g := Function.invFun_surjective e.injective
  refine ⟨fun i => (g i).val, ?_⟩
  intro x hx
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hcovI hx)
  obtain ⟨i, hi⟩ := hg ⟨j, hj⟩
  exact mem_iUnion.mpr ⟨i, by simpa only [hi] using hxj⟩

/-- Every set has a covering bound given by the number of all ambient subsets. -/
theorem hasCoverBound_cardinal_sets (S : Set X) : HasCoverBound S #(Set X) := by
  intro B _ hSB
  exact ⟨B, Subset.rfl, mk_set_le B, hSB⟩

/-- A Lindelöf set has the countable covering bound. -/
theorem IsLindelof.hasCoverBound (hS : IsLindelof S) : HasCoverBound S ℵ₀ := by
  intro B hB hSB
  have hcov : S ⊆ ⋃ U ∈ B, U := by simpa only [sUnion_eq_biUnion] using hSB
  obtain ⟨C, hCB, hCc, hSC⟩ := hS.elim_countable_subcover_image hB hcov
  have : Countable C := hCc.to_subtype
  exact ⟨C, hCB, mk_le_aleph0, by simpa only [sUnion_eq_biUnion] using hSC⟩

/-- Closed sets inherit a covering bound from the whole space. -/
theorem HasCoverBound.closed_subset (h : HasCoverBound (univ : Set X) κ)
    (hS : IsClosed S) : HasCoverBound S κ := by
  classical
  intro B hB hSB
  have hopen : ∀ U ∈ insert Sᶜ B, IsOpen U := by
    intro U hU
    rcases mem_insert_iff.mp hU with rfl | hU
    · exact hS.isOpen_compl
    · exact hB U hU
  have hcov : (univ : Set X) ⊆ ⋃₀ insert Sᶜ B := by
    intro x _
    by_cases hx : x ∈ S
    · obtain ⟨U, hUB, hxU⟩ := hSB hx
      exact mem_sUnion.mpr ⟨U, mem_insert_of_mem _ hUB, hxU⟩
    · exact mem_sUnion.mpr ⟨Sᶜ, mem_insert _ _, hx⟩
  obtain ⟨C, hCB, hC, hcovC⟩ := h _ hopen hcov
  refine ⟨C ∩ B, inter_subset_right, ?_, ?_⟩
  · exact (mk_subtype_le_of_subset inter_subset_left).trans hC
  · intro x hx
    obtain ⟨U, hUC, hxU⟩ := hcovC (mem_univ x)
    have hUB : U ∈ B := by
      rcases mem_insert_iff.mp (hCB hUC) with rfl | hUB
      · exact False.elim (hxU hx)
      · exact hUB
    exact mem_sUnion.mpr ⟨U, ⟨hUC, hUB⟩, hxU⟩

/-- The least infinite bound on sizes of open subcovers. -/
noncomputable def lindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ | ℵ₀ ≤ κ ∧ HasCoverBound (univ : Set X) κ}

private theorem covering_cardinals_nonempty (X : Type u) [TopologicalSpace X] :
    {κ : Cardinal.{u} | ℵ₀ ≤ κ ∧ HasCoverBound (univ : Set X) κ}.Nonempty :=
  ⟨max ℵ₀ #(Set X), le_max_left _ _,
    (hasCoverBound_cardinal_sets univ).mono (le_max_right _ _)⟩

/-- Lindelöf degree uses the convention of being at least countably infinite. -/
theorem aleph0_le_lindelofDegree : ℵ₀ ≤ lindelofDegree X :=
  (csInf_mem (covering_cardinals_nonempty X)).1

/-- The minimum defining Lindelöf degree is itself a covering bound. -/
theorem hasCoverBound_lindelofDegree :
    HasCoverBound (univ : Set X) (lindelofDegree X) :=
  (csInf_mem (covering_cardinals_nonempty X)).2

/-- An infinite covering bound bounds Lindelöf degree. -/
theorem HasCoverBound.lindelofDegree_le (h : HasCoverBound (univ : Set X) κ)
    (hκ : ℵ₀ ≤ κ) : lindelofDegree X ≤ κ :=
  csInf_le' ⟨hκ, h⟩

/-- Above aleph-zero, the degree inequality is equivalent to the subcover property. -/
theorem lindelofDegree_le_iff (hκ : ℵ₀ ≤ κ) :
    lindelofDegree X ≤ κ ↔ HasCoverBound (univ : Set X) κ :=
  ⟨fun h => hasCoverBound_lindelofDegree.mono h,
    fun h => h.lindelofDegree_le hκ⟩

/-- Every Lindelöf space, including a finite or empty one, has degree aleph-zero. -/
theorem lindelofDegree_eq_aleph0 [LindelofSpace X] : lindelofDegree X = ℵ₀ :=
  le_antisymm ((IsLindelof.hasCoverBound
    (isLindelof_univ : IsLindelof (univ : Set X))).lindelofDegree_le le_rfl)
    aleph0_le_lindelofDegree

/-- A closed set has the covering bound of the whole space. -/
theorem IsClosed.hasCoverBound_lindelofDegree (hS : IsClosed S) :
    HasCoverBound S (lindelofDegree X) :=
  (CardinalFunctions.hasCoverBound_lindelofDegree (X := X)).closed_subset hS

end TopologyByExample.CardinalFunctions

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClosureCardinality
section _Consolidated_002

/-!
# Closure cardinality from local character

A local base of size at most kappa represents every closure point as the
limit of a net indexed by finite subsets of kappa. Hausdorff uniqueness then
bounds the number of closure points by the number of these nets. The same
construction supplies a small subset witnessing each closure point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal Function

namespace TopologyByExample.CardinalFunctions

universe u
variable {X : Type u} [TopologicalSpace X] {x : X} {S : Set X} {κ : Cardinal.{u}}

/-- A character bound gives a local base indexed by a representative of the cardinal. -/
theorem exists_indexed_localBase (h : localCharacter x ≤ κ) :
    ∃ U : κ.out → Set X, (∀ i, U i ∈ 𝓝 x) ∧
      ∀ V ∈ 𝓝 x, ∃ i, U i ⊆ V := by
  classical
  obtain ⟨B, hB, hcard⟩ := localCharacter_le_iff.mp h
  have : Nonempty B := hB.nonempty.to_subtype
  obtain ⟨e⟩ : Nonempty (B ↪ κ.out) := by
    apply (Cardinal.le_def B κ.out).mp
    simpa only [mk_out] using hcard
  let b : κ.out → B := invFun e
  have hb : Surjective b := invFun_surjective e.injective
  refine ⟨fun i => (b i).val, fun i => hB.mem_nhds _ (b i).property, ?_⟩
  intro V hV
  obtain ⟨W, hW, hWV⟩ := hB.cofinal V hV
  obtain ⟨i, hi⟩ := hb ⟨W, hW⟩
  exact ⟨i, by simpa only [hi] using hWV⟩

/-- The indexed local base can be chosen to consist of open neighbourhoods. -/
theorem exists_open_indexed_localBase (h : localCharacter x ≤ κ) :
    ∃ U : κ.out → Set X, (∀ i, IsOpen (U i) ∧ x ∈ U i) ∧
      ∀ V ∈ 𝓝 x, ∃ i, U i ⊆ V := by
  classical
  obtain ⟨U, hU, hbase⟩ := exists_indexed_localBase h
  choose V hVU hVo hxV using fun i => mem_nhds_iff.mp (hU i)
  refine ⟨V, fun i => ⟨hVo i, hxV i⟩, fun W hW => ?_⟩
  obtain ⟨i, hi⟩ := hbase W hW
  exact ⟨i, (hVU i).trans hi⟩

/-- Every closure point with small character is the limit of a net of points of the set. -/
theorem exists_closure_net (hx : x ∈ closure S) (hχ : localCharacter x ≤ κ) :
    ∃ f : Finset κ.out → S, Tendsto (fun a => (f a).val) atTop (𝓝 x) := by
  classical
  obtain ⟨U, hU, hbase⟩ := exists_indexed_localBase hχ
  have hmeet (a : Finset κ.out) : ∃ y : S, y.val ∈ ⋂ i ∈ a, U i := by
    apply mem_closure_iff_nhds'.mp hx
    exact (biInter_mem a.finite_toSet).mpr fun i _ => hU i
  choose f hf using hmeet
  refine ⟨f, tendsto_def.mpr ?_⟩
  intro V hV
  obtain ⟨i, hi⟩ := hbase V hV
  filter_upwards [eventually_finset_mem_atTop i] with a ha
  exact hi (mem_iInter₂.mp (hf a) i ha)

/-- In a Hausdorff space the closure embeds into the set of nets of the prescribed size. -/
theorem cardinal_closure_le_power [T2Space X] (hκ : ℵ₀ ≤ κ)
    (hχ : ∀ x ∈ closure S, localCharacter x ≤ κ) : # (closure S) ≤ #S ^ κ := by
  classical
  have : Infinite κ.out := infinite_iff.mpr (by simpa only [mk_out] using hκ)
  choose f hf using fun x : closure S => exists_closure_net x.property (hχ x x.property)
  have hinj : Injective f := by
    intro x y hxy
    apply Subtype.ext
    apply tendsto_nhds_unique (hf x)
    simpa only [hxy] using hf y
  calc
    #(closure S) ≤ #(Finset κ.out → S) := mk_le_of_injective hinj
    _ = #S ^ κ := by simp only [mk_arrow, lift_id, mk_finset_of_infinite, mk_out]

/-- For infinite kappa, closure preserves the bound two to kappa under a character bound. -/
theorem cardinal_closure_le_two_power [T2Space X] (hκ : ℵ₀ ≤ κ)
    (hχ : ∀ x : X, localCharacter x ≤ κ) (hS : #S ≤ 2 ^ κ) :
    #(closure S) ≤ 2 ^ κ := by
  calc
    #(closure S) ≤ #S ^ κ := cardinal_closure_le_power hκ (fun x _ => hχ x)
    _ ≤ (2 ^ κ) ^ κ := power_le_power_right hS
    _ = 2 ^ κ := by rw [← power_mul, mul_eq_self hκ]

/-- Each closure point is already a closure point of a subset of size at most kappa. -/
theorem exists_small_closure_witness (hκ : ℵ₀ ≤ κ) (hx : x ∈ closure S)
    (hχ : localCharacter x ≤ κ) : ∃ A ⊆ S, #A ≤ κ ∧ x ∈ closure A := by
  classical
  have : Infinite κ.out := infinite_iff.mpr (by simpa only [mk_out] using hκ)
  obtain ⟨f, hf⟩ := exists_closure_net hx hχ
  let g : Finset κ.out → X := fun a => (f a).val
  refine ⟨range g, ?_, ?_, ?_⟩
  · rintro y ⟨a, rfl⟩
    exact (f a).property
  · exact mk_range_le.trans_eq (by simp only [mk_finset_of_infinite, mk_out])
  · exact mem_closure_of_tendsto hf (Eventually.of_forall fun a => mem_range_self a)

end TopologyByExample.CardinalFunctions

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CardinalClosingOff
section _Consolidated_003

/-!
# The cardinal closing-off construction

At each stage, take the earlier union, add a point outside each union of kappa
many prescribed neighbourhoods which fails to cover the space, and close the
result. A successor-cardinal sequence gives a small closed set saturated for
these choices. The set and the full recursion are constructed explicitly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Function Order

namespace TopologyByExample.CardinalFunctions.ClosingOff

universe u
variable {X : Type u} [TopologicalSpace X] {κ : Cardinal.{u}}
variable (U : X → κ.out → Set X) (x₀ : X)

/-- The union prescribed by a kappa-indexed family of local indices and centres. -/
def prescribedUnion (H : Set X) (f : κ.out → H × κ.out) : Set X :=
  ⋃ i, U (f i).1.val (f i).2

/-- Choose a point outside a prescribed union when possible, with a fixed fallback. -/
def outside (H : Set X) (f : κ.out → H × κ.out) : X := by
  classical
  exact if h : (prescribedUnion U H f)ᶜ.Nonempty then h.choose else x₀

omit [TopologicalSpace X] in
/-- The chosen point avoids every prescribed union that omits a point. -/
theorem outside_not_mem (H : Set X) (f : κ.out → H × κ.out)
    (h : (prescribedUnion U H f)ᶜ.Nonempty) : outside U x₀ H f ∉ prescribedUnion U H f := by
  simp only [outside, dite_eq_left h]
  exact h.choose_spec

/-- Add all outside witnesses, the fixed point and the current set, then close. -/
def extension (H : Set X) : Set X :=
  closure (insert x₀ (H ∪ range (outside U x₀ H)))

/-- Each extension is closed. -/
theorem isClosed_extension (H : Set X) : IsClosed (extension U x₀ H) :=
  isClosed_closure

/-- The fixed point belongs to every extension. -/
theorem point_mem_extension (H : Set X) : x₀ ∈ extension U x₀ H :=
  subset_closure (mem_insert _ _)

/-- Each extension contains its input. -/
theorem subset_extension (H : Set X) : H ⊆ extension U x₀ H :=
  fun _ hx => subset_closure (mem_insert_of_mem _ (Or.inl hx))

/-- Each selected outside witness belongs to the extension. -/
theorem outside_mem_extension (H : Set X) (f : κ.out → H × κ.out) :
    outside U x₀ H f ∈ extension U x₀ H :=
  subset_closure (mem_insert_of_mem _ (Or.inr (mem_range_self f)))

omit [TopologicalSpace X] in
/-- The family of kappa-indexed choices over a small set has size at most two to kappa. -/
theorem cardinal_choices_le (hκ : ℵ₀ ≤ κ) {H : Set X} (hH : #H ≤ 2 ^ κ) :
    #(κ.out → H × κ.out) ≤ 2 ^ κ := by
  have hκμ : κ ≤ 2 ^ κ := (cantor κ).le
  have hμ : ℵ₀ ≤ 2 ^ κ := hκ.trans hκμ
  have hp : #(H × κ.out) ≤ 2 ^ κ := by
    calc
      #(H × κ.out) = #H * κ := by simp only [mk_prod, mk_out, lift_id]
      _ ≤ (2 ^ κ) * (2 ^ κ) := mul_le_mul' hH hκμ
      _ = 2 ^ κ := mul_eq_self hμ
  calc
    #(κ.out → H × κ.out) = #(H × κ.out) ^ κ := by
      simp only [mk_arrow, lift_id, mk_out]
    _ ≤ (2 ^ κ) ^ κ := power_le_power_right hp
    _ = 2 ^ κ := by rw [← power_mul, mul_eq_self hκ]

/-- One extension preserves the cardinality bound under the uniform character bound. -/
theorem cardinal_extension_le [T2Space X] (hκ : ℵ₀ ≤ κ)
    (hχ : ∀ x : X, localCharacter x ≤ κ) {H : Set X} (hH : #H ≤ 2 ^ κ) :
    #(extension U x₀ H) ≤ 2 ^ κ := by
  apply cardinal_closure_le_two_power hκ hχ
  have hμ : ℵ₀ ≤ 2 ^ κ := hκ.trans (cantor κ).le
  have hr : #(range (outside U x₀ H)) ≤ 2 ^ κ :=
    mk_range_le.trans (cardinal_choices_le hκ hH)
  calc
    #(insert x₀ (H ∪ range (outside U x₀ H)) : Set X) ≤
        #(H ∪ range (outside U x₀ H) : Set X) + 1 :=
      mk_insert_le
    _ ≤ (#H + #(range (outside U x₀ H))) + 1 := add_le_add (mk_union_le _ _) le_rfl
    _ ≤ ((2 ^ κ) + (2 ^ κ)) + 1 := add_le_add (add_le_add hH hr) le_rfl
    _ = 2 ^ κ := by rw [add_eq_self hμ, add_one_eq hμ]

/-- The sequence obtained by closing the extended union of all preceding stages. -/
def stages : SuccessorStages.Stage κ → Set X :=
  wellFounded_lt.fix fun a old =>
    extension U x₀ (⋃ b : Iio a, old b.val b.property)

/-- The union strictly before a stage. -/
def past (a : SuccessorStages.Stage κ) : Set X := ⋃ b : Iio a, stages U x₀ b.val

/-- The recursive equation for each stage, including limit stages. -/
theorem stages_eq (a : SuccessorStages.Stage κ) :
    stages U x₀ a = extension U x₀ (past U x₀ a) := by
  rw [stages, WellFounded.fix_eq]
  rfl

/-- Every earlier point survives in the current stage. -/
theorem past_subset_stages (a : SuccessorStages.Stage κ) :
    past U x₀ a ⊆ stages U x₀ a := by
  rw [stages_eq]
  exact subset_extension U x₀ _

/-- Every stage contains the fixed point. -/
theorem point_mem_stages (a : SuccessorStages.Stage κ) : x₀ ∈ stages U x₀ a := by
  rw [stages_eq]
  exact point_mem_extension U x₀ _

/-- Every stage is closed. -/
theorem isClosed_stages (a : SuccessorStages.Stage κ) : IsClosed (stages U x₀ a) := by
  rw [stages_eq]
  exact isClosed_extension U x₀ _

/-- Every constructed stage has size at most two to kappa. -/
theorem cardinal_stages_le [T2Space X] (hκ : ℵ₀ ≤ κ)
    (hχ : ∀ x : X, localCharacter x ≤ κ) (a : SuccessorStages.Stage κ) :
    #(stages U x₀ a) ≤ 2 ^ κ := by
  induction a using
      (wellFounded_lt : WellFounded ((· < ·) : SuccessorStages.Stage κ → _ → Prop)).induction
      with
  | h a ih =>
    rw [stages_eq]
    apply cardinal_extension_le U x₀ hκ hχ
    calc
      #(past U x₀ a) ≤ #(Iio a) * ⨆ b : Iio a, #(stages U x₀ b.val) := mk_iUnion_le _
      _ ≤ (2 ^ κ) * (2 ^ κ) := mul_le_mul'
        ((SuccessorStages.cardinal_Iio_le a).trans (cantor κ).le)
        (ciSup_le' fun b => ih b.val b.property)
      _ = 2 ^ κ := mul_eq_self (hκ.trans (cantor κ).le)

/-- The complete union of the successor-cardinal construction. -/
def carrier : Set X := ⋃ a, stages U x₀ a

/-- The final union contains the fixed point. -/
theorem point_mem_carrier (hκ : ℵ₀ ≤ κ) : x₀ ∈ carrier U x₀ := by
  obtain ⟨a⟩ := SuccessorStages.nonempty_stage hκ
  exact mem_iUnion.mpr ⟨a, point_mem_stages U x₀ a⟩

/-- The final union still has size at most two to kappa. -/
theorem cardinal_carrier_le [T2Space X] (hκ : ℵ₀ ≤ κ)
    (hχ : ∀ x : X, localCharacter x ≤ κ) : #(carrier U x₀) ≤ 2 ^ κ := by
  calc
    #(carrier U x₀) ≤ #(SuccessorStages.Stage κ) * ⨆ a, #(stages U x₀ a) := mk_iUnion_le _
    _ ≤ (2 ^ κ) * (2 ^ κ) := mul_le_mul'
      (by rw [SuccessorStages.cardinal_stage]; exact succ_le_of_lt (cantor κ))
      (ciSup_le' fun a => cardinal_stages_le U x₀ hκ hχ a)
    _ = 2 ^ κ := mul_eq_self (hκ.trans (cantor κ).le)

/-- Every small subset of the union is contained in the history before some stage. -/
theorem exists_past_superset (hκ : ℵ₀ ≤ κ) {A : Set X} (hA : A ⊆ carrier U x₀)
    (hcard : #A ≤ κ) : ∃ a, A ⊆ past U x₀ a := by
  classical
  choose f hf using fun x : A => mem_iUnion.mp (hA x.property)
  obtain ⟨a, ha⟩ := SuccessorStages.exists_strict_upper_bound hκ hcard f
  refine ⟨a, fun x hx => ?_⟩
  exact mem_iUnion.mpr ⟨⟨f ⟨x, hx⟩, ha ⟨x, hx⟩⟩, hf ⟨x, hx⟩⟩

/-- The final union is closed, by the small closure-witness theorem. -/
theorem isClosed_carrier (hκ : ℵ₀ ≤ κ) (hχ : ∀ x : X, localCharacter x ≤ κ) :
    IsClosed (carrier U x₀) := by
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨A, hA, hcard, hxA⟩ := exists_small_closure_witness hκ hx (hχ x)
  obtain ⟨a, hAa⟩ := exists_past_superset U x₀ hκ hA hcard
  have hxstage : x ∈ stages U x₀ a :=
    closure_minimal (hAa.trans (past_subset_stages U x₀ a)) (isClosed_stages U x₀ a) hxA
  exact mem_iUnion.mpr ⟨a, hxstage⟩

/-- The final union contains an outside witness for every noncovering prescribed family. -/
theorem saturated (hκ : ℵ₀ ≤ κ) (f : κ.out → carrier U x₀ × κ.out)
    (h : (prescribedUnion U (carrier U x₀) f)ᶜ.Nonempty) :
    ∃ x ∈ carrier U x₀, x ∉ prescribedUnion U (carrier U x₀) f := by
  classical
  let A : Set X := range (fun i => (f i).1.val)
  have hA : A ⊆ carrier U x₀ := by
    rintro x ⟨i, rfl⟩
    exact (f i).1.property
  have hcard : #A ≤ κ := mk_range_le.trans_eq (mk_out κ)
  obtain ⟨a, hAa⟩ := exists_past_superset U x₀ hκ hA hcard
  let g : κ.out → past U x₀ a × κ.out :=
    fun i => (⟨(f i).1.val, hAa (mem_range_self i)⟩, (f i).2)
  refine ⟨outside U x₀ (past U x₀ a) g, ?_, outside_not_mem U x₀ _ g h⟩
  apply mem_iUnion.mpr
  refine ⟨a, ?_⟩
  rw [stages_eq]
  exact outside_mem_extension U x₀ _ g

end TopologyByExample.CardinalFunctions.ClosingOff

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.LindelofCharacterBound
section _Consolidated_004

/-!
# The Lindelöf-degree and character cardinality bound

The closing-off set exhausts a Hausdorff space: if a point were omitted, a
small open cover of the closed constructed set avoiding that point would
contradict the outside witnesses inserted during the recursion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.CardinalFunctions

universe u
variable {X : Type u} [TopologicalSpace X] [T2Space X] {κ : Cardinal.{u}}

/-- A Hausdorff space with character and covering bounds kappa has at most two to kappa points. -/
theorem cardinal_le_two_power_of_bounds (hκ : ℵ₀ ≤ κ)
    (hχ : ∀ x : X, localCharacter x ≤ κ) (hL : HasCoverBound (univ : Set X) κ) :
    #X ≤ 2 ^ κ := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he => simp
  | inr hn =>
    obtain ⟨x₀⟩ := hn
    choose U hU hbase using fun x : X => exists_open_indexed_localBase (hχ x)
    let H := ClosingOff.carrier U x₀
    have hH : IsClosed H := ClosingOff.isClosed_carrier U x₀ hκ hχ
    have hx₀ : x₀ ∈ H := ClosingOff.point_mem_carrier U x₀ hκ
    have hHU : H = Set.univ := by
      apply eq_univ_of_forall
      intro q
      by_contra hq
      have hchoose (x : H) : ∃ i, U x.val i ⊆ ({q} : Set X)ᶜ := by
        apply hbase x.val
        apply isClosed_singleton.isOpen_compl.mem_nhds
        intro he
        exact hq (mem_singleton_iff.mp he ▸ x.property)
      choose j hj using hchoose
      have hcov : H ⊆ ⋃ x : H, U x.val (j x) := by
        intro x hx
        exact mem_iUnion.mpr ⟨⟨x, hx⟩, (hU x (j ⟨x, hx⟩)).2⟩
      obtain ⟨f, hf⟩ := (hL.closed_subset hH).enumerated ⟨x₀, hx₀⟩
        (fun x : H => U x.val (j x)) (fun x => (hU x.val (j x)).1) hcov
      let g : κ.out → H × κ.out := fun i => (f i, j (f i))
      have hqU : q ∉ ClosingOff.prescribedUnion U H g := by
        intro hqU
        obtain ⟨i, hi⟩ := mem_iUnion.mp hqU
        exact hj (f i) hi (mem_singleton q)
      obtain ⟨x, hxH, hxU⟩ := ClosingOff.saturated U x₀ hκ g ⟨q, hqU⟩
      exact hxU (hf hxH)
    have hcard := ClosingOff.cardinal_carrier_le U x₀ hκ hχ
    simpa only [← show H = ClosingOff.carrier U x₀ from rfl, hHU, mk_univ] using hcard

/-- The general Hausdorff bound with raw character and countably inflated Lindelöf degree. -/
theorem cardinal_le_two_power_lindelofDegree_mul_character :
    #X ≤ 2 ^ (lindelofDegree X * character X) := by
  cases isEmpty_or_nonempty X with
  | inl he => simp
  | inr hn =>
    have hL : lindelofDegree X ≤ lindelofDegree X * character X :=
      le_mul_of_one_le_right zero_le one_le_character
    have hχ : character X ≤ lindelofDegree X * character X :=
      le_mul_of_one_le_left zero_le (one_le_aleph0.trans aleph0_le_lindelofDegree)
    exact cardinal_le_two_power_of_bounds (aleph0_le_lindelofDegree.trans hL)
      (fun x => (localCharacter_le_character x).trans hχ)
      (hasCoverBound_lindelofDegree.mono hL)

/-- Every first-countable Lindelöf Hausdorff space has cardinality at most continuum. -/
theorem cardinal_le_continuum_of_firstCountable_lindelof
    [FirstCountableTopology X] [LindelofSpace X] : #X ≤ 𝔠 := by
  simpa only [two_power_aleph0] using cardinal_le_two_power_of_bounds le_rfl
    (localCharacter_le_aleph0 (X := X))
    (IsLindelof.hasCoverBound (isLindelof_univ : IsLindelof (univ : Set X)))

end TopologyByExample.CardinalFunctions

end
end _Consolidated_004
