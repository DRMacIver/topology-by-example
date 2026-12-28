/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermWitnesses
public import TopologyByExample.Theorems.CompleteProperties

/-!
# Ultranormality of the countably supported group

Choose witnesses in each of two disjoint closed sets. A branch cannot
meet both sets forever, since their witnesses would have a common
limit. The first cells missing at least one set form a clopen partition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

theorem restricted_ultranormal (hs : d.Supported) (hc : d.ContainsCountable) :
    UltranormalSpace d.Space := by
  classical
  constructor
  intro A B ha hb hd
  have h (Z C : Set d.Space) : ∃ g, ¬C ⊆ Zᶜ → g ∈ C ∧ g ∈ Z := by
    by_cases he : C ⊆ Zᶜ
    · exact ⟨1, fun hn ↦ (hn he).elim⟩
    obtain ⟨g, hg, hg'⟩ := not_subset.mp he
    exact ⟨g, fun _ ↦ ⟨hg, not_not.mp hg'⟩⟩
  choose a ha' using h A
  choose b hb' using h B
  obtain ⟨P, hp⟩ := d.witness_plan hs hc a b
  let Q := fun C : Set d.Space ↦ C ⊆ Aᶜ ∨ C ⊆ Bᶜ
  have hq (g) : ∃ n, Q (d.cell P g n) := by
    by_contra! hm
    have hf (n) := ha' _ (fun h ↦ hm n (Or.inl h))
    have hi (n) := hb' _ (fun h ↦ hm n (Or.inr h))
    obtain ⟨f, h₁, h₂⟩ := hp g (fun n ↦ (hf n).1) (fun n ↦ (hi n).1)
    exact disjoint_left.mp hd (ha.mem_of_tendsto h₁ (Eventually.of_forall fun n ↦ (hf n).2))
      (hb.mem_of_tendsto h₂ (Eventually.of_forall fun n ↦ (hi n).2))
  obtain ⟨V, hv, he⟩ := d.partition P Q hq
  let U := {g | V g ⊆ Bᶜ}
  have hu (g) : V g ∈ 𝓝 g := (hv g).2.1.mem_nhds (hv g).1
  have hv' {g f} (h : f ∈ V g) : f ∈ U ↔ g ∈ U := by simp only [U, mem_ofPred, he _ _ h]
  refine ⟨U, ⟨isOpen_compl_iff.mp ?_, ?_⟩, ?_, ?_⟩
  · exact isOpen_iff_mem_nhds.mpr fun g hg ↦ mem_of_superset (hu g) fun _ hf ↦
      mt (hv' hf).mp hg
  · exact isOpen_iff_mem_nhds.mpr fun g hg ↦ mem_of_superset (hu g) fun _ hf ↦
      (hv' hf).mpr hg
  · exact fun g hg ↦ (hv g).2.2.resolve_left (fun h ↦ h (hv g).1 hg)
  · exact fun g hg h ↦ h (hv g).1 hg

end Data

end TopologyByExample.PointwisePerm
