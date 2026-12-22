/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedMotion
public import TopologyByExample.Theorems.ArtinianMarkedCutBase
public import TopologyByExample.Theorems.ArtinianMarkedInfiniteThree
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions

/-!
# Removing isolated points from a moving marking

This operation changes only finitely many marks. In a nontrivial
connected space it preserves the marked closed points, and hence
the cut test when every cut is closed. A countable marked cone in
conflict with another cone never contains an isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X : Type u} [TopologicalSpace X] {P : X → Prop} {A B H D C : Prop}

/-- Keep just the nonisolated marks. -/
@[expose] def hidden (P : X → Prop) (x : X) : Prop := P x ∧ ¬IsOpen ({x} : Set X)

/-- An isolated point cannot occur in the marked closed cone of a conflict. -/
theorem Conflict.hidden (h : Conflict P) : Conflict (hidden P) := by
  obtain ⟨x, y, z, hxy, hxz, hy, hp, hn⟩ := h
  refine ⟨x, y, z, hxy, hxz, hy, fun a ha ↦ ⟨hp a ha, ?_⟩, hn⟩
  intro ho
  have h₁ : y = a := ha.mem_open ho (mem_singleton _)
  have h₂ : x = a := hxy.mem_open ho h₁
  exact hn ⟨z, h₂.trans h₁.symm ▸ hxz, specializes_rfl⟩

variable [ArtinianSpace X] [PreconnectedSpace X] [Infinite X]

/-- Removing isolated marks preserves all the closed tests. We assume
that marked cuts, if needed, can be witnessed at closed points. -/
theorem Marks.hide (f : Marks P A B H D C) (hc : C → ClosedCuts X) :
    Marks (hidden P) False B H D C ∧
    ({x | ¬hidden P x}.Finite ↔ {x | ¬P x}.Finite) ∧
    (Conflict P → Conflict (hidden P)) := by
  have keep (x : X) (hx : IsClosed ({x} : Set X)) : hidden P x ↔ P x :=
    and_iff_left fun ho ↦ InfiniteBase.no_clopen x ⟨hx, ho⟩
  obtain ⟨e, he, hp, hm⟩ := f.move
  obtain ⟨a, ha, hna, -⟩ := f.high
  obtain ⟨u, hu⟩ := f.omitted
  refine ⟨⟨⟨u, fun h ↦ hu h.1⟩, ⟨e, he, ?_, fun x h ↦ hm x h.1⟩,
    ⟨a, ha, hna, False.elim⟩, fun _ h k ↦ k.2 h, ?_, ?_, ?_, ?_⟩, ?_, Conflict.hidden⟩
  · intro x
    exact and_congr (hp x) (not_congr (endpoint_image e x).1)
  · exact (exists_congr fun x ↦ and_congr_right (keep x)).trans f.closed
  · rw [← f.cwh]
    constructor
    · exact fun h x y z h₁ h₂ hy py hz pz ↦
        h x y z h₁ h₂ hy ((keep y hy).mpr py) hz ((keep z hz).mpr pz)
    exact fun h x y z h₁ h₂ hy py hz pz ↦ h x y z h₁ h₂ hy py.1 hz pz.1
  · rw [← f.kernel]
    exact forall_congr' fun x ↦ forall_congr' (keep x)
  · constructor
    · rintro ⟨h, x, hx, hp⟩
      exact f.cuts.mp ⟨h, x, hx, hp.1⟩
    intro h
    obtain ⟨h₀, x, hx, hp⟩ := f.cuts.mpr h
    exact ⟨h₀, x, hx, (keep x ((hc h x).mp hx)).mpr hp⟩
  constructor
  · exact fun h ↦ h.subset fun _ hx k ↦ hx k.1
  intro h
  apply (h.union (finite_ends X)).subset
  intro x hx
  exact or_iff_not_imp_left.mpr fun k ↦ Or.inl (by_contra fun ho ↦ hx ⟨not_not.mp k, ho⟩)


variable [T0Space X]

/-- Size two on the isolated fibres breaks local injective paths at
every cardinality. An unmarked closed site attains the large size. -/
theorem Marks.small_isolated (f : Marks P False B H False C)
    {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Large X Y κ ∧
      ¬HasIsolatedPoint Y ∧ (HasClosedPoint Y ↔ B) ∧ (CollectionwiseHausdorffSpace Y ↔ H) ∧
      ¬VanDouwenDSpace Y ∧ (HasCutPoint Y ↔ C) ∧ ¬LocallyInjectivelyPathConnectedSpace Y ∧
      (Conflict P → ¬PseudonormalSpace Y) ∧ ¬HomeomorphismFixedPointProperty Y ∧
      (∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) := by
  have h₂ : (2 : Cardinal.{u}) < ℵ₀ := by simp
  have hn : ¬∀ x : X, IsClosed ({x} : Set X) → P x := f.kernel.mp
  push Not at hn
  obtain ⟨u, hu, hn⟩ := hn
  obtain ⟨Y, t, π, m, h, hs, hsmall, hlarge, hb⟩ :=
    three_sizes P (fun x ↦ IsOpen ({x} : Set X)) (h₂.trans_le hk)
  have hy := large h hk hb (hlarge u hn fun k ↦ InfiniteBase.no_clopen u ⟨hu, k⟩)
  obtain ⟨a, ha, hna, -⟩ := f.high
  obtain ⟨e, he, hp, hm⟩ := f.move
  have he' := invariant_sizes h hs hsmall hlarge e fun x ↦
    ⟨(hp x).symm, (endpoint_image e x).1.symm⟩
  refine ⟨Y, t, hy, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro ho
    obtain ⟨x, hx, hh⟩ := h.endpoints.1.mp ho
    exact f.opens x hx ((hs x).mp hh)
  · simpa only [h.endpoints.2, hs] using f.closed
  · simpa only [h.collectionwiseHausdorff_iff, hs] using f.cwh
  · intro hd
    obtain ⟨v, hv, -, hm⟩ := h.dSpace_iff.mp hd u
    have hvu : v = u := hv.mem_closed hu (mem_singleton _)
    exact hn (hvu ▸ ((hs v).mp hm))
  · simpa only [h.cut_iff, hs] using f.cuts
  · intro hl
    exact hna (h.local_paths_iff.mp hl a ha
      ((hsmall a (Or.inr ha)).trans_lt (h₂.trans aleph0_lt_continuum))).1
  · rintro ⟨x, y, z, hxy, hxz, hc, hw, hne⟩ hps
    exact hne (h.pseudonormal_iff.mp hps x y z hxy hxz hc
      fun w hyw ↦ ((hs w).mpr (hw w hyw)).trans_le one_le_aleph0)
  · intro hf
    obtain ⟨x, hx, hx'⟩ := h.hfpp_iff.mp hf e he'
    exact hm x ((hs x).mp hx') hx
  by_contra h'
  exact he (((h.trivial_stabilizer_iff hy.not_t0).mp h').1 e he')

end TopologyByExample.MarkedFibres.Moving
