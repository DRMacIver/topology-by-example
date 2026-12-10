/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.DecideOrder
public import TopologyByExample.Slices.FiniteT0.UpperBoundOrder

/-!
# Valid clauses about separation and connectedness of finite T₀ spaces

Nine valid clauses over the projected finite T₀ coordinates, each an elementary fact about a
finite partial order with the topology of upper sets.

* A semiregular, extremally disconnected finite T₀ space is discrete: if `a ≤ b`, every point
  above `a` lies below the unique maximal point above `a`, which lies above `b`, so the
  semiregularity test gives `b ≤ a`.
* An almost discrete space is semiregular or extremally disconnected, and an ultraconnected
  almost discrete space has a dispersion point (its non-maximal point).
* In a normal preconnected finite T₀ space the points above a minimal point form a clopen set,
  so there is only one minimal point and the space is ultraconnected; dually an extremally
  disconnected preconnected finite T₀ space is hyperconnected.
* A completely normal hyperconnected finite T₀ space is a chain.
* A biconnected finite T₀ space has a star centre or is a chain
  (`BiconnectedSpace.star_or_chain`); this gives the clauses with biconnectedness.
* A normal finite T₀ space with a dispersion point is discrete or almost discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

namespace UpperBound

section Order

variable {α : Type*} [PartialOrder α]

private theorem exists_isMax_ge [Finite α] (x : α) : ∃ m, IsMax m ∧ x ≤ m := by
  obtain ⟨m, hxm, hm⟩ := Finite.exists_le_maximal (p := fun _ : α ↦ True) (a := x) trivial
  exact ⟨m, fun _ hy ↦ hm.2 trivial hy, hxm⟩

private theorem exists_isMin_le [Finite α] (x : α) : ∃ m, IsMin m ∧ m ≤ x := by
  obtain ⟨m, hxm, hm⟩ := Finite.exists_le_maximal (α := αᵒᵈ) (p := fun _ ↦ True)
    (a := OrderDual.toDual x) trivial
  exact ⟨OrderDual.ofDual m, fun _ hy ↦ hm.2 trivial hy, hxm⟩

variable [TopologicalSpace α] [Topology.IsUpperSet α]

private theorem preconnectedSpace_of_comparable (m : α) (h : ∀ x, m ≤ x ∨ x ≤ m) :
    PreconnectedSpace α := by
  have hm (x : α) : Relation.EqvGen (· ≤ ·) x m := by
    rcases h x with hx | hx
    · exact .symm _ _ (.rel _ _ hx)
    · exact .rel _ _ hx
  exact FiniteT0.preconnectedSpace_iff_comparability.mpr fun x y ↦
    .trans _ _ _ (hm x) (.symm _ _ (hm y))

private theorem almostDiscreteSpace_of_least {p : α} (hp : IsStarCentre p) (hl : ∀ x, p ≤ x)
    (hnm : ¬IsMax p) : AlmostDiscreteSpace α := by
  refine almostDiscreteSpace_iff_isMax.mpr ⟨p, hnm, fun x hx y hxy ↦ ?_⟩
  have hy : y ≠ p := by
    rintro rfl
    exact hx (le_antisymm hxy (hl x))
  exact (hp x y hx hy hxy).ge

end Order

/-- A semiregular, extremally disconnected finite T₀ space is discrete. -/
theorem clause_semiregular_extremallyDisconnected_discrete :
    ClauseValid [(0, true), (10, false), (11, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨hd, hsr, hed⟩ := h
    rw [FiniteT0.semiregularSpace_iff_common_upper_bounds] at hsr
    rw [FiniteT0.extremallyDisconnected_iff_unique_maximum_above] at hed
    refine hd (FiniteT0.discreteTopology_iff_le_eq.mpr fun a b hab ↦ ?_)
    obtain ⟨M, hM, hbM⟩ := exists_isMax_ge b
    refine le_antisymm hab (hsr b a fun z hz ↦ ⟨M, hbM, ?_⟩)
    obtain ⟨M', hM', hzM'⟩ := exists_isMax_ge z
    rw [hed a M M' hM hM' (hab.trans hbM) (hz.trans hzM')]
    exact hzM'

/-- An almost discrete finite T₀ space is semiregular or extremally disconnected. -/
theorem clause_almostDiscrete_semiregular_extremallyDisconnected :
    ClauseValid [(4, false), (10, true), (11, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨had, hsr, hed⟩ := h
    obtain ⟨p, -, hp⟩ := almostDiscreteSpace_iff_isMax.mp had
    rw [FiniteT0.extremallyDisconnected_iff_unique_maximum_above] at hed
    push Not at hed
    obtain ⟨x₀, a, b, ha, hb, hxa, hxb, hab⟩ := hed
    refine hsr (FiniteT0.semiregularSpace_iff_common_upper_bounds.mpr fun x y H ↦ ?_)
    by_cases hy : y = p
    · by_cases hx : x = y
      · exact hx.le
      have hxm := hp x (hy ▸ hx)
      have hx₀ : x₀ = y := by
        by_contra hne
        have hne' : x₀ ≠ p := hy ▸ hne
        exact hab (((hp x₀ hne').eq_of_le hxa).symm.trans ((hp x₀ hne').eq_of_le hxb))
      obtain ⟨w, hxw, haw⟩ := H a (hx₀ ▸ hxa)
      obtain ⟨w', hxw', hbw'⟩ := H b (hx₀ ▸ hxb)
      have hxa' : x = a := (hxm.eq_of_le hxw).trans (ha.eq_of_le haw).symm
      have hxb' : x = b := (hxm.eq_of_le hxw').trans (hb.eq_of_le hbw').symm
      exact absurd (hxa'.symm.trans hxb') hab
    · obtain ⟨w, hxw, hyw⟩ := H y le_rfl
      rw [(hp y hy).eq_of_le hyw]
      exact hxw

/-- An almost discrete ultraconnected finite T₀ space has a dispersion point. -/
theorem clause_almostDiscrete_ultraconnected_dispersion :
    ClauseValid [(4, false), (16, false), (18, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨had, hu, hd⟩ := h
    obtain ⟨p, -, hp⟩ := almostDiscreteSpace_iff_isMax.mp had
    rw [FiniteT0.ultraconnectedSpace_iff_minima_subsingleton] at hu
    obtain ⟨m, hm, -⟩ := exists_isMin_le p
    have hle (x : α) : m ≤ x := by
      obtain ⟨m', hm', hm'x⟩ := exists_isMin_le x
      rw [hu hm hm']
      exact hm'x
    have := preconnectedSpace_of_comparable m fun x ↦ Or.inl (hle x)
    exact hd (hasDispersionPoint_of_star (p := p) fun x y hx _ hxy ↦ (hp x hx).eq_of_le hxy)

/-- A biconnected finite T₀ space is almost discrete or extremally disconnected. -/
theorem clause_biconnected_almostDiscrete_extremallyDisconnected :
    ClauseValid [(4, true), (11, true), (17, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨had, hed, hbc⟩ := h
    rw [FiniteT0.extremallyDisconnected_iff_unique_maximum_above] at hed
    refine hed fun x a b ha hb hxa hxb ↦ ?_
    rcases BiconnectedSpace.star_or_chain (α := α) with ⟨p, hp⟩ | hch
    · rcases hp.least_or_greatest with hl | hg
      · by_cases hpm : IsMax p
        · exact (hpm.eq_of_le (hl a)).symm.trans (hpm.eq_of_le (hl b))
        · exact absurd (almostDiscreteSpace_of_least hp hl hpm) had
      · exact (ha.eq_of_le (hg a)).trans (hb.eq_of_le (hg b)).symm
    · rcases hch a b with h | h
      · exact ha.eq_of_le h
      · exact (hb.eq_of_le h).symm

/-- A normal preconnected finite T₀ space is ultraconnected. -/
theorem clause_normal_connected_ultraconnected :
    ClauseValid [(8, false), (13, false), (16, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨hn, hc, hu⟩ := h
    rw [FiniteT0.normalSpace_iff_unique_minimum_below] at hn
    refine hu (FiniteT0.ultraconnectedSpace_iff_minima_subsingleton.mpr
      fun a (ha : IsMin a) b (hb : IsMin b) ↦ ?_)
    have hcl : IsClopen (Ici a) := by
      refine ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr fun x y hyx hx ↦ ?_,
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun x y hxy hx ↦ le_trans hx hxy⟩
      obtain ⟨m, hm, hmy⟩ := exists_isMin_le y
      rw [mem_Ici] at hx ⊢
      rw [hn x a m ha hm hx (hmy.trans hyx)]
      exact hmy
    rcases isClopen_iff.mp hcl with h | h
    · exact absurd h nonempty_Ici.ne_empty
    · exact hb.eq_of_le (mem_Ici.mp (h ▸ mem_univ b))

/-- A completely normal hyperconnected finite T₀ space is hereditarily connected. -/
theorem clause_completelyNormal_hyperconnected_hereditarilyConnected :
    ClauseValid [(9, false), (14, true), (15, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨hcn, hhc, hh⟩ := h
    rw [FiniteT0.completelyNormalSpace_iff_comparable_below] at hcn
    rw [FiniteT0.preirreducibleSpace_iff_maxima_subsingleton] at hh
    refine hhc (FiniteT0.hereditarilyConnectedSpace_iff_comparable.mpr fun a b ↦ ?_)
    obtain ⟨M, hM, haM⟩ := exists_isMax_ge a
    obtain ⟨M', hM', hbM'⟩ := exists_isMax_ge b
    rw [← hh hM hM'] at hbM'
    exact hcn M a b haM hbM'

/-- A biconnected finite T₀ space is completely normal or has a dispersion point. -/
theorem clause_biconnected_completelyNormal_dispersion :
    ClauseValid [(9, true), (17, false), (18, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨hcn, hbc, hd⟩ := h
    rcases BiconnectedSpace.star_or_chain (α := α) with ⟨p, hp⟩ | hch
    · exact hd (hasDispersionPoint_of_star hp)
    · exact hcn (FiniteT0.completelyNormalSpace_iff_comparable_below.mpr
        fun _ a b _ _ ↦ hch a b)

/-- An extremally disconnected preconnected finite T₀ space is hyperconnected. -/
theorem clause_extremallyDisconnected_connected_hyperconnected :
    ClauseValid [(11, false), (13, false), (15, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨hed, hc, hh⟩ := h
    rw [FiniteT0.extremallyDisconnected_iff_unique_maximum_above] at hed
    refine hh (FiniteT0.preirreducibleSpace_iff_maxima_subsingleton.mpr
      fun a (ha : IsMax a) b (hb : IsMax b) ↦ ?_)
    have hcl : IsClopen (Iic a) := by
      refine ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr fun x y hyx hx ↦ le_trans hyx hx,
        Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun x y hxy hx ↦ ?_⟩
      obtain ⟨M, hM, hyM⟩ := exists_isMax_ge y
      rw [mem_Iic] at hx ⊢
      rw [hed x a M ha hM hx (hxy.trans hyM)]
      exact hyM
    rcases isClopen_iff.mp hcl with h | h
    · exact absurd h nonempty_Iic.ne_empty
    · exact (hb.eq_of_le (mem_Iic.mp (h ▸ mem_univ b))).symm

/-- A normal finite T₀ space with a dispersion point is discrete or almost discrete. -/
theorem clause_normal_dispersion_discrete_almostDiscrete :
    ClauseValid [(0, true), (4, true), (8, false), (18, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra! h
    obtain ⟨hdisc, had, hn, hd⟩ := h
    rw [FiniteT0.normalSpace_iff_unique_minimum_below] at hn
    obtain ⟨p, hp, hl | hg⟩ := HasDispersionPoint.exists_star hd
    · by_cases hpm : IsMax p
      · exact hdisc (FiniteT0.discreteTopology_iff_le_eq.mpr fun a b _ ↦
          (hpm.eq_of_le (hl a)).symm.trans (hpm.eq_of_le (hl b)))
      · exact had (almostDiscreteSpace_of_least hp hl hpm)
    · obtain ⟨m, hm, hmp⟩ := exists_isMin_le p
      have hxm (x : α) (hx : x ≠ p) : x = m := by
        obtain ⟨m', hm', hm'x⟩ := exists_isMin_le x
        rw [← hn p m m' hm hm' hmp (hm'x.trans (hg x))] at hm'x
        by_cases hmp' : m = p
        · exact absurd (le_antisymm (hg x) (hmp' ▸ hm'x)) hx
        · exact (hp m x hmp' hx hm'x).symm
      by_cases hmp' : m = p
      · have hall (x : α) : x = p := by
          by_cases hx : x = p
          · exact hx
          · exact (hxm x hx).trans hmp'
        exact hdisc (FiniteT0.discreteTopology_iff_le_eq.mpr fun a b _ ↦
          (hall a).trans (hall b).symm)
      · refine had (almostDiscreteSpace_iff_isMax.mpr
          ⟨m, fun hmax ↦ hmp' (hmax.eq_of_le hmp), fun x hx y _ ↦ ?_⟩)
        have hxp : x = p := by_contra fun h ↦ hx (hxm x h)
        rw [hxp]
        exact hg y

end UpperBound

end TopologyByExample.FinitePoset
