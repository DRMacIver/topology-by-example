/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.ChainKeeps

/-!
# The levels of a generic filter for the forcing with finite chains

Let `G` be a generic filter for the forcing with finite chains. The elements of the conditions
in `G` give a set of pairs `(α, i)` of a level and a point.

* `IsLevel.unique`: each level has one point.
* `exists_level`: the levels are unbounded in `ω₁`.
* `IsLevel.ok_nb`: the point of a level meets the requirements of the points of smaller levels.
* `IsLevel.exists_finite`: for a level `δ` there are finitely many points, whose neighbourhoods
  cover all points of levels up to `δ`, such that the points of all levels above `δ` meet the
  requirements of these points.
* `exists_levels`: the set of these pairs belongs to the generic extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel PPointLimit SymmetricSystems ChainSys

variable {M : CTM.{u}} {E : ChainSys M.carrier} {G : Set ZFSet.{u}} {α β δ i j : ZFSet.{u}}

/-- Some condition in `G` has an element of level `α` with the point `i`. -/
@[expose] def IsLevel (E : ChainSys M.carrier) (G : Set ZFSet.{u}) (α i : ZFSet.{u}) : Prop :=
  ∃ p : Finset (Elt E), IsCondition E.system p ∧ ZFSet.pair (codes p) E.param ∈ G ∧
    ∃ a ∈ p, a.carrier ∩ aleph1In M.carrier = α ∧ a.point = i

/-- The levels of elements are compared by the membership relation. -/
theorem lev_lt_iff_mem {a b : Elt E} : E.system.lev a < E.system.lev b ↔
    a.carrier ∩ aleph1In M.carrier ∈ b.carrier ∩ aleph1In M.carrier := by
  refine ⟨fun h ↦ ?_, ZFSet.rank_lt_of_mem⟩
  have ha := a.isModel.height_mem
  have hb := b.isModel.height_mem
  rcases (isOrdinal_aleph1In.mem ha).mem_trichotomous (isOrdinal_aleph1In.mem hb) with h' | h' | h'
  · exact h'
  · exact absurd (congrArg ZFSet.rank h') h.ne
  · exact absurd (ZFSet.rank_lt_of_mem h') h.not_gt

theorem IsLevel.level_mem (h : IsLevel E G α i) : α ∈ aleph1In M.carrier := by
  obtain ⟨-, -, -, a, -, rfl, -⟩ := h
  exact a.isModel.height_mem

theorem IsLevel.point_mem (h : IsLevel E G α i) : i ∈ E.Pt := by
  obtain ⟨-, -, -, a, -, -, rfl⟩ := h
  exact a.point_mem

variable (hG : IsGeneric (chainPoset E) G)

include hG in
/-- Two conditions in the generic filter have a common extension in the filter. -/
theorem exists_common {p p' : Finset (Elt E)} (hp : ZFSet.pair (codes p) E.param ∈ G)
    (hp' : ZFSet.pair (codes p') E.param ∈ G) : ∃ q, IsCondition E.system q ∧
      Below E.system q p ∧ Below E.system q p' := by
  obtain ⟨q, hq, h, h'⟩ := hG.directed hp hp'
  obtain ⟨q, hqc, rfl⟩ := mem_chainPoset.mp (hG.subset hq)
  exact ⟨q, hqc, (chainPoset_le.mp h).2.2, (chainPoset_le.mp h').2.2⟩

include hG in
/-- Each level has one point. -/
theorem IsLevel.unique (h : IsLevel E G α i) (h' : IsLevel E G α j) : i = j := by
  obtain ⟨p, -, hp, a, ha, rfl, rfl⟩ := h
  obtain ⟨p', -, hp', b, hb, he, rfl⟩ := h'
  obtain ⟨q, hq, hqp, hqp'⟩ := exists_common hG hp hp'
  exact (hq.coll a (hqp.subset ha) b (hqp'.subset hb) (congrArg ZFSet.rank he.symm)) ▸ rfl

include hG in
/-- The point of a level meets the requirements of the points of smaller levels. -/
theorem IsLevel.ok_nb (h : IsLevel E G α i) (h' : IsLevel E G β j) (hαβ : α ∈ β) :
    ZFSet.pair (apply E.nb i) j ∈ E.ok := by
  obtain ⟨p, -, hp, a, ha, rfl, rfl⟩ := h
  obtain ⟨p', -, hp', b, hb, rfl, rfl⟩ := h'
  obtain ⟨q, hq, hqp, hqp'⟩ := exists_common hG hp hp'
  have hbq := hqp'.subset hb
  obtain ⟨c, hc, hcb, hac⟩ := hq.up a (hqp.subset ha) b hbq (lev_lt_iff_mem.mpr hαβ)
  obtain rfl : c = b := hq.coll c hc b hbq hcb
  have hn := c.isModel.closed 9 _ hac.2 _ c.isModel.empty_mem
  rw [E.nb_eq _ a.point_mem] at hn
  exact hq.ok c hc _ (apply_mem_codomain E.nb_func a.point_mem) hn

include hG in
/-- For a level `δ` there are finitely many points, whose neighbourhoods cover all points of levels
up to `δ`, such that the points of all levels above `δ` meet the requirements of these points. -/
theorem IsLevel.exists_finite (h : IsLevel E G δ j) : ∃ s : Set ZFSet.{u}, s.Finite ∧
    s.Nonempty ∧ (∀ x ∈ s, x ∈ E.Pt) ∧ ∀ α i, IsLevel E G α i →
      (α ⊆ δ → ∃ x ∈ s, ZFSet.pair i x ∈ E.inn) ∧
        (δ ∈ α → ∀ x ∈ s, ZFSet.pair (apply E.nb x) i ∈ E.ok) := by
  classical
  obtain ⟨p, hpc, hp, d, hd, rfl, rfl⟩ := h
  let A := p.filter fun a ↦ E.system.lev a ≤ E.system.lev d
  have hdA : d ∈ A := Finset.mem_filter.mpr ⟨hd, le_rfl⟩
  refine ⟨Elt.point '' (A : Set (Elt E)), A.finite_toSet.image _, ⟨_, d, hdA, rfl⟩, ?_,
    fun α i hi ↦ ⟨fun hα ↦ ?_, ?_⟩⟩
  · rintro _ ⟨a, -, rfl⟩
    exact a.point_mem
  · obtain ⟨p', -, hp', b, hb, rfl, rfl⟩ := hi
    obtain ⟨q, hq, hqp, hqp'⟩ := exists_common hG hp hp'
    have hbq := hqp'.subset hb
    have hbd : E.system.lev b ≤ E.system.lev d := by
      by_contra! h
      exact ZFSet.mem_irrefl _ (hα (lev_lt_iff_mem.mp h))
    by_cases h : ∃ a ∈ p, E.system.lev a = E.system.lev b
    · obtain ⟨a, ha, he⟩ := h
      have hs := congrArg Elt.point (hq.coll a (hqp.subset ha) b hbq he)
      exact ⟨_, ⟨a, Finset.mem_filter.mpr ⟨ha, he.trans_le hbd⟩, rfl⟩,
        hs ▸ E.inn_refl _ a.point_mem⟩
    · push Not at h
      have hdb := lt_of_le_of_ne hbd (h d hd).symm
      obtain ⟨a, ha, hmin⟩ := (p.filter fun a ↦ E.system.lev b < E.system.lev a).exists_min_image
        E.system.lev ⟨d, Finset.mem_filter.mpr ⟨hd, hdb⟩⟩
      obtain ⟨ha, hba⟩ := Finset.mem_filter.mp ha
      refine ⟨_, ⟨a, Finset.mem_filter.mpr ⟨ha, hmin d (Finset.mem_filter.mpr ⟨hd, hdb⟩)⟩, rfl⟩,
        hqp.inn b hbq h a ha hba (fun a' ha' h' ↦ hmin a' (Finset.mem_filter.mpr ⟨ha', h'⟩))
          a ha le_rfl (E.system.inn_refl a)⟩
  · rintro hα _ ⟨a, ha, rfl⟩
    obtain ⟨ha, had⟩ := Finset.mem_filter.mp ha
    have hla : IsLevel E G _ a.point := ⟨p, hpc, hp, a, ha, rfl, rfl⟩
    refine hla.ok_nb hG hi ?_
    obtain ⟨p', -, -, b, -, rfl, rfl⟩ := hi
    exact lev_lt_iff_mem.mp (had.trans_lt (lev_lt_iff_mem.mpr hα))

include hG in
/-- The levels are unbounded. -/
theorem exists_level (hβ : β ∈ aleph1In M.carrier) : ∃ α i, IsLevel E G α i ∧ β ∈ α := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hβM := trans h1 hβ
  have hcM := E.conds_mem
  have hparM := E.param_mem
  have hhM := E.H_mem
  have hPM := E.Pt_mem
  let D := ZFSet.sep (fun z ↦ ∃ c ∈ E.conds, z = ZFSet.pair c E.param ∧
    ∃ m ∈ E.H, ∃ i ∈ E.Pt, ZFSet.pair m i ∈ c ∧ β ∈ m) (chainPoset E).P
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef) (chainPoset E).P_mem
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D hD fun p hp ↦ by
    obtain ⟨p, hpc, rfl⟩ := mem_chainPoset.mp hp
    obtain ⟨θ, K, hK, hβK, -, N, hN, q, hNq, hq, hqp⟩ := exists_top_model hpc [β] (by simpa)
    exact ⟨_, ZFSet.mem_sep.mpr ⟨mem_chainPoset.mpr ⟨q, hq, rfl⟩, _, codes_mem_conds.mpr hq, rfl,
      N.carrier, N.isModel.mem_H, N.point, N.point_mem, code_mem_codes.mpr hNq,
      hN ▸ ZFSet.mem_inter.mpr ⟨hβK _ (by simp), E.H_trans E.aleph1_mem_H hβ⟩⟩,
        chainPoset_le.mpr ⟨hq, hpc, hqp⟩⟩
  obtain ⟨-, c, hc, rfl, m, hm, i, hi, hmi, hβm⟩ := ZFSet.mem_sep.mp hpD
  obtain ⟨p, hp, rfl⟩ := mem_conds.mp hc
  obtain ⟨a, ha, he⟩ := mem_codes.mp hmi
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨_, _, ⟨p, hp, hpG, a, ha, rfl, rfl⟩, ZFSet.mem_inter.mpr ⟨hβm, hβ⟩⟩

/-- The set of the pairs of a level and its point belongs to the generic extension. -/
theorem exists_levels : ∃ L ∈ (M.extend _ hG).carrier, ∀ α i, ZFSet.pair α i ∈ L ↔
    IsLevel E G α i := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hg : genericSet (chainPoset E) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have h1 := hsub (aleph1In_mem (M := M.carrier))
  have hcM := hsub E.conds_mem
  have hparM := hsub E.param_mem
  have hhM := hsub E.H_mem
  have hPM := hsub E.Pt_mem
  let L := ZFSet.sep (fun z ↦ ∃ α ∈ aleph1In M.carrier, ∃ i ∈ E.Pt,
    z = ZFSet.pair α i ∧ ∃ c ∈ E.conds, ZFSet.pair c E.param ∈ genericSet (chainPoset E) G ∧
      ∃ m ∈ E.H, ZFSet.pair m i ∈ c ∧ (∀ ξ ∈ α, ξ ∈ m) ∧
        ∀ ξ ∈ m, ξ ∈ aleph1In M.carrier → ξ ∈ α)
        (ZFSet.prod (aleph1In M.carrier) E.Pt)
  refine ⟨L, sep_mem_of_definable (by zfdef) (prod_mem h1 hPM), fun α i ↦
    ZFSet.mem_sep.trans ⟨?_, fun h ↦ ?_⟩⟩
  · rintro ⟨-, α, hα, i, -, he, c, hc, hcG, m, -, hmi, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨p, hp, rfl⟩ := mem_conds.mp hc
    obtain ⟨a, ha, he⟩ := mem_codes.mp hmi
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨p, hp, (mem_genericSet hG.subset).mp hcG, a, ha, ZFSet.ext fun ξ ↦ ⟨fun hξ ↦
      h' ξ (ZFSet.mem_inter.mp hξ).1 (ZFSet.mem_inter.mp hξ).2, fun hξ ↦ ZFSet.mem_inter.mpr
        ⟨h ξ hξ, isOrdinal_aleph1In.isTransitive _ hα hξ⟩⟩, rfl⟩
  · refine ⟨ZFSet.pair_mem_prod.mpr ⟨h.level_mem, h.point_mem⟩, α, h.level_mem, i, h.point_mem,
      rfl, ?_⟩
    obtain ⟨p, hp, hpG, a, ha, rfl, rfl⟩ := h
    exact ⟨_, codes_mem_conds.mpr hp, (mem_genericSet hG.subset).mpr hpG, _, a.isModel.mem_H,
      code_mem_codes.mpr ha, fun ξ hξ ↦ (ZFSet.mem_inter.mp hξ).1,
        fun ξ hξ h ↦ ZFSet.mem_inter.mpr ⟨hξ, h⟩⟩

end TopologyByExample.FiniteChains
