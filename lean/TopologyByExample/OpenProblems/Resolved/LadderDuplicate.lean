/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.LadderBranches
import all TopologyByExample.OpenProblems.Resolved.LadderBranches
import TopologyByExample.Operators.DuplicateTransfers

/-!
# A normal space of size `ℵ₁` with a point-countable base that is not perfect

Let `X` be the space of the module on ladder branches: its points are the nonzero countable limit
ordinals, it has a point-countable base, and every assignment of neighbourhoods is refined by a
partition into open sets. The Alexandroff duplicate `Y` of `X` inherits a point-countable base
and the refinement by open partitions, so it is a paracompact Hausdorff space of cardinality
`ℵ₁`. If the closed set `X × {0}` were a `G_δ` set in `Y`, then `X` would be a countable union of
closed discrete sets. This contradicts the fact that, for each cover of `X` by countably many
sets and each assignment of neighbourhoods, one of the sets contains two points, the later one
in the neighbourhood of the earlier one.

This answers G. M. Reed's question on normal non-perfect spaces of cardinality `ℵ₁` with a
point-countable base.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Order Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LadderDuplicate

open LadderBranches AlexandroffDuplicate

/-- Neighbourhoods of an inner point of the duplicate of a `T₁` space. -/
theorem exists_open {X : Type} [TopologicalSpace X] [T1Space X]
    {W : Set (AlexandroffDuplicate X)} (hw : IsOpen W) {x : X} (hx : inner x ∈ W) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ fst ⁻¹' V \ {outer x} ⊆ W := by
  change GenerateOpen (generators X) W at hw
  induction hw with
  | basic W h =>
    rcases h with (⟨U, hu, rfl⟩ | ⟨y, rfl⟩) | ⟨y, rfl⟩
    · exact ⟨U, hu, hx, sdiff_subset⟩
    · exact (inner_ne_outer x y hx).elim
    · by_cases h : x = y
      · subst h
        exact ⟨univ, isOpen_univ, trivial, fun _ h ↦ h.2⟩
      · refine ⟨{y}ᶜ, isOpen_compl_singleton, h, fun p hp he ↦ hp.1 ?_⟩
        exact congrArg fst (show p = outer y from he)
  | univ => exact ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  | inter A B _ _ ha hb =>
    obtain ⟨U, hu, hxu, huA⟩ := ha hx.1
    obtain ⟨V, hv, hxv, hvB⟩ := hb hx.2
    exact ⟨U ∩ V, hu.inter hv, ⟨hxu, hxv⟩, fun p hp ↦
      ⟨huA ⟨hp.1.1, hp.2⟩, hvB ⟨hp.1.2, hp.2⟩⟩⟩
  | sUnion S _ ih =>
    obtain ⟨W, hw, hx⟩ := hx
    obtain ⟨U, hu, hxu, h⟩ := ih W hw hx
    exact ⟨U, hu, hxu, h.trans (subset_sUnion_of_mem hw)⟩

/-- The duplicate. -/
abbrev Y : Type := AlexandroffDuplicate Point

instance : ParacompactSpace Y := by
  classical
  refine paracompact_of_partition fun U hU ↦ ?_
  choose V hV hxV hVU using fun x : Point ↦ exists_open (hU (inner x)).1 (hU (inner x)).2
  obtain ⟨T, q, hq, hqV⟩ := exists_partition V fun x ↦ ⟨hV x, hxV x⟩
  -- One point is chosen for each member of the partition.
  have hrep (t : T) : ∃ z, ∀ a, q a = t → q ⁻¹' {t} ⊆ V z := by
    by_cases h : ∃ a, q a = t
    · obtain ⟨a, rfl⟩ := h
      obtain ⟨z, hz⟩ := hqV a
      exact ⟨z, fun _ _ ↦ hz⟩
    · exact ⟨⟨(big_univ.unbounded ⊥).choose.stage, (big_univ.unbounded ⊥).choose.limit⟩,
        fun a ha ↦ absurd ⟨a, ha⟩ h⟩
  choose z hz using hrep
  let q' (y : Y) : T ⊕ Point := if y = outer (z (q (fst y))) then .inr (fst y) else .inl (q (fst y))
  refine ⟨T ⊕ Point, q', (IsLocallyConstant.iff_eventually_eq _).mpr fun y ↦ ?_, fun y ↦ ?_⟩
  · refine AlexandroffDuplicate.induction (fun x ↦ ?_) (fun x ↦ ?_) y
    · have h₁ : ∀ᶠ y in 𝓝 (inner x), q (fst y) = q x :=
        (isOpen_fst_preimage (hq {q x})).mem_nhds rfl
      have h₂ : ∀ᶠ y in 𝓝 (inner x), y ≠ outer (z (q x)) :=
        (isOpen_compl_singleton_outer _).mem_nhds (inner_ne_outer _ _)
      filter_upwards [h₁, h₂] with y hy hy'
      have e₁ : q' y = .inl (q (fst y)) := ite_eq_right (by rwa [hy])
      have e₂ : q' (inner x) = .inl (q x) := ite_eq_right (inner_ne_outer _ _)
      rw [e₁, e₂, hy]
    · filter_upwards [(isOpen_singleton_outer x).mem_nhds rfl] with y hy
      rw [show y = outer x from hy]
  · by_cases h : y = outer (z (q (fst y)))
    · refine ⟨y, fun y' hy' ↦ ?_⟩
      have e₁ : q' y = .inr (fst y) := ite_eq_left h
      have e₂ : q' y' = .inr (fst y) := (show q' y' = q' y from hy').trans e₁
      by_cases h' : y' = outer (z (q (fst y')))
      · have e₃ : q' y' = .inr (fst y') := ite_eq_left h'
        have e₄ : fst y' = fst y := Sum.inr_injective (e₃.symm.trans e₂)
        rw [e₄, ← h] at h'
        exact h' ▸ (hU y).2
      · have e₃ : q' y' = .inl (q (fst y')) := ite_eq_right h'
        exact absurd (e₃.symm.trans e₂) Sum.inl_ne_inr
    · refine ⟨inner (z (q (fst y))), fun y' hy' ↦ ?_⟩
      have e₁ : q' y = .inl (q (fst y)) := ite_eq_right h
      have e₂ : q' y' = .inl (q (fst y)) := (show q' y' = q' y from hy').trans e₁
      by_cases h' : y' = outer (z (q (fst y')))
      · have e₃ : q' y' = .inr (fst y') := ite_eq_left h'
        exact absurd (e₂.symm.trans e₃) Sum.inl_ne_inr
      · have e₃ : q' y' = .inl (q (fst y')) := ite_eq_right h'
        have e₄ : q (fst y') = q (fst y) := Sum.inl_injective (e₃.symm.trans e₂)
        rw [e₄] at h'
        exact hVU _ ⟨hz _ (fst y) rfl e₄, h'⟩

instance : T2Space Y := t2Space_iff.mpr inferInstance

theorem hasPointCountableBase : HasPointCountableBase Y := by
  refine ⟨range (fun x : Point ↦ ({outer x} : Set Y)) ∪
    range fun p : Point × ℕ ↦ (fst ⁻¹' nb p.1 p.2 \ {outer p.1} : Set Y), ?_, fun y ↦ ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun y U hy hU ↦ ?_
    · rintro _ (⟨x, rfl⟩ | ⟨p, rfl⟩)
      · exact isOpen_singleton_outer x
      · exact (isOpen_fst_preimage (isOpen_nb _ _)).sdiff (isClopen_singleton_outer _).1
    · revert hy
      refine AlexandroffDuplicate.induction (fun x hx ↦ ?_) (fun x hx ↦ ?_) y
      · obtain ⟨V, hV, hxV, h⟩ := exists_open hU hx
        obtain ⟨n, hn⟩ := isOpen_iff.mp hV x hxV
        exact ⟨_, .inr ⟨(x, n), rfl⟩, ⟨mem_nb x n, inner_ne_outer _ _⟩, fun y hy ↦
          h ⟨hn hy.1, hy.2⟩⟩
      · exact ⟨_, .inl ⟨x, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
  · have hc : {a : Point | a.stage ≤ (fst y).stage}.Countable :=
      (OmegaOne.countable_Iic _).preimage stage_injective
    refine ((countable_singleton ({y} : Set Y)).union ((hc.prod countable_univ).image
      fun p : Point × ℕ ↦ (fst ⁻¹' nb p.1 p.2 \ {outer p.1} : Set Y))).mono ?_
    rintro _ ⟨⟨x, rfl⟩ | ⟨⟨a, n⟩, rfl⟩, hy⟩
    · exact .inl (by rw [show y = outer x from hy]; rfl)
    · exact .inr ⟨(a, n), ⟨stage_le hy.1.2, trivial⟩, rfl⟩

theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

theorem mk_point : #Point = ℵ₁ := by
  refine le_antisymm ((mk_le_of_injective stage_injective).trans mk_omegaOne.le) ?_
  rw [← succ_aleph0, succ_le_iff, aleph0_lt_mk_iff, ← not_countable_iff]
  intro h
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range Point.stage)
  obtain ⟨a, -, ha⟩ := big_univ.unbounded b
  exact ha.not_ge (hb (mem_range_self a))

theorem mk_duplicate : #Y = ℵ₁ := by
  change #(Point × Bool) = _
  rw [mk_prod, mk_point, lift_id, mk_bool, lift_ofNat]
  exact mul_eq_left aleph0_lt_aleph_one.le
    ((ofNat_lt_aleph0 (n := 2)).le.trans aleph0_lt_aleph_one.le) two_ne_zero

theorem not_isGδ : ¬IsGδ (range (inner : Point → Y)) := by
  intro h
  obtain ⟨f, hf, he⟩ := isGδ_iff_eq_iInter_nat.mp h
  have hex (a : Point) : ∃ n, outer a ∉ f n := by
    by_contra! h
    obtain ⟨b, hb⟩ := he.ge (mem_iInter.mpr h)
    exact inner_ne_outer _ _ hb
  choose r hr using hex
  choose V hV hxV hVU using fun a : Point ↦ exists_open (hf (r a))
    (mem_iInter.mp (he.le (mem_range_self a)) (r a))
  obtain ⟨n, a, ha, b, hb, hab, h⟩ := exists_pair (F := fun n ↦ {a | r a = n})
    (eq_univ_of_forall fun a ↦ mem_iUnion.mpr ⟨r a, rfl⟩) V fun a ↦ ⟨hV a, hxV a⟩
  have := hVU a (show outer b ∈ fst ⁻¹' V a \ {outer a} from
    ⟨h, fun h ↦ hab.ne' (congrArg Point.stage (outer_inj.mp h))⟩)
  rw [show r a = n from ha, ← show r b = n from hb] at this
  exact hr b this

/-- In ZFC there is a normal space of cardinality `ℵ₁` with a point-countable base in which some
closed set is not a `G_δ` set. -/
public theorem op3718 : PearlTopologyProceedings1.PearlD21NormalSizeAlephOnePcbNonPerfectZfc := by
  refine ⟨Y, inferInstance, inferInstance, inferInstance, mk_duplicate, hasPointCountableBase,
    fun h ↦ not_isGδ (h _ ?_)⟩
  have : range (inner : Point → Y) = (⋃ a : Point, {outer a})ᶜ := by
    ext y
    refine AlexandroffDuplicate.induction (fun x ↦ ?_) (fun x ↦ ?_) y
    · simp
    · simp
  rw [this]
  exact (isOpen_iUnion fun a ↦ isOpen_singleton_outer a).isClosed_compl

end TopologyByExample.OpenProblems.Resolved.LadderDuplicate
