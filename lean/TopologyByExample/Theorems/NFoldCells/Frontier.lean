/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NFoldCells.Cuts
public import TopologyByExample.Theorems.NFoldCells.Variation
public import TopologyByExample.Theorems.NFoldCells.Leaving

/-!
# The frontier of a lower Vietoris test

Restricting to a connected compact part of a frontier has two effects.
The old members leave the new union, and the local intersection lemma
provides controlled extensions inside this smaller union.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

variable {P X : Type*} [TopologicalSpace P] [TopologicalSpace X]
  {K T : Set P} {L H O : Set X} {F : P → Set X} {x y : P} {d m : ℕ}

/-- The traces of a lower test frontier can be extended outside their union. -/
theorem Control.leaves (hc : Control K L F) (ht : T ⊆ K)
    (hb : T ⊆ boundary K (hit F O)) {p : P} (hp : p ∈ T) :
    Leaves L (sweep F T) (F p) := by
  intro U hu hs
  obtain ⟨V, hv, hpv, he⟩ := hc.join p (ht hp) U hu hs
  obtain ⟨q, hq, hk, z, hz, hzo⟩ := mem_closure_iff.mp (hb hp).1 V hv hpv
  obtain ⟨D, hdc, hdp, hd, hp', hq'⟩ := he q ⟨hk, hq⟩
  refine ⟨D, hdc, hdp, hd, hp', z, hq' hz, ?_⟩
  rintro ⟨p', hp', hz'⟩
  exact (hb hp').2 ⟨z, hz', hzo⟩

variable [CompactSpace X] [T2Space X]

/-- A difference of members can be detected with room to spare by a lower test. -/
theorem Family.test (h : Family F) (hne : ¬ F x ⊆ F y) :
    ∃ U, IsOpen U ∧ x ∈ hit F U ∧ y ∉ closure (hit F U) := by
  obtain ⟨z, hz, hz'⟩ := not_subset.mp hne
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := normal_separation isClosed_singleton
    (h.compact y).isClosed (disjoint_singleton_left.mpr hz')
  refine ⟨U, hu, ⟨z, hz, ha rfl⟩, ?_⟩
  intro hy
  obtain ⟨p, hp, w, hw, hw'⟩ := mem_closure_iff.mp hy _ (h.upper V hv) hb
  exact disjoint_left.mp hd hw' (hp hw)

/-- The local extension property is recovered in the smaller union over
a connected part of the frontier. -/
theorem Control.frontier (h : Family F) (hc : Control K L F)
    (ht : T ⊆ K) (hb : T ⊆ boundary K (hit F O))
    (htc : IsCompact T) (htp : IsConnected T) (hno : ¬ HasOd H ∅ m) (hl : L ⊆ H) :
    Control T (sweep F T) F := by
  have hs : sweep F T ⊆ L := by
    rintro _ ⟨q, hq, hx⟩
    exact hc.subset q (ht hq) hx
  have hsub (p) (hp : p ∈ T) : F p ⊆ sweep F T := fun _ hx ↦ ⟨p, hp, hx⟩
  refine ⟨hsub, ?_⟩
  intro p hp U hu hpu
  obtain ⟨W, hw, hpw, hmeet⟩ := local_intersection hno hl (h.compact_sweep htc)
    (h.connected_sweep htp) hs (h.compact p)
  refine ⟨_, h.upper _ (hu.inter hw), subset_inter hpu hpw, ?_⟩
  rintro q ⟨hq, hq'⟩
  have hqU : F q ⊆ U ∩ W := hq'
  have hinter := hmeet (F q) (hqU.trans inter_subset_right) (h.connected q).nonempty
    (hsub q hq) (hc.leaves ht hb hq)
  exact ⟨F p ∪ F q, (h.compact p).union (h.compact q),
    (h.connected p).union hinter (h.connected q),
    subset_inter (union_subset (hsub p hp) (hsub q hq))
      (union_subset hpu (hqU.trans inter_subset_left)), subset_union_left, subset_union_right⟩

/-- A parameter pair that cannot be separated with a thin remainder gives
a frontier of dimension at least d whenever it is distinguished by F. -/
theorem Family.non_thin_frontier [CompletelyNormalSpace P] (h : Family F)
    (hx : x ∈ K) (hy : y ∈ K) (hn : ¬ Cut K d {x} {y}) (hne : F x ≠ F y) :
    ∃ O, IsOpen O ∧ ¬ Thin (boundary K (hit F O)) d := by
  by_cases hs : F x ⊆ F y
  · obtain ⟨O, ho, h₁, h₂⟩ := h.test (show ¬ F y ⊆ F x from fun h ↦ hne (hs.antisymm h))
    exact ⟨O, ho, not_thin_boundary hy hx (fun e ↦ hn e.symm) (h.lower _ ho) h₁ h₂⟩
  · obtain ⟨O, ho, h₁, h₂⟩ := h.test hs
    exact ⟨O, ho, not_thin_boundary hx hy hn (h.lower _ ho) h₁ h₂⟩

/-- Reduce the number of tests by one and replace the controlled part
of the ambient space by a smaller part that can be left at every parameter. -/
theorem Family.step [CompactSpace P] [T2Space P] [CompletelyNormalSpace P]
    (h : Family F) (hc : Control K L F) (hk : IsClosed K)
    (hx : x ∈ K) (hy : y ∈ K) (hn : ¬ Cut K d {x} {y}) (hne : F x ≠ F y)
    (hno : ¬ HasOd H ∅ m) (hl : L ⊆ H) :
    ∃ T ⊆ K, IsClosed T ∧ ¬ Thin T d ∧ ∃ G ⊆ L, Control T G F ∧
      ∀ p ∈ T, Leaves L G (F p) := by
  obtain ⟨O, ho, ht⟩ := h.non_thin_frontier hx hy hn hne
  obtain ⟨T, hb, htc, htp, hw⟩ :=
    connected_of_not_thin (isClosed_closure.sdiff (h.lower O ho)) ht
  have hs : T ⊆ K := hb.trans (sdiff_subset.trans (closure_minimal inter_subset_left hk))
  refine ⟨T, hs, htc, hw, sweep F T, ?_, hc.frontier h hs hb htc.isCompact htp hno hl,
    fun _ hp ↦ hc.leaves hs hb hp⟩
  rintro _ ⟨p, hp, hw⟩
  exact hc.subset p (hs hp) hw

end TopologyByExample.NFoldCells
