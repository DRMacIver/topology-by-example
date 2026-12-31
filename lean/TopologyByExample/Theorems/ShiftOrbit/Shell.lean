/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Lift

/-!
# Reading the prescribed ultrafilter in every nonisolated germ

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open BooleanLuzin RigidTraces

namespace Action

variable {G : Type} [Group G] (a : Action G) (r : Free)

/-- Away from the identity label, read the first shell separating the
projected point from the starting point of the orbit. -/
def index (z : a.Lift r) : ℕ := PiNat.firstDiff (project z) a.centre

/-- Every punctured neighbourhood filter at the identity label projects
to the chosen ultrafilter on shell numbers. -/
theorem index_tendsto : Tendsto (a.index r) (𝓝[≠] (a.pt r 1)) (r.val : Filter ℕ) := by
  intro B hb
  let m := model (a.direction r) (range a.orbit)
  have hm : a.pt r 1 ∈ m.trace (shells a.centre B) := by
    change _ ∈ (a.direction r).point (a.orbit 1)
    rw [orbit_one, at_centre]
    exact (choice a.centre r).controls B hb
  have ho := (m.isOpen_trace (open_shells _ _)).mem_nhds hm
  apply mem_of_superset (inter_mem (mem_nhdsWithin_of_mem_nhds ho) self_mem_nhdsWithin)
  rintro z ⟨hz, hne⟩
  have he : project z ≠ a.centre := by
    intro he
    exact hne (project_injective (he.trans (by rw [project_pt, orbit_one])))
  have hh : project z ∈ shell a.centre (a.index r z) := by
    refine ⟨PiNat.mem_cylinder_firstDiff _ _, fun h ↦ ?_⟩
    exact PiNat.apply_firstDiff_ne he (PiNat.mem_cylinder_iff.mp h _ (Nat.lt_succ_self _))
  have hc := BooleanLuzin.mem_closure hz
  obtain ⟨y, hy, hu⟩ := _root_.mem_closure_iff.mp hc _ (clopen_shell _ _).2 hh
  obtain ⟨n, hn, hn'⟩ := mem_iUnion₂.mp hu
  change a.index r z ∈ B
  exact (shell_unique hn' hy) ▸ hn

/-- Every point admits a translation to the identity. -/
theorem to_identity (x : a.Lift r) :
    ∃ e : a.Lift r ≃ₜ a.Lift r, e x = a.pt r 1 :=
  (a.homogeneous r).out x _

/-- The punctured neighbourhood filter of any nonisolated point of
any subspace of the lift has the chosen ultrafilter as a quotient. -/
theorem recover {Z : Type*} [TopologicalSpace Z] {f : Z → a.Lift r} (hf : IsEmbedding f)
    {z : Z} (hz : ¬ IsOpen ({z} : Set Z)) :
    ∃ u : Z → ℕ, map u (𝓝[≠] z) = (r.val : Filter ℕ) := by
  have : NeBot (𝓝[≠] z) := ⟨mt (isOpen_singleton_iff_punctured_nhds _).mpr hz⟩
  obtain ⟨e, he⟩ := a.to_identity r (f z)
  let k := e ∘ f
  have hk : IsEmbedding k := e.isEmbedding.comp hf
  have hs : k '' ({z} : Set Z)ᶜ ⊆ ({k z} : Set (a.Lift r))ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ h
    exact hx (hk.injective h)
  have ht : Tendsto k (𝓝[≠] z) (𝓝[≠] (a.pt r 1)) := by
    rw [← he]
    exact (hk.map_nhdsWithin_eq _ _).trans_le (nhdsWithin_mono _ hs)
  exact ⟨a.index r ∘ k, r.val.unique ((a.index_tendsto r).comp ht)⟩

end Action

end TopologyByExample.ShiftOrbit
