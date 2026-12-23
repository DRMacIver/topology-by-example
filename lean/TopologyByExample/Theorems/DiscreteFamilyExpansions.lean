/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.BiconnectedObstructions

/-!
# Expansions of closed discrete families, and point-finite neighbourhood assignments

## Main results

* `TopologyByExample.exists_locallyFinite_expansion`: in a countably paracompact space the points of
  a sequence whose subsets are all closed lie in open sets forming a locally finite family.
* `TopologyByExample.exists_pointFinite_expansion`: the point-finite version for arbitrary families
  in metacompact spaces.
* `TopologyByExample.not_countablyParacompactSpace_of_tangled`: an obstruction to countable
  paracompactness.
* `TopologyByExample.metacompactSpace_of_pointFinite_nhds`: neighbourhood assignments in which every
  point has finitely many centres give metacompactness.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

omit [TopologicalSpace X] in
private theorem cover_eq {ι : Type*} [Nonempty ι] {p : ι → X} :
    ⋃₀ range (fun i ↦ (range p \ {p i})ᶜ) = univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  by_cases hz : z ∈ range p
  · obtain ⟨i, rfl⟩ := hz
    exact mem_sUnion.mpr ⟨_, mem_range_self i, fun h ↦ h.2 rfl⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self (Classical.arbitrary ι), fun h ↦ hz h.1⟩

omit [TopologicalSpace X] in
private theorem choice {ι : Type*} {p : ι → X} (hp : Function.Injective p)
    {V : Set (Set X)} (hu : ⋃₀ V = univ)
    (hr : ∀ v ∈ V, ∃ u ∈ range (fun i ↦ (range p \ {p i})ᶜ), v ⊆ u) :
    ∃ g : ι → V, Function.Injective g ∧ ∀ i, p i ∈ (g i : Set X) := by
  choose W hw hm using fun i ↦ mem_sUnion.mp (hu.symm ▸ mem_univ (p i) : p i ∈ ⋃₀ V)
  refine ⟨fun i ↦ ⟨W i, hw i⟩, fun i j he ↦ ?_, hm⟩
  obtain ⟨_, ⟨k, rfl⟩, hsub⟩ := hr _ (hw i)
  have aux (l) (hl : p l ∈ W i) : l = k :=
    hp (Classical.byContradiction fun h ↦ hsub hl ⟨mem_range_self _, h⟩)
  exact (aux i (hm i)).trans
    (aux j ((show W j = W i from (congrArg Subtype.val he).symm) ▸ hm j)).symm

/-- In a countably paracompact space, a sequence whose subsets are all closed expands to a locally
finite sequence of open sets. -/
theorem exists_locallyFinite_expansion [CountablyParacompactSpace X] {p : ℕ → X}
    (hp : Function.Injective p) (hc : ∀ S ⊆ range p, IsClosed S) :
    ∃ W : ℕ → Set X, (∀ n, IsOpen (W n) ∧ p n ∈ W n) ∧ LocallyFinite W := by
  obtain ⟨V, hv, hu, hl, hr⟩ := CountablyParacompactSpace.locallyFinite_refinement _
    (countable_range fun i ↦ (range p \ {p i})ᶜ)
    (forall_mem_range.mpr fun i ↦ (hc _ sdiff_subset).isOpen_compl) cover_eq
  obtain ⟨g, hg, hm⟩ := choice hp hu hr
  exact ⟨fun n ↦ g n, fun n ↦ ⟨hv _ (g n).property, hm n⟩, hl.comp_injective hg⟩

/-- In a metacompact space, a family whose subsets are all closed expands to a point-finite family
of open sets. -/
theorem exists_pointFinite_expansion [MetacompactSpace X] {ι : Type*} {p : ι → X}
    (hp : Function.Injective p) (hc : ∀ S ⊆ range p, IsClosed S) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i) ∧ p i ∈ W i) ∧ ∀ x, {i | x ∈ W i}.Finite := by
  cases isEmpty_or_nonempty ι
  · exact ⟨fun _ ↦ ∅, isEmptyElim, fun _ ↦ toFinite _⟩
  obtain ⟨V, hv, hu, hl, hr⟩ := MetacompactSpace.pointFinite_refinement _
    (forall_mem_range.mpr fun i ↦ (hc (range p \ {p i}) sdiff_subset).isOpen_compl) cover_eq
  obtain ⟨g, hg, hm⟩ := choice hp hu hr
  exact ⟨fun n ↦ g n, fun n ↦ ⟨hv _ (g n).property, hm n⟩, fun x ↦ (hl x).preimage hg.injOn⟩

/-- Suppose that `f : X → Y` is continuous and that for any choice of neighbourhoods of the terms of
a sequence `p` in `X` some point has the property that all its neighbourhoods meet infinitely many
of them. If `f ∘ p` is injective and all subsets of its range are closed, then `Y` is not countably
paracompact. -/
theorem not_countablyParacompactSpace_of_tangled {f : X → Y} (hf : Continuous f) {p : ℕ → X}
    (ht : ∀ W : ℕ → Set X, (∀ n, IsOpen (W n) ∧ p n ∈ W n) →
      ∃ y, ∀ V ∈ 𝓝 y, ∃ᶠ n in atTop, (W n ∩ V).Nonempty)
    (hp : Function.Injective (f ∘ p)) (hc : ∀ S ⊆ range (f ∘ p), IsClosed S) :
    ¬CountablyParacompactSpace Y := by
  intro h
  obtain ⟨W, hW, hl⟩ := exists_locallyFinite_expansion hp hc
  obtain ⟨y, hy⟩ := ht (fun n ↦ f ⁻¹' W n) fun n ↦ ⟨(hW n).1.preimage hf, (hW n).2⟩
  obtain ⟨V, hV, hfin⟩ := hl (f y)
  refine hy _ (hf.continuousAt hV) ?_
  rw [← Nat.cofinite_eq_atTop]
  refine hfin.eventually_cofinite_notMem.mono fun n hn ⟨x, hx, hx'⟩ ↦ hn ⟨f x, hx, hx'⟩

/-- A space is metacompact if its points have open neighbourhoods `O x` such that every point lies
in finitely many of them. -/
theorem metacompactSpace_of_pointFinite_nhds {O : X → Set X} (ho : ∀ x, IsOpen (O x) ∧ x ∈ O x)
    (hf : ∀ y, {x | y ∈ O x}.Finite) : MetacompactSpace X := by
  refine ⟨fun U hU hu ↦ ?_⟩
  choose u hu' hx using fun x ↦ mem_sUnion.mp (hu.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  refine ⟨range fun x ↦ O x ∩ u x, forall_mem_range.mpr fun x ↦ (ho x).1.inter (hU _ (hu' x)),
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, (ho x).2, hx x⟩, fun y ↦ ?_,
    forall_mem_range.mpr fun x ↦ ⟨_, hu' x, inter_subset_right⟩⟩
  refine Finite.of_finite_image (((hf y).image fun x ↦ O x ∩ u x).subset ?_)
    Subtype.val_injective.injOn
  rintro _ ⟨⟨_, x, rfl⟩, hy, rfl⟩
  exact ⟨x, hy.1, rfl⟩

/-- A space with an isolated point is not meagre in itself. -/
theorem not_isMeagre_univ_of_isolated {x : X} (hx : IsOpen {x}) : ¬IsMeagre (univ : Set X) := by
  intro h
  obtain ⟨K, hK, -, hu⟩ := isMeagre_iff_countable_union_isNowhereDense.mp h
  obtain ⟨t, ht, hxt⟩ := mem_sUnion.mp (hu (mem_univ x))
  have : x ∈ interior (closure t) :=
    interior_maximal (singleton_subset_iff.mpr (subset_closure hxt)) hx rfl
  exact (hK t ht ▸ this : x ∈ (∅ : Set X))

/-- A closed set with a point whose removal leaves a totally disconnected set contains no
nonconstant path. -/
theorem totallyPathDisconnectedSpace_of_dispersion [T2Space X] {A : Set X} {p : X}
    (hA : IsPreconnected A) (hp : p ∈ A) (hd : IsTotallyDisconnected (A \ {p}))
    (hc : ∀ C, IsPreconnected C → C ⊆ A ∨ C.Subsingleton) : TotallyPathDisconnectedSpace X := by
  have hP : HasDispersionPoint A := by
    refine { isPreconnected_iff_preconnectedSpace.mp hA with exists_point := ⟨⟨p, hp⟩, ?_⟩ }
    intro C hC hC' x hx y hy
    refine Subtype.ext (hd (Subtype.val '' C) ?_ (hC'.image _ continuous_subtypeVal.continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨z.property, fun h ↦ hC hz (Subtype.ext h)⟩
  have hT : TotallyPathDisconnectedSpace A := BiconnectedSpace.totallyPathDisconnectedSpace
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  rcases hc _ (isPreconnected_range γ.continuous) with h | h
  · let δ : Path (X := A) ⟨x, h ⟨0, γ.source⟩⟩ ⟨y, h ⟨1, γ.target⟩⟩ :=
      { toFun := fun t ↦ ⟨γ t, h (mem_range_self t)⟩
        continuous_toFun := γ.continuous.subtype_mk _
        source' := Subtype.ext γ.source
        target' := Subtype.ext γ.target }
    exact congrArg Subtype.val (hT.eq_of_joined _ _ ⟨δ⟩)
  exact h ⟨0, γ.source⟩ ⟨1, γ.target⟩

end TopologyByExample
