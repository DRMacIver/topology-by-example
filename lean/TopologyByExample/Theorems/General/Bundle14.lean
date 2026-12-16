/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
public import Mathlib.Tactic.NormNum
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.NatEmbedding
import TopologyByExample.ForbiddenTriples.SeparationTransitive
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.DomainTheory.Bundle02
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.RealAndMetric.Bundle08
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.General.Bundle15
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Theorems.CompactHausdorff.Bundle03
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.ZeroSetCompactness

/-!
# `TopologyByExample.Theorems.General.Bundle14`

Consolidated from 13 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.DeletedProduct
section _Consolidated_001

/-!
# Deleted products: the planks are neither normal nor countably paracompact

Let `X` be a T₁ space and `p` a point of `X` such that any countably many neighbourhoods of `p`
have a common point other than `p`; let `Y` be a Hausdorff space and `q` the limit of an injective
sequence `y` of points other than `q`. Then the product `X × Y` with the point `(p, q)` removed is
neither normal nor countably paracompact.

*Not normal.* The sets `A = (X ∖ {p}) × {q}` and `B = {p} × (Y ∖ {q})` are disjoint and closed in
the deleted product. If `U ⊇ B` is open, then for each `n` the points `x` with `(x, y n) ∈ U` form
a neighbourhood of `p`; a point `x ≠ p` common to all of them gives points `(x, y n)` of `U`
converging to `(x, q) ∈ A`, so every open set around `A` meets `U`.

*Not countably paracompact.* The sets `Fₙ = {p} × {y m : m ≥ n}` are closed, decreasing, with
empty intersection. If open sets `Gₙ ⊇ Fₙ` decrease, the same choice of `x` puts `(x, y m)` in
`Gₘ ⊆ Gₙ` for `m ≥ n`, so `(x, q)` lies in the closure of every `Gₙ`.

The hypothesis on `p` holds for the point `ω₁` of `[0, ω₁]` (a countable intersection of
neighbourhoods contains a tail of the countable ordinals), for the new point of a fortissimo space
on an uncountable set (a countable intersection of cocountable sets is cocountable) and for the
point at infinity of the Fort space on an uncountable set (a countable intersection of cofinite
sets is cocountable). With `Y = [0, ω]` and `q = ω` this covers the deleted Tychonoff, Dieudonné
and Thomas planks.

## Main statements

* `TopologyByExample.not_normalSpace_compl_singleton_prod`: the deleted product is not normal.
* `TopologyByExample.not_normalSpace_and_not_countablyParacompactSpace_compl_singleton_prod`: it is
  neither normal nor countably paracompact.
* `TopologyByExample.OmegaOnePlusOne.exists_ne_infty_forall_mem`,
  `TopologyByExample.Fortissimo.exists_ne_point_forall_mem`,
  `TopologyByExample.FortSpaces.exists_ne_infty_forall_mem`: the hypothesis on `p` for the three
  points above.

## Tags

deleted product, plank, normal space, countably paracompact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The row through `y'` of a deleted product, as a map into it: `x ↦ (x, y')` for `y' ≠ q`. -/
private def deletedRow {p : X} {q : Y} (y' : Y) (hy' : y' ≠ q) : X → ({(p, q)}ᶜ : Set (X × Y)) :=
  fun x ↦ ⟨(x, y'), fun h ↦ hy' (congrArg Prod.snd h)⟩

/-- The rows of a deleted product away from `q` are continuous. -/
private theorem continuous_deletedRow {p : X} {q : Y} (y' : Y) (hy' : y' ≠ q) :
    Continuous (deletedRow (p := p) y' hy') :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The column through `x` of a deleted product, as a map into it: `y' ↦ (x, y')` for `x ≠ p`. -/
private def deletedCol {p : X} {q : Y} (x : X) (hx : x ≠ p) : Y → ({(p, q)}ᶜ : Set (X × Y)) :=
  fun y' ↦ ⟨(x, y'), fun h ↦ hx (congrArg Prod.fst h)⟩

/-- The columns of a deleted product away from `p` are continuous. -/
private theorem continuous_deletedCol {p : X} {q : Y} (x : X) (hx : x ≠ p) :
    Continuous (deletedCol (q := q) x hx) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- **A deleted product is not normal.** Let `p ∈ X` and `q ∈ Y` be closed points such that any
countably many neighbourhoods of `p` have a common point other than `p`, and `q` is the limit of a
sequence of points other than `q`. Then `(X × Y) ∖ {(p, q)}` is not normal: `(X ∖ {p}) × {q}` and
`{p} × (Y ∖ {q})` are disjoint closed sets without disjoint neighbourhoods. -/
theorem not_normalSpace_compl_singleton_prod [T1Space X] [T1Space Y] {p : X} {q : Y}
    (hp : ∀ N : ℕ → Set X, (∀ n, N n ∈ 𝓝 p) → ∃ x, x ≠ p ∧ ∀ n, x ∈ N n)
    {y : ℕ → Y} (hyq : ∀ n, y n ≠ q) (hy : Tendsto y atTop (𝓝 q)) :
    ¬NormalSpace ({(p, q)}ᶜ : Set (X × Y)) := by
  intro _
  set D : Set (X × Y) := {(p, q)}ᶜ
  have hA : IsClosed {d : D | d.val.2 = q} :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  have hB : IsClosed {d : D | d.val.1 = p} :=
    isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  have hAB : Disjoint {d : D | d.val.2 = q} {d : D | d.val.1 = p} :=
    disjoint_left.2 fun d h₁ h₂ ↦ d.property (Prod.ext h₂ h₁)
  obtain ⟨V, U, hV, hU, hAV, hBU, hVU⟩ := normal_separation hA hB hAB
  obtain ⟨x, hxp, hx⟩ := hp (fun n ↦ deletedRow (p := p) (y n) (hyq n) ⁻¹' U) fun n ↦
    ((hU.preimage (continuous_deletedRow _ _)).mem_nhds (hBU rfl))
  have ht : Tendsto (fun n ↦ deletedCol (q := q) x hxp (y n)) atTop
      (𝓝 (deletedCol (q := q) x hxp q)) :=
    ((continuous_deletedCol x hxp).tendsto q).comp hy
  obtain ⟨n, hn⟩ := (ht.eventually (hV.mem_nhds (hAV rfl))).exists
  exact disjoint_left.1 hVU hn (hx n)

/-- **A deleted product is neither normal nor countably paracompact.** Let `X` be T₁ and `Y`
Hausdorff, let `p ∈ X` be such that any countably many neighbourhoods of `p` have a common point
other than `p`, and let `y` be an injective sequence in `Y`, converging to `q`, with `y n ≠ q` for
every `n`. Then `(X × Y) ∖ {(p, q)}` is neither normal nor countably paracompact. -/
theorem not_normalSpace_and_not_countablyParacompactSpace_compl_singleton_prod [T1Space X]
    [T2Space Y] {p : X} {q : Y}
    (hp : ∀ N : ℕ → Set X, (∀ n, N n ∈ 𝓝 p) → ∃ x, x ≠ p ∧ ∀ n, x ∈ N n)
    {y : ℕ → Y} (hinj : y.Injective) (hyq : ∀ n, y n ≠ q) (hy : Tendsto y atTop (𝓝 q)) :
    ¬NormalSpace ({(p, q)}ᶜ : Set (X × Y)) ∧
      ¬CountablyParacompactSpace ({(p, q)}ᶜ : Set (X × Y)) := by
  refine ⟨not_normalSpace_compl_singleton_prod hp hyq hy, fun hX ↦ ?_⟩
  set D : Set (X × Y) := {(p, q)}ᶜ
  let F : ℕ → Set D := fun n ↦ {d | d.val.1 = p ∧ d.val.2 ∈ insert q (range fun m ↦ y (n + m))}
  have hFc (n : ℕ) : IsClosed (F n) := by
    have htail : Tendsto (fun m ↦ y (n + m)) atTop (𝓝 q) :=
      hy.comp (tendsto_atTop_atTop_of_monotone (fun _ _ h ↦ Nat.add_le_add_left h n)
        fun m ↦ ⟨m, Nat.le_add_left m n⟩)
    exact (isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)).inter
      (htail.isCompact_insert_range.isClosed.preimage (continuous_snd.comp continuous_subtypeVal))
  have hFa : Antitone F := by
    intro n k hnk d ⟨hd1, hd2⟩
    refine ⟨hd1, ?_⟩
    rcases hd2 with hd2 | ⟨m, hm⟩
    · exact Or.inl hd2
    · refine Or.inr ⟨k - n + m, ?_⟩
      simp only at hm ⊢
      rw [← hm]
      congr 1
      omega
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun d hd ↦ ?_
    rw [mem_iInter] at hd
    have hq : d.val.2 ≠ q := fun h ↦ d.property (Prod.ext (hd 0).1 h)
    obtain ⟨m₀, hm₀⟩ := (hd 0).2.resolve_left hq
    obtain ⟨m₁, hm₁⟩ := (hd (m₀ + 1)).2.resolve_left hq
    have := hinj (hm₀.trans hm₁.symm)
    omega
  obtain ⟨G, hGo, hFG, hGa, hG⟩ := hX.exists_open_iInter_closure_eq_empty hFc hFa hF
  have hmem (m : ℕ) : deletedRow (p := p) (y m) (hyq m) p ∈ G m :=
    hFG m ⟨rfl, Or.inr ⟨0, by simp [deletedRow]⟩⟩
  obtain ⟨x, hxp, hx⟩ := hp (fun m ↦ deletedRow (p := p) (y m) (hyq m) ⁻¹' G m) fun m ↦
    ((hGo m).preimage (continuous_deletedRow _ _)).mem_nhds (hmem m)
  have ht : Tendsto (fun n ↦ deletedCol (q := q) x hxp (y n)) atTop
      (𝓝 (deletedCol (q := q) x hxp q)) :=
    ((continuous_deletedCol x hxp).tendsto q).comp hy
  have hcl (n : ℕ) : deletedCol (q := q) x hxp q ∈ closure (G n) :=
    mem_closure_of_tendsto ht (eventually_atTop.2 ⟨n, fun m hm ↦ hGa hm (hx m)⟩)
  have : deletedCol (q := q) x hxp q ∈ ⋂ n, closure (G n) := mem_iInter.2 hcl
  rwa [hG] at this

/-- In `[0, ω₁]`, modelled as `OnePoint OmegaOne`, any countably many neighbourhoods of `ω₁` have
a common countable ordinal: each contains every countable ordinal above some bound, and a countable
set of bounds is bounded. -/
theorem OmegaOnePlusOne.exists_ne_infty_forall_mem (N : ℕ → Set (OnePoint OmegaOne))
    (hN : ∀ n, N n ∈ 𝓝 (OnePoint.infty : OnePoint OmegaOne)) :
    ∃ x, x ≠ OnePoint.infty ∧ ∀ n, x ∈ N n := by
  choose b hb using fun n ↦ TychonoffPlank.exists_forall_lt_mem_of_mem_nhds_infty (hN n)
  obtain ⟨β, -, hβ⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ b
  exact ⟨β, OnePoint.coe_ne_infty β, fun n ↦ hb n β (hβ n)⟩

/-- In a fortissimo space on an uncountable set, any countably many neighbourhoods of the new
point have a common point other than it: each has countable complement. -/
theorem Fortissimo.exists_ne_point_forall_mem {Z : Type*} [Uncountable Z]
    (N : ℕ → Set (Fortissimo Z)) (hN : ∀ n, N n ∈ 𝓝 (Fortissimo.point : Fortissimo Z)) :
    ∃ x, x ≠ Fortissimo.point ∧ ∀ n, x ∈ N n := by
  have hc : (⋃ n, (Fortissimo.some ⁻¹' N n)ᶜ).Countable :=
    countable_iUnion fun n ↦ (Fortissimo.mem_nhds_point_iff.1 (hN n)).2
  obtain ⟨z, hz⟩ : (⋃ n, (Fortissimo.some ⁻¹' N n)ᶜ)ᶜ.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    exact _root_.not_countable (countable_univ_iff.1 (h ▸ hc))
  refine ⟨z, Fortissimo.some_ne_point z, fun n ↦ ?_⟩
  simp only [mem_compl_iff, mem_iUnion, mem_preimage, not_exists, not_not] at hz
  exact hz n

/-- In the Fort space `OnePoint Z` on an uncountable discrete space `Z`, any countably many
neighbourhoods of the point at infinity have a common point other than it: each has finite
complement. -/
theorem FortSpaces.exists_ne_infty_forall_mem {Z : Type*} [TopologicalSpace Z] [DiscreteTopology Z]
    [Uncountable Z] (N : ℕ → Set (OnePoint Z))
    (hN : ∀ n, N n ∈ 𝓝 (OnePoint.infty : OnePoint Z)) :
    ∃ x, x ≠ OnePoint.infty ∧ ∀ n, x ∈ N n := by
  have hfin (n : ℕ) : ((↑) ⁻¹' N n : Set Z)ᶜ.Finite := by
    have h := hN n
    rw [FortSpaces.nhds_infty_eq_cofinite, mem_sup, mem_map] at h
    exact h.1
  have hc : (⋃ n, ((↑) ⁻¹' N n : Set Z)ᶜ).Countable :=
    countable_iUnion fun n ↦ (hfin n).countable
  obtain ⟨z, hz⟩ : (⋃ n, ((↑) ⁻¹' N n : Set Z)ᶜ)ᶜ.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    exact _root_.not_countable (countable_univ_iff.1 (h ▸ hc))
  refine ⟨z, OnePoint.coe_ne_infty z, fun n ↦ ?_⟩
  simp only [mem_compl_iff, mem_iUnion, mem_preimage, not_exists, not_not] at hz
  exact hz n

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.Door
section _Consolidated_002

/-!
# Door, Toronto and Artinian spaces

We also consider cofinite topologies and spaces with only finitely many open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

/-- Every subset is open or closed. -/
class DoorSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Test an arbitrary subset. -/
  out : ∀ s : Set X, IsOpen s ∨ IsClosed s

/-- Every subspace of full cardinality is homeomorphic to the space. -/
class TorontoSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- A homeomorphism exists whenever a bijection does. -/
  out : ∀ s : Set X, Nonempty (X ≃ s) → Nonempty (X ≃ₜ s)

/-- A space with the cofinite topology. -/
class HasCofiniteTopology (X : Type*) [TopologicalSpace X] : Prop where
  /-- Nonempty open sets are exactly the nonempty sets with finite complement. -/
  out : ∀ s : Set X, IsOpen s ↔ s.Nonempty → sᶜ.Finite

/-- The descending chain condition on open sets. -/
abbrev ArtinianSpace (X : Type*) [TopologicalSpace X] : Prop :=
  WellFoundedLT (Opens X)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace DoorSpace

/-- The door property passes to subspaces. -/
theorem of_embedding {f : X → Y} (hf : IsEmbedding f) [DoorSpace Y] : DoorSpace X := by
  constructor
  intro s
  rcases out (f '' s) with h | h
  · exact Or.inl (by simpa only [preimage_image_eq _ hf.injective] using h.preimage hf.continuous)
  · exact Or.inr (by simpa only [preimage_image_eq _ hf.injective] using h.preimage hf.continuous)

/-- The door property is invariant under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : DoorSpace X ↔ DoorSpace Y :=
  ⟨fun _ ↦ of_embedding e.symm.isEmbedding, fun _ ↦ of_embedding e.isEmbedding⟩

/-- A singleton or its complement distinguishes any two distinct points. -/
theorem t0 [DoorSpace X] : T0Space X := by
  refine ⟨fun x y h ↦ ?_⟩
  rcases out ({x} : Set X) with ho | hc
  · exact ((h.mem_open_iff ho).mp (mem_singleton x)).symm
  · exact ((h.mem_closed_iff hc).mp (mem_singleton x)).symm

/-- Every discrete space is a door space. -/
theorem of_discrete [DiscreteTopology X] : DoorSpace X := ⟨fun s ↦ Or.inl (isOpen_discrete s)⟩

/-- One of a set and its complement avoids the only nonisolated point. -/
theorem of_almostDiscrete [AlmostDiscreteSpace X] : DoorSpace X := by
  obtain ⟨p, _, h⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  constructor
  intro s
  by_cases hp : p ∈ s
  · exact Or.inr (isOpen_compl_iff.mp
      (isOpen_of_forall_ne_isOpen_singleton h (not_not.mpr hp : p ∉ sᶜ)))
  · exact Or.inl (isOpen_of_forall_ne_isOpen_singleton h hp)

/-- Nonisolated points of a door space cannot have disjoint open neighbourhoods. -/
theorem not_separated [DoorSpace X] {x y : X} (hx : ¬IsOpen ({x} : Set X))
    (hy : ¬IsOpen ({y} : Set X)) {U V : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (hxu : x ∈ U) (hyv : y ∈ V) (hd : Disjoint U V) : False := by
  let A := insert x (V \ {y})
  rcases out A with h | h
  · apply hx
    have he : U ∩ A = {x} := by
      ext z
      exact ⟨fun hz ↦ hz.2.resolve_right fun ha ↦ disjoint_left.mp hd hz.1 ha.1,
        fun hz ↦ ⟨(show z = x from hz).symm ▸ hxu, Or.inl hz⟩⟩
    exact he ▸ hu.inter h
  · apply hy
    have he : V ∩ Aᶜ = {y} := by
      ext z
      constructor
      · exact fun hz ↦ by_contra fun hn ↦ hz.2 (Or.inr ⟨hz.1, hn⟩)
      · rintro rfl
        exact ⟨hyv, fun ha ↦ ha.elim
          (fun he ↦ disjoint_left.mp hd (he.symm ▸ hxu) hyv) (fun h' ↦ h'.2 rfl)⟩
    exact he ▸ hv.inter h.isOpen_compl

/-- A nondiscrete Hausdorff door space has exactly one nonisolated point. -/
theorem almostDiscrete [DoorSpace X] [T2Space X] (h : ¬DiscreteTopology X) :
    AlmostDiscreteSpace X := by
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at h
  obtain ⟨x, hx⟩ := h
  refine ⟨⟨x, hx, fun y hy ↦ by_contra fun hn ↦ ?_⟩⟩
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := t2_separation hy.symm
  exact not_separated hx hn hu hv hxu hyv hd

end DoorSpace

/-- Every nonempty open set of a particular point topology contains its particular point. -/
theorem ClosedExtension.doorSpace [DiscreteTopology X] : DoorSpace (ClosedExtension X) := by
  constructor
  intro s
  by_cases h : point ∈ s
  · exact Or.inl ((isOpen_iff_of_point_mem h).mpr (isOpen_discrete _))
  · exact Or.inr (isOpen_compl_iff.mp ((isOpen_iff_of_point_mem
      (show point ∈ sᶜ from h)).mpr (isOpen_discrete _)))

/-- An ultrafilter chooses one of each complementary pair. -/
theorem UltrafilterTopology.doorSpace {F : Ultrafilter ℕ} : DoorSpace (UltrafilterTopology F) := by
  constructor
  intro s
  rcases (filter F).mem_or_compl_mem s with h | h
  · exact Or.inl (isOpen_iff.mpr (Or.inl h))
  · exact Or.inr (isOpen_compl_iff.mp (isOpen_iff.mpr (Or.inl h)))

namespace TorontoSpace

/-- Transport the subspace and its cardinality across a homeomorphism. -/
theorem of_homeomorph (e : X ≃ₜ Y) [TorontoSpace X] : TorontoSpace Y := by
  constructor
  rintro s ⟨f⟩
  let g : (e ⁻¹' s : Set X) ≃ₜ s := e.subtype fun _ ↦ Iff.rfl
  obtain ⟨h⟩ := out _ ⟨(e.toEquiv.trans f).trans g.symm.toEquiv⟩
  exact ⟨(e.symm.trans h).trans g⟩

/-- The Toronto property is invariant under homeomorphisms. -/
theorem invariant (e : X ≃ₜ Y) : TorontoSpace X ↔ TorontoSpace Y :=
  ⟨fun _ ↦ of_homeomorph e, fun _ ↦ of_homeomorph e.symm⟩

/-- In finite spaces the only subspace of full size is the whole space. -/
theorem of_finite [Finite X] : TorontoSpace X := by
  constructor
  rintro s ⟨e⟩
  have hs : s = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨y, rfl⟩ := Finite.surjective_of_injective
      (Subtype.val_injective.comp e.injective) x
    exact (e y).property
  subst s
  exact ⟨(Homeomorph.Set.univ X).symm⟩

/-- Every bijection between discrete spaces is a homeomorphism. -/
theorem of_discrete [DiscreteTopology X] : TorontoSpace X := by
  constructor
  rintro s ⟨e⟩
  exact ⟨⟨e, continuous_of_discreteTopology, continuous_of_discreteTopology⟩⟩

/-- Every bijection between indiscrete spaces is a homeomorphism. -/
theorem of_indiscrete [IndiscreteTopology X] : TorontoSpace X := by
  constructor
  rintro s ⟨e⟩
  exact ⟨⟨e, continuous_of_indiscreteTopology, continuous_of_indiscreteTopology⟩⟩

end TorontoSpace

namespace HasCofiniteTopology

/-- The cofinite topology is inherited by subspaces. -/
theorem of_embedding {f : X → Y} (hf : IsEmbedding f) [HasCofiniteTopology Y] :
    HasCofiniteTopology X := by
  constructor
  intro s
  constructor
  · intro ho hs
    obtain ⟨U, hu, rfl⟩ := hf.isInducing.isOpen_iff.mp ho
    exact ((out U).mp hu (hs.elim fun x hx ↦ ⟨f x, hx⟩)).preimage hf.injective.injOn
  · intro h
    by_cases hn : s.Nonempty
    · have ho : IsOpen (f '' sᶜ)ᶜ :=
        (out _).mpr fun _ ↦ by simpa using (h hn).image f
      simpa [preimage_image_eq _ hf.injective] using ho.preimage hf.continuous
    · rw [not_nonempty_iff_eq_empty.mp hn]
      exact isOpen_empty

/-- Invariance of the cofinite topology. -/
theorem invariant (e : X ≃ₜ Y) : HasCofiniteTopology X ↔ HasCofiniteTopology Y :=
  ⟨fun _ ↦ of_embedding e.symm.isEmbedding, fun _ ↦ of_embedding e.isEmbedding⟩

/-- A bijection between cofinite spaces is a homeomorphism. -/
def homeomorph [HasCofiniteTopology X] [HasCofiniteTopology Y] (e : X ≃ Y) : X ≃ₜ Y where
  toEquiv := e
  continuous_toFun := ⟨fun s hs ↦ (out _).mpr fun h ↦
    ((out s).mp hs (h.elim fun x hx ↦ ⟨e x, hx⟩)).preimage e.injective.injOn⟩
  continuous_invFun := ⟨fun s hs ↦ (out _).mpr fun h ↦
    ((out s).mp hs (h.elim fun x hx ↦ ⟨e.symm x, hx⟩)).preimage e.symm.injective.injOn⟩

/-- Cofinite spaces are Toronto. -/
theorem toronto [HasCofiniteTopology X] : TorontoSpace X := by
  constructor
  rintro s ⟨e⟩
  have : HasCofiniteTopology s := of_embedding IsEmbedding.subtypeVal
  exact ⟨homeomorph e⟩

/-- Transpositions are autohomeomorphisms in the cofinite topology. -/
theorem homogeneous [HasCofiniteTopology X] : HomogeneousSpace X := by
  classical
  exact ⟨fun x y ↦ ⟨homeomorph (Equiv.swap x y), Equiv.swap_apply_left _ _⟩⟩

/-- Complements of singletons are open. -/
theorem t1 [HasCofiniteTopology X] : T1Space X :=
  ⟨fun x ↦ isOpen_compl_iff.mp ((out _).mpr fun _ ↦ by simp)⟩

/-- Finite discrete spaces have the cofinite topology. -/
theorem of_finite_discrete [Finite X] [DiscreteTopology X] : HasCofiniteTopology X :=
  ⟨fun _ ↦ iff_of_true (isOpen_discrete _) fun _ ↦ toFinite _⟩

/-- The canonical cofinite topology. -/
theorem canonical {A : Type*} : HasCofiniteTopology (_root_.CofiniteTopology A) :=
  ⟨fun _ ↦ _root_.CofiniteTopology.isOpen_iff⟩

/-- Every subspace of a cofinite space is compact. -/
theorem noetherian [HasCofiniteTopology X] : NoetherianSpace X := by
  have := canonical (A := X)
  have e := homeomorph (_root_.CofiniteTopology.of (X := X))
  exact (noetherianSpace_iff_of_homeomorph e).mpr
    (noetherianSpace_iff_isCompact.mpr fun s ↦ CofiniteTopology.isCompact s)

end HasCofiniteTopology

namespace FiniteOpens

/-- A homeomorphism induces a bijection on open sets. -/
theorem invariant (e : X ≃ₜ Y) : Finite (Opens X) ↔ Finite (Opens Y) :=
  e.opensCongr.toEquiv.finite_iff

/-- A finite underlying set has only finitely many subsets. -/
theorem of_finite [Finite X] : Finite (Opens X) :=
  Finite.of_injective (fun U : Opens X ↦ (U : Set X)) SetLike.coe_injective

/-- An indiscrete space has at most two opens. -/
theorem of_indiscrete [IndiscreteTopology X] : Finite (Opens X) := by
  apply Finite.of_injective (fun U : Opens X ↦ (U : Set X) = ∅)
  intro U V h
  apply SetLike.coe_injective
  rcases (_root_.IndiscreteTopology.isOpen_iff _).mp U.isOpen with hu | hu
  · exact hu.trans ((Iff.of_eq h).mp hu).symm
  rcases (_root_.IndiscreteTopology.isOpen_iff _).mp V.isOpen with hv | hv
  · exact ((Iff.of_eq h).mpr hv).trans hv.symm
  exact hu.trans hv.symm

/-- Open sets separate points in a T₀ space. -/
theorem finite [T0Space X] (h : Finite (Opens X)) : Finite X := by
  apply Finite.of_injective (fun x : X ↦ {U : Opens X | x ∈ U})
  intro x y he
  exact Inseparable.eq (inseparable_iff_forall_isOpen.mpr fun s hs ↦
    Set.ext_iff.mp he ⟨s, hs⟩)

/-- All opens together form a finite basis. -/
theorem secondCountable (h : Finite (Opens X)) : SecondCountableTopology X := by
  apply isTopologicalBasis_opens.secondCountableTopology
  apply Set.Countable.mono _ (Set.countable_range (fun U : Opens X ↦ (U : Set X)))
  exact fun U hu ↦ ⟨⟨U, hu⟩, rfl⟩

/-- The ascending chain condition holds in a finite poset. -/
theorem noetherian (h : Finite (Opens X)) : NoetherianSpace X :=
  inferInstanceAs (WellFoundedGT (Opens X))

/-- The descending chain condition holds in a finite poset. -/
theorem artinian (h : Finite (Opens X)) : ArtinianSpace X :=
  inferInstanceAs (WellFoundedLT (Opens X))

end FiniteOpens

namespace ArtinianSpace

/-- A homeomorphism preserves the inclusion order on open sets. -/
theorem invariant (e : X ≃ₜ Y) : ArtinianSpace X ↔ ArtinianSpace Y :=
  ⟨fun _ ↦ e.opensCongr.symm.strictMono.wellFoundedLT,
    fun _ ↦ e.opensCongr.strictMono.wellFoundedLT⟩

/-- A minimal open superset of an intersection of opens is the intersection itself. -/
theorem alexandrov [h : ArtinianSpace X] : AlexandrovDiscrete X := by
  constructor
  intro S hS
  obtain ⟨U, hu, hm⟩ := h.exists_minimal {U : Opens X | ⋂₀ S ⊆ U}
    ⟨⊤, subset_univ _⟩
  have he : (U : Set X) = ⋂₀ S := by
    refine Subset.antisymm (subset_sInter fun V hv ↦ ?_) hu
    exact le_trans (hm (y := U ⊓ ⟨V, hS V hv⟩)
      (subset_inter hu (sInter_subset_of_mem hv)) inf_le_left) inf_le_right
  exact he ▸ U.isOpen

/-- Every subset of an Artinian space has a finite dense subset. -/
theorem finite_dense [h : ArtinianSpace X] (s : Set X) :
    ∃ F : Set X, F ⊆ s ∧ F.Finite ∧ s ⊆ closure F := by
  let U (F : Set X) : Opens X := ⟨(closure F)ᶜ, isClosed_closure.isOpen_compl⟩
  obtain ⟨_, ⟨F, ⟨hf, hfin⟩, rfl⟩, hm⟩ := h.exists_minimal (U '' {F | F ⊆ s ∧ F.Finite})
    ⟨_, ∅, ⟨empty_subset _, finite_empty⟩, rfl⟩
  refine ⟨F, hf, hfin, fun x hx ↦ by_contra fun hn ↦ ?_⟩
  have hle : U F ≤ U (insert x F) := hm ⟨_, ⟨insert_subset hx hf, hfin.insert x⟩, rfl⟩
    (compl_subset_compl.mpr (closure_mono (subset_insert _ _)))
  exact (show x ∉ closure (insert x F) from hle hn) (subset_closure (mem_insert _ _))

/-- In a T₁ space a finite dense subset is the whole space. -/
theorem finite [ArtinianSpace X] [T1Space X] : Finite X := by
  obtain ⟨F, _, hf, hd⟩ := finite_dense (univ : Set X)
  rw [hf.isClosed.closure_eq] at hd
  exact finite_univ_iff.mp (hf.subset hd)

/-- Finite dense subsets witness hereditary separability. -/
theorem hereditarilySeparable [ArtinianSpace X] : HereditarilySeparableSpace X := by
  constructor
  intro s
  obtain ⟨F, hf, hfin, hd⟩ := finite_dense s
  refine ⟨⟨Subtype.val ⁻¹' F, (hfin.preimage Subtype.val_injective.injOn).countable,
    IsInducing.subtypeVal.dense_iff.mpr fun x ↦ ?_⟩⟩
  rw [image_preimage_eq_of_subset (by simpa using hf : F ⊆ range (Subtype.val : s → X))]
  exact hd x.property

/-- A minimal open set meeting a subspace in a T₀ space isolates a point there. -/
theorem scattered [h : ArtinianSpace X] [T0Space X] : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  obtain ⟨U, ⟨x, hx, hxs⟩, hm⟩ := h.exists_minimal {U : Opens X | ((U : Set X) ∩ s).Nonempty}
    ⟨⊤, hs.mono (subset_inter (subset_univ _) subset_rfl)⟩
  have all : ∀ y ∈ (U : Set X) ∩ s, ∀ V : Set X, IsOpen V → y ∈ V → (U : Set X) ⊆ V := by
    intro y hy V hv hyv
    have le : U ≤ U ⊓ ⟨V, hv⟩ := hm ⟨y, ⟨hy.1, hyv⟩, hy.2⟩ inf_le_left
    exact le.trans inf_le_right
  exact ⟨x, hxs, U, U.isOpen.mem_nhds hx, fun y hy ↦
    Inseparable.eq (inseparable_iff_forall_isOpen.mpr fun V hv ↦
      ⟨fun h ↦ all y hy V hv h hx, fun h ↦ all x ⟨hx, hxs⟩ V hv h hy.1⟩)⟩

end ArtinianSpace

namespace ArtinianSpace

/-- A well-ordered chain suffices if the rest of the space is finite. -/
theorem of_chain {A : Type*} [LinearOrder A] [WellFoundedLT A] (f : A → X)
    (h : ∀ U : Opens X, _root_.IsLowerSet (f ⁻¹' (U : Set X)))
    (E : Set X) (he : E.Finite)
    (heq : ∀ U V : Opens X, U ≤ V → (V : Set X) ∩ E ⊆ U →
      f ⁻¹' (V : Set X) ⊆ f ⁻¹' (U : Set X) → V ≤ U) : ArtinianSpace X := by
  apply WellFounded.wellFoundedLT_iff_exists_minimal.mpr
  intro S hs
  let n (U : Opens X) := ((U : Set X) ∩ E).ncard
  obtain ⟨k, ⟨V, hv, rfl⟩, hk⟩ := wellFounded_lt.has_min (n '' S) (hs.image n)
  let T := {U ∈ S | n U = n V}
  have hm : ∃ U ∈ T, ∀ W ∈ T, f ⁻¹' (U : Set X) ⊆ f ⁻¹' (W : Set X) := by
    let B := {a | ∃ W ∈ T, f a ∉ W}
    by_cases hb : B.Nonempty
    · obtain ⟨a, ⟨U, hu, ha⟩, hm⟩ := wellFounded_lt.has_min B hb
      refine ⟨U, hu, fun W hw b hb ↦ by_contra fun hn ↦ ?_⟩
      exact ha (h U (le_of_not_gt (hm b ⟨W, hw, hn⟩)) hb)
    · exact ⟨V, ⟨hv, rfl⟩, fun W hw b _ ↦ by_contra fun hn ↦ hb ⟨b, W, hw, hn⟩⟩
  obtain ⟨U, ⟨hu, hn⟩, hm⟩ := hm
  refine ⟨U, hu, fun W hw hle ↦ ?_⟩
  have hw' : (U : Set X) ∩ E ⊆ (W : Set X) ∩ E := by
    by_contra hne
    apply hk (n W) ⟨W, hw, rfl⟩
    rw [← hn]
    exact ncard_lt_ncard ⟨inter_subset_inter hle subset_rfl, hne⟩ (he.inter_of_right _)
  exact heq W U hle (hw'.trans inter_subset_left)
    (hm W ⟨hw, (congrArg Set.ncard (Subset.antisymm
      (inter_subset_inter hle subset_rfl) hw')).trans hn⟩)

/-- A topology of lower sets on a well-order satisfies the descending chain condition. -/
theorem of_lower [LinearOrder X] [WellFoundedLT X]
    (h : ∀ U : Opens X, _root_.IsLowerSet (U : Set X)) : ArtinianSpace X :=
  of_chain id h ∅ finite_empty (fun _ _ _ _ he ↦ he)

/-- Indiscrete factors do not affect the descending chain condition. -/
theorem prod_indiscrete [ArtinianSpace X] [IndiscreteTopology Y] (y : Y) :
    ArtinianSpace (X × Y) := by
  let f : Opens (X × Y) → Opens X := fun U ↦
    ⟨(fun x ↦ (x, y)) ⁻¹' U, U.isOpen.preimage (continuous_id.prodMk continuous_const)⟩
  suffices StrictMono f from this.wellFoundedLT
  intro U V huv
  refine ⟨fun _ h ↦ huv.le h, fun h ↦ huv.not_ge ?_⟩
  rintro ⟨x, z⟩ hx
  have hz : Inseparable (x, z) (x, y) := Inseparable.prod (Inseparable.refl x)
    (indiscrete_iff_forall_inseparable.mp inferInstance z y)
  exact (hz.mem_open_iff U.isOpen).mpr (h ((hz.mem_open_iff V.isOpen).mp hx))

end ArtinianSpace

/-- In the left ray space on ω₁ all opens are lower sets. -/
theorem LeftRay.artinian : ArtinianSpace LeftRay :=
  ArtinianSpace.of_lower fun U ↦ Topology.IsLowerSet.isOpen_iff_isLowerSet.mp U.isOpen

/-- In a reverse well-order the upper sets are well-ordered by inclusion. -/
theorem RightOrderTopologies.artinian {A : Type*} [LinearOrder A] [WellFoundedGT A] :
    ArtinianSpace (WithUpper A) := by
  have : WellFoundedLT (WithUpper A)ᵒᵈ := ‹WellFoundedGT A›
  exact ArtinianSpace.of_lower (X := (WithUpper A)ᵒᵈ) fun U ↦
    fun {_ _} h hx ↦ IsUpper.isUpperSet_of_isOpen (α := WithUpper A) U.isOpen h hx

/-- The well-order of the levels controls the open sets. -/
theorem NestedIntervalContinuum.artinian : ArtinianSpace Space := by
  have := RightOrderTopologies.artinian (A := ℕᵒᵈ)
  exact ArtinianSpace.prod_indiscrete (WithTopology.toTopology ⊤ (0 : ℝ))

/-- The descending chain condition can be checked on the chain of fractions and three points. -/
theorem PosetTwoZeros.artinian : ArtinianSpace PosetTwoZeros := by
  apply ArtinianSpace.of_chain frac _ {neg, zero₀, zero₁} (by simp)
  · intro U V _ he h x hx
    cases x with
    | frac n => exact h (show n ∈ frac ⁻¹' (V : Set PosetTwoZeros) from hx)
    | _ => exact he ⟨hx, by simp⟩
  · intro U a b hab hb
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp U.isOpen
      (show frac a ≤ frac b from hab) hb

/-- All prime points are isolated, so a dense set cannot be finite. -/
theorem DivisorTopology.not_artinian : ¬ ArtinianSpace DivisorTopology := by
  intro h
  obtain ⟨F, _, hf, hd⟩ := ArtinianSpace.finite_dense (univ : Set DivisorTopology)
  obtain ⟨b, hb⟩ := (hf.image val).bddAbove
  obtain ⟨p, hp, hprime⟩ := Nat.exists_infinite_primes (b + 1)
  let x : DivisorTopology := ⟨p, hprime.two_le⟩
  obtain ⟨y, hy, hyf⟩ := mem_closure_iff.mp (hd (mem_univ x)) {x}
    ((isOpen_singleton_iff x).mpr hprime) rfl
  have : p ≤ b := hb ⟨y, hyf, congrArg val (show y = x from hy)⟩
  omega

namespace CocountableTopology

variable {A : Type*}

/-- Every bijection onto a subspace of the cocountable topology is a homeomorphism. -/
theorem toronto : TorontoSpace (CocountableTopology A) := by
  constructor
  rintro s ⟨e⟩
  refine ⟨⟨e, continuous_iff_isClosed.mpr ?_, continuous_iff_isClosed.mpr ?_⟩⟩
  · intro V hv
    obtain ⟨U, hu, rfl⟩ := isClosed_induced_iff.mp hv
    rcases isClosed_iff.mp hu with rfl | h
    · simp
    · exact ((h.preimage Subtype.val_injective).preimage e.injective).isClosed_cocountableTopology
  · intro U hu
    rcases isClosed_iff.mp hu with rfl | h
    · simp
    · exact isClosed_induced_iff.mpr ⟨_, ((h.preimage e.symm.injective).image
        (Subtype.val : s → CocountableTopology A)).isClosed_cocountableTopology,
        preimage_image_eq _ Subtype.val_injective⟩

/-- An uncountable set splits into two uncountable parts. -/
theorem not_door [Uncountable A] : ¬ DoorSpace (CocountableTopology A) := by
  intro h
  obtain ⟨e⟩ : Nonempty ((A × A) ≃ A) := Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mul_eq_self (Cardinal.aleph0_le_mk A)])
  obtain ⟨x, y, hxy⟩ := exists_pair_ne A
  let f (a b : A) := of (e (a, b))
  have inj (a : A) : Function.Injective (f a) :=
    fun _ _ h ↦ (Prod.mk.inj (e.injective (of.injective h))).2
  have hdis : range (f y) ⊆ (range (f x))ᶜ := by
    rintro _ ⟨b, rfl⟩ ⟨a, ha⟩
    exact hxy (Prod.mk.inj (e.injective (of.injective ha))).1
  have hn (a : A) : ¬ (range (f a)).Countable := by
    intro ha
    have hc := ha.preimage (inj a)
    rw [preimage_range] at hc
    exact not_countable_univ hc
  rcases DoorSpace.out (range (f x)) with ho | hc
  · exact hn y (((isOpen_iff.mp ho) (range_nonempty _)).mono hdis)
  · exact hn x (isOpen_iff.mp hc.isOpen_compl ((range_nonempty _).mono hdis) |>
      fun h ↦ by simpa using h)

end CocountableTopology

/-- Deleting the extra point leaves a Hausdorff subspace of full size. -/
theorem RealsCocountablePoint.not_toronto : ¬ TorontoSpace RealsCocountablePoint := by
  intro h
  obtain ⟨e⟩ := TorontoSpace.out (range ofReal) (Cardinal.eq.mp (by
    change Cardinal.mk (Option ℝ) = Cardinal.mk (range ofReal)
    rw [Cardinal.mk_range_eq _ ofReal_injective, Cardinal.mk_option,
      Cardinal.add_one_eq (Cardinal.aleph0_le_mk ℝ)]))
  exact not_t2Space (isOpenEmbedding_ofReal.isEmbedding.toHomeomorph.trans e.symm).t2Space

/-- The second limit ordinal space contains two distinct nonisolated points. -/
theorem OrdinalSpace.secondLimit_not_door : ¬ DoorSpace (Iio secondLimitSuccessor) := by
  intro h
  have hn (x : Iio secondLimitSuccessor) (hx : Order.IsSuccLimit x.val) :
      ¬IsOpen ({x} : Set (Iio secondLimitSuccessor)) := by
    intro ho
    have hi := isOpen_Iio.isOpenEmbedding_subtypeVal.isOpenMap _ ho
    rw [image_singleton] at hi
    exact SuccOrder.isOpen_singleton_iff.mp hi hx
  let x : Iio secondLimitSuccessor := ⟨Ordinal.omega0, omega_lt_secondLimitSuccessor⟩
  let y : Iio secondLimitSuccessor := ⟨Ordinal.omega0 * 2,
    show Ordinal.omega0 * 2 < Ordinal.omega0 * 2 + 1 from Order.lt_add_one_iff.mpr le_rfl⟩
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation
    (show x ≠ y from fun he ↦ omega0_lt_omega0_mul_two.ne (congrArg Subtype.val he))
  exact DoorSpace.not_separated (hn x Ordinal.isSuccLimit_omega0)
    (hn y (by change Order.IsSuccLimit (Ordinal.omega0.{0} * 2)
              rw [Ordinal.mul_two]
              exact Ordinal.isSuccLimit_add _ Ordinal.isSuccLimit_omega0)) hu hv hx hy hd

/-- Distinct summands contain nonisolated points with disjoint neighbourhoods. -/
theorem CountableSumSierpinski.not_door : ¬ DoorSpace (ℕ × Prop) := by
  intro h
  have hn (n : ℕ) : ¬ IsOpen ({(n, False)} : Set (ℕ × Prop)) := by
    intro ho
    have ht := ho.preimage (show Continuous (fun p : Prop ↦ (n, p)) from
      continuous_const.prodMk continuous_id)
    have : (n, True) = (n, False) := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp ht
      (show False ≤ True from fun _ ↦ trivial) rfl
    simp at this
  exact DoorSpace.not_separated (hn 0) (hn 1) ((isOpen_discrete {0}).preimage continuous_fst)
    ((isOpen_discrete {1}).preimage continuous_fst) rfl rfl
    (disjoint_left.mpr fun z hz hz' ↦ zero_ne_one ((show z.1 = 0 from hz).symm.trans hz'))

/-- A middle point of the diamond is neither open nor closed. -/
theorem SierpinskiSquare.not_door : ¬ DoorSpace (Prop × Prop) := by
  have := SierpinskiSquare.isUpperSet
  intro h
  rcases DoorSpace.out ({(True, False)} : Set (Prop × Prop)) with ho | hc
  · have : (True, True) = (True, False) :=
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp ho
        (show (True, False) ≤ (True, True) from le_top) rfl
    simp at this
  · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hc.isOpen_compl
      (show (False, False) ≤ (True, False) from bot_le) (by simp) rfl

/-- The middle point of the three-element chain is neither open nor closed. -/
theorem RightOrderTopologies.three_not_door : ¬ DoorSpace (WithUpper (Fin 3)) := by
  intro h
  let f := WithUpper.toUpper (α := Fin 3)
  rcases DoorSpace.out ({f 1} : Set (WithUpper (Fin 3))) with ho | hc
  · exact (by decide : (2 : Fin 3) ≠ 1) (f.injective
      (IsUpper.isUpperSet_of_isOpen ho (show f 1 ≤ f 2 from (by decide : (1 : Fin 3) ≤ 2)) rfl))
  · exact IsUpper.isUpperSet_of_isOpen hc.isOpen_compl
      (show f 0 ≤ f 1 from (by decide : (0 : Fin 3) ≤ 1))
      (fun he ↦ zero_ne_one (f.injective he)) rfl

namespace TorontoSpace

/-- A well-order whose proper initial segments have smaller cardinality is order-isomorphic
to each subset of full cardinality. -/
theorem orderIso {A : Type*} [LinearOrder A] [WellFoundedLT A]
    (h : ∀ a : A, ¬ Nonempty (A ≃ Iio a)) (s : Set A) (e : Nonempty (A ≃ s)) :
    Nonempty (A ≃o s) := by
  obtain ⟨e⟩ := e
  suffices he : Ordinal.type ((· < ·) : s → s → Prop) =
      Ordinal.type ((· < ·) : A → A → Prop) by
    obtain ⟨f⟩ := Ordinal.type_eq.mp he
    exact ⟨(OrderIso.ofRelIsoLT f).symm⟩
  apply (Ordinal.type_set_le s).eq_of_not_lt
  intro ht
  obtain ⟨g⟩ := Ordinal.type_lt_iff.mp ht
  exact h g.top ⟨e.trans g.subrelIso.symm.toEquiv⟩

/-- For a topology of upper sets, order-isomorphisms to suborders are homeomorphisms. -/
theorem of_upper [LinearOrder X]
    (h : ∀ U : Set X, IsOpen U ↔ _root_.IsUpperSet U)
    (ho : ∀ s : Set X, Nonempty (X ≃ s) → Nonempty (X ≃o s)) : TorontoSpace X := by
  constructor
  intro s e
  obtain ⟨f⟩ := ho s e
  refine ⟨⟨f.toEquiv, ⟨?_⟩, ⟨?_⟩⟩⟩
  · intro U hu
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    exact (h _).mpr fun {_ _} hab ha ↦ (h V).mp hv (f.monotone hab) ha
  · intro U hu
    let V : Set s := f.symm ⁻¹' U
    have hv : _root_.IsUpperSet V := fun {_ _} hab ha ↦ (h U).mp hu (f.symm.monotone hab) ha
    refine isOpen_induced_iff.mpr ⟨↑(upperClosure (Subtype.val '' V)), (h _).mpr
      (upperClosure _).upper, ?_⟩
    change _ = V
    ext x
    rw [mem_preimage, SetLike.mem_coe, mem_upperClosure]
    constructor
    · rintro ⟨_, ⟨y, hy, rfl⟩, hxy⟩
      exact hv (show y ≤ x from hxy) hy
    · exact fun hx ↦ ⟨x, ⟨x, hx, rfl⟩, le_rfl⟩

/-- Reversing the order gives the corresponding result for lower sets. -/
theorem of_lower [LinearOrder X]
    (h : ∀ U : Set X, IsOpen U ↔ _root_.IsLowerSet U)
    (ho : ∀ s : Set X, Nonempty (X ≃ s) → Nonempty (X ≃o s)) : TorontoSpace X := by
  apply of_upper (X := Xᵒᵈ)
  · exact h
  · intro s hs
    obtain ⟨e⟩ := ho s hs
    exact ⟨e.dual⟩

/-- Initial segments of the natural numbers are finite. -/
theorem nat_orderIso (s : Set ℕ) (h : Nonempty (ℕ ≃ s)) : Nonempty (ℕ ≃o s) := by
  apply orderIso _ s h
  rintro n ⟨e⟩
  have := (Set.finite_Iio n).to_subtype
  have := Finite.of_injective _ e.injective
  exact _root_.not_finite ℕ

/-- Proper initial segments of the first uncountable ordinal are countable. -/
theorem omegaOne_orderIso (s : Set OmegaOne) (h : Nonempty (OmegaOne ≃ s)) :
    Nonempty (OmegaOne ≃o s) := by
  apply orderIso _ s h
  rintro a ⟨e⟩
  have := (OmegaOne.countable_Iio a).to_subtype
  exact not_countable e.injective.countable

end TorontoSpace

/-- The left ray topology on the first uncountable ordinal is Toronto. -/
theorem LeftRay.toronto : TorontoSpace LeftRay :=
  TorontoSpace.of_lower (fun _ ↦ Topology.IsLowerSet.isOpen_iff_isLowerSet)
    (fun s hs ↦ TorontoSpace.omegaOne_orderIso s hs)

/-- The closed ray topology on the first uncountable ordinal is Toronto. -/
theorem ClosedRayTopologies.omegaOne_toronto : TorontoSpace (WithUpperSet OmegaOne) :=
  TorontoSpace.of_upper (fun _ ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet)
    (fun s hs ↦ TorontoSpace.omegaOne_orderIso s hs)

namespace RightOrderTopologies

/-- On the naturals every upper set is open. -/
theorem nat_toronto : TorontoSpace (WithUpper ℕ) := by
  apply TorontoSpace.of_upper (X := WithUpper ℕ) _ (fun s hs ↦ TorontoSpace.nat_orderIso s hs)
  intro U
  refine ⟨IsUpper.isUpperSet_of_isOpen, fun hu ↦ ?_⟩
  by_cases h : U = univ
  · exact h.symm ▸ isOpen_univ
  apply (IsUpper.isOpen_iff_of_isUpperSet hu h).mpr
  intro m hm _
  let n := WithUpper.ofUpper m
  have hp : 0 < n := by
    by_contra! hn
    exact h (eq_univ_of_forall fun x ↦ hu (show m ≤ x from hn.trans (Nat.zero_le _)) hm)
  refine ⟨WithUpper.toUpper (n - 1), (show n - 1 < n by omega), ?_⟩
  exact eq_empty_of_forall_notMem fun x ⟨h₁, h₂⟩ ↦ by
    change n - 1 < WithUpper.ofUpper x at h₁
    change WithUpper.ofUpper x < n at h₂
    omega

/-- In reverse order the naturals carry the topology of initial segments. -/
theorem reverseNat_toronto : TorontoSpace (WithUpper ℕᵒᵈ) := by
  apply TorontoSpace.of_upper
  · intro U
    refine ⟨IsUpper.isUpperSet_of_isOpen, IsUpper.isOpen_of_isUpperSet fun x ↦ ?_⟩
    let n : ℕ := OrderDual.ofDual (WithUpper.ofUpper x)
    refine ⟨WithUpper.toUpper (OrderDual.toDual (n + 1)), ?_⟩
    ext y
    exact Nat.lt_succ_iff
  · intro s hs
    obtain ⟨e⟩ := TorontoSpace.nat_orderIso s hs
    exact ⟨e.dual⟩

/-- The final segment starting at ω is not open in the right order topology on ω₁. -/
theorem exists_not_isOpen_Ici : ∃ x : WithUpper OmegaOne, ¬ IsOpen (Ici x) := by
  let w := OmegaOne.mk ⟨Ordinal.omega0, Ordinal.omega0_lt_omega_one⟩
  have hw : OmegaOne.toOrd w = Ordinal.omega0 := OmegaOne.toOrd_mk _
  let x := WithUpper.toUpper w
  refine ⟨x, fun ho ↦ ?_⟩
  rcases IsUpper.exists_Ioi_subset_of_mem_nhds (ho.mem_nhds (mem_Ici.mpr le_rfl)) with
    ⟨a, ha, h⟩ | h
  · let b := WithUpper.ofUpper a
    have hb : b.toOrd < Ordinal.omega0 := hw ▸ OmegaOne.toOrd_lt_toOrd.mpr (show b < w from ha)
    have hs : Order.succ b < w := by
      rw [← OmegaOne.toOrd_lt_toOrd, hw, OmegaOne.toOrd_succ, ← Order.succ_eq_add_one]
      exact Ordinal.isSuccLimit_omega0.succ_lt hb
    exact hs.not_ge (h (show WithUpper.toUpper (Order.succ b) ∈ Ioi a from Order.lt_succ b))
  · have hl : w ≤ ⊥ := mem_Ici.mp (h.symm ▸ mem_univ (WithUpper.toUpper (⊥ : OmegaOne)))
    have : OmegaOne.toOrd w ≤ 0 := OmegaOne.toOrd_le_toOrd.mpr hl |>.trans
      (le_of_eq (OmegaOne.toOrd_mk ⟨0, Ordinal.omega_pos 1⟩))
    exact Ordinal.omega0_pos.not_ge (hw ▸ this)

/-- In the subspace of successors all principal final segments are open, a property
determined by the topology through the specialization order. -/
theorem omegaOne_not_toronto : ¬ TorontoSpace (WithUpper OmegaOne) := by
  intro h
  let f (x : WithUpper OmegaOne) := WithUpper.toUpper (Order.succ (WithUpper.ofUpper x))
  have inj : Function.Injective f :=
    WithUpper.toUpper.injective.comp (Order.succ_injective.comp WithUpper.ofUpper.injective)
  obtain ⟨e⟩ := TorontoSpace.out (range f) ⟨Equiv.ofInjective f inj⟩
  let g : WithUpper OmegaOne → WithUpper OmegaOne := Subtype.val ∘ e
  have hg : IsInducing g := IsInducing.subtypeVal.comp e.isInducing
  obtain ⟨x, hx⟩ := exists_not_isOpen_Ici
  obtain ⟨a, ha⟩ := (e x).property
  have he : g ⁻¹' Ioi a = Ici x := by
    ext y
    have hxy : x ≤ y ↔ g x ≤ g y :=
      IsUpper.specializes_iff.symm.trans (hg.specializes_iff.symm.trans IsUpper.specializes_iff)
    rw [mem_Ici, hxy, show g x = f a from ha.symm]
    exact (Order.succ_le_iff (a := WithUpper.ofUpper a) (b := WithUpper.ofUpper (g y))).symm
  exact hx (he ▸ isOpen_Ioi.preimage hg.continuous)

end RightOrderTopologies

/-- A nonisolated singleton in a door space is closed. -/
theorem DoorSpace.hasClosedPoint [DoorSpace X] [Nonempty X] : HasClosedPoint X := by
  by_cases h : DiscreteTopology X
  · exact ⟨⟨Classical.arbitrary X, isClosed_discrete _⟩⟩
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at h
  obtain ⟨x, hx⟩ := h
  exact ⟨⟨x, (out _).resolve_left hx⟩⟩

/-- Nonempty cofinite sets meet on any infinite set. -/
theorem HasCofiniteTopology.hyperconnected [HasCofiniteTopology X] (h : ¬Finite X) :
    PreirreducibleSpace X := by
  have := not_finite_iff_infinite.mp h
  have := canonical (A := X)
  exact (Homeomorph.preirreducibleSpace_iff (homeomorph (_root_.CofiniteTopology.of (X := X)))).mpr
    CofiniteTopology.preirreducibleSpace

/-- A finite dense subset leaves an accumulation point of every infinite subset. -/
theorem ArtinianSpace.limitPointCompact [ArtinianSpace X] :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  obtain ⟨F, hf, hfin, hd⟩ := finite_dense s
  obtain ⟨x, hx, hn⟩ := not_subset.mp (show ¬ s ⊆ F from fun h ↦ hs (hfin.subset h))
  refine ⟨x, accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hu
  obtain ⟨y, hy, hyf⟩ := mem_closure_iff.mp (hd hx) V ho hxv
  exact ⟨y, ⟨hv hy, hf hyf⟩, fun he ↦ hn (he ▸ hyf)⟩

/-- A dense set in an almost discrete space misses at most one point. -/
theorem ArtinianSpace.finite_of_almostDiscrete [ArtinianSpace X] [AlmostDiscreteSpace X] :
    Finite X := by
  obtain ⟨p, _, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  obtain ⟨F, _, hf, hd⟩ := finite_dense (univ : Set X)
  apply finite_univ_iff.mp
  apply (hf.insert p).subset
  intro x hx
  by_cases he : x = p
  · exact Or.inl he
  obtain ⟨y, hy, hyf⟩ := mem_closure_iff.mp (hd hx) {x} (hp x he) rfl
  exact Or.inr ((show y = x from hy) ▸ hyf)

/-- Removing the exceptional point of an infinite almost discrete space
leaves a discrete subspace of full size. -/
theorem TorontoSpace.finite_of_almostDiscrete [TorontoSpace X] [AlmostDiscreteSpace X] :
    Finite X := by
  by_contra h
  have := not_finite_iff_infinite.mp h
  obtain ⟨p, hn, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  let s := ({p} : Set X)ᶜ
  have he : Cardinal.mk s = Cardinal.mk X := Cardinal.mk_compl_of_infinite _ (by
    rw [Cardinal.mk_singleton]
    exact Cardinal.one_lt_aleph0.trans_le (Cardinal.aleph0_le_mk X))
  obtain ⟨e⟩ := out s (Cardinal.eq.mp he.symm)
  have ho : IsOpen ({e p} : Set s) := by
    have hi : (Subtype.val : s → X) ⁻¹' {(e p).val} = {e p} :=
      Set.ext fun _ ↦ ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
    rw [← hi]
    exact (hp (e p).val (e p).property).preimage continuous_subtypeVal
  have hi : e ⁻¹' {e p} = {p} :=
    Set.ext fun _ ↦ ⟨fun h ↦ e.injective h, fun h ↦ congrArg e h⟩
  apply hn
  rw [← hi]
  exact ho.preimage e.continuous

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CoverBounds
section _Consolidated_003

/-!
# Bounds for open covers

A finite-dimensional hyperconnected space cannot contain an infinite
closed discrete subset. On the other hand, the descending chain condition
on open sets gives a uniform bound for finite subcovers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A finite-dimensional hyperconnected space has countable extent. -/
theorem countableExtent_of_preirreducible_finiteDimensional [PreirreducibleSpace X]
    [FiniteDimensionalSpace X] :
    ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  classical
  apply countableExtent_iff.2
  intro D hcD hdD
  suffices D.Finite from this.countable
  by_contra h
  let : Infinite D := infinite_coe_iff.mpr h
  have hcl {s : Set X} (hs : s ⊆ D) : IsClosed s := by
    refine (isClosed_and_isDiscrete_iff_forall_not_accPt.mpr fun x hx ↦ ?_).1
    exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hcD, hdD⟩ x
      (hx.mono (principal_mono.mpr hs))
  obtain ⟨n, hd⟩ := FiniteDimensionalSpace.out (X := X)
  let e : Fin (n + 2) ↪ X :=
    (Fin.valEmbedding.trans (Infinite.natEmbedding D)).trans (Function.Embedding.subtype _)
  let U := fun i ↦ (e '' ({i}ᶜ : Set (Fin (n + 2))))ᶜ
  have hU (i) : IsOpen (U i) := (hcl (by
    rintro _ ⟨j, _, rfl⟩
    exact (Infinite.natEmbedding D j.val).property)).isOpen_compl
  have hm (i) : e i ∈ U i := by simp [U]
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range e
    · obtain ⟨i, rfl⟩ := hx
      exact mem_iUnion.mpr ⟨i, hm i⟩
    · exact mem_iUnion.mpr ⟨0, fun ⟨i, _, hi⟩ ↦ hx ⟨i, hi⟩⟩
  obtain ⟨V, ho, hs, hv, hord⟩ := hd _ U hU hc
  have hn (i) : (V i).Nonempty := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (e i) : e i ∈ ⋃ j, V j)
    have : i = j := by
      by_contra hne
      exact hs j hj ⟨i, hne, rfl⟩
    exact ⟨e i, this.symm ▸ hj⟩
  have hi (s : Finset (Fin (n + 2))) : (⋂ i ∈ s, V i).Nonempty := by
    induction s using Finset.induction_on with
    | empty => simpa using (show (univ : Set X).Nonempty from ⟨e 0, trivial⟩)
    | @insert i s _ ih =>
      rw [Finset.set_biInter_insert]
      exact nonempty_preirreducible_inter (ho i)
        (isOpen_biInter_finset fun j _ ↦ ho j) (hn i) ih
  obtain ⟨x, hx⟩ := hi Finset.univ
  have hall : {i | x ∈ V i} = univ :=
    eq_univ_of_forall fun i ↦ mem_iInter₂.mp hx i (Finset.mem_univ i)
  have hbound := hord x
  rw [hall, ncard_univ, Nat.card_fin] at hbound
  omega

private theorem ArtinianSpace.subcover_bound [h : ArtinianSpace X] (A : Opens X) :
    ∃ n : ℕ, ∀ (m : ℕ) (U : Fin m → Set X), (∀ i, IsOpen (U i)) →
      (∀ x ∈ A, ∃ i, x ∈ U i) → ∃ I : Finset (Fin m), I.card ≤ n ∧
        ∀ x ∈ A, ∃ i ∈ I, x ∈ U i := by
  classical
  induction A using h.induction with
  | ind A ih =>
    by_cases hs : ∃ B C : Opens X, B < A ∧ C < A ∧ A ≤ B ⊔ C
    · obtain ⟨B, C, hb, hc, he⟩ := hs
      obtain ⟨b, hb'⟩ := ih B hb
      obtain ⟨c, hc'⟩ := ih C hc
      refine ⟨b + c, fun m U ho hv ↦ ?_⟩
      obtain ⟨I, hi, hi'⟩ := hb' m U ho fun x hx ↦ hv x (hb.le hx)
      obtain ⟨J, hj, hj'⟩ := hc' m U ho fun x hx ↦ hv x (hc.le hx)
      refine ⟨I ∪ J, (Finset.card_union_le _ _).trans (Nat.add_le_add hi hj), fun x hx ↦ ?_⟩
      rcases show x ∈ B ∨ x ∈ C from he hx with hB | hC
      · obtain ⟨i, hI, hu⟩ := hi' x hB
        exact ⟨i, Finset.mem_union_left _ hI, hu⟩
      obtain ⟨j, hJ, hu⟩ := hj' x hC
      exact ⟨j, Finset.mem_union_right _ hJ, hu⟩
    refine ⟨1, fun m U ho hv ↦ ?_⟩
    suffices ∀ J : Finset (Fin m), (∀ x ∈ A, ∃ i ∈ J, x ∈ U i) →
        ∃ I : Finset (Fin m), I.card ≤ 1 ∧ ∀ x ∈ A, ∃ i ∈ I, x ∈ U i by
      exact this Finset.univ fun x hx ↦ (hv x hx).imp fun i hi ↦ ⟨Finset.mem_univ _, hi⟩
    intro J
    induction J using Finset.induction_on with
    | empty => exact fun he ↦ ⟨∅, by simp, he⟩
    | @insert i J _ ihJ =>
      intro he
      by_cases hi : ∀ x ∈ A, x ∈ U i
      · exact ⟨{i}, by simp, fun x hx ↦ ⟨i, by simp, hi x hx⟩⟩
      apply ihJ
      by_contra hJ
      let B : Opens X := ⟨U i, ho i⟩
      let C : Opens X := ⟨⋃ j ∈ J, U j, isOpen_biUnion fun j _ ↦ ho j⟩
      refine hs ⟨A ⊓ B, A ⊓ C, lt_of_le_not_ge inf_le_left ?_,
        lt_of_le_not_ge inf_le_left ?_, fun x hx ↦ ?_⟩
      · exact fun h ↦ hi fun x hx ↦ (h hx).2
      · intro h
        apply hJ
        intro x hx
        obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (h hx).2
        exact ⟨i, hi, hu⟩
      obtain ⟨j, hj, hu⟩ := he x hx
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact Or.inl ⟨hx, hu⟩
      exact Or.inr ⟨hx, mem_iUnion₂.mpr ⟨j, hj, hu⟩⟩

/-- The descending chain condition bounds the covering dimension. -/
theorem ArtinianSpace.finiteDimensional [ArtinianSpace X] : FiniteDimensionalSpace X := by
  classical
  obtain ⟨n, h⟩ := subcover_bound (⊤ : Opens X)
  refine ⟨n, fun m U ho he ↦ ?_⟩
  obtain ⟨I, hi, hv⟩ := h m U ho fun x _ ↦ mem_iUnion.mp (he.symm ▸ mem_univ x)
  let V := fun i ↦ if i ∈ I then U i else ∅
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases h : i ∈ I <;> simp [V, h, ho i]
  · by_cases h : i ∈ I <;> simp [V, h]
  · obtain ⟨i, hI, hx⟩ := hv x trivial
    exact mem_iUnion.mpr ⟨i, by simpa [V, hI]⟩
  have hsub : {i | x ∈ V i} ⊆ (I : Set (Fin m)) := by
    intro i hx
    by_contra hi
    simp [V, show i ∉ I from hi] at hx
  exact (ncard_le_ncard hsub).trans (by simpa using hi.trans (Nat.le_succ n))

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.FixedFree
section _Consolidated_004

/-!
# Explicit fixed-point-free maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- Translation preserves compact complements. -/
theorem CompactComplement.not_fixedPointProperty : ¬FixedPointProperty CompactComplement := by
  intro h
  let f := fun x : CompactComplement ↦ ofReal (toReal x + 1)
  have hf : Continuous f := by
    constructor
    intro U hu
    rcases isOpen_iff.mp hu with he | hc
    · simp [he]
    refine isOpen_iff.mpr (.inr ?_)
    convert hc.image (continuous_id.sub (continuous_const (y := (1 : ℝ)))) using 1
    ext r
    change r + 1 ∉ (ofReal ⁻¹' U) ↔ ∃ s : ℝ, s ∉ (ofReal ⁻¹' U) ∧ s - 1 = r
    exact ⟨fun hr ↦ ⟨r + 1, hr, by ring⟩,
      fun ⟨s, hs, he⟩ ↦ (show r + 1 = s by linarith) ▸ hs⟩
  obtain ⟨x, hx⟩ := h.out _ hf
  exact (lt_add_one (toReal x)).ne' (congrArg toReal hx)

/-- Doubling preserves divisibility. -/
theorem DivisorTopology.not_fixedPointProperty : ¬FixedPointProperty DivisorTopology := by
  intro h
  let f (x : DivisorTopology) : DivisorTopology := ⟨2 * x.val, by have := x.two_le; omega⟩
  have hf : Continuous f := by
    constructor
    exact fun U hu ↦ isOpen_iff.mpr fun a b hab hb ↦
      isOpen_iff.mp hu (f a) (f b) (Nat.mul_dvd_mul_left 2 hab) hb
  obtain ⟨x, hx⟩ := h.out _ hf
  have he : 2 * x.val = x.val := congrArg val hx
  have := x.two_le
  omega

/-- Translation by two preserves the fence order. -/
theorem KhalimskyLine.not_fixedPointProperty : ¬FixedPointProperty KhalimskyLine := by
  intro h
  let f (x : KhalimskyLine) : KhalimskyLine := ⟨x.toInt + 2⟩
  have hm : Monotone f := by
    intro x y hxy
    simp only [le_def, f] at *
    omega
  have hf : Continuous f := by
    constructor
    exact fun U hu ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hxy hx ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu (hm hxy) hx
  obtain ⟨x, hx⟩ := h.out _ hf
  have he : x.toInt + 2 = x.toInt := congrArg toInt hx
  omega

/-- Interchange the points within each level. -/
theorem Pseudocircle.not_fixedPointProperty : ¬FixedPointProperty Pseudocircle := by
  intro h
  let f : Pseudocircle → Pseudocircle
    | a₀ => a₁
    | a₁ => a₀
    | b₀ => b₁
    | b₁ => b₀
  have hm : Monotone f := by
    intro x y
    cases x <;> cases y <;> decide
  have hf : Continuous f := by
    constructor
    exact fun U hu ↦ isOpen_iff.mpr fun _ _ hxy hx ↦ isOpen_iff.mp hu (hm hxy) hx
  obtain ⟨x, hx⟩ := h.out _ hf
  cases x <;> contradiction

/-- Doubling is continuous for all the arithmetic progression topologies. -/
theorem ArithProgSpace.not_fixedPointProperty {M : ModulusSet} :
    ¬FixedPointProperty (ArithProgSpace M) := by
  intro h
  let f (x : ArithProgSpace M) : ArithProgSpace M := mk (2 * x.val) (by have := x.val_pos; omega)
  have hf : Continuous f := by
    constructor
    intro U hu
    refine isOpen_iff.mpr fun x hx ↦ ?_
    obtain ⟨a, ha, hc, hs⟩ := isOpen_iff.mp hu (f x) hx
    change Nat.Coprime a (2 * x.val) at hc
    exact ⟨a, ha, (Nat.coprime_mul_iff_right.mp hc).2,
      fun y hy ↦ hs (show f y ∈ prog a (f x) from
        (show y.val ≡ x.val [MOD a] from hy).mul_left 2)⟩
  obtain ⟨x, hx⟩ := h.out _ hf
  have he : 2 * x.val = x.val := congrArg val hx
  have := x.val_pos
  omega

/-- A positive continuous map strictly above the identity avoids the exceptional point. -/
theorem KTopology.not_fixedPointProperty : ¬FixedPointProperty KTopology := by
  intro h
  let g := fun x : KTopology ↦ |toReal x| + 1
  have hg : Continuous g := continuous_toReal.abs.add continuous_const
  have hf : Continuous (toReal.symm ∘ g) :=
    continuous_iff_continuousAt.mpr fun x ↦
      (continuousAt_toReal_symm (x := g x) (by unfold g; positivity)).comp hg.continuousAt
  obtain ⟨x, hx⟩ := h.out _ hf
  exact ((le_abs_self (toReal x)).trans_lt (lt_add_one _)).ne' (congrArg toReal hx)

/-- Any fixed-point-free map of the base lifts using just one sheet. -/
theorem WithOrigins.not_fixedPointProperty {A B : Type*} [TopologicalSpace A] [Nonempty B]
    {p : A} (f : A → A) (hf : Continuous f) (hn : ∀ x, f x ≠ x) :
    ¬FixedPointProperty (WithOrigins A p B) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty B›
  obtain ⟨x, hx⟩ := h.out _ ((continuous_chart i).comp (hf.comp continuous_proj))
  exact hn (proj x) (congrArg proj hx)

/-- Translate by one and return to a chosen sheet. -/
theorem LineWithOrigins.not_fixedPointProperty {I : Type*} [Nonempty I] :
    ¬FixedPointProperty (LineWithOrigins I) :=
  WithOrigins.not_fixedPointProperty (fun x ↦ x + 1) (continuous_id.add continuous_const)
    fun x ↦ (lt_add_one x).ne'

/-- Lift the antipodal map. -/
theorem CircleTwoOrigins.not_fixedPointProperty : ¬FixedPointProperty CircleTwoOrigins := by
  refine WithOrigins.not_fixedPointProperty (fun x : Circle ↦ -x) continuous_id.neg ?_
  intro x hx
  exact x.coe_ne_zero (neg_eq_self.mp (congrArg (fun y : Circle ↦ (y : ℂ)) hx))

private theorem rat_add_one (x : ℝ) :
    x + 1 ∈ range ((↑) : ℚ → ℝ) ↔ x ∈ range ((↑) : ℚ → ℝ) := by
  constructor
  · rintro ⟨q, h⟩
    exact ⟨q - 1, by push_cast; linarith⟩
  · rintro ⟨q, rfl⟩
    exact ⟨q + 1, by push_cast; rfl⟩

/-- Translation preserves both kinds of generators. -/
theorem IndiscreteRationalExtension.not_fixedPointProperty :
    ¬ FixedPointProperty IndiscreteRationalExtension := by
  intro h
  let f : IndiscreteRationalExtension → IndiscreteRationalExtension := fun x ↦
    IndiscreteExtension.toReal.symm (IndiscreteExtension.toReal x + 1)
  have hf : Continuous f := by
    let r : IndiscreteRationalExtension ≃ ℝ := IndiscreteExtension.toReal
    refine (continuous_inf_rng (f := f) (t₂ := induced r inferInstance)
      (t₃ := generateFrom {r ⁻¹' range ((↑) : ℚ → ℝ)})).mpr ⟨?_, ?_⟩
    · exact continuous_induced_rng.mpr (show Continuous (r ∘ f) from
        IndiscreteExtension.continuous_toReal.add continuous_const)
    refine continuous_generateFrom_iff.mpr ?_
    rintro s (rfl : s = _)
    convert IndiscreteExtension.isOpen_preimage (D := range ((↑) : ℚ → ℝ)) using 1
    exact Set.ext fun x ↦ rat_add_one (IndiscreteExtension.toReal x)
  obtain ⟨x, hx⟩ := h.out _ hf
  exact (lt_add_one (IndiscreteExtension.toReal x)).ne' (congrArg IndiscreteExtension.toReal hx)

private theorem pointed_free (D : Set ℝ) (hD : ∀ x, x + 1 ∈ D ↔ x ∈ D) :
    ¬FixedPointProperty (PointedExtension D) := by
  intro h
  let f : PointedExtension D → PointedExtension D :=
    fun x ↦ PointedExtension.toReal.symm (PointedExtension.toReal x + 1)
  have hf : Continuous f := by
    refine continuous_generateFrom_iff.mpr ?_
    rintro s ⟨x, U, hu, hx, rfl⟩
    convert PointedExtension.isOpen_preimage_insert (D := D)
      (hu.preimage (continuous_id.add (continuous_const (y := (1 : ℝ)))))
      (x := x - 1) (by simpa using hx) using 1
    ext y
    change (PointedExtension.toReal y + 1 ∈ insert x (D ∩ U)) ↔
      PointedExtension.toReal y ∈ insert (x - 1) (D ∩ ((fun r : ℝ ↦ r + 1) ⁻¹' U))
    simp only [mem_insert_iff, mem_inter_iff, mem_preimage, hD, eq_sub_iff_add_eq]
  obtain ⟨x, hx⟩ := h.out _ hf
  exact (lt_add_one (PointedExtension.toReal x)).ne' (congrArg PointedExtension.toReal hx)

/-- Rational traces are preserved by translation by one. -/
theorem PointedRationalExtension.not_fixedPointProperty :
    ¬ FixedPointProperty PointedRationalExtension := pointed_free _ rat_add_one

/-- Irrational traces are preserved by translation by one. -/
theorem PointedIrrationalExtension.not_fixedPointProperty :
    ¬ FixedPointProperty PointedIrrationalExtension :=
  pointed_free _ fun x ↦ not_congr (rat_add_one x)

open WithOrigins in
/-- Move towards the doubled endpoint and exchange its two copies. -/
theorem Telophase.not_fixedPointProperty : ¬FixedPointProperty Telophase := by
  intro h
  let g (x : unitInterval) : unitInterval :=
    ⟨(x.val + 1) / 2, by have := x.property.1; linarith, by have := x.property.2; linarith⟩
  have hg : Continuous g := by unfold g; fun_prop
  have hg1 (x : unitInterval) (hx : g x = 1) : x = 1 := by
    ext
    have he : (x.val + 1) / 2 = 1 := congrArg Subtype.val hx
    change x.val = 1
    linarith
  let f : Telophase → Telophase := Quotient.lift (fun p ↦ mk (g p.2) (!p.1)) (by
    intro a b hab
    obtain ⟨he, hj⟩ := hab
    exact mk_eq_mk_iff.mpr ⟨congrArg g he, fun h' ↦ congrArg Bool.not (hj (hg1 _ h'))⟩)
  have hf : Continuous f := by
    constructor
    intro U hu
    exact WithOrigins.isOpen_iff.mpr fun i ↦
      hu.preimage (((continuous_chart (!i) (p := (1 : unitInterval))).comp hg))
  obtain ⟨x, hx⟩ := h.out _ hf
  obtain ⟨t, i, rfl⟩ := exists_mk x
  obtain ⟨he, hj⟩ := mk_eq_mk_iff.mp
    (show (mk (g t) (!i) : Telophase) = mk t i from hx)
  have ht : t = 1 := by
    ext
    have hh : (t.val + 1) / 2 = t.val := congrArg Subtype.val he
    change t.val = 1
    linarith
  simpa using hj (he.trans ht)

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.FixedMore
section _Consolidated_005

/-!
# Fixed points on long orders, one-point extensions and cubes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*}

/-- A self-map of a connected sequentially compact ordered space has a fixed point. -/
theorem fixedPoint_of_order [LinearOrder X] [TopologicalSpace X] [OrderClosedTopology X]
    [Nonempty X] [PreconnectedSpace X] [SeqCompactSpace X] : FixedPointProperty X := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  by_contra! hn
  have hc : IsClopen {y | y < f y} := by
    refine ⟨?_, isOpen_lt continuous_id hf⟩
    convert isClosed_le continuous_id hf using 1
    exact Set.ext fun y ↦ (lt_iff_le_not_ge (a := y) (b := f y)).trans
      ⟨And.left, fun h ↦ ⟨h, fun h' ↦ hn _ (le_antisymm h' h)⟩⟩
  let u : ℕ → X := fun n ↦ f^[n] x
  obtain ⟨y, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq u
  have ht' : Tendsto (u ∘ (fun n ↦ φ n + 1)) atTop (𝓝 (f y)) := by
    simpa only [Function.comp_def, u, Function.iterate_succ_apply'] using
      (hf.tendsto y).comp ht
  have ht'' := ht.comp (tendsto_add_atTop_nat 1)
  have hh (n : ℕ) : φ n + 1 ≤ φ (n + 1) := hφ (Nat.lt_succ_self n)
  rcases isClopen_iff.mp hc with h | h
  · have hanti : Antitone u := antitone_nat_of_succ_le fun n ↦ by
      change f^[n + 1] x ≤ _
      rw [Function.iterate_succ_apply']
      exact le_of_not_gt fun h' ↦ (show u n ∉ {a | a < f a} by rw [h]; simp) h'
    exact hn y (le_antisymm (le_of_tendsto_of_tendsto' ht' ht fun _ ↦ hanti (Nat.le_succ _))
      (le_of_tendsto_of_tendsto' ht'' ht' fun n ↦ hanti (hh n)))
  · have hmono : Monotone u := monotone_nat_of_le_succ fun n ↦ by
      change _ ≤ f^[n + 1] x
      rw [Function.iterate_succ_apply']
      exact (show u n < f (u n) from (show u n ∈ {a | a < f a} by rw [h]; trivial)).le
    exact hn y (le_antisymm (le_of_tendsto_of_tendsto' ht' ht'' fun n ↦ hmono (hh n))
      (le_of_tendsto_of_tendsto' ht ht' fun _ ↦ hmono (Nat.le_succ _)))

/-- A sequentially compact connected linearly orderable space with at least two points
has the fixed-point property. -/
theorem fixedPoint_of_linearlyOrderable [TopologicalSpace X] [PreconnectedSpace X]
    [SeqCompactSpace X] (hne : ¬Subsingleton X)
    (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) : FixedPointProperty X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hne
  obtain ⟨o, ho⟩ := h
  exact fixedPoint_of_order

/-- Every continuous self-map of the long ray has a fixed point. -/
theorem LongRay.fixedPointProperty : FixedPointProperty LongRay := fixedPoint_of_order

/-- Every continuous self-map of the long line has a fixed point. -/
theorem LongLine.fixedPointProperty : FixedPointProperty LongLine := by
  have : Nonempty LongLine := ⟨default⟩
  exact fixedPoint_of_order

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

private theorem constant_of_dense [T1Space Y] [T2Space Z] {e : Z → Y}
    (he : IsOpenEmbedding e) {q : Y} (hq : ∀ y, y ≠ q → y ∈ range e)
    {p : X} (hp : ∀ s ∈ 𝓝 p, Dense s) {f : X → Y} (hf : Continuous f)
    (hne : f p ≠ q) (x : X) : f x = f p := by
  have h (y : X) (hy : f y ≠ q) : f y = f p := by
    obtain ⟨a, ha⟩ := hq _ hy
    obtain ⟨b, hb⟩ := hq _ hne
    by_contra hne'
    obtain ⟨U, V, hu, hv, haU, hbV, hd⟩ := t2_separation
      (show a ≠ b from fun h ↦ hne' (ha.symm.trans ((congrArg e h).trans hb)))
    obtain ⟨w, ⟨u, hu', hu''⟩, v, hv', hv''⟩ :=
      (hp _ (((he.isOpenMap _ hv).preimage hf).mem_nhds
        (show p ∈ f ⁻¹' (e '' V) from ⟨b, hbV, hb⟩))).inter_open_nonempty _
        ((he.isOpenMap _ hu).preimage hf) ⟨y, a, haU, ha⟩
    exact Set.disjoint_left.mp hd hu' (he.injective (hv''.trans hu''.symm) ▸ hv')
  by_cases hx : f x ≠ q
  · exact h x hx
  obtain ⟨y, hy, hn⟩ := (hp _ ((isClosed_singleton.isOpen_compl.preimage hf).mem_nhds
    (show p ∈ f ⁻¹' {q}ᶜ from hne))).inter_open_nonempty _
    (isClosed_singleton.isOpen_compl.preimage hf) ⟨x, show f x ≠ f p by grind⟩
  exact absurd (h y hn) hy

open _root_.OnePoint

/-- Moving the point at infinity forces the map to be constant. -/
theorem OpcRationals.fixedPointProperty : FixedPointProperty (OnePoint ℚ) := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases h : f ∞ = ∞
  · exact ⟨∞, h⟩
  exact ⟨_, constant_of_dense OnePoint.isOpenEmbedding_coe
    (fun _ ↦ OnePoint.ne_infty_iff_exists.mp) (fun _ ↦ dense_of_mem_nhds_infty) hf h (f ∞)⟩

/-- Every self-map of the square has a fixed point. -/
theorem OpcRationals.fixedPointProperty_square :
    FixedPointProperty (OnePoint ℚ × OnePoint ℚ) := by
  refine ⟨fun f hf ↦ ?_⟩
  let p : OnePoint ℚ × OnePoint ℚ := (∞, ∞)
  have hd : ∀ s ∈ 𝓝 p, Dense s := by
    intro s hs
    obtain ⟨u, hu, v, hv, hsub⟩ := mem_nhds_prod_iff.mp hs
    exact ((dense_of_mem_nhds_infty hu).prod (dense_of_mem_nhds_infty hv)).mono hsub
  by_cases h : (f p).1 = ∞
  · by_cases h' : (f p).2 = ∞
    · exact ⟨p, Prod.ext h h'⟩
    obtain ⟨x, hx⟩ := fixedPointProperty.out (fun x ↦ (f (x, (f p).2)).1)
      (hf.comp (continuous_id.prodMk continuous_const)).fst
    exact ⟨(x, (f p).2), Prod.ext hx (constant_of_dense OnePoint.isOpenEmbedding_coe
      (fun _ ↦ OnePoint.ne_infty_iff_exists.mp) hd hf.snd h' _)⟩
  obtain ⟨x, hx⟩ := fixedPointProperty.out (fun x ↦ (f ((f p).1, x)).2)
    (hf.comp (continuous_const.prodMk continuous_id)).snd
  exact ⟨((f p).1, x), Prod.ext (constant_of_dense OnePoint.isOpenEmbedding_coe
    (fun _ ↦ OnePoint.ne_infty_iff_exists.mp) hd hf.fst h _) hx⟩

/-- The cocountable point either stays fixed or has a constant image map. -/
theorem RealsCocountablePoint.fixedPointProperty : FixedPointProperty RealsCocountablePoint := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases h : f infty = infty
  · exact ⟨infty, h⟩
  exact ⟨_, constant_of_dense isOpenEmbedding_ofReal
    (fun y hy ↦ by rcases eq_infty_or_exists y with he | ⟨x, hx⟩
                   · contradiction
                   · exact ⟨x, hx.symm⟩) (fun _ ↦ dense_of_mem_nhds_infty) hf h (f infty)⟩

/-- Finite coordinate projections have fixed points by Brouwer.
Compactness gives a simultaneous solution. -/
theorem fixedPoint_cube (ι : Type*) : FixedPointProperty (ι → unitInterval) := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  have hfin (s : Finset ι) : ∃ x : ι → unitInterval, ∀ i ∈ s, f x i = x i := by
    let e := Fintype.equivFin s
    let pad : (Fin (Fintype.card s) → unitInterval) → ι → unitInterval :=
      fun x i ↦ if h : i ∈ s then x (e ⟨i, h⟩) else 0
    have hp : Continuous pad := by
      refine continuous_pi fun i ↦ ?_
      by_cases h : i ∈ s
      · simpa only [pad, dite_eq_left h] using
          continuous_apply (A := fun _ ↦ unitInterval) (e ⟨i, h⟩)
      · simp only [pad, dite_eq_right h]
        exact continuous_const
    obtain ⟨y, hy⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval (Fintype.card s)).out
      (fun x j ↦ f (pad x) (e.symm j).val)
      (continuous_pi fun j ↦ (continuous_apply _).comp (hf.comp hp))
    refine ⟨pad y, fun i hi ↦ ?_⟩
    simpa only [e.symm_apply_apply, pad, dite_eq_left hi] using congrFun hy (e ⟨i, hi⟩)
  choose x hx using hfin
  obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (Filter.map x atTop)
  refine ⟨z, funext fun i ↦ ?_⟩
  have hc : IsClosed {y | f y i = y i} := isClosed_eq ((continuous_apply i).comp hf)
    (continuous_apply i)
  have he : ∀ᶠ s in atTop, x s ∈ {y | f y i = y i} :=
    (eventually_ge_atTop {i}).mono fun s hs ↦ hx s i (hs (Finset.mem_singleton_self _))
  have hm : z ∈ closure {y | f y i = y i} :=
    mem_closure_iff_clusterPt.mpr (hz.mono (le_principal_iff.mpr he))
  rwa [hc.closure_eq] at hm

/-- The continuum cube has the fixed-point property. -/
theorem ContinuumCube.fixedPointProperty : FixedPointProperty ContinuumCube := fixedPoint_cube _

namespace OverlappingInterval

private def radius (x : OverlappingInterval) : unitInterval :=
  ⟨|toReal x|, abs_nonneg _, abs_le.mpr (toReal_mem x)⟩

private theorem radius_mono {x y : OverlappingInterval} (h : x ⤳ y) :
    radius x ≤ radius y := by
  change |toReal x| ≤ |toReal y|
  by_contra! hn
  have hp := (abs_nonneg _).trans_lt hn
  have hu := (isOpen_lt hp).inter (isOpen_gt (neg_neg_of_pos hp))
  have hm := specializes_iff_forall_open.mp h _ hu
    (show toReal y < |toReal x| ∧ -|toReal x| < toReal y from
      ⟨(abs_lt.mp hn).2, (abs_lt.mp hn).1⟩)
  exact lt_irrefl |toReal x| (abs_lt.mpr ⟨hm.2, hm.1⟩)

private theorem scale_mono (e : OverlappingInterval) {s t : unitInterval} (h : s ≤ t) :
    scale s e ⤳ scale t e := by
  by_cases ht : (t : ℝ) = 0
  · have he : s = t := le_antisymm h (show (t : ℝ) ≤ s from ht ▸ s.property.1)
    rw [he]
  let u : unitInterval := ⟨s / (t : ℝ), div_nonneg s.property.1 t.property.1,
    div_le_one_of_le₀ h t.property.1⟩
  have he : scale u (scale t e) = scale s e := by
    apply toReal_injective
    simp only [toReal_scale, u, ← mul_assoc, div_mul_cancel₀ _ ht]
  rw [← he]
  exact specializes_iff_forall_open.mpr fun _ hu hx ↦ scale_mem hu hx u

/-- If zero moves, all images lie in the same branch and the radius map is monotone. -/
theorem fixedPointProperty : FixedPointProperty OverlappingInterval := by
  refine ⟨fun f hf ↦ ?_⟩
  have hs (x) : f zero ⤳ f x :=
    Specializes.map (specializes_iff_forall_open.mpr fun _ hu hx ↦
      zero_mem_of_isOpen hu ⟨x, hx⟩) hf
  suffices f zero = zero ∨ ∃ e, ∀ x, scale (radius (f x)) e = f x by
    rcases this with h | ⟨e, he⟩
    · exact ⟨zero, h⟩
    let g : unitInterval →o unitInterval :=
      ⟨fun t ↦ radius (f (scale t e)), fun _ _ h ↦ radius_mono ((scale_mono e h).map hf)⟩
    exact ⟨scale g.lfp e, (he _).symm.trans (congrArg (fun t ↦ scale t e) g.map_lfp)⟩
  rcases lt_trichotomy (toReal (f zero)) 0 with h | h | h
  · refine .inr ⟨negOne, fun x ↦ toReal_injective ?_⟩
    have hn : toReal (f x) ≤ toReal (f zero) := le_of_not_gt fun h' ↦
      lt_irrefl (toReal (f zero)) (specializes_iff_forall_open.mp (hs x) _ (isOpen_gt h) h')
    change |toReal (f x)| * (-1) = _
    rw [abs_of_neg (hn.trans_lt h)]
    ring
  · exact .inl (toReal_injective h)
  · refine .inr ⟨one, fun x ↦ toReal_injective ?_⟩
    have hn : toReal (f zero) ≤ toReal (f x) := le_of_not_gt fun h' ↦
      lt_irrefl (toReal (f zero)) (specializes_iff_forall_open.mp (hs x) _ (isOpen_lt h) h')
    change |toReal (f x)| * 1 = _
    rw [abs_of_pos (h.trans_le hn), mul_one]

end OverlappingInterval

namespace UltrafilterTopology

private theorem exists_coloring {A : Type*} {f : A → A} (hf : ∀ x, f x ≠ x) :
    ∃ c : A → Bool × Bool, ∀ x, c (f x) ≠ c x := by
  classical
  have hfin (s : Finset A) : ∃ c : A → Bool × Bool, ∀ x ∈ s, c (f x) ≠ c x := by
    induction s using Finset.strongInductionOn with
    | _ s ih =>
    rcases s.eq_empty_or_nonempty with h | h
    · exact ⟨fun _ ↦ (false, false), by simp [h]⟩
    have hex : ∃ x ∈ s, ∃ y, ∀ z ∈ s, f z = x → z = y := by
      by_cases hs : s ⊆ s.image f
      · have hi := Finset.card_image_iff.mp
          (le_antisymm Finset.card_image_le (Finset.card_le_card hs))
        obtain ⟨x, hx⟩ := h
        obtain ⟨y, hy, hxy⟩ := Finset.mem_image.mp (hs hx)
        exact ⟨x, hx, y, fun z hz he ↦ hi hz hy (he.trans hxy.symm)⟩
      obtain ⟨x, hx, hn⟩ := Finset.not_subset.mp hs
      exact ⟨x, hx, x, fun z hz he ↦ (hn (Finset.mem_image.mpr ⟨z, hz, he⟩)).elim⟩
    obtain ⟨x, hx, y, hy⟩ := hex
    obtain ⟨c, hc⟩ := ih _ (Finset.erase_ssubset hx)
    refine ⟨fun z ↦ if z = x then (!(c (f x)).1, !(c y).2) else c z, fun z hz ↦ ?_⟩
    by_cases hzx : z = x
    · subst z
      simp only [ite_eq_left, hf x, ne_eq]
      intro he
      simpa using congrArg Prod.fst he
    by_cases hfx : f z = x
    · simp only [ite_eq_left hfx, ite_eq_right hzx, ne_eq]
      intro he
      simpa [hy z hz hfx] using congrArg Prod.snd he
    simpa only [ite_eq_right hzx, ite_eq_right hfx] using hc z (Finset.mem_erase.mpr ⟨hzx, hz⟩)
  choose c hc using hfin
  obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (Filter.map c atTop)
  refine ⟨z, fun x ↦ ?_⟩
  have hu : IsClosed {y : A → Bool × Bool | y (f x) ≠ y x} :=
    (isClosed_discrete {p : (Bool × Bool) × (Bool × Bool) | p.1 ≠ p.2}).preimage
      (f := fun y : A → Bool × Bool ↦ (y (f x), y x))
      ((continuous_apply (f x)).prodMk (continuous_apply x))
  have he : ∀ᶠ s in atTop, c s ∈ {y | y (f x) ≠ y x} :=
    (eventually_ge_atTop {x}).mono fun s hs ↦ hc s x (hs (Finset.mem_singleton_self _))
  have hm : z ∈ closure {y | y (f x) ≠ y x} :=
    mem_closure_iff_clusterPt.mpr (hz.mono (le_principal_iff.mpr he))
  rwa [hu.closure_eq] at hm

/-- A fixed-point-free map has a finite coloring separating it from the identity.
One color class is large, and continuity forces a fixed point. -/
theorem fixedPointProperty {F : Ultrafilter ℕ} : FixedPointProperty (UltrafilterTopology F) := by
  refine ⟨fun f hf ↦ ?_⟩
  by_contra! h
  obtain ⟨c, hc⟩ := exists_coloring h
  obtain ⟨i, hi⟩ := (Ultrafilter.eventually_exists_iff (f := filter F)
    (P := fun i x ↦ c x = i)).mp (Eventually.of_forall fun x ↦ ⟨c x, rfl⟩)
  let U := {x | c x = i}
  have hu : U ∈ filter F := hi
  have hmiss (x) : f x ∉ U := by
    intro hx
    have hv := mem_filter_of_isOpen ((isOpen_iff.mpr (.inl hu)).preimage hf) ⟨x, hx⟩
    obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem (inter_mem hu hv)
    exact hc y (Eq.trans hy' (Eq.symm hy))
  have hb (x) : f ⁻¹' insert (f x) U ∈ filter F :=
    mem_filter_of_isOpen ((isOpen_iff.mpr
      (.inl (mem_of_superset hu (subset_insert _ _)))).preimage hf)
      ⟨x, mem_insert _ _⟩
  obtain ⟨x⟩ := (Filter.nonempty_of_mem hu).to_subtype
  obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem (inter_mem (hb x) (hb (f x)))
  exact h _ (((mem_insert_iff.mp hy').resolve_right (hmiss _)).symm.trans
    ((mem_insert_iff.mp hy).resolve_right (hmiss _)))

end UltrafilterTopology

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.GenericPoints
section _Consolidated_006

/-!
# Generic and focal points

In the specialization preorder a generic point is a greatest element and a focal
point is a least element. Either one gives a contraction with a single jump.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- Some point specializes to every point. -/
class HasGenericPoint (X : Type*) [TopologicalSpace X] : Prop where
  /-- A generic point. -/
  out : ∃ p : X, ∀ x : X, p ⤳ x

/-- Every point specializes to one common point. -/
class HasFocalPoint (X : Type*) [TopologicalSpace X] : Prop where
  /-- A focal point. -/
  out : ∃ p : X, ∀ x : X, x ⤳ p

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Quasi-sobriety passes through homeomorphisms. -/
theorem Homeomorph.quasiSober_iff (e : X ≃ₜ Y) : QuasiSober X ↔ QuasiSober Y :=
  ⟨fun _ ↦ e.symm.isClosedEmbedding.quasiSober, fun _ ↦ e.isClosedEmbedding.quasiSober⟩

/-- Quasi-sobriety and the T₀ axiom together give sobriety. -/
theorem sober_of_quasiSober [QuasiSober X] [T0Space X] : SoberSpace X where
  toQuasiSober := inferInstance
  toT0Space := inferInstance

/-- A finite open set meeting an irreducible closed set gives a finite closed cover
by the point closures in their intersection and the complement of the open set. -/
theorem LocallyFiniteSpace.quasiSober [h : LocallyFiniteSpace X] : QuasiSober X := by
  classical
  constructor
  intro F hi hc
  obtain ⟨x, hx⟩ := hi.nonempty
  obtain ⟨s, hs, hf⟩ := h.out x
  obtain ⟨U, hUs, ho, hxu⟩ := mem_nhds_iff.mp hs
  let C : Set (Set X) := insert Uᶜ ((fun y : X ↦ closure {y}) '' (F ∩ U))
  have hfc : C.Finite :=
    ((hf.subset (inter_subset_right.trans hUs)).image _).insert _
  have closed : ∀ z ∈ C, IsClosed z := by
    rintro _ (rfl | ⟨y, _, rfl⟩)
    · exact ho.isClosed_compl
    · exact isClosed_closure
  have cover : F ⊆ ⋃₀ C := by
    intro y hy
    by_cases hyu : y ∈ U
    · exact mem_sUnion.mpr ⟨closure {y}, .inr ⟨y, ⟨hy, hyu⟩, rfl⟩, subset_closure rfl⟩
    · exact mem_sUnion.mpr ⟨Uᶜ, .inl rfl, hyu⟩
  obtain ⟨z, hz, hFz⟩ := isIrreducible_iff_sUnion_isClosed.mp hi hfc.toFinset
    (by simpa only [Finite.mem_toFinset] using closed)
    (by simpa only [Finite.coe_toFinset] using cover)
  rw [Finite.mem_toFinset] at hz
  rcases hz with rfl | ⟨y, hy, rfl⟩
  · exact (hFz hx hxu).elim
  · exact ⟨y, isGenericPoint_def.mpr
      (Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hy.1) hc) hFz)⟩

/-- A space covered by Hausdorff open subspaces is quasi-sober. -/
theorem LocallyHausdorffSpace.quasiSober [h : LocallyHausdorffSpace X] : QuasiSober X := by
  let S := {U : Set X | IsOpen U ∧ T2Space U}
  have : ∀ U : S, QuasiSober U := by
    intro U
    have := U.property.2
    infer_instance
  refine quasiSober_of_open_cover S (fun U ↦ U.property.1) (eq_univ_of_forall fun x ↦ ?_)
  obtain ⟨s, hs, ht⟩ := h.out x
  obtain ⟨U, hUs, ho, hxu⟩ := mem_nhds_iff.mp hs
  exact mem_sUnion.mpr ⟨U, ⟨ho, (IsEmbedding.inclusion hUs).t2Space⟩, hxu⟩

namespace HasGenericPoint

/-- The generic points are precisely those whose singletons are dense. -/
theorem iff_dense : HasGenericPoint X ↔ ∃ p : X, Dense ({p} : Set X) := by
  constructor
  · rintro ⟨p, hp⟩
    exact ⟨p, fun x ↦ specializes_iff_mem_closure.mp (hp x)⟩
  · rintro ⟨p, hp⟩
    exact ⟨p, fun x ↦ specializes_iff_mem_closure.mpr (hp x)⟩

/-- A continuous surjection sends a generic point to a generic point. -/
theorem map {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    [h : HasGenericPoint X] : HasGenericPoint Y := by
  obtain ⟨p, hp⟩ := h.out
  exact ⟨f p, hs.forall.mpr fun x ↦ (hp x).map hf⟩

/-- Products have generic points exactly when both factors do. -/
theorem prod_iff : HasGenericPoint (X × Y) ↔ HasGenericPoint X ∧ HasGenericPoint Y := by
  constructor
  · rintro ⟨⟨p, q⟩, h⟩
    exact ⟨⟨p, fun x ↦ (h (x, q)).map continuous_fst⟩,
      ⟨q, fun y ↦ (h (p, y)).map continuous_snd⟩⟩
  · rintro ⟨⟨p, hp⟩, ⟨q, hq⟩⟩
    exact ⟨(p, q), fun z ↦ (hp z.1).prod (hq z.2)⟩

/-- Every space with a generic point is separable. -/
theorem separable [h : HasGenericPoint X] : SeparableSpace X := by
  obtain ⟨p, hp⟩ := iff_dense.mp h
  exact ⟨{p}, countable_singleton p, hp⟩

/-- Every space with a generic point is hyperconnected. -/
theorem hyperconnected [h : HasGenericPoint X] : PreirreducibleSpace X :=
  preirreducibleSpace_of_forall_specializes _ h.out.choose_spec

/-- An isolated point in a hyperconnected space is generic. -/
theorem of_isolated [PreirreducibleSpace X] [h : HasIsolatedPoint X] : HasGenericPoint X := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  exact ⟨x, specializes_of_preirreducibleSpace_of_isOpen_singleton hx⟩

/-- Quasi-sobriety produces a generic point of the whole irreducible space. -/
theorem of_quasi_sober [QuasiSober X] [PreirreducibleSpace X] [Nonempty X] : HasGenericPoint X := by
  have : IrreducibleSpace X := ⟨inferInstance⟩
  exact ⟨genericPoint X, genericPoint_specializes⟩

/-- In an R₀ space a generic point is indistinguishable from every other point. -/
theorem indiscrete [h : HasGenericPoint X] [R0Space X] : IndiscreteTopology X := by
  obtain ⟨p, hp⟩ := h.out
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    inseparable_iff_specializes_and.mpr
      ⟨(hp x).symm.trans (hp y), (hp y).symm.trans (hp x)⟩

/-- Open sets containing a generic point are path connected. -/
theorem locally_path_connected [h : HasGenericPoint X] : LocallyPathConnectedSpace X :=
  locallyPathConnectedSpace_of_forall_specializes _ h.out.choose_spec

/-- At every positive time move all points to a generic point. -/
theorem contractible [h : HasGenericPoint X] : ContractibleSpace X := by
  classical
  obtain ⟨p, hp⟩ := h.out
  let S : Set (I × X) := Prod.fst ⁻¹' ({0} : Set I)
  have hc : IsClosed S := isClosed_singleton.preimage continuous_fst
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨p, ⟨{
    toFun := S.piecewise Prod.snd (fun _ ↦ p)
    continuous_toFun := hc.continuous_piecewise_of_specializes continuous_snd
      continuous_const (fun z ↦ hp z.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise] }⟩⟩

/-- Homogeneity carries the generic point to any point. -/
theorem indiscrete_of_homogeneous [h : HasGenericPoint X] [HomogeneousSpace X] :
    IndiscreteTopology X := by
  obtain ⟨p, hp⟩ := h.out
  have hs (x y : X) : x ⤳ y := by
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out p x
    simpa only [e.apply_symm_apply] using (hp (e.symm y)).map e.continuous
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    inseparable_iff_specializes_and.mpr ⟨hs x y, hs y x⟩

end HasGenericPoint

namespace HasFocalPoint

/-- A focal point has only the entire space as a neighbourhood. -/
theorem iff_unique_nhds : HasFocalPoint X ↔ ∃ p : X, ∀ U ∈ 𝓝 p, U = univ := by
  constructor
  · rintro ⟨p, hp⟩
    exact ⟨p, fun _ h ↦ eq_univ_of_forall fun x ↦ mem_of_mem_nhds ((hp x).nhds_le_nhds h)⟩
  · rintro ⟨p, hp⟩
    refine ⟨p, fun x ↦ specializes_iff_mem_closure.mpr (mem_closure_iff_nhds.mpr ?_)⟩
    intro U hU
    rw [hp U hU]
    exact ⟨x, mem_univ _, rfl⟩

/-- A continuous surjection sends a focal point to a focal point. -/
theorem map {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    [h : HasFocalPoint X] : HasFocalPoint Y := by
  obtain ⟨p, hp⟩ := h.out
  exact ⟨f p, hs.forall.mpr fun x ↦ (hp x).map hf⟩

/-- Products have focal points exactly when both factors do. -/
theorem prod_iff : HasFocalPoint (X × Y) ↔ HasFocalPoint X ∧ HasFocalPoint Y := by
  constructor
  · rintro ⟨⟨p, q⟩, h⟩
    exact ⟨⟨p, fun x ↦ (h (x, q)).map continuous_fst⟩,
      ⟨q, fun y ↦ (h (p, y)).map continuous_snd⟩⟩
  · rintro ⟨⟨p, hp⟩, ⟨q, hq⟩⟩
    exact ⟨(p, q), fun z ↦ (hp z.1).prod (hq z.2)⟩

/-- A set of an open cover containing a focal point already covers the space. -/
theorem compact [h : HasFocalPoint X] : CompactSpace X := by
  classical
  obtain ⟨p, hp⟩ := iff_unique_nhds.mp h
  constructor
  rw [isCompact_iff_finite_subcover]
  intro ι U ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ p))
  exact ⟨{i}, fun x _ ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, (hp _ ((ho i).mem_nhds hi)).symm ▸ mem_univ x⟩⟩

/-- Every point closure contains the focal point. -/
theorem ultraconnected [h : HasFocalPoint X] : UltraconnectedSpace X := by
  obtain ⟨p, hp⟩ := h.out
  exact ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ⟨p, hp x, hp y⟩

/-- Nonempty compact ultraconnected spaces have a focal point. -/
theorem of_compact [CompactSpace X] [UltraconnectedSpace X] [Nonempty X] : HasFocalPoint X :=
  ⟨exists_forall_specializes_of_compactSpace_of_ultraconnectedSpace⟩

/-- At the final time move all points to a focal point. -/
theorem contractible [h : HasFocalPoint X] : ContractibleSpace X := by
  classical
  obtain ⟨p, hp⟩ := h.out
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hc : IsClosed S := isClosed_singleton.preimage continuous_fst
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨p, ⟨{
    toFun := S.piecewise (fun _ ↦ p) Prod.snd
    continuous_toFun := hc.continuous_piecewise_of_specializes continuous_const
      continuous_snd (fun z ↦ hp z.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise] }⟩⟩

/-- Homogeneity carries the focal point to any point. -/
theorem indiscrete_of_homogeneous [h : HasFocalPoint X] [HomogeneousSpace X] :
    IndiscreteTopology X := by
  obtain ⟨p, hp⟩ := h.out
  have hs (x y : X) : x ⤳ y := by
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out p y
    simpa only [e.apply_symm_apply] using (hp (e.symm x)).map e.continuous
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    inseparable_iff_specializes_and.mpr ⟨hs x y, hs y x⟩

end HasFocalPoint

/-- Homeomorphisms preserve the existence of generic points. -/
theorem Homeomorph.hasGenericPoint_iff (e : X ≃ₜ Y) : HasGenericPoint X ↔ HasGenericPoint Y :=
  ⟨fun _ ↦ HasGenericPoint.map e.continuous e.surjective,
    fun _ ↦ HasGenericPoint.map e.symm.continuous e.symm.surjective⟩

/-- Homeomorphisms preserve the existence of focal points. -/
theorem Homeomorph.hasFocalPoint_iff (e : X ≃ₜ Y) : HasFocalPoint X ↔ HasFocalPoint Y :=
  ⟨fun _ ↦ HasFocalPoint.map e.continuous e.surjective,
    fun _ ↦ HasFocalPoint.map e.symm.continuous e.symm.surjective⟩

/-- The new point of a closed extension is generic. -/
theorem ClosedExtension.hasGenericPoint : HasGenericPoint (ClosedExtension X) :=
  ⟨ClosedExtension.point, ClosedExtension.point_specializes⟩

/-- The new point of an open extension is focal. -/
theorem OpenExtension.hasFocalPoint : HasFocalPoint (OpenExtension X) :=
  ⟨OpenExtension.point, OpenExtension.specializes_point⟩

/-- Zero belongs to every nonempty open set of the overlapping interval. -/
theorem OverlappingInterval.hasGenericPoint : HasGenericPoint OverlappingInterval :=
  HasGenericPoint.iff_dense.mpr ⟨zero, dense_of_zero_mem rfl⟩

/-- The zero ideal is a generic point of the prime spectrum of the integers. -/
theorem PrimeIdealTopology.hasGenericPoint : HasGenericPoint (PrimeSpectrum ℤ) :=
  ⟨generic, generic_specializes⟩

section Rays

variable {α : Type*} [LinearOrder α]

/-- A greatest element is generic in the right order topology. -/
theorem RightOrderTopologies.hasGenericPoint (h : ∃ x : α, IsTop x) :
    HasGenericPoint (WithUpper α) :=
  ⟨WithUpper.toUpper h.choose, fun x ↦ IsUpper.specializes_iff.mpr
    (h.choose_spec (WithUpper.ofUpper x))⟩

/-- A greatest element is generic in the closed-ray topology. -/
theorem ClosedRayTopologies.hasGenericPoint (h : ∃ x : α, IsTop x) :
    HasGenericPoint (WithUpperSet α) :=
  ⟨WithUpperSet.toUpperSet h.choose, fun x ↦ Topology.IsUpperSet.specializes_iff_le.mpr
    (h.choose_spec (WithUpperSet.ofUpperSet x))⟩

/-- Without a greatest element the right order topology has no generic point. -/
theorem RightOrderTopologies.not_hasGenericPoint [NoMaxOrder α] :
    ¬HasGenericPoint (WithUpper α) := by
  rintro ⟨p, hp⟩
  obtain ⟨x, hx⟩ := exists_gt (WithUpper.ofUpper p)
  have hle := IsUpper.specializes_iff.mp (hp (WithUpper.toUpper x))
  exact hx.not_ge hle

/-- Without a greatest element the closed-ray topology has no generic point. -/
theorem ClosedRayTopologies.not_hasGenericPoint [NoMaxOrder α] :
    ¬HasGenericPoint (WithUpperSet α) := by
  rintro ⟨p, hp⟩
  obtain ⟨x, hx⟩ := exists_gt (WithUpperSet.ofUpperSet p)
  have hle := Topology.IsUpperSet.specializes_iff_le.mp (hp (WithUpperSet.toUpperSet x))
  exact hx.not_ge hle

end Rays

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.NetworkSquare
section _Consolidated_007

/-!
# A countable k-network for the square of the one-point compactification of the rationals

Encode points in a bounded real interval. Sequences with the same limit of their
codes have the same cluster points, whenever they have cluster points. This separates
the closures of the codes of disjoint compacta.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace
open scoped OnePoint Real

namespace TopologyByExample.OpcRationalsSquare

/-- The arctangent coordinate, with a separate endpoint at infinity. -/
noncomputable def code (x : OnePoint ℚ) : ℝ := x.elim (π / 2) (fun q ↦ Real.arctan q)

/-- The coordinate is continuous at each rational. -/
theorem continuousAt_code (q : ℚ) : ContinuousAt code (q : OnePoint ℚ) := by
  rw [ContinuousAt, OnePoint.nhds_coe_eq, tendsto_map'_iff]
  exact (Real.continuous_arctan.comp Rat.continuous_coe_real).continuousAt

/-- A rational cluster point determines the limit of the codes. -/
theorem code_eq {x : ℕ → OnePoint ℚ} {r : ℝ} {q : ℚ}
    (h : Tendsto (code ∘ x) atTop (𝓝 r)) (hx : MapClusterPt (q : OnePoint ℚ) atTop x) :
    code q = r := by
  obtain ⟨φ, hφ, ht⟩ := (hx.continuousAt_comp (continuousAt_code q)).tendsto_subseq
  exact tendsto_nhds_unique ht (h.comp hφ.tendsto_atTop)

/-- If the codes converge to the code of a rational, infinity cannot be a cluster point. -/
theorem not_cluster_infty {x : ℕ → OnePoint ℚ} {q : ℚ}
    (h : Tendsto (code ∘ x) atTop (𝓝 (code q))) : ¬MapClusterPt ∞ atTop x := by
  let u := fun n ↦ (x n).elim (0 : ℚ) id
  have he : ∀ᶠ n in atTop, x n = (u n : OnePoint ℚ) := by
    filter_upwards [h.eventually (gt_mem_nhds (Real.arctan_lt_pi_div_two q))] with n hn
    have hne : x n ≠ ∞ := by
      intro he
      change code (x n) < π / 2 at hn
      rw [he] at hn
      exact lt_irrefl _ hn
    obtain ⟨t, ht⟩ := OnePoint.ne_infty_iff_exists.mp hne
    simp [u, ← ht]
  have hu : Tendsto u atTop (𝓝 q) := by
    apply Rat.isEmbedding_coe_real.tendsto_nhds_iff.mpr
    have ht := (Real.continuousAt_tan.mpr (Real.cos_arctan_pos q).ne').tendsto.comp h
    rw [Real.tan_arctan] at ht
    apply ht.congr'
    filter_upwards [he] with n hn
    change Real.tan (code (x n)) = (u n : ℝ)
    rw [hn]
    exact Real.tan_arctan _
  have hc := hu.isCompact_insert_range
  have ho := (OnePoint.isClosed_image_coe.mpr ⟨hc.isClosed, hc⟩).isOpen_compl
  intro hcl
  obtain ⟨n, hn, hn'⟩ := ((hcl.frequently
    (ho.mem_nhds OnePoint.infty_notMem_image_coe)).and_eventually he).exists
  exact hn ⟨u n, Or.inr (mem_range_self n), hn'.symm⟩

/-- Equal limits of codes force equality of any two corresponding cluster points. -/
theorem cluster_unique {x y : ℕ → OnePoint ℚ} {a b : OnePoint ℚ} {r : ℝ}
    (hx : MapClusterPt a atTop x) (hy : MapClusterPt b atTop y)
    (ht : Tendsto (code ∘ x) atTop (𝓝 r)) (hu : Tendsto (code ∘ y) atTop (𝓝 r)) :
    a = b := by
  induction a using OnePoint.rec <;> induction b using OnePoint.rec
  · rfl
  · exact (not_cluster_infty ((code_eq hu hy).symm ▸ ht) hx).elim
  · exact (not_cluster_infty ((code_eq ht hx).symm ▸ hu) hy).elim
  · have he := (code_eq ht hx).trans (code_eq hu hy).symm
    exact congrArg _ (Rat.cast_injective (Real.arctan_injective he))

/-- Encode both coordinates independently. -/
noncomputable def pairCode := Prod.map code code

/-- Points of the closure of the codes of a compact set lift to cluster points within it. -/
theorem cluster_lift {K : Set (OnePoint ℚ × OnePoint ℚ)} (hk : IsCompact K) {z : ℝ × ℝ}
    (hz : z ∈ closure (pairCode '' K)) :
    ∃ x : ℕ → OnePoint ℚ × OnePoint ℚ, ∃ a ∈ K, MapClusterPt a atTop x ∧
      Tendsto (pairCode ∘ x) atTop (𝓝 z) := by
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hz
  choose x hx he using hu
  obtain ⟨a, ha, hc⟩ := hk.isCountablyCompact.seq_clusterPt x (Eventually.of_forall hx)
  exact ⟨x, a, ha, hc, (show pairCode ∘ x = u from funext he).symm ▸ ht⟩

/-- The closures in the plane of codes of disjoint compact sets are disjoint. -/
theorem disjoint_closures {K L : Set (OnePoint ℚ × OnePoint ℚ)}
    (hk : IsCompact K) (hl : IsCompact L) (hd : Disjoint K L) :
    Disjoint (closure (pairCode '' K)) (closure (pairCode '' L)) := by
  refine disjoint_left.mpr fun z hz hw ↦ ?_
  obtain ⟨x, a, ha, hx, ht⟩ := cluster_lift hk hz
  obtain ⟨y, b, hb, hy, hu⟩ := cluster_lift hl hw
  have he : a = b := Prod.ext
    (cluster_unique (hx.continuousAt_comp continuous_fst.continuousAt)
      (hy.continuousAt_comp continuous_fst.continuousAt) ht.fst_nhds hu.fst_nhds)
    (cluster_unique (hx.continuousAt_comp continuous_snd.continuousAt)
      (hy.continuousAt_comp continuous_snd.continuousAt) ht.snd_nhds hu.snd_nhds)
  exact disjoint_left.mp hd ha (he.symm ▸ hb)

/-- Inverse images of a countable planar basis form a k-network. -/
theorem countableKNetwork : CountableKNetwork (OnePoint ℚ × OnePoint ℚ) := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.of_secondCountable (X := ℝ × ℝ)
  refine ⟨⟨_, hc.image (Set.preimage pairCode), fun K hk U ho hs ↦ ?_⟩⟩
  have hbound (x : OnePoint ℚ) : code x ∈ Icc (-(π / 2)) (π / 2) := by
    induction x using OnePoint.rec with
    | infty => exact ⟨neg_le_self (by positivity), le_rfl⟩
    | coe q => exact Ioo_subset_Icc_self (Real.arctan_mem_Ioo q)
  have hb : IsCompact (closure (pairCode '' K)) :=
    (isCompact_Icc.prod isCompact_Icc).of_isClosed_subset isClosed_closure
      (closure_minimal (image_subset_iff.mpr fun x _ ↦ ⟨hbound x.1, hbound x.2⟩)
        (isClosed_Icc.prod isClosed_Icc))
  have hd := disjoint_closures hk ho.isClosed_compl.isCompact
    (disjoint_compl_right.mono_left hs)
  obtain ⟨F, hf, hfin, hcov, hu⟩ :=
    hn _ hb _ isClosed_closure.isOpen_compl (disjoint_left.mp hd)
  refine ⟨_, image_mono hf, hfin.image (Set.preimage pairCode), ?_⟩
  rw [sUnion_image, ← preimage_sUnion]
  exact ⟨image_subset_iff.mp (subset_closure.trans hcov), fun x hx ↦
    by_contra fun h ↦ hu hx (subset_closure (mem_image_of_mem _ h))⟩

end TopologyByExample.OpcRationalsSquare

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.ReciprocalSubsets
section _Consolidated_008

/-!
# Reciprocal subsets and their separated unions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.ReciprocalSubsets

/-- The positive reciprocal sequence, with zero-based indexing. -/
def reciprocal (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

/-- The positive reciprocal sequence as a real subspace. -/
def reciprocalSet : Set ℝ := range reciprocal

/-- The explicit homeomorphism including the missing limit point. -/
def harmonicHomeomorph : OnePoint ℕ ≃ₜ FortSpaces.harmonicSet :=
  FortSpaces.continuous_harmonicMap.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ FortSpaces.harmonicMap_bijective)

/-- The reciprocal sequence is an embedded discrete copy of the natural numbers. -/
theorem isEmbedding_reciprocal : IsEmbedding reciprocal :=
  IsEmbedding.subtypeVal.comp (harmonicHomeomorph.isEmbedding.comp
    OnePoint.isOpenEmbedding_coe.isEmbedding)

/-- Exact identification of the reciprocal subspace with the discrete natural numbers. -/
def reciprocalHomeomorph : ℕ ≃ₜ reciprocalSet := isEmbedding_reciprocal.toHomeomorph

/-- Positive reciprocals lie at most one. -/
theorem reciprocal_le_one (n : ℕ) : reciprocal n ≤ 1 := by
  unfold reciprocal
  rw [div_le_iff₀ (by positivity)]
  simp

/-- The separated union used in Example 32, item 1. -/
def intervalUnion : Set ℝ := reciprocalSet ∪ Icc 2 3

/-- The reciprocal sequence and a distant closed interval form a topological sum. -/
def intervalUnionHomeomorph : intervalUnion ≃ₜ ℕ ⊕ unitInterval :=
  (SeparatedRealSubsets.cutHomeomorph reciprocalSet (Icc 2 3) (3 / 2)
    (by
      rintro _ ⟨n, rfl⟩
      change reciprocal n < (3 : ℝ) / 2
      have h := reciprocal_le_one n
      linarith)
    (by intro x hx; have h := hx.1; change (3 : ℝ) / 2 < x; linarith)).trans
    (reciprocalHomeomorph.symm.sumCongr (iccHomeoI 2 3 (by norm_num)))

end TopologyByExample.ReciprocalSubsets

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.AlternatingReciprocals
section _Consolidated_009

/-!
# The alternating reciprocal subset

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology OnePoint
namespace TopologyByExample.AlternatingReciprocals
open ReciprocalSubsets

/-- The exact range of the alternating sequence in Example 32, item 3. -/
def subset : Set ℝ := reciprocalSet ∪ range (fun n ↦ 1 + reciprocal n)

/-- The lower reciprocal tail, which omits the point one. -/
def tail (n : ℕ) : ℝ := reciprocal (n + 1)

/-- The upper convergent sequence, including its limit one. -/
def translated (p : OnePoint ℕ) : ℝ := 1 + (FortSpaces.harmonicMap p).val

/-- The lower tail is an embedded discrete sequence. -/
theorem isEmbedding_tail : IsEmbedding tail :=
  isEmbedding_reciprocal.comp
    (IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_of_discreteTopology
      Nat.succ_injective (fun _ _ ↦ isOpen_discrete _)).isEmbedding

/-- The upper sequence has exactly the convergent-sequence topology. -/
theorem isEmbedding_translated : IsEmbedding translated :=
  (Homeomorph.addLeft (1 : ℝ)).isEmbedding.comp
    (IsEmbedding.subtypeVal.comp harmonicHomeomorph.isEmbedding)

/-- Reassigning the shared point one gives the disjoint lower and upper pieces. -/
theorem subset_eq : subset = range tail ∪ range translated := by
  ext x
  constructor
  · rintro (⟨n, rfl⟩ | ⟨n, rfl⟩)
    · cases n with
      | zero => exact Or.inr ⟨∞, by norm_num [translated, FortSpaces.harmonicMap, reciprocal]⟩
      | succ n => exact Or.inl ⟨n, rfl⟩
    · exact Or.inr ⟨n, rfl⟩
  · rintro (⟨n, rfl⟩ | ⟨p, rfl⟩)
    · exact Or.inl ⟨n + 1, rfl⟩
    · cases p with
      | infty => exact Or.inl ⟨0, by norm_num [translated, FortSpaces.harmonicMap, reciprocal]⟩
      | coe n => exact Or.inr ⟨n, rfl⟩

/-- Every lower point is at most one half. -/
theorem tail_le_half (n : ℕ) : tail n ≤ 1 / 2 := by
  unfold tail reciprocal
  rw [div_le_iff₀ (by positivity)]
  have h : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  push_cast
  linarith

/-- Every upper point is at least one. -/
theorem one_le_translated (p : OnePoint ℕ) : 1 ≤ translated p := by
  cases p with
  | infty => simp [translated, FortSpaces.harmonicMap]
  | coe n =>
    change 1 ≤ 1 + 1 / ((n : ℝ) + 1)
    exact le_add_of_nonneg_right (by positivity)

/-- The alternating reciprocal subset is a discrete sequence plus a convergent sequence. -/
def homeomorph : subset ≃ₜ ℕ ⊕ OnePoint ℕ :=
  (Homeomorph.setCongr subset_eq).trans
    ((SeparatedRealSubsets.cutHomeomorph (range tail) (range translated) (3 / 4)
      (by
        rintro _ ⟨n, rfl⟩
        change tail n < (3 : ℝ) / 4
        have h := tail_le_half n
        linarith)
      (by
        rintro _ ⟨p, rfl⟩
        change (3 : ℝ) / 4 < translated p
        have h := one_le_translated p
        linarith)).trans
      (isEmbedding_tail.toHomeomorph.symm.sumCongr isEmbedding_translated.toHomeomorph.symm))

end TopologyByExample.AlternatingReciprocals

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.SwingleComposants
section _Consolidated_010

/-!
# A Cantor family of distinct composants

In a second countable indecomposable continuum the composant equivalence relation
is a countable union of closed relations. A binary tree of open sets gives, at
level $n$, distinct nodes whose closures avoid the first $n$ relations.
Compactness then supplies a representative on each branch.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal Function

namespace TopologyByExample.Swingle

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [SecondCountableTopology X] [PreconnectedSpace X] [Nontrivial X]

omit [PreconnectedSpace X] [Nontrivial X] in
private theorem closed_piece_relation (U : countableBasis X) :
    IsClosed {p : X × X | p.2 ∈ composantPiece p.1 U} := by
  let F : Set X := U.valᶜ
  have hF : IsClosed F := (isOpen_of_mem_countableBasis U.property).isClosed_compl
  let : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  let D : Set (F × F) := {p | ConnectedComponents.mk p.1 = ConnectedComponents.mk p.2}
  have hD : IsClosed D := isClosed_eq (ConnectedComponents.continuous_coe.comp continuous_fst)
    (ConnectedComponents.continuous_coe.comp continuous_snd)
  let f : F × F → X × X := Prod.map Subtype.val Subtype.val
  have he : f '' D = {p : X × X | p.2 ∈ composantPiece p.1 U} := by
    ext ⟨x, y⟩
    constructor
    · rintro ⟨⟨a, b⟩, hab, heq⟩
      change ((a : X), (b : X)) = (x, y) at heq
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj heq
      change (b : X) ∈ connectedComponentIn F a.val
      rw [connectedComponentIn_eq_image a.property]
      exact ⟨b, (ConnectedComponents.coe_eq_coe.mp hab) ▸ mem_connectedComponent, rfl⟩
    · intro hy
      change y ∈ connectedComponentIn F x at hy
      have hx : x ∈ F := by
        by_contra hn
        simp [connectedComponentIn_eq_empty hn] at hy
      rw [connectedComponentIn_eq_image hx] at hy
      obtain ⟨b, hb, rfl⟩ := hy
      exact ⟨(⟨x, hx⟩, b), ConnectedComponents.coe_eq_coe.mpr (connectedComponent_eq hb), rfl⟩
  rw [← he]
  exact (hD.isCompact.image (continuous_subtypeVal.prodMap continuous_subtypeVal)).isClosed

private structure Region (X : Type) [TopologicalSpace X] where
  val : Set X
  opened : IsOpen val
  inhabited : val.Nonempty

private def Region.shrink (u : Region X) : Region X :=
  let h := isCompact_singleton.exists_isOpen_closure_subset
    (u.opened.mem_nhdsSet.mpr (singleton_subset_iff.mpr u.inhabited.choose_spec))
  ⟨h.choose, h.choose_spec.1, ⟨_, h.choose_spec.2.1 (mem_singleton u.inhabited.choose)⟩⟩

omit [SecondCountableTopology X] [PreconnectedSpace X] [Nontrivial X] in
private theorem Region.closure_shrink (u : Region X) : closure u.shrink.val ⊆ u.val := by
  exact (isCompact_singleton.exists_isOpen_closure_subset
    (u.opened.mem_nhdsSet.mpr (singleton_subset_iff.mpr u.inhabited.choose_spec))).choose_spec.2.2

omit [Nontrivial X] in
private theorem refine_pairs (hX : IndecomposableSpace X) {ι : Type} [Finite ι]
    (R : Set (X × X)) (hRc : IsClosed R) (hR : ∀ p ∈ R, p.2 ∈ composant p.1)
    (u : ι → Region X) :
    ∃ v : ι → Region X, (∀ i, closure (v i).val ⊆ (u i).val) ∧
      ∀ i j, i ≠ j → ∀ x ∈ closure (v i).val, ∀ y ∈ closure (v j).val, (x, y) ∉ R := by
  classical
  let := Fintype.ofFinite ι
  let pairs := {p : ι × ι // p.1 ≠ p.2}
  have step (s : Finset pairs) : ∃ w : ι → Region X, (∀ i, (w i).val ⊆ (u i).val) ∧
      ∀ p ∈ s, ∀ x ∈ (w p.val.1).val, ∀ y ∈ (w p.val.2).val, (x, y) ∉ R := by
    induction s using Finset.induction_on with
    | empty => exact ⟨u, fun _ ↦ Subset.rfl, by simp⟩
    | @insert p s _ ih =>
      obtain ⟨w, hwu, hs⟩ := ih
      let i := p.val.1
      let j := p.val.2
      have hij : i ≠ j := p.property
      obtain ⟨x, hx⟩ := (w i).inhabited
      obtain ⟨y, hy, hyx⟩ := hX.exists_new_composant (countable_singleton x)
        (w j).opened (w j).inhabited
      have hp : (x, y) ∈ Rᶜ := fun hr ↦ hyx x (mem_singleton _) (hR _ hr)
      obtain ⟨A, B, hA, hB, hxA, hyB, hAB⟩ := isOpen_prod_iff.mp hRc.isOpen_compl x y hp
      let w' (k : ι) : Region X := if k = i then
        ⟨(w i).val ∩ A, (w i).opened.inter hA, x, hx, hxA⟩ else if k = j then
        ⟨(w j).val ∩ B, (w j).opened.inter hB, y, hy, hyB⟩ else w k
      have hw' (k) : (w' k).val ⊆ (w k).val := by
        by_cases h : k = i
        · subst k; simp [w']
        by_cases h' : k = j
        · subst k; simp [w', h]
        simp [w', h, h']
      refine ⟨w', fun k ↦ (hw' k).trans (hwu k), ?_⟩
      intro q hq a ha b hb
      rcases Finset.mem_insert.mp hq with rfl | hq
      · apply hAB
        exact ⟨(show a ∈ (w i).val ∩ A from by simpa [w', i] using ha).2,
          (show b ∈ (w j).val ∩ B from by simpa [w', j, Ne.symm hij] using hb).2⟩
      · exact hs q hq a (hw' _ ha) b (hw' _ hb)
  obtain ⟨w, hw, hs⟩ := step Finset.univ
  exact ⟨fun i ↦ (w i).shrink, fun i ↦ (w i).closure_shrink.trans (hw i),
    fun i j hij x hx y hy ↦ hs ⟨(i, j), hij⟩ (Finset.mem_univ _) x
      ((w i).closure_shrink hx) y ((w j).closure_shrink hy)⟩

private abbrev Node (n : ℕ) := Fin n → Bool

private def relations (e : ℕ → countableBasis X) (n : ℕ) : Set (X × X) :=
  ⋃ k ∈ Finset.range (n + 1), {p | p.2 ∈ composantPiece p.1 (e k)}

omit [Nontrivial X] in
private theorem level_step (hX : IndecomposableSpace X) (e : ℕ → countableBasis X) (n : ℕ)
    (u : Node n → Region X) :
    ∃ v : Node (n + 1) → Region X,
      (∀ i, closure (v i).val ⊆ (u (i ∘ Fin.castSucc)).val) ∧
      ∀ i j, i ≠ j → ∀ x ∈ closure (v i).val, ∀ y ∈ closure (v j).val,
        (x, y) ∉ relations e n := by
  apply refine_pairs hX (relations e n)
  · exact isClosed_biUnion_finset fun i _ ↦ closed_piece_relation (e i)
  · intro p hp
    obtain ⟨k, hk⟩ := mem_iUnion.mp hp
    obtain ⟨_, hk⟩ := mem_iUnion.mp hk
    rw [composant_eq_iUnion]
    exact mem_iUnion.mpr ⟨e k, hk⟩

private def level (hX : IndecomposableSpace X) (e : ℕ → countableBasis X) :
    (n : ℕ) → Node n → Region X
  | 0 => fun _ ↦ ⟨univ, isOpen_univ, univ_nonempty⟩
  | n + 1 => (level_step hX e n (level hX e n)).choose

private def res (b : ℕ → Bool) (n : ℕ) : Node n := fun i ↦ b i

private def branch (hX : IndecomposableSpace X) (e : ℕ → countableBasis X) (b : ℕ → Bool) :
    Set X := ⋂ n, closure (level hX e n (res b n)).val

private theorem branch_nonempty (hX : IndecomposableSpace X) (e : ℕ → countableBasis X)
    (b : ℕ → Bool) : (branch hX e b).Nonempty := by
  apply IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
  · intro n
    exact ((level_step hX e n (level hX e n)).choose_spec.1 (res b (n + 1))).trans subset_closure
  · exact fun n ↦ (level hX e n (res b n)).inhabited.mono subset_closure
  · exact isClosed_closure.isCompact
  · exact fun _ ↦ isClosed_closure

/-- A second countable nondegenerate indecomposable continuum has at least continuum many
distinct composants. -/
theorem continuum_le_composants (hX : IndecomposableSpace X) : 𝔠 ≤ #hX.Composants := by
  classical
  have basis_ne : Nonempty (countableBasis X) := by
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    obtain ⟨U, hU, _, _⟩ := (isBasis_countableBasis X).mem_nhds_iff.mp
      (Filter.univ_mem : Set.univ ∈ 𝓝 x)
    exact ⟨⟨U, hU⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (countableBasis X)
  let bpoint (b : ℕ → Bool) : X := (branch_nonempty hX e b).choose
  let f (b : ℕ → Bool) : hX.Composants := Quotient.mk _ (bpoint b)
  have hinj : Injective f := by
    intro b c hbc
    by_contra hne
    obtain ⟨k, hk⟩ := Function.ne_iff.mp hne
    have hm : bpoint c ∈ composant (bpoint b) := Quotient.exact hbc
    rw [composant_eq_iUnion] at hm
    obtain ⟨U, hU⟩ := mem_iUnion.mp hm
    obtain ⟨i, rfl⟩ := he U
    let n := max k i
    have hn : res b (n + 1) ≠ res c (n + 1) := by
      intro heq
      exact hk (congrFun heq ⟨k, Nat.lt_succ_of_le (le_max_left _ _)⟩)
    have hb (a : ℕ → Bool) : bpoint a ∈ closure (level hX e (n + 1) (res a (n + 1))).val :=
      mem_iInter.mp (branch_nonempty hX e a).choose_spec (n + 1)
    apply (level_step hX e n (level hX e n)).choose_spec.2 _ _ hn _ (hb b) _ (hb c)
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨Finset.mem_range.mpr
      (Nat.lt_succ_of_le (le_max_right _ _)), hU⟩⟩
  simpa using Cardinal.mk_le_of_injective hinj

end TopologyByExample.Swingle

end
end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.TorontoPairs
section _Consolidated_011

/-!
# Full-size subspaces in Toronto spaces

Deleting one point preserves the cardinality of an infinite space. So does
passing to one of the two sides of any partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Cardinal

namespace TopologyByExample.TorontoSpace

variable {X : Type*} [TopologicalSpace X] [TorontoSpace X]

/-- Compact Toronto spaces in which compact sets are closed are finite. -/
theorem finite_of_compact_kc [CompactSpace X] [KCSpace X] : Finite X := by
  by_contra! hi
  have hd : DiscreteTopology X := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have he := mk_compl_of_infinite ({x} : Set X)
      ((mk_singleton x).trans_lt (one_lt_aleph0.trans_le (aleph0_le_mk X)))
    obtain ⟨e⟩ := out _ (Cardinal.eq.mp he.symm)
    have hc : CompactSpace (({x} : Set X)ᶜ : Set X) := e.compactSpace
    exact isClosed_compl_iff.mp (KCSpace.isClosed_of_isCompact _
      (isCompact_iff_compactSpace.mpr hc))
  exact Infinite.not_finite (finite_of_compact_of_discrete (X := X))

omit [TorontoSpace X] in
private theorem noCollapse (hf : Finite (Opens X)) (s : Set X) (e : X ≃ₜ s)
    (A B : Opens X) (he : ∀ x ∈ s, x ∈ A ↔ x ∈ B) : A = B := by
  let f (x : X) := (e x).val
  have hi : IsInducing f := IsInducing.subtypeVal.comp e.isInducing
  let F (V : Opens X) : Opens X := ⟨f ⁻¹' V, V.isOpen.preimage hi.continuous⟩
  have hs : Function.Surjective F := by
    intro V
    obtain ⟨U, hu, heq⟩ := hi.isOpen_iff.mp V.isOpen
    exact ⟨⟨U, hu⟩, SetLike.ext' heq⟩
  exact (Finite.injective_iff_surjective.mpr hs) (SetLike.ext fun x ↦ he _ (e x).property)

/-- An infinite Toronto space with finitely many open sets must be indiscrete. -/
theorem indiscrete_of_finiteOpens [Infinite X] (hf : Finite (Opens X)) :
    IndiscreteTopology X := by
  apply IndiscreteTopology.of_forall_inseparable
  intro x y
  refine inseparable_iff_forall_isOpen.mpr fun U hu ↦ ?_
  let V : Opens X := ⟨U, hu⟩
  rcases (mk_set_le U).eq_or_lt with h | h
  · obtain ⟨e⟩ := out _ (Cardinal.eq.mp h.symm)
    have he : V = ⊤ := noCollapse hf U e V ⊤ fun _ ha ↦ iff_of_true ha trivial
    exact iff_of_true (show x ∈ V by rw [he]; trivial) (show y ∈ V by rw [he]; trivial)
  · obtain ⟨e⟩ := out _ (Cardinal.eq.mp (mk_compl_of_infinite U h).symm)
    have he : V = ⊥ := noCollapse hf Uᶜ e V ⊥ fun _ ha ↦ iff_of_false ha id
    exact iff_of_false (show x ∉ V by rw [he]; exact id) (show y ∉ V by rw [he]; exact id)

/-- A countable Hausdorff Toronto space is discrete. -/
theorem discrete_of_countable [Countable X] [T2Space X] : DiscreteTopology X := by
  cases finite_or_infinite X with
  | inl _ => infer_instance
  | inr _ =>
    obtain ⟨D, hd, ht⟩ := exists_infinite_discreteTopology X
    have : Infinite D := hd.to_subtype
    obtain ⟨e⟩ := out D (Cardinal.eq.mp (by rw [mk_eq_aleph0, mk_eq_aleph0]))
    exact e.symm.discreteTopology

end TopologyByExample.TorontoSpace

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.TripleCuts
section _Consolidated_012

/-!
# Compact homogeneous spaces have no cut points

Root the space at one point. For every other point choose a separation of its
complement and consider the closed side away from the root. Compactness gives
a minimal such side by Zorn's lemma, but cutting at a different point on that
side gives a smaller one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.ForbiddenTriples

variable {X : Type*} [TopologicalSpace X]

/-- A pair of indistinguishable points cannot occur in a cut-point space. -/
theorem t0Space_of_cutPointSpace [CutPointSpace X] : T0Space X := by
  refine (t0Space_iff_inseparable X).mpr fun x y h ↦ ?_
  by_contra hne
  apply CutPointSpace.cut x
  intro U V hU hV hc hu hv
  have ho := inseparable_iff_forall_isOpen.mp h
  have he : univ ⊆ U ∪ V := by
    intro z _
    by_cases hzx : z = x
    · subst z
      exact (ho _ (hU.union hV)).mpr (hc (show y ≠ x from Ne.symm hne))
    · exact hc hzx
  obtain ⟨z, -, hz⟩ := isPreconnected_univ U V hU hV he
    (hu.mono (inter_subset_inter (subset_univ _) (Subset.refl _)))
    (hv.mono (inter_subset_inter (subset_univ _) (Subset.refl _)))
  by_cases hzx : z = x
  · subst z
    exact ⟨y, Ne.symm hne, (ho _ (hU.inter hV)).mp hz⟩
  · exact ⟨z, hzx, hz⟩

private structure Split (r p : X) where
  near : Set X
  far : Set X
  near_open : IsOpen near
  far_open : IsOpen far
  disjoint : Disjoint near far
  cover : {p}ᶜ ⊆ near ∪ far
  near_omit : p ∉ near
  far_omit : p ∉ far
  root : r ∈ near
  other : far.Nonempty

private theorem split_exists [CutPointSpace X] [T1Space X] {r p : X} (h : p ≠ r) :
    Nonempty (Split r p) := by
  have cut := CutPointSpace.cut p
  unfold IsPreconnected at cut
  push Not at cut
  obtain ⟨U, V, hU, hV, hc, hu, hv, hd⟩ := cut
  let S := ({p}ᶜ : Set X)
  have hs : IsOpen S := isClosed_singleton.isOpen_compl
  have cov : S ⊆ (S ∩ U) ∪ (S ∩ V) := by
    intro x hx
    exact (hc hx).imp (fun h ↦ ⟨hx, h⟩) fun h ↦ ⟨hx, h⟩
  have dis : Disjoint (S ∩ U) (S ∩ V) :=
    disjoint_left.mpr fun {x} hx hy ↦
      (not_nonempty_iff_eq_empty.mpr hd) ⟨x, hx.1, hx.2, hy.2⟩
  have om : ∀ W : Set X, p ∉ S ∩ W := fun _ hp ↦ hp.1 rfl
  rcases cov h.symm with hru | hrv
  · exact ⟨⟨_, _, hs.inter hU, hs.inter hV, dis, cov, om _, om _, hru, hv⟩⟩
  · exact ⟨⟨_, _, hs.inter hV, hs.inter hU, dis.symm, union_comm _ _ ▸ cov,
      om _, om _, hrv, hu⟩⟩

variable {r p q : X}

private theorem Split.only (a : Split r p) {x : X} (hn : x ∉ a.near) (hf : x ∉ a.far) :
    x = p :=
  Classical.byContradiction fun h ↦ hf ((a.cover h).resolve_left hn)

private theorem Split.near_connected [PreconnectedSpace X] (a : Split r p) :
    IsPreconnected a.farᶜ := by
  apply isPreconnected_closed_iff.mpr
  intro F G hF hG hc hf hg
  have aux (U V : Set X) (hU : IsClosed U) (hV : IsClosed V)
      (cov : a.farᶜ ⊆ U ∪ V) (hp : p ∈ U) (hv : (a.farᶜ ∩ V).Nonempty) :
      (a.farᶜ ∩ (U ∩ V)).Nonempty := by
    have cover : univ ⊆ (U ∪ a.nearᶜ) ∪ (a.farᶜ ∩ V) := by
      intro x _
      by_cases hx : x ∈ a.near
      · have hxf : x ∉ a.far := disjoint_left.mp a.disjoint hx
        exact (cov hxf).imp (fun h ↦ Or.inl h) fun h ↦ ⟨hxf, h⟩
      · exact Or.inl (Or.inr hx)
    obtain ⟨x, -, hxn, hxf, hxv⟩ := isPreconnected_closed_iff.mp isPreconnected_univ _ _
      (hU.union a.near_open.isClosed_compl) (a.far_open.isClosed_compl.inter hV) cover
      ⟨p, trivial, Or.inl hp⟩ (hv.mono (subset_inter (subset_univ _) (Subset.refl _)))
    exact ⟨x, hxf, hxn.elim id (fun hx ↦ (a.only hx hxf).symm ▸ hp), hxv⟩
  rcases hc a.far_omit with hp | hp
  · exact aux _ _ hF hG hc hp hg
  · rw [inter_comm F G]
    exact aux _ _ hG hF (union_comm _ _ ▸ hc) hp hf

private theorem Split.nested [PreconnectedSpace X] (a : Split r p) (b : Split r q)
    (h : q ∈ a.far) : b.nearᶜ ⊆ a.nearᶜ ∧ p ∉ b.nearᶜ := by
  have hs : a.farᶜ ⊆ b.near ∪ b.far := fun x hx ↦ b.cover (fun hq ↦ hx (hq.symm ▸ h))
  have hr : r ∉ a.far := disjoint_left.mp a.disjoint a.root
  have sub := a.near_connected.subset_left_of_subset_union b.near_open b.far_open b.disjoint
    hs ⟨r, hr, b.root⟩
  exact ⟨fun _ hn hx ↦ hn (sub (disjoint_left.mp a.disjoint hx)),
    fun hn ↦ hn (sub a.far_omit)⟩

/-- No compact T₁ space is a cut-point space. -/
theorem not_cutPointSpace_of_compact_t1 [CompactSpace X] [T1Space X] : ¬CutPointSpace X := by
  classical
  intro h
  obtain ⟨r⟩ := ‹CutPointSpace X›.toConnectedSpace.toNonempty
  have hne : ({r}ᶜ : Set X).Nonempty := by
    by_contra h
    apply CutPointSpace.cut r
    rw [not_nonempty_iff_eq_empty.mp h]
    exact isPreconnected_empty
  let I := {p : X // p ≠ r}
  let a (p : I) : Split r p.val := Classical.choice (split_exists p.property)
  let B (p : I) := (a p).nearᶜ
  have closed (p : I) : IsClosed (B p) := (a p).near_open.isClosed_compl
  have mem (p : I) : p.val ∈ B p := (a p).near_omit
  have nested (q p : I) (h : q.val ∈ B p) : B q ⊆ B p := by
    by_cases he : q.val ∈ (a p).far
    · exact ((a p).nested (a q) he).1
    · rw [show q = p from Subtype.ext ((a p).only h he)]
  have lb : ∀ c ⊆ range B, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ F ∈ range B, ∀ G ∈ c, F ⊆ G := by
    intro c hsub hch hn
    have hc : ∀ F ∈ c, IsClosed F := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact closed p
    have hdir : DirectedOn (· ⊇ ·) c := fun U hu V hv ↦ by
      rcases hch.total hu hv with h | h
      · exact ⟨U, hu, Subset.rfl, h⟩
      · exact ⟨V, hv, h, Subset.rfl⟩
    have hne' : ∀ F ∈ c, F.Nonempty := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact ⟨_, mem p⟩
    have : Nonempty c := hn.to_subtype
    obtain ⟨z, hz⟩ := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
      hdir hne' (fun F hF ↦ (hc F hF).isCompact) hc
    have hzr : z ≠ r := by
      obtain ⟨F, hf⟩ := hn
      obtain ⟨p, rfl⟩ := hsub hf
      exact fun he ↦ mem_sInter.mp hz _ hf (he.symm ▸ (a p).root)
    refine ⟨_, mem_range_self (f := B) ⟨z, hzr⟩, ?_⟩
    intro F hF
    obtain ⟨p, rfl⟩ := hsub hF
    exact nested _ _ (mem_sInter.mp hz _ hF)
  obtain ⟨w, hw⟩ := hne
  obtain ⟨M, -, ⟨p, rfl⟩, hmin⟩ :=
    zorn_superset_nonempty (range B) lb _ (mem_range_self ⟨w, hw⟩)
  obtain ⟨y, hy⟩ := (a p).other
  have hyr : y ≠ r := fun he ↦ disjoint_left.mp (a p).disjoint (he.symm ▸ (a p).root) hy
  obtain ⟨hs, hout⟩ := (a p).nested (a ⟨y, hyr⟩) hy
  exact hout (hmin (mem_range_self ⟨y, hyr⟩) hs (mem p))

/-- A compact homogeneous space has no cut point, without a separation hypothesis. -/
theorem noCutPoint_of_compact_homogeneous [CompactSpace X] [HomogeneousSpace X] :
    ¬HasCutPoint X := by
  intro h
  have : CutPointSpace X := HasCutPoint.cutPointSpace
  have : T0Space X := t0Space_of_cutPointSpace
  have : T1Space X := Classical.byContradiction
    (s7_1 X inferInstance hasClosedPoint_of_compactSpace_t0Space)
  exact not_cutPointSpace_of_compact_t1 (X := X) inferInstance

end TopologyByExample.ForbiddenTriples

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.ZeroSetExtension
section _Consolidated_013

/-!
# Extending continuous maps from maximal zero-set filters

The extension is the limit of a representing ordinary ultrafilter. Continuity
uses zero-set neighborhoods; it does not identify inverse images of arbitrary
zero-sets with their membership sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace unitInterval
namespace TopologyByExample.ZeroSets

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed lower level set of a continuous real function is a zero-set. -/
theorem isZeroSet_le {f : X → ℝ} (hf : Continuous f) (c : ℝ) :
    IsZeroSet {x | f x ≤ c} := by
  refine ⟨fun x ↦ max (f x - c) 0, (hf.sub continuous_const).max continuous_const, ?_⟩
  ext x
  simp only [mem_preimage, mem_singleton_iff, mem_ofPred_eq]
  rw [max_eq_right_iff, sub_nonpos]

/-- A closed upper level set of a continuous real function is a zero-set. -/
theorem isZeroSet_ge {f : X → ℝ} (hf : Continuous f) (c : ℝ) :
    IsZeroSet {x | c ≤ f x} := by
  refine ⟨fun x ↦ max (c - f x) 0, (continuous_const.sub hf).max continuous_const, ?_⟩
  ext x
  simp only [mem_preimage, mem_singleton_iff, mem_ofPred_eq]
  rw [max_eq_right_iff, sub_nonpos]

/-- Pulling back a bundled zero-set along a continuous function. -/
def pullback {f : X → Y} (hf : Continuous f) (Z : ZeroSet Y) : ZeroSet X :=
  ⟨f ⁻¹' (Z : Set Y), Z.property.preimage hf⟩

namespace ZUltrafilter

variable [CompactSpace Y]

/-- The value of an extension at a maximal zero-set filter. -/
def value (f : X → Y) (F : ZUltrafilter X) : Y :=
  (F.representingUltrafilter.map f).lim

/-- The representing ordinary ultrafilter converges to the extension value. -/
theorem tendsto_value (f : X → Y) (F : ZUltrafilter X) :
    Tendsto f (F.representingUltrafilter : Filter X) (𝓝 (value f F)) :=
  (F.representingUltrafilter.map f).le_nhds_lim

/-- The extension value lies in the closure of the image of every member zero-set. -/
theorem value_mem_closure (f : X → Y) (F : ZUltrafilter X) {Z : ZeroSet X}
    (hZ : Z ∈ F.val) : value f F ∈ closure (f '' (Z : Set X)) := by
  apply mem_closure_of_tendsto (tendsto_value f F)
  exact Filter.mem_of_superset ((F.mem_representingUltrafilter Z).mpr hZ)
    (fun x hx ↦ mem_image_of_mem f hx)

/-- Membership of a pulled-back zero-set forces the value into that zero-set. -/
theorem value_mem_of_mem {f : X → Y} (hf : Continuous f) (F : ZUltrafilter X)
    (Z : ZeroSet Y) (hZ : pullback hf Z ∈ F.val) : value f F ∈ (Z : Set Y) :=
  (ZeroSet.isClosed Z).mem_of_tendsto (tendsto_value f F)
    ((F.mem_representingUltrafilter (pullback hf Z)).mpr hZ)

/-- An interior zero-set neighborhood of the value pulls back to a filter member. -/
theorem mem_of_value_mem_interior {f : X → Y} (hf : Continuous f) (F : ZUltrafilter X)
    (Z : ZeroSet Y) (hZ : value f F ∈ interior (Z : Set Y)) : pullback hf Z ∈ F.val := by
  by_contra hn
  obtain ⟨W, hW, hd⟩ := F.exists_disjoint_of_notMem hn
  have hs : f '' (W : Set X) ⊆ (interior (Z : Set Y))ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ h
    exact disjoint_left.mp hd (show f x ∈ (Z : Set Y) from interior_subset h) hx
  exact (closure_minimal hs isOpen_interior.isClosed_compl) (value_mem_closure f F hW) hZ

variable [T2Space Y]

/-- A compact Hausdorff target admits continuous extensions from the zero-set filter space. -/
theorem continuous_value {f : X → Y} (hf : Continuous f) :
    Continuous (value f : ZUltrafilter X → Y) := by
  apply continuous_def.mpr
  intro V hV
  apply isOpen_iff_mem_nhds.mpr
  intro F hF
  obtain ⟨g, hg, hgF, hgV⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen (value f F) V hV hF
  let Z : ZeroSet Y := ⟨{y | (1 / 2 : ℝ) ≤ g y},
    isZeroSet_ge (continuous_subtypeVal.comp hg) (1 / 2)⟩
  have hFn : F ∉ basic (pullback hf Z) := by
    intro h
    have hm := value_mem_of_mem hf F Z h
    change (1 / 2 : ℝ) ≤ g (value f F) at hm
    rw [hgF] at hm
    norm_num at hm
  refine mem_of_superset ((isClosed_basic (pullback hf Z)).isOpen_compl.mem_nhds hFn) ?_
  intro G hG
  by_contra hGV
  have hgG : (g (value f G) : ℝ) = 1 := congrArg Subtype.val (hgV hGV)
  have hGi : value f G ∈ interior (Z : Set Y) := by
    apply mem_interior_iff_mem_nhds.mpr
    have hopen : IsOpen {y | (1 / 2 : ℝ) < g y} :=
      isOpen_lt continuous_const (continuous_subtypeVal.comp hg)
    refine mem_of_superset (hopen.mem_nhds ?_) (fun y h ↦ by
      change (1 / 2 : ℝ) ≤ g y
      exact le_of_lt h)
    change (1 / 2 : ℝ) < g (value f G)
    rw [hgG]
    norm_num
  exact hG (mem_of_value_mem_interior hf G Z hGi)

/-- The extension agrees with the original map at point filters. -/
@[simp] theorem value_pure {f : X → Y} (hf : Continuous f) (x : X) :
    value f (pure x) = f x := by
  by_contra hne
  obtain ⟨g, hg, hg0, hg1⟩ := CompletelyRegularSpace.completely_regular
    (f x) {value f (pure x)} isClosed_singleton
      (by simpa only [mem_singleton_iff, eq_comm] using hne)
  let Z : ZeroSet Y := ⟨{y | (g y : ℝ) = 0},
    ⟨fun y ↦ g y, continuous_subtypeVal.comp hg, rfl⟩⟩
  have hZ : pullback hf Z ∈ (pure x).val := (mem_pure x _).mpr (by
    change (g (f x) : ℝ) = 0
    rw [hg0]; rfl)
  have hm := value_mem_of_mem hf (pure x) Z hZ
  change (g (value f (pure x)) : ℝ) = 0 at hm
  have h1 := congrArg Subtype.val (hg1 (mem_singleton _))
  exact one_ne_zero (h1.symm.trans hm)

end ZUltrafilter
end TopologyByExample.ZeroSets

end

end _Consolidated_013
