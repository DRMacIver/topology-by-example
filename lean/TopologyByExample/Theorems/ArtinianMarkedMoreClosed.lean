/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.ArtinianMarkedMore
public import Mathlib.Topology.ExtremallyDisconnected
import TopologyByExample.Theorems.LeafBundle025
import Mathlib.Tactic.NormNum

/-!
# Marking all closed points of a finite space

The D-space condition is retained by keeping all closed points as
singleton fibres. One further isolated point can force a fixed
point while preserving the cut point condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable [T0Space X] [Finite X]

/-- Failure of extremal disconnectedness supplies two distinct isolated
points, neither of them closed. -/
theorem two_isolated (he : ¬ExtremallyDisconnected X) :
    ∃ a b : X, IsOpen ({a} : Set X) ∧ ¬IsClosed ({a} : Set X) ∧
      IsOpen ({b} : Set X) ∧ ¬IsClosed ({b} : Set X) ∧ a ≠ b := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  by_contra hn
  apply he
  constructor
  intro U hu
  apply isOpen_iff_forall_specializes.mpr
  intro x y hxy hy
  obtain ⟨z, hz, hzU⟩ := mem_closure_iff.mp hy (nhdsKer {y}) isOpen_nhdsKer
    (subset_nhdsKer (mem_singleton y))
  obtain ⟨a, ha, hax⟩ := isolated_below x
  obtain ⟨b, hb, hbz⟩ := isolated_below z
  have hay := hax.trans hxy
  have hby := hbz.trans (mem_nhdsKer_singleton.mp hz)
  by_cases hne : a = b
  · exact hax.mem_closed isClosed_closure (subset_closure (hne.symm ▸ hbz.mem_open hu hzU))
  have hna : ¬IsClosed ({a} : Set X) := fun h ↦ Ne.symm hne
    (hby.mem_open ha (hay.mem_closed h (mem_singleton a)))
  have hnb : ¬IsClosed ({b} : Set X) := fun h ↦ hne
    (hay.mem_open hb (hby.mem_closed h (mem_singleton b)))
  exact False.elim (hn ⟨a, b, ha, hna, hb, hnb, hne⟩)

/-- Choose an extra isolated marker that preserves the cut point condition
when all closed points are marked. -/
theorem extra_isolated (he : ¬ExtremallyDisconnected X) :
    ∃ a c : X, IsOpen ({a} : Set X) ∧ ¬IsClosed ({a} : Set X) ∧
      ¬IsClosed ({c} : Set X) ∧ c ≠ a ∧
      (HasCutPoint X → ∃ x : X, ¬IsPreconnected ({x}ᶜ : Set X) ∧
        (IsClosed ({x} : Set X) ∨ x = a)) := by
  obtain ⟨a, c, ha, hna, -, hnc, hac⟩ := two_isolated he
  by_cases h : HasCutPoint X
  · obtain ⟨x, hx⟩ := h.exists_point
    by_cases hcl : IsClosed ({x} : Set X)
    · exact ⟨a, c, ha, hna, hnc, hac.symm, fun _ ↦ ⟨x, hx, Or.inl hcl⟩⟩
    have ho := (isClosed_or_isOpen_of_cut hx).resolve_left hcl
    by_cases heq : a = x
    · exact ⟨x, c, ho, hcl, hnc, heq ▸ hac.symm, fun _ ↦ ⟨x, hx, Or.inr rfl⟩⟩
    exact ⟨x, a, ho, hcl, hna, heq, fun _ ↦ ⟨x, hx, Or.inr rfl⟩⟩
  exact ⟨a, c, ha, hna, hnc, hac.symm, fun h' ↦ False.elim (h h')⟩

/-- Marking every closed point suffices for the D-space property. -/
theorem dSpace (h : IndiscreteFibres m p)
    (hs : ∀ x : X, IsClosed ({x} : Set X) → m x = 1) : VanDouwenDSpace Y := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  rw [h.dSpace_iff]
  intro x
  obtain ⟨y, hxy, hy⟩ := closed_above x
  exact ⟨y, hxy, hy, hs y hy⟩

omit [T0Space X] in
/-- Collectionwise Hausdorffness is unchanged when all closed points
are marked. -/
theorem cwh (h : IndiscreteFibres m p)
    (hs : ∀ x : X, IsClosed ({x} : Set X) → m x = 1) :
    CollectionwiseHausdorffSpace Y ↔ CollectionwiseHausdorffSpace X := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  have i : IndiscreteFibres (fun _ ↦ 1) (id : X → X) :=
    ⟨IsInducing.id, surjective_id, fun x ↦ mk_singleton x⟩
  rw [h.collectionwiseHausdorff_iff, i.collectionwiseHausdorff_iff]
  exact ⟨fun H x y z hx hy h₁ _ h₂ _ ↦ H x y z hx hy h₁ (hs _ h₁) h₂ (hs _ h₂),
    fun H x y z hx hy h₁ _ h₂ _ ↦ H x y z hx hy h₁ rfl h₂ rfl⟩

/-- Preserve all closed points and one non-closed isolated point. The
resulting space has the D-space property and a common fixed point. -/
theorem realize_closed_plus (he : ¬ExtremallyDisconnected X)
    {κ : Cardinal.{u}} (hk : 3 ≤ κ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y),
      Nonempty (SeparationQuotient Y ≃ₜ X) ∧ κ ≤ #Y ∧ (Finite Y ↔ κ < ℵ₀) ∧
      (ℵ₀ ≤ κ → #Y = κ) ∧ ¬T0Space Y ∧ HasIsolatedPoint Y ∧ HasClosedPoint Y ∧
      (HasCutPoint Y ↔ HasCutPoint X) ∧ HomeomorphismFixedPointProperty Y ∧
      ¬AbelianHomeomorphismGroup Y ∧ VanDouwenDSpace Y ∧
      (CollectionwiseHausdorffSpace Y ↔ CollectionwiseHausdorffSpace X) ∧
      ¬LocallyInjectivelyPathConnectedSpace Y := by
  classical
  obtain ⟨a, c, ha, hna, hnc, hne, hkeep⟩ := extra_isolated he
  obtain ⟨b, -, hb⟩ := closed_above a
  obtain ⟨Y, t, p, m, h, hs, hr, hm⟩ :=
    with_marks (fun x : X ↦ IsClosed ({x} : Set X) ∨ x = a) (lt_of_lt_of_le (by norm_num) hk)
  have hc : m c ≠ 1 := fun hc ↦ ((hs c).mp hc).elim hnc hne
  have hmc : m c = κ := hr c hc
  have hma : m a = 1 := (hs a).mpr (Or.inr rfl)
  have hcl (x : X) (hx : IsClosed ({x} : Set X)) := (hs x).mpr (Or.inl hx)
  obtain ⟨hl, hf, hsize⟩ := size h hm ⟨c, hmc⟩
  refine ⟨Y, t, ⟨h.quotientHomeomorph⟩, hl, hf, hsize, fun hy ↦ hc (h.t0_iff.mp hy c),
    h.endpoints.1.mpr ⟨a, ha, hma⟩, h.endpoints.2.mpr ⟨b, hb, hcl _ hb⟩, ?_, ?_,
    nonabelian h (x := c) (hmc.symm ▸ hk), dSpace h hcl, cwh h hcl, ?_⟩
  · rw [h.cut_iff]
    constructor
    · rintro ⟨_, x, hx, -⟩
      exact ⟨x, hx⟩
    intro hX
    obtain ⟨x, hx, hmark⟩ := hkeep hX
    exact ⟨hX.toPreconnectedSpace, x, hx, (hs x).mpr hmark⟩
  · rw [h.hfpp_iff]
    intro d hd
    have hd' : ¬IsClosed ({d a} : Set X) := by
      intro hh
      exact hna (by simpa using d.symm.isClosedMap _ hh)
    exact ⟨a, ((hs _).mp ((hd a).symm.trans hma)).resolve_left hd', hma⟩
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  intro hpath
  exact hna (h.local_paths_iff.mp hpath _ ha
    (hma.trans_lt (one_le_aleph0.trans_lt aleph0_lt_continuum))).1

end TopologyByExample.MarkedFibres
