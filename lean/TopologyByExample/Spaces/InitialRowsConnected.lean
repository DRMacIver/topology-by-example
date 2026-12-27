/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsBounds
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Failure of local connectedness for long prefixes

Inside a window requiring a late bit, each earlier position splits the
window into two clopen sets. A finite test cannot preclude all such splits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] [Nonempty L] [NoMaxOrder L]
  {D : Set (L → Bool)}

/-- A single window testing a position with infinitely many predecessors
contains no nonempty open connected set. -/
theorem split_window (hd : Dense D) {a : L} (ha : (Iio a).Infinite)
    {V : Set (Point D)} (hv : V ⊆ window D {a} (fun _ ↦ false)) (ho : IsOpen V) :
    ¬ IsConnected V := by
  intro hc
  obtain ⟨p, hp⟩ := hc.nonempty
  obtain ⟨F, _, hf⟩ := window_mem (ho.mem_nhds hp)
  obtain ⟨i, hi, hn⟩ := ha.exists_notMem_finset F
  let U (b : Bool) := window D {i} (fun _ ↦ b)
  have hm (b : Bool) : (V ∩ U b).Nonempty := by
    obtain ⟨q, hq⟩ := window_nonempty hd (insert i F) (update p.bit i b)
    refine ⟨q, hf fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · obtain ⟨hh, he⟩ := hq j (Finset.mem_insert_of_mem hj)
      exact ⟨hh, he.trans (update_of_ne (fun h : j = i ↦ hn (h ▸ hj)) _ _)⟩
    rw [Finset.mem_singleton.mp hj]
    obtain ⟨hh, he⟩ := hq i (Finset.mem_insert_self _ _)
    exact ⟨hh, he.trans (update_self _ _ _)⟩
  have hu : V ⊆ U false ∪ U true := by
    intro q hq
    have hl := lt_trans (show i < a from hi) (hv hq a (Finset.mem_singleton_self _)).1
    have h : q ∈ U (q.bit i) := fun j hj ↦ (Finset.mem_singleton.mp hj).symm ▸ ⟨hl, rfl⟩
    cases he : q.bit i
    · exact Or.inl (he ▸ h)
    exact Or.inr (he ▸ h)
  obtain ⟨q, _, h₁, h₂⟩ := hc.isPreconnected _ _ (window_open _ _) (window_open _ _)
    hu (hm false) (hm true)
  exact Bool.false_ne_true ((h₁ i (Finset.mem_singleton_self _)).2.symm.trans
    (h₂ i (Finset.mem_singleton_self _)).2)

theorem not_locally_connected (hd : Dense D) (hl : ℵ₀ < Order.cof L) :
    ¬ LocallyConnectedSpace (Point D) := by
  intro h
  obtain ⟨a, ha⟩ := long_segment hl
  obtain ⟨p, hp⟩ := window_nonempty hd {a} (fun _ ↦ false)
  obtain ⟨V, hv, ho, _, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
    p _ ((window_open _ _).mem_nhds hp)
  exact split_window hd (aleph0_le_mk_set.mp ha) hv ho hc

end TopologyByExample.InitialRows
