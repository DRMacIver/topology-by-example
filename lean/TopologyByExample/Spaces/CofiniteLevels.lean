/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenSetCount
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
import Mathlib.Order.WellFounded

/-!
# Tails of countable rows with finite deletions

Inclusion of neighbourhoods up to finite error recovers the ordering
of the rows. Every homeomorphism must preserve this order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.CofiniteLevels

/-- Countably many countably infinite rows. -/
def Space := ℕ × ℕ

/-- The index of a point's row. -/
def level (x : Space) := Prod.fst x

/-- All rows starting at the given one. -/
def tail (n : ℕ) := {x : Space | n ≤ level x}

instance : Countable Space := inferInstanceAs (Countable (ℕ × ℕ))
instance : Nontrivial Space := inferInstanceAs (Nontrivial (ℕ × ℕ))

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, (tail (level x) \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx := by
    rw [sdiff_inter]
    exact (hu x hx.1).union (hv x hx.2)
  isOpen_sUnion T ht x hx := by
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hx
    exact (ht U hu x h).subset fun _ hz ↦ ⟨hz.1, fun hm ↦ hz.2 (subset_sUnion_of_mem hu hm)⟩

instance : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp fun y _ ↦ ?_⟩
  rw [sdiff_compl]
  exact (finite_singleton x).subset inter_subset_right

private def row (n j : ℕ) : Space := (n, j)

private theorem infinite_row (n : ℕ) : (range (row n)).Infinite :=
  infinite_range_of_injective fun _ _ h ↦ (Prod.mk.inj h).2

private theorem self_tail (x : Space) : x ∈ tail (level x) :=
  show level x ≤ level x from le_rfl

private theorem open_tail (n : ℕ) : IsOpen (tail n) := by
  intro x hx
  have h : tail (level x) ⊆ tail n := fun _ hy ↦ le_trans (show n ≤ level x from hx) hy
  exact finite_empty.subset fun _ hz ↦ (hz.2 (h hz.1)).elim

theorem hyperconnected : PreirreducibleSpace Space := by
  refine PreirreducibleSpace.of_forall_nonempty_inter fun U V hu hv ⟨x, hx⟩ ⟨y, hy⟩ ↦ ?_
  let n := max (level x) (level y)
  have hi := (infinite_row n).sdiff ((hu x hx).union (hv y hy))
  obtain ⟨_, ⟨j, rfl⟩, h⟩ := hi.nonempty
  refine ⟨row n j, ?_, ?_⟩
  · exact by_contra fun hn ↦ h (.inl ⟨le_max_left (level x) (level y), hn⟩)
  exact by_contra fun hn ↦ h (.inr ⟨le_max_right (level x) (level y), hn⟩)

private theorem lowest {S : Set Space} (hs : S.Nonempty) : ∃ x ∈ S, ∀ y ∈ S, level x ≤ level y := by
  classical
  obtain ⟨a, ha⟩ := hs
  have h : ∃ n, ∃ x ∈ S, level x = n := ⟨_, a, ha, rfl⟩
  obtain ⟨x, hx, he⟩ := Nat.find_spec h
  exact ⟨x, hx, fun y hy ↦ he.trans_le (Nat.find_min' h ⟨y, hy, rfl⟩)⟩

theorem noInfiniteDiscrete : NoInfiniteDiscreteSubspace Space := by
  refine ⟨fun D hd ↦ ?_⟩
  rcases D.eq_empty_or_nonempty with rfl | hn
  · exact finite_empty
  obtain ⟨x, hx, hl⟩ := lowest hn
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hm : x ∈ U := (he.symm.subset (mem_singleton x)).1
  refine ((hu x hm).insert x).subset fun y hy ↦ ?_
  by_cases h : y ∈ U
  · exact .inl (he.subset ⟨h, hy⟩)
  exact .inr ⟨hl y hy, h⟩

theorem countablyManyOpen : CountablyManyOpenSets Space := by
  classical
  let f (t : ℕ × Finset Space) := tail t.1 \ (t.2 : Set Space)
  have hc : {U : Set Space | IsOpen U}.Countable := by
    refine ((countable_range f).insert ∅).mono fun U h ↦ ?_
    rcases U.eq_empty_or_nonempty with rfl | hn
    · exact .inl rfl
    obtain ⟨x, hx, hl⟩ := lowest hn
    have hs : U ⊆ tail (level x) := fun y hy ↦ hl y hy
    have he := (show IsOpen U from h) x hx
    refine .inr ⟨(level x, he.toFinset), ?_⟩
    change tail (level x) \ (he.toFinset : Set Space) = U
    rw [he.coe_toFinset]
    exact Subset.antisymm (fun _ h ↦ by_contra fun hn ↦ h.2 ⟨h.1, hn⟩)
      (fun _ h ↦ ⟨hs h, fun hn ↦ hn.2 h⟩)
  have := hc.to_subtype
  exact Function.Injective.countable (f := fun U : Opens Space ↦
    (⟨U, U.isOpen⟩ : {U : Set Space | IsOpen U})) fun _ _ h ↦ SetLike.coe_injective
      (congrArg Subtype.val h)

/-- Comparison of open neighbourhoods modulo finite sets. -/
private def Below (x y : Space) : Prop :=
  ∀ U : Set Space, IsOpen U → x ∈ U → ∃ V, IsOpen V ∧ y ∈ V ∧ (V \ U).Finite

private theorem below_iff {x y : Space} : Below x y ↔ level x ≤ level y := by
  constructor
  · intro h
    obtain ⟨V, hv, hy, hf⟩ := h _ (open_tail _) (self_tail x)
    by_contra! hn
    refine infinite_row (level y) (((hv y hy).union hf).subset ?_)
    rintro _ ⟨j, rfl⟩
    by_cases hm : row (level y) j ∈ V
    · exact .inr ⟨hm, hn.not_ge⟩
    exact .inl ⟨show level y ≤ level y from le_rfl, hm⟩
  intro h U hu hx
  exact ⟨_, open_tail _, self_tail y,
    (hu x hx).subset fun _ ht ↦ ⟨h.trans ht.1, ht.2⟩⟩

private theorem below_map (e : Space ≃ₜ Space) {x y : Space} (h : Below x y) :
    Below (e x) (e y) := by
  intro U hu hx
  obtain ⟨V, hv, hy, hf⟩ := h _ (hu.preimage e.continuous) hx
  refine ⟨_, e.isOpenMap V hv, mem_image_of_mem _ hy, (hf.image e).subset ?_⟩
  rintro _ ⟨⟨a, ha, rfl⟩, hm⟩
  exact ⟨a, ⟨ha, hm⟩, rfl⟩

private theorem compare (e : Space ≃ₜ Space) {x y : Space} (h : level x ≤ level y) :
    level (e x) ≤ level (e y) :=
  below_iff.mp (below_map e (below_iff.mpr h))

private theorem increasing (e : Space ≃ₜ Space) {x y : Space} (h : level x < level y) :
    level (e x) < level (e y) := by
  exact lt_of_not_ge fun hn ↦ h.not_ge (by simpa using compare e.symm hn)

private theorem level_le (e : Space ≃ₜ Space) (x : Space) : level x ≤ level (e x) := by
  have hm : StrictMono fun n ↦ level (e (row n 0)) := fun _ _ h ↦ increasing e h
  exact (hm.le_apply (x := level x)).trans (compare e (show level (row (level x) 0) ≤ level x
    from le_rfl))

/-- All homeomorphisms respect the ordering of the rows and therefore fix each row. -/
theorem level_eq (e : Space ≃ₜ Space) (x : Space) : level (e x) = level x :=
  le_antisymm (by simpa using level_le e.symm (e x)) (level_le e x)

theorem not_finitelyManyOrbits : ¬ FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  obtain ⟨n, hn⟩ := (hs.image level).exists_notMem
  obtain ⟨a, ha, e, hm⟩ := he (row n 0)
  have hh := level_eq e a
  rw [hm] at hh
  exact hn ⟨a, ha, hh.symm⟩

end TopologyByExample.CofiniteLevels
