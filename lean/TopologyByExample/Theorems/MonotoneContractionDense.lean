/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionPairs
public import TopologyByExample.Theorems.MonotoneContractionPaths

/-!
# Countable sets approximating a contraction

For each pair of time slices, select countably many pairs of positions.
The crossing property guarantees that these positions come arbitrarily
close to every point in the image of the homotopy. Here separability of a
set means containment in the closure of a countable set of ambient points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y I : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace I] [T2Space X]

private theorem dense_positions (m : Operator X) {e f : Y → X}
    (he : Continuous e) (hf : Continuous f)
    (hc : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∃ D : Set X, D.Countable ∧ ∀ x, e x ≠ f x → ∀ U, IsOpen U → e x ∈ U →
      f x ∈ U → f x ∈ m.act (e x) U → (U ∩ D).Nonempty := by
  let A := {x | e x ≠ f x}
  choose R hoR hxR htest using fun x : A ↦ test_open m he hf x.property
  obtain ⟨S, hs, hd⟩ := countable_dense hc hoR
  let T := (Subtype.val : A → Y) '' S
  have ht : T.Countable := hs.image _
  refine ⟨e '' T ∪ f '' T, (ht.image _).union (ht.image _), ?_⟩
  intro x hne U ho hx hfx hm
  obtain ⟨hoa, ha⟩ := m.tend _ _ ho hx
  obtain ⟨hob, hb⟩ := m.tend _ _ ho hfx
  have hcl := hd ⟨x, hne⟩ (hxR _)
  obtain ⟨z, ⟨hz, hz'⟩, h⟩ := mem_closure_iff.mp hcl _
    ((hoa.preimage he).inter (hob.preimage hf)) ⟨ha, hb⟩
  obtain ⟨y, hy, hr⟩ := mem_iUnion₂.mp h
  have hyt : y.val ∈ T := mem_image_of_mem _ hy
  rcases (htest y z hr).hit ho hx hfx hm hz hz' with h | h
  · exact ⟨_, h, Or.inl (mem_image_of_mem _ hyt)⟩
  · exact ⟨_, h, Or.inr (mem_image_of_mem _ hyt)⟩

variable [ConnectedSpace I] [SeparableSpace I]

/-- The entire image of a separately continuous contraction on a ccc
domain lies in the closure of a countable subset of the target. -/
theorem separable_image (m : Operator X) (H : I → Y → X)
    (hc : ∀ t, Continuous (H t)) (hd : ∀ x, Continuous fun t ↦ H t x)
    {b : I} {q : X} (h₁ : ∀ x, H b x = q)
    (hy : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    IsSeparable (range (fun z : I × Y ↦ H z.1 z.2)) := by
  have h (a : I) : IsSeparable (range (H a)) := by
    choose D hD hmeet using fun n ↦ dense_positions m (hc a) (hc (denseSeq I n)) hy
    refine ⟨insert q (⋃ n, D n), (countable_iUnion hD).insert _, ?_⟩
    rintro _ ⟨x, rfl⟩
    by_cases heq : H a x = q
    · rw [heq]
      exact subset_closure (mem_insert _ _)
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨hm, hx⟩ := m.tend _ _ ho hu
    obtain ⟨n, ⟨hn, hn'⟩, hne⟩ := moves_near (hd x)
      (show H a x ≠ H b x by rwa [h₁]) (ho.inter hm) ⟨hu, hx⟩
    obtain ⟨z, hz, hzd⟩ := hmeet n x hne.symm U ho hu hn hn'
    exact ⟨z, hz, mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, hzd⟩)⟩
  refine (IsSeparable.iUnion fun n ↦ h (denseSeq I n)).closure.mono ?_
  rintro _ ⟨⟨t, x⟩, rfl⟩
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨n, hn⟩ := (denseRange_denseSeq I).exists_mem_open (ho.preimage (hd x)) ⟨t, hu⟩
  exact ⟨_, hn, mem_iUnion.mpr ⟨n, mem_range_self x⟩⟩

/-- In particular the range of any nullhomotopic map from a ccc space lies
in the closure of countably many points of the target. -/
theorem separable_range (m : Operator X) {e : C(Y, X)} (hh : e.Nullhomotopic)
    (hy : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : IsSeparable (range e) := by
  obtain ⟨q, ⟨H⟩⟩ := hh
  refine (separable_image m (fun t x ↦ H (t, x))
    (fun _ ↦ H.continuous.comp (continuous_const.prodMk continuous_id))
    (fun _ ↦ H.continuous.comp (continuous_id.prodMk continuous_const))
    (q := q) H.map_one_left hy).mono ?_
  rintro _ ⟨x, rfl⟩
  exact ⟨(0, x), H.map_zero_left x⟩

end TopologyByExample.MonotoneContraction
