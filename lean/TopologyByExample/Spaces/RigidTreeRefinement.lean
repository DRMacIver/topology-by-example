/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidTreeLayer
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.SeparationVariants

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
