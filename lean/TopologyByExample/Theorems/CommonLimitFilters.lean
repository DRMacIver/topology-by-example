/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Bases
import TopologyByExample.Theorems.PathSequence
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Curves converging to all limits of a filter

Choose a point from each member of a decreasing basis and link successive
points by paths. An ultrafilter on a compact first countable image gives
a countably generated filter of this kind when each of its members is
path connected. Countably many such filters admit a common refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.CommonLimit

variable {X : Type*} [TopologicalSpace X]

/-- A countably generated filter with a path connected basis admits a
continuous curve eventually in each of its members. -/
theorem exists_curve_of_filter (f : Filter X) [f.IsCountablyGenerated]
    (hp : ∀ U ∈ f, ∃ V ∈ f, V ⊆ U ∧ IsPathConnected V) :
    ∃ g : C(ℝ, X), Tendsto g atTop f := by
  obtain ⟨B, hb⟩ := f.exists_antitone_basis
  choose V hv hs hc using fun n ↦ hp (B n) (hb.mem n)
  choose k hk using fun n ↦ hb.mem_iff.mp (hv n)
  let j : ℕ → ℕ := Nat.rec 0 (fun _ i ↦ max (i + 1) (k i))
  have hj (n) : n ≤ j n := by
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact (Nat.succ_le_succ ih).trans (le_max_left _ _)
  choose p hm using fun n ↦ (hc (j n)).nonempty
  have hnext (n) : p (n + 1) ∈ V (j n) :=
    hk _ (hb.antitone (le_max_right _ _) (hs _ (hm (n + 1))))
  have hpath (n) := (hc (j n)).joinedIn _ (hm n) _ (hnext n)
  let a := fun n ↦ (hpath n).somePath
  refine ⟨PathSequence.concat a, tendsto_def.mpr ?_⟩
  intro U hu
  obtain ⟨n, hn⟩ := hb.mem_iff.mp hu
  filter_upwards [tendsto_nat_floor_atTop.eventually (eventually_ge_atTop n),
    eventually_ge_atTop (0 : ℝ)] with t ht ht0
  let u : unitInterval := ⟨t - ⌊t⌋₊, sub_nonneg.mpr (Nat.floor_le ht0),
    (sub_lt_iff_lt_add'.mpr (Nat.lt_floor_add_one t)).le⟩
  have he : (⌊t⌋₊ : ℝ) + u.val = t := add_sub_cancel _ _
  rw [mem_preimage, ← he, PathSequence.concat_nat_add]
  exact hn (hb.antitone (ht.trans (hj _)) (hs _ ((hpath _).somePath_mem u)))

/-- If each nonempty open set is the continuous image of a compact
second countable space and every member of some ultrafilter is path
connected, then a curve tends to every point. -/
theorem exists_curve_of_ultrafilter {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [SecondCountableTopology K] [Nonempty X]
    (u : Ultrafilter X) (hp : ∀ U ∈ u, IsPathConnected U)
    (hs : ∀ U : Set X, IsOpen U → U.Nonempty →
      U ∈ u ∧ ∃ p : C(K, X), range p = U) :
    ∃ g : C(ℝ, X), ∀ x, Tendsto g atTop (𝓝 x) := by
  let D := {x : X | ∃ f : Filter X, f.IsCountablyGenerated ∧ ↑u ≤ f ∧ f ≤ 𝓝 x}
  have hd : Dense D := by
    intro x
    apply mem_closure_iff.mpr
    intro U ho hx
    obtain ⟨hu, p, rfl⟩ := hs U ho ⟨x, hx⟩
    have hr : p '' univ ∈ u := by rwa [image_univ]
    let v := Ultrafilter.ofComapInfPrincipal hr
    refine ⟨p v.lim, mem_range_self _, (𝓝 v.lim).map p, inferInstance, ?_,
      p.continuous.continuousAt⟩
    have he : v.map p = u := Ultrafilter.ofComapInfPrincipal_eq_of_map hr
    exact (congrArg Ultrafilter.toFilter he.symm).le.trans (map_mono v.le_nhds_lim)
  obtain ⟨-, p, hsur⟩ := hs univ isOpen_univ univ_nonempty
  have hD : SeparableSpace D := by
    let q : (p ⁻¹' D) → D := fun t ↦ ⟨p t, t.property⟩
    have hq : Function.Surjective q := by
      rintro ⟨x, hx⟩
      obtain ⟨t, rfl⟩ := range_eq_univ.mp hsur x
      exact ⟨⟨t, hx⟩, rfl⟩
    exact hq.denseRange.separableSpace
      ((p.continuous.comp continuous_subtypeVal).subtype_mk _)
  obtain ⟨S, hS, hcount, hdense⟩ := hd.exists_countable_dense_subset
  have : Countable S := hcount.to_subtype
  choose f hf hle hlim using fun x : S ↦ hS x.property
  let F := ⨅ x, f x
  have hu : ↑u ≤ F := le_iInf hle
  obtain ⟨g, hg⟩ := exists_curve_of_filter F fun U hU ↦ ⟨U, hU, Subset.rfl, hp _ (hu hU)⟩
  refine ⟨g, fun x ↦ hg.mono_right ?_⟩
  refine (nhds_basis_opens x).ge_iff.mpr ?_
  intro U hU
  obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp (hdense x) U hU.2 hU.1
  exact (iInf_le f ⟨y, hys⟩).trans (hlim ⟨y, hys⟩) (hU.2.mem_nhds hy)

end TopologyByExample.CommonLimit
