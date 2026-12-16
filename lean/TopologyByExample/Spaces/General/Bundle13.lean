/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Filter.AtTopBot.Finset
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.General.Bundle03
public import TopologyByExample.Spaces.GroupsAndActions.Bundle03
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Spaces.General.Bundle13`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BingPart01
section _Consolidated_001

/-!
# Bing's Examples G and H and derived spaces (part 1)

Consolidated module combining the following components:
- `BingExampleG`: Bing's Example G and Michael's closed subspace
- `BingCylinders`: An infinite compatible family of binary cylinders
- `BingCoverObstructions`: Covering obstructions in Bing's space and Michael's subspace
- `BingHBasic`: Bing's Example H
- `BingHSeparation`: Separation and perfectness of Bing's Example H
- `BingHCovers`: Covering obstructions in Bing's Example H
- `BingHProfile`: Local bases, cardinality and countable coverings of Example H
- `BingHObstructions`: Discrete sets and two open colours in Example H
- `BingExampleH`: Reader-facing assertions for Bing's Example H

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Bing's Example G and Michael's closed subspace -/

noncomputable section
open Set Filter TopologicalSpace Topology
open scoped Topology Cardinal
namespace TopologyByExample.BingExampleG

/-- A coordinate in Bing's binary cube. -/
abbrev Coord := Set ℝ

/-- The full binary cube, represented by the set of coordinates taking value one. -/
@[ext] structure Space where
  /-- The coordinates at which this point takes value one. -/
  support : Set Coord

/-- The principal evaluation at a real number. -/
def point (r : ℝ) : Space := ⟨{q | r ∈ q}⟩

/-- Distinct real labels give distinct principal evaluations. -/
theorem point_injective : Function.Injective point := by
  intro r s h
  have he := congrArg (fun x : Space ↦ ({r} : Coord) ∈ x.support) h
  exact (show s = r by simpa [point] using he).symm

/-- Every principal evaluation has uncountably many nonzero coordinates. -/
theorem not_countable_support_point (r : ℝ) : ¬ (point r).support.Countable := by
  intro h
  have hf : Function.Injective (fun a : ℝ ↦ ({r, a} : Coord)) := by
    intro a b he
    rcases pair_eq_pair_iff.1 he with he | he <;> grind
  have hh := h.preimage hf
  have he : (fun a : ℝ ↦ ({r, a} : Coord)) ⁻¹' (point r).support = univ := by
    ext x
    simp [point]
  exact not_countable_univ (he ▸ hh)

/-- A finite-coordinate cylinder, with coordinates equal to those of its centre. -/
def cyl (x : Space) (f : Finset Coord) : Set Space :=
  {y | ∀ q ∈ f, q ∈ y.support ↔ q ∈ x.support}

/-- A vector belongs to each cylinder centred at it. -/
theorem mem_cyl_self (x : Space) (f : Finset Coord) : x ∈ cyl x f := fun _ _ ↦ Iff.rfl

/-- Specifying more coordinates makes the cylinder smaller. -/
theorem cyl_anti {x : Space} {f g : Finset Coord} (h : f ⊆ g) : cyl x g ⊆ cyl x f :=
  fun _ hy q hq ↦ hy q (h hq)

/-- Agreement on the same finite coordinates is transitive. -/
theorem cyl_trans {x y z : Space} {f : Finset Coord} (hy : y ∈ cyl x f) (hz : z ∈ cyl y f) :
    z ∈ cyl x f := fun q hq ↦ (hz q hq).trans (hy q hq)

/-- The basic neighbourhoods are cylinders at principal points, and singletons elsewhere. -/
def basic (x : Space) (f : Finset Coord) : Set Space := by
  classical exact if x ∈ range point then cyl x f else {x}

/-- Principal points retain their finite-coordinate cylinders. -/
theorem basic_point (r : ℝ) (f : Finset Coord) : basic (point r) f = cyl (point r) f := by
  simp [basic]

/-- Every nonprincipal point has a singleton basic neighbourhood. -/
theorem basic_other {x : Space} (h : x ∉ range point) (f : Finset Coord) :
    basic x f = {x} := by simp [basic, h]

/-- Each basic neighbourhood contains its centre. -/
theorem mem_basic_self (x : Space) (f : Finset Coord) : x ∈ basic x f := by
  classical
  by_cases h : x ∈ range point <;> simp [basic, h, mem_cyl_self]

/-- Every basic neighbourhood lies in its corresponding cylinder. -/
theorem basic_subset_cyl (x : Space) (f : Finset Coord) : basic x f ⊆ cyl x f := by
  classical
  by_cases h : x ∈ range point <;> simp [basic, h, mem_cyl_self]

private theorem basic_anti (x : Space) {f g : Finset Coord} (h : f ⊆ g) :
    basic x g ⊆ basic x f := by
  classical
  by_cases hx : x ∈ range point <;> simp [basic, hx, cyl_anti h]

private theorem basic_trans {x y z : Space} {f : Finset Coord} (hy : y ∈ basic x f)
    (hz : z ∈ basic y f) : z ∈ basic x f := by
  classical
  by_cases hx : x ∈ range point
  · simp only [basic, hx, ↓reduceIte] at hy ⊢
    exact cyl_trans hy (basic_subset_cyl y f hz)
  · have he : y = x := by simpa [basic_other hx] using hy
    exact he ▸ hz

/-- The filter generated by the basic neighbourhoods of a point. -/
def neighbourhoods (x : Space) : Filter Space := ⨅ f : Finset Coord, 𝓟 (basic x f)

private theorem basis_filter (x : Space) :
    (neighbourhoods x).HasBasis (fun _ ↦ True) (basic x) := by
  classical
  apply hasBasis_iInf_principal
  exact fun f g ↦ ⟨f ∪ g, basic_anti x Finset.subset_union_left,
    basic_anti x Finset.subset_union_right⟩

instance : TopologicalSpace Space := .mkOfNhds neighbourhoods

/-- The specified basic sets form the neighbourhood basis. -/
theorem nhds_basis (x : Space) : (𝓝 x).HasBasis (fun _ ↦ True) (basic x) := by
  have he : 𝓝 x = neighbourhoods x := nhds_mkOfNhds_of_hasBasis basis_filter
    (fun a f _ ↦ mem_basic_self a f) (fun a f _ ↦ (basis_filter a).eventually_iff.2
      ⟨f, trivial, fun b hb ↦ (basis_filter b).mem_iff.2 ⟨f, trivial, fun _ ↦ basic_trans hb⟩⟩) x
  exact he ▸ basis_filter x

/-- Principal points have the finite-coordinate neighbourhood basis. -/
theorem nhds_point (r : ℝ) : (𝓝 (point r)).HasBasis (fun _ ↦ True) (cyl (point r)) := by
  rw [← show basic (point r) = cyl (point r) from funext (basic_point r)]
  exact nhds_basis _

/-- Nonprincipal points are isolated. -/
theorem isOpen_singleton_of_not_principal {x : Space} (hx : x ∉ range point) :
    IsOpen ({x} : Set Space) := by
  apply isOpen_iff_mem_nhds.2
  intro y hy
  obtain rfl : y = x := hy
  exact (nhds_basis _).mem_iff.2 ⟨∅, trivial, (basic_other (x := _) hx ∅).le⟩

/-- Every set of nonprincipal points is open. -/
theorem isOpen_of_disjoint_principals {s : Set Space} (hs : Disjoint s (range point)) :
    IsOpen s := by
  apply isOpen_iff_forall_mem_open.2
  exact fun x hx ↦ ⟨{x}, singleton_subset_iff.2 hx,
    isOpen_singleton_of_not_principal (Set.disjoint_left.1 hs hx), rfl⟩

/-- The principal evaluations form a closed set. -/
theorem isClosed_principals : IsClosed (range point) :=
  isOpen_compl_iff.1 (isOpen_of_disjoint_principals disjoint_compl_left)

/-- Every finite-coordinate cylinder is clopen. -/
theorem isClopen_cyl (x : Space) (f : Finset Coord) : IsClopen (cyl x f) := by
  constructor
  · apply isOpen_compl_iff.1
    apply isOpen_iff_mem_nhds.2
    intro y hy
    refine (nhds_basis y).mem_iff.2 ⟨f, trivial, fun z hz hzc ↦ hy ?_⟩
    exact fun q hq ↦ ((basic_subset_cyl y f hz q hq).symm).trans (hzc q hq)
  · apply isOpen_iff_mem_nhds.2
    exact fun y hy ↦ (nhds_basis y).mem_iff.2
      ⟨f, trivial, fun _ hz ↦ cyl_trans hy (basic_subset_cyl y f hz)⟩

/-- The clopen set of vectors whose value at the specified coordinate is one. -/
def yes (q : Coord) : Set Space := {x | q ∈ x.support}

/-- The positive cylinder at one coordinate is clopen. -/
theorem isClopen_yes (q : Coord) : IsClopen (yes q) := by
  have he : cyl ⟨{q}⟩ {q} = yes q := by ext x; simp [cyl, yes]
  exact he ▸ isClopen_cyl _ _

instance : T1Space Space := ⟨fun x ↦ by
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro y hy
  have hne : y.support ≠ x.support := fun h ↦ hy (Space.ext h)
  obtain ⟨q, hq⟩ := Set.ext_iff.not.1 hne |> Classical.not_forall.mp
  refine (nhds_basis y).mem_iff.2 ⟨{q}, trivial, fun z hz he ↦ hq ?_⟩
  obtain rfl : z = x := he
  exact (basic_subset_cyl y {q} hz q (by simp)).symm⟩

instance : ZeroDimensionalSpace Space := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2
  apply isTopologicalBasis_of_isOpen_of_nhds (s := {s : Set Space | IsClopen s})
    (fun _ h ↦ h.2)
  intro x U hx hU
  obtain ⟨f, -, hf⟩ := (nhds_basis x).mem_iff.1 (hU.mem_nhds hx)
  refine ⟨basic x f, ?_, mem_basic_self x f, hf⟩
  by_cases h : x ∈ range point
  · obtain ⟨r, rfl⟩ := h
    rw [basic_point]
    exact isClopen_cyl _ _
  · rw [basic_other h]
    exact ⟨isClosed_singleton, isOpen_singleton_of_not_principal h⟩

/-- The principal evaluations form a discrete subspace. -/
theorem isDiscrete_principals : IsDiscrete (range point) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.2
  rintro _ ⟨r, rfl⟩
  refine ⟨yes {r}, (isClopen_yes _).isOpen, ?_⟩
  ext x
  constructor
  · rintro ⟨h, s, rfl⟩
    exact congrArg point (show s = r from h)
  · rintro rfl
    exact ⟨rfl, mem_range_self _⟩

/-- Michael's closed subspace of Bing's Example G. -/
abbrev Michael := {x : Space // x ∈ range point ∨ x.support.Finite}

/-- Michael’s finite-support extension of the principal set is closed. -/
theorem isClosed_michael : IsClosed {x : Space | x ∈ range point ∨ x.support.Finite} := by
  apply isOpen_compl_iff.1 (isOpen_of_disjoint_principals ?_)
  exact Set.disjoint_left.2 fun _ h hp ↦ h (Or.inl hp)

end TopologyByExample.BingExampleG
end

/-! ## An infinite compatible family of binary cylinders -/

noncomputable section
open Set
namespace TopologyByExample.BingExampleG

private theorem disjoint_sequence {ι α : Type*} {s : Set ι} (hs : s.Infinite) (f : ι → Finset α)
    (h : ∀ q, ({i ∈ s | q ∈ f i}).Finite) :
    ∃ g : ℕ → ι, (∀ n, g n ∈ s) ∧ Function.Injective g ∧
      ∀ m n, m ≠ n → Disjoint (f (g m)) (f (g n)) := by
  classical
  let R := fun i j ↦ i ≠ j ∧ Disjoint (f i) (f j)
  have hR (t : Finset ι) (_ : ∀ i ∈ t, i ∈ s) : ∃ j ∈ s, ∀ i ∈ t, R i j := by
    let B := ⋃ i ∈ (t : Set ι), ⋃ q ∈ (f i : Set α), {j ∈ s | q ∈ f j}
    have hB : B.Finite := t.finite_toSet.biUnion fun i _ ↦ (f i).finite_toSet.biUnion fun q _ ↦ h q
    obtain ⟨j, hj, hj'⟩ := hs.exists_notMem_finite (t.finite_toSet.union hB)
    refine ⟨j, hj, fun i hi ↦ ⟨fun he ↦ hj' (Or.inl (he ▸ hi)), ?_⟩⟩
    exact Finset.disjoint_left.2 fun q hqi hqj ↦ hj'
      (Or.inr (mem_iUnion₂.2 ⟨i, hi, mem_iUnion₂.2 ⟨q, hqi, hj, hqj⟩⟩))
  obtain ⟨g, hg, hrel⟩ := exists_seq_of_forall_finset_exists (· ∈ s) R hR
  have hp {m n : ℕ} (hmn : m ≠ n) : R (g m) (g n) := by
    rcases hmn.lt_or_gt with hlt | hgt
    · exact hrel m n hlt
    · exact ⟨(hrel n m hgt).1.symm, (hrel n m hgt).2.symm⟩
  exact ⟨g, hg, fun _ _ he ↦ by_contra fun hn ↦ (hp hn).1 he, fun _ _ hn ↦ (hp hn).2⟩

/-- Infinitely many binary specifications of bounded finite size admit a common extension. -/
theorem compatible_of_bounded {ι α : Type*} (a : ι → Set α) (n : ℕ) {s : Set ι}
    (hs : s.Infinite) (f : ι → Finset α) (hf : ∀ i ∈ s, (f i).card ≤ n) :
    ∃ x : Set α, {i ∈ s | ∀ q ∈ f i, q ∈ x ↔ q ∈ a i}.Infinite := by
  classical
  induction n generalizing s f with
  | zero =>
    refine ⟨∅, hs.mono fun i hi ↦ ⟨hi, ?_⟩⟩
    have he := Finset.card_eq_zero.1 (Nat.le_zero.mp (hf i hi))
    simp [he]
  | succ n ih =>
    by_cases h : ∃ q, ({i ∈ s | q ∈ f i}).Infinite
    · obtain ⟨q, hq⟩ := h
      let W := {i ∈ s | q ∈ f i}
      let P := {i | q ∈ a i}
      have H : (W ∩ P).Infinite ∨ (W \ P).Infinite := infinite_union.1
        (show ((W ∩ P) ∪ (W \ P)).Infinite by simpa [inter_union_sdiff] using hq)
      suffices step : ∀ T : Set ι, T.Infinite → T ⊆ W →
          (∀ i ∈ T, q ∈ a i) ∨ (∀ i ∈ T, q ∉ a i) →
          ∃ x : Set α, {i ∈ s | ∀ p ∈ f i, p ∈ x ↔ p ∈ a i}.Infinite by
        rcases H with H | H
        · exact step _ H inter_subset_left (Or.inl fun _ hi ↦ hi.2)
        · exact step _ H sdiff_subset (Or.inr fun _ hi ↦ hi.2)
      intro T hT hTW hc
      obtain ⟨y, hy⟩ := ih hT (fun i ↦ (f i).erase q) fun i hi ↦ by
        have he := Finset.card_erase_add_one (hTW hi).2
        have hn := hf i (hTW hi).1
        omega
      rcases hc with hc | hc
      · refine ⟨insert q y, Set.Infinite.mono
          (s := {i ∈ T | ∀ p ∈ (f i).erase q, p ∈ y ↔ p ∈ a i}) ?_ hy⟩
        intro i hi
        refine ⟨(hTW hi.1).1, fun p hp ↦ ?_⟩
        by_cases he : p = q
        · subst p
          simp [hc i hi.1]
        · simpa [he] using hi.2 p (Finset.mem_erase.2 ⟨he, hp⟩)
      · refine ⟨y \ {q}, Set.Infinite.mono
          (s := {i ∈ T | ∀ p ∈ (f i).erase q, p ∈ y ↔ p ∈ a i}) ?_ hy⟩
        intro i hi
        refine ⟨(hTW hi.1).1, fun p hp ↦ ?_⟩
        by_cases he : p = q
        · subst p
          simp [hc i hi.1]
        · simpa [he] using hi.2 p (Finset.mem_erase.2 ⟨he, hp⟩)
    · push Not at h
      obtain ⟨g, hg, hgi, hgd⟩ := disjoint_sequence hs f h
      let x := {q | ∃ k : ℕ, q ∈ f (g k) ∧ q ∈ a (g k)}
      refine ⟨x, (infinite_range_of_injective hgi).mono ?_⟩
      rintro _ ⟨k, rfl⟩
      refine ⟨hg k, fun q hq ↦ ⟨?_, fun h ↦ ⟨k, hq, h⟩⟩⟩
      rintro ⟨l, hl, ha⟩
      by_cases he : k = l
      · exact he ▸ ha
      · exact (Finset.disjoint_left.1 (hgd k l he) hq hl).elim

/-- Some vector belongs to infinitely many of the chosen cylinders at principal points. -/
theorem infinite_cylinders (f : ℝ → Finset Coord) :
    ∃ x : Space, {r | x ∈ cyl (point r) (f r)}.Infinite := by
  classical
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ({r | (f r).card = n}).Infinite := by
    by_contra! h
    have hc := countable_iUnion fun n ↦ (h n).countable
    apply not_countable_univ (α := ℝ)
    exact hc.mono fun r _ ↦ mem_iUnion.2 ⟨(f r).card, rfl⟩
  obtain ⟨x, hx⟩ := compatible_of_bounded (fun r ↦ (point r).support) n hn f
    (fun _ h ↦ le_of_eq h)
  refine ⟨⟨x⟩, Set.Infinite.mono (s := {r | (f r).card = n ∧
    ∀ q ∈ f r, q ∈ x ↔ q ∈ (point r).support}) ?_ hx⟩
  exact fun _ h ↦ h.2

end TopologyByExample.BingExampleG
end

/-! ## Covering obstructions in Bing's space and Michael's subspace -/

noncomputable section
open Set Filter TopologicalSpace Topology
open scoped Topology
namespace TopologyByExample.BingExampleG

/-- The principal point in Michael's closed subspace. -/
def mPoint (r : ℝ) : Michael := ⟨point r, Or.inl (mem_range_self _)⟩

/-- The principal labelling remains injective in Michael’s subspace. -/
theorem mPoint_injective : Function.Injective mPoint := fun _ _ h ↦
  point_injective (congrArg Subtype.val h)

/-- Principal neighbourhoods in Michael’s subspace are restricted cylinders. -/
theorem nhds_mPoint (r : ℝ) : (𝓝 (mPoint r)).HasBasis (fun _ ↦ True)
    (fun f ↦ Subtype.val ⁻¹' cyl (point r) f) := by
  rw [mPoint, nhds_subtype_eq_comap]
  exact (nhds_point r).comap _

private def separatingCover {X : Type*} [TopologicalSpace X] (e : ℝ → X) : Set (Set X) :=
  {u | IsOpen u ∧ (e ⁻¹' u).Subsingleton}

private theorem covers {X : Type*} [TopologicalSpace X] (e : ℝ → X) (g : X → Space)
    (hg : Continuous g) (he : ∀ r, g (e r) = point r) : ⋃₀ separatingCover e = univ := by
  apply eq_univ_of_forall
  intro x
  by_cases hx : g x ∈ range point
  · obtain ⟨r, hr⟩ := hx
    refine mem_sUnion.2 ⟨g ⁻¹' yes {r}, ⟨(isClopen_yes _).isOpen.preimage hg, ?_⟩, ?_⟩
    · intro a ha b hb
      have h (t : ℝ) (ht : t ∈ e ⁻¹' (g ⁻¹' yes {r})) : t = r := by
        change g (e t) ∈ yes {r} at ht
        rwa [he] at ht
      exact (h a ha).trans (h b hb).symm
    · change g x ∈ yes {r}
      rw [← hr]
      rfl
  · refine mem_sUnion.2 ⟨g ⁻¹' (range point)ᶜ,
      ⟨isClosed_principals.isOpen_compl.preimage hg, ?_⟩, hx⟩
    intro a ha _ _
    exact (ha ⟨a, (he a).symm⟩).elim

private theorem choose_refinement {X : Type*} [TopologicalSpace X] {e : ℝ → X}
    {V : Set (Set X)} (hcover : ⋃₀ V = univ)
    (href : ∀ v ∈ V, ∃ u ∈ separatingCover e, v ⊆ u) :
    ∃ k : ℝ → V, Function.Injective k ∧ ∀ r, e r ∈ (k r).val := by
  classical
  have h (r : ℝ) : ∃ v : V, e r ∈ v.val := by
    obtain ⟨v, hv, hrv⟩ := mem_sUnion.1 (hcover ▸ mem_univ (e r))
    exact ⟨⟨v, hv⟩, hrv⟩
  choose k hk using h
  refine ⟨k, fun r s he ↦ ?_, hk⟩
  obtain ⟨u, hu, hsub⟩ := href _ (k r).property
  exact hu.2 (hsub (hk r)) (hsub (he.symm ▸ hk s))

/-- Bing's full space is not metacompact. -/
theorem not_metacompactSpace : ¬ MetacompactSpace Space := by
  intro h
  obtain ⟨V, ho, hc, hf, hr⟩ := h.pointFinite_refinement (separatingCover point)
    (fun _ h ↦ h.1) (covers point id continuous_id fun _ ↦ rfl)
  obtain ⟨k, hk, hkm⟩ := choose_refinement hc hr
  have hb (r : ℝ) := (nhds_point r).mem_iff.1 ((ho _ (k r).property).mem_nhds (hkm r))
  choose f _ hfsub using hb
  obtain ⟨x, hx⟩ := infinite_cylinders f
  exact hx (((hf x).preimage hk.injOn).subset fun r hr ↦ hfsub r hr)

/-- Truncating a vector to a finite set of coordinates gives a member of Michael's subspace. -/
def truncate (x : Space) (f : Finset Coord) : Michael :=
  ⟨⟨x.support ∩ ↑f⟩, Or.inr (f.finite_toSet.subset inter_subset_right)⟩

/-- Truncation preserves all coordinates in the specified finite set. -/
theorem truncate_mem_cyl (x : Space) {f g : Finset Coord} (hf : f ⊆ g) :
    (truncate x g).val ∈ cyl x f := fun _ hq ↦ ⟨And.left, fun h ↦ ⟨h, hf hq⟩⟩

/-- Michael's subspace is not paracompact. -/
theorem michael_not_paracompactSpace : ¬ ParacompactSpace Michael := by
  classical
  intro h
  obtain ⟨V, ho, hc, hf, hr⟩ := paracompactSpace_iff_sets.1 h (separatingCover mPoint)
    (fun _ h ↦ h.1) (covers mPoint Subtype.val continuous_subtypeVal fun _ ↦ rfl)
  obtain ⟨k, hk, hkm⟩ := choose_refinement hc hr
  have hl (r : ℝ) := hf.exists_mem_basis (nhds_mPoint r)
  choose l _ hlfin using hl
  have hb (r : ℝ) := (nhds_mPoint r).mem_iff.1 ((ho _ (k r).property).mem_nhds (hkm r))
  choose b _ hbsub using hb
  let f := fun r ↦ l r ∪ b r
  obtain ⟨x, hx⟩ := infinite_cylinders f
  obtain ⟨r, hrx⟩ := hx.nonempty
  apply hx
  refine ((hlfin r).preimage hk.injOn).subset ?_
  intro s hsx
  let y := truncate x (f r ∪ f s)
  have hr' : y.val ∈ cyl (point r) (f r) :=
    cyl_trans hrx (truncate_mem_cyl x Finset.subset_union_left)
  have hs' : y.val ∈ cyl (point s) (f s) :=
    cyl_trans hsx (truncate_mem_cyl x Finset.subset_union_right)
  exact ⟨y, hbsub s (cyl_anti Finset.subset_union_right hs'),
    cyl_anti Finset.subset_union_left hr'⟩

/-- Michael's space has an open cover with no point-star refinement. -/
theorem michael_not_fullyT4Space : ¬ FullyT4Space Michael := by
  classical
  intro h
  obtain ⟨V, ho, hc, hs⟩ := h.pointStar_refinement (separatingCover mPoint)
    (fun _ h ↦ h.1) (covers mPoint Subtype.val continuous_subtypeVal fun _ ↦ rfl)
  have hchoose (r : ℝ) : ∃ v ∈ V, mPoint r ∈ v :=
    mem_sUnion.1 (hc ▸ mem_univ _)
  choose v hv hrv using hchoose
  have hb (r : ℝ) := (nhds_mPoint r).mem_iff.1 ((ho _ (hv r)).mem_nhds (hrv r))
  choose f _ hf using hb
  obtain ⟨x, hx⟩ := infinite_cylinders f
  obtain ⟨r, hr, s, hsx, hrs⟩ := hx.nontrivial
  let y := truncate x (f r ∪ f s)
  have hyr : y ∈ v r := hf r (cyl_trans hr (truncate_mem_cyl x Finset.subset_union_left))
  have hys : y ∈ v s := hf s (cyl_trans hsx (truncate_mem_cyl x Finset.subset_union_right))
  obtain ⟨u, hu, hsub⟩ := hs y
  exact hrs (hu.2 (hsub _ (hv r) hyr (hrv r)) (hsub _ (hv s) hys (hrv s)))

end TopologyByExample.BingExampleG
end

/-! ## Bing's Example H -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BingExampleH

/-- A coordinate is a subset of the real label set. -/
abbrev Coord := Set ℝ

/-- The natural-valued function carrier of Example H. -/
@[ext] structure Space where
  /-- The value at each subset of the label set. -/
  value : Coord → ℕ

/-- The distinguished membership evaluation at a real label. -/
def point (r : ℝ) : Space := by
  classical
  exact ⟨fun q ↦ if r ∈ q then 1 else 0⟩

/-- The value at the empty coordinate distinguishes principal points from high functions. -/
theorem point_empty (r : ℝ) : (point r).value ∅ = 0 := by simp [point]

/-- Distinct labels give distinct distinguished points. -/
theorem point_injective : Function.Injective point := by
  classical
  intro r s h
  have he := congrArg (fun x : Space ↦ x.value {r}) h
  by_contra hrs
  simp [point, Ne.symm hrs] at he

instance : Nonempty Space := ⟨point 0⟩
instance : Infinite Space := Infinite.of_injective point point_injective
instance : Nontrivial Space := inferInstance

/-- Uniformly high functions with a specified finite parity pattern. -/
def tail (x : Space) (r : Finset Coord) (n : ℕ) : Set Space :=
  {y | (∀ q, n + 1 < y.value q) ∧ ∀ q ∈ r, y.value q % 2 = x.value q % 2}

/-- The distinguished centre together with its high finite-parity tail. -/
def spike (x : Space) (r : Finset Coord) (n : ℕ) : Set Space := {x} ∪ tail x r n

/-- A tail contains no distinguished point. -/
theorem not_point_mem_tail (x : Space) (r : Finset Coord) (n : ℕ) (p : ℝ) :
    point p ∉ tail x r n := by
  intro h
  have := h.1 ∅
  rw [point_empty] at this
  omega

/-- Only the centre of a spike can be distinguished. -/
theorem point_mem_spike_iff (x : Space) (r : Finset Coord) (n : ℕ) (p : ℝ) :
    point p ∈ spike x r n ↔ point p = x := by
  simp only [spike, mem_union, mem_singleton_iff, not_point_mem_tail, or_false]

/-- Basic neighbourhoods retain the spikes only at distinguished points. -/
def basic (x : Space) (a : Finset Coord × ℕ) : Set Space := by
  classical
  exact if x ∈ range point then spike x a.1 a.2 else {x}

/-- A distinguished point has the prescribed spike neighbourhoods. -/
theorem basic_point (p : ℝ) (a : Finset Coord × ℕ) :
    basic (point p) a = spike (point p) a.1 a.2 := by simp [basic]

/-- An ordinary point has singleton basic neighbourhoods. -/
theorem basic_other {x : Space} (hx : x ∉ range point) (a : Finset Coord × ℕ) :
    basic x a = {x} := by simp [basic, hx]

/-- Each basic neighbourhood contains its centre. -/
theorem mem_basic_self (x : Space) (a : Finset Coord × ℕ) : x ∈ basic x a := by
  classical
  by_cases hx : x ∈ range point <;> simp [basic, hx, spike]

/-- Increasing the finite specification and the height shrinks a basic neighbourhood. -/
theorem basic_anti (x : Space) {a b : Finset Coord × ℕ}
    (hr : a.1 ⊆ b.1) (hn : a.2 ≤ b.2) : basic x b ⊆ basic x a := by
  classical
  by_cases hx : x ∈ range point
  · simp only [basic, hx, ↓reduceIte, spike]
    apply union_subset_union_right
    exact fun y hy ↦ ⟨fun q ↦ lt_of_le_of_lt (Nat.add_le_add_right hn 1) (hy.1 q),
      fun q hq ↦ hy.2 q (hr hq)⟩
  · simp only [basic, hx, ↓reduceIte, subset_refl]

/-- The same basic set can be centred at any of its points without leaving it. -/
theorem basic_trans {x y : Space} {a : Finset Coord × ℕ}
    (hy : y ∈ basic x a) : basic y a ⊆ basic x a := by
  classical
  by_cases hx : x ∈ range point
  · have hb : basic x a = spike x a.1 a.2 := by simp only [basic, ite_eq_left hx]
    rw [hb] at hy ⊢
    by_cases hyp : y ∈ range point
    · obtain ⟨p, rfl⟩ := hyp
      have he := (point_mem_spike_iff x a.1 a.2 p).1 hy
      rw [he, hb]
    · rw [basic_other hyp]
      exact singleton_subset_iff.2 hy
  · rw [basic_other hx] at hy ⊢
    obtain rfl : y = x := hy
    rw [basic_other hx]

/-- The specified neighbourhood filter. -/
def neighbourhoods (x : Space) : Filter Space :=
  ⨅ a : Finset Coord × ℕ, 𝓟 (basic x a)

/-- Finite coordinate unions and maximum heights make the basic family directed. -/
theorem basis_filter (x : Space) :
    (neighbourhoods x).HasBasis (fun _ ↦ True) (basic x) := by
  classical
  apply hasBasis_iInf_principal
  intro a b
  exact ⟨(a.1 ∪ b.1, max a.2 b.2),
    basic_anti x Finset.subset_union_left (le_max_left _ _),
    basic_anti x Finset.subset_union_right (le_max_right _ _)⟩

instance : TopologicalSpace Space := .mkOfNhds neighbourhoods

/-- The explicit neighbourhood basis at every point. -/
theorem nhds_basis (x : Space) : (𝓝 x).HasBasis (fun _ ↦ True) (basic x) := by
  have he : 𝓝 x = neighbourhoods x := nhds_mkOfNhds_of_hasBasis basis_filter
    (fun x a _ ↦ mem_basic_self x a) (fun x a _ ↦ (basis_filter x).eventually_iff.2
      ⟨a, trivial, fun y hy ↦ (basis_filter y).mem_iff.2 ⟨a, trivial, basic_trans hy⟩⟩) x
  exact he ▸ basis_filter x

/-- Distinguished points have the spike neighbourhood basis. -/
theorem nhds_point (p : ℝ) : (𝓝 (point p)).HasBasis (fun _ ↦ True)
    (fun a : Finset Coord × ℕ ↦ spike (point p) a.1 a.2) := by
  rw [← show basic (point p) = (fun a ↦ spike (point p) a.1 a.2) from funext (basic_point p)]
  exact nhds_basis (point p)

/-- All basic neighbourhoods are open. -/
theorem isOpen_basic (x : Space) (a : Finset Coord × ℕ) : IsOpen (basic x a) := by
  apply isOpen_iff_mem_nhds.2
  exact fun y hy ↦ (nhds_basis y).mem_iff.2 ⟨a, trivial, basic_trans hy⟩

/-- Every nondistinguished point is isolated. -/
theorem isOpen_singleton_of_not_principal {x : Space} (hx : x ∉ range point) :
    IsOpen ({x} : Set Space) :=
  basic_other hx (∅, 0) ▸ isOpen_basic x (∅, 0)

/-- Any set of nondistinguished points is open. -/
theorem isOpen_of_disjoint_principals {s : Set Space} (hs : Disjoint s (range point)) :
    IsOpen s := by
  apply isOpen_iff_forall_mem_open.2
  intro x hx
  exact ⟨{x}, singleton_subset_iff.2 hx,
    isOpen_singleton_of_not_principal (disjoint_left.1 hs hx), rfl⟩

/-- The distinguished point set is closed. -/
theorem isClosed_principals : IsClosed (range point) :=
  isOpen_compl_iff.1 (isOpen_of_disjoint_principals disjoint_compl_left)

/-- Every subset of the distinguished point set is closed. -/
theorem isClosed_point_image (s : Set ℝ) : IsClosed (point '' s) := by
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro x hx
  by_cases hxp : x ∈ range point
  · obtain ⟨p, rfl⟩ := hxp
    refine (nhds_point p).mem_iff.2 ⟨(∅, 0), trivial, ?_⟩
    intro y hy hys
    obtain ⟨q, hq, rfl⟩ := hys
    exact hx ⟨q, hq, (point_mem_spike_iff _ _ _ _).1 hy⟩
  · refine (nhds_basis x).mem_iff.2 ⟨(∅, 0), trivial, ?_⟩
    rw [basic_other hxp]
    exact singleton_subset_iff.2 hx

end TopologyByExample.BingExampleH
end

/-! ## Separation and perfectness of Bing's Example H -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BingExampleH

/-- A basic neighbourhood preserves every specified parity coordinate. -/
theorem basic_parity (x : Space) (a : Finset Coord × ℕ) {y : Space}
    (hy : y ∈ basic x a) {q : Coord} (hq : q ∈ a.1) : y.value q % 2 = x.value q % 2 := by
  classical
  by_cases hx : x ∈ range point
  · rw [basic, ite_eq_left hx] at hy
    rcases hy with he | hy
    · exact congrArg (fun z : Space ↦ z.value q % 2) he
    · exact hy.2 q hq
  · rw [basic_other hx] at hy
    exact congrArg (fun z : Space ↦ z.value q % 2) hy

/-- Every fixed parity coordinate is clopen. -/
theorem isClopen_parity (q : Coord) (k : ℕ) : IsClopen {x : Space | x.value q % 2 = k} := by
  classical
  constructor
  · apply isOpen_compl_iff.1
    apply isOpen_iff_mem_nhds.2
    intro x hx
    refine (nhds_basis x).mem_iff.2 ⟨({q}, 0), trivial, ?_⟩
    intro y hy he
    exact hx ((basic_parity x ({q}, 0) hy (Finset.mem_singleton_self q)).symm.trans he)
  · apply isOpen_iff_mem_nhds.2
    intro x hx
    refine (nhds_basis x).mem_iff.2 ⟨({q}, 0), trivial, ?_⟩
    intro y hy
    exact (basic_parity x ({q}, 0) hy (Finset.mem_singleton_self q)).trans hx

/-- The clopen set whose parity at a label subset is one. -/
def yes (q : Coord) : Set Space := {x | x.value q % 2 = 1}

/-- The parity-one coordinate set is clopen. -/
theorem isClopen_yes (q : Coord) : IsClopen (yes q) := isClopen_parity q 1

@[simp]
theorem point_mem_yes (r : ℝ) (q : Coord) : point r ∈ yes q ↔ r ∈ q := by
  classical
  by_cases h : r ∈ q <;> simp [yes, point, h]

instance : CompletelyNormalSpace Space := by
  refine ⟨fun {s t} hst hts ↦ SeparatedNhds.disjoint_nhdsSet ?_⟩
  let H := yes (point ⁻¹' s)
  have hH : IsClopen H := isClopen_yes _
  have hd : Disjoint s t := hst.mono_left subset_closure
  refine ⟨(H \ closure t) ∪ (s \ range point), (Hᶜ \ closure s) ∪ (t \ range point),
    (hH.isOpen.sdiff isClosed_closure).union (isOpen_of_disjoint_principals disjoint_sdiff_left),
    (hH.isClosed.isOpen_compl.sdiff isClosed_closure).union
      (isOpen_of_disjoint_principals disjoint_sdiff_left), ?_, ?_, ?_⟩
  · intro x hx
    by_cases h : x ∈ range point
    · obtain ⟨r, rfl⟩ := h
      exact Or.inl ⟨(point_mem_yes _ _).2 hx, disjoint_left.1 hts hx⟩
    · exact Or.inr ⟨hx, h⟩
  · intro x hx
    by_cases h : x ∈ range point
    · obtain ⟨r, rfl⟩ := h
      exact Or.inl ⟨fun hh ↦ disjoint_left.1 hd ((point_mem_yes _ _).1 hh) hx,
        disjoint_left.1 hst.symm hx⟩
    · exact Or.inr ⟨hx, h⟩
  · apply disjoint_left.2
    intro x h₁ h₂
    rcases h₁ with h₁ | h₁ <;> rcases h₂ with h₂ | h₂
    · exact h₂.1 h₁.1
    · exact h₁.2 (subset_closure h₂.1)
    · exact h₂.2 (subset_closure h₁.1)
    · exact disjoint_left.1 hd h₁.1 h₂.1

instance : T1Space Space := by
  refine ⟨fun x ↦ ?_⟩
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro y hy
  by_cases hyp : y ∈ range point
  · obtain ⟨p, rfl⟩ := hyp
    refine (nhds_point p).mem_iff.2 ⟨(∅, x.value ∅), trivial, ?_⟩
    intro z hz hzx
    obtain rfl : z = x := hzx
    rcases hz with he | hh
    · exact hy he.symm
    · have := hh.1 ∅
      omega
  · refine (nhds_basis y).mem_iff.2 ⟨(∅, 0), trivial, ?_⟩
    rw [basic_other hyp]
    exact singleton_subset_iff.2 hy

/-- The distinguished evaluations are a discrete subspace. -/
theorem isDiscrete_principals : IsDiscrete (range point) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.2
  rintro _ ⟨p, rfl⟩
  refine ⟨basic (point p) (∅, 0), isOpen_basic _ _, ?_⟩
  ext x
  constructor
  · rintro ⟨hx, q, rfl⟩
    rw [basic_point] at hx
    exact (point_mem_spike_iff _ _ _ _).1 hx
  · rintro rfl
    exact ⟨mem_basic_self _ _, mem_range_self p⟩

/-- A bounded empty-coordinate height level, excluding distinguished points. -/
def level (n : ℕ) : Set Space := {x | x ∉ range point ∧ x.value ∅ ≤ n}

/-- A height level consists of isolated points. -/
theorem isDiscrete_level (n : ℕ) : IsDiscrete (level n) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.2
  intro x hx
  exact ⟨{x}, isOpen_singleton_of_not_principal hx.1,
    inter_eq_left.2 (singleton_subset_iff.2 hx)⟩

/-- A height level is closed. -/
theorem isClosed_level (n : ℕ) : IsClosed (level n) := by
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro x hx
  by_cases hxp : x ∈ range point
  · obtain ⟨p, rfl⟩ := hxp
    refine (nhds_point p).mem_iff.2 ⟨(∅, n), trivial, ?_⟩
    intro y hy hyl
    rcases hy with he | hh
    · exact hyl.1 (he ▸ mem_range_self p)
    · have := hh.1 ∅
      have := hyl.2
      omega
  · refine (nhds_basis x).mem_iff.2 ⟨(∅, 0), trivial, ?_⟩
    rw [basic_other hxp]
    exact singleton_subset_iff.2 hx

/-- Every subset of Example H is a countable intersection of open sets. -/
theorem isGδ_set (s : Set Space) : IsGδ s := by
  let F (n : ℕ) := (sᶜ ∩ range point) ∪ (sᶜ ∩ level n)
  have hc (n : ℕ) : IsClosed (F n) :=
    (isClosed_of_subset_discrete_closed inter_subset_right isDiscrete_principals
      isClosed_principals).union
      (isClosed_of_subset_discrete_closed inter_subset_right
        (isDiscrete_level n) (isClosed_level n))
  have he : s = ⋂ n, (F n)ᶜ := by
    ext x
    constructor
    · intro hx
      exact mem_iInter.2 fun _ h ↦ h.elim (fun h ↦ h.1 hx) (fun h ↦ h.1 hx)
    · intro hx
      by_contra hxs
      by_cases hxp : x ∈ range point
      · exact mem_iInter.1 hx 0 (Or.inl ⟨hxs, hxp⟩)
      · exact mem_iInter.1 hx (x.value ∅) (Or.inr ⟨hxs, hxp, le_rfl⟩)
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hc n).isOpen_compl

instance : PerfectlyNormalSpace Space where
  closed_gdelta := fun {_} _ ↦ isGδ_set _

instance : ScatteredSpace Space := by
  apply scatteredSpace_iff_exists_isolated.2
  intro s hs
  by_cases h : s ⊆ range point
  · obtain ⟨x, hx⟩ := hs
    obtain ⟨U, hU, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 isDiscrete_principals x (h hx)
    have hxU : x ∈ U := (show x ∈ U ∩ range point from he ▸ mem_singleton x).1
    exact ⟨x, hx, U, hU.mem_nhds hxU, he ▸ inter_subset_inter_right _ h⟩
  · obtain ⟨x, hx, hM⟩ := not_subset.1 h
    exact ⟨x, hx, {x}, (isOpen_singleton_of_not_principal hM).mem_nhds rfl, inter_subset_left⟩

end TopologyByExample.BingExampleH
end

/-! ## Covering obstructions in Bing's Example H -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BingExampleH

/-- Lift a binary pattern above a fixed finite height. -/
def liftBinary (s : Set Coord) (n : ℕ) : Space := by
  classical
  exact ⟨fun q ↦ 2 * (n + 2) + if q ∈ s then 1 else 0⟩

/-- Every coordinate of a lifted pattern exceeds the required height. -/
theorem liftBinary_high (s : Set Coord) (n : ℕ) (q : Coord) :
    n + 1 < (liftBinary s n).value q := by
  classical
  dsimp [liftBinary]
  split_ifs <;> omega

open Classical in
/-- The lift has the prescribed parity at every coordinate. -/
theorem liftBinary_parity (s : Set Coord) (n : ℕ) (q : Coord) :
    (liftBinary s n).value q % 2 = if q ∈ s then 1 else 0 := by
  classical
  by_cases h : q ∈ s <;> simp [liftBinary, h, Nat.add_mod]

/-- A lifted pattern is never distinguished. -/
theorem liftBinary_not_principal (s : Set Coord) (n : ℕ) :
    liftBinary s n ∉ range point := by
  rintro ⟨p, hp⟩
  have h := liftBinary_high s n ∅
  rw [← hp, point_empty] at h
  omega

/-- Infinitely many chosen distinguished neighbourhoods have a common point. -/
theorem infinite_spikes (f : ℝ → Finset Coord) (height : ℝ → ℕ) :
    ∃ x : Space, {p | x ∈ spike (point p) (f p) (height p)}.Infinite := by
  classical
  obtain ⟨a, ha⟩ : ∃ a : ℕ × ℕ, ({p | ((f p).card, height p) = a}).Infinite := by
    by_contra! h
    have hc := countable_iUnion fun a ↦ (h a).countable
    apply not_countable_univ (α := ℝ)
    exact hc.mono fun p _ ↦ mem_iUnion.2 ⟨((f p).card, height p), rfl⟩
  obtain ⟨s, hs⟩ := BingExampleG.compatible_of_bounded
    (fun p ↦ (BingExampleG.point p).support) a.1 ha f
    (fun p hp ↦ (congrArg Prod.fst hp).le)
  refine ⟨liftBinary s a.2, hs.mono ?_⟩
  intro p hp
  apply Or.inr
  constructor
  · intro q
    rw [show height p = a.2 from congrArg Prod.snd hp.1]
    exact liftBinary_high s a.2 q
  · intro q hq
    rw [liftBinary_parity]
    have hq' : q ∈ s ↔ p ∈ q := hp.2 q hq
    by_cases h : p ∈ q <;> simp [point, h, hq']

/-- The distinguished singleton family is discrete. -/
theorem isDiscreteFamily_points : IsDiscreteFamily (fun p : ℝ ↦ ({point p} : Set Space)) := by
  apply isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
  · intro p q hpq
    exact disjoint_singleton.2 (fun he ↦ hpq (point_injective he))
  · intro J
    convert isClosed_point_image J using 1
    ext x
    simp only [mem_iUnion, mem_singleton_iff, mem_image, exists_prop]
    exact exists_congr fun p ↦ and_congr_right fun _ ↦ eq_comm

/-- Example H is not collectionwise normal. -/
theorem not_collectionwiseNormalSpace : ¬CollectionwiseNormalSpace Space := by
  intro h
  let := h
  obtain ⟨U, hUo, hU, hUU⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
    (fun p : ℝ ↦ ({point p} : Set Space)) (fun _ ↦ isClosed_singleton) isDiscreteFamily_points
  have hb (p : ℝ) := (nhds_point p).mem_iff.1 ((hUo p).mem_nhds (hU p rfl))
  choose a _ ha using hb
  obtain ⟨x, hx⟩ := infinite_spikes (fun p ↦ (a p).1) (fun p ↦ (a p).2)
  obtain ⟨p, hp, q, hq, hpq⟩ := hx.nontrivial
  exact disjoint_left.1 (hUU hpq) (ha p hp) (ha q hq)

/-- Open sets meeting at most one distinguished point. -/
def separatingCover : Set (Set Space) := {U | IsOpen U ∧ (point ⁻¹' U).Subsingleton}

/-- The separating open sets cover Example H. -/
theorem sUnion_separatingCover : ⋃₀ separatingCover = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨U, hUo, hxU, hU⟩ := isDiscreteFamily_points x
  refine mem_sUnion.2 ⟨U, ⟨hUo, ?_⟩, hxU⟩
  intro p hp q hq
  exact hU p q ⟨point p, hp, rfl⟩ ⟨point q, hq, rfl⟩

/-- Example H is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace Space := by
  classical
  intro h
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := h.pointFinite_refinement separatingCover
    (fun _ h ↦ h.1) sUnion_separatingCover
  have hchoose (p : ℝ) : ∃ v : V, point p ∈ v.val := by
    obtain ⟨v, hv, hpv⟩ := mem_sUnion.1 (hV ▸ mem_univ (point p))
    exact ⟨⟨v, hv⟩, hpv⟩
  choose k hk using hchoose
  have hki : Function.Injective k := by
    intro p q he
    obtain ⟨U, hU, hsub⟩ := hVU _ (k p).property
    exact hU.2 (hsub (hk p)) (hsub (he.symm ▸ hk q))
  have hb (p : ℝ) := (nhds_point p).mem_iff.1
    ((hVo _ (k p).property).mem_nhds (hk p))
  choose a _ ha using hb
  obtain ⟨x, hx⟩ := infinite_spikes (fun p ↦ (a p).1) (fun p ↦ (a p).2)
  exact hx (((hVf x).preimage hki.injOn).subset fun p hp ↦ ha p hp)

/-- The failure of collectionwise normality excludes open point-star refinements. -/
theorem not_fullyT4Space : ¬FullyT4Space Space := by
  intro h
  let := h
  exact not_collectionwiseNormalSpace inferInstance

end TopologyByExample.BingExampleH
end

/-! ## Local bases, cardinality and countable coverings of Example H -/

noncomputable section
open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BingExampleH

/-- A spike specifying its centre's singleton coordinate is clopen. -/
theorem isClopen_spike (p : ℝ) (f : Finset Coord) (n : ℕ) (hp : ({p} : Coord) ∈ f) :
    IsClopen (spike (point p) f n) := by
  have ho : IsOpen (spike (point p) f n) := basic_point p (f, n) ▸ isOpen_basic _ _
  have hsub : spike (point p) f n ⊆ yes {p} := by
    intro x hx
    have he := basic_parity (point p) (f, n) (by rwa [basic_point]) hp
    have ht : (point p).value {p} % 2 = 1 := (point_mem_yes p {p}).2 rfl
    exact he.trans ht
  refine ⟨isOpen_compl_iff.1 ?_, ho⟩
  apply isOpen_iff_mem_nhds.2
  intro x hx
  by_cases hxp : x ∈ range point
  · obtain ⟨q, rfl⟩ := hxp
    have hqp : q ≠ p := fun he ↦ hx (Or.inl (congrArg point he))
    have hq : point q ∈ (yes {p})ᶜ := by simpa using hqp
    exact mem_of_superset ((isClopen_yes _).isClosed.isOpen_compl.mem_nhds hq)
      (compl_subset_compl.2 hsub)
  · exact mem_of_superset ((isOpen_singleton_of_not_principal hxp).mem_nhds rfl)
      (singleton_subset_iff.2 hx)

instance : ZeroDimensionalSpace Space := by
  classical
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2
  apply isTopologicalBasis_of_isOpen_of_nhds (s := {s : Set Space | IsClopen s})
    (fun _ h ↦ h.2)
  intro x U hx hU
  obtain ⟨a, -, ha⟩ := (nhds_basis x).mem_iff.1 (hU.mem_nhds hx)
  by_cases hxp : x ∈ range point
  · obtain ⟨p, rfl⟩ := hxp
    let b : Finset Coord × ℕ := (insert {p} a.1, a.2)
    refine ⟨basic (point p) b, ?_, mem_basic_self _ _, ?_⟩
    · rw [basic_point]
      exact isClopen_spike p _ _ (Finset.mem_insert_self _ _)
    · exact (basic_anti _ (a := a) (b := b) (Finset.subset_insert _ _) le_rfl).trans ha
  · exact ⟨{x}, ⟨isClosed_singleton, isOpen_singleton_of_not_principal hxp⟩, rfl,
      singleton_subset_iff.2 hx⟩

instance : HasIsolatedPoint Space :=
  ⟨⟨liftBinary ∅ 0, isOpen_singleton_of_not_principal (liftBinary_not_principal ∅ 0)⟩⟩

/-- Countably many finite parity restrictions cannot form a local basis. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := by
  classical
  intro h
  let := h
  obtain ⟨U, hU⟩ := (𝓝 (point 0)).exists_antitone_basis
  have hb (n : ℕ) := (nhds_point 0).mem_iff.1 (hU.mem n)
  choose a _ ha using hb
  have hc : (⋃ n, ((a n).1 : Set Coord)).Countable :=
    countable_iUnion fun n ↦ (a n).1.finite_toSet.countable
  obtain ⟨q, hq, hqf⟩ : ∃ q ∈ (BingExampleG.point 0).support,
      q ∉ ⋃ n, ((a n).1 : Set Coord) := by
    by_contra hn
    push Not at hn
    exact BingExampleG.not_countable_support_point 0 (hc.mono hn)
  have hn : yes q ∈ 𝓝 (point 0) :=
    (isClopen_yes q).isOpen.mem_nhds ((point_mem_yes 0 q).2 hq)
  obtain ⟨n, -, hn⟩ := hU.toHasBasis.mem_iff.1 hn
  let s := (BingExampleG.point 0).support ∩ ((a n).1 : Set Coord)
  let x := liftBinary s (a n).2
  have hx : x ∈ spike (point 0) (a n).1 (a n).2 := by
    refine Or.inr ⟨liftBinary_high s (a n).2, ?_⟩
    intro r hr
    change (liftBinary s (a n).2).value r % 2 = _
    rw [liftBinary_parity]
    by_cases h : (0 : ℝ) ∈ r <;> simp [s, BingExampleG.point, hr, point, h]
  have hxy := hn (ha n hx)
  have hqn : q ∉ (a n).1 := fun h ↦ hqf (mem_iUnion.2 ⟨n, h⟩)
  have hqs : q ∉ s := fun h ↦ hqn h.2
  change (liftBinary s (a n).2).value q % 2 = 1 at hxy
  rw [liftBinary_parity, ite_eq_right hqs] at hxy
  exact Nat.zero_ne_one hxy

/-- The closed discrete layers, with the distinguished points as the first layer. -/
def closedLayer : ℕ → Set Space
  | 0 => range point
  | n + 1 => level n

/-- Every layer is closed. -/
theorem isClosed_closedLayer (n : ℕ) : IsClosed (closedLayer n) := by
  cases n
  · exact isClosed_principals
  · exact isClosed_level _

/-- Every layer is a discrete subspace. -/
theorem isDiscrete_closedLayer (n : ℕ) : IsDiscrete (closedLayer n) := by
  cases n
  · exact isDiscrete_principals
  · exact isDiscrete_level _

/-- The closed discrete layers cover the space. -/
theorem iUnion_closedLayer : (⋃ n, closedLayer n) = Set.univ := by
  apply eq_univ_of_forall
  intro x
  by_cases hxp : x ∈ range point
  · exact mem_iUnion.2 ⟨0, hxp⟩
  · exact mem_iUnion.2 ⟨x.value ∅ + 1, hxp, le_rfl⟩

instance : CountablyMetacompactSpace Space :=
  countablyMetacompactSpace_of_countable_closed_cover closedLayer isClosed_closedLayer
    iUnion_closedLayer (fun n ↦ by
      let : DiscreteTopology (closedLayer n) :=
        isDiscrete_iff_discreteTopology.1 (isDiscrete_closedLayer n)
      infer_instance)

instance : CountablyParacompactSpace Space :=
  countablyParacompactSpace_of_normal_countablyMetacompact

/-- The exact cardinality of Example H. -/
theorem cardinality : #Space = 2 ^ ((2 : Cardinal) ^ 𝔠) := by
  let e : Space ≃ (Coord → ℕ) := ⟨Space.value, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have he : #Space = (ℵ₀ : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
    simpa only [mk_arrow, mk_nat, Coord, mk_set, mk_real, lift_id] using mk_congr e
  rw [he]
  apply le_antisymm
  · calc
      ℵ₀ ^ (2 ^ 𝔠) ≤ 𝔠 ^ (2 ^ 𝔠) := power_le_power_right aleph0_le_continuum
      _ = ((2 : Cardinal) ^ ℵ₀) ^ ((2 : Cardinal) ^ 𝔠) := by rw [two_power_aleph0]
      _ = (2 : Cardinal) ^ (ℵ₀ * ((2 : Cardinal) ^ 𝔠)) := power_mul.symm
      _ = (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
        rw [mul_eq_right (aleph0_le_continuum.trans (cantor _).le)
          (aleph0_le_continuum.trans (cantor _).le) (by simp)]
  · exact power_le_power_right (by simp)

/-- Example H exceeds the power set of the continuum. -/
theorem not_cardinality_atMost : ¬#Space ≤ 2 ^ 𝔠 := by
  rw [cardinality]
  exact (cantor _).not_ge

end TopologyByExample.BingExampleH
end

/-! ## Discrete sets and two open colours in Example H -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BingExampleH

/-- The binary lift remembers its entire support. -/
theorem liftBinary_injective (n : ℕ) : Function.Injective (fun s ↦ liftBinary s n) := by
  classical
  intro s t he
  ext q
  have h := congrArg (fun x : Space ↦ x.value q % 2) he
  rw [liftBinary_parity, liftBinary_parity] at h
  by_cases hs : q ∈ s <;> by_cases ht : q ∈ t <;> simp_all

/-- There are uncountably many pairwise disjoint nonempty open singleton sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let e : ℝ → Space := fun p ↦ liftBinary {({p} : Coord)} 0
  have he : Function.Injective e := by
    intro p q hpq
    exact singleton_injective (singleton_injective ((liftBinary_injective 0) hpq))
  let f : ℝ → Set Space := fun p ↦ {e p}
  have hf : Function.Injective f := fun _ _ hh ↦ he (singleton_injective hh)
  have hc := h (range f) (by
    rintro _ ⟨p, rfl⟩
    exact ⟨isOpen_singleton_of_not_principal (liftBinary_not_principal _ _),
      singleton_nonempty _⟩) (by
    rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩ hpq
    exact disjoint_singleton.2 (fun he ↦ hpq (congrArg singleton he)))
  exact not_countable_univ (countable_of_injective_of_countable_image hf.injOn
    (by simpa only [image_univ] using hc))

/-- The uncountable closed discrete distinguished set excludes Lindelöfness. -/
theorem not_lindelofSpace : ¬LindelofSpace Space := by
  intro h
  let := h
  have hc := isClosed_principals.isLindelof.countable_of_isDiscrete isDiscrete_principals
  have hc' := hc.preimage point_injective
  exact not_countable_univ (by simpa only [preimage_range] using hc')

/-- A high function of either prescribed empty-coordinate colour. -/
def colouredLift (p : ℝ) (n b : ℕ) : Space := by
  classical
  exact ⟨fun q ↦ 4 * (n + 2) + 2 * b + if p ∈ q then 1 else 0⟩

/-- Both colours realise every finite parity specification at their labelled point. -/
theorem colouredLift_mem_tail (p : ℝ) (n b : ℕ) (f : Finset Coord) :
    colouredLift p n b ∈ tail (point p) f n := by
  classical
  constructor
  · intro q
    dsimp [colouredLift]
    split_ifs <;> omega
  · intro q _
    by_cases h : p ∈ q <;> norm_num [colouredLift, point, h, Nat.add_mod, Nat.mul_mod]

/-- The high lift is not distinguished. -/
theorem colouredLift_not_principal (p : ℝ) (n b : ℕ) :
    colouredLift p n b ∉ range point := by
  rintro ⟨q, hq⟩
  have h := (colouredLift_mem_tail p n b ∅).1 ∅
  rw [← hq, point_empty] at h
  omega

/-- Isolated points of the specified empty-coordinate residue. -/
def colour (b : ℕ) : Set Space := {x | x ∉ range point ∧ x.value ∅ % 4 = 2 * b}

/-- Each colour is open because all its points are isolated. -/
theorem isOpen_colour (b : ℕ) : IsOpen (colour b) :=
  isOpen_of_disjoint_principals (disjoint_left.2 fun _ h hp ↦ h.1 hp)

/-- The two colours are disjoint. -/
theorem disjoint_colours : Disjoint (colour 0) (colour 1) := by
  apply disjoint_left.2
  intro x hx hy
  have hx' := hx.2
  have hy' := hy.2
  omega

/-- The high lift belongs to its specified colour. -/
theorem colouredLift_mem_colour (p : ℝ) (n b : ℕ) (hb : b < 2) :
    colouredLift p n b ∈ colour b := by
  refine ⟨colouredLift_not_principal p n b, ?_⟩
  have hb' : b = 0 ∨ b = 1 := by omega
  rcases hb' with rfl | rfl <;> norm_num [colouredLift, Nat.add_mod, Nat.mul_mod]

/-- Every distinguished point lies in the closure of either colour. -/
theorem point_mem_closure_colour (p : ℝ) (b : ℕ) (hb : b < 2) :
    point p ∈ closure (colour b) := by
  apply (mem_closure_iff_nhds_basis (nhds_point p)).2
  intro a _
  exact ⟨colouredLift p a.2 b, colouredLift_mem_colour p a.2 b hb,
    Or.inr (colouredLift_mem_tail p a.2 b a.1)⟩

/-- Example H is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := by
  intro h
  let := h
  exact disjoint_left.1
    (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen disjoint_colours
      (isOpen_colour 0) (isOpen_colour 1))
    (point_mem_closure_colour 0 0 (by decide)) (point_mem_closure_colour 0 1 (by decide))

end TopologyByExample.BingExampleH
end

/-! ## Reader-facing assertions for Bing's Example H -/

section
open Set

namespace TopologyByExample.BingExampleH

/-- The displayed height levels form a countable closed discrete cover. -/
theorem closed_discrete_cover :
    (∀ n, IsClosed (closedLayer n)) ∧ (∀ n, IsDiscrete (closedLayer n)) ∧
      (⋃ n, closedLayer n) = univ :=
  ⟨isClosed_closedLayer, isDiscrete_closedLayer, iUnion_closedLayer⟩

end TopologyByExample.BingExampleH
end

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ContactLimits
section _Consolidated_002

/-!
# Discontinuous composition on a connected translation space

Two translates reproduce the colours on successively larger finite windows,
but their product always changes one colour. Protect their pointwise limits
under a common ultrafilter while refining the topology to make every compact
set finite. The contact graph survives the refinement, so the homeomorphisms
are still precisely the translations. Composition now fails to preserve these
two compact-open limits.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Spaces.ContactGraph

open Incidence (Model)
open V

variable {M : Model} {A : Type}

/-- Protect a prescribed countable set of limits and their translates.
Principal ultrafilters already converge in any refinement at their own points. -/
private theorem protect (P : Paint M A) [Subsingleton A]
    (D : Set (Ultrafilter (V M A))) (hd : D.Countable) :
    ∃ _t : TopologicalSpace (V M A), Realized M A ∧ (∀ K : Set (V M A), IsCompact K → K.Finite) ∧
      (∀ U, @IsOpen _ P.topology U → IsOpen U) ∧
      ∀ p ∈ D, ∀ x, (p : Filter (V M A)) ≤ @nhds _ P.topology x → (p : Filter (V M A)) ≤ 𝓝 x := by
  let := P.topology
  have := (realize P).haus
  have := (realize P).conn
  have : Nontrivial (V M A) := ⟨pt 1, leaf 1, by simp⟩
  have : Countable (V M A) := vertices_countable
  obtain ⟨B, hc, hf, hh⟩ := ThinTopology.exists_hits (V M A)
  let S := B ∪ {p ∈ D | (p : Filter (V M A)) ≤ cofinite}
  have hs : S.Countable := hc.union (hd.mono (fun _ h ↦ h.1))
  let F := ⋃ g : M.G, (fun p : Ultrafilter (V M A) ↦ p.map (shift g)) '' S
  have sub : S ⊆ F := by
    intro p hp
    refine mem_iUnion.mpr ⟨1, p, hp, ?_⟩
    rw [show (shift (M := M) (A := A) 1) = id from funext shift_one]
    exact Ultrafilter.map_id _
  have count : F.Countable := countable_iUnion fun _ ↦ hs.image _
  have free : ThinTopology.Free F := by
    intro p hp
    obtain ⟨g, u, hu, rfl⟩ := mem_iUnion.mp hp
    have h : (u : Filter (V M A)) ≤ cofinite := hu.elim (hf _) And.right
    exact (P.shiftHomeomorph g).injective.tendsto_cofinite.mono_left h
  have hits : ThinTopology.Hits F := by
    intro U hU hne
    obtain ⟨p, hp, h⟩ := hh U hU hne
    exact ⟨p, sub (Or.inl hp), h⟩
  have hshift (g : M.G) : @Continuous _ _ (ThinTopology.topology F) (ThinTopology.topology F)
      (shift g : V M A → V M A) := by
    apply ThinTopology.continuous F (P.continuous_shift g)
    intro p hp
    obtain ⟨b, u, hu, rfl⟩ := mem_iUnion.mp hp
    refine mem_iUnion.mpr ⟨g * b, u, hu, ?_⟩
    rw [Ultrafilter.map_map]
    exact congrArg (fun f ↦ u.map f) (funext (shift_mul g b))
  have ht : @Detects M A (ThinTopology.topology F) :=
    fun x y ↦ (P.touch_iff x y).trans (ThinTopology.touch_iff F hits x y)
  have h2 := ThinTopology.t2 F
  refine ⟨ThinTopology.topology F, ?_,
    fun _ ↦ ThinTopology.finite F count free, fun _ ↦ ThinTopology.isOpen F, ?_⟩
  · let := ThinTopology.topology F
    refine ⟨h2, ht.connected, ?_, ht.translations⟩
    intro g
    refine ⟨{ toFun := shift g
              invFun := shift g⁻¹
              left_inv := fun x ↦ by rw [← shift_mul, inv_mul_cancel, shift_one]
              right_inv := fun x ↦ by rw [← shift_mul, mul_inv_cancel, shift_one]
              continuous_toFun := hshift g
              continuous_invFun := hshift g⁻¹ }, fun _ ↦ rfl⟩
  intro p hp x hl
  rcases p.le_cofinite_or_eq_pure with h | ⟨y, rfl⟩
  · exact ThinTopology.le_nhds F (sub (Or.inr ⟨hp, h⟩)) hl
  rw [Ultrafilter.coe_pure] at hl ⊢
  obtain rfl := pure_le_nhds_iff.mp hl
  exact @pure_le_nhds _ (ThinTopology.topology F) _

private theorem pointwise (P : Paint M A) (a : Finset (V M A) → M.G)
    (ha : ∀ D, ∀ g, a D * g = g * a D)
    (hc : ∀ D, ∀ x ∈ D, P.c (shift (a D) x) = P.c x) (x : V M A) :
    Tendsto (fun D ↦ shift (a D) x) atTop (@nhds _ P.topology x) := by
  let := P.topology
  apply tendsto_nhds.mpr
  intro U hU hx
  obtain ⟨T, hT, h⟩ := P.isOpen_iff.mp hU x hx
  have he : ∀ᶠ D : Finset (V M A) in atTop, ∀ t ∈ T, shift t x ∈ D := by
    apply (eventually_all_finite hT).mpr
    intro t _
    exact eventually_ge_atTop {shift t x} |>.mono fun _ hD ↦ hD (Finset.mem_singleton_self _)
  filter_upwards [he] with D hD
  apply h
  intro t ht
  rw [← shift_mul, ← ha, shift_mul, hc _ _ (hD t ht)]

/-- Finite compact sets turn pointwise convergence into compact-open convergence. -/
private theorem compact_limit {X ι : Type} [TopologicalSpace X]
    (fin : ∀ K : Set X, IsCompact K → K.Finite)
    (l : Filter ι) (e : ι → X ≃ₜ X) (h : ∀ x, Tendsto (fun i ↦ e i x) l (𝓝 x)) :
    letI := compactOpenHomeoTopology X
    Tendsto e l (𝓝 (Homeomorph.refl X)) := by
  rw [nhds_induced, tendsto_comap_iff]
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hu hmap
  change ∀ᶠ i in l, ∀ x ∈ K, e i x ∈ U
  apply (eventually_all_finite (fin K hK)).mpr
  exact fun x hx ↦ (h x).eventually (hu.eventually_mem (hmap hx))

private theorem not_cog {ι : Type} [TopologicalSpace (V M A)] (r : Realized M A)
    (fin : ∀ K : Set (V M A), IsCompact K → K.Finite) (l : Filter ι) [l.NeBot]
    (a b : ι → M.G)
    (ha : ∀ x : V M A, Tendsto (fun i ↦ shift (a i) x) l (𝓝 x))
    (hb : ∀ x : V M A, Tendsto (fun i ↦ shift (b i) x) l (𝓝 x))
    (U : Set (V M A)) (hu : IsOpen U) (hx : pt 1 ∈ U)
    (bad : ∀ i, shift (a i * b i) (pt 1) ∉ U) : ¬CompactOpenHomeoGroup (V M A) := by
  intro h
  let := compactOpenHomeoTopology (V M A)
  choose e he using r.move
  have h₁ := compact_limit fin l (fun i ↦ e (a i)) (by simpa only [he] using ha)
  have h₂ := compact_limit fin l (fun i ↦ e (b i)) (by simpa only [he] using hb)
  have ht := (h.continuous_comp.tendsto _).comp (h₂.prodMk_nhds h₁)
  rw [nhds_induced, tendsto_comap_iff] at ht
  have hm := ContinuousMap.tendsto_nhds_compactOpen.mp ht {pt 1} isCompact_singleton U hu
    (fun _ hy ↦ by obtain rfl := mem_singleton_iff.mp hy; exact hx)
  obtain ⟨i, hi⟩ := hm.exists
  have hmem : e (a i) (e (b i) (pt 1)) ∈ U := hi (mem_singleton _)
  rw [he, he, ← shift_mul] at hmem
  exact bad i hmem

/-- A countable translation action with discontinuous compact-open composition. -/
public theorem realize_limits (M : Model) (A : Type) [Subsingleton A]
    [Infinite (Subgroup.center M.G)] :
    ∃ _t : TopologicalSpace (V M A), Realized M A ∧ ¬CompactOpenHomeoGroup (V M A) := by
  classical
  obtain ⟨P, hP⟩ := recurrent_exists M A
  choose a b ha hb _ _ hc hprod using fun D : Finset (V M A) ↦
    hP.2 D D.finite_toSet ∅ finite_empty
  let l := Ultrafilter.of (atTop : Filter (Finset (V M A)))
  let trace (f : Finset (V M A) → M.G) (x : V M A) := l.map fun D ↦ shift (f D) x
  have : Countable (V M A) := vertices_countable
  obtain ⟨t, r, fin, hop, keep⟩ := protect P (range (trace a) ∪ range (trace b))
    ((countable_range _).union (countable_range _))
  have hl : (l : Filter (Finset (V M A))) ≤ atTop := Ultrafilter.of_le _
  refine ⟨t, r, not_cog r fin (l : Filter (Finset (V M A))) a b ?_ ?_ _
    (hop _ P.isOpen_marker) ?_ ?_⟩
  · intro x
    exact keep _ (Or.inl (mem_range_self x)) x
      ((pointwise P a ha (fun D y hy ↦ (hc D y hy).1) x).mono_left hl)
  · intro x
    exact keep _ (Or.inr (mem_range_self x)) x
      ((pointwise P b hb (fun D y hy ↦ (hc D y hy).2) x).mono_left hl)
  · exact hP.1.subset
  · intro D
    simp [hprod D]

/-- The centre of an abelian incidence group is infinite when the group is. -/
public theorem infinite_center_of_comm (M : Model) (comm : ∀ x y : M.G, x * y = y * x) :
    Infinite (Subgroup.center M.G) :=
  Infinite.of_injective
    (fun y : M.G ↦ (⟨y, Subgroup.mem_center_iff.mpr fun x ↦ comm x y⟩ : Subgroup.center M.G))
    (fun _ _ h ↦ congrArg Subtype.val h)

/-- The centre of a product of a group with an infinite abelian group is infinite. -/
public theorem infinite_center_prod (H K : Type) [Group H] [CommGroup K] [Infinite K] :
    Infinite (Subgroup.center (H × K)) := by
  have central (x : K) : ((1 : H), x) ∈ Subgroup.center (H × K) := by
    apply Subgroup.mem_center_iff.mpr
    rintro ⟨a, b⟩
    exact Prod.ext ((mul_one a).trans (one_mul a).symm) (mul_comm b x)
  exact Infinite.of_injective
    (fun x : K ↦ (⟨(1, x), central x⟩ : Subgroup.center (H × K)))
    (fun _ _ h ↦ congrArg Prod.snd (congrArg Subtype.val h))

/-- The centre of the group of the cyclic incidence model is infinite. -/
public instance : Infinite (Subgroup.center Incidence.cyclic.G) :=
  infinite_center_of_comm Incidence.cyclic Incidence.cyclic_comm

/-- The centre of the group of the ternary incidence model is infinite. -/
public instance : Infinite (Subgroup.center Incidence.ternary.G) :=
  infinite_center_of_comm Incidence.ternary Incidence.ternary_comm

/-- The centre of the group of the mixed incidence model is infinite. -/
public instance : Infinite (Subgroup.center Incidence.mixed.G) := by
  have : Infinite (Multiplicative ℤ) := Incidence.cyclic.infinite
  exact infinite_center_prod Incidence.D (Multiplicative ℤ)

/-- The centre of the group of the periodic incidence model is infinite. -/
public instance : Infinite (Subgroup.center Incidence.periodic.G) := by
  have : Infinite (Incidence.V 2) := Incidence.boolean.infinite
  exact infinite_center_prod Incidence.D (Incidence.V 2)

end TopologyByExample.Spaces.ContactGraph

end _Consolidated_002

-- Source: TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
section _Consolidated_003

/-!
# A convergent sequence of non-Hausdorff compact spaces

In this file we study `OnePoint (OnePoint SequentialFan × ℕ)`: countably many copies
`Y × {k}` of the one-point compactification `Y` of the sequential fan, with one further point `∞`
whose neighbourhoods contain all copies from some index on. That is, it is the one-point
compactification of `Y × ℕ`: a compact subset of `Y × ℕ` lies in finitely many copies, so the sets
`{∞} ∪ Y × {k | n ≤ k}` form a neighbourhood base at `∞`.

The space is compact, countable and T₁. It is scattered, since `Y` is. It is semiregular: each copy
`Y × {k}` is clopen and homeomorphic to the semiregular space `Y`, and the basic neighbourhoods of
`∞` are clopen. It is not first countable, as `Y` is not (at the vertex of the fan). Its points
`(v, k)`, `v` the vertex, are infinitely many points that are not isolated; the one-point
compactification of the sequential fan has only two, so the two spaces are not homeomorphic.

## Main statements

* `TopologyByExample.ConvergingSequenceNonHausdorff.hasBasis_nhds_infty`: the neighbourhoods of the
  point at infinity.
* `TopologyByExample.ConvergingSequenceNonHausdorff.countable`,
  `TopologyByExample.ConvergingSequenceNonHausdorff.t1Space`,
  `TopologyByExample.ConvergingSequenceNonHausdorff.scatteredSpace`,
  `TopologyByExample.ConvergingSequenceNonHausdorff.semiregularSpace`,
  `TopologyByExample.ConvergingSequenceNonHausdorff.not_firstCountableTopology`: the values of the
  space.
* `TopologyByExample.ConvergingSequenceNonHausdorff.isEmpty_homeomorph_opcSequentialFan`: the space
  is not homeomorphic to the one-point compactification of the sequential fan.

## Tags

one-point compactification, sequential fan, convergent sequence, not Hausdorff, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace ConvergingSequenceNonHausdorff

/-- The one-point compactification of the sequential fan is countable. -/
instance : Countable (OnePoint SequentialFan) := countable_onePoint_iff.2 inferInstance

/-- The one-point compactification of the sequential fan is scattered. -/
instance : ScatteredSpace (OnePoint SequentialFan) := inferInstance

/-- The product of the one-point compactification of the sequential fan with `ℕ` is scattered. -/
instance : ScatteredSpace (OnePoint SequentialFan × ℕ) :=
  scatteredSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩

/-- The space is countable. -/
theorem countable : Countable (OnePoint (OnePoint SequentialFan × ℕ)) :=
  countable_onePoint_iff.2 inferInstance

/-- The space is T₁. -/
theorem t1Space : T1Space (OnePoint (OnePoint SequentialFan × ℕ)) := inferInstance

/-- The space is scattered. -/
theorem scatteredSpace : ScatteredSpace (OnePoint (OnePoint SequentialFan × ℕ)) := inferInstance

/-- The basic neighbourhood of the point at infinity: the point at infinity and the copies
`Y × {k}` with `n ≤ k`, written as the complement of the first `n` copies. -/
def tail (n : ℕ) : Set (OnePoint (OnePoint SequentialFan × ℕ)) :=
  ((↑) '' (univ ×ˢ Iio n : Set (OnePoint SequentialFan × ℕ)))ᶜ

/-- The point at infinity lies in each basic neighbourhood. -/
@[simp] theorem infty_mem_tail (n : ℕ) : ∞ ∈ tail n := infty_notMem_image_coe

/-- A point of the `k`-th copy lies in `tail n` exactly when `n ≤ k`. -/
@[simp] theorem coe_mem_tail {n : ℕ} {y : OnePoint SequentialFan} {k : ℕ} :
    (((y, k) : OnePoint SequentialFan × ℕ) : OnePoint (OnePoint SequentialFan × ℕ)) ∈ tail n ↔
      n ≤ k := by
  simp [tail, coe_injective.eq_iff]

/-- The first `n` copies form a closed compact set. -/
theorem isClosed_isCompact_initial (n : ℕ) :
    IsClosed (univ ×ˢ Iio n : Set (OnePoint SequentialFan × ℕ)) ∧
      IsCompact (univ ×ˢ Iio n : Set (OnePoint SequentialFan × ℕ)) :=
  ⟨isClosed_univ.prod (isClosed_discrete _), isCompact_univ.prod (finite_Iio n).isCompact⟩

/-- The basic neighbourhoods of the point at infinity are clopen. -/
theorem isClopen_tail (n : ℕ) : IsClopen (tail n) :=
  ⟨isClosed_compl_iff.2 (isOpen_image_coe.2 ((isOpen_univ.prod (isOpen_discrete _)))),
    isOpen_compl_image_coe.2 (isClosed_isCompact_initial n)⟩

/-- A compact subset of `Y × ℕ` lies in finitely many copies. -/
theorem exists_subset_initial {K : Set (OnePoint SequentialFan × ℕ)} (hK : IsCompact K) :
    ∃ n, K ⊆ univ ×ˢ Iio n := by
  obtain ⟨b, hb⟩ := ((hK.image continuous_snd).finite_of_discrete).bddAbove
  exact ⟨b + 1, fun x hx ↦ ⟨mem_univ _, Nat.lt_succ_of_le (hb ⟨x, hx, rfl⟩)⟩⟩

/-- **The convergent sequence.** The sets `{∞} ∪ Y × {k | n ≤ k}` form a neighbourhood base at the
point at infinity. -/
theorem hasBasis_nhds_infty :
    (𝓝 (∞ : OnePoint (OnePoint SequentialFan × ℕ))).HasBasis (fun _ ↦ True) tail := by
  refine OnePoint.hasBasis_nhds_infty.to_hasBasis (fun s ⟨_, hs⟩ ↦ ?_) fun n _ ↦
    ⟨_, isClosed_isCompact_initial n, fun z hz ↦ ?_⟩
  · obtain ⟨n, hn⟩ := exists_subset_initial hs
    refine ⟨n, trivial, fun z hz ↦ ?_⟩
    induction z using OnePoint.rec with
    | infty => exact Or.inr rfl
    | coe x => exact Or.inl ⟨x, fun h ↦ hz ⟨x, hn h, rfl⟩, rfl⟩
  · rcases hz with ⟨x, hx, rfl⟩ | hz
    · rintro ⟨x', hx', hxx'⟩
      exact hx (coe_injective hxx' ▸ hx')
    · exact hz ▸ infty_mem_tail n

/-- The inclusion of the `k`-th copy of `Y`. -/
def incl (k : ℕ) (y : OnePoint SequentialFan) : OnePoint (OnePoint SequentialFan × ℕ) :=
  ((y, k) : OnePoint SequentialFan × ℕ)

/-- The inclusion of a copy is continuous. -/
theorem continuous_incl (k : ℕ) : Continuous (incl k) :=
  continuous_coe.comp (continuous_id.prodMk continuous_const)

/-- The inclusion of a copy is injective. -/
theorem incl_injective (k : ℕ) : Function.Injective (incl k) := fun _ _ h ↦
  congrArg Prod.fst (coe_injective h)

/-- The inclusion of a copy is an open map. -/
theorem isOpenMap_incl (k : ℕ) : IsOpenMap (incl k) := by
  intro U hU
  have : incl k '' U = (↑) '' (U ×ˢ {k}) := by
    ext z
    simp [incl, eq_comm]
  rw [this]
  exact isOpen_image_coe.2 (hU.prod (isOpen_discrete _))

/-- The `k`-th copy is closed. -/
theorem isClosed_range_incl (k : ℕ) : IsClosed (range (incl k)) := by
  have : range (incl k) = (↑) '' (univ ×ˢ {k} : Set (OnePoint SequentialFan × ℕ)) := by
    ext z
    simp [incl, eq_comm]
  rw [this]
  exact isClosed_image_coe.2 ⟨isClosed_univ.prod isClosed_singleton,
    isCompact_univ.prod isCompact_singleton⟩

/-- The image of a regular open set of `Y` in a copy is regular open. -/
theorem isRegularOpen_image_incl (k : ℕ) {R : Set (OnePoint SequentialFan)}
    (hR : IsRegularOpen R) : IsRegularOpen (incl k '' R) := by
  refine (interior_maximal ?_ ?_).antisymm' ?_
  · exact subset_closure
  · exact isOpenMap_incl k _ hR.isOpen
  · intro z hz
    obtain ⟨O, hOC, hO, hzO⟩ := mem_interior.1 hz
    have hsub : closure (incl k '' R) ⊆ range (incl k) :=
      closure_minimal (image_subset_range _ _) (isClosed_range_incl k)
    obtain ⟨y, rfl⟩ := hsub (hOC hzO)
    refine ⟨y, ?_, rfl⟩
    rw [← hR]
    refine mem_interior.2 ⟨incl k ⁻¹' O, fun y' hy' ↦ ?_, hO.preimage (continuous_incl k), hzO⟩
    have := (isOpenMap_incl k).preimage_closure_subset_closure_preimage (hOC hy')
    rwa [(incl_injective k).preimage_image] at this

/-- The space is semiregular: the images in the copies of the regular open sets of the semiregular
space `Y`, and the clopen basic neighbourhoods of the point at infinity, are regular open and form a
base. -/
theorem semiregularSpace : SemiregularSpace (OnePoint (OnePoint SequentialFan × ℕ)) := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.isOpen) ?_
  intro z u hz hu
  induction z using OnePoint.rec with
  | infty =>
    obtain ⟨n, -, hn⟩ := hasBasis_nhds_infty.mem_iff.1 (hu.mem_nhds hz)
    exact ⟨tail n, IsClopen.isRegularOpen (isClopen_tail n), infty_mem_tail n, hn⟩
  | coe x =>
    obtain ⟨y, k⟩ := x
    have hY := (semiregularSpace_iff_isRegularOpen.1 OpcSequentialFan.semiregularSpace)
    obtain ⟨R, hR, hyR, hRu⟩ := hY.isOpen_iff.1 (hu.preimage (continuous_incl k)) y hz
    exact ⟨incl k '' R, isRegularOpen_image_incl k hR, ⟨y, hyR, rfl⟩,
      image_subset_iff.2 hRu⟩

/-- The space is not first countable: the one-point compactification of the sequential fan is not,
and it embeds as each copy. -/
theorem not_firstCountableTopology :
    ¬FirstCountableTopology (OnePoint (OnePoint SequentialFan × ℕ)) := fun _ ↦ by
  have : FirstCountableTopology (OnePoint SequentialFan × ℕ) := firstCountableTopology_of_onePoint
  have : FirstCountableTopology (OnePoint SequentialFan) :=
    (isEmbedding_prodMkLeft (X := OnePoint SequentialFan) 0).isInducing.firstCountableTopology
  have : FirstCountableTopology SequentialFan := firstCountableTopology_of_onePoint
  exact SequentialFan.not_firstCountableTopology this

/-- The vertex of the fan in the `k`-th copy is not isolated. -/
theorem not_isOpen_singleton_vertex (k : ℕ) :
    ¬IsOpen {incl k ((SequentialFan.vertex : SequentialFan) : OnePoint SequentialFan)} := by
  intro h
  have h' := h.preimage ((continuous_incl k).comp continuous_coe)
  have : (incl k ∘ OnePoint.some) ⁻¹'
      {incl k ((SequentialFan.vertex : SequentialFan) : OnePoint SequentialFan)} =
      {SequentialFan.vertex} := by
    ext s
    simp [(incl_injective k).eq_iff, coe_injective.eq_iff]
  rw [this] at h'
  exact SequentialFan.not_isOpen_singleton_vertex h'

/-- In the one-point compactification of the sequential fan every point other than the point at
infinity and the vertex is isolated. -/
theorem opcSequentialFan_eq_of_not_isOpen {z : OnePoint SequentialFan} (hz : ¬IsOpen {z}) :
    z = ∞ ∨ z = ((SequentialFan.vertex : SequentialFan) : OnePoint SequentialFan) := by
  induction z using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe s =>
    refine Or.inr (congrArg _ ?_)
    by_contra hs
    refine hz ?_
    rw [← image_singleton]
    exact isOpen_image_coe.2 (SequentialFan.isOpen_singleton_of_ne hs)

/-- **Not the one-point compactification of the sequential fan.** The space is not homeomorphic to
the one-point compactification of the sequential fan: it has infinitely many points that are not
isolated, the vertices of the copies, while that space has only two. -/
theorem isEmpty_homeomorph_opcSequentialFan :
    IsEmpty (OnePoint (OnePoint SequentialFan × ℕ) ≃ₜ OnePoint SequentialFan) := by
  refine ⟨fun h ↦ ?_⟩
  set v : ℕ → OnePoint (OnePoint SequentialFan × ℕ) :=
    fun k ↦ incl k ((SequentialFan.vertex : SequentialFan) : OnePoint SequentialFan)
  have hv : Function.Injective v := fun k l hkl ↦ congrArg Prod.snd (coe_injective hkl)
  have hsub : range (h ∘ v) ⊆
      {∞, ((SequentialFan.vertex : SequentialFan) : OnePoint SequentialFan)} := by
    rintro _ ⟨k, rfl⟩
    refine opcSequentialFan_eq_of_not_isOpen fun ho ↦ not_isOpen_singleton_vertex k ?_
    have := ho.preimage h.continuous
    have hpre : h ⁻¹' {(h ∘ v) k} = {v k} := by
      ext z
      simp [h.injective.eq_iff]
    rwa [hpre] at this
  exact infinite_range_of_injective (h.injective.comp hv) ((toFinite _).subset hsub)

end ConvergingSequenceNonHausdorff

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.CountableClosureRefinement
section _Consolidated_004

/-!
# Refinements of the real line by deleting convergent sequences

Given an injective map `f : W → ℝ` and a relation `r` on `W`, the space `Refined f r` carries the
topology in which a set `U` is open when every `x ∈ U` has a neighbourhood of the form
`{y | dist (f y) (f x) < ε, f y ∉ S, r y x}` inside `U`, where `f x ∉ S` and `closure S` is
countable. Ranges of convergent sequences (without their limits) are such sets `S`, so the space
is sequentially discrete; it is finer than the topology pulled back from `ℝ`, so it is
anticompact. If moreover each set `{x | ¬ r d x}` is countable, the space is hereditarily
separable: in a subset `A`, the points of `A` having a neighbourhood meeting `A` in a countable
set are countably many, and outside them every neighbourhood meets `A` in uncountably many points,
so that deleting a set with countable closure leaves points of any countable set dense in `A` for
the topology of `ℝ`.

The declarations are in the namespace `TopologyByExample.CountableClosureRefinement`. It also
defines the refined real line `RefinedReal` and the refined `ω₁`, `RefinedOmegaOne`, in which every
neighbourhood of `α` may be restricted to ordinals `β ≤ α`; the initial segments then show that the
refined `ω₁` is not Lindelöf. Split into the levels `ℚ + (k + 1)√2` and the rest, the refined line
`LevelledLine`, whose neighbourhoods of `x` may be restricted to points of level at most that of
`x`, is not countably metacompact. Finally `RefinedReal` is countable dense homogeneous, since
homeomorphisms of the real line preserve the sets of countable closure, and it is not paracompact,
since it is Hausdorff but not normal.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.CountableClosureRefinement

/-- The underlying type `W`, to be given the refined topology determined by `f` and `r`. -/
@[nolint unusedArguments]
def Refined {W : Type} (_f : W → ℝ) (_r : W → W → Prop) : Type := W

namespace Refined

variable {W : Type} {f : W → ℝ} {r : W → W → Prop}

/-- The refined topology. -/
instance : TopologicalSpace (Refined f r) where
  IsOpen U := ∀ x ∈ U, ∃ ε > 0, ∃ S : Set ℝ, f x ∉ S ∧ (closure S).Countable ∧
    ∀ y, dist (f y) (f x) < ε → f y ∉ S → r y x → y ∈ U
  isOpen_univ x _ := ⟨1, one_pos, ∅, notMem_empty _, by simp, fun y _ _ _ ↦ mem_univ y⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨ε, hε, S, hxS, hS, hSU⟩ := hU x hx.1
    obtain ⟨δ, hδ, T, hxT, hT, hTV⟩ := hV x hx.2
    refine ⟨min ε δ, lt_min hε hδ, S ∪ T, fun h ↦ h.elim hxS hxT, ?_, fun y hy hyST hyr ↦
      ⟨hSU y (hy.trans_le (min_le_left _ _)) (fun h ↦ hyST (Or.inl h)) hyr,
        hTV y (hy.trans_le (min_le_right _ _)) (fun h ↦ hyST (Or.inr h)) hyr⟩⟩
    rw [closure_union]
    exact hS.union hT
  isOpen_sUnion 𝒰 h𝒰 x hx := by
    obtain ⟨U, hU𝒰, hxU⟩ := mem_sUnion.1 hx
    obtain ⟨ε, hε, S, hxS, hS, hSU⟩ := h𝒰 U hU𝒰 x hxU
    exact ⟨ε, hε, S, hxS, hS, fun y h1 h2 h3 ↦ mem_sUnion_of_mem (hSU y h1 h2 h3) hU𝒰⟩

/-- The defining description of the open sets. -/
theorem isOpenIff {U : Set (Refined f r)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ ε > 0, ∃ S : Set ℝ, f x ∉ S ∧ (closure S).Countable ∧
      ∀ y, dist (f y) (f x) < ε → f y ∉ S → r y x → y ∈ U :=
  Iff.rfl

/-- The map `f` is continuous for the refined topology. -/
theorem continuousF : Continuous (fun x : Refined f r ↦ f x) := by
  refine continuous_def.2 fun V hV x hx ↦ ?_
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV (f x) hx
  exact ⟨ε, hε, ∅, notMem_empty _, by simp, fun y hy _ _ ↦ hball hy⟩

/-- Deleting the preimage of a set with countable closure gives an open set. -/
theorem isOpenDelete {S : Set ℝ} (hS : (closure S).Countable) :
    IsOpen {y : Refined f r | f y ∉ S} :=
  fun _ hy ↦ ⟨1, one_pos, S, hy, hS, fun _ _ h _ ↦ h⟩

/-- The refined space is sequentially discrete. -/
theorem sequentiallyDiscreteSpace (hf : Injective f) :
    SequentiallyDiscreteSpace (Refined f r) := by
  refine ⟨fun u x hu ↦ ?_⟩
  have hv : Tendsto (fun n ↦ f (u n)) atTop (𝓝 (f x)) :=
    (continuousF.tendsto x).comp hu
  set S : Set ℝ := range (fun n ↦ f (u n)) \ {f x} with hSdef
  have hS : (closure S).Countable := by
    refine ((countable_range fun n ↦ f (u n)).insert (f x)).mono ?_
    exact (closure_mono sdiff_subset).trans
      (hv.isCompact_insert_range.isClosed.closure_subset_iff.2 (subset_insert _ _))
  filter_upwards [hu ((isOpenDelete (r := r) hS).mem_nhds (by simp [hSdef]))] with n hn
  apply hf
  by_contra hne
  exact hn ⟨mem_range_self n, hne⟩

/-- The refined space is anticompact. -/
theorem anticompactSpace (hf : Injective f) : AnticompactSpace (Refined f r) := by
  have hsd := sequentiallyDiscreteSpace (r := r) hf
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  let e := Set.Infinite.natEmbedding K hinf
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  let g : K → ℝ := fun k ↦ f k.val
  have hg : Continuous g := continuousF.comp continuous_subtypeVal
  have hginj : Injective g := fun a b h ↦ Subtype.val_injective (hf h)
  have hemb := hg.isClosedEmbedding hginj
  obtain ⟨p, ⟨k, hk, rfl⟩, φ, hφ, hlim⟩ := (hK.image (continuousF (r := r))).tendsto_subseq
    (x := fun n ↦ f (e n).val) fun n ↦ mem_image_of_mem _ (e n).property
  have hlimK : Tendsto (fun n ↦ e (φ n)) atTop (𝓝 (⟨k, hk⟩ : K)) :=
    hemb.isInducing.tendsto_nhds_iff.2 hlim
  have hev := hsd.eventually_eq_of_tendsto _ _ ((continuous_subtypeVal.tendsto _).comp hlimK)
  obtain ⟨N, hN⟩ := eventually_atTop.1 hev
  have h1 := hN N le_rfl
  have h2 := hN (N + 1) (Nat.le_succ N)
  simp only [comp_apply] at h1 h2
  have := hφ.injective (e.injective (Subtype.val_injective (h1.trans h2.symm)))
  omega

/-- The refined space is hereditarily separable when each set `{x | ¬ r d x}` is countable. -/
theorem hereditarilySeparableSpace (hf : Injective f) (hr : ∀ d, {x | ¬ r d x}.Countable) :
    HereditarilySeparableSpace (Refined f r) := by
  refine ⟨fun A ↦ ?_⟩
  suffices h : ∃ D ⊆ A, D.Countable ∧ A ⊆ closure D by
    obtain ⟨D, hDA, hD, hAD⟩ := h
    refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, Subtype.dense_iff.2 ?_⟩⟩
    rwa [Subtype.image_preimage_coe, inter_eq_right.2 hDA]
  set B := countableBasis ℝ
  have hB := isBasis_countableBasis ℝ
  set A₀ : Set (Refined f r) := {a ∈ A | ∃ b ∈ B, f a ∈ b ∧ (A ∩ f ⁻¹' b).Countable}
  have hA₀ : A₀.Countable := by
    refine ((countable_countableBasis ℝ).mono (sep_subset B fun b ↦ (A ∩ f ⁻¹' b).Countable)
      |>.biUnion fun b hb ↦ hb.2).mono ?_
    rintro a ⟨haA, b, hbB, hab, hbc⟩
    exact mem_biUnion ⟨hbB, hbc⟩ ⟨haA, hab⟩
  obtain ⟨D', hD', hD'A, hAD'⟩ := exists_countable_dense_subset (f '' A)
  set D₀ : Set (Refined f r) := A₀ ∪ (A ∩ f ⁻¹' D')
  have hD₀ : D₀.Countable := hA₀.union ((hD'.preimage hf).mono inter_subset_right)
  set E : Set (Refined f r) := A ∩ ⋃ d ∈ D₀, {x | ¬ r d x}
  have hE : E.Countable := (hD₀.biUnion fun d _ ↦ hr d).mono inter_subset_right
  refine ⟨D₀ ∪ E, union_subset (union_subset (sep_subset _ _) inter_subset_left)
    inter_subset_left, hD₀.union hE, fun a haA ↦ mem_closure_iff.2 fun O hO haO ↦ ?_⟩
  by_cases haD : a ∈ D₀ ∪ E
  · exact ⟨a, haO, haD⟩
  obtain ⟨ε, hε, S, -, hS, hSO⟩ := hO a haO
  have hunc : ¬ (A ∩ f ⁻¹' Metric.ball (f a) ε).Countable := by
    intro hc
    obtain ⟨b, hbB, hab, hbball⟩ :=
      hB.exists_subset_of_mem_open (Metric.mem_ball_self hε) Metric.isOpen_ball
    exact haD (Or.inl (Or.inl ⟨haA, b, hbB, hab,
      hc.mono (inter_subset_inter_right _ (preimage_mono hbball))⟩))
  obtain ⟨b', ⟨hb'A, hb'ball⟩, hb'S⟩ : ((A ∩ f ⁻¹' Metric.ball (f a) ε) \
      f ⁻¹' closure S).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    exact hunc ((hS.preimage hf).mono hemp)
  obtain ⟨z, ⟨hzball, hzS⟩, hzD'⟩ := mem_closure_iff.1 (hAD' (mem_image_of_mem f hb'A))
    (Metric.ball (f a) ε ∩ (closure S)ᶜ) (Metric.isOpen_ball.inter isClosed_closure.isOpen_compl)
    ⟨hb'ball, hb'S⟩
  obtain ⟨d, hdA, rfl⟩ := hD'A hzD'
  have hdD₀ : d ∈ D₀ := Or.inr ⟨hdA, hzD'⟩
  have hrd : r d a := by
    by_contra hrd
    exact haD (Or.inr ⟨haA, mem_biUnion hdD₀ hrd⟩)
  exact ⟨d, hSO d hzball (fun h ↦ hzS (subset_closure h)) hrd, Or.inl hdD₀⟩

end Refined

/-- The refined real line. -/
abbrev RefinedReal : Type := Refined (id : ℝ → ℝ) fun _ _ ↦ True

/-- An injection of the countable ordinals into the reals. -/
theorem existsOmegaOneEmbedding : Nonempty (OmegaOne ↪ ℝ) := by
  rw [← Cardinal.le_def]
  change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType ≤ _
  rw [Cardinal.mk_toType, Ordinal.card_omega, Cardinal.mk_real]
  exact Cardinal.aleph_one_le_continuum

/-- A fixed injection of the countable ordinals into the reals. -/
noncomputable def omegaOneEmbedding : OmegaOne ↪ ℝ := existsOmegaOneEmbedding.some

/-- The refined `ω₁`. -/
abbrev RefinedOmegaOne : Type := Refined (omegaOneEmbedding : OmegaOne → ℝ) (· ≤ ·)

/-- The refined `ω₁` is not Lindelöf. -/
theorem refinedOmegaOneNotLindelof : ¬ LindelofSpace RefinedOmegaOne := by
  intro h
  have hopen : ∀ a : OmegaOne, IsOpen {x : RefinedOmegaOne | @LE.le OmegaOne _ x a} := fun a x hx ↦
    ⟨1, one_pos, ∅, notMem_empty _, by simp, fun y _ _ hyx ↦ le_trans hyx hx⟩
  obtain ⟨t, ht, hcover⟩ := (isLindelof_univ (X := RefinedOmegaOne)).elim_countable_subcover
    (fun a : OmegaOne ↦ {x : RefinedOmegaOne | @LE.le OmegaOne _ x a}) hopen
    fun x _ ↦ mem_iUnion.2 ⟨x, le_refl (α := OmegaOne) x⟩
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable ht
  obtain ⟨c, hc⟩ := exists_gt b
  obtain ⟨a, hat, hca⟩ := mem_iUnion₂.1 (hcover (mem_univ (α := RefinedOmegaOne) c))
  exact absurd ((show c ≤ a from hca).trans (hb hat)) (not_le.2 hc)

namespace Refined

variable {W : Type} {f : W → ℝ} {r : W → W → Prop}

/-- A set on which the relation `r` always holds contains a countable set dense in it. -/
theorem existsCountableDense (hf : Injective f) (B : Set (Refined f r))
    (hB : ∀ x ∈ B, ∀ y ∈ B, r y x) : ∃ D ⊆ B, D.Countable ∧ B ⊆ closure D := by
  set Bs := countableBasis ℝ
  have hBs := isBasis_countableBasis ℝ
  set A₀ : Set (Refined f r) := {a ∈ B | ∃ b ∈ Bs, f a ∈ b ∧ (B ∩ f ⁻¹' b).Countable}
  have hA₀ : A₀.Countable := by
    refine ((countable_countableBasis ℝ).mono (sep_subset Bs fun b ↦ (B ∩ f ⁻¹' b).Countable)
      |>.biUnion fun b hb ↦ hb.2).mono ?_
    rintro a ⟨haB, b, hbB, hab, hbc⟩
    exact mem_biUnion ⟨hbB, hbc⟩ ⟨haB, hab⟩
  obtain ⟨D', hD', hD'B, hBD'⟩ := exists_countable_dense_subset (f '' B)
  refine ⟨A₀ ∪ (B ∩ f ⁻¹' D'), union_subset (sep_subset _ _) inter_subset_left,
    hA₀.union ((hD'.preimage hf).mono inter_subset_right), fun a haB ↦
      mem_closure_iff.2 fun O hO haO ↦ ?_⟩
  by_cases haD : a ∈ A₀
  · exact ⟨a, haO, Or.inl haD⟩
  obtain ⟨ε, hε, S, -, hS, hSO⟩ := hO a haO
  have hunc : ¬ (B ∩ f ⁻¹' Metric.ball (f a) ε).Countable := by
    intro hc
    obtain ⟨b, hbB, hab, hbball⟩ :=
      hBs.exists_subset_of_mem_open (Metric.mem_ball_self hε) Metric.isOpen_ball
    exact haD ⟨haB, b, hbB, hab, hc.mono (inter_subset_inter_right _ (preimage_mono hbball))⟩
  obtain ⟨b', ⟨hb'B, hb'ball⟩, hb'S⟩ : ((B ∩ f ⁻¹' Metric.ball (f a) ε) \
      f ⁻¹' closure S).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    exact hunc ((hS.preimage hf).mono hemp)
  obtain ⟨z, ⟨hzball, hzS⟩, hzD'⟩ := mem_closure_iff.1 (hBD' (mem_image_of_mem f hb'B))
    (Metric.ball (f a) ε ∩ (closure S)ᶜ) (Metric.isOpen_ball.inter isClosed_closure.isOpen_compl)
    ⟨hb'ball, hb'S⟩
  obtain ⟨d, hdB, rfl⟩ := hD'B hzD'
  exact ⟨d, hSO d hzball (fun h ↦ hzS (subset_closure h)) (hB a haB d hdB), Or.inr ⟨hdB, hzD'⟩⟩

/-- The refined space is hereditarily separable when it is the union of countably many pieces
on each of which the relation `r` always holds. -/
theorem hereditarilySeparableSpaceOfPieces (hf : Injective f) (piece : W → ℕ)
    (hpiece : ∀ x y, piece y = piece x → r y x) : HereditarilySeparableSpace (Refined f r) := by
  refine ⟨fun A ↦ ?_⟩
  have hk : ∀ k : ℕ, ∃ D ⊆ A ∩ {x | piece x = k}, D.Countable ∧
      A ∩ {x | piece x = k} ⊆ closure D := fun k ↦
    existsCountableDense hf _ fun x hx y hy ↦ hpiece x y (hy.2.trans hx.2.symm)
  choose D hDA hD hAD using hk
  refine ⟨⟨Subtype.val ⁻¹' ⋃ k, D k, (countable_iUnion hD).preimage Subtype.val_injective,
    Subtype.dense_iff.2 ?_⟩⟩
  rw [Subtype.image_preimage_coe, inter_eq_right.2 (iUnion_subset fun k ↦ (hDA k).trans
    inter_subset_left)]
  intro a ha
  exact closure_mono (subset_iUnion D (piece a)) (hAD (piece a) ⟨ha, rfl⟩)

end Refined

/-- The point `x` lies in the level `k + 1`: `x ∈ ℚ + (k + 1) √2`. -/
def InLevel (k : ℕ) (x : ℝ) : Prop := ∃ q : ℚ, x = q + (k + 1) * √2

/-- A real number lies in at most one positive level. -/
theorem inLevelUnique {j k : ℕ} {x : ℝ} (hj : InLevel j x) (hk : InLevel k x) : j = k := by
  obtain ⟨q, rfl⟩ := hj
  obtain ⟨q', hq'⟩ := hk
  by_contra hjk
  have hirr : Irrational (((j : ℤ) - k : ℤ) * √2) :=
    irrational_sqrt_two.intCast_mul (sub_ne_zero.2 (by exact_mod_cast hjk))
  apply hirr.ne_rat (q' - q)
  push_cast
  linarith

open Classical in
/-- The level of a real number. -/
noncomputable def level (x : ℝ) : ℕ :=
  if h : ∃ k, InLevel k x then Nat.find h + 1 else 0

/-- The level of a point of `ℚ + (k + 1) √2` is `k + 1`. -/
theorem levelOfInLevel {k : ℕ} {x : ℝ} (h : InLevel k x) : level x = k + 1 := by
  classical
  have hex : ∃ k, InLevel k x := ⟨k, h⟩
  simp only [level, hex, ↓reduceDIte]
  congr 1
  exact inLevelUnique (Nat.find_spec hex) h

/-- A point of level `k + 1` lies in `ℚ + (k + 1) √2`. -/
theorem inLevelOfLevel {k : ℕ} {x : ℝ} (h : level x = k + 1) : InLevel k x := by
  classical
  by_cases hex : ∃ k, InLevel k x
  · obtain ⟨j, hj⟩ := hex
    rw [levelOfInLevel hj] at h
    exact (Nat.succ_injective h) ▸ hj
  · simp only [level, hex, ↓reduceDIte] at h
    omega

/-- Each positive level is countable. -/
theorem countableInLevel (k : ℕ) : {x | InLevel k x}.Countable :=
  (countable_range fun q : ℚ ↦ (q : ℝ) + (k + 1) * √2).mono <| by
    rintro _ ⟨q, hq⟩
    exact ⟨q, hq.symm⟩

/-- Each positive level is dense. -/
theorem denseInLevel (k : ℕ) : Dense {x | InLevel k x} := by
  have h : DenseRange fun q : ℚ ↦ (q : ℝ) + (k + 1) * √2 :=
    (Homeomorph.addRight ((k + 1 : ℝ) * √2)).surjective.denseRange.comp Rat.denseRange_cast
      (Homeomorph.addRight _).continuous
  refine h.mono ?_
  rintro _ ⟨q, hq⟩
  exact ⟨q, hq.symm⟩

/-- The refined real line with levels. -/
abbrev LevelledLine : Type := Refined (id : ℝ → ℝ) fun y x ↦ level y ≤ level x

/-- The cover by the open sets of points of level at most `n` has no point-finite open
refinement. -/
theorem notCountablyMetacompact : ¬ CountablyMetacompactSpace LevelledLine := by
  rintro ⟨h⟩
  let U : ℕ → Set LevelledLine := fun n ↦ {x | level x ≤ n}
  have hUo : ∀ n, IsOpen (U n) := fun n x hx ↦
    ⟨1, one_pos, ∅, notMem_empty _, by simp, fun y _ _ hyx ↦ le_trans hyx hx⟩
  obtain ⟨V, hVo, hVcov, hpf, href⟩ := h (range U) (countable_range U)
    (fun _ ⟨n, hn⟩ ↦ hn ▸ hUo n) (eq_univ_of_forall fun x ↦
      ⟨U (level x), ⟨_, rfl⟩, show level x ≤ level x from le_rfl⟩)
  have hmem : ∀ x : LevelledLine, ∃ v ∈ V, x ∈ v := fun x ↦ by
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVcov ▸ mem_univ x)
    exact ⟨v, hv, hxv⟩
  choose vx hvxV hxvx using hmem
  have hnb := fun x ↦ hVo (vx x) (hvxV x) x (hxvx x)
  choose ε hε S hxS hS hSv using hnb
  let O : ℕ → Set ℝ := fun n ↦ ⋃ x ∈ {x | InLevel n x}, Metric.ball x (ε x)
  have hOo : ∀ n, IsOpen (O n) := fun n ↦ isOpen_biUnion fun _ _ ↦ Metric.isOpen_ball
  have hOd : ∀ n, Dense (O n) := fun n ↦ (denseInLevel n).mono fun x hx ↦
    mem_biUnion hx (Metric.mem_ball_self (hε x))
  let C : Set ℝ := (⋃ n, ⋃ x ∈ {x | InLevel n x}, closure (S x)) ∪ ⋃ n, {x | InLevel n x}
  have hC : C.Countable := (countable_iUnion fun n ↦ (countableInLevel n).biUnion
    fun x _ ↦ hS x).union (countable_iUnion countableInLevel)
  have : Countable C := hC.to_subtype
  let G : ℕ ⊕ C → Set ℝ := fun i ↦ Sum.elim O (fun c ↦ ({(c : ℝ)}ᶜ : Set ℝ)) i
  have hGd : Dense (⋂ i, G i) := dense_iInter_of_isOpen
    (fun i ↦ by cases i with
      | inl n => exact hOo n
      | inr c => exact isOpen_compl_singleton)
    (fun i ↦ by cases i with
      | inl n => exact hOd n
      | inr c => exact dense_compl_singleton _)
  obtain ⟨z, hz⟩ := hGd.nonempty
  have hzC : z ∉ C := fun hzC ↦ mem_iInter.1 hz (Sum.inr ⟨z, hzC⟩) rfl
  have hz0 : level z = 0 := by
    by_contra h0
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h0
    exact hzC (Or.inr (mem_iUnion.2 ⟨k, inLevelOfLevel hk⟩))
  have hzn : ∀ n, ∃ x, InLevel n x ∧ z ∈ vx x := by
    intro n
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.1 (mem_iInter.1 hz (Sum.inl n))
    refine ⟨x, hx, hSv x z hzx (fun hzS ↦ hzC (Or.inl (mem_iUnion.2 ⟨n,
      mem_biUnion hx (subset_closure hzS)⟩))) ?_⟩
    change level z ≤ level x
    rw [hz0]
    exact Nat.zero_le _
  choose xn hxn hzxn using hzn
  have hfin := hpf z
  have : Finite {v : V | z ∈ (v : Set LevelledLine)} := hfin.to_subtype
  let g : ℕ → {v : V | z ∈ (v : Set LevelledLine)} := fun n ↦ ⟨⟨vx (xn n), hvxV _⟩, hzxn n⟩
  obtain ⟨v, hv⟩ := Finite.exists_infinite_fiber g
  obtain ⟨u, ⟨m, rfl⟩, hvu⟩ := href v.val.val v.val.property
  apply (Set.infinite_coe_iff.1 hv)
  refine (Set.finite_lt_nat (m + 1)).subset fun n hn ↦ ?_
  have hgn : g n = v := hn
  have hxv : xn n ∈ v.val.val := by
    rw [← hgn]
    exact hxvx _
  have hlev : level (xn n) ≤ m := hvu hxv
  rw [levelOfInLevel (hxn n)] at hlev
  change n < m + 1
  omega

namespace RefinedReal

/-- A real number as a point of the refined real line. -/
def ofReal (x : ℝ) : RefinedReal := x

/-- A point of the refined real line as a real number. -/
def toReal (x : RefinedReal) : ℝ := x

/-- A homeomorphism of the real line is continuous for the refined topology. -/
theorem continuousOfHomeomorph (h : ℝ ≃ₜ ℝ) :
    Continuous (fun x : RefinedReal ↦ ofReal (h (toReal x))) := by
  refine continuous_def.2 fun U hU ↦ Refined.isOpenIff.2 fun x hx ↦ ?_
  obtain ⟨ε, hε, S, hxS, hS, hSU⟩ := Refined.isOpenIff.1 hU _ hx
  obtain ⟨δ, hδ, hball⟩ := Metric.continuous_iff.1 h.continuous (toReal x) ε hε
  refine ⟨δ, hδ, h ⁻¹' S, hxS, ?_, fun y hy hyS _ ↦
    hSU (ofReal (h (toReal y))) (hball (toReal y) hy) hyS trivial⟩
  rw [← h.preimage_closure]
  exact hS.preimage h.injective

/-- A homeomorphism of the real line as a homeomorphism of the refined real line. -/
noncomputable def liftHomeomorph (h : ℝ ≃ₜ ℝ) : RefinedReal ≃ₜ RefinedReal where
  toFun x := ofReal (h (toReal x))
  invFun x := ofReal (h.symm (toReal x))
  left_inv x := h.left_inv (toReal x)
  right_inv x := h.right_inv (toReal x)
  continuous_toFun := continuousOfHomeomorph h
  continuous_invFun := continuousOfHomeomorph h.symm

/-- A dense subset of the refined real line is dense in the real line. -/
theorem denseReal {D : Set RefinedReal} (hD : Dense D) : Dense (toReal '' D) :=
  (Function.Surjective.denseRange (f := toReal) fun y ↦ ⟨ofReal y, rfl⟩).dense_image
    Refined.continuousF hD

/-- The refined real line is countable dense homogeneous. -/
theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace RefinedReal := by
  refine ⟨fun D₁ D₂ h1c h1d h2c h2d ↦ ?_⟩
  obtain ⟨h, hh⟩ := PolishSpaces.realLine_countableDenseHomogeneous.out (toReal '' D₁)
    (toReal '' D₂) (h1c.image _) (denseReal h1d) (h2c.image _) (denseReal h2d)
  refine ⟨liftHomeomorph h, ?_⟩
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    have : h (toReal x) ∈ toReal '' D₂ := hh ▸ ⟨toReal x, ⟨x, hx, rfl⟩, rfl⟩
    obtain ⟨z, hz, hzx⟩ := this
    change ofReal (h (toReal x)) ∈ D₂
    rw [← hzx]
    exact hz
  · intro hy
    have : toReal y ∈ h '' (toReal '' D₁) := hh ▸ ⟨y, hy, rfl⟩
    obtain ⟨_, ⟨x, hx, rfl⟩, hxy⟩ := this
    exact ⟨x, hx, hxy⟩

/-- The refined real line is not paracompact. -/
theorem notParacompactSpace : ¬ ParacompactSpace RefinedReal := by
  intro _
  have : T2Space RefinedReal := T2Space.of_injective_continuous (f := toReal)
    (fun _ _ h ↦ h) Refined.continuousF
  set F' : Set ℝ := range fun n : ℕ ↦ 1 / ((n : ℝ) + 1) with hF'
  have hF'c : (closure F').Countable := by
    refine ((countable_range fun n : ℕ ↦ 1 / ((n : ℝ) + 1)).insert (0 : ℝ)).mono ?_
    exact (tendsto_one_div_add_atTop_nhds_zero_nat.isCompact_insert_range).isClosed
      |>.closure_subset_iff.2 (subset_insert _ _)
  have hFc : IsClosed {y : RefinedReal | toReal y ∈ F'} := by
    rw [← isOpen_compl_iff]
    exact Refined.isOpenDelete hF'c
  have hdisj : Disjoint {y : RefinedReal | toReal y ∈ F'} {ofReal 0} := by
    rw [disjoint_singleton_right]
    rintro ⟨n, hn⟩
    have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    exact this.ne' hn
  obtain ⟨U, V, hU, hV, hFU, h0V, hUV⟩ := NormalSpace.normal _ _ hFc isClosed_singleton hdisj
  obtain ⟨ε, hε, S, -, hS, hSV⟩ := Refined.isOpenIff.1 hV (ofReal 0) (h0V rfl)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  set p : ℝ := 1 / ((n : ℝ) + 1)
  have hpU : ofReal p ∈ U := hFU ⟨n, rfl⟩
  obtain ⟨δ, hδ, S', -, hS', hS'U⟩ := Refined.isOpenIff.1 hU (ofReal p) hpU
  have hp0 : 0 < p := by positivity
  have hWo : IsOpen (Metric.ball (0 : ℝ) ε ∩ Metric.ball p δ) :=
    Metric.isOpen_ball.inter Metric.isOpen_ball
  have hpW : p ∈ Metric.ball (0 : ℝ) ε ∩ Metric.ball p δ := by
    refine ⟨?_, Metric.mem_ball_self hδ⟩
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hp0]
    exact hn
  obtain ⟨y, ⟨hy0, hyp⟩, hyC⟩ := ((hS.union hS').dense_compl ℝ).inter_open_nonempty _ hWo
    ⟨p, hpW⟩
  have hyV : ofReal y ∈ V :=
    hSV (ofReal y) hy0 (fun h ↦ hyC (Or.inl (subset_closure h))) trivial
  have hyU : ofReal y ∈ U :=
    hS'U (ofReal y) hyp (fun h ↦ hyC (Or.inr (subset_closure h))) trivial
  exact hUV.ne_of_mem hyU hyV rfl

end RefinedReal

end TopologyByExample.CountableClosureRefinement

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.DisjointCubes
section _Consolidated_005

/-!
# Disjoint union of finite-dimensional cubes and its one-point compactification

This file defines two Polish spaces populating the countable-dimensional non-finite-dimensional
sector (`CountableDimensionalSpace`, containing closed copies of `[0, 1]^n` for every `n`):

* `TopologyByExample.DisjointCubes`: the countable topological disjoint union
  `Σ n : ℕ, (Fin (n + 1) → unitInterval)` of positive-dimensional unit cubes `[0, 1]^{n+1}`.
  It is locally compact, σ-compact, locally path-connected, non-compact, disconnected, has no
  isolated points, is neither homogeneous nor rigid, has no countable dispersion set (hence does
  not embed in `ℝ`), and is countable-dimensional.
* `TopologyByExample.CompactCubes`: the one-point compactification `OnePoint DisjointCubes`.
  It is a compact Polish space that is disconnected, not locally connected, has no isolated
  points, is neither homogeneous nor rigid, has no countable dispersion set, and is
  countable-dimensional.

Both spaces admit closed embeddings of every finite-dimensional cube `Fin (n + 1) → unitInterval`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample

/-- The countable disjoint union of positive-dimensional unit cubes `[0, 1]^{n+1}`. -/
abbrev DisjointCubes : Type := Σ n : ℕ, (Fin (n + 1) → unitInterval)

/-- The one-point compactification of `DisjointCubes`. -/
abbrev CompactCubes : Type := OnePoint DisjointCubes

namespace DisjointCubesConstruction

/-- Inclusion of the `n`-th cube `[0, 1]^{n+1}` into `DisjointCubes`. -/
def cubeMk (n : ℕ) (x : Fin (n + 1) → I) : DisjointCubes := ⟨n, x⟩

/-- Inclusion of the `n`-th cube `[0, 1]^{n+1}` into `CompactCubes`. -/
def compactCubeMk (n : ℕ) (x : Fin (n + 1) → I) : CompactCubes := OnePoint.some ⟨n, x⟩

/-- `cubeMk n` is a closed embedding. -/
private theorem isClosedEmbedding_cubeMk (n : ℕ) : Topology.IsClosedEmbedding (cubeMk n) :=
  @IsClosedEmbedding.sigmaMk ℕ (fun k : ℕ ↦ Fin (k + 1) → I) _ n

/-- `range (cubeMk n)` is open in `DisjointCubes`. -/
private theorem isOpen_range_cubeMk (n : ℕ) : IsOpen (range (cubeMk n)) := by
  refine isOpen_sigma_iff.2 fun k ↦ ?_
  by_cases hk : k = n
  · subst hk
    convert isOpen_univ
    ext x
    simp [cubeMk]
  · convert isOpen_empty
    ext x
    simp only [mem_preimage, mem_range, mem_empty_iff_false, iff_false, cubeMk]
    rintro ⟨y, hy⟩
    exact hk (congrArg Sigma.fst hy).symm

/-- `range (cubeMk n)` is clopen in `DisjointCubes`. -/
private theorem isClopen_range_cubeMk (n : ℕ) : IsClopen (range (cubeMk n)) :=
  ⟨(isClosedEmbedding_cubeMk n).isClosed_range, isOpen_range_cubeMk n⟩

/-- `DisjointCubes` is locally compact. -/
private theorem locallyCompact_disjointCubes : LocallyCompactSpace DisjointCubes := by
  have _ : WeaklyLocallyCompactSpace DisjointCubes := by
    refine ⟨fun ⟨n, x⟩ ↦ ?_⟩
    refine ⟨range (cubeMk n), ?_, (isOpen_range_cubeMk n).mem_nhds ⟨x, rfl⟩⟩
    rw [← image_univ]
    exact isCompact_univ.image (isClosedEmbedding_cubeMk n).continuous
  exact inferInstance

/-! ### Helper lemmas for `[0, 1]^2` avoiding countable sets -/

/-- A piecewise-linear V-path in `[0, 1]^2` from `p` to `q` via `((p 0 + q 0)/2, s)` (when
`p 0 ≠ q 0`). -/
private def vPathX (p q : Fin 2 → I) (s : I) : Path p q where
  toFun t := fun i ↦
    if ht : (t : ℝ) ≤ 1 / 2 then
      if i = 0 then
        ⟨(1 - 2 * (t : ℝ)) * (p 0 : ℝ) + (2 * (t : ℝ)) * (((p 0 : ℝ) + (q 0 : ℝ)) / 2),
          by nlinarith [t.property.1, ht, (p 0).property.1, (q 0).property.1],
          by nlinarith [t.property.1, ht, (p 0).property.2, (q 0).property.2]⟩
      else
        ⟨(1 - 2 * (t : ℝ)) * (p 1 : ℝ) + (2 * (t : ℝ)) * (s : ℝ),
          by nlinarith [t.property.1, ht, (p 1).property.1, s.property.1],
          by nlinarith [t.property.1, ht, (p 1).property.2, s.property.2]⟩
    else
      if i = 0 then
        ⟨(2 - 2 * (t : ℝ)) * (((p 0 : ℝ) + (q 0 : ℝ)) / 2) + (2 * (t : ℝ) - 1) * (q 0 : ℝ),
          by nlinarith [t.property.2, ht, (p 0).property.1, (q 0).property.1],
          by nlinarith [t.property.2, ht, (p 0).property.2, (q 0).property.2]⟩
      else
        ⟨(2 - 2 * (t : ℝ)) * (s : ℝ) + (2 * (t : ℝ) - 1) * (q 1 : ℝ),
          by nlinarith [t.property.2, ht, (q 1).property.1, s.property.1],
          by nlinarith [t.property.2, ht, (q 1).property.2, s.property.2]⟩
  continuous_toFun := by
    rw [continuous_pi_iff]
    intro i
    rw [Topology.IsInducing.subtypeVal.continuous_iff]
    have hcont : Continuous (fun t : I ↦
        if (t : ℝ) ≤ 1 / 2 then
          if i = 0 then
            (1 - 2 * (t : ℝ)) * (p 0 : ℝ) + (2 * (t : ℝ)) * (((p 0 : ℝ) + (q 0 : ℝ)) / 2)
          else
            (1 - 2 * (t : ℝ)) * (p 1 : ℝ) + (2 * (t : ℝ)) * (s : ℝ)
        else
          if i = 0 then
            (2 - 2 * (t : ℝ)) * (((p 0 : ℝ) + (q 0 : ℝ)) / 2) + (2 * (t : ℝ) - 1) * (q 0 : ℝ)
          else
            (2 - 2 * (t : ℝ)) * (s : ℝ) + (2 * (t : ℝ) - 1) * (q 1 : ℝ)) := by
      refine Continuous.if_le ?_ ?_ continuous_subtypeVal continuous_const ?_
      · by_cases hi : i = 0 <;> simp only [hi, ↓reduceIte] <;> fun_prop
      · by_cases hi : i = 0 <;> simp only [hi, ↓reduceIte] <;> fun_prop
      · intro t ht
        by_cases hi : i = 0
        · simp only [hi, ↓reduceIte]; rw [ht]; ring
        · simp only [hi, ↓reduceIte]; rw [ht]; ring
    refine hcont.congr fun t ↦ ?_
    dsimp only [Function.comp_apply]
    by_cases ht : (t : ℝ) ≤ 1 / 2
    · rw [ite_eq_left ht, dite_eq_left ht]
      by_cases hi : i = 0 <;> simp [hi]
    · rw [ite_eq_right ht, dite_eq_right ht]
      by_cases hi : i = 0 <;> simp [hi]
  source' := by
    ext i
    have hle : ((0 : I) : ℝ) ≤ 1 / 2 := by norm_num
    fin_cases i
    · change ((if ht : ((0 : I) : ℝ) ≤ 1 / 2 then _ else _ : I) : ℝ) = (p 0 : ℝ)
      rw [dite_eq_left hle]
      simp
    · change ((if ht : ((0 : I) : ℝ) ≤ 1 / 2 then _ else _ : I) : ℝ) = (p 1 : ℝ)
      rw [dite_eq_left hle]
      simp
  target' := by
    ext i
    have hnle : ¬((1 : I) : ℝ) ≤ 1 / 2 := by norm_num
    fin_cases i
    · change ((if ht : ((1 : I) : ℝ) ≤ 1 / 2 then _ else _ : I) : ℝ) = (q 0 : ℝ)
      rw [dite_eq_right hnle]
      simp
      ring
    · change ((if ht : ((1 : I) : ℝ) ≤ 1 / 2 then _ else _ : I) : ℝ) = (q 1 : ℝ)
      rw [dite_eq_right hnle]
      simp
      ring

/-- Two `vPathX` curves for distinct heights `s₁ ≠ s₂` meet only at their endpoints `p` and `q`
when `p 0 ≠ q 0`. -/
private theorem vPathX_inter_eq {p q : Fin 2 → I} (hpq : p 0 ≠ q 0) {s₁ s₂ : I} (hs : s₁ ≠ s₂)
    {t₁ t₂ : I} (heq : vPathX p q s₁ t₁ = vPathX p q s₂ t₂) :
    vPathX p q s₁ t₁ = p ∨ vPathX p q s₁ t₁ = q := by
  have h0 : ((vPathX p q s₁ t₁ 0 : I) : ℝ) = ((vPathX p q s₂ t₂ 0 : I) : ℝ) :=
    congrArg (fun f : Fin 2 → I ↦ (f 0 : ℝ)) heq
  have h1 : ((vPathX p q s₁ t₁ 1 : I) : ℝ) = ((vPathX p q s₂ t₂ 1 : I) : ℝ) :=
    congrArg (fun f : Fin 2 → I ↦ (f 1 : ℝ)) heq
  have h0_eval : ∀ (s t : I), ((vPathX p q s t 0 : I) : ℝ) =
      (p 0 : ℝ) + (t : ℝ) * ((q 0 : ℝ) - (p 0 : ℝ)) := fun s t ↦ by
    change ((if _ : (t : ℝ) ≤ 1 / 2 then _ else _ : I) : ℝ) = _
    by_cases ht : (t : ℝ) ≤ 1 / 2
    · rw [dite_eq_left ht]; simp only [↓reduceIte]; ring
    · rw [dite_eq_right ht]; simp only [↓reduceIte]; ring
  rw [h0_eval, h0_eval] at h0
  have hpqR : (q 0 : ℝ) - (p 0 : ℝ) ≠ 0 := fun h ↦ hpq (Subtype.ext (by linarith))
  have ht : (t₁ : ℝ) = (t₂ : ℝ) := by
    have : ((t₁ : ℝ) - (t₂ : ℝ)) * ((q 0 : ℝ) - (p 0 : ℝ)) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h
    · linarith
    · exact (hpqR h).elim
  have hsR : (s₁ : ℝ) ≠ (s₂ : ℝ) := fun h ↦ hs (Subtype.ext h)
  by_cases hle : (t₁ : ℝ) ≤ 1 / 2
  · have hle2 : (t₂ : ℝ) ≤ 1 / 2 := ht ▸ hle
    have hv1 : ((vPathX p q s₁ t₁ 1 : I) : ℝ) =
        (1 - 2 * (t₁ : ℝ)) * (p 1 : ℝ) + 2 * (t₁ : ℝ) * (s₁ : ℝ) := by
      change ((if _ : (t₁ : ℝ) ≤ 1 / 2 then _ else _ : I) : ℝ) = _
      rw [dite_eq_left hle]
      simp
    have hv2 : ((vPathX p q s₂ t₂ 1 : I) : ℝ) =
        (1 - 2 * (t₂ : ℝ)) * (p 1 : ℝ) + 2 * (t₂ : ℝ) * (s₂ : ℝ) := by
      change ((if _ : (t₂ : ℝ) ≤ 1 / 2 then _ else _ : I) : ℝ) = _
      rw [dite_eq_left hle2]
      simp
    rw [hv1, hv2, ← ht] at h1
    have ht0 : (t₁ : ℝ) = 0 := by
      have : 2 * (t₁ : ℝ) * ((s₁ : ℝ) - (s₂ : ℝ)) = 0 := by linarith
      rcases mul_eq_zero.1 this with h | h
      · linarith
      · exact (hsR (by linarith)).elim
    left
    have : t₁ = 0 := Subtype.ext ht0
    rw [this, (vPathX p q s₁).source]
  · have hle2 : ¬(t₂ : ℝ) ≤ 1 / 2 := ht ▸ hle
    have hv1 : ((vPathX p q s₁ t₁ 1 : I) : ℝ) =
        (2 - 2 * (t₁ : ℝ)) * (s₁ : ℝ) + (2 * (t₁ : ℝ) - 1) * (q 1 : ℝ) := by
      change ((if _ : (t₁ : ℝ) ≤ 1 / 2 then _ else _ : I) : ℝ) = _
      rw [dite_eq_right hle]
      simp
    have hv2 : ((vPathX p q s₂ t₂ 1 : I) : ℝ) =
        (2 - 2 * (t₂ : ℝ)) * (s₂ : ℝ) + (2 * (t₂ : ℝ) - 1) * (q 1 : ℝ) := by
      change ((if _ : (t₂ : ℝ) ≤ 1 / 2 then _ else _ : I) : ℝ) = _
      rw [dite_eq_right hle2]
      simp
    rw [hv1, hv2, ← ht] at h1
    have ht1 : (t₁ : ℝ) = 1 := by
      have : (2 - 2 * (t₁ : ℝ)) * ((s₁ : ℝ) - (s₂ : ℝ)) = 0 := by linarith
      rcases mul_eq_zero.1 this with h | h
      · linarith
      · exact (hsR (by linarith)).elim
    right
    have : t₁ = 1 := Subtype.ext ht1
    rw [this, (vPathX p q s₁).target]

/-- For any two distinct points `p ≠ q` in `[0, 1]^2` and any countable set `D` avoiding `p` and
`q`, there is a path from `p` to `q` in `[0, 1]^2` disjoint from `D`. -/
private theorem exists_path_disjoint_countable_square {p q : Fin 2 → I} (hpq : p ≠ q)
    {D : Set (Fin 2 → I)} (hDc : D.Countable) (hpD : p ∉ D) (hqD : q ∉ D) :
    ∃ γ : Path p q, Disjoint (range γ) D := by
  have hcase : ∀ (p q : Fin 2 → I), p 0 ≠ q 0 → ∀ (D : Set (Fin 2 → I)),
      D.Countable → p ∉ D → q ∉ D → ∃ γ : Path p q, Disjoint (range γ) D := by
    intro p q h0 D hDc hpD hqD
    let bad : Set I := {s : I | ∃ d ∈ D, d ∈ range (vPathX p q s)}
    have hbad_count : bad.Countable := by
      have hsub : bad ⊆ ⋃ d ∈ D, {s : I | d ∈ range (vPathX p q s)} := by
        rintro s ⟨d, hdD, hd⟩
        exact mem_biUnion hdD hd
      refine (hDc.biUnion fun d hdD ↦ ?_).mono hsub
      refine Set.Subsingleton.countable fun s₁ hs₁ s₂ hs₂ ↦ ?_
      by_contra hne
      obtain ⟨t₁, ht₁⟩ := hs₁
      obtain ⟨t₂, ht₂⟩ := hs₂
      have heq : vPathX p q s₁ t₁ = vPathX p q s₂ t₂ := ht₁.trans ht₂.symm
      rcases vPathX_inter_eq h0 hne heq with hp | hq
      · exact hpD (by rw [← hp, ht₁]; exact hdD)
      · exact hqD (by rw [← hq, ht₁]; exact hdD)
    have hIunc : ¬(univ : Set I).Countable := fun hc ↦
      UnitInterval.not_countable_Ioo (zero_lt_one' I) (hc.mono (subset_univ _))
    have hne : (badᶜ : Set I).Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hempty
      exact hIunc (hempty ▸ hbad_count)
    obtain ⟨s, hs⟩ := hne
    refine ⟨vPathX p q s, Set.disjoint_left.2 fun x hx hxD ↦ hs ⟨x, hxD, hx⟩⟩
  by_cases h0 : p 0 ≠ q 0
  · exact hcase p q h0 D hDc hpD hqD
  · push Not at h0
    have h1 : p 1 ≠ q 1 := fun h1 ↦ hpq (funext fun i ↦ by fin_cases i <;> assumption)
    let swap : (Fin 2 → I) ≃ₜ (Fin 2 → I) :=
      { toFun := fun f i ↦ f (Equiv.swap (0 : Fin 2) 1 i)
        invFun := fun f i ↦ f (Equiv.swap (0 : Fin 2) 1 i)
        left_inv := fun f ↦ funext fun i ↦ by simp
        right_inv := fun f ↦ funext fun i ↦ by simp
        continuous_toFun := continuous_pi fun i ↦ continuous_apply _
        continuous_invFun := continuous_pi fun i ↦ continuous_apply _ }
    have hswap0 : swap p 0 ≠ swap q 0 := by simpa [swap] using h1
    have hD'c : (swap '' D).Countable := hDc.image swap
    have hpD' : swap p ∉ swap '' D := fun ⟨x, hxD, hxp⟩ ↦ hpD (swap.injective hxp ▸ hxD)
    have hqD' : swap q ∉ swap '' D := fun ⟨x, hxD, hxq⟩ ↦ hqD (swap.injective hxq ▸ hxD)
    obtain ⟨γ, hγ⟩ := hcase (swap p) (swap q) hswap0 (swap '' D) hD'c hpD' hqD'
    refine ⟨(γ.map swap.symm.continuous).cast (swap.symm_apply_apply p).symm
      (swap.symm_apply_apply q).symm, Set.disjoint_left.2 ?_⟩
    rintro x ⟨t, rfl⟩ hxD
    have hmem : γ t ∈ swap '' D := by
      refine ⟨_, hxD, ?_⟩
      exact swap.apply_symm_apply _
    exact Set.disjoint_left.1 hγ ⟨t, rfl⟩ hmem

/-- Deleting any countable set from `[0, 1]^2` leaves a connected set. -/
private theorem isPreconnected_compl_countable_square {D : Set (Fin 2 → I)} (hDc : D.Countable) :
    IsPreconnected Dᶜ := by
  intro U V hUo hVo hcov ⟨p, hpD, hpU⟩ ⟨q, hqD, hqV⟩
  by_cases hpq : p = q
  · exact ⟨p, hpD, hpU, hpq ▸ hqV⟩
  · obtain ⟨γ, hγ⟩ := exists_path_disjoint_countable_square hpq hDc hpD hqD
    have hsub : range γ ⊆ Dᶜ := Set.disjoint_left.1 hγ
    have hconn : IsPreconnected (range γ) := by
      rw [← image_univ]
      exact isPreconnected_univ.image γ γ.continuous.continuousOn
    obtain ⟨z, hzγ, hzU, hzV⟩ := hconn U V hUo hVo (hsub.trans hcov)
      ⟨p, ⟨0, γ.source⟩, hpU⟩ ⟨q, ⟨1, γ.target⟩, hqV⟩
    exact ⟨z, hsub hzγ, hzU, hzV⟩

/-! ### Helper lemmas for countable-dimensionality -/

/-- Any subset of `[0, 1]` whose real image lies in a set with dense complement in `ℝ` is
zero-dimensional. -/
private theorem zeroDimensional_subspace_unitInterval {S : Set I} {R : Set ℝ}
    (hD : Dense Rᶜ) (hSR : ∀ x ∈ S, (x : ℝ) ∈ R) : ZeroDimensionalSpace S := by
  let f : S → ℝ := fun x ↦ (x.val : ℝ)
  have hf : Topology.IsEmbedding f :=
    Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal
  have hsub : Rᶜ ⊆ (range f)ᶜ := fun r hr ⟨x, hx⟩ ↦ hr (hx ▸ hSR x.val x.property)
  have hd : Dense (range f)ᶜ := hD.mono hsub
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hxU hUo ↦ ?_
  obtain ⟨W, hWo, hWpre⟩ := hf.isInducing.isOpen_iff.1 hUo
  have hfxW : f x ∈ W := by
    have : x ∈ f ⁻¹' W := hWpre.symm ▸ hxU
    exact this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo (f x) hfxW
  obtain ⟨a, haIoo, haR⟩ := hd.inter_open_nonempty (Ioo (f x - ε) (f x)) isOpen_Ioo
    ⟨f x - ε / 2, by linarith, by linarith⟩
  obtain ⟨b, hbIoo, hbR⟩ := hd.inter_open_nonempty (Ioo (f x) (f x + ε)) isOpen_Ioo
    ⟨f x + ε / 2, by linarith, by linarith⟩
  let V : Set S := f ⁻¹' Ioo a b
  have hVo : IsOpen V := isOpen_Ioo.preimage hf.continuous
  have hVeq : V = f ⁻¹' Icc a b := by
    ext y
    simp only [V, mem_preimage, mem_Ioo, mem_Icc]
    refine ⟨fun ⟨h1, h2⟩ ↦ ⟨h1.le, h2.le⟩, fun ⟨h1, h2⟩ ↦ ⟨?_, ?_⟩⟩
    · exact lt_of_le_of_ne h1 fun heq ↦ haR ⟨y, heq.symm⟩
    · exact lt_of_le_of_ne h2 fun heq ↦ hbR ⟨y, heq⟩
  have hVc : IsClosed V := by
    rw [hVeq]
    exact isClosed_Icc.preimage hf.continuous
  refine ⟨V, ⟨hVc, hVo⟩, ⟨haIoo.2, hbIoo.1⟩, fun y hy ↦ ?_⟩
  rw [← hWpre]
  apply hball
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  exact ⟨by linarith [haIoo.1, hy.1], by linarith [hbIoo.2, hy.2]⟩

/-- A finite product of zero-dimensional spaces is zero-dimensional. -/
private theorem zeroDimensional_pi_fin {k : ℕ} {Y : Fin k → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, ZeroDimensionalSpace (Y i)] :
    ZeroDimensionalSpace (∀ i : Fin k, Y i) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hxU hUo ↦ ?_
  have hmem : U ∈ 𝓝 x := hUo.mem_nhds hxU
  rw [nhds_pi, Filter.mem_pi'] at hmem
  obtain ⟨s, t, htnhds, htsub⟩ := hmem
  have hpick : ∀ i : Fin k, ∃ V : Set (Y i), IsClopen V ∧ x i ∈ V ∧ V ⊆ t i := fun i ↦ by
    obtain ⟨W, hWt, hWo, hxiW⟩ := mem_nhds_iff.1 (htnhds i)
    have hbasis := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := Y i)).1 inferInstance
    obtain ⟨V, hVcl, hxiV, hVW⟩ := hbasis.mem_nhds_iff.1 (hWo.mem_nhds hxiW)
    exact ⟨V, hVcl, hxiV, hVW.trans hWt⟩
  choose V hVcl hxV hVt using hpick
  refine ⟨univ.pi V, ⟨isClosed_set_pi fun i _ ↦ (hVcl i).isClosed,
    isOpen_set_pi finite_univ fun i _ ↦ (hVcl i).isOpen⟩, fun i _ ↦ hxV i, ?_⟩
  exact (fun y hy ↦ htsub (fun i _ ↦ hVt i (hy i trivial)))

/-- Every finite cube `Fin k → unitInterval` is a finite union (indexed by `Fin k → Bool`) of
zero-dimensional subspaces. -/
private def cubePiece (k : ℕ) (b : Fin k → Bool) : Set (Fin k → I) :=
  {x | ∀ i, if b i then (x i : ℝ) ∈ range ((↑) : ℚ → ℝ) else (x i : ℝ) ∉ range ((↑) : ℚ → ℝ)}

private theorem cubePiece_zeroDimensional (k : ℕ) (b : Fin k → Bool) :
    ZeroDimensionalSpace (cubePiece k b) := by
  let Q : Set ℝ := range ((↑) : ℚ → ℝ)
  have hQ_dense_compl : Dense Qᶜ := dense_irrational
  have hQc_dense_compl : Dense (Qᶜ)ᶜ := by
    rw [compl_compl]
    exact Rat.denseRange_cast
  let S : Fin k → Set I := fun i ↦
    if b i then {t : I | (t : ℝ) ∈ Q} else {t : I | (t : ℝ) ∉ Q}
  have hSzd : ∀ i, ZeroDimensionalSpace (S i) := fun i ↦ by
    cases hbi : b i
    · have hEq : S i = {t : I | (t : ℝ) ∉ Q} := by simp [S, hbi]
      rw [hEq]
      exact zeroDimensional_subspace_unitInterval hQc_dense_compl fun _ h ↦ h
    · have hEq : S i = {t : I | (t : ℝ) ∈ Q} := by simp [S, hbi]
      rw [hEq]
      exact zeroDimensional_subspace_unitInterval hQ_dense_compl fun _ h ↦ h
  have _ : ∀ i, ZeroDimensionalSpace (S i) := hSzd
  have _ : ZeroDimensionalSpace (∀ i : Fin k, S i) := zeroDimensional_pi_fin
  let e : cubePiece k b ≃ₜ (∀ i : Fin k, S i) :=
    { toFun := fun x i ↦ ⟨x.val i, by
        have hx := x.property i
        cases hbi : b i
        · simp only [S, hbi, Bool.false_eq_true, ↓reduceIte] at hx ⊢
          exact hx
        · simp only [S, hbi, ↓reduceIte] at hx ⊢
          exact hx⟩
      invFun := fun y ↦ ⟨fun i ↦ (y i).val, fun i ↦ by
        have hy := (y i).property
        cases hbi : b i
        · simp only [S, hbi, Bool.false_eq_true, ↓reduceIte] at hy ⊢
          exact hy
        · simp only [S, hbi, ↓reduceIte] at hy ⊢
          exact hy⟩
      left_inv := fun x ↦ by ext i; rfl
      right_inv := fun y ↦ by ext i; rfl
      continuous_toFun := continuous_pi fun i ↦
        ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _
      continuous_invFun :=
        (continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _ }
  exact (Homeomorph.zeroDimensionalSpace_iff e).2 inferInstance

private theorem iUnion_cubePiece (k : ℕ) : (⋃ b : Fin k → Bool, cubePiece k b) = univ := by
  classical
  ext x
  simp only [mem_iUnion, mem_univ, iff_true]
  refine ⟨fun i ↦ decide ((x i : ℝ) ∈ range ((↑) : ℚ → ℝ)), fun i ↦ ?_⟩
  by_cases h : (x i : ℝ) ∈ range ((↑) : ℚ → ℝ) <;> simp [h]

/-! ### Helper for compactness and second-countability of `OnePoint DisjointCubes` -/

/-- The `m`-th compact initial segment of `DisjointCubes`: the union of the first `m` cubes. -/
private def initSeg (m : ℕ) : Set DisjointCubes := {x | x.1 < m}

private theorem isCompact_initSeg (m : ℕ) : IsCompact (initSeg m) := by
  have heq : initSeg m = ⋃ k : Fin m, range (cubeMk k.val) := by
    ext ⟨n, x⟩
    simp only [initSeg, mem_ofPred_eq, mem_iUnion, mem_range, cubeMk]
    constructor
    · intro hn
      exact ⟨⟨n, hn⟩, x, rfl⟩
    · rintro ⟨⟨k, hk⟩, y, h⟩
      cases h
      exact hk
  rw [heq]
  exact isCompact_iUnion fun k ↦ by
    rw [← image_univ]
    exact isCompact_univ.image (isClosedEmbedding_cubeMk k.val).continuous

/-- Every compact subset of `DisjointCubes` lies inside some `initSeg m`. -/
private theorem isCompact_subset_initSeg {K : Set DisjointCubes} (hK : IsCompact K) :
    ∃ m : ℕ, K ⊆ initSeg m := by
  have hcov : K ⊆ ⋃ n : ℕ, range (cubeMk n) := fun ⟨n, x⟩ _ ↦ mem_iUnion.2 ⟨n, x, rfl⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover (fun n ↦ range (cubeMk n)) isOpen_range_cubeMk hcov
  refine ⟨F.sup id + 1, fun x hx ↦ ?_⟩
  obtain ⟨n, hnF, y, hy⟩ := mem_iUnion₂.1 (hF hx)
  have hxn : x.1 = n := congrArg Sigma.fst hy.symm
  have hle : n ≤ F.sup id := Finset.le_sup (f := id) hnF
  exact Nat.lt_succ_of_le (hxn ▸ hle)

/-- Lifting an autohomeomorphism of `DisjointCubes` to `CompactCubes` fixing `∞`. -/
private def onePointCongr (e : DisjointCubes ≃ₜ DisjointCubes) : CompactCubes ≃ₜ CompactCubes := by
  have _ : LocallyCompactSpace DisjointCubes := locallyCompact_disjointCubes
  have hcont : ∀ (g : DisjointCubes ≃ₜ DisjointCubes),
      Continuous (OnePoint.map g : CompactCubes → CompactCubes) := fun g ↦ by
    rw [continuous_def]
    intro U hUo
    rw [OnePoint.isOpen_def] at hUo ⊢
    have hpre : ((↑) : DisjointCubes → CompactCubes) ⁻¹' (OnePoint.map g ⁻¹' U) =
        g ⁻¹' (((↑) : DisjointCubes → CompactCubes) ⁻¹' U) := by
      ext x; rfl
    refine ⟨?_, ?_⟩
    · intro hinf
      rw [hpre]
      have hcmp : IsCompact (((↑) : DisjointCubes → CompactCubes) ⁻¹' U)ᶜ := hUo.1 hinf
      have hpre_c : (g ⁻¹' (((↑) : DisjointCubes → CompactCubes) ⁻¹' U))ᶜ =
          g.symm '' (((↑) : DisjointCubes → CompactCubes) ⁻¹' U)ᶜ := by
        ext x
        simp only [mem_compl_iff, mem_preimage, mem_image]
        constructor
        · intro hx
          exact ⟨g x, hx, g.symm_apply_apply x⟩
        · rintro ⟨y, hy, rfl⟩
          simpa using hy
      rw [hpre_c]
      exact hcmp.image g.symm.continuous
    · rw [hpre]
      exact hUo.2.preimage g.continuous
  refine
    { toFun := OnePoint.map e
      invFun := OnePoint.map e.symm
      left_inv := fun x ↦ by
        induction x using OnePoint.rec with
        | infty => rfl
        | coe y => simp
      right_inv := fun x ↦ by
        induction x using OnePoint.rec with
        | infty => rfl
        | coe y => simp
      continuous_toFun := hcont e
      continuous_invFun := hcont e.symm }

end DisjointCubesConstruction

open DisjointCubesConstruction

/-! ### Properties of `CompactCubes` -/

namespace CompactCubes

/-- `CompactCubes` is compact. -/
theorem compactSpace : CompactSpace CompactCubes := inferInstance

/-- `CompactCubes` is Hausdorff. -/
theorem t2Space : T2Space CompactCubes := by
  have _ : LocallyCompactSpace DisjointCubes := locallyCompact_disjointCubes
  exact inferInstance

/-- `CompactCubes` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace CompactCubes := by
  have _ : T2Space CompactCubes := t2Space
  exact inferInstance

/-- `CompactCubes` is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace CompactCubes := inferInstance

/-- Closed embedding of `[0, 1]^{n+1}` as the `n`-th summand of `CompactCubes`. -/
theorem isClosedEmbedding_cube (n : ℕ) : Topology.IsClosedEmbedding (compactCubeMk n) := by
  have _ : T2Space CompactCubes := t2Space
  have hcont : Continuous (compactCubeMk n) :=
    OnePoint.continuous_coe.comp (isClosedEmbedding_cubeMk n).continuous
  have hinj : Injective (compactCubeMk n) := fun x y h ↦
    (isClosedEmbedding_cubeMk n).injective (OnePoint.coe_injective h)
  exact hcont.isClosedEmbedding hinj

/-- `range (compactCubeMk n)` is clopen in `CompactCubes`. -/
private theorem isClopen_range_compactCubeMk (n : ℕ) : IsClopen (range (compactCubeMk n)) := by
  refine ⟨(isClosedEmbedding_cube n).isClosed_range, ?_⟩
  have heq : range (compactCubeMk n) = OnePoint.some '' range (cubeMk n) := by
    ext y
    simp [compactCubeMk, cubeMk]
  rw [heq]
  exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_range_cubeMk n)

/-- `CompactCubes` is second-countable. -/
theorem secondCountableTopology : SecondCountableTopology CompactCubes := by
  have _ : T2Space CompactCubes := t2Space
  obtain ⟨B, hBc, -, hBbasis⟩ := exists_countable_basis DisjointCubes
  let B₁ : Set (Set CompactCubes) := (fun U ↦ OnePoint.some '' U) '' B
  let B₂ : Set (Set CompactCubes) := range fun m : ℕ ↦ (OnePoint.some '' initSeg m)ᶜ
  refine ⟨⟨B₁ ∪ B₂, (hBc.image _).union (countable_range _), ?_⟩⟩
  refine IsTopologicalBasis.eq_generateFrom
    (isTopologicalBasis_of_isOpen_of_nhds (fun V hV ↦ ?_) fun x U hxU hUo ↦ ?_)
  · rcases hV with ⟨W, hWB, rfl⟩ | ⟨m, rfl⟩
    · exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (hBbasis.isOpen hWB)
    · exact ((isCompact_initSeg m).image OnePoint.continuous_coe).isClosed.isOpen_compl
  · induction x using OnePoint.rec with
    | infty =>
      have hKcmp : IsCompact (((↑) : DisjointCubes → CompactCubes) ⁻¹' U)ᶜ :=
        (OnePoint.isOpen_def.1 hUo).1 hxU
      obtain ⟨m, hm⟩ := isCompact_subset_initSeg hKcmp
      refine ⟨(OnePoint.some '' initSeg m)ᶜ, Or.inr ⟨m, rfl⟩, ?_, ?_⟩
      · rintro ⟨z, -, hz⟩
        exact OnePoint.coe_ne_infty z hz
      · intro w hw
        induction w using OnePoint.rec with
        | infty => exact hxU
        | coe z =>
          by_contra hzU
          exact hw ⟨z, hm hzU, rfl⟩
    | coe y =>
      have hpre : IsOpen (OnePoint.some ⁻¹' U : Set DisjointCubes) :=
        hUo.preimage OnePoint.continuous_coe
      obtain ⟨W, hWB, hyW, hWU⟩ := hBbasis.isOpen_iff.1 hpre y hxU
      refine ⟨OnePoint.some '' W, Or.inl ⟨W, hWB, rfl⟩, ⟨y, hyW, rfl⟩, ?_⟩
      rintro _ ⟨z, hzW, rfl⟩
      exact hWU hzW

/-- `CompactCubes` is separable. -/
theorem separableSpace : SeparableSpace CompactCubes := by
  have _ : SecondCountableTopology CompactCubes := secondCountableTopology
  exact inferInstance

/-- `CompactCubes` is metrizable. -/
theorem metrizableSpace : MetrizableSpace CompactCubes := by
  have _ : T2Space CompactCubes := t2Space
  have _ : SecondCountableTopology CompactCubes := secondCountableTopology
  exact metrizableSpace_of_t3_secondCountable CompactCubes

/-- `CompactCubes` is completely metrizable. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace CompactCubes := by
  have _ : MetrizableSpace CompactCubes := metrizableSpace
  let _ : MetricSpace CompactCubes := metrizableSpaceMetric CompactCubes
  exact inferInstance

/-- `CompactCubes` is a Polish space. -/
theorem polishSpace : PolishSpace CompactCubes := by
  have _ : SecondCountableTopology CompactCubes := secondCountableTopology
  have _ : IsCompletelyMetrizableSpace CompactCubes := isCompletelyMetrizableSpace
  exact inferInstance

/-- `CompactCubes` is not nowhere locally compact. -/
theorem not_nowhereLocallyCompactSpace : ¬NowhereLocallyCompactSpace CompactCubes := by
  have _ : LocallyCompactSpace CompactCubes := locallyCompactSpace
  exact fun _ ↦
    (PolishSpaces.locallyCompact_nowhereLocallyCompact_isEmpty (X := CompactCubes)).false
      OnePoint.infty

/-- `CompactCubes` is not preconnected (the `n = 0` cube is a proper nonempty clopen set). -/
theorem not_preconnectedSpace : ¬PreconnectedSpace CompactCubes := by
  intro _
  have huniv : range (compactCubeMk 0) = univ :=
    (isClopen_range_compactCubeMk 0).eq_univ ⟨compactCubeMk 0 (fun _ ↦ 0), fun _ ↦ 0, rfl⟩
  have hinf : (OnePoint.infty : CompactCubes) ∈ range (compactCubeMk 0) := huniv ▸ trivial
  obtain ⟨x, hx⟩ := hinf
  exact OnePoint.coe_ne_infty _ hx

/-- `CompactCubes` is not connected. -/
theorem not_connectedSpace : ¬ConnectedSpace CompactCubes := fun _ ↦
  not_preconnectedSpace inferInstance

/-- `CompactCubes` has no isolated points. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint CompactCubes := by
  rintro ⟨x, hxo⟩
  induction x using OnePoint.rec with
  | infty =>
    have hcmp : IsCompact (univ : Set DisjointCubes) := by
      have h := (OnePoint.isOpen_def.1 hxo).1 (mem_singleton _)
      convert h
      ext z
      simp
    obtain ⟨m, hm⟩ := isCompact_subset_initSeg hcmp
    exact lt_irrefl m (hm (mem_univ ⟨m, fun _ ↦ 0⟩))
  | coe z =>
    rcases z with ⟨n, y⟩
    have hopen_cube : IsOpen ({y} : Set (Fin (n + 1) → I)) := by
      have hpre : compactCubeMk n ⁻¹' {compactCubeMk n y} = {y} := by
        ext w
        simp only [mem_preimage, mem_singleton_iff]
        exact (isClosedEmbedding_cube n).injective.eq_iff
      rw [← hpre]
      exact hxo.preimage (isClosedEmbedding_cube n).continuous
    have hpre0 : (fun t : I ↦ Function.update y 0 t) ⁻¹' {y} = {y 0} := by
      ext t
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · intro h
        have := congrFun h 0
        simpa using this
      · intro h
        rw [h, Function.update_eq_self]
    have hopen0 : IsOpen ({y 0} : Set I) := by
      rw [← hpre0]
      refine hopen_cube.preimage (continuous_pi fun i ↦ ?_)
      by_cases hi : i = 0
      · subst hi; simp only [Function.update_self]; exact continuous_id
      · simp only [Function.update_of_ne hi]; exact continuous_const
    have hcl0 : IsClopen ({y 0} : Set I) := ⟨isClosed_singleton, hopen0⟩
    have huniv : ({y 0} : Set I) = univ := hcl0.eq_univ (singleton_nonempty _)
    have h0 : (0 : I) = y 0 := mem_singleton_iff.1 (huniv ▸ mem_univ (0 : I))
    have h1 : (1 : I) = y 0 := mem_singleton_iff.1 (huniv ▸ mem_univ (1 : I))
    exact zero_ne_one (h0.trans h1.symm)

/-- The connected component of `∞` in `CompactCubes` is `{∞}`. -/
private theorem connectedComponent_infty :
    connectedComponent (OnePoint.infty : CompactCubes) = {OnePoint.infty} := by
  refine Subset.antisymm (fun x hx ↦ ?_) (singleton_subset_iff.2 mem_connectedComponent)
  induction x using OnePoint.rec with
  | infty => rfl
  | coe z =>
    exfalso
    rcases z with ⟨n, y⟩
    have hcl := isClopen_range_compactCubeMk n
    have hsub : connectedComponent (compactCubeMk n y) ⊆ range (compactCubeMk n) :=
      hcl.connectedComponent_subset ⟨y, rfl⟩
    have heq : connectedComponent (compactCubeMk n y) = connectedComponent OnePoint.infty :=
      connectedComponent_eq (show compactCubeMk n y ∈ connectedComponent OnePoint.infty from hx)
        |>.symm
    rw [heq] at hsub
    obtain ⟨w, hw⟩ := hsub mem_connectedComponent
    exact OnePoint.coe_ne_infty _ hw

/-- `CompactCubes` is not locally connected (the connected component of `∞` is `{∞}`, which is
not open). -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CompactCubes := by
  intro _
  have hcomp_open : IsOpen (connectedComponent (OnePoint.infty : CompactCubes)) :=
    isOpen_connectedComponent
  rw [connectedComponent_infty] at hcomp_open
  exact not_hasIsolatedPoint ⟨OnePoint.infty, hcomp_open⟩

/-- `CompactCubes` is not totally disconnected. -/
theorem not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace CompactCubes := by
  intro _
  have hconn : IsPreconnected (range (compactCubeMk 0)) := by
    rw [← image_univ]
    exact isPreconnected_univ.image _ (isClosedEmbedding_cube 0).continuous.continuousOn
  have hsub := TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hconn
  have h01 := (isClosedEmbedding_cube 0).injective (hsub ⟨fun _ ↦ 0, rfl⟩ ⟨fun _ ↦ 1, rfl⟩)
  exact zero_ne_one (congrFun h01 0)

/-- `CompactCubes` is not punctiform. -/
theorem not_punctiformSpace : ¬PunctiformSpace CompactCubes := fun ⟨h⟩ ↦ by
  have hcmp : IsCompact (range (compactCubeMk 0)) := by
    rw [← image_univ]
    exact isCompact_univ.image (isClosedEmbedding_cube 0).continuous
  have hconn : IsPreconnected (range (compactCubeMk 0)) := by
    rw [← image_univ]
    exact isPreconnected_univ.image _ (isClosedEmbedding_cube 0).continuous.continuousOn
  have hsub := h _ hcmp hconn
  have h01 := (isClosedEmbedding_cube 0).injective (hsub ⟨fun _ ↦ 0, rfl⟩ ⟨fun _ ↦ 1, rfl⟩)
  exact zero_ne_one (congrFun h01 0)

/-- `CompactCubes` has no countable dispersion set (it contains a closed copy of `[0, 1]^2`). -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet CompactCubes := by
  rintro ⟨D, hDc, hDtd⟩
  have he := isClosedEmbedding_cube 1
  let D2 : Set (Fin 2 → I) := compactCubeMk 1 ⁻¹' D
  have hD2c : D2.Countable := hDc.preimage he.injective
  have hconn2 : IsPreconnected D2ᶜ := isPreconnected_compl_countable_square hD2c
  have hsub : compactCubeMk 1 '' D2ᶜ ⊆ Dᶜ := by
    rintro _ ⟨x, hx, rfl⟩
    exact hx
  have hss : (compactCubeMk 1 '' D2ᶜ).Subsingleton :=
    hDtd _ hsub (hconn2.image _ he.continuous.continuousOn)
  have hunc : ¬(univ : Set (Fin 2 → I)).Countable := by
    intro hc
    have hI : (univ : Set I).Countable := by
      have hsubI : (univ : Set I) ⊆ (fun x : Fin 2 → I ↦ x 0) '' univ :=
        fun t _ ↦ ⟨fun _ ↦ t, trivial, rfl⟩
      exact (hc.image _).mono hsubI
    exact UnitInterval.not_countable_Ioo (zero_lt_one' I) (hI.mono (subset_univ _))
  have hne1 : D2ᶜ.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    exact hunc (h ▸ hD2c)
  obtain ⟨p, hp⟩ := hne1
  have hne2 : (D2ᶜ \ {p}).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    have hcov : (univ : Set (Fin 2 → I)) ⊆ D2 ∪ {p} := fun x _ ↦ by
      by_cases hx : x ∈ D2
      · exact Or.inl hx
      · right
        by_contra hxp
        have : x ∈ D2ᶜ \ {p} := ⟨hx, hxp⟩
        rw [h] at this
        exact this
    exact hunc ((hD2c.union (countable_singleton p)).mono hcov)
  obtain ⟨q, hq, hqp⟩ := hne2
  exact hqp (he.injective (hss ⟨q, hq, rfl⟩ ⟨p, hp, rfl⟩))

/-- `CompactCubes` does not embed into `ℝ`. -/
theorem not_embeddableInRealLine : ¬EmbeddableInRealLine CompactCubes := fun _ ↦
  not_hasCountableDispersionSet PolishSpaces.embeddableInRealLine_hasCountableDispersionSet

/-- `CompactCubes` is not homogeneous (the connected component of `∞` is `{∞}`, whereas the
connected component of a point in the `n = 0` cube is nontrivial). -/
theorem not_homogeneousSpace : ¬HomogeneousSpace CompactCubes := by
  rintro ⟨h⟩
  obtain ⟨e, he⟩ := h OnePoint.infty (compactCubeMk 0 (fun _ ↦ 0))
  have hconn0 : IsPreconnected (range (compactCubeMk 0)) := by
    rw [← image_univ]
    exact isPreconnected_univ.image _ (isClosedEmbedding_cube 0).continuous.continuousOn
  have hpre_conn : IsPreconnected (e.symm '' range (compactCubeMk 0)) :=
    hconn0.image e.symm e.symm.continuous.continuousOn
  have hinf_mem : OnePoint.infty ∈ e.symm '' range (compactCubeMk 0) :=
    ⟨compactCubeMk 0 (fun _ ↦ 0), ⟨fun _ ↦ 0, rfl⟩, by rw [← he, e.symm_apply_apply]⟩
  have hsub : e.symm '' range (compactCubeMk 0) ⊆ connectedComponent OnePoint.infty :=
    hpre_conn.subset_connectedComponent hinf_mem
  rw [connectedComponent_infty] at hsub
  have h1 : e.symm (compactCubeMk 0 (fun _ ↦ 1)) = OnePoint.infty :=
    mem_singleton_iff.1 (hsub ⟨compactCubeMk 0 (fun _ ↦ 1), ⟨fun _ ↦ 1, rfl⟩, rfl⟩)
  have h01 : compactCubeMk 0 (fun _ ↦ 1) = compactCubeMk 0 (fun _ ↦ 0) := by
    have := congrArg e h1
    simpa [he] using this
  exact zero_ne_one (congrFun ((isClosedEmbedding_cube 0).injective h01) 0).symm

/-- `CompactCubes` is not rigid (flipping `[0, 1]` on the `n = 0` summand is a nontrivial
autohomeomorphism). -/
theorem not_rigidSpace : ¬RigidSpace CompactCubes := by
  rintro ⟨hrig⟩
  let flipDisj : DisjointCubes → DisjointCubes
    | ⟨0, x⟩ => ⟨0, fun i ↦ unitInterval.symm (x i)⟩
    | ⟨n + 1, x⟩ => ⟨n + 1, x⟩
  have hflip_inv : ∀ x, flipDisj (flipDisj x) = x := by
    rintro ⟨_ | n, x⟩
    · refine Sigma.ext rfl (heq_of_eq (funext fun i ↦ ?_))
      simp [flipDisj]
    · rfl
  have hflip_cont : Continuous flipDisj := by
    refine continuous_sigma fun n ↦ ?_
    cases n with
    | zero =>
      exact (isClosedEmbedding_cubeMk 0).continuous.comp
        (continuous_pi fun i ↦ continuous_symm.comp (continuous_apply i))
    | succ n =>
      exact (isClosedEmbedding_cubeMk (n + 1)).continuous
  let eDisj : DisjointCubes ≃ₜ DisjointCubes :=
    { toFun := flipDisj
      invFun := flipDisj
      left_inv := hflip_inv
      right_inv := hflip_inv
      continuous_toFun := hflip_cont
      continuous_invFun := hflip_cont }
  let e : CompactCubes ≃ₜ CompactCubes := onePointCongr eDisj
  have hrid := hrig e
  have h0 : e (compactCubeMk 0 (fun _ ↦ 0)) = compactCubeMk 0 (fun _ ↦ 0) :=
    congrArg (fun f : CompactCubes ≃ₜ CompactCubes ↦ f (compactCubeMk 0 (fun _ ↦ 0))) hrid
  have h0' : compactCubeMk 0 (fun _ ↦ 1) = compactCubeMk 0 (fun _ ↦ 0) := by
    simpa [e, onePointCongr, eDisj, flipDisj, compactCubeMk] using h0
  have h1 : (fun _ : Fin 1 ↦ (1 : I)) = (fun _ : Fin 1 ↦ (0 : I)) :=
    (isClosedEmbedding_cube 0).injective h0'
  exact zero_ne_one (congrFun h1 0).symm

/-- `CompactCubes` is countable-dimensional. -/
theorem countableDimensionalSpace : CountableDimensionalSpace CompactCubes := by
  let I_idx := Option (Σ n : ℕ, (Fin (n + 1) → Bool))
  have _ : Countable I_idx := inferInstance
  have _ : Nonempty I_idx := ⟨none⟩
  obtain ⟨enum, henum⟩ := exists_surjective_nat I_idx
  let piece : I_idx → Set CompactCubes
    | none => {OnePoint.infty}
    | some ⟨n, b⟩ => compactCubeMk n '' cubePiece (n + 1) b
  have hpiece_zd : ∀ idx : I_idx, ZeroDimensionalSpace (piece idx) := fun idx ↦ by
    cases idx with
    | none =>
      change ZeroDimensionalSpace ({OnePoint.infty} : Set CompactCubes)
      infer_instance
    | some nb =>
      rcases nb with ⟨n, b⟩
      change ZeroDimensionalSpace (compactCubeMk n '' cubePiece (n + 1) b : Set CompactCubes)
      have _ : ZeroDimensionalSpace (cubePiece (n + 1) b) := cubePiece_zeroDimensional (n + 1) b
      have hemb := (isClosedEmbedding_cube n).isEmbedding
      let f : cubePiece (n + 1) b → (compactCubeMk n '' cubePiece (n + 1) b : Set CompactCubes) :=
        fun x ↦ ⟨compactCubeMk n x.val, ⟨x.val, x.property, rfl⟩⟩
      let eHomeo : cubePiece (n + 1) b ≃ₜ
          (compactCubeMk n '' cubePiece (n + 1) b : Set CompactCubes) :=
        { toFun := f
          invFun := fun y ↦ ⟨y.property.choose, y.property.choose_spec.1⟩
          left_inv := fun x ↦ Subtype.ext (hemb.injective (f x).property.choose_spec.2)
          right_inv := fun y ↦ Subtype.ext y.property.choose_spec.2
          continuous_toFun := (hemb.continuous.comp continuous_subtypeVal).subtype_mk _
          continuous_invFun := by
            rw [Topology.IsInducing.subtypeVal.continuous_iff]
            rw [hemb.isInducing.continuous_iff]
            have heq : compactCubeMk n ∘ Subtype.val ∘
                (fun y : (compactCubeMk n '' cubePiece (n + 1) b : Set CompactCubes) ↦
                  (⟨y.property.choose, y.property.choose_spec.1⟩ : cubePiece (n + 1) b)) =
                Subtype.val := by
              ext y
              exact y.property.choose_spec.2
            rw [heq]
            exact continuous_subtypeVal }
      exact (Homeomorph.zeroDimensionalSpace_iff eHomeo).1 inferInstance
  refine ⟨fun k ↦ piece (enum k), ?_, fun k ↦ hpiece_zd (enum k)⟩
  ext x
  simp only [mem_iUnion, mem_univ, iff_true]
  induction x using OnePoint.rec with
  | infty =>
    obtain ⟨k, hk⟩ := henum none
    exact ⟨k, by rw [hk]; exact mem_singleton _⟩
  | coe z =>
    rcases z with ⟨n, y⟩
    have hy : y ∈ ⋃ b : Fin (n + 1) → Bool, cubePiece (n + 1) b :=
      (iUnion_cubePiece (n + 1)) ▸ trivial
    obtain ⟨b, hb⟩ := mem_iUnion.1 hy
    obtain ⟨k, hk⟩ := henum (some ⟨n, b⟩)
    exact ⟨k, by rw [hk]; exact ⟨y, hb, rfl⟩⟩

end CompactCubes

/-! ### Properties of `DisjointCubes` -/

namespace DisjointCubes

/-- Closed embedding of `[0, 1]^{n+1}` as the `n`-th summand of `DisjointCubes`. -/
theorem isClosedEmbedding_cube (n : ℕ) : Topology.IsClosedEmbedding (cubeMk n) :=
  isClosedEmbedding_cubeMk n

/-- `DisjointCubes` is Hausdorff. -/
theorem t2Space : T2Space DisjointCubes := inferInstance

/-- `DisjointCubes` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace DisjointCubes := locallyCompact_disjointCubes

/-- `DisjointCubes` is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace DisjointCubes := inferInstance

/-- `DisjointCubes` is second-countable. -/
theorem secondCountableTopology : SecondCountableTopology DisjointCubes := inferInstance

/-- `DisjointCubes` is separable. -/
theorem separableSpace : SeparableSpace DisjointCubes := inferInstance

/-- `DisjointCubes` is metrizable. -/
theorem metrizableSpace : MetrizableSpace DisjointCubes :=
  metrizableSpace_of_t3_secondCountable DisjointCubes

/-- `DisjointCubes` is completely metrizable (as an open subspace of `CompactCubes`). -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace DisjointCubes := by
  have _ : IsCompletelyMetrizableSpace CompactCubes := CompactCubes.isCompletelyMetrizableSpace
  have hopen : IsOpen (range (OnePoint.some : DisjointCubes → CompactCubes)) :=
    OnePoint.isOpenEmbedding_coe.isOpen_range
  have _ : IsCompletelyMetrizableSpace (range (OnePoint.some : DisjointCubes → CompactCubes)) :=
    hopen.isCompletelyMetrizableSpace
  let e : DisjointCubes ≃ₜ range (OnePoint.some : DisjointCubes → CompactCubes) :=
    OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph
  exact (Homeomorph.isCompletelyMetrizableSpace_iff e).2 inferInstance

/-- `DisjointCubes` is a Polish space. -/
theorem polishSpace : PolishSpace DisjointCubes := by
  have _ : IsCompletelyMetrizableSpace DisjointCubes := isCompletelyMetrizableSpace
  exact inferInstance

/-- `DisjointCubes` is locally path-connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace DisjointCubes := by
  have _ : ∀ n : ℕ, LocallyPathConnectedSpace (Fin (n + 1) → I) := fun n ↦ by
    have _ : LocallyPathConnectedSpace I := UnitInterval.locallyPathConnectedSpace
    infer_instance
  infer_instance

/-- `DisjointCubes` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace DisjointCubes := by
  have _ : LocallyPathConnectedSpace DisjointCubes := locallyPathConnectedSpace
  exact inferInstance

/-- `DisjointCubes` is not compact. -/
theorem not_compactSpace : ¬CompactSpace DisjointCubes := by
  intro _
  obtain ⟨m, hm⟩ := isCompact_subset_initSeg (isCompact_univ (X := DisjointCubes))
  exact lt_irrefl m (hm (mem_univ ⟨m, fun _ ↦ 0⟩))

/-- `DisjointCubes` is not nowhere locally compact. -/
theorem not_nowhereLocallyCompactSpace : ¬NowhereLocallyCompactSpace DisjointCubes := by
  have _ : LocallyCompactSpace DisjointCubes := locallyCompactSpace
  exact fun _ ↦
    (PolishSpaces.locallyCompact_nowhereLocallyCompact_isEmpty (X := DisjointCubes)).false
      ⟨0, fun _ ↦ 0⟩

/-- `DisjointCubes` has no isolated points. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint DisjointCubes := by
  rintro ⟨x, hxo⟩
  have hopen : IsOpen ({OnePoint.some x} : Set CompactCubes) := by
    have heq : ({OnePoint.some x} : Set CompactCubes) = OnePoint.some '' {x} := by simp
    rw [heq]
    exact OnePoint.isOpenEmbedding_coe.isOpenMap _ hxo
  exact CompactCubes.not_hasIsolatedPoint ⟨OnePoint.some x, hopen⟩

/-- `DisjointCubes` is not preconnected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace DisjointCubes := by
  intro _
  have huniv : range (cubeMk 0) = univ :=
    (isClopen_range_cubeMk 0).eq_univ ⟨cubeMk 0 (fun _ ↦ 0), fun _ ↦ 0, rfl⟩
  have hmem : (⟨1, fun _ ↦ 0⟩ : DisjointCubes) ∈ range (cubeMk 0) := huniv ▸ trivial
  obtain ⟨x, hx⟩ := hmem
  exact Nat.zero_ne_one (congrArg Sigma.fst hx)

/-- `DisjointCubes` is not connected. -/
theorem not_connectedSpace : ¬ConnectedSpace DisjointCubes := fun _ ↦
  not_preconnectedSpace inferInstance

/-- `DisjointCubes` is not totally disconnected. -/
theorem not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace DisjointCubes := by
  intro _
  have hconn : IsPreconnected (range (cubeMk 0)) := by
    rw [← image_univ]
    exact isPreconnected_univ.image _ (isClosedEmbedding_cube 0).continuous.continuousOn
  have hsub := TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hconn
  have h01 := (isClosedEmbedding_cube 0).injective (hsub ⟨fun _ ↦ 0, rfl⟩ ⟨fun _ ↦ 1, rfl⟩)
  exact zero_ne_one (congrFun h01 0)

/-- `DisjointCubes` is not punctiform. -/
theorem not_punctiformSpace : ¬PunctiformSpace DisjointCubes := fun ⟨h⟩ ↦ by
  have hcmp : IsCompact (range (cubeMk 0)) := by
    rw [← image_univ]
    exact isCompact_univ.image (isClosedEmbedding_cube 0).continuous
  have hconn : IsPreconnected (range (cubeMk 0)) := by
    rw [← image_univ]
    exact isPreconnected_univ.image _ (isClosedEmbedding_cube 0).continuous.continuousOn
  have hsub := h _ hcmp hconn
  have h01 := (isClosedEmbedding_cube 0).injective (hsub ⟨fun _ ↦ 0, rfl⟩ ⟨fun _ ↦ 1, rfl⟩)
  exact zero_ne_one (congrFun h01 0)

/-- `DisjointCubes` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet DisjointCubes := by
  rintro ⟨D, hDc, hDtd⟩
  refine CompactCubes.not_hasCountableDispersionSet ⟨insert OnePoint.infty (OnePoint.some '' D),
    (hDc.image _).insert _, ?_⟩
  have heq : (insert OnePoint.infty (OnePoint.some '' D) : Set CompactCubes)ᶜ =
      OnePoint.some '' Dᶜ := by
    ext x
    induction x using OnePoint.rec with
    | infty => simp [OnePoint.coe_ne_infty]
    | coe y =>
      simp only [mem_compl_iff, mem_insert_iff, mem_image, OnePoint.coe_ne_infty, false_or]
      constructor
      · intro hy
        exact ⟨y, fun hyD ↦ hy ⟨y, hyD, rfl⟩, rfl⟩
      · rintro ⟨z, hzD, hzy⟩ ⟨w, hwD, hwy⟩
        have h1 : z = y := OnePoint.coe_injective hzy
        have h2 : w = y := OnePoint.coe_injective hwy
        exact hzD (h1 ▸ h2 ▸ hwD)
  rw [heq]
  exact OnePoint.isOpenEmbedding_coe.isEmbedding.isTotallyDisconnected_image.2 hDtd

/-- `DisjointCubes` does not embed into `ℝ`. -/
theorem not_embeddableInRealLine : ¬EmbeddableInRealLine DisjointCubes := fun _ ↦
  not_hasCountableDispersionSet PolishSpaces.embeddableInRealLine_hasCountableDispersionSet

/-- `DisjointCubes` is not homogeneous (the `n = 0` component `[0, 1]` has a cut point, whereas
every point in the `n = 1` component `[0, 1]^2` leaves a connected complement). -/
theorem not_homogeneousSpace : ¬HomogeneousSpace DisjointCubes := by
  rintro ⟨h⟩
  let mid : Fin 1 → I := fun _ ↦ ⟨1 / 2, by norm_num, by norm_num⟩
  let p0 : DisjointCubes := cubeMk 0 mid
  let p1 : DisjointCubes := cubeMk 1 (fun _ ↦ 0)
  obtain ⟨e, he⟩ := h p0 p1
  have hcomp_eq : ∀ (n : ℕ) (x : Fin (n + 1) → I),
      connectedComponent (cubeMk n x) = range (cubeMk n) := fun n x ↦ by
    have hconn : IsPreconnected (range (cubeMk n)) := by
      rw [← image_univ]
      exact isPreconnected_univ.image _ (isClosedEmbedding_cube n).continuous.continuousOn
    exact Subset.antisymm ((isClopen_range_cubeMk n).connectedComponent_subset ⟨x, rfl⟩)
      (hconn.subset_connectedComponent ⟨x, rfl⟩)
  have hconn_p1 : IsPreconnected (range (cubeMk 1) \ {p1}) := by
    have heq : range (cubeMk 1) \ {p1} = cubeMk 1 '' ({(fun _ ↦ 0 : Fin 2 → I)}ᶜ) := by
      ext z
      simp only [Set.mem_sdiff, mem_range, mem_singleton_iff, mem_image, mem_compl_iff]
      constructor
      · rintro ⟨⟨y, rfl⟩, hy⟩
        exact ⟨y, fun h ↦ hy (by rw [h]), rfl⟩
      · rintro ⟨y, hy, rfl⟩
        exact ⟨⟨y, rfl⟩, fun h ↦ hy ((isClosedEmbedding_cube 1).injective h)⟩
    rw [heq]
    exact (isPreconnected_compl_countable_square (countable_singleton _)).image _
      (isClosedEmbedding_cube 1).continuous.continuousOn
  have hconn_p0 : IsPreconnected (range (cubeMk 0) \ {p0}) := by
    have himg : e.symm '' (range (cubeMk 1) \ {p1}) = range (cubeMk 0) \ {p0} := by
      have hcomp_img : e.symm '' range (cubeMk 1) = range (cubeMk 0) := by
        refine Subset.antisymm ?_ ?_
        · have hc : IsPreconnected (e.symm '' range (cubeMk 1)) := by
            have h1 : IsPreconnected (range (cubeMk 1)) := by
              rw [← image_univ]
              exact isPreconnected_univ.image _ (isClosedEmbedding_cube 1).continuous.continuousOn
            exact h1.image e.symm e.symm.continuous.continuousOn
          have hp0_in : p0 ∈ e.symm '' range (cubeMk 1) :=
            ⟨p1, ⟨fun _ ↦ 0, rfl⟩, by rw [← he, e.symm_apply_apply]⟩
          rw [← hcomp_eq 0 mid]
          exact hc.subset_connectedComponent hp0_in
        · intro x hx
          have hc : IsPreconnected (e '' range (cubeMk 0)) := by
            have h0 : IsPreconnected (range (cubeMk 0)) := by
              rw [← image_univ]
              exact isPreconnected_univ.image _ (isClosedEmbedding_cube 0).continuous.continuousOn
            exact h0.image e e.continuous.continuousOn
          have hp1_in : p1 ∈ e '' range (cubeMk 0) := ⟨p0, ⟨mid, rfl⟩, he⟩
          have hsub : e '' range (cubeMk 0) ⊆ connectedComponent p1 :=
            hc.subset_connectedComponent hp1_in
          rw [hcomp_eq 1] at hsub
          exact ⟨e x, hsub ⟨x, hx, rfl⟩, e.symm_apply_apply x⟩
      rw [image_sdiff e.symm.injective, hcomp_img, image_singleton, ← he, e.symm_apply_apply]
    rw [← himg]
    exact hconn_p1.image e.symm e.symm.continuous.continuousOn
  let U : Set DisjointCubes := cubeMk 0 '' {x : Fin 1 → I | (x 0 : ℝ) < 1 / 2}
  let V : Set DisjointCubes := cubeMk 0 '' {x : Fin 1 → I | 1 / 2 < (x 0 : ℝ)}
  have hUo : IsOpen U := isOpen_sigma_iff.2 fun k ↦ by
    by_cases hk : k = 0
    · subst hk
      have hcont0 : Continuous (fun x : Fin 1 → I ↦ (x 0 : ℝ)) :=
        continuous_subtypeVal.comp (continuous_apply (0 : Fin 1))
      convert (isOpen_Iio (a := (1 / 2 : ℝ))).preimage hcont0
      ext x
      simp [U, cubeMk]
    · convert isOpen_empty
      ext x
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, U, cubeMk]
      rintro ⟨y, -, hy⟩
      exact hk (congrArg Sigma.fst hy).symm
  have hVo : IsOpen V := isOpen_sigma_iff.2 fun k ↦ by
    by_cases hk : k = 0
    · subst hk
      have hcont0 : Continuous (fun x : Fin 1 → I ↦ (x 0 : ℝ)) :=
        continuous_subtypeVal.comp (continuous_apply (0 : Fin 1))
      convert (isOpen_Ioi (a := (1 / 2 : ℝ))).preimage hcont0
      ext x
      simp [V, cubeMk]
    · convert isOpen_empty
      ext x
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, V, cubeMk]
      rintro ⟨y, -, hy⟩
      exact hk (congrArg Sigma.fst hy).symm
  have hcov : range (cubeMk 0) \ {p0} ⊆ U ∪ V := by
    rintro _ ⟨⟨x, rfl⟩, hx⟩
    have hne : (x 0 : ℝ) ≠ 1 / 2 := fun h ↦ hx (by
      change cubeMk 0 x = cubeMk 0 mid
      congr 1
      ext i
      fin_cases i
      exact h)
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact Or.inl ⟨x, hlt, rfl⟩
    · exact Or.inr ⟨x, hgt, rfl⟩
  have hUne : ((range (cubeMk 0) \ {p0}) ∩ U).Nonempty := by
    refine ⟨cubeMk 0 (fun _ ↦ 0), ⟨⟨fun _ ↦ 0, rfl⟩, ?_⟩, ⟨fun _ ↦ 0, by norm_num, rfl⟩⟩
    intro h
    have := congrArg (fun f : Fin 1 → I ↦ (f 0 : ℝ)) ((isClosedEmbedding_cube 0).injective h)
    norm_num [mid] at this
  have hVne : ((range (cubeMk 0) \ {p0}) ∩ V).Nonempty := by
    refine ⟨cubeMk 0 (fun _ ↦ 1), ⟨⟨fun _ ↦ 1, rfl⟩, ?_⟩, ⟨fun _ ↦ 1, by norm_num, rfl⟩⟩
    intro h
    have := congrArg (fun f : Fin 1 → I ↦ (f 0 : ℝ)) ((isClosedEmbedding_cube 0).injective h)
    norm_num [mid] at this
  obtain ⟨z, -, ⟨x, hx, rfl⟩, ⟨y, hy, hyx⟩⟩ := hconn_p0 U V hUo hVo hcov hUne hVne
  have hxy : y = x := (isClosedEmbedding_cube 0).injective hyx
  subst hxy
  have h1 : (y 0 : ℝ) < 1 / 2 := hx
  have h2 : 1 / 2 < (y 0 : ℝ) := hy
  linarith

/-- `DisjointCubes` is not rigid. -/
theorem not_rigidSpace : ¬RigidSpace DisjointCubes := by
  rintro ⟨hrig⟩
  let flipDisj : DisjointCubes → DisjointCubes
    | ⟨0, x⟩ => ⟨0, fun i ↦ unitInterval.symm (x i)⟩
    | ⟨n + 1, x⟩ => ⟨n + 1, x⟩
  have hflip_inv : ∀ x, flipDisj (flipDisj x) = x := by
    rintro ⟨_ | n, x⟩
    · refine Sigma.ext rfl (heq_of_eq (funext fun i ↦ ?_))
      simp [flipDisj]
    · rfl
  have hflip_cont : Continuous flipDisj := by
    refine continuous_sigma fun n ↦ ?_
    cases n with
    | zero =>
      exact (isClosedEmbedding_cube 0).continuous.comp
        (continuous_pi fun i ↦ continuous_symm.comp (continuous_apply i))
    | succ n =>
      exact (isClosedEmbedding_cube (n + 1)).continuous
  let e : DisjointCubes ≃ₜ DisjointCubes :=
    { toFun := flipDisj
      invFun := flipDisj
      left_inv := hflip_inv
      right_inv := hflip_inv
      continuous_toFun := hflip_cont
      continuous_invFun := hflip_cont }
  have h0 : e (cubeMk 0 (fun _ ↦ 0)) = cubeMk 0 (fun _ ↦ 0) :=
    congrArg (fun f : DisjointCubes ≃ₜ DisjointCubes ↦ f (cubeMk 0 (fun _ ↦ 0))) (hrig e)
  have h1 := (isClosedEmbedding_cube 0).injective (by simpa [e, flipDisj, cubeMk] using h0)
  exact zero_ne_one (congrFun h1 0).symm

/-- `DisjointCubes` is countable-dimensional. -/
theorem countableDimensionalSpace : CountableDimensionalSpace DisjointCubes := by
  let I_idx := Σ n : ℕ, (Fin (n + 1) → Bool)
  have _ : Countable I_idx := inferInstance
  have _ : Nonempty I_idx := ⟨⟨0, fun _ ↦ false⟩⟩
  obtain ⟨enum, henum⟩ := exists_surjective_nat I_idx
  let piece : I_idx → Set DisjointCubes
    | ⟨n, b⟩ => cubeMk n '' cubePiece (n + 1) b
  have hpiece_zd : ∀ idx : I_idx, ZeroDimensionalSpace (piece idx) := fun idx ↦ by
    rcases idx with ⟨n, b⟩
    change ZeroDimensionalSpace (cubeMk n '' cubePiece (n + 1) b : Set DisjointCubes)
    have _ : ZeroDimensionalSpace (cubePiece (n + 1) b) := cubePiece_zeroDimensional (n + 1) b
    have hemb := (isClosedEmbedding_cube n).isEmbedding
    let f : cubePiece (n + 1) b → (cubeMk n '' cubePiece (n + 1) b : Set DisjointCubes) :=
      fun x ↦ ⟨cubeMk n x.val, ⟨x.val, x.property, rfl⟩⟩
    let eHomeo : cubePiece (n + 1) b ≃ₜ (cubeMk n '' cubePiece (n + 1) b : Set DisjointCubes) :=
      { toFun := f
        invFun := fun y ↦ ⟨y.property.choose, y.property.choose_spec.1⟩
        left_inv := fun x ↦ Subtype.ext (hemb.injective (f x).property.choose_spec.2)
        right_inv := fun y ↦ Subtype.ext y.property.choose_spec.2
        continuous_toFun := (hemb.continuous.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := by
          rw [Topology.IsInducing.subtypeVal.continuous_iff]
          rw [hemb.isInducing.continuous_iff]
          have heq : cubeMk n ∘ Subtype.val ∘
              (fun y : (cubeMk n '' cubePiece (n + 1) b : Set DisjointCubes) ↦
                (⟨y.property.choose, y.property.choose_spec.1⟩ : cubePiece (n + 1) b)) =
              Subtype.val := funext fun y ↦ y.property.choose_spec.2
          rw [heq]
          exact continuous_subtypeVal }
    exact (Homeomorph.zeroDimensionalSpace_iff eHomeo).1 inferInstance
  refine ⟨fun k ↦ piece (enum k), ?_, fun k ↦ hpiece_zd (enum k)⟩
  ext ⟨n, y⟩
  simp only [mem_iUnion, mem_univ, iff_true]
  have hy : y ∈ ⋃ b : Fin (n + 1) → Bool, cubePiece (n + 1) b :=
    (iUnion_cubePiece (n + 1)) ▸ trivial
  obtain ⟨b, hb⟩ := mem_iUnion.1 hy
  obtain ⟨k, hk⟩ := henum ⟨n, b⟩
  exact ⟨k, by rw [hk]; exact ⟨y, hb, rfl⟩⟩

end DisjointCubes

end TopologyByExample

end

end _Consolidated_005
