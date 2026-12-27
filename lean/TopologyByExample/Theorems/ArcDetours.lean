/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcLimits
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Limiting directions in spaces with unique arcs

An arc reached in the limit forces arcs from its interior points to reach the
same far end in the limit. Homogeneity and the Baire theorem force all limiting
directions at any one point into a single arc starting there. Consequently
successive limiting arcs cannot turn back.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.ContinuumArcs

open unitInterval

variable {X : Type*} [TopologicalSpace X] [T2Space X] [ContractibleSpace X]
  (hu : NoSimpleClosedCurve X) {p x y z t : X}

include hu

/-- A limiting direction persists all along an arc. -/
theorem propagates (hz : z ∈ detour x) (ht : t ∈ arc x z) : z ∈ detour t := by
  refine mem_detour.mpr fun U hU V hV ↦ ?_
  obtain ⟨G, hg, ho, ht'⟩ := mem_nhds_iff.mp hU
  have hhit : (x, z) ∈ {p : X × X | (arc p.1 p.2 ∩ G).Nonempty} := ⟨t, ht, ht'⟩
  obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp ((isOpen_hit hu ho).mem_nhds hhit)
  obtain ⟨y, hy, w, ⟨hw, hw'⟩, hwxy⟩ := mem_detour.mp hz A ha _ (inter_mem hb hV)
  have aux (a : X) (ha' : a ∈ A) (h : w ∈ arc a t) :
      ∃ s ∈ U, ∃ v ∈ V, v ∈ arc t s := by
    obtain ⟨s, hsw, hsg⟩ := hs (show (a, w) ∈ A ×ˢ B from ⟨ha', hw⟩)
    exact ⟨s, hg hsg, w, hw', swap s t ▸ between hu hsw h⟩
  rcases triangle hu t hwxy with h | h
  · exact aux x (mem_of_mem_nhds ha) h
  · exact aux y hy (swap t y ▸ h)

variable [SecondCountableTopology X] [BaireSpace X]

/-- For any fixed root, at a dense set of points every limiting direction
lies on the arc to that root. -/
theorem dense_radial (o : X) : Dense {x | detour x ⊆ arc x o} := by
  obtain ⟨B, hB, -, hb⟩ := exists_countable_basis X
  have := hB.to_subtype
  let C (b : B) := {x | (arc x o ∩ b.val).Nonempty}ᶜ
  have hc (b : B) : IsClosed (C b) :=
    ((isOpen_hit hu (hb.isOpen b.property)).preimage
      (continuous_id.prodMk continuous_const)).isClosed_compl
  have hd (b : B) : Dense (frontier (C b))ᶜ :=
    interior_eq_empty_iff_dense_compl.mp (interior_frontier (hc b))
  refine (dense_iInter_of_isOpen (fun b ↦ isClosed_frontier.isOpen_compl) hd).mono ?_
  intro x hx z hz
  by_contra hn
  obtain ⟨V, hv, hzv, hs⟩ :=
    hb.exists_subset_of_mem_open hn (compact hu x o).isClosed.isOpen_compl
  let b : B := ⟨V, hv⟩
  have hxc : x ∈ C b := fun ⟨_, h, k⟩ ↦ hs k h
  have hi : x ∈ interior (C b) := by
    by_contra h
    exact mem_iInter.mp hx b ⟨subset_closure hxc, h⟩
  obtain ⟨y, hy, w, hw, hwy⟩ := mem_detour.mp hz _ (mem_interior_iff_mem_nhds.mp hi)
    V ((hb.isOpen hv).mem_nhds hzv)
  rcases triangle hu o hwy with h | h
  · exact hs hw h
  · exact hy ⟨w, swap o y ▸ h, hw⟩

variable [HomogeneousSpace X]

/-- All the limiting directions at a point lie on a single arc. -/
theorem endpoint (x : X) : ∃ y ∈ detour x, detour x ⊆ arc x y := by
  obtain ⟨a, ha⟩ := (dense_radial hu x).nonempty
  obtain ⟨e, he⟩ := HomogeneousSpace.out a x
  apply last hu (b := e x) (isClosed_detour x) (self_mem x)
  intro z hz
  have h := map_detour e.symm hz
  rw [← he, e.symm_apply_apply] at h
  simpa only [he, e.apply_symm_apply] using map_mem e (ha h)

theorem no_turn (hz : z ∈ detour x) (hy : y ∈ detour z) (ht : t ∈ arc x z)
    (ht' : t ∈ arc z y) : t = z := by
  by_contra h
  obtain ⟨s, hs, hs₁, hs₂⟩ := exists_between hu h
  have hsz := propagates hu hz (subarc hu ht (right _ _) hs)
  have hsy := propagates hu hy (subarc hu ht' (left _ _) hs)
  have hsy' : s ∈ arc z y := subarc hu ht' (left _ _) hs
  have hne : s ≠ y := by
    intro he
    rw [← he] at ht'
    exact hs₁ (split hu ht' (swap t z ▸ hs) (right _ _))
  obtain ⟨w, -, hw⟩ := endpoint hu s
  rcases comparable hu (hw hsz) (hw hsy) with k | k
  · exact hs₂ (split hu hsy' (left _ _) k).symm
  · exact hne (split hu hsy' (swap s z ▸ k) (right _ _)).symm

/-- Two successive limiting arcs concatenate to an arc. -/
theorem concat (hz : z ∈ detour x) (hy : y ∈ detour z) : z ∈ arc x y := by
  obtain ⟨t, ht, ht', he⟩ := median hu x z y
  rwa [← no_turn hu hz hy ht ht']

/-- If every point has a nonconstant limiting direction then there are two
points with a point between them outside both limiting sets. -/
theorem exists_cut (hne : ∀ x : X, ∃ z ∈ detour x, z ≠ x) :
    ∃ p q x : X, x ∈ arc p q ∧ x ∉ detour p ∧ x ∉ detour q := by
  obtain ⟨p⟩ := (inferInstance : Nonempty X)
  obtain ⟨z, hz, hp⟩ := endpoint hu p
  obtain ⟨x, hx, hxz⟩ := hne z
  obtain ⟨q, hq, hqx⟩ := hne x
  have hout : x ∉ arc p z := fun h ↦ hxz (no_turn hu hz hx h (right _ _))
  have hcut := (triangle hu p (concat hu hx hq)).resolve_left fun h ↦ hout (swap z p ▸ h)
  exact ⟨p, q, x, hcut, fun h ↦ hout (hp h),
    fun h ↦ hqx (no_turn hu hq h (left _ _) (right _ _)).symm⟩

omit [SecondCountableTopology X] [BaireSpace X] in
/-- If a point lies on an arc outside both limiting sets at its endpoints,
then *every* point lies on an arc with endpoints in any prescribed dense sequence. -/
theorem cover {d : ℕ → X} (hd : DenseRange d) (h : x ∈ arc p y)
    (hp : x ∉ detour p) (hy : x ∉ detour y) (v : X) :
    ∃ i j, v ∈ arc (d i) (d j) := by
  obtain ⟨e, he⟩ := HomogeneousSpace.out x v
  have aux (a : X) (ha : x ∉ detour a) : ∃ i, e x ∉ arc (e a) (d i) := by
    have hnot : e x ∉ detour (e a) := by
      intro hk
      have k := map_detour e.symm hk
      rw [e.symm_apply_apply, e.symm_apply_apply] at k
      exact ha k
    obtain ⟨_, hw, i, rfl⟩ := mem_closure_iff_nhds.mp (hd (e a)) _ (eventually_avoids hnot)
    exact ⟨i, hw⟩
  obtain ⟨i, hi⟩ := aux _ hp
  obtain ⟨j, hj⟩ := aux _ hy
  refine ⟨i, j, he ▸ ?_⟩
  exact (triangle hu (d j) ((triangle hu (d i) (map_mem e h)).resolve_left hi)).resolve_right
    fun k ↦ hj (swap (d j) (e y) ▸ k)

/-- If each point has a nontrivial limiting set then some arc has interior. -/
theorem interior_arc (hne : ∀ x : X, ∃ z ∈ detour x, z ≠ x) :
    ∃ a b : X, (interior (arc a b)).Nonempty := by
  obtain ⟨p, q, x, h, hp, hq⟩ := exists_cut hu hne
  let f (i : ℕ × ℕ) := arc (denseSeq X i.1) (denseSeq X i.2)
  have hc (i : ℕ × ℕ) : IsClosed (f i) := (compact hu _ _).isClosed
  have he : ⋃ i, f i = univ := by
    refine eq_univ_of_forall fun v ↦ ?_
    obtain ⟨i, j, hv⟩ := cover hu (denseRange_denseSeq X) h hp hq v
    exact mem_iUnion.mpr ⟨(i, j), hv⟩
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hc he
  exact ⟨_, _, hi⟩

end TopologyByExample.ContinuumArcs
