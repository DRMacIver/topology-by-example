/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitBranch

/-!
# Height cuts for sets escaping finite unions of branches

Given a set of bounded height which is not covered by finitely many points
and branches, locate a cut at which we can select points inside and outside
the set, even while avoiding any fixed finite list of points and branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ServingBranch

open SplitBranch

variable {X : Type} [Levels X] {S T : Set (Branch X)} {K U V : Set X} {r t : ℝ}

/-- A finite union of branches and points. -/
def carrier (s : Finset (Branch X)) (F : Finset X) : Set X :=
  ↑F ∪ ⋃ B ∈ s, B.support

theorem carrier_mono {s t : Finset (Branch X)} {F G : Finset X} (h : s ⊆ t) (h' : F ⊆ G) :
    carrier s F ⊆ carrier t G :=
  union_subset_union h' (biUnion_subset_biUnion_left h)

/-- The set lies in a finite union of branches and points. -/
def Small (S : Set (Branch X)) (K : Set X) : Prop :=
  ∃ s : Finset (Branch X), ↑s ⊆ S ∧ ∃ F : Finset X, K ⊆ carrier s F

theorem Small.mono (h : Small S K) (hs : S ⊆ T) (hu : U ⊆ K) : Small T U := by
  obtain ⟨s, h, F, hF⟩ := h
  exact ⟨s, h.trans hs, F, hu.trans hF⟩

theorem Small.union (h : Small S U) (h' : Small S V) : Small S (U ∪ V) := by
  classical
  obtain ⟨s, hs, F, hF⟩ := h
  obtain ⟨t, ht, G, hG⟩ := h'
  refine ⟨s ∪ t, ?_, F ∪ G, union_subset (hF.trans
    (carrier_mono Finset.subset_union_left Finset.subset_union_left)) (hG.trans
    (carrier_mono Finset.subset_union_right Finset.subset_union_right))⟩
  rw [Finset.coe_union]
  exact union_subset hs ht

theorem not_small_ray (S : Set (Branch X)) : ¬Small S {x : X | height x < 1} := by
  rintro ⟨s, _, F, h⟩
  obtain ⟨x, _, hx, hF, hs⟩ := fresh le_rfl zero_lt_one s F
  rcases h hx with he | he
  · exact hF he
  obtain ⟨B, hB, h'⟩ := mem_iUnion₂.mp he
  exact hs B hB h'

/-- A set contains a ray reaching strictly above the specified height,
apart from finitely many branches and points. -/
def Room (S : Set (Branch X)) (t : ℝ) (U : Set X) : Prop :=
  ∃ b > t, Small S ({x : X | height x < b} \ U)

theorem Room.mono (h : Room S t U) (hs : S ⊆ T) (hrt : r ≤ t) : Room T r U := by
  obtain ⟨b, hb, h⟩ := h
  exact ⟨b, hrt.trans_lt hb, h.mono hs subset_rfl⟩

theorem Room.inter (h : Room S t U) (h' : Room S t V) : Room S t (U ∩ V) := by
  obtain ⟨a, ha, h⟩ := h
  obtain ⟨b, hb, h'⟩ := h'
  refine ⟨min a b, lt_min ha hb, (h.union h').mono subset_rfl ?_⟩
  rintro x ⟨hx, hn⟩
  change height x < min a b at hx
  rcases not_and_or.mp hn with hu | hv
  · exact .inl ⟨(lt_min_iff.mp hx).1, hu⟩
  exact .inr ⟨(lt_min_iff.mp hx).2, hv⟩

theorem room_ray {b : ℝ} (hb : t < b) {s : Finset (Branch X)} (hs : ↑s ⊆ S) (F : Finset X) :
    Room S t ({x : X | height x < b} \ carrier s F) :=
  ⟨b, hb, s, hs, F, fun _ hx ↦ by_contra fun he ↦ hx.2 ⟨hx.1, he⟩⟩

theorem room_univ (S : Set (Branch X)) (t : ℝ) : Room S t univ :=
  ⟨t + 1, lt_add_of_pos_right _ zero_lt_one, ∅, by simp, ∅, fun _ hx ↦ (hx.2 trivial).elim⟩

/-- No finite exclusions prevent choices in the set close to the cut
and in its complement above the cut. -/
def Supply (S : Set (Branch X)) (K : Set X) (t : ℝ) : Prop :=
  0 ≤ t ∧ ∀ U, Room S t U → ∀ a < t,
    (∃ x ∈ U, x ∈ K ∧ 0 < height x ∧ a < height x) ∧
    ∃ y ∈ U, y ∉ K ∧ t < height y

private theorem fresh_of_small (h : Small S K) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) :
    ∃ x ∉ K, a < height x ∧ height x < b := by
  obtain ⟨s, _, F, h⟩ := h
  obtain ⟨x, hx, hx', hF, hs⟩ := fresh ha hab s F
  refine ⟨x, fun he ↦ ?_, hx, hx'⟩
  rcases h he with e | e
  · exact hF e
  obtain ⟨B, hB, h'⟩ := mem_iUnion₂.mp e
  exact hs B hB h'

/-- At the infimum of the heights above which the set is small,
both parts of the desired branch have a supply of points. -/
theorem exists_supply (hb : ∃ b, ∀ x ∈ K, height x < b) (hn : ¬Small S K) :
    ∃ t, Supply S K t := by
  classical
  let D := {a : ℝ | Small S {x ∈ K | a < height x}}
  have hne : D.Nonempty := by
    obtain ⟨b, hb⟩ := hb
    exact ⟨b, ∅, by simp, ∅, fun x hx ↦ ((hb x hx.1).not_ge hx.2.le).elim⟩
  have hbd : 0 ∈ lowerBounds D := by
    intro a ha
    exact le_of_not_gt fun he ↦ hn (Small.mono ha subset_rfl fun x hx ↦
      ⟨hx, he.trans_le (height_nonneg x)⟩)
  let t := sInf D
  have ht : 0 ≤ t := le_csInf hne hbd
  refine ⟨t, ht, fun U hU a ha ↦ ?_⟩
  obtain ⟨b, hb, hs⟩ := hU
  obtain ⟨d, hd, hdb⟩ := exists_lt_of_csInf_lt hne hb
  have hd' : t ≤ d := csInf_le ⟨0, hbd⟩ hd
  have hsmall := (show Small S {x ∈ K | d < height x} from hd).union hs
  constructor
  · by_contra h
    have hzero : Small S {origin} := ⟨∅, by simp, {origin}, fun x hx ↦
      .inl (Finset.mem_singleton.mpr hx)⟩
    have he : a ∈ D := by
      apply (hsmall.union hzero).mono subset_rfl
      rintro x ⟨hx, hxa⟩
      by_cases hx' : x = origin
      · exact .inr hx'
      by_cases hu : x ∈ U
      · exact (h ⟨x, hu, hx, height_pos hx', hxa⟩).elim
      rcases lt_or_ge d (height x) with he | he
      · exact .inl (.inl ⟨hx, he⟩)
      exact .inl (.inr ⟨he.trans_lt hdb, hu⟩)
    exact ha.not_ge (csInf_le ⟨0, hbd⟩ he)
  obtain ⟨x, hx, hdx, hxb⟩ := fresh_of_small hsmall (ht.trans hd') hdb
  exact ⟨x, by_contra fun he ↦ hx (.inr ⟨hxb, he⟩),
    fun he ↦ hx (.inl ⟨he, hdx⟩), hd'.trans_lt hdx⟩

end TopologyByExample.ServingBranch
