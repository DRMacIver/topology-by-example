/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferAtlas

/-!
# Boundary sections and rays in Prüfer surfaces

The lines above distinct centres form a discrete family of closed sets.
Vertical and oblique rays will test separation and covering properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace Filter

variable {A : Set ℝ}

/-- The boundary points above S with slope parameter in T. -/
def portion (S : Set A) (T : Set ℝ) : Set (Space A) :=
  {p | ∃ a ∈ S, ∃ u ∈ T, p = edge a u}

/-- A portion of the boundary contains no interior point. -/
theorem sky_notMem_portion (S : Set A) (T : Set ℝ) (p : Upper) : sky A p ∉ portion S T := by
  rintro ⟨a, _, u, _, he⟩
  exact edge_ne_sky a u p he.symm

/-- Boundary portions test the two coordinates independently. -/
theorem edge_mem_portion {S : Set A} {T : Set ℝ} {a : A} {u : ℝ} :
    edge a u ∈ portion S T ↔ a ∈ S ∧ u ∈ T := by
  constructor
  · rintro ⟨b, hb, v, hv, he⟩
    obtain ⟨hab, huv⟩ := patch_eq_edge ((patch_zero a u).trans he)
    have h : u = v := congrArg Prod.fst huv
    exact ⟨hab.symm ▸ hb, h.symm ▸ hv⟩
  exact fun h ↦ ⟨a, h.1, u, h.2, rfl⟩

/-- Closed sets of slopes give closed portions over arbitrary sets of centres. -/
theorem isClosed_portion (S : Set A) {T : Set ℝ} (ht : IsClosed T) :
    IsClosed (portion S T) := by
  apply isClosed_of_charts
  · have he : sky A ⁻¹' portion S T = ∅ :=
      eq_empty_iff_forall_notMem.mpr fun p ↦ sky_notMem_portion S T p
    rw [he]
    exact isClosed_empty
  intro a
  by_cases ha : a ∈ S
  · have he : patch a ⁻¹' portion S T =
        Prod.fst ⁻¹' T ∩ Prod.snd ⁻¹' {(⟨0, le_rfl⟩ : Ici (0 : ℝ))} := by
      ext p
      constructor
      · rintro ⟨b, _, v, hv, he⟩
        obtain ⟨_, rfl⟩ := patch_eq_edge he
        exact ⟨hv, rfl⟩
      rintro ⟨hx, hy⟩
      have hp : p = (p.1, (⟨0, le_rfl⟩ : Ici (0 : ℝ))) := Prod.ext rfl hy
      exact ⟨a, ha, p.1, hx, (congrArg (patch a) hp).trans (patch_zero a p.1)⟩
    rw [he]
    exact (ht.preimage continuous_fst).inter (isClosed_singleton.preimage continuous_snd)
  have he : patch a ⁻¹' portion S T = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    rintro p ⟨b, hb, v, _, hep⟩
    exact ha ((patch_eq_edge hep).1.symm ▸ hb)
  rw [he]
  exact isClosed_empty

/-- Approach the boundary point of slope s along its ray at height y. -/
def ray (a : A) (s : ℝ) (y : Ioi (0 : ℝ)) : Space A :=
  sky A (s + a.val / y.val, y)

/-- A ray has constant first coordinate in the boundary chart. -/
theorem ray_eq_patch (a : A) (s : ℝ) (y : Ioi (0 : ℝ)) :
    ray a s y = patch a (s, ⟨y, le_of_lt y.property⟩) := by
  rw [ray, ← patch_coords a]
  simp [coords]

/-- Moving the centre at fixed positive height traces a continuous horizontal line. -/
theorem continuous_ray (s : ℝ) (y : Ioi (0 : ℝ)) :
    Continuous fun a : A ↦ ray a s y :=
  (isOpenEmbedding_sky A).continuous.comp
    ((continuous_const.add (continuous_subtypeVal.div_const _)).prodMk continuous_const)

/-- An open neighbourhood of a boundary point contains a short ray there. -/
theorem ray_mem_of_mem {a : A} {s : ℝ} {U : Set (Space A)}
    (ho : IsOpen U) (h : edge a s ∈ U) :
    ∃ r > (0 : ℝ), ∀ y : Ioi (0 : ℝ), y.val < r → ray a s y ∈ U := by
  let f (y : Ici (0 : ℝ)) := patch a (s, y)
  have hf : Continuous f :=
    (isOpenEmbedding_patch a).continuous.comp (continuous_const.prodMk continuous_id)
  have hz : (⟨0, le_rfl⟩ : Ici (0 : ℝ)) ∈ f ⁻¹' U := by
    change patch a (s, ⟨0, le_rfl⟩) ∈ U
    rwa [patch_zero]
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.mp (ho.preimage hf) _ hz
  refine ⟨r, hr, fun y hy ↦ ?_⟩
  rw [ray_eq_patch]
  apply hb (a := ⟨y, le_of_lt y.property⟩)
  have hy' : 0 < y.val := y.property
  simpa [Metric.mem_ball, Subtype.dist_eq, abs_of_pos hy'] using hy

/-- A level section over countably many centres is countable. -/
theorem countable_portion {S : Set A} (hs : S.Countable) (s : ℝ) :
    (portion S {s}).Countable := by
  apply (hs.image fun a ↦ edge a s).mono
  rintro p ⟨a, ha, _, rfl, rfl⟩
  exact ⟨a, ha, rfl⟩

end TopologyByExample.Pruefer
