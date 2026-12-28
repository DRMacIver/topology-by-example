/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Mean
import Mathlib.Topology.Compactness.Compact

/-!
# Limits of averages

An ultrafilter limit on bounded real sequences preserves ordinary limits.
Algebraic linear extension makes the notation available for all sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

namespace Mean

noncomputable section

theorem exists_limit :
    ∃ m : Mean ℕ, ∀ (f : ℕ → ℝ) (a : ℝ), Tendsto f atTop (𝓝 a) → m f = a := by
  let u := Ultrafilter.of (atTop : Filter ℕ)
  let V : Submodule ℝ (ℕ → ℝ) := {
    carrier := {f | ∃ a, Tendsto f u (𝓝 a)}
    zero_mem' := ⟨0, tendsto_const_nhds⟩
    add_mem' := by
      rintro f g ⟨a, ha⟩ ⟨b, hb⟩
      exact ⟨a + b, ha.add hb⟩
    smul_mem' := by
      rintro c f ⟨a, ha⟩
      exact ⟨c * a, ha.const_mul c⟩ }
  have hex (f : V) : ∃ a, Tendsto f.val u (𝓝 a) := f.property
  choose l hl using hex
  let L : V →ₗ[ℝ] ℝ := {
    toFun := l
    map_add' := fun f g ↦ tendsto_nhds_unique (hl (f + g)) ((hl f).add (hl g))
    map_smul' := fun c f ↦ tendsto_nhds_unique (hl (c • f)) ((hl f).const_mul c) }
  obtain ⟨M, hM⟩ := LinearMap.exists_extend L
  have he (f : ℕ → ℝ) (a : ℝ) (h : Tendsto f u (𝓝 a)) : M f = a := by
    let g : V := ⟨f, a, h⟩
    exact (LinearMap.congr_fun hM g).trans (tendsto_nhds_unique (hl g) h)
  have hb (f : ℕ → ℝ) (a b : ℝ) (h : ∀ n, f n ∈ Icc a b) : M f ∈ Icc a b := by
    obtain ⟨x, hx, ht⟩ := isCompact_Icc.ultrafilter_le_nhds' (u.map f)
      (show Icc a b ∈ u.map f from show f ⁻¹' Icc a b ∈ u from Eventually.of_forall h)
    rw [he f x ht]
    exact hx
  exact ⟨⟨M, hb⟩, fun f a h ↦ he f a (h.mono_left (Ultrafilter.of_le _))⟩

/-- An averaging operation on sequences preserving ordinary limits. -/
def along : Mean ℕ := exists_limit.choose

theorem along_eq {f : ℕ → ℝ} {a : ℝ} (h : Tendsto f atTop (𝓝 a)) : along f = a :=
  exists_limit.choose_spec f a h

variable {X : Type*}

/-- Limit of a sequence of averages. -/
def limit (m : ℕ → Mean X) : Mean X where
  form := {
    toFun := fun f ↦ along (fun n ↦ m n f)
    map_add' := fun f g ↦ by
      change along (fun n ↦ (m n).form (f + g)) = _
      simp only [map_add]
      exact along.add _ _
    map_smul' := fun c f ↦ by
      change along (fun n ↦ (m n).form (c • f)) = _
      simp only [map_smul, RingHom.id_apply, smul_eq_mul]
      exact along.scale _ _ }
  bounds f a b h := along.bounds _ a b fun n ↦ (m n).bounds f a b h

theorem limit_eq {m : ℕ → Mean X} {f : X → ℝ} {a : ℝ}
    (h : Tendsto (fun n ↦ m n f) atTop (𝓝 a)) : limit m f = a := along_eq h

end
end Mean
end TopologyByExample.InjectiveGroup
