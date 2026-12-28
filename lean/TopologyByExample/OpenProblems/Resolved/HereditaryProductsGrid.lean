/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.HereditaryProductsProduct
public import Mathlib.Topology.UnitInterval
import TopologyByExample.Theorems.SparseTwin042
import TopologyByExample.Theorems.Connectedness
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Tactic

/-!
# Coordinate grids in a family of three-dimensional cubes

We use the zero-dimensional fibre observation of van Mill and Pol,
*An example concerning the Menger-Urysohn formula*, section 3.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UnionProduct

/-- Parameter space for the closed family. -/
abbrev Code := ℕ → Bool

/-- The three-dimensional cube. -/
abbrev Cube := Fin 3 → unitInterval

/-- A cube over each Cantor parameter. -/
abbrev Point := Code × Cube

/-- At least one of the coordinates lies on a specified level. -/
def grid (D : Set ℝ) : Set Point := {p | ∃ i, (p.2 i : ℝ) ∈ D}

private theorem zero_line {D : Set ℝ} (hd : Dense D) : ZeroDimensionalSpace ↥Dᶜ := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hx hu ↦ ?_
  obtain ⟨O, ho, rfl⟩ := isOpen_induced_iff.1 hu
  obtain ⟨l, r, hlr, hs⟩ := mem_nhds_iff_exists_Ioo_subset.1 (ho.mem_nhds
    (show x.val ∈ O from hx))
  obtain ⟨a, ha, ha'⟩ := hd.exists_between hlr.1
  obtain ⟨b, hb, hb'⟩ := hd.exists_between hlr.2
  let f := (Subtype.val : ↥Dᶜ → ℝ)
  have he : f ⁻¹' Ioo a b = f ⁻¹' Icc a b := by
    ext y
    exact ⟨fun h ↦ ⟨h.1.le, h.2.le⟩, fun h ↦
      ⟨h.1.lt_of_ne fun he ↦ y.property (show f y ∈ D from he ▸ ha),
       h.2.lt_of_ne fun he ↦ y.property (show f y ∈ D from he.symm ▸ hb)⟩⟩
  refine ⟨f ⁻¹' Ioo a b, ⟨?_, isOpen_Ioo.preimage continuous_subtypeVal⟩,
    ⟨ha'.2, hb'.1⟩, preimage_mono ((Ioo_subset_Ioo ha'.1.le hb'.2.le).trans hs)⟩
  rw [he]
  exact isClosed_Icc.preimage continuous_subtypeVal

private theorem zero_off {X : Type} [TopologicalSpace X] {f : X → Point} (hf : IsInducing f)
    {D : Set ℝ} (hd : Dense D) (h : ∀ x, f x ∉ grid D) : ZeroDimensionalSpace X := by
  have := zero_line hd
  have : ZeroDimensionalSpace (Fin 3 → ↥Dᶜ) :=
    Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  let g : X → Code × (Fin 3 → ↥Dᶜ) := fun x ↦
    ((f x).1, fun i ↦ ⟨(f x).2 i, fun hi ↦ h x ⟨i, hi⟩⟩)
  apply zeroDimensionalSpace_of_isInducing (f := g)
  apply (IsInducing.id (X := Code) |>.prodMap
    (IsInducing.piMap fun _ : Fin 3 ↦ IsInducing.subtypeVal (t := Dᶜ))).of_comp_iff.mp
  exact (IsInducing.id.prodMap (IsInducing.piMap fun _ : Fin 3 ↦
    IsInducing.subtypeVal (t := unitInterval))).comp hf

private theorem good_fibre {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {f : X → Code} (hf : Continuous f) (x : X)
    (hd : ZeroDimensionalSpace ↥(f ⁻¹' {f x})) : x ∈ good X := by
  intro U hu hx
  let S := f ⁻¹' {f x}
  have hs : IsClosed S := isClosed_singleton.preimage hf
  obtain ⟨A, ha, hxa, hau⟩ := exists_isClopen_mem_of_isOpen
    (hu.preimage (continuous_subtypeVal (p := (· ∈ S)))) (x := ⟨x, rfl⟩) hx
  let P : Set X := Subtype.val '' A
  let Q : Set X := Subtype.val '' Aᶜ
  have hp : IsClosed P := hs.isClosedEmbedding_subtypeVal.isClosedMap _ ha.isClosed
  have hq : IsClosed Q := hs.isClosedEmbedding_subtypeVal.isClosedMap _ ha.compl.isClosed
  have hpu : P ⊆ U \ Q := by
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨hau hy, fun ⟨z, hz, he⟩ ↦ hz (Subtype.ext he ▸ hy)⟩
  obtain ⟨V, hv, hpv, hvs⟩ := normal_exists_closure_subset hp (hu.sdiff hq) hpu
  have hn : f x ∉ f '' frontier V := by
    rintro ⟨y, hy, he⟩
    by_cases hyA : (⟨y, he⟩ : S) ∈ A
    · exact disjoint_left.1 (disjoint_frontier_iff_isOpen.2 hv) hy (hpv ⟨_, hyA, rfl⟩)
    · exact (hvs hy.1).2 ⟨_, hyA, rfl⟩
  obtain ⟨C, hc, hxc, hcs⟩ := exists_isClopen_mem_of_isOpen
    (isClosed_frontier.isCompact.image hf).isClosed.isOpen_compl hn
  have he : V ∩ f ⁻¹' C = closure V ∩ f ⁻¹' C := by
    refine subset_antisymm ?_ ?_
    · exact inter_subset_inter subset_closure Subset.rfl
    · exact fun y hy ↦ ⟨by_contra fun hn' ↦ hcs hy.2 ⟨y, hv.frontier_eq.symm ▸
        (show y ∈ closure V \ V from ⟨hy.1, hn'⟩), rfl⟩, hy.2⟩
  refine ⟨_, ⟨?_, hv.inter (hc.isOpen.preimage hf)⟩, ⟨hpv ⟨_, hxa, rfl⟩, hxc⟩,
    fun _ h ↦ (hvs (subset_closure h.1)).1⟩
  rw [he]
  exact isClosed_closure.inter (hc.isClosed.preimage hf)

/-- A clopen basis relative to a specified subset. -/
def nice (K : Set Point) (z : Point) : Prop := ∀ h : z ∈ K, (⟨z, h⟩ : K) ∈ good K

/-- A fibre missing a dense grid consists entirely of good points. -/
theorem nice_of_missing {K : Set Point} (hk : IsClosed K) {D : Set ℝ} (hd : Dense D)
    {z : Point} (h : ∀ w ∈ K, w.1 = z.1 → w ∉ grid D) : nice K z := by
  intro hz
  have := isCompact_iff_compactSpace.1 hk.isCompact
  let f (p : K) := p.val.1
  apply good_fibre (f := f) (continuous_fst.comp continuous_subtypeVal)
  exact zero_off (IsInducing.subtypeVal.comp IsInducing.subtypeVal) hd
    fun y ↦ h _ y.val.property y.property

/-- Only points off the grid can lack small clopen neighbourhoods. -/
theorem weak_of_grid {K : Set Point} {D : Set ℝ} (hd : Dense D) {X : Type}
    [TopologicalSpace X] {f : X → Point} (hf : IsInducing f) (hk : ∀ x, f x ∈ K)
    (h : ∀ x, f x ∈ grid D → nice K (f x)) : Weak X := by
  let g : X → K := fun x ↦ ⟨f x, hk x⟩
  have hg : IsInducing g := IsInducing.subtypeVal.of_comp_iff.mp hf
  exact zero_off (hf.comp IsInducing.subtypeVal) hd fun x hx ↦
    x.property (good_of_inducing hg (h x.val hx (hk _)))

end TopologyByExample.OpenProblems.Resolved.UnionProduct
