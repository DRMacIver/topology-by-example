/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Basic.Denumerable
public import Mathlib.Order.Filter.AtTopBot.Finset
public import Mathlib.Order.Filter.Cofinite
import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Topology.DiscreteSubset
import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Separation.Basic
import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.WithTopology
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.MooreLSpace.Bundle01
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.SetTheoretic.Bundle02`

Consolidated from 27 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ClosureCardinality
section _Consolidated_001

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

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CardinalClosingOff
section _Consolidated_002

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

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CocountableTopology
section _Consolidated_003

/-!
# The cocountable topology

`TopologyByExample.CocountableTopology X` is the type `X` with the *cocountable topology*: a set
is open if it is empty or its complement is countable. Its closed sets are the countable sets and
the whole space. It is defined after Mathlib's `CofiniteTopology`, as `WithTopology X` for the
topology `TopologyByExample.cocountableTopology X`.

If `X` is countable, every subset is closed and the topology is discrete. For every `X` the
space is T₁ (singletons are countable), Lindelöf (one open set of a cover leaves out only countably
many points) and anticompact (an infinite set contains a countably infinite set `t`, and the open
sets omitting all of `t` but one point cover the space with no finite subcover of `t`); so its
compact sets are exactly its finite sets and its convergent sequences are eventually constant. If
`X` is uncountable, any two nonempty open sets meet (the space is hyperconnected), a countable set
is closed and not dense (the space is not separable), and a nowhere dense set is countable (the
space is of second category).

## Main definitions

* `TopologyByExample.cocountableTopology X`: the cocountable topology on `X`.
* `TopologyByExample.CocountableTopology X`: the type `X` with this topology.
* `TopologyByExample.CocountableTopology.of`: the identity equivalence `X ≃ CocountableTopology X`.

## Main statements

* `TopologyByExample.CocountableTopology.isOpen_iff`, `.isClosed_iff`: the open and closed sets.
* `TopologyByExample.CocountableTopology.discreteTopology`: for countable `X`, discreteness.
* `TopologyByExample.CocountableTopology.t1Space`, `.lindelofSpace`, `.anticompactSpace`: for every
  `X`, the space is T₁, Lindelöf and anticompact.
* `TopologyByExample.CocountableTopology.isCompact_iff_finite`,
  `TopologyByExample.CocountableTopology.tendsto_nhds_iff`: compact sets are the finite sets, and a
  sequence converges to `x` if and only if it is eventually equal to `x`.
* `TopologyByExample.CocountableTopology.nonempty`, `.preirreducibleSpace`, `.not_separableSpace`,
  `.not_isMeagre_univ`: for uncountable `X`, the space is nonempty, hyperconnected, not separable
  and of second category.

## Tags

cocountable topology, countable complement topology, Lindelöf, not separable, anticompact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The *cocountable topology* on `X`: a set is open if it is empty or its complement is
countable. -/
@[instance_reducible]
def cocountableTopology (X : Type*) : TopologicalSpace X where
  IsOpen s := s.Nonempty → sᶜ.Countable
  isOpen_univ := by simp
  isOpen_inter s t := by
    rintro hs ht ⟨x, hxs, hxt⟩
    rw [compl_inter]
    exact (hs ⟨x, hxs⟩).union (ht ⟨x, hxt⟩)
  isOpen_sUnion := by
    rintro s h ⟨x, t, hts, hzt⟩
    rw [compl_sUnion]
    exact (h t hts ⟨x, hzt⟩).mono (sInter_subset_of_mem (mem_image_of_mem _ hts))

/-- The type `X` with the cocountable topology, whose open sets are the empty set and the sets
with countable complement. -/
abbrev CocountableTopology (X : Type*) :=
  WithTopology X (cocountableTopology X)

namespace CocountableTopology

variable {X : Type*}

/-- The identity equivalence between `X` and `CocountableTopology X`. -/
def of : X ≃ CocountableTopology X :=
  (WithTopology.equiv _ _).symm

/-- A set is open in the cocountable topology if and only if it is empty or its complement is
countable. -/
theorem isOpen_iff {s : Set (CocountableTopology X)} : IsOpen s ↔ s.Nonempty → sᶜ.Countable := by
  rw [WithTopology.isOpen_iff]
  change (_ : Set X).Nonempty → _ ↔ _
  rw [← preimage_compl]
  constructor
  · rintro h ⟨x, hx⟩
    exact (h ⟨x.ofTopology, hx⟩).preimage (WithTopology.ofTopology_injective _)
  · rintro h ⟨x, hx⟩
    exact (h ⟨_, hx⟩).preimage (WithTopology.toTopology_injective _)

/-- A set is open in the cocountable topology if and only if it is empty or its complement is
countable. -/
theorem isOpen_iff' {s : Set (CocountableTopology X)} : IsOpen s ↔ s = ∅ ∨ sᶜ.Countable := by
  simp only [isOpen_iff, ← ne_empty_iff_nonempty, or_iff_not_imp_left]

/-- A set is closed in the cocountable topology if and only if it is the whole space or it is
countable. -/
theorem isClosed_iff {s : Set (CocountableTopology X)} : IsClosed s ↔ s = univ ∨ s.Countable := by
  simp only [← isOpen_compl_iff, isOpen_iff', compl_compl, compl_empty_iff]

/-- A countable set is closed in the cocountable topology. -/
theorem _root_.Set.Countable.isClosed_cocountableTopology {s : Set (CocountableTopology X)}
    (hs : s.Countable) : IsClosed s :=
  isClosed_iff.2 (Or.inr hs)

/-- If `X` is countable, the cocountable topology on `X` is discrete: every subset is
countable, so closed. -/
theorem discreteTopology [Countable X] : DiscreteTopology (CocountableTopology X) :=
  have : Countable (CocountableTopology X) := (of (X := X)).symm.injective.countable
  discreteTopology_iff_forall_isClosed.2 fun s ↦ s.to_countable.isClosed_cocountableTopology

/-- The cocountable topology is T₁: singletons are countable, so closed. -/
instance t1Space : T1Space (CocountableTopology X) :=
  ⟨fun x ↦ (countable_singleton x).isClosed_cocountableTopology⟩

/-- The cocountable topology is Lindelöf: one member of an open cover containing a point leaves out
only countably many points, and one member for each of these completes a countable subcover. -/
instance lindelofSpace : LindelofSpace (CocountableTopology X) := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcover ↦ ?_⟩
  rcases isEmpty_or_nonempty (CocountableTopology X) with hX | ⟨⟨x⟩⟩
  · exact ⟨∅, countable_empty, fun y ↦ (IsEmpty.false y).elim⟩
  have hmem (y : CocountableTopology X) : ∃ i, y ∈ U i := mem_iUnion.1 (hcover (mem_univ y))
  choose f hf using hmem
  refine ⟨insert (f x) (f '' (U (f x))ᶜ), ((isOpen_iff.1 (hU (f x)) ⟨x, hf x⟩).image f).insert _,
    fun y _ ↦ ?_⟩
  by_cases hy : y ∈ U (f x)
  · exact mem_biUnion (mem_insert _ _) hy
  · exact mem_biUnion (mem_insert_of_mem _ (mem_image_of_mem f hy)) (hf y)

/-- The cocountable topology is anticompact: an infinite set `s` contains a countably infinite set
`t`, and the open sets `(t \ {x})ᶜ` for `x ∈ t` cover `s` with no finite subcover. -/
instance anticompactSpace : AnticompactSpace (CocountableTopology X) := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hinf
  obtain ⟨t, hts, htc, hti⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  have hopen (x : t) : IsOpen ((t \ {(x : CocountableTopology X)})ᶜ) :=
    (htc.mono sdiff_subset).isClosed_cocountableTopology.isOpen_compl
  have hcover : s ⊆ ⋃ x : t, (t \ {(x : CocountableTopology X)})ᶜ := by
    intro y _
    by_cases hy : y ∈ t
    · exact mem_iUnion.2 ⟨⟨y, hy⟩, fun h ↦ h.2 rfl⟩
    · obtain ⟨x, hx⟩ := hti.nonempty
      exact mem_iUnion.2 ⟨⟨x, hx⟩, fun h ↦ hy h.1⟩
  obtain ⟨F, hF⟩ := hs.elim_finite_subcover _ hopen hcover
  obtain ⟨y, hyt, hyF⟩ := (hti.sdiff ((F.finite_toSet.image Subtype.val))).nonempty
  obtain ⟨x, hxF, hyx⟩ := mem_iUnion₂.1 (hF (hts hyt))
  refine hyF ⟨x, hxF, ?_⟩
  by_contra hne
  exact hyx ⟨hyt, Ne.symm hne⟩

/-- In the cocountable topology, the compact sets are exactly the finite sets. -/
theorem isCompact_iff_finite {s : Set (CocountableTopology X)} : IsCompact s ↔ s.Finite :=
  ⟨AnticompactSpace.finite_of_isCompact s, Set.Finite.isCompact⟩

/-- In the cocountable topology, a sequence converges to `x` if and only if it is eventually equal
to `x`. -/
theorem tendsto_nhds_iff {u : ℕ → CocountableTopology X} {x : CocountableTopology X} :
    Tendsto u atTop (𝓝 x) ↔ ∀ᶠ n in atTop, u n = x := by
  refine ⟨AnticompactSpace.sequentiallyDiscreteSpace.eventually_eq_of_tendsto u x, fun h ↦ ?_⟩
  exact tendsto_nhds_of_eventually_eq h

section Uncountable

variable [Uncountable X]

/-- An uncountable cocountable topology has uncountably many points. -/
theorem uncountable : Uncountable (CocountableTopology X) :=
  (of (X := X)).injective.uncountable

/-- An uncountable cocountable topology is nonempty. -/
theorem nonempty : Nonempty (CocountableTopology X) :=
  have := uncountable (X := X)
  inferInstance

/-- In an uncountable cocountable topology, any two nonempty open sets meet: otherwise the whole
space would be the union of their two countable complements. -/
theorem nonempty_inter {U V : Set (CocountableTopology X)} (hU : IsOpen U) (hV : IsOpen V)
    (hU' : U.Nonempty) (hV' : V.Nonempty) : (U ∩ V).Nonempty := by
  have := uncountable (X := X)
  by_contra h
  rw [not_nonempty_iff_eq_empty] at h
  apply not_countable_univ (α := CocountableTopology X)
  rw [← compl_empty, ← h, compl_inter]
  exact (isOpen_iff.1 hU hU').union (isOpen_iff.1 hV hV')

/-- An uncountable cocountable topology is hyperconnected: any two nonempty open sets meet. -/
instance preirreducibleSpace : PreirreducibleSpace (CocountableTopology X) :=
  ⟨fun _ _ hU hV ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ by
    simpa using nonempty_inter hU hV ⟨x, hxU⟩ ⟨y, hyV⟩⟩

/-- An uncountable cocountable topology is not separable: a countable set is closed, so it is its
own closure, which is not the whole space. -/
theorem not_separableSpace : ¬SeparableSpace (CocountableTopology X) := fun _ ↦ by
  have := uncountable (X := X)
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (CocountableTopology X)
  apply not_countable_univ (α := CocountableTopology X)
  rw [← hDd.closure_eq, hDc.isClosed_cocountableTopology.closure_eq]
  exact hDc

/-- An uncountable cocountable topology is of second category: a nowhere dense set has a closure
other than the whole space, so it is countable, and countably many countable sets do not cover an
uncountable set. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set (CocountableTopology X)) := by
  intro h
  have := uncountable (X := X)
  obtain ⟨S, hSn, hSc, hS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h
  have hcount (t : Set (CocountableTopology X)) (ht : t ∈ S) : t.Countable := by
    rcases isClosed_iff.1 (isClosed_closure (s := t)) with h1 | h1
    · have hnd := hSn t ht
      rw [IsNowhereDense, h1, interior_univ] at hnd
      obtain ⟨x⟩ : Nonempty (CocountableTopology X) := inferInstance
      exact absurd (hnd ▸ mem_univ x) (notMem_empty x)
    · exact h1.mono subset_closure
  exact not_countable_univ ((hSc.sUnion fun t ht ↦ hcount t ht).mono hS)

end Uncountable

end CocountableTopology

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CofiniteTopology
section _Consolidated_004

/-!
# The cofinite topology

Mathlib's `CofiniteTopology X` is the type `X` with the *cofinite topology*: a set is open if it
is empty or its complement is finite. Its closed sets are the finite sets and the whole space.
Mathlib provides that it is T₁ and compact (indeed Noetherian). This file adds:

* A map into it is continuous as soon as each of its fibres is closed; so every injective map from a
  T₁ space, such as `[0, 1]`, is continuous.
* If `X` has at least the cardinality of the continuum, then any two points of a set with finite
  complement are joined by a path inside the set: a path is any injection of `[0, 1]` into the set
  with the right endpoints. So the space is path connected and locally path connected (each open
  neighbourhood of a point is path connected).
* A sequence each of whose values is taken only finitely often converges to every point. A sequence
  either takes some value infinitely often, and then has a constant subsequence, or is of that kind;
  so the space is sequentially compact.
* Every infinite subset is dense, so the space is separable (if `X` is finite, the space is
  countable). If `X` is finite the space is discrete. If `X` is infinite, any two nonempty open
  sets meet, so the space is not Hausdorff, and it is connected and locally connected (a discrete
  space is locally connected too). If `X` is uncountable, the space is not first
  countable: the complements of countably many neighbourhoods of a point are countably many finite
  sets, which cannot cover the other points.

## Main statements

* `TopologyByExample.CofiniteTopology.continuous_of_isClosed_preimage_singleton`,
  `TopologyByExample.CofiniteTopology.continuous_of_injective`: continuity of maps into the space.
* `TopologyByExample.CofiniteTopology.joinedIn_of_finite_compl`,
  `TopologyByExample.CofiniteTopology.isPathConnected_of_finite_compl`: paths inside cofinite sets,
  for `X` of at least continuum cardinality.
* `TopologyByExample.CofiniteTopology.locallyPathConnectedSpace`: local path connectedness.
* `TopologyByExample.CofiniteTopology.tendsto_of_finite_preimage_singleton`,
  `TopologyByExample.CofiniteTopology.tendsto_of_injective`: a sequence with finite fibres (for
  instance an injective one) converges to every point.
* `TopologyByExample.CofiniteTopology.seqCompactSpace`: sequential compactness.
* `TopologyByExample.CofiniteTopology.dense_of_infinite`,
  `TopologyByExample.CofiniteTopology.separableSpace`,
  `TopologyByExample.CofiniteTopology.nonempty_inter`,
  `TopologyByExample.CofiniteTopology.not_t2Space`,
  `TopologyByExample.CofiniteTopology.not_firstCountableTopology`.
* `TopologyByExample.CofiniteTopology.isCompact`: every subset is compact.
* `TopologyByExample.CofiniteTopology.firstCountableTopology`,
  `TopologyByExample.CofiniteTopology.secondCountableTopology`: first and second countability, for a
  countable type.
* `TopologyByExample.CofiniteTopology.discreteTopology_of_finite`: for a finite type, discreteness.
* `TopologyByExample.CofiniteTopology.locallyConnectedSpace`: local connectedness, for any type.
* `TopologyByExample.CofiniteTopology.connectedSpace`,
  `TopologyByExample.CofiniteTopology.eq_of_continuous`: for an infinite type, connectedness and
  constancy of continuous maps to Hausdorff spaces.
* `TopologyByExample.CofiniteTopology.not_forall_joined`,
  `TopologyByExample.CofiniteTopology.pathComponent_eq_singleton`: for a countable type, paths are
  constant (Sierpiński's theorem), so the space is not path connected once it is infinite.
* `TopologyByExample.CofiniteTopology.isPathConnected_of_isOpen`: for a type of at least continuum
  cardinality, nonempty open sets are path connected.
* `TopologyByExample.CofiniteTopology.preirreducibleSpace`,
  `TopologyByExample.CofiniteTopology.not_hasIsolatedPoint`,
  `TopologyByExample.CofiniteTopology.not_isMeagre_univ`: on an infinite type the cofinite topology
  is hyperconnected with no isolated point; on an uncountable one it is of second category.

## Tags

cofinite topology, finite complement topology, path connected, T₁, not Hausdorff

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval Cardinal

namespace TopologyByExample

namespace CofiniteTopology

variable {X : Type*}

/-- A map into a cofinite topology is continuous if the preimage of every point is closed. -/
theorem continuous_of_isClosed_preimage_singleton {Y : Type*} [TopologicalSpace Y]
    {f : Y → _root_.CofiniteTopology X} (hf : ∀ x, IsClosed (f ⁻¹' {x})) : Continuous f := by
  refine continuous_iff_isClosed.2 fun s hs ↦ ?_
  rcases _root_.CofiniteTopology.isClosed_iff.1 hs with rfl | hfin
  · simp
  · have : f ⁻¹' s = ⋃ x ∈ s, f ⁻¹' {x} := by ext; simp
    rw [this]
    exact hfin.isClosed_biUnion fun x _ ↦ hf x

/-- Every injective map from a T₁ space into a cofinite topology is continuous. -/
theorem continuous_of_injective {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    {f : Y → _root_.CofiniteTopology X} (hf : Function.Injective f) : Continuous f :=
  continuous_of_isClosed_preimage_singleton fun _ ↦
    Set.Subsingleton.isClosed fun _ ha _ hb ↦ hf (ha.trans hb.symm)

/-- If `X` has at least the cardinality of the continuum, then in the cofinite topology on `X`, two
points of a set `U` with finite complement are joined by a path inside `U`. -/
theorem joinedIn_of_finite_compl (hX : 𝔠 ≤ #X) {U : Set (_root_.CofiniteTopology X)}
    (hU : Uᶜ.Finite) {x y : _root_.CofiniteTopology X} (hx : x ∈ U) (hy : y ∈ U) :
    JoinedIn U x y := by
  rcases eq_or_ne x y with rfl | hxy
  · exact JoinedIn.refl hx
  replace hX : 𝔠 ≤ #(_root_.CofiniteTopology X) :=
    hX.trans (mk_congr (_root_.CofiniteTopology.of (X := X))).le
  have : Infinite (_root_.CofiniteTopology X) := infinite_iff.2 (aleph0_le_continuum.trans hX)
  set G : Set (_root_.CofiniteTopology X) := Uᶜ ∪ {x, y}
  have hG : G.Finite := hU.union (toFinite _)
  have hmk : #(Gᶜ : Set (_root_.CofiniteTopology X)) = #(_root_.CofiniteTopology X) :=
    mk_compl_of_infinite G (hG.lt_aleph0.trans_le (aleph0_le_continuum.trans hX))
  obtain ⟨e⟩ : Nonempty (I ↪ (Gᶜ : Set (_root_.CofiniteTopology X))) := by
    rw [← lift_mk_le', mk_unitInterval, lift_continuum, hmk, lift_uzero]; exact hX
  have he (t : I) : (e t : _root_.CofiniteTopology X) ∈ U ∧ (e t : _root_.CofiniteTopology X) ≠ x ∧
      (e t : _root_.CofiniteTopology X) ≠ y := by
    have := (e t).property
    simp only [G, mem_compl_iff, mem_union, mem_insert_iff, mem_singleton_iff, not_or,
      not_not] at this
    exact this
  let g : I → _root_.CofiniteTopology X := fun t ↦ if t = 0 then x else if t = 1 then y else e t
  have hg : Function.Injective g := by
    intro s t hst
    simp only [g] at hst
    split_ifs at hst with h1 h2 h3 h4 h5 h6 h7 <;> grind [e.injective, Subtype.val_injective]
  refine ⟨⟨⟨g, continuous_of_injective hg⟩, by simp [g], by simp [g]⟩, fun t ↦ ?_⟩
  change g t ∈ U
  simp only [g]
  split_ifs
  exacts [hx, hy, (he t).1]

/-- If `X` has at least the cardinality of the continuum, then in the cofinite topology on `X`,
every nonempty set with finite complement is path connected. -/
theorem isPathConnected_of_finite_compl (hX : 𝔠 ≤ #X) {U : Set (_root_.CofiniteTopology X)}
    (hU : Uᶜ.Finite) (hU' : U.Nonempty) : IsPathConnected U :=
  ⟨hU'.some, hU'.some_mem, fun _ hy ↦ joinedIn_of_finite_compl hX hU hU'.some_mem hy⟩

/-- If `X` has at least the cardinality of the continuum, then any two points of the cofinite
topology on `X` are joined by a path. -/
theorem joined (hX : 𝔠 ≤ #X) (x y : _root_.CofiniteTopology X) : Joined x y :=
  (joinedIn_of_finite_compl hX (U := univ) (by simp) (mem_univ x) (mem_univ y)).joined

/-- If `X` has at least the cardinality of the continuum, then the cofinite topology on `X` is
locally path connected: every open neighbourhood of a point is path connected. -/
theorem locallyPathConnectedSpace (hX : 𝔠 ≤ #X) :
    LocallyPathConnectedSpace (_root_.CofiniteTopology X) :=
  .of_bases (fun x ↦ nhds_basis_opens x) fun x _ ⟨hxU, hU⟩ ↦
    isPathConnected_of_finite_compl hX (_root_.CofiniteTopology.isOpen_iff.1 hU ⟨x, hxU⟩)
      ⟨x, hxU⟩

/-- In a cofinite topology, a sequence taking each value only finitely often converges to every
point. -/
theorem tendsto_of_finite_preimage_singleton {u : ℕ → _root_.CofiniteTopology X}
    (hu : ∀ a, (u ⁻¹' {a}).Finite) (x : _root_.CofiniteTopology X) :
    Tendsto u atTop (𝓝 x) := by
  rw [_root_.CofiniteTopology.nhds_eq]
  refine le_sup_of_le_right fun s hs ↦ ?_
  have hev : ∀ᶠ n in atTop, ∀ a ∈ sᶜ, u n ≠ a :=
    (eventually_all_finite (mem_cofinite.1 hs)).2 fun a _ ↦ by
      rw [← Nat.cofinite_eq_atTop]
      exact (hu a).compl_mem_cofinite
  exact hev.mono fun n hn ↦ not_notMem.1 fun h ↦ hn _ h rfl

/-- In a cofinite topology, an injective sequence converges to every point. -/
theorem tendsto_of_injective {u : ℕ → _root_.CofiniteTopology X} (hu : Function.Injective u)
    (x : _root_.CofiniteTopology X) : Tendsto u atTop (𝓝 x) :=
  tendsto_of_finite_preimage_singleton (fun _ ↦ (subsingleton_singleton.preimage hu).finite) x

/-- Every cofinite topology is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace (_root_.CofiniteTopology X) where
  isSeqCompact_univ u _ := by
    by_cases h : ∃ a, ∃ᶠ n in atTop, u n = a
    · obtain ⟨a, ha⟩ := h
      obtain ⟨φ, hφ, hφa⟩ := extraction_of_frequently_atTop ha
      refine ⟨a, mem_univ _, φ, hφ, ?_⟩
      rw [show u ∘ φ = fun _ ↦ a from funext hφa]
      exact tendsto_const_nhds
    · push Not at h
      refine ⟨u 0, mem_univ _, id, strictMono_id, tendsto_of_finite_preimage_singleton
        (fun a ↦ ?_) _⟩
      rw [← Nat.cofinite_eq_atTop] at h
      have := mem_cofinite.1 (h a)
      convert this using 1
      ext
      simp

/-- In the cofinite topology on an infinite type, every infinite subset is dense. -/
theorem dense_of_infinite {s : Set (_root_.CofiniteTopology X)} (hs : s.Infinite) : Dense s := by
  refine dense_iff_inter_open.2 fun U hU hU' ↦ ?_
  have hfin : Uᶜ.Finite := _root_.CofiniteTopology.isOpen_iff.1 hU hU'
  obtain ⟨x, hxs, hxU⟩ := (hs.sdiff hfin).nonempty
  exact ⟨x, by simpa using hxU, hxs⟩

/-- A cofinite topology is separable: on a finite type the whole space is a countable dense set,
and on an infinite type so is any countably infinite subset. -/
theorem separableSpace : SeparableSpace (_root_.CofiniteTopology X) := by
  rcases finite_or_infinite X with hX | hX
  · have : Finite (_root_.CofiniteTopology X) :=
      .of_injective _ _root_.CofiniteTopology.of.symm.injective
    exact ⟨⟨univ, (toFinite _).countable, dense_univ⟩⟩
  · have : Infinite (_root_.CofiniteTopology X) :=
      .of_injective _ (_root_.CofiniteTopology.of (X := X)).injective
    exact ⟨⟨range (Infinite.natEmbedding (_root_.CofiniteTopology X)), countable_range _,
      dense_of_infinite (infinite_range_of_injective
        (Infinite.natEmbedding (_root_.CofiniteTopology X)).injective)⟩⟩

/-- In the cofinite topology on an infinite type, two nonempty open sets meet. -/
theorem nonempty_inter [Infinite X] {U V : Set (_root_.CofiniteTopology X)} (hU : IsOpen U)
    (hV : IsOpen V) (hU' : U.Nonempty) (hV' : V.Nonempty) : (U ∩ V).Nonempty :=
  nonempty_preirreducible_inter hU hV hU' hV'

/-- The cofinite topology on an infinite type is not Hausdorff. -/
theorem not_t2Space [Infinite X] : ¬T2Space (_root_.CofiniteTopology X) := fun _ ↦ by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
    t2_separation (_root_.CofiniteTopology.of.injective.ne hab)
  exact (nonempty_inter hU hV ⟨_, haU⟩ ⟨_, hbV⟩).ne_empty hUV.inter_eq

/-- The cofinite topology on an uncountable type is not first countable: the complements of
countably many neighbourhoods of a point are finite, so cannot cover the other points. -/
theorem not_firstCountableTopology [Uncountable X] :
    ¬FirstCountableTopology (_root_.CofiniteTopology X) := fun _ ↦ by
  obtain ⟨x⟩ : Nonempty X := inferInstance
  let x' := _root_.CofiniteTopology.of x
  obtain ⟨s, hs⟩ := (𝓝 x').exists_antitone_basis
  have hfin (n : ℕ) : (s n)ᶜ.Finite := by
    have := hs.mem n
    rw [_root_.CofiniteTopology.nhds_eq] at this
    exact mem_cofinite.1 this.2
  have hsub : ({x'}ᶜ : Set (_root_.CofiniteTopology X)) ⊆ ⋃ n, (s n)ᶜ := fun y hy ↦ by
    obtain ⟨n, -, hn⟩ :=
      hs.toHasBasis.mem_iff.1 (isOpen_compl_singleton.mem_nhds (Ne.symm hy))
    exact mem_iUnion.2 ⟨n, fun h ↦ hn h rfl⟩
  have : Uncountable (_root_.CofiniteTopology X) :=
    _root_.CofiniteTopology.of.injective.uncountable
  refine not_countable_univ (α := _root_.CofiniteTopology X) ?_
  rw [← union_compl_self {x'}]
  exact (countable_singleton _).union ((countable_iUnion fun n ↦ (hfin n).countable).mono hsub)

/-- In a cofinite topology, every subset is compact (the space is Noetherian). -/
theorem isCompact (s : Set (_root_.CofiniteTopology X)) : IsCompact s :=
  NoetherianSpace.isCompact s

/-- The cofinite topology on a countable type is first countable: the neighbourhood filter of a
point is generated by the countably many cofinite sets containing it. -/
theorem firstCountableTopology [Countable X] :
    FirstCountableTopology (_root_.CofiniteTopology X) where
  nhds_generated_countable x := by
    rw [_root_.CofiniteTopology.nhds_eq]
    have : (cofinite : Filter (_root_.CofiniteTopology X)).IsCountablyGenerated :=
      HasCountableBasis.isCountablyGenerated ⟨hasBasis_cofinite, Countable.ofPred_finite⟩
    infer_instance

/-- The cofinite topology on a countable type is second countable: it is countable and first
countable. -/
theorem secondCountableTopology [Countable X] :
    SecondCountableTopology (_root_.CofiniteTopology X) :=
  have := firstCountableTopology (X := X)
  inferInstance

/-- The cofinite topology on an infinite type is connected (indeed irreducible). -/
theorem connectedSpace [Infinite X] : ConnectedSpace (_root_.CofiniteTopology X) := inferInstance

/-- The cofinite topology on a finite type is discrete: every set has finite complement. -/
theorem discreteTopology_of_finite [Finite X] : DiscreteTopology (_root_.CofiniteTopology X) :=
  ⟨eq_bot_of_singletons_open fun _ ↦ _root_.CofiniteTopology.isOpen_iff.2 fun _ ↦ toFinite _⟩

/-- A cofinite topology is locally connected: on a finite type it is discrete, and on an infinite
type any two nonempty open sets meet, so every open set is connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace (_root_.CofiniteTopology X) := by
  rcases finite_or_infinite X with hX | hX
  · have := discreteTopology_of_finite (X := X)
    infer_instance
  · exact locallyConnectedSpace_of_preirreducibleSpace

/-- Every continuous map from the cofinite topology on an infinite type to a Hausdorff space is
constant. -/
theorem eq_of_continuous [Infinite X] {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    {f : _root_.CofiniteTopology X → Y} (hf : Continuous f) (x y : _root_.CofiniteTopology X) :
    f x = f y := by
  by_contra hne
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hne
  obtain ⟨z, hzU, hzV⟩ :=
    nonempty_inter (hU.preimage hf) (hV.preimage hf) ⟨x, hxU⟩ ⟨y, hyV⟩
  exact hUV.le_bot ⟨hzU, hzV⟩

/-- In the cofinite topology on a countable infinite type, not every two points are joined by a
path: a countable T₁ space has only constant paths (Sierpiński's theorem). -/
theorem not_forall_joined [Countable X] [Infinite X] :
    ¬∀ x y : _root_.CofiniteTopology X, Joined x y := fun h ↦ by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  exact hab (_root_.CofiniteTopology.of.injective
    (h (_root_.CofiniteTopology.of a) (_root_.CofiniteTopology.of b)).eq_of_countable)

/-- In the cofinite topology on a countable type, the path component of a point is that point
alone. -/
theorem pathComponent_eq_singleton [Countable X] (x : _root_.CofiniteTopology X) :
    pathComponent x = {x} :=
  pathComponent_eq_singleton_of_countable x

/-- If `X` has at least the cardinality of the continuum, then in the cofinite topology on `X`
every nonempty open set is path connected. -/
theorem isPathConnected_of_isOpen (hX : 𝔠 ≤ #X) {U : Set (_root_.CofiniteTopology X)}
    (hU : IsOpen U) (hne : U.Nonempty) : IsPathConnected U :=
  isPathConnected_of_finite_compl hX (_root_.CofiniteTopology.isOpen_iff.1 hU hne) hne

/-- A type of at least the cardinality of the continuum is uncountable. -/
theorem uncountable_of_continuum_le (hX : 𝔠 ≤ #X) : Uncountable X :=
  Cardinal.aleph0_lt_mk_iff.mp (Cardinal.aleph0_lt_continuum.trans_le hX)

end CofiniteTopology

/-! ### Hyperconnectedness, countability, isolated points and category

Each holds for the cofinite topology on every type satisfying the stated condition. -/

namespace CofiniteTopology

variable {X : Type*}

/-- The cofinite topology on an infinite type is hyperconnected: two nonempty open sets have
finite complements, so they meet. -/
theorem preirreducibleSpace [Infinite X] : PreirreducibleSpace (_root_.CofiniteTopology X) :=
  inferInstance

/-- The cofinite topology on a countable type is a countable space. -/
theorem countable [Countable X] : Countable (_root_.CofiniteTopology X) :=
  .of_equiv X _root_.CofiniteTopology.of

/-- The cofinite topology on an infinite type has no isolated point: an open singleton would have
a finite complement. -/
theorem not_hasIsolatedPoint [Infinite X] : ¬HasIsolatedPoint (_root_.CofiniteTopology X) :=
  fun ⟨x, hx⟩ ↦ by
    have : Infinite (_root_.CofiniteTopology X) :=
      .of_injective _ (_root_.CofiniteTopology.of (X := X)).injective
    have hfin := _root_.CofiniteTopology.isOpen_iff.1 hx ⟨x, rfl⟩
    exact infinite_univ (by rw [← compl_union_self {x}]; exact hfin.union (finite_singleton x))

/-- The cofinite topology on an uncountable type is of second category: a nowhere dense set has a
closure other than the whole space, so it is finite, and countably many finite sets do not cover
an uncountable set. -/
theorem not_isMeagre_univ [Uncountable X] :
    ¬IsMeagre (univ : Set (_root_.CofiniteTopology X)) := by
  intro h
  have : Uncountable (_root_.CofiniteTopology X) :=
    _root_.CofiniteTopology.of.injective.uncountable
  obtain ⟨S, hSn, hSc, hS⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h
  have hfin (t : Set (_root_.CofiniteTopology X)) (ht : t ∈ S) : t.Finite := by
    rcases _root_.CofiniteTopology.isClosed_iff.1 (isClosed_closure (s := t)) with h1 | h1
    · have hnd := hSn t ht
      rw [IsNowhereDense, h1, interior_univ] at hnd
      obtain ⟨x⟩ : Nonempty (_root_.CofiniteTopology X) := inferInstance
      exact absurd (hnd ▸ mem_univ x) (notMem_empty x)
    · exact h1.subset subset_closure
  exact not_countable_univ ((hSc.sUnion fun t ht ↦ (hfin t ht).countable).mono hS)

end CofiniteTopology

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CofiniteHSpace
section _Consolidated_005

/-!
# An H-space structure on an infinite cofinite space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal ContinuousMap

namespace TopologyByExample

/-- A finite-to-one multiplication with a strict unit on an infinite cofinite space. -/
theorem cofiniteTopology_admitsHSpace {α : Type*} [Infinite α] :
    AdmitsHSpaceStructure (CofiniteTopology α) := by
  classical
  let X := CofiniteTopology α
  let e : X := Classical.arbitrary X
  obtain ⟨f⟩ : Nonempty ((X × X) ≃ X) := by
    apply Cardinal.eq.mp
    rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk X)]
  let m : X × X → X := fun p ↦ if p.1 = e then p.2 else if p.2 = e then p.1 else f p
  have hm : Continuous m := by
    apply CofiniteTopology.continuous_of_isClosed_preimage_singleton
    intro x
    apply Set.Finite.isClosed
    refine ((finite_singleton (f.symm x)).insert (e, x) |>.insert (x, e)).subset ?_
    rintro ⟨a, b⟩ (h : m (a, b) = x)
    subst x
    simp only [m, mem_insert_iff, mem_singleton_iff]
    split_ifs with ha hb
    · exact .inr (.inl (by rw [ha]))
    · exact .inl (by rw [hb])
    · exact .inr (.inr (f.symm_apply_apply _).symm)
  let M : C(X × X, X) := ⟨m, hm⟩
  have l : M.comp ((ContinuousMap.const X e).prodMk (ContinuousMap.id X)) = ContinuousMap.id X := by
    ext1 x
    change m (e, x) = x
    simp [m]
  have r : M.comp ((ContinuousMap.id X).prodMk (ContinuousMap.const X e)) = ContinuousMap.id X := by
    ext1 x
    change m (x, e) = x
    by_cases h : x = e <;> simp [m, h]
  exact ⟨⟨{ hmul := M
            e := e
            hmul_e_e := by change m (e, e) = e; simp [m]
            eHmul := by rw [l]; exact HomotopyRel.refl _ _
            hmulE := by rw [r]; exact HomotopyRel.refl _ _ }⟩⟩

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CountableClosed
section _Consolidated_006

/-!
# Spaces in which every countable subset is closed

Every countable subspace is discrete, so an infinite compact set would
contain a closed infinite discrete subspace. Also every convergent sequence
is eventually constant. In a first countable space this would make every
point isolated.

The Lindelöf obstructions use a separate hypothesis, the existence of a
closed uncountable discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableClosed

variable {X : Type*}

/-- The countability obstruction for an uncountable space. -/
theorem notCountable [Uncountable X] : ¬Countable X :=
  not_countable_iff.mpr inferInstance

variable [TopologicalSpace X]

/-- An uncountable closed discrete subspace rules out the Lindelöf property. -/
theorem notLindelof (S : Set X) (hs : IsClosed S) [DiscreteTopology S] [Uncountable S] :
    ¬LindelofSpace X :=
  fun _ ↦ notCountable (X := S) (hs.isLindelof.countable inferInstance)

/-- The same obstruction rules out hereditary Lindelöfness. -/
theorem notHereditarilyLindelof (S : Set X) (hs : IsClosed S) [DiscreteTopology S]
    [Uncountable S] : ¬HereditarilyLindelofSpace X :=
  fun _ ↦ notLindelof S hs inferInstance

variable (hc : ∀ s : Set X, s.Countable → IsClosed s)
include hc

/-- A compact set cannot contain a countably infinite closed discrete subset. -/
theorem anticompact : AnticompactSpace X := by
  constructor
  intro K hk
  by_contra hi
  obtain ⟨D, hsub, hd, hinf⟩ := Set.Infinite.exists_subset_countable_infinite hi
  apply hinf
  apply (hk.of_isClosed_subset (hc D hd) hsub).finite
  exact isDiscrete_iff_forall_mem_exists_isClosed.mpr fun s hs ↦
    ⟨s, hc s (hd.mono hs), inter_eq_self_of_subset_left hs⟩

/-- Remove the values of the sequence other than the limit to obtain a neighbourhood. -/
theorem sequentiallyDiscrete : SequentiallyDiscreteSpace X := by
  constructor
  intro u x hu
  have ho := (hc (range u \ {x}) ((countable_range u).mono sdiff_subset)).isOpen_compl
  have hx : x ∈ (range u \ {x})ᶜ := fun h ↦ h.2 rfl
  filter_upwards [hu.eventually (ho.eventually_mem hx)] with n hn
  exact by_contra fun h ↦ hn ⟨mem_range_self n, h⟩

/-- An injective sequence cannot converge. -/
theorem noSequence : ¬HasNontrivialConvergentSequence X := by
  rintro ⟨u, x, hi, hu⟩
  have he := (sequentiallyDiscrete hc).eventually_eq_of_tendsto u x hu
  obtain ⟨n, hn⟩ := he.exists
  obtain ⟨m, hm, hnm⟩ := (he.and (eventually_gt_atTop n)).exists
  exact hnm.ne (hi (hn.trans hm.symm))

variable [Uncountable X]

/-- A countable union of compact sets would be countable. -/
theorem notSigmaCompact : ¬SigmaCompactSpace X := by
  intro h
  obtain ⟨K, hk, he⟩ := SigmaCompactSpace_iff_exists_compact_covering.mp h
  apply not_countable_univ (α := X)
  rw [← he]
  exact countable_iUnion fun n ↦ ((anticompact hc).finite_of_isCompact _ (hk n)).countable

/-- The entire space cannot be compact. -/
theorem notCompact : ¬CompactSpace X :=
  fun _ ↦ notSigmaCompact hc inferInstance

/-- Corson compact spaces are compact. -/
theorem notCorson : ¬CorsonCompactSpace X :=
  fun h ↦ notCompact hc h.out.1

/-- Dyadic spaces are compact. -/
theorem notDyadic : ¬DyadicSpace X :=
  fun h ↦ notCompact hc h.out.1

/-- A countable dense set would be closed and hence equal to the space. -/
theorem notSeparable : ¬SeparableSpace X := by
  intro h
  obtain ⟨D, hd, he⟩ := exists_countable_dense X
  exact not_countable_univ (α := X) (he.closure_eq ▸ (hc D hd).closure_eq.symm ▸ hd)

/-- In particular there is no countable basis. -/
theorem notSecondCountable : ¬SecondCountableTopology X :=
  fun _ ↦ notSeparable hc inferInstance

/-- Hereditary separability would imply separability of the entire space. -/
theorem notHereditarilySeparable : ¬HereditarilySeparableSpace X :=
  fun h ↦ notSeparable hc ((Homeomorph.separableSpace_iff (Homeomorph.Set.univ X)).mp (h.out univ))

variable (hd : ∀ x : X, ¬IsOpen ({x} : Set X))
include hd

/-- In a first countable space every singleton would be open. -/
theorem notFirstCountable : ¬FirstCountableTopology X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  apply hd x
  apply isClosed_compl_iff.mp
  apply IsSeqClosed.isClosed
  intro u y hu hy
  obtain ⟨n, hn⟩ := ((sequentiallyDiscrete hc).eventually_eq_of_tendsto u y hy).exists
  exact hn ▸ hu n

/-- Every metrizable space is first countable. -/
theorem notMetrizable : ¬MetrizableSpace X :=
  fun _ ↦ notFirstCountable hc hd inferInstance

/-- Complete metrizability implies metrizability. -/
theorem notCompletelyMetrizable : ¬IsCompletelyMetrizableSpace X :=
  fun _ ↦ notMetrizable hc hd inferInstance

/-- A σ-locally finite basis would give first countability. -/
theorem notSigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase X :=
  fun _ ↦ notFirstCountable hc hd inferInstance

end TopologyByExample.CountableClosed

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CountableCoherentDirected
section _Consolidated_007

/-!
# Countable coherent core-compact d-spaces are locally compact

In a countable space one can extract a sequence whose cluster points are all limits.
If such a sequence in a saturated set has no cluster point there, coherence makes its
cluster set directed. In a d-space that set has a greatest element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A sequence eventually in the smaller set has a cluster point in the larger one. -/
theorem WayBelowOpen.exists_mapClusterPt {V U : Set X} (h : WayBelowOpen V U)
    {s : ℕ → X} (hs : ∀ᶠ n in atTop, s n ∈ V) :
    ∃ x ∈ U, MapClusterPt x atTop s := by
  by_contra! hn
  let B := {W : Set X | IsOpen W ∧ ∀ᶠ n in atTop, s n ∉ W}
  have hc : U ⊆ ⋃₀ B := by
    intro x hx
    have hh := hn x hx
    rw [mapClusterPt_iff_frequently] at hh
    push Not at hh
    obtain ⟨N, hN, hmiss⟩ := hh
    obtain ⟨W, hw, ho, hxw⟩ := mem_nhds_iff.mp hN
    exact ⟨W, ⟨ho, hmiss.mono fun _ hn hmem ↦ hn (hw hmem)⟩, hxw⟩
  obtain ⟨F, hf, hfin, hcov⟩ := h.2 B (fun _ h ↦ h.1) hc
  have he : ∀ᶠ n in atTop, ∀ W ∈ F, s n ∉ W :=
    (eventually_all_finite hfin).mpr fun W hw ↦ (hf hw).2
  obtain ⟨i, hi, hi'⟩ := (hs.and he).exists
  obtain ⟨W, hw, hm⟩ := hcov hi
  exact hi' W hw hm

namespace CountableCoherentCore

/-- Thin a sequence so that every cluster point is a limit. At each stage either
the current sequence converges to the next point or we can avoid a neighbourhood. -/
theorem exists_subsequence_converging_at_cluster_points [Countable X] (s : ℕ → X) :
    ∃ φ : ℕ → ℕ, Tendsto φ atTop atTop ∧
      ∀ x, MapClusterPt x atTop (s ∘ φ) → Tendsto (s ∘ φ) atTop (𝓝 x) := by
  have : Nonempty X := ⟨s 0⟩
  obtain ⟨u, hu⟩ := exists_surjective_nat X
  let T := {φ : ℕ → ℕ // Tendsto φ atTop atTop}
  have step (i : ℕ) (φ : T) : ∃ ψ : T, range ψ.val ⊆ range φ.val ∧
      (Tendsto (s ∘ ψ.val) atTop (𝓝 (u i)) ∨
       ∃ W ∈ 𝓝 (u i), ∀ j, s (ψ.val j) ∉ W) := by
    by_cases ht : Tendsto (s ∘ φ.val) atTop (𝓝 (u i))
    · exact ⟨φ, subset_rfl, Or.inl ht⟩
    obtain ⟨N, hn, hf⟩ := not_tendsto_iff_exists_frequently_notMem.mp ht
    obtain ⟨f, ht, havoid⟩ := exists_seq_forall_of_frequently hf
    exact ⟨⟨φ.val ∘ f, φ.property.comp ht⟩, range_comp_subset_range f φ.val,
      Or.inr ⟨N, hn, havoid⟩⟩
  choose nextSet hsub hdec using step
  let seq : ℕ → T := Nat.rec ⟨id, tendsto_id⟩ nextSet
  have hmono : Antitone (fun i ↦ range (seq i).val) :=
    antitone_nat_of_succ_le fun i ↦ hsub i (seq i)
  have hbig (n : ℕ) : ∃ j, n ≤ (seq n).val j :=
    ((seq n).property.eventually (eventually_ge_atTop n)).exists
  choose j hj using hbig
  let φ := fun n ↦ (seq n).val (j n)
  have ht : Tendsto φ atTop atTop := tendsto_atTop_mono hj tendsto_id
  refine ⟨φ, ht, fun x hx ↦ ?_⟩
  obtain ⟨i, rfl⟩ := hu x
  have hr : ∀ᶠ n in atTop, φ n ∈ range (nextSet i (seq i)).val :=
    (eventually_ge_atTop (i + 1)).mono fun n hn ↦ hmono hn (mem_range_self _)
  rcases hdec i (seq i) with h | ⟨W, hw, havoid⟩
  · apply tendsto_def.mpr
    intro U hu
    obtain ⟨k, hk⟩ := eventually_atTop.mp (h.eventually (eventually_mem_set.mpr hu))
    obtain ⟨m, hm⟩ := ((finite_Iio k).image (nextSet i (seq i)).val).bddAbove
    filter_upwards [hr, ht.eventually (eventually_gt_atTop m)] with n hn hmn
    obtain ⟨l, hl⟩ := hn
    have hkl : k ≤ l := le_of_not_gt fun hlt ↦
      hmn.not_ge (hm (show φ n ∈ _ from ⟨l, hlt, hl⟩))
    exact (show s (φ n) ∈ U by rw [← hl]; exact hk l hkl)
  · obtain ⟨n, hmem, ⟨l, hl⟩⟩ := ((mapClusterPt_iff_frequently.mp hx W hw).and_eventually hr).exists
    exact (havoid l (by rw [hl]; exact hmem)).elim

/-- If a saturated set contains the sequence but misses all its cluster points,
coherence forces the cluster points to be directed provided they are limits. -/
private theorem directed_clusters [CoherentSpace X] {K : Set X} (hK : IsSaturated K)
    {s : ℕ → X} (hs : ∀ n, s n ∈ K)
    (hlim : ∀ p, MapClusterPt p atTop s → Tendsto s atTop (𝓝 p))
    (hmiss : ∀ p ∈ K, ¬ MapClusterPt p atTop s) :
    DirectedOn SpecLE {p | MapClusterPt p atTop s} := by
  intro x hx y hy
  let A := fun p ↦ saturation (insert p (range s))
  have hc : IsCompact (A x ∩ A y) := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation (hlim x hx).isCompact_insert_range) (isSaturated_saturation _)
    (IsCompact.saturation (hlim y hy).isCompact_insert_range) (isSaturated_saturation _)
  have hall (p : X) (i : ℕ) : s i ∈ A p := subset_saturation _ (Or.inr (mem_range_self i))
  obtain ⟨z, hz, hcl⟩ := hc.exists_mapClusterPt (f := atTop) (u := s)
    (tendsto_principal.mpr (Eventually.of_forall fun i ↦ ⟨hall x i, hall y i⟩))
  have above (p : X) (hp : z ∈ A p) : SpecLE p z := by
    obtain ⟨_, (rfl | ⟨i, rfl⟩), he⟩ := mem_saturation_iff.mp hp
    · exact he
    · exact (hmiss z (isSaturated_iff_forall_specLE.mp hK _ (hs i) z he) hcl).elim
  exact ⟨z, hcl, above x hz.1, above y hz.2⟩

/-- A nonempty family of open sets has compact intersection if the intersection is
way below every member, in a countable coherent d-space. -/
theorem isCompact_sInter_of_wayBelow [Countable X] [CoherentSpace X] [DSpace X]
    {B : Set (Set X)} (hne : B.Nonempty) (ho : ∀ O ∈ B, IsOpen O)
    (way : ∀ O ∈ B, WayBelowOpen (⋂₀ B) O) : IsCompact (⋂₀ B) := by
  obtain ⟨U, hu⟩ := hne
  let K := ⋂₀ B
  have hk : IsSaturated K := isSaturated_sInter fun O h ↦ IsOpen.isSaturated (ho O h)
  refine (Set.to_countable K).isLindelof.isCompact (IsCountablyCompact.of_seq_clusterPt ?_)
  intro s hs
  obtain ⟨f, hf, hfK⟩ := exists_seq_forall_of_frequently hs.frequently
  obtain ⟨φ, hφ, hlim⟩ := exists_subsequence_converging_at_cluster_points (s ∘ f)
  let t := (s ∘ f) ∘ φ
  have ht : ∀ n, t n ∈ K := fun n ↦ hfK (φ n)
  let D := {p | MapClusterPt p atTop t}
  have meet (O : Set X) (h : O ∈ B) : ∃ p ∈ O, p ∈ D :=
    (way O h).exists_mapClusterPt (Eventually.of_forall ht)
  by_contra! hbad
  have hmiss : ∀ p ∈ K, ¬ MapClusterPt p atTop t :=
    fun p hp h ↦ hbad p hp (h.of_comp (hf.comp hφ))
  obtain ⟨p, _, hp⟩ := meet U hu
  obtain ⟨q, hq, hqc⟩ := DSpace.exists_lub_and_mem_closure D ⟨p, hp⟩
    (directed_clusters hk ht hlim hmiss)
  have hd : IsClosed D := isClosed_setOfPred_clusterPt
  rw [hd.closure_eq] at hqc
  apply hmiss q _ hqc
  intro O hO
  obtain ⟨z, hz, hzd⟩ := meet O hO
  exact specLE_iff_forall_isOpen.mp (hq.1 z hzd) O (ho O hO) hz

/-- A countable coherent core-compact d-space is locally compact. -/
theorem locallyCompactSpace_of_dSpace [Countable X] [CoherentSpace X] [CoreCompactSpace X]
    [DSpace X] : LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho x hx
    let B := {O : Set X | IsOpen O ∧ WayBelowOpen V O}
    let K := ⋂₀ B
    have hvk : V ⊆ K := fun _ hy _ h ↦ h.2.1 hy
    have hku : K ⊆ U := fun _ hy ↦ hy U ⟨ho, hw⟩
    have way (O : Set X) (h : O ∈ B) : WayBelowOpen K O := by
      obtain ⟨W, hW, hvw, hwo⟩ := CoreCompactSpace.interpolate h.1 h.2
      exact WayBelowOpen.mono (fun _ hy ↦ hy W ⟨hW, hvw⟩) hwo subset_rfl
    exact ⟨K, mem_of_superset (hv.mem_nhds hxv) hvk, hku.trans hu,
      isCompact_sInter_of_wayBelow (B := B) ⟨U, ho, hw⟩ (fun _ h ↦ h.1) way⟩

/-- In particular every countable coherent core-compact T₁ space is locally compact. -/
theorem locallyCompactSpace_of_t1Space [Countable X] [CoherentSpace X] [CoreCompactSpace X]
    [T1Space X] : LocallyCompactSpace X := by
  have : DSpace X := dSpace_of_t1Space
  exact locallyCompactSpace_of_dSpace

end CountableCoherentCore

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CountableObstructions
section _Consolidated_008

/-!
# Compactness and closure when countable sets are closed

No countable set has an accumulation point. In particular any infinite
open set contains a countably infinite closed discrete subset D. The
open sets meeting D in at most one point cover the space, yet no finite
subfamily covers D. Thus no infinite open set is way below the whole space.

If no point is isolated, the complement of a singleton is a nonclosed
set whose countable subsets are all closed. This rules out countable
tightness and sequentiality.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableClosed

variable {X : Type*} [TopologicalSpace X] (hc : ∀ A : Set X, A.Countable → IsClosed A)

include hc

section Infinite

variable [Infinite X]

/-- A countably infinite set has no accumulation point. -/
theorem notLimitPointCompact : ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  obtain ⟨D, _, hd, hi⟩ := (infinite_univ (α := X)).exists_subset_countable_infinite
  obtain ⟨x, hx⟩ := h D hi
  have ho := (hc (D \ {x}) (hd.mono sdiff_subset)).isOpen_compl
  obtain ⟨y, ⟨hy, hyD⟩, hne⟩ := accPt_iff_nhds.mp hx _ (ho.mem_nhds (fun hh ↦ hh.2 rfl))
  exact hy ⟨hyD, hne⟩

/-- Countable compactness would give an accumulation point to every infinite set. -/
theorem notCountablyCompact : ¬CountablyCompactSpace X := by
  intro h
  refine notLimitPointCompact hc fun s hs ↦ ?_
  obtain ⟨x, _, hx⟩ := h.isCountablyCompact_univ.exists_accPt_of_infinite (subset_univ s) hs
  exact ⟨x, hx⟩

/-- Sequential compactness implies countable compactness. -/
theorem notSeqCompact : ¬SeqCompactSpace X :=
  fun _ ↦ notCountablyCompact hc inferInstance

end Infinite

variable [Nonempty X] (hd : ∀ x : X, ¬IsOpen ({x} : Set X))

include hd

/-- A compact neighbourhood would be finite and isolate its centre. -/
theorem notWeaklyLocallyCompact : ¬WeaklyLocallyCompactSpace X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  have : T1Space X := ⟨fun x ↦ hc _ (countable_singleton x)⟩
  exact hd x (isOpen_singleton_of_finite_mem_nhds x hx ((anticompact hc).finite_of_isCompact _ hk))

/-- In particular no basis of relatively compact neighbourhoods exists. -/
theorem notLocallyRelativelyCompact : ¬LocallyRelativelyCompactSpace X := by
  intro h
  apply notWeaklyLocallyCompact hc hd
  constructor
  intro x
  obtain ⟨K, hx, _, hk⟩ := locallyRelativelyCompactSpace_iff_closed.mp h x
  exact ⟨K, hk, hx⟩

/-- No nonempty open set can be way below the whole space. -/
theorem notCoreCompact : ¬CoreCompactSpace X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨V, ho, hx, hw⟩ := h.exists_wayBelowOpen univ isOpen_univ x trivial
  have : T1Space X := ⟨fun x ↦ hc _ (countable_singleton x)⟩
  have hi : V.Infinite :=
    fun hv ↦ hd x (isOpen_singleton_of_finite_mem_nhds x (ho.mem_nhds hx) hv)
  obtain ⟨D, hs, hd, hinf⟩ := hi.exists_subset_countable_infinite
  let C := {U : Set X | IsOpen U ∧ (U ∩ D).Subsingleton}
  have hcov : univ ⊆ ⋃₀ C := by
    intro y _
    refine mem_sUnion.mpr ⟨(D \ {y})ᶜ, ⟨(hc _ (hd.mono sdiff_subset)).isOpen_compl, ?_⟩,
      fun hy ↦ hy.2 rfl⟩
    exact subsingleton_of_forall_eq y fun z hz ↦
      by_contra fun hn ↦ hz.1 ⟨hz.2, hn⟩
  obtain ⟨F, hf, hfin, hsub⟩ := hw.2 C (fun _ hu ↦ hu.1) hcov
  apply hinf
  apply (hfin.biUnion (t := fun U ↦ U ∩ D) fun U hu ↦ (hf hu).2.finite).subset
  intro z hz
  obtain ⟨U, hu, hzU⟩ := mem_sUnion.mp (hsub (hs hz))
  exact mem_iUnion₂.mpr ⟨U, hu, hzU, hz⟩

/-- Countable tightness would make every set closed. -/
theorem notCountablyTight : ¬CountablyTightSpace X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  apply hd x
  apply isClosed_compl_iff.mp
  apply isClosed_of_closure_subset
  intro y hy
  obtain ⟨C, hs, hC, hyC⟩ := h.out _ y hy
  rw [(hc C hC).closure_eq] at hyC
  exact hs hyC

/-- The complement of a singleton is sequentially closed but not closed. -/
theorem notSequential : ¬SequentialSpace X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  apply hd x
  apply isClosed_compl_iff.mp
  apply IsSeqClosed.isClosed
  intro u y hu hy
  obtain ⟨n, hn⟩ := ((sequentiallyDiscrete hc).eventually_eq_of_tendsto u y hy).exists
  exact hn ▸ hu n

/-- The Fréchet–Urysohn property implies sequentiality. -/
theorem notFrechet : ¬FrechetUrysohnSpace X :=
  fun _ ↦ notSequential hc hd inferInstance

end TopologyByExample.CountableClosed

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.DiamondScatteredQuotient
section _Consolidated_009

/-!
# Collapsing one or two disjoint closed sets in a perfectly normal scattered space

Given a space `X` with disjoint closed nonempty subsets `A` and `B` that cannot be separated by a
clopen set:

* `CollapseOne X A` collapses `A` to a single point `CollapseOne.pt` and leaves `X \ A` untouched.
  If `X` is `T₁`, perfectly normal, zero-dimensional, and scattered, then `CollapseOne X A` is
  Hausdorff, perfectly normal, totally separated, scattered, and not zero-dimensional.
* `CollapseTwo X A B` collapses `A` to `CollapseTwo.ptA` and `B` to `CollapseTwo.ptB`, leaving
  `X \ (A ∪ B)` untouched. If `X` is `T₁`, perfectly normal, and scattered, then
  `CollapseTwo X A B` is Hausdorff, perfectly normal, scattered, and neither totally separated
  nor zero-dimensional.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.Conj3ScatteredNormalZD

section CollapseOne

variable {X : Type*}

/-- The carrier obtained by collapsing a subset `A` of `X` to a single point `pt`. -/
inductive CollapseOne (X : Type*) (A : Set X) : Type _
  /-- The collapsed point representing `A`. -/
  | pt : CollapseOne X A
  /-- A point outside `A`. -/
  | of : {x : X // x ∉ A} → CollapseOne X A

/-- The quotient projection collapsing `A` to `CollapseOne.pt`. -/
def collapseOneMap (A : Set X) (x : X) : CollapseOne X A := by
  classical
  exact if hx : x ∈ A then .pt else .of ⟨x, hx⟩

theorem collapseOneMap_eq_pt_iff {A : Set X} {x : X} :
    collapseOneMap A x = .pt ↔ x ∈ A := by
  classical
  unfold collapseOneMap
  split_ifs with hx <;> simp [hx]

theorem collapseOneMap_eq_of_iff {A : Set X} {x : X} {y : Subtype (fun z : X ↦ z ∉ A)} :
    collapseOneMap A x = .of y ↔ x = y.val := by
  classical
  unfold collapseOneMap
  split_ifs with hx
  · constructor
    · intro h; cases h
    · rintro rfl; exact (y.property hx).elim
  · constructor
    · intro h; cases h; rfl
    · rintro rfl; rfl

theorem collapseOneMap_preimage_pt (A : Set X) :
    collapseOneMap A ⁻¹' {.pt} = A := by
  ext x
  simp [collapseOneMap_eq_pt_iff]

theorem collapseOneMap_surjective {A : Set X} (hA : A.Nonempty) :
    Surjective (collapseOneMap A) := by
  rintro (⟨⟩ | ⟨x, hx⟩)
  · obtain ⟨a, ha⟩ := hA
    exact ⟨a, collapseOneMap_eq_pt_iff.2 ha⟩
  · exact ⟨x, collapseOneMap_eq_of_iff.2 rfl⟩

theorem preimage_image_collapseOneMap_of_subset {A U : Set X} (hAU : A ⊆ U) :
    collapseOneMap A ⁻¹' (collapseOneMap A '' U) = U := by
  ext x
  constructor
  · rintro ⟨y, hyU, hyx⟩
    by_cases hx : x ∈ A
    · exact hAU hx
    · have hy : y ∉ A := fun hyA ↦ hx (collapseOneMap_eq_pt_iff.1
        (hyx.symm.trans (collapseOneMap_eq_pt_iff.2 hyA)))
      have h1 : collapseOneMap A y = .of ⟨y, hy⟩ := collapseOneMap_eq_of_iff.2 rfl
      have h2 : collapseOneMap A x = .of ⟨x, hx⟩ := collapseOneMap_eq_of_iff.2 rfl
      rw [h1, h2] at hyx
      have hxy : y = x := congrArg Subtype.val (CollapseOne.of.inj hyx)
      exact hxy ▸ hyU
  · exact fun hx ↦ ⟨x, hx, rfl⟩

theorem preimage_image_collapseOneMap_of_disjoint {A U : Set X} (hAU : Disjoint U A) :
    collapseOneMap A ⁻¹' (collapseOneMap A '' U) = U := by
  ext x
  constructor
  · rintro ⟨y, hyU, hyx⟩
    have hy : y ∉ A := disjoint_left.1 hAU hyU
    have hx : x ∉ A := fun hxA ↦ hy (collapseOneMap_eq_pt_iff.1
      (hyx.trans (collapseOneMap_eq_pt_iff.2 hxA)))
    have h1 : collapseOneMap A y = .of ⟨y, hy⟩ := collapseOneMap_eq_of_iff.2 rfl
    have h2 : collapseOneMap A x = .of ⟨x, hx⟩ := collapseOneMap_eq_of_iff.2 rfl
    rw [h1, h2] at hyx
    have hxy : y = x := congrArg Subtype.val (CollapseOne.of.inj hyx)
    exact hxy ▸ hyU
  · exact fun hx ↦ ⟨x, hx, rfl⟩

theorem disjoint_image_collapseOneMap_of_disjoint {A U V : Set X}
    (hUV : Disjoint U V) (hVA : Disjoint V A) :
    Disjoint (collapseOneMap A '' U) (collapseOneMap A '' V) := by
  rw [Set.disjoint_left]
  rintro _ ⟨x, hxU, rfl⟩ ⟨y, hyV, hyx⟩
  have hx : x ∈ collapseOneMap A ⁻¹' (collapseOneMap A '' V) := ⟨y, hyV, hyx⟩
  rw [preimage_image_collapseOneMap_of_disjoint hVA] at hx
  exact Set.disjoint_left.1 hUV hxU hx

variable [TopologicalSpace X]

/-- The quotient topology on `CollapseOne X A`. -/
instance instTopologicalSpaceCollapseOne (A : Set X) : TopologicalSpace (CollapseOne X A) :=
  TopologicalSpace.coinduced (collapseOneMap A) inferInstance

theorem continuous_collapseOneMap (A : Set X) : Continuous (collapseOneMap A) :=
  continuous_coinduced_rng

theorem isOpen_collapseOne_iff {A : Set X} {U : Set (CollapseOne X A)} :
    IsOpen U ↔ IsOpen (collapseOneMap A ⁻¹' U) :=
  Iff.rfl

theorem isClosed_collapseOne_iff {A : Set X} {F : Set (CollapseOne X A)} :
    IsClosed F ↔ IsClosed (collapseOneMap A ⁻¹' F) := by
  rw [← isOpen_compl_iff, ← isOpen_compl_iff, isOpen_collapseOne_iff, preimage_compl]

theorem isOpen_image_collapseOneMap_of_subset {A U : Set X} (hU : IsOpen U) (hAU : A ⊆ U) :
    IsOpen (collapseOneMap A '' U) := by
  rw [isOpen_collapseOne_iff, preimage_image_collapseOneMap_of_subset hAU]
  exact hU

theorem isOpen_image_collapseOneMap_of_disjoint {A U : Set X} (hU : IsOpen U) (hAU : Disjoint U A) :
    IsOpen (collapseOneMap A '' U) := by
  rw [isOpen_collapseOne_iff, preimage_image_collapseOneMap_of_disjoint hAU]
  exact hU

theorem isClosed_image_collapseOneMap {A F : Set X} (hA : IsClosed A) (hF : IsClosed F) :
    IsClosed (collapseOneMap A '' F) := by
  rw [isClosed_collapseOne_iff]
  by_cases hFA : (F ∩ A).Nonempty
  · have heq : collapseOneMap A ⁻¹' (collapseOneMap A '' F) = F ∪ A := by
      ext x
      constructor
      · rintro ⟨y, hyF, hyx⟩
        by_cases hx : x ∈ A
        · exact Or.inr hx
        · have hy : y ∉ A := fun hyA ↦ hx (collapseOneMap_eq_pt_iff.1
            (hyx.symm.trans (collapseOneMap_eq_pt_iff.2 hyA)))
          have h1 : collapseOneMap A y = .of ⟨y, hy⟩ := collapseOneMap_eq_of_iff.2 rfl
          have h2 : collapseOneMap A x = .of ⟨x, hx⟩ := collapseOneMap_eq_of_iff.2 rfl
          rw [h1, h2] at hyx
          have hxy : y = x := congrArg Subtype.val (CollapseOne.of.inj hyx)
          exact Or.inl (hxy ▸ hyF)
      · rintro (hxF | hxA)
        · exact ⟨x, hxF, rfl⟩
        · obtain ⟨a, haF, haA⟩ := hFA
          exact ⟨a, haF, (collapseOneMap_eq_pt_iff.2 haA).trans
            (collapseOneMap_eq_pt_iff.2 hxA).symm⟩
    rw [heq]
    exact hF.union hA
  · rw [Set.not_nonempty_iff_eq_empty, ← disjoint_iff_inter_eq_empty] at hFA
    rw [preimage_image_collapseOneMap_of_disjoint hFA]
    exact hF

theorem t2Space_collapseOne [NormalSpace X] [T1Space X] {A : Set X}
    (hA : IsClosed A) (hAne : A.Nonempty) : T2Space (CollapseOne X A) := by
  refine ⟨fun u v huv ↦ ?_⟩
  rcases u with ⟨⟩ | ⟨x, hx⟩ <;> rcases v with ⟨⟩ | ⟨y, hy⟩
  · exact (huv rfl).elim
  · obtain ⟨U, V, hUo, hVo, hAU, hyV, hUV⟩ :=
      normal_separation hA isClosed_singleton (disjoint_singleton_right.2 hy)
    obtain ⟨a, ha⟩ := hAne
    exact ⟨collapseOneMap A '' U, collapseOneMap A '' V,
      isOpen_image_collapseOneMap_of_subset hUo hAU,
      isOpen_image_collapseOneMap_of_disjoint hVo (hUV.symm.mono_right hAU),
      ⟨a, hAU ha, collapseOneMap_eq_pt_iff.2 ha⟩,
      ⟨y, hyV rfl, collapseOneMap_eq_of_iff.2 rfl⟩,
      disjoint_image_collapseOneMap_of_disjoint hUV (hUV.symm.mono_right hAU)⟩
  · obtain ⟨U, V, hUo, hVo, hAU, hxV, hUV⟩ :=
      normal_separation hA isClosed_singleton (disjoint_singleton_right.2 hx)
    obtain ⟨a, ha⟩ := hAne
    exact ⟨collapseOneMap A '' V, collapseOneMap A '' U,
      isOpen_image_collapseOneMap_of_disjoint hVo (hUV.symm.mono_right hAU),
      isOpen_image_collapseOneMap_of_subset hUo hAU,
      ⟨x, hxV rfl, collapseOneMap_eq_of_iff.2 rfl⟩,
      ⟨a, hAU ha, collapseOneMap_eq_pt_iff.2 ha⟩,
      (disjoint_image_collapseOneMap_of_disjoint hUV (hUV.symm.mono_right hAU)).symm⟩
  · have hxy : x ≠ y := fun h ↦ huv (congrArg CollapseOne.of (Subtype.ext h))
    have hdisj : Disjoint ({x} : Set X) ({y} ∪ A) := by
      rw [disjoint_singleton_left]
      rintro (rfl | hxA)
      · exact hxy rfl
      · exact hx hxA
    obtain ⟨U, V, hUo, hVo, hxU, hyAV, hUV⟩ :=
      normal_separation isClosed_singleton (isClosed_singleton.union hA) hdisj
    have hUA : Disjoint U A := hUV.mono_right (subset_union_right.trans hyAV)
    have hVA' : Disjoint (V \ A) A := disjoint_sdiff_left
    refine ⟨collapseOneMap A '' U, collapseOneMap A '' (V \ A),
      isOpen_image_collapseOneMap_of_disjoint hUo hUA,
      isOpen_image_collapseOneMap_of_disjoint (hVo.sdiff hA) hVA',
      ⟨x, hxU rfl, collapseOneMap_eq_of_iff.2 rfl⟩,
      ⟨y, ⟨hyAV (Or.inl rfl), hy⟩, collapseOneMap_eq_of_iff.2 rfl⟩,
      disjoint_image_collapseOneMap_of_disjoint (hUV.mono_right sdiff_subset) hVA'⟩

theorem normalSpace_collapseOne [NormalSpace X] {A : Set X}
    (hA : IsClosed A) (hAne : A.Nonempty) : NormalSpace (CollapseOne X A) := by
  refine ⟨fun s t hs ht hst ↦ ?_⟩
  have hs' : IsClosed (collapseOneMap A ⁻¹' s) := isClosed_collapseOne_iff.1 hs
  have ht' : IsClosed (collapseOneMap A ⁻¹' t) := isClosed_collapseOne_iff.1 ht
  have hst' : Disjoint (collapseOneMap A ⁻¹' s) (collapseOneMap A ⁻¹' t) := hst.preimage _
  obtain ⟨U, V, hUo, hVo, hsU, htV, hUV⟩ := normal_separation hs' ht' hst'
  by_cases hns : (CollapseOne.pt : CollapseOne X A) ∈ s
  · have hAU : A ⊆ U := fun a ha ↦ hsU (by
      change collapseOneMap A a ∈ s
      rwa [collapseOneMap_eq_pt_iff.2 ha])
    have hVA : Disjoint V A := hUV.symm.mono_right hAU
    refine ⟨collapseOneMap A '' U, collapseOneMap A '' V,
      isOpen_image_collapseOneMap_of_subset hUo hAU,
      isOpen_image_collapseOneMap_of_disjoint hVo hVA, ?_, ?_,
      disjoint_image_collapseOneMap_of_disjoint hUV hVA⟩
    · intro y hy
      obtain ⟨x, rfl⟩ := collapseOneMap_surjective hAne y
      exact ⟨x, hsU hy, rfl⟩
    · intro y hy
      obtain ⟨x, rfl⟩ := collapseOneMap_surjective hAne y
      exact ⟨x, htV hy, rfl⟩
  · by_cases hnt : (CollapseOne.pt : CollapseOne X A) ∈ t
    · have hAV : A ⊆ V := fun a ha ↦ htV (by
        change collapseOneMap A a ∈ t
        rwa [collapseOneMap_eq_pt_iff.2 ha])
      have hUA : Disjoint U A := hUV.mono_right hAV
      refine ⟨collapseOneMap A '' U, collapseOneMap A '' V,
        isOpen_image_collapseOneMap_of_disjoint hUo hUA,
        isOpen_image_collapseOneMap_of_subset hVo hAV, ?_, ?_,
        (disjoint_image_collapseOneMap_of_disjoint hUV.symm hUA).symm⟩
      · intro y hy
        obtain ⟨x, rfl⟩ := collapseOneMap_surjective hAne y
        exact ⟨x, hsU hy, rfl⟩
      · intro y hy
        obtain ⟨x, rfl⟩ := collapseOneMap_surjective hAne y
        exact ⟨x, htV hy, rfl⟩
    · have hdisjA : Disjoint (collapseOneMap A ⁻¹' s) A := by
        rw [Set.disjoint_left]
        intro a haS haA
        have : CollapseOne.pt ∈ s := collapseOneMap_eq_pt_iff.2 haA ▸ haS
        exact hns this
      have hdisjB : Disjoint (collapseOneMap A ⁻¹' t) A := by
        rw [Set.disjoint_left]
        intro a haT haA
        have : CollapseOne.pt ∈ t := collapseOneMap_eq_pt_iff.2 haA ▸ haT
        exact hnt this
      refine ⟨collapseOneMap A '' (U \ A), collapseOneMap A '' (V \ A),
        isOpen_image_collapseOneMap_of_disjoint (hUo.sdiff hA) disjoint_sdiff_left,
        isOpen_image_collapseOneMap_of_disjoint (hVo.sdiff hA) disjoint_sdiff_left, ?_, ?_,
        disjoint_image_collapseOneMap_of_disjoint
          (hUV.mono sdiff_subset sdiff_subset) disjoint_sdiff_left⟩
      · intro y hy
        obtain ⟨x, rfl⟩ := collapseOneMap_surjective hAne y
        exact ⟨x, ⟨hsU hy, disjoint_left.1 hdisjA hy⟩, rfl⟩
      · intro y hy
        obtain ⟨x, rfl⟩ := collapseOneMap_surjective hAne y
        exact ⟨x, ⟨htV hy, disjoint_left.1 hdisjB hy⟩, rfl⟩

theorem perfectlyNormalSpace_collapseOne [PerfectlyNormalSpace X] {A : Set X}
    (hA : IsClosed A) (hAne : A.Nonempty) : PerfectlyNormalSpace (CollapseOne X A) := by
  have : NormalSpace (CollapseOne X A) := normalSpace_collapseOne hA hAne
  refine ⟨fun F hF ↦ ?_⟩
  have hF' : IsClosed (collapseOneMap A ⁻¹' F) := isClosed_collapseOne_iff.1 hF
  obtain ⟨U, hUo, hUeq⟩ := isGδ_iff_eq_iInter_nat.1 hF'.isGδ
  by_cases hnF : (CollapseOne.pt : CollapseOne X A) ∈ F
  · have hAF : A ⊆ collapseOneMap A ⁻¹' F := fun a ha ↦ by
      change collapseOneMap A a ∈ F
      rwa [collapseOneMap_eq_pt_iff.2 ha]
    have hAU : ∀ n, A ⊆ U n := fun n ↦ hAF.trans (hUeq.symm ▸ iInter_subset U n)
    have hFeq : F = ⋂ n, collapseOneMap A '' U n := by
      ext y
      obtain ⟨x, rfl⟩ := collapseOneMap_surjective hAne y
      simp only [mem_iInter]
      constructor
      · intro hx n
        exact ⟨x, (hUeq.symm ▸ iInter_subset U n) hx, rfl⟩
      · intro hx
        have hx' : x ∈ ⋂ n, U n := mem_iInter.2 fun n ↦ by
          have hmem : x ∈ collapseOneMap A ⁻¹' (collapseOneMap A '' U n) := hx n
          rwa [preimage_image_collapseOneMap_of_subset (hAU n)] at hmem
        have : x ∈ collapseOneMap A ⁻¹' F := hUeq.symm ▸ hx'
        exact this
    rw [hFeq]
    exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_image_collapseOneMap_of_subset (hUo n) (hAU n)
  · have hdisj : Disjoint (collapseOneMap A ⁻¹' F) A := by
      rw [Set.disjoint_left]
      intro a haF haA
      have : CollapseOne.pt ∈ F := collapseOneMap_eq_pt_iff.2 haA ▸ haF
      exact hnF this
    obtain ⟨G, H, hGo, _, hFG, hAH, hGH⟩ := normal_separation hF' hA hdisj
    have hGA : Disjoint G A := hGH.mono_right hAH
    have hFeq : F = ⋂ n, collapseOneMap A '' (U n ∩ G) := by
      ext y
      obtain ⟨x, rfl⟩ := collapseOneMap_surjective hAne y
      simp only [mem_iInter]
      constructor
      · intro hx n
        exact ⟨x, ⟨(hUeq.symm ▸ iInter_subset U n) hx, hFG hx⟩, rfl⟩
      · intro hx
        have hx' : x ∈ ⋂ n, U n := mem_iInter.2 fun n ↦ by
          have hmem : x ∈ collapseOneMap A ⁻¹' (collapseOneMap A '' (U n ∩ G)) := hx n
          rw [preimage_image_collapseOneMap_of_disjoint (hGA.mono_left inter_subset_right)] at hmem
          exact hmem.1
        have : x ∈ collapseOneMap A ⁻¹' F := hUeq.symm ▸ hx'
        exact this
    rw [hFeq]
    exact IsGδ.iInter_of_isOpen fun n ↦
      isOpen_image_collapseOneMap_of_disjoint ((hUo n).inter hGo)
        (hGA.mono_left inter_subset_right)

theorem scatteredSpace_collapseOne [ScatteredSpace X] {A : Set X} (hA : IsClosed A) :
    ScatteredSpace (CollapseOne X A) := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hS ↦ ?_
  by_cases hother : ∃ y : {x : X // x ∉ A}, (CollapseOne.of y : CollapseOne X A) ∈ S
  · let T : Set X := {x : X | ∃ hx : x ∉ A, (CollapseOne.of ⟨x, hx⟩ : CollapseOne X A) ∈ S}
    have hTne : T.Nonempty := by
      obtain ⟨⟨x, hx⟩, hxS⟩ := hother
      exact ⟨x, hx, hxS⟩
    obtain ⟨x, ⟨hxA, hxS⟩, W, hWnhds, hWT⟩ := ScatteredSpace.exists_isolated hTne
    obtain ⟨U, hUW, hUo, hxU⟩ := mem_nhds_iff.1 hWnhds
    let U' : Set X := U \ A
    have hU'o : IsOpen (collapseOneMap A '' U') :=
      isOpen_image_collapseOneMap_of_disjoint (hUo.sdiff hA) disjoint_sdiff_left
    have hxU' : (CollapseOne.of ⟨x, hxA⟩ : CollapseOne X A) ∈ collapseOneMap A '' U' :=
      ⟨x, ⟨hxU, hxA⟩, collapseOneMap_eq_of_iff.2 rfl⟩
    refine ⟨CollapseOne.of ⟨x, hxA⟩, hxS, collapseOneMap A '' U', hU'o.mem_nhds hxU', ?_⟩
    rintro z ⟨⟨w, ⟨hwU, hwA⟩, rfl⟩, hzS⟩
    have hwsome : collapseOneMap A w = .of ⟨w, hwA⟩ := collapseOneMap_eq_of_iff.2 rfl
    rw [hwsome] at hzS ⊢
    have hwT : w ∈ T := ⟨hwA, hzS⟩
    have hwx : w = x := mem_singleton_iff.1 (hWT ⟨hUW hwU, hwT⟩)
    exact congrArg CollapseOne.of (Subtype.ext hwx)
  · push Not at hother
    have hpt : (CollapseOne.pt : CollapseOne X A) ∈ S := by
      obtain ⟨z, hzS⟩ := hS
      rcases z with ⟨⟩ | y
      · exact hzS
      · exact (hother y hzS).elim
    refine ⟨.pt, hpt, univ, Filter.univ_mem, fun z hz ↦ ?_⟩
    rcases z with ⟨⟩ | y
    · rfl
    · exact (hother y hz.2).elim

theorem totallySeparatedSpace_collapseOne [ZeroDimensionalSpace X] [T1Space X] {A : Set X}
    (hA : IsClosed A) : TotallySeparatedSpace (CollapseOne X A) := by
  refine ⟨fun u _ v _ huv ↦ ?_⟩
  have sep_of : ∀ (x : {z : X // z ∉ A}) (w : CollapseOne X A), CollapseOne.of x ≠ w →
      ∃ U V : Set (CollapseOne X A), IsOpen U ∧ IsOpen V ∧
        CollapseOne.of x ∈ U ∧ w ∈ V ∧ univ ⊆ U ∪ V ∧ Disjoint U V := by
    intro ⟨x, hxA⟩ w hxw
    let K : Set X := A ∪ collapseOneMap A ⁻¹' {w}
    have hKcl : IsClosed K := by
      refine hA.union ?_
      rcases w with ⟨⟩ | ⟨y, hyA⟩
      · rw [collapseOneMap_preimage_pt]; exact hA
      · have heq : collapseOneMap A ⁻¹' {CollapseOne.of ⟨y, hyA⟩} = {y} := by
          ext z; simp [collapseOneMap_eq_of_iff]
        rw [heq]; exact isClosed_singleton
    have hxK : x ∉ K := by
      rintro (hx | hxw')
      · exact hxA hx
      · have h1 : collapseOneMap A x = .of ⟨x, hxA⟩ := collapseOneMap_eq_of_iff.2 rfl
        exact hxw (h1.symm.trans (mem_singleton_iff.1 hxw'))
    obtain ⟨C, ⟨hCclop, hxC⟩, hCK⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.1 ‹_› x).mem_iff.1
        (hKcl.isOpen_compl.mem_nhds hxK)
    have hCA : Disjoint C A := by
      rw [Set.disjoint_left]
      intro z hzC hzA
      exact hCK hzC (Or.inl hzA)
    let U : Set (CollapseOne X A) := collapseOneMap A '' C
    have hUo : IsOpen U := isOpen_image_collapseOneMap_of_disjoint hCclop.isOpen hCA
    have hUc : IsClosed U := isClosed_image_collapseOneMap hA hCclop.isClosed
    have hxU : CollapseOne.of ⟨x, hxA⟩ ∈ U := ⟨x, hxC, collapseOneMap_eq_of_iff.2 rfl⟩
    have hwU : w ∉ U := by
      rintro ⟨z, hzC, rfl⟩
      exact hCK hzC (Or.inr rfl)
    exact ⟨U, Uᶜ, hUo, hUc.isOpen_compl, hxU, hwU, (union_compl_self U).symm.subset,
      disjoint_compl_right⟩
  rcases u with ⟨⟩ | x
  · rcases v with ⟨⟩ | y
    · exact (huv rfl).elim
    · obtain ⟨U, V, hUo, hVo, hyU, hnV, hcov, hdisj⟩ := sep_of y .pt huv.symm
      exact ⟨V, U, hVo, hUo, hnV, hyU, union_comm U V ▸ hcov, hdisj.symm⟩
  · exact sep_of x v huv

theorem not_zeroDimensionalSpace_collapseOne {A B : Set X}
    (hB : IsClosed B) (hAB : Disjoint A B)
    (hno : ¬ ∃ C : Set X, IsClopen C ∧ A ⊆ C ∧ Disjoint C B) :
    ¬ ZeroDimensionalSpace (CollapseOne X A) := by
  intro hzd
  let W : Set (CollapseOne X A) := (collapseOneMap A '' B)ᶜ
  have hWo : IsOpen W := by
    rw [isOpen_collapseOne_iff, preimage_compl, preimage_image_collapseOneMap_of_disjoint hAB.symm]
    exact hB.isOpen_compl
  have hnW : (CollapseOne.pt : CollapseOne X A) ∈ W := by
    rintro ⟨b, hbB, hbn⟩
    exact Set.disjoint_left.1 hAB (collapseOneMap_eq_pt_iff.1 hbn) hbB
  obtain ⟨K, ⟨hKclop, hnK⟩, hKW⟩ :=
    (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.1 hzd .pt).mem_iff.1 (hWo.mem_nhds hnW)
  apply hno
  refine ⟨collapseOneMap A ⁻¹' K,
    ⟨hKclop.isClosed.preimage (continuous_collapseOneMap A),
      hKclop.isOpen.preimage (continuous_collapseOneMap A)⟩, ?_, ?_⟩
  · intro a ha
    change collapseOneMap A a ∈ K
    rwa [collapseOneMap_eq_pt_iff.2 ha]
  · rw [Set.disjoint_left]
    intro b hbK hbB
    exact hKW hbK ⟨b, hbB, rfl⟩

end CollapseOne

section CollapseTwo

variable {X : Type*}

/-- The carrier obtained by collapsing two disjoint subsets `A` and `B` of `X` to two distinct
points `ptA` and `ptB`. -/
inductive CollapseTwo (X : Type*) (A B : Set X) : Type _
  /-- The collapsed point representing `A`. -/
  | ptA : CollapseTwo X A B
  /-- The collapsed point representing `B`. -/
  | ptB : CollapseTwo X A B
  /-- A point outside `A ∪ B`. -/
  | of : {x : X // x ∉ A ∧ x ∉ B} → CollapseTwo X A B

/-- The quotient projection collapsing `A` to `ptA` and `B` to `ptB`. -/
def collapseTwoMap (A B : Set X) (x : X) : CollapseTwo X A B := by
  classical
  exact if hxA : x ∈ A then .ptA
    else if hxB : x ∈ B then .ptB
    else .of ⟨x, hxA, hxB⟩

theorem collapseTwoMap_eq_ptA_iff {A B : Set X} {x : X} :
    collapseTwoMap A B x = .ptA ↔ x ∈ A := by
  classical
  unfold collapseTwoMap
  split_ifs with hxA hxB <;> simp [hxA]

theorem collapseTwoMap_eq_ptB_iff {A B : Set X} (hAB : Disjoint A B) {x : X} :
    collapseTwoMap A B x = .ptB ↔ x ∈ B := by
  classical
  unfold collapseTwoMap
  split_ifs with hxA hxB
  · simp [Set.disjoint_left.1 hAB hxA]
  · simp [hxB]
  · simp [hxB]

theorem collapseTwoMap_eq_of_iff {A B : Set X} {x : X}
    {y : Subtype (fun z : X ↦ z ∉ A ∧ z ∉ B)} :
    collapseTwoMap A B x = .of y ↔ x = y.val := by
  classical
  unfold collapseTwoMap
  split_ifs with hxA hxB
  · constructor
    · intro h; cases h
    · rintro rfl; exact (y.property.1 hxA).elim
  · constructor
    · intro h; cases h
    · rintro rfl; exact (y.property.2 hxB).elim
  · constructor
    · intro h; cases h; rfl
    · rintro rfl; rfl

theorem collapseTwoMap_surjective {A B : Set X}
    (hAB : Disjoint A B) (hAne : A.Nonempty) (hBne : B.Nonempty) :
    Surjective (collapseTwoMap A B) := by
  rintro (⟨⟩ | ⟨⟩ | ⟨x, hx⟩)
  · obtain ⟨a, ha⟩ := hAne
    exact ⟨a, collapseTwoMap_eq_ptA_iff.2 ha⟩
  · obtain ⟨b, hb⟩ := hBne
    exact ⟨b, (collapseTwoMap_eq_ptB_iff hAB).2 hb⟩
  · exact ⟨x, collapseTwoMap_eq_of_iff.2 rfl⟩

theorem preimage_image_collapseTwoMap_of_saturated {A B U : Set X} (hAB : Disjoint A B)
    (hA : A ⊆ U ∨ Disjoint U A) (hB : B ⊆ U ∨ Disjoint U B) :
    collapseTwoMap A B ⁻¹' (collapseTwoMap A B '' U) = U := by
  ext x
  constructor
  · rintro ⟨y, hyU, hyx⟩
    by_cases hxA : x ∈ A
    · have hyA : y ∈ A := collapseTwoMap_eq_ptA_iff.1
        (hyx.trans (collapseTwoMap_eq_ptA_iff.2 hxA))
      rcases hA with hAU | hUA
      · exact hAU hxA
      · exact (Set.disjoint_left.1 hUA hyU hyA).elim
    · by_cases hxB : x ∈ B
      · have hyB : y ∈ B := (collapseTwoMap_eq_ptB_iff hAB).1
          (hyx.trans ((collapseTwoMap_eq_ptB_iff hAB).2 hxB))
        rcases hB with hBU | hUB
        · exact hBU hxB
        · exact (Set.disjoint_left.1 hUB hyU hyB).elim
      · have hyA : y ∉ A := fun hyA ↦ hxA (collapseTwoMap_eq_ptA_iff.1
          (hyx.symm.trans (collapseTwoMap_eq_ptA_iff.2 hyA)))
        have hyB : y ∉ B := fun hyB ↦ hxB ((collapseTwoMap_eq_ptB_iff hAB).1
          (hyx.symm.trans ((collapseTwoMap_eq_ptB_iff hAB).2 hyB)))
        have h1 : collapseTwoMap A B y = .of ⟨y, hyA, hyB⟩ := collapseTwoMap_eq_of_iff.2 rfl
        have h2 : collapseTwoMap A B x = .of ⟨x, hxA, hxB⟩ := collapseTwoMap_eq_of_iff.2 rfl
        rw [h1, h2] at hyx
        have hxy : y = x := congrArg Subtype.val (CollapseTwo.of.inj hyx)
        exact hxy ▸ hyU
  · exact fun hx ↦ ⟨x, hx, rfl⟩

theorem disjoint_image_collapseTwoMap_of_saturated {A B U V : Set X} (hAB : Disjoint A B)
    (hUV : Disjoint U V) (hVA : A ⊆ V ∨ Disjoint V A) (hVB : B ⊆ V ∨ Disjoint V B) :
    Disjoint (collapseTwoMap A B '' U) (collapseTwoMap A B '' V) := by
  rw [Set.disjoint_left]
  rintro _ ⟨x, hxU, rfl⟩ ⟨y, hyV, hyx⟩
  have hx : x ∈ collapseTwoMap A B ⁻¹' (collapseTwoMap A B '' V) := ⟨y, hyV, hyx⟩
  rw [preimage_image_collapseTwoMap_of_saturated hAB hVA hVB] at hx
  exact Set.disjoint_left.1 hUV hxU hx

variable [TopologicalSpace X]

/-- The quotient topology on `CollapseTwo X A B`. -/
instance instTopologicalSpaceCollapseTwo (A B : Set X) : TopologicalSpace (CollapseTwo X A B) :=
  TopologicalSpace.coinduced (collapseTwoMap A B) inferInstance

theorem continuous_collapseTwoMap (A B : Set X) : Continuous (collapseTwoMap A B) :=
  continuous_coinduced_rng

theorem isOpen_collapseTwo_iff {A B : Set X} {U : Set (CollapseTwo X A B)} :
    IsOpen U ↔ IsOpen (collapseTwoMap A B ⁻¹' U) :=
  Iff.rfl

theorem isClosed_collapseTwo_iff {A B : Set X} {F : Set (CollapseTwo X A B)} :
    IsClosed F ↔ IsClosed (collapseTwoMap A B ⁻¹' F) := by
  rw [← isOpen_compl_iff, ← isOpen_compl_iff, isOpen_collapseTwo_iff, preimage_compl]

theorem isOpen_image_collapseTwoMap_of_saturated {A B U : Set X} (hAB : Disjoint A B)
    (hUo : IsOpen U) (hA : A ⊆ U ∨ Disjoint U A) (hB : B ⊆ U ∨ Disjoint U B) :
    IsOpen (collapseTwoMap A B '' U) := by
  rw [isOpen_collapseTwo_iff, preimage_image_collapseTwoMap_of_saturated hAB hA hB]
  exact hUo

theorem t2Space_collapseTwo [NormalSpace X] [T1Space X] {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B)
    (hAne : A.Nonempty) (hBne : B.Nonempty) : T2Space (CollapseTwo X A B) := by
  classical
  refine ⟨fun u v huv ↦ ?_⟩
  let fiber : CollapseTwo X A B → Set X := fun w ↦ collapseTwoMap A B ⁻¹' {w}
  have hfiber_closed : ∀ w, IsClosed (fiber w) := fun w ↦ by
    rcases w with ⟨⟩ | ⟨⟩ | ⟨x, hxA, hxB⟩
    · have : fiber .ptA = A := by ext z; simp [fiber, collapseTwoMap_eq_ptA_iff]
      rw [this]; exact hA
    · have : fiber .ptB = B := by ext z; simp [fiber, collapseTwoMap_eq_ptB_iff hAB]
      rw [this]; exact hB
    · have : fiber (.of ⟨x, hxA, hxB⟩) = {x} := by
        ext z; simp [fiber, collapseTwoMap_eq_of_iff]
      rw [this]; exact isClosed_singleton
  have hfiber_ne : ∀ w, (fiber w).Nonempty := fun w ↦ by
    obtain ⟨x, rfl⟩ := collapseTwoMap_surjective hAB hAne hBne w
    exact ⟨x, rfl⟩
  let extra : Set X :=
    (if u ≠ .ptA ∧ v ≠ .ptA then A else ∅) ∪
    (if u ≠ .ptB ∧ v ≠ .ptB then B else ∅)
  have hextra_cl : IsClosed extra := by
    refine IsClosed.union ?_ ?_
    · split_ifs <;> [exact hA; exact isClosed_empty]
    · split_ifs <;> [exact hB; exact isClosed_empty]
  have hdisj : Disjoint (fiber u) (fiber v ∪ extra) := by
    rw [Set.disjoint_left]
    intro x hxu hxve
    rcases hxve with hxv | (hxA | hxB)
    · exact huv ((mem_singleton_iff.1 hxu).symm.trans (mem_singleton_iff.1 hxv))
    · split_ifs at hxA with h
      · exact h.1 ((mem_singleton_iff.1 hxu).symm.trans (collapseTwoMap_eq_ptA_iff.2 hxA))
      · exact hxA
    · split_ifs at hxB with h
      · exact h.1 ((mem_singleton_iff.1 hxu).symm.trans ((collapseTwoMap_eq_ptB_iff hAB).2 hxB))
      · exact hxB
  obtain ⟨U, V, hUo, hVo, huU, hvV, hUV⟩ :=
    normal_separation (hfiber_closed u) ((hfiber_closed v).union hextra_cl) hdisj
  let V' : Set X := V \ extra
  have hV'o : IsOpen V' := hVo.sdiff hextra_cl
  have hvV' : fiber v ⊆ V' := fun x hxv ↦ ⟨hvV (Or.inl hxv), by
    rintro (hxA | hxB)
    · split_ifs at hxA with h
      · exact h.2 ((mem_singleton_iff.1 hxv).symm.trans (collapseTwoMap_eq_ptA_iff.2 hxA))
      · exact hxA
    · split_ifs at hxB with h
      · exact h.2 ((mem_singleton_iff.1 hxv).symm.trans ((collapseTwoMap_eq_ptB_iff hAB).2 hxB))
      · exact hxB⟩
  have hU_satA : A ⊆ U ∨ Disjoint U A := by
    by_cases huf : u = .ptA
    · left; intro a ha; apply huU; change collapseTwoMap A B a = u
      rw [huf, collapseTwoMap_eq_ptA_iff.2 ha]
    · right
      by_cases hvf : v = .ptA
      · exact hUV.mono_right (fun a ha ↦ hvV (Or.inl (by
          change collapseTwoMap A B a = v; rw [hvf, collapseTwoMap_eq_ptA_iff.2 ha])))
      · exact hUV.mono_right (fun a ha ↦ hvV (Or.inr (Or.inl (by simp [huf, hvf, ha]))))
  have hU_satB : B ⊆ U ∨ Disjoint U B := by
    by_cases hut : u = .ptB
    · left; intro b hb; apply huU; change collapseTwoMap A B b = u
      rw [hut, (collapseTwoMap_eq_ptB_iff hAB).2 hb]
    · right
      by_cases hvt : v = .ptB
      · exact hUV.mono_right (fun b hb ↦ hvV (Or.inl (by
          change collapseTwoMap A B b = v; rw [hvt, (collapseTwoMap_eq_ptB_iff hAB).2 hb])))
      · exact hUV.mono_right (fun b hb ↦ hvV (Or.inr (Or.inr (by simp [hut, hvt, hb]))))
  have hV'_satA : A ⊆ V' ∨ Disjoint V' A := by
    by_cases hvf : v = .ptA
    · left; intro a ha; apply hvV'; change collapseTwoMap A B a = v
      rw [hvf, collapseTwoMap_eq_ptA_iff.2 ha]
    · right
      by_cases huf : u = .ptA
      · exact (hUV.mono_right sdiff_subset).symm.mono_right (fun a ha ↦ huU (by
          change collapseTwoMap A B a = u; rw [huf, collapseTwoMap_eq_ptA_iff.2 ha]))
      · rw [Set.disjoint_left]
        intro a haV' haA
        exact haV'.2 (Or.inl (by simp [huf, hvf, haA]))
  have hV'_satB : B ⊆ V' ∨ Disjoint V' B := by
    by_cases hvt : v = .ptB
    · left; intro b hb; apply hvV'; change collapseTwoMap A B b = v
      rw [hvt, (collapseTwoMap_eq_ptB_iff hAB).2 hb]
    · right
      by_cases hut : u = .ptB
      · exact (hUV.mono_right sdiff_subset).symm.mono_right (fun b hb ↦ huU (by
          change collapseTwoMap A B b = u; rw [hut, (collapseTwoMap_eq_ptB_iff hAB).2 hb]))
      · rw [Set.disjoint_left]
        intro b hbV' hbB
        exact hbV'.2 (Or.inr (by simp [hut, hvt, hbB]))
  obtain ⟨xu, hxu⟩ := hfiber_ne u
  obtain ⟨xv, hxv⟩ := hfiber_ne v
  exact ⟨collapseTwoMap A B '' U, collapseTwoMap A B '' V',
    isOpen_image_collapseTwoMap_of_saturated hAB hUo hU_satA hU_satB,
    isOpen_image_collapseTwoMap_of_saturated hAB hV'o hV'_satA hV'_satB,
    ⟨xu, huU hxu, hxu⟩, ⟨xv, hvV' hxv, hxv⟩,
    disjoint_image_collapseTwoMap_of_saturated hAB (hUV.mono_right sdiff_subset) hV'_satA hV'_satB⟩

theorem normalSpace_collapseTwo [NormalSpace X] {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B)
    (hAne : A.Nonempty) (hBne : B.Nonempty) : NormalSpace (CollapseTwo X A B) := by
  classical
  refine ⟨fun s t hs ht hst ↦ ?_⟩
  have hs' : IsClosed (collapseTwoMap A B ⁻¹' s) := isClosed_collapseTwo_iff.1 hs
  have ht' : IsClosed (collapseTwoMap A B ⁻¹' t) := isClosed_collapseTwo_iff.1 ht
  let extra : Set X :=
    (if (CollapseTwo.ptA : CollapseTwo X A B) ∉ s ∧ CollapseTwo.ptA ∉ t then A else ∅) ∪
    (if (CollapseTwo.ptB : CollapseTwo X A B) ∉ s ∧ CollapseTwo.ptB ∉ t then B else ∅)
  have hextra_cl : IsClosed extra := by
    refine IsClosed.union ?_ ?_
    · split_ifs <;> [exact hA; exact isClosed_empty]
    · split_ifs <;> [exact hB; exact isClosed_empty]
  have hdisj : Disjoint (collapseTwoMap A B ⁻¹' s) (collapseTwoMap A B ⁻¹' t ∪ extra) := by
    rw [Set.disjoint_left]
    intro x hxs hxte
    rcases hxte with hxt | (hxA | hxB)
    · exact Set.disjoint_left.1 hst hxs hxt
    · split_ifs at hxA with h
      · have : CollapseTwo.ptA ∈ s := collapseTwoMap_eq_ptA_iff.2 hxA ▸ hxs
        exact h.1 this
      · exact hxA
    · split_ifs at hxB with h
      · have : CollapseTwo.ptB ∈ s := (collapseTwoMap_eq_ptB_iff hAB).2 hxB ▸ hxs
        exact h.1 this
      · exact hxB
  obtain ⟨U, V, hUo, hVo, hsU, htV, hUV⟩ :=
    normal_separation hs' (ht'.union hextra_cl) hdisj
  let V' : Set X := V \ extra
  have hV'o : IsOpen V' := hVo.sdiff hextra_cl
  have htV' : collapseTwoMap A B ⁻¹' t ⊆ V' := fun x hxt ↦ ⟨htV (Or.inl hxt), by
    rintro (hxA | hxB)
    · split_ifs at hxA with h
      · have : CollapseTwo.ptA ∈ t := collapseTwoMap_eq_ptA_iff.2 hxA ▸ hxt
        exact h.2 this
      · exact hxA
    · split_ifs at hxB with h
      · have : CollapseTwo.ptB ∈ t := (collapseTwoMap_eq_ptB_iff hAB).2 hxB ▸ hxt
        exact h.2 this
      · exact hxB⟩
  have hU_satA : A ⊆ U ∨ Disjoint U A := by
    by_cases hfs : (CollapseTwo.ptA : CollapseTwo X A B) ∈ s
    · left; intro a ha; exact hsU (by
        change collapseTwoMap A B a ∈ s; rwa [collapseTwoMap_eq_ptA_iff.2 ha])
    · right
      by_cases hft : (CollapseTwo.ptA : CollapseTwo X A B) ∈ t
      · exact hUV.mono_right (fun a ha ↦ htV (Or.inl (by
          change collapseTwoMap A B a ∈ t; rwa [collapseTwoMap_eq_ptA_iff.2 ha])))
      · exact hUV.mono_right (fun a ha ↦ htV (Or.inr (Or.inl (by simp [hfs, hft, ha]))))
  have hU_satB : B ⊆ U ∨ Disjoint U B := by
    by_cases hts : (CollapseTwo.ptB : CollapseTwo X A B) ∈ s
    · left; intro b hb; exact hsU (by
        change collapseTwoMap A B b ∈ s; rwa [(collapseTwoMap_eq_ptB_iff hAB).2 hb])
    · right
      by_cases htt : (CollapseTwo.ptB : CollapseTwo X A B) ∈ t
      · exact hUV.mono_right (fun b hb ↦ htV (Or.inl (by
          change collapseTwoMap A B b ∈ t; rwa [(collapseTwoMap_eq_ptB_iff hAB).2 hb])))
      · exact hUV.mono_right (fun b hb ↦ htV (Or.inr (Or.inr (by simp [hts, htt, hb]))))
  have hV'_satA : A ⊆ V' ∨ Disjoint V' A := by
    by_cases hft : (CollapseTwo.ptA : CollapseTwo X A B) ∈ t
    · left; intro a ha; exact htV' (by
        change collapseTwoMap A B a ∈ t; rwa [collapseTwoMap_eq_ptA_iff.2 ha])
    · right
      by_cases hfs : (CollapseTwo.ptA : CollapseTwo X A B) ∈ s
      · exact (hUV.mono_right sdiff_subset).symm.mono_right (fun a ha ↦ hsU (by
          change collapseTwoMap A B a ∈ s; rwa [collapseTwoMap_eq_ptA_iff.2 ha]))
      · rw [Set.disjoint_left]
        intro a haV' haA
        exact haV'.2 (Or.inl (by simp [hfs, hft, haA]))
  have hV'_satB : B ⊆ V' ∨ Disjoint V' B := by
    by_cases htt : (CollapseTwo.ptB : CollapseTwo X A B) ∈ t
    · left; intro b hb; exact htV' (by
        change collapseTwoMap A B b ∈ t; rwa [(collapseTwoMap_eq_ptB_iff hAB).2 hb])
    · right
      by_cases hts : (CollapseTwo.ptB : CollapseTwo X A B) ∈ s
      · exact (hUV.mono_right sdiff_subset).symm.mono_right (fun b hb ↦ hsU (by
          change collapseTwoMap A B b ∈ s; rwa [(collapseTwoMap_eq_ptB_iff hAB).2 hb]))
      · rw [Set.disjoint_left]
        intro b hbV' hbB
        exact hbV'.2 (Or.inr (by simp [hts, htt, hbB]))
  refine ⟨collapseTwoMap A B '' U, collapseTwoMap A B '' V',
    isOpen_image_collapseTwoMap_of_saturated hAB hUo hU_satA hU_satB,
    isOpen_image_collapseTwoMap_of_saturated hAB hV'o hV'_satA hV'_satB, ?_, ?_,
    disjoint_image_collapseTwoMap_of_saturated hAB (hUV.mono_right sdiff_subset) hV'_satA hV'_satB⟩
  · intro y hy
    obtain ⟨x, rfl⟩ := collapseTwoMap_surjective hAB hAne hBne y
    exact ⟨x, hsU hy, rfl⟩
  · intro y hy
    obtain ⟨x, rfl⟩ := collapseTwoMap_surjective hAB hAne hBne y
    exact ⟨x, htV' hy, rfl⟩

theorem perfectlyNormalSpace_collapseTwo [PerfectlyNormalSpace X] {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B)
    (hAne : A.Nonempty) (hBne : B.Nonempty) : PerfectlyNormalSpace (CollapseTwo X A B) := by
  classical
  have : NormalSpace (CollapseTwo X A B) := normalSpace_collapseTwo hA hB hAB hAne hBne
  refine ⟨fun F hF ↦ ?_⟩
  have hF' : IsClosed (collapseTwoMap A B ⁻¹' F) := isClosed_collapseTwo_iff.1 hF
  obtain ⟨U, hUo, hUeq⟩ := isGδ_iff_eq_iInter_nat.1 hF'.isGδ
  let D : Set X :=
    (if (CollapseTwo.ptA : CollapseTwo X A B) ∈ F then ∅ else A) ∪
    (if (CollapseTwo.ptB : CollapseTwo X A B) ∈ F then ∅ else B)
  have hDcl : IsClosed D := by
    refine IsClosed.union ?_ ?_
    · split_ifs <;> [exact isClosed_empty; exact hA]
    · split_ifs <;> [exact isClosed_empty; exact hB]
  have hdisj : Disjoint (collapseTwoMap A B ⁻¹' F) D := by
    rw [Set.disjoint_left]
    intro x hxF hxD
    rcases hxD with hxA | hxB
    · split_ifs at hxA with h
      · exact hxA
      · have : CollapseTwo.ptA ∈ F := collapseTwoMap_eq_ptA_iff.2 hxA ▸ hxF
        exact h this
    · split_ifs at hxB with h
      · exact hxB
      · have : CollapseTwo.ptB ∈ F := (collapseTwoMap_eq_ptB_iff hAB).2 hxB ▸ hxF
        exact h this
  obtain ⟨G, H, hGo, _, hFG, hDH, hGH⟩ := normal_separation hF' hDcl hdisj
  have hGD : Disjoint G D := hGH.mono_right hDH
  have hsatA : ∀ n, A ⊆ U n ∩ G ∨ Disjoint (U n ∩ G) A := fun n ↦ by
    by_cases hf : (CollapseTwo.ptA : CollapseTwo X A B) ∈ F
    · left
      intro a ha
      have haF : a ∈ collapseTwoMap A B ⁻¹' F := by
        change collapseTwoMap A B a ∈ F; rwa [collapseTwoMap_eq_ptA_iff.2 ha]
      exact ⟨(hUeq.symm ▸ iInter_subset U n) haF, hFG haF⟩
    · right
      exact hGD.mono inter_subset_right (fun a ha ↦ Or.inl (by simp [hf, ha]))
  have hsatB : ∀ n, B ⊆ U n ∩ G ∨ Disjoint (U n ∩ G) B := fun n ↦ by
    by_cases ht : (CollapseTwo.ptB : CollapseTwo X A B) ∈ F
    · left
      intro b hb
      have hbF : b ∈ collapseTwoMap A B ⁻¹' F := by
        change collapseTwoMap A B b ∈ F; rwa [(collapseTwoMap_eq_ptB_iff hAB).2 hb]
      exact ⟨(hUeq.symm ▸ iInter_subset U n) hbF, hFG hbF⟩
    · right
      exact hGD.mono inter_subset_right (fun b hb ↦ Or.inr (by simp [ht, hb]))
  have hFeq : F = ⋂ n, collapseTwoMap A B '' (U n ∩ G) := by
    ext y
    obtain ⟨x, rfl⟩ := collapseTwoMap_surjective hAB hAne hBne y
    simp only [mem_iInter]
    constructor
    · intro hx n
      exact ⟨x, ⟨(hUeq.symm ▸ iInter_subset U n) hx, hFG hx⟩, rfl⟩
    · intro hx
      have hx' : x ∈ ⋂ n, U n := mem_iInter.2 fun n ↦ by
        have hmem : x ∈ collapseTwoMap A B ⁻¹' (collapseTwoMap A B '' (U n ∩ G)) := hx n
        rw [preimage_image_collapseTwoMap_of_saturated hAB (hsatA n) (hsatB n)] at hmem
        exact hmem.1
      have : x ∈ collapseTwoMap A B ⁻¹' F := hUeq.symm ▸ hx'
      exact this
  rw [hFeq]
  exact IsGδ.iInter_of_isOpen fun n ↦
    isOpen_image_collapseTwoMap_of_saturated hAB ((hUo n).inter hGo) (hsatA n) (hsatB n)

theorem scatteredSpace_collapseTwo [ScatteredSpace X] [NormalSpace X] {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B)
    (hAne : A.Nonempty) (hBne : B.Nonempty) : ScatteredSpace (CollapseTwo X A B) := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hS ↦ ?_
  by_cases hother : ∃ y : {x : X // x ∉ A ∧ x ∉ B}, (CollapseTwo.of y : CollapseTwo X A B) ∈ S
  · let T : Set X := {x : X | ∃ hx : x ∉ A ∧ x ∉ B,
      (CollapseTwo.of ⟨x, hx⟩ : CollapseTwo X A B) ∈ S}
    have hTne : T.Nonempty := by
      obtain ⟨⟨x, hx⟩, hxS⟩ := hother
      exact ⟨x, hx, hxS⟩
    obtain ⟨x, ⟨hxAB, hxS⟩, W, hWnhds, hWT⟩ := ScatteredSpace.exists_isolated hTne
    obtain ⟨U, hUW, hUo, hxU⟩ := mem_nhds_iff.1 hWnhds
    let U' : Set X := U \ (A ∪ B)
    have hU'A : Disjoint U' A := disjoint_sdiff_left.mono_right subset_union_left
    have hU'B : Disjoint U' B := disjoint_sdiff_left.mono_right subset_union_right
    have hU'o : IsOpen (collapseTwoMap A B '' U') :=
      isOpen_image_collapseTwoMap_of_saturated hAB (hUo.sdiff (hA.union hB))
        (Or.inr hU'A) (Or.inr hU'B)
    have hxU' : (CollapseTwo.of ⟨x, hxAB⟩ : CollapseTwo X A B) ∈ collapseTwoMap A B '' U' :=
      ⟨x, ⟨hxU, by rintro (h | h) <;> [exact hxAB.1 h; exact hxAB.2 h]⟩,
        collapseTwoMap_eq_of_iff.2 rfl⟩
    refine ⟨CollapseTwo.of ⟨x, hxAB⟩, hxS, collapseTwoMap A B '' U', hU'o.mem_nhds hxU', ?_⟩
    rintro z ⟨⟨w, ⟨hwU, hwAB⟩, rfl⟩, hzS⟩
    have hwAB' : w ∉ A ∧ w ∉ B := ⟨fun h ↦ hwAB (Or.inl h), fun h ↦ hwAB (Or.inr h)⟩
    have hwinr : collapseTwoMap A B w = .of ⟨w, hwAB'⟩ := collapseTwoMap_eq_of_iff.2 rfl
    rw [hwinr] at hzS ⊢
    have hwT : w ∈ T := ⟨hwAB', hzS⟩
    have hwx : w = x := mem_singleton_iff.1 (hWT ⟨hUW hwU, hwT⟩)
    exact congrArg CollapseTwo.of (Subtype.ext hwx)
  · push Not at hother
    obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := normal_separation hA hB hAB
    have hU_open : IsOpen (collapseTwoMap A B '' U) :=
      isOpen_image_collapseTwoMap_of_saturated hAB hUo (Or.inl hAU) (Or.inr (hUV.mono_right hBV))
    have hV_open : IsOpen (collapseTwoMap A B '' V) :=
      isOpen_image_collapseTwoMap_of_saturated hAB hVo
        (Or.inr (hUV.symm.mono_right hAU)) (Or.inl hBV)
    by_cases hf : (CollapseTwo.ptA : CollapseTwo X A B) ∈ S
    · obtain ⟨a, ha⟩ := hAne
      refine ⟨.ptA, hf, collapseTwoMap A B '' U,
        hU_open.mem_nhds ⟨a, hAU ha, collapseTwoMap_eq_ptA_iff.2 ha⟩, ?_⟩
      rintro z ⟨⟨w, hwU, rfl⟩, hzS⟩
      by_cases hwA : w ∈ A
      · exact collapseTwoMap_eq_ptA_iff.2 hwA
      · by_cases hwB : w ∈ B
        · exact (Set.disjoint_left.1 hUV hwU (hBV hwB)).elim
        · have hof : collapseTwoMap A B w = .of ⟨w, hwA, hwB⟩ := collapseTwoMap_eq_of_iff.2 rfl
          rw [hof] at hzS
          exact (hother ⟨w, hwA, hwB⟩ hzS).elim
    · have ht : (CollapseTwo.ptB : CollapseTwo X A B) ∈ S := by
        obtain ⟨z, hzS⟩ := hS
        rcases z with ⟨⟩ | ⟨⟩ | y
        · exact (hf hzS).elim
        · exact hzS
        · exact (hother y hzS).elim
      obtain ⟨b, hb⟩ := hBne
      refine ⟨.ptB, ht, collapseTwoMap A B '' V,
        hV_open.mem_nhds ⟨b, hBV hb, (collapseTwoMap_eq_ptB_iff hAB).2 hb⟩, ?_⟩
      rintro z ⟨⟨w, hwV, rfl⟩, hzS⟩
      by_cases hwB : w ∈ B
      · exact (collapseTwoMap_eq_ptB_iff hAB).2 hwB
      · by_cases hwA : w ∈ A
        · exact (Set.disjoint_left.1 hUV (hAU hwA) hwV).elim
        · have hof : collapseTwoMap A B w = .of ⟨w, hwA, hwB⟩ := collapseTwoMap_eq_of_iff.2 rfl
          rw [hof] at hzS
          exact (hother ⟨w, hwA, hwB⟩ hzS).elim

theorem not_totallySeparatedSpace_collapseTwo {A B : Set X}
    (hAB : Disjoint A B)
    (hno : ¬ ∃ C : Set X, IsClopen C ∧ A ⊆ C ∧ Disjoint C B) :
    ¬ TotallySeparatedSpace (CollapseTwo X A B) := by
  intro hts
  have hne : (CollapseTwo.ptA : CollapseTwo X A B) ≠ CollapseTwo.ptB := by intro h; cases h
  obtain ⟨U, V, hUo, hVo, hfU, htV, hcov, hUV⟩ :=
    TotallySeparatedSpace.isTotallySeparated_univ (x := (CollapseTwo.ptA : CollapseTwo X A B))
      (mem_univ _) (y := CollapseTwo.ptB) (mem_univ _) hne
  have hUcl : IsClosed U := by
    have heq : Uᶜ = V := by
      ext z
      refine ⟨fun hz ↦ ?_, fun hzV hzU ↦ Set.disjoint_left.1 hUV hzU hzV⟩
      rcases hcov (mem_univ z) with h | h
      · exact (hz h).elim
      · exact h
    rw [← isOpen_compl_iff, heq]
    exact hVo
  apply hno
  refine ⟨collapseTwoMap A B ⁻¹' U,
    ⟨hUcl.preimage (continuous_collapseTwoMap A B), hUo.preimage (continuous_collapseTwoMap A B)⟩,
    ?_, ?_⟩
  · intro a ha
    change collapseTwoMap A B a ∈ U
    rwa [collapseTwoMap_eq_ptA_iff.2 ha]
  · rw [Set.disjoint_left]
    intro b hbU hbB
    have hbt : collapseTwoMap A B b = .ptB := (collapseTwoMap_eq_ptB_iff hAB).2 hbB
    have hmem : (CollapseTwo.ptB : CollapseTwo X A B) ∈ U := hbt ▸ hbU
    exact Set.disjoint_left.1 hUV hmem htV

theorem not_zeroDimensionalSpace_collapseTwo [NormalSpace X] [T1Space X] {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B)
    (hAne : A.Nonempty) (hBne : B.Nonempty)
    (hno : ¬ ∃ C : Set X, IsClopen C ∧ A ⊆ C ∧ Disjoint C B) :
    ¬ ZeroDimensionalSpace (CollapseTwo X A B) := by
  intro hzd
  have : T2Space (CollapseTwo X A B) := t2Space_collapseTwo hA hB hAB hAne hBne
  have : TotallySeparatedSpace (CollapseTwo X A B) := inferInstance
  exact not_totallySeparatedSpace_collapseTwo hAB hno ‹_›

end CollapseTwo

end TopologyByExample.Conj3ScatteredNormalZD

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.FortissimoSpaces
section _Consolidated_010

/-!
# Fortissimo spaces

The *fortissimo space* on a set `X` is `X` with one new point `p` adjoined: every point of `X` is
isolated, and the open sets containing `p` are the sets containing `p` whose complement is
countable. It is the one-point Lindelöfication of the discrete space `X`, as the Fort space is its
one-point compactification: the cocountable sets play the part of the cofinite ones.

Every set containing `p` is closed, so an open set containing `p` is clopen, and the space is
zero-dimensional; a set not containing `p` is closed exactly when it is countable. One member of
an open cover containing `p` leaves out countably many points, so the space is Lindelöf. A
countably infinite subset of `X` is closed and discrete, so the space is anticompact: its compact
sets are its finite sets. For countable `X` every subset is open and the space is discrete. For
uncountable `X`, `p` is the only point that is not isolated, so the space is almost discrete; and
splitting `X` into two uncountable sets `A` and `B`, the closure of the open set `A` is `A ∪ {p}`,
which is not open, so the space is not extremally disconnected.

## Main definitions

* `TopologyByExample.Fortissimo X`: the fortissimo space on `X`, with its topology.
* `TopologyByExample.Fortissimo.point`: the new point.
* `TopologyByExample.Fortissimo.some`: the inclusion of `X`, also available as a coercion.

## Main statements

* `TopologyByExample.Fortissimo.isOpen_iff`, `TopologyByExample.Fortissimo.isClosed_iff`: the open
  and the closed sets; `TopologyByExample.Fortissimo.mem_nhds_point_iff`: the neighbourhoods of the
  new point.
* `TopologyByExample.Fortissimo.lindelofSpace`, `TopologyByExample.Fortissimo.anticompactSpace`,
  `TopologyByExample.Fortissimo.zeroDimensionalSpace`: Lindelöf, anticompact and zero-dimensional
  for every `X`.
* `TopologyByExample.Fortissimo.discreteTopology`: discrete for countable `X`.
* `TopologyByExample.Fortissimo.almostDiscreteSpace`,
  `TopologyByExample.Fortissimo.not_countable`,
  `TopologyByExample.Fortissimo.not_extremallyDisconnected`: for uncountable `X`, almost discrete,
  uncountable and not extremally disconnected.
* `TopologyByExample.Fortissimo.isCompact_iff_finite`: the compact sets are the finite sets.
* `TopologyByExample.Fortissimo.tendsto_nhds_iff`: a sequence converges to a point only if it is
  eventually equal to it.
* `TopologyByExample.Fortissimo.isClosed_and_isDiscrete_of_countable`: a countable set of points of
  `X` is closed and discrete.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 25.

## Tags

fortissimo space, one-point Lindelöfication, cocountable, almost discrete, anticompact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- An infinite type is in bijection with the sum of two copies of itself. -/
theorem nonempty_sum_self_equiv (X : Type*) [Infinite X] : Nonempty (X ⊕ X ≃ X) :=
  Cardinal.eq.1 <| by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.add_eq_self (Cardinal.aleph0_le_mk X)]

/-- The fortissimo space on `X`: `X` with one new point adjoined, the points of `X` isolated and
the open sets containing the new point those with countable complement. The topology is the
instance `Fortissimo.instTopologicalSpace`. -/
def Fortissimo (X : Type*) : Type _ := Option X

namespace Fortissimo

variable {X : Type*}

/-- The new point of the fortissimo space. -/
@[match_pattern] def point : Fortissimo X := Option.none

/-- The inclusion of `X` in the fortissimo space. -/
@[coe, match_pattern] def some : X → Fortissimo X := Option.some

/-- The points of `X` are points of the fortissimo space. -/
instance : CoeTC X (Fortissimo X) := ⟨some⟩

/-- The fortissimo space always has a point, the new one. -/
instance : Inhabited (Fortissimo X) := ⟨point⟩

/-- Recursor for `Fortissimo` using the forms `point` and `↑x`. -/
@[elab_as_elim, induction_eliminator, cases_eliminator]
protected def rec {C : Fortissimo X → Sort*} (point : C point) (coe : ∀ x : X, C x) :
    ∀ z : Fortissimo X, C z
  | Option.none => point
  | Option.some x => coe x

/-- The inclusion of `X` in the fortissimo space is injective. -/
theorem some_injective : Function.Injective (some : X → Fortissimo X) :=
  Option.some_injective X

/-- Two points of `X` are equal in the fortissimo space if and only if they are equal. -/
@[simp, norm_cast]
theorem some_inj {x y : X} : (x : Fortissimo X) = y ↔ x = y :=
  some_injective.eq_iff

/-- A point of `X` is not the new point. -/
@[simp]
theorem some_ne_point (x : X) : (x : Fortissimo X) ≠ point :=
  nofun

/-- The new point is not a point of `X`. -/
@[simp]
theorem point_ne_some (x : X) : point ≠ (x : Fortissimo X) :=
  nofun

/-- The trace on `X` of a singleton of a point of `X`. -/
@[simp]
theorem preimage_some_singleton_some (x : X) : some ⁻¹' {(x : Fortissimo X)} = {x} := by
  ext
  simp

/-- The trace on `X` of the new point is empty. -/
@[simp]
theorem preimage_some_singleton_point : some ⁻¹' {(point : Fortissimo X)} = ∅ := by
  ext
  simp

/-- A set not containing the new point is the image of its trace on `X`. -/
theorem image_some_preimage_some {s : Set (Fortissimo X)} (hs : point ∉ s) :
    some '' (some ⁻¹' s) = s := by
  ext z
  cases z with
  | point => simp [hs]
  | coe x => simp

/-- The fortissimo space on a countable type is countable. -/
instance [Countable X] : Countable (Fortissimo X) :=
  inferInstanceAs (Countable (Option X))

/-- The fortissimo space on an uncountable type is uncountable. -/
instance [Uncountable X] : Uncountable (Fortissimo X) :=
  some_injective.uncountable

/-- The fortissimo space on `X` is countable if and only if `X` is. -/
theorem countable_iff : Countable (Fortissimo X) ↔ Countable X :=
  ⟨fun _ ↦ some_injective.countable, fun _ ↦ inferInstance⟩

/-- The fortissimo space on an uncountable set is not countable. -/
theorem not_countable [Uncountable X] : ¬Countable (Fortissimo X) :=
  _root_.not_countable

/-- The topology of the fortissimo space: a set is open if, when it contains the new point, its
complement is countable. -/
instance instTopologicalSpace : TopologicalSpace (Fortissimo X) where
  IsOpen s := point ∈ s → (some ⁻¹' s)ᶜ.Countable
  isOpen_univ _ := by simp
  isOpen_inter s t hs ht := fun ⟨hps, hpt⟩ ↦ by
    rw [preimage_inter, compl_inter]
    exact (hs hps).union (ht hpt)
  isOpen_sUnion S hS := fun hp ↦ by
    obtain ⟨s, hsS, hps⟩ := mem_sUnion.1 hp
    exact (hS s hsS hps).mono (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem hsS)))

/-- A set is open if and only if, when it contains the new point, its trace on `X` has countable
complement. -/
theorem isOpen_iff {s : Set (Fortissimo X)} :
    IsOpen s ↔ (point ∈ s → (some ⁻¹' s)ᶜ.Countable) :=
  Iff.rfl

/-- A set not containing the new point is open. -/
theorem isOpen_of_point_notMem {s : Set (Fortissimo X)} (hs : point ∉ s) : IsOpen s :=
  fun h ↦ absurd h hs

/-- A set containing the new point is closed. -/
theorem isClosed_of_point_mem {s : Set (Fortissimo X)} (hs : point ∈ s) : IsClosed s :=
  isOpen_compl_iff.1 (isOpen_of_point_notMem (by simpa using hs))

/-- A set is closed if and only if, when it does not contain the new point, its trace on `X` is
countable. -/
theorem isClosed_iff {s : Set (Fortissimo X)} :
    IsClosed s ↔ (point ∉ s → (some ⁻¹' s).Countable) := by
  rw [← isOpen_compl_iff, isOpen_iff, preimage_compl, compl_compl, mem_compl_iff]

/-- A set whose trace on `X` is countable is closed. -/
theorem isClosed_of_countable {s : Set (Fortissimo X)} (hs : (some ⁻¹' s).Countable) :
    IsClosed s :=
  isClosed_iff.2 fun _ ↦ hs

/-- Every point of `X` is isolated. -/
theorem isOpen_singleton_some (x : X) : IsOpen ({(x : Fortissimo X)} : Set (Fortissimo X)) :=
  isOpen_of_point_notMem (by simp)

/-- The neighbourhoods of a point of `X` are the sets containing it. -/
theorem nhds_some (x : X) : 𝓝 (x : Fortissimo X) = pure (x : Fortissimo X) :=
  (isOpen_singleton_iff_nhds_eq_pure _).1 (isOpen_singleton_some x)

/-- Every singleton of a point of `X` is clopen. -/
theorem isClopen_singleton_some (x : X) : IsClopen ({(x : Fortissimo X)} : Set (Fortissimo X)) :=
  ⟨isClosed_of_countable (by simp), isOpen_singleton_some x⟩

/-- The neighbourhoods of the new point are the sets containing it whose trace on `X` has countable
complement; all of them are open. -/
theorem mem_nhds_point_iff {s : Set (Fortissimo X)} :
    s ∈ 𝓝 (point : Fortissimo X) ↔ point ∈ s ∧ (some ⁻¹' s)ᶜ.Countable := by
  refine ⟨fun hs ↦ ?_, fun ⟨hp, hc⟩ ↦ IsOpen.mem_nhds (fun _ ↦ hc) hp⟩
  obtain ⟨t, hts, ht, hpt⟩ := mem_nhds_iff.1 hs
  exact ⟨hts hpt, (ht hpt).mono (compl_subset_compl.2 (preimage_mono hts))⟩

/-- For countable `X` the fortissimo space is discrete: every set is open. -/
theorem discreteTopology [Countable X] : DiscreteTopology (Fortissimo X) :=
  discreteTopology_iff_forall_isOpen.2 fun _ _ ↦ Set.to_countable _

/-- The fortissimo space is T₁: a singleton of a point of `X` has countable trace, and the
singleton of the new point contains it. -/
instance t1Space : T1Space (Fortissimo X) :=
  ⟨fun z ↦ by
    cases z with
    | point => exact isClosed_of_point_mem rfl
    | coe x => exact (isClopen_singleton_some x).isClosed⟩

/-- The fortissimo space is Hausdorff: a point of `X` and any other point are separated by the
singleton of the first and its complement. -/
instance t2Space : T2Space (Fortissimo X) := by
  have key (x : X) (z : Fortissimo X) (h : (x : Fortissimo X) ≠ z) :
      ∃ u v : Set (Fortissimo X), IsOpen u ∧ IsOpen v ∧ (x : Fortissimo X) ∈ u ∧ z ∈ v ∧
        Disjoint u v :=
    ⟨{(x : Fortissimo X)}, {(x : Fortissimo X)}ᶜ, isOpen_singleton_some x,
      (isClopen_singleton_some x).isClosed.isOpen_compl, rfl, mem_compl_singleton_iff.2 h.symm,
      disjoint_compl_right⟩
  refine ⟨fun y z hyz ↦ ?_⟩
  cases y with
  | coe x => exact key x z hyz
  | point =>
    cases z with
    | point => exact absurd rfl hyz
    | coe x =>
      obtain ⟨u, v, hu, hv, hxu, hzv, huv⟩ := key x point hyz.symm
      exact ⟨v, u, hv, hu, hzv, hxu, huv.symm⟩

/-- The fortissimo space is Lindelöf: a member of an open cover containing the new point leaves
out only countably many points, and a countable set is Lindelöf. -/
instance lindelofSpace : LindelofSpace (Fortissimo X) := by
  refine ⟨isLindelof_iff_countable_subcover.2 fun {ι} U hU hcover ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover (mem_univ point))
  have hc : ((U i)ᶜ).Countable := by
    refine ((hU i hi).image some).mono fun z hz ↦ ?_
    cases z with
    | point => exact absurd hi hz
    | coe x => exact ⟨x, hz, rfl⟩
  obtain ⟨r, hr, hrU⟩ := hc.isLindelof.elim_countable_subcover U hU fun z _ ↦ hcover (mem_univ z)
  refine ⟨insert i r, hr.insert i, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.2 ⟨i, mem_insert _ _, hz⟩
  · obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.1 (hrU hz)
    exact mem_iUnion₂.2 ⟨j, mem_insert_of_mem _ hj, hzj⟩

/-- **Countable sets are closed and discrete.** A countable set of points of `X` is closed in the
fortissimo space, and discrete as a subspace. -/
theorem isClosed_and_isDiscrete_of_countable {A : Set X} (hA : A.Countable) :
    IsClosed (some '' A : Set (Fortissimo X)) ∧ IsDiscrete (some '' A : Set (Fortissimo X)) := by
  refine ⟨isClosed_of_countable (by rwa [some_injective.preimage_image]),
    isDiscrete_iff_forall_mem_exists_isOpen.2 ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  refine ⟨{(x : Fortissimo X)}, isOpen_singleton_some x, ?_⟩
  ext z
  simp only [mem_inter_iff, mem_singleton_iff, mem_image, and_iff_left_iff_imp]
  rintro rfl
  exact ⟨x, hx, rfl⟩

/-- The fortissimo space is anticompact: if a compact set were infinite, it would contain a
countably infinite set of points of `X`, which is closed and discrete, hence compact and finite. -/
instance anticompactSpace : AnticompactSpace (Fortissimo X) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  obtain ⟨T, hTK, hTc, hTi⟩ :=
    (show K.Infinite from hinf).sdiff (finite_singleton point) |>.exists_subset_countable_infinite
  have hT : some '' (some ⁻¹' T) = T :=
    image_some_preimage_some fun h ↦ (hTK h).2 rfl
  obtain ⟨hcl, hdisc⟩ := isClosed_and_isDiscrete_of_countable (X := X) (hTc.preimage some_injective)
  rw [hT] at hcl hdisc
  exact hTi ((hK.of_isClosed_subset hcl (hTK.trans sdiff_subset)).finite hdisc)

/-- **Compact sets are finite.** In the fortissimo space, the compact sets are exactly the finite
sets. -/
theorem isCompact_iff_finite {s : Set (Fortissimo X)} : IsCompact s ↔ s.Finite :=
  ⟨AnticompactSpace.finite_of_isCompact s, Set.Finite.isCompact⟩

/-- **Convergent sequences are eventually constant.** In the fortissimo space, a sequence converges
to a point if and only if it is eventually equal to it. -/
theorem tendsto_nhds_iff {u : ℕ → Fortissimo X} {z : Fortissimo X} :
    Tendsto u atTop (𝓝 z) ↔ ∀ᶠ n in atTop, u n = z :=
  ⟨AnticompactSpace.sequentiallyDiscreteSpace.eventually_eq_of_tendsto u z,
    tendsto_nhds_of_eventually_eq⟩

/-- The fortissimo space is zero-dimensional: the singletons of points of `X` are clopen, and so
is every open set containing the new point, since every set containing it is closed. -/
instance zeroDimensionalSpace : ZeroDimensionalSpace (Fortissimo X) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := {s | IsClopen s}) (fun _ h ↦ h) ?_
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen)
    fun z U hz hU ↦ ?_
  cases z with
  | point => exact ⟨U, ⟨isClosed_of_point_mem hz, hU⟩, hz, subset_rfl⟩
  | coe x =>
    exact ⟨{(x : Fortissimo X)}, isClopen_singleton_some x, rfl, singleton_subset_iff.2 hz⟩

/-- The new point lies in the closure of every uncountable set of points of `X`: a neighbourhood
of it leaves out only countably many of them. -/
theorem point_mem_closure {A : Set X} (hA : ¬A.Countable) :
    (point : Fortissimo X) ∈ closure (some '' A) := by
  refine mem_closure_iff.2 fun U hU hp ↦ ?_
  obtain ⟨x, hxA, hxU⟩ : (A \ (some ⁻¹' U)ᶜ).Nonempty :=
    nonempty_of_not_subset fun h ↦ hA ((hU hp).mono h)
  exact ⟨x, not_not.1 hxU, x, hxA, rfl⟩

section Uncountable

variable [Uncountable X]

/-- For uncountable `X` the new point is not isolated: the complement of its singleton is the
whole of `X`. -/
theorem not_isOpen_singleton_point : ¬IsOpen ({point} : Set (Fortissimo X)) := fun h ↦ by
  have hc := h rfl
  rw [preimage_some_singleton_point, compl_empty, countable_univ_iff] at hc
  exact _root_.not_countable hc

/-- For uncountable `X` the fortissimo space is almost discrete: the new point is its only point
that is not isolated. -/
theorem almostDiscreteSpace : AlmostDiscreteSpace (Fortissimo X) :=
  ⟨⟨point, not_isOpen_singleton_point, fun z hz ↦ by
    cases z with
    | point => exact absurd rfl hz
    | coe x => exact isOpen_singleton_some x⟩⟩

/-- For uncountable `X` the fortissimo space is not extremally disconnected: if `X` is the union of
two disjoint uncountable sets `A` and `B`, the closure of the open set `A` contains the new point
but no point of `B`, so its complement is not countable, and it is not open. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected (Fortissimo X) := by
  intro h
  obtain ⟨e⟩ := nonempty_sum_self_equiv X
  have hinj : (e ∘ Sum.inl).Injective := e.injective.comp Sum.inl_injective
  have hinj' : (e ∘ Sum.inr).Injective := e.injective.comp Sum.inr_injective
  have hunc {f : X → X} (hf : f.Injective) : ¬(range f).Countable := fun hc ↦ by
    have := hc.preimage hf
    rw [preimage_range, countable_univ_iff] at this
    exact _root_.not_countable this
  set A := range (e ∘ Sum.inl)
  have hclosed := h.open_closure (some '' A) (isOpen_of_point_notMem (by simp))
  have hc := hclosed (point_mem_closure (hunc hinj))
  refine hunc hinj' (hc.mono ?_)
  rintro _ ⟨y, rfl⟩ hy
  have hmem : (some (e (Sum.inr y)) : Fortissimo X) ∈ closure (some '' A) := hy
  obtain ⟨_, hxo, x, ⟨w, hw⟩, rfl⟩ := mem_closure_iff.1 hmem _
    (isOpen_singleton_some (e (Sum.inr y))) rfl
  rw [mem_singleton_iff, some_inj, ← hw] at hxo
  exact Sum.inl_ne_inr (e.injective hxo)

end Uncountable

end Fortissimo

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.LinkedRowFilter
section _Consolidated_011

/-!
# A linked matrix compatible with a non-P-point filter

The ground set consists of rows of finite-function nodes. Restricting row indices
to the node level makes excess intersections globally finite, while every
admissible finite pattern is infinite in every row. The iterated cofinite filter
contains row tails and excludes every set finite in each row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.LinkedMatrix

/-- Countably many rows of finite-function nodes. -/
abbrev Ground := ℕ × Node

/-- The lifted entry is supported only on rows below the node level. -/
def rowEntry (x y : Index) (n : ℕ) : Set Ground :=
  {z | z.1 ≤ z.2.1 ∧ z.2 ∈ entry x y n}

/-- Lifted matrix entries increase with their linking degree. -/
theorem rowEntry_mono (x y : Index) {n m : ℕ} (h : n ≤ m) :
    rowEntry x y n ⊆ rowEntry x y m :=
  fun _ hz ↦ ⟨hz.1, entry_mono x y h hz.2⟩

/-- Each finite collection of nodes permits only finitely many bounded row indices. -/
theorem finite_rows_over {s : Set Node} (hs : s.Finite) :
    {z : Ground | z.2 ∈ s ∧ z.1 ≤ z.2.1}.Finite := by
  apply (hs.biUnion fun z _ ↦ (finite_Iic z.1).image (fun r ↦ (r, z))).subset
  rintro ⟨r, z⟩ ⟨hz, hr⟩
  exact mem_biUnion hz (mem_image_of_mem _ hr)

/-- Excess intersections remain finite after the row lift. -/
theorem row_finite_excess_intersection (y : Index) (n : ℕ) (E : Finset Index)
    (hE : E.card = n + 1) : (⋂ x ∈ E, rowEntry x y n).Finite := by
  apply (finite_rows_over (finite_excess_intersection y n E hE)).subset
  intro z hz
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < E.card by omega)
  exact ⟨mem_iInter₂.mpr fun a ha ↦ (mem_iInter₂.mp hz a ha).2,
    (mem_iInter₂.mp hz x hx).1⟩

/-- Every admissible finite pattern is infinite in each row. -/
theorem row_pattern_infinite (r : ℕ) (C : Finset Index) (R : Index → Finset Index)
    (n : Index → ℕ) (hRn : ∀ y ∈ C, (R y).card ≤ n y) :
    {z : Node | ∀ y ∈ C, ∀ x ∈ R y, (r, z) ∈ rowEntry x y (n y)}.Infinite := by
  obtain ⟨K, hK⟩ := realizes_finite_pattern C R n hRn
  let f (k : ℕ) : Node := (hK (k + max K r) (by omega)).choose
  have hf (k : ℕ) := (hK (k + max K r) (by omega)).choose_spec
  have hinj : Function.Injective f := by
    intro i j hij
    have he := congrArg Sigma.fst hij
    change (f i).1 = (f j).1 at he
    rw [(hf i).1, (hf j).1] at he
    omega
  apply (infinite_range_of_injective hinj).mono
  rintro z ⟨k, rfl⟩ y hy x hx
  exact ⟨by rw [(hf k).1]; omega, (hf k).2 y hy x hx⟩

/-- The iterated cofinite filter: almost every row has a cofinite section. -/
def rowFilter : Filter Ground :=
  (cofinite : Filter ℕ).bind fun r ↦ map (Prod.mk r) (cofinite : Filter Node)

/-- Membership in the initial filter is the iterated cofinite condition. -/
theorem mem_rowFilter {s : Set Ground} :
    s ∈ rowFilter ↔ ∀ᶠ r in cofinite, (Prod.mk r ⁻¹' s)ᶜ.Finite := Iff.rfl

/-- The initial filter contains all cofinite sets. -/
theorem rowFilter_le_cofinite : rowFilter ≤ cofinite := by
  intro s hs
  apply mem_rowFilter.mpr
  exact Eventually.of_forall fun r ↦ (mem_cofinite.mp hs).preimage
    (fun _ _ _ _ h ↦ Prod.mk.inj h |>.2)

/-- Every final segment of rows belongs to the initial filter. -/
theorem row_tail_mem (N : ℕ) : {z : Ground | N ≤ z.1} ∈ rowFilter := by
  apply mem_rowFilter.mpr
  filter_upwards [(finite_Iio N).compl_mem_cofinite] with r hr
  have hNr : N ≤ r := by simpa using hr
  simp [hNr]

/-- A set finite in every row has its complement in the initial filter. -/
theorem row_finite_compl_mem {s : Set Ground}
    (hs : ∀ r, (Prod.mk r ⁻¹' s).Finite) : sᶜ ∈ rowFilter := by
  apply mem_rowFilter.mpr
  exact Eventually.of_forall fun r ↦ by simpa using hs r

/-- Every admissible pattern meets every initial-filter member infinitely often. -/
theorem rowFilter_independent {s : Set Ground} (hs : s ∈ rowFilter)
    (C : Finset Index) (R : Index → Finset Index) (n : Index → ℕ)
    (hRn : ∀ y ∈ C, (R y).card ≤ n y) :
    (s ∩ {z | ∀ y ∈ C, ∀ x ∈ R y, z ∈ rowEntry x y (n y)}).Infinite := by
  obtain ⟨r, hr⟩ := (mem_rowFilter.mp hs).exists
  have hi := (row_pattern_infinite r C R n hRn).sdiff hr
  apply (hi.image (f := Prod.mk r) (fun _ _ _ _ h ↦ Prod.mk.inj h |>.2)).mono
  rintro z ⟨a, ⟨ha, hsa⟩, rfl⟩
  exact ⟨by simpa using hsa, ha⟩

/-- A pseudointersection of all row tails is excluded by the initial filter. -/
theorem pseudointersection_row_tails_compl_mem {s : Set Ground}
    (hs : ∀ N, (s \ {z | N ≤ z.1}).Finite) : sᶜ ∈ rowFilter := by
  apply row_finite_compl_mem
  intro r
  apply ((hs (r + 1)).preimage (f := Prod.mk r)
    (fun _ _ _ _ h ↦ Prod.mk.inj h |>.2)).subset
  intro z hz
  exact ⟨hz, by simp⟩

end TopologyByExample.LinkedMatrix

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.MADPositive
section _Consolidated_012

/-!
# Positive sets for an almost-disjoint family

A set is positive when infinitely many family members meet it infinitely.
The definitions retain the actual sets and the existing almost-disjoint
family interface. Maximality controls the complementary finite-support case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Family members meeting a given set infinitely. -/
def support (𝒜 : Set (Set ℕ)) (S : Set ℕ) : Set (Set ℕ) :=
  {A | A ∈ 𝒜 ∧ (A ∩ S).Infinite}

/-- Positivity means infinitely many members have infinite intersection. -/
def Positive (𝒜 : Set (Set ℕ)) (S : Set ℕ) : Prop := (support 𝒜 S).Infinite

/-- Supported members belong to the original family. -/
theorem support_subset (𝒜 : Set (Set ℕ)) (S : Set ℕ) : support 𝒜 S ⊆ 𝒜 :=
  fun _ h ↦ h.1

/-- Enlarging the tested set preserves each infinite intersection. -/
theorem support_mono {𝒜 : Set (Set ℕ)} {S T : Set ℕ} (hST : S ⊆ T) :
    support 𝒜 S ⊆ support 𝒜 T :=
  fun _ h ↦ ⟨h.1, h.2.mono (inter_subset_inter_right _ hST)⟩

/-- Almost inclusion also preserves each supported member. -/
theorem support_mono_almost {𝒜 : Set (Set ℕ)} {S T : Set ℕ} (hST : S ⊆* T) :
    support 𝒜 S ⊆ support 𝒜 T := by
  intro A hA
  refine ⟨hA.1, AlmostSubset.infinite ?_ hA.2⟩
  exact hST.subset (by intro x hx; exact ⟨hx.1.2, fun h ↦ hx.2 ⟨hx.1.1, h⟩⟩)

/-- Positivity is upward closed under almost inclusion. -/
theorem Positive.mono_almost {𝒜 : Set (Set ℕ)} {S T : Set ℕ}
    (hS : Positive 𝒜 S) (hST : S ⊆* T) : Positive 𝒜 T :=
  hS.mono (support_mono_almost hST)

/-- The whole underlying set is positive for any infinite family of infinite sets. -/
theorem positive_univ {𝒜 : Set (Set ℕ)} (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (hInf : 𝒜.Infinite) : Positive 𝒜 univ := by
  have he : support 𝒜 univ = 𝒜 := by
    ext A
    simp only [support, mem_ofPred_eq, inter_univ]
    exact ⟨And.left, fun h ↦ ⟨h, h𝒜.infinite_members A h⟩⟩
  simpa only [Positive, he] using hInf

/-- A positive tested set is infinite. -/
theorem Positive.infinite {𝒜 : Set (Set ℕ)} {S : Set ℕ}
    (hS : Positive 𝒜 S) : S.Infinite := by
  obtain ⟨A, hA⟩ := hS.nonempty
  exact hA.2.mono inter_subset_right

/-- The supported members cover all but finitely many points for a maximal family. -/
theorem almostSubset_sUnion_support {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (S : Set ℕ) : S ⊆* ⋃₀ support 𝒜 S := by
  by_contra h
  obtain ⟨A, hA, hAS⟩ := h𝒜.meets_infinite (S \ ⋃₀ support 𝒜 S) h
  have hmem : A ∈ support 𝒜 S :=
    ⟨hA, hAS.mono (inter_subset_inter_right _ sdiff_subset)⟩
  have he : A ∩ (S \ ⋃₀ support 𝒜 S) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    rintro x ⟨hxA, _, hx⟩
    exact hx (mem_sUnion.mpr ⟨A, hmem, hxA⟩)
  exact hAS (he ▸ finite_empty)

end TopologyByExample.MADSlicing

end
end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.MADPCollection
section _Consolidated_013

/-!
# Positive pseudointersections for maximal almost-disjoint families

The positive sets of an infinite maximal almost-disjoint family form a
P-collection. This is the actual diagonal argument of van Douwen's Lemma 7.3,
using maximality to preserve infinitely many supported members at a limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- An almost-disjoint member has finite intersection with a finite union of other members. -/
theorem finite_inter_sUnion {𝒜 F : Set (Set ℕ)} (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (hF : F.Finite) (hFA : F ⊆ 𝒜) {A : Set ℕ} (hA : A ∈ 𝒜) (hnot : A ∉ F) :
    (A ∩ ⋃₀ F).Finite := by
  have h := hF.biUnion fun B hB ↦ h𝒜.finite_inter hA (hFA hB)
    (fun he ↦ hnot (he ▸ hB))
  apply h.subset
  rintro x ⟨hxA, B, hBF, hxB⟩
  exact mem_iUnion₂.mpr ⟨B, hBF, hxA, hxB⟩

/-- Removing finitely many family members leaves infinitely many points of a positive set. -/
theorem Positive.infinite_sdiff_sUnion {𝒜 F : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) {S : Set ℕ} (hS : Positive 𝒜 S)
    (hF : F.Finite) (hFA : F ⊆ 𝒜) : (S \ ⋃₀ F).Infinite := by
  obtain ⟨A, hAS, hnot⟩ := (hS.sdiff hF).nonempty
  have hsmall := finite_inter_sUnion h𝒜 hF hFA hAS.1 hnot
  apply (hAS.2.sdiff hsmall).mono
  rintro x ⟨hx, hnot⟩
  exact ⟨hx.2, fun h ↦ hnot ⟨hx.1, h⟩⟩

/-- The positive sets of a family are closed under decreasing countable pseudointersections. -/
def PositivePCollection (𝒜 : Set (Set ℕ)) : Prop :=
  ∀ Q : ℕ → Set ℕ, Antitone Q → (∀ n, Positive 𝒜 (Q n)) →
    ∃ S : Set ℕ, Positive 𝒜 S ∧ ∀ n, S ⊆* Q n

/-- Maximality forces a positive pseudointersection of every decreasing positive sequence. -/
theorem positivePCollection_of_maximal {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) : PositivePCollection 𝒜 := by
  classical
  intro Q hQ hpos
  let F : Set (Set ℕ) := ⋂ n, support 𝒜 (Q n)
  have hFA : F ⊆ 𝒜 := fun A hA ↦ (mem_iInter.mp hA 0).1
  have hFinf : F.Infinite := by
    by_contra hFinf
    have hF : F.Finite := not_infinite.mp hFinf
    let T : ℕ → Set ℕ := fun n ↦ Q n \ ⋃₀ F
    have hTinf (n : ℕ) : (T n).Infinite :=
      (hpos n).infinite_sdiff_sUnion h𝒜.toIsAlmostDisjointFamily hF hFA
    have hT : Antitone T := fun i j hij ↦ sdiff_subset_sdiff_left (hQ hij)
    obtain ⟨P, hPinf, hPT⟩ := exists_infinite_forall_almostSubset hTinf
      (fun _ _ hij ↦ almostSubset_of_subset (hT hij))
    obtain ⟨A, hA, hAP⟩ := h𝒜.meets_infinite P hPinf
    have hAF : A ∈ F := by
      apply mem_iInter.mpr
      intro n
      exact support_mono_almost ((hPT n).trans_subset sdiff_subset) ⟨hA, hAP⟩
    apply hAP
    apply (hPT 0).subset
    rintro x ⟨hxA, hxP⟩
    exact ⟨hxP, fun hxT ↦ hxT.2 (mem_sUnion.mpr ⟨A, hAF, hxA⟩)⟩
  let e : ℕ ↪ F := hFinf.natEmbedding
  obtain ⟨S, hSQ, hmeet⟩ := exists_almostSubset_meeting_infinite hQ
    (K := fun k ↦ (e k).val) (fun k n ↦ (mem_iInter.mp (e k).property n).2)
  refine ⟨S, ?_, hSQ⟩
  apply (infinite_range_of_injective (f := fun k ↦ (e k).val)
    (Subtype.val_injective.comp e.injective)).mono
  rintro A ⟨k, rfl⟩
  exact ⟨hFA (e k).property, hmeet k⟩

end TopologyByExample.MADSlicing

end
end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.MADPartition
section _Consolidated_014

/-!
# A partition into two positive sets

Choose countably many distinct members of an infinite almost-disjoint family,
remove earlier members to make them disjoint, and divide each remainder into
two infinite pieces. The union of one piece from each remainder and its
complement are both positive for the original family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Every infinite almost-disjoint family admits two complementary positive sets. -/
theorem exists_positive_compl {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (hInf : 𝒜.Infinite) :
    ∃ S : Set ℕ, Positive 𝒜 S ∧ Positive 𝒜 Sᶜ := by
  classical
  let e : ℕ ↪ 𝒜 := hInf.natEmbedding
  let A : ℕ → Set ℕ := fun n ↦ (e n).val
  have hA (n : ℕ) : A n ∈ 𝒜 := (e n).property
  have hi : Function.Injective A := Subtype.val_injective.comp e.injective
  let F : ℕ → Set (Set ℕ) := fun n ↦ A '' Iio n
  let B : ℕ → Set ℕ := fun n ↦ A n \ ⋃₀ F n
  have hBinf (n : ℕ) : (B n).Infinite := by
    have hF : (F n).Finite := (finite_Iio n).image A
    have hFA : F n ⊆ 𝒜 := by
      rintro C ⟨k, _, rfl⟩
      exact hA k
    have hn : A n ∉ F n := by
      rintro ⟨k, hk, heq⟩
      exact (Nat.ne_of_lt hk) (hi heq)
    have hsmall := finite_inter_sUnion h𝒜 hF hFA (hA n) hn
    apply ((h𝒜.infinite_members _ (hA n)).sdiff hsmall).mono
    rintro x ⟨hx, hnot⟩
    exact ⟨hx, fun h ↦ hnot ⟨hx, h⟩⟩
  have hd : Pairwise (fun m n ↦ Disjoint (B m) (B n)) := by
    intro m n hmn
    apply disjoint_left.mpr
    rintro x hxm hxn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hxn.2 (mem_sUnion.mpr ⟨A m, mem_image_of_mem _ h, hxm.1⟩)
    · exact hxm.2 (mem_sUnion.mpr ⟨A n, mem_image_of_mem _ h, hxn.1⟩)
  choose D hD hDinf hDcomp using fun n ↦ exists_infinite_subset_infinite_sdiff (hBinf n)
  let S : Set ℕ := ⋃ n, D n
  have hS (n : ℕ) : (A n ∩ S).Infinite :=
    (hDinf n).mono (fun x hx ↦ ⟨(hD n hx).1, mem_iUnion.mpr ⟨n, hx⟩⟩)
  have hSc (n : ℕ) : (A n ∩ Sᶜ).Infinite := by
    apply (hDcomp n).mono
    rintro x ⟨hxB, hxD⟩
    refine ⟨hxB.1, ?_⟩
    intro hxS
    obtain ⟨k, hxk⟩ := mem_iUnion.mp hxS
    by_cases hkn : k = n
    · exact hxD (hkn ▸ hxk)
    · exact disjoint_left.mp (hd hkn) (hD k hxk) hxB
  have hr := infinite_range_of_injective hi
  refine ⟨S, hr.mono ?_, hr.mono ?_⟩
  · rintro C ⟨n, rfl⟩
    exact ⟨hA n, hS n⟩
  · rintro C ⟨n, rfl⟩
    exact ⟨hA n, hSc n⟩

end TopologyByExample.MADSlicing

end
end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.MADRestriction
section _Consolidated_015

/-!
# Removing unsupported subfamilies while preserving positivity

The splitting argument removes the union of the finitely many members of a
subfamily meeting a tested set infinitely. Almost disjointness preserves
positivity for the ambient family, while the selected subfamily loses all
infinite intersections. A positive diagonal can also be restricted to the
first member of its decreasing sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Removing finitely many almost-disjoint family members preserves positivity. -/
theorem Positive.sdiff_sUnion {𝒜 F : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) {S : Set ℕ} (hS : Positive 𝒜 S)
    (hF : F.Finite) (hFA : F ⊆ 𝒜) : Positive 𝒜 (S \ ⋃₀ F) := by
  apply (hS.sdiff hF).mono
  rintro A ⟨hAS, hnot⟩
  refine ⟨hAS.1, ?_⟩
  have hsmall := finite_inter_sUnion h𝒜 hF hFA hAS.1 hnot
  apply (hAS.2.sdiff hsmall).mono
  rintro x ⟨hx, hnot⟩
  exact ⟨hx.1, hx.2, fun h ↦ hnot ⟨hx.1, h⟩⟩

/-- A subfamily failing positivity can be made entirely unsupported on a positive subset. -/
theorem exists_positive_unsupported {𝒜 ℬ : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (hBA : ℬ ⊆ 𝒜) {S : Set ℕ}
    (hS : Positive 𝒜 S) (hnot : ¬Positive ℬ S) :
    ∃ T ⊆ S, Positive 𝒜 T ∧ support ℬ T = ∅ := by
  let F := support ℬ S
  have hF : F.Finite := not_infinite.mp hnot
  refine ⟨S \ ⋃₀ F, sdiff_subset,
    hS.sdiff_sUnion h𝒜 hF (fun _ h ↦ hBA h.1), ?_⟩
  apply eq_empty_iff_forall_notMem.mpr
  intro A hA
  have hAF : A ∈ F := support_mono sdiff_subset hA
  apply hA.2
  have he : A ∩ (S \ ⋃₀ F) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    rintro x ⟨hxA, _, hx⟩
    exact hx (mem_sUnion.mpr ⟨A, hAF, hxA⟩)
  exact he ▸ finite_empty

/-- The positive pseudointersection can lie inside the sequence's first set. -/
theorem PositivePCollection.exists_subset_first {𝒜 : Set (Set ℕ)}
    (h𝒜 : PositivePCollection 𝒜) {Q : ℕ → Set ℕ} (hQ : Antitone Q)
    (hpos : ∀ n, Positive 𝒜 (Q n)) :
    ∃ S ⊆ Q 0, Positive 𝒜 S ∧ ∀ n, S ⊆* Q n := by
  obtain ⟨S, hS, hSQ⟩ := h𝒜 Q hQ hpos
  have hSinter : S ⊆* S ∩ Q 0 := by
    exact (hSQ 0).subset (by rintro x ⟨hxS, hx⟩; exact ⟨hxS, fun h ↦ hx ⟨hxS, h⟩⟩)
  exact ⟨S ∩ Q 0, inter_subset_right, hS.mono_almost hSinter,
    fun n ↦ AlmostSubset.subset_trans inter_subset_left (hSQ n)⟩

/-- Every ambient-positive subset of a fixed set is positive for the selected subfamily. -/
def Captures (𝒜 ℬ : Set (Set ℕ)) (T : Set ℕ) : Prop :=
  ∀ S ⊆ T, Positive 𝒜 S → Positive ℬ S

/-- A capturing property persists on smaller underlying sets. -/
theorem Captures.mono {𝒜 ℬ : Set (Set ℕ)} {S T : Set ℕ}
    (h : Captures 𝒜 ℬ T) (hST : S ⊆ T) : Captures 𝒜 ℬ S :=
  fun _ hU hpos ↦ h _ (hU.trans hST) hpos

/-- Every family captures itself on each set. -/
theorem captures_self (𝒜 : Set (Set ℕ)) (T : Set ℕ) : Captures 𝒜 𝒜 T :=
  fun _ _ h ↦ h

end TopologyByExample.MADSlicing

end
end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.MADSplitting
section _Consolidated_016

/-!
# Splitting positive almost-disjoint families

Membership of a natural number gives a binary partition of a family of
subsets of the naturals. A decreasing avoidance construction cannot eliminate
one side of each partition while retaining a positive pseudointersection:
two distinct surviving members differ at one of those coordinates.
This proves the splitting step of van Douwen's Lemma 7.4 with actual subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- One side of the partition according to membership of a natural number. -/
def piece (ℬ : Set (Set ℕ)) (n : ℕ) (b : Bool) : Set (Set ℕ) :=
  {A | A ∈ ℬ ∧ (if b then n ∈ A else n ∉ A)}

/-- Each partition piece is a subfamily. -/
theorem piece_subset (ℬ : Set (Set ℕ)) (n : ℕ) (b : Bool) : piece ℬ n b ⊆ ℬ :=
  fun _ h ↦ h.1

/-- The true side is the complement of the false side within the family. -/
theorem piece_true_eq_sdiff (ℬ : Set (Set ℕ)) (n : ℕ) :
    piece ℬ n true = ℬ \ piece ℬ n false := by
  ext A
  simp [piece]

/-- On a smaller positive set, a membership partition captures all positive tests on both sides. -/
theorem exists_capturing_split {𝒜 ℬ : Set (Set ℕ)}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (hP : PositivePCollection 𝒜)
    (hBA : ℬ ⊆ 𝒜) {S : Set ℕ} (hS : Positive 𝒜 S) (hcap : Captures 𝒜 ℬ S) :
    ∃ n T, T ⊆ S ∧ Positive 𝒜 T ∧ ∀ b, Captures 𝒜 (piece ℬ n b) T := by
  classical
  by_contra hnone
  let State := {T : Set ℕ // T ⊆ S ∧ Positive 𝒜 T}
  have hbad (n : ℕ) (t : State) :
      ∃ b Y, Y ⊆ t.val ∧ Positive 𝒜 Y ∧ ¬Positive (piece ℬ n b) Y := by
    by_contra h
    apply hnone
    refine ⟨n, t.val, t.property.1, t.property.2, ?_⟩
    intro b Y hY hpos
    by_contra hn
    exact h ⟨b, Y, hY, hpos, hn⟩
  have hstep (n : ℕ) (t : State) : ∃ b, ∃ u : State,
      u.val ⊆ t.val ∧ support (piece ℬ n b) u.val = ∅ := by
    obtain ⟨b, Y, hY, hpos, hn⟩ := hbad n t
    obtain ⟨U, hUY, hU, hempty⟩ := exists_positive_unsupported h𝒜
      ((piece_subset ℬ n b).trans hBA) hpos hn
    exact ⟨b, ⟨U, (hUY.trans hY).trans t.property.1, hU⟩, hUY.trans hY, hempty⟩
  choose bit next hsub hempty using hstep
  let t : ℕ → State := Nat.rec ⟨S, subset_rfl, hS⟩ fun n u ↦ next n u
  have hanti : Antitone (fun n ↦ (t n).val) :=
    antitone_nat_of_succ_le fun n ↦ hsub n (t n)
  obtain ⟨Q, hQfirst, hQ, hQt⟩ := hP.exists_subset_first hanti
    (fun n ↦ (t n).property.2)
  have hQS : Q ⊆ S := hQfirst
  have hB := hcap Q hQS hQ
  obtain ⟨A, hA, C, hC, hAC⟩ := hB.nontrivial
  have hsmall := h𝒜.finite_inter (hBA hA.1) (hBA hC.1) hAC
  obtain ⟨n, hnA, hnAC⟩ := ((h𝒜.infinite_members A (hBA hA.1)).sdiff hsmall).nonempty
  have hnC : n ∉ C := fun h ↦ hnAC ⟨hnA, h⟩
  have hNo (Z : Set ℕ) (hZ : Z ∈ support (piece ℬ n (bit n (t n))) Q) : False := by
    have hZ' := support_mono_almost (hQt (n + 1)) hZ
    have he : support (piece ℬ n (bit n (t n))) (t (n + 1)).val = ∅ := hempty n (t n)
    rw [he] at hZ'
    exact hZ'
  cases hb : bit n (t n) with
  | false => exact hNo C ⟨by simp [piece, hb, hC.1, hnC], hC.2⟩
  | true => exact hNo A ⟨by simp [piece, hb, hA.1, hnA], hA.2⟩

end TopologyByExample.MADSlicing

end
end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.MADSlicing
section _Consolidated_017

/-!
# Countably many capturing slices of a maximal almost-disjoint family

Repeated binary splitting produces disjoint subfamilies. A positive
pseudointersection of the underlying sets preserves every capturing property,
so each positive subset meets infinitely many members of every labelled slice.
This is the countable slicing construction in van Douwen's Lemma 7.5.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.MADSlicing

/-- Enlarging the family preserves support. -/
theorem support_family_mono {𝒜 ℬ : Set (Set ℕ)} (h : 𝒜 ⊆ ℬ) (S : Set ℕ) :
    support 𝒜 S ⊆ support ℬ S := fun _ hA ↦ ⟨h hA.1, hA.2⟩

/-- Enlarging the family preserves positivity. -/
theorem Positive.family_mono {𝒜 ℬ : Set (Set ℕ)} {S : Set ℕ}
    (hS : Positive 𝒜 S) (h : 𝒜 ⊆ ℬ) : Positive ℬ S :=
  hS.mono (support_family_mono h S)

/-- A capturing property persists on an almost contained underlying set. -/
theorem Captures.mono_almost {𝒜 ℬ : Set (Set ℕ)} {S T : Set ℕ}
    (h : Captures 𝒜 ℬ T) (hST : S ⊆* T) : Captures 𝒜 ℬ S := by
  intro U hUS hU
  have hu : U ⊆* U ∩ T := by
    exact hST.subset (by rintro x ⟨hx, hn⟩; exact ⟨hUS hx, fun ht ↦ hn ⟨hx, ht⟩⟩)
  exact (h (U ∩ T) inter_subset_right (hU.mono_almost hu)).mono_almost
    (almostSubset_of_subset inter_subset_left)

/-- An infinite maximal almost-disjoint family has disjoint capturing subfamilies. -/
theorem exists_disjoint_capturing_slices {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (hInf : 𝒜.Infinite) :
    ∃ Y : Set ℕ, Positive 𝒜 Y ∧ ∃ C : ℕ → Set (Set ℕ),
      (∀ n, C n ⊆ 𝒜) ∧ Pairwise (fun m n ↦ Disjoint (C m) (C n)) ∧
      ∀ n, Captures 𝒜 (C n) Y := by
  classical
  let State := {p : Set (Set ℕ) × Set ℕ //
    p.1 ⊆ 𝒜 ∧ Positive 𝒜 p.2 ∧ Captures 𝒜 p.1 p.2}
  have hP := positivePCollection_of_maximal h𝒜
  have hstep (s : State) : ∃ u : State,
      u.val.1 ⊆ s.val.1 ∧ u.val.2 ⊆ s.val.2 ∧
      Captures 𝒜 (s.val.1 \ u.val.1) u.val.2 := by
    obtain ⟨n, T, hT, hp, hc⟩ := exists_capturing_split h𝒜.toIsAlmostDisjointFamily
      hP s.property.1 s.property.2.1 s.property.2.2
    refine ⟨⟨(piece s.val.1 n false, T),
      (piece_subset _ _ _).trans s.property.1, hp, hc false⟩,
      piece_subset _ _ _, hT, ?_⟩
    simpa only [piece_true_eq_sdiff] using hc true
  choose next hB hY hc using hstep
  let s : ℕ → State := Nat.rec
    ⟨(𝒜, univ), subset_rfl, positive_univ h𝒜.toIsAlmostDisjointFamily hInf,
      captures_self _ _⟩ fun _ u ↦ next u
  have hBA : Antitone (fun n ↦ (s n).val.1) :=
    antitone_nat_of_succ_le fun n ↦ hB (s n)
  have hYA : Antitone (fun n ↦ (s n).val.2) :=
    antitone_nat_of_succ_le fun n ↦ hY (s n)
  obtain ⟨Y, hpos, hsub⟩ := hP (fun n ↦ (s n).val.2) hYA
    (fun n ↦ (s n).property.2.1)
  let C : ℕ → Set (Set ℕ) := fun n ↦ (s n).val.1 \ (s (n + 1)).val.1
  refine ⟨Y, hpos, C, fun n ↦ sdiff_subset.trans (s n).property.1, ?_, ?_⟩
  · intro m n hmn
    apply disjoint_left.mpr
    rintro A hAm hAn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hAm.2 (hBA (Nat.succ_le_of_lt h) hAn.1)
    · exact hAn.2 (hBA (Nat.succ_le_of_lt h) hAm.1)
  · intro n
    exact (hc (s n)).mono_almost (hsub (n + 1))

/-- Label a family by disjoint subfamilies, sending the unused members to zero. -/
def sliceLabel (C : ℕ → Set (Set ℕ)) (A : Set ℕ) : ℕ := by
  classical
  exact if h : ∃ n, A ∈ C n then h.choose else 0

/-- A member of a disjoint slice receives that slice's label. -/
theorem sliceLabel_eq {C : ℕ → Set (Set ℕ)}
    (hC : Pairwise (fun m n ↦ Disjoint (C m) (C n)))
    {A : Set ℕ} {n : ℕ} (hA : A ∈ C n) : sliceLabel C A = n := by
  classical
  have hex : ∃ k, A ∈ C k := ⟨n, hA⟩
  rw [sliceLabel, dite_eq_left hex]
  by_contra hn
  exact disjoint_left.mp (hC hn) hex.choose_spec hA

/-- A positive restriction admits countably many labelled slices, each capturing all positives. -/
theorem exists_slicing {𝒜 : Set (Set ℕ)}
    (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) (hInf : 𝒜.Infinite) :
    ∃ Y : Set ℕ, Positive 𝒜 Y ∧ ∃ L : Set ℕ → ℕ,
      ∀ n, Captures 𝒜 {A | A ∈ 𝒜 ∧ L A = n} Y := by
  obtain ⟨Y, hY, C, hCA, hd, hc⟩ := exists_disjoint_capturing_slices h𝒜 hInf
  refine ⟨Y, hY, sliceLabel C, ?_⟩
  intro n S hS hpos
  exact (hc n S hS hpos).family_mono
    (fun A hA ↦ ⟨hCA n hA, sliceLabel_eq hd hA⟩)

end TopologyByExample.MADSlicing

end
end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.MADPullback
section _Consolidated_018

/-!
# Restricting and enumerating a maximal almost-disjoint family

An enumeration of an infinite subset pulls its supported family back to the
naturals. Almost disjointness makes this pullback injective on supported
members. The resulting family is again maximal, and positivity is preserved
exactly by the enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Function

namespace TopologyByExample.MADSlicing

variable {𝒜 : Set (Set ℕ)} {Y : Set ℕ} {e : ℕ → ℕ}

/-- Pull back precisely those family members meeting the enumerated set infinitely. -/
def pullbackFamily (𝒜 : Set (Set ℕ)) (Y : Set ℕ) (e : ℕ → ℕ) : Set (Set ℕ) :=
  (fun A ↦ e ⁻¹' A) '' support 𝒜 Y

/-- The image of a pulled-back intersection is the original intersection with the image. -/
theorem image_preimage_inter (A S : Set ℕ) :
    e '' ((e ⁻¹' A) ∩ S) = A ∩ e '' S := by
  ext x
  constructor
  · rintro ⟨n, ⟨hnA, hnS⟩, rfl⟩
    exact ⟨hnA, mem_image_of_mem _ hnS⟩
  · rintro ⟨hxA, n, hnS, rfl⟩
    exact ⟨n, ⟨hxA, hnS⟩, rfl⟩

/-- Infinite intersections are preserved by an injective enumeration. -/
theorem infinite_preimage_inter_iff (he : Injective e) (A S : Set ℕ) :
    ((e ⁻¹' A) ∩ S).Infinite ↔ (A ∩ e '' S).Infinite := by
  rw [← image_preimage_inter]
  exact (infinite_image_iff he.injOn).symm

/-- A supported family member pulls back to an infinite set. -/
theorem infinite_preimage_of_support (he : Injective e) (hr : range e = Y)
    {A : Set ℕ} (hA : A ∈ support 𝒜 Y) : (e ⁻¹' A).Infinite := by
  have h := (infinite_preimage_inter_iff he A univ).mpr
    (by simpa only [image_univ, hr] using hA.2)
  simpa only [inter_univ] using h

/-- Almost disjointness makes the pullback injective on supported members. -/
theorem preimage_injOn_support (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (he : Injective e) (hr : range e = Y) :
    InjOn (fun A ↦ e ⁻¹' A) (support 𝒜 Y) := by
  intro A hA B hB hab
  by_contra hn
  have hinf : (e ⁻¹' (A ∩ B)).Infinite := by
    simpa only [preimage_inter, hab, inter_self] using
      infinite_preimage_of_support he hr hB
  exact hinf ((h𝒜.finite_inter hA.1 hB.1 hn).preimage he.injOn)

/-- Pulling back a supported family preserves almost disjointness. -/
theorem almostDisjoint_pullbackFamily (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (he : Injective e) (hr : range e = Y) :
    IsAlmostDisjointFamily (pullbackFamily 𝒜 Y e) := by
  constructor
  · rintro B ⟨A, hA, rfl⟩
    exact infinite_preimage_of_support he hr hA
  · rintro B ⟨A, hA, rfl⟩ D ⟨C, hC, rfl⟩ hne
    have hAC : A ≠ C := fun h ↦ hne (congrArg (fun E ↦ e ⁻¹' E) h)
    simpa only [preimage_inter] using
      (h𝒜.finite_inter hA.1 hC.1 hAC).preimage he.injOn

/-- The support after pullback is exactly the image of the original support. -/
theorem support_pullbackFamily (he : Injective e) (hr : range e = Y) (S : Set ℕ) :
    support (pullbackFamily 𝒜 Y e) S =
      (fun A ↦ e ⁻¹' A) '' support 𝒜 (e '' S) := by
  ext B
  constructor
  · rintro ⟨⟨A, hA, rfl⟩, hAS⟩
    exact ⟨A, ⟨hA.1, (infinite_preimage_inter_iff he A S).mp hAS⟩, rfl⟩
  · rintro ⟨A, hA, rfl⟩
    have hAY : A ∈ support 𝒜 Y :=
      support_mono (hr ▸ image_subset_range e S) hA
    exact ⟨⟨A, hAY, rfl⟩, (infinite_preimage_inter_iff he A S).mpr hA.2⟩

/-- The enumerated positive sets are exactly the positive sets of the pulled-back family. -/
theorem positive_pullbackFamily_iff (h𝒜 : IsAlmostDisjointFamily 𝒜)
    (he : Injective e) (hr : range e = Y) (S : Set ℕ) :
    Positive (pullbackFamily 𝒜 Y e) S ↔ Positive 𝒜 (e '' S) := by
  unfold Positive
  rw [support_pullbackFamily he hr]
  exact infinite_image_iff ((preimage_injOn_support h𝒜 he hr).mono
    (support_mono (hr ▸ image_subset_range e S)))

/-- Maximality survives restriction to an infinite set and its enumeration. -/
theorem maximal_pullbackFamily (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜)
    (he : Injective e) (hr : range e = Y) :
    IsMaximalAlmostDisjointFamily (pullbackFamily 𝒜 Y e) := by
  refine ⟨almostDisjoint_pullbackFamily h𝒜.toIsAlmostDisjointFamily he hr, ?_⟩
  intro S hS
  obtain ⟨A, hA, hAS⟩ := h𝒜.meets_infinite (e '' S) (hS.image he.injOn)
  have hAY : A ∈ support 𝒜 Y :=
    support_mono (hr ▸ image_subset_range e S) ⟨hA, hAS⟩
  exact ⟨e ⁻¹' A, ⟨A, hAY, rfl⟩, (infinite_preimage_inter_iff he A S).mpr hAS⟩

end TopologyByExample.MADSlicing

end
end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.MADLabelled
section _Consolidated_019

/-!
# An actual labelled maximal almost-disjoint family

The positive restriction from the splitting argument is enumerated by the
naturals, and its family and labels are transported along that enumeration.
The resulting maximal almost-disjoint family has every label represented
infinitely often on the support of every positive set. No existence or
labelling hypothesis is added to the construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Function

namespace TopologyByExample.MADSlicing

/-- The label of the original supported member, with a default off the pulled-back family. -/
def pullbackLabel (𝒜 : Set (Set ℕ)) (Y : Set ℕ) (e : ℕ → ℕ)
    (L : Set ℕ → ℕ) (B : Set ℕ) : ℕ := by
  classical
  exact if h : B ∈ pullbackFamily 𝒜 Y e then L h.choose else 0

/-- Pullback preserves the label of each supported member of an almost-disjoint family. -/
theorem pullbackLabel_preimage {𝒜 : Set (Set ℕ)} {Y : Set ℕ} {e : ℕ → ℕ}
    (h𝒜 : IsAlmostDisjointFamily 𝒜) (he : Injective e) (hr : range e = Y)
    (L : Set ℕ → ℕ) {A : Set ℕ} (hA : A ∈ support 𝒜 Y) :
    pullbackLabel 𝒜 Y e L (e ⁻¹' A) = L A := by
  classical
  have hB : e ⁻¹' A ∈ pullbackFamily 𝒜 Y e := ⟨A, hA, rfl⟩
  rw [pullbackLabel, dite_eq_left hB]
  exact congrArg L ((preimage_injOn_support h𝒜 he hr)
    hB.choose_spec.1 hA hB.choose_spec.2)

/-- Enumerating the positive restriction turns all its capturing labels into global slices. -/
theorem exists_globally_sliced_family :
    ∃ 𝒜 : Set (Set ℕ), IsMaximalAlmostDisjointFamily 𝒜 ∧ 𝒜.Infinite ∧
      ∃ L : Set ℕ → ℕ, ∀ n, Captures 𝒜 {A | A ∈ 𝒜 ∧ L A = n} univ := by
  classical
  obtain ⟨𝒜, hInf, h𝒜⟩ := exists_infinite_maximalAlmostDisjointFamily
  obtain ⟨Y, hY, L, hc⟩ := exists_slicing h𝒜 hInf
  let : Infinite Y := hY.infinite.to_subtype
  let e₀ : ℕ ≃ Y := Classical.choice inferInstance
  let e : ℕ → ℕ := fun n ↦ (e₀ n).val
  have he : Injective e := Subtype.val_injective.comp e₀.injective
  have hr : range e = Y := by
    ext y
    constructor
    · rintro ⟨n, rfl⟩
      exact (e₀ n).property
    · intro hy
      obtain ⟨n, hn⟩ := e₀.surjective ⟨y, hy⟩
      exact ⟨n, congrArg Subtype.val hn⟩
  let ℬ := pullbackFamily 𝒜 Y e
  let K := pullbackLabel 𝒜 Y e L
  have hℬ : IsMaximalAlmostDisjointFamily ℬ := maximal_pullbackFamily h𝒜 he hr
  have hℬInf : ℬ.Infinite := by
    have hp : Positive ℬ univ := (positive_pullbackFamily_iff
      h𝒜.toIsAlmostDisjointFamily he hr univ).mpr
      (by simpa only [image_univ, hr] using hY)
    exact hp.mono (support_subset ℬ univ)
  refine ⟨ℬ, hℬ, hℬInf, K, ?_⟩
  intro n S _ hS
  have hS' : Positive 𝒜 (e '' S) :=
    (positive_pullbackFamily_iff h𝒜.toIsAlmostDisjointFamily he hr S).mp hS
  have hp := hc n (e '' S) (hr ▸ image_subset_range e S) hS'
  let 𝒞 : Set (Set ℕ) := {A | A ∈ 𝒜 ∧ L A = n}
  have h𝒞 : IsAlmostDisjointFamily 𝒞 :=
    ⟨fun A hA ↦ h𝒜.infinite_members A hA.1,
      fun _ hA _ hB hne ↦ h𝒜.finite_inter hA.1 hB.1 hne⟩
  have hp' : Positive (pullbackFamily 𝒞 Y e) S :=
    (positive_pullbackFamily_iff h𝒞 he hr S).mpr hp
  apply hp'.family_mono
  rintro B ⟨A, hA, rfl⟩
  have hAY : A ∈ support 𝒜 Y := ⟨hA.1.1, hA.2⟩
  exact ⟨⟨A, hAY, rfl⟩,
    (pullbackLabel_preimage h𝒜.toIsAlmostDisjointFamily he hr L hAY).trans hA.1.2⟩

/-- The set-theoretic data of the van Douwen construction, with its proved slicing property. -/
structure LabelledFamily where
  /-- The actual maximal almost-disjoint family of subsets of the naturals. -/
  family : Set (Set ℕ)
  /-- Maximality in the usual infinite-intersection sense. -/
  maximal : IsMaximalAlmostDisjointFamily family
  /-- Infinitely many family members are present. -/
  infinite : family.Infinite
  /-- The prescribed limit of each family member. -/
  label : Set ℕ → ℕ
  /-- Every positive set is positive for each labelled subfamily. -/
  captures : ∀ n, Captures family {A | A ∈ family ∧ label A = n} univ

/-- A labelled family is obtained from maximality, positive diagonals and repeated splitting. -/
def labelledFamily : LabelledFamily := Classical.choice (by
  obtain ⟨𝒜, hm, hi, L, hc⟩ := exists_globally_sliced_family
  exact ⟨⟨𝒜, hm, hi, L, hc⟩⟩)

/-- Every natural number labels some member of a constructed labelled family. -/
theorem LabelledFamily.label_surjective (d : LabelledFamily) (n : ℕ) :
    ∃ A ∈ d.family, d.label A = n := by
  have hp := d.captures n univ subset_rfl
    (positive_univ d.maximal.toIsAlmostDisjointFamily d.infinite)
  obtain ⟨A, hA⟩ := hp.nonempty
  exact ⟨A, hA.1⟩

end TopologyByExample.MADSlicing

end
end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.ManyOriginsCardinality
section _Consolidated_020

/-!
# The line with two-to-continuum many origins

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
namespace TopologyByExample.ManyOriginsCardinality

/-- The set indexing the origins is uncountable. -/
theorem uncountableOrigins : Uncountable (Set ℝ) := by
  rw [← aleph0_lt_mk_iff, mk_set, mk_real]
  exact aleph0_lt_continuum.trans (cantor 𝔠)

/-- The line with the power set of the reals as origins has cardinality two to continuum. -/
theorem cardinal : #(LineWithOrigins (Set ℝ)) = 2 ^ 𝔠 := by
  apply le_antisymm
  · have h := mk_le_of_surjective
      (Quotient.mk_surjective (s := WithOrigins.setoid ℝ 0 (Set ℝ)))
    have he : #(Σ _ : Set ℝ, ℝ) = 2 ^ 𝔠 := by
      rw [mk_congr (Equiv.sigmaEquivProd (Set ℝ) ℝ), mk_prod, lift_id, lift_id,
        mk_set, mk_real]
      exact mul_eq_left (aleph0_le_continuum.trans (cantor 𝔠).le) (cantor 𝔠).le
        continuum_ne_zero
    exact h.trans_eq he
  · simpa only [mk_set, mk_real] using mk_le_of_injective
      (WithOrigins.origin_injective (X := ℝ) (p := 0) (I := Set ℝ))

/-- This source representative is larger than continuum. -/
theorem not_continuum : ¬ CardinalityContinuum (LineWithOrigins (Set ℝ)) := by
  unfold CardinalityContinuum
  rw [cardinal]
  exact (cantor 𝔠).ne'

/-- This source representative is not smaller than continuum. -/
theorem not_less : ¬ CardinalityLessThanContinuum (LineWithOrigins (Set ℝ)) := by
  unfold CardinalityLessThanContinuum
  rw [cardinal]
  exact (cantor 𝔠).le.not_gt

/-- This source representative attains the power-set upper bound. -/
theorem atMost : CardinalityAtMostTwoToContinuum (LineWithOrigins (Set ℝ)) := cardinal.le

end TopologyByExample.ManyOriginsCardinality

end

end _Consolidated_020

-- Source: TopologyByExample.Theorems.MichaelProductDiscreteGraph
section _Consolidated_021

/-!
# A closed discrete subgraph in the Michael product

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology Cardinal
namespace TopologyByExample.MichaelLineTimesIrrationals

private theorem mul_tail (n : ℕ) (f : ℕ → ℕ) :
    (digit f n : ℝ) * tail n f = 1 + tail (n+1) f := by
  rw [tail_eq n f, ← mul_assoc, mul_inv_cancel₀, one_mul]
  have := three_le_digit f n
  positivity

private theorem unequal_tails {n : ℕ} {f g : ℕ → ℕ} (hf : f n = 0) (hg : g n = 3) :
    tail n f ≠ tail n g := by
  intro he
  have h₀ := mul_tail n f
  have h₃ := mul_tail n g
  rw [he] at h₀
  simp [digit, hf, hg] at h₀ h₃
  have := tail_pos (n+1) f
  have := tail_le (n+1) g
  linarith

private def binaryInputs : Set (ℕ → ℕ) := {f | ∀ n, f n = 0 ∨ f n = 3}

private theorem engel_injOn_binary : binaryInputs.InjOn engel := by
  intro f hf g hg h
  have step (n : ℕ) (he : tail n f = tail n g) :
      f n = g n ∧ tail (n+1) f = tail (n+1) g := by
    have heq : f n = g n := by
      rcases hf n with hf₀ | hf₃ <;> rcases hg n with hg₀ | hg₃
      · exact hf₀.trans hg₀.symm
      · exact (unequal_tails hf₀ hg₃ he).elim
      · exact (unequal_tails hg₀ hf₃ he.symm).elim
      · exact hf₃.trans hg₃.symm
    refine ⟨heq, ?_⟩
    have hd : digit f n = digit g n := by simp only [digit, heq]
    have h₁ := mul_tail n f
    rw [he, hd, mul_tail] at h₁
    linarith
  have all_tails (n : ℕ) : tail n f = tail n g := by
    induction n with
    | zero => exact h
    | succ n ih => exact (step n ih).2
  exact funext fun n ↦ (step n (all_tails n)).1

/-- Restricting the graph of the Engel series to inputs with entries zero or three gives
a closed discrete subset of cardinality at least continuum. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set (MichaelLine × (ℕ → ℕ)), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  let G := {z : MichaelLine × (ℕ → ℕ) | MichaelLine.toReal z.1 = engel z.2 ∧ z.2 ∈ binaryInputs}
  have hC : IsClosed binaryInputs := by
    have he : binaryInputs = ⋂ n : ℕ, (fun f : ℕ → ℕ ↦ f n) ⁻¹' ({0, 3} : Set ℕ) := by
      ext f
      simp [binaryInputs]
    rw [he]
    exact isClosed_iInter fun n ↦ (Set.toFinite _).isClosed.preimage (continuous_apply n)
  refine ⟨G, isClosed_graph.inter (hC.preimage continuous_snd), ?_, ?_⟩
  · apply isDiscrete_iff_forall_mem_exists_isOpen.2
    intro z hz
    have hi : Irrational (MichaelLine.toReal z.1) := hz.1 ▸ irrational_engel z.2
    refine ⟨Prod.fst ⁻¹' {z.1}, (MichaelLine.isOpen_singleton hi).preimage continuous_fst, ?_⟩
    ext w
    change (w.1 = z.1 ∧ w ∈ G) ↔ w = z
    refine ⟨fun hw ↦ Prod.ext hw.1 (engel_injOn_binary hw.2.2 hz.2 ?_),
      by rintro rfl; exact ⟨rfl, hz⟩⟩
    exact hw.2.1.symm.trans ((congrArg MichaelLine.toReal hw.1).trans hz.1)
  · let bits (b : ℕ → Bool) (n : ℕ) : ℕ := if b n then 3 else 0
    let f (b : ℕ → Bool) : G := ⟨graphPoint (bits b), rfl, by
      intro n
      cases h : b n <;> simp [graphPoint, bits, h]⟩
    have hf : Function.Injective f := by
      intro a b he
      funext n
      have e := congrArg (fun z : G ↦ z.val.2 n) he
      change bits a n = bits b n at e
      cases ha : a n <;> cases hb : b n <;> simp_all [bits]
    have hc := Cardinal.mk_le_of_injective hf
    simpa [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat] using hc

end TopologyByExample.MichaelLineTimesIrrationals

end

end _Consolidated_021

-- Source: TopologyByExample.Theorems.PengChain
section _Consolidated_022

/-!
# Two traces above a closed ordinal

Apply Lucas Wiman's Moore oscillation chain to one row. The agreement along
the chain lets us use the last row simultaneously at the two endpoint columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- The endpoints of a chain of length `p` realize the desired difference on the
initial traces, with strict inequality at the last element of each trace. -/
theorem pair_prototype (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω)
    (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (X : Set Ω) (hX : ∀ γ, ∃ α ∈ X, γ < α) (p : ℕ)
    (F : Ω → Set Ω) (hF : ∀ ν, (F ν).Countable) :
    ∃ δ : Ω, Order.IsSuccLimit δ ∧ ClosedUnder F δ ∧
      ∃ a ∈ X, δ ≤ a ∧ ∃ b ∈ X, δ ≤ b ∧ ∃ c ∈ X, δ ≤ c ∧
        (∀ y ∈ ({b,c} : Set Ω), ∃ x ∈ L δ y, (∀ z ∈ L δ y, z ≤ x) ∧ e y x < e a x) ∧
        oscList (e a) (e c) ((L δ c).sort (· ≤ ·)) =
          oscList (e a) (e b) ((L δ b).sort (· ≤ ·)) + p := by
  let R : Set (Fin 1 → Ω) := {r | r 0 ∈ X}
  obtain ⟨G,hG,hg⟩ := exists_stepEq e L R X he hL
  obtain ⟨H,hH,hh⟩ := exists_stepGt e L R X he hL
  obtain ⟨δ,_,hδ,hclosed,hclub⟩ := exists_closedUnder (F ⊔ (G ⊔ H))
    (fun ν ↦ (hF ν).union ((hG ν).union (hH ν))) ⊥
  obtain ⟨hf,hgh⟩ := closedUnder_union.mp hclosed
  obtain ⟨hgδ,hhδ⟩ := closedUnder_union.mp hgh
  have hs : StepGt e L R X δ := by
    apply hh δ hδ hhδ
    intro β hβ
    obtain ⟨γ,hβγ,hγδ,hl,hc⟩ := hclub β hβ
    exact ⟨γ,hβγ,hγδ,hl,(closedUnder_union.mp (closedUnder_union.mp hc).2).2⟩
  obtain ⟨x,hx,hδx⟩ := hX δ
  obtain ⟨u,v,hm,_,ha,ht,ho⟩ := exists_chain e L R X (hg δ hδ hgδ) hs
    (fun _ ↦ x) hx (fun _ ↦ hδx.le) x hx hδx.le p
  let a := u (Fin.last p) 0
  have agree (i : Fin (p+1)) (z : Ω) (hz : z ∈ L δ (v i)) :
      e a z = e (u i 0) z := ((ha i _ (Fin.le_last i)).1 0).of_mem hz
  have last (i : Fin (p+1)) :
      ∃ y ∈ L δ (v i), (∀ z ∈ L δ (v i), z ≤ y) ∧ e (v i) y < e a y := by
    obtain ⟨y,hy,hymax,hylt⟩ := ht i 0
    exact ⟨y,hy,hymax,by rwa [agree i y hy]⟩
  have h0 := hm 0
  have hp := hm (Fin.last p)
  refine ⟨δ,hδ,hf,a,hp.1,hp.2.1 0,v 0,h0.2.2.1,h0.2.2.2,v (Fin.last p),
    hp.2.2.1,hp.2.2.2,?_,?_⟩
  · intro y hy
    rcases mem_insert_iff.mp hy with rfl | hy
    · exact last 0
    rw [mem_singleton_iff.mp hy]
    exact last _
  have heq : oscList (e a) (e (v 0)) ((L δ (v 0)).sort (· ≤ ·)) =
      oscList (e (u 0 0)) (e (v 0)) ((L δ (v 0)).sort (· ≤ ·)) :=
    oscList_congr (fun z hz ↦ agree 0 z (by simpa using hz)) (fun _ _ ↦ rfl)
  rw [heq]
  exact ho (Fin.last p) 0

end TopologyByExample.PengWu

end

end _Consolidated_022

-- Source: TopologyByExample.Theorems.PengReflect
section _Consolidated_023

/-!
# Reflection of finite arrays of walks on the countable ordinals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

variable {k l : ℕ} {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}

/-- A cut below a tuple, separating the initial traces from all later ones. -/
structure Cut (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (γ θ δ : Ω)
    (b : Fin l → Ω) : Prop where
  above : ∀ j, δ ≤ b j
  early : ∀ j, ∀ x ∈ L δ (b j), x < γ
  agree : ∀ j x, γ < x → x < δ → e (b j) x = e δ x
  late : ∀ ξ, θ < ξ → ξ < δ → ∀ x ∈ L ξ δ, γ < x

theorem cut_exists (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {δ : Ω} (hd : IsSuccLimit δ) {b : Fin l → Ω} (hb : ∀ j, δ ≤ b j) :
    ∃ γ < δ, ∃ θ < δ, Cut e L γ θ δ b := by
  obtain ⟨γ, hg, ht⟩ := exists_gt_of_finite hd
    (finite_iUnion fun j ↦ (he.finite_ne' (hb j)).union (L δ (b j)).finite_toSet)
    (fun x hx ↦ by
      obtain ⟨j, hm⟩ := mem_iUnion.mp hx
      exact hm.elim (fun h ↦ h.1) (fun h ↦ hL.lt_of_mem hd.bot_lt h))
  obtain ⟨θ, hθ, hh⟩ := hL.limit δ hd γ hg
  refine ⟨γ, hg, θ, hθ, hb, fun j x hx ↦ ht x (mem_iUnion.mpr ⟨j, .inr hx⟩),
    fun j x hx hx' ↦ ?_, hh⟩
  by_contra hn
  exact hx.not_gt (ht x (mem_iUnion.mpr ⟨j, .inl ⟨hx', hn⟩⟩))

/-- Finite arrays that occur at a reflection point can be reproduced arbitrarily high. -/
def Reflects (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω)
    (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)) (δ : Ω) : Prop :=
  ∀ γ < δ, ∀ θ < δ,
    (∀ a ∈ A, (∀ i, δ ≤ a i) → ∀ ν, ∃ a' ∈ A, (∀ i, ν < a' i) ∧
      ∀ i x, x < γ → e (a' i) x = e (a i) x) ∧
    (∀ b ∈ B, Cut e L γ θ δ b → ∀ ν, ∃ τ > ν, ∃ b' ∈ B, Cut e L γ θ τ b' ∧
      (∀ j, L τ (b' j) = L δ (b j)) ∧ ∀ j x, x < γ → e (b' j) x = e (b j) x)


private abbrev Data (l : ℕ) := Ω × Ω × (Fin l → Ω → ℕ) × (Fin l → Finset Ω)

private def valid (e : Ω → Ω → ℕ) (d : Data l) :=
  (∀ j, d.2.2.1 j ∈ range (restr e d.1)) ∧ ∀ j, ∀ x ∈ d.2.2.2 j, x < d.1

private theorem small (he : CoherentFTO e) (ν : Ω) :
    {d : Data l | valid e d ∧ max d.1 d.2.1 ≤ ν}.Countable := by
  refine ((OmegaOne.countable_Iic ν).biUnion fun γ _ ↦
    (countable_singleton γ).prod ((OmegaOne.countable_Iic ν).prod
      ((countable_pi fun _ ↦ countable_range_restr he γ).prod
        (countable_pi fun _ ↦ countable_finset_lt γ)))).mono ?_
  rintro ⟨γ, θ, f, s⟩ ⟨⟨hf, hs⟩, hr⟩
  exact mem_biUnion (x := γ) (max_le_iff.mp hr).1
    ⟨rfl, (max_le_iff.mp hr).2, hf, hs⟩

theorem reflection (he : CoherentFTO e) (L : Ω → Ω → Finset Ω)
    (A : Set (Fin k → Ω)) (B : Set (Fin l → Ω)) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → Reflects e L A B δ := by
  obtain ⟨F, hf, ha⟩ := reflect_unbounded_param he (k := k) fun p ↦
    {τ | ∃ a ∈ A, (∀ i, τ ≤ a i) ∧ ∀ i, restr e p.1 (a i) = p.2.2.2.1 i}
  let D (d : Data l) := {τ | ∃ b ∈ B, Cut e L d.1 d.2.1 τ b ∧
    (∀ j, L τ (b j) = d.2.2.2 j) ∧ ∀ j, restr e d.1 (b j) = d.2.2.1 j}
  obtain ⟨G, hg, hb⟩ := reflect_unbounded (P := {p : Data l // valid e p})
    (fun d ↦ max d.val.1 d.val.2.1)
    (fun ν ↦ ((small (l := l) he ν).preimage Subtype.val_injective).mono
      fun d hd ↦ show valid e d.val ∧ max d.val.1 d.val.2.1 ≤ ν from ⟨d.property, hd⟩)
    (fun d ↦ D d.val)
  refine ⟨F ⊔ G, fun ν ↦ (hf ν).union (hg ν), ?_⟩
  intro δ hc γ hγ θ hθ
  obtain ⟨h₁, h₂⟩ := closedUnder_union.mp hc
  constructor
  · intro a ham had ν
    let p : Param k := (γ, θ, 0, fun i ↦ restr e γ (a i), restr e γ γ, ∅)
    have hv : ParamValid e p := ⟨fun i ↦ restr_mem_range .., restr_mem_range ..,
      by simp [p]⟩
    have hu := ha δ h₁ p hv (max_lt hγ hθ) ⟨a, ham, had, fun _ ↦ rfl⟩
    obtain ⟨τ, ⟨a', ha', hτ, hr⟩, ht⟩ := not_bddAbove_iff.mp hu ν
    exact ⟨a', ha', fun i ↦ ht.trans_le (hτ i), fun i _ hx ↦ eq_of_restr_eq (hr i) hx⟩
  intro b hbm cut ν
  let d : Data l := (γ, θ, fun j ↦ restr e γ (b j), fun j ↦ L δ (b j))
  have hv : valid e d := ⟨fun j ↦ restr_mem_range .., cut.early⟩
  have hu := hb δ h₂ ⟨d, hv⟩ (max_lt hγ hθ) ⟨b, hbm, cut, fun _ ↦ rfl, fun _ ↦ rfl⟩
  obtain ⟨τ, ⟨b', hb', hτ, ht, hr⟩, hlt⟩ := not_bddAbove_iff.mp hu ν
  exact ⟨τ, hlt, b', hb', hτ, ht, fun j _ hx ↦ eq_of_restr_eq (hr j) hx⟩

end TopologyByExample.PengWu

end

end _Consolidated_023

-- Source: TopologyByExample.Theorems.PengThin
section _Consolidated_024

/-!
# Thinning two cofinal families

Choose a row and then a marked tuple beyond the row at each ordinal.
At closure points all choices from earlier stages lie below the current stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- Thin two families so that a row below the tuple also lies below its marker. -/
theorem thin_pairs {k l : ℕ} (A : Set (Fin k → Ω)) (T : Set (Ω × (Fin l → Ω)))
    (ha : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i) (ht : ∀ γ, ∃ p ∈ T, γ < p.1)
    (hb : ∀ p ∈ T, ∀ j, p.1 ≤ p.2 j) (hl : 0 < l) :
    ∃ A' ⊆ A, ∃ T' ⊆ T, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      (∀ γ, ∃ p ∈ T', γ < p.1) ∧
      ∀ a ∈ A', ∀ p ∈ T', (∀ i j, a i < p.2 j) → ∀ i, a i < p.1 := by
  choose a haA hag using ha
  have next (γ : Ω) : ∃ p ∈ T, γ < p.1 ∧ ∀ i, a γ i < p.1 := by
    obtain ⟨b,hb⟩ := (finite_range (a γ)).bddAbove
    obtain ⟨p,hp,h⟩ := ht (max γ b)
    exact ⟨p,hp,(le_max_left ..).trans_lt h,fun i ↦
      (hb (mem_range_self i)).trans_lt ((le_max_right ..).trans_lt h)⟩
  choose p hpT hpg hp using next
  let F (γ : Ω) := range (p γ).2
  let C := {δ | ClosedUnder F δ}
  have hc (γ : Ω) : ∃ δ ∈ C, γ < δ := by
    obtain ⟨δ,h,_,hd,_⟩ := exists_closedUnder F (fun _ ↦ countable_range _) γ
    exact ⟨δ,hd,h⟩
  refine ⟨a '' C,image_subset_iff.mpr (fun x _ ↦ haA x),p '' C,
    image_subset_iff.mpr (fun x _ ↦ hpT x),?_,?_,?_⟩
  · intro γ
    obtain ⟨δ,hd,h⟩ := hc γ
    exact ⟨_,mem_image_of_mem a hd,fun i ↦ h.trans (hag δ i)⟩
  · intro γ
    obtain ⟨δ,hd,h⟩ := hc γ
    exact ⟨_,mem_image_of_mem p hd,h.trans (hpg δ)⟩
  rintro _ ⟨α,hα,rfl⟩ _ ⟨β,hβ,rfl⟩ h i
  let j : Fin l := ⟨0,hl⟩
  rcases lt_trichotomy α β with hlt|rfl|hgt
  · exact (hp α i).trans (((hb _ (hpT α) j).trans_lt
      (hβ α hlt _ (mem_range_self j))).trans (hpg β))
  · exact hp α i
  exact ((hag α i).not_ge ((h i j).trans (hα β hgt _ (mem_range_self j))).le).elim

end TopologyByExample.PengWu

end

end _Consolidated_024

-- Source: TopologyByExample.Theorems.PengJoin
section _Consolidated_025

/-!
# A common oscillation increment after a cut

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

variable {k l : ℕ} {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}
  {γ θ δ τ : Ω} {a : Fin k → Ω} {b : Fin l → Ω}

/-- The last comparison in each column has a prescribed truth value. -/
def Aligned (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (δ : Ω)
    (a : Fin k → Ω) (b : Fin l → Ω) : Prop :=
  ∀ i, ∃ P : Prop, ∀ j, ∃ x ∈ L δ (b j), (∀ y ∈ L δ (b j), y ≤ x) ∧
    (e (a i) x ≤ e (b j) x ↔ P)

theorem Cut.join (h : Cut e L γ θ τ b) (hL : LowerTraceAxioms L)
    {α : Ω} (ha : θ < α) (ht : α < τ) (j : Fin l) :
    L α (b j) = L τ (b j) ∪ L α τ := by
  rw [hL.concat α τ _ ht.le (h.above j) (fun x hx y hy ↦
    (h.early j x hx).trans (h.late α ha ht y hy)), Finset.union_comm]

/-- Repeating a cut once gives all columns the same last point with the same value. -/
theorem align (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {A : Set (Fin k → Ω)} {B : Set (Fin l → Ω)} (hd : IsSuccLimit δ)
    (hr : Reflects e L A B δ) (a : Fin k → Ω) (hb : b ∈ B) (hu : ∀ j, δ ≤ b j) :
    ∃ b' ∈ B, (∀ j, δ ≤ b' j) ∧ Aligned e L δ a b' := by
  obtain ⟨γ, hg, θ, ht, h⟩ := cut_exists he hL hd hu
  obtain ⟨τ, hτ, b', hb', h', -, -⟩ := (hr γ hg θ ht).2 b hb h δ
  have hn := hL.nonempty δ τ hd.bot_lt hτ
  let x := (L δ τ).max' hn
  have hx : x ∈ L δ τ := Finset.max'_mem _ _
  have hxg := h'.late δ ht hτ x hx
  refine ⟨b', hb', fun j ↦ hτ.le.trans (h'.above j), fun i ↦
    ⟨e (a i) x ≤ e τ x, fun j ↦ ?_⟩⟩
  rw [h'.join hL ht hτ]
  refine ⟨x, Finset.mem_union_right _ hx, ?_, ?_⟩
  · intro y hy
    rcases Finset.mem_union.mp hy with h₁ | h₂
    · exact ((h'.early j y h₁).trans hxg).le
    exact Finset.le_max' _ _ h₂
  rw [h'.agree j x hxg ((hL.lt_of_mem hd.bot_lt hx).trans hτ)]



/-- The number of crossings before the common tail. -/
def initial (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (δ a b : Ω) :=
  oscList (e a) (e b) ((L δ b).sort (· ≤ ·))

private theorem increment (hL : LowerTraceAxioms L) {a' : Fin k → Ω} {b' : Fin l → Ω}
    (hc : Cut e L γ θ τ b') (hal : Aligned e L δ a b)
    (ht : ∀ j, L τ (b' j) = L δ (b j))
    (ha : ∀ i x, x < γ → e (a' i) x = e (a i) x)
    (hb : ∀ j x, x < γ → e (b' j) x = e (b j) x)
    (i : Fin k) (hs : θ < a' i) (hu : a' i < τ) :
    ∃ n, ∀ j, osc e L (a' i) (b' j) = initial e L δ (a i) (b j) + n := by
  classical
  obtain ⟨P, hp⟩ := hal i
  obtain ⟨y, ys, hy⟩ := List.exists_cons_of_ne_nil
    (sort_ne_nil (hL.nonempty _ _ (bot_le.trans_lt hs) hu))
  let n := oscList (e (a' i)) (e τ) (y :: ys) + if P ∧ e τ y < e (a' i) y then 1 else 0
  refine ⟨n, fun j ↦ ?_⟩
  have sep : ∀ x ∈ L τ (b' j), ∀ z ∈ L (a' i) τ, x < z := fun x hx z hz ↦
    (hc.early j x hx).trans (hc.late _ hs hu z hz)
  have he (x : Ω) (hx : x ∈ (L δ (b j)).sort (· ≤ ·)) : x < γ :=
    hc.early j x (by rw [ht]; exact (Finset.mem_sort _).mp hx)
  have hr (z : Ω) (hz : z ∈ y :: ys) : e (b' j) z = e τ z := by
    rw [← hy] at hz
    have hmem := (Finset.mem_sort _).mp hz
    exact hc.agree j z (hc.late _ hs hu z hmem)
      ((hL.lt_of_mem (bot_le.trans_lt hs) hmem).trans hu)
  obtain ⟨x, hx, hmax, htest⟩ := hp j
  have ht' := List.getLast?_eq_getLast_of_ne_nil
    (sort_ne_nil (show (L δ (b j)).Nonempty from ⟨x, hx⟩))
  obtain ⟨hm, hle⟩ := getLast?_sort ht'
  have hlast : ((L δ (b j)).sort (· ≤ ·)).getLast? = some x :=
    ht'.trans (congrArg some (le_antisymm (hmax _ hm) (hle _ hx)))
  have hxg := hc.early j x (by rwa [ht])
  unfold osc initial
  rw [hc.join hL hs hu, sort_union_of_lt _ _ sep, ht, hy, oscList_append, hlast,
    oscList_congr (fun z hz ↦ ha i z (he z hz)) (fun z hz ↦ hb j z (he z hz)),
    oscList_congr (fun _ _ ↦ rfl) hr]
  simp only [ha i x hxg, hb j x hxg, hr y (by simp), htest, n, add_assoc]


/-- Replicate an aligned finite array on cofinal subfamilies. Each row of the
array acquires one common summand, independent of the column. -/
theorem replicate (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    {A : Set (Fin k → Ω)} {B : Set (Fin l → Ω)} (hd : IsSuccLimit δ)
    (hr : Reflects e L A B δ) (ha : a ∈ A) (hu : ∀ i, δ ≤ a i)
    (hb : b ∈ B) (hv : ∀ j, δ ≤ b j) (hal : Aligned e L δ a b) (hl : 0 < l) :
    ∃ A' ⊆ A, ∃ B' ⊆ B, (∀ γ, ∃ a ∈ A', ∀ i, γ < a i) ∧
      (∀ γ, ∃ b ∈ B', ∀ j, γ < b j) ∧
      ∀ a' ∈ A', ∀ b' ∈ B', (∀ i j, a' i < b' j) → ∀ i, ∃ n, ∀ j,
        osc e L (a' i) (b' j) = initial e L δ (a i) (b j) + n := by
  obtain ⟨γ, hg, θ, ht, h⟩ := cut_exists he hL hd hv
  let R := {r ∈ A | (∀ i, θ < r i) ∧ ∀ i x, x < γ → e (r i) x = e (a i) x}
  let T := {p : Ω × (Fin l → Ω) | p.2 ∈ B ∧ Cut e L γ θ p.1 p.2 ∧
    (∀ j, L p.1 (p.2 j) = L δ (b j)) ∧ ∀ j x, x < γ → e (p.2 j) x = e (b j) x}
  have hr' (ν : Ω) : ∃ r ∈ R, ∀ i, ν < r i := by
    obtain ⟨r, hm, hn, hs⟩ := (hr γ hg θ ht).1 a ha hu (max ν θ)
    exact ⟨r, ⟨hm, fun i ↦ (max_lt_iff.mp (hn i)).2, hs⟩, fun i ↦ (max_lt_iff.mp (hn i)).1⟩
  have ht' (ν : Ω) : ∃ p ∈ T, ν < p.1 := by
    obtain ⟨τ, hn, u, hm, hu, hl, he⟩ := (hr γ hg θ ht).2 b hb h ν
    exact ⟨(τ, u), ⟨hm, hu, hl, he⟩, hn⟩
  obtain ⟨A', ha', T', ht'', hA, hT, hsep⟩ :=
    thin_pairs R T hr' ht' (fun _ h ↦ h.2.1.above) hl
  refine ⟨A', fun _ h ↦ (ha' h).1, Prod.snd '' T', ?_, hA, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact (ht'' hp).1
  · intro ν
    obtain ⟨p, hp, hn⟩ := hT ν
    exact ⟨_, mem_image_of_mem _ hp, fun j ↦ hn.trans_le ((ht'' hp).2.1.above j)⟩
  rintro r hm _ ⟨p, hp, rfl⟩ hs i
  obtain ⟨-, hc, htr, he⟩ := ht'' hp
  exact increment hL hc hal htr (ha' hm).2.2 he i ((ha' hm).2.1 i) (hsep r hm p hp hs i)

end TopologyByExample.PengWu

end

end _Consolidated_025

-- Source: TopologyByExample.Theorems.ScatteredObstructions
section _Consolidated_026

/-!
# Strong connectedness obstructions for scattered spaces

A scattered space admits no non-constant real-valued continuous function along any continuous path
and no non-constant real-valued continuous function on any connected locally connected space:

* `stronglyConnectedSpace_of_pathPreconnectedSpace_scatteredSpace`:
  every path-connected scattered space is strongly connected.
* `stronglyConnectedSpace_of_preconnectedSpace_locallyConnectedSpace_scatteredSpace`:
  every connected, locally connected, scattered space is strongly connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable preconnected subset of `ℝ` is a subsingleton. -/
private theorem subsingleton_of_isPreconnected_countable {s : Set ℝ}
    (hs : IsPreconnected s) (hc : s.Countable) : s.Subsingleton := by
  intro x hx y hy
  by_contra hne
  wlog hlt : x < y generalizing x y
  · exact this hy hx (Ne.symm hne) (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne))
  have hsub : Icc x y ⊆ s := hs.Icc_subset hx hy
  have hunc : ¬(Icc x y).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable]
    push Not
    rw [Cardinal.mk_Icc_real hlt]
    exact Cardinal.aleph0_lt_continuum
  exact hunc (hc.mono hsub)

/-- Along any continuous map `g : ℝ → X` into a scattered space, every continuous real-valued
function `f : C(X, ℝ)` is constant on every closed interval `[a, b]`. -/
private theorem apply_comp_const_of_scattered [ScatteredSpace X]
    (f : C(X, ℝ)) {g : ℝ → X} (hg : Continuous g) :
    ∀ a b : ℝ, a ≤ b → ∀ t ∈ Icc a b, f (g t) = f (g a) := by
  let P : Set X → Prop := fun W ↦
    IsOpen W ∧ ∀ a b : ℝ, a ≤ b → g '' Icc a b ⊆ W → ∀ t ∈ Icc a b, f (g t) = f (g a)
  let U : Set X := ⋃₀ {W : Set X | P W}
  have hU_open : IsOpen U := isOpen_sUnion fun _ hW ↦ hW.1
  have hU_const : ∀ a b : ℝ, a ≤ b → g '' Icc a b ⊆ U → ∀ t ∈ Icc a b, f (g t) = f (g a) := by
    intro a b hab hsub
    have hloc : IsLocallyConstant (fun t : Icc a b ↦ f (g t)) := by
      rw [IsLocallyConstant.iff_eventually_eq]
      intro t
      obtain ⟨W, hW, hgtW⟩ := hsub ⟨t.val, t.property, rfl⟩
      have hpre : IsOpen (g ⁻¹' W) := hW.1.preimage hg
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hpre t.val hgtW
      have hIcc_sub : Icc (t.val - ε / 2) (t.val + ε / 2) ⊆ g ⁻¹' W := by
        intro s hs
        apply hball
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        constructor <;> linarith [hs.1, hs.2]
      have hnhds : Ioo (t.val - ε / 2) (t.val + ε / 2) ∈ 𝓝 t.val :=
        Ioo_mem_nhds (by linarith) (by linarith)
      filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds hnhds] with s hs
      have hle : t.val - ε / 2 ≤ t.val + ε / 2 := by linarith
      have hg_sub : g '' Icc (t.val - ε / 2) (t.val + ε / 2) ⊆ W := image_subset_iff.mpr hIcc_sub
      have hs_eq := hW.2 (t.val - ε / 2) (t.val + ε / 2) hle hg_sub s.val ⟨hs.1.le, hs.2.le⟩
      have ht_eq := hW.2 (t.val - ε / 2) (t.val + ε / 2) hle hg_sub t.val ⟨by linarith, by linarith⟩
      exact hs_eq.trans ht_eq.symm
    have : PreconnectedSpace (Icc a b) :=
      Subtype.preconnectedSpace isPreconnected_Icc
    intro t ht
    exact hloc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ ⟨t, ht⟩)
      (mem_univ ⟨a, left_mem_Icc.mpr hab⟩)
  have hU_univ : U = univ := by
    by_contra hne
    have hcomp_ne : Uᶜ.Nonempty := nonempty_compl.mpr hne
    obtain ⟨p, hpU, V, hV, hVU⟩ := scatteredSpace_iff_exists_isolated.mp ‹_› Uᶜ hcomp_ne
    obtain ⟨V₀, hV₀sub, hV₀o, hpV₀⟩ := mem_nhds_iff.mp hV
    have hW'_eq : U ∪ V₀ = insert p U := by
      ext x
      constructor
      · rintro (hxU | hxV)
        · exact Or.inr hxU
        · by_cases hx : x ∈ U
          · exact Or.inr hx
          · exact Or.inl (mem_singleton_iff.mp (hVU ⟨hV₀sub hxV, hx⟩))
      · rintro (rfl | hxU)
        · exact Or.inr hpV₀
        · exact Or.inl hxU
    have hW'_open : IsOpen (insert p U) := hW'_eq ▸ hU_open.union hV₀o
    have hW'_P : P (insert p U) := by
      refine ⟨hW'_open, fun a b hab hsub ↦ ?_⟩
      have himg_conn : IsPreconnected ((f ∘ g) '' Icc a b) :=
        isPreconnected_Icc.image (f ∘ g) (f.continuous.comp hg).continuousOn
      have himg_sub : (f ∘ g) '' Icc a b ⊆
          ({f (g a), f (g b), f p} : Set ℝ) ∪ range (fun q : ℚ ↦ f (g q)) := by
        rintro _ ⟨t, ht, rfl⟩
        by_cases hta : t = a
        · exact Or.inl (Or.inl (by simp [hta]))
        by_cases htb : t = b
        · exact Or.inl (Or.inr (Or.inl (by simp [htb])))
        by_cases hgtU : g t ∈ U
        · have ht_Ioo : t ∈ Ioo a b :=
            ⟨lt_of_le_of_ne ht.1 (Ne.symm hta), lt_of_le_of_ne ht.2 htb⟩
          have hO : IsOpen (Ioo a b ∩ g ⁻¹' U) := isOpen_Ioo.inter (hU_open.preimage hg)
          obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hO t ⟨ht_Ioo, hgtU⟩
          obtain ⟨q₁, hq₁l, hq₁r⟩ := exists_rat_btwn (show t - ε / 2 < t by linarith)
          obtain ⟨q₂, hq₂l, hq₂r⟩ := exists_rat_btwn (show t < t + ε / 2 by linarith)
          have hq_sub : g '' Icc (q₁ : ℝ) (q₂ : ℝ) ⊆ U := by
            rintro _ ⟨s, hs, rfl⟩
            have hs_ball : s ∈ Metric.ball t ε := by
              rw [Metric.mem_ball, Real.dist_eq, abs_lt]
              constructor <;> linarith [hs.1, hs.2, hq₁l, hq₂r]
            exact (hball hs_ball).2
          have hft : f (g t) = f (g q₁) :=
            hU_const q₁ q₂ (hq₁r.trans hq₂l).le hq_sub t ⟨hq₁r.le, hq₂l.le⟩
          exact Or.inr ⟨q₁, hft.symm⟩
        · have hgp : g t = p := (hsub ⟨t, ht, rfl⟩).resolve_right hgtU
          exact Or.inl (Or.inr (Or.inr (by simp [hgp])))
      have himg_count : ((f ∘ g) '' Icc a b).Countable :=
        (((toFinite ({f (g a), f (g b), f p} : Set ℝ)).countable).union
          (countable_range _)).mono himg_sub
      have hss := subsingleton_of_isPreconnected_countable himg_conn himg_count
      intro t ht
      exact hss ⟨t, ht, rfl⟩ ⟨a, left_mem_Icc.mpr hab, rfl⟩
    have hp_in_U : p ∈ U := mem_sUnion.mpr ⟨insert p U, hW'_P, mem_insert p U⟩
    exact hpU hp_in_U
  intro a b hab
  exact hU_const a b hab (by simp [hU_univ])

/-- Every path-connected scattered space is strongly connected. -/
theorem stronglyConnectedSpace_of_pathPreconnectedSpace_scatteredSpace
    [PathPreconnectedSpace X] [ScatteredSpace X] : StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  obtain ⟨γ⟩ := PathPreconnectedSpace.joined x y
  let g : ℝ → X := fun r ↦ γ (Set.projIcc (0 : ℝ) 1 zero_le_one r)
  have hg : Continuous g := γ.continuous.comp continuous_projIcc
  have hconst :=
    apply_comp_const_of_scattered f hg 0 1 zero_le_one 1 (right_mem_Icc.mpr zero_le_one)
  have hg0 : g 0 = x := by simp [g]
  have hg1 : g 1 = y := by simp [g]
  rw [← hg0, ← hg1]
  exact hconst.symm

/-- Every continuous real-valued function on a locally connected scattered space is locally
constant. -/
theorem isLocallyConstant_of_locallyConnectedSpace_scatteredSpace
    [LocallyConnectedSpace X] [ScatteredSpace X] (f : C(X, ℝ)) :
    IsLocallyConstant f := by
  let U : Set X := {x : X | ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, f y = f x}
  have hU_open : IsOpen U := by
    rw [isOpen_iff_forall_mem_open]
    intro x ⟨V, hV, hxV, hVc⟩
    refine ⟨V, fun y hyV ↦ ⟨V, hV, hyV, fun z hzV ↦ (hVc z hzV).trans (hVc y hyV).symm⟩, hV, hxV⟩
  have hU_const : ∀ {K : Set X}, K ⊆ U → IsPreconnected K → ∀ x ∈ K, ∀ y ∈ K, f y = f x := by
    intro K hKU hK x hxK y hyK
    have hloc : IsLocallyConstant (fun z : K ↦ f z) := by
      rw [IsLocallyConstant.iff_eventually_eq]
      intro z
      obtain ⟨V, hV, hzV, hVc⟩ := hKU z.property
      filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds
        (hV.mem_nhds hzV)] with w hw
      exact hVc w.val hw
    have : PreconnectedSpace K := Subtype.preconnectedSpace hK
    exact hloc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ ⟨y, hyK⟩)
      (mem_univ ⟨x, hxK⟩)
  have hU_univ : U = univ := by
    by_contra hne
    obtain ⟨p, hpU, V, hV, hVU⟩ :=
      scatteredSpace_iff_exists_isolated.mp ‹_› Uᶜ (nonempty_compl.mpr hne)
    obtain ⟨C, hCV, hCo, hpC, hCc⟩ :=
      (locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹_› p V hV)
    have hCU : C \ {p} ⊆ U := by
      intro y ⟨hyC, hyp⟩
      by_contra hyU
      exact hyp (mem_singleton_iff.mp (hVU ⟨hCV hyC, hyU⟩))
    have hC_const : ∀ y ∈ C, f y = f p := by
      intro y hyC
      by_cases hyp : y = p
      · exact congrArg f hyp
      · have hCU_open : IsOpen (C ∩ U) := hCo.inter hU_open
        let K : Set X := connectedComponentIn (C ∩ U) y
        have hyK : y ∈ K := mem_connectedComponentIn ⟨hyC, hCU ⟨hyC, hyp⟩⟩
        have hK_sub : K ⊆ C ∩ U := connectedComponentIn_subset (C ∩ U) y
        have hK_open : IsOpen K := hCU_open.connectedComponentIn
        have hK_conn : IsPreconnected K := isPreconnected_connectedComponentIn
        have hp_cl : p ∈ closure K := by
          by_contra hp_ncl
          let W : Set X := ((C ∩ U) \ K) ∪ (C ∩ (closure K)ᶜ)
          have hCU_sdiff_open : IsOpen ((C ∩ U) \ K) := by
            rw [isOpen_iff_forall_mem_open]
            intro z ⟨hzCU, hzK⟩
            refine ⟨connectedComponentIn (C ∩ U) z, ?_, hCU_open.connectedComponentIn,
              mem_connectedComponentIn hzCU⟩
            intro w hw
            refine ⟨connectedComponentIn_subset _ _ hw, fun hwK ↦ hzK ?_⟩
            have heq : connectedComponentIn (C ∩ U) z = K :=
              (connectedComponentIn_eq hw).trans (connectedComponentIn_eq hwK).symm
            exact heq ▸ mem_connectedComponentIn hzCU
          have hW_open : IsOpen W :=
            hCU_sdiff_open.union (hCo.inter isClosed_closure.isOpen_compl)
          have hC_cov : C ⊆ K ∪ W := by
            intro z hzC
            by_cases hzK : z ∈ K
            · exact Or.inl hzK
            · right
              by_cases hzp : z = p
              · exact Or.inr ⟨hzC, hzp ▸ hp_ncl⟩
              · exact Or.inl ⟨⟨hzC, hCU ⟨hzC, hzp⟩⟩, hzK⟩
          obtain ⟨w, -, hwK, hwW⟩ := hCc.isPreconnected K W hK_open hW_open hC_cov
            ⟨y, hyC, hyK⟩ ⟨p, hpC, Or.inr ⟨hpC, hp_ncl⟩⟩
          rcases hwW with ⟨-, hw_nK⟩ | ⟨-, hw_ncl⟩
          · exact hw_nK hwK
          · exact hw_ncl (subset_closure hwK)
        have hK_pre : K ⊆ f ⁻¹' {f y} := fun z hzK ↦
          hU_const (hK_sub.trans inter_subset_right) hK_conn y hyK z hzK
        have hcl_pre : closure K ⊆ f ⁻¹' {f y} :=
          closure_minimal hK_pre (isClosed_singleton.preimage f.continuous)
        exact (hcl_pre hp_cl).symm
    exact hpU ⟨C, hCo, hpC, hC_const⟩
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  have hxU : x ∈ U := hU_univ.symm ▸ mem_univ x
  obtain ⟨V, hV, hxV, hVc⟩ := hxU
  filter_upwards [hV.mem_nhds hxV] with y hyV
  exact hVc y hyV

/-- Every connected, locally connected, scattered space is strongly connected. -/
theorem stronglyConnectedSpace_of_preconnectedSpace_locallyConnectedSpace_scatteredSpace
    [PreconnectedSpace X] [LocallyConnectedSpace X] [ScatteredSpace X] :
    StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  exact (isLocallyConstant_of_locallyConnectedSpace_scatteredSpace f).apply_eq_of_isPreconnected
    isPreconnected_univ (mem_univ x) (mem_univ y)

end TopologyByExample

end

end _Consolidated_026

-- Source: TopologyByExample.Theorems.ScatteredSobriety
section _Consolidated_027

/-!
# Sobriety of $T_1$ spaces whose irreducible sets are points

In a $T_1$ space the closure of a point is the point itself, so the space is sober exactly when
every nonempty irreducible closed set is a singleton. This file records three consequences.

* `soberSpace_of_subsingleton`: a $T_1$ space in which every preirreducible set has at most one
  point is sober.
* `soberSpace_of_scatteredSpace`: a scattered $T_1$ space is sober. In an irreducible set with two
  points, every open set meeting the set at a point `x` also meets it away from `x` (it meets the
  open set `{x}ᶜ` inside the irreducible set), so the set is dense in itself.
* `not_soberSpace_of_preirreducibleSpace`: a nontrivial $T_1$ space in which any two nonempty open
  sets meet is not sober, since the whole space is an irreducible closed set with more than one
  point.

These are short standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Sweep29BSober

open TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A $T_1$ space in which every preirreducible set has at most one point is sober. -/
theorem soberSpace_of_subsingleton [T1Space X]
    (h : ∀ S : Set X, IsPreirreducible S → S.Subsingleton) : SoberSpace X where
  sober {S} hS hSc := by
    obtain ⟨x, hx⟩ := hS.nonempty
    refine ⟨x, ?_⟩
    rw [IsGenericPoint, closure_singleton]
    exact ((h S hS.isPreirreducible).eq_singleton_of_mem hx).symm

/-- In a preirreducible set, a point `x` with an open set meeting the set only at `x` is the only
point of the set, provided points are closed. -/
theorem subsingleton_of_isolated [T1Space X] {S : Set X} (hS : IsPreirreducible S) {x : X}
    (hx : x ∈ S) {U : Set X} (hU : IsOpen U) (hxU : x ∈ U) (hUS : U ∩ S ⊆ {x}) :
    S.Subsingleton := by
  suffices ∀ y ∈ S, y = x from fun a ha b hb ↦ (this a ha).trans (this b hb).symm
  intro y hy
  by_contra hyx
  obtain ⟨z, hzS, hzU, hzx⟩ := hS U {x}ᶜ hU isOpen_compl_singleton ⟨x, hx, hxU⟩ ⟨y, hy, hyx⟩
  exact hzx (hUS ⟨hzU, hzS⟩)

/-- A scattered $T_1$ space is sober. -/
theorem soberSpace_of_scatteredSpace [T1Space X] [ScatteredSpace X] : SoberSpace X := by
  refine soberSpace_of_subsingleton fun S hS ↦ ?_
  by_contra hns
  have hpre : Preperfect S := by
    intro x hx
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
    by_contra hno
    push Not at hno
    exact hns (subsingleton_of_isolated hS hx hV hxV fun z ⟨hzV, hzS⟩ ↦ hno z ⟨hVU hzV, hzS⟩)
  have := ScatteredSpace.eq_empty_of_preperfect S hpre
  exact hns (this ▸ subsingleton_empty)

/-- A nontrivial $T_1$ space in which any two nonempty open sets meet is not sober. -/
theorem not_soberSpace_of_preirreducibleSpace [T1Space X] [PreirreducibleSpace X]
    [Nontrivial X] : ¬ SoberSpace X := by
  intro _
  have : IrreducibleSpace X := { toNonempty := inferInstance }
  obtain ⟨x, hx⟩ := QuasiSober.sober (S := (univ : Set X))
    (IrreducibleSpace.isIrreducible_univ X) isClosed_univ
  rw [IsGenericPoint, closure_singleton] at hx
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have ha : a ∈ ({x} : Set X) := hx ▸ mem_univ a
  have hb : b ∈ ({x} : Set X) := hx ▸ mem_univ b
  exact hab (ha.trans hb.symm)

end TopologyByExample.OpenProblems.Solutions.Sweep29BSober

end

end _Consolidated_027
