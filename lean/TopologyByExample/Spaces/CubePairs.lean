/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.SparseTwin001
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.InductiveDimension.Classes

/-!
# Pairs of points of a Cantor cube

The points represent singletons and pairs in the cube. An open set of the cube
specifies a basic open set consisting of points with both entries in that open
set. The singleton layer is dense and the other layers are compact. Every open
set meeting a layer meets infinitely many, but every compact set meets only
finitely many.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CubePairs

/-- Each coordinate is a small set of indices for the free ultrafilter. -/
abbrev Coord := {D : Set ℕ // D ∉ hyperfilter ℕ}

/-- The Cantor cube indexed by the small sets. -/
abbrev Cube := Coord → Bool

open Classical in
/-- In the layer numbered by `n`, change exactly the coordinates containing `n`. -/
def flip : Option ℕ → Cube → Cube
  | none, x => x
  | some n, x => fun i ↦ if n ∈ i.val then !(x i) else x i

/-- A point retains its first entry and the label specifying its second entry. -/
structure Space where
  /-- The first entry of the pair. -/
  x : Cube
  /-- The singleton layer has label `none`. -/
  label : Option ℕ

instance : Nontrivial Space :=
  ⟨⟨fun _ ↦ false, none⟩, ⟨fun _ ↦ false, some 0⟩, by intro h; cases h⟩

/-- Both entries of a point must belong to the given set. -/
def basic (V : Set Cube) : Set Space := {p | p.x ∈ V ∧ flip p.label p.x ∈ V}

private theorem mono {V W : Set Cube} (h : V ⊆ W) : basic V ⊆ basic W :=
  fun _ hx ↦ ⟨h hx.1, h hx.2⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ p ∈ U, ∃ V, IsOpen V ∧ p ∈ basic V ∧ basic V ⊆ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, ⟨trivial, trivial⟩, subset_univ _⟩
  isOpen_inter _ _ hu hv p hp := by
    obtain ⟨V, ho, hx, hs⟩ := hu p hp.1
    obtain ⟨W, ho', hx', hs'⟩ := hv p hp.2
    exact ⟨V ∩ W, ho.inter ho', ⟨⟨hx.1, hx'.1⟩, hx.2, hx'.2⟩,
      subset_inter ((mono inter_subset_left).trans hs) ((mono inter_subset_right).trans hs')⟩
  isOpen_sUnion S hs p hp := by
    obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
    obtain ⟨V, ho, hx, hV⟩ := hs U hu p hp
    exact ⟨V, ho, hx, hV.trans (subset_sUnion_of_mem hu)⟩

private theorem open_basic {V : Set Cube} (hv : IsOpen V) : IsOpen (basic V) :=
  fun _ hp ↦ ⟨V, hv, hp, Subset.rfl⟩

private theorem continuous_flip (r : Option ℕ) : Continuous (flip r) := by
  cases r with
  | none => exact continuous_id
  | some n =>
    refine continuous_pi fun i ↦ ?_
    have hc : Continuous (fun x : Cube ↦ x i) := continuous_apply i
    by_cases h : n ∈ i.val
    · simp only [flip, h, ↓reduceIte]
      exact (continuous_of_discreteTopology (f := Bool.not)).comp hc
    simpa only [flip, h, ↓reduceIte] using hc

private theorem continuous_layer (r : Option ℕ) : Continuous (fun x : Cube ↦ Space.mk x r) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨V, ho, h, hs⟩ := hu ⟨x, r⟩ hx
  exact ⟨V ∩ flip r ⁻¹' V, (fun y hy ↦ hs (show (⟨y, r⟩ : Space) ∈ basic V from hy)),
    ho.inter (ho.preimage (continuous_flip r)), h⟩

/-- The layer with the specified label. -/
def layer (r : Option ℕ) : Set Space := range fun x ↦ Space.mk x r

/-- A layer is a continuous image of a compact cube. -/
theorem compact_layer (r : Option ℕ) : IsCompact (layer r) :=
  isCompact_range (continuous_layer r)

private theorem regular_basic {V : Set Cube} (hv : IsClopen V) : IsRegularOpen (basic V) := by
  refine Subset.antisymm ?_ (open_basic hv.isOpen).subset_interior_closure
  intro p hp
  obtain ⟨W, _, hw, hs⟩ := (show IsOpen (interior (closure (basic V))) from isOpen_interior) p hp
  refine mono (V := W) (fun x hx ↦ ?_) hw
  by_contra hn
  have hc := interior_subset (hs (show (⟨x, none⟩ : Space) ∈ basic W from ⟨hx, hx⟩))
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hc _ (open_basic hv.isClosed.isOpen_compl) ⟨hn, hn⟩
  exact hy.1 hy'.1

instance : SemiregularSpace Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds
    (fun _ h ↦ (show IsRegularOpen _ from h).isOpen) ?_⟩
  intro p U hp hu
  obtain ⟨V, ho, hv, hs⟩ := hu p hp
  have hfin : ({p.x, flip p.label p.x} : Set Cube).Finite := by simp
  obtain ⟨W, hw, hb, hsub⟩ := exists_clopen_of_closed_subset_open hfin.isClosed ho
    (insert_subset hv.1 (singleton_subset_iff.mpr hv.2))
  exact ⟨_, regular_basic hw, ⟨hb (mem_insert _ _), hb (mem_insert_of_mem _ rfl)⟩,
    (mono hsub).trans hs⟩

private theorem singleton_mem {p : Space} {U : Set Space} (hu : IsOpen U) (hp : p ∈ U) :
    (⟨p.x, none⟩ : Space) ∈ U := by
  obtain ⟨V, _, h, hs⟩ := hu p hp
  exact hs ⟨h.1, h.1⟩

instance : BaireSpace Space where
  baire_property f ho hd := by
    let g (n : ℕ) := (fun x ↦ Space.mk x none) ⁻¹' f n
    have hg (n : ℕ) : IsOpen (g n) := (ho n).preimage (continuous_layer none)
    have hgd (n : ℕ) : Dense (g n) := by
      refine dense_iff_inter_open.mpr ?_
      rintro V hv ⟨x, hx⟩
      obtain ⟨p, hp, hf⟩ := dense_iff_inter_open.mp (hd n) _ (open_basic hv)
        ⟨⟨x, none⟩, hx, hx⟩
      exact ⟨p.x, hp.1, singleton_mem (ho n) hf⟩
    refine dense_iff_inter_open.mpr ?_
    rintro U hu ⟨p, hp⟩
    obtain ⟨V, hv, h, hs⟩ := hu p hp
    obtain ⟨x, hx, hm⟩ := dense_iff_inter_open.mp (dense_iInter_of_isOpen_nat hg hgd)
      V hv ⟨p.x, h.1⟩
    exact ⟨⟨x, none⟩, hs ⟨hx, hx⟩, mem_iInter.mpr fun n ↦ mem_iInter.mp hm n⟩

/-- The indices of the numbered layers met by a set. -/
def occupied (K : Set Space) : Set ℕ := {n | ∃ x, Space.mk x (some n) ∈ K}

private theorem open_side (i : Coord) (b : Bool) :
    IsOpen (basic {x : Cube | x i = b}) := by
  apply open_basic
  change IsOpen ((fun x : Cube ↦ x i) ⁻¹' ({b} : Set Bool))
  exact (isOpen_discrete _).preimage (continuous_apply i)

private theorem flip_ne (x : Cube) : flip (some 0) x ≠ x := by
  intro he
  let i : Coord := ⟨{0}, (finite_singleton _).notMem_hyperfilter⟩
  have h := congrFun he i
  simp [flip, i] at h

/-- Reversing the entries leaves the represented pair unchanged. -/
theorem not_t0 : ¬T0Space Space := by
  intro h
  let x : Cube := fun _ ↦ false
  let y := flip (some 0) x
  have he : flip (some 0) y = x := by
    funext i
    by_cases hi : 0 ∈ i.val <;> simp [y, flip, hi]
  have hi : Inseparable (Space.mk y (some 0)) (Space.mk x (some 0)) := by
    refine inseparable_iff_forall_isOpen.mpr fun U hu ↦ ⟨fun hy ↦ ?_, fun hx ↦ ?_⟩
    · obtain ⟨V, _, hv, hs⟩ := hu _ hy
      exact hs ⟨he ▸ (show flip (some 0) y ∈ V from hv.2), hv.1⟩
    obtain ⟨V, _, hv, hs⟩ := hu _ hx
    exact hs ⟨hv.2, show flip (some 0) y ∈ V from he.symm ▸ (show x ∈ V from hv.1)⟩
  exact flip_ne x (congrArg Space.x hi.eq)

/-- A singleton specializes to a pair containing it, but the relation is asymmetric. -/
theorem not_r0 : ¬R0Space Space := by
  intro h
  let x : Cube := fun _ ↦ false
  let y := flip (some 0) x
  have hs : Space.mk x none ⤳ Space.mk x (some 0) :=
    specializes_iff_forall_open.mpr fun _ hu hx ↦ singleton_mem hu hx
  have hx : x ∈ ({y} : Set Cube)ᶜ := (flip_ne x).symm
  have hp := specializes_iff_forall_open.mp hs.symm _
    (open_basic (isClosed_singleton (x := y)).isOpen_compl) ⟨hx, hx⟩
  exact hp.2 rfl

private theorem small_neighbourhood (D : Coord) (p : Space) :
    ∃ U, IsOpen U ∧ p ∈ U ∧ ∀ n ∈ D.val, n ∈ occupied U → p.label = some n := by
  let i : Coord := ⟨D.val \ {n | p.label = some n}, fun h ↦
    D.property (mem_of_superset h sdiff_subset)⟩
  have he : flip p.label p.x i = p.x i := by
    cases h : p.label with
    | none => rfl
    | some n =>
      have hn : n ∉ i.val := fun hm ↦ hm.2 h
      simp [flip, hn]
  refine ⟨_, open_side i (p.x i), ⟨rfl, he⟩, ?_⟩
  rintro n hn ⟨x, hx⟩
  by_contra h
  have hi : n ∈ i.val := ⟨hn, h⟩
  have he' : flip (some n) x i = x i := Eq.trans hx.2 (Eq.symm hx.1)
  simp [flip, hi] at he'

/-- Each compact set meets only finitely many numbered layers. -/
theorem finite_occupied {K : Set Space} (hk : IsCompact K) : (occupied K).Finite := by
  by_contra h
  obtain ⟨D, hd, hi, hu⟩ :=
    InfiniteThinning.exists_infinite_subset_notMem (show (occupied K).Infinite from h)
      (hyperfilter ℕ)
  choose W ho hp hw using small_neighbourhood ⟨D, hu⟩
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover W ho (fun p _ ↦ mem_iUnion.mpr ⟨p, hp p⟩)
  apply hi
  have hin : Function.Injective (some : ℕ → Option ℕ) := fun _ _ ↦ Option.some.inj
  refine ((F.finite_toSet.image Space.label).preimage hin.injOn).subset ?_
  intro n hn
  obtain ⟨x, hx⟩ := hd hn
  obtain ⟨p, hpf, hpw⟩ := mem_iUnion₂.mp (hF hx)
  exact ⟨p, hpf, hw p n hn ⟨x, hpw⟩⟩

instance : CompactTests.Hemicompact Space := by
  let K (m : ℕ) := layer none ∪ ⋃ n ∈ Iic m, layer (some n)
  refine ⟨K, fun m ↦ (compact_layer none).union
    ((finite_Iic m).isCompact_biUnion fun n _ ↦ compact_layer (some n)), ?_⟩
  intro A ha
  obtain ⟨m, hm⟩ := (finite_occupied ha).bddAbove
  refine ⟨m, ?_⟩
  rintro ⟨x, _ | n⟩ hx
  · exact Or.inl ⟨x, rfl⟩
  exact Or.inr (mem_iUnion₂.mpr ⟨n, hm ⟨x, hx⟩, x, rfl⟩)

private theorem tendsto_flip (x : Cube) :
    Tendsto (fun n ↦ flip (some n) x) (hyperfilter ℕ : Filter ℕ) (𝓝 x) := by
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
  have h : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), n ∉ i.val :=
    Ultrafilter.compl_mem_iff_notMem.mpr i.property
  exact h.mono fun n hn ↦ by simp [flip, hn]

/-- Every nonempty open set meets a large set of numbered layers. -/
theorem large_occupied {U : Set Space} (hu : IsOpen U) (hn : U.Nonempty) :
    occupied U ∈ hyperfilter ℕ := by
  obtain ⟨p, hp⟩ := hn
  obtain ⟨V, hv, h, hs⟩ := hu p hp
  have he := (tendsto_flip p.x).eventually (hv.eventually_mem h.1)
  exact he.mono fun n hflip ↦ ⟨p.x, hs ⟨h.1, hflip⟩⟩

instance : NowhereLocallyCompactSpace Space where
  out K hk := by
    by_contra h
    have hl := large_occupied isOpen_interior (ne_empty_iff_nonempty.mp h)
    apply (finite_occupied hk).notMem_hyperfilter
    refine mem_of_superset hl ?_
    rintro n ⟨x, hx⟩
    exact ⟨x, interior_subset hx⟩

end TopologyByExample.CubePairs
