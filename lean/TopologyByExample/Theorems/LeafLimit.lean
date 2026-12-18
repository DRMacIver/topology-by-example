/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# A cofinite limit for the leaves of a duplicate

The leaves together with the tip form a compact subspace. Over a crowded
space this subspace is dense. Over an anticompact space, compact sets meet
the base in only finitely many points and compact sets missing the tip are finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Add isolated leaves and a common limit of the leaves. -/
inductive LeafLimit (X : Type*)
  /-- A point in the closed copy of the original space. -/
  | base (x : X)
  /-- An isolated point. -/
  | leaf (x : X)
  /-- The common limit. -/
  | tip

namespace LeafLimit

variable {X : Type*}

instance : Nonempty (LeafLimit X) := ⟨tip⟩

instance [Nonempty X] : Nontrivial (LeafLimit X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨tip, base x, by simp⟩

instance [Countable X] : Countable (LeafLimit X) := by
  let f : LeafLimit X → Option (X ⊕ X)
    | base x => some (.inl x)
    | leaf x => some (.inr x)
    | tip => none
  exact Function.Injective.countable (f := f) (by intro a b; cases a <;> cases b <;> simp [f])

variable [TopologicalSpace X]

instance : TopologicalSpace (LeafLimit X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧
    (∀ x, base x ∈ U → ∀ᶠ y in 𝓝[≠] x, leaf y ∈ U) ∧
    (tip ∈ U → ∀ᶠ y in cofinite, leaf y ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ univ_mem, fun _ ↦ univ_mem⟩
  isOpen_inter _ _ ha hb := ⟨ha.1.inter hb.1,
    fun x hx ↦ (ha.2.1 x hx.1).and (hb.2.1 x hx.2),
    fun hx ↦ (ha.2.2 hx.1).and (hb.2.2 hx.2)⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, fun x hx ↦ ?_, fun hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hs u hu).1
    · obtain ⟨u, hu, hx⟩ := hx
      exact ((hs u hu).2.1 x hx).mono fun _ hy ↦ ⟨u, hu, hy⟩
    · obtain ⟨u, hu, hx⟩ := hx
      exact ((hs u hu).2.2 hx).mono fun _ hy ↦ ⟨u, hu, hy⟩

/-- Leaves are isolated. -/
theorem open_leaf (x : X) : IsOpen ({leaf x} : Set (LeafLimit X)) := by
  change IsOpen (base ⁻¹' {leaf x}) ∧ _
  simp [preimage]

/-- The original space embeds as a closed subspace. -/
theorem embedding : IsClosedEmbedding (base : X → LeafLimit X) := by
  refine ⟨⟨⟨?_⟩, fun _ _ h ↦ base.inj h⟩, isOpen_compl_iff.mp ?_⟩
  · refine TopologicalSpace.ext (funext fun S ↦ propext ?_)
    rw [isOpen_induced_iff]
    constructor
    · intro h
      let V : Set (LeafLimit X) := {a | ∀ x, a = base x → x ∈ S}
      have hv : base ⁻¹' V = S := by ext; simp [V]
      exact ⟨V, ⟨hv.symm ▸ h, fun _ _ ↦ Eventually.of_forall (by simp [V]),
        fun _ ↦ Eventually.of_forall (by simp [V])⟩, hv⟩
    · rintro ⟨U, h, rfl⟩
      exact h.1
  change IsOpen (base ⁻¹' (range base)ᶜ) ∧ _
  simp

instance [T1Space X] : T1Space (LeafLimit X) where
  t1 a := by
    apply isOpen_compl_iff.mp
    refine ⟨?_, fun x _ ↦ ?_, fun _ ↦ ?_⟩
    · cases a with
      | base x =>
        simp only [preimage, mem_compl_iff, mem_singleton_iff, base.injEq]
        exact isOpen_compl_singleton
      | _ => simp [preimage]
    · cases a with
      | leaf y =>
        simp only [mem_compl_iff, mem_singleton_iff, leaf.injEq]
        by_cases h : x = y
        · subst y
          exact self_mem_nhdsWithin
        exact mem_nhdsWithin_of_mem_nhds (isOpen_compl_singleton.mem_nhds h)
      | _ => exact Eventually.of_forall (by simp)
    · cases a <;> simp [Filter.eventually_cofinite]

/-- The leaves converge to the tip. -/
theorem tendsto_leaf : Tendsto (leaf : X → LeafLimit X) cofinite (𝓝 tip) :=
  le_nhds_iff.mpr fun _ hm ho ↦ ho.2.2 hm

/-- Scatteredness is inherited by the original copy. -/
theorem scattered [ScatteredSpace (LeafLimit X)] : ScatteredSpace X :=
  ScatteredSpace.of_injective embedding.injective embedding.continuous

instance [T1Space X] [TotallyDisconnectedSpace X] :
    TotallyDisconnectedSpace (LeafLimit X) := by
  refine ⟨fun S _ hs ↦ ?_⟩
  by_cases hl : ∃ x, leaf x ∈ S
  · obtain ⟨x, hx⟩ := hl
    exact subsingleton_of_subset_singleton
      (hs.subset_isClopen ⟨isClosed_singleton, open_leaf x⟩ ⟨_, hx, rfl⟩)
  by_cases ht : tip ∈ S
  · refine subsingleton_of_subset_singleton (a := tip) fun a ha ↦ ?_
    by_contra h
    obtain ⟨b, hb, hu, hv⟩ := hs (range base)ᶜ {tip}ᶜ embedding.isClosed_range.isOpen_compl
      isOpen_compl_singleton (by rintro (_ | _ | _) _ <;> simp)
      ⟨tip, ht, by simp⟩ ⟨a, ha, h⟩
    cases b with
    | base x => exact hu (mem_range_self x)
    | leaf x => exact hl ⟨x, hb⟩
    | tip => exact hv rfl
  refine (embedding.isEmbedding.isTotallyDisconnected_range.mpr inferInstance) S ?_ hs
  rintro (x | x | _) hx
  · exact mem_range_self _
  · exact (hl ⟨x, hx⟩).elim
  · exact (ht hx).elim

/-- The compact set of leaves and the tip is dense over a crowded space. -/
theorem pseudocompact (hi : ¬ HasIsolatedPoint X) : PseudocompactSpace (LeafLimit X) := by
  refine ⟨fun f ↦ ?_⟩
  have hc := tendsto_leaf.isCompact_insert_range_of_cofinite.image f.continuous
  have hsub : range f ⊆ f '' insert tip (range leaf) := by
    rintro _ ⟨(x | x | _), rfl⟩
    · have : NeBot (𝓝[≠] x) := ⟨fun h ↦ hi ⟨x, (isOpen_singleton_iff_punctured_nhds x).mpr h⟩⟩
      have ht : Tendsto leaf (𝓝[≠] x) (𝓝 (base x)) :=
        le_nhds_iff.mpr fun _ hm ho ↦ ho.2.1 x hm
      exact hc.isClosed.mem_of_tendsto ((f.continuous.tendsto _).comp ht)
        (Eventually.of_forall fun y ↦ mem_image_of_mem f (mem_insert_of_mem _ (mem_range_self y)))
    · exact mem_image_of_mem f (mem_insert_of_mem _ (mem_range_self x))
    · exact mem_image_of_mem f (mem_insert _ _)
  exact ⟨hc.bddAbove.mono hsub, hc.bddBelow.mono hsub⟩

private theorem compact_of_tip {K : Set (LeafLimit X)} (ht : tip ∈ K)
    (hb : (base ⁻¹' K).Finite) : IsCompact K := by
  let f : (leaf ⁻¹' K) → X := Subtype.val
  have hf : Function.Injective f := Subtype.val_injective
  have hc := (tendsto_leaf.comp hf.tendsto_cofinite).isCompact_insert_range_of_cofinite
  have he : K = (insert tip (range (leaf ∘ f))) ∪ base '' (base ⁻¹' K) := by
    ext a
    cases a <;> simp [f, ht]
  exact he.symm ▸ hc.union (hb.image base).isCompact

private theorem finite_of_missing [AnticompactSpace X] {K : Set (LeafLimit X)}
    (hk : IsCompact K) (ht : tip ∉ K) : K.Finite := by
  cases isEmpty_or_nonempty X with
  | inl h =>
    refine finite_empty.subset ?_
    rintro (x | x | _) hx <;> first | exact isEmptyElim x | exact ht hx
  | inr h =>
    obtain ⟨x⟩ := h
    let p : LeafLimit X → X
      | base z | leaf z => z
      | tip => x
    have hp : ContinuousOn p K := by
      intro a ha
      apply ContinuousAt.continuousWithinAt
      apply le_nhds_iff.mpr
      intro U hu ho
      have hv : IsOpen (p ⁻¹' U \ {tip}) := by
        refine ⟨?_, fun y hy ↦ ?_, fun h ↦ (h.2 rfl).elim⟩
        · simpa [p, preimage] using ho
        · exact Eventually.mono
            (mem_nhdsWithin_of_mem_nhds (ho.mem_nhds hy.1) : ∀ᶠ z in 𝓝[≠] y, z ∈ U)
            (fun _ hz ↦ ⟨hz, by simp⟩)
      change p ⁻¹' U ∈ 𝓝 a
      exact mem_of_superset (hv.mem_nhds ⟨hu, fun he ↦ ht (he ▸ ha)⟩) sdiff_subset
    have hfin := AnticompactSpace.finite_of_isCompact _ (hk.image_of_continuousOn hp)
    refine ((hfin.image base).union (hfin.image leaf)).subset ?_
    rintro (y | y | _) hy
    · exact .inl ⟨y, mem_image_of_mem p hy, rfl⟩
    · exact .inr ⟨y, mem_image_of_mem p hy, rfl⟩
    · exact (ht hy).elim

instance [AnticompactSpace X] : CoherentSpace (LeafLimit X) := by
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  by_cases h : tip ∈ K
  · by_cases g : tip ∈ L
    · exact compact_of_tip ⟨h, g⟩ ((AnticompactSpace.finite_of_isCompact _
        (embedding.isCompact_preimage hk)).subset (preimage_mono inter_subset_left))
    exact ((finite_of_missing hl g).subset inter_subset_right).isCompact
  exact ((finite_of_missing hk h).subset inter_subset_left).isCompact

/-- The tip is isolated if there are no leaves. -/
theorem isolated : HasIsolatedPoint (LeafLimit X) := by
  cases isEmpty_or_nonempty X with
  | inr h =>
    obtain ⟨x⟩ := h
    exact ⟨leaf x, open_leaf x⟩
  | inl h =>
    exact ⟨tip, ⟨by simp [preimage], fun x ↦ isEmptyElim x,
      fun _ ↦ Eventually.of_forall fun x ↦ isEmptyElim x⟩⟩

/-- First countability passes to the embedded copy. -/
theorem firstCountable [FirstCountableTopology (LeafLimit X)] : FirstCountableTopology X :=
  embedding.isInducing.firstCountableTopology

/-- Over a crowded T₁ space a regular open set containing the tip must contain
the whole base. Thus semiregularity forces the base to be empty. -/
theorem discrete_of_semiregular [T1Space X] [SemiregularSpace (LeafLimit X)]
    (hi : ¬ HasIsolatedPoint X) : DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  obtain ⟨V, hv, ht, hs⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show tip ∈ (range (base : X → LeafLimit X))ᶜ by simp) embedding.isClosed_range.isOpen_compl
  have ho := (show IsRegularOpen V from hv).isOpen
  have he (y : X) : ∀ᶠ z in 𝓝[≠] y, leaf z ∈ V := nhdsNE_le_cofinite y (ho.2.2 ht)
  let W := V ∪ range (base : X → LeafLimit X)
  have hw : IsOpen W := by
    exact ⟨by simp [W], fun y _ ↦ (he y).mono fun _ h ↦ .inl h,
      fun _ ↦ (ho.2.2 ht).mono fun _ h ↦ .inl h⟩
  have hc : W ⊆ closure V := by
    rintro _ (h | ⟨y, rfl⟩)
    · exact subset_closure h
    have : NeBot (𝓝[≠] y) := ⟨fun h ↦ hi ⟨y, (isOpen_singleton_iff_punctured_nhds y).mpr h⟩⟩
    apply mem_closure_iff.mpr
    intro T hT hy
    obtain ⟨z, hz, hz'⟩ := ((hT.2.1 y hy).and (he y)).exists
    exact ⟨leaf z, hz, hz'⟩
  have hm := interior_maximal hc hw (show base x ∈ W from .inr (mem_range_self x))
  rw [show interior (closure V) = V from hv] at hm
  exact (hs hm (mem_range_self x)).elim

end LeafLimit

end TopologyByExample
