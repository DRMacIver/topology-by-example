/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Band
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Collar
import Mathlib.Tactic.Linarith

/-!
# A cylinder for the signed shear

Over the protected collars the endpoint laws hold in full
neighbourhoods. A closed cylinder over the complementary interval
can be chosen clear of the upper graph and all remaining fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}

/-- Conditions on the support of a change near the lower edge. -/
structure Shelter (f : X ≃ₜ X) (e : Space n → X) (F : Set (Space n)) (r R : ℝ) : Prop where
  /-- The support misses both ends. -/
  pos : 0 < r
  /-- Positive transverse radius. -/
  height : 0 < R
  /-- Affine endpoint control throughout both collars. -/
  edge : ∀ s ∈ collars r, ∀ᶠ p in 𝓝 (s, 0, 0), EdgeLaw f e p
  /-- The support misses the other fixed points. -/
  free : ∀ x ∈ F, x ∉ band n r R
  /-- The upper edge is entirely outside the support. -/
  top : ∀ s ∈ Icc (0 : ℝ) 1, (s, tent s, 0) ∉ band n r R

theorem Ready.edge_collars (h : Ready f e F) :
    ∃ r : ℝ, 0 < r ∧ r < 1 / 4 ∧
      ∀ s ∈ collars r, ∀ᶠ p in 𝓝 (s, 0, 0), EdgeLaw f e p := by
  apply collars_of_endpoints
  intro s hs
  have hc : Continuous fun t : ℝ ↦ ((t, 0, 0) : Space n) := by fun_prop
  exact (hc.tendsto s).eventually (eventually_eventually_nhds.mpr (h.laws s hs))

theorem Ready.shelter (h : Ready f e F) : ∃ r R, Shelter f e F r R := by
  obtain ⟨r, hr, -, hc⟩ := h.edge_collars
  let top := fun s : ℝ ↦ ((s, tent s, 0) : Space n)
  have ht : Continuous top :=
    continuous_id.prodMk (tent_continuous.prodMk continuous_const)
  have ho := (h.finite.isClosed.union (isCompact_Icc.image ht
    (s := Icc (0 : ℝ) 1)).isClosed).isOpen_compl
  have hs : Icc r (1 - r) ×ˢ {0} ⊆ (F ∪ top '' Icc (0 : ℝ) 1)ᶜ := by
    rintro ⟨s, u⟩ ⟨hs, hu : u = 0⟩
    subst u
    have hi : s ∈ Ioo (0 : ℝ) 1 := ⟨hr.trans_le hs.1, hs.2.trans_lt (by linarith)⟩
    rintro (hs' | ⟨t, _, he⟩)
    · exact h.free_bottom (Ioo_subset_Icc_self hi) hs'
    obtain rfl : t = s := congrArg Prod.fst he
    exact (tent_pos hi).ne' (congrArg (fun p : Space n ↦ p.2.1) he)
  obtain ⟨_, _, _, hv, hu, hv', hsub⟩ :=
    generalized_tube_lemma isCompact_Icc isCompact_singleton ho hs
  obtain ⟨R, hR, hR'⟩ := nhds_basis_closedBall.mem_iff.mp (hv.mem_nhds (hv' rfl))
  have hh : band n r R ⊆ (F ∪ top '' Icc (0 : ℝ) 1)ᶜ :=
    fun _ hp ↦ hsub ⟨hu hp.1, hR' hp.2⟩
  exact ⟨r, R, hr, hR, hc, fun _ hp hb ↦ hh hb (.inl hp),
    fun s hs hb ↦ hh hb (.inr ⟨s, hs, rfl⟩)⟩

end TopologyByExample.FixedPointIndex.Cancellation
