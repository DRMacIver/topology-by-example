/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Spaces.NyikosPart03

/-!
# Networks in CW-complexes and discrete kernels

The weak topology makes a family of compact sets in distinct open cells
locally finite. This lets us combine countable networks on all cells.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A closed point in the presence of a focal point is itself focal. -/
theorem VanDouwenDSpace.of_focal_closed [HasFocalPoint X] [HasClosedPoint X] :
    VanDouwenDSpace X := by
  obtain ⟨p, hp⟩ := HasFocalPoint.out (X := X)
  obtain ⟨q, hq⟩ := HasClosedPoint.exists_isClosed (X := X)
  have he : p = q := by simpa [hq.closure_eq] using specializes_iff_mem_closure.mp (hp q)
  subst p
  intro N hn
  refine ⟨{q}, hq, subsingleton_singleton.isDiscrete, eq_univ_of_forall fun x ↦ ?_⟩
  exact mem_iUnion₂.mpr ⟨q, rfl, specializes_iff_forall_open.mp (hp x) _ (hn q).2 (hn q).1⟩

namespace CWComplexes

private abbrev cellSet [cw : Topology.CWComplex (univ : Set X)] (c : Σ n, cw.cell n) : Set X :=
  Topology.RelCWComplex.openCell (C := (univ : Set X)) (D := ∅) c.1 c.2

private theorem cell_network [cw : Topology.CWComplex (univ : Set X)] (c : Σ n, cw.cell n) :
    ∃ K : ℕ → Set X, (∀ k, K k ⊆ cellSet c ∧ IsCompact (K k)) ∧
      ∀ x ∈ cellSet c, ∀ U : Set X, IsOpen U → x ∈ U → ∃ k, x ∈ K k ∧ K k ⊆ U := by
  classical
  let g := cw.map c.1 c.2
  let D := Metric.ball (0 : Fin c.1 → ℝ) 1
  have hc : ContinuousOn g D := (cw.continuousOn _ _).mono Metric.ball_subset_closedBall
  obtain ⟨B, hb⟩ := exists_seq_basis (Fin c.1 → ℝ)
  let K (k : ℕ) := if closure (B k) ⊆ D ∧ IsCompact (closure (B k)) then
    g '' closure (B k) else ∅
  refine ⟨K, fun k ↦ ?_, ?_⟩
  · unfold K
    split
    · rename_i h
      exact ⟨image_mono h.1, h.2.image_of_continuousOn (hc.mono h.1)⟩
    exact ⟨empty_subset _, isCompact_empty⟩
  rintro _ ⟨x, hx, rfl⟩ U hu hxu
  have ho := hc.isOpen_inter_preimage Metric.isOpen_ball hu
  obtain ⟨V, hv, hs, hk⟩ := LocallyCompactSpace.local_compact_nhds _ _
    (ho.mem_nhds (show x ∈ _ from ⟨hx, hxu⟩))
  obtain ⟨_, ⟨k, rfl⟩, hxb, hbv⟩ := hb.mem_nhds_iff.mp hv
  have ht := closure_minimal hbv hk.isClosed
  have hd := ht.trans (hs.trans inter_subset_left)
  have hcl := hk.of_isClosed_subset isClosed_closure ht
  refine ⟨k, ?_⟩
  simp only [K, hd, hcl, and_self, ↓reduceIte]
  exact ⟨mem_image_of_mem _ (subset_closure hxb), image_subset_iff.mpr
    (ht.trans (hs.trans inter_subset_right))⟩

private theorem cell_family [T2Space X] [cw : Topology.CWComplex (univ : Set X)]
    (K : (Σ n, cw.cell n) → Set X) (hs : ∀ c, K c ⊆ cellSet c)
    (hc : ∀ c, IsCompact (K c)) : LocallyFinite K := by
  have hdisj {a b : Σ n, cw.cell n} {x} (ha : x ∈ K a) (hb : x ∈ cellSet b) : a = b := by
    by_contra hne
    exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ a) (mem_univ b) hne) (hs a ha) hb
  intro x
  let S := ⋃ c : {c // x ∉ K c}, K c
  have hclosed : IsClosed S := by
    refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
      (subset_univ _) fun n _ i ↦ Or.inl ?_
    let c : Σ n, cw.cell n := ⟨n, i⟩
    change IsClosed (S ∩ cellSet c)
    by_cases hx : x ∈ K c
    · have he : S ∩ cellSet c = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        rintro y ⟨hy, hy'⟩
        obtain ⟨d, hd⟩ := mem_iUnion.mp hy
        exact d.property ((hdisj hd hy').symm ▸ hx)
      rw [he]
      exact isClosed_empty
    have he : S ∩ cellSet c = K c := by
      ext y
      constructor
      · rintro ⟨hy, hy'⟩
        obtain ⟨d, hd⟩ := mem_iUnion.mp hy
        exact hdisj hd hy' ▸ hd
      exact fun hy ↦ ⟨mem_iUnion.mpr ⟨⟨c, hx⟩, hy⟩, hs _ hy⟩
    rw [he]
    exact (hc c).isClosed
  have hx : x ∉ S := fun h ↦ by
    obtain ⟨d, hd⟩ := mem_iUnion.mp h
    exact d.property hd
  refine ⟨Sᶜ, hclosed.isOpen_compl.mem_nhds hx, Subsingleton.finite ?_⟩
  have hmem (c) (h : (K c ∩ Sᶜ).Nonempty) : x ∈ K c := by
    obtain ⟨y, hy, hy'⟩ := h
    exact by_contra fun he ↦ hy' (mem_iUnion.mpr ⟨⟨c, he⟩, hy⟩)
  exact fun a ha b hb ↦ hdisj (hmem a ha) (hs b (hmem b hb))

/-- Compact networks in the open cells form countably many locally finite families. -/
theorem sigmaLocallyFiniteNetwork [h : CWComplexSpace X] : SigmaLocallyFiniteNetwork X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  choose K hk hn using cell_network (X := X)
  refine ⟨fun k ↦ range (fun c ↦ K c k), ?_, fun k ↦
    (cell_family _ (fun c ↦ (hk c k).1) (fun c ↦ (hk c k).2)).on_range⟩
  intro x U hu hx
  have hcov : (⋃ c : Σ n, cw.cell n, cellSet c) = univ := by
    rw [iUnion_sigma]
    exact Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  obtain ⟨c, hc⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x)
  obtain ⟨k, hm⟩ := hn c x hc U hu hx
  exact ⟨K c k, mem_iUnion.mpr ⟨k, mem_range_self c⟩, hm⟩

end CWComplexes

namespace NyikosDowker

open OrdinalCombinatorics

variable (h : Diamond)

/-- Countable open stages are neighbourhoods of their points. -/
theorem locallyCountable : LocallyCountableSpace (Space h) := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hc, ho, hx⟩ := physical_exists_countable_open_nhds
    (diamondEnumeration h) (diamondLadders h) x
  exact ⟨U, ho.mem_nhds hx, hc⟩

/-- The ladder closure argument supplies separability in every subspace. -/
theorem hereditarilySeparable : HereditarilySeparableSpace (Space h) :=
  ⟨physical_separableSpace_subspace (diamondEnumeration h) (diamondLadders h)⟩

end NyikosDowker

end TopologyByExample
