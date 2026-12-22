/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitGrowing
public import TopologyByExample.Theorems.ArtinianNormalEnds
import TopologyByExample.Theorems.ArtinianFiniteUnitFibreTorsion

/-!
# Unbounded finite fibres with an exchange at the bottom

Put a finite discrete space below an infinite chain. Give its points
equal fibres, and let the finite sizes on the chain grow without
bound. An exchange of the lower points can be lifted without fixed
points, even if all isolated points have been retained.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

open ArtinianEnds ArtinianEnds.End

universe u

/-- Over a discrete initial segment and an infinite chain, choose whether
to keep isolated points, while admitting a fixed-point-free homeomorphism
and an element of infinite order. -/
theorem moving_growth {F T : Type u} [TopologicalSpace F] [Finite F] [Nontrivial F]
    [DiscreteTopology F] [TopologicalSpace T] [Infinite T] [T0Space T] [ArtinianSpace T]
    [HereditarilyConnectedSpace T] (hF : ¬HomeomorphismFixedPointProperty F) (A : Prop) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Nonempty (SeparationQuotient Y ≃ₜ End F T) ∧
      ArtinianSpace Y ∧ ¬T0Space Y ∧ #Y = #T ∧ (LocallyFiniteSpace Y ↔ LocallyFiniteSpace T) ∧
      (HasIsolatedPoint Y ↔ A) ∧ ¬HomeomorphismFixedPointProperty Y ∧
      ¬AbelianHomeomorphismGroup Y ∧ ¬TorsionHomeomorphismGroup Y ∧
      ∃ (p : Y → End F T) (m : End F T → Cardinal.{u}), IndiscreteFibres m p ∧
        (∀ x, m x < ℵ₀) ∧ ∀ n : ℕ, ∃ x, m x = ((n + 2 : ℕ) : Cardinal) := by
  classical
  obtain ⟨_, _, hc, -, -, -, -, hl, -, -, -, -, -, -, -, -, e, he, he'⟩ :=
    finite_chain (F := F) (Y := T)
  obtain ⟨s, hp, hs, hn, hbig⟩ := growing_sizes (X := T) (S := fun _ ↦ False)
    (by simp)
  let m : End F T → Cardinal.{u}
    | low _ => if A then 1 else 2
    | high t => s t
  have hm : ∀ x, 0 < m x := by
    rintro (z | t)
    · by_cases h : A <;> simp [m, h]
    exact hp t
  have hf : ∀ x, m x < ℵ₀ := by
    rintro (z | t)
    · by_cases h : A <;> simp [m, h]
    exact hs t
  obtain ⟨Y, t, p, h⟩ := IndiscreteFibres.exists_with_sizes m hm
  obtain ⟨b, hb⟩ := hbig 1
  have h₃ : 3 ≤ m (high b) := by
    change 3 ≤ s b
    rw [hb]
    norm_num
  have hT := aleph0_le_mk T
  refine ⟨Y, t, ⟨h.quotientHomeomorph⟩, h.artinian_iff.mpr inferInstance, ?_, ?_,
    h.locallyFinite_iff.trans ((and_iff_left hf).trans hl), ?_, ?_, nonabelian (x := high b) h h₃,
    ?_, p, m, h, hf, ?_⟩
  · intro hy
    rw [h.t0_iff.mp hy (high b)] at h₃
    norm_num at h₃
  · exact le_antisymm ((h.cardinality_le hT).mpr ⟨hc.le, fun x ↦ (hf x).le.trans hT⟩)
      (hc.ge.trans (mk_le_of_surjective h.surjective))
  · rw [h.endpoints.1]
    constructor
    · rintro ⟨z | z, -, hz⟩
      · simpa [m] using hz
      exact ((hn z).mp hz).elim
    intro ha
    let z := Classical.arbitrary F
    refine ⟨low z, ?_, by simp [m, ha]⟩
    rw [← image_singleton]
    exact low_open.isOpenMap _ (isOpen_discrete _)
  · intro hy
    apply hF
    constructor
    intro d
    have hd : ∀ x, m x = m (e d x) := by
      rintro (z | t)
      · rw [he]
      rw [he']
    obtain ⟨z | z, hz, hx⟩ := h.hfpp_iff.mp hy (e d) hd
    · exact ⟨z, low.inj ((he d z).symm.trans hz)⟩
    exact ((hn z).mp hx).elim
  · intro ht
    obtain ⟨n, hn⟩ := (h.torsion_iff.mp ht).1
    obtain ⟨x, hx⟩ := hbig n
    exact (Nat.cast_lt.mpr (Nat.lt_add_of_pos_right (by decide : 0 < 2))).not_ge
      (hx.symm.trans_le (hn (high x)))
  intro n
  obtain ⟨x, hx⟩ := hbig n
  exact ⟨high x, hx⟩

end TopologyByExample.MarkedFibres.InfiniteBase
