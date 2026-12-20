/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LiftHull.Basic

/-!
# Hull calculus and the priority of generators

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LiftHull

variable {A B : Set Point} {x : Point}

/-- Lifting preserves inclusion into a hull. -/
theorem hull_subset_hull (h : A ⊆ hull B) : hull A ⊆ hull B := by
  intro x hx
  induction x with
  | leaf => exact h hx
  | node q a u f ih =>
    rcases mem_hull.mp hx with h' | ⟨hv, hf⟩
    · exact h h'
    exact desc_subset_hull _ ⟨hv, mem_of_superset hf fun n hn ↦ ih n hn⟩

/-- The hull is monotone. -/
theorem hull_mono : Monotone hull := fun _ _ h ↦ hull_subset_hull (h.trans (subset_hull _))

/-- The hull is idempotent. -/
theorem hull_hull (A : Set Point) : hull (hull A) = hull A :=
  subset_antisymm (hull_subset_hull subset_rfl) (subset_hull _)

/-- Descendants respect inclusion into a hull. -/
theorem desc_subset_desc (h : A ⊆ hull B) : desc A ⊆ desc B := by
  intro x hx
  cases x with
  | leaf => exact False.elim hx
  | node q a u f =>
    exact ⟨hx.1, mem_of_superset hx.2 fun _ hn ↦ hull_subset_hull h hn⟩

/-- Descendants are monotone. -/
theorem desc_mono : Monotone desc := fun _ _ h ↦ desc_subset_desc (h.trans (subset_hull _))

/-- The hull preserves finite unions. -/
theorem hull_union (A B : Set Point) : hull (A ∪ B) = hull A ∪ hull B := by
  refine subset_antisymm ?_ (union_subset (hull_mono subset_union_left)
    (hull_mono subset_union_right))
  intro x hx
  induction x with
  | leaf => exact hx
  | node q a u f ih =>
    rcases mem_hull.mp hx with (h | h) | ⟨hv, hf⟩
    · exact Or.inl (subset_hull _ h)
    · exact Or.inr (subset_hull _ h)
    have hu : {n | u n ∈ hull A} ∪ {n | u n ∈ hull B} ∈ f :=
      mem_of_superset hf fun n hn ↦ ih n hn
    exact (Ultrafilter.union_mem_iff.mp hu).imp
      (fun h ↦ desc_subset_hull _ ⟨hv, h⟩) (fun h ↦ desc_subset_hull _ ⟨hv, h⟩)

/-- The descendant operation preserves unions. -/
theorem desc_union (A B : Set Point) : desc (A ∪ B) = desc A ∪ desc B := by
  refine subset_antisymm ?_ (union_subset (desc_mono subset_union_left)
    (desc_mono subset_union_right))
  intro x hx
  cases x with
  | leaf => exact False.elim hx
  | node q a u f =>
    have hu : {n | u n ∈ hull A} ∪ {n | u n ∈ hull B} ∈ f := by
      have he : {n | u n ∈ hull (A ∪ B)} ∈ f := hx.2
      rw [hull_union] at he
      exact he
    exact (Ultrafilter.union_mem_iff.mp hu).imp (fun h ↦ ⟨hx.1, h⟩) (fun h ↦ ⟨hx.1, h⟩)

/-- No finite set generates descendants. -/
theorem not_mem_desc_of_finite (ha : A.Finite) : x ∉ desc A := by
  induction x with
  | leaf => exact id
  | node q a u f ih =>
    rintro ⟨⟨hi, hf, _⟩, hd⟩
    have hc : {n | u n ∈ hull A} ∈ f := hd
    have he : {n | u n ∉ A} ∈ f := hf (hi.tendsto_cofinite ha.compl_mem_cofinite)
    obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem (inter_mem hc he : _ ∈ f.toFilter)
    exact ih n ((mem_hull.mp hn).resolve_left hn')

/-- A finite set is already its own hull. -/
theorem hull_of_finite (ha : A.Finite) : hull A = A :=
  subset_antisymm (fun _ hx ↦ (mem_hull.mp hx).resolve_right (not_mem_desc_of_finite ha))
    (subset_hull _)

/-- Descendants are insensitive to finitely many exceptions. -/
theorem desc_subset_of_finite_sdiff (h : (A \ hull B).Finite) : desc A ⊆ desc B := by
  have hs : A ⊆ hull B ∪ (A \ hull B) := fun _ hx ↦
    or_iff_not_imp_left.mpr fun h' ↦ ⟨hx, h'⟩
  intro x hx
  have ht := desc_mono hs hx
  rw [desc_union] at ht
  exact desc_subset_desc subset_rfl (ht.resolve_right (not_mem_desc_of_finite h))

/-- A common point of two hulls lies over a primitive trace. -/
theorem hull_inter_subset (A B : Set Point) :
    hull A ∩ hull B ⊆ hull ((A ∩ hull B) ∪ (B ∩ hull A)) := by
  intro x hx
  induction x with
  | leaf => exact subset_hull _ (Or.inl hx)
  | node q a u f ih =>
    rcases mem_hull.mp hx.1 with ha | ⟨hv, hf⟩
    · exact subset_hull _ (Or.inl ⟨ha, hx.2⟩)
    rcases mem_hull.mp hx.2 with hb | ⟨_, hg⟩
    · exact subset_hull _ (Or.inr ⟨hb, hx.1⟩)
    exact desc_subset_hull _ ⟨hv, mem_of_superset (inter_mem hf hg) fun n hn ↦ ih n hn⟩

/-- Intersections of descendants reduce to one trace when the other is finite. -/
theorem desc_inter_subset (h : (B ∩ desc A).Finite) :
    desc A ∩ desc B ⊆ desc (A ∩ hull B) := by
  have hs : desc A ∩ desc B ⊆ desc ((A ∩ hull B) ∪ (B ∩ desc A)) := by
    intro x hx
    cases x with
    | leaf => exact False.elim hx.1
    | node q a u f =>
      refine ⟨hx.1.1, mem_of_superset (inter_mem hx.1.2 hx.2.2) fun n hn ↦ ?_⟩
      refine hull_mono ?_ (hull_inter_subset A B hn)
      rintro y (h | ⟨hy, ht⟩)
      · exact Or.inl h
      exact (mem_hull.mp ht).imp (fun h ↦ ⟨h, subset_hull _ hy⟩) (fun h ↦ ⟨hy, h⟩)
  rw [desc_union] at hs
  exact fun _ hx ↦ (hs hx).resolve_right (not_mem_desc_of_finite h)

/-- Descendants strictly exceed the limiting height of their generator. -/
theorem Gen.lt_height_of_mem_desc (A : Gen) {x : Point} (hx : x ∈ desc A.carrier) :
    A.level < height x := by
  induction x with
  | leaf => exact False.elim hx
  | node q a u f ih =>
    obtain ⟨⟨hi, hf, c, hc, hlow⟩, hd⟩ := hx
    change A.level < (q.val : ℝ)
    by_contra! h
    have he := A.limit (Ioi c) (Ioi_mem_nhds (hc.trans_le h))
    have hu : {n | u n ∉ {x ∈ A.carrier | height x ∉ Ioi c}} ∈ f :=
      hf (hi.tendsto_cofinite he.compl_mem_cofinite)
    obtain ⟨n, hn, hn', hn''⟩ := Filter.nonempty_of_mem
      (inter_mem hu (inter_mem hlow hd) : _ ∈ f.toFilter)
    rcases mem_hull.mp hn'' with ha | ha
    · exact hn ⟨ha, not_lt.mpr hn'.le⟩
    · exact (ih n ha).not_ge (hn'.le.trans (hc.le.trans h))

/-- The levels of generators are bounded above. -/
theorem Gen.level_le_one (A : Gen) : A.level ≤ 1 := by
  by_contra! h
  exact A.infinite ((A.limit _ (Ioi_mem_nhds h)).subset
    fun x hx ↦ ⟨hx, not_lt.mpr (height_lt_one x).le⟩)

/-- A generator can be restricted to any infinite subset. -/
def Gen.restrict (A : Gen) (B : Set Point) (hb : B ⊆ A.carrier) (hi : B.Infinite) : Gen where
  carrier := B
  level := A.level
  down := A.down
  infinite := hi
  countable := A.countable.mono hb
  limit V hv := (A.limit V hv).subset fun _ h ↦ ⟨hb h.1, h.2⟩
  side x hx := A.side x (hb hx)

/-- Every nonempty set of generators has a sequence cofinal in priority. -/
theorem exists_cofinal {s : Set Gen} (hs : s.Nonempty) :
    ∃ u : ℕ → Gen, (∀ n, u n ∈ s) ∧ ∀ A ∈ s, ∀ᶠ n in atTop, A.rank ≤ (u n).rank := by
  let T := Gen.level '' s
  have ht : T.Nonempty := hs.image _
  have hb : BddAbove T := ⟨1, by rintro _ ⟨a, _, rfl⟩; exact a.level_le_one⟩
  by_cases hm : sSup T ∈ T
  · obtain ⟨A, ha, he⟩ := hm
    by_cases hd : ∃ B ∈ s, B.level = sSup T ∧ B.down = true
    · obtain ⟨B, hh, hB, hd⟩ := hd
      refine ⟨fun _ ↦ B, fun _ ↦ hh, fun C hc ↦ Eventually.of_forall fun _ ↦ ?_⟩
      apply Prod.Lex.le_iff.mpr
      change C.level < B.level ∨ C.level = B.level ∧ C.down ≤ B.down
      rw [hB, hd]
      exact (le_csSup hb (mem_image_of_mem Gen.level hc)).lt_or_eq.imp_right
        fun h ↦ ⟨h, by simp⟩
    refine ⟨fun _ ↦ A, fun _ ↦ ha, fun C hc ↦ Eventually.of_forall fun _ ↦ ?_⟩
    apply Prod.Lex.le_iff.mpr
    change C.level < A.level ∨ C.level = A.level ∧ C.down ≤ A.down
    rw [he]
    rcases (le_csSup hb (mem_image_of_mem Gen.level hc)).lt_or_eq with h | h
    · exact Or.inl h
    have hn : C.down ≠ true := fun h' ↦ hd ⟨C, hc, h, h'⟩
    exact Or.inr ⟨h, by simp [Bool.eq_false_iff.mpr hn]⟩
  obtain ⟨v, _, hv, hv'⟩ := exists_seq_tendsto_sSup ht hb
  choose u hu hu' using hv'
  refine ⟨u, hu, fun A ha ↦ ?_⟩
  have hh := mem_image_of_mem Gen.level ha
  have hlt : A.level < sSup T := lt_of_le_of_ne (le_csSup hb hh) fun he ↦ hm (he ▸ hh)
  exact (hv.eventually (Ioi_mem_nhds hlt)).mono fun n hn ↦
    Prod.Lex.le_iff.mpr (Or.inl (show A.level < (u n).level from (hu' n).symm ▸ hn))

-- A choice of generating family is a parameter of the construction.
set_option linter.concreteInstances false

/-- Two hulls in a free ultrafilter admit a common restriction of the higher generator. -/
theorem hull_inter_mem [F : Family] {A B : Gen} (ha : A ∈ F.member) (hb : B ∈ F.member)
    (hr : B.rank ≤ A.rank) {f : Ultrafilter Point} (hf : f.toFilter ≤ cofinite)
    (hfa : hull A.carrier ∈ f) (hfb : hull B.carrier ∈ f) :
    hull (A.carrier ∩ hull B.carrier) ∈ f := by
  have h := F.ok.thin A ha B hb hr
  have he := hf h.compl_mem_cofinite
  refine mem_of_superset (inter_mem he (inter_mem hfa hfb)) ?_
  rintro x ⟨hx, hxa, hxb⟩
  rcases mem_hull.mp hxa with hx' | hx'
  · exact subset_hull _ ⟨hx', hxb⟩
  rcases mem_hull.mp hxb with hx'' | hx''
  · exact (hx ⟨hx'', hx'⟩).elim
  exact desc_subset_hull _ (desc_inter_subset h ⟨hx', hx''⟩)

end TopologyByExample.LiftHull
