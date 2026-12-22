/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSparse
public import TopologyByExample.Theorems.ArtinianDoubledEnds
public import TopologyByExample.Theorems.GenericPoints

/-!
# An exceptional finite fibre over a closed point

Use nonsingleton fibres everywhere. Over a nonfocal closed point a
doubleton fibre ensures failure of pseudonormality in the presence of
a generic point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X] [Infinite X]

/-- A countable fibre over a nonfocal closed point obstructs pseudonormality when a generic
point exists. One can keep every fibre nonsingleton while varying the isolated fibre sizes. -/
theorem thick_generic [hg : HasGenericPoint X] [HasClosedPoint X]
    (hn : ¬HasFocalPoint X) {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (H : Prop) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Large X Y κ ∧
      ¬HasIsolatedPoint Y ∧ ¬HasClosedPoint Y ∧ ¬HasCutPoint Y ∧
      ¬VanDouwenDSpace Y ∧ CollectionwiseHausdorffSpace Y ∧ ¬PseudonormalSpace Y ∧
      ¬HomeomorphismFixedPointProperty Y ∧
      (∀ y : Y, ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y) ∧
      (LocallyInjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ κ ∧ H) := by
  classical
  obtain ⟨g, hg⟩ := hg.out
  obtain ⟨d, hd⟩ := HasClosedPoint.exists_isClosed (X := X)
  obtain ⟨e, f, he, hne, _, _, hfe⟩ := two_middle (X := X)
  obtain ⟨a, _, _, ha, hna, _⟩ := choose he
  have ht : (2 : Cardinal.{u}) < ℵ₀ := ofNat_lt_aleph0
  let T (x : X) := x = d ∨ ¬H ∧ IsOpen ({x} : Set X)
  obtain ⟨Y, t, p, m, h, hs, hsmall, hlarge, hm⟩ :=
    three_sizes (fun _ : X ↦ False) T (ht.trans_le hk)
  have h₁ (x : X) : m x ≠ 1 := (hs x).mp
  have hme : m e = κ :=
    hlarge _ id (fun h ↦ h.elim (fun h' ↦ hne (h'.symm ▸ hd)) (fun h' ↦ he h'.2))
  refine ⟨Y, t, large h hk hm hme, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    two_nontrivial h (h₁ e) (h₁ f) hfe, ?_⟩
  · intro ho
    obtain ⟨x, _, hx⟩ := h.endpoints.1.mp ho
    exact h₁ x hx
  · intro hc
    obtain ⟨x, _, hx⟩ := h.endpoints.2.mp hc
    exact h₁ x hx
  · intro hc
    obtain ⟨_, x, _, hx⟩ := h.cut_iff.mp hc
    exact h₁ x hx
  · intro hv
    obtain ⟨x, _, _, hx⟩ := h.dSpace_iff.mp hv d
    exact h₁ x hx
  · exact h.collectionwiseHausdorff_iff.mpr fun _ x _ _ _ _ hx ↦ (h₁ x hx).elim
  · intro hp
    apply hn
    refine ⟨d, fun x ↦ ?_⟩
    have hc : (closure {d}).Countable := hd.closure_eq.symm ▸ countable_singleton d
    have hs' (y : X) (hy : d ⤳ y) : m y ≤ ℵ₀ := by
      have hy' : y = d := hy.mem_closed hd (mem_singleton d)
      exact (hsmall y (Or.inr (Or.inl hy'))).trans ht.le
    obtain ⟨y, hy, hx⟩ := h.pseudonormal_iff.mp hp _ _ _ (hg d) (hg x) hc hs'
    obtain rfl : y = d := hy.mem_closed hd (mem_singleton d)
    exact hx
  · intro hp
    obtain ⟨x, _, hx⟩ := h.hfpp_iff.mp hp (Homeomorph.refl _) (fun _ ↦ rfl)
    exact h₁ x hx
  constructor
  · intro hp
    have hc : 𝔠 ≤ m a :=
      le_of_not_gt fun h' ↦ hna (h.local_paths_iff.mp hp a ha h').1
    refine ⟨hc.trans (hm _), by_contra fun hH ↦ ?_⟩
    exact ht.not_ge ((aleph0_lt_continuum.le.trans hc).trans
      (hsmall a (Or.inr (Or.inr ⟨hH, ha⟩))))
  rintro ⟨hc, hH⟩
  apply h.local_paths_iff.mpr
  intro x hx hmx
  have hxd : x ≠ d := by
    rintro rfl
    have h' : g = x := (hg x).mem_open hx (mem_singleton x)
    exact hn ⟨x, fun y ↦ by
      have he : y = x := (hg y).mem_closed hd (show g ∈ ({x} : Set X) from h')
      rw [he]⟩
  have hm' : m x = κ := hlarge _ id (fun h ↦ h.elim hxd (fun h' ↦ h'.1 hH))
  exact (hmx.not_ge (hc.trans_eq hm'.symm)).elim

end TopologyByExample.MarkedFibres.InfiniteBase
