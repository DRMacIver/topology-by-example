/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle010
public import TopologyByExample.Theorems.PointGames

/-!
# Common closure points and the strong Choquet game

An antitone sequence of nonempty open sets has a common closure
point in every completely regular pseudocompact space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenClusters

open Set Topology Filter

variable {Y : Type*} [TopologicalSpace Y] [CompletelyRegularSpace Y] [PseudocompactSpace Y]

theorem decreasing {V : ℕ → Set Y} (ho : ∀ n, IsOpen (V n))
    (hne : ∀ n, (V n).Nonempty) (hm : Antitone V) :
    ∃ x, ∀ n, x ∈ closure (V n) := by
  by_contra! h
  have hl : LocallyFinite V := by
    intro x
    obtain ⟨n, hn⟩ := h x
    refine ⟨(closure (V n))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hn, ?_⟩
    refine (finite_Iio n).subset ?_
    rintro k ⟨y, hy, hh⟩
    exact lt_of_not_ge fun he ↦ hh (subset_closure (hm he hy))
  exact infinite_univ ((finite_nonempty_locallyFinite_open hl ho).subset fun i _ ↦ hne i)

theorem common {V : ℕ → Set Y} {q : Ultrafilter Y} (ho : ∀ n, IsOpen (V n))
    (hq : ∀ n, V n ∈ q) : ∃ x, ∀ n, x ∈ closure (V n) := by
  let W (n : ℕ) := ⋂ i ∈ Iic n, V i
  have hw (n) : IsOpen (W n) := (finite_Iic n).isOpen_biInter fun i _ ↦ ho i
  have he (n) : W n ∈ (q : Filter Y) := (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hq i
  have hm : Antitone W := fun _ _ h _ hx ↦ mem_iInter₂.mpr fun i hi ↦
    mem_iInter₂.mp hx i (Iic_subset_Iic.mpr h hi)
  obtain ⟨x, hx⟩ := decreasing hw (fun n ↦ nonempty_of_mem (he n)) hm
  exact ⟨x, fun n ↦ closure_mono (iInter₂_subset n self_mem_Iic) (hx n)⟩

theorem strongly_choquet : StronglyChoquetSpace Y := by
  refine StronglyChoquetSpace.tactic (fun _ _ _ V ↦ IsClosed V)
    (fun _ _ _ hu ↦ ?_) (fun x U _ _ h ↦ ?_)
  · obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset hu
    exact ⟨V, hv, hs, hc⟩
  choose V hv hs hc ht using h
  have hm : Antitone V := antitone_nat_of_succ_le fun n ↦ (hs _).trans (ht n)
  obtain ⟨y, hy⟩ := decreasing (V := fun n ↦ interior (V n)) (fun _ ↦ isOpen_interior)
    (fun n ↦ ⟨x n, mem_interior_iff_mem_nhds.mpr (hv n)⟩)
    (fun _ _ h ↦ interior_mono (hm h))
  exact ⟨y, fun n ↦ hs n (closure_minimal interior_subset (hc n) (hy n))⟩

end TopologyByExample.OpenClusters
