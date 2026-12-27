/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Compactness.Compact

/-!
# Continuous families of compact connected sets

We use the upper and lower open sets of the Vietoris topology directly.
The union over a compact connected parameter set is a subcontinuum.
Local connectedness of the parameter space gives controlled connected
extensions between neighboring members of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

variable {P X : Type*}

/-- Lower Vietoris test. -/
def hit (F : P → Set X) (U : Set X) := {p | (F p ∩ U).Nonempty}

/-- Union of the members at parameters in the indicated subset. -/
def sweep (F : P → Set X) (K : Set P) := {x | ∃ p ∈ K, x ∈ F p}

variable [TopologicalSpace P] [TopologicalSpace X]

/-- A continuous family in the sense of the Vietoris topology. -/
structure Varies (F : P → Set X) : Prop where
  /-- The upper tests are open. -/
  upper : ∀ U, IsOpen U → IsOpen {p | F p ⊆ U}
  /-- The lower tests are open. -/
  lower : ∀ U, IsOpen U → IsOpen (hit F U)

/-- A continuous family of subcontinua, including possibly singletons. -/
structure Family (F : P → Set X) : Prop extends Varies F where
  /-- Every member is compact. -/
  compact : ∀ p, IsCompact (F p)
  /-- Every member is connected and nonempty. -/
  connected : ∀ p, IsConnected (F p)

/-- Along K the members lie in L and each joins all sufficiently nearby
members in arbitrarily small neighborhoods, still within L. -/
structure Control (K : Set P) (L : Set X) (F : P → Set X) : Prop where
  /-- The entire family over K lies in L. -/
  subset : ∀ p ∈ K, F p ⊆ L
  /-- Small connected extensions of neighboring members. -/
  join : ∀ p ∈ K, ∀ U, IsOpen U → F p ⊆ U → ∃ V, IsOpen V ∧ p ∈ V ∧
    ∀ q ∈ K ∩ V, ∃ D, IsCompact D ∧ IsConnected D ∧ D ⊆ L ∩ U ∧ F p ⊆ D ∧ F q ⊆ D

variable {F : P → Set X} {K T : Set P} {L : Set X}

/-- Restriction to a smaller parameter set preserves control. -/
theorem Control.mono (h : Control K L F) (ht : T ⊆ K) : Control T L F where
  subset p hp := h.subset p (ht hp)
  join p hp U hu hs := by
    obtain ⟨V, hv, hpv, he⟩ := h.join p (ht hp) U hu hs
    exact ⟨V, hv, hpv, fun q hq ↦ he q ⟨ht hq.1, hq.2⟩⟩

/-- Restrict the parameter by a continuous map. -/
theorem Varies.comp {Y : Type*} [TopologicalSpace Y] {f : Y → P}
    (h : Varies F) (hf : Continuous f) : Varies (F ∘ f) :=
  ⟨fun U hu ↦ (h.upper U hu).preimage hf, fun U hu ↦ (h.lower U hu).preimage hf⟩

namespace Family

variable (h : Family F)
include h

/-- A union of subcontinua varying continuously over a connected set is connected. -/
theorem connected_sweep (hk : IsConnected K) : IsConnected (sweep F K) := by
  obtain ⟨p, hp⟩ := hk.nonempty
  obtain ⟨x, hx⟩ := (h.connected p).nonempty
  refine ⟨⟨x, p, hp, hx⟩, ?_⟩
  rintro U V hu hv hs ⟨a, ⟨s, hsk, has⟩, hau⟩ ⟨b, ⟨t, htk, hbt⟩, hbv⟩
  have hcov : K ⊆ hit F U ∪ hit F V := by
    intro q hq
    obtain ⟨y, hy⟩ := (h.connected q).nonempty
    exact (hs ⟨q, hq, hy⟩).imp (fun he ↦ ⟨y, hy, he⟩) (fun he ↦ ⟨y, hy, he⟩)
  obtain ⟨q, hq, h₁, h₂⟩ := hk.isPreconnected _ _ (h.lower U hu) (h.lower V hv)
    hcov ⟨s, hsk, a, has, hau⟩ ⟨t, htk, b, hbt, hbv⟩
  obtain ⟨y, hy, hy'⟩ := (h.connected q).isPreconnected U V hu hv
    (fun _ hy ↦ hs ⟨q, hq, hy⟩) h₁ h₂
  exact ⟨y, ⟨q, hq, hy⟩, hy'⟩

variable [CompactSpace X] [T2Space X]

/-- Upper continuity gives a closed membership graph. -/
theorem closed_graph : IsClosed {z : P × X | z.2 ∈ F z.1} := by
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_mem_nhds]
  rintro ⟨p, x⟩ hx
  have hd : Disjoint (F p) {x} := disjoint_singleton_right.mpr hx
  obtain ⟨U, V, hu, hv, ha, hb, huv⟩ :=
    normal_separation (h.compact p).isClosed isClosed_singleton hd
  refine mem_of_superset (prod_mem_nhds ((h.upper U hu).mem_nhds ha)
    (hv.mem_nhds (hb rfl))) ?_
  exact fun _ hz hmem ↦ disjoint_left.mp huv (hz.1 hmem) hz.2

/-- Compact parameter sets have compact unions. -/
theorem compact_sweep (hk : IsCompact K) : IsCompact (sweep F K) := by
  have he : sweep F K =
      Prod.snd '' ((K ×ˢ univ) ∩ {z : P × X | z.2 ∈ F z.1}) := by
    ext x
    constructor
    · rintro ⟨p, hp, hx⟩
      exact ⟨(p, x), ⟨⟨hp, mem_univ x⟩, hx⟩, rfl⟩
    · rintro ⟨⟨p, x⟩, ⟨⟨hp, -⟩, hx⟩, rfl⟩
      exact ⟨p, hp, hx⟩
  rw [he]
  exact ((hk.prod isCompact_univ).inter_right h.closed_graph).image continuous_snd

/-- The required small connected extensions exist initially on the full cube,
or more generally on any compact locally connected Hausdorff parameter space. -/
theorem control [CompactSpace P] [T2Space P] [LocallyConnectedSpace P]
    (hs : ∀ p, F p ⊆ L) : Control univ L F := by
  refine ⟨fun p _ ↦ hs p, ?_⟩
  intro p _ U hu hp
  obtain ⟨W, hw, hwc, hsub⟩ := exists_mem_nhds_isClosed_subset ((h.upper U hu).mem_nhds hp)
  obtain ⟨V, hv, hvo, hpv, hvp⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance p W hw
  have hspan : sweep F (closure V) ⊆ L ∩ U := by
    rintro _ ⟨q, hq, hx⟩
    exact ⟨hs q hx, hsub (closure_minimal hv hwc hq) hx⟩
  refine ⟨V, hvo, hpv, fun q hq ↦ ⟨sweep F (closure V), ?_, ?_, hspan,
    fun _ hx ↦ ⟨p, subset_closure hpv, hx⟩, fun _ hx ↦ ⟨q, subset_closure hq.2, hx⟩⟩⟩
  · exact h.compact_sweep isClosed_closure.isCompact
  · exact h.connected_sweep hvp.closure

end Family

end TopologyByExample.NFoldCells
