/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace

/-!
# A first-countable space with only countable submetrizable subspaces

In a compact Suslin interval take a left-separated sequence of length
ω₁. In any submetrizable part of the sequence we can mark countably many
points so that between the first and last of any three points lies a mark.
Indeed a coarser metric topology is second countable, and each basic open
set splits into countably many relatively convex pieces.

Every point beyond the indices of the marks has a convex neighbourhood
missing them, so these neighbourhoods meet the part in at most two points
each. Hereditary Lindelöfness forces the whole part to be countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.SuslinPart

open SuslinLine SuslinProductCone

variable {X : Type} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    {Y : Type} [t : TopologicalSpace Y]

private theorem marks [HereditarilyLindelofSpace Y] {e : Y → X} (he : IsEmbedding e)
    (h : SubmetrizableSpace Y) :
    ∃ D : Set Y, D.Countable ∧ ∀ a b c : Y, e a < e b → e b < e c →
      ∃ d ∈ D, e d ∈ Ioo (e a) (e c) := by
  have base : ∃ B : Set (Set Y), B.Countable ∧ (∀ U ∈ B, IsOpen U) ∧
      ∀ a b c : Y, a ≠ b → b ≠ c → ∃ U ∈ B, b ∈ U ∧ a ∉ U ∧ c ∉ U := by
    obtain ⟨τ, ht, hm⟩ := h.exists_metrizable_le
    have := @LindelofSpace.of_continuous_surjective Y Y t τ id _
      (continuous_id_of_le ht) surjective_id
    let : TopologicalSpace Y := τ
    obtain ⟨B, hb, -, hB⟩ := exists_countable_basis Y
    refine ⟨B, hb, fun U hu ↦ ht _ (hB.isOpen hu), fun a b c hab hbc ↦ ?_⟩
    obtain ⟨U, hu, hx, hs⟩ := hB.mem_nhds_iff.mp
      ((isOpen_compl_singleton (X := Y) (x := a)).inter
        (isOpen_compl_singleton (x := c)) |>.mem_nhds ⟨hab.symm, hbc⟩)
    exact ⟨U, hu, hx, fun ha ↦ (hs ha).1 rfl, fun hc ↦ (hs hc).2 rfl⟩
  obtain ⟨B, hb, ho, hB⟩ := base
  have sample (U : B) : ∃ D : Set Y, D.Countable ∧
      ∀ a b c : Y, e a < e b → e b < e c → b ∈ U.val → a ∉ U.val → c ∉ U.val →
      ∃ d ∈ D, e d ∈ Ioo (e a) (e c) := by
    obtain ⟨O, hO, hU⟩ := he.isOpen_iff.mp (ho _ U.property)
    have hm (y : Y) : e y ∈ O ↔ y ∈ U.val := by change y ∈ e ⁻¹' O ↔ _; rw [hU]
    choose V hv hx hs using fun y : U.val ↦
      isTopologicalBasis_isOpen_ordConnected.exists_subset_of_mem_open
        ((hm y).mpr y.property) hO
    obtain ⟨s, hc, hcov⟩ := (HereditarilyLindelofSpace.isLindelof U.val).elim_countable_subcover
      (fun y ↦ e ⁻¹' V y) (fun y ↦ (hv y).1.preimage he.continuous)
      (fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hx _⟩)
    refine ⟨Subtype.val '' s, hc.image _, fun a b c hab hbc hbu hau hcu ↦ ?_⟩
    obtain ⟨d, hd, hbd⟩ := mem_iUnion₂.mp (hcov hbu)
    refine ⟨d.val, mem_image_of_mem _ hd, lt_of_not_ge fun hda ↦ ?_, lt_of_not_ge fun hcd ↦ ?_⟩
    · exact hau ((hm _).mp (hs d ((hv d).2.out (hx d) hbd ⟨hda, hab.le⟩)))
    · exact hcu ((hm _).mp (hs d ((hv d).2.out hbd (hx d) ⟨hbc.le, hcd⟩)))
  choose D hd hD using sample
  have := hb.to_subtype
  refine ⟨⋃ U, D U, countable_iUnion hd, fun a b c hab hbc ↦ ?_⟩
  obtain ⟨U, hu, hbu, hau, hcu⟩ := hB a b c (ne_of_apply_ne e hab.ne) (ne_of_apply_ne e hbc.ne)
  obtain ⟨d, hm, hdc⟩ := hD ⟨U, hu⟩ a b c hab hbc hbu hau hcu
  exact ⟨d, mem_iUnion.mpr ⟨_, hm⟩, hdc⟩

private theorem small [HereditarilyLindelofSpace Y] {e : Y → X} (he : IsEmbedding e)
    (h : SubmetrizableSpace Y) (x : OmegaOne → X)
    (hx : ∀ α, x α ∉ closure (x '' Iio α)) (he' : ∀ y, e y ∈ range x) : Countable Y := by
  obtain ⟨D, hd, hD⟩ := marks he h
  choose g hg using he'
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (hd.image g)
  let T := {y | γ < g y}
  have ht : T.Countable := by
    by_contra hn
    obtain ⟨y, hy, hy'⟩ := Szentmiklossy.exists_mem_forall_nhds_uncountable hn
    have hyn : e y ∈ (closure (x '' Iio (g y)))ᶜ := by rw [← hg]; exact hx _
    obtain ⟨V, hv, hyV, hs⟩ :=
      isTopologicalBasis_isOpen_ordConnected.exists_subset_of_mem_open hyn
        isClosed_closure.isOpen_compl
    have no (a b c : Y) (ha : e a ∈ V) (hc : e c ∈ V) (hab : e a < e b)
        (hbc : e b < e c) : False := by
      obtain ⟨d, hm, hdc⟩ := hD _ _ _ hab hbc
      apply hs (hv.2.out ha hc (Ioo_subset_Icc_self hdc))
      exact subset_closure ⟨g d, lt_of_le_of_lt (hγ (mem_image_of_mem _ hm)) hy, hg d⟩
    have hu : ¬ (e ⁻¹' V).Countable := fun hu ↦
      hy' _ ((hv.1.preimage he.continuous).mem_nhds hyV) (hu.mono inter_subset_left)
    have two (a b : Y) (ha : e a ∈ V) (hb : e b ∈ V) (hab : e a < e b) : False := by
      apply hu
      refine ((countable_singleton b).insert a).mono fun c hc ↦ ?_
      rcases lt_trichotomy (e c) (e a) with hca | hca | hac
      · exact (no c a b hc hb hca hab).elim
      · exact Or.inl (he.injective hca)
      rcases lt_trichotomy (e c) (e b) with hcb | hcb | hbc
      · exact (no a c b ha hb hac hcb).elim
      · exact Or.inr (he.injective hcb)
      exact (no a b c ha hc hab hbc).elim
    apply hu
    refine (countable_singleton y).mono fun a ha ↦ he.injective ?_
    exact le_antisymm (le_of_not_gt (two y a hyV ha)) (le_of_not_gt (two a y ha hyV))
  have hi : Injective g := fun a b hab ↦ he.injective (by rw [← hg a, ← hg b, hab])
  have hc := ht.union ((OmegaOne.countable_Iic γ).preimage hi)
  exact countable_univ_iff.mp (hc.mono fun a _ ↦ (lt_or_ge γ (g a)))

/-- A Suslin tree rules out the implication of TBE-OP-2112. -/
public theorem of_tree (h : ExistsBinarySouslinTree) :
    ¬ Opit1SetTheoretic.GruenhageFirstCountableCometrizableSubspace := by
  intro H
  have : HereditarilyLindelofSpace (Interval h) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  obtain ⟨x, hx⟩ := Szentmiklossy.exists_leftSeparated (interval_not_separable h)
  have hi : Injective x := by
    intro a b he
    rcases lt_trichotomy a b with hab | hab | hba
    · exact (hx b (subset_closure ⟨a, hab, he⟩)).elim
    · exact hab
    exact (hx a (subset_closure ⟨b, hba, he.symm⟩)).elim
  have hu : ¬ Countable (range x) := by
    intro hc
    have := Injective.countable (f := rangeFactorization x)
      (fun a b he ↦ hi (congrArg Subtype.val he))
    exact not_bddAbove_univ (α := OmegaOne) (OmegaOne.bddAbove_of_countable countable_univ)
  obtain ⟨Y, hy⟩ := H (range x) hu inferInstance inferInstance inferInstance
  have hY : SubmetrizableSpace Y ∧ ¬ Y.Countable := by
    let τ : TopologicalSpace Y := inferInstance
    obtain ⟨tm, hm, ht, _, hY⟩ := hy
    exact ⟨@SubmetrizableSpace.mk Y τ ⟨tm, ht, hm⟩, hY⟩
  exact hY.2 (small (e := fun y : Y ↦ y.val.val)
    (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal) hY.1 x hx (fun y ↦ y.val.property))

end TopologyByExample.OpenProblems.Resolved.SuslinPart
