/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SharedExtension
public import TopologyByExample.Theorems.ExtensionTransfers

/-!
# Sequential properties of the extension by leaves and hubs

Constant sequences at hubs converge to every base point. The sequence of
leaves over a convergent sequence converges to the base point over its limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SharedExtension

variable {X : Type*} [TopologicalSpace X]

private theorem tendsto_leaf {u : ℕ → X} {x : X} (h : Tendsto u atTop (𝓝 x)) :
    Tendsto (leaf ∘ u) atTop (𝓝 (base x)) := by
  refine tendsto_nhds.mpr fun V hv hx ↦ ?_
  exact (h.eventually (hv.1.eventually_mem hx)).mono fun _ hy ↦ (hv.2 _ hy).1

private theorem tendsto_hub (n : ℕ) (x : X) :
    Tendsto (fun _ : ℕ ↦ hub n) atTop (𝓝 (base x)) :=
  tendsto_nhds.mpr fun _ hv hx ↦ Eventually.of_forall fun _ ↦ (hv.2 x hx).2 n

/-- The extension preserves and reflects sequentiality. -/
theorem sequential_iff : SequentialSpace (SharedExtension X) ↔ SequentialSpace X := by
  refine ⟨fun _ ↦ PointExtension.sequential_closed embedding, fun _ ↦ ⟨?_⟩⟩
  intro S hs
  refine isOpen_compl_iff.mp
    ⟨(hs.preimage embedding.continuous.seqContinuous).isClosed.isOpen_compl,
      fun x hx ↦ ⟨?_, ?_⟩⟩
  · exact fun hl ↦ hx (hs (fun _ ↦ hl) (tendsto_leaf (u := fun _ ↦ x) tendsto_const_nhds))
  exact fun n hh ↦ hx (hs (fun _ ↦ hh) (tendsto_hub n x))

/-- The extension preserves and reflects the Fréchet–Urysohn property. -/
theorem frechet_iff : FrechetUrysohnSpace (SharedExtension X) ↔ FrechetUrysohnSpace X := by
  refine ⟨fun _ ↦ embedding.isInducing.frechetUrysohnSpace, fun _ ↦ ⟨?_⟩⟩
  rintro S (x | x | n) h
  · by_cases hh : ∃ n, hub n ∈ S
    · obtain ⟨n, hn⟩ := hh
      exact ⟨_, fun _ ↦ hn, tendsto_hub n x⟩
    have hc : x ∈ closure ((base ⁻¹' S) ∪ (leaf ⁻¹' S)) := by
      refine mem_closure_iff.mpr fun U hu hx ↦ ?_
      obtain ⟨z, hz, hs⟩ := mem_closure_iff.mp h _ (open_expand hu) hx
      cases z with
      | base y => exact ⟨y, hz, .inl hs⟩
      | leaf y => exact ⟨y, hz, .inr hs⟩
      | hub n => exact (hh ⟨n, hs⟩).elim
    rw [closure_union] at hc
    rcases hc with hb | hl
    · obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hb
      exact ⟨base ∘ u, hu, (embedding.continuous.tendsto x).comp ht⟩
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hl
    exact ⟨leaf ∘ u, hu, tendsto_leaf ht⟩
  · obtain ⟨_, rfl, hs⟩ := mem_closure_iff.mp h _ (open_leaf x) rfl
    exact subset_seqClosure hs
  obtain ⟨_, rfl, hs⟩ := mem_closure_iff.mp h _ (open_hub n) rfl
  exact subset_seqClosure hs

/-- Expanding a countable local base gives a countable local base. -/
theorem firstCountable_iff : FirstCountableTopology (SharedExtension X) ↔
    FirstCountableTopology X := by
  refine ⟨fun _ ↦ embedding.isInducing.firstCountableTopology, fun _ ↦ ⟨?_⟩⟩
  rintro (x | x | n)
  · obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
    have hb : (𝓝 (base x)).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ expand (U n)) := by
      rw [hasBasis_iff]
      intro V
      constructor
      · intro hv
        obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hv
        obtain ⟨n, hn⟩ := hu.mem_iff.mp (ho.1.mem_nhds hx)
        refine ⟨n, trivial, Subset.trans ?_ hw⟩
        rintro (y | y | m) hy
        · exact hn hy
        · exact (ho.2 y (hn hy)).1
        exact (ho.2 x hx).2 m
      rintro ⟨n, _, hn⟩
      obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp (hu.mem n)
      refine mem_of_superset ((open_expand ho).mem_nhds (show base x ∈ expand W from hx))
        (Subset.trans ?_ hn)
      rintro (y | y | m) hy
      · exact hw hy
      · exact hw hy
      exact trivial
    exact hb.isCountablyGenerated
  · rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (open_leaf x)]
    infer_instance
  rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (open_hub (X := X) n)]
  infer_instance

end TopologyByExample.SharedExtension
