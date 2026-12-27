/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczSelection
public import TopologyByExample.Theorems.GammaPowers
import TopologyByExample.Theorems.GroupableHurewicz
import TopologyByExample.Theorems.OmegaLindelofPowers
import TopologyByExample.Theorems.CpFanIndexed
import all TopologyByExample.Theorems.CoverGames

/-!
# Hurewicz finite powers

Finite powers with the Hurewicz property yield both ω-Menger selection and groupable
ω-subcovers. The Gerlits–Nagy γ property suffices for both in every finite power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CoverGames

/-- The Hurewicz property in every finite power. -/
@[expose] def OmegaHurewicz (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ n : ℕ, Hurewicz (Fin n → X)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Projection onto the only coordinate gives ordinary Hurewicz selection. -/
theorem OmegaHurewicz.hurewicz (h : OmegaHurewicz X) : Hurewicz X :=
  (h 1).image (continuous_apply 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩

/-- Continuous surjections preserve the Hurewicz property of all finite powers. -/
theorem OmegaHurewicz.image (h : OmegaHurewicz X) {f : X → Y} (hf : Continuous f)
    (hs : Surjective f) : OmegaHurewicz Y := by
  intro n
  refine (h n).image (f := fun g i ↦ f (g i))
    (continuous_pi fun i ↦ hf.comp (continuous_apply i)) fun g ↦ ?_
  choose k hk using fun i ↦ hs (g i)
  exact ⟨k, funext hk⟩

/-- Closed subspaces inherit the property in every finite power. -/
theorem OmegaHurewicz.of_closedEmbedding (h : OmegaHurewicz Y) {f : X → Y}
    (hf : IsClosedEmbedding f) : OmegaHurewicz X :=
  fun n ↦ (h n).of_closedEmbedding (IsClosedEmbedding.piMap (f := fun _ ↦ f) fun _ ↦ hf)

/-- Invariance of the Hurewicz property of all finite powers. -/
theorem OmegaHurewicz.invariant (e : X ≃ₜ Y) : OmegaHurewicz X ↔ OmegaHurewicz Y :=
  ⟨fun h ↦ h.image e.continuous e.surjective, fun h ↦ h.image e.symm.continuous e.symm.surjective⟩

/-- Reindexing allows any finite set of coordinates. -/
theorem OmegaHurewicz.finite_power (h : OmegaHurewicz X) (ι : Type*) [Finite ι] :
    Hurewicz (ι → X) := by
  let _ := Fintype.ofFinite ι
  exact (Hurewicz.invariant (Homeomorph.piCongrLeft (Y := fun _ ↦ X)
    (Fintype.equivFin ι))).mpr (h _)

/-- Taking a finite power preserves the property. -/
theorem OmegaHurewicz.pi (h : OmegaHurewicz X) (ι : Type*) [Finite ι] :
    OmegaHurewicz (ι → X) := by
  intro n
  exact (h.finite_power (Fin n × ι)).image (f := fun g i j ↦ g (i, j))
    (continuous_pi fun i ↦ continuous_pi fun j ↦ continuous_apply (i, j))
    fun g ↦ ⟨fun p ↦ g p.1 p.2, rfl⟩

/-- Products with σ-compact spaces preserve the property. -/
theorem OmegaHurewicz.prod_sigmaCompact (h : OmegaHurewicz X) [SigmaCompactSpace Y] :
    OmegaHurewicz (X × Y) := by
  intro n
  exact ((h n).prod_sigmaCompact (Y := Fin n → Y)).image (f := fun p i ↦ (p.1 i, p.2 i))
    (continuous_pi fun i ↦ ((continuous_apply i).comp continuous_fst).prodMk
      ((continuous_apply i).comp continuous_snd))
    fun g ↦ ⟨(fun i ↦ (g i).1, fun i ↦ (g i).2), rfl⟩

/-- Finite Hurewicz selections in powers of all dimensions at most the inning number
suffice for ω-Menger selection. -/
theorem OmegaHurewicz.omegaMenger (h : OmegaHurewicz X) : Wins .omega .fin .sequence X := by
  classical
  apply Wins.of_selections
  intro U hu
  let V (k n : ℕ) (i : U n) := univ.pi (fun _ : Fin k ↦ i.val)
  have ho (k n : ℕ) (i : U n) : IsOpen (V k n i) :=
    isOpen_set_pi finite_univ fun _ _ ↦ (hu n).2.1 _ i.property
  have hc (k n : ℕ) (x : Fin k → X) : ∃ i : U n, x ∈ V k n i := by
    obtain ⟨A, hA, hs⟩ := (hu n).2.2.2 (range x) (finite_range _)
    exact ⟨⟨A, hA⟩, fun i _ ↦ hs (mem_range_self i)⟩
  choose F hF using fun k ↦ (h k).select (V k) (ho k) (hc k)
  let G (n : ℕ) := (Finset.range (n + 1)).biUnion fun k ↦ F k n
  refine ⟨fun n ↦ Subtype.val '' (G n : Set (U n)), fun n ↦
    ⟨image_subset_iff.mpr fun i _ ↦ i.property, (G n).finite_toSet.image _⟩, ?_⟩
  intro s hs
  change s.Finite at hs
  let L := hs.toFinset
  let x : Fin L.card → X := fun i ↦ L.equivFin.symm i
  obtain ⟨n, ⟨i, hi, hx⟩, hn⟩ := ((hF L.card x).and (eventually_ge_atTop L.card)).exists
  have hi' : i ∈ G n := Finset.mem_biUnion.mpr
    ⟨_, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), hi⟩
  refine ⟨i.val, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hi'⟩, fun y hy ↦ ?_⟩
  have hyL : y ∈ L := hs.mem_toFinset.mpr hy
  simpa only [x, Equiv.symm_apply_apply] using hx (L.equivFin ⟨y, hyL⟩) trivial

/-- The γ property is invariant under homeomorphisms. -/
theorem OmegaGamma.invariant (e : X ≃ₜ Y) : OmegaGamma X ↔ OmegaGamma Y :=
  ⟨fun h ↦ h.of_homeomorph e, fun h ↦ h.of_homeomorph e.symm⟩

/-- A γ-selection from a sequence of ω-covers is also an ω-selection. -/
theorem OmegaGamma.omegaRothberger (h : OmegaGamma X) : Wins .omega .one .sequence X :=
  of_sOne_omega (selectionS1_of_omegaGamma h).sOne_omega_omega

/-- Every γ-space has the Hurewicz property in all finite powers. -/
theorem OmegaGamma.omegaHurewicz (h : OmegaGamma X) : OmegaHurewicz X := by
  intro n
  have hp := h.pi_fin n
  exact hurewicz_iff_lindelof_boundedCovers.mpr
    ⟨h.omegaRothberger.finite.countable.lindelof_pi _,
      (OmegaChooseGroupable.of_omegaGamma hp).boundedCovers hp.omegaRothberger.finite⟩

end TopologyByExample.SelectionPrinciples
