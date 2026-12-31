/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoIntersectionCompactness
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Lifting a projection on fewer than 𝔭 coordinates

Use a countable dense set to approximate a point of the closure inside a
product. Countable compactness gives an actual lift in the closure of the
open set from which the approximations were taken.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.LargeTower

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X] [SeparableSpace X] [CountablyCompactSpace X]
  {I : Type} {Y : Type*} [TopologicalSpace Y] [T2Space Y] [FirstCountableTopology Y]

theorem lift_open (hI : #(I × ℕ) < pseudoIntersectionNumber)
    {f : X → I → Y} (hf : Continuous f) {U : Set X} (hu : IsOpen U)
    {y : I → Y} (hy : y ∈ closure (f '' U)) : ∃ x ∈ closure U, f x = y := by
  have hn : Nonempty X := by
    obtain ⟨_, -, x, -, _⟩ := mem_closure_iff.mp hy _ isOpen_univ (mem_univ _)
    exact ⟨x⟩
  obtain ⟨d, hd⟩ := TopologicalSpace.exists_dense_seq X
  choose B ho hb using fun i ↦ (nhds_basis_opens (y i)).exists_antitone_subbasis
  let W (p : I × ℕ) := {z : I → Y | z p.1 ∈ B p.1 p.2}
  have hw (p) : IsOpen (W p) := (ho p.1 p.2).2.preimage (continuous_apply _)
  have hm (p) : y ∈ W p := (ho p.1 p.2).1
  have he (s : Finset (I × ℕ)) : ∃ n, d n ∈ U ∧ ∀ i ∈ s, f (d n) ∈ W i := by
    have hs := isOpen_biInter_finset (s := s) (fun i _ ↦ hw i)
    obtain ⟨_, hv, x, hx, rfl⟩ := mem_closure_iff.mp hy _ hs (mem_iInter₂.mpr fun i _ ↦ hm i)
    obtain ⟨_, ⟨ha, he⟩, n, rfl⟩ :=
      hd.inter_open_nonempty _ (hu.inter (hs.preimage hf)) ⟨x, hx, hv⟩
    exact ⟨n, ha, mem_iInter₂.mp he⟩
  obtain ⟨u, h⟩ := exists_eventually_of_lt_pseudoIntersectionNumber
    (D := {n : ℕ // d n ∈ U}) hI (fun i n ↦ f (d n.val) ∈ W i) fun s ↦ by
      obtain ⟨n, hn, he⟩ := he s
      exact ⟨⟨n, hn⟩, he⟩
  obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (fun n ↦ d (u n).val) (Eventually.of_forall fun _ ↦ mem_univ _)
  refine ⟨x, isClosed_closure.mem_of_mapClusterPt hx
    (Eventually.of_forall fun n ↦ subset_closure (u n).property), funext fun i ↦ ?_⟩
  by_contra hne
  obtain ⟨V, W', hv, hw', hxv, hyw, hd'⟩ := t2_separation hne
  obtain ⟨m, hm⟩ := (hb i).mem_iff.mp (hw'.mem_nhds hyw)
  have hopen := hv.preimage ((continuous_apply i).comp hf)
  obtain ⟨n, hn, hn'⟩ := ((mapClusterPt_iff_frequently.mp hx _
    (hopen.mem_nhds hxv)).and_eventually (h (i, m))).exists
  exact disjoint_left.mp hd' hn (hm hn')

/-- For the first uncountable power it suffices that the tower number
exceeds the first uncountable cardinal. -/
theorem small_tests (hp : ℵ₁ < pseudoIntersectionNumber) :
    #(OmegaOne × ℕ) < pseudoIntersectionNumber := by
  simpa [OmegaOne, mk_prod] using hp

end TopologyByExample.Alpha.LargeTower
