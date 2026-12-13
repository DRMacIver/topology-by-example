/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.Spaces.KannanConvergence
public import TopologyByExample.Theorems.Category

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

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6651

open Kannan FrontierMined

/-- The nodes of the tree in layer zero. -/
def X := Kannan.Node

/-- The layer is countable. -/
instance countableX : Countable X := inferInstanceAs (Countable Node)

/-- The root and its children are distinct. -/
instance nontrivialX : Nontrivial X := inferInstanceAs (Nontrivial Node)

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

/-- TBE-OP-6651. A nontrivial rigid totally disconnected space exists. -/
theorem op6651 : Curated100Frontier6651 :=
  ⟨X, inferInstance, nontrivialX, rigid, inferInstance⟩

/-- TBE-OP-6652. The same example is totally separated. -/
theorem op6652 : Curated100Frontier6652 :=
  ⟨X, inferInstance, nontrivialX, rigid, totallySeparated⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6651
