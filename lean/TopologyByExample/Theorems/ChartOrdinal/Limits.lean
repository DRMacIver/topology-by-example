/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartOrdinal.Cluster

/-!
# A stationary family of distinct left limits

Use a club reflecting convergence of an injective sequence and
thin it once more to ensure that each left limit has a neighbourhood
missing a tail of the sequence before the next cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartOrdinal

open GoodManifold OrdinalCombinatorics Order

/-- A family of left limits at precisely the cuts of a club
which admit left cluster points. -/
structure ReflectedFamily (X : Type*) [TopologicalSpace X] where
  /-- The original sequence. -/
  a : Index → X
  /-- A choice of left limits on the stationary set of cuts. -/
  p : Index → X
  /-- Indices on which reflection holds. -/
  C : Set Index
  /-- The reflection set is closed and cofinal. -/
  club : IsClub C
  /-- The cuts admitting a left cluster point in the reflection set. -/
  cuts : Set Index
  /-- Each chosen cut is a point of reflection. -/
  subset : cuts ⊆ C
  /-- The chosen cuts form a stationary set. -/
  stationary : IsStationary cuts
  /-- Distinct cuts have distinct limits. -/
  inj : InjOn p cuts
  /-- Every left tail accumulates at the chosen limit. -/
  approach : ∀ c ∈ cuts, ∀ b < c, p c ∈ closure (a '' Ioo b c)
  /-- The sequence converges from the left. -/
  limit : ∀ c ∈ cuts, ∀ U ∈ 𝓝 (p c), ∃ b < c, ∀ z ∈ Ioo b c, a z ∈ U
  /-- All left cluster points in the reflection set are accounted for. -/
  complete : ∀ c ∈ C, ∀ q : X, (∀ b < c, q ∈ closure (a '' Ioo b c)) → c ∈ cuts ∧ p c = q

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- A space with intersecting uncountable closed sets which embeds in a
W-group admits a stationary family of distinct left limits when the space
is uncountable and locally countable. -/
theorem ClosedIntersection.family [LocallyCountableSpace X] [Uncountable X]
    [EmbedsInWGroup X] (h : ClosedIntersection X) : Nonempty (ReflectedFamily X) := by
  have := EmbedsInWGroup.completelyRegular (X := X)
  obtain ⟨a,ha⟩ := enumeration (X := X)
  let A := {c | ∃ p : X, ∀ b < c, p ∈ closure (a '' Ioo b c)}
  have hs : IsStationary A := stationary_cluster h.extent ha
  have ex (c : Index) : ∃ p : X, c ∈ A → ∀ b < c, p ∈ closure (a '' Ioo b c) := by
    by_cases hc : c ∈ A
    · obtain ⟨p,hp⟩ := hc
      exact ⟨p,fun _ ↦ hp⟩
    exact ⟨a c,fun hn ↦ (hc hn).elim⟩
  choose p hp using ex
  obtain ⟨D,hD,hd⟩ := h.club_limit ha
  choose O hO ho using fun c ↦ LocallyCountableSpace.out (p c)
  choose r hr using fun c ↦ exists_bound_of_countable ((ho c).preimage ha)
  obtain ⟨E,hE,he⟩ := closure_club r
  have hC := hD.inter omegaOne_cof_ne_aleph0 hE
  let B := A ∩ (D ∩ E)
  have sep {c d : Index} (hcd : c < d) (hB : d ∈ B) : p c ≠ p d := by
    intro heq
    obtain ⟨_,hu,⟨z,hz,rfl⟩⟩ := mem_closure_iff_nhds.mp
      (hp d hB.1 _ (he d hB.2.2 c hcd)) _ (show O c ∈ 𝓝 (p d) from by
        exact heq ▸ hO c)
    exact hz.1.not_ge (show z < r c from hr c hu).le
  refine ⟨⟨a,p,_,hC,B,inter_subset_right,isStationary_inter_club hs hC,?_,fun c hc ↦ hp c hc.1,
    fun c hc ↦ hd c hc.2.1 _ (hp c hc.1),?_⟩⟩
  · intro c hc d hd' heq
    exact le_antisymm (le_of_not_gt fun h ↦ sep h hc heq.symm)
      (le_of_not_gt fun h ↦ sep h hd' heq)
  · intro c hc q hq
    have hA : c ∈ A := ⟨q,hq⟩
    refine ⟨⟨hA,hc⟩,?_⟩
    by_contra hn
    obtain ⟨U,V,hu,hv,hp',hq',hdj⟩ := t2_separation hn
    obtain ⟨b,hb,hU⟩ := hd c hc.1 _ (hp c hA) U (hu.mem_nhds hp')
    obtain ⟨_,hV,⟨z,hz,rfl⟩⟩ := mem_closure_iff.mp (hq b hb) V hv hq'
    exact disjoint_left.mp hdj (hU z hz) hV

end TopologyByExample.ChartOrdinal
