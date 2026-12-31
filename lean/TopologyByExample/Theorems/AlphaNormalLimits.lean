/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompactLimits
public import TopologyByExample.Theorems.AlphaGenericPoint

/-!
# Specialization chains and compact tests in completely normal spaces

Incomparable points have disjoint neighbourhoods. Thus the limits of a
single ultrafilter form a chain, as do the points of a singleton closure.
A countable family isolating the generic points gives a countable family
cofinal on this chain at its top. Countable tightness is sufficient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.NormalLimits

variable {X : Type*} [TopologicalSpace X] [CompletelyNormalSpace X] {x y z : X}

/-- Completely normal spaces separate incomparable points. -/
theorem separate (h : ¬ x ⤳ y) (k : ¬ y ⤳ x) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (disjoint_singleton_right.mpr
      (mt specializes_iff_mem_closure.mpr h)) (disjoint_singleton_left.mpr
      (mt specializes_iff_mem_closure.mpr k)))
  exact ⟨U, V, hu, hv, hx (mem_singleton _), hy (mem_singleton _), hd⟩

/-- Limits of a proper filter must be comparable. -/
theorem comparable {p : Filter X} [p.NeBot] (hx : p ≤ 𝓝 x) (hy : p ≤ 𝓝 y) :
    x ⤳ y ∨ y ⤳ x := by
  by_contra! h
  obtain ⟨U, V, hu, hv, hx', hy', hd⟩ := separate h.1 h.2
  obtain ⟨_, ha, hb⟩ := Filter.nonempty_of_mem
    (inter_mem (hx (hu.mem_nhds hx')) (hy (hv.mem_nhds hy')))
  exact disjoint_left.mp hd ha hb

private theorem chain (hy : x ⤳ y) (hz : x ⤳ z) : y ⤳ z ∨ z ⤳ y :=
  comparable (p := 𝓝 x) hy hz

/-- At a point adherent to its strict specializations, a countable
witness to adherence is cofinal among those specializations. -/
theorem generic_of_tight [CountablyTightSpace X] : GenericGDelta X := by
  intro x
  let A := {y : X | x ⤳ y ∧ ¬ y ⤳ x}
  by_cases h : x ∈ closure A
  · obtain ⟨B, hb, hc, hxb⟩ := CountablyTightSpace.out A x h
    obtain ⟨b, rfl⟩ := hc.exists_eq_range (closure_nonempty_iff.mp ⟨x, hxb⟩)
    have hbl := range_subset_iff.mp hb
    refine ⟨fun n ↦ (closure {b n})ᶜ, fun n ↦ ⟨isClosed_closure.isOpen_compl, fun h ↦
      (hbl n).2 (specializes_iff_mem_closure.mpr h)⟩, fun y hy h ↦ ?_⟩
    apply specializes_iff_mem_closure.mpr
    apply closure_minimal _ isClosed_closure hxb
    exact range_subset_iff.mpr fun n ↦ specializes_iff_mem_closure.mp
      ((chain (hbl n).1 (specializes_iff_mem_closure.mpr hy)).resolve_left
        (fun hz ↦ h n (specializes_iff_mem_closure.mp hz)))
  refine ⟨fun _ ↦ (closure A)ᶜ, fun _ ↦ ⟨isClosed_closure.isOpen_compl, h⟩,
    fun y hy h ↦ by_contra fun hn ↦ h 0 (subset_closure ⟨specializes_iff_mem_closure.mpr hy, hn⟩)⟩

/-- Countably many opens suffice on the specialization chain of each point. -/
theorem chain_basis (hg : GenericGDelta X) (x : X) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ x ∈ V n) ∧
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, ∀ y ∈ V n, x ⤳ y → y ∈ U := by
  obtain ⟨W, hw, hs⟩ := hg x
  let A := {y : X | x ⤳ y ∧ ¬ y ⤳ x}
  by_cases h : x ∈ closure A
  · refine ⟨W, hw, fun U hu hx ↦ ?_⟩
    obtain ⟨z, hz, hza⟩ := mem_closure_iff.mp h U hu hx
    obtain ⟨n, hn⟩ := not_forall.mp (mt (hs z (specializes_iff_mem_closure.mp hza.1)) hza.2)
    exact ⟨n, fun y hy hxy ↦ ((chain hxy hza.1).resolve_right
      (fun hzy ↦ hn (hzy.mem_open (hw n).1 hy))).mem_open hu hz⟩
  refine ⟨fun _ ↦ (closure A)ᶜ, fun _ ↦ ⟨isClosed_closure.isOpen_compl, h⟩, fun U hu hx ↦
    ⟨0, fun y hy hxy ↦ ?_⟩⟩
  exact by_contra fun hn ↦ hy (subset_closure ⟨hxy, fun hyx ↦ hn (hyx.mem_open hu hx)⟩)

variable [LocallyCompactSpace X]

/-- A decreasing sequence of compact neighbourhoods cofinal on the
closure of the point. We may require all its members to lie in a
specified neighbourhood. -/
theorem compact_chain_basis (hg : GenericGDelta X) {D : Set X} (hd : D ∈ 𝓝 x) :
    ∃ K : ℕ → Set X, Antitone K ∧ (∀ n, IsCompact (K n) ∧ K n ∈ 𝓝 x ∧ K n ⊆ D) ∧
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, ∀ y ∈ K n, x ⤳ y → y ∈ U := by
  obtain ⟨V, hv, hb⟩ := chain_basis hg x
  let P := {C : Set X // IsCompact C ∧ C ∈ 𝓝 x ∧ C ⊆ D}
  have shrink (U : Set X) (hu : U ∈ 𝓝 x) : ∃ C : P, C.val ⊆ U := by
    obtain ⟨K, hk, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds x _ (inter_mem hd hu)
    exact ⟨⟨K, hc, hk, hs.trans inter_subset_left⟩, hs.trans inter_subset_right⟩
  choose k hk using fun (n : ℕ) (L : P) ↦
    shrink (L.val ∩ V n) (inter_mem L.property.2.1 ((hv n).1.mem_nhds (hv n).2))
  let f : ℕ → P := Nat.rec (shrink univ univ_mem).choose k
  let K (n : ℕ) := (f n).val
  have hs (n) : K (n + 1) ⊆ K n ∩ V n := hk n (f n)
  refine ⟨K, antitone_nat_of_succ_le fun n ↦ (hs n).trans inter_subset_left,
    fun n ↦ (f n).property, fun U hu hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := hb U hu hx
  exact ⟨n + 1, fun _ hy ↦ hn _ (hs n hy).2⟩

/-- The chain of limits of an ultrafilter is captured by compact neighbourhoods. -/
theorem capture (hg : GenericGDelta X) : CapturesLimits X := by
  intro x p hp
  obtain ⟨K, ha, hk, hb⟩ := compact_chain_basis hg (univ_mem (f := 𝓝 x))
  refine ⟨K, ha, fun n ↦ ⟨(hk n).1, hp (hk n).2.1⟩, fun U hu hx ↦ ?_⟩
  obtain ⟨n, hn⟩ := hb U hu hx
  exact ⟨n, fun y hy hpy ↦ (comparable hp hpy).elim (hn _ hy) (fun hyx ↦ hyx.mem_open hu hx)⟩

end TopologyByExample.Alpha.NormalLimits
