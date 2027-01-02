/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.ClosedSelection

/-!
# Lifting subsequences through compact first-countable fibres

Fix a point inside the fibre. Besides convergence of the image,
only countably many more neighbourhood tests are needed for
convergence to that point. Use this to lift a subsequence of any
convergent sequence in the image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {y : Y}

namespace Fibres

variable [T2Space X]

/-- A countable family of open sets together with the pullbacks
of neighbourhoods in the image gives a base at the chosen point. -/
theorem control_basis (hc : IsClosedMap f) (hk : IsCompact (f ⁻¹' {y}))
    (hb : FirstCountableTopology (f ⁻¹' {y})) {x : X} (hx : f x = y) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n)) ∧ (∀ n, x ∈ V n) ∧ Antitone V ∧
      ∀ W ∈ 𝓝 x, ∃ i U, U ∈ 𝓝 y ∧ V i ∩ f ⁻¹' U ⊆ W := by
  let F := f ⁻¹' {y}
  have : CompactSpace F := isCompact_iff_compactSpace.mp hk
  let x' : F := ⟨x, hx⟩
  obtain ⟨B, hB⟩ := (𝓝 x').exists_antitone_basis
  have shr (n) : ∃ D : Set X, IsClosed D ∧ D ∈ 𝓝 x ∧
      ∀ z : F, z.val ∈ D → z ∈ B n := by
    let K := (interior (B n))ᶜ
    have hK : IsCompact (Subtype.val '' K) :=
      isOpen_interior.isClosed_compl.isCompact.image continuous_subtypeVal
    have hm : x ∉ Subtype.val '' K := by
      rintro ⟨z, hz, he⟩
      exact hz ((show x' = z from Subtype.ext he.symm) ▸ mem_interior_iff_mem_nhds.mpr (hB.mem n))
    obtain ⟨U, W, ho, hw, hu, hxw, hd⟩ := hK.separation_of_notMem hm
    exact ⟨Uᶜ, ho.isClosed_compl, mem_of_superset (hw.mem_nhds hxw)
      (fun _ hz h' ↦ disjoint_left.mp hd h' hz), fun z hz ↦
      interior_subset (not_not.mp fun h' ↦ hz (hu (mem_image_of_mem _ h')))⟩
  choose D hd hm he using shr
  refine ⟨fun n ↦ ⋂ i ∈ Iic n, interior (D i),
    fun n ↦ (finite_Iic n).isOpen_biInter (fun _ _ ↦ isOpen_interior),
    fun _ ↦ mem_iInter₂.mpr fun i _ ↦ mem_interior_iff_mem_nhds.mpr (hm i),
    fun _ _ he _ hz ↦ mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp hz i (le_trans hi he),
    fun W' hw' ↦ ?_⟩
  obtain ⟨W, hs, hw, hxw⟩ := mem_nhds_iff.mp hw'
  obtain ⟨i, hi⟩ := hB.mem_iff.mp ((hw.preimage continuous_subtypeVal).mem_nhds
    (show x' ∈ Subtype.val ⁻¹' W from hxw))
  have hmiss : y ∉ f '' (D i ∩ Wᶜ) := by
    rintro ⟨z, ⟨hz, hn⟩, hy⟩
    exact hn (hi (he i ⟨z, hy⟩ hz))
  refine ⟨i, _, (hc _ ((hd i).inter hw.isClosed_compl)).isOpen_compl.mem_nhds hmiss,
    fun z hz ↦ hs ?_⟩
  exact by_contra fun h' ↦ hz.2 ⟨z,
    ⟨interior_subset (mem_iInter₂.mp hz.1 i (mem_Iic.mpr le_rfl)), h'⟩, rfl⟩

/-- Relative neighbourhoods in a compact first-countable fibre
control convergence of lifted sequences. -/
theorem control (hc : IsClosedMap f) (hk : IsCompact (f ⁻¹' {y}))
    (hb : FirstCountableTopology (f ⁻¹' {y})) {x : X} (hx : f x = y) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n)) ∧ (∀ n, x ∈ V n) ∧ Antitone V ∧
      ∀ u : ℕ → X, Tendsto (f ∘ u) atTop (𝓝 y) → (∀ n, u n ∈ V n) →
        Tendsto u atTop (𝓝 x) := by
  obtain ⟨V, hv, hm, hd, he⟩ := control_basis hc hk hb hx
  refine ⟨V, hv, hm, hd, fun u ht hu ↦ tendsto_def.mpr fun W hw ↦ ?_⟩
  obtain ⟨i, U, hU, hs⟩ := he W hw
  filter_upwards [ht hU, eventually_ge_atTop i] with n hn hin
  exact hs ⟨hd hin (hu n), hn⟩

/-- A sequence converging in the image admits a subsequence
converging in the source to some point of the indicated fibre. -/
theorem lift_sequence (hc : IsClosedMap f) (hk : IsCompact (f ⁻¹' {y}))
    (hb : FirstCountableTopology (f ⁻¹' {y})) {u : ℕ → X}
    (ht : Tendsto (f ∘ u) atTop (𝓝 y)) :
    ∃ x, f x = y ∧ ∃ e : ℕ → ℕ, (∀ n, n ≤ e n) ∧ Tendsto (u ∘ e) atTop (𝓝 x) := by
  let A (n : ℕ) := u '' Ici n
  have hd : Antitone A := fun _ _ he ↦ image_mono (Ici_subset_Ici.mpr he)
  obtain ⟨x, hx, hz⟩ := lift_decreasing hc hk.isCountablyCompact hd fun n ↦ by
    apply mem_closure_of_tendsto ht
    exact (eventually_ge_atTop n).mono fun i hi ↦ mem_image_of_mem _ (mem_image_of_mem _ hi)
  obtain ⟨V, hv, hm, -, hV⟩ := control hc hk hb hx
  have h (n) : ∃ i, n ≤ i ∧ u i ∈ V n := by
    obtain ⟨_, hw, i, hi, rfl⟩ := mem_closure_iff_nhds.mp (hz n) _
      ((hv n).mem_nhds (hm n))
    exact ⟨i, hi, hw⟩
  choose e he hu using h
  exact ⟨x, hx, e, he, hV _ (ht.comp (tendsto_atTop_mono he tendsto_id)) hu⟩

end Fibres

end TopologyByExample.Alpha
