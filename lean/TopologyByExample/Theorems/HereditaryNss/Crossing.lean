/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Orbit

/-!
# Connectedness of the limit of stopped orbits

Separate the compact pieces of a putative disconnection and choose a
uniform step size near one piece. Each sufficiently fine segment stays in
the first piece's neighbourhood and misses the second.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

variable [T2Space G] {V : Set G} {F : Ultrafilter G}

omit [T2Space G] in
/-- An open set containing a compact set has room for a common small
multiplicative step about that set. -/
theorem step_room {P O : Set G} (hp : IsCompact P) (ho : IsOpen O) (hs : P ⊆ O) :
    ∃ U : Set G, IsOpen U ∧ P ⊆ U ∧ ∀ᶠ g in 𝓝 (1 : G), ∀ y ∈ U, y * g ∈ O := by
  obtain ⟨U, W, hu, hw, he, h₁, ht⟩ := generalized_tube_lemma hp
    (isCompact_singleton (x := (1 : G))) (ho.preimage continuous_mul)
    (by rintro ⟨x, y⟩ ⟨hx, hy⟩; simpa [show y = 1 from hy] using hs hx)
  refine ⟨U, hu, he, ?_⟩
  filter_upwards [hw.mem_nhds (h₁ (mem_singleton 1))] with g hg
  exact fun y hy ↦ ht (mk_mem_prod hy hg)

/-- A disjoint closed cover cannot split the limiting set. -/
theorem no_crossing (hv : IsCompact V) (hf : F.toFilter ≤ 𝓝 1)
    {P Q : Set G} (hp : IsClosed P) (hq : IsClosed Q)
    (hs : setLimit F (segment V) ⊆ P ∪ Q) (hd : Disjoint P Q)
    (h₁ : (1 : G) ∈ setLimit F (segment V) ∩ P) :
    setLimit F (segment V) ⊆ P := by
  let S := setLimit F (segment V)
  have hb : ∀ᶠ g in F, segment V g ⊆ V := Eventually.of_forall segment_sub
  have hc : IsCompact S := (compact_limit hv hb).1
  obtain ⟨O, W, ho, hw, hO, hW, he⟩ := SeparatedNhds.of_isCompact_isCompact
    (hc.inter_right hp) (hc.inter_right hq) (hd.mono inter_subset_right inter_subset_right)
  obtain ⟨U, hu, hU, hm⟩ := step_room (hc.inter_right hp) ho hO
  have hl : S ⊆ U ∪ W := by
    intro x hx
    exact (hs hx).imp (fun h ↦ hU ⟨hx, h⟩) fun h ↦ hW ⟨hx, h⟩
  intro x hx
  refine (hs hx).resolve_right fun h ↦ ?_
  obtain ⟨g, ⟨hi, hg⟩, y, hy, hy'⟩ :=
    (((eventually_inside hv hb (hu.union hw) hl).and (hm.filter_mono hf)).and
      (hits hx (hw.mem_nhds (hW ⟨hx, h⟩)))).exists
  have hsub := stays_inside (hU h₁) hi fun z hz ↦ disjoint_left.mp he (hg z hz)
  have hh : U ⊆ O := fun z hz ↦ by simpa using hm.self_of_nhds z hz
  exact disjoint_left.mp he (hh (hsub hy)) hy'

/-- The limiting set of initial segments through the identity is connected. -/
theorem connected_limit (hv : IsCompact V) (h₁ : 1 ∈ V) (hf : F.toFilter ≤ 𝓝 1) :
    IsPreconnected (setLimit F (segment V)) := by
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed
    (show IsClosed (setLimit F (segment V)) from isClosed_setOfPred_clusterPt)).mpr
  intro P Q hp hq hs hd
  have hm := one_limit (F := F) h₁
  rcases hs hm with h | h
  · exact Or.inl (no_crossing hv hf hp hq hs hd ⟨hm, h⟩)
  · exact Or.inr (no_crossing hv hf hq hp (union_comm _ _ ▸ hs) hd.symm ⟨hm, h⟩)

end TopologyByExample.HereditaryNss
