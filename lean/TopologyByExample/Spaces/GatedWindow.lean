/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedProjection

/-!
# Finite windows in a gated space

A product neighbourhood of a constrained point restricts only finitely many
auxiliary coordinates and finitely many test coordinates. Shrink the former
to an open cylinder and the latter to a closed box still containing a
neighbourhood. Movements of the remaining coordinates stay in the window.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.Gated.Tests

variable {X J : Type} [TopologicalSpace X] (T : Tests X J)

/-- A neighbourhood described by an open cylinder and a closed box. -/
structure Window (p : T.space) (U : Set T.space) where
  /-- Restricted test coordinates. -/
  F : Finset J
  /-- Protected auxiliary coordinates. -/
  K : Finset ℕ
  /-- Lower endpoints. -/
  l : J → I
  /-- Upper endpoints. -/
  h : J → I
  /-- Every interval contains a neighbourhood of the corresponding coordinate. -/
  nh : ∀ j, Icc (l j) (h j) ∈ 𝓝 (p.val.2 j)
  /-- Coordinates outside the finite list are unrestricted. -/
  free : ∀ j, j ∉ F → ∀ z, z ∈ Icc (l j) (h j)
  /-- Cylinder in the base and auxiliary coordinates. -/
  V : Set (X × (ℕ → I))
  /-- The cylinder is open. -/
  op : IsOpen V
  /-- The cylinder contains the projected point. -/
  mem : T.proj p ∈ V
  /-- Varying unprotected coordinates preserves membership in the cylinder. -/
  stay : ∀ b ∈ V, ∀ t : ℕ → I, (∀ i ∈ K, t i = b.2 i) → (b.1, t) ∈ V
  /-- The cylinder and the box together refine the prescribed neighbourhood. -/
  sub : ∀ q ∈ T.box l h, T.proj q ∈ V → q ∈ U

/-- Every neighbourhood admits a finite window. -/
theorem window (p : T.space) {U : Set T.space} (hu : U ∈ 𝓝 p) :
    Nonempty (Window T p U) := by
  classical
  rw [nhds_subtype, mem_comap] at hu
  obtain ⟨S, hs, hsu⟩ := hu
  obtain ⟨B, hb, W, hw, hbw⟩ := mem_nhds_prod_iff.mp hs
  obtain ⟨D, hd, E, he, hde⟩ := mem_nhds_prod_iff.mp hb
  rw [nhds_pi, Filter.mem_pi'] at he hw
  obtain ⟨K, R, hr, hrE⟩ := he
  obtain ⟨F, L, hL, hLW⟩ := hw
  have ints (j : J) : ∃ l h : I, Icc l h ∈ 𝓝 (p.val.2 j) ∧
      (j ∉ F → ∀ z, z ∈ Icc l h) ∧ (j ∈ F → Icc l h ⊆ L j) := by
    by_cases hj : j ∈ F
    · obtain ⟨l, h, _, hn, hsub⟩ := exists_Icc_mem_subset_of_mem_nhds (hL j)
      exact ⟨l, h, hn, fun hj' ↦ (hj' hj).elim, fun _ ↦ hsub⟩
    · exact ⟨⊥, ⊤, by simp, fun _ _ ↦ ⟨bot_le, le_top⟩, fun h ↦ (hj h).elim⟩
  choose l h hl using ints
  let V := interior D ×ˢ Set.pi (K : Set ℕ) (fun i ↦ interior (R i))
  refine ⟨⟨F, K, l, h, fun j ↦ (hl j).1, fun j ↦ (hl j).2.1, V, ?_, ?_, ?_, ?_⟩⟩
  · exact isOpen_interior.prod (isOpen_set_pi K.finite_toSet fun _ _ ↦ isOpen_interior)
  · exact ⟨mem_interior_iff_mem_nhds.mpr hd,
      fun i _ ↦ mem_interior_iff_mem_nhds.mpr (hr i)⟩
  · intro b hb t ht
    refine ⟨hb.1, fun i hi ↦ ?_⟩
    change t i ∈ interior (R i)
    rw [ht i hi]
    exact hb.2 i hi
  · intro q hq hv
    apply hsu
    apply hbw
    exact ⟨hde ⟨interior_subset hv.1, hrE fun i hi ↦ interior_subset (hv.2 i hi)⟩,
      hLW fun j hj ↦ (hl j).2.2 hj (hq j)⟩

/-- The window's closed box is still a neighbourhood. -/
theorem Window.box_mem {T : Tests X J} {p : T.space} {U : Set T.space}
    (W : T.Window p U) : T.box W.l W.h ∈ 𝓝 p := by
  have ev : ∀ᶠ q : T.space in 𝓝 p, ∀ j ∈ W.F, q.val.2 j ∈ Icc (W.l j) (W.h j) :=
    (eventually_all_finset W.F).mpr fun j _ ↦
      ((continuous_apply j).comp continuous_subtypeVal.snd).continuousAt.preimage_mem_nhds (W.nh j)
  filter_upwards [ev] with q hq
  intro j
  by_cases hj : j ∈ W.F
  · exact hq j hj
  · exact W.free j hj _

end TopologyByExample.Gated.Tests
