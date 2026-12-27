/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreClusters
public import TopologyByExample.Theorems.CompleteProperties

/-!
# A diagonal test for Čech completeness

Shrink each diagonal test to squares of closures. An ultrafilter
choosing a member at each level has a uniquely determined common
closure point. Adding one more open set forces convergence there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenClusters

open Set Topology Filter

variable {Y : Type*} [TopologicalSpace Y] [CompletelyRegularSpace Y] [PseudocompactSpace Y]

theorem convergence {V : ℕ → Set Y} {q : Ultrafilter Y} (ho : ∀ n, IsOpen (V n))
    (hq : ∀ n, V n ∈ q)
    (hs : ∀ x y, (∀ n, x ∈ closure (V n)) → (∀ n, y ∈ closure (V n)) → x = y) :
    ∃ x, (q : Filter Y) ≤ 𝓝 x := by
  obtain ⟨x, hx⟩ := common ho hq
  refine ⟨x, fun U hu ↦ ?_⟩
  obtain ⟨C, hc, hf, hC⟩ := exists_mem_nhds_isClosed_subset hu
  suffices he : C ∈ q from mem_of_superset he hC
  by_contra hn
  have hd : Cᶜ ∈ (q : Filter Y) := Ultrafilter.compl_mem_iff_notMem.mpr hn
  obtain ⟨y, hy⟩ := common (q := q) (V := fun n ↦ V n ∩ Cᶜ)
    (fun n ↦ (ho n).inter hf.isOpen_compl) (fun n ↦ inter_mem (hq n) hd)
  obtain rfl := hs x y hx (fun n ↦ closure_mono inter_subset_left (hy n))
  obtain ⟨z, hz, h⟩ := mem_closure_iff_nhds.mp (hy 0) C hc
  exact h.2 hz

theorem cech_complete [T1Space Y] (hd : IsGδ (diagonal Y)) : CechCompleteSpace Y := by
  obtain ⟨W, hw, he⟩ := hd.eq_iInter_nat
  have square (n : ℕ) (x : Y) : ∃ V, IsOpen V ∧ x ∈ V ∧
      closure V ×ˢ closure V ⊆ W n := by
    have h : (x, x) ∈ diagonal Y := rfl
    rw [he] at h
    obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp ((hw n).mem_nhds (mem_iInter.mp h n))
    obtain ⟨C, hc, hf, hC⟩ := exists_mem_nhds_isClosed_subset (inter_mem ha hb)
    have h' := (closure_minimal interior_subset hf).trans hC
    exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hc,
      fun _ hz ↦ hs ⟨(h' hz.1).1, (h' hz.2).2⟩⟩
  choose V ho hp hs using square
  refine ⟨⟨⟩, V, fun n x ↦ (ho n x).mem_nhds (hp n x), ?_⟩
  intro q hq
  choose c hc using hq
  refine convergence (fun n ↦ ho n (c n)) hc fun x y hx hy ↦ ?_
  change (x, y) ∈ diagonal Y
  rw [he]
  exact mem_iInter.mpr fun n ↦ hs n (c n) ⟨hx n, hy n⟩

end TopologyByExample.OpenClusters
