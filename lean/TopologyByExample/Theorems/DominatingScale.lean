/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactSupportBounds

/-!
# Dominating scales without a regularity assumption

At each stage below d, the earlier functions miss a domination target.
Choose an increasing function above that target and the corresponding member
of a fixed dominating family. The resulting family dominates Baire space,
and no later member is eventually below an earlier member. Its coded space
with finite supports is d-concentrated on those supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal
open scoped Ordinal

namespace TopologyByExample.CardinalCharacteristics

/-- The initial ordinal of the dominating number indexes the recursion. -/
abbrev DominatingIndex := dominatingNumber.ord.ToType

/-- The index has exactly d elements. -/
theorem cardinal_dominatingIndex : #DominatingIndex = dominatingNumber := mk_ord_toType _

/-- Every proper initial segment of the index is smaller than d. -/
theorem cardinal_initial_dominatingIndex (a : DominatingIndex) : #(Iio a) < dominatingNumber := by
  have he : Cardinal.ord #DominatingIndex = typeLT DominatingIndex := by
    rw [cardinal_dominatingIndex, Ordinal.type_toType]
  simpa only [cardinal_dominatingIndex] using Cardinal.mk_Iio_lt a he

/-- The dominating number is uncountable. -/
theorem aleph0_lt_dominatingNumber : ℵ₀ < dominatingNumber :=
  aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber

/-- Adding the endpoint still leaves an initial segment smaller than d. -/
theorem cardinal_closed_initial_dominatingIndex (a : DominatingIndex) :
    #(Iic a) < dominatingNumber := by
  have he : Iic a = insert a (Iio a) := by
    ext b
    change b ≤ a ↔ b = a ∨ b < a
    exact le_iff_eq_or_lt
  rw [he, mk_insert (by simp : a ∉ Iio a)]
  exact Cardinal.add_lt_of_lt aleph0_lt_dominatingNumber.le
    (cardinal_initial_dominatingIndex a) (one_lt_aleph0.trans aleph0_lt_dominatingNumber)

/-- A dominating family can be indexed by the initial ordinal of d. -/
theorem exists_indexed_dominating :
    ∃ f : DominatingIndex → ℕ → ℕ, IsDominating (range f) := by
  obtain ⟨F, hF, hc⟩ := exists_dominating_cardinal_eq
  let E : DominatingIndex ≃ F := Classical.choice (Cardinal.eq.mp
    (cardinal_dominatingIndex.trans hc.symm))
  refine ⟨fun a ↦ (E a).val, ?_⟩
  intro g
  obtain ⟨f, hf, hgf⟩ := hF g
  obtain ⟨a, ha⟩ := E.surjective ⟨f, hf⟩
  exact ⟨f, ⟨a, congrArg Subtype.val ha⟩, hgf⟩

namespace DominatingScale

/-- A new function escapes every earlier function and exceeds a prescribed target. -/
theorem exists_next (a : DominatingIndex) (old : Iio a → ℕ → ℕ) (target : ℕ → ℕ) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ (∀ n, target n ≤ g n) ∧
      ∀ b : Iio a, ¬g ≤ᶠ[atTop] old b := by
  obtain ⟨h, hh⟩ := exists_not_dominated_of_cardinal_lt
    (mk_range_le.trans_lt (cardinal_initial_dominatingIndex a) :
      #(range old) < dominatingNumber)
  obtain ⟨g, hg, hfg⟩ := exists_strictMono_majorant (fun n ↦ max (target n) (h n))
  refine ⟨g, hg, fun n ↦ (le_max_left _ _).trans (hfg n), ?_⟩
  intro b hb
  apply hh _ (mem_range_self b)
  have hhg : h ≤ᶠ[atTop] g := Eventually.of_forall fun n ↦
    (le_max_right _ _).trans (hfg n)
  exact hhg.trans hb

/-- The next stage is chosen from the proved extension lemma. -/
def next (a : DominatingIndex) (old : Iio a → ℕ → ℕ) (target : ℕ → ℕ) : ℕ → ℕ :=
  (exists_next a old target).choose

/-- The actual recursion through the initial ordinal of d. -/
def family (d : DominatingIndex → ℕ → ℕ) : DominatingIndex → ℕ → ℕ :=
  wellFounded_lt.fix (fun a old ↦ next a (fun b ↦ old b.val b.property) (d a))

/-- The recursion equation identifies the earlier functions used at a stage. -/
theorem family_eq (d : DominatingIndex → ℕ → ℕ) (a : DominatingIndex) :
    family d a = next a (fun b ↦ family d b.val) (d a) := by
  rw [family, WellFounded.fix_eq]

/-- Each selected function is strictly increasing. -/
theorem strictMono_family (d : DominatingIndex → ℕ → ℕ) (a : DominatingIndex) :
    StrictMono (family d a) := by
  rw [family_eq]
  exact (exists_next _ _ _).choose_spec.1

/-- The family pointwise dominates its prescribed targets. -/
theorem le_family (d : DominatingIndex → ℕ → ℕ) (a : DominatingIndex) (n : ℕ) :
    d a n ≤ family d a n := by
  rw [family_eq]
  exact (exists_next _ _ _).choose_spec.2.1 n

/-- No later function is eventually below an earlier function. -/
theorem not_eventually_le_family (d : DominatingIndex → ℕ → ℕ)
    {a b : DominatingIndex} (hab : a < b) : ¬family d b ≤ᶠ[atTop] family d a := by
  rw [family_eq d b]
  exact (exists_next b (fun c ↦ family d c.val) (d b)).choose_spec.2.2 ⟨a, hab⟩

/-- Dominating targets make the constructed family dominating. -/
theorem dominating_family {d : DominatingIndex → ℕ → ℕ} (hd : IsDominating (range d)) :
    IsDominating (range (family d)) := by
  intro g
  obtain ⟨_, ⟨a, rfl⟩, hga⟩ := hd g
  exact ⟨family d a, mem_range_self a,
    hga.trans (Eventually.of_forall (le_family d a))⟩

end DominatingScale

/-- ZFC supplies a genuine d-scale of increasing functions. -/
theorem exists_dominating_scale : ∃ f : DominatingIndex → ℕ → ℕ,
    (∀ a, StrictMono (f a)) ∧
    (∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a) ∧ IsDominating (range f) := by
  obtain ⟨d, hd⟩ := exists_indexed_dominating
  exact ⟨DominatingScale.family d, DominatingScale.strictMono_family d,
    fun _ _ h ↦ DominatingScale.not_eventually_le_family d h,
    DominatingScale.dominating_family hd⟩

end TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- A d-scale with finite supports is d-concentrated on those supports. -/
theorem concentrated_dominatingScale (f : DominatingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ¬f b ≤ᶠ[atTop] f a)
    (hd : IsDominating (range f)) :
    ConcentratedOn (withFiniteSupport f) finiteSupport dominatingNumber := by
  intro U hU hQU
  have hdisj : Disjoint Uᶜ finiteSupport := Set.disjoint_left.mpr fun _ hx hq ↦ hx (hQU hq)
  obtain ⟨g, hg⟩ := exists_bound_of_compact_disjoint_finiteSupport hU.isClosed_compl.isCompact hdisj
  obtain ⟨_, ⟨a, rfl⟩, hga⟩ := hd g
  have hs : withFiniteSupport f \ U ⊆ range (fun b : Iic a ↦ rangeCode (f b.val)) := by
    rintro x ⟨hxf, hxU⟩
    rcases hxf with hfin | ⟨b, rfl⟩
    · exact False.elim (hxU (hQU hfin))
    · have hba : b ≤ a := by
        by_contra! hab
        have hbg : f b ≤ᶠ[atTop] g := Eventually.of_forall (hg _ (hf b) hxU)
        exact hi a b hab (hbg.trans hga)
      exact ⟨⟨b, hba⟩, rfl⟩
  exact (mk_le_mk_of_subset hs).trans_lt
    (mk_range_le.trans_lt (cardinal_closed_initial_dominatingIndex a))

end TopologyByExample.ScaleSets
