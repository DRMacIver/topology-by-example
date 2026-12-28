/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalLimits
public import TopologyByExample.Theorems.GDeltaLindelof
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
public import TopologyByExample.Theorems.RegularDiagonal
public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Spaces.OmegaOne

/-!
# Small diagonals and traces of neighbourhoods

An injection from a space with at most ℵ₁ open sets into a space with small diagonal
and Lindelöf Gδ modification can be continuous only if the domain is countable.
In particular CH precludes Cantor copies, without separation assumptions.
A Lindelöf Hausdorff space of size at most ℵ₁ with a small diagonal has countable
closed pseudocharacter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X]

private theorem mk_ord : #OmegaOne = ℵ₁ := by
  change #(ω₁ : Ordinal.{0}).ToType = ℵ₁
  rw [mk_toType, Ordinal.card_omega]

/-- An unbounded choice of indices cannot make an injection of ω₁ converge
outside countable exceptions. -/
private theorem not_tendsto (h : SmallDiagonal X) {f : OmegaOne → X}
    (hi : Injective f) {g : OmegaOne → OmegaOne} (hg : ∀ a, a < g a) {x : X}
    (ht : Tendsto (f ∘ g) cocountable (𝓝 x)) : False := by
  have small := h.countable_range_of_tendsto ht
  have hsub : range g ⊆ f ⁻¹' range (f ∘ g) := by
    rintro _ ⟨a, rfl⟩
    exact ⟨a, rfl⟩
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable ((small.preimage hi).mono hsub)
  exact (hg a).not_ge (ha (mem_range_self a))

private theorem small_trace (h : SmallDiagonal X) {Y : Type} [TopologicalSpace Y]
    {f : Y → X} (hc : Continuous f) (hi : Injective f)
    (le : #{U : Set Y | IsOpen U} ≤ ℵ₁) (e : OmegaOne ↪ Y) (x : X) :
    ∃ G : Set X, IsGδ G ∧ x ∈ G ∧ ((f ∘ e) ⁻¹' G).Countable := by
  classical
  let T := {V : Set Y | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ f ⁻¹' U = V}
  have ht : T ⊆ {U : Set Y | IsOpen U} := by
    rintro _ ⟨U, ho, -, rfl⟩
    exact ho.preimage hc
  obtain ⟨idx⟩ := (Cardinal.le_def T OmegaOne).mp
    ((mk_le_mk_of_subset ht).trans (le.trans_eq mk_ord.symm))
  choose U ho hx he using fun V : T ↦ V.property
  let past (a : OmegaOne) := idx ⁻¹' Iio a
  let W (a : OmegaOne) := ⋂ V ∈ past a, U V
  have hw (a : OmegaOne) : IsGδ (W a) :=
    .biInter_of_isOpen ((OmegaOne.countable_Iio a).preimage idx.injective) (fun _ _ ↦ ho _)
  by_contra bad
  have fresh (a : OmegaOne) : ∃ b > a, f (e b) ∈ W a := by
    by_contra! no
    refine bad ⟨W a, hw a, mem_iInter₂.mpr fun V _ ↦ hx V, (OmegaOne.countable_Iic a).mono ?_⟩
    exact fun b hb ↦ le_of_not_gt fun hba ↦ no b hba hb
  choose g hg hg' using fresh
  refine h.not_tendsto (hi.comp e.injective) hg ((nhds_basis_opens x).tendsto_right_iff.mpr ?_)
  rintro V ⟨hxV, hv⟩
  let t : T := ⟨f ⁻¹' V, V, hv, hxV, rfl⟩
  refine mem_cocountable.mpr ((OmegaOne.countable_Iic (idx t)).mono fun a ha ↦ ?_)
  change a ≤ idx t
  refine le_of_not_gt fun hlt ↦ ha ?_
  have hmem : e (g a) ∈ f ⁻¹' U t := mem_iInter₂.mp (hg' a) t hlt
  rw [he t] at hmem
  exact hmem

/-- A continuous injection into a space with a small diagonal and Lindelöf Gδ modification
has countable domain if that domain has at most ℵ₁ open sets. -/
theorem countable_of_few_opens (h : SmallDiagonal X) (hl : LindelofGDeltaModification X)
    {Y : Type} [TopologicalSpace Y] {f : Y → X} (hc : Continuous f) (hi : Injective f)
    (le : #{U : Set Y | IsOpen U} ≤ ℵ₁) : Countable Y := by
  by_contra hn
  have : Uncountable Y := not_countable_iff.mp hn
  obtain ⟨e⟩ := (Cardinal.le_def OmegaOne Y).mp (mk_ord.le.trans
    (aleph_one_le_iff.mpr (aleph0_lt_mk_iff.mpr this)))
  choose G ho hx hsmall using h.small_trace hc hi le e
  have hcover : ⋃₀ range G = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self x, hx x⟩
  obtain ⟨C, hC, hcount, he⟩ := LindelofGDeltaModification.iff_covers.mp hl (range G)
    (forall_mem_range.mpr ho) hcover
  have H (V : Set X) (hv : V ∈ C) : ((f ∘ e) ⁻¹' V).Countable := by
    obtain ⟨x, rfl⟩ := hC hv
    exact hsmall x
  refine not_countable (α := OmegaOne) (countable_univ_iff.mp ((hcount.biUnion H).mono ?_))
  intro a _
  obtain ⟨V, hv, ha⟩ := mem_sUnion.mp (show f (e a) ∈ ⋃₀ C by rw [he]; trivial)
  exact mem_iUnion₂.mpr ⟨V, hv, ha⟩

/-- Under CH a small diagonal and Lindelöf Gδ modification exclude Cantor copies. -/
theorem no_cantor_of_lindelofGDelta (ch : continuum.{0} = ℵ₁) (h : SmallDiagonal X)
    (hl : LindelofGDeltaModification X) : ¬ContainsCantorSet X := by
  rintro ⟨f, hf⟩
  have : CountableNetwork (ℕ → Bool) := by
    refine ⟨⟨countableBasis _, countable_countableBasis _, fun _ _ ho hy ↦ ?_⟩⟩
    exact (isBasis_countableBasis _).exists_subset_of_mem_open hy ho
  have e : #(ℕ → Bool) = 𝔠 := by simp
  have : Countable (ℕ → Bool) := h.countable_of_few_opens hl hf.continuous hf.injective
    (CountableNetwork.mk_isOpen_le_continuum.trans_eq ch)
  exact aleph0_lt_continuum.not_ge (e.ge.trans mk_le_aleph0)

universe u

variable {Z : Type u} [TopologicalSpace Z] [LindelofSpace Z] [T2Space Z]

/-- Lindelöfness and the size bound allow us to find countably many neighbourhoods
whose closures isolate a given point. -/
theorem countableClosedPseudocharacter (h : SmallDiagonal Z) (le : #Z ≤ ℵ₁) :
    CountableClosedPseudocharacter Z := by
  classical
  intro x
  let Y := {y : Z // x ≠ y}
  obtain ⟨j⟩ : Nonempty (Y ↪ OmegaOne) := lift_mk_le'.mp (by
    rw [lift_uzero, mk_ord, lift_aleph, Ordinal.lift_one]
    exact (mk_subtype_le _).trans le)
  choose U V hu hv hx hy hd using fun y : Y ↦ t2_separation y.property
  have dis (y : Y) : Disjoint (closure (U y)) (V y) := (hd y).closure_left (hv y)
  by_contra bad
  have pick (a : OmegaOne) : ∃ y : Y, ∀ t : Y, j t < a → y.val ∈ closure (U t) := by
    by_contra! no
    refine bad ⟨U '' (j ⁻¹' Iio a),
      ((OmegaOne.countable_Iio a).preimage j.injective).image _,
      forall_mem_image.mpr fun t _ ↦ ⟨hu t, singleton_subset_iff.mpr (hx t)⟩,
      Subset.antisymm ?_ (singleton_subset_iff.mpr ?_)⟩
    · intro y hm
      change y = x
      by_contra hn
      obtain ⟨t, ht, hn'⟩ := no ⟨y, Ne.symm hn⟩
      exact hn' (mem_iInter₂.mp hm _ (mem_image_of_mem U ht))
    · refine mem_iInter₂.mpr ?_
      rintro _ ⟨t, -, rfl⟩
      exact subset_closure (hx t)
  choose z hz using pick
  have ht : Tendsto (Subtype.val ∘ z) cocountable (𝓝 x) := by
    refine (nhds_basis_opens x).tendsto_right_iff.mpr ?_
    rintro W ⟨hxW, hw⟩
    have hc : Wᶜ ⊆ ⋃ y : Y, V y := by
      intro y hn
      exact mem_iUnion.mpr ⟨⟨y, ne_of_mem_of_not_mem hxW hn⟩, hy _⟩
    obtain ⟨C, hC, hsub⟩ := hw.isClosed_compl.isLindelof.elim_countable_subcover V hv hc
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hC.image j)
    refine mem_cocountable.mpr ((OmegaOne.countable_Iic a).mono fun b hb ↦ ?_)
    obtain ⟨t, ht, hm⟩ := mem_iUnion₂.mp (hsub hb)
    change b ≤ a
    refine le_of_not_gt fun hlt ↦ Set.disjoint_left.mp (dis t) ?_ hm
    exact hz b t ((ha (mem_image_of_mem j ht)).trans_lt hlt)
  have hr : (range z).Countable :=
    ((h.countable_range_of_tendsto ht).preimage Subtype.val_injective).mono (by
      rintro _ ⟨a, rfl⟩
      exact mem_range_self (f := Subtype.val ∘ z) a)
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hr.image j)
  obtain ⟨b, hb⟩ := exists_gt a
  exact Set.disjoint_left.mp (dis (z b))
    (hz b _ ((ha (mem_image_of_mem j (mem_range_self b))).trans_lt hb)) (hy _)

/-- The cardinality ℵ₁ case. -/
theorem closed_of_aleph_one (h : SmallDiagonal Z) (he : #Z = ℵ₁) :
    CountableClosedPseudocharacter Z :=
  h.countableClosedPseudocharacter he.le

/-- Under CH the same conclusion holds up to the continuum. -/
theorem closed_of_ch (ch : continuum.{0} = ℵ₁) (h : SmallDiagonal Z) (le : #Z ≤ 𝔠) :
    CountableClosedPseudocharacter Z := by
  have hch := congrArg Cardinal.lift.{u} ch
  rw [lift_continuum, lift_aleph, Ordinal.lift_one] at hch
  exact h.countableClosedPseudocharacter (le.trans_eq hch)

end TopologyByExample.SmallDiagonal
