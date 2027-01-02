/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Paracompact
public import TopologyByExample.Forcing.Logic.FiniteFamilies
public import TopologyByExample.Forcing.Logic.Images

/-!
# From indexed covers to families of open sets

Covers can be indexed by themselves. Going in the other direction takes
the range of a graph. Local finiteness descends because the image of
each finite set of indices is finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

variable (M : MembershipModel.{u})

/-- At each point there are only finitely many members of the family containing it. -/
def PointFinite (w X I : M.Domain) : Prop :=
  ∀ x ∈ X, ∃ D, FinitePart M w I D ∧ ∀ U ∈ I, x ∈ U → U ∈ D

derive_membership PointFinite

/-- Each point has a neighbourhood meeting only finitely many members. -/
def LocallyFinite (w X τ I : M.Domain) : Prop :=
  ∀ x ∈ X, ∃ U ∈ τ, x ∈ U ∧ ∃ D, FinitePart M w I D ∧
    ∀ V ∈ I, (∃ y ∈ V, y ∈ U) → V ∈ D

derive_membership LocallyFinite

/-- Paracompactness in terms of unindexed open covers. -/
def RefineCovers (w X τ : M.Domain) : Prop :=
  ∀ I, I ⊆ τ → Covers M X I →
    ∃ J, J ⊆ τ ∧ Covers M X J ∧ LocallyFinite M w X τ J ∧
      ∀ V ∈ J, ∃ U ∈ I, V ⊆ U

derive_membership RefineCovers

variable {M} {w X τ I J f : M.Domain}

theorem LocallyFinite.pointFinite (h : LocallyFinite M w X τ I) : PointFinite M w X I := by
  intro x hx
  obtain ⟨_, _, hu, D, hd, e⟩ := h _ hx
  exact ⟨D, hd, fun V hv hvx => e V hv ⟨x, hvx, hu⟩⟩

theorem Subsets.maps [M.Has .extensionality] [M.Has .powerset] (h : Subsets M I X f) :
    M.Maps I (M.power X) f := by
  obtain ⟨B, hB, h⟩ := h
  exact hB.eq_power ▸ h

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

/-- Use a family of subsets as its own index set. -/
theorem Family.identity (h : Family M X I) :
    ∃ f, Subsets M I X f ∧ ∀ U ∈ I, M.Edge f U U := by
  obtain ⟨f, hf, e⟩ := (RelDef.eq M).maps I (M.power X)
    (fun U hu => ⟨U, mem_power.mpr (h _ hu), rfl⟩) (fun _ _ _ _ _ _ a b => a.symm.trans b)
  exact ⟨f, ⟨_, power_spec X, hf⟩, fun U hu => (e U U).mpr ⟨hu, mem_power.mpr (h _ hu), rfl⟩⟩

theorem Finite.countable {A : M.Domain} (h : Finite M w A) (hw : M.Naturals w) :
    M.BoundedBy A w := by
  obtain ⟨n, hn, h⟩ := h
  exact h.mono (subset_refl A) (hw.down hn)

theorem finite_image {A B D : M.Domain} (hw : M.Naturals w) (hf : M.Maps A B f)
    (hi : Finite M w I) (hs : I ⊆ A) (h : ∀ y ∈ D, ∃ i ∈ I, M.Edge f i y) :
    Finite M w D := by
  apply hi.of_fibres hw (M.Edge f) h
  intro i hI
  obtain ⟨x, _, e⟩ := hf.total (hs _ hI)
  exact ⟨_, Finite.single hw x, fun _ _ he => (M.mem_single _ _).mpr (hf.unique he e)⟩

omit [M.Has .union] in
theorem IndexedCover.range (hs : Subsets M I X f) (h : IndexedCover M X τ I f) :
    M.range (M.power X) f ⊆ τ ∧ Covers M X (M.range (M.power X) f) := by
  have hf := hs.maps
  constructor
  · intro V hv
    obtain ⟨i, hi, e⟩ := hf.mem_range.mp hv
    obtain ⟨U, hu, ho⟩ := h.1 i hi
    exact hf.unique hu e ▸ ho
  · intro x hx
    obtain ⟨i, hi, U, he, hu⟩ := h.2 _ hx
    exact ⟨U, hf.mem_range.mpr ⟨i, hi, he⟩, hu⟩

theorem LocallyFiniteFamily.range (h : LocallyFiniteFamily M w X τ I f)
    (hw : M.Naturals w) (hs : Subsets M I X f) :
    LocallyFinite M w X τ (M.range (M.power X) f) := by
  intro x hx
  obtain ⟨U, hu, hxu, D, ⟨hd, hfin⟩, e⟩ := h _ hx
  let Y := M.range (M.power X) f
  let J := M.cut Y fun V => ∃ y ∈ V, y ∈ U
  have hk (V) : V ∈ J ↔ V ∈ Y ∧ ∃ y ∈ V, y ∈ U := mem_cut
  refine ⟨U, hu, hxu, J, ⟨fun _ ht => ((hk _).mp ht).1, ?_⟩, fun _ hv a =>
    (hk _).mpr ⟨hv, a⟩⟩
  apply finite_image hw hs.maps hfin hd
  intro V hv
  obtain ⟨hv', k⟩ := (hk V).mp hv
  obtain ⟨i, hi, he⟩ := hs.maps.mem_range.mp hv'
  obtain ⟨W, hW, t⟩ := e i hi
  obtain rfl := hs.maps.unique he hW
  exact ⟨i, t k, he⟩

theorem Paracompact.refineCovers (h : Paracompact M w X τ) (hw : M.Naturals w)
    (ht : Family M X τ) : RefineCovers M w X τ := by
  intro I hi hc
  have hI : Family M X I := fun U hu => ht U (hi U hu)
  obtain ⟨s, hs, e⟩ := hI.identity
  have hcov : IndexedCover M X τ I s := by
    refine ⟨fun U hu => ⟨U, e U hu, hi U hu⟩, fun x hx => ?_⟩
    obtain ⟨U, hu, hxu⟩ := hc x hx
    exact ⟨U, hu, U, e U hu, hxu⟩
  obtain ⟨J, t, hJ, hcov', hfin, k⟩ := h I s hs hcov
  obtain ⟨sub, cover⟩ := hcov'.range hJ
  refine ⟨_, sub, cover, hfin.range hw hJ, ?_⟩
  intro V hv
  obtain ⟨j, hj, he⟩ := hJ.maps.mem_range.mp hv
  obtain ⟨U, hu, W, hw', Y, hy, r⟩ := k j hj
  obtain rfl := hJ.maps.unique he hw'
  obtain rfl := hs.maps.unique (e U hu) hy
  exact ⟨_, hu, r⟩

theorem RefineCovers.paracompact (h : RefineCovers M w X τ) (ht : Family M X τ) :
    Paracompact M w X τ := by
  intro I s hs hc
  obtain ⟨hi, hcov⟩ := hc.range hs
  obtain ⟨J, hj, k, hl, hr⟩ := h _ hi hcov
  have hJ : Family M X J := fun V hv => ht V (hj _ hv)
  obtain ⟨t, hT, e⟩ := hJ.identity
  refine ⟨J, t, hT, ⟨fun V hv => ⟨V, e V hv, hj V hv⟩, ?_⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨V, hv, hxv⟩ := k x hx
    exact ⟨V, hv, V, e V hv, hxv⟩
  · intro x hx
    obtain ⟨U, hu, hxu, D, hd, f⟩ := hl x hx
    exact ⟨U, hu, hxu, D, hd, fun V hv => ⟨V, e V hv, f V hv⟩⟩
  · intro V hv
    obtain ⟨U, hu, he⟩ := hr V hv
    obtain ⟨i, hi, a⟩ := hs.maps.mem_range.mp hu
    exact ⟨i, hi, V, e V hv, U, a, he⟩

theorem paracompact_iff (hw : M.Naturals w) (ht : Family M X τ) :
    Paracompact M w X τ ↔ RefineCovers M w X τ :=
  ⟨fun h => h.refineCovers hw ht, fun h => h.paracompact ht⟩

end Topology

end TopologyByExample.Forcing.MembershipModel
