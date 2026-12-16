/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.Filter.CountableInter
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorff.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.OrderAndOrdinal.Bundle09`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BranchFan
section _Consolidated_001

/-!
# The countably branching fan

The nodes of a countably branching tree are isolated. All branches converge
to one additional point. Deleting the minimal nodes outside each compact
set gives a k-cover which cannot be thinned to a countable k-cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.BranchFan

/-- Write words with the most recently chosen letter first. -/
abbrev Node := List ℕ

/-- The tree and its single limit point. -/
inductive Space
  | pt (s : Node)
  | tip

open Space

instance : Nontrivial Space := ⟨pt [], tip, by simp⟩

instance : Countable Space := by
  let f : Space → Option Node
    | pt x => some x
    | tip => none
  exact Function.Injective.countable (f := f) (by
    intro a b h
    cases a <;> cases b <;> simp_all [f])

/-- Each step adds a single letter. -/
def Branch (s : ℕ → Node) : Prop := ∀ n, ∃ a, s (n+1) = a :: s n

private theorem grows {s : ℕ → Node} (h : Branch s) {i j : ℕ} (hij : i < j) :
    s i <:+ s j ∧ (s i).length < (s j).length := by
  induction j, hij using Nat.le_induction with
  | base =>
    obtain ⟨a, ha⟩ := h i
    rw [ha]
    exact ⟨List.suffix_cons _ _, by simp⟩
  | succ j _ ih =>
    obtain ⟨a, ha⟩ := h j
    rw [ha]
    exact ⟨ih.1.trans (List.suffix_cons _ _), by simpa using ih.2.le⟩

instance : TopologicalSpace Space where
  IsOpen U := tip ∈ U → ∀ s, Branch s → ∀ᶠ n in atTop, pt (s n) ∈ U
  isOpen_univ := fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial
  isOpen_inter U V hu hv h s hs := (hu h.1 s hs).and (hv h.2 s hs)
  isOpen_sUnion U hu h s hs := by
    obtain ⟨V, hv, ht⟩ := mem_sUnion.mp h
    exact ((hu V hv) ht s hs).mono fun _ hm ↦ mem_sUnion.mpr ⟨_, hv, hm⟩

/-- Neighbourhoods of the tip contain tails of all branches. -/
theorem open_iff {U : Set Space} :
    IsOpen U ↔ tip ∈ U → ∀ s, Branch s → ∀ᶠ n in atTop, pt (s n) ∈ U := Iff.rfl

private theorem tendsto {s : ℕ → Node} (h : Branch s) :
    Tendsto (pt ∘ s) atTop (𝓝 tip) :=
  tendsto_nhds.mpr fun _ ho ht ↦ (open_iff.mp ho) ht s h

private theorem closed_antichain (A : Set Space)
    (h : ∀ s t : Node, pt s ∈ A → pt t ∈ A → s <:+ t → ¬s.length < t.length) :
    IsClosed A := by
  refine isOpen_compl_iff.mp (open_iff.mpr ?_)
  intro _ s hs
  by_cases he : ∃ i, pt (s i) ∈ A
  · obtain ⟨i, hi⟩ := he
    filter_upwards [eventually_gt_atTop i] with j hj
    exact fun hm ↦ h _ _ hi hm (grows hs hj).1 (grows hs hj).2
  exact Eventually.of_forall fun i hp ↦ he ⟨i, hp⟩

instance : T1Space Space := by
  constructor
  intro x
  apply closed_antichain
  intro s t hs ht
  have he : s = t := pt.inj (hs.trans ht.symm)
  simp [he]

instance : AlmostDiscreteSpace Space := by
  refine ⟨tip, ?_, ?_⟩
  · intro h
    have hb : Branch (fun n ↦ List.replicate n 0) :=
      fun n ↦ ⟨0, List.replicate_succ⟩
    obtain ⟨n, hn⟩ := ((open_iff.mp h) (mem_singleton _) _ hb).exists
    simp at hn
  rintro (s | _) h
  · exact open_iff.mpr (by simp)
  exact (h rfl).elim

private theorem missing_child {K : Set Space} (hk : IsCompact K) (s : Node) :
    ∃ a, pt (a :: s) ∉ K := by
  let C := range (fun a ↦ pt (a :: s))
  have hc (A : Set Space) (h : A ⊆ C) : IsClosed A := by
    apply closed_antichain
    intro x y hx hy
    obtain ⟨a, ha⟩ := h hx
    obtain ⟨b, hb⟩ := h hy
    rw [← pt.inj ha, ← pt.inj hb]
    simp
  have hd : IsDiscrete C := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun A h ↦ ⟨A, hc _ h, inter_eq_self_of_subset_left h⟩
  have hi : C.Infinite := infinite_range_of_injective fun _ _ he ↦ by simpa using he
  by_contra! hall
  exact hi ((hk.of_isClosed_subset (hc _ Subset.rfl) (range_subset_iff.mpr hall)).finite hd)

/-- Remove exactly the minimal nodes outside the compact set. -/
private def neighbourhood (K : Set Space) : Set Space := insert tip
  {p | ∃ s, p = pt s ∧ (pt s ∈ K ∨ ∃ t : Node, t <:+ s ∧ t.length < s.length ∧ pt t ∉ K)}

private theorem node_mem {s : Node} {K : Set Space} :
    pt s ∈ neighbourhood K ↔ pt s ∈ K ∨
      ∃ t : Node, t <:+ s ∧ t.length < s.length ∧ pt t ∉ K := by
  simp [neighbourhood]

private theorem neighbourhood_open (K : Set Space) : IsOpen (neighbourhood K) := by
  apply isClosed_compl_iff.mp
  apply closed_antichain
  intro s t hs ht hst hlt
  exact ht (node_mem.mpr (.inr ⟨s, hst, hlt, fun h ↦ hs (node_mem.mpr (.inl h))⟩))

private theorem escape (K : ℕ → Set Space) (hk : ∀ n, IsCompact (K n)) :
    ∃ A : Set Space, IsCompact A ∧ ∀ n, ¬A ⊆ neighbourhood (K n) := by
  choose d hd using fun n s ↦ missing_child (hk n) s
  let s : ℕ → Node := Nat.rec [] fun n x ↦ d n x :: x
  have hs : Branch s := fun n ↦ ⟨d n (s n), rfl⟩
  refine ⟨_, (tendsto hs).isCompact_insert_range, fun n hn ↦ ?_⟩
  have ha (i : ℕ) := node_mem.mp (hn (Or.inr (mem_range_self i)))
  have h (i : ℕ) (t : Node) (ht : t <:+ s i) : pt t ∈ K n := by
    induction i generalizing t with
    | zero =>
      have he : t = [] := by simpa [s] using ht
      rw [he]
      simpa [s] using ha 0
    | succ i ih =>
      obtain ⟨a, he⟩ := hs i
      rw [he] at ht
      rcases List.suffix_cons_iff.mp ht with rfl | h'
      · rcases ha (i+1) with h' | ⟨y, hy, hy', hy''⟩
        · exact he ▸ h'
        rw [he] at hy hy'
        rcases List.suffix_cons_iff.mp hy with rfl | h''
        · exact (lt_irrefl _ hy').elim
        exact (hy'' (ih _ h'')).elim
      exact ih _ h'
  exact hd n (s n) (h (n+1) (s (n+1)) (by rfl))

/-- The neighbourhoods obtained by removing minimal omitted nodes form a k-cover,
but a single branch defeats any countable selection. -/
theorem not_kLindelof : ¬ CoverGames.CountableSubcover .compact Space := by
  intro h
  let U := neighbourhood '' {K | IsCompact K}
  have cover : CoverGames.Covers .compact U := by
    intro K hk
    refine ⟨_, ⟨K, hk, rfl⟩, ?_⟩
    rintro (s | _) hs
    · exact node_mem.mpr (.inl hs)
    exact mem_insert _ _
  have hu : CoverGames.Legal .compact U := by
    refine ⟨⟨_, ∅, isCompact_empty, rfl⟩, ?_, ?_, cover⟩
    · rintro _ ⟨K, _, rfl⟩
      exact neighbourhood_open _
    rintro _ ⟨K, hk, he⟩
    obtain ⟨A, _, ha⟩ := escape (fun _ ↦ K) (fun _ ↦ hk)
    exact ha 0 (he.symm ▸ subset_univ A)
  obtain ⟨V, hv, hc, hf⟩ := h.out U hu
  obtain ⟨v, hm, _⟩ := hf _ isCompact_empty
  have : Nonempty V := ⟨⟨v, hm⟩⟩
  have : Countable V := hc
  obtain ⟨e, he⟩ := exists_surjective_nat V
  choose K hk heq using fun n ↦ hv (e n).property
  obtain ⟨A, ha, hn⟩ := escape K hk
  obtain ⟨w, hw, hs⟩ := hf _ ha
  obtain ⟨n, hn'⟩ := he ⟨w, hw⟩
  exact hn n (by rw [heq, hn']; exact hs)

end TopologyByExample.BranchFan

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CohenModifiedPlank
section _Consolidated_002

/-!
# Cohen's modified ordinal product

The interior of omega one times its closed successor is made discrete, while
neighbourhoods along the top edge remain those of the original product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample

/-- The carrier of Cohen's modified product. -/
def CohenModifiedPlank := OmegaOne × WithTop OmegaOne

namespace CohenModifiedPlank

/-- Forgetting the refined topology identifies the underlying ordinal product. -/
def toProd : CohenModifiedPlank ≃ OmegaOne × WithTop OmegaOne := Equiv.refl _

/-- The original product topology is refined by isolating all points below its top edge. -/
instance : TopologicalSpace CohenModifiedPlank :=
  induced toProd inferInstance ⊓ generateFrom {s | ∀ x ∈ s, (toProd x).2 ≠ ⊤}

/-- Neighbourhoods in the refinement. -/
theorem nhds_eq_inf (x : CohenModifiedPlank) :
    𝓝 x = comap toProd (𝓝 (toProd x)) ⊓
      ⨅ s ∈ {s | x ∈ s ∧ s ∈ {s | ∀ y ∈ s, (toProd y).2 ≠ ⊤}}, 𝓟 s := by
  have he : 𝓝 x = @nhds _ (induced toProd inferInstance) x ⊓
      @nhds _ (generateFrom {s | ∀ y ∈ s, (toProd y).2 ≠ ⊤}) x :=
    nhds_inf (t₁ := induced toProd inferInstance)
      (t₂ := generateFrom {s | ∀ y ∈ s, (toProd y).2 ≠ ⊤})
  have hgen : @nhds _ (generateFrom {s | ∀ y ∈ s, (toProd y).2 ≠ ⊤}) x =
      ⨅ s ∈ {s | x ∈ s ∧ s ∈ {s | ∀ y ∈ s, (toProd y).2 ≠ ⊤}}, 𝓟 s :=
    nhds_generateFrom
  rw [he, nhds_induced, hgen]

/-- Points below the top edge are isolated. -/
theorem nhds_of_ne_top {x : CohenModifiedPlank} (hx : (toProd x).2 ≠ ⊤) :
    𝓝 x = pure x := by
  refine le_antisymm ?_ (pure_le_nhds x)
  rw [nhds_eq_inf, ← principal_singleton]
  refine inf_le_of_right_le (iInf₂_le {x} ⟨rfl, ?_⟩)
  rintro y rfl
  exact hx

/-- At the top edge, the original product neighbourhoods are unchanged. -/
theorem nhds_of_top {x : CohenModifiedPlank} (hx : (toProd x).2 = ⊤) :
    𝓝 x = comap toProd (𝓝 (toProd x)) := by
  rw [nhds_eq_inf]
  refine inf_eq_left.mpr (le_iInf₂ fun s hs ↦ ?_)
  exact (hs.2 x hs.1 hx).elim

/-- Forgetting the refinement is continuous. -/
theorem continuous_toProd : Continuous toProd := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : (toProd x).2 = ⊤
  · rw [ContinuousAt, nhds_of_top hx]
    exact tendsto_comap
  · rw [ContinuousAt, nhds_of_ne_top hx, tendsto_pure_left]
    exact fun s hs ↦ mem_of_mem_nhds hs

/-- The finer topology remains Hausdorff. -/
instance : T2Space CohenModifiedPlank :=
  T2Space.of_injective_continuous toProd.injective continuous_toProd

/-- Singletons below the top edge are open. -/
theorem isOpen_singleton {x : CohenModifiedPlank} (hx : (toProd x).2 ≠ ⊤) :
    IsOpen ({x} : Set CohenModifiedPlank) :=
  (isOpen_singleton_iff_nhds_eq_pure x).mpr (nhds_of_ne_top hx)

/-- The top edge parametrization. -/
def edge (a : OmegaOne) : CohenModifiedPlank := toProd.symm (a, ⊤)

/-- The edge parametrization is continuous. -/
theorem continuous_edge : Continuous edge := by
  apply continuous_iff_continuousAt.mpr
  intro a
  rw [ContinuousAt, nhds_of_top (x := edge a) rfl]
  apply tendsto_comap_iff.mpr
  exact (continuous_id.prodMk continuous_const).continuousAt

/-- The original omega-one space embeds as the closed top edge. -/
theorem isClosedEmbedding_edge : IsClosedEmbedding edge := by
  have hi : Function.LeftInverse (fun x : CohenModifiedPlank ↦ (toProd x).1) edge :=
    fun _ ↦ rfl
  exact hi.isClosedEmbedding (continuous_fst.comp continuous_toProd) continuous_edge

/-- The underlying set has cardinality aleph one. -/
theorem cardinality : #CohenModifiedPlank = aleph 1 := by
  change #(OmegaOne × WithTop OmegaOne) = _
  rw [mk_prod]
  have htop : #(WithTop OmegaOne) = aleph 1 := by
    change #(Option OmegaOne) = _
    rw [mk_option, OrdinalCardinalities.omegaOne, add_one_eq (aleph0_le_aleph _)]
  simp only [OrdinalCardinalities.omegaOne, htop, lift_aleph, Ordinal.lift_one]
  exact Cardinal.mul_eq_self (aleph0_le_aleph _)

/-- A clopen order-convex neighbourhood bounded by its distinguished point. -/
structure LeftInterval (a : OmegaOne) where
  /-- The underlying set of ordinals. -/
  carrier : Set OmegaOne
  isClopen : IsClopen carrier
  ordConnected : OrdConnected carrier
  mem : a ∈ carrier
  le : carrier ⊆ Iic a

/-- Every ordinal neighbourhood contains a left interval. -/
theorem exists_leftInterval {a : OmegaOne} {U : Set OmegaOne} (hU : U ∈ 𝓝 a) :
    ∃ L : LeftInterval a, L.carrier ⊆ U := by
  by_cases ha : a = ⊥
  · refine ⟨⟨Iic a, ⟨isClosed_Iic, OmegaOne.isOpen_Iic a⟩,
      ordConnected_Iic, mem_Iic.mpr le_rfl, subset_rfl⟩, ?_⟩
    intro b hb
    have he : b = a := le_antisymm hb (ha ▸ bot_le)
    exact he ▸ mem_of_mem_nhds hU
  · obtain ⟨b, hba, hbU⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨⊥, bot_lt_iff_ne_bot.mpr ha⟩
    have hc : IsClosed (Ioi b : Set OmegaOne) := by
      simpa only [compl_Iic] using (OmegaOne.isOpen_Iic b).isClosed_compl
    exact ⟨⟨Ioc b a, ⟨hc.inter isClosed_Iic, isOpen_Ioi.inter (OmegaOne.isOpen_Iic a)⟩,
      ordConnected_Ioc, ⟨hba, le_rfl⟩, fun _ h ↦ h.2⟩, hbU⟩

/-- A basic rectangle along the top edge. -/
def rectangle {a : OmegaOne} (L : LeftInterval a) (γ : OmegaOne) : Set CohenModifiedPlank :=
  toProd ⁻¹' (L.carrier ×ˢ Ioi (γ : WithTop OmegaOne))

/-- Basic edge rectangles are clopen. -/
theorem isClopen_rectangle {a : OmegaOne} (L : LeftInterval a) (γ : OmegaOne) :
    IsClopen (rectangle L γ) := by
  have hc : IsClopen (Ioi (γ : WithTop OmegaOne)) :=
    ⟨by
      simpa only [compl_Iic] using
        (SuccOrder.isOpen_Iic (a := (γ : WithTop OmegaOne))).isClosed_compl,
      isOpen_Ioi⟩
  exact (L.isClopen.prod hc).preimage continuous_toProd

/-- Rectangles contain their distinguished edge point. -/
theorem edge_mem_rectangle {a : OmegaOne} (L : LeftInterval a) (γ : OmegaOne) :
    edge a ∈ rectangle L γ := ⟨L.mem, WithTop.coe_lt_top γ⟩

/-- A neighbourhood is either an isolated singleton or a left-bounded edge rectangle. -/
def Basic (x : CohenModifiedPlank) (V : Set CohenModifiedPlank) : Prop :=
  ((toProd x).2 ≠ ⊤ ∧ V = {x}) ∨ ((toProd x).2 = ⊤ ∧
    ∃ L : LeftInterval (toProd x).1, ∃ γ, V = rectangle L γ)

/-- Basic neighbourhoods are clopen and contain their centre. -/
theorem Basic.isClopen_mem {x : CohenModifiedPlank} {V : Set CohenModifiedPlank}
    (h : Basic x V) : IsClopen V ∧ x ∈ V := by
  rcases h with ⟨hx, rfl⟩ | ⟨hx, L, γ, rfl⟩
  · exact ⟨⟨isClosed_singleton, isOpen_singleton hx⟩, rfl⟩
  · exact ⟨isClopen_rectangle L γ, L.mem, by simp [hx]⟩

/-- Basic neighbourhoods refine every neighbourhood in the modified topology. -/
theorem exists_basic_subset {x : CohenModifiedPlank} {U : Set CohenModifiedPlank}
    (hU : U ∈ 𝓝 x) : ∃ V, Basic x V ∧ V ⊆ U := by
  by_cases hx : (toProd x).2 = ⊤
  · rw [nhds_of_top hx, mem_comap] at hU
    obtain ⟨W, hW, hWU⟩ := hU
    obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.mp hW
    obtain ⟨L, hLA⟩ := exists_leftInterval hA
    change B ∈ 𝓝 (toProd x).2 at hB
    rw [hx] at hB
    obtain ⟨b, hb, hbB⟩ := nhds_top_basis.mem_iff.mp hB
    obtain ⟨γ, rfl⟩ := WithTop.ne_top_iff_exists.mp hb.ne
    refine ⟨rectangle L γ, Or.inr ⟨hx, L, γ, rfl⟩, ?_⟩
    intro y hy
    exact hWU (hAB ⟨hLA hy.1, hbB hy.2⟩)
  · exact ⟨{x}, Or.inl ⟨hx, rfl⟩, singleton_subset_iff.mpr (mem_of_mem_nhds hU)⟩

/-- The modified plank is zero dimensional. -/
instance : ZeroDimensionalSpace CohenModifiedPlank := by
  refine ZeroDimensionalSpace.of_hasBasis fun x ↦
    ⟨Set CohenModifiedPlank, Basic x, id, fun _ h ↦ h.isClopen_mem.1, ?_⟩
  constructor
  intro U
  exact ⟨exists_basic_subset, fun ⟨V, hV, hVU⟩ ↦
    mem_of_superset (hV.isClopen_mem.1.isOpen.mem_nhds hV.isClopen_mem.2) hVU⟩

/-- Intersecting basic neighbourhoods contain one another's centre. -/
theorem Basic.inter_nonempty {x y : CohenModifiedPlank} {U V : Set CohenModifiedPlank}
    (hU : Basic x U) (hV : Basic y V) (hUV : (U ∩ V).Nonempty) : x ∈ V ∨ y ∈ U := by
  obtain ⟨z, hzU, hzV⟩ := hUV
  rcases hU with ⟨_, rfl⟩ | ⟨hx, L, γ, rfl⟩
  · exact Or.inl ((mem_singleton_iff.mp hzU) ▸ hzV)
  rcases hV with ⟨_, rfl⟩ | ⟨hy, M, δ, rfl⟩
  · exact Or.inr ((mem_singleton_iff.mp hzV) ▸ hzU)
  rcases le_total (toProd x).1 (toProd y).1 with hxy | hyx
  · exact Or.inl ⟨M.ordConnected.out hzV.1 M.mem ⟨L.le hzU.1, hxy⟩, by simp [hx]⟩
  · exact Or.inr ⟨L.ordConnected.out hzU.1 L.mem ⟨M.le hzV.1, hyx⟩, by simp [hy]⟩

/-- The rectangle intersection property separates any two separated sets. -/
instance : CompletelyNormalSpace CohenModifiedPlank := by
  classical
  constructor
  intro s t hst hts
  have hchoose (A B : Set CohenModifiedPlank) (hAB : Disjoint A (closure B)) :
      ∀ x : A, ∃ U, Basic x.val U ∧ U ⊆ (closure B)ᶜ := by
    intro x
    exact exists_basic_subset (isClosed_closure.isOpen_compl.mem_nhds
      (Set.disjoint_left.mp hAB x.property))
  choose U hU using hchoose s t hts
  choose V hV using hchoose t s hst.symm
  have hUs : (⋃ x : s, U x) ∈ 𝓝ˢ s := by
    apply mem_nhdsSet_iff_forall.mpr
    intro x hx
    exact mem_of_superset ((hU ⟨x, hx⟩).1.isClopen_mem.1.isOpen.mem_nhds
      (hU ⟨x, hx⟩).1.isClopen_mem.2) (subset_iUnion U ⟨x, hx⟩)
  have hVt : (⋃ y : t, V y) ∈ 𝓝ˢ t := by
    apply mem_nhdsSet_iff_forall.mpr
    intro y hy
    exact mem_of_superset ((hV ⟨y, hy⟩).1.isClopen_mem.1.isOpen.mem_nhds
      (hV ⟨y, hy⟩).1.isClopen_mem.2) (subset_iUnion V ⟨y, hy⟩)
  refine Filter.disjoint_iff.mpr ⟨_, hUs, _, hVt, ?_⟩
  apply Set.disjoint_left.mpr
  intro z hzU hzV
  obtain ⟨x, hx⟩ := mem_iUnion.mp hzU
  obtain ⟨y, hy⟩ := mem_iUnion.mp hzV
  rcases (hU x).1.inter_nonempty (hV y).1 ⟨z, hx, hy⟩ with hxy | hyx
  · exact (hV y).2 hxy (subset_closure x.property)
  · exact (hU x).2 hyx (subset_closure y.property)

/-- The countably compact top edge and isolated interior give countable paracompactness. -/
theorem countablyParacompactSpace : CountablyParacompactSpace CohenModifiedPlank := by
  have hK : IsCountablyCompact (range edge) := by
    simpa only [image_univ] using
      (isCountablyCompact_univ_iff.mpr (inferInstance : CountablyCompactSpace OmegaOne)).image
        continuous_edge
  apply countablyParacompactSpace_of_isCountablyCompact hK
  intro x hx
  apply isOpen_singleton
  intro he
  exact hx ⟨(toProd x).1, toProd.injective (Prod.ext rfl he.symm)⟩

/-- At an edge point, every neighbourhood contains a basic rectangle. -/
theorem exists_rectangle_subset (a : OmegaOne) {U : Set CohenModifiedPlank}
    (hU : U ∈ 𝓝 (edge a)) : ∃ L : LeftInterval a, ∃ γ, rectangle L γ ⊆ U := by
  obtain ⟨V, hV, hVU⟩ := exists_basic_subset hU
  rcases hV with ⟨hbad, _⟩ | ⟨_, L, γ, rfl⟩
  · exact (hbad rfl).elim
  · exact ⟨L, γ, hVU⟩

/-- Countably many edge neighbourhoods contain a common point below that edge. -/
theorem exists_interior_mem_iInter (a : OmegaOne) (U : ℕ → Set CohenModifiedPlank)
    (hU : ∀ n, U n ∈ 𝓝 (edge a)) :
    ∃ b : OmegaOne, toProd.symm (a, (b : WithTop OmegaOne)) ∈ ⋂ n, U n := by
  choose L γ hsub using fun n ↦ exists_rectangle_subset a (hU n)
  obtain ⟨b, _, hb⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ γ
  refine ⟨b, mem_iInter.mpr fun n ↦ hsub n ?_⟩
  exact ⟨(L n).mem, WithTop.coe_lt_coe.mpr (hb n)⟩

/-- No singleton on the top edge is a G-delta set. -/
theorem not_isGδ_singleton_edge (a : OmegaOne) : ¬IsGδ ({edge a} : Set CohenModifiedPlank) := by
  intro h
  obtain ⟨U, hU, he⟩ := h.eq_iInter_nat
  have hmem : ∀ n, edge a ∈ U n := by
    have hh : edge a ∈ ⋂ n, U n := he ▸ mem_singleton (edge a)
    exact mem_iInter.mp hh
  obtain ⟨b, hb⟩ := exists_interior_mem_iInter a U fun n ↦ (hU n).mem_nhds (hmem n)
  rw [← he] at hb
  have hp := congrArg (fun x : CohenModifiedPlank ↦ (toProd x).2) (mem_singleton_iff.mp hb)
  exact WithTop.coe_ne_top hp

/-- The plank is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology CohenModifiedPlank := by
  intro h
  exact not_isGδ_singleton_edge ⊥ (IsGδ.singleton (edge ⊥))

/-- The plank is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace CohenModifiedPlank := by
  intro h
  exact not_isGδ_singleton_edge ⊥ isClosed_singleton.isGδ

/-- The closed top edge obstructs metacompactness. -/
theorem not_metacompactSpace : ¬MetacompactSpace CohenModifiedPlank := by
  intro h
  let := isClosedEmbedding_edge.metacompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

/-- The closed ordinal edge obstructs point-star refinements. -/
theorem not_fullyT4Space : ¬FullyT4Space CohenModifiedPlank := by
  intro h
  let : FullyT4Space OmegaOne := fullyT4Space_of_isClosedEmbedding isClosedEmbedding_edge
  exact OmegaOne.not_compactSpace compactSpace_of_countablyCompactSpace_of_fullyT4Space

/-- The original scattered product topology remains scattered after refinement. -/
theorem scatteredSpace : ScatteredSpace CohenModifiedPlank := by
  let : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  let : ScatteredSpace (WithTop OmegaOne) :=
    scatteredSpace_of_isOpen_Iic fun _ ↦ SuccOrder.isOpen_Iic
  exact ScatteredSpace.of_injective toProd.injective continuous_toProd

/-- A nonconstant sequence on the top edge converges. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace CohenModifiedPlank := by
  intro h
  obtain ⟨c, a, _, hc, hca⟩ := OmegaOne.exists_tendsto_of_not_bddAbove
    isClosed_univ (not_bddAbove_univ)
  have ht : Tendsto (fun n ↦ edge (c n)) atTop (𝓝 (edge a)) :=
    continuous_edge.continuousAt.tendsto.comp hc
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ht).exists
  exact (hca n).ne (isClosedEmbedding_edge.injective hn)

/-- Countable subsets of the isolated interior are closed. -/
theorem isClosed_of_countable_interior {S : Set CohenModifiedPlank} (hS : S.Countable)
    (hi : ∀ x ∈ S, (toProd x).2 ≠ ⊤) : IsClosed S := by
  classical
  let : Countable S := hS.to_subtype
  have hex (x : S) : ∃ b : OmegaOne, (b : WithTop OmegaOne) = (toProd x.val).2 :=
    WithTop.ne_top_iff_exists.mp (hi x.val x.property)
  choose b hb using hex
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  by_cases hxt : (toProd x).2 = ⊤
  · let V : Set CohenModifiedPlank := toProd ⁻¹' (Set.univ ×ˢ Ioi (γ : WithTop OmegaOne))
    have hV : IsOpen V := (isOpen_univ.prod isOpen_Ioi).preimage continuous_toProd
    apply mem_of_superset (hV.mem_nhds (by exact ⟨mem_univ _, by simp [hxt]⟩))
    intro y hy hyS
    have hle : (b ⟨y, hyS⟩ : WithTop OmegaOne) ≤ γ :=
      WithTop.coe_le_coe.mpr (hγ (mem_range_self (f := b) (⟨y, hyS⟩ : S)))
    rw [hb ⟨y, hyS⟩] at hle
    exact (not_lt_of_ge hle) hy.2
  · exact mem_of_superset ((isOpen_singleton hxt).mem_nhds rfl)
      (singleton_subset_iff.mpr hx)

/-- Sets of isolated interior points are open. -/
theorem isOpen_of_interior {S : Set CohenModifiedPlank}
    (hi : ∀ x ∈ S, (toProd x).2 ≠ ⊤) : IsOpen S := by
  rw [← biUnion_of_singleton S]
  exact isOpen_biUnion fun x hx ↦ isOpen_singleton (hi x hx)

/-- A countable set of interior points is clopen and discrete. -/
theorem countable_interior_clopen_discrete {S : Set CohenModifiedPlank} (hS : S.Countable)
    (hi : ∀ x ∈ S, (toProd x).2 ≠ ⊤) : IsClopen S ∧ IsDiscrete S := by
  refine ⟨⟨isClosed_of_countable_interior hS hi, isOpen_of_interior hi⟩, ?_⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  exact ⟨{x}, isOpen_singleton (hi x hx), by simp [hx]⟩

/-- No compact set is a neighbourhood of a point on the top edge. -/
theorem not_compact_neighbourhood (a : OmegaOne) {K : Set CohenModifiedPlank}
    (hK : IsCompact K) : K ∉ 𝓝 (edge a) := by
  classical
  intro hKn
  obtain ⟨L, γ, hLK⟩ := exists_rectangle_subset a hKn
  let : Infinite (Ioi γ) := (Set.Ioi_infinite γ).to_subtype
  let e : ℕ ↪ Ioi γ := Infinite.natEmbedding (Ioi γ)
  let f : ℕ → CohenModifiedPlank := fun n ↦ toProd.symm (a, ((e n).val : WithTop OmegaOne))
  have hf : Function.Injective f := by
    intro m n h
    apply e.injective
    apply Subtype.ext
    exact WithTop.coe_injective (congrArg (fun x : CohenModifiedPlank ↦ (toProd x).2) h)
  have hfi : ∀ x ∈ range f, (toProd x).2 ≠ ⊤ := by
    rintro x ⟨n, rfl⟩
    exact WithTop.coe_ne_top
  have hprops := countable_interior_clopen_discrete (countable_range f) hfi
  have hsub : range f ⊆ K := by
    rintro x ⟨n, rfl⟩
    exact hLK ⟨L.mem, WithTop.coe_lt_coe.mpr (e n).property⟩
  have hfinite := (hK.of_isClosed_subset hprops.1.isClosed hsub).finite hprops.2
  exact Set.infinite_range_of_injective hf hfinite

/-- The modified plank is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace CohenModifiedPlank := by
  intro h
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (edge ⊥)
  exact not_compact_neighbourhood ⊥ hK hKn

/-- The top edge supplies a point. -/
instance : Nonempty CohenModifiedPlank := ⟨edge ⊥⟩

/-- Distinct points on the top edge remain distinct. -/
instance : Nontrivial CohenModifiedPlank := isClosedEmbedding_edge.injective.nontrivial

/-- There are isolated points in the interior. -/
theorem hasIsolatedPoint : HasIsolatedPoint CohenModifiedPlank :=
  ⟨toProd.symm (⊥, (⊥ : OmegaOne)), isOpen_singleton WithTop.coe_ne_top⟩

/-- The isolated bottom row witnesses failure of the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set CohenModifiedPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f : OmegaOne → CohenModifiedPlank := fun a ↦ toProd.symm (a, (⊥ : OmegaOne))
  have hf : Function.Injective f := fun a b hab ↦
    congrArg (fun x : CohenModifiedPlank ↦ (toProd x).1) hab
  have hi : Function.Injective (fun a ↦ ({f a} : Set CohenModifiedPlank)) :=
    fun _ _ h ↦ hf (singleton_injective h)
  refine not_countable_univ (α := OmegaOne)
    (countable_of_injective_of_countable_image hi.injOn ?_)
  rw [image_univ]
  apply h
  · rintro _ ⟨a, rfl⟩
    exact ⟨isOpen_singleton WithTop.coe_ne_top, singleton_nonempty _⟩
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    exact disjoint_singleton.mpr fun he ↦ hab (congrArg singleton he)

/-- A countable clopen discrete subset supports an unbounded continuous function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace CohenModifiedPlank := by
  classical
  intro h
  let e : ℕ ↪ OmegaOne := Infinite.natEmbedding OmegaOne
  let f : ℕ → CohenModifiedPlank := fun n ↦ toProd.symm (e n, (⊥ : OmegaOne))
  have hf : Function.Injective f := fun m n he ↦
    e.injective (congrArg (fun x : CohenModifiedPlank ↦ (toProd x).1) he)
  have hfi : ∀ x ∈ range f, (toProd x).2 ≠ ⊤ := by
    rintro x ⟨n, rfl⟩
    exact WithTop.coe_ne_top
  have hclosed := isClosed_of_countable_interior (countable_range f) hfi
  let g : CohenModifiedPlank → ℝ := fun x ↦
    if x ∈ range f then ((Function.invFun f x : ℕ) : ℝ) else 0
  have hg : Continuous g := by
    apply continuous_iff_continuousAt.mpr
    intro x
    by_cases hx : x ∈ range f
    · rw [ContinuousAt, nhds_of_ne_top (hfi x hx)]
      exact tendsto_pure_nhds (f := g) (a := x)
    · have hzero : g x = 0 := by simp only [g, ite_eq_right hx]
      rw [ContinuousAt, hzero]
      apply tendsto_const_nhds.congr'
      filter_upwards [hclosed.isOpen_compl.mem_nhds hx] with y hy
      simp only [g, ite_eq_right hy]
  let g' : C(CohenModifiedPlank, ℝ) := ⟨g, hg⟩
  obtain ⟨b, hb⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range g').1
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have hgn : g' (f n) = (n : ℝ) := by
    simp [g', g, Function.leftInverse_invFun hf n]
  exact hn.not_ge (hgn ▸ hb (mem_range_self (f n)))

/-- The carrier is uncountable. -/
theorem not_countable : ¬Countable CohenModifiedPlank := by
  intro h
  have hc := Cardinal.mk_le_aleph0 (α := CohenModifiedPlank)
  rw [cardinality] at hc
  exact (Cardinal.aleph0_lt_aleph_one).not_ge hc

/-- The carrier satisfies the upper chart cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum : CardinalityAtMostTwoToContinuum CohenModifiedPlank :=
  OrdinalCardinalities.atMost cardinality

/-- Under CH the carrier has continuum cardinality. -/
theorem cardinalityContinuum_of_ch (h : continuum.{0} = aleph 1) :
    CardinalityContinuum CohenModifiedPlank := OrdinalCardinalities.continuum_of_ch cardinality h

/-- Without CH the carrier is smaller than continuum. -/
theorem cardinalityLessThanContinuum_of_not_ch (h : continuum.{0} ≠ aleph 1) :
    CardinalityLessThanContinuum CohenModifiedPlank :=
  OrdinalCardinalities.less_of_not_ch cardinality h

/-- Under CH the carrier is not smaller than continuum. -/
theorem not_cardinalityLessThanContinuum_of_ch (h : continuum.{0} = aleph 1) :
    ¬CardinalityLessThanContinuum CohenModifiedPlank :=
  OrdinalCardinalities.not_less_of_ch cardinality h

/-- Without CH the carrier does not have continuum cardinality. -/
theorem not_cardinalityContinuum_of_not_ch (h : continuum.{0} ≠ aleph 1) :
    ¬CardinalityContinuum CohenModifiedPlank :=
  OrdinalCardinalities.not_continuum_of_not_ch cardinality h

end CohenModifiedPlank
end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.DeletedOrdinalCompactification
section _Consolidated_003

/-!
# The Stone–Čech compactification of the deleted ordinal square

All continuous maps to compact Hausdorff spaces extend over the missing corner.
Consequently the full ordinal square, with its given inclusion of the deleted
square, is the Stone–Čech compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology unitInterval
namespace TopologyByExample.DeletedOrdinalSquare

/-- The inclusion of the deleted square has dense image. -/
theorem denseRange_val : DenseRange (Subtype.val : DeletedOrdinalSquare → Compactification) := by
  intro p
  by_cases hp : p = (⊤, ⊤)
  · exact hp ▸ corner_mem_closure
  · exact subset_closure ⟨⟨p, hp⟩, rfl⟩

/-- The inclusion of the deleted square is a dense inducing map. -/
theorem isDenseInducing_val :
    IsDenseInducing (Subtype.val : DeletedOrdinalSquare → Compactification) :=
  ⟨IsInducing.subtypeVal, denseRange_val⟩

/-- Both coordinates exceed any prescribed countable bound near the missing corner. -/
theorem tail_mem_comap (a : OmegaOne) :
    {p : DeletedOrdinalSquare | (a : WithTop OmegaOne) ≤ p.val.1 ∧
      (a : WithTop OmegaOne) ≤ p.val.2} ∈
        comap Subtype.val (𝓝 ((⊤, ⊤) : Compactification)) := by
  apply mem_of_superset (preimage_mem_comap
    ((isOpen_lt continuous_const continuous_fst).inter
      (isOpen_lt continuous_const continuous_snd) |>.mem_nhds
        (show (a : WithTop OmegaOne) < ⊤ ∧ (a : WithTop OmegaOne) < ⊤ from
          ⟨WithTop.coe_lt_top a, WithTop.coe_lt_top a⟩)))
  intro p hp
  exact ⟨hp.1.le, hp.2.le⟩

/-- A continuous map to a compact Hausdorff space has a limit at the missing corner. -/
theorem exists_tendsto_corner {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    {f : DeletedOrdinalSquare → Y} (hf : Continuous f) :
    ∃ y, Tendsto f (comap Subtype.val (𝓝 ((⊤, ⊤) : Compactification))) (𝓝 y) := by
  obtain ⟨y, hy⟩ := OmegaOnePlusOne.exists_tendsto_atTop (hf.comp continuous_diagonal)
  refine ⟨y, fun U hU ↦ ?_⟩
  obtain ⟨V, hVU, hVo, hyV⟩ := mem_nhds_iff.mp hU
  obtain ⟨g, hg, hgy, hgV⟩ :=
    CompletelyRegularSpace.completely_regular y Vᶜ hVo.isClosed_compl (by simpa using hyV)
  obtain ⟨a, ha⟩ := exists_forall_tail_eq (hg.comp hf)
  have hg0 : g (f (diagonal a)) = 0 := by
    have he : ∀ᶠ b : OmegaOne in atTop, g (f (diagonal b)) = g (f (diagonal a)) :=
      (eventually_ge_atTop a).mono fun b hb ↦
        ha (diagonal b) (WithTop.coe_le_coe.mpr hb) (WithTop.coe_le_coe.mpr hb)
    have ht := (hg.tendsto y).comp hy
    rw [hgy] at ht
    exact tendsto_nhds_unique (tendsto_const_nhds.congr' (he.mono fun _ h ↦ h.symm)) ht
  apply mem_of_superset (tail_mem_comap a)
  intro p hp
  apply hVU
  by_contra hnot
  have hp0 : g (f p) = 0 := (ha p hp.1 hp.2).trans hg0
  have hp1 : g (f p) = 1 := hgV hnot
  exact zero_ne_one (hp0.symm.trans hp1)

/-- Every continuous map from the deleted square to a compact Hausdorff space extends
continuously to the whole ordinal square. -/
theorem exists_continuous_extension {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    [T2Space Y] {f : DeletedOrdinalSquare → Y} (hf : Continuous f) :
    ∃ g : Compactification → Y, Continuous g ∧
      g ∘ (Subtype.val : DeletedOrdinalSquare → Compactification) = f := by
  refine ⟨isDenseInducing_val.extend f, isDenseInducing_val.continuous_extend ?_, ?_⟩
  · intro p
    by_cases hp : p = (⊤, ⊤)
    · subst p
      exact exists_tendsto_corner hf
    · refine ⟨f ⟨p, hp⟩, ?_⟩
      have he := isDenseInducing_val.nhds_eq_comap (⟨p, hp⟩ : DeletedOrdinalSquare)
      rw [← he]
      exact hf.tendsto _
  · funext p
    exact isDenseInducing_val.extend_eq hf p

/-- The whole ordinal square is the Stone–Čech compactification, uniquely by a
homeomorphism preserving every point of the deleted square. -/
theorem existsUnique_homeomorph_stoneCech :
    ∃! h : StoneCech DeletedOrdinalSquare ≃ₜ Compactification,
      h ∘ stoneCechUnit = (Subtype.val : DeletedOrdinalSquare → Compactification) := by
  exact StoneCechConstruction.existsUnique_homeomorph continuous_subtypeVal denseRange_val
    (exists_continuous_extension continuous_stoneCechUnit)

end TopologyByExample.DeletedOrdinalSquare

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.DeletedOrdinalProperties
section _Consolidated_004

/-!
# Properties of the deleted ordinal square

The square is sequentially compact, scattered and zero-dimensional, but not
first countable, metacompact or extremally disconnected. Its cardinality is
the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology Cardinal
namespace TopologyByExample.DeletedOrdinalSquare

/-- The deleted square is totally separated. -/
instance : TotallySeparatedSpace DeletedOrdinalSquare := by
  let : TotallySeparatedSpace (WithTop OmegaOne) := totallySeparatedSpace_of_wellFoundedLT
  exact totallySeparatedSpace_of_injective continuous_subtypeVal Subtype.val_injective

/-- The deleted square is zero-dimensional. -/
instance : ZeroDimensionalSpace DeletedOrdinalSquare := inferInstance

/-- The deleted square is scattered. -/
theorem scatteredSpace : ScatteredSpace DeletedOrdinalSquare := by
  let : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  let : ScatteredSpace (WithTop OmegaOne) :=
    .of_injective OmegaOnePlusOne.homeomorphWithTop.symm.injective
      OmegaOnePlusOne.homeomorphWithTop.symm.continuous
  exact .of_injective Subtype.val_injective continuous_subtypeVal

/-- A converging subsequence in the compact square stays in a bounded strip and
therefore avoids the missing corner. -/
instance : SeqCompactSpace DeletedOrdinalSquare := by
  let : SeqCompactSpace (WithTop OmegaOne) :=
    seqCompactSpace_of_exists_linearOrder ⟨inferInstance, inferInstance⟩
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨a, ha⟩ := exists_strip_of_countable (countable_range x)
  obtain ⟨p, -, φ, hφ, hp⟩ := isSeqCompact_univ
    (x := fun n ↦ (x n).val) (fun _ ↦ mem_univ _)
  have hpK : p ∈ strip a := (isClosed_strip a).mem_of_tendsto hp
    (Eventually.of_forall fun n ↦ ha (mem_range_self (φ n)))
  obtain ⟨q, rfl⟩ := strip_subset_range a hpK
  exact ⟨q, mem_univ _, φ, hφ, tendsto_subtype_rng.mpr hp⟩

/-- A full closed ordinal interval embeds as the row with second coordinate zero. -/
theorem isClosedEmbedding_right_bot :
    IsClosedEmbedding (fun a : WithTop OmegaOne ↦ right a ⊥) := by
  apply (continuous_right.comp (continuous_id.prodMk continuous_const)).isClosedEmbedding
  intro a b h
  exact congrArg (fun p : DeletedOrdinalSquare ↦ p.val.1) h

/-- The deleted square is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology DeletedOrdinalSquare := by
  intro h
  let : FirstCountableTopology (WithTop OmegaOne) :=
    isClosedEmbedding_right_bot.isEmbedding.firstCountableTopology
  let : FirstCountableTopology (OnePoint OmegaOne) :=
    OmegaOnePlusOne.homeomorphWithTop.isEmbedding.firstCountableTopology
  exact OmegaOnePlusOne.not_firstCountableTopology inferInstance

/-- The deleted square does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set DeletedOrdinalSquare), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have hW := not_countableChainCondition_of_isOpenEmbedding
    (WithTop.isOpenEmbedding_coe (ι := OmegaOne)) OmegaOne.not_countableChainCondition
  exact not_countableChainCondition_of_surjective
    (continuous_fst.comp continuous_subtypeVal) (fun a ↦ ⟨right a ⊥, rfl⟩) hW

/-- A metacompact countably compact space would be compact, so the deleted square
is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace DeletedOrdinalSquare := by
  intro h
  exact not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

/-- Sequential compactness and noncompactness rule out sequential discreteness. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace DeletedOrdinalSquare := by
  intro h
  let : Finite DeletedOrdinalSquare := SequentiallyDiscreteSpace.finite
  exact not_compactSpace inferInstance

/-- The deleted square is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected DeletedOrdinalSquare := by
  intro h
  exact not_sequentiallyDiscreteSpace SequentiallyDiscreteSpace.of_extremallyDisconnected

/-- The deleted square has cardinality the first uncountable cardinal. -/
theorem cardinality : #DeletedOrdinalSquare = aleph 1 := by
  have hW : #(WithTop OmegaOne) = aleph 1 := by
    change #(Option OmegaOne) = _
    rw [mk_option, OrdinalCardinalities.omegaOne]
    exact add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))
  apply le_antisymm
  · apply (mk_set_le _).trans_eq
    simp only [mk_prod, hW, lift_id]
    exact mul_eq_self (aleph0_le_aleph _)
  · rw [← OrdinalCardinalities.omegaOne]
    apply mk_le_of_injective (f := diagonal)
    intro a b h
    exact WithTop.coe_injective (congrArg (fun p : DeletedOrdinalSquare ↦ p.val.1) h)

/-- Under CH the deleted square has continuum cardinality. -/
theorem cardinalityContinuum_of_ch (h : continuum.{0} = aleph 1) :
    CardinalityContinuum DeletedOrdinalSquare := OrdinalCardinalities.continuum_of_ch cardinality h

/-- Without CH the deleted square is smaller than the continuum. -/
theorem cardinalityLessThanContinuum_of_not_ch (h : continuum.{0} ≠ aleph 1) :
    CardinalityLessThanContinuum DeletedOrdinalSquare :=
  OrdinalCardinalities.less_of_not_ch cardinality h

/-- Under CH the deleted square is not smaller than the continuum. -/
theorem not_cardinalityLessThanContinuum_of_ch (h : continuum.{0} = aleph 1) :
    ¬CardinalityLessThanContinuum DeletedOrdinalSquare :=
  OrdinalCardinalities.not_less_of_ch cardinality h

/-- Without CH the deleted square does not have continuum cardinality. -/
theorem not_cardinalityContinuum_of_not_ch (h : continuum.{0} ≠ aleph 1) :
    ¬CardinalityContinuum DeletedOrdinalSquare :=
  OrdinalCardinalities.not_continuum_of_not_ch cardinality h

/-- The deleted square satisfies the upper cardinal bound. -/
theorem cardinalityAtMostTwoToContinuum : CardinalityAtMostTwoToContinuum DeletedOrdinalSquare :=
  OrdinalCardinalities.atMost cardinality

end TopologyByExample.DeletedOrdinalSquare

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.FiniteSupportOrdinalPower
section _Consolidated_005

/-!
# The finite-support subspace of the countable power of the closed ordinal interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.FiniteSupportOrdinalPower

/-- The closed interval of ordinals from zero to the first uncountable ordinal. -/
abbrev Coord := OnePoint OmegaOne

/-- The distinguished coordinate value is the least ordinal. -/
noncomputable def base : Coord := ((⊥ : OmegaOne) : Coord)

/-- Sequences eventually equal to the ordinal zero, with the subspace topology. -/
def Space := {x : ℕ → Coord // ∃ n, ∀ i ≥ n, x i = base}

instance : TopologicalSpace Space := inferInstanceAs (TopologicalSpace (Subtype _))

/-- A sequence is eventually zero exactly when its nonzero support is finite. -/
theorem eventually_base_iff_finite (x : ℕ → Coord) :
    (∃ n, ∀ i ≥ n, x i = base) ↔ {i | x i ≠ base}.Finite := by
  constructor
  · rintro ⟨n, hn⟩
    exact (finite_Iio n).subset fun i hi ↦ lt_of_not_ge fun h ↦ hi (hn i h)
  · intro h
    obtain ⟨b, hb⟩ := h.bddAbove
    exact ⟨b + 1, fun i hi ↦ by
      by_contra hne
      exact (Nat.lt_of_succ_le hi).not_ge (hb (show i ∈ {j | x j ≠ base} from hne))⟩

/-- Evaluation at a coordinate. -/
def ev (i : ℕ) (x : Space) : Coord := x.val i

/-- Evaluation is continuous. -/
theorem continuous_ev (i : ℕ) : Continuous (ev i) :=
  (continuous_apply i).comp continuous_subtypeVal

/-- A tuple supported on the first `n` coordinates. -/
noncomputable def pad (n : ℕ) (v : Fin n → Coord) : Space :=
  ⟨fun i ↦ if h : i < n then v ⟨i, h⟩ else base,
    n, fun _ hi ↦ dite_eq_right (Nat.not_lt.mpr hi)⟩

/-- Padding finite tuples by zeros is continuous. -/
theorem continuous_pad (n : ℕ) : Continuous (pad n) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases h : i < n
  · simpa only [h, ↓reduceDIte] using continuous_apply (A := fun _ : Fin n ↦ Coord) ⟨i, h⟩
  · simp only [h, ↓reduceDIte]
    exact continuous_const

/-- The compact stage of points supported below `n`. -/
noncomputable def stage (n : ℕ) : Set Space := range (pad n)

/-- Membership in a finite stage is equivalent to vanishing on the tail. -/
theorem mem_stage {x : Space} {n : ℕ} : x ∈ stage n ↔ ∀ i ≥ n, ev i x = base := by
  constructor
  · rintro ⟨v, rfl⟩ i hi
    exact dite_eq_right (Nat.not_lt.mpr hi)
  · intro h
    refine ⟨fun i ↦ ev i x, Subtype.ext (funext fun i ↦ ?_)⟩
    change (if _ : i < n then _ else _) = _
    split_ifs with hi
    · rfl
    · exact (h i (Nat.le_of_not_lt hi)).symm

/-- Each finite stage is compact. -/
theorem isCompact_stage (n : ℕ) : IsCompact (stage n) := isCompact_range (continuous_pad n)

/-- The stages exhaust the finite-support space. -/
theorem iUnion_stage : ⋃ n, stage n = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨n, hn⟩ := x.property
  exact mem_iUnion.mpr ⟨n, mem_stage.mpr hn⟩

instance : SigmaCompactSpace Space := ⟨stage, isCompact_stage, iUnion_stage⟩

instance : T2Space Space := inferInstanceAs (T2Space (Subtype _))

instance : ZeroDimensionalSpace Space :=
  zeroDimensionalSpace_of_isInducing (f := (Subtype.val : Space → ℕ → Coord))
    ⟨rfl⟩

/-- A single varying coordinate, the rest zero. -/
noncomputable def axis (a : Coord) : Space := pad 1 (fun _ ↦ a)

/-- The first coordinate recovers an axis point. -/
theorem ev_axis (a : Coord) : ev 0 (axis a) = a := rfl

/-- The axis map is continuous. -/
theorem continuous_axis : Continuous axis :=
  (continuous_pad 1).comp (continuous_pi fun _ ↦ continuous_id)

/-- The first coordinate exhibits the axis as a retract. -/
theorem leftInverse_axis : Function.LeftInverse (ev 0) axis := ev_axis

instance : Nontrivial Space := leftInverse_axis.injective.nontrivial

/-- A continuous retract of the finite-support space fails sequentiality. -/
theorem not_sequentialSpace : ¬ SequentialSpace Space := by
  intro _
  have hq : IsQuotientMap (ev 0) := by
    refine ⟨isCoinducing_iff.mpr fun U ↦ ⟨fun h ↦ ?_, fun h ↦ h.preimage (continuous_ev 0)⟩,
      leftInverse_axis.surjective⟩
    exact h.preimage continuous_axis
  exact OmegaOnePlusOne.not_sequentialSpace hq.sequentialSpace

/-- The first coordinate maps onto a space which violates the countable chain condition. -/
theorem not_countableChainCondition :
    ¬ ∀ O : Set (Set Space), (∀ U ∈ O, IsOpen U ∧ U.Nonempty) →
      O.PairwiseDisjoint id → O.Countable := by
  intro h
  exact OmegaOne.not_countableChainCondition (ccc_of_isOpenEmbedding OnePoint.isOpenEmbedding_coe
    (ccc_of_continuous_surjective (continuous_ev 0) leftInverse_axis.surjective h))

/-- The product of the first two ordinal coordinates, with all other entries zero. -/
noncomputable def twoAxes (p : Coord × Coord) : Space :=
  pad 2 (fun i ↦ if i.val = 0 then p.1 else p.2)

private theorem continuous_twoAxes : Continuous twoAxes := by
  apply (continuous_pad 2).comp (continuous_pi fun i ↦ ?_)
  by_cases h : i.val = 0 <;> simp only [h, ↓reduceIte]
  · exact continuous_fst
  · exact continuous_snd

private theorem embedding_twoAxes : IsEmbedding twoAxes :=
  (show Function.LeftInverse (fun x ↦ (ev 0 x, ev 1 x)) twoAxes from fun _ ↦ rfl).isEmbedding
    ((continuous_ev 0).prodMk (continuous_ev 1)) continuous_twoAxes

/-- The first two coordinates contain the nonnormal product of the open and closed ordinal rays. -/
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace Space := by
  intro _
  let h := embedding_twoAxes.comp (OnePoint.isOpenEmbedding_coe.isEmbedding.prodMap
    (IsEmbedding.id (X := Coord)))
  let _ := h.isInducing.completelyNormalSpace
  exact OmegaOneTimesSuccessor.not_normalSpace inferInstance

/-- Modify a single coordinate to the greatest ordinal. -/
noncomputable def perturb (x : Space) (n : ℕ) : Space :=
  ⟨Function.update x.val n ∞, by
    obtain ⟨k, hk⟩ := x.property
    refine ⟨max k (n + 1), fun i hi ↦ ?_⟩
    rw [Function.update_of_ne (by omega : i ≠ n)]
    exact hk i (by omega)⟩

/-- Moving the modified coordinate towards infinity gives convergence in the product topology. -/
theorem tendsto_perturb (x : Space) : Tendsto (perturb x) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  apply tendsto_pi_nhds.mpr
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop i] with n hn
  exact (Function.update_of_ne hn.ne _ _).symm

/-- The finite stages have empty interior. -/
theorem nowhereDense_stage (n : ℕ) : IsNowhereDense (stage n) := by
  rw [IsNowhereDense, (isCompact_stage n).isClosed.closure_eq]
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  have he : ∀ᶠ i in atTop, perturb x i ∈ stage n :=
    (tendsto_perturb x) (mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨i, hi, hi'⟩ := (he.and (eventually_ge_atTop n)).exists
  have h := mem_stage.mp hi i hi'
  simp [ev, perturb, base] at h

/-- The finite-support space is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  rw [← iUnion_stage]
  exact isMeagre_iUnion (fun n ↦ (nowhereDense_stage n).isMeagre)

/-- A sequence of single-coordinate perturbations witnesses failure of sequential discreteness. -/
theorem not_sequentiallyDiscreteSpace : ¬ SequentiallyDiscreteSpace Space := by
  intro h
  let x := axis base
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _ (tendsto_perturb x)).exists
  have he := congrArg (ev n) hn
  simp [ev, perturb, x, axis, pad, base] at he

private theorem isOpen_base : IsOpen ({base} : Set Coord) := by
  simpa only [base, image_singleton] using
    OnePoint.isOpen_image_coe.mpr (SuccOrder.isOpen_singleton_bot (α := OmegaOne))

/-- Every finite-support sequence has a zero coordinate. -/
theorem exists_zero (x : Space) : ∃ i, ev i x = base := by
  obtain ⟨n, hn⟩ := x.property
  exact ⟨n, hn n le_rfl⟩

/-- The first coordinate at which a finite-support sequence is zero. -/
noncomputable def firstZero (x : Space) : ℕ := by
  classical
  exact Nat.find (exists_zero x)

private theorem firstZero_eq (x : Space) (m : ℕ) :
    firstZero x = m ↔ ev m x = base ∧ ∀ i < m, ev i x ≠ base := by
  classical
  exact Nat.find_eq_iff (exists_zero x)

/-- The first-zero index varies continuously, since zero is clopen. -/
theorem continuous_firstZero : Continuous firstZero := by
  apply continuous_discrete_rng.mpr
  intro m
  have he : firstZero ⁻¹' {m} =
      ev m ⁻¹' {base} ∩ ⋂ i ∈ Finset.range m, (ev i ⁻¹' {base})ᶜ := by
    ext x
    simp [firstZero_eq, mem_preimage]
  rw [he]
  exact (isOpen_base.preimage (continuous_ev m)).inter
    (isOpen_biInter_finset fun i _ ↦ (isClosed_singleton.preimage (continuous_ev i)).isOpen_compl)

/-- Every natural number is the first zero of a suitable finite-support sequence. -/
theorem surjective_firstZero : Function.Surjective firstZero := by
  intro m
  refine ⟨pad m (fun _ ↦ ∞), (firstZero_eq _ _).mpr ⟨?_, ?_⟩⟩
  · simp [ev, pad]
  · intro i hi
    simp [ev, pad, hi, base]

/-- The first-zero map is a continuous surjection onto the discrete natural numbers. -/
theorem continuous_surjective_firstZero : Continuous firstZero ∧ Function.Surjective firstZero :=
  ⟨continuous_firstZero, surjective_firstZero⟩

/-- A coarser metrizable topology would embed the nonmetrizable compact ordinal axis. -/
theorem not_submetrizableSpace : ¬ SubmetrizableSpace Space := by
  rintro ⟨t, ht, hm⟩
  have hcts : @Continuous Coord Space _ t axis :=
    ⟨fun U hU ↦ @Continuous.isOpen_preimage Coord Space _ instTopologicalSpaceSpace axis
      continuous_axis U (ht U hU)⟩
  let _ : TopologicalSpace Space := t
  let _ : MetrizableSpace Space := hm
  let _ := (hcts.isClosedEmbedding leftInverse_axis.injective).isEmbedding.metrizableSpace
  exact OmegaOnePlusOne.not_firstCountableTopology inferInstance

open Cardinal in
/-- The space has cardinality aleph one. -/
theorem cardinality : #Space = aleph 1 := by
  have hc : #Coord = aleph 1 := by
    change #(Option OmegaOne) = _
    rw [mk_option, OrdinalCardinalities.omegaOne,
      add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))]
  rw [← hc]
  apply le_antisymm _ (mk_le_of_injective leftInverse_axis.injective)
  let f (l : List Coord) := pad l.length l.get
  have hs : Function.Surjective f := by
    intro x
    obtain ⟨n, hn⟩ := x.property
    refine ⟨List.ofFn (fun i : Fin n ↦ ev i x), Subtype.ext (funext fun i ↦ ?_)⟩
    by_cases hi : i < n
    · simp [f, pad, List.get_eq_getElem, hi, ev]
    · simp [f, pad, hi, hn i (Nat.le_of_not_lt hi)]
  exact (mk_le_of_surjective hs).trans_eq (mk_list_eq_mk Coord)

end TopologyByExample.FiniteSupportOrdinalPower

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.ScatteredOmegaOneInterval
section _Consolidated_006

/-!
# Connected scattered spaces over `[0, 1] × ω₁`

This file constructs two ZFC connected, scattered, countably compact (hence countably
metacompact) spaces that are neither strongly connected nor biconnected:

* `TopologyByExample.ScatteredOmegaOneInterval`: the set `I × ω₁` where a set `U` is open iff
  it is downward closed in the ordinal coordinate and every point `(t, α) ∈ U` with `0 < α`
  admits an open neighbourhood `V ⊆ I` of `t` with `V × [0, α) ⊆ U`. It is normal (because
  horizontal slices of any closed set stabilize before `ω₁`) but not completely normal
  (level-1 rationals and irrationals are separated but have no disjoint open neighbourhoods).
* `TopologyByExample.ScatteredOmegaOneDoubleTop`: `ScatteredOmegaOneInterval` extended by two
  points `top false` and `top true` whose neighbourhoods contain `[0, ε) × ω₁` for some `ε > 0`.
  Adding these two closed points breaks normality while preserving connectedness, scatteredness,
  countable compactness, and the failure of strong connectedness and biconnectedness.

## Main statements

* `TopologyByExample.ScatteredOmegaOneInterval.scatteredSpace`
* `TopologyByExample.ScatteredOmegaOneInterval.preconnectedSpace`
* `TopologyByExample.ScatteredOmegaOneInterval.normalSpace`
* `TopologyByExample.ScatteredOmegaOneInterval.not_completelyNormalSpace`
* `TopologyByExample.ScatteredOmegaOneInterval.not_stronglyConnectedSpace`
* `TopologyByExample.ScatteredOmegaOneInterval.not_biconnectedSpace`
* `TopologyByExample.ScatteredOmegaOneInterval.countablyCompactSpace`
* `TopologyByExample.ScatteredOmegaOneDoubleTop.scatteredSpace`
* `TopologyByExample.ScatteredOmegaOneDoubleTop.preconnectedSpace`
* `TopologyByExample.ScatteredOmegaOneDoubleTop.not_normalSpace`
* `TopologyByExample.ScatteredOmegaOneDoubleTop.not_stronglyConnectedSpace`
* `TopologyByExample.ScatteredOmegaOneDoubleTop.not_biconnectedSpace`
* `TopologyByExample.ScatteredOmegaOneDoubleTop.countablyCompactSpace`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Order unitInterval

namespace TopologyByExample

/-! ### `ScatteredOmegaOneInterval` -/

/-- The carrier `[0, 1] × ω₁` for the normal connected scattered space. -/
@[ext]
structure ScatteredOmegaOneInterval : Type where
  /-- The horizontal coordinate in `[0, 1]`. -/
  coord : unitInterval
  /-- The ordinal level in `ω₁`. -/
  level : OmegaOne

namespace ScatteredOmegaOneInterval

/-- Open sets in `ScatteredOmegaOneInterval`: downward closed in `level`, and at every nonzero
ordinal level containing a full horizontal open neighbourhood on all strictly smaller levels. -/
instance instTopologicalSpace : TopologicalSpace ScatteredOmegaOneInterval where
  IsOpen U :=
    (∀ t α β, ⟨t, α⟩ ∈ U → β < α → ⟨t, β⟩ ∈ U) ∧
    (∀ t α, ⟨t, α⟩ ∈ U → ⊥ < α →
      ∃ V : Set unitInterval, IsOpen V ∧ t ∈ V ∧ ∀ s ∈ V, ∀ β < α, ⟨s, β⟩ ∈ U)
  isOpen_univ :=
    ⟨fun _ _ _ _ _ ↦ mem_univ _,
     fun _ _ _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ :=
    ⟨fun t α β hp hβα ↦ ⟨h₁.1 t α β hp.1 hβα, h₂.1 t α β hp.2 hβα⟩,
     fun t α hp hα ↦ by
       obtain ⟨V₁, hV₁, ht₁, hsub₁⟩ := h₁.2 t α hp.1 hα
       obtain ⟨V₂, hV₂, ht₂, hsub₂⟩ := h₂.2 t α hp.2 hα
       exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨ht₁, ht₂⟩,
         fun s hs β hβα ↦ ⟨hsub₁ s hs.1 β hβα, hsub₂ s hs.2 β hβα⟩⟩⟩
  isOpen_sUnion S hS :=
    ⟨fun t α β ⟨U, hUS, hpU⟩ hβα ↦ ⟨U, hUS, (hS U hUS).1 t α β hpU hβα⟩,
     fun t α ⟨U, hUS, hpU⟩ hα ↦ by
       obtain ⟨V, hV, ht, hsub⟩ := (hS U hUS).2 t α hpU hα
       exact ⟨V, hV, ht, fun s hs β hβα ↦ ⟨U, hUS, hsub s hs β hβα⟩⟩⟩

theorem isOpen_iff {U : Set ScatteredOmegaOneInterval} :
    IsOpen U ↔
      (∀ t α β, ⟨t, α⟩ ∈ U → β < α → ⟨t, β⟩ ∈ U) ∧
      (∀ t α, ⟨t, α⟩ ∈ U → ⊥ < α →
        ∃ V : Set unitInterval, IsOpen V ∧ t ∈ V ∧ ∀ s ∈ V, ∀ β < α, ⟨s, β⟩ ∈ U) :=
  Iff.rfl

instance instNonempty : Nonempty ScatteredOmegaOneInterval := ⟨⟨0, ⊥⟩⟩

instance instNontrivial : Nontrivial ScatteredOmegaOneInterval :=
  ⟨⟨⟨0, ⊥⟩, ⟨1, ⊥⟩, fun h ↦ zero_ne_one (congrArg (fun p : ScatteredOmegaOneInterval ↦ p.coord) h)⟩⟩

/-- For any point `(t₀, α₀)`, the set `{(t₀, α₀)} ∪ {p | p.level < α₀}` is open. -/
theorem isOpen_singleton_union_lt (t₀ : unitInterval) (α₀ : OmegaOne) :
    IsOpen ({⟨t₀, α₀⟩} ∪ {p : ScatteredOmegaOneInterval | p.level < α₀}) := by
  refine ⟨fun t α β hp hβα ↦ ?_, fun t α hp _ ↦ ?_⟩
  · rcases hp with h | h
    · rw [mem_singleton_iff] at h
      have hα : α = α₀ := congrArg ScatteredOmegaOneInterval.level h
      exact Or.inr (hα ▸ hβα)
    · exact Or.inr (hβα.trans h)
  · refine ⟨univ, isOpen_univ, mem_univ t, fun s _ β hβα ↦ Or.inr ?_⟩
    rcases hp with h | h
    · rw [mem_singleton_iff] at h
      have hα : α = α₀ := congrArg ScatteredOmegaOneInterval.level h
      exact hα ▸ hβα
    · exact hβα.trans h

/-- Projection onto the horizontal coordinate `[0, 1]`. -/
theorem continuous_coord : Continuous ScatteredOmegaOneInterval.coord := by
  rw [continuous_def]
  intro W hW
  exact ⟨fun _ _ _ hp _ ↦ hp, fun _ _ hp _ ↦ ⟨W, hW, hp, fun _ hs _ _ ↦ hs⟩⟩

/-- Every nonempty subset has a point of minimal ordinal level, which is isolated in it. -/
theorem scatteredSpace : ScatteredSpace ScatteredOmegaOneInterval := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hS
  let A : Set OmegaOne := {α | ∃ t : unitInterval, ⟨t, α⟩ ∈ S}
  have hA : A.Nonempty := let ⟨p, hp⟩ := hS; ⟨p.level, p.coord, hp⟩
  let α₀ : OmegaOne := wellFounded_lt.min A hA
  have hα₀_mem : α₀ ∈ A := wellFounded_lt.min_mem A hA
  obtain ⟨t₀, ht₀⟩ := hα₀_mem
  let U : Set ScatteredOmegaOneInterval := {⟨t₀, α₀⟩} ∪ {p | p.level < α₀}
  refine ⟨⟨t₀, α₀⟩, ht₀, U, (isOpen_singleton_union_lt t₀ α₀).mem_nhds (Or.inl rfl), ?_⟩
  rintro p ⟨hpU, hpS⟩
  rcases hpU with hp | hlt
  · exact hp
  · exact (wellFounded_lt.not_lt_min A ⟨p.coord, hpS⟩ hlt).elim

/-- `ScatteredOmegaOneInterval` is connected: two disjoint open sets covering it induce subsets
of level `⊥` whose closures cover `[0, 1]`, and any common point of their closures forces a clash
at level `Order.succ ⊥`. -/
theorem preconnectedSpace : PreconnectedSpace ScatteredOmegaOneInterval := by
  rw [preconnectedSpace_iff_univ]
  rintro U V hU hV hcov ⟨⟨pt, pα⟩, -, hpU⟩ ⟨⟨qt, qα⟩, -, hqV⟩
  let U₀ : Set unitInterval := {t | ⟨t, ⊥⟩ ∈ U}
  let V₀ : Set unitInterval := {t | ⟨t, ⊥⟩ ∈ V}
  have hU₀ : U₀.Nonempty := by
    rcases eq_or_lt_of_le (bot_le (a := pα)) with h | h
    · exact ⟨pt, by simpa [U₀, ← h] using hpU⟩
    · exact ⟨pt, hU.1 pt pα ⊥ hpU h⟩
  have hV₀ : V₀.Nonempty := by
    rcases eq_or_lt_of_le (bot_le (a := qα)) with h | h
    · exact ⟨qt, by simpa [V₀, ← h] using hqV⟩
    · exact ⟨qt, hV.1 qt qα ⊥ hqV h⟩
  have hcl_cov : (univ : Set unitInterval) ⊆ closure U₀ ∪ closure V₀ := by
    intro t _
    rcases hcov (mem_univ ⟨t, ⊥⟩) with htU | htV
    · exact Or.inl (subset_closure htU)
    · exact Or.inr (subset_closure htV)
  have hcl_meet : (closure U₀ ∩ closure V₀).Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty] at hempty
    have hdisj : Disjoint (closure U₀) (closure V₀) := disjoint_iff_inter_eq_empty.mpr hempty
    have hcompl : (closure U₀)ᶜ = closure V₀ := by
      ext t
      constructor
      · intro ht
        exact (hcl_cov (mem_univ t)).resolve_left ht
      · intro ht htU
        exact hdisj.le_bot ⟨htU, ht⟩
    have hclopen : IsClopen (closure U₀) :=
      ⟨isClosed_closure, isClosed_compl_iff.mp (hcompl ▸ isClosed_closure)⟩
    rcases isClopen_iff.mp hclopen with h0 | h1
    · obtain ⟨t, ht⟩ := hU₀
      exact (h0 ▸ subset_closure ht : t ∈ (∅ : Set unitInterval))
    · obtain ⟨t, ht⟩ := hV₀
      exact hdisj.le_bot ⟨h1.symm ▸ mem_univ t, subset_closure ht⟩
  obtain ⟨t, htU₀, htV₀⟩ := hcl_meet
  have hbot_lt : (⊥ : OmegaOne) < Order.succ ⊥ := Order.lt_succ ⊥
  rcases hcov (mem_univ ⟨t, Order.succ ⊥⟩) with hU1 | hV1
  · obtain ⟨W, hW, htW, hsub⟩ := hU.2 t (Order.succ ⊥) hU1 hbot_lt
    obtain ⟨s, hsW, hsV⟩ := mem_closure_iff.mp htV₀ W hW htW
    exact ⟨⟨s, ⊥⟩, mem_univ _, hsub s hsW ⊥ hbot_lt, hsV⟩
  · obtain ⟨W, hW, htW, hsub⟩ := hV.2 t (Order.succ ⊥) hV1 hbot_lt
    obtain ⟨s, hsW, hsU⟩ := mem_closure_iff.mp htU₀ W hW htW
    exact ⟨⟨s, ⊥⟩, mem_univ _, hsU, hsub s hsW ⊥ hbot_lt⟩

/-- The horizontal coordinate gives a non-constant continuous real-valued function. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace ScatteredOmegaOneInterval := by
  intro h
  let f : C(ScatteredOmegaOneInterval, ℝ) :=
    ⟨fun p ↦ (p.coord : ℝ), continuous_subtypeVal.comp continuous_coord⟩
  have heq := h.apply_eq_apply f ⟨0, ⊥⟩ ⟨1, ⊥⟩
  change ((0 : unitInterval) : ℝ) = ((1 : unitInterval) : ℝ) at heq
  norm_num at heq

/-- Within each vertical fibre, `(t, ⊥)` specializes to `(t, Order.succ ⊥)`. -/
theorem specializes_bot_succ (t : unitInterval) :
    (⟨t, ⊥⟩ : ScatteredOmegaOneInterval) ⤳ ⟨t, Order.succ ⊥⟩ := by
  rw [specializes_iff_forall_open]
  intro U hU hmem
  exact hU.1 t (Order.succ ⊥) ⊥ hmem (Order.lt_succ ⊥)

/-- Disjoint specialization pairs on the fibres over `0` and `1` obstruct biconnectedness. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace ScatteredOmegaOneInterval := by
  have h01 : (0 : unitInterval) ≠ 1 := zero_ne_one
  have hbs : (⊥ : OmegaOne) ≠ Order.succ ⊥ := (Order.lt_succ ⊥).ne
  apply not_biconnected_of_specialization_pairs
    (specializes_bot_succ 0) (specializes_bot_succ 1)
  simp [ScatteredOmegaOneInterval.ext_iff, h01, hbs, hbs.symm]

/-- Any closed subset `F` projects onto a closed subset of `[0, 1]`, because the increasing
`ω₁`-chain of closures of its horizontal slices stabilizes in the second-countable space
`[0, 1]`. -/
private theorem isClosed_iUnion_slice {F : Set ScatteredOmegaOneInterval} (hF : IsClosed F) :
    IsClosed (⋃ α : OmegaOne, {t : unitInterval | ⟨t, α⟩ ∈ F}) := by
  classical
  let S : OmegaOne → Set unitInterval := fun α ↦ {t | ⟨t, α⟩ ∈ F}
  have hS_mono : Monotone S := by
    intro α β hαβ t ht
    by_contra hnot
    rcases eq_or_lt_of_le hαβ with rfl | hlt
    · exact hnot ht
    · exact hF.isOpen_compl.1 t β α hnot hlt ht
  have hcl_sub : ∀ α, closure (S α) ⊆ S (Order.succ α) := by
    intro α t ht
    by_contra hnot
    obtain ⟨V, hV, htV, hsub⟩ :=
      hF.isOpen_compl.2 t (Order.succ α) hnot (bot_le.trans_lt (Order.lt_succ α))
    obtain ⟨s, hsV, hsS⟩ := mem_closure_iff.mp ht V hV htV
    exact hsub s hsV α (Order.lt_succ α) hsS
  let C : OmegaOne → Set unitInterval := fun α ↦ closure (S α)
  have hC_mono : Monotone C := fun _ _ h ↦ closure_mono (hS_mono h)
  let O : OmegaOne → Set unitInterval := fun α ↦ (C α)ᶜ
  have hO_anti : Antitone O := fun _ _ h ↦ compl_subset_compl.mpr (hC_mono h)
  have hO_open : ∀ α, IsOpen (O α) := fun _ ↦ isClosed_closure.isOpen_compl
  obtain ⟨B, hB_count, -, hB_basis⟩ := TopologicalSpace.exists_countable_basis unitInterval
  have := hB_count.to_subtype
  let f : B → OmegaOne := fun b ↦
    if h : ∃ γ : OmegaOne, ¬(b.val ⊆ O γ) then h.choose else ⊥
  obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  have hO_stab : ∀ α, α₀ ≤ α → O α = O α₀ := by
    intro α hα
    apply Subset.antisymm (hO_anti hα)
    intro x hx
    obtain ⟨b, hbB, hxb, hbsub⟩ := hB_basis.isOpen_iff.mp (hO_open α₀) x hx
    have hball : b ⊆ O α := by
      by_contra hnot
      have hex : ∃ γ : OmegaOne, ¬(b ⊆ O γ) := ⟨α, hnot⟩
      have hspec : ¬(b ⊆ O (f ⟨b, hbB⟩)) := by
        simpa only [f, dite_eq_left_of_eq_true (eq_true hex)] using hex.choose_spec
      have hle : f ⟨b, hbB⟩ ≤ α₀ := hα₀ (mem_range_self (⟨b, hbB⟩ : B))
      exact hspec (hbsub.trans (hO_anti hle))
    exact hball hxb
  have hC_stab : ∀ α, α₀ ≤ α → C α = C α₀ := by
    intro α hα
    have h := congrArg compl (hO_stab α hα)
    simpa only [O, compl_compl] using h
  have hunion : (⋃ α : OmegaOne, S α) = C α₀ := by
    apply Subset.antisymm
    · refine iUnion_subset fun α ↦ ?_
      calc S α ⊆ C α := subset_closure
        _ ⊆ C (max α α₀) := hC_mono (le_max_left α α₀)
        _ = C α₀ := hC_stab (max α α₀) (le_max_right α α₀)
    · exact (hcl_sub α₀).trans (subset_iUnion S (Order.succ α₀))
  rw [hunion]
  exact isClosed_closure

/-- `ScatteredOmegaOneInterval` is normal: disjoint closed sets project to disjoint closed subsets
of `[0, 1]`, which are separated by open sets in `[0, 1]` whose preimages separate the original
closed sets. -/
theorem normalSpace : NormalSpace ScatteredOmegaOneInterval := by
  refine ⟨fun F₁ F₂ hF₁ hF₂ hdisj ↦ ?_⟩
  let A₁ : Set unitInterval := ⋃ α : OmegaOne, {t | ⟨t, α⟩ ∈ F₁}
  let A₂ : Set unitInterval := ⋃ α : OmegaOne, {t | ⟨t, α⟩ ∈ F₂}
  have hA₁ : IsClosed A₁ := isClosed_iUnion_slice hF₁
  have hA₂ : IsClosed A₂ := isClosed_iUnion_slice hF₂
  have hA_disj : Disjoint A₁ A₂ := by
    rw [Set.disjoint_left]
    intro t ht₁ ht₂
    obtain ⟨α₁, hα₁⟩ := mem_iUnion.mp ht₁
    obtain ⟨α₂, hα₂⟩ := mem_iUnion.mp ht₂
    set γ : OmegaOne := max α₁ α₂
    have h1 : ⟨t, γ⟩ ∈ F₁ := by
      by_contra hnot
      rcases eq_or_lt_of_le (le_max_left α₁ α₂) with h | h
      · exact hnot (by simpa [γ, ← h] using hα₁)
      · exact hF₁.isOpen_compl.1 t γ α₁ hnot h hα₁
    have h2 : ⟨t, γ⟩ ∈ F₂ := by
      by_contra hnot
      rcases eq_or_lt_of_le (le_max_right α₁ α₂) with h | h
      · exact hnot (by simpa [γ, ← h] using hα₂)
      · exact hF₂.isOpen_compl.1 t γ α₂ hnot h hα₂
    exact hdisj.le_bot ⟨h1, h2⟩
  obtain ⟨W₁, W₂, hW₁, hW₂, hsub₁, hsub₂, hWdisj⟩ := normal_separation hA₁ hA₂ hA_disj
  refine ⟨coord ⁻¹' W₁, coord ⁻¹' W₂, hW₁.preimage continuous_coord, hW₂.preimage continuous_coord,
    ?_, ?_, hWdisj.preimage coord⟩
  · intro p hp
    exact hsub₁ (mem_iUnion.mpr ⟨p.level, hp⟩)
  · intro p hp
    exact hsub₂ (mem_iUnion.mpr ⟨p.level, hp⟩)

/-- `ScatteredOmegaOneInterval` is not completely normal: the rational and irrational points at
level `Order.succ ⊥` are separated sets with no disjoint open neighbourhoods. -/
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace ScatteredOmegaOneInterval := by
  intro h
  let one : OmegaOne := Order.succ ⊥
  let Q : Set unitInterval := {t | ∃ q : ℚ, (q : ℝ) = t.val}
  let A : Set ScatteredOmegaOneInterval := {p | p.level = one ∧ p.coord ∈ Q}
  let B : Set ScatteredOmegaOneInterval := {p | p.level = one ∧ p.coord ∉ Q}
  have hdisjAB : Disjoint (closure A) B := by
    rw [Set.disjoint_left]
    intro p hpcl hpB
    let W : Set ScatteredOmegaOneInterval := {p} ∪ {r | r.level < p.level}
    obtain ⟨r, hrW, hrA⟩ := mem_closure_iff.mp hpcl W
      (isOpen_singleton_union_lt p.coord p.level) (Or.inl rfl)
    rcases hrW with rfl | hlt
    · exact hpB.2 hrA.2
    · exact hlt.ne (hrA.1.trans hpB.1.symm)
  have hdisjBA : Disjoint A (closure B) := by
    rw [Set.disjoint_right]
    intro p hpcl hpA
    let W : Set ScatteredOmegaOneInterval := {p} ∪ {r | r.level < p.level}
    obtain ⟨r, hrW, hrB⟩ := mem_closure_iff.mp hpcl W
      (isOpen_singleton_union_lt p.coord p.level) (Or.inl rfl)
    rcases hrW with rfl | hlt
    · exact hrB.2 hpA.2
    · exact hlt.ne (hrB.1.trans hpA.1.symm)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.mpr (h.completely_normal hdisjAB hdisjBA)
  let OU : Set unitInterval := interior {t | ⟨t, ⊥⟩ ∈ U}
  let OV : Set unitInterval := interior {t | ⟨t, ⊥⟩ ∈ V}
  have hbot_lt : (⊥ : OmegaOne) < one := Order.lt_succ ⊥
  have hcov : (univ : Set unitInterval) ⊆ OU ∪ OV := by
    intro t _
    by_cases ht : t ∈ Q
    · obtain ⟨W, hW, htW, hsub⟩ := hU.2 t one (hAU ⟨rfl, ht⟩) hbot_lt
      exact Or.inl (mem_interior.mpr ⟨W, fun s hs ↦ hsub s hs ⊥ hbot_lt, hW, htW⟩)
    · obtain ⟨W, hW, htW, hsub⟩ := hV.2 t one (hBV ⟨rfl, ht⟩) hbot_lt
      exact Or.inr (mem_interior.mpr ⟨W, fun s hs ↦ hsub s hs ⊥ hbot_lt, hW, htW⟩)
  have hOU_ne : OU.Nonempty := by
    have h0Q : (0 : unitInterval) ∈ Q := ⟨0, by simp⟩
    obtain ⟨W, hW, h0W, hsub⟩ := hU.2 0 one (hAU ⟨rfl, h0Q⟩) hbot_lt
    exact ⟨0, mem_interior.mpr ⟨W, fun s hs ↦ hsub s hs ⊥ hbot_lt, hW, h0W⟩⟩
  have hOV_ne : OV.Nonempty := by
    have hmem : Real.sqrt 2 / 2 ∈ Icc (0 : ℝ) 1 := by
      constructor
      · positivity
      · have hsq : Real.sqrt 2 ≤ 2 := by
          rw [Real.sqrt_le_left (by positivity)]
          norm_num
        linarith
    let t₁ : unitInterval := ⟨Real.sqrt 2 / 2, hmem⟩
    have ht₁Q : t₁ ∉ Q := by
      rintro ⟨q, hq⟩
      apply irrational_sqrt_two
      refine ⟨2 * q, ?_⟩
      have hq' : (q : ℝ) = Real.sqrt 2 / 2 := hq
      push_cast
      linarith
    obtain ⟨W, hW, htW, hsub⟩ := hV.2 t₁ one (hBV ⟨rfl, ht₁Q⟩) hbot_lt
    exact ⟨t₁, mem_interior.mpr ⟨W, fun s hs ↦ hsub s hs ⊥ hbot_lt, hW, htW⟩⟩
  obtain ⟨s, -, hsU, hsV⟩ :=
    isPreconnected_univ OU OV isOpen_interior isOpen_interior hcov
      (by simpa using hOU_ne) (by simpa using hOV_ne)
  exact hUV.le_bot ⟨interior_subset (s := {t | ⟨t, ⊥⟩ ∈ U}) hsU,
    interior_subset (s := {t | ⟨t, ⊥⟩ ∈ V}) hsV⟩

/-- `ScatteredOmegaOneInterval` is countably compact: every sequence has a cluster point whose
horizontal coordinate is a cluster point in `[0, 1]` and whose ordinal level lies above all
levels occurring in the sequence. -/
theorem countablyCompactSpace : CountablyCompactSpace ScatteredOmegaOneInterval := by
  rw [← isCountablyCompact_univ_iff, isCountablyCompact_iff_seq_clusterPt]
  intro x _
  obtain ⟨t₀, -, ht₀⟩ :=
    isCompact_univ.exists_clusterPt (f := map (fun n ↦ (x n).coord) atTop)
      (Filter.le_principal_iff.mpr (by simp))
  obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ (x n).level)
  refine ⟨⟨t₀, Order.succ α₀⟩, mem_univ _, ?_⟩
  rw [mapClusterPt_iff_frequently]
  intro U hU
  obtain ⟨U', hU'sub, hU'open, hpU'⟩ := mem_nhds_iff.mp hU
  obtain ⟨V, hV, ht₀V, hsub⟩ :=
    hU'open.2 t₀ (Order.succ α₀) hpU' (bot_le.trans_lt (Order.lt_succ α₀))
  have hfreq : ∃ᶠ n in atTop, (x n).coord ∈ V :=
    (mapClusterPt_iff_frequently.mp ht₀) V (hV.mem_nhds ht₀V)
  refine hfreq.mono fun n hn ↦ hU'sub ?_
  have hlt : (x n).level < Order.succ α₀ :=
    (hα₀ (mem_range_self n)).trans_lt (Order.lt_succ α₀)
  exact hsub (x n).coord hn (x n).level hlt

end ScatteredOmegaOneInterval

/-! ### `ScatteredOmegaOneDoubleTop` -/

/-- `ScatteredOmegaOneInterval` extended by two top points over `0 ∈ [0, 1]`. -/
inductive ScatteredOmegaOneDoubleTop : Type
  | base (p : ScatteredOmegaOneInterval)
  | top (b : Bool)

namespace ScatteredOmegaOneDoubleTop

/-- Open sets in `ScatteredOmegaOneDoubleTop`: their trace on `ScatteredOmegaOneInterval` is open,
and every top point in the set has an open neighbourhood `V ⊆ [0, 1]` of `0` with `V × ω₁`
contained in the set. -/
instance instTopologicalSpace : TopologicalSpace ScatteredOmegaOneDoubleTop where
  IsOpen U :=
    IsOpen (base ⁻¹' U) ∧
    (∀ b : Bool, top b ∈ U →
      ∃ V : Set unitInterval, IsOpen V ∧ (0 : unitInterval) ∈ V ∧
        ∀ t ∈ V, ∀ α : OmegaOne, base ⟨t, α⟩ ∈ U)
  isOpen_univ :=
    ⟨isOpen_univ, fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ :=
    ⟨h₁.1.inter h₂.1, fun b hb ↦ by
      obtain ⟨V₁, hV₁, h0₁, hsub₁⟩ := h₁.2 b hb.1
      obtain ⟨V₂, hV₂, h0₂, hsub₂⟩ := h₂.2 b hb.2
      exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨h0₁, h0₂⟩,
        fun t ht α ↦ ⟨hsub₁ t ht.1 α, hsub₂ t ht.2 α⟩⟩⟩
  isOpen_sUnion S hS :=
    ⟨by
        rw [preimage_sUnion]
        exact isOpen_biUnion fun U hU ↦ (hS U hU).1,
     fun b ⟨U, hUS, hbU⟩ ↦ by
       obtain ⟨V, hV, h0V, hsub⟩ := (hS U hUS).2 b hbU
       exact ⟨V, hV, h0V, fun t ht α ↦ ⟨U, hUS, hsub t ht α⟩⟩⟩

instance instNonempty : Nonempty ScatteredOmegaOneDoubleTop := ⟨top false⟩

instance instNontrivial : Nontrivial ScatteredOmegaOneDoubleTop :=
  ⟨⟨top false, top true, fun h ↦ by cases h⟩⟩

theorem base_injective : Function.Injective base := fun _ _ h ↦ by cases h; rfl

theorem continuous_base : Continuous base :=
  continuous_def.mpr fun _ hU ↦ hU.1

/-- Projection onto `[0, 1]`, sending both top points to `0`. -/
def proj : ScatteredOmegaOneDoubleTop → unitInterval
  | base p => p.coord
  | top _ => 0

theorem continuous_proj : Continuous proj := by
  rw [continuous_def]
  intro W hW
  refine ⟨ScatteredOmegaOneInterval.continuous_coord.isOpen_preimage W hW, fun b hb ↦ ?_⟩
  exact ⟨W, hW, hb, fun t ht α ↦ ht⟩

/-- `ScatteredOmegaOneDoubleTop` is scattered: a nonempty subset meeting the base inherits an
isolated point from `ScatteredOmegaOneInterval`, while a subset of `{top false, top true}` is
discrete in the subspace topology. -/
theorem scatteredSpace : ScatteredSpace ScatteredOmegaOneDoubleTop := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hS
  by_cases hbase : (base ⁻¹' S).Nonempty
  · obtain ⟨p, hpS, U, hU, hUp⟩ :=
      scatteredSpace_iff_exists_isolated.mp ScatteredOmegaOneInterval.scatteredSpace
        (base ⁻¹' S) hbase
    obtain ⟨U₀, hU₀sub, hU₀open, hpU₀⟩ := mem_nhds_iff.mp hU
    have himg_open : IsOpen (base '' U₀) := by
      refine ⟨?_, fun b ⟨_, _, h⟩ ↦ by cases h⟩
      rw [preimage_image_eq U₀ base_injective]
      exact hU₀open
    refine ⟨base p, hpS, base '' U₀, himg_open.mem_nhds ⟨p, hpU₀, rfl⟩, ?_⟩
    rintro _ ⟨⟨q, hqU₀, rfl⟩, hqS⟩
    have hqp : q = p := mem_singleton_iff.mp (hUp ⟨hU₀sub hqU₀, hqS⟩)
    exact mem_singleton_iff.mpr (congrArg base hqp)
  · rw [not_nonempty_iff_eq_empty] at hbase
    obtain ⟨x, hxS⟩ := hS
    cases x with
    | base p => exact (hbase.subset (show p ∈ base ⁻¹' S from hxS)).elim
    | top b =>
      let U : Set ScatteredOmegaOneDoubleTop := {top b} ∪ range base
      have hU_open : IsOpen U := by
        refine ⟨?_, fun c _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun t _ α ↦ Or.inr ⟨⟨t, α⟩, rfl⟩⟩⟩
        have hpre : base ⁻¹' U = univ := eq_univ_of_forall fun p ↦ Or.inr ⟨p, rfl⟩
        rw [hpre]
        exact isOpen_univ
      refine ⟨top b, hxS, U, hU_open.mem_nhds (Or.inl rfl), ?_⟩
      rintro y ⟨hyU, hyS⟩
      rcases hyU with hy | ⟨p, rfl⟩
      · exact hy
      · exact (hbase.subset (show p ∈ base ⁻¹' S from hyS)).elim

/-- `ScatteredOmegaOneDoubleTop` is connected because the connected image of
`ScatteredOmegaOneInterval` is dense in it. -/
theorem preconnectedSpace : PreconnectedSpace ScatteredOmegaOneDoubleTop := by
  rw [preconnectedSpace_iff_univ]
  have := ScatteredOmegaOneInterval.preconnectedSpace
  have hpre : IsPreconnected (range base) :=
    isPreconnected_univ.image base continuous_base.continuousOn |> fun h ↦ by
      rwa [image_univ] at h
  have hcl : closure (range base) = univ := by
    apply eq_univ_of_forall
    intro x
    cases x with
    | base p => exact subset_closure ⟨p, rfl⟩
    | top b =>
      rw [mem_closure_iff]
      intro U hU hbU
      obtain ⟨V, -, h0V, hsub⟩ := hU.2 b hbU
      exact ⟨base ⟨0, ⊥⟩, hsub 0 h0V ⊥, ⟨⟨0, ⊥⟩, rfl⟩⟩
  exact hcl ▸ hpre.closure

/-- Each top singleton `{top b}` is closed, and any open neighbourhoods of `top false` and
`top true` meet at `base ⟨0, ⊥⟩`; hence the space is not normal. -/
theorem not_normalSpace : ¬ NormalSpace ScatteredOmegaOneDoubleTop := by
  intro h
  have hclosed (b : Bool) : IsClosed ({top b} : Set ScatteredOmegaOneDoubleTop) := by
    rw [← isOpen_compl_iff]
    refine ⟨?_, fun c _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun t _ α hEq ↦ by cases hEq⟩⟩
    have hpre : base ⁻¹' ({top b}ᶜ) = univ := eq_univ_of_forall fun _ hEq ↦ by cases hEq
    rw [hpre]
    exact isOpen_univ
  have hdisj : Disjoint ({top false} : Set ScatteredOmegaOneDoubleTop) {top true} := by
    rw [disjoint_singleton]
    intro h
    cases h
  obtain ⟨U, V, hU, hV, hsubU, hsubV, hUV⟩ :=
    normal_separation (hclosed false) (hclosed true) hdisj
  obtain ⟨W₁, -, h0₁, hsub₁⟩ := hU.2 false (hsubU rfl)
  obtain ⟨W₂, -, h0₂, hsub₂⟩ := hV.2 true (hsubV rfl)
  exact hUV.le_bot ⟨hsub₁ 0 h0₁ ⊥, hsub₂ 0 h0₂ ⊥⟩

/-- The projection to `[0, 1]` yields a non-constant continuous real-valued function. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace ScatteredOmegaOneDoubleTop := by
  intro h
  let f : C(ScatteredOmegaOneDoubleTop, ℝ) :=
    ⟨fun x ↦ (proj x : ℝ), continuous_subtypeVal.comp continuous_proj⟩
  have heq := h.apply_eq_apply f (top false) (base ⟨1, ⊥⟩)
  change ((0 : unitInterval) : ℝ) = ((1 : unitInterval) : ℝ) at heq
  norm_num at heq

/-- Disjoint specialization pairs in the base obstruct biconnectedness. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace ScatteredOmegaOneDoubleTop := by
  have h01 : (0 : unitInterval) ≠ 1 := zero_ne_one
  have hbs : (⊥ : OmegaOne) ≠ Order.succ ⊥ := (Order.lt_succ ⊥).ne
  apply not_biconnected_of_specialization_pairs
    ((ScatteredOmegaOneInterval.specializes_bot_succ 0).map continuous_base)
    ((ScatteredOmegaOneInterval.specializes_bot_succ 1).map continuous_base)
  simp [base_injective.eq_iff, ScatteredOmegaOneInterval.ext_iff, h01, hbs, hbs.symm]

/-- `ScatteredOmegaOneDoubleTop` is countably compact, being the union of a continuous image of
the countably compact space `ScatteredOmegaOneInterval` and two singletons. -/
theorem countablyCompactSpace : CountablyCompactSpace ScatteredOmegaOneDoubleTop := by
  rw [← isCountablyCompact_univ_iff]
  have hbase : IsCountablyCompact (range base) := by
    rw [← image_univ]
    exact (isCountablyCompact_univ_iff.mpr ScatteredOmegaOneInterval.countablyCompactSpace).image
      continuous_base
  have htop : IsCountablyCompact ({top false, top true} : Set ScatteredOmegaOneDoubleTop) :=
    (isCompact_singleton.union isCompact_singleton).isCountablyCompact
  have huniv : (univ : Set ScatteredOmegaOneDoubleTop) = range base ∪ {top false, top true} := by
    ext x
    cases x with
    | base p => simp
    | top b => cases b <;> simp
  rw [huniv]
  exact hbase.union htop

end ScatteredOmegaOneDoubleTop

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.ScatteredOmegaOneNatTail
section _Consolidated_007

/-!
# Scattered product of `[0, 1]` and `ω₁` with a left-order natural tail

This file constructs a ZFC normal, connected, scattered space that is neither completely normal,
nor strongly connected, nor biconnected, nor countably metacompact:

* `TopologyByExample.ScatteredOmegaOneNatTail`: the disjoint union
  `ScatteredOmegaOneInterval ⊔ ℕ` where a set `U` is open iff its trace on
  `ScatteredOmegaOneInterval` is open, its trace on `ℕ` is downward closed, and whenever `U` meets
  `ℕ`, there is a Euclidean open neighbourhood `V ⊆ [0, 1]` of `0` with `V × ω₁ ⊆ U`.

## Main statements

* `TopologyByExample.ScatteredOmegaOneNatTail.scatteredSpace`
* `TopologyByExample.ScatteredOmegaOneNatTail.preconnectedSpace`
* `TopologyByExample.ScatteredOmegaOneNatTail.normalSpace`
* `TopologyByExample.ScatteredOmegaOneNatTail.not_completelyNormalSpace`
* `TopologyByExample.ScatteredOmegaOneNatTail.not_stronglyConnectedSpace`
* `TopologyByExample.ScatteredOmegaOneNatTail.not_biconnectedSpace`
* `TopologyByExample.ScatteredOmegaOneNatTail.not_countablyMetacompactSpace`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Order unitInterval

namespace TopologyByExample

/-- `ScatteredOmegaOneInterval` extended by a left-order tail `ℕ` attached over `0 ∈ [0, 1]`. -/
inductive ScatteredOmegaOneNatTail : Type
  /-- A point of the scattered product `[0, 1] × ω₁`. -/
  | base (p : ScatteredOmegaOneInterval)
  /-- A point of the adjoined left-order natural tail `ℕ`. -/
  | tail (n : ℕ)

namespace ScatteredOmegaOneNatTail

/-- Open sets in `ScatteredOmegaOneNatTail`: their trace on `ScatteredOmegaOneInterval` is open,
their trace on `ℕ` is downward closed, and any open set meeting `ℕ` contains `V × ω₁` for some
Euclidean open neighbourhood `V ⊆ [0, 1]` of `0`. -/
instance instTopologicalSpace : TopologicalSpace ScatteredOmegaOneNatTail where
  IsOpen U :=
    IsOpen (base ⁻¹' U) ∧
    (∀ m n : ℕ, m ≤ n → tail n ∈ U → tail m ∈ U) ∧
    (∀ n : ℕ, tail n ∈ U →
      ∃ V : Set unitInterval, IsOpen V ∧ (0 : unitInterval) ∈ V ∧
        ∀ t ∈ V, ∀ α : OmegaOne, base ⟨t, α⟩ ∈ U)
  isOpen_univ :=
    ⟨isOpen_univ, fun _ _ _ _ ↦ mem_univ _,
     fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ :=
    ⟨h₁.1.inter h₂.1,
     fun m n hmn hn ↦ ⟨h₁.2.1 m n hmn hn.1, h₂.2.1 m n hmn hn.2⟩,
     fun n hn ↦ by
       obtain ⟨V₁, hV₁, h0₁, hsub₁⟩ := h₁.2.2 n hn.1
       obtain ⟨V₂, hV₂, h0₂, hsub₂⟩ := h₂.2.2 n hn.2
       exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨h0₁, h0₂⟩,
         fun t ht α ↦ ⟨hsub₁ t ht.1 α, hsub₂ t ht.2 α⟩⟩⟩
  isOpen_sUnion S hS :=
    ⟨by
        rw [preimage_sUnion]
        exact isOpen_biUnion fun U hU ↦ (hS U hU).1,
     fun m n hmn ⟨U, hUS, hnU⟩ ↦ ⟨U, hUS, (hS U hUS).2.1 m n hmn hnU⟩,
     fun n ⟨U, hUS, hnU⟩ ↦ by
       obtain ⟨V, hV, h0V, hsub⟩ := (hS U hUS).2.2 n hnU
       exact ⟨V, hV, h0V, fun t ht α ↦ ⟨U, hUS, hsub t ht α⟩⟩⟩

theorem isOpen_iff {U : Set ScatteredOmegaOneNatTail} :
    IsOpen U ↔
      IsOpen (base ⁻¹' U) ∧
      (∀ m n : ℕ, m ≤ n → tail n ∈ U → tail m ∈ U) ∧
      (∀ n : ℕ, tail n ∈ U →
        ∃ V : Set unitInterval, IsOpen V ∧ (0 : unitInterval) ∈ V ∧
          ∀ t ∈ V, ∀ α : OmegaOne, base ⟨t, α⟩ ∈ U) :=
  Iff.rfl

instance instNonempty : Nonempty ScatteredOmegaOneNatTail := ⟨tail 0⟩

instance instNontrivial : Nontrivial ScatteredOmegaOneNatTail :=
  ⟨⟨tail 0, base ⟨1, ⊥⟩, fun h ↦ by cases h⟩⟩

theorem base_injective : Function.Injective base := fun _ _ h ↦ by cases h; rfl

theorem tail_injective : Function.Injective tail := fun _ _ h ↦ by cases h; rfl

theorem continuous_base : Continuous base :=
  continuous_def.mpr fun _ hU ↦ hU.1

/-- `base` is an open embedding of `ScatteredOmegaOneInterval` into `ScatteredOmegaOneNatTail`. -/
theorem isOpenEmbedding_base : IsOpenEmbedding base := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_base base_injective ?_
  intro U hU
  refine ⟨?_, (fun _ _ _ ⟨_, _, h⟩ ↦ by cases h), (fun _ ⟨_, _, h⟩ ↦ by cases h)⟩
  rwa [preimage_image_eq U base_injective]

/-- Projection onto `[0, 1]`, collapsing the natural tail to `0`. -/
def proj : ScatteredOmegaOneNatTail → unitInterval
  | base p => p.coord
  | tail _ => 0

theorem continuous_proj : Continuous proj := by
  rw [continuous_def]
  intro W hW
  refine ⟨ScatteredOmegaOneInterval.continuous_coord.isOpen_preimage W hW,
    fun _ _ _ hn ↦ hn, fun _ hn ↦ ?_⟩
  exact ⟨W, hW, hn, fun t ht α ↦ ht⟩

/-- Initial segment `range base ∪ {tail k | k ≤ n}` is open in `ScatteredOmegaOneNatTail`. -/
theorem isOpen_base_union_tail_le (n : ℕ) :
    IsOpen (range base ∪ {x | ∃ k ≤ n, x = tail k}) := by
  refine ⟨?_, fun m k hmk hk ↦ ?_, fun _ _ ↦
    ⟨univ, isOpen_univ, mem_univ _, fun t _ α ↦ Or.inl ⟨⟨t, α⟩, rfl⟩⟩⟩
  · have hpre : base ⁻¹' (range base ∪ {x | ∃ k ≤ n, x = tail k}) = univ :=
      eq_univ_of_forall fun p ↦ Or.inl ⟨p, rfl⟩
    rw [hpre]
    exact isOpen_univ
  · rcases hk with ⟨_, h⟩ | ⟨j, hjn, hkj⟩
    · cases h
    · have hjeq : k = j := tail_injective hkj
      exact Or.inr ⟨m, hmk.trans (hjeq ▸ hjn), rfl⟩

/-- `ScatteredOmegaOneNatTail` is scattered: a nonempty subset meeting the open base inherits an
isolated point from `ScatteredOmegaOneInterval`, while a subset of the tail has a least natural
element, which is isolated in it. -/
theorem scatteredSpace : ScatteredSpace ScatteredOmegaOneNatTail := by
  classical
  rw [scatteredSpace_iff_exists_isolated]
  intro S hS
  by_cases hbase : (base ⁻¹' S).Nonempty
  · obtain ⟨p, hpS, U, hU, hUp⟩ :=
      scatteredSpace_iff_exists_isolated.mp ScatteredOmegaOneInterval.scatteredSpace
        (base ⁻¹' S) hbase
    obtain ⟨U₀, hU₀sub, hU₀open, hpU₀⟩ := mem_nhds_iff.mp hU
    have himg_open : IsOpen (base '' U₀) := isOpenEmbedding_base.isOpenMap U₀ hU₀open
    refine ⟨base p, hpS, base '' U₀, himg_open.mem_nhds ⟨p, hpU₀, rfl⟩, ?_⟩
    rintro _ ⟨⟨q, hqU₀, rfl⟩, hqS⟩
    have hqp : q = p := mem_singleton_iff.mp (hUp ⟨hU₀sub hqU₀, hqS⟩)
    exact mem_singleton_iff.mpr (congrArg base hqp)
  · rw [not_nonempty_iff_eq_empty] at hbase
    have htail : ∃ n : ℕ, tail n ∈ S := by
      obtain ⟨x, hxS⟩ := hS
      cases x with
      | base p => exact (hbase.subset (show p ∈ base ⁻¹' S from hxS)).elim
      | tail n => exact ⟨n, hxS⟩
    let n₀ : ℕ := Nat.find htail
    have hn₀ : tail n₀ ∈ S := Nat.find_spec htail
    let U : Set ScatteredOmegaOneNatTail := range base ∪ {x | ∃ k ≤ n₀, x = tail k}
    refine ⟨tail n₀, hn₀, U, (isOpen_base_union_tail_le n₀).mem_nhds (Or.inr ⟨n₀, le_rfl, rfl⟩),
      ?_⟩
    rintro y ⟨hyU, hyS⟩
    rcases hyU with ⟨p, rfl⟩ | ⟨k, hkn, rfl⟩
    · exact (hbase.subset (show p ∈ base ⁻¹' S from hyS)).elim
    · have hle : n₀ ≤ k := Nat.find_min' htail hyS
      exact mem_singleton_iff.mpr (congrArg tail (le_antisymm hkn hle))

/-- `ScatteredOmegaOneNatTail` is connected because the connected image of
`ScatteredOmegaOneInterval` is dense in it. -/
theorem preconnectedSpace : PreconnectedSpace ScatteredOmegaOneNatTail := by
  rw [preconnectedSpace_iff_univ]
  have := ScatteredOmegaOneInterval.preconnectedSpace
  have hpre : IsPreconnected (range base) :=
    isPreconnected_univ.image base continuous_base.continuousOn |> fun h ↦ by
      rwa [image_univ] at h
  have hcl : closure (range base) = univ := by
    apply eq_univ_of_forall
    intro x
    cases x with
    | base p => exact subset_closure ⟨p, rfl⟩
    | tail n =>
      rw [mem_closure_iff]
      intro U hU hnU
      obtain ⟨V, -, h0V, hsub⟩ := hU.2.2 n hnU
      exact ⟨base ⟨0, ⊥⟩, hsub 0 h0V ⊥, ⟨⟨0, ⊥⟩, rfl⟩⟩
  exact hcl ▸ hpre.closure

/-- Any closed subset `F` of `ScatteredOmegaOneInterval` projects onto a closed subset of
`[0, 1]`, because the increasing `ω₁`-chain of closures of its horizontal slices stabilizes. -/
private theorem isClosed_iUnion_slice_base {F : Set ScatteredOmegaOneInterval} (hF : IsClosed F) :
    IsClosed (⋃ α : OmegaOne, {t : unitInterval | ⟨t, α⟩ ∈ F}) := by
  classical
  let S : OmegaOne → Set unitInterval := fun α ↦ {t | ⟨t, α⟩ ∈ F}
  have hS_mono : Monotone S := by
    intro α β hαβ t ht
    by_contra hnot
    rcases eq_or_lt_of_le hαβ with rfl | hlt
    · exact hnot ht
    · exact hF.isOpen_compl.1 t β α hnot hlt ht
  have hcl_sub : ∀ α, closure (S α) ⊆ S (Order.succ α) := by
    intro α t ht
    by_contra hnot
    obtain ⟨V, hV, htV, hsub⟩ :=
      hF.isOpen_compl.2 t (Order.succ α) hnot (bot_le.trans_lt (Order.lt_succ α))
    obtain ⟨s, hsV, hsS⟩ := mem_closure_iff.mp ht V hV htV
    exact hsub s hsV α (Order.lt_succ α) hsS
  let C : OmegaOne → Set unitInterval := fun α ↦ closure (S α)
  have hC_mono : Monotone C := fun _ _ h ↦ closure_mono (hS_mono h)
  let O : OmegaOne → Set unitInterval := fun α ↦ (C α)ᶜ
  have hO_anti : Antitone O := fun _ _ h ↦ compl_subset_compl.mpr (hC_mono h)
  have hO_open : ∀ α, IsOpen (O α) := fun _ ↦ isClosed_closure.isOpen_compl
  obtain ⟨B, hB_count, -, hB_basis⟩ := TopologicalSpace.exists_countable_basis unitInterval
  have := hB_count.to_subtype
  let f : B → OmegaOne := fun b ↦
    if h : ∃ γ : OmegaOne, ¬(b.val ⊆ O γ) then h.choose else ⊥
  obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  have hO_stab : ∀ α, α₀ ≤ α → O α = O α₀ := by
    intro α hα
    apply Subset.antisymm (hO_anti hα)
    intro x hx
    obtain ⟨b, hbB, hxb, hbsub⟩ := hB_basis.isOpen_iff.mp (hO_open α₀) x hx
    have hball : b ⊆ O α := by
      by_contra hnot
      have hex : ∃ γ : OmegaOne, ¬(b ⊆ O γ) := ⟨α, hnot⟩
      have hspec : ¬(b ⊆ O (f ⟨b, hbB⟩)) := by
        simpa only [f, dite_eq_left_of_eq_true (eq_true hex)] using hex.choose_spec
      have hle : f ⟨b, hbB⟩ ≤ α₀ := hα₀ (mem_range_self (⟨b, hbB⟩ : B))
      exact hspec (hbsub.trans (hO_anti hle))
    exact hball hxb
  have hC_stab : ∀ α, α₀ ≤ α → C α = C α₀ := by
    intro α hα
    have h := congrArg compl (hO_stab α hα)
    simpa only [O, compl_compl] using h
  have hunion : (⋃ α : OmegaOne, S α) = C α₀ := by
    apply Subset.antisymm
    · refine iUnion_subset fun α ↦ ?_
      calc S α ⊆ C α := subset_closure
        _ ⊆ C (max α α₀) := hC_mono (le_max_left α α₀)
        _ = C α₀ := hC_stab (max α α₀) (le_max_right α α₀)
    · exact (hcl_sub α₀).trans (subset_iUnion S (Order.succ α₀))
  rw [hunion]
  exact isClosed_closure

/-- Every closed subset of `ScatteredOmegaOneNatTail` has closed image under `proj`. -/
private theorem isClosed_proj_image {F : Set ScatteredOmegaOneNatTail} (hF : IsClosed F) :
    IsClosed (proj '' F) := by
  have hbase_cl : IsClosed (base ⁻¹' F) := hF.preimage continuous_base
  have hslice_cl : IsClosed (⋃ α : OmegaOne, {t : unitInterval | ⟨t, α⟩ ∈ base ⁻¹' F}) :=
    isClosed_iUnion_slice_base hbase_cl
  by_cases htail : ∃ n : ℕ, tail n ∈ F
  · have heq : proj '' F = (⋃ α : OmegaOne, {t : unitInterval | ⟨t, α⟩ ∈ base ⁻¹' F}) ∪ {0} := by
      ext t
      constructor
      · rintro ⟨x, hxF, rfl⟩
        cases x with
        | base p => exact Or.inl (mem_iUnion.mpr ⟨p.level, hxF⟩)
        | tail n => exact Or.inr rfl
      · rintro (ht | rfl)
        · obtain ⟨α, hα⟩ := mem_iUnion.mp ht
          exact ⟨base ⟨t, α⟩, hα, rfl⟩
        · obtain ⟨n, hn⟩ := htail
          exact ⟨tail n, hn, rfl⟩
    rw [heq]
    exact hslice_cl.union isClosed_singleton
  · have heq : proj '' F = ⋃ α : OmegaOne, {t : unitInterval | ⟨t, α⟩ ∈ base ⁻¹' F} := by
      ext t
      constructor
      · rintro ⟨x, hxF, rfl⟩
        cases x with
        | base p => exact mem_iUnion.mpr ⟨p.level, hxF⟩
        | tail n => exact (htail ⟨n, hxF⟩).elim
      · intro ht
        obtain ⟨α, hα⟩ := mem_iUnion.mp ht
        exact ⟨base ⟨t, α⟩, hα, rfl⟩
    rw [heq]
    exact hslice_cl

/-- `ScatteredOmegaOneNatTail` is normal: disjoint closed sets project to disjoint closed subsets
of `[0, 1]`, whose separating open preimages separate the original closed sets. -/
theorem normalSpace : NormalSpace ScatteredOmegaOneNatTail := by
  refine ⟨fun F₁ F₂ hF₁ hF₂ hdisj ↦ ?_⟩
  have hA₁ : IsClosed (proj '' F₁) := isClosed_proj_image hF₁
  have hA₂ : IsClosed (proj '' F₂) := isClosed_proj_image hF₂
  have hA_disj : Disjoint (proj '' F₁) (proj '' F₂) := by
    rw [Set.disjoint_left]
    rintro t ⟨x₁, hx₁, rfl⟩ ⟨x₂, hx₂, ht⟩
    cases x₁ with
    | base p₁ =>
      cases x₂ with
      | base p₂ =>
        have hcoord : p₂.coord = p₁.coord := ht
        set γ : OmegaOne := max p₁.level p₂.level
        have h1 : base ⟨p₁.coord, γ⟩ ∈ F₁ := by
          by_contra hnot
          rcases eq_or_lt_of_le (le_max_left p₁.level p₂.level) with h | h
          · exact hnot (by simpa [γ, ← h] using hx₁)
          · exact hF₁.isOpen_compl.1.1 p₁.coord γ p₁.level hnot h hx₁
        have h2 : base ⟨p₁.coord, γ⟩ ∈ F₂ := by
          by_contra hnot
          rcases eq_or_lt_of_le (le_max_right p₁.level p₂.level) with h | h
          · exact hnot (by simpa [γ, ← h, ← hcoord] using hx₂)
          · exact hF₂.isOpen_compl.1.1 p₁.coord γ p₂.level hnot h (by simpa [← hcoord] using hx₂)
        exact hdisj.le_bot ⟨h1, h2⟩
      | tail n₂ =>
        have hp₁0 : p₁ = ⟨0, p₁.level⟩ := ScatteredOmegaOneInterval.ext ht.symm rfl
        have hnot1 : tail n₂ ∉ F₁ := fun h ↦ hdisj.le_bot ⟨h, hx₂⟩
        obtain ⟨V, -, h0V, hsub⟩ := hF₁.isOpen_compl.2.2 n₂ hnot1
        exact hsub 0 h0V p₁.level (hp₁0 ▸ hx₁)
    | tail n₁ =>
      cases x₂ with
      | base p₂ =>
        have hp₂0 : p₂ = ⟨0, p₂.level⟩ := ScatteredOmegaOneInterval.ext ht rfl
        have hnot2 : tail n₁ ∉ F₂ := fun h ↦ hdisj.le_bot ⟨hx₁, h⟩
        obtain ⟨V, -, h0V, hsub⟩ := hF₂.isOpen_compl.2.2 n₁ hnot2
        exact hsub 0 h0V p₂.level (hp₂0 ▸ hx₂)
      | tail n₂ =>
        set m : ℕ := max n₁ n₂
        have h1 : tail m ∈ F₁ := by
          by_contra hnot
          exact hF₁.isOpen_compl.2.1 n₁ m (le_max_left n₁ n₂) hnot hx₁
        have h2 : tail m ∈ F₂ := by
          by_contra hnot
          exact hF₂.isOpen_compl.2.1 n₂ m (le_max_right n₁ n₂) hnot hx₂
        exact hdisj.le_bot ⟨h1, h2⟩
  obtain ⟨W₁, W₂, hW₁, hW₂, hsub₁, hsub₂, hWdisj⟩ := normal_separation hA₁ hA₂ hA_disj
  exact ⟨proj ⁻¹' W₁, proj ⁻¹' W₂, hW₁.preimage continuous_proj, hW₂.preimage continuous_proj,
    fun x hx ↦ hsub₁ ⟨x, hx, rfl⟩, fun x hx ↦ hsub₂ ⟨x, hx, rfl⟩, hWdisj.preimage proj⟩

/-- `ScatteredOmegaOneNatTail` is not completely normal, because it contains
`ScatteredOmegaOneInterval` as an embedded subspace. -/
theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace ScatteredOmegaOneNatTail := fun _ ↦
  ScatteredOmegaOneInterval.not_completelyNormalSpace
    isOpenEmbedding_base.isInducing.completelyNormalSpace

/-- The projection to `[0, 1]` yields a non-constant continuous real-valued function. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace ScatteredOmegaOneNatTail := by
  intro h
  let f : C(ScatteredOmegaOneNatTail, ℝ) :=
    ⟨fun x ↦ (proj x : ℝ), continuous_subtypeVal.comp continuous_proj⟩
  have heq := h.apply_eq_apply f (tail 0) (base ⟨1, ⊥⟩)
  change ((0 : unitInterval) : ℝ) = ((1 : unitInterval) : ℝ) at heq
  norm_num at heq

/-- Disjoint specialization pairs in the base obstruct biconnectedness. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace ScatteredOmegaOneNatTail := by
  have h01 : (0 : unitInterval) ≠ 1 := zero_ne_one
  have hbs : (⊥ : OmegaOne) ≠ Order.succ ⊥ := (Order.lt_succ ⊥).ne
  apply not_biconnected_of_specialization_pairs
    ((ScatteredOmegaOneInterval.specializes_bot_succ 0).map continuous_base)
    ((ScatteredOmegaOneInterval.specializes_bot_succ 1).map continuous_base)
  simp [base_injective.eq_iff, ScatteredOmegaOneInterval.ext_iff, h01, hbs, hbs.symm]

/-- `ScatteredOmegaOneNatTail` is not countably metacompact: the increasing open cover
`G n = range base ∪ {tail k | k ≤ n}` admits no point-finite open refinement, since every open
set containing `tail n` also contains `tail 0`. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace ScatteredOmegaOneNatTail := by
  classical
  intro h
  let G : ℕ → Set ScatteredOmegaOneNatTail := fun n ↦ range base ∪ {x | ∃ k ≤ n, x = tail k}
  have hG_open : ∀ u ∈ range G, IsOpen u := by
    rintro _ ⟨n, rfl⟩
    exact isOpen_base_union_tail_le n
  have hG_cov : ⋃₀ range G = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | base p => exact mem_sUnion.mpr ⟨G 0, ⟨0, rfl⟩, Or.inl ⟨p, rfl⟩⟩
    | tail n => exact mem_sUnion.mpr ⟨G n, ⟨n, rfl⟩, Or.inr ⟨n, le_rfl, rfl⟩⟩
  obtain ⟨V, hVo, hVcov, hVfin, hVref⟩ :=
    h.pointFinite_refinement (range G) (countable_range G) hG_open hG_cov
  have hv_ex : ∀ n : ℕ, ∃ v : V, tail n ∈ (v : Set ScatteredOmegaOneNatTail) := by
    intro n
    obtain ⟨v, hvV, hnv⟩ := mem_sUnion.mp (hVcov.symm ▸ mem_univ (tail n))
    exact ⟨⟨v, hvV⟩, hnv⟩
  choose v hv using hv_ex
  have hv0 : ∀ n : ℕ, tail 0 ∈ (v n : Set ScatteredOmegaOneNatTail) := fun n ↦
    (hVo (v n) (v n).property).2.1 0 n (Nat.zero_le n) (hv n)
  let S : Set V := {w : V | tail 0 ∈ (w : Set ScatteredOmegaOneNatTail)}
  have hSfin : S.Finite := hVfin (tail 0)
  have hk_ex : ∀ w : V, ∃ k : ℕ, (w : Set ScatteredOmegaOneNatTail) ⊆ G k := by
    intro w
    obtain ⟨_, ⟨k, rfl⟩, hsub⟩ := hVref w w.property
    exact ⟨k, hsub⟩
  choose k hk using hk_ex
  let N : ℕ := hSfin.toFinset.sup k + 1
  have hvN_mem : v N ∈ hSfin.toFinset := hSfin.mem_toFinset.mpr (hv0 N)
  have hkN_le : k (v N) ≤ hSfin.toFinset.sup k := Finset.le_sup hvN_mem
  have hmemG : tail N ∈ G (k (v N)) := hk (v N) (hv N)
  rcases hmemG with ⟨_, h⟩ | ⟨j, hjk, hNj⟩
  · cases h
  · have hEq : N = j := tail_injective hNj
    omega

end ScatteredOmegaOneNatTail

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.UniformUltrafilterOmegaOne
section _Consolidated_008

/-!
# Countably incomplete uniform ultrafilter topology on `ω₁ × ℕ`

We equip `ω₁ × ℕ` with the ultrafilter topology of a countably incomplete uniform ultrafilter `F`
extending both the cocountable filter on `ω₁ × ℕ` and the pullback of `atTop` along the second
coordinate.

Every nonempty open set belongs to `F`, so the space is $T_1$, nondegenerate, hyperconnected,
locally connected, homogeneous, biconnected, and dispersion-free. Because `F` extends the
cocountable filter, removing any countable set leaves a member of `F`, which is uncountable and
hyperconnected — hence the space has **no countable dispersion set** (realising `¬CDS` in ZFC).
Because `F` is countably incomplete and contains `{x | 1 ≤ x.2}`, the space fails to be
first-countable, separable, Lindelöf, paracompact, Baire, or $\sigma$-compact.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- The carrier type of the countably incomplete uniform ultrafilter topology on `ω₁ × ℕ`. -/
def UniformUltrafilterOmegaOne : Type := OmegaOne × ℕ

namespace UniformUltrafilterOmegaOne

private theorem not_countable_omegaOne : ¬ Countable OmegaOne := by
  intro hcnt
  have hlt : aleph0 < #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne]
    exact aleph0_lt_aleph_one
  exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcnt)

private theorem not_countable_space : ¬ Countable UniformUltrafilterOmegaOne := by
  intro hcnt
  exact not_countable_omegaOne (@Function.Injective.countable OmegaOne UniformUltrafilterOmegaOne
    hcnt (fun α ↦ (α, 0)) fun _ _ h ↦ congrArg Prod.fst h)

/-- The cocountable filter on `UniformUltrafilterOmegaOne`. -/
def cocountableFilter : Filter UniformUltrafilterOmegaOne where
  sets := {s | sᶜ.Countable}
  univ_sets := by simp
  sets_of_superset {s t} hs hst := hs.mono (compl_subset_compl.mpr hst)
  inter_sets {s t} hs ht := by
    change (s ∩ t)ᶜ.Countable
    rw [compl_inter]
    exact hs.union ht

/-- The base filter generated by cocountable sets and cofinal tails in the `ℕ`-coordinate. -/
def baseFilter : Filter UniformUltrafilterOmegaOne :=
  cocountableFilter ⊓ Filter.comap (fun x : UniformUltrafilterOmegaOne ↦ x.2) Filter.atTop

instance baseFilter_neBot : baseFilter.NeBot := by
  rw [baseFilter, Filter.inf_neBot_iff]
  intro s hs t ht
  have hs_cnt : sᶜ.Countable := hs
  obtain ⟨u, hu, hut⟩ := Filter.mem_comap.mp ht
  obtain ⟨N, hN⟩ := Filter.mem_atTop_sets.mp hu
  have hproj_cnt : ((fun x : UniformUltrafilterOmegaOne ↦ x.1) '' sᶜ : Set OmegaOne).Countable :=
    hs_cnt.image _
  have hne : ((fun x : UniformUltrafilterOmegaOne ↦ x.1) '' sᶜ : Set OmegaOne)ᶜ.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
    exact not_countable_omegaOne (Set.countable_univ_iff.mp (hemp ▸ hproj_cnt))
  obtain ⟨α, hα⟩ := hne
  refine ⟨(α, N), ?_, hut (hN N le_rfl)⟩
  by_contra hnot
  exact hα ⟨(α, N), hnot, rfl⟩

/-- A fixed countably incomplete uniform ultrafilter on `ω₁ × ℕ`. -/
def ultra : Ultrafilter UniformUltrafilterOmegaOne :=
  Ultrafilter.of baseFilter

private theorem ultra_le_cocountable :
    (ultra : Filter UniformUltrafilterOmegaOne) ≤ cocountableFilter :=
  (Ultrafilter.of_le baseFilter).trans inf_le_left

private theorem ultra_le_comap_atTop :
    (ultra : Filter UniformUltrafilterOmegaOne) ≤
      Filter.comap (fun x : UniformUltrafilterOmegaOne ↦ x.2) Filter.atTop :=
  (Ultrafilter.of_le baseFilter).trans inf_le_right

/-- Every cocountable set belongs to `ultra`. -/
theorem mem_ultra_of_countable_compl {s : Set UniformUltrafilterOmegaOne} (hs : sᶜ.Countable) :
    s ∈ ultra :=
  ultra_le_cocountable hs

/-- No countable set belongs to `ultra`. -/
theorem notMem_ultra_of_countable {s : Set UniformUltrafilterOmegaOne} (hs : s.Countable) :
    s ∉ ultra := by
  have hc : sᶜ ∈ ultra := mem_ultra_of_countable_compl (by simpa only [compl_compl] using hs)
  exact ultra.compl_mem_iff_notMem.mp hc

/-- Every cofinal tail `{x | n ≤ x.2}` belongs to `ultra`. -/
theorem tail_mem_ultra (n : ℕ) : {x : UniformUltrafilterOmegaOne | n ≤ x.2} ∈ ultra :=
  ultra_le_comap_atTop (Filter.mem_comap.mpr ⟨Set.Ici n, Filter.Ici_mem_atTop n, Subset.rfl⟩)

/-- The ultrafilter topology on `UniformUltrafilterOmegaOne`: open sets are members of `ultra`
together with `∅`. -/
instance : TopologicalSpace UniformUltrafilterOmegaOne where
  IsOpen s := s ∈ ultra ∨ s = ∅
  isOpen_univ := Or.inl univ_mem
  isOpen_inter s t := by
    rintro (hs | rfl) (ht | rfl)
    exacts [Or.inl (inter_mem hs ht), Or.inr (inter_empty s), Or.inr (empty_inter t),
      Or.inr (empty_inter _)]
  isOpen_sUnion k hk := by
    by_cases h : ∃ s ∈ k, s ∈ ultra
    · obtain ⟨s, hsk, hs⟩ := h
      exact Or.inl (mem_of_superset hs (subset_sUnion_of_mem hsk))
    · push Not at h
      exact Or.inr (sUnion_eq_empty.2 fun s hs ↦ (hk s hs).resolve_left (h s hs))

/-- A set is open iff it belongs to `ultra` or is empty. -/
theorem isOpen_iff {s : Set UniformUltrafilterOmegaOne} : IsOpen s ↔ s ∈ ultra ∨ s = ∅ :=
  Iff.rfl

/-- Every nonempty open set belongs to `ultra`. -/
theorem mem_ultra_of_isOpen {s : Set UniformUltrafilterOmegaOne} (hs : IsOpen s)
    (hne : s.Nonempty) : s ∈ ultra :=
  (isOpen_iff.mp hs).resolve_right hne.ne_empty

/-- The space is nontrivial. -/
instance nontrivial : Nontrivial UniformUltrafilterOmegaOne :=
  ⟨⟨(⊥, 0), (⊥, 1), fun h ↦ by cases congrArg Prod.snd h⟩⟩

/-- Every singleton is closed because its complement is cocountable. -/
instance t1Space : T1Space UniformUltrafilterOmegaOne where
  t1 x := by
    rw [← isOpen_compl_iff]
    exact Or.inl (mem_ultra_of_countable_compl
      (by simpa only [compl_compl] using countable_singleton x))

/-- Every subset belonging to `ultra` is preconnected. -/
theorem isPreconnected_of_mem_ultra {s : Set UniformUltrafilterOmegaOne} (hs : s ∈ ultra) :
    IsPreconnected s := by
  intro u v hu hv hsub ⟨x, hxs, hxu⟩ ⟨y, hys, hyv⟩
  have huF : u ∈ ultra := mem_ultra_of_isOpen hu ⟨x, hxu⟩
  have hvF : v ∈ ultra := mem_ultra_of_isOpen hv ⟨y, hyv⟩
  obtain ⟨z, hzs, hzu, hzv⟩ := ultra.nonempty_of_mem (inter_mem hs (inter_mem huF hvF))
  exact ⟨z, hzs, hzu, hzv⟩

/-- Any two nonempty open sets intersect, so the space is hyperconnected. -/
instance preirreducibleSpace : PreirreducibleSpace UniformUltrafilterOmegaOne where
  isPreirreducible_univ u v hu hv hu' hv' := by
    rw [univ_inter] at hu' hv' ⊢
    exact ultra.nonempty_of_mem
      (inter_mem (mem_ultra_of_isOpen hu hu') (mem_ultra_of_isOpen hv hv'))

/-- The space is connected. -/
theorem connectedSpace : ConnectedSpace UniformUltrafilterOmegaOne :=
  ⟨⟨(⊥, 0)⟩⟩

/-- Every subset outside `ultra` is discrete (in fact every subset of it is closed). -/
private theorem subsingleton_of_isPreconnected_of_notMem_ultra
    {s : Set UniformUltrafilterOmegaOne} (hs : IsPreconnected s) (hnot : s ∉ ultra) :
    s.Subsingleton := by
  intro x hxs y hys
  by_contra hxy
  have hsc : sᶜ ∈ ultra := ultra.compl_mem_iff_notMem.mpr hnot
  have hU : IsOpen (insert x sᶜ) := Or.inl (mem_of_superset hsc (subset_insert _ _))
  have hV : IsOpen ((s \ {x}) ∪ sᶜ) := Or.inl (mem_of_superset hsc subset_union_right)
  have hcov : s ⊆ insert x sᶜ ∪ ((s \ {x}) ∪ sᶜ) := fun z hz ↦ by
    by_cases hzx : z = x
    · exact Or.inl (Or.inl hzx)
    · exact Or.inr (Or.inl ⟨hz, hzx⟩)
  obtain ⟨z, hzs, hzu, hzv⟩ := hs (insert x sᶜ) ((s \ {x}) ∪ sᶜ) hU hV hcov
    ⟨x, hxs, Or.inl rfl⟩ ⟨y, hys, Or.inl ⟨hys, Ne.symm hxy⟩⟩
  rcases hzu with rfl | hzsc
  · rcases hzv with ⟨_, hne⟩ | hzsc
    · exact hne rfl
    · exact hzsc hzs
  · exact hzsc hzs

/-- The space is biconnected: of any two disjoint sets, at least one lies outside `ultra` and is
therefore discrete. -/
theorem biconnectedSpace : BiconnectedSpace UniformUltrafilterOmegaOne where
  isPreconnected_univ := isPreconnected_of_mem_ultra univ_mem
  partition_subsingleton s t hs ht hdisj _ := by
    by_cases hsF : s ∈ ultra
    · right
      have htnot : t ∉ ultra := fun htF ↦ by
        obtain ⟨x, hxs, hxt⟩ := ultra.nonempty_of_mem (inter_mem hsF htF)
        exact Set.disjoint_left.mp hdisj hxs hxt
      exact subsingleton_of_isPreconnected_of_notMem_ultra ht htnot
    · left
      exact subsingleton_of_isPreconnected_of_notMem_ultra hs hsF

/-- Removing any countable set leaves a member of `ultra`, which is uncountable and preconnected,
so the space has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet UniformUltrafilterOmegaOne := by
  rintro ⟨D, hD_cnt, hD_td⟩
  have hDcF : Dᶜ ∈ ultra := mem_ultra_of_countable_compl (by simpa only [compl_compl] using hD_cnt)
  have hDc_conn : IsPreconnected Dᶜ := isPreconnected_of_mem_ultra hDcF
  have hDc_sub : Dᶜ.Subsingleton := hD_td Dᶜ Subset.rfl hDc_conn
  exact not_countable_space (Set.countable_univ_iff.mp
    ((hD_cnt.union hDc_sub.countable).mono (by rw [union_compl_self])))

/-- In particular, the space has no dispersion point. -/
theorem not_hasDispersionPoint : ¬ HasDispersionPoint UniformUltrafilterOmegaOne := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact not_hasCountableDispersionSet ⟨{p}, countable_singleton p, hp⟩

/-- The space is not Hausdorff (it is hyperconnected and nontrivial). -/
theorem not_t2Space : ¬ T2Space UniformUltrafilterOmegaOne := by
  intro hT2
  obtain ⟨x, y, hxy⟩ := exists_pair_ne UniformUltrafilterOmegaOne
  obtain ⟨U, V, hU, hV, hxU, hyV, hdisj⟩ := t2_separation hxy
  obtain ⟨z, hzU, hzV⟩ := ultra.nonempty_of_mem
    (inter_mem (mem_ultra_of_isOpen hU ⟨x, hxU⟩) (mem_ultra_of_isOpen hV ⟨y, hyV⟩))
  exact Set.disjoint_left.mp hdisj hzU hzV

/-- The space is not first-countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology UniformUltrafilterOmegaOne := by
  intro h1c
  let x : UniformUltrafilterOmegaOne := (⊥, 0)
  obtain ⟨s, hs⟩ := (nhds x).exists_antitone_basis
  have hpick : ∀ n : ℕ, ∃ y ∈ s n, y ≠ x := fun n ↦ by
    obtain ⟨U, hU_sub, hU_open, hxU⟩ := mem_nhds_iff.mp (hs.mem n)
    have hUF : U ∈ ultra := mem_ultra_of_isOpen hU_open ⟨x, hxU⟩
    by_contra! hall
    have hUsub : U ⊆ {x} := fun y hy ↦ hall y (hU_sub hy)
    exact notMem_ultra_of_countable ((countable_singleton x).mono hUsub) hUF
  let y : ℕ → UniformUltrafilterOmegaOne := fun n ↦ (hpick n).choose
  have hy_mem : ∀ n, y n ∈ s n := fun n ↦ (hpick n).choose_spec.1
  have hy_ne : ∀ n, y n ≠ x := fun n ↦ (hpick n).choose_spec.2
  let W : Set UniformUltrafilterOmegaOne := (Set.range y)ᶜ
  have hW_open : IsOpen W :=
    Or.inl (mem_ultra_of_countable_compl (by simpa only [W, compl_compl] using countable_range y))
  have hxW : x ∈ W := fun ⟨n, hn⟩ ↦ hy_ne n hn
  obtain ⟨n, hn⟩ := hs.mem_iff.mp (hW_open.mem_nhds hxW)
  exact hn (hy_mem n) ⟨n, rfl⟩

/-- The space is not separable: the complement of any countable set is nonempty and open. -/
theorem not_separableSpace : ¬ SeparableSpace UniformUltrafilterOmegaOne := by
  intro hsep
  obtain ⟨D, hD_cnt, hD_dense⟩ := exists_countable_dense UniformUltrafilterOmegaOne
  have hDcF : Dᶜ ∈ ultra := mem_ultra_of_countable_compl (by simpa only [compl_compl] using hD_cnt)
  obtain ⟨x, hxDc, hxD⟩ := dense_iff_inter_open.mp hD_dense Dᶜ (Or.inl hDcF)
    (ultra.nonempty_of_mem hDcF)
  exact hxDc hxD

/-- The space is not Lindelöf: `ω₁ × {0}` is an uncountable closed discrete subset. -/
theorem not_lindelofSpace : ¬ LindelofSpace UniformUltrafilterOmegaOne := by
  intro hlind
  let A : Set UniformUltrafilterOmegaOne := {x | 1 ≤ x.2}
  have hAF : A ∈ ultra := tail_mem_ultra 1
  let U : OmegaOne → Set UniformUltrafilterOmegaOne := fun α ↦ insert (α, 0) A
  have hU_open : ∀ α, IsOpen (U α) := fun α ↦ Or.inl (mem_of_superset hAF (subset_insert _ _))
  have hU_cov : Set.univ ⊆ ⋃ α, U α := by
    intro ⟨α, n⟩ _
    cases n with
    | zero => exact Set.mem_iUnion.mpr ⟨α, Or.inl rfl⟩
    | succ k => exact Set.mem_iUnion.mpr ⟨⊥, Or.inr (Nat.succ_le_succ (Nat.zero_le k))⟩
  obtain ⟨t, ht_cnt, ht_cov⟩ :=
    isLindelof_iff_countable_subcover.mp (isLindelof_univ (X := UniformUltrafilterOmegaOne))
      U hU_open hU_cov
  have hsub : Set.univ ⊆ t := fun α _ ↦ by
    obtain ⟨β, hβt, hmem⟩ := Set.mem_iUnion₂.mp (ht_cov (Set.mem_univ (α, 0)))
    rcases hmem with heq | hge
    · cases congrArg Prod.fst heq
      exact hβt
    · exact absurd hge (Nat.not_succ_le_zero 0)
  exact not_countable_omegaOne (Set.countable_univ_iff.mp (ht_cnt.mono hsub))

/-- The space is not paracompact: every open refinement of `{insert (α, 0) A | α : ω₁}` has
uncountably many nonempty open sets, all of which belong to `ultra` and therefore meet every
neighborhood of `(⊥, 0)`. -/
theorem not_paracompactSpace : ¬ ParacompactSpace UniformUltrafilterOmegaOne := by
  intro hpara
  let A : Set UniformUltrafilterOmegaOne := {x | 1 ≤ x.2}
  have hAF : A ∈ ultra := tail_mem_ultra 1
  let U : OmegaOne → Set UniformUltrafilterOmegaOne := fun α ↦ insert (α, 0) A
  have hU_open : ∀ α, IsOpen (U α) := fun α ↦ Or.inl (mem_of_superset hAF (subset_insert _ _))
  have hU_cov : (⋃ α, U α) = Set.univ := by
    ext x
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    rcases x with ⟨α, n⟩
    cases n with
    | zero => exact ⟨α, Or.inl rfl⟩
    | succ k => exact ⟨⊥, Or.inr (Nat.succ_le_succ (Nat.zero_le k))⟩
  obtain ⟨ι, V, hV_open, hV_cov, hV_lf, hV_ref⟩ :=
    hpara.locallyFinite_refinement OmegaOne U hU_open hU_cov
  obtain ⟨W, hW_nhds, hW_fin⟩ := hV_lf (⊥, 0)
  obtain ⟨W₀, hW₀_sub, hW₀_open, h0W₀⟩ := mem_nhds_iff.mp hW_nhds
  have hW₀F : W₀ ∈ ultra := mem_ultra_of_isOpen hW₀_open ⟨(⊥, 0), h0W₀⟩
  -- Each `(α, 0)` belongs to some `V (idx α)` which contains no `(β, 0)` for `β ≠ α`.
  have hpick : ∀ α : OmegaOne, ∃ i : ι, (α, 0) ∈ V i := fun α ↦
    Set.mem_iUnion.mp (hV_cov.symm ▸ Set.mem_univ (α, 0))
  let idx : OmegaOne → ι := fun α ↦ (hpick α).choose
  have hidx_inj : Function.Injective idx := by
    intro α β hab
    obtain ⟨γ, hγ⟩ := hV_ref (idx α)
    have hα : (α, 0) ∈ U γ := hγ (hpick α).choose_spec
    have hβ : (β, 0) ∈ U γ := hγ (hab ▸ (hpick β).choose_spec)
    rcases hα with hαeq | hαge
    · rcases hβ with hβeq | hβge
      · exact (congrArg Prod.fst hαeq).trans (congrArg Prod.fst hβeq).symm
      · exact absurd hβge (Nat.not_succ_le_zero 0)
    · exact absurd hαge (Nat.not_succ_le_zero 0)
  have hidx_sub : Set.range idx ⊆ {i : ι | (V i ∩ W).Nonempty} := by
    rintro _ ⟨α, rfl⟩
    have hVF : V (idx α) ∈ ultra := mem_ultra_of_isOpen (hV_open _) ⟨(α, 0), (hpick α).choose_spec⟩
    obtain ⟨z, hzV, hzW₀⟩ := ultra.nonempty_of_mem (inter_mem hVF hW₀F)
    exact ⟨z, hzV, hW₀_sub hzW₀⟩
  have hfin_range : (Set.range idx).Finite := hW_fin.subset hidx_sub
  have hcnt_omega : Countable OmegaOne := by
    have hpre := hfin_range.countable.preimage hidx_inj
    rw [Set.preimage_range] at hpre
    exact Set.countable_univ_iff.mp hpre
  exact not_countable_omegaOne hcnt_omega

/-- The space is not Baire: the cofinal tails `{x | n ≤ x.2}` are dense open sets with empty
intersection. -/
theorem not_baireSpace : ¬ BaireSpace UniformUltrafilterOmegaOne := by
  intro hbaire
  let U (n : ℕ) : Set UniformUltrafilterOmegaOne := {x | n ≤ x.2}
  have hU_open : ∀ n, IsOpen (U n) := fun n ↦ Or.inl (tail_mem_ultra n)
  have hU_dense : ∀ n, Dense (U n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro V hV hVne
    obtain ⟨z, hzU, hzV⟩ := ultra.nonempty_of_mem
      (inter_mem (tail_mem_ultra n) (mem_ultra_of_isOpen hV hVne))
    exact ⟨z, hzV, hzU⟩
  have hdense_inter : Dense (⋂ n, U n) := BaireSpace.baire_property U hU_open hU_dense
  have hemp : (⋂ n, U n) = ∅ := by
    ext x
    simp only [Set.mem_iInter, Set.mem_empty_iff_false, iff_false, not_forall]
    exact ⟨x.2 + 1, by change ¬(x.2 + 1 ≤ x.2); omega⟩
  rw [hemp] at hdense_inter
  exact dense_iff_inter_open.mp hdense_inter Set.univ isOpen_univ ⟨(⊥, 0), trivial⟩ |>.elim
    fun _ h ↦ h.2

/-- Every compact subset is finite (so the space is anticompact, hence not $\sigma$-compact). -/
theorem anticompactSpace : ∀ K : Set UniformUltrafilterOmegaOne, IsCompact K → K.Finite := by
  intro K hK
  by_contra hKinf
  have hinf : K.Infinite := hKinf
  let emb := hinf.natEmbedding
  let f : ℕ → UniformUltrafilterOmegaOne := fun n ↦ (emb n).val
  have hf_inj : Function.Injective f := fun a b h ↦ emb.injective (Subtype.ext h)
  have hf_mem : ∀ n, f n ∈ K := fun n ↦ (emb n).property
  let S : Set UniformUltrafilterOmegaOne := Set.range f
  have hScF : Sᶜ ∈ ultra :=
    mem_ultra_of_countable_compl (by simpa only [compl_compl] using countable_range f)
  let U : ℕ → Set UniformUltrafilterOmegaOne := fun n ↦ insert (f n) Sᶜ
  have hU_open : ∀ n, IsOpen (U n) := fun n ↦ Or.inl (mem_of_superset hScF (subset_insert _ _))
  have hK_cov : K ⊆ ⋃ n, U n := fun x _ ↦ by
    by_cases hxS : x ∈ S
    · obtain ⟨n, rfl⟩ := hxS
      exact Set.mem_iUnion.mpr ⟨n, Or.inl rfl⟩
    · exact Set.mem_iUnion.mpr ⟨0, Or.inr hxS⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hU_open hK_cov
  have hsub : Set.univ ⊆ (t : Set ℕ) := fun n _ ↦ by
    obtain ⟨m, hmt, hmem⟩ := Set.mem_iUnion₂.mp (ht (hf_mem n))
    rcases hmem with heq | hnot
    · exact hf_inj heq ▸ hmt
    · exact absurd ⟨n, rfl⟩ hnot
  exact Set.infinite_univ (t.finite_toSet.subset hsub)

/-- The space is not $\sigma$-compact (every compact subset is finite, so any countable union of
compact sets is countable). -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace UniformUltrafilterOmegaOne := by
  intro hsc
  have hcov : (Set.univ : Set UniformUltrafilterOmegaOne) =
      ⋃ n : ℕ, compactCovering UniformUltrafilterOmegaOne n :=
    (iUnion_compactCovering UniformUltrafilterOmegaOne).symm
  have hcnt : (Set.univ : Set UniformUltrafilterOmegaOne).Countable := by
    rw [hcov]
    exact Set.countable_iUnion fun n ↦
      (anticompactSpace _ (isCompact_compactCovering UniformUltrafilterOmegaOne n)).countable
  exact not_countable_space (Set.countable_univ_iff.mp hcnt)

/-- Every nonempty open set belongs to `ultra` and is therefore connected, so the space is locally
connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace UniformUltrafilterOmegaOne :=
  ⟨fun x ↦ ⟨fun U ↦ by
    constructor
    · intro hU
      obtain ⟨V, hVsub, hVopen, hxV⟩ := mem_nhds_iff.mp hU
      exact ⟨V, ⟨hVopen, hxV, ⟨⟨x, hxV⟩, isPreconnected_of_mem_ultra
        (mem_ultra_of_isOpen hVopen ⟨x, hxV⟩)⟩⟩, hVsub⟩
    · rintro ⟨V, ⟨hVopen, hxV, _⟩, hVsub⟩
      exact mem_nhds_iff.mpr ⟨V, hVsub, hVopen, hxV⟩⟩⟩

open Classical in
/-- Swapping any two points preserves membership in `ultra` (since a finite symmetric difference
lies in the cocountable filter), so the space is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace UniformUltrafilterOmegaOne := by
  refine ⟨fun x y ↦ ?_⟩
  let e : UniformUltrafilterOmegaOne ≃ UniformUltrafilterOmegaOne := Equiv.swap x y
  have hmem : ∀ s : Set UniformUltrafilterOmegaOne, e ⁻¹' s ∈ ultra ↔ s ∈ ultra := by
    intro s
    have hdiff : ∀ z : UniformUltrafilterOmegaOne, z ∉ ({x, y} : Set UniformUltrafilterOmegaOne) →
        (z ∈ e ⁻¹' s ↔ z ∈ s) := fun z hz ↦ by
      have hzx : z ≠ x := fun h ↦ hz (Or.inl h)
      have hzy : z ≠ y := fun h ↦ hz (Or.inr h)
      simp only [Set.mem_preimage, e, Equiv.swap_apply_of_ne_of_ne hzx hzy]
    have hpair : ({x, y} : Set UniformUltrafilterOmegaOne)ᶜ ∈ ultra :=
      mem_ultra_of_countable_compl (by
        simpa only [compl_compl] using (countable_singleton y).insert x)
    constructor
    · intro hs
      exact mem_of_superset (inter_mem hs hpair) fun z ⟨hz1, hz2⟩ ↦ (hdiff z hz2).mp hz1
    · intro hs
      exact mem_of_superset (inter_mem hs hpair) fun z ⟨hz1, hz2⟩ ↦ (hdiff z hz2).mpr hz1
  have hcont : Continuous e := by
    rw [continuous_def]
    intro s hs
    rcases isOpen_iff.mp hs with hsF | rfl
    · exact Or.inl ((hmem s).mpr hsF)
    · exact Or.inr rfl
  have hcont_symm : Continuous e.symm := by
    have he : e.symm = e := Equiv.symm_swap x y
    rw [he]
    exact hcont
  exact ⟨⟨e, hcont, hcont_symm⟩, Equiv.swap_apply_left x y⟩

end UniformUltrafilterOmegaOne

end TopologyByExample

end

end _Consolidated_008
