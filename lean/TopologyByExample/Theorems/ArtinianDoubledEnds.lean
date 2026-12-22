/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedLayersModels

/-!
# Double every closed endpoint

On an infinite Artinian space, keep the nonclosed isolated points as singleton fibres and
use doubletons over the closed points. Any original failure of collectionwise Hausdorffness
gives a pair of disjoint countable closed sets that cannot be separated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X] [Infinite X]

/-- Double the closed points and retain all nonclosed isolated points. A single additional
singleton fibre can force the homeomorphism fixed-point property. -/
theorem realize_doubled {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (H : Prop)
    (hbad : ¬CollectionwiseHausdorffSpace X) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Large X Y κ ∧
      (HasIsolatedCut X → HasCutPoint Y) ∧ HasIsolatedPoint Y ∧ ¬HasClosedPoint Y ∧
      ¬VanDouwenDSpace Y ∧ CollectionwiseHausdorffSpace Y ∧
      ¬LocallyInjectivelyPathConnectedSpace Y ∧ ¬PseudonormalSpace Y ∧
      (H → HomeomorphismFixedPointProperty Y) ∧
      (¬H → HomeomorphismFixedPointProperty Y → ∀ f : X ≃ₜ X,
        ∃ x : X, f x = x ∧ IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X)) := by
  classical
  obtain ⟨d, e, hd, hnd, he, hne, hed⟩ := two_middle (X := X)
  obtain ⟨a, b, c, ha, hna, hp⟩ := choose hd
  obtain ⟨hb, hc, hab, hac, -, hcb⟩ := hp hbad
  let S (x : X) := (IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X)) ∨ H ∧ x = d
  let T (x : X) := IsClosed ({x} : Set X)
  have ht : (2 : Cardinal.{u}) < ℵ₀ := ofNat_lt_aleph0
  obtain ⟨Y, t, p, m, h, hs, hsmall, hlarge, hm⟩ := three_sizes S T (ht.trans_le hk)
  have hme : m e = κ := hlarge _ (by simp [S, he, hed]) hne
  have ho (x : X) (hx : IsOpen ({x} : Set X)) (hn : ¬IsClosed ({x} : Set X)) : m x = 1 :=
    (hs x).mpr (Or.inl ⟨hx, hn⟩)
  have hn (x : X) (hx : IsClosed ({x} : Set X)) : m x = 1 ↔ False := by
    have hxd : x ≠ d := fun h' ↦ hnd (h' ▸ hx)
    simp [hs, S, hx, hxd]
  refine ⟨Y, t, large h hk hm hme, keep_isolated_cut h (fun x _ ↦ ho x) trivial,
    h.endpoints.1.mpr ⟨a, ha, ho a ha hna⟩, ?_, ?_, ?_, ?_,
    not_pseudo h hab hac hb hc hcb ((hsmall b (Or.inr hb)).trans ht.le), ?_, ?_⟩
  · rw [h.endpoints.2]
    rintro ⟨x, hx, h₁⟩
    exact (hn _ hx).mp h₁
  · exact fun hY ↦ ((dSpace_all h hn).mp hY).1
  · exact (cwh_all h hn).mpr (Or.inl id)
  · intro hY
    have hsmall' : m a < 𝔠 := by
      rw [ho a ha hna]
      exact one_le_aleph0.trans_lt aleph0_lt_continuum
    exact hna (h.local_paths_iff.mp hY a ha hsmall').1
  · intro hH
    apply fixed_middle h hd hnd ((hs d).mpr (Or.inr ⟨hH, rfl⟩))
    intro x hxo _ h₁
    exact ((hs x).mp h₁).resolve_left (fun h' ↦ hxo h'.1) |>.2
  intro hH hf f
  have hi (x) : (S x ↔ S (f x)) ∧ (T x ↔ T (f x)) := by
    obtain ⟨h₁, h₂⟩ := endpoint_image f x
    simp [S, T, h₁, h₂, hH]
  obtain ⟨x, hx, h₁⟩ := h.hfpp_iff.mp hf f (invariant_sizes h hs hsmall hlarge f hi)
  exact ⟨x, hx, ((hs _).mp h₁).resolve_right (fun h' ↦ hH h'.1)⟩

end TopologyByExample.MarkedFibres.InfiniteBase
