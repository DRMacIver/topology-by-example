/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Reparametrize
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Tactic.TypeStar

/-!
# Punctures and homeomorphisms of cones with transitive complements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare.ConeMap

variable {K X : Type*} [TopologicalSpace K] [TopologicalSpace X] {v : X} (c : ConeMap K v)

include c in
/-- Deleting the vertex of a cone on a connected base leaves a connected space. -/
theorem punctured [PreconnectedSpace K] : IsPreconnected ({v}ᶜ : Set X) := by
  have : PreconnectedSpace (Ioi (0 : I)) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioi
  let f := fun z : Ioi (0 : I) × K => c.point (z.1.val, z.2)
  have hf : Continuous f := c.continuous.comp (continuous_fst.subtypeVal.prodMk continuous_snd)
  have he : range f = ({v}ᶜ : Set X) := by
    ext x
    constructor
    · rintro ⟨⟨t, k⟩, rfl⟩ hx
      exact (show (0 : I) < t.val from t.property).ne' ((c.apex _).mp hx)
    · intro hx
      obtain ⟨z, rfl⟩ := c.onto x
      have hn : z.1 ≠ 0 := mt (c.apex z).mpr hx
      have ht : (0 : I) < z.1 := lt_of_le_of_ne (unitInterval.nonneg _) hn.symm
      exact ⟨(⟨z.1, ht⟩, z.2), rfl⟩
  rw [← he]
  exact isPreconnected_range hf

variable [CompactSpace K] [T2Space X]
  (move : ∀ ⦃x y : X⦄, x ≠ v → y ≠ v → ∃ e : X ≃ₜ X, e x = y)

include c move in
/-- If homeomorphisms act transitively away from the vertex, all remaining
punctures are contractible. -/
theorem contractible_puncture {x : X} (hx : x ≠ v) :
    ContractibleSpace (↥({x}ᶜ : Set X)) := by
  obtain ⟨k⟩ := c.nonempty
  obtain ⟨e, he⟩ := move hx (show c.point (1, k) ≠ v from fun h =>
    one_ne_zero ((c.apex _).mp h))
  have d : (↥({x}ᶜ : Set X)) ≃ₜ (↥({c.point (1, k)}ᶜ : Set X)) :=
    e.subtype fun y => by
      change y ≠ x ↔ e y ≠ c.point (1, k)
      rw [← he, ne_eq, ne_eq, e.injective.eq_iff]
  exact d.contractibleSpace_iff.mpr (c.delete_base _)

include c move in
theorem no_cut [PreconnectedSpace K] : ¬HasCutPoint X := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_point
  by_cases hv : x = v
  · exact hx (hv ▸ c.punctured)
  have := c.contractible_puncture move hv
  exact hx (isPreconnected_iff_preconnectedSpace.mpr inferInstance)

include c move in
/-- A nontrivial radial motion fixes both the vertex and points in the other orbit.
Conjugation gives a nontrivial stabilizer at every point. -/
theorem stabilizers (x : X) : ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  obtain ⟨e, hv, hb, hn⟩ := c.radial_motion
  have he : e ≠ Homeomorph.refl X := fun h => hn 1 Nat.one_pos (by rw [h]; rfl)
  by_cases hx : x = v
  · exact ⟨e, hx ▸ hv, he⟩
  obtain ⟨k⟩ := c.nonempty
  obtain ⟨g, hg⟩ := move hx (show c.point (1, k) ≠ v from fun h =>
    one_ne_zero ((c.apex _).mp h))
  refine ⟨(g.trans e).trans g.symm, ?_, fun eq => he ?_⟩
  · rw [Homeomorph.trans_apply, Homeomorph.trans_apply, hg, hb, ← hg,
      Homeomorph.symm_apply_apply]
  apply DFunLike.ext
  intro y
  have h := DFunLike.congr_fun eq (g.symm y)
  exact g.symm.injective (by simpa only [Homeomorph.trans_apply,
    Homeomorph.apply_symm_apply, Homeomorph.refl_apply, id_eq] using h)

include c move in
/-- A nonidentity radial motion cannot commute with every motion off the vertex. -/
theorem nonabelian : ¬AbelianHomeomorphismGroup X := by
  intro h
  obtain ⟨e, hv, hb, hn⟩ := c.radial_motion
  obtain ⟨k⟩ := c.nonempty
  refine hn 1 Nat.one_pos (funext fun x => ?_)
  change e x = x
  by_cases hx : x = v
  · exact hx ▸ hv
  obtain ⟨g, hg⟩ := move (show c.point (1, k) ≠ v from fun h =>
    one_ne_zero ((c.apex _).mp h)) hx
  have eq := DFunLike.congr_fun (h.out g e) (c.point (1, k))
  simpa only [Homeomorph.trans_apply, hg, hb] using eq

include c in
theorem nontorsion : ¬TorsionHomeomorphismGroup X := by
  intro h
  obtain ⟨e, -, -, hn⟩ := c.radial_motion
  obtain ⟨n, hp, he⟩ := h.out e
  exact hn n hp he

end TopologyByExample.ConeSquare.ConeMap
