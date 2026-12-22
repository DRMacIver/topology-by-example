/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CylinderBase

/-!
# A lower-ray strip with selected cylinders intact

As in the strip over βℕ with selected heights removed, delete at most one
point from each vertical column. Here the deletion is restricted to columns
outside the cylinders with active labels. Every compact target projects to
finitely many intact cylinders and finitely many additional columns.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open Cardinal hiding univ
open scoped OnePoint

namespace TopologyByExample.CylinderHeights

/-- Closed rational cuts of which the zeroth needs an obstruction. -/
abbrev Family := {E : ℚ → Closeds Base // Bad (E 0).carrier}

/-- Distinct representatives outside all intact cylinders. -/
theorem existence : ∃ f : Family → Base, Function.Injective f ∧
    ∀ E, f E ∈ (E.val 0).carrier ∧ (f E).1 ∉ active := by
  refine UltraHeights.representatives (fun E : Family ↦
    {z ∈ (E.val 0).carrier | z.1 ∉ active}) fun E ↦ ?_
  refine ((mk_subtype_le _).trans ?_).trans (large_bad (E.val 0).isClosed E.property)
  rw [mk_arrow, mk_eq_aleph0 ℚ, lift_id, lift_id]
  exact (power_le_power_right closeds_bound).trans_eq (by
    rw [← power_mul,
      Cardinal.mul_eq_left aleph0_lt_continuum.le aleph0_lt_continuum.le aleph0_ne_zero])

/-- The chosen column at which to obstruct the family. -/
def point : Family → Base := existence.choose

/-- Recognition of a height by its rational cuts. -/
def Cut (E : Family) (t : ℝ) : Prop := ∀ q : ℚ, point E ∈ (E.val q).carrier ↔ (q : ℝ) ≤ t

/-- The strip with the indicated heights removed. -/
abbrev Space := {p : Base × LowerOpenUnit // ∀ E, p.1 = point E → ¬ Cut E p.2.val.val}

/-- The projection from the strip to its base. -/
def proj (p : Space) : Base := p.val.1

theorem cont : Continuous proj := continuous_fst.comp continuous_subtypeVal

theorem height_cont : Continuous (fun p : Space ↦ p.val.2) :=
  continuous_snd.comp continuous_subtypeVal

/-- Every open interval of heights survives in every column. -/
theorem between (x : Base) {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (h : a < b) :
    ∃ p : Space, proj p = x ∧ a < p.val.2.val.val ∧ p.val.2.val.val < b := by
  obtain ⟨r, hr, hr'⟩ := exists_between h
  obtain ⟨s, hs, hs'⟩ := exists_between hr'
  let m : LowerOpenUnit := ⟨⟨r, ha.trans_lt hr, hr'.trans_le hb⟩⟩
  let n : LowerOpenUnit := ⟨⟨s, ha.trans_lt (hr.trans hs), hs'.trans_le hb⟩⟩
  by_cases he : ∀ E, x = point E → ¬ Cut E r
  · exact ⟨⟨(x, m), he⟩, rfl, hr, hr'⟩
  push Not at he
  obtain ⟨E, rfl, he⟩ := he
  refine ⟨⟨(point E, n), ?_⟩, rfl, hr.trans hs, hs'⟩
  intro D h hd
  obtain rfl := existence.choose_spec.1 h
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hs
  exact hq.not_ge ((he q).mp ((hd q).mpr hq'.le))

instance : Nontrivial Space := by
  have : Nontrivial (Ultrafilter ℕ) := Ultrafilter.pure_injective.nontrivial
  apply Function.Surjective.nontrivial (f := proj)
  intro x
  obtain ⟨p, hp, _⟩ := between x le_rfl le_rfl zero_lt_one
  exact ⟨p, hp⟩

/-- Traces of ambient opens still reflect inclusion. -/
theorem core : CoreCompactSpace Space := by
  have : CoreCompactSpace (Base × LowerOpenUnit) := coreCompactSpace_of_locallyCompactSpace
  apply UltraHeights.core_of_reflects IsEmbedding.subtypeVal
  intro U V hu hv hs
  rintro ⟨x, y⟩ h
  obtain ⟨G, H, _, hh, hx, hy, hg⟩ := isOpen_prod_iff.mp hu x y h
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hh
  obtain ⟨⟨⟨w, z⟩, hz⟩, he, hyz, hza⟩ := between x y.val.property.1.le ha.2 hy
  change w = x at he
  subst x
  have hm : (_, z) ∈ V := hs (a := ⟨(_, z), hz⟩) (hg ⟨hx, hza⟩)
  obtain ⟨P, Q, _, hq, hp, hzq, ht⟩ := isOpen_prod_iff.mp hv _ z hm
  obtain ⟨b, _, rfl⟩ := LowerOpenUnit.isOpen_iff.mp hq
  exact ht ⟨hp, lt_trans hyz hzq⟩

/-- A compact set cannot have infinitely many columns outside the intact cylinders. -/
theorem projection {K : Set Space} (hk : IsCompact K) : ¬Bad (proj '' K) := by
  let D (q : ℚ) := K ∩ {p : Space | (q : ℝ) ≤ p.val.2.val.val}
  have hd (q) : IsCompact (D q) := by
    have he : {p : Space | (q : ℝ) ≤ p.val.2.val.val} =
        ((fun p : Space ↦ p.val.2) ⁻¹' {y : LowerOpenUnit | y.val.val < (q : ℝ)})ᶜ := by
      ext
      simp only [mem_ofPred_eq, preimage_ofPred_eq, mem_compl_iff, not_lt]
    exact hk.inter_right (he ▸ ((LowerOpenUnit.isOpen_lt q).preimage height_cont).isClosed_compl)
  let E (q : ℚ) : Closeds Base := ⟨proj '' D q, ((hd q).image cont).isClosed⟩
  intro hinf
  have hzero : Bad (E 0).carrier := by
    refine Set.Infinite.mono ?_ hinf
    rintro _ ⟨⟨p, hp, rfl⟩, hx⟩
    exact ⟨⟨p, ⟨hp, by exact_mod_cast p.val.2.val.property.1.le⟩, rfl⟩, hx⟩
  let A : Family := ⟨E, hzero⟩
  let x := point A
  obtain ⟨p, hp, hpx⟩ := (show x ∈ proj '' D 0 from (existence.choose_spec.2 A).1)
  let F := K ∩ {p | proj p = x}
  have hf : IsCompact F := hk.inter_right (isClosed_eq cont continuous_const)
  obtain ⟨_, ⟨z, hz, rfl⟩, hmax⟩ := LowerOpenUnit.exists_max_of_isCompact
    (hf.image height_cont) ⟨p.val.2, p, ⟨hp.1, hpx⟩, rfl⟩
  refine z.property A hz.2 fun q ↦ ?_
  change x ∈ proj '' D q ↔ _
  constructor
  · rintro ⟨u, hu, he⟩
    exact le_trans hu.2 (hmax u.val.2 ⟨u, ⟨hu.1, he⟩, rfl⟩)
  exact fun h ↦ ⟨z, ⟨hz.1, h⟩, hz.2⟩

/-- The set of active labels appearing in the projection is finite as well. -/
theorem labels_finite {K : Set Space} (hk : IsCompact K) :
    (Prod.fst '' (proj '' K)).Finite := by
  have h : {z ∈ proj '' K | z.1 ∉ active}.Finite := not_not.mp (projection hk)
  by_contra hn
  have hbd := labels_large ((hk.image cont).image continuous_fst).isClosed hn
  rw [← mk_sdiff_eq_left hn (active_small.trans_lt ((cantor 𝔠).trans_le hbd))] at hbd
  apply (cantor 𝔠).not_ge
  refine hbd.trans ((le_aleph0_iff_set_countable.mpr ((h.image Prod.fst).countable.mono
    ?_)).trans aleph0_le_continuum)
  rintro _ ⟨⟨z, hz, rfl⟩, ha⟩
  exact ⟨z, ⟨hz, ha⟩, rfl⟩

/-- A horizontal slice over an active label at a prescribed height. -/
def cylinder (x : active) (t : LowerOpenUnit) (u : Ultrafilter ℕ) : Space := by
  refine ⟨((x, u), t), fun E h ↦ ?_⟩
  have hm : (point E).1 ∈ active := (congrArg Prod.fst h) ▸ x.property
  exact ((existence.choose_spec.2 E).2 hm).elim

theorem compact_cylinder (x : active) (t : LowerOpenUnit) : IsCompact (range (cylinder x t)) :=
  isCompact_range (((continuous_const.prodMk continuous_id).prodMk continuous_const).subtype_mk _)

end TopologyByExample.CylinderHeights
