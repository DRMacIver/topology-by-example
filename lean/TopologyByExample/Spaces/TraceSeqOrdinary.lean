/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceSeqEscape
public import TopologyByExample.Spaces.RankedTraceTight

/-!
# Convergence after avoiding every analytic copy

Each deleted set is carried by finitely many copies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

theorem infinite_escape {A : Set ℝ} {x : ℝ} (hx : x ∉ A) (hi : (touching A x).Infinite) :
    ∃ f : ℕ → ℝ, (∀ n, f n ∈ A) ∧ Tendsto f atTop (𝓝 x) ∧
      ∀ g : Motion, ∀ᶠ n in atTop, f n ∉ g.copy := by
  obtain ⟨T⟩ := trials_exist hi
  let p (n : ℕ) := (T.pick_exists hx n).some
  exact ⟨Trials.point p, fun i ↦ (p i).mem, Trials.tends_point p, Trials.escape p hx⟩

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}
  {A : Set (Space r)} {x : Space r}

theorem seq_of_escape {f : ℕ → ℝ} (hf : ∀ n, f n ∈ out '' A)
    (ht : Tendsto f atTop (𝓝 (out x))) (he : ∀ g : Motion, ∀ᶠ n in atTop, f n ∉ g.copy) :
    x ∈ seqClosure A := by
  refine ⟨out.symm ∘ f, fun n ↦ ?_, tendsto_nhds.mpr ?_⟩
  · obtain ⟨a, ha, hh⟩ := hf n
    simpa only [comp_apply, ← hh, Equiv.symm_apply_apply] using ha
  intro U hu hx
  obtain ⟨V, hv, hy, E, hE, -, hs⟩ := open_iff.mp hu _ hx
  obtain ⟨G, hg, hc⟩ := hE.cover
  have hn : ∀ᶠ n in atTop, ∀ g ∈ G, f n ∉ g.copy :=
    (eventually_all_finite hg).mpr fun g _ ↦ he g
  filter_upwards [hn, ht.eventually (hv.mem_nhds hy)] with n hh hm
  exact hs ⟨hm, fun e ↦ by
    obtain ⟨g, hk, hp⟩ := mem_iUnion₂.mp (hc e)
    exact hh g hk hp⟩

theorem avoid_finite (hx : x ∈ closure A)
    (he : ∀ g : Motion, x ∉ closure (A ∩ range (embed r g)))
    {G : Set Motion} (hg : G.Finite) :
    out x ∈ closure (out '' (A \ ⋃ g ∈ G, range (embed r g))) := by
  apply mem_closure_image continuous_out.continuousAt
  let U := ⋃ g ∈ G, closure (A ∩ range (embed r g))
  have ho : IsOpen Uᶜ := (hg.isClosed_biUnion fun _ _ ↦ isClosed_closure).isOpen_compl
  have hm : x ∈ Uᶜ := fun h ↦ by
    obtain ⟨g, -, hh⟩ := mem_iUnion₂.mp h
    exact he g hh
  refine mem_closure_iff.mpr fun V hv hh ↦ ?_
  obtain ⟨y, ⟨hy, hz⟩, ha⟩ := mem_closure_iff.mp hx _ (hv.inter ho) ⟨hh, hm⟩
  refine ⟨y, hy, ha, fun h ↦ ?_⟩
  obtain ⟨g, hh, hm⟩ := mem_iUnion₂.mp h
  exact hz (mem_iUnion₂.mpr ⟨g, hh, subset_closure ⟨ha, hm⟩⟩)

theorem finite_escape (hx : x ∈ closure A)
    (he : ∀ g : Motion, x ∉ closure (A ∩ range (embed r g)))
    (ht : (touching (out '' A) (out x)).Finite) : x ∈ seqClosure A := by
  obtain ⟨f, hf, hh⟩ := mem_closure_iff_seq_limit.mp (avoid_finite hx he ht)
  have hm (n) : f n ∈ out '' A := image_mono sdiff_subset (hf n)
  refine seq_of_escape hm hh fun g ↦ ?_
  by_cases hg : g ∈ touching (out '' A) (out x)
  · refine Eventually.of_forall fun n hn ↦ ?_
    obtain ⟨z, hz, h⟩ := hf n
    exact hz.2 (mem_iUnion₂.mpr ⟨g, hg, mem_copy.mp (h.symm ▸ hn)⟩)
  have h : out x ∈ (closure ((out '' A) ∩ g.copy))ᶜ := hg
  filter_upwards [hh.eventually (isClosed_closure.isOpen_compl.mem_nhds h)] with n hn
  exact fun h' ↦ hn (subset_closure ⟨hm n, h'⟩)

end TopologyByExample.RankedTrace
