/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.pointwise_order_variant: the pointwise variant of dominating and unbounded families

The remark considers the strict order on functions `ω → ω` that compares values coordinatewise: `f < g` holds
when `f k < g k` for every `k`. Dominating and unbounded families are defined as in the chapter, with this order in
place of eventual domination. Two claims are stated: the least cardinality of a pointwise dominating family is
`𝔡`, and the least cardinality of a pointwise unbounded family is `ℵ₀`, witnessed by the family of constant
functions. The order and both families are defined here as local notions, because the glossary records the
variant only as a statement. The remark's own justifications are not formalized as separate claims; the two
theorems below are the content of the remark. No degenerate-case hypothesis is added.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise strict order on `ω → ω`: `f` is below `g` when
`f k < g k` for every `k`. -/
def PointwiseLT (f g : ℕ → ℕ) : Prop :=
  ∀ k : ℕ, f k < g k

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. A family `D ⊆ ω^ω` is pointwise dominating when every `f` lies
pointwise below some member of `D`. -/
def IsPointwiseDominatingFamily (D : Set (ℕ → ℕ)) : Prop :=
  ∀ f : ℕ → ℕ, ∃ g ∈ D, PointwiseLT f g

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. A family `B ⊆ ω^ω` is pointwise unbounded when for every `f` some
member `g` of `B` is not pointwise below `f`. -/
def IsPointwiseUnboundedFamily (B : Set (ℕ → ℕ)) : Prop :=
  ∀ f : ℕ → ℕ, ∃ g ∈ B, ¬ PointwiseLT g f

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise dominating number is the least cardinality of a
pointwise dominating family. -/
noncomputable def pointwiseDominatingNumber : Cardinal.{0} :=
  sInf {κ | ∃ D : Set (ℕ → ℕ), IsPointwiseDominatingFamily D ∧ #D = κ}

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise bounding number is the least cardinality of a
pointwise unbounded family. -/
noncomputable def pointwiseBoundingNumber : Cardinal.{0} :=
  sInf {κ | ∃ B : Set (ℕ → ℕ), IsPointwiseUnboundedFamily B ∧ #B = κ}

-- LOCAL DEF

/-- Halbeisen 9.S.pointwise_order_variant. The family of all constant functions `ω → ω`. -/
def constantFunctions : Set (ℕ → ℕ) :=
  {f | ∃ n : ℕ, ∀ k : ℕ, f k = n}

-- Proof helpers. The pointwise dominating family is built from a dominating family by adding, for
-- each member, all finite prefix modifications; a finite prefix is a list of values.

/-- The function that agrees with `l` on its first `l.length` places and with `g` everywhere after. -/
private def modifyPrefix (g : ℕ → ℕ) (l : List ℕ) : ℕ → ℕ :=
  fun k => if k < l.length then l.getD k 0 else g k

/-- A pointwise dominating family is dominating: a pointwise bound is an eventual bound with `n₀ = 0`. -/
private lemma isDominatingFamily_of_pointwise {D : Set (ℕ → ℕ)} (hD : IsPointwiseDominatingFamily D) :
    IsDominatingFamily D := by
  intro f
  obtain ⟨g, hg, hfg⟩ := hD f
  exact ⟨g, hg, 0, fun k _ => hfg k⟩

/-- The whole space is pointwise dominating: `f + 1` lies pointwise above `f`. -/
private lemma isPointwiseDominatingFamily_univ :
    IsPointwiseDominatingFamily (Set.univ : Set (ℕ → ℕ)) := by
  intro f
  exact ⟨fun k => f k + 1, Set.mem_univ _, fun k => Nat.lt_add_one _⟩

/-- A finite family of functions is never dominating: the pointwise sum of its members is not eventually
dominated by any of them. -/
private lemma not_isDominatingFamily_of_finite {D : Set (ℕ → ℕ)} (hD : D.Finite) :
    ¬ IsDominatingFamily D := by
  intro hdom
  obtain ⟨g, hg, n₀, hn⟩ := hdom (fun k => ∑ h ∈ hD.toFinset, h k)
  have hle : g n₀ ≤ ∑ h ∈ hD.toFinset, h n₀ :=
    Finset.single_le_sum (f := fun h : ℕ → ℕ => h n₀) (fun _ _ => Nat.zero_le _)
      (hD.mem_toFinset.2 hg)
  exact (not_lt.2 hle) (hn n₀ le_rfl)

/-- A dominating family is infinite. -/
private lemma aleph0_le_mk_of_isDominatingFamily {D : Set (ℕ → ℕ)} (hdom : IsDominatingFamily D) :
    ℵ₀ ≤ #D := by
  by_contra hlt
  exact not_isDominatingFamily_of_finite (Cardinal.lt_aleph0_iff_set_finite.1 (not_le.1 hlt)) hdom

/-- A pointwise unbounded family is infinite: the pointwise sum of a finite family is a bound for all its
members, and an upper bound is not pointwise unbounded. -/
private lemma aleph0_le_mk_of_isPointwiseUnboundedFamily {B : Set (ℕ → ℕ)}
    (hB : IsPointwiseUnboundedFamily B) : ℵ₀ ≤ #B := by
  by_contra hlt
  have hfin : B.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (not_le.1 hlt)
  obtain ⟨g, hg, hnot⟩ := hB (fun k => ∑ h ∈ hfin.toFinset, h k + 1)
  apply hnot
  intro k
  have hle : g k ≤ ∑ h ∈ hfin.toFinset, h k :=
    Finset.single_le_sum (f := fun h : ℕ → ℕ => h k) (fun _ _ => Nat.zero_le _)
      (hfin.mem_toFinset.2 hg)
  show g k < (∑ h ∈ hfin.toFinset, h k) + 1
  omega

/-- Every function is pointwise below some modification of a member of a dominating family, the
modification being given by a finite prefix. -/
private lemma exists_modifyPrefix_above {D : Set (ℕ → ℕ)} (hdom : IsDominatingFamily D) (f : ℕ → ℕ) :
    ∃ g ∈ D, ∃ l : List ℕ, PointwiseLT f (modifyPrefix g l) := by
  obtain ⟨g, hg, n₀, hn⟩ := hdom f
  have hlen : ((List.range n₀).map (fun i => f i + 1)).length = n₀ := by simp
  refine ⟨g, hg, (List.range n₀).map (fun i => f i + 1), fun k => ?_⟩
  unfold modifyPrefix
  by_cases hk : k < n₀
  · have hk' : k < ((List.range n₀).map (fun i => f i + 1)).length := by rw [hlen]; exact hk
    simp only [hk', ↓reduceIte, List.getD_eq_getElem _ _ hk', List.getElem_map, List.getElem_range]
    exact Nat.lt_add_one _
  · have hk' : ¬ k < ((List.range n₀).map (fun i => f i + 1)).length := by rw [hlen]; exact hk
    simp only [hk', ↓reduceIte]
    exact hn k (by omega)

/-- The pointwise dominating family obtained from a dominating family `D`: all finite prefix modifications
of its members. -/
private lemma isPointwiseDominatingFamily_modifications {D : Set (ℕ → ℕ)} (hdom : IsDominatingFamily D) :
    IsPointwiseDominatingFamily
      (Set.range (fun p : ↥D × List ℕ => modifyPrefix (p.1 : ℕ → ℕ) p.2)) := by
  intro f
  obtain ⟨g, hg, l, hl⟩ := exists_modifyPrefix_above hdom f
  exact ⟨modifyPrefix g l, ⟨(⟨g, hg⟩, l), rfl⟩, hl⟩

/-- The family of modifications has cardinality at most that of the dominating family, since the
parameters form a countable set. -/
private lemma mk_modifications_le {D : Set (ℕ → ℕ)} (hdom : IsDominatingFamily D) :
    #(Set.range (fun p : ↥D × List ℕ => modifyPrefix (p.1 : ℕ → ℕ) p.2)) ≤ #D := by
  refine le_trans Cardinal.mk_range_le ?_
  have hL : #(List ℕ) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  have hprod : #(↥D × List ℕ) ≤ #D * ℵ₀ := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id]
    exact mul_le_mul' le_rfl hL
  refine le_trans hprod (le_of_eq ?_)
  exact Cardinal.mul_eq_left (aleph0_le_mk_of_isDominatingFamily hdom) (aleph0_le_mk_of_isDominatingFamily hdom)
    Cardinal.aleph0_ne_zero

/-- The constant functions as the range of the constant maps. -/
private lemma constantFunctions_eq_range :
    constantFunctions = Set.range (fun n : ℕ => fun _ : ℕ => n) := by
  ext f
  constructor
  · rintro ⟨n, hn⟩
    exact ⟨n, funext fun k => (hn k).symm⟩
  · rintro ⟨n, rfl⟩
    exact ⟨n, fun _ => rfl⟩

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise dominating number equals the dominating number `𝔡`. -/
theorem pointwiseDominatingNumber_eq_dominatingNumber :
    pointwiseDominatingNumber = dominatingNumber := by
  apply le_antisymm
  · obtain ⟨D, hdom, hcard⟩ := dominatingNumber_exists_witness
    unfold pointwiseDominatingNumber
    have hmem : #(Set.range (fun p : ↥D × List ℕ => modifyPrefix (p.1 : ℕ → ℕ) p.2)) ∈
        {κ | ∃ D' : Set (ℕ → ℕ), IsPointwiseDominatingFamily D' ∧ #D' = κ} :=
      ⟨_, isPointwiseDominatingFamily_modifications hdom, rfl⟩
    exact (csInf_le' hmem).trans ((mk_modifications_le hdom).trans hcard.le)
  · unfold pointwiseDominatingNumber
    apply le_csInf
    · exact ⟨#(Set.univ : Set (ℕ → ℕ)), Set.univ, isPointwiseDominatingFamily_univ, rfl⟩
    · rintro κ ⟨D, hD, rfl⟩
      exact dominatingNumber_le_of_witness (isDominatingFamily_of_pointwise hD)

/-- Halbeisen 9.S.pointwise_order_variant. The family of all constant functions `ω → ω` is pointwise unbounded. -/
theorem constantFunctions_isPointwiseUnboundedFamily :
    IsPointwiseUnboundedFamily constantFunctions := by
  intro f
  refine ⟨fun _ => f 0, ⟨f 0, fun _ => rfl⟩, fun h => ?_⟩
  exact lt_irrefl (f 0) (h 0)

/-- Halbeisen 9.S.pointwise_order_variant. The pointwise bounding number is `ℵ₀`. -/
theorem pointwiseBoundingNumber_eq_aleph0 :
    pointwiseBoundingNumber = Cardinal.aleph0 := by
  apply le_antisymm
  · unfold pointwiseBoundingNumber
    have hmem : #constantFunctions ∈
        {κ | ∃ B : Set (ℕ → ℕ), IsPointwiseUnboundedFamily B ∧ #B = κ} :=
      ⟨constantFunctions, constantFunctions_isPointwiseUnboundedFamily, rfl⟩
    refine (csInf_le' hmem).trans ?_
    rw [constantFunctions_eq_range]
    exact Cardinal.mk_range_le.trans Cardinal.mk_nat.le
  · unfold pointwiseBoundingNumber
    apply le_csInf
    · exact ⟨#constantFunctions, constantFunctions, constantFunctions_isPointwiseUnboundedFamily, rfl⟩
    · rintro κ ⟨B, hB, rfl⟩
      exact aleph0_le_mk_of_isPointwiseUnboundedFamily hB

end Halbeisen
