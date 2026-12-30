/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.SiteExtension
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.CoreCube.Retraction
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Order.IntermediateValue

/-!
# Obstructions to injective paths with local attachments at marked sites

Every neighbourhood of a row point contains its site. To rule out both
injective path connectedness and its local version it suffices to show that
no injective path joins one such pair. Near the row endpoint the path stays
inside the bare row space, so its feet cannot range over a countable set.

On a part of the base parametrised injectively by a real coordinate, an
excursion from the site and back would have to visit an unmarked intermediate
level twice. The corresponding fibre is still a singleton after the attachments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.CoreCube.SiteExtension

open Space

variable {A : Design} {Y : Type} [TopologicalSpace Y] (L : SiteExtension A Y)

private theorem proj_i (x : Bare A) : L.proj (L.i x) = foot x := congrArg foot (L.left x)

private theorem no_injective_paths (d : A.D)
    (h : ∀ p : Path (L.i (row (d, 0) none)) (L.i (base d.val)), ¬Injective p) :
    ¬InjectivelyPathConnectedSpace Y ∧ ¬LocallyInjectivelyPathConnectedSpace Y := by
  let x : Bare A := row (d, 0) none
  have hne : L.i x ≠ L.i (base d.val) := by
    intro he
    exact nomatch L.emb.injective he
  constructor
  · intro hi
    obtain ⟨p, hp⟩ := hi.exists_injective_path _ _ hne
    exact h p hp
  · intro hi
    obtain ⟨V, hv, hx, _, hp⟩ := hi.exists_open (L.i x) univ isOpen_univ (mem_univ _)
    have hd : L.i (base d.val) ∈ V := ((foot_specializes x).map L.emb.continuous).mem_open hv hx
    obtain ⟨p, hi⟩ := hp.exists_injective_path ⟨_, hx⟩ ⟨_, hd⟩
      (fun e ↦ hne (congrArg Subtype.val e))
    exact h (p.map continuous_subtypeVal) (Subtype.val_injective.comp hi)

private theorem uncountable_at_zero {U : Set I} (hu : U ∈ 𝓝 (0 : I)) :
    ¬U.Countable := by
  obtain ⟨V, hv, hs⟩ := (mem_nhds_subtype _ _ _).mp hu
  obtain ⟨a, b, hab, hV⟩ := mem_nhds_iff_exists_Ioo_subset.mp hv
  have h : Ioo (0 : ℝ) (min b 1) ⊆ Subtype.val '' U := by
    intro t ht
    obtain ⟨htb, ht1⟩ := lt_min_iff.mp ht.2
    exact ⟨⟨t, ht.1.le, ht1.le⟩, hs (hV ⟨hab.1.trans ht.1, htb⟩), rfl⟩
  exact fun hc ↦ (lt_min hab.2 one_pos).not_ge
    (Cardinal.Real.Ioo_countable_iff.mp ((hc.image _).mono h))

private theorem not_injective_of_countably_many_feet (d : A.D)
    (p : Path (L.i (row (d, 0) none)) (L.i (base d.val)))
    {U : Set A.B} (hc : U.Countable) (hu : (L.proj ∘ p) ⁻¹' U ∈ 𝓝 (0 : I)) :
    ¬Injective p := by
  intro hp
  have h0 : p 0 ∈ range L.i := by rw [p.source]; exact mem_range_self _
  have hsmall : (range L.i ∩ L.proj ⁻¹' U).Countable := by
    refine ((hc.image L.sectionMap).union
      (countable_range (fun z : A.Index × Option ℕ ↦ L.i (row z.1 z.2)))).mono ?_
    rintro _ ⟨⟨x, rfl⟩, hx⟩
    rw [mem_preimage, L.proj_i] at hx
    cases x with
    | base b => exact Or.inl ⟨b, hx, rfl⟩
    | row r i => exact Or.inr ⟨(r, i), rfl⟩
    | left s => exact s.elim
    | right t => exact t.elim
  have hv := (L.emb.isOpen_range.preimage p.continuous).mem_nhds h0
  exact uncountable_at_zero (Filter.inter_mem hv hu) (hsmall.preimage hp)

include L in
/-- A site with a countable neighbourhood prevents both forms of injective
path connectedness, independently of the choice of active sites. -/
theorem no_injective_paths_of_countable_nhds (d : A.D)
    {U : Set A.B} (hc : U.Countable) (hu : U ∈ 𝓝 d.val) :
    ¬InjectivelyPathConnectedSpace Y ∧ ¬LocallyInjectivelyPathConnectedSpace Y := by
  refine L.no_injective_paths d fun p ↦ L.not_injective_of_countably_many_feet d p hc ?_
  exact (L.continuous_proj.comp p.continuous).continuousAt.preimage_mem_nhds
    (by rw [comp_apply, p.source, L.proj_i]; exact hu)

private theorem between_off_countable {a b : ℝ} (hab : a < b) {D : Set ℝ} (hD : D.Countable) :
    ∃ t ∈ Ioo a b, t ∉ D := by
  by_contra! h
  exact hab.not_ge (Cardinal.Real.Ioo_countable_iff.mp (hD.mono h))

private theorem outside_marks {τ : A.B → ℝ} {a : ℝ} (ha : a ∉ τ '' A.D)
    {y : Y} (hy : τ (L.proj y) = a) : y = L.sectionMap (L.proj y) := by
  have hn : L.proj y ∉ A.D := fun h ↦ ha ⟨_, h, hy⟩
  have hi : y ∈ range L.i := by
    by_contra h
    obtain ⟨d, _, hd⟩ := L.over y h
    apply hn
    rw [proj, comp_apply, hd]
    exact d.property
  obtain ⟨x, rfl⟩ := hi
  rw [L.proj_i] at hn ⊢
  exact congrArg L.i (foot_unique hn rfl)

private theorem no_excursion (τ : A.B → ℝ) (hτ : Continuous τ) (d : A.D)
    {c : ℝ} (hd : c < τ d.val) (hi : InjOn τ (τ ⁻¹' Ioi c))
    (p : Path (L.i (row (d, 0) none)) (L.i (base d.val))) (hp : Injective p) (t : I) :
    τ (L.proj (p t)) = τ d.val := by
  let g := τ ∘ L.proj ∘ p
  have hg : Continuous g := hτ.comp (L.continuous_proj.comp p.continuous)
  have h0 : g 0 = τ d.val := by
    unfold g
    rw [comp_apply, comp_apply, p.source, L.proj_i]
    rfl
  have h1 : g 1 = τ d.val := by
    unfold g
    rw [comp_apply, comp_apply, p.target, L.proj_i]
    rfl
  by_contra hn
  obtain ⟨u, hu, hc, hut, huD⟩ :
      ∃ u ∈ uIcc (τ d.val) (g t), c < u ∧ u ≠ g t ∧ u ∉ τ '' A.D := by
    rcases lt_or_gt_of_ne (show g t ≠ τ d.val from hn) with h | h
    · obtain ⟨u, ⟨hu, hb⟩, hD⟩ :=
        between_off_countable (max_lt hd h) (A.count.image τ)
      obtain ⟨hc, ht⟩ := max_lt_iff.mp hu
      exact ⟨u, mem_uIcc.mpr (.inr ⟨ht.le, hb.le⟩), hc, ht.ne', hD⟩
    · obtain ⟨u, ⟨hu, hb⟩, hD⟩ := between_off_countable h (A.count.image τ)
      exact ⟨u, mem_uIcc.mpr (.inl ⟨hu.le, hb.le⟩), hd.trans hu, hb.ne, hD⟩
  obtain ⟨a, ha, hga⟩ := intermediate_value_uIcc (a := 0) (b := t) hg.continuousOn
    (show u ∈ uIcc (g 0) (g t) by rwa [h0])
  obtain ⟨b, hb, hgb⟩ := intermediate_value_uIcc (a := t) (b := 1) hg.continuousOn
    (show u ∈ uIcc (g t) (g 1) by rwa [h1, uIcc_comm])
  have he : L.proj (p a) = L.proj (p b) :=
    hi (show c < g a from hc.trans_eq hga.symm)
      (show c < g b from hc.trans_eq hgb.symm) (hga.trans hgb.symm)
  have hab : a = b := hp ((L.outside_marks huD hga).trans
    ((congrArg L.sectionMap he).trans (L.outside_marks huD hgb).symm))
  rw [uIcc_of_le (show 0 ≤ t from bot_le)] at ha
  rw [uIcc_of_le (show t ≤ 1 from le_top)] at hb
  exact hut (hga.symm.trans (congrArg g (le_antisymm ha.2 (hab ▸ hb.1))))

include L in
/-- A site in a region parametrised injectively by one real coordinate
above a threshold prevents both forms of injective path connectedness. -/
theorem no_injective_paths_of_whisker (τ : A.B → ℝ) (hτ : Continuous τ) (d : A.D)
    {c : ℝ} (hd : c < τ d.val) (hi : InjOn τ (τ ⁻¹' Ioi c)) :
    ¬InjectivelyPathConnectedSpace Y ∧ ¬LocallyInjectivelyPathConnectedSpace Y := by
  refine L.no_injective_paths d fun p hp ↦ L.not_injective_of_countably_many_feet d p
    (countable_singleton d.val) (Filter.univ_mem' fun t ↦ ?_) hp
  have he := L.no_excursion τ hτ d hd hi p hp t
  exact hi (hd.trans_eq he.symm) hd he

end TopologyByExample.CoreCube.SiteExtension
