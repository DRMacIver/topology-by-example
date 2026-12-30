/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionTiming
public import TopologyByExample.Theorems.Networks

/-!
# A countable network on the range of a contraction

Use the same countable set of test points for all time slices. A small
basic neighbourhood of the fixed time provides the extra information
which turns the two possible conclusions of the crossing argument into
one containment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

open Cardinals

variable {X Y I : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace I]

private def region (m : Operator X) (H : I × Y → X) (e : Y → X)
    (J : Set I) (t : I) (u v : X) : Set X :=
  {w | ∃ z, e z = w ∧ (∃ s ∈ J, H (s, z) = e z) ∧ Tests m (e z) (H (t, z)) u v}

variable [T2Space X] [RegularSpace X] [CountablyCompactSpace Y]
  [ConnectedSpace I] [SecondCountableTopology I]

private theorem region_inside (m : Operator X) {H : I × Y → X} (hh : Continuous H)
    {e : Y → X} (he : Continuous e) {a : I} (h₀ : ∀ z, H (a, z) = e z)
    {D : Set X} (hd : range H ⊆ closure D)
    {U : Set X} (ho : IsOpen U) {x : Y} (hx : e x ∈ U) {b : I} (hne : H (b, x) ≠ e x) :
    ∃ J ∈ countableBasis I, ∃ n, ∃ u ∈ D, ∃ v ∈ D,
      e x ∈ region m H e J (denseSeq I n) u v ∧
      region m H e J (denseSeq I n) u v ⊆ U := by
  obtain ⟨K, hk, hkc, hku⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
  let B := interior K
  have hxb : e x ∈ B := mem_interior_iff_mem_nhds.mpr hk
  have hbu : closure B ⊆ U := (closure_minimal interior_subset hkc).trans hku
  obtain ⟨J, hj, hfix, n, hn, hnb, hnm, htransfer⟩ :=
    timed_move m he hh h₀ ho isOpen_interior hbu hxb hne
  let t := denseSeq I n
  obtain ⟨P, Q, hpo, hqo, hp, hq, hdis⟩ := t2_separation hn.symm
  obtain ⟨hoa, ha⟩ := m.tend _ _ hpo hp
  obtain ⟨hoq, hq'⟩ := m.tend _ _ hqo hq
  obtain ⟨hob, hb⟩ := m.tend _ _ hoq hq'
  obtain ⟨hoc, hc⟩ := m.tend _ _ isOpen_interior hxb
  obtain ⟨hod, hd'⟩ := m.tend _ _ isOpen_interior hnb
  obtain ⟨u, ⟨hua, huc⟩, hu⟩ := mem_closure_iff.mp (hd ⟨(a, x), h₀ x⟩) _
    (hoa.inter hoc) ⟨ha, hc⟩
  obtain ⟨v, ⟨hvb, hvd⟩, hv⟩ := mem_closure_iff.mp (hd (mem_range_self (t, x))) _
    (hob.inter hod) ⟨hb, hd'⟩
  refine ⟨J, hj, n, u, hu, v, hv,
    ⟨x, rfl, hfix, P, Q, hpo, hp, hqo, hq, hdis, hua, hvb⟩, ?_⟩
  rintro _ ⟨z, rfl, hz, htest⟩
  exact (htest.hit isOpen_interior hxb hnb hnm huc hvd).elim
    (fun h ↦ hbu (subset_closure h)) (htransfer z hz)

/-- A countably compact ccc domain and a homotopy to a constant suffice
for a countable network on the range of the original map. -/
theorem range_network (m : Operator X) {H : I × Y → X} (hh : Continuous H)
    {e : Y → X} (he : Continuous e) {a b : I} (h₀ : ∀ z, H (a, z) = e z)
    {q : X} (h₁ : ∀ z, H (b, z) = q)
    (hy : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : CountableNetwork (range e) := by
  obtain ⟨D, hc, hd⟩ := separable_image m (fun t x ↦ H (t, x))
    (fun _ ↦ hh.comp (continuous_const.prodMk continuous_id))
    (fun _ ↦ hh.comp (continuous_id.prodMk continuous_const)) h₁ hy
  have := (countable_countableBasis I).to_subtype
  have := hc.to_subtype
  let R (i : ↥(countableBasis I) × ℕ × D × D) :=
    region m H e i.1.val (denseSeq I i.2.1) i.2.2.1.val i.2.2.2.val
  let N := insert {q} (range R)
  have hn : N.Countable := (countable_range R).insert _
  refine ⟨Set.preimage (Subtype.val : range e → X) '' N, hn.image _, ?_⟩
  intro y W hw hyw
  obtain ⟨U, ho, rfl⟩ := isOpen_induced_iff.mp hw
  change y.val ∈ U at hyw
  by_cases h : y.val = q
  · refine ⟨_, mem_image_of_mem _ (mem_insert _ _), h, preimage_mono ?_⟩
    exact singleton_subset_iff.mpr (h ▸ hyw)
  obtain ⟨x, hx⟩ := y.property
  have hne : H (b, x) ≠ e x := by rwa [h₁, hx, ne_comm]
  obtain ⟨J, hj, n, u, hu, v, hv, hmem, hsub⟩ :=
    region_inside m hh he h₀ hd ho (hx.symm ▸ hyw) hne
  let i : ↥(countableBasis I) × ℕ × D × D := (⟨J, hj⟩, n, ⟨u, hu⟩, ⟨v, hv⟩)
  have hi : R i ∈ N := mem_insert_of_mem _ (mem_range_self i)
  exact ⟨_, mem_image_of_mem _ hi, show y.val ∈ R i from hx ▸ hmem,
    preimage_mono hsub⟩

end TopologyByExample.MonotoneContraction
