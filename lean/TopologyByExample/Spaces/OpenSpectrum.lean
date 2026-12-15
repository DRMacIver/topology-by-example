/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Spectral.Basic
public import Mathlib.Topology.Sets.Opens
public import TopologyByExample.Theorems.StrongZeroPairs
public import TopologyByExample.Theorems.PowerDimensions
public import TopologyByExample.Spaces.RigidBouquetPlane
public import TopologyByExample.Theorems.PairLoops

/-!
# Spectral spaces of prime filters of opens

The prime filters on the lattice of opens, with basic opens given by
membership, form a spectral space. For compact Hausdorff spaces the
neighbourhood map has a continuous left inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

/-- Prime filters on the lattice of open subsets. -/
@[ext]
structure OpenSpectrum (X : Type*) [TopologicalSpace X] where
  /-- Membership of an open set. -/
  has : Opens X → Prop
  /-- The whole space belongs. -/
  top : has ⊤
  /-- The empty set does not. -/
  bot : ¬has ⊥
  /-- Finite intersections belong exactly when both opens do. -/
  inter : ∀ U V, has (U ⊓ V) ↔ has U ∧ has V
  /-- A union of two opens belongs exactly when one of them does. -/
  union : ∀ U V, has (U ⊔ V) ↔ has U ∨ has V

namespace OpenSpectrum

variable {X : Type*} [TopologicalSpace X]

/-- Basic open given by membership of U. -/
def basic (U : Opens X) : Set (OpenSpectrum X) := {p | p.has U}

private theorem basic_top : basic (⊤ : Opens X) = univ := eq_univ_of_forall fun p ↦ p.top

private theorem basic_bot : basic (⊥ : Opens X) = ∅ :=
  eq_empty_iff_forall_notMem.mpr fun p ↦ p.bot

private theorem basic_inter (U V : Opens X) : basic (U ⊓ V) = basic U ∩ basic V :=
  Set.ext fun p ↦ p.inter U V

private theorem basic_union (U V : Opens X) : basic (U ⊔ V) = basic U ∪ basic V :=
  Set.ext fun p ↦ p.union U V

instance : TopologicalSpace (OpenSpectrum X) := generateFrom (range basic)

private theorem basis : IsTopologicalBasis (range (basic (X := X))) := by
  apply isTopologicalBasis_of_subbasis_of_finiteInter rfl
  refine ⟨⟨_, basic_top⟩, ?_⟩
  rintro _ ⟨U, rfl⟩ _ ⟨V, rfl⟩
  exact ⟨_, basic_inter U V⟩

private theorem open_basic (U : Opens X) : IsOpen (basic U) :=
  basis.isOpen (mem_range_self _)

private theorem smaller {p : OpenSpectrum X} {O : Set (OpenSpectrum X)} (h : O ∈ 𝓝 p) :
    ∃ U : Opens X, p.has U ∧ basic U ⊆ O := by
  obtain ⟨_, ⟨U, rfl⟩, hp, hs⟩ := basis.mem_nhds_iff.mp h
  exact ⟨U, hp, hs⟩

instance : T0Space (OpenSpectrum X) := by
  rw [t0Space_iff_inseparable]
  intro p q h
  exact OpenSpectrum.ext (funext fun U ↦ propext (h.mem_open_iff (open_basic U)))

private def ultralimit (L : Ultrafilter (OpenSpectrum X)) : OpenSpectrum X where
  has U := basic U ∈ L
  top := by rw [basic_top]; exact Filter.univ_mem
  bot := by rw [basic_bot]; exact Filter.empty_notMem (L : Filter (OpenSpectrum X))
  inter U V := by rw [basic_inter]; exact Filter.inter_mem_iff
  union U V := by rw [basic_union]; exact Ultrafilter.union_mem_iff

private theorem compact_basic (U : Opens X) : IsCompact (basic U) := by
  refine isCompact_iff_ultrafilter_le_nhds'.mpr fun L hL ↦ ⟨ultralimit L, hL, ?_⟩
  intro O ho
  obtain ⟨V, hv, hs⟩ := smaller ho
  exact mem_of_superset hv hs

private def generic {C : Set (OpenSpectrum X)} (hc : IsIrreducible C) : OpenSpectrum X where
  has U := (C ∩ basic U).Nonempty
  top := by rw [basic_top, inter_univ]; exact hc.1
  bot := by simp [basic_bot]
  inter U V := by
    rw [basic_inter]
    refine ⟨?_, fun h ↦ hc.2 _ _ (open_basic U) (open_basic V) h.1 h.2⟩
    rintro ⟨x, hx, hu, hv⟩
    exact ⟨⟨x, hx, hu⟩, ⟨x, hx, hv⟩⟩
  union U V := by rw [basic_union, inter_union_distrib_left, union_nonempty]

instance : QuasiSober (OpenSpectrum X) := by
  constructor
  intro C hc hC
  let p := generic hc
  have hm : p ∈ C := by
    by_contra hn
    obtain ⟨U, hu, hs⟩ := smaller (hC.isOpen_compl.mem_nhds hn)
    obtain ⟨q, hq, h⟩ := hu
    exact hs h hq
  refine ⟨p, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hm) hC) ?_⟩
  intro q hq
  apply mem_closure_iff.mpr
  intro O ho h
  obtain ⟨U, hu, hs⟩ := smaller (ho.mem_nhds h)
  exact ⟨p, hs ⟨q, hq, hu⟩, rfl⟩

/-- The basic opens are compact, and irreducible closed sets have generic points. -/
instance spectral : SpectralSpace (OpenSpectrum X) where
  isCompact_univ := (basic_top (X := X)) ▸ compact_basic (⊤ : Opens X)
  __ := QuasiSeparatedSpace.of_isTopologicalBasis basis fun i j ↦
    (basic_inter i j) ▸ compact_basic (i ⊓ j)
  __ := PrespectralSpace.of_isTopologicalBasis' basis compact_basic

/-- The prime filter of open neighbourhoods of a point. -/
def atPoint (x : X) : OpenSpectrum X where
  has U := x ∈ U
  top := trivial
  bot := id
  inter _ _ := Iff.rfl
  union _ _ := Iff.rfl

private theorem cont_point : Continuous (atPoint (X := X)) := by
  refine continuous_def.mpr fun O ho ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hs⟩ := smaller (ho.mem_nhds (show atPoint x ∈ O from hx))
  exact mem_of_superset (U.isOpen.mem_nhds hu) fun y hy ↦ hs hy

private theorem has_centre [CompactSpace X] (p : OpenSpectrum X) :
    ∃ x : X, ∀ U : Opens X, x ∈ U → p.has U := by
  classical
  by_contra! hn
  choose U hu h using hn
  obtain ⟨I, hi⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ (U x : Set X))
    (fun x ↦ (U x).isOpen) (fun x _ ↦ mem_iUnion.mpr ⟨x, hu x⟩)
  have ht : I.sup U = ⊤ := by
    apply top_unique
    intro x _
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hi (mem_univ x))
    exact (show U y ≤ I.sup U from Finset.le_sup hy) hxy
  have he (J : Finset X) : ¬p.has (J.sup U) := by
    induction J using Finset.induction_on with
    | empty => simpa using p.bot
    | @insert x s hx ih =>
      rw [Finset.sup_insert, p.union]
      exact not_or.mpr ⟨h x, ih⟩
  exact he I (ht.symm ▸ p.top)

/-- Every compact Hausdorff space is a retract of the spectrum of its open sets. -/
theorem retraction [CompactSpace X] [T2Space X] :
    ∃ i : C(X, OpenSpectrum X), ∃ r : C(OpenSpectrum X, X), LeftInverse r i := by
  choose r hr using fun p : OpenSpectrum X ↦ has_centre p
  have hcl (p : OpenSpectrum X) (U : Opens X) (hu : p.has U) : r p ∈ closure (U : Set X) := by
    apply mem_closure_iff.mpr
    intro V hv hx
    let W : Opens X := ⟨V, hv⟩
    by_contra hn
    have he : W ⊓ U = ⊥ := by
      ext x
      exact ⟨fun h ↦ (hn ⟨x, h⟩).elim, fun h ↦ h.elim⟩
    exact p.bot (he ▸ (p.inter W U).mpr ⟨hr p W hx, hu⟩)
  have hc : Continuous r := by
    refine continuous_def.mpr fun V hv ↦ isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
    obtain ⟨W, hw, hrp, hs⟩ := normal_exists_closure_subset isClosed_singleton hv
      (singleton_subset_iff.mpr (show r p ∈ V from hp))
    exact mem_of_superset ((open_basic ⟨W, hw⟩).mem_nhds (hr p _ (hrp rfl)))
      fun q hq ↦ hs (hcl q _ hq)
  refine ⟨⟨atPoint, cont_point⟩, ⟨r, hc⟩, fun x ↦ ?_⟩
  by_contra hn
  exact (hr (atPoint x) ⟨{x}ᶜ, isOpen_compl_singleton⟩ hn) rfl

end OpenSpectrum

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Restricting a shrinking of a pulled-back cover preserves its multiplicity bound. -/
theorem CoveringDimLe.of_retract {n : ℕ} (h : CoveringDimLe Y n) (i : C(X, Y))
    (r : C(Y, X)) (hi : LeftInverse r i) : CoveringDimLe X n := by
  intro m U hu hc
  obtain ⟨V, hv, hs, hv', hh⟩ := h m (fun j ↦ r ⁻¹' U j)
    (fun j ↦ (hu j).preimage r.continuous) (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun j ↦ i ⁻¹' V j, fun j ↦ (hv j).preimage i.continuous, fun j x hx ↦ ?_,
    by rw [← preimage_iUnion, hv', preimage_univ], fun x ↦ hh (i x)⟩
  exact hi x ▸ (show r (i x) ∈ U j from hs j hx)

/-- Strong zero-dimensionality descends along a retraction. -/
theorem StronglyZeroDimensionalSpace.of_retract (h : StronglyZeroDimensionalSpace Y)
    (i : C(X, Y)) (r : C(Y, X)) (hi : LeftInverse r i) : StronglyZeroDimensionalSpace X := by
  constructor
  intro A B ha hb hd
  have pull (S : Set X) (hs : ZeroSets.IsZeroSet S) : ZeroSets.IsZeroSet (r ⁻¹' S) := by
    obtain ⟨f, hf, rfl⟩ := hs
    exact ⟨f ∘ r, hf.comp r.continuous, rfl⟩
  obtain ⟨U, hu, hA, hB⟩ := h.out _ _ (pull A ha) (pull B hb) (hd.preimage r)
  exact ⟨_, hu.preimage i.continuous, fun x hx ↦ hA (show r (i x) ∈ A from (hi x).symm ▸ hx),
    fun x hx ↦ hB (show r (i x) ∈ B from (hi x).symm ▸ hx)⟩

namespace OpenSpectrum

variable [CompactSpace X] [T2Space X]

/-- Finite covering dimension of the spectrum passes to its compact Hausdorff retract. -/
theorem finiteDimensional [h : FiniteDimensionalSpace (OpenSpectrum X)] :
    FiniteDimensionalSpace X := by
  obtain ⟨i, r, hi⟩ := retraction (X := X)
  obtain ⟨n, hn⟩ := h.out
  exact ⟨n, hn.of_retract i r hi⟩

/-- Clopen separators of zero sets in the spectrum restrict to its compact Hausdorff retract. -/
theorem stronglyZero [h : StronglyZeroDimensionalSpace (OpenSpectrum X)] :
    StronglyZeroDimensionalSpace X := by
  obtain ⟨i, r, hi⟩ := retraction (X := X)
  exact h.of_retract i r hi

/-- Abelian fundamental groups of the spectrum imply the same for a compact Hausdorff input. -/
theorem abelian [AbelianFundamentalGroupSpace (OpenSpectrum X)] :
    AbelianFundamentalGroupSpace X := by
  obtain ⟨i, r, hi⟩ := retraction (X := X)
  exact abelianFundamentalGroupSpace_of_retract i r hi

/-- Semilocal simple connectivity of the spectrum restricts to the compact Hausdorff input. -/
theorem semi (h : LocalHomotopy.SemiSimple (OpenSpectrum X)) : LocalHomotopy.SemiSimple X := by
  obtain ⟨i, r, hi⟩ := retraction (X := X)
  exact h.of_retract i r hi

end OpenSpectrum

namespace FigureEightSpectrum

/-- Prime filters of opens of the countable power of the figure-eight. -/
abbrev Space := OpenSpectrum (ℕ → FigureEight)

local instance : CompactSpace FigureEight := FigureEight.compactSpace

/-- The figure-eight is also a retract by taking constant sequences. -/
theorem figure_eight_retract :
    ∃ i : C(FigureEight, Space), ∃ r : C(Space, FigureEight), LeftInverse r i := by
  obtain ⟨i, r, hi⟩ := OpenSpectrum.retraction (X := ℕ → FigureEight)
  exact ⟨i.comp ⟨fun x _ ↦ x, continuous_pi fun _ ↦ continuous_id⟩,
    ⟨fun p ↦ r p 0, (continuous_apply 0).comp r.continuous⟩, fun x ↦
      congrFun (hi (fun _ ↦ x)) 0⟩

instance : Nontrivial Space := by
  have : Nontrivial FigureEight := Bouquet.nontrivial
  obtain ⟨_, _, hi⟩ := figure_eight_retract
  exact hi.injective.nontrivial

/-- The constant sequences give distinct points of the power. -/
theorem nontrivial_power : Nontrivial (ℕ → FigureEight) := by
  have : Nontrivial FigureEight := Bouquet.nontrivial
  infer_instance

end FigureEightSpectrum

end TopologyByExample
