/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTripleMarks
public import TopologyByExample.Theorems.ArtinianMarkedInfiniteThree

/-!
# An infinite exceptional fibre and two retained closed points

Give the third closed point an infinite fibre. At isolated points,
singletons, doubletons and large fibres distinguish three possibilities
for isolated points and local injective path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X]
  [Infinite X] [PreconnectedSpace X] [AbelianHomeomorphismGroup X]

/-- Enlarge the third closed fibre to size κ and vary the sizes over
isolated points. Prescribe local injective paths when all those
fibres can have size at least the continuum. -/
theorem large_triple (ht : ClosedTriple X) (hu : Controlled (univ : Set X))
    (A L : Prop) {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) (hl : L → ¬A ∧ 𝔠 ≤ κ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Large X Y κ ∧ PairTests X Y A ∧
      (LocallyInjectivelyPathConnectedSpace Y ↔ L) ∧
      (∀ y : Y, ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y) ∧
      HomeomorphismFixedPointProperty Y := by
  classical
  obtain ⟨E, u, v, w, q, -, hu', hv, hvu, hw, hforce⟩ := pair_marks ht hu A
  have h₂ : (2 : Cardinal.{u}) < ℵ₀ := ofNat_lt_aleph0
  let T (x : X) := IsOpen ({x} : Set X) ∧ ¬L
  obtain ⟨Y, t, p, m, h, hs, hsmall, hlarge, hb⟩ :=
    three_sizes (fun x ↦ x ∉ E) T (h₂.trans_le hk)
  obtain ⟨_, _, d, _, -, -, hd, -, -, -, he, -⟩ := q.triple
  have hd' : m d = κ := hlarge d (not_not_intro he) (fun h' ↦ no_clopen d ⟨hd, h'.1⟩)
  have hne (x : X) (hx : x ∈ E) : m x ≠ 1 := fun h' ↦ (hs _).mp h' hx
  have hi (f : X ≃ₜ X) (hsize : ∀ x, m x = m (f x)) (x : X) : x ∈ E ↔ f x ∈ E :=
    not_iff_not.mp (by rw [← hs, ← hs, hsize])
  refine ⟨Y, t, large h hk hb hd', q.tests h hs, ?_,
    two_nontrivial h (hne _ hu') (hne _ hv) hvu,
    h.hfpp_iff.mpr fun f hsize ↦ ⟨w, (hforce f (hi f hsize)).1, (hs w).mpr hw⟩⟩
  rw [h.local_paths_iff]
  constructor
  · intro hy
    by_contra hL
    obtain ⟨a, ha, -⟩ := isolated w
    have ham := (hsmall a (Or.inr ⟨ha, hL⟩)).trans_lt (h₂.trans aleph0_lt_continuum)
    exact no_clopen a ⟨(hy a ha ham).1, ha⟩
  intro hL x hx hs'
  have heq := hlarge x (mt (q.isolated x hx).mp (hl hL).1) (fun h' ↦ h'.2 hL)
  exact (hs'.not_ge ((hl hL).2.trans_eq heq.symm)).elim

end TopologyByExample.MarkedFibres.InfiniteBase
