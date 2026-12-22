/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitMiddleFixed
import all TopologyByExample.Theorems.ArtinianFiniteUnitEndpoints

/-!
# Doubling the closed points while retaining a nonisolated singleton

In a space with a generic point but no focal point, each closed point
has a disjoint point closure. Making the closed fibres doubletons
preserves the obstruction to pseudonormality even with arbitrarily
large fibres elsewhere.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X]
  [Infinite X] [PreconnectedSpace X] [HasGenericPoint X] [HasClosedPoint X]

/-- A retained nonisolated point, with all closed fibres countable, keeps
a fixed point while forcing failure of pseudonormality. -/
theorem middle_large (hn : ¬HasFocalPoint X)
    (A L : Prop) {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (hl : L → ¬A ∧ 𝔠 ≤ κ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Large X Y κ ∧ MiddleTests Y A ∧
      ¬PseudonormalSpace Y ∧ (HasCutPoint Y ↔ HasCutPoint X ∧ A) ∧
      (LocallyInjectivelyPathConnectedSpace Y ↔ L) := by
  obtain ⟨d, hd⟩ := HasClosedPoint.exists_isClosed (X := X)
  obtain ⟨u, v, hu, hu', hv, hv', hvu⟩ := two_middle (X := X)
  let T (x : X) := IsClosed ({x} : Set X) ∨ (¬L ∧ IsOpen ({x} : Set X))
  have h₂ : (2 : Cardinal.{u}) < ℵ₀ := ofNat_lt_aleph0
  obtain ⟨Y, t, p, m, h, hs, hsmall, hlarge, hb⟩ :=
    three_sizes (middleMarks u A) T (h₂.trans_le hk)
  have v' : ¬middleMarks u A v := not_or.mpr ⟨hvu, fun a ↦ hv a.2⟩
  have hvκ := hlarge v v' (not_or.mpr ⟨hv', fun a ↦ hv a.2⟩)
  have ho (x) (hx : IsOpen ({x} : Set X)) : m x = 1 ↔ A := by
    have hx' : x ≠ u := fun e ↦ hu (e ▸ hx)
    simp [hs, middleMarks, hx, hx']
  refine ⟨Y, t, large h hk hb hvκ, middle_tests h hu hu' hs, ?_, ?_, ?_⟩
  · intro hp
    obtain ⟨b, hb⟩ := HasGenericPoint.out (X := X)
    refine hn ⟨d, fun x ↦ ?_⟩
    have hc (a : X) (ha : d ⤳ a) : m a ≤ ℵ₀ :=
      (hsmall a (Or.inr (Or.inl (by
        rw [show a = d from ha.mem_closed hd (mem_singleton _)]
        exact hd)))).trans h₂.le
    obtain ⟨z, hz, hx⟩ := h.pseudonormal_iff.mp hp b d x (hb _) (hb _)
      (by rw [hd.closure_eq]; exact countable_singleton _) hc
    exact (show z = d from hz.mem_closed hd (mem_singleton _)) ▸ hx
  · rw [h.cut_iff]
    constructor
    · rintro ⟨_, x, hx, hm⟩
      exact ⟨⟨x, hx⟩, (ho x (generic_cut inferInstance hx)).mp hm⟩
    rintro ⟨hc, ha⟩
    obtain ⟨x, hx⟩ := hc.exists_point
    exact ⟨inferInstance, x, hx, (ho x (generic_cut inferInstance hx)).mpr ha⟩
  rw [h.local_paths_iff]
  constructor
  · intro hy
    by_contra hL
    obtain ⟨a, ha, -⟩ := isolated d
    have ham := (hsmall a (Or.inr (Or.inr ⟨hL, ha⟩))).trans_lt (h₂.trans aleph0_lt_continuum)
    exact no_clopen a ⟨(hy a ha ham).1, ha⟩
  intro hL x hx hlt
  have hne := mt ((ho x hx).mp ∘ (hs x).mpr) (hl hL).1
  have heq := hlarge x hne (not_or.mpr ⟨fun hc ↦ no_clopen x ⟨hc, hx⟩, fun ht ↦ ht.1 hL⟩)
  exact (hlt.not_ge ((hl hL).2.trans_eq heq.symm)).elim

end TopologyByExample.MarkedFibres.InfiniteBase
