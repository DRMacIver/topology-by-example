/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathlessClosedCover

/-!
# Dense unions of connected sets in metric balls

Using connected compacta from each centre which reach arbitrarily close to each
target without leaving a prescribed ball makes the traces of these balls connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.LocalPathless

variable {K Y : Type*} [TopologicalSpace K] [MetricSpace Y]

/-- A family of copies through a dense sequence, approximating each point within balls. -/
structure Family (K Y : Type*) [TopologicalSpace K] [MetricSpace Y] where
  /-- The constituent maps. -/
  f : ℕ → K → Y
  /-- The maps embed the seed. -/
  hf : ∀ n, IsEmbedding (f n)
  /-- Centres of the balls used as a base. -/
  d : ℕ → Y
  /-- The centres are dense in the ambient space. -/
  dense : DenseRange d
  /-- Each copy needed for an approximation fits in a ball of controlled radius. -/
  approx : ∀ i j (ε : ℝ), 0 < ε → ∃ n, d i ∈ range (f n) ∧
    (∃ x, dist (d j) (f n x) < ε) ∧ ∀ x, dist (f n x) (d i) < dist (d j) (d i) + ε

namespace Family

variable (F : Family K Y)

/-- The union of the constituent compacta. -/
def carrier : Set Y := ⋃ n, range (F.f n)

theorem mem_carrier (n : ℕ) (x : K) : F.f n x ∈ F.carrier :=
  mem_iUnion.mpr ⟨n, x, rfl⟩

theorem centre_mem (i : ℕ) : F.d i ∈ F.carrier := by
  obtain ⟨n, hn, _⟩ := F.approx i i 1 one_pos
  exact mem_iUnion.mpr ⟨n, hn⟩

theorem dense_carrier : Dense F.carrier := by
  refine Dense.mono ?_ F.dense
  rintro _ ⟨i, rfl⟩
  exact F.centre_mem i

variable {S : Set Y}

/-- Each copy considered as a subspace of any space containing the union. -/
def lift (hs : F.carrier ⊆ S) (n : ℕ) (x : K) : S := ⟨_, hs (F.mem_carrier n x)⟩

theorem lift_embedding (hs : F.carrier ⊆ S) (n : ℕ) : IsEmbedding (F.lift hs n) :=
  (F.hf n).codRestrict S (fun x ↦ hs (F.mem_carrier n x))

theorem lift_cover (hs : F.carrier ⊆ S) (y : S) :
    y.val ∈ F.carrier ↔ ∃ n, y ∈ range (F.lift hs n) := by
  constructor
  · intro hy
    obtain ⟨n, x, hx⟩ := mem_iUnion.mp hy
    exact ⟨n, x, Subtype.ext hx⟩
  · rintro ⟨n, x, rfl⟩
    exact F.mem_carrier n x

theorem nontrivial [Nontrivial K] (hs : F.carrier ⊆ S) : Nontrivial S :=
  (F.lift_embedding hs 0).injective.nontrivial

theorem sigmaCompact [CompactSpace K] : SigmaCompactSpace F.carrier :=
  isSigmaCompact_iff_sigmaCompactSpace.mp
    ⟨fun n ↦ range (F.f n), fun n ↦ isCompact_range (F.hf n).continuous, rfl⟩

theorem pathless [CompactSpace K] [TotallyPathDisconnectedSpace K] :
    TotallyPathDisconnectedSpace F.carrier := by
  have hs : F.carrier ⊆ F.carrier := subset_rfl
  apply pathless_of_countable_closed_cover (fun n ↦ range (F.lift hs n))
  · exact fun n ↦ (isCompact_range (F.lift_embedding hs n).continuous).isClosed
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ((F.lift_cover subset_rfl x).mp x.property)
  · intro n
    let e := (F.lift_embedding hs n).toHomeomorph.symm
    exact TotallyPathDisconnectedSpace.of_injective e.injective e.continuous

variable [PreconnectedSpace K]

/-- A ball about any centre meets every superset of the union in a connected set. -/
theorem connected_ball (hs : F.carrier ⊆ S) (i : ℕ) (r : ℝ) :
    IsPreconnected (ball (F.d i) r ∩ S) := by
  let good := {n | F.d i ∈ range (F.f n) ∧ range (F.f n) ⊆ ball (F.d i) r}
  let A := ⋃ n ∈ good, range (F.f n)
  have hS : IsPreconnected A := by
    apply isPreconnected_of_forall (F.d i)
    intro y hy
    obtain ⟨n, hn, hny⟩ := mem_iUnion₂.mp hy
    exact ⟨range (F.f n), fun _ hx ↦ mem_biUnion hn hx, hn.1, hny,
      isPreconnected_range (F.hf n).continuous⟩
  apply hS.subset_closure
  · intro y hy
    obtain ⟨n, hn, hny⟩ := mem_iUnion₂.mp hy
    exact ⟨hn.2 hny, hs (mem_iUnion.mpr ⟨n, hny⟩)⟩
  · rintro y ⟨hy, -⟩
    rw [mem_ball] at hy
    apply Metric.mem_closure_iff.mpr
    intro ε he
    let δ := min ε (r - dist y (F.d i)) / 2
    have hδ : 0 < δ := half_pos (lt_min he (sub_pos.mpr hy))
    have h1 : δ + δ ≤ ε := by simpa only [δ, add_halves] using min_le_left ε (r - dist y (F.d i))
    have h2 : δ + δ ≤ r - dist y (F.d i) := by
      simpa only [δ, add_halves] using min_le_right ε (r - dist y (F.d i))
    obtain ⟨j, hj⟩ := Metric.denseRange_iff.mp F.dense y δ hδ
    obtain ⟨n, hn, ⟨x, hx⟩, hb⟩ := F.approx i j δ hδ
    have hg : n ∈ good := by
      refine ⟨hn, ?_⟩
      rintro _ ⟨v, rfl⟩
      rw [mem_ball]
      have := dist_triangle (F.d j) y (F.d i)
      rw [dist_comm (F.d j) y] at this
      linarith [hb v]
    exact ⟨F.f n x, mem_biUnion hg (mem_range_self x),
      (dist_triangle _ (F.d j) _).trans_lt ((add_lt_add hj hx).trans_le h1)⟩

/-- Large balls about a fixed centre contain any prescribed pair. -/
theorem connected (hs : F.carrier ⊆ S) : PreconnectedSpace S := by
  apply isPreconnected_iff_preconnectedSpace.mp
  apply isPreconnected_of_forall_pair
  intro x hx y hy
  obtain ⟨r, hr⟩ := exists_gt (max (dist x (F.d 0)) (dist y (F.d 0)))
  exact ⟨_, inter_subset_right, ⟨(max_lt_iff.mp hr).1, hx⟩, ⟨(max_lt_iff.mp hr).2, hy⟩,
    F.connected_ball hs 0 r⟩

/-- Traces of balls about the dense sequence form an open connected base. -/
theorem locallyConnected (hs : F.carrier ⊆ S) : LocallyConnectedSpace S := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x U hu
  obtain ⟨r, hr, hU⟩ := Metric.mem_nhds_iff.mp hu
  obtain ⟨i, hi⟩ := Metric.denseRange_iff.mp F.dense x.val _ (half_pos hr)
  let V : Set S := Subtype.val ⁻¹' ball (F.d i) (r / 2)
  refine ⟨V, ?_, isOpen_ball.preimage continuous_subtypeVal, hi, ⟨⟨x, hi⟩, ?_⟩⟩
  · intro z hz
    apply hU
    change dist z.val x.val < r
    have h : dist z.val (F.d i) < r / 2 := hz
    rw [dist_comm x.val] at hi
    exact (dist_triangle _ (F.d i) _).trans_lt ((add_lt_add h hi).trans_eq (add_halves r))
  · apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [show Subtype.val '' V = ball (F.d i) (r / 2) ∩ S by
      rw [show V = Subtype.val ⁻¹' ball (F.d i) (r / 2) from rfl, image_preimage_eq_inter_range,
        Subtype.range_coe]]
    exact F.connected_ball hs i _

end Family
end TopologyByExample.LocalPathless
