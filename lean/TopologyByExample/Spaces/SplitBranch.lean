/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Split branches in a set with heights

Each branch has two parts. Its points approach a common height, with
the upper part strictly above it. This leaves room in any interval of positive
heights to avoid a finite collection of branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.SplitBranch

/-- A single point at height zero and a dense set of positive heights. -/
class Levels (X : Type*) where
  /-- The point at height zero. -/
  origin : X
  /-- The height of a point. -/
  height : X → ℝ
  /-- The origin has height zero. -/
  height_origin : height origin = 0
  /-- All other points have positive heights. -/
  height_pos : ∀ {x : X}, x ≠ origin → 0 < height x
  /-- There is a point in every interval of positive heights. -/
  between : ∀ {a b : ℝ}, 0 ≤ a → a < b → ∃ x : X, a < height x ∧ height x < b

export Levels (origin height height_origin height_pos)

variable {X : Type*} [Levels X]

theorem height_nonneg (x : X) : 0 ≤ height x := by
  by_cases h : x = origin
  · rw [h, height_origin]
  exact (height_pos h).le

/-- Two disjoint sets of points whose heights converge to the same cut. -/
structure Branch (X : Type*) [Levels X] where
  /-- Points that can be individually retained when deleting the branch. -/
  lower : Set X
  /-- Points whose neighbourhoods must contain a tail of the branch. -/
  upper : Set X
  /-- The common limiting height. -/
  cut : ℝ
  /-- The two parts are disjoint. -/
  disjoint : Disjoint lower upper
  /-- The upper part is infinite. -/
  upper_infinite : upper.Infinite
  /-- Each branch is countable. -/
  countable : (lower ∪ upper).Countable
  /-- The branch avoids the origin. -/
  positive : ∀ x ∈ lower ∪ upper, 0 < height x
  /-- Upper points are strictly above the cut. -/
  above : ∀ x ∈ upper, cut < height x
  /-- Each open interval around the cut contains all but finitely many heights. -/
  approach : ∀ a < cut, ∀ b > cut, {x ∈ lower ∪ upper | height x ∉ Ioo a b}.Finite

/-- All points of a branch. -/
def Branch.support (B : Branch X) := B.lower ∪ B.upper

theorem Branch.origin_notMem (B : Branch X) : origin ∉ B.support := by
  intro h
  exact (B.positive _ h).ne height_origin.symm

/-- A point missing every branch in the prescribed list. -/
def Avoids (s : Finset (Branch X)) (x : X) := ∀ B ∈ s, x ∉ B.support

/-- The set has points arbitrarily near height zero after deleting finitely many
branches from the indicated family. -/
def Positive (S : Set (Branch X)) (K : Set X) : Prop :=
  ∀ a > (0 : ℝ), ∀ s : Finset (Branch X), ↑s ⊆ S →
    ∃ x ∈ K, 0 < height x ∧ height x < a ∧ Avoids s x

/-- A family of branches detecting every positive set of bounded height. -/
def Detects (S : Set (Branch X)) : Prop :=
  ∀ K : Set X, (∃ a, ∀ x ∈ K, height x < a) → Positive S K →
    ∃ B ∈ S, B.lower.Infinite ∧ B.lower ⊆ K ∧ B.upper ⊆ Kᶜ

/-- Distinct branches in the family intersect in a finite set. -/
def AlmostDisjoint (S : Set (Branch X)) : Prop :=
  S.Pairwise fun B C ↦ (B.support ∩ C.support).Finite

/-- An almost disjoint collection of branches. -/
class Family (X : Type*) [Levels X] where
  /-- The branches used to define the topology. -/
  branches : Set (Branch X)
  /-- Distinct branches have only finitely many points in common. -/
  ad : AlmostDisjoint branches

export Family (branches)

private def Thin (S : Set X) : Prop :=
  ∀ a b : ℝ, a < b → ∃ u v, a ≤ u ∧ u < v ∧ v ≤ b ∧ ∀ x ∈ S, height x ∉ Ioo u v

private theorem Thin.union {S T : Set X} (hS : Thin S) (hT : Thin T) : Thin (S ∪ T) := by
  intro a b hab
  obtain ⟨u, v, hau, huv, hvb, h⟩ := hS a b hab
  obtain ⟨r, s, hur, hrs, hsv, h'⟩ := hT u v huv
  refine ⟨r, s, hau.trans hur, hrs, hsv.trans hvb, fun x hx ↦ ?_⟩
  rcases hx with hx | hx
  · exact fun he ↦ h x hx ⟨hur.trans_lt he.1, he.2.trans_le hsv⟩
  exact h' x hx

private theorem thin_finite {S : Set X} (hS : S.Finite) : Thin S := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact fun a b h ↦ ⟨a, b, le_rfl, h, le_rfl, fun _ hx ↦ hx.elim⟩
  | @insert x S _ _ ih =>
    intro a b hab
    obtain ⟨u, v, hau, huv, hvb, h⟩ := ih a b hab
    rcases lt_or_ge u (height x) with hx | hx
    · refine ⟨u, min v (height x), hau, lt_min huv hx,
        (min_le_left _ _).trans hvb, ?_⟩
      rintro y (rfl | hy) he
      · exact he.2.not_ge (min_le_right _ _)
      exact h _ hy ⟨he.1, (lt_min_iff.mp he.2).1⟩
    refine ⟨u, v, hau, huv, hvb, ?_⟩
    rintro y (rfl | hy) he
    · exact he.1.not_ge hx
    exact h _ hy he

private theorem thin_branch (B : Branch X) : Thin B.support := by
  intro a b hab
  rcases lt_or_ge a B.cut with h | h
  · obtain ⟨c, hac, hc⟩ := exists_between (lt_min hab h)
    obtain ⟨hcb, hc'⟩ := lt_min_iff.mp hc
    obtain ⟨u, v, hau, huv, hvc, hf⟩ := thin_finite
      (B.approach c hc' (B.cut + 1) (lt_add_of_pos_right _ zero_lt_one)) a c hac
    refine ⟨u, v, hau, huv, hvc.trans hcb.le, fun x hx he ↦ hf x ⟨hx, ?_⟩ he⟩
    exact fun h' ↦ h'.1.not_ge (he.2.le.trans hvc)
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨u, v, hcu, huv, hvb, hf⟩ := thin_finite
    (B.approach (B.cut - 1) (sub_lt_self _ zero_lt_one) c (h.trans_lt hac)) c b hcb
  refine ⟨u, v, hac.le.trans hcu, huv, hvb, fun x hx he ↦ hf x ⟨hx, ?_⟩ he⟩
  exact fun h' ↦ h'.2.not_ge (hcu.trans he.1.le)

/-- Each interval of positive heights contains a point outside finitely many
prescribed branches and finitely many prescribed points. -/
theorem fresh {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (s : Finset (Branch X)) (F : Finset X) :
    ∃ x, a < height x ∧ height x < b ∧ x ∉ F ∧ Avoids s x := by
  classical
  have hs : Thin (⋃ B ∈ s, B.support) := by
    induction s using Finset.induction_on with
    | empty => simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
               exact thin_finite finite_empty
    | @insert B s _ ih =>
      rw [Finset.set_biUnion_insert]
      exact (thin_branch B).union ih
  obtain ⟨u, v, hau, huv, hvb, h⟩ := (hs.union (thin_finite F.finite_toSet)) a b hab
  obtain ⟨q, hq, hq'⟩ := Levels.between (X := X) (ha.trans hau) huv
  have hn := fun hx ↦ h q hx ⟨hq, hq'⟩
  refine ⟨q, hau.trans_lt hq, hq'.trans_le hvb, fun h ↦ hn (.inr h), ?_⟩
  exact fun B hB h ↦ hn (.inl (mem_iUnion₂.mpr ⟨B, hB, h⟩))

end TopologyByExample.SplitBranch
