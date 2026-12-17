/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.TinyBundle035

/-!
# `TopologyByExample.Theorems.TinyBundle038`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.HereditarilyConnectedDispersion
section _Consolidated_001

/-!
# Cardinality criteria for biconnected hereditarily connected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [HereditarilyConnectedSpace X]

private theorem no_four_embedding [BiconnectedSpace X] (f : Fin 4 ↪ X) : False := by
  let s : Set X := {f 0, f 1}
  have h0 : f 0 ∈ s := by simp [s]
  have h1 : f 1 ∈ s := by simp [s]
  have h2 : f 2 ∈ sᶜ := by simp [s, f.injective.eq_iff]
  have h3 : f 3 ∈ sᶜ := by simp [s, f.injective.eq_iff]
  rcases BiconnectedSpace.partition_subsingleton s sᶜ
    (HereditarilyConnectedSpace.isPreconnected _) (HereditarilyConnectedSpace.isPreconnected _)
    disjoint_compl_right (union_compl_self _) with hs | ht
  · have he := f.injective (hs h0 h1)
    norm_num at he
  · have he := f.injective (ht h2 h3)
    norm_num at he

/-- A hereditarily connected biconnected space is finite. -/
theorem finite_of_hereditarilyConnected_biconnected [BiconnectedSpace X] : Finite X := by
  by_contra hn
  let : Infinite X := not_finite_iff_infinite.mp hn
  exact no_four_embedding (Fin.valEmbedding.trans (Infinite.natEmbedding X))

/-- A hereditarily connected space is biconnected exactly when it has at most three points. -/
theorem biconnectedSpace_iff_finite_card_le_three :
    BiconnectedSpace X ↔ Finite X ∧ Nat.card X ≤ 3 := by
  constructor
  · intro h
    have hF := finite_of_hereditarilyConnected_biconnected (X := X)
    refine ⟨hF, ?_⟩
    let : Fintype X := Fintype.ofFinite X
    by_contra! hn
    have hle : Fintype.card (Fin 4) ≤ Fintype.card X := by
      rw [Fintype.card_fin]
      rw [Nat.card_eq_fintype_card] at hn
      omega
    exact no_four_embedding (Function.Embedding.nonempty_of_card_le hle).some
  · rintro ⟨_, h⟩
    let : PreconnectedSpace X := ⟨HereditarilyConnectedSpace.isPreconnected _⟩
    exact DispersionExamples.biconnected_of_card_le_three h

/-- A hereditarily connected space has a dispersion point exactly when it has one or two points. -/
theorem hasDispersionPoint_iff_finite_card_le_two :
    HasDispersionPoint X ↔ Nonempty X ∧ Finite X ∧ Nat.card X ≤ 2 := by
  constructor
  · intro h
    obtain ⟨x, hx⟩ := h.exists_point
    have hF := finite_of_hereditarilyConnected_biconnected (X := X)
    refine ⟨⟨x⟩, hF, ?_⟩
    have hs := hx _ subset_rfl (HereditarilyConnectedSpace.isPreconnected _)
    have hn := ncard_le_one_iff_subsingleton.mpr hs
    rw [ncard_compl, ncard_singleton] at hn
    omega
  · rintro ⟨_, _, h⟩
    let : PreconnectedSpace X := ⟨HereditarilyConnectedSpace.isPreconnected _⟩
    exact DispersionExamples.dispersion_of_card_le_two h

/-- The right-order three-point chain is biconnected. -/
theorem three_point_chain_biconnected : BiconnectedSpace (WithUpper (Fin 3)) := by
  let : HereditarilyConnectedSpace (WithUpper (Fin 3)) :=
    RightOrderTopologies.hereditarilyConnectedSpace
  apply biconnectedSpace_iff_finite_card_le_three.mpr
  refine ⟨Finite.of_equiv (Fin 3) WithUpper.toUpper, ?_⟩
  rw [Nat.card_congr WithUpper.toUpper.symm]
  norm_num

/-- The right-order three-point chain has no dispersion point. -/
theorem three_point_chain_not_hasDispersionPoint : ¬ HasDispersionPoint (WithUpper (Fin 3)) := by
  let : HereditarilyConnectedSpace (WithUpper (Fin 3)) :=
    RightOrderTopologies.hereditarilyConnectedSpace
  intro h
  have hn := (hasDispersionPoint_iff_finite_card_le_two.mp h).2.2
  rw [Nat.card_congr WithUpper.toUpper.symm] at hn
  norm_num at hn

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.IndiscreteFactorArcs
section _Consolidated_002

/-!
# Arcs in products with an indiscrete factor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [IndiscreteTopology Y]

private noncomputable def changeLabel (i j : Y) : Path i j where
  toFun := fun t ↦ if t = 0 then i else j
  continuous_toFun := continuous_of_indiscreteTopology
  source' := by simp
  target' := by simp

/-- The product of a nontrivial arc-connected space with an indiscrete space is arc connected. -/
theorem injectivelyPathConnectedSpace_prod_indiscrete [InjectivelyPathConnectedSpace X]
    [Nontrivial X] :
    InjectivelyPathConnectedSpace (X × Y) := by
  refine ⟨fun ⟨x, i⟩ ⟨y, j⟩ hxy ↦ ?_⟩
  by_cases he : x = y
  · subst y
    obtain ⟨w, hw⟩ := exists_ne x
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x w hw.symm
    let a := p.prod (Path.refl i)
    let b := p.symm.prod (changeLabel i j)
    have ha : Function.Injective a := fun _ _ hh ↦ hp (congrArg Prod.fst hh)
    have hb : Function.Injective b := fun _ _ hh ↦
      (hp.comp unitInterval.symm_bijective.injective) (congrArg Prod.fst hh)
    refine ⟨a.trans b, injective_path_trans a b ha hb ?_⟩
    intro s t h
    by_cases ht : t = 0
    · subst t
      exact ⟨ha (h.trans (b.source.trans a.target.symm)), rfl⟩
    · have hl := congrArg Prod.snd h
      change i = (if t = 0 then i else j) at hl
      exact (hxy (Prod.ext rfl (by simpa [ht] using hl))).elim
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y he
    exact ⟨p.prod (changeLabel i j), fun _ _ hh ↦ hp (congrArg Prod.fst hh)⟩

/-- If every nonempty open set in a locally arc-connected space has at least two points,
its product with any indiscrete space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_prod_indiscrete
    [LocallyInjectivelyPathConnectedSpace X]
    (hn : ∀ U : Set X, IsOpen U → U.Nonempty → U.Nontrivial) :
    LocallyInjectivelyPathConnectedSpace (X × Y) := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨A, B, hAo, hBo, hxA, hxB, hAB⟩ := isOpen_prod_iff.mp hU x.1 x.2 hx
  obtain ⟨C, hCo, hxC, hCA, hC⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x.1 A hAo hxA
  have := hC
  have := (hn C hCo ⟨x.1, hxC⟩).coe_sort
  refine ⟨C ×ˢ B, hCo.prod hBo, ⟨hxC, hxB⟩, (prod_mono hCA subset_rfl).trans hAB, ?_⟩
  exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.prod C B)).mpr
    injectivelyPathConnectedSpace_prod_indiscrete

/-- Every nonempty open subset of a nontrivial arc-connected space has two distinct points. -/
theorem nontrivial_open_of_injectivelyPathConnectedSpace [InjectivelyPathConnectedSpace X]
    [Nontrivial X]
    {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) : U.Nontrivial := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hy.symm
  by_contra h
  have hs : U.Subsingleton := by
    intro a ha b hb
    by_contra hab
    exact h ⟨a, ha, b, hb, hab⟩
  have he : p ⁻¹' U = {0} := by
    ext t
    constructor
    · intro ht
      exact hp ((hs ht hx).trans p.source.symm)
    · rintro rfl
      simpa only [mem_preimage, p.source] using hx
  have ho : IsOpen ({0} : Set unitInterval) := he ▸ hU.preimage p.continuous
  have hall : ({0} : Set unitInterval) = univ :=
    IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty 0)
  have : (1 : unitInterval) ∈ ({0} : Set unitInterval) := hall ▸ mem_univ 1
  exact one_ne_zero this

/-- A nontrivial arc-connected locally arc-connected space remains locally arc connected
when multiplied by an indiscrete space. -/
theorem locallyInjectivelyPathConnectedSpace_injectivelyPathConnected_prod_indiscrete
    [InjectivelyPathConnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] [Nontrivial X] :
    LocallyInjectivelyPathConnectedSpace (X × Y) :=
  locallyInjectivelyPathConnectedSpace_prod_indiscrete fun _ hU hne ↦
    nontrivial_open_of_injectivelyPathConnectedSpace hU hne

/-- The real line times an indiscrete space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_real_prod_indiscrete :
    LocallyInjectivelyPathConnectedSpace (ℝ × Y) := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  apply locallyInjectivelyPathConnectedSpace_prod_indiscrete
  intro U hU hne
  obtain ⟨a, b, hab, hsub⟩ := hU.exists_Ioo_subset hne
  exact (Ioo_infinite hab).nontrivial.mono hsub

/-- The real line times an indiscrete space is arc connected. -/
theorem injectivelyPathConnectedSpace_real_prod_indiscrete : InjectivelyPathConnectedSpace (ℝ × Y)
    := by
  let : InjectivelyPathConnectedSpace ℝ := injectivelyPathConnectedSpace_of_real_vector_space
  exact injectivelyPathConnectedSpace_prod_indiscrete

/-- An indiscrete space times a nontrivial arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace_indiscrete_prod [InjectivelyPathConnectedSpace X]
    [Nontrivial X] :
    InjectivelyPathConnectedSpace (Y × X) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.prodComm Y X)).mpr
    injectivelyPathConnectedSpace_prod_indiscrete

/-- An indiscrete space times a nontrivial arc-connected locally arc-connected space
is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_indiscrete_prod_injectivelyPathConnected
    [InjectivelyPathConnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] [Nontrivial X] :
    LocallyInjectivelyPathConnectedSpace (Y × X) :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (Homeomorph.prodComm Y X)).mpr
    locallyInjectivelyPathConnectedSpace_injectivelyPathConnected_prod_indiscrete

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PortAdjunctionSeparation
section _Consolidated_003

/-!
# `TopologyByExample.Theorems.PortAdjunctionSeparation`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DiscreteTraceExtensions
section _Consolidated_001

/-!
# Extending prescribed traces on a closed discrete subspace

Separated neighbourhoods and open envelopes of decreasing closed sets can be chosen with
prescribed traces on a closed discrete subspace. These extensions allow compatible choices in
an adjunction of spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.PortAdjunction

variable {Y : Type*} [TopologicalSpace Y] {P : Set Y}

/-- Each subset of a closed discrete subspace is closed in the ambient space. -/
theorem isClosed_port_subset [DiscreteTopology P] (hP : IsClosed P) {A : Set Y} (hA : A ⊆ P) :
    IsClosed A := by
  have he : Subtype.val '' (Subtype.val ⁻¹' A : Set P) = A := by
    ext x
    exact ⟨fun ⟨_, hx, he⟩ ↦ he ▸ hx, fun hx ↦ ⟨⟨x, hA hx⟩, hx, rfl⟩⟩
  rw [← he]
  exact hP.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_discrete _)

/-- In a completely normal space two separated sets have disjoint open neighbourhoods with
prescribed traces on a closed discrete subspace, provided the traces avoid the opposite closures. -/
theorem exists_open_separation_with_traces [CompletelyNormalSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) {E F S T : Set Y} (hEF : Disjoint (closure E) F)
    (hFE : Disjoint E (closure F)) (hSP : S ⊆ P) (hTP : T ⊆ P)
    (hES : E ∩ P ⊆ S) (hFT : F ∩ P ⊆ T) (hST : Disjoint S T)
    (hSF : Disjoint S (closure F)) (hET : Disjoint (closure E) T) :
    ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ E ⊆ U ∧ F ⊆ V ∧ Disjoint U V ∧
      (∀ p ∈ P, p ∈ U ↔ p ∈ S) ∧ (∀ p ∈ P, p ∈ V ↔ p ∈ T) := by
  have hS := hP _ hSP
  have hT := hP _ hTP
  have h₁ : Disjoint (closure (E ∪ S)) (F ∪ T) := by
    rw [closure_union, hS.closure_eq, disjoint_union_left, disjoint_union_right,
      disjoint_union_right]
    exact ⟨⟨hEF, hET⟩, hSF.mono_right subset_closure, hST⟩
  have h₂ : Disjoint (E ∪ S) (closure (F ∪ T)) := by
    rw [closure_union, hT.closure_eq, disjoint_union_left, disjoint_union_right,
      disjoint_union_right]
    exact ⟨⟨hFE, hET.mono_left subset_closure⟩, hSF, hST⟩
  obtain ⟨U, V, hU, hV, hEU, hFV, hUV⟩ := separatedNhds_iff_disjoint.2 (completely_normal h₁ h₂)
  refine ⟨U \ (P \ S), V \ (P \ T), hU.sdiff (hP _ sdiff_subset),
    hV.sdiff (hP _ sdiff_subset), ?_, ?_,
    hUV.mono sdiff_subset sdiff_subset, ?_, ?_⟩
  · exact fun x hx ↦ ⟨hEU (Or.inl hx), fun h ↦ h.2 (hES ⟨hx, h.1⟩)⟩
  · exact fun x hx ↦ ⟨hFV (Or.inl hx), fun h ↦ h.2 (hFT ⟨hx, h.1⟩)⟩
  · intro p hp
    exact ⟨fun h ↦ by_contra fun hs ↦ h.2 ⟨hp, hs⟩,
      fun hs ↦ ⟨hEU (Or.inr hs), fun h ↦ h.2 hs⟩⟩
  · intro p hp
    exact ⟨fun h ↦ by_contra fun ht ↦ h.2 ⟨hp, ht⟩,
      fun ht ↦ ⟨hFV (Or.inr ht), fun h ↦ h.2 ht⟩⟩

/-- A decreasing sequence of closed sets with empty intersection has decreasing open envelopes
with empty intersection in a countably metacompact space. -/
theorem exists_antitone_open_envelopes [CountablyMetacompactSpace Y] (F : ℕ → Set Y)
    (hF : ∀ n, IsClosed (F n)) (hm : Antitone F) (hi : (⋂ n, F n) = ∅) :
    ∃ G : ℕ → Set Y, (∀ n, IsOpen (G n)) ∧ (∀ n, F n ⊆ G n) ∧ Antitone G ∧
      (⋂ n, G n) = ∅ := by
  obtain ⟨U, hU, hFU, hiU⟩ := exists_open_supersets_of_countablyMetacompactSpace F hF hm hi
  refine ⟨fun n ↦ ⋂ i ∈ Finset.range (n + 1), U i,
    fun n ↦ isOpen_biInter_finset fun i _ ↦ hU i, ?_, ?_, ?_⟩
  · exact fun n x hx ↦ mem_iInter₂.mpr fun i hi ↦ hFU i (hm (by simpa using hi) hx)
  · intro m n h x hx
    exact mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp hx i
      (Finset.mem_range.mpr ((Finset.mem_range.mp hi).trans_le (by omega)))
  · apply eq_empty_of_forall_notMem
    intro x hx
    have h : x ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦
      mem_iInter₂.mp (mem_iInter.mp hx n) n (by simp)
    simp only [hiU, notMem_empty] at h

/-- Open envelopes with a prescribed decreasing null sequence of port traces. -/
theorem exists_open_envelopes_with_traces [CountablyMetacompactSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) (F S : ℕ → Set Y) (hF : ∀ n, IsClosed (F n)) (hFm : Antitone F)
    (hFi : (⋂ n, F n) = ∅) (hSP : ∀ n, S n ⊆ P) (hFS : ∀ n, F n ∩ P ⊆ S n)
    (hSm : Antitone S) (hSi : (⋂ n, S n) = ∅) :
    ∃ U : ℕ → Set Y, (∀ n, IsOpen (U n)) ∧ (∀ n, F n ⊆ U n) ∧ (⋂ n, U n) = ∅ ∧
      ∀ n p, p ∈ P → (p ∈ U n ↔ p ∈ S n) := by
  let K n := F n ∪ S n
  have hKi : (⋂ n, K n) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    by_cases hp : x ∈ P
    · have h : x ∈ ⋂ n, S n := mem_iInter.mpr fun n ↦
        (mem_iInter.mp hx n).elim (fun hf ↦ hFS n ⟨hf, hp⟩) id
      simp [hSi] at h
    · have h : x ∈ ⋂ n, F n := mem_iInter.mpr fun n ↦
        (mem_iInter.mp hx n).resolve_right (fun hs ↦ hp (hSP n hs))
      simp [hFi] at h
  obtain ⟨V, hV, hKV, hiV⟩ := exists_open_supersets_of_countablyMetacompactSpace K
    (fun n ↦ (hF n).union (hP _ (hSP n)))
    (fun _ _ h ↦ union_subset_union (hFm h) (hSm h)) hKi
  refine ⟨fun n ↦ V n \ (P \ S n), fun n ↦ (hV n).sdiff (hP _ sdiff_subset),
    ?_, ?_, ?_⟩
  · exact fun n x hx ↦ ⟨hKV n (Or.inl hx), fun h ↦ h.2 (hFS n ⟨hx, h.1⟩)⟩
  · apply eq_empty_of_forall_notMem
    intro x hx
    have h : x ∈ ⋂ n, V n := mem_iInter.mpr fun n ↦ (mem_iInter.mp hx n).1
    simp [hiV] at h
  · intro n p hp
    exact ⟨fun h ↦ by_contra fun hs ↦ h.2 ⟨hp, hs⟩,
      fun hs ↦ ⟨hKV n (Or.inr hs), fun h ↦ h.2 hs⟩⟩

end TopologyByExample.PortAdjunction

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PortAdjunctionSeparation
section _Consolidated_002

/-!
# Separation and countable metacompactness of port adjunctions

Open sets in the common space and in the attached copies glue when their traces agree. Choosing
separations with prescribed traces transfers complete normality, and choosing open envelopes of
decreasing closed sets in the same way transfers countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.PortAdjunction

variable {B Z Y : Type*} {P : Set Y} {attach : B → P → Z}

local notation "W" => PortAdjunction B Z P attach

/-- The set with prescribed membership on the spine and away from the ports in each copy. -/
def glueSet (U : Set Z) (V : B → Set Y) : Set W :=
  {x | match x with
    | .spine z => z ∈ U
    | .bulk b y => y.val ∈ V b}

private def traceSet (b : B) (U : Set Z) : Set Y :=
  Subtype.val '' ((attach b) ⁻¹' U)

private theorem traceSet_mem (b : B) (p : P) (U : Set Z) :
    p.val ∈ traceSet (attach := attach) b U ↔ attach b p ∈ U := by
  simp [traceSet]

variable [TopologicalSpace Z] [TopologicalSpace Y]

/-- Compatible open sets assemble to an open set of the adjunction. -/
theorem isOpen_glueSet {U : Set Z} {V : B → Set Y} (hU : IsOpen U) (hV : ∀ b, IsOpen (V b))
    (h : ∀ b (p : P), p.val ∈ V b ↔ attach b p ∈ U) :
    IsOpen (glueSet (attach := attach) U V) := by
  refine isOpen_iff.mpr ⟨hU, fun b ↦ ?_⟩
  convert hV b using 1
  ext y
  by_cases hy : y ∈ P
  · rw [mem_preimage, copy_port b (⟨y, hy⟩ : P)]
    exact (h b ⟨y, hy⟩).symm
  · rw [mem_preimage, copy_nonport b (⟨y, hy⟩ : ↥Pᶜ)]
    rfl

omit [TopologicalSpace Z] [TopologicalSpace Y] in
private theorem subset_glueSet {A : Set W} {U : Set Z} {V : B → Set Y}
    (hU : spine ⁻¹' A ⊆ U) (hV : ∀ b, copy b ⁻¹' A ⊆ V b) : A ⊆ glueSet U V := by
  rintro (z | ⟨b, y⟩) hx
  · exact hU hx
  · exact hV b (by simpa using hx : copy b y.val ∈ A)

private theorem glued_separation [CompletelyNormalSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) {E F : Set W} (hEF : Disjoint (closure E) F)
    (hFE : Disjoint E (closure F)) (hZ : SeparatedNhds (spine ⁻¹' E) (spine ⁻¹' F)) :
    SeparatedNhds E F := by
  obtain ⟨U, V, hU, hV, hEU, hFV, hUV⟩ := hZ
  let S := U \ (spine ⁻¹' closure F)
  let T := V \ (spine ⁻¹' closure E)
  have hES : spine ⁻¹' E ⊆ S := fun _ hx ↦ ⟨hEU hx, disjoint_left.mp hFE hx⟩
  have hFT : spine ⁻¹' F ⊆ T := fun _ hx ↦ ⟨hFV hx, disjoint_right.mp hEF hx⟩
  have hST : Disjoint S T := hUV.mono sdiff_subset sdiff_subset
  have hp (b : B) : ∃ G H : Set Y, IsOpen G ∧ IsOpen H ∧ copy b ⁻¹' E ⊆ G ∧
      copy b ⁻¹' F ⊆ H ∧ Disjoint G H ∧
      (∀ p : P, p.val ∈ G ↔ attach b p ∈ S) ∧ (∀ p : P, p.val ∈ H ↔ attach b p ∈ T) := by
    have hc := continuous_copy (attach := attach) b
    obtain ⟨G, H, hG, hH, hEG, hFH, hGH, hg, hh⟩ := exists_open_separation_with_traces hP
      ((hEF.preimage (copy b)).mono_left (hc.closure_preimage_subset E))
      ((hFE.preimage (copy b)).mono_right (hc.closure_preimage_subset F))
      (S := traceSet (attach := attach) b S) (T := traceSet (attach := attach) b T)
      (fun _ ⟨p, _, he⟩ ↦ he ▸ p.property)
      (fun _ ⟨p, _, he⟩ ↦ he ▸ p.property)
      (fun y ⟨hy, hp⟩ ↦ (traceSet_mem (attach := attach) b ⟨y, hp⟩ S).mpr <| hES <| by
        simpa only [mem_preimage, copy_port b (⟨y, hp⟩ : P)] using hy)
      (fun y ⟨hy, hp⟩ ↦ (traceSet_mem (attach := attach) b ⟨y, hp⟩ T).mpr <| hFT <| by
        simpa only [mem_preimage, copy_port b (⟨y, hp⟩ : P)] using hy)
      (disjoint_left.mpr fun _ ⟨p, hp, he⟩ ht ↦ disjoint_left.mp hST hp
        ((traceSet_mem (attach := attach) b p T).mp (he ▸ ht)))
      (disjoint_left.mpr fun _ ⟨p, hp, he⟩ hf ↦ hp.2 <| by
        have hx := hc.closure_preimage_subset F (he ▸ hf)
        simpa only [mem_preimage, copy_port] using hx)
      (disjoint_right.mpr fun _ ⟨p, hp, he⟩ he' ↦ hp.2 <| by
        have hx := hc.closure_preimage_subset E (he ▸ he')
        simpa only [mem_preimage, copy_port] using hx)
    exact ⟨G, H, hG, hH, hEG, hFH, hGH,
      fun p ↦ (hg p p.property).trans (traceSet_mem (attach := attach) b p S),
      fun p ↦ (hh p p.property).trans (traceSet_mem (attach := attach) b p T)⟩
  choose G H hG hH hEG hFH hGH hg hh using hp
  refine ⟨glueSet S G, glueSet T H,
    isOpen_glueSet (hU.sdiff (isClosed_closure.preimage continuous_spine)) hG hg,
    isOpen_glueSet (hV.sdiff (isClosed_closure.preimage continuous_spine)) hH hh,
    subset_glueSet hES hEG, subset_glueSet hFT hFH, disjoint_left.mpr ?_⟩
  rintro (z | ⟨b, y⟩)
  · exact fun hs ht ↦ disjoint_left.mp hST hs ht
  · exact fun hs ht ↦ disjoint_left.mp (hGH b) hs ht

/-- A normal spine with completely normal copies yields a normal adjunction. -/
theorem normalSpace [NormalSpace Z] [CompletelyNormalSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) : NormalSpace W where
  normal E F hE hF hd := glued_separation hP (by rwa [hE.closure_eq]) (by rwa [hF.closure_eq])
    (normal_separation (hE.preimage continuous_spine) (hF.preimage continuous_spine)
      (hd.preimage spine))

/-- Complete normality is preserved by attaching along a closed discrete subspace. -/
theorem completelyNormalSpace [CompletelyNormalSpace Z] [CompletelyNormalSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) : CompletelyNormalSpace W where
  completely_normal E F hEF hFE := separatedNhds_iff_disjoint.mp <| glued_separation hP hEF hFE <|
    separatedNhds_iff_disjoint.mpr (completely_normal
      ((hEF.preimage spine).mono_left (continuous_spine.closure_preimage_subset E))
      ((hFE.preimage spine).mono_right (continuous_spine.closure_preimage_subset F)))

/-- Countable metacompactness is preserved by attaching along a closed discrete subspace. -/
theorem countablyMetacompactSpace [CountablyMetacompactSpace Z] [CountablyMetacompactSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) : CountablyMetacompactSpace W := by
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hF hm hi
  obtain ⟨S, hS, hFS, hSm, hSi⟩ := exists_antitone_open_envelopes (fun n ↦ spine ⁻¹' F n)
    (fun n ↦ (hF n).preimage continuous_spine) (fun _ _ h ↦ preimage_mono (hm h))
    (by rw [← preimage_iInter, hi, preimage_empty])
  have hp (b : B) := exists_open_envelopes_with_traces hP (fun n ↦ copy b ⁻¹' F n)
    (fun n ↦ traceSet (attach := attach) b (S n)) (fun n ↦ (hF n).preimage (continuous_copy b))
    (fun _ _ h ↦ preimage_mono (hm h)) (by rw [← preimage_iInter, hi, preimage_empty])
    (fun n _ ⟨p, _, he⟩ ↦ he ▸ p.property) (fun n y ⟨hy, hp⟩ ↦
      (traceSet_mem (attach := attach) b ⟨y, hp⟩ (S n)).mpr <| hFS n <| by
        simpa only [mem_preimage, copy_port b (⟨y, hp⟩ : P)] using hy)
    (fun _ _ h ↦ image_mono (preimage_mono (hSm h))) (by
      apply eq_empty_of_forall_notMem
      intro y hy
      obtain ⟨p, _, he⟩ := mem_iInter.mp hy 0
      have hs : attach b p ∈ ⋂ n, S n := mem_iInter.mpr fun n ↦
        (traceSet_mem (attach := attach) b p _).mp (he ▸ mem_iInter.mp hy n)
      simp [hSi] at hs)
  choose V hV hFV hiV hVS using hp
  refine ⟨fun n ↦ glueSet (S n) (fun b ↦ V b n), fun n ↦ isOpen_glueSet (hS n) (hV · n)
    (fun b p ↦ (hVS b n p p.property).trans (traceSet_mem (attach := attach) b p (S n))),
    fun n ↦ subset_glueSet (hFS n) (hFV · n), eq_empty_of_forall_notMem ?_⟩
  rintro (z | ⟨b, y⟩) hx
  · have h : z ∈ ⋂ n, S n := mem_iInter.mpr fun n ↦ mem_iInter.mp hx n
    simp [hSi] at h
  · have h : y.val ∈ ⋂ n, V b n := mem_iInter.mpr fun n ↦ mem_iInter.mp hx n
    simp [hiV b] at h

end TopologyByExample.PortAdjunction

end
end _Consolidated_002

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ScatteredDoubleGraph
section _Consolidated_004

/-!
# The union of two graphs coinciding on a zero set

This subspace of a product has two closed sheets projecting homeomorphically onto the
base. A clopen set separating the two lifts of a point gives a clopen neighbourhood
of the point inside the cozero set of the defining function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
namespace TopologyByExample.DoubleGraph
variable {X : Type*} [TopologicalSpace X]

/-- Union of the zero graph with the graph of a continuous real function. -/
abbrev Space (f : C(X, ℝ)) := {z : X × ℝ // z.2 = 0 ∨ z.2 = f z.1}

variable (f : C(X, ℝ))

/-- Inclusion of the zero graph. -/
def lower (x : X) : Space f := ⟨(x,0), Or.inl rfl⟩

/-- Inclusion of the given graph. -/
def upper (x : X) : Space f := ⟨(x,f x), Or.inr rfl⟩

/-- Projection onto the domain of the function. -/
def proj (z : Space f) : X := z.val.1

theorem continuous_proj : Continuous (proj f) := continuous_fst.comp continuous_subtypeVal

theorem continuous_lower : Continuous (lower f) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

theorem continuous_upper : Continuous (upper f) :=
  (continuous_id.prodMk f.continuous).subtype_mk _

instance [Nonempty X] : Nonempty (Space f) := Nonempty.map (lower f) inferInstance

theorem isClosedEmbedding_lower : IsClosedEmbedding (lower f) := by
  refine ⟨Function.LeftInverse.isEmbedding
    (show Function.LeftInverse (proj f) (lower f) from fun _ ↦ rfl)
    (continuous_proj f) (continuous_lower f), ?_⟩
  have e : range (lower f) = (fun z : Space f ↦ z.val.2) ⁻¹' {0} := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      rfl
    · intro hz
      exact ⟨proj f z, Subtype.ext (Prod.ext rfl (Eq.symm hz))⟩
  rw [e]
  exact isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)

theorem isClosedEmbedding_upper : IsClosedEmbedding (upper f) := by
  refine ⟨Function.LeftInverse.isEmbedding
    (show Function.LeftInverse (proj f) (upper f) from fun _ ↦ rfl)
    (continuous_proj f) (continuous_upper f), ?_⟩
  have e : range (upper f) = {z : Space f | z.val.2 = f (proj f z)} := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      rfl
    · intro hz
      exact ⟨proj f z, Subtype.ext (Prod.ext rfl (Eq.symm hz))⟩
  rw [e]
  exact isClosed_eq (continuous_snd.comp continuous_subtypeVal) (f.continuous.comp
    (continuous_proj f))

instance [T1Space X] [ScatteredSpace X] : ScatteredSpace (Space f) :=
  scatteredSpace_of_continuous_of_finite_preimage (continuous_proj f) fun x ↦ by
    refine ((finite_singleton (lower f x)).insert (upper f x)).subset ?_
    rintro ⟨⟨s, t⟩, h | h⟩ hx
    · have hs : s = x := hx
      subst x
      exact Or.inr (Subtype.ext (Prod.ext rfl h))
    · have hs : s = x := hx
      subst x
      exact Or.inl (Subtype.ext (Prod.ext rfl h))

/-- The two sheets form a finite closed cover. -/
instance [CountablyMetacompactSpace X] : CountablyMetacompactSpace (Space f) := by
  let S : ℕ → Set (Space f) := fun n ↦ n.casesOn (range (lower f)) fun _ ↦ range (upper f)
  apply countablyMetacompactSpace_of_countable_closed_cover S
  · intro n
    cases n with
    | zero => exact (isClosedEmbedding_lower f).isClosed_range
    | succ n => exact (isClosedEmbedding_upper f).isClosed_range
  · apply eq_univ_of_forall
    rintro ⟨⟨x,y⟩, h | h⟩
    · exact mem_iUnion.mpr ⟨0, x, Subtype.ext (Prod.ext rfl h.symm)⟩
    · exact mem_iUnion.mpr ⟨1, x, Subtype.ext (Prod.ext rfl h.symm)⟩
  · intro n
    cases n with
    | zero => exact (Homeomorph.countablyMetacompactSpace_iff
        (isClosedEmbedding_lower f).isEmbedding.toHomeomorph).mp inferInstance
    | succ n => exact (Homeomorph.countablyMetacompactSpace_iff
        (isClosedEmbedding_upper f).isEmbedding.toHomeomorph).mp inferInstance

/-- In the absence of a clopen neighbourhood in the cozero set, the two lifts of a
point cannot be clopen-separated. -/
theorem not_totallySeparatedSpace {p : X} (hp : f p ≠ 0)
    (h : ∀ U : Set X, IsClopen U → p ∈ U → U ⊆ {x | f x ≠ 0} → False) :
    ¬TotallySeparatedSpace (Space f) := by
  intro ht
  have hne : upper f p ≠ lower f p := fun he ↦ hp (congrArg (fun z : Space f ↦ z.val.2) he)
  obtain ⟨C, hC, hu, hl⟩ := totallySeparatedSpace_iff_exists_isClopen.mp ht hne
  apply h _ ((hC.preimage (continuous_upper f)).inter (hC.preimage (continuous_lower f)).compl)
    ⟨hu,hl⟩
  intro x hx he
  have e : upper f x = lower f x := Subtype.ext (Prod.ext rfl he)
  have hux : upper f x ∈ C := hx.1
  exact hx.2 (e ▸ hux : lower f x ∈ C)

end TopologyByExample.DoubleGraph
end

end _Consolidated_004
