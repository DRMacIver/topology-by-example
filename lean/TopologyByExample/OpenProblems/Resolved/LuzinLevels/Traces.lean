/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LuzinLevels.Sample
public import TopologyByExample.OpenProblems.Resolved.LuzinLevels.Hierarchy

/-!
# Borel traces on the leaf space

A Borel set differs by a countable set from the trace of an open set of full
colorings. The rank of a node bounds the cost of testing its color, so these
approximations give the upper bound for the order of the leaf space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.LuzinLevels.Sample

open Set TopologicalSpace PorterWoodsMonkSetTheory

variable {ι : Type} [LinearOrder ι] [Countable ι] [WellFoundedLT ι]
  {a : ι} (S : Sample a)

/-- The Baire property in the finer topology gives countable error on the sample. -/
lemma approximate {A : Set S.Space} (ha : IsBorelSet A) :
    ∃ U : Set (proper a), IsOpen U ∧ (S.coloring ⁻¹' U \ A).Countable ∧
      (A \ S.coloring ⁻¹' U).Countable := by
  let M := {B : Set S.Space | ∃ U : Set (proper a), IsOpen U ∧
    (S.coloring ⁻¹' U \ B).Countable ∧ (B \ S.coloring ⁻¹' U).Countable}
  refine ha M ?_ ?_ ?_
  · intro B hb
    obtain ⟨V, hv, rfl⟩ := S.embedding.isInducing.isOpen_iff.mp hb
    let r (x : proper a) (s : {s // rank a s = ⊥}) := x.val s.val
    have hr : Continuous r :=
      continuous_pi fun t ↦ (continuous_apply t.val).comp continuous_subtypeVal
    refine ⟨r ⁻¹' V, hv.preimage hr, ?_, ?_⟩ <;>
      change (S.read ⁻¹' V \ S.read ⁻¹' V).Countable <;> simp
  · rintro A ⟨U, hu, h₁, h₂⟩
    have hf := S.few (isClosed_frontier (s := Uᶜ)) (interior_frontier hu.isClosed_compl)
    rw [hu.isClosed_compl.frontier_eq] at hf
    refine ⟨interior Uᶜ, isOpen_interior, h₂.mono ?_, (h₁.union hf).mono ?_⟩
    · exact fun x hx ↦ ⟨not_not.mp hx.2, interior_subset hx.1⟩
    · intro x hx
      by_cases h : S.coloring x ∈ U
      · exact .inl ⟨h, hx.1⟩
      · exact .inr ⟨h, hx.2⟩
  · intro f hf
    choose U hu h₁ h₂ using hf
    refine ⟨⋃ i, U i, isOpen_iUnion hu, (countable_iUnion h₁).mono ?_,
      (countable_iUnion h₂).mono ?_⟩
    · rintro x ⟨hx, hn⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i, hi, fun h ↦ hn (mem_iUnion.mpr ⟨i, h⟩)⟩
    · rintro x ⟨hx, hn⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i, hi, fun h ↦ hn (mem_iUnion.mpr ⟨i, h⟩)⟩

/-- Equality at a prescribed vertex, tested on the leaf space. -/
@[expose] def test (s : Node ι) (k : ℕ) := {x : S.Space | (S.coloring x).val s = k}

lemma leaf_test {s : Node ι} (hs : rank a s = ⊥) (k : ℕ) :
    IsClopen (S.test s k) := by
  have hc : Continuous (fun x : S.Space ↦ (S.coloring x).val s) :=
    (continuous_apply (⟨s, hs⟩ : {t // rank a t = ⊥})).comp S.embedding.continuous
  exact ⟨(isClosed_discrete {k}).preimage hc, (isOpen_discrete {k}).preimage hc⟩

omit [WellFoundedLT ι] in
lemma recursive_test {s : Node ι} (hs : rank a s ≠ ⊥) (k : ℕ) :
    (S.test s k)ᶜ = ⋃ n, S.test (child a s n) k := by
  ext x
  rw [mem_iUnion]
  refine ⟨S.full _ (S.coloring_mem x) _ hs k, ?_⟩
  rintro ⟨n, hn⟩ hx
  exact (S.coloring x).property _ _ ⟨hs, n, rfl⟩ (Eq.trans hx (Eq.symm hn))

variable {L : ι → Set (Set S.Space)} (hL : Hierarchy L)
include hL

lemma test_rank (s : Node ι) (k : ℕ) {j : ι} (hj : rank a s ≤ j) :
    (S.test s k)ᶜ ∈ L j := by
  induction s using WellFounded.induction (wellFounded_lt.onFun (f := rank a))
      generalizing j with
  | h s ih =>
    by_cases hs : rank a s = ⊥
    · exact hL.basic _ (S.leaf_test hs _).1.isOpen_compl
    rw [S.recursive_test hs]
    by_cases h : ∃ i, i < j
    · obtain ⟨i, hi⟩ := h
      refine (hL j _).mpr (.inr ⟨_, fun n ↦ ?_, rfl⟩)
      have ht := child_rank a hs n
      have hlt := ht.trans_le hj
      cases e : rank a (child a s n) with
      | bot => exact ⟨i, hi, ih _ ht (e.trans_le bot_le)⟩
      | coe l =>
        rw [e] at hlt
        exact ⟨l, WithBot.coe_lt_coe.mp hlt, ih _ ht e.le⟩
    · apply hL.basic
      apply isOpen_iUnion
      intro n
      have ht := (child_rank a hs n).trans_le hj
      have he : rank a (child a s n) = ⊥ := by
        cases e : rank a (child a s n) with
        | bot => rfl
        | coe l =>
          rw [e] at ht
          exact (h ⟨l, WithBot.coe_lt_coe.mp ht⟩).elim
      exact (S.leaf_test he _).2

omit hL [WellFoundedLT ι] [Countable ι] in
private lemma bound {D : Set (Node ι)} (hd : D.Finite) {i : ι} (hi : i < a) :
    ∃ j, i ≤ j ∧ j < a ∧ ∀ s ∈ D, rank a s ≤ j := by
  induction D, hd using Set.Finite.induction_on with
  | empty => exact ⟨i, le_rfl, hi, by simp⟩
  | @insert s D _ _ ih =>
    obtain ⟨j, hj, ha, hb⟩ := ih
    have hr := rank_lt a s
    cases e : rank a s with
    | bot =>
      refine ⟨j, hj, ha, ?_⟩
      rintro _ (rfl | ht)
      · rw [e]; exact bot_le
      · exact hb _ ht
    | coe k =>
      rw [e] at hr
      refine ⟨max j k, hj.trans (le_max_left _ _),
        max_lt ha (WithBot.coe_lt_coe.mp hr), ?_⟩
      rintro _ (rfl | ht)
      · rw [e]; exact WithBot.coe_le_coe.mpr (le_max_right _ _)
      · exact (hb _ ht).trans (WithBot.coe_le_coe.mpr (le_max_left _ _))

private lemma cylinder {i j : ι} (hi : i < j) (hj : j < a)
    (x : proper a) {D : Set (Node ι)} (hd : D.Finite) {E : Set S.Space} (he : E.Countable) :
    (S.coloring ⁻¹' cyl x D \ E) ∈ L a := by
  obtain ⟨l, hl, hla, hb⟩ := bound hd hj
  have eq : (S.coloring ⁻¹' cyl x D)ᶜ = ⋃ s : D, (S.test s.val (x.val s.val))ᶜ := by
    ext y
    simp only [mem_compl_iff, mem_preimage, cyl, mem_ofPred_eq, test, mem_iUnion,
      Subtype.exists, not_forall]
  have : Countable D := hd.countable.to_subtype
  refine (hL a _).mpr (.inr ⟨fun _ ↦ S.coloring ⁻¹' cyl x D \ E,
    fun _ ↦ ⟨l, hla, ?_⟩, (iUnion_const _).symm⟩)
  rw [Set.compl_sdiff, eq, union_comm]
  exact hL.union (hi.trans_le hl)
    (hL.unions (hi.trans_le hl) (fun s ↦ S.test_rank hL _ _ (hb s.val s.property)))
    (hL.small (hi.trans_le hl) he)

lemma upper {i j : ι} (hi : i < j) (hj : j < a) {A : Set S.Space} (ha : IsBorelSet A) :
    A ∈ L a := by
  obtain ⟨U, hu, h₁, h₂⟩ := S.approximate ha
  choose D hd hsub using fun x : U ↦ cyl_basis hu x.property
  let C (x : U) := cyl x.val (D x)
  obtain ⟨T, ht, eq⟩ := TopologicalSpace.isOpen_iUnion_countable C
    (fun x ↦ cyl_open _ (hd x))
  have tot : (⋃ x : T, C x.val) = U := by
    rw [iUnion_subtype, eq]
    exact Subset.antisymm (iUnion_subset hsub) fun x hx ↦
      mem_iUnion.mpr ⟨⟨x, hx⟩, cyl_self _ _⟩
  let B := S.coloring ⁻¹' U
  have sub : A = (⋃ t : T, S.coloring ⁻¹' C t.val \ (B \ A)) ∪ (A \ B) := by
    rw [← iUnion_sdiff, ← preimage_iUnion, tot]
    change A = (B \ (B \ A)) ∪ (A \ B)
    ext
    simp only [mem_union, mem_sdiff]
    tauto
  rw [sub]
  have : Countable T := ht.to_subtype
  exact hL.union hj (hL.unions hj (fun t ↦ S.cylinder hL hi hj _ (hd t.val) h₁))
    (hL.small hj h₂)

end TopologyByExample.OpenProblems.Resolved.LuzinLevels.Sample
