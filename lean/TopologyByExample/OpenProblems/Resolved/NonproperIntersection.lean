/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import Mathlib.Data.Set.List

/-!
# Nonproperness of a nonstabilizing intersection of ideals

For each ideal, the conditions belonging to it form a dense open set.
A master condition over a countable set containing all these families
would be covered modulo the intersection ideal by countably many sets
from each ideal. Thus the master condition itself would belong to the
intersection ideal, contradicting positivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.NonproperIntersection

open IdealForcing

private theorem hull {α : Type} (F : List α → α) {S : Set α} (hs : S.Countable) :
    ∃ M : Set α, M.Countable ∧ S ⊆ M ∧ ∀ l : List α, (∀ x ∈ l, x ∈ M) → F l ∈ M := by
  let step (A : Set α) := A ∪ F '' {l : List α | ∀ x ∈ l, x ∈ A}
  let A (n : ℕ) := step^[n] S
  have he (n : ℕ) : A (n + 1) = step (A n) := Function.iterate_succ_apply' _ _ _
  have hm : Monotone A := monotone_nat_of_le_succ fun n ↦ by
    rw [he]
    exact subset_union_left
  have hc (n : ℕ) : (A n).Countable := by
    induction n with
    | zero => exact hs
    | succ n ih =>
      rw [he]
      have := ih.to_subtype
      apply ih.union
      rw [← range_list_map_coe]
      exact (countable_range _).image _
  refine ⟨⋃ n, A n, countable_iUnion hc, subset_iUnion A 0, ?_⟩
  intro l hl
  have hb : ∃ n, ∀ x ∈ l, x ∈ A n := by
    induction l with
    | nil => exact ⟨0, by simp⟩
    | cons a l ih =>
      obtain ⟨m, ha⟩ := mem_iUnion.mp (hl a List.mem_cons_self)
      obtain ⟨n, hn⟩ := ih fun x hx ↦ hl _ (List.mem_cons_of_mem _ hx)
      refine ⟨max m n, ?_⟩
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hm (le_max_left _ _) ha
      exact hm (le_max_right _ _) (hn _ hx)
  obtain ⟨n, hn⟩ := hb
  apply subset_iUnion A (n + 1)
  rw [he]
  exact Or.inr ⟨l, hn, rfl⟩

variable {X : Type} {J : Set (Set X)}

private theorem binary (hj : IsSigmaIdealOn J) {A B : Set X} (ha : A ∈ J) (hb : B ∈ J) :
    A ∪ B ∈ J := by
  let f (i : ℕ) := if i = 0 then A else B
  refine hj.2.2.1 _ _ (hj.2.2.2 f fun i ↦ ?_) ?_
  · unfold f
    split <;> assumption
  rintro x (hx | hx)
  · exact mem_iUnion.mpr ⟨0, hx⟩
  exact mem_iUnion.mpr ⟨1, hx⟩

private theorem enlarge (hj : IsSigmaIdealOn J) {A B : Set X}
    (ha : A \ B ∈ J) (hb : B ∈ J) : A ∈ J := by
  apply hj.2.2.1 _ _ (binary hj ha hb)
  intro x hx
  by_cases h : x ∈ B
  · exact Or.inr h
  exact Or.inl ⟨hx, h⟩

variable [TopologicalSpace X]

private theorem cover (hj : IsSigmaIdealOn J) (D : Set (Set X)) (hc : D.Countable)
    (hs : ∀ d ∈ D, IsBorelSet d ∧ d ∈ J) :
    ∃ U : Set X, IsBorelSet U ∧ U ∈ J ∧ ∀ d ∈ D, d ⊆ U := by
  obtain ⟨f, hf⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  have h (n : ℕ) : IsBorelSet (f n) ∧ f n ∈ J := by
    have he : f n ∈ insert ∅ D := hf.symm ▸ mem_range_self n
    rcases he with he | he
    · rw [he]
      exact ⟨fun _ ho _ _ ↦ ho _ isOpen_empty, hj.1⟩
    exact hs _ he
  refine ⟨⋃ n, f n, fun S ho hco hu ↦ hu _ (fun n ↦ (h n).1 S ho hco hu),
    hj.2.2.2 _ (fun n ↦ (h n).2), ?_⟩
  intro d hd
  have he : d ∈ insert ∅ D := Or.inr hd
  rw [hf] at he
  obtain ⟨n, rfl⟩ := he
  exact subset_iUnion _ n

/-- If every ideal captures a dense set of conditions, the intersection is improper
as a forcing notion. Neither monotonicity nor a Polish presentation is needed. -/
public theorem nonproper (Is : ℕ → Set (Set X)) (hi : ∀ n, IsSigmaIdealOn (Is n))
    (hd : ∀ B : Set X, IsBorelSet B → B ∉ ⋂ n, Is n →
      ∀ n, ∃ C : Set X, IsBorelSet C ∧ C ⊆ B ∧ C ∈ Is n ∧ C ∉ ⋂ n, Is n) :
    ¬ IsProperIdealForcing X (⋂ n, Is n) := by
  let I := ⋂ n, Is n
  let P := IdealPoset X I
  let D (n : ℕ) : Set P := {p | p.val ∈ Is n}
  have hpos : univ ∉ I := fun h ↦ (hi 0).2.1 (mem_iInter.mp h 0)
  have hzero : ∅ ∈ I := mem_iInter.mpr fun n ↦ (hi n).1
  let p : P := ⟨univ, fun _ ho _ _ ↦ ho _ isOpen_univ, hpos⟩
  intro hp
  obtain ⟨F, hf⟩ := hp (range D) (by
    rintro _ ⟨n, rfl⟩
    constructor
    · intro q
      obtain ⟨C, hc, hs, hc', h⟩ := hd q.val q.property.1 q.property.2 n
      refine ⟨⟨C, hc, h⟩, hc', ?_⟩
      change C \ q.val ∈ I
      rwa [sdiff_eq_empty.mpr hs]
    intro d h q hq
    exact enlarge (hi n) (mem_iInter.mp hq n) h)
  let S : Set (P ⊕ Set P) := insert (.inl p) (range fun n ↦ .inr (D n))
  have hs : S.Countable := (countable_range _).insert _
  obtain ⟨M, hm, hsm, hc⟩ := hull F hs
  obtain ⟨q, _, hq⟩ := hf M hm hc p (hsm (mem_insert _ _))
  apply q.property.2
  refine mem_iInter.mpr fun n ↦ ?_
  let A := D n ∩ Sum.inl ⁻¹' M
  have ha : A.Countable := (hm.preimage Sum.inl_injective).mono inter_subset_right
  obtain ⟨U, hu, hu', hcov⟩ := cover (hi n) (Subtype.val '' A) (ha.image _) (by
    rintro _ ⟨a, h, rfl⟩
    exact ⟨a.property.1, h.1⟩)
  apply enlarge (hi n) _ hu'
  suffices q.val \ U ∈ I from mem_iInter.mp this n
  by_contra hn
  let := borel X
  have : BorelSpace X := ⟨rfl⟩
  let r : P := ⟨q.val \ U,
    borel_iff.mpr ((borel_iff.mp q.property.1).diff (borel_iff.mp hu)), hn⟩
  have hle : IdealLe r q := by
    change (q.val \ U) \ q.val ∈ I
    rwa [sdiff_eq_empty.mpr sdiff_subset]
  have hmem : Sum.inr (D n) ∈ M := hsm (Or.inr (mem_range_self n))
  obtain ⟨d, hd, hdm, w, hwr, hwd⟩ := hq _ (mem_range_self n) hmem r hle
  have hsub : d.val ⊆ U := hcov _ ⟨d, ⟨hd, hdm⟩, rfl⟩
  apply w.property.2
  refine mem_iInter.mpr fun m ↦ ?_
  apply (hi m).2.2.1 _ _ (binary (hi m) (mem_iInter.mp hwr m) (mem_iInter.mp hwd m))
  intro x hx
  by_cases h : x ∈ d.val
  · exact Or.inl ⟨hx, fun hr ↦ hr.2 (hsub h)⟩
  exact Or.inr ⟨hx, h⟩

/-- TBE-OP-1322. The forcing fails properness in ZFC. -/
public theorem proved :
    PorterWoodsMonkSetTheory.DecreasingNonstabilizingIntersectionProperIdealsCollapsesOmegaOne :=
  fun _ _ Is _ hi _ hd ↦ nonproper Is (fun n ↦ (hi n).1) hd

end TopologyByExample.OpenProblems.Resolved.NonproperIntersection
