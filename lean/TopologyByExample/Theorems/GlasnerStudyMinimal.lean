/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Glasner.Hull
public import TopologyByExample.Theorems.GlasnerStudyLimits

/-!
# Minimal subsystems and free actions of the closure of the powers

For an integer action, simultaneous limits of powers survive restriction.
Choose a minimal subsystem before closing the powers of the homeomorphism
in the two-sided compact-open topology. Every element of the resulting
group that fixes one point is the identity. Compare Evgenii Pavlov's
stabilizer argument for Pestov's free action question.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set TopologicalSpace Topology Katznelson Katznelson.Glasner

namespace TopologyByExample.GlasnerStudy

variable {X : Type} [TopologicalSpace X] (T : Katznelson.System X)

/-- Every integer action on a nonempty compact space has a nonempty closed
invariant subsystem with all orbits dense. -/
theorem minimal_subsystem [CompactSpace X] [Nonempty X] :
    ∃ S : Set X, IsClosed S ∧ S.Nonempty ∧
      ∃ hi : T.Invariant S, (T.Restricted S hi).Minimal := by
  let P := {S : Set X | IsClosed S ∧ T.Invariant S ∧ S.Nonempty}
  have hu : univ ∈ P := ⟨isClosed_univ, fun _ _ _ ↦ mem_univ _, univ_nonempty⟩
  obtain ⟨S, _, h⟩ := zorn_superset_nonempty P (fun c hc chain hne ↦ by
    have : Nonempty c := hne.to_subtype
    have hn := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
      (show IsChain (· ⊇ ·) c from chain.symm).directedOn (fun _ hs ↦ (hc hs).2.2)
      (fun _ hs ↦ (hc hs).1.isCompact) (fun _ hs ↦ (hc hs).1)
    refine ⟨⋂₀ c, ⟨isClosed_sInter (fun _ hs ↦ (hc hs).1), ?_, hn⟩,
      fun _ hs ↦ sInter_subset_of_mem hs⟩
    intro n x hx
    exact mem_sInter.mpr fun A ha ↦ (hc ha).2.1 n (mem_sInter.mp hx A ha)) _ hu
  obtain ⟨hc, hi, hn⟩ := h.prop
  refine ⟨S, hc, hn, hi, ?_⟩
  intro x U ho hU
  let orb := range (fun n ↦ T n x.val)
  have ho' : T.Invariant orb := by
    rintro n _ ⟨m, rfl⟩
    exact ⟨n + m, T.add n m x.val⟩
  have hp : closure orb ∈ P :=
    ⟨isClosed_closure, fun n ↦ (ho' n).closure (T.cont n), (range_nonempty _).closure⟩
  have hd : S ⊆ closure orb :=
    h.2 hp (closure_minimal (range_subset_iff.mpr fun n ↦ hi n x.property) hc)
  obtain ⟨y, hy⟩ := hU
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨_, hz, n, rfl⟩ := mem_closure_iff.mp (hd y.property) V hv hy
  exact ⟨n, hz⟩

private theorem restrict_limit (S : Set X) (hi : T.Invariant S)
    {u : ℕ → ℤ} {n : ℤ}
    (h : Tendsto (fun k ↦ (graph (T.homeo (u k))).1) atTop (𝓝 (graph (T.homeo n)).1)) :
    Tendsto (fun k ↦ (graph ((T.Restricted S hi).homeo (u k))).1)
      atTop (𝓝 (graph ((T.Restricted S hi).homeo n)).1) := by
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hU hmap
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hU
  have hV : MapsTo (graph (T.homeo n)).1 (Subtype.val '' K) V := by
    rintro _ ⟨x, hx, rfl⟩
    exact hmap hx
  filter_upwards [ContinuousMap.tendsto_nhds_compactOpen.mp h _
    (hK.image continuous_subtypeVal) V hv hV] with k hk
  exact fun _ hx ↦ hk (mem_image_of_mem _ hx)

/-- Both directions of compact-open convergence of powers pass to invariant
subsystems, with the very same exponents. -/
theorem restrict_powers (S : Set X) (hi : T.Invariant S) {u : ℕ → ℤ}
    (h : Tendsto (fun k ↦ T.homeo 1 ^ u k) atTop (𝓝 (T.homeo 1))) :
    Tendsto (fun k ↦ (T.Restricted S hi).homeo 1 ^ u k)
      atTop (𝓝 ((T.Restricted S hi).homeo 1)) := by
  simp_rw [powers] at h ⊢
  have hg := graph_emb.toIsInducing.tendsto_nhds_iff.mp h
  apply graph_emb.toIsInducing.tendsto_nhds_iff.mpr
  exact (restrict_limit T S hi hg.fst_nhds).prodMk_nhds
    (restrict_limit T S hi (u := fun k ↦ -u k) (n := -1) hg.snd_nhds)

/-- A simultaneous limit for the ambient homeomorphism gives one on every
invariant subsystem. -/
theorem restrict_simultaneous (S : Set X) (hi : T.Invariant S)
    (h : Simultaneous (T.homeo 1)) :
    Simultaneous ((T.Restricted S hi).homeo 1) := by
  intro α
  obtain ⟨u, hu, ht⟩ := h α
  exact ⟨u, restrict_powers T S hi hu, ht⟩

/-- Minimality in terms of dense orbits. -/
theorem dense_orbits (hm : T.Minimal) (x : X) : DenseRange (fun n ↦ T n x) := by
  intro y
  apply mem_closure_iff.mpr
  intro U ho hy
  obtain ⟨n, hn⟩ := hm x U ho ⟨y, hy⟩
  exact ⟨_, hn, n, rfl⟩

variable [CompactSpace X] [MetrizableSpace X]

/-- In a minimal system the full closure of the powers acts freely by evaluation. -/
theorem free_hull (hm : T.Minimal) (h : hull (T.homeo 1)) (x : X)
    (hx : h.val x = x) : h = 1 := by
  apply Subtype.ext
  apply Homeomorph.ext
  have he : (fun y ↦ h.val y) = id := by
    apply (dense_orbits T hm x).equalizer h.val.continuous continuous_id
    funext n
    have hcomm := congrArg (fun g : hull (T.homeo 1) ↦ g.val x)
      (hull_comm _ h (gen (T.homeo 1) ^ n))
    change h.val ((T.homeo 1 ^ n) x) = (T.homeo 1 ^ n) (h.val x) at hcomm
    rw [powers, hx] at hcomm
    exact hcomm
  exact congrFun he

/-- Simultaneous convergence passes to the topological generator of the closure. -/
theorem hull_simultaneous (hs : Simultaneous (T.homeo 1)) :
    Simultaneous (gen (T.homeo 1)) := by
  intro α
  obtain ⟨u, hu, ht⟩ := hs α
  exact ⟨u, tendsto_subtype_rng.mpr hu, ht⟩

end TopologyByExample.GlasnerStudy
