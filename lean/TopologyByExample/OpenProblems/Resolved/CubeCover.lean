/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.GchConsistency
public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.GroupTheory.Coset.Card
import Mathlib.Topology.Algebra.Group.Basic
import TopologyByExample.Theorems.BoxNormality.Irrationals
import TopologyByExample.Theorems.LuzinSets
import TopologyByExample.OpenProblems.Resolved.CubeFaces
import TopologyByExample.OpenProblems.Resolved.CubeRecursion

/-!
# Covers of Tychonoff cubes by topological groups

Let `τ` be uncountable. The cube `I^τ` is not the union of `|τ|` subspaces that are topological
groups. This is a theorem of A. V. Arhangel'skii and J. van Mill. We choose by recursion a
decreasing family of faces such that the face with index `ξ` is disjoint from the subspace with
index `ξ` and is given by fewer than `|τ|` coordinates. So the Generalized Continuum Hypothesis
implies that `I^τ` is not the union of fewer than `2^τ` such subspaces.

On the other hand, suppose that `ℵ₂ < 𝔠`. The traces of the cosets of the group of rational numbers
on the unit interval are pairwise disjoint countable dense sets. The complement of each of them is
homeomorphic to the space of irrational numbers, and this is homeomorphic to a power of the
discrete group of integers. Take `ℵ₂` cosets. The powers with exponent `ω₁` of the complements are
topological groups, and each point of `I^ω₁` belongs to all but at most `ℵ₁` of these powers. So
`I^ω₁` is the union of `ℵ₂` topological groups, and `ℵ₂ < 2^ℵ₁`.

The question is Question 4.1 in A. V. Arhangel'skii and J. van Mill, Questions Answers Gen. Topology
40 (2022).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CubeCover

/-- A family of topological groups that is indexed by a sufficiently short well-ordered set does
not cover the cube. -/
theorem not_cover {τ ι : Type} [LinearOrder ι] [WellFoundedLT ι] (hτ : ℵ₀ < #τ)
    (hι : ∀ ξ : ι, #(Iio ξ) < #τ) (X : ι → Set (τ → I))
    (hX : ∀ ξ, ∃ (_ : Group (X ξ)), IsTopologicalGroup (X ξ)) : ∃ x, ∀ ξ, x ∉ X ξ := by
  obtain ⟨x, A, -, -, hx⟩ := CubeFaces.exists_point (τ := τ) le_rfl
    (fun ξ A p ↦ ∀ x ∈ X ξ, ¬EqOn x p A) (fun ξ A p q hq h x hx hxq ↦ h x hx (hxq.trans hq))
    (fun ξ A₀ p₀ hA₀ ↦ by
      obtain ⟨_, _⟩ := hX ξ
      obtain ⟨A, h1, h2, p, h3, h4⟩ := CubeFaces.exists_face (X := X ξ) hτ
        (hA₀.trans_lt (max_lt hτ (hι ξ))) p₀
      exact ⟨A, p, h1, h2.trans (max_le hA₀ (le_max_left _ _)), h3, h4⟩)
    (A₀ := ∅) (by simp) 0
  exact ⟨x, fun ξ h ↦ hx ξ x h fun _ _ ↦ rfl⟩

/-- Under the Generalized Continuum Hypothesis no uncountable power of the unit interval with
exponent `τ` is the union of fewer than `2^τ` topological groups. -/
public theorem op0468 : Cardinals.GCH.{0} →
    QagtPartQ3.ArhangelskiiVanMillTychonoffCubeGroupCoverCard := by
  intro hG τ 𝒜 hτ h𝒜 hcov
  by_contra! hX
  rw [hG _ hτ.le, Order.lt_succ_iff] at h𝒜
  have hne : 𝒜.Nonempty := by
    obtain ⟨A, hA, -⟩ := mem_sUnion.1 (hcov ▸ mem_univ (0 : τ → I))
    exact ⟨A, hA⟩
  have := hne.to_subtype
  let ι := (#τ).ord.ToType
  have hι : #ι = #τ := mk_ord_toType _
  obtain ⟨φ, hφ⟩ : ∃ φ : ι → 𝒜, Surjective φ := by
    obtain ⟨e⟩ : Nonempty (𝒜 ↪ ι) := by
      rwa [← Cardinal.le_def, hι]
    exact ⟨invFun e, invFun_surjective e.injective⟩
  have hI (ξ : ι) : #(Iio ξ) < #τ := by
    have h := Cardinal.mk_Iio_lt ξ (by rw [hι, Ordinal.type_toType])
    rwa [hι] at h
  obtain ⟨x, hx⟩ := not_cover hτ hI (fun ξ ↦ (φ ξ).val) fun ξ ↦ hX _ (φ ξ).property
  obtain ⟨A, hA, hxA⟩ := mem_sUnion.1 (hcov ▸ mem_univ x)
  obtain ⟨ξ, hξ⟩ := hφ ⟨A, hA⟩
  exact hx ξ (by rwa [hξ])

section Cosets

/-- The group of rational numbers as a subgroup of the real line. -/
noncomputable def rationals : AddSubgroup ℝ := (Rat.castHom ℝ).toAddMonoidHom.range

theorem mem_rationals {x : ℝ} : x ∈ rationals ↔ ∃ q : ℚ, (q : ℝ) = x := AddMonoidHom.mem_range

theorem mk_quotient : #(ℝ ⧸ rationals) = 𝔠 := by
  have h1 : #ℝ = #(ℝ ⧸ rationals) * #rationals := by
    rw [mk_congr AddSubgroup.addGroupEquivQuotientProdAddSubgroup, mk_prod, lift_id, lift_id]
  have h2 : #rationals ≤ ℵ₀ := (countable_range (Rat.castHom ℝ).toAddMonoidHom).le_aleph0
  refine le_antisymm (mk_quotient_le.trans_eq mk_real) (not_lt.1 fun h ↦ ?_)
  refine h1.not_gt ?_
  rw [mk_real]
  exact mul_lt_of_lt aleph0_le_continuum h (h2.trans_lt aleph0_lt_continuum)

/-- The points of the unit interval in a coset of the group of rational numbers. -/
def trace (c : ℝ ⧸ rationals) : Set I := {x | ((x : ℝ) : ℝ ⧸ rationals) = c}

theorem countable_trace (c : ℝ ⧸ rationals) : (trace c).Countable := by
  obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective c
  refine ((countable_range fun q : ℚ ↦ t + q).preimage Subtype.val_injective).mono fun x hx ↦ ?_
  obtain ⟨q, hq⟩ := mem_rationals.1 (QuotientAddGroup.eq.1 (Eq.symm hx))
  exact ⟨q, by simpa using congrArg (t + ·) hq⟩

theorem dense_trace (c : ℝ ⧸ rationals) : Dense (trace c) := by
  obtain ⟨t, rfl⟩ := QuotientAddGroup.mk_surjective c
  refine dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  have h1 : (x : ℝ) ∈ closure (Ioo 0 1) := by
    rw [closure_Ioo zero_ne_one]
    exact x.property
  have h2 : (V ∩ Ioo (0 : ℝ) 1).Nonempty := mem_closure_iff.1 h1 V hV hx
  have h3 : DenseRange fun q : ℚ ↦ t + q := (Homeomorph.addLeft t).surjective.denseRange.comp
    Rat.denseRange_cast (Homeomorph.addLeft t).continuous
  obtain ⟨_, ⟨hy, hyI⟩, q, rfl⟩ := h3.inter_open_nonempty _ (hV.inter isOpen_Ioo) h2
  exact ⟨⟨t + q, hyI.1.le, hyI.2.le⟩, hy,
    QuotientAddGroup.eq.2 (mem_rationals.2 ⟨-q, by simp⟩)⟩

theorem dense_compl (c : ℝ ⧸ rationals) : Dense (trace c)ᶜ := by
  have : Nontrivial (ℝ ⧸ rationals) := by
    rw [← one_lt_iff_nontrivial, mk_quotient]
    exact one_lt_aleph0.trans aleph0_lt_continuum
  obtain ⟨d, hd⟩ := exists_ne c
  refine (dense_trace d).mono fun x hx ↦ ?_
  exact fun hx' : x ∈ trace c ↦ hd (Eq.trans (Eq.symm hx) hx')

/-- The complement of a coset in the unit interval is a power of the group of integers. -/
theorem nonempty_homeomorph (c : ℝ ⧸ rationals) :
    Nonempty (((trace c)ᶜ : Set I) ≃ₜ (ℕ → Multiplicative ℤ)) := by
  have hd := dense_compl c
  have : Nonempty ((trace c)ᶜ : Set I) := hd.nonempty.to_subtype
  have : NowhereLocallyCompactSpace ((trace c)ᶜ : Set I) :=
    BoxNormality.nowhere_compact hd (by rw [compl_compl]; exact dense_trace c)
  have : PolishSpace ((trace c)ᶜ : Set I) := (countable_trace c).isGδ_compl.polishSpace
  have : EmbeddableInRealLine ((trace c)ᶜ : Set I) :=
    ⟨fun x ↦ (x.val : ℝ), IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal⟩
  have : ZeroDimensionalSpace ((trace c)ᶜ : Set I) :=
    PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional
  obtain ⟨h⟩ :=
    PolishSpaces.nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish
      (X := ((trace c)ᶜ : Set I))
  exact ⟨h.trans (Homeomorph.piCongrRight fun _ ↦
    Homeomorph.ofDiscrete ((Denumerable.eqv ℤ).symm.trans Multiplicative.ofAdd))⟩

/-- The points of a power of the unit interval with no coordinate in a coset. -/
def power (T : Type) (c : ℝ ⧸ rationals) : Set (T → I) := {x | ∀ a, x a ∈ (trace c)ᶜ}

theorem exists_group (T : Type) (c : ℝ ⧸ rationals) :
    ∃ (_ : Group (power T c)), IsTopologicalGroup (power T c) := by
  obtain ⟨h⟩ := nonempty_homeomorph c
  let e : power T c ≃ₜ (T → ((trace c)ᶜ : Set I)) :=
    { toFun := fun x a ↦ ⟨x.val a, x.property a⟩
      invFun := fun y ↦ ⟨fun a ↦ (y a).val, fun a ↦ (y a).property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_pi fun a ↦
        ((continuous_apply a).comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_pi fun a ↦
        continuous_subtypeVal.comp (continuous_apply a)).subtype_mk _ }
  let k : power T c ≃ₜ (T → ℕ → Multiplicative ℤ) :=
    e.trans (Homeomorph.piCongrRight fun _ ↦ h)
  let _ : Group (power T c) := k.toEquiv.group
  exact ⟨inferInstance, IsInducing.isTopologicalGroup k.toEquiv.mulEquiv k.isInducing⟩

/-- If the continuum is greater than `ℵ₂`, the power of the unit interval with exponent `ω₁` is the
union of fewer than `2^ℵ₁` topological groups. -/
public theorem op0468_not : (ℵ_ 2 : Cardinal.{0}) < 𝔠 →
    ¬QagtPartQ3.ArhangelskiiVanMillTychonoffCubeGroupCoverCard := by
  intro hc H
  let T := (ℵ_ 1 : Cardinal.{0}).ord.ToType
  have hT : #T = ℵ_ 1 := mk_ord_toType _
  obtain ⟨S, hS⟩ := le_mk_iff_exists_set.1 (hc.le.trans_eq mk_quotient.symm)
  obtain ⟨A, ⟨c, hcS, rfl⟩, h⟩ := H T (power T '' S) (by rw [hT]; exact aleph0_lt_aleph_one) (by
    rw [hT]
    refine (mk_image_le.trans_eq hS).trans_lt (hc.trans_le ?_)
    rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero (aleph0_le_aleph 1)) (by
    refine eq_univ_of_forall fun x ↦ ?_
    let B : Set (ℝ ⧸ rationals) := range fun a ↦ ((x a : ℝ) : ℝ ⧸ rationals)
    have hB : #B < #S := by
      rw [hS]
      refine mk_range_le.trans_lt ?_
      rw [hT]
      exact aleph_lt_aleph.2 one_lt_two
    obtain ⟨c, hcS, hcB⟩ : ∃ c ∈ S, c ∉ B := by
      by_contra! h
      exact hB.not_ge (mk_le_mk_of_subset h)
    exact mem_sUnion.2 ⟨_, ⟨c, hcS, rfl⟩, fun a ha ↦ hcB ⟨a, ha⟩⟩)
  exact h (exists_group T c)

end Cosets

end TopologyByExample.OpenProblems.Resolved.CubeCover
