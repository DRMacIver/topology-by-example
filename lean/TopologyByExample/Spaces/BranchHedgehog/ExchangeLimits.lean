/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Representatives
public import TopologyByExample.Spaces.BranchHedgehog.Tips
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Compact-open limits of arm exchanges

For convergence of the exchanges to the identity it is enough
to check that a point of a compact set sent from one moving arm
to the other lands near the root, in both directions. This is
automatic if the receiving tips converge to the root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- The compact-open topology on the homeomorphism group of the hedgehog. -/
local instance exchangeLimitsTopology : TopologicalSpace (Space ≃ₜ Space) :=
  compactOpenHomeoTopology Space

variable {J : Type*} {F : Filter J} {v w : J → Word}

/-- Control what happens to the part of a compact set in one moving arm. -/
def Transfers (F : Filter J) (v w : J → Word) : Prop :=
  ∀ (K U : Set Space), IsCompact K → IsOpen U → K ⊆ U →
    ∀ᶠ j in F, ∀ t, arm (v j) t ∈ K → arm (w j) t ∈ U

theorem transfer_near (hv : Tendsto v F cofinite)
    (hh : ∀ K : Set Space, IsCompact K → ∀ U ∈ 𝓝 root,
      ∀ᶠ j in F, ∀ t, arm (v j) t ∈ K → arm (w j) t ∈ U) :
    Transfers F v w := by
  intro K U hk hu hs
  by_cases he : root ∈ K
  · exact hh K hk U (hu.mem_nhds (hs he))
  have ha : K ⊆ ⋃ u, sector u :=
    fun _ h ↦ mem_iUnion.mpr (away (fun e ↦ he (e ▸ h)))
  obtain ⟨G, hg⟩ := hk.elim_finite_subcover _ open_sector ha
  filter_upwards [hv.eventually G.finite_toSet.eventually_cofinite_notMem] with j hj
  intro t ht
  obtain ⟨u, hu', hm⟩ := mem_iUnion₂.mp (hg ht)
  have hn : u ≠ v j := fun e ↦ hj (e ▸ hu')
  exact (hm (by simp [hn])).elim

theorem inner_segments {U : Set Space} (hu : U ∈ 𝓝 root) :
    ∀ᶠ y in 𝓝 root, ∀ s, shrink s y ∈ U := by
  obtain ⟨V, hs, ho, hv⟩ := mem_nhds_iff.mp hu
  let A := uncurry shrink ⁻¹' Vᶜ
  have hc : IsClosed A := ho.isClosed_compl.preimage continuous_shrink
  have hr : root ∈ (Prod.snd '' A)ᶜ := by
    rintro ⟨⟨s, x⟩, hx, he⟩
    change x = root at he
    exact hx (by simpa [he, uncurry] using hv)
  filter_upwards [(isClosedMap_snd_of_compactSpace _ hc).isOpen_compl.mem_nhds hr] with x hx
  exact fun s ↦ hs (by_contra fun h ↦ hx ⟨(s, x), h, rfl⟩)

theorem transfer_tips (hv : Tendsto v F cofinite)
    (hw : Tendsto (tip ∘ w) F (𝓝 root)) : Transfers F v w := by
  apply transfer_near hv
  intro K hk U hu
  filter_upwards [hw.eventually (inner_segments hu)] with j hj t _
  simpa [tip] using hj t

theorem exchange_converges (h : Transfers F v w) (h' : Transfers F w v) :
    Tendsto (fun j ↦ exchange (v j) (w j)) F (𝓝 (Homeomorph.refl Space)) := by
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro K hk U hu hs
  filter_upwards [h K U hk hu (fun _ hx ↦ hs hx), h' K U hk hu (fun _ hx ↦ hs hx)] with j hj hj'
  intro x hx
  change exchange (v j) (w j) x ∈ U
  obtain ⟨u, t, rfl⟩ := exists_arm x
  rw [exchange_arm]
  by_cases he : u = v j
  · subst u
    rw [Equiv.swap_apply_left]
    exact hj t hx
  by_cases he' : u = w j
  · subst u
    rw [Equiv.swap_apply_right]
    exact hj' t hx
  rw [Equiv.swap_apply_of_ne_of_ne he he']
  exact hs hx

end TopologyByExample.BranchHedgehog
