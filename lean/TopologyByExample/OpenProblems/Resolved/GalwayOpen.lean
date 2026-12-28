/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.GalwayCones
public import TopologyByExample.OpenProblems.Resolved.GalwayPairs
public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# An open universal by unions of cones and cylinders

For an open set U in the downward topology, select a representative
of every finite prefix in the complement. Outside a small exceptional
set, the envelope of these representatives is eventually strictly
below the row under consideration. If that row belongs to U, a
sufficiently long prefix must already force membership in U.
Otherwise a representative from the complement would belong to the
basic cone witnessing openness.

Thus we need only the prefix cylinders and the basic cones at the
exceptional rows. In the parameter space we reverse the order, so
both kinds of membership are open relations.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.Galway.ScaleData

open Set Filter Opit2Ch57To70
open Cardinal hiding univ

variable {μ : Cardinal.{0}} {S : ScaleData μ}

private theorem exceptional_rows {U : Set (Point S false)} (hu : IsOpen U) :
    ∃ E : Set S.Row, #E ≤ μ ∧ ∀ x ∈ U, x.row ∉ E →
      ∃ n, ∀ y : Point S false, S.cut n y.row = S.cut n x.row → y ∈ U := by
  let P : Set S.Row := {r | (⟨r⟩ : Point S false) ∉ U}
  choose A ha hc he using fun n ↦ representatives (S.cut n) P
  obtain ⟨g, hg⟩ := S.envelope A fun n ↦ (hc n).trans (S.prefix_le n)
  refine ⟨_, S.exceptions g, ?_⟩
  intro x hx hxe
  have h : ∀ᶠ k in atTop, g k < x.row.val k := not_not.mp hxe
  obtain ⟨m, hm⟩ := cone_basis hu hx
  obtain ⟨n, hn⟩ := eventually_atTop.mp h
  let N := max m n
  refine ⟨N, ?_⟩
  intro y hy
  by_contra hny
  obtain ⟨z, hz, hzy⟩ := he N y.row hny
  have hzx : S.cut N z = S.cut N x.row := hzy.trans hy
  have hle := S.le_of_cut hzx fun k hk ↦
    (hg k N hk z hz).trans (hn k ((le_max_right _ _).trans hk.le)).le
  exact ha N hz (hm (show (⟨z⟩ : Point S false) ∈ cone x m from
    ⟨S.cut_mono (le_max_left _ _) hzx, hle⟩))

/-- The first switch enables a tile. The second forgets its one-sided
bound and retains only the prefix of the specified length. -/
abbrev Mode := Bool × Bool × ℕ

/-- The center is in the upward topology. -/
abbrev Tile (S : ScaleData μ) := Point S true × Mode

/-- The empty set, a prefix cylinder or a lower cone, according to the mode. -/
def tile (t : Tile S) : Set (Point S false) :=
  {x | t.2.1 = true ∧ S.cut t.2.2.2 x.row = S.cut t.2.2.2 t.1.row ∧
    (t.2.2.1 = false → x.row.val ≤ t.1.row.val)}

theorem tile_open (S : ScaleData μ) :
    IsOpen {p : Tile S × Point S false | p.2 ∈ tile p.1} := by
  refine isOpen_prod_iff.mpr ?_
  rintro ⟨a, m⟩ x h
  let n := m.2.2
  refine ⟨cone a n ×ˢ {m}, cone x n, (cone_open _ _).prod (isOpen_discrete _),
    cone_open _ _, ⟨cone_mem _ _, rfl⟩, cone_mem _ _, ?_⟩
  rintro ⟨⟨b, l⟩, y⟩ ⟨⟨hb, hl⟩, hy⟩
  obtain rfl : l = m := hl
  refine ⟨h.1, hy.1.trans (h.2.1.trans hb.1.symm), fun he ↦ ?_⟩
  exact (show y.row.val ≤ x.row.val from hy.2).trans ((h.2.2 he).trans hb.2)

/-- A small set of centers suffices. -/
theorem centers {U : Set (Point S false)} (hu : IsOpen U) :
    ∃ B : Set S.Row, B.Nonempty ∧ #B ≤ μ ∧ ∀ x ∈ U,
      ∃ t : Tile S, t.1.row ∈ B ∧ x ∈ tile t ∧ tile t ⊆ U := by
  obtain ⟨E, hE, he⟩ := exceptional_rows hu
  choose A _ hc hr using fun n ↦ representatives (S.cut n) univ
  have hsize : #(⋃ n, A n) ≤ μ := (mk_iUnion_le A).trans
    (mul_le_of_le S.infinite (mk_le_aleph0.trans S.infinite)
      (ciSup_le' fun n ↦ (hc n).trans ((S.prefix_le n).trans (S.small n))))
  refine ⟨E ∪ ⋃ n, A n, ?_, (mk_union_le _ _).trans (add_le_of_le S.infinite hE hsize), ?_⟩
  · obtain ⟨r, hr', -⟩ := hr 0 (Classical.arbitrary (Point S false)).row (mem_univ _)
    exact ⟨r, Or.inr (mem_iUnion.mpr ⟨0, hr'⟩)⟩
  intro x hx
  by_cases h : x.row ∈ E
  · obtain ⟨n, hn⟩ := cone_basis hu hx
    refine ⟨(⟨x.row⟩, true, false, n), Or.inl h, ⟨rfl, rfl, fun _ ↦ le_rfl⟩, ?_⟩
    exact fun _ hy ↦ hn ⟨hy.2.1, hy.2.2 rfl⟩
  obtain ⟨n, hn⟩ := he x hx h
  obtain ⟨z, hz, hz'⟩ := hr n x.row (mem_univ _)
  refine ⟨(⟨z⟩, true, true, n), Or.inr (mem_iUnion.mpr ⟨n, hz⟩),
    ⟨rfl, hz'.symm, fun hn ↦ by cases (show true = false from hn)⟩, ?_⟩
  exact fun y hy ↦ hn y (hy.2.1.trans hz')

/-- Taking unions over μ addresses now gives an open universal. -/
theorem open_universal (S : ScaleData μ) :
    HasOpenUniversal (Point S false) (μ.out → Tile S) := by
  classical
  let π (i : μ.out) (p : (μ.out → Tile S) × Point S false) := (p.1 i, p.2)
  have hπ (i : μ.out) : Continuous (π i) :=
    ((continuous_apply i).comp continuous_fst).prodMk continuous_snd
  let W (i : μ.out) := (π i) ⁻¹' {p : Tile S × Point S false | p.2 ∈ tile p.1}
  refine ⟨⋃ i, W i, isOpen_iUnion fun i ↦ (tile_open S).preimage (hπ i), ?_⟩
  intro U hu
  obtain ⟨B, hb, hc, he⟩ := centers hu
  have : Nonempty B := hb.to_subtype
  have hcard : #(B × Mode) ≤ #μ.out := by
    rw [mk_prod, lift_id, lift_id, mk_out]
    exact mul_le_of_le S.infinite hc (mk_le_aleph0.trans S.infinite)
  obtain ⟨e⟩ := hcard
  let r (i : μ.out) := Function.invFun e i
  let v (i : μ.out) : Tile S := (⟨(r i).1.val⟩, (r i).2)
  let off : Tile S := (Classical.arbitrary _, false, false, 0)
  let w (i : μ.out) := if tile (v i) ⊆ U then v i else off
  refine ⟨w, ?_⟩
  ext x
  change (w, x) ∈ ⋃ i, W i ↔ _
  rw [mem_iUnion]
  change (∃ i, x ∈ tile (w i)) ↔ _
  constructor
  · rintro ⟨i, hi⟩
    unfold w at hi
    split at hi
    · exact ‹tile (v i) ⊆ U› hi
    cases (show false = true from hi.1)
  intro hxu
  obtain ⟨⟨a, m⟩, ha, hx, ht⟩ := he x hxu
  let p : B × Mode := (⟨a.row, ha⟩, m)
  have hv : v (e p) = (a, m) := by
    have hr : r (e p) = p := Function.leftInverse_invFun e.injective p
    dsimp only [v]
    rw [hr]
  refine ⟨e p, ?_⟩
  unfold w
  rwa [hv, ite_eq_left ht]

end TopologyByExample.OpenProblems.Resolved.Galway.ScaleData
