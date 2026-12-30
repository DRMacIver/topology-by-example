/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Rectangles
public import TopologyByExample.Theorems.ColourGraph.Stable
import TopologyByExample.Theorems.UniverseProperties.SouslinTree

/-!
# Uniform vertical refinements on a dense union of disjoint strips

Over a suitable horizontal open set the same vertical open cover
refines a given graph cover throughout the strip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

namespace GraphMap

variable (g : GraphMap X D Y) {A B : Set X}

variable {ι : Type*} {U : ι → Set X} {H : Set D}

/-- Over this horizontal set one can refine the given cover using
only the vertical coordinate. -/
def Uniform (U : ι → Set X) (H : Set D) : Prop :=
  ∀ x : X, g.base x ∈ H → ∃ i V, IsOpen V ∧ g.value x ∈ V ∧ g.rect H V ⊆ U i

variable [BaireSpace D] [PSpace D] [SecondCountableTopology Y]

/-- Inside any nonempty horizontal open set, one can find a nonempty
strip on which the cover admits a uniform vertical refinement. -/
theorem uniform_inside (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    (hh : IsOpen H) (hn : H.Nonempty) :
    ∃ G, IsOpen G ∧ G.Nonempty ∧ G ⊆ H ∧ g.Uniform U G := by
  obtain ⟨K,hk⟩ := exists_seq_basis Y
  let B (n : ℕ) := {V : Set D | IsOpen V ∧ ∃ i, g.rect V (K n) ⊆ U i}
  let T (n : ℕ) := ⋃₀ B n
  have ht (n : ℕ) : IsOpen (T n) := isOpen_sUnion fun _ h ↦ h.1
  obtain ⟨d,hd,hm⟩ := (stable.dense ht).exists_mem_open hh hn
  obtain ⟨L,hl,hld,he⟩ := stable.locally_constant ht hd
  have aux (n : ℕ) : ∃ W, IsOpen W ∧ d ∈ W ∧
      (d ∈ T n → ∃ i, g.rect W (K n) ⊆ U i) := by
    by_cases hf : d ∈ T n
    · obtain ⟨W,⟨hw,hr⟩,hdw⟩ := mem_sUnion.mp hf
      exact ⟨W,hw,hdw,fun _ ↦ hr⟩
    exact ⟨univ,isOpen_univ,mem_univ _,fun h ↦ (hf h).elim⟩
  choose W hw hdw hr using aux
  let G := H ∩ L ∩ ⋂ n, W n
  refine ⟨G,(hh.inter hl).inter (PSpace.isOpen_iInter _ hw),⟨d,⟨hm,hld⟩,mem_iInter.mpr hdw⟩,
    fun _ h ↦ h.1.1,fun x hx ↦ ?_⟩
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hc.symm.subset (mem_univ x))
  obtain ⟨V,R,hv,hr',hm',hs⟩ := g.rectangle (ho i) hi
  obtain ⟨_,⟨n,rfl⟩,hk',hs'⟩ := hk.exists_subset_of_mem_open
    (show g.value x ∈ R from hm'.2) hr'
  have hmem : g.base x ∈ T n :=
    mem_sUnion.mpr ⟨V,⟨hv,i,fun _ h ↦ hs ⟨h.1,hs' h.2⟩⟩,hm'.1⟩
  obtain ⟨a,ha⟩ := hr n ((he _ hx.1.2 n).mp hmem)
  refine ⟨a,K n,hk.isOpen (mem_range_self n),hk',fun y hy ↦ ha ⟨?_,hy.2⟩⟩
  exact mem_iInter.mp (show g.base y ∈ G from hy.1).2 n

/-- A maximal disjoint family of uniform strips covers a dense open set
of the horizontal space. -/
theorem uniform_strips (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ M : Set (Set D), (∀ H ∈ M, IsOpen H ∧ g.Uniform U H) ∧
      M.PairwiseDisjoint id ∧ Dense (⋃₀ M) := by
  obtain ⟨M,hm,hd,hmax⟩ := SuslinLine.exists_maximal_disjoint
    (fun H ↦ IsOpen H ∧ g.Uniform U H)
  refine ⟨M,hm,hd,dense_iff_inter_open.mpr fun H hh hn ↦ ?_⟩
  obtain ⟨G,hg,hne,hsub,hu⟩ := g.uniform_inside ho hc hh hn
  by_contra he
  have hdis (V : Set D) (hv : V ∈ M) : Disjoint G V :=
    disjoint_left.mpr fun d h1 h2 ↦ he ⟨d,hsub h1,mem_sUnion.mpr ⟨V,hv,h2⟩⟩
  obtain ⟨d,h⟩ := hne
  exact disjoint_left.mp (hdis G (hmax G ⟨hg,hu⟩ hdis)) h h

end GraphMap

end TopologyByExample.ColourGraph
