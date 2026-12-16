/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.General.Bundle03
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.Connectedness.Bundle03
import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Spaces.GroupsAndActions.Bundle05`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.RigidTreeLayer
section _Consolidated_001

/-!
# A countable rigid, totally separated space

One layer of the Kannan space has the topology of finite sequences with a free
ultrafilter at each node. Continuity of an injection sends the ultrafilter of a node
to that of its image by projection onto the first branch. Incomparability therefore
forces every node to be fixed.

We follow J. E. Vaughan, *Two spaces homeomorphic to Seq(p)*, Comment. Math. Univ.
Carolin. 42 (2001), 209–218, formula (1), Lemma 2.2 and Corollaries 2.3–2.4.
Vaughan attributes the rigid family in Corollary 2.4 to Kannan and Rajagopalan,
*Constructions and applications of rigid spaces*, Remark 2.4.9.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.RigidTreeLayer

open Kannan

/-- The nodes of the tree in layer zero. -/
def X := Kannan.Node

/-- The layer is countable. -/
instance countableX : Countable X := inferInstanceAs (Countable Node)

/-- The root and its children are distinct. -/
instance nontrivialX : Nontrivial X := inferInstanceAs (Nontrivial Node)

/-- The tree layer has nodes of every finite length. -/
instance infiniteX : Infinite X := inferInstanceAs (Infinite Node)

/-- The inclusion of the layer into the Kannan space. -/
def incl (x : X) : Kannan.Space := Kannan.Space.pt 0 x

instance : TopologicalSpace X := .induced incl inferInstance

private theorem incl_inducing : IsInducing incl := ⟨rfl⟩

private theorem incl_injective : Function.Injective incl :=
  fun _ _ h ↦ (Kannan.Space.pt.inj h).2

/-- Openness in the layer is exactly the ultrafilter condition on immediate children. -/
theorem isOpen_iff_treeOpen {A : Set X} : IsOpen A ↔ TreeOpen 0 A := by
  rw [isOpen_induced_iff]
  constructor
  · rintro ⟨U, ho, rfl⟩ x hx
    exact (Kannan.open_iff.mp ho).tree 0 x hx
  · intro ha
    obtain ⟨U, ho, hU⟩ := trace_open 0 A ha
    exact ⟨U, ho, Set.ext hU⟩

/-- Distinct nodes can be separated by complementary open subsets of the layer. -/
instance totallySeparated : TotallySeparatedSpace X := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  -- Separation of two nodes in a layer is independent of its parity.
  obtain ⟨A, ha, hb, hx, hy⟩ := Kannan.View.sep 0
    (show Kannan.View.node x ≠ Kannan.View.node y from fun h ↦ hxy (Kannan.View.node.inj h))
  exact ⟨A, ⟨isOpen_compl_iff.mp (isOpen_iff_treeOpen.mpr hb), isOpen_iff_treeOpen.mpr ha⟩,
    hx, hy⟩

private theorem child_ne (d : D) (x : X) : d :: x ≠ x := by
  intro h
  exact Nat.succ_ne_self (List.length x) (congrArg List.length h)

/-- A continuous injection of the layer into itself fixes every node. -/
theorem apply_eq_self {f : X → X} (hf : Continuous f) (hi : Function.Injective f) (x : X) :
    f x = x := by
  by_contra hne
  have hn : incl x ≠ incl (f x) := incl_injective.ne (Ne.symm hne)
  apply u_ne hn (fun d ↦ project 0 (f x) (incl (f (d :: x))))
  let child : D → X := fun d ↦ d :: x
  have hc : Tendsto child (u 0 x : Filter D) (𝓝 x) :=
    incl_inducing.tendsto_nhds_iff.mpr (child_tendsto 0 x)
  have ht := ((incl_inducing.continuous.comp hf).tendsto x).comp hc
  apply Ultrafilter.eq_of_le
  intro S hs
  apply Ultrafilter.mem_map.mpr
  filter_upwards [ht.eventually (test_child 0 (f x) hs)] with d hd
  exact hd ⟨_, rfl⟩ (incl_injective.ne (hi.ne (child_ne d x)))

/-- The only homeomorphism of the layer onto itself is the identity. -/
instance rigid : RigidSpace X :=
  ⟨fun h ↦ Homeomorph.ext fun x ↦ apply_eq_self h.continuous h.injective x⟩

/-- A sequence in the layer converges only if it is eventually constant. -/
instance sequentiallyDiscrete : SequentiallyDiscreteSpace X := by
  constructor
  intro f x hf
  by_contra h
  obtain ⟨φ, hφ, hne⟩ := extraction_of_frequently_atTop (not_eventually.mp h)
  exact no_layer_limit (i := 0) (x := x) (incl ∘ f ∘ φ)
    (incl_inducing.tendsto_nhds_iff.mp (hf.comp hφ.tendsto_atTop))
    (fun _ ↦ ⟨_, rfl⟩) (fun n ↦ incl_injective.ne (hne n))

/-- Every open neighborhood of a node contains some child of that node. -/
theorem not_isOpen_singleton (x : X) : ¬IsOpen ({x} : Set X) := by
  intro h
  obtain ⟨d, hd⟩ := (isOpen_iff_treeOpen.mp h x rfl).exists
  exact child_ne d x hd

/-- The layer has a nondiscrete topology. -/
theorem not_discrete : ¬DiscreteTopology X := fun _ ↦
  not_isOpen_singleton [] (isOpen_discrete _)

/-- Restricting the branch from a node to stay in an open set gives a clopen neighborhood. -/
instance zeroDimensional : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun (U : Set X) (h : IsClopen U) ↦ h.isOpen)
  intro x U hx hU
  let V : Set X := {z | x <:+ z ∧ ∀ y : X, x <:+ y → y <:+ z → y ∈ U}
  have hv : V ⊆ U := fun z hz ↦ hz.2 z hz.1 (by rfl)
  refine ⟨V, ⟨?_, ?_⟩, ⟨by rfl, ?_⟩, hv⟩
  · apply isOpen_compl_iff.mp
    apply isOpen_iff_treeOpen.mpr
    intro z hz
    filter_upwards [late 0 z (List.headD x default).1] with d hd
    intro h
    rcases List.suffix_cons_iff.mp h.1 with he | he
    · exact hd.ne (congrArg (fun l : Node ↦ (l.headD default).1) he)
    exact hz ⟨he, fun y hxy hyz ↦ h.2 y hxy (hyz.trans (List.suffix_cons _ _))⟩
  · apply isOpen_iff_treeOpen.mpr
    intro z hz
    filter_upwards [isOpen_iff_treeOpen.mp hU z (hv hz)] with d hd
    refine ⟨hz.1.trans (List.suffix_cons _ _), ?_⟩
    intro y hxy hy
    rcases List.suffix_cons_iff.mp hy with he | he
    · exact he.symm ▸ hd
    exact hz.2 y hxy he
  · intro y hxy hyx
    exact hxy.eq_of_length (le_antisymm hxy.length_le hyx.length_le) ▸ hx

/-- The countable layer has no isolated points and is meagre in itself. -/
theorem meagre : IsMeagre (univ : Set X) := by
  by_contra h
  obtain ⟨x, hx⟩ :=
    (hasIsolatedPoint_of_countable_of_not_isMeagre_univ h).exists_isOpen_singleton
  exact not_isOpen_singleton x hx

/-- A compact subspace is countable Hausdorff, hence first countable. Its inclusion
into a sequentially discrete space is locally constant and has finite range. -/
instance anticompact : AnticompactSpace X := by
  constructor
  intro S hS
  let : CompactSpace S := isCompact_iff_compactSpace.mp hS
  let : FirstCountableTopology S :=
    firstCountableTopology_of_regularSpace_of_isGδ_closure (fun x ↦ by
      simpa using (Set.to_countable (closure {x})ᶜ).isGδ_compl)
      (fun _ ↦ ⟨univ, univ_mem, isCompact_univ.isCountablyCompact⟩)
  have hc : IsLocallyConstant (Subtype.val : S → X) :=
    SequentiallyDiscreteSpace.isLocallyConstant continuous_subtypeVal
  simpa using hc.range_finite

/-- The ultrafilter at a boundary point of an open set concentrates on its closure. -/
instance extremallyDisconnected : ExtremallyDisconnected X := by
  constructor
  intro U hU
  apply isOpen_iff_treeOpen.mpr
  intro x hx
  change X at x
  by_cases h : x ∈ U
  · exact (isOpen_iff_treeOpen.mp hU x h).mono fun _ hd ↦ subset_closure (s := U) hd
  by_contra hn
  have ho : IsOpen (insert x (closure U)ᶜ) := by
    apply isOpen_iff_treeOpen.mpr
    rintro y (he | hy)
    · subst y
      have hb : ∀ᶠ d in (u 0 x : Filter D), d :: x ∉ closure U :=
        Ultrafilter.compl_mem_iff_notMem.mpr hn
      exact hb.mono fun _ hd ↦ Or.inr hd
    exact (isOpen_iff_treeOpen.mp isClosed_closure.isOpen_compl y hy).mono
      fun _ hd ↦ Or.inr hd
  obtain ⟨y, hy, hyU⟩ := (mem_closure_iff (s := U)).mp hx _ ho (mem_insert _ _)
  rcases hy with rfl | hy
  · exact h hyU
  exact hy (subset_closure hyU)

end TopologyByExample.RigidTreeLayer

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.RigidTreeRefinement
section _Consolidated_002

/-!
# Making the first level of a rigid tree closed

Refine the topology of the rigid tree layer by declaring the complement of its first
level open. The clopen sets of the layer still separate points. The ultrafilters of
the nonroot nodes still converge along immediate children, so rigidity persists.
Every neighborhood of the root has closure containing a neighborhood of some point
of the first level, which rules out even semiregularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.RigidTreeRefinement

open Kannan

/-- If the ultrafilter of a node converges along a map avoiding its limit in the
tree layer, that limit must be the original node. -/
theorem eq_of_tendsto {x y : RigidTreeLayer.X} {g : D → RigidTreeLayer.X}
    (hg : Tendsto g (u 0 x : Filter D) (𝓝 y))
    (hne : ∀ᶠ d in (u 0 x : Filter D), g d ≠ y) : x = y := by
  by_contra h
  have hn : Space.pt 0 x ≠ Space.pt 0 y := fun e ↦ h (Space.pt.inj e).2
  apply u_ne hn (fun d ↦ project 0 y (RigidTreeLayer.incl (g d)))
  have hi : IsInducing RigidTreeLayer.incl := ⟨rfl⟩
  have ht := (hi.continuous.tendsto y).comp hg
  apply Ultrafilter.eq_of_le
  intro S hs
  apply Ultrafilter.mem_map.mpr
  filter_upwards [ht.eventually (test_child 0 y hs), hne] with d hd hdy
  exact hd ⟨_, rfl⟩ (fun e ↦ hdy (Space.pt.inj e).2)

/-- A copy of the tree in which the first level will be closed. -/
def X := Kannan.Node

/-- The refined layer still has countably many points. -/
instance countableX : Countable X := inferInstanceAs (Countable Node)

/-- The first level alone is infinite. -/
instance infiniteX : Infinite X := inferInstanceAs (Infinite Node)

/-- The first level consists of the immediate children of the root. -/
def firstLevel : Set X := {x | List.length x = 1}

/-- Away from the root use the same child filters as before. At the root one
may delete the first level from a neighborhood in the original tree. -/
instance : TopologicalSpace X where
  IsOpen U :=
    (∀ x ∈ U, x ≠ [] → ∀ᶠ d in (u 0 x : Filter D), d :: x ∈ U) ∧
      ([] ∈ U → ∃ V : Set X, TreeOpen 0 V ∧ [] ∈ V ∧ V \ firstLevel ⊆ U)
  isOpen_univ := ⟨fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
    fun _ ↦ ⟨univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial, trivial, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun x hx hn ↦ (hU.1 x hx.1 hn).and (hV.1 x hx.2 hn), ?_⟩
    intro h
    obtain ⟨A, ha, hra, hA⟩ := hU.2 h.1
    obtain ⟨B, hb, hrb, hB⟩ := hV.2 h.2
    exact ⟨A ∩ B, fun x hx ↦ (ha x hx.1).and (hb x hx.2), ⟨hra, hrb⟩,
      fun _ hx ↦ ⟨hA ⟨hx.1.1, hx.2⟩, hB ⟨hx.1.2, hx.2⟩⟩⟩
  isOpen_sUnion S hS := by
    constructor
    · rintro x ⟨U, hU, hx⟩ hn
      exact ((hS U hU).1 x hx hn).mono fun _ hd ↦ mem_sUnion_of_mem hd hU
    rintro ⟨U, hU, hr⟩
    obtain ⟨V, hv, hrv, hV⟩ := (hS U hU).2 hr
    exact ⟨V, hv, hrv, hV.trans (subset_sUnion_of_mem hU)⟩

/-- Every open set in the original layer is open in the refinement. -/
theorem isOpen_of_treeOpen {U : Set X} (h : TreeOpen 0 U) : IsOpen U :=
  ⟨fun x hx _ ↦ h x hx, fun hr ↦ ⟨U, h, hr, sdiff_subset⟩⟩

/-- The identity on nodes from the refinement to the original layer. -/
def forget (x : X) : RigidTreeLayer.X := x

/-- Forgetting the extra open set is continuous. -/
theorem continuous_forget : Continuous forget :=
  continuous_def.mpr fun _ h ↦ isOpen_of_treeOpen (RigidTreeLayer.isOpen_iff_treeOpen.mp h)

/-- Old complementary clopens still separate distinct nodes. -/
instance totallySeparated : TotallySeparatedSpace X := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated
    (show forget x ≠ forget y from hxy)
  exact ⟨forget ⁻¹' U, hU.preimage continuous_forget, hx, hy⟩

/-- Every continuous injection fixes all nonroots because their original
ultrafilters still converge along the children. Injectivity then fixes the root. -/
theorem apply_eq_self {f : X → X} (hf : Continuous f) (hi : Function.Injective f) (x : X) :
    f x = x := by
  have fixed (y : X) (hy : y ≠ []) : f y = y := by
    let child : D → X := fun d ↦ d :: y
    have hc : Tendsto child (u 0 y : Filter D) (𝓝 y) :=
      tendsto_nhds.mpr fun _ ho h ↦ ho.1 y h hy
    have ht := ((continuous_forget.comp hf).tendsto y).comp hc
    refine (eq_of_tendsto (x := forget y) ht (Eventually.of_forall fun d ↦ ?_)).symm
    intro he
    exact Nat.succ_ne_self (List.length y) (congrArg List.length (hi he))
  by_cases h : x ≠ []
  · exact fixed x h
  have hx : x = [] := not_not.mp h
  by_contra hn
  exact hn (hi (fixed (f x) (fun e ↦ hn (e.trans hx.symm))))

/-- The refined tree is rigid. -/
instance rigid : RigidSpace X :=
  ⟨fun h ↦ Homeomorph.ext fun x ↦ apply_eq_self h.continuous h.injective x⟩

/-- Sequences also converge in the original layer, where they are eventually constant. -/
instance sequentiallyDiscrete : SequentiallyDiscreteSpace X :=
  ⟨fun f x hf ↦ RigidTreeLayer.sequentiallyDiscrete.eventually_eq_of_tendsto (forget ∘ f) _
    ((continuous_forget.tendsto x).comp hf)⟩

/-- Compact sets remain compact in the original layer and so are finite. -/
instance anticompact : AnticompactSpace X := by
  constructor
  intro S hS
  exact Set.Finite.of_finite_image
    (RigidTreeLayer.anticompact.finite_of_isCompact _ (hS.image continuous_forget))
    (show Function.Injective forget from fun _ _ h ↦ h).injOn

/-- The complement of the first level is an open neighborhood of the root. -/
theorem isClosed_firstLevel : IsClosed firstLevel := by
  apply isOpen_compl_iff.mp
  refine ⟨?_, fun _ ↦ ⟨univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial, trivial,
    fun _ h ↦ h.2⟩⟩
  intro x _ hn
  refine Eventually.of_forall fun d h ↦ hn (List.length_eq_zero_iff.mp ?_)
  exact Nat.succ.inj (show (List.length x).succ = 1 from h)

/-- An old neighborhood with its first level removed still accumulates at
every first-level node it contained, by way of the grandchildren. -/
theorem subset_closure_of_sdiff_firstLevel {U V : Set X}
    (hV : TreeOpen 0 V) (hsub : V \ firstLevel ⊆ U) : V ⊆ closure U := by
  intro x hx
  by_cases he : x ∈ firstLevel
  · have hlen : List.length x = 1 := he
    have hn : x ≠ [] := fun h ↦ by simp [h] at hlen
    apply mem_closure_iff.mpr
    intro W hW hw
    obtain ⟨e, hew, hev⟩ := ((hW.1 x hw hn).and (hV x hx)).exists
    exact ⟨e :: x, hew, hsub ⟨hev, by
      change (List.length x).succ ≠ 1
      simp [hlen]⟩⟩
  exact subset_closure (hsub ⟨hx, he⟩)

/-- Every root neighborhood has a first-level point in the interior of its closure. -/
theorem exists_firstLevel_mem_interior_closure {U : Set X} (hU : IsOpen U) (hr : [] ∈ U) :
    ∃ x ∈ firstLevel, x ∈ interior (closure U) := by
  obtain ⟨V, hV, hv, hsub⟩ := hU.2 hr
  obtain ⟨d, hd⟩ := (hV [] hv).exists
  exact ⟨[d], rfl, interior_maximal (subset_closure_of_sdiff_firstLevel hV hsub)
    (isOpen_of_treeOpen hV) hd⟩

/-- Closures of open sets are open even in the original tree. At boundary points
the ultrafilter must concentrate on the closure, lest its complement together
with the boundary point provide a neighborhood disjoint from the open set. -/
theorem treeOpen_closure {U : Set X} (hU : IsOpen U) :
    TreeOpen 0 (closure (X := X) U) := by
  intro x hx
  change X at x
  by_cases h : x ∈ U
  · by_cases he : x = []
    · subst x
      obtain ⟨V, hV, hv, hsub⟩ := hU.2 h
      exact (hV [] hv).mono fun _ hd ↦ subset_closure_of_sdiff_firstLevel hV hsub hd
    exact (hU.1 x h he).mono fun _ hd ↦ subset_closure (s := U) hd
  by_contra hn
  have ho : IsOpen (insert x ((closure U)ᶜ \ {[]})) := by
    apply isOpen_of_treeOpen
    rintro y (he | ⟨hy, hyr⟩)
    · subst y
      have hb : ∀ᶠ d in (u 0 x : Filter D), d :: x ∉ closure U :=
        Ultrafilter.compl_mem_iff_notMem.mpr hn
      exact hb.mono fun _ hd ↦ Or.inr ⟨hd, List.cons_ne_nil _ _⟩
    have hc : IsOpen (closure U)ᶜ := isClosed_closure.isOpen_compl
    exact (hc.1 y hy hyr).mono fun _ hd ↦ Or.inr ⟨hd, List.cons_ne_nil _ _⟩
  obtain ⟨y, hy, hyU⟩ := (mem_closure_iff (s := U)).mp hx _ ho (mem_insert _ _)
  rcases hy with rfl | hy
  · exact h hyU
  exact hy.1 (subset_closure hyU)

/-- The refinement preserves extremal disconnectedness. -/
instance extremallyDisconnected : ExtremallyDisconnected X :=
  ⟨fun _ h ↦ isOpen_of_treeOpen (treeOpen_closure h)⟩

/-- The first-level complement contains no regular open neighborhood of the root. -/
theorem not_semiregular : ¬SemiregularSpace X := by
  intro h
  obtain ⟨U, hu, hr, hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show [] ∈ firstLevelᶜ from Nat.zero_ne_one) isClosed_firstLevel.isOpen_compl
  obtain ⟨x, hx, hxU⟩ := exists_firstLevel_mem_interior_closure (h.isTopologicalBasis.isOpen hu) hr
  rw [show interior (closure U) = U from hu] at hxU
  exact hsub hxU hx

/-- The refinement fails regularity. -/
theorem not_regular : ¬RegularSpace X := fun _ ↦ not_semiregular inferInstance

/-- The root cannot be separated from the closed first level. -/
theorem not_normal : ¬NormalSpace X := fun _ ↦ not_regular inferInstance

/-- Even point-star refinements need not exist in the refined tree. -/
theorem not_fullyT4 : ¬FullyT4Space X := fun _ ↦ not_normal inferInstance

/-- No node is isolated in the refinement. -/
theorem not_isOpen_singleton (x : X) : ¬IsOpen ({x} : Set X) := by
  intro h
  by_cases hx : x = []
  · subst x
    obtain ⟨y, hy, hy'⟩ := exists_firstLevel_mem_interior_closure h rfl
    have hc : IsClosed ({[]} : Set X) := isClosed_singleton
    have he : y = [] := mem_singleton_iff.mp (hc.closure_eq.le (interior_subset hy'))
    subst y
    exact Nat.zero_ne_one hy
  obtain ⟨d, hd⟩ := (h.1 x rfl hx).exists
  exact Nat.succ_ne_self (List.length x) (congrArg List.length hd)

/-- The refinement has no isolated points. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint X := by
  rintro ⟨x, hx⟩
  exact not_isOpen_singleton x hx

/-- A countable space with no isolated points is meagre in itself. -/
theorem meagre : IsMeagre (univ : Set X) := by
  by_contra h
  exact not_hasIsolatedPoint (hasIsolatedPoint_of_countable_of_not_isMeagre_univ h)

/-- The refined tree is not discrete. -/
theorem not_discrete : ¬DiscreteTopology X := fun _ ↦ not_isOpen_singleton [] (isOpen_discrete _)

/-- The tree is sequentially discrete without being Fréchet–Urysohn. -/
theorem not_frechetUrysohn : ¬FrechetUrysohnSpace X := fun _ ↦
  not_discrete SequentiallyDiscreteSpace.discreteTopology

/-- Clopen separation of two nodes witnesses disconnectedness. -/
theorem not_preconnected : ¬PreconnectedSpace X := not_preconnectedSpace_of_nontrivial

/-- In this Hausdorff space compact neighborhoods cannot exist at every point. -/
theorem not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace X := fun _ ↦
  not_regular inferInstance

/-- The separating clopen sets do not form a base. -/
theorem not_zeroDimensional : ¬ZeroDimensionalSpace X := fun _ ↦ not_regular inferInstance

end TopologyByExample.RigidTreeRefinement

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.RigidTreeAttachment
section _Consolidated_003

/-!
# Closed embeddings in rigid separable spaces

Attach a dense open copy of the countable rigid tree layer to a separable space.
A clopen partition of the layer supplies countably many approximations to each term
of a dense sequence. At the old points keep the neighborhoods from the original
space and include all sufficiently late approximations to the terms in them.

Every self-homeomorphism fixes the intersection of the tree with its inverse image
by the ultrafilter projection argument. In the Hausdorff case density gives rigidity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.RigidTreeAttachment

open Kannan

/-- The countable rigid layer. -/
abbrev Tree := RigidTreeLayer.X

/-- A dense open copy of the tree forces rigidity in any Hausdorff space. -/
theorem rigid_of_dense_tree {Y : Type} [TopologicalSpace Y] [T2Space Y] {i : Tree → Y}
    (hi : IsOpenEmbedding i) (hd : DenseRange i) : RigidSpace Y := by
  classical
  constructor
  intro h
  have dense : Dense (range i) := hd
  suffices he : (h : Y → Y) = id from Homeomorph.ext fun x ↦ congrFun he x
  apply Continuous.ext_on
    (dense.inter_of_isOpen_left (dense.preimage h.isOpenMap) hi.isOpen_range)
    h.continuous continuous_id
  rintro _ ⟨⟨x, rfl⟩, y, hy⟩
  change i y = h (i x) at hy
  let f : D → Y := fun d ↦ h (i (d :: x))
  let g := invFun i ∘ f
  have ht : Tendsto f (u 0 x : Filter D) (𝓝 (i y)) := by
    rw [hy]
    have he : IsInducing RigidTreeLayer.incl := ⟨rfl⟩
    have hc : Tendsto (fun d ↦ show Tree from d :: x) (u 0 x : Filter D) (𝓝 x) :=
      he.tendsto_nhds_iff.mpr (child_tendsto 0 x)
    exact ((h.continuous.comp hi.continuous).tendsto x).comp hc
  have hgf : (i ∘ g) =ᶠ[(u 0 x : Filter D)] f := by
    filter_upwards [ht.eventually (hi.isOpen_range.eventually_mem (mem_range_self y))]
      with d hd'
    exact invFun_eq hd'
  have hxy : x = y := by
    apply RigidTreeRefinement.eq_of_tendsto (hi.tendsto_nhds_iff.mpr (ht.congr' hgf.symm))
    filter_upwards [hgf] with d he
    intro ha
    change i (g d) = h (i (d :: x)) at he
    rw [ha, hy] at he
    have e : x = d :: x := hi.injective (h.injective he)
    exact Nat.succ_ne_self (List.length x) (congrArg List.length e.symm)
  exact hy.symm.trans (congrArg i hxy.symm)

/-- The first coordinate chooses a term of the dense sequence and the second a stage. -/
def label : Tree → ℕ × ℕ
  | [] => (0, 0)
  | d :: x => if d.1 = 0 then (d.2.2.2, d.2.2.1.1.card) else label x

/-- Every term and stage occurs. -/
theorem label_surjective : Surjective label := by
  rintro ⟨n, k⟩
  exact ⟨[(0, 0, (Finset.range k, ∅), n)], by simp [label]⟩

private theorem label_open (P : ℕ × ℕ → Prop) : IsOpen {x | P (label x)} := by
  apply RigidTreeLayer.isOpen_iff_treeOpen.mpr
  intro x hx
  filter_upwards [late 0 x 0] with d hd
  change P (label (d :: x))
  rw [show label (d :: x) = label x by simp [label, hd.ne']]
  exact hx

/-- The space obtained by adding the tree to a separable space. -/
inductive Space (Z : Type)
  /-- A point of the closed retract. -/
  | base (z : Z)
  /-- A point of the dense open layer. -/
  | tree (t : Tree)

open Space

variable {Z : Type} [TopologicalSpace Z] [SeparableSpace Z] [Nonempty Z]

/-- Retraction onto the base space. -/
def proj : Space Z → Z
  | base z => z
  | tree t => denseSeq Z (label t).1

/-- Points of the base and the approximations at stages at least n. -/
def tailSet (Z : Type) (n : ℕ) : Set (Space Z) :=
  {x | match x with
    | base _ => True
    | tree t => n ≤ (label t).2}

instance : TopologicalSpace (Space Z) where
  IsOpen S := IsOpen (tree ⁻¹' S) ∧ ∀ z, base z ∈ S →
    ∃ U : Set Z, IsOpen U ∧ z ∈ U ∧ ∃ n, proj ⁻¹' U ∩ tailSet Z n ⊆ S
  isOpen_univ := ⟨isOpen_univ, fun z _ ↦ ⟨univ, isOpen_univ, trivial, 0, subset_univ _⟩⟩
  isOpen_inter S T hS hT := by
    refine ⟨hS.1.inter hT.1, ?_⟩
    intro z hz
    obtain ⟨U, ho, hu, n, hn⟩ := hS.2 z hz.1
    obtain ⟨V, hp, hv, m, hm⟩ := hT.2 z hz.2
    refine ⟨U ∩ V, ho.inter hp, ⟨hu, hv⟩, max n m, ?_⟩
    rintro (z | t) ⟨⟨hz₁, hz₂⟩, h⟩
    · exact ⟨hn ⟨hz₁, trivial⟩, hm ⟨hz₂, trivial⟩⟩
    · change max n m ≤ (label t).2 at h
      exact ⟨hn ⟨hz₁, (max_le_iff.mp h).1⟩, hm ⟨hz₂, (max_le_iff.mp h).2⟩⟩
  isOpen_sUnion u h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (h s hs).1
    · intro z hz
      obtain ⟨s, hs, hz⟩ := hz
      obtain ⟨U, ho, hu, n, hn⟩ := (h s hs).2 z hz
      exact ⟨U, ho, hu, n, hn.trans (subset_sUnion_of_mem hs)⟩

/-- The tree is an open subspace. -/
theorem tree_openEmbedding : IsOpenEmbedding (tree : Tree → Space Z) := by
  refine .of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ h.1) (fun _ _ e ↦ tree.inj e) ?_
  intro S hS
  constructor
  · have hi : Injective (tree : Tree → Space Z) := fun _ _ e ↦ tree.inj e
    rwa [preimage_image_eq _ hi]
  · rintro _ ⟨_, _, h⟩
    cases h

/-- Every basic neighborhood at a base point meets the tree. -/
theorem tree_dense : DenseRange (tree : Tree → Space Z) := by
  intro x
  apply mem_closure_iff.mpr
  intro S ho hx
  cases x with
  | tree t => exact ⟨_, hx, mem_range_self t⟩
  | base z =>
    obtain ⟨U, hU, hu, n, hn⟩ := ho.2 z hx
    obtain ⟨k, hk⟩ := (denseRange_denseSeq Z).exists_mem_open hU ⟨z, hu⟩
    obtain ⟨t, ht⟩ := label_surjective (k, n)
    refine ⟨tree t, hn ⟨?_, ?_⟩, mem_range_self t⟩
    · change denseSeq Z (label t).1 ∈ U
      rwa [ht]
    · change n ≤ (label t).2
      rw [ht]

instance : SeparableSpace (Space Z) :=
  tree_dense.separableSpace tree_openEmbedding.continuous

/-- Projection onto the original space is continuous. -/
theorem continuous_proj : Continuous (proj : Space Z → Z) := by
  refine continuous_def.mpr fun U hU ↦ ⟨label_open fun p ↦ denseSeq Z p.1 ∈ U, ?_⟩
  exact fun _ hz ↦ ⟨U, hU, hz, 0, inter_subset_left⟩

/-- Including the original points is continuous. -/
theorem continuous_base : Continuous (base : Z → Space Z) := by
  apply continuous_def.mpr
  intro S ho
  apply isOpen_iff_forall_mem_open.mpr
  intro z hz
  obtain ⟨U, hu, hz, n, hn⟩ := ho.2 z hz
  exact ⟨U, fun _ hx ↦ hn ⟨hx, trivial⟩, hu, hz⟩

/-- Removing finitely many stages gives a clopen neighborhood of the entire base. -/
theorem tail_clopen (n : ℕ) : IsClopen (tailSet Z n) := by
  constructor
  · apply isOpen_compl_iff.mp
    exact ⟨label_open fun p ↦ ¬n ≤ p.2, fun _ h ↦ (h trivial).elim⟩
  · exact ⟨label_open fun p ↦ n ≤ p.2, fun _ _ ↦ ⟨univ, isOpen_univ, trivial, n,
      inter_subset_right⟩⟩

private theorem tree_clopen {C : Set Tree} (hc : IsClopen C) {n : ℕ}
    (h : ∀ x ∈ C, (label x).2 < n) : IsClopen ((tree : Tree → Space Z) '' C) := by
  refine ⟨isOpen_compl_iff.mp ⟨?_, ?_⟩, tree_openEmbedding.isOpenMap _ hc.2⟩
  · rw [preimage_compl, preimage_image_eq _ tree_openEmbedding.injective]
    exact hc.1.isOpen_compl
  · intro z _
    refine ⟨univ, isOpen_univ, trivial, n, ?_⟩
    rintro _ ⟨_, hn⟩ ⟨t, ht, rfl⟩
    exact (h t ht).not_ge hn

instance [T2Space Z] : T2Space (Space Z) := by
  constructor
  rintro (x | x) (y | y) h
  · obtain ⟨U, V, hu, hv, hx, hy, dis⟩ := t2_separation (show x ≠ y from fun e ↦ h (e ▸ rfl))
    exact ⟨proj ⁻¹' U, proj ⁻¹' V, hu.preimage continuous_proj, hv.preimage continuous_proj,
      hx, hy, dis.preimage proj⟩
  · have hc := tail_clopen (Z := Z) ((label y).2 + 1)
    exact ⟨_, _, hc.2, hc.1.isOpen_compl, trivial, Nat.not_succ_le_self _, disjoint_compl_right⟩
  · have hc := tail_clopen (Z := Z) ((label x).2 + 1)
    exact ⟨_, _, hc.1.isOpen_compl, hc.2, Nat.not_succ_le_self _, trivial, disjoint_compl_left⟩
  · obtain ⟨U, V, hu, hv, hx, hy, dis⟩ :=
      t2_separation (show x ≠ y from fun e ↦ h (congrArg tree e))
    have he := tree_openEmbedding (Z := Z)
    exact ⟨_, _, he.isOpenMap _ hu, he.isOpenMap _ hv, mem_image_of_mem _ hx,
      mem_image_of_mem _ hy, Set.disjoint_image_of_injective he.injective dis⟩

instance [T2Space Z] : RigidSpace (Space Z) := rigid_of_dense_tree tree_openEmbedding tree_dense

/-- The base is a closed retract of the enlarged space. -/
theorem base_closedEmbedding [T2Space Z] : IsClosedEmbedding (base : Z → Space Z) :=
  (show LeftInverse proj base from fun _ ↦ rfl).isClosedEmbedding continuous_proj continuous_base

instance [ZeroDimensionalSpace Z] : ZeroDimensionalSpace (Space Z) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  rintro (z | x) S hx ho
  · obtain ⟨U, hu, hz, n, hn⟩ := ho.2 z hx
    obtain ⟨V, hv, hV, sub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hz hu
    exact ⟨_, ((show IsClopen V from hv).preimage continuous_proj).inter (tail_clopen n),
      ⟨hV, trivial⟩, (inter_subset_inter_left _ (preimage_mono sub)).trans hn⟩
  · have hm : IsOpen {y | (label y).2 < (label x).2 + 1} :=
      label_open fun p ↦ p.2 < (label x).2 + 1
    obtain ⟨V, hv, hV, sub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      (a := x) (u := (tree ⁻¹' S) ∩ {y | (label y).2 < (label x).2 + 1})
      ⟨hx, Nat.lt_succ_self _⟩ (ho.1.inter hm)
    exact ⟨_, tree_clopen hv (n := (label x).2 + 1) (fun _ h ↦ (sub h).2),
      mem_image_of_mem tree hV, image_subset_iff.mpr (fun _ h ↦ (sub h).1)⟩

instance [CompactSpace Z] : SigmaCompactSpace (Space Z) := by
  let S := Set.range fun t : Tree ↦ ({tree t} : Set (Space Z))
  refine SigmaCompactSpace.of_countable (insert (range base) S)
    ((countable_range _).insert _) ?_ ?_
  · rintro _ (rfl | ⟨x, rfl⟩)
    · exact isCompact_range continuous_base
    · exact isCompact_singleton
  · apply eq_univ_of_forall
    rintro (z | x)
    · exact mem_sUnion.mpr ⟨_, mem_insert _ _, mem_range_self z⟩
    · exact mem_sUnion.mpr ⟨_, mem_insert_of_mem _ (mem_range_self x), rfl⟩

end TopologyByExample.RigidTreeAttachment

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.RigidTreeWithApex
section _Consolidated_004

/-!
# A rigid space with a dispersion point and two closed points

Adjoin an apex to the rigid tree layer. Its neighborhoods contain every node
except possibly the root. The root is not isolated, so these neighborhoods are
dense. The root and apex are incomparable for specialization, ruling out a path
between them.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.RigidTreeExtensions

open RigidTreeLayer

/-- The tree with a point in the closure of every non-root singleton. -/
inductive SplitTree
  /-- An ordinary node of the tree. -/
  | node (x : X)
  /-- The additional dispersion point. -/
  | apex

namespace SplitTree

instance : Nonempty SplitTree := ⟨apex⟩

/-- The empty list is the root of the ordinary tree. -/
def root : X := []

/-- The layer is open and the apex can omit at most the root. -/
instance : TopologicalSpace SplitTree where
  IsOpen U := IsOpen (node ⁻¹' U) ∧ (apex ∈ U → ∀ x, x ≠ root → node x ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hs ht :=
    ⟨hs.1.inter ht.1, fun h x hx ↦ ⟨hs.2 h.1 x hx, ht.2 h.2 x hx⟩⟩
  isOpen_sUnion S hS := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨U, hU, hu⟩ x hx
      exact ⟨U, hU, (hS U hU).2 hu x hx⟩

/-- The original topology on the nodes is unchanged. -/
theorem node_embedding : IsOpenEmbedding node := by
  have hc : Continuous node := continuous_def.mpr fun _ hu ↦ hu.1
  apply IsOpenEmbedding.of_continuous_injective_isOpenMap hc (fun _ _ h ↦ node.inj h)
  intro U hu
  refine ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective node from fun _ _ h ↦ node.inj h)]
  · rintro ⟨_, _, h⟩
    cases h

private theorem nodes : range node = {apex}ᶜ := by
  ext z
  cases z <;> simp

private theorem apex_closed : IsClosed {apex} :=
  isOpen_compl_iff.mp (nodes ▸ node_embedding.isOpen_range)

private theorem root_closed : IsClosed {node root} := by
  apply isOpen_compl_iff.mp
  refine ⟨?_, fun _ _ hx h ↦ hx (node.inj h)⟩
  rw [preimage_compl, show node ⁻¹' {node root} = {root} by ext; simp]
  exact isClosed_singleton.isOpen_compl

private theorem meet {U V : Set SplitTree} (ha : apex ∈ U) (hu : IsOpen U)
    (hv : IsOpen V) (hne : V.Nonempty) : (U ∩ V).Nonempty := by
  by_contra h
  have hsub : V ⊆ {node root} := by
    rintro (_ | _) hz
    · by_contra hn
      exact h ⟨_, hu.2 ha _ (fun e ↦ hn (congrArg node e)), hz⟩
    · exact (h ⟨apex, ha, hz⟩).elim
  have he : V = {node root} := hne.subset_singleton_iff.mp hsub
  have ho := hv.preimage node_embedding.continuous
  rw [he] at ho
  exact not_isOpen_singleton root (by simpa [Set.preimage] using ho)

/-- Every neighborhood of the apex is dense, which rules out a separation. -/
instance preconnected : PreconnectedSpace SplitTree := by
  constructor
  intro U V hU hV hcov hneU hneV
  rcases hcov (mem_univ apex) with ha | ha
  · obtain ⟨x, hx⟩ := meet ha hU hV (hneV.mono inter_subset_right)
    exact ⟨x, mem_univ _, hx⟩
  · obtain ⟨x, hx, hy⟩ := meet ha hV hU (hneU.mono inter_subset_right)
    exact ⟨x, mem_univ _, hy, hx⟩

/-- Removing the apex leaves precisely the totally disconnected tree layer. -/
theorem complement : IsTotallyDisconnected ({apex}ᶜ : Set SplitTree) :=
  nodes ▸ node_embedding.isEmbedding.isTotallyDisconnected_range.mpr inferInstance

/-- The apex is a dispersion point. -/
instance dispersion : HasDispersionPoint SplitTree where
  exists_point := ⟨apex, complement⟩

/-- The root and the apex cannot have disjoint open neighborhoods. -/
theorem not_normal : ¬NormalSpace SplitTree := by
  intro h
  obtain ⟨U, V, hU, hV, ha, hr, hd⟩ := normal_separation apex_closed root_closed (by simp)
  obtain ⟨x, hx, hy⟩ := meet (ha rfl) hU hV ⟨node root, hr rfl⟩
  exact Set.disjoint_left.mp hd hx hy

/-- The root is incomparable with the dispersion point for specialization. -/
theorem not_pathConnected : ¬PathPreconnectedSpace SplitTree := by
  intro h
  rcases specializes_or_of_dispersion complement (node root) with ha | hr
  · exact specializes_iff_forall_open.mp ha _ apex_closed.isOpen_compl (by simp) rfl
  · exact specializes_iff_forall_open.mp hr _ root_closed.isOpen_compl (by simp) rfl

private theorem eq_apex_of_specializes {a b : SplitTree} (hs : a ⤳ b) (hne : a ≠ b) :
    b = apex := by
  cases b with
  | apex => rfl
  | node y =>
    cases a with
    | apex =>
      exact (specializes_iff_forall_open.mp hs _ apex_closed.isOpen_compl (by simp) rfl).elim
    | node x =>
      have hxy := node_embedding.isEmbedding.isInducing.specializes_iff.mp hs
      exact (hne (congrArg node hxy.eq)).elim

/-- The apex is distinguished by being in the closure of another singleton. -/
theorem fixes_apex (h : SplitTree ≃ₜ SplitTree) : h apex = apex := by
  obtain ⟨x, hx⟩ := exists_ne root
  have hs : node x ⤳ apex := specializes_iff_forall_open.mpr fun _ hu ha ↦ hu.2 ha _ hx
  exact eq_apex_of_specializes (hs.map h.continuous) (h.injective.ne (by simp))

/-- Each self-homeomorphism fixes the apex and acts trivially on the ordinary tree. -/
instance rigid : RigidSpace SplitTree := by
  constructor
  intro h
  have hnode (x : X) : ∃ y, node y = h (node x) := by
    change h (node x) ∈ range node
    rw [nodes]
    exact fun e ↦ (show node x ≠ apex by simp) (h.injective (e.trans (fixes_apex h).symm))
  choose f hf using hnode
  have hc : Continuous f := by
    apply node_embedding.isEmbedding.continuous_iff.mpr
    rw [show node ∘ f = h ∘ node from funext hf]
    exact h.continuous.comp node_embedding.continuous
  have hi : Function.Injective f := by
    intro x y he
    exact node.inj (h.injective ((hf x).symm.trans ((congrArg node he).trans (hf y))))
  apply Homeomorph.ext
  rintro (x | _)
  · exact (hf x).symm.trans (congrArg node (apply_eq_self hc hi x))
  · exact fixes_apex h

end SplitTree

end TopologyByExample.RigidTreeExtensions

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.SorgenfreyHomogeneous
section _Consolidated_005

/-!
# Homogeneity of the Sorgenfrey line

Every translation is a homeomorphism since translation by the opposite constant is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.SorgenfreyLine

/-- Translations act transitively on the Sorgenfrey line. -/
theorem homogeneousSpace : HomogeneousSpace SorgenfreyLine := by
  refine ⟨fun x y ↦ ⟨Homeomorph.addLeft (y - x), ?_⟩⟩
  exact sub_add_cancel y x

end TopologyByExample.SorgenfreyLine

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.TranslationHomeoFixed
section _Consolidated_006

/-!
# Fixed-point-free translations

Rational translations along the axis preserve both projections of the irrational-slope
space up to the same translation. Integer translations preserve the three classes
defining Tangora's topology. In each case translation by one has no fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample

namespace IrrationalSlope

private def shift (r : ℚ) (p : IrrationalSlope) : IrrationalSlope :=
  mk (p.x + r) p.y p.y_nonneg

private theorem continuous_shift (r : ℚ) : Continuous (shift r) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr fun p hp ↦ ?_
  obtain ⟨ε, hε, h⟩ := isOpen_iff.mp hU (shift r p) hp
  refine ⟨ε, hε, fun q hq ↦ h ?_⟩
  rcases hq with rfl | ⟨hy, i, hi⟩
  · exact mem_nhd_self _ _
  refine Or.inr ⟨hy, i, ?_⟩
  have he : ((shift r q).x : ℝ) - (shift r p).proj i = (q.x : ℝ) - p.proj i := by
    cases i <;> simp [proj, shift] <;> ring
  rwa [he]

/-- Translate the first coordinate by a rational number. -/
def translation (r : ℚ) : IrrationalSlope ≃ₜ IrrationalSlope where
  toFun := shift r
  invFun := shift (-r)
  left_inv p := ext (by simp [shift]) rfl
  right_inv p := ext (by simp [shift]) rfl
  continuous_toFun := continuous_shift r
  continuous_invFun := continuous_shift (-r)

/-- Translation by one moves every point of the irrational-slope space. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty IrrationalSlope := by
  intro h
  obtain ⟨p, hp⟩ := h.out (translation 1)
  have he : p.x + 1 = p.x := congrArg x hp
  linarith

end IrrationalSlope

namespace Tangora

private theorem add_int_dyadic {x : ℝ} (hx : x ∈ dyadic) (k : ℤ) : x + k ∈ dyadic := by
  obtain ⟨m, n, rfl⟩ := hx
  refine ⟨m + k * 2 ^ n, n, ?_⟩
  push_cast
  field_simp

private theorem add_int_rational {x : ℝ} (hx : x ∈ rational) (k : ℤ) : x + k ∈ rational := by
  obtain ⟨q, rfl⟩ := hx
  exact ⟨q + k, by push_cast; rfl⟩

private theorem add_int_other {x : ℝ} (hx : x ∈ other) (k : ℤ) : x + k ∈ other := by
  refine ⟨add_int_rational hx.1 k, fun h ↦ hx.2 ?_⟩
  simpa using add_int_dyadic h (-k)

private theorem add_int_core {x y : ℝ} (hy : y ∈ core x) (k : ℤ) :
    y + k ∈ core (x + k) := by
  rcases core_cases x with h | h | h
  · rw [core_of_dyadic h] at hy
    rw [core_of_dyadic (add_int_dyadic h k)]
    exact add_int_dyadic hy k
  · rw [core_of_other h] at hy
    rw [core_of_other (add_int_other h k)]
    exact add_int_other hy k
  · rw [core_of_irrational h] at hy
    have h' : x + k ∉ rational := fun ht ↦ h (by simpa using add_int_rational ht (-k))
    rw [core_of_irrational h']
    rcases hy with rfl | hy
    · exact mem_insert _ _
    exact Or.inr (add_int_rational hy k)

private def shift (k : ℤ) (p : Tangora) : Tangora := toReal.symm (toReal p + k)

private theorem continuous_shift (k : ℤ) : Continuous (shift k) := by
  refine continuous_iff_continuousAt.mpr fun p ↦ ?_
  refine ((nhds_basis p).tendsto_iff (nhds_basis (shift k p))).mpr ?_
  rintro U ⟨hp, hU⟩
  refine ⟨(fun x : ℝ ↦ x + k) ⁻¹' U, ⟨hp, hU.preimage (continuous_id.add continuous_const)⟩, ?_⟩
  exact fun _ h ↦ ⟨h.1, add_int_core h.2 k⟩

/-- Integer translation on Tangora's space. -/
def translation (k : ℤ) : Tangora ≃ₜ Tangora where
  toFun := shift k
  invFun := shift (-k)
  left_inv p := toReal.injective (by simp [shift])
  right_inv p := toReal.injective (by simp [shift])
  continuous_toFun := continuous_shift k
  continuous_invFun := continuous_shift (-k)

/-- Translation by one moves every point of Tangora's space. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty Tangora := by
  intro h
  obtain ⟨p, hp⟩ := h.out (translation 1)
  have he : toReal p + (↑(1 : ℤ) : ℝ) = toReal p := congrArg toReal hp
  simp at he

end Tangora

end TopologyByExample

end

end _Consolidated_006
