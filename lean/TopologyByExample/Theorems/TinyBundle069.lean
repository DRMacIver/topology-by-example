/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.TinyBundle020
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.DendriteBranchExtensions
public import TopologyByExample.Theorems.PolishSpacesExclusionsV3
public import TopologyByExample.Theorems.TinyBundle068
import TopologyByExample.Theorems.CountableChainCondition

/-!
# `TopologyByExample.Theorems.TinyBundle069`

Antichain bundle of 5 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ContinuumSequentialFanWeight
section _Consolidated_001

/-!
# The continuum sequential fan has weight greater than the continuum

The continuum sequential fan has one spine for each `f : ℕ → ℕ`. Given at most continuum many
open sets containing the vertex, enumerate them by the spines; the open set that, on the spine of
`f`, omits the first point that the `f`-th listed set contains beyond its finitely many gaps, is a
neighbourhood of the vertex containing none of the listed sets. So no base has at most continuum
many members.

This diagonal argument is standard; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.CoreProductTransfers

open TopologyByExample TopologyByExample.CoreProductTransfers
open TopologyByExample.CoreProductTransfers.ContinuumSequentialFan

/-- The continuum sequential fan does not have a base of at most continuum many open sets. -/
theorem continuumSequentialFan_not_weightAtMostContinuum :
    ¬ WeightAtMostContinuum ContinuumSequentialFan := by
  rintro ⟨⟨B, hB, hcard⟩⟩
  let Bv : Set (Set ContinuumSequentialFan) := {b | b ∈ B ∧ vertex ∈ b}
  have hBv : #Bv ≤ #(ℕ → ℕ) := by
    have h1 : #Bv ≤ #B := mk_le_mk_of_subset fun b hb ↦ hb.1
    have h2 : #(ℕ → ℕ) = 𝔠 := by
      rw [← power_def, mk_nat, aleph0_power_aleph0]
    exact h1.trans (hcard.trans h2.ge)
  obtain ⟨b₀, hb₀B, hvb₀, -⟩ := hB.mem_nhds_iff.1 (Filter.univ_mem (f := nhds vertex))
  have : Nonempty Bv := ⟨⟨b₀, hb₀B, hvb₀⟩⟩
  obtain ⟨i⟩ := hBv
  let e : (ℕ → ℕ) → Bv := Function.invFun i
  have he : Function.Surjective e := Function.invFun_surjective i.injective
  -- the gaps of the listed sets along their own spines
  let S : (ℕ → ℕ) → Set ℕ := fun f ↦ {n | pt f n ∉ (e f : Set ContinuumSequentialFan)}
  have hS : ∀ f, (S f).Finite := fun f ↦
    isOpen_iff.1 (hB.isOpen (e f).property.1) (e f).property.2 f
  let N : (ℕ → ℕ) → ℕ := fun f ↦ sSup (S f) + 1
  have hN : ∀ f, pt f (N f) ∈ (e f : Set ContinuumSequentialFan) := by
    intro f
    by_contra h
    have : sSup (S f) + 1 ≤ sSup (S f) := le_csSup (hS f).bddAbove h
    omega
  let U : Set ContinuumSequentialFan := {x | ∀ f n, x = pt f n → N f < n}
  have hvU : vertex ∈ U := fun f n h ↦ (vertex_ne_pt f n h).elim
  have hU : IsOpen U := by
    refine isOpen_iff.2 fun _ g ↦ (Set.finite_Iic (N g)).subset ?_
    intro n hn
    simp only [U, mem_ofPred_eq, not_forall, not_lt] at hn
    obtain ⟨f, m, hfm, hle⟩ := hn
    obtain ⟨rfl, rfl⟩ := pt_inj.1 hfm
    exact hle
  obtain ⟨b, hbB, hvb, hbU⟩ := hB.mem_nhds_iff.1 (hU.mem_nhds hvU)
  obtain ⟨f, hf⟩ := he ⟨b, hbB, hvb⟩
  have hmem : pt f (N f) ∈ b := by
    have := hN f
    rw [hf] at this
    exact this
  exact lt_irrefl _ (hbU hmem f (N f) rfl)

end TopologyByExample.CoreProductTransfers
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.InfiniteComponentBoundaryOrder
section _Consolidated_002

/-!
# `TopologyByExample.Theorems.InfiniteComponentBoundaryOrder`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DendriteFiniteBoundaries
section _Consolidated_001

/-!
# Finite-boundary neighborhoods in dendrites

A point on the initial part of the unique arc from p to y separates p from y.
Its p-side component has only that point in its boundary. Compactness extracts
finitely many such cuts to exclude the complement of a prescribed open
neighborhood. Their intersection is an open neighborhood of p with finite
boundary, contained in the prescribed neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [MetricSpace X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X]
variable (hX : NoSimpleClosedCurve X)

include hX in
/-- A one-point cut inside a neighborhood separates its center from any prescribed outside point. -/
theorem exists_pointBoundary_cut {p y : X} {U : Set X} (hU : IsOpen U)
    (hp : p ∈ U) (hy : y ∉ U) :
    ∃ c ∈ U, ∃ V : Set X, PointBoundary V c ∧ p ∈ V ∧ y ∉ closure V := by
  have hpy : p ≠ y := fun he ↦ hy (he ▸ hp)
  obtain ⟨f, hf⟩ := InjectivelyPathConnectedSpace.exists_injective_path p y hpy
  have hd : Dense (Ioo (0 : I) 1) := by
    apply dense_iff_exists_between.mpr
    intro a b hab
    obtain ⟨t, hat, htb⟩ := exists_between hab
    exact ⟨t, ⟨lt_of_le_of_lt a.property.1 hat, lt_of_lt_of_le htb b.property.2⟩, hat, htb⟩
  obtain ⟨t, ht, htU⟩ := hd.exists_mem_open (hU.preimage f.continuous)
    ⟨0, by simpa only [mem_preimage, f.source] using hp⟩
  have hpc : p ≠ f t := by
    intro he
    have he' := hf (f.source.trans he)
    exact (ne_of_gt ht.1) he'.symm
  let V := connectedComponentIn ({f t}ᶜ : Set X) p
  have hb : PointBoundary V (f t) := pointBoundary_puncture_component (f t) ⟨p, hpc⟩
  have hpV : p ∈ V := mem_connectedComponentIn hpc
  have hyV : y ∉ V := by
    intro hyV
    have hsub := hX.arc_subset_of_isPreconnected isPreconnected_connectedComponentIn hpV hyV f hf
    exact hb.not_mem (hsub (mem_range_self t))
  refine ⟨f t, htU, V, hb, hpV, ?_⟩
  intro hycl
  rcases hb.closure_subset hycl with he | he
  · exact hy (he ▸ htU)
  · exact hyV he

variable [CompactSpace X]

include hX in
/-- Every open neighborhood in a dendrite contains an open neighborhood with finite boundary. -/
theorem exists_finite_boundary_neighborhood (p : X) {U : Set X} (hU : IsOpen U) (hp : p ∈ U) :
    ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ V ⊆ U ∧ (frontier V).Finite := by
  classical
  have hcut (y : (Uᶜ : Set X)) := exists_pointBoundary_cut hX hU hp y.property
  choose c hc V hb hpV hyV using hcut
  have hcover : (Uᶜ : Set X) ⊆ ⋃ y : (Uᶜ : Set X), (closure (V y))ᶜ := by
    intro y hy
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hyV ⟨y, hy⟩⟩
  obtain ⟨F, hF⟩ := hU.isClosed_compl.isCompact.elim_finite_subcover
    (fun y : (Uᶜ : Set X) ↦ (closure (V y))ᶜ) (fun _ ↦ isClosed_closure.isOpen_compl) hcover
  let W : Set X := ⋂ y ∈ F, V y
  have hWo : IsOpen W := isOpen_biInter_finset fun y _ ↦ (hb y).isOpen
  have hpW : p ∈ W := mem_iInter₂.mpr fun y _ ↦ hpV y
  have hWU : W ⊆ U := by
    intro x hx
    by_contra hxU
    obtain ⟨y, hyF, hxy⟩ := mem_iUnion₂.mp (hF hxU)
    exact hxy (subset_closure (mem_iInter₂.mp hx y hyF))
  refine ⟨W, hWo, hpW, hWU, ?_⟩
  apply (F.finite_toSet.image c).subset
  intro x hx
  by_contra hxC
  have hxW : x ∈ W := by
    apply mem_iInter₂.mpr
    intro y hy
    have hxcl : x ∈ closure (V y) :=
      closure_minimal (fun z hz ↦ subset_closure (mem_iInter₂.mp hz y hy))
        isClosed_closure hx.1
    rcases (hb y).closure_subset hxcl with he | he
    · exact False.elim (hxC ⟨y, hy, he.symm⟩)
    · exact he
  apply hx.2
  rw [hWo.interior_eq]
  exact hxW

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.InfiniteComponentBoundaryOrder
section _Consolidated_002

/-!
# Infinite puncture components force unbounded boundary sizes

Each of finitely many chosen components forces a different boundary point
in every sufficiently small neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X] [T1Space X]
variable [LocallyConnectedSpace X] [PreconnectedSpace X]

/-- Infinitely many puncture components rule out every uniform finite bound
on neighborhood boundaries. -/
theorem infinite_components_unbounded_boundaries (c : X)
    [Infinite (ConnectedComponents ({c}ᶜ : Set X))] (n : ℕ) :
    ∃ U : Set X, IsOpen U ∧ c ∈ U ∧
      ∀ V : Set X, IsOpen V → c ∈ V → V ⊆ U → Nonempty (Fin (n + 1) ↪ frontier V) := by
  classical
  let e := Infinite.natEmbedding (ConnectedComponents ({c}ᶜ : Set X))
  choose x hx using fun i : Fin (n + 1) ↦ ConnectedComponents.surjective_coe (e i.val)
  let U : Set X := (range (fun i ↦ (x i).val))ᶜ
  have hUo : IsOpen U := (finite_range (fun i ↦ (x i).val)).isClosed.isOpen_compl
  have hcU : c ∈ U := by
    rintro ⟨i, hi⟩
    exact (x i).property (mem_singleton_iff.mpr hi)
  refine ⟨U, hUo, hcU, ?_⟩
  intro V hVo hcV hVU
  let C (i : Fin (n + 1)) := connectedComponentIn ({c}ᶜ : Set X) (x i).val
  have hpoint (i : Fin (n + 1)) : ∃ y ∈ C i, y ∈ frontier V := by
    have hCc : IsConnected (C i) := isConnected_connectedComponentIn_iff.mpr (x i).property
    let : ConnectedSpace (C i) := isConnected_iff_connectedSpace.mp hCc
    let S : Set (C i) := (Subtype.val : C i → X) ⁻¹' V
    have hSne : S.Nonempty := by
      obtain ⟨y, hyV, hyC⟩ := mem_closure_iff.mp (puncture_mem_closure_component c (x i))
        V hVo hcV
      exact ⟨⟨y, hyC⟩, hyV⟩
    have hSproper : S ≠ univ := by
      intro he
      have hyS : (⟨(x i).val, mem_connectedComponentIn (x i).property⟩ : C i) ∈ S :=
        he.symm ▸ mem_univ _
      exact hVU hyS (mem_range_self i)
    obtain ⟨y, hy⟩ := nonempty_frontier_iff.mpr ⟨hSne, hSproper⟩
    exact ⟨y.val, y.property, continuous_subtypeVal.frontier_preimage_subset V hy⟩
  choose y hyC hyV using hpoint
  have hyc (i : Fin (n + 1)) : y i ∈ ({c}ᶜ : Set X) :=
    connectedComponentIn_subset ({c}ᶜ : Set X) (x i).val (hyC i)
  have hcomp (i : Fin (n + 1)) : ConnectedComponents.mk ⟨y i, hyc i⟩ = e i.val := by
    have hi := hyC i
    change y i ∈ connectedComponentIn ({c}ᶜ : Set X) (x i).val at hi
    rw [connectedComponentIn_eq_image (x i).property] at hi
    obtain ⟨z, hz, hzy⟩ := hi
    have he : (⟨y i, hyc i⟩ : ({c}ᶜ : Set X)) = z := Subtype.ext hzy.symm
    rw [he]
    exact (ConnectedComponents.coe_eq_coe'.mpr hz).trans (hx i)
  refine ⟨⟨fun i ↦ ⟨y i, hyV i⟩, ?_⟩⟩
  intro i j he
  apply Fin.ext
  apply e.injective
  rw [← hcomp i, ← hcomp j]
  have heval : y i = y j := congrArg (fun z : frontier V ↦ z.val) he
  exact congrArg ConnectedComponents.mk (Subtype.ext heval)

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_002

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PunctureComponents
section _Consolidated_003

/-!
# Detecting complementary components on dense unions

An increasing dense union detects any three distinct components of a puncture.
Embeddings transport the bound of at most two components.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A subset meets at most two components of a puncture. -/
def TraceAtMostTwo (c : X) (S : Set X) : Prop :=
  ∀ x y z : ({c}ᶜ : Set X), x.val ∈ S → y.val ∈ S → z.val ∈ S →
    ConnectedComponents.mk x = ConnectedComponents.mk y ∨
      ConnectedComponents.mk x = ConnectedComponents.mk z ∨
      ConnectedComponents.mk y = ConnectedComponents.mk z

/-- A connected set avoiding the puncture has a one-component trace. -/
theorem traceAtMostTwo_of_preconnected {c : X} {S : Set X}
    (hS : IsPreconnected S) (hc : c ∉ S) : TraceAtMostTwo c S := by
  intro x y z hx hy _
  exact Or.inl (subsingleton_componentTrace c hS hc ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

/-- An embedded punctured space with at most two components has the same trace bound. -/
theorem AtMostTwoPunctureComponents.trace_image {q : X} (hq : AtMostTwoPunctureComponents q)
    (f : C(X, Y)) (hf : Function.Injective f) : TraceAtMostTwo (f q) (range f) := by
  let g : ({q}ᶜ : Set X) → ({f q}ᶜ : Set Y) := fun x ↦
    ⟨f x.val, fun he ↦ x.property (hf (mem_singleton_iff.mp he))⟩
  have hg : Continuous g := (f.continuous.comp continuous_subtypeVal).subtype_mk _
  intro x y z hx hy hz
  obtain ⟨u, hu⟩ := hx
  obtain ⟨v, hv⟩ := hy
  obtain ⟨w, hw⟩ := hz
  have huq : u ≠ q := fun he ↦ x.property (hu.symm.trans (congrArg f he))
  have hvq : v ≠ q := fun he ↦ y.property (hv.symm.trans (congrArg f he))
  have hwq : w ≠ q := fun he ↦ z.property (hw.symm.trans (congrArg f he))
  have hgu : g ⟨u, huq⟩ = x := Subtype.ext hu
  have hgv : g ⟨v, hvq⟩ = y := Subtype.ext hv
  have hgw : g ⟨w, hwq⟩ = z := Subtype.ext hw
  have h := hq (ConnectedComponents.mk ⟨u, huq⟩) (ConnectedComponents.mk ⟨v, hvq⟩)
    (ConnectedComponents.mk ⟨w, hwq⟩)
  have hm := h.imp (congrArg hg.connectedComponentsMap)
    (Or.imp (congrArg hg.connectedComponentsMap) (congrArg hg.connectedComponentsMap))
  simpa only [Continuous.connectedComponentsMap_mk, hgu, hgv, hgw] using hm

/-- A puncture with the two-component property has finitely many components. -/
theorem AtMostTwoPunctureComponents.finite {c : X} (hc : AtMostTwoPunctureComponents c) :
    Finite (ConnectedComponents ({c}ᶜ : Set X)) := by
  classical
  let A := ConnectedComponents ({c}ᶜ : Set X)
  by_cases hpair : ∃ x y : A, x ≠ y
  · obtain ⟨x, y, hxy⟩ := hpair
    apply finite_univ_iff.mp
    apply ((finite_singleton y).insert x).subset
    intro z _
    rcases hc x y z with he | he | he
    · exact False.elim (hxy he)
    · exact Or.inl he.symm
    · exact Or.inr (mem_singleton_iff.mpr he.symm)
  · let : Subsingleton A := ⟨fun x y ↦ by
      by_contra hxy
      exact hpair ⟨x, y, hxy⟩⟩
    infer_instance

variable [T1Space X] [LocallyConnectedSpace X]

/-- An increasing dense union detects any three distinct complementary components. -/
theorem atMostTwo_of_dense_union (c : X) (K : ℕ → Set X) (hK : Monotone K)
    (hd : Dense (⋃ n, K n)) (htrace : ∀ n, TraceAtMostTwo c (K n)) :
    AtMostTwoPunctureComponents c := by
  have hmeet (x : ({c}ᶜ : Set X)) : ∃ n, ∃ y : ({c}ᶜ : Set X),
      y.val ∈ K n ∧ ConnectedComponents.mk y = ConnectedComponents.mk x := by
    let C := connectedComponentIn ({c}ᶜ : Set X) x.val
    obtain ⟨y, hyK, hyC⟩ := hd.exists_mem_open
      (show IsOpen C from isClosed_singleton.isOpen_compl.connectedComponentIn)
      ⟨x.val, mem_connectedComponentIn x.property⟩
    obtain ⟨n, hyn⟩ := mem_iUnion.mp hyK
    change y ∈ connectedComponentIn ({c}ᶜ : Set X) x.val at hyC
    rw [connectedComponentIn_eq_image x.property] at hyC
    obtain ⟨y, hy, rfl⟩ := hyC
    exact ⟨n, y, hyn, ConnectedComponents.coe_eq_coe'.mpr hy⟩
  intro a b d
  obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe a
  obtain ⟨y, rfl⟩ := ConnectedComponents.surjective_coe b
  obtain ⟨z, rfl⟩ := ConnectedComponents.surjective_coe d
  obtain ⟨i, u, hu, hux⟩ := hmeet x
  obtain ⟨j, v, hv, hvy⟩ := hmeet y
  obtain ⟨k, w, hw, hwz⟩ := hmeet z
  have h := htrace (max i (max j k)) u v w
    (hK (le_max_left _ _) hu)
    (hK ((le_max_left j k).trans (le_max_right i (max j k))) hv)
    (hK ((le_max_right j k).trans (le_max_right i (max j k))) hw)
  simpa only [hux, hvy, hwz] using h

end TopologyByExample.DendriteTheory
end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.TailCompactness
section _Consolidated_004

/-!
# Separability and compactness of right-order tails

A neighbourhood of a tail point contains the original space and all earlier tail points.
Thus initial segments ending at tail points are compact neighbourhoods, and every sequence
converges to an upper bound in the tail. Adjoining the first tail point to a countable dense
subset of the original space gives a countable dense subset even when the original space is
empty. The extension of the Bernstein connected set combines these properties with local
connectedness and failure of local path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TailSweep

open Filter Set Topology TopologicalSpace RightOrderOmegaOneTail

variable {X : Type*} [TopologicalSpace X]

/-- The tail extension preserves and reflects separability. -/
theorem separable_iff : SeparableSpace (RightOrderOmegaOneTail X) ↔ SeparableSpace X := by
  refine ⟨fun _ ↦ isOpenEmbedding_inl.separableSpace, fun _ ↦ ?_⟩
  obtain ⟨s, hs, hd⟩ := exists_countable_dense X
  refine ⟨⟨insert (inr ⊥) (inl '' s), (hs.image inl).insert _, fun z ↦ ?_⟩⟩
  refine mem_closure_iff.2 fun U hU hz ↦ ?_
  rcases z with x | α
  · obtain ⟨y, hy, hys⟩ := hd.inter_open_nonempty (inl ⁻¹' U) hU.1 ⟨x, hz⟩
    exact ⟨inl y, hy, Or.inr ⟨y, hys, rfl⟩⟩
  · exact ⟨inr ⊥, hU.2.1 α ⊥ bot_le hz, mem_insert _ _⟩

private theorem upTo_subset {U : Set (RightOrderOmegaOneTail X)} (hU : IsOpen U)
    {α : OmegaOne} (hα : inr α ∈ U) : upTo α ⊆ U := by
  rintro (x | β) h
  · exact hU.2.2 ⟨α, hα⟩ x
  · exact hU.2.1 α β h hα

/-- An open set covering the last point of an initial segment covers the whole segment. -/
theorem isCompact_upTo (α : OmegaOne) : IsCompact (upTo (X := X) α) := by
  refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (show inr α ∈ upTo α from (le_rfl : α ≤ α)))
  exact ⟨{i}, fun _ hx ↦ mem_biUnion (Finset.mem_singleton_self i) (upTo_subset (hU i) hi hx)⟩

/-- Every point has a compact open neighbourhood ending at a tail point. -/
theorem weaklyLocallyCompact : WeaklyLocallyCompactSpace (RightOrderOmegaOneTail X) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with x | α
  · exact ⟨_, isCompact_upTo ⊥, (isOpen_upTo ⊥).mem_nhds trivial⟩
  · exact ⟨_, isCompact_upTo α, (isOpen_upTo α).mem_nhds (le_rfl : α ≤ α)⟩

/-- Every sequence in the extension converges to a point in the tail. -/
theorem seqCompact : SeqCompactSpace (RightOrderOmegaOneTail X) := by
  refine ⟨fun {u} _ ↦ ?_⟩
  have h : ∀ n, ∃ α : OmegaOne, u n ∈ upTo α := by
    intro n
    rcases u n with x | α
    · exact ⟨⊥, trivial⟩
    · exact ⟨α, (le_rfl : α ≤ α)⟩
  choose a ha using h
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨inr β, mem_univ _, id, strictMono_id, tendsto_nhds.2 fun U hU hmem ↦ ?_⟩
  exact Eventually.of_forall fun n ↦
    upTo_subset hU (hU.2.1 β (a n) (hβ (mem_range_self n)) hmem) (ha n)

end TopologyByExample.OpenProblems.Solutions.TailSweep
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CWProductStabilizer
section _Consolidated_005

/-!
# Point stabilizers of homogeneous compact connected CW complexes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
  [h : HomogeneousSpace X] [PreconnectedSpace X] [Nontrivial X]

/-- A compact connected homogeneous CW complex has no cut points. A cut
point would force a compatible linear order. Deleting its minimum preserves
connectedness, which is incompatible with homogeneity in that case. -/
theorem homogeneous_noCut (p : X) : IsPreconnected ({p}ᶜ : Set X) := by
  by_contra hn
  have : LocallyConnectedSpace X := cw_locallyConnected
  have : MetrizableSpace X := cw_compact_metrizable
  have : SeparableSpace X := cw_compact_separable
  have : IsCompletelyMetrizableSpace X :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  obtain ⟨o, ho⟩ :=
    PolishSpaces.connected_locallyConnected_homogeneous_polish_of_cutPoint_linearlyOrderable
      ⟨p, hn⟩
  obtain ⟨m, -, hm⟩ :=
    isCompact_univ.exists_isMinOn (univ_nonempty (α := X)) continuous_id.continuousOn
  have hmin (x : X) : m ≤ x := hm (mem_univ x)
  obtain ⟨g, hg⟩ := h.out m p
  have he : g '' ({m}ᶜ : Set X) = {p}ᶜ := by
    rw [← hg, Set.image_compl_eq g.bijective, image_singleton]
  apply hn
  rw [← he]
  apply IsPreconnected.image _ g g.continuous.continuousOn
  rintro U V hU hV hc ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  let f (t : X) := max (min x y) t
  have hf : Continuous f := continuous_const.max continuous_id
  have hmxy : m < min x y := lt_min ((hmin x).lt_of_ne (Ne.symm hx))
    ((hmin y).lt_of_ne (Ne.symm hy))
  have hs : range f ⊆ ({m}ᶜ : Set X) := by
    rintro _ ⟨t, rfl⟩
    exact (hmxy.trans_le (le_max_left _ t)).ne'
  obtain ⟨w, hw, hv⟩ := isPreconnected_range hf U V hU hV (hs.trans hc)
    ⟨x, ⟨x, max_eq_right (min_le_left _ _)⟩, hxu⟩
    ⟨y, ⟨y, max_eq_right (min_le_right _ _)⟩, hyv⟩
  exact ⟨w, hs hw, hv⟩

/-- On a nontrivial compact connected homogeneous CW complex, a point
stabilizer acts transitively on its complement. -/
theorem finiteStabilizerOrbits_of_homogeneous (p : X) : FiniteStabilizerOrbits p := by
  classical
  have : T2Space X := cw_t2
  have : FiniteDimensionalSpace X := cw_compact_finiteDimensional
  have hs : StronglyLocallyHomogeneousSpace X :=
    cw_finiteDimensional_homogeneous_stronglyLocallyHomogeneous
  obtain ⟨a, ha⟩ := exists_ne p
  let R (x : X) := ∃ f : X ≃ₜ X, f p = p ∧ f a = x
  have hloc (x : X) (hx : x ≠ p) :
      ∀ᶠ y in 𝓝 x, y ≠ p ∧ (R x ↔ R y) := by
    obtain ⟨U, ho, hu, hsub, ht⟩ := hs.out x {p}ᶜ isClosed_singleton.isOpen_compl hx
    apply Filter.Eventually.mono (ho.mem_nhds hu)
    intro y hy
    have hp : p ∉ U := fun h ↦ hsub h rfl
    obtain ⟨g, hg, hfix⟩ := ht x hu y hy
    refine ⟨hsub hy, ?_, ?_⟩
    · rintro ⟨f, hf, hfa⟩
      exact ⟨f.trans g, by simp [hf, hfix p hp], by simp [hfa, hg]⟩
    · rintro ⟨f, hf, hfa⟩
      exact ⟨f.trans g.symm, by simp [hf, g.symm_apply_eq.mpr (hfix p hp).symm],
        by simp [hfa, g.symm_apply_eq.mpr hg.symm]⟩
  let S : Set X := {x | x ≠ p ∧ R x}
  let T : Set X := {x | x ≠ p ∧ ¬R x}
  have hs : IsOpen S := isOpen_iff_mem_nhds.mpr fun x hx ↦
    (hloc x hx.1).mono fun y hy ↦ ⟨hy.1, hy.2.mp hx.2⟩
  have ht : IsOpen T := isOpen_iff_mem_nhds.mpr fun x hx ↦
    (hloc x hx.1).mono fun y hy ↦ ⟨hy.1, mt hy.2.mpr hx.2⟩
  refine ⟨{p, a}, by simp, fun x ↦ ?_⟩
  by_cases hx : x = p
  · exact ⟨p, by simp, Homeomorph.refl _, rfl, hx.symm⟩
  refine ⟨a, by simp, show R x from ?_⟩
  by_contra hn
  have hc : ({p}ᶜ : Set X) ⊆ S ∪ T :=
    fun z hz ↦ (em (R z)).imp (fun h ↦ ⟨hz, h⟩) fun h ↦ ⟨hz, h⟩
  obtain ⟨z, _, hz, hz'⟩ := homogeneous_noCut p S T hs ht hc
    ⟨a, ha, ha, Homeomorph.refl X, rfl, rfl⟩ ⟨x, hx, hx, hn⟩
  exact hz'.2 hz.2

end TopologyByExample.CWComplexes
end

end _Consolidated_005
