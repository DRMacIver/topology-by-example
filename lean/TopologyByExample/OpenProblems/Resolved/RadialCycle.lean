/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialEscape
public import TopologyByExample.OpenProblems.Resolved.RadialOpen

/-!
# Three-cycle witnesses against compact-open inversion

Cycle disjoint cylinders about y, x and z. The first and last cylinders
avoid a prescribed compact set. In the middle cylinder all points are
sent into a prescribed ordinary neighbourhood of x. The inverse at x
nevertheless takes the value y in a fixed closed set missing x.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Radial.Layout

variable {I : Type} [Infinite I] {X : Set (V I)} (L : Layout I)

private theorem cycles (full : ∀ x : V I, x ≠ 0 → x ∈ X) (x : X) :
    let _ := L.topology X
    ∃ A : Set X, IsClosed A ∧ x ∉ A ∧
      ∀ K : Set X, IsCompact K → ∀ s : Finset I,
        ∃ e : X ≃ₜ X, e.symm x ∈ A ∧
          ∀ u ∈ K, e u = u ∨ matchesOn s x.val u.val ∧ matchesOn s x.val (e u).val := by
  classical
  intro
  obtain ⟨A, ha, hx, hy⟩ := L.escape full x ∅
  refine ⟨A, ha, hx, fun K hk s ↦ ?_⟩
  let C := insert x K
  have hC : IsCompact C := hk.insert x
  obtain ⟨y, hya, hyc, _⟩ := hy C hC
  obtain ⟨_, _, _, fresh⟩ := L.escape full x s
  obtain ⟨z, _, hz', hz⟩ := fresh (insert y C) (hC.insert y)
  have hzc : z ∉ C := fun h ↦ hz' (.inr h)
  have closed := L.compact_ordinary hC
  obtain ⟨a, ha⟩ := closed y hyc
  obtain ⟨b, hb⟩ := closed z hzc
  let r := (s ∪ (a ∪ b)) ∪ (x.val.support ∪ (y.val.support ∪ z.val.support))
  have sr : s ⊆ r := Finset.subset_union_left.trans Finset.subset_union_left
  have ar : a ⊆ r := Finset.subset_union_left.trans
    (Finset.subset_union_right.trans Finset.subset_union_left)
  have br : b ⊆ r := Finset.subset_union_right.trans
    (Finset.subset_union_right.trans Finset.subset_union_left)
  have xr : x.val.support ⊆ r := Finset.subset_union_left.trans Finset.subset_union_right
  have yr : y.val.support ⊆ r := Finset.subset_union_left.trans
    (Finset.subset_union_right.trans Finset.subset_union_right)
  have zr : z.val.support ⊆ r := Finset.subset_union_right.trans
    (Finset.subset_union_right.trans Finset.subset_union_right)
  obtain ⟨f, _, fy, fm, ff⟩ := L.swap full x y xr yr
  obtain ⟨g, _, _, gm, gf⟩ := L.swap full y z yr zr
  have ay (u : X) (hu : u ∈ C) : ¬matchesOn r y.val u.val := fun h ↦ ha u hu (h.mono ar)
  have az (u : X) (hu : u ∈ C) : ¬matchesOn r z.val u.val := fun h ↦ hb u hu (h.mono br)
  have he : f.trans g y = x := by
    rw [Homeomorph.trans_apply, fy, gf x (ay x (mem_insert _ _)) (az x (mem_insert _ _))]
  refine ⟨f.trans g, ?_, fun u hu ↦ ?_⟩
  · rwa [← he, Homeomorph.symm_apply_apply]
  have huc : u ∈ C := .inr hu
  by_cases e : matchesOn r x.val u.val
  · exact .inr ⟨e.mono sr, hz.trans ((gm (f u) (fm u e)).mono sr)⟩
  left
  rw [Homeomorph.trans_apply, ff u e (ay u huc), gf u (ay u huc) (az u huc)]

public theorem noncompact (full : ∀ x : V I, x ≠ 0 → x ∈ X) :
    ¬ @CompactSpace X (L.topology X) := by
  let _ := L.topology X
  intro h
  obtain ⟨x, _⟩ := ne_empty_iff_nonempty.mp (show (univ : Set X) ≠ ∅ by
    intro he; exact L.not_small full (he.symm ▸ L.small_countable countable_empty))
  obtain ⟨_, _, _, fresh⟩ := L.escape full x ∅
  obtain ⟨y, _, hy, _⟩ := fresh univ isCompact_univ
  exact hy (mem_univ y)

public theorem bad (full : ∀ x : V I, x ≠ 0 → x ∈ X) :
    ¬ @CompactOpenHomeoGroup X (L.topology X) := by
  classical
  let _ := L.topology X
  intro hc
  let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  obtain ⟨x, _⟩ := ne_empty_iff_nonempty.mp (show (univ : Set X) ≠ ∅ by
    intro he; exact L.not_small full (he.symm ▸ L.small_countable countable_empty))
  obtain ⟨A, ha, hx, h⟩ := L.cycles full x
  let P := Finset {K : Set X // IsCompact K} × Finset I
  let C (p : P) := ⋃ k ∈ p.1, k.val
  have hC (p : P) : IsCompact (C p) := p.1.isCompact_biUnion fun k _ ↦ k.property
  choose e he he' using fun p : P ↦ h (C p) (hC p) p.2
  have ht : Tendsto e atTop (𝓝 (Homeomorph.refl X)) := by
    rw [nhds_induced, tendsto_comap_iff]
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK U hU hu
    have hku : K ⊆ U := fun _ hk ↦ hu hk
    obtain ⟨s, hs⟩ : ∃ s : Finset I, ∀ u ∈ K, matchesOn s x.val u.val →
        ∀ y : X, matchesOn s x.val y.val → y ∈ U := by
      by_cases hxu : x ∈ U
      · obtain ⟨s, hs⟩ := (L.closed_ordinary (L.open_iff.mp hU)).inside hxu
        exact ⟨s, fun _ _ _ ↦ hs⟩
      obtain ⟨s, hs⟩ := L.compact_ordinary hK x fun h ↦ hxu (hku h)
      exact ⟨s, fun u h e ↦ (hs u h e).elim⟩
    let k : {K : Set X // IsCompact K} := ⟨K, hK⟩
    filter_upwards [eventually_ge_atTop (({k}, s) : P)] with p hp
    have sk : k ∈ p.1 := hp.1 (Finset.mem_singleton_self _)
    intro u hmem
    have mem : u ∈ C p := mem_iUnion₂.mpr ⟨k, sk, hmem⟩
    change e p u ∈ U
    rcases he' p u mem with hh | ⟨h1, h2⟩
    · exact hh.symm ▸ hku hmem
    exact hs u hmem (h1.mono hp.2) _ (h2.mono hp.2)
  have hi := (hc.continuous_symm.tendsto (Homeomorph.refl X)).comp ht
  rw [nhds_induced, tendsto_comap_iff] at hi
  have hm : MapsTo (Homeomorph.refl X).symm {x} Aᶜ := by
    rintro _ rfl
    exact hx
  obtain ⟨p, hp⟩ := (ContinuousMap.tendsto_nhds_compactOpen.mp hi {x} isCompact_singleton
    Aᶜ ha.isOpen_compl hm).exists
  exact hp (mem_singleton x) (he p)

end TopologyByExample.OpenProblems.Resolved.Radial.Layout
