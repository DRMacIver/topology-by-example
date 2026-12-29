/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileWeakSheets
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A finite-to-one closed image without a point-countable weak base

Weak neighborhoods assigned at the copies of the Cantor square have to
meet a fixed countable set there. This leaves countably many such
neighborhoods. An open set can omit one isolated point in each row.
Consequently the countable family has a refinement missing all tags on
some row. Every weak neighborhood assigned at an original point of that
row must then meet a countable set of tags attached to the row. The same
argument in the opposite direction, this time with these neighborhoods
included, gives the contradiction.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.WeakSheets

open SpmAndArxivSurveys

private theorem sep {p q : P} (hne : p ≠ q) : ∃ n, box n p ≠ box n q := by
  by_contra! h
  refine hne (Prod.ext (funext fun i ↦ ?_) (funext fun i ↦ ?_))
  · simpa [box, cut] using congrArg (fun t : P ↦ t.1 i) (h (i + 1))
  · simpa [box, cut] using congrArg (fun t : P ↦ t.2 i) (h (i + 1))

private theorem sep_all {p q : P} (hne : p ≠ q) (hne' : ∀ m, p ≠ box m q) :
    ∃ n, box n p ≠ box n q ∧ ∀ m, box n p ≠ box n (box m q) := by
  obtain ⟨l, hl⟩ := sep hne
  choose k hk using fun m ↦ sep (hne' m)
  let n := max l ((Finset.range l).sup k)
  have ln : l ≤ n := le_max_left _ _
  refine ⟨n, fun e ↦ hl (box_congr ln e), fun m e ↦ ?_⟩
  rcases le_or_gt l m with h | h
  · exact hl ((box_congr ln e).trans (box_le h q))
  exact hk m (box_congr ((Finset.le_sup (f := k) (Finset.mem_range.mpr h)).trans
    (le_max_right _ _)) e)

private def trace (k : ℕ) (p : P) : Set Y :=
  range fun n : ℕ ↦ Y.layer k (box n p)

private theorem outside_trace (k : ℕ) (p : P) :
    IsOpen (insert (Y.layer k p) (trace k p))ᶜ := by
  rw [test]
  intro d x hx
  cases x with
  | tag a m b =>
    refine ⟨0, fun z hz ↦ ?_⟩
    exact (show z = .tag a m b from hz).symm ▸ hx
  | base q =>
    refine ⟨k + 1, fun z hz h ↦ ?_⟩
    rcases h with h | ⟨n, h⟩ <;> cases z <;>
      simp only [lift, reduceCtorEq, Y.layer.injEq] at h
    · exact (Nat.not_succ_le_self k) (h.1 ▸ hz.1)
    · exact (Nat.not_succ_le_self k) (h.1 ▸ hz.1)
  | layer l q =>
    by_cases e : l = k
    · subst l
      have hq : q ≠ p := fun e ↦ hx (Or.inl (congrArg (Y.layer k) e))
      have hq' (m : ℕ) : q ≠ box m p := fun e ↦ hx (Or.inr ⟨m, congrArg (Y.layer k) e.symm⟩)
      obtain ⟨n, hn, hn'⟩ := sep_all hq hq'
      refine ⟨n, fun z hz h ↦ ?_⟩
      rcases h with h | ⟨m, h⟩ <;> cases z <;>
        simp only [lift, reduceCtorEq, Y.layer.injEq] at h
      · exact hn (hz.2.symm.trans (congrArg (box n) h.2))
      · exact hn' m (hz.2.symm.trans (congrArg (box n) h.2.symm))
    refine ⟨k + 1, fun z hz h ↦ ?_⟩
    rcases h with h | ⟨m, h⟩ <;> cases z <;>
      simp only [lift, reduceCtorEq, Y.layer.injEq] at h
    · exact hz.1.elim (fun a ↦ e (a.symm.trans h.1))
        (fun a ↦ Nat.not_succ_le_self k (h.1 ▸ a.2))
    · exact hz.1.elim (fun a ↦ e (a.symm.trans h.1.symm))
        (fun a ↦ Nat.not_succ_le_self k (h.1 ▸ a.2))

variable {C : Y → Set (Set Y)}

private theorem meet_trace (hc : IsWeakBase C) (k : ℕ) (p : P)
    {U : Set Y} (hu : U ∈ C (.layer k p)) : ∃ n, Y.layer k (box n p) ∈ U := by
  by_contra! h
  have ho : IsOpen (trace k p)ᶜ := by
    apply (hc.2 _).mpr
    intro y hy
    by_cases e : y = Y.layer k p
    · subst y
      refine ⟨U, hu, ?_⟩
      rintro _ hw ⟨n, rfl⟩
      exact h n hw
    obtain ⟨W, hw, hs⟩ := (hc.2 _).mp (outside_trace k p) y
      (fun h ↦ h.elim e hy)
    exact ⟨W, hw, hs.trans (compl_subset_compl.mpr (subset_insert _ _))⟩
  obtain ⟨n, hn⟩ := (test _).mp ho false (.layer k p)
    (by
      rintro ⟨m, hm⟩
      change Y.layer k (box m p) = .layer k p at hm
      exact h m (hm.symm ▸ (hc.1 _).2.1 _ hu))
  exact hn (.layer k (box n p)) ⟨Or.inl rfl, box_le le_rfl _⟩ ⟨n, rfl⟩

private def copies (C : Y → Set (Set Y)) : Set (Set Y) :=
  ⋃ k, ⋃ p, C (.layer k p)

private theorem countable_copies (hc : IsWeakBase C) (hp : IsPointCountableSet (⋃ y, C y)) :
    (copies C).Countable := by
  refine (countable_iUnion fun k ↦ countable_iUnion fun n ↦
    (box_countable n).biUnion fun p _ ↦ hp (Y.layer k p)).mono ?_
  intro U hu
  obtain ⟨k, p, h⟩ := mem_iUnion₂.mp hu
  obtain ⟨n, hn⟩ := meet_trace hc _ _ h
  exact mem_iUnion₂.mpr ⟨k, n, mem_iUnion₂.mpr
    ⟨_, mem_range_self p, mem_iUnion.mpr ⟨_, h⟩, hn⟩⟩


private def avoid (d : Bool) (f : K → ℕ) : Set Y :=
  {y | match y with
    | .tag e a m _ => e = d → f a ≤ m
    | _ => True}

private theorem open_avoid (d : Bool) (f : K → ℕ) : IsOpen (avoid d f) := by
  rw [test]
  intro e x hx
  cases x with
  | base p =>
    refine ⟨f (row e p), fun z hz ↦ ?_⟩
    cases z with
    | base q => trivial
    | layer m q => trivial
    | tag a m b =>
      intro _
      rw [hz.2.1]
      exact hz.1
  | layer k p =>
    refine ⟨0, fun z hz ↦ ?_⟩
    cases z with
    | base q => trivial
    | layer m q => trivial
    | tag a m b => exact False.elim hz
  | tag a m b =>
    refine ⟨0, fun z hz ↦ ?_⟩
    exact (show z = .tag a m b from hz).symm ▸ hx

private def rows (d : Bool) (U : Set Y) : Set K :=
  {a | ∃ m b, Y.tag d a m b ∈ U}

private theorem diagonal (d : Bool) {L : Set (Set Y)} (hl : L.Countable) :
    ∃ (a : K) (f : K → ℕ), ∀ U ∈ L, U ⊆ avoid d f → a ∉ rows d U := by
  classical
  let S := {U ∈ L | (rows d U).Finite}
  have hS : (⋃ U ∈ S, rows d U).Countable :=
    (hl.mono (show S ⊆ L from sep_subset _ _)).biUnion fun _ h ↦ h.2.countable
  obtain ⟨a, ha⟩ : ∃ a, a ∉ ⋃ U ∈ S, rows d U := by
    by_contra! hall
    obtain ⟨v, hv⟩ := hS.exists_eq_range ⟨_, hall (fun _ ↦ false)⟩
    obtain ⟨n, hn⟩ := show (fun n ↦ !(v n n)) ∈ range v from hv ▸ hall _
    have h := congrFun hn n
    simp at h
  let T := {U ∈ L | a ∈ rows d U}
  by_cases he : T.Nonempty
  swap
  · exact ⟨a, fun _ ↦ 0, fun U h _ h' ↦ he ⟨U, h, h'⟩⟩
  obtain ⟨u, hu⟩ := (hl.mono (show T ⊆ L from sep_subset _ _)).exists_eq_range he
  have hi (n : ℕ) : (rows d (u n)).Infinite := by
    have h : u n ∈ T := hu.symm ▸ mem_range_self n
    exact fun hfin ↦ ha (mem_iUnion₂.mpr ⟨u n, ⟨h.1, hfin⟩, h.2⟩)
  choose pick hp ho using fun n (F : Finset K) ↦ (hi n).exists_notMem_finset F
  let F : ℕ → Finset K := Nat.rec ∅ (fun n G ↦ insert (pick n G) G)
  have hF : Monotone F := monotone_nat_of_le_succ fun n ↦ Finset.subset_insert _ _
  let r (n : ℕ) := pick n (F n)
  have hn {i j : ℕ} (h : i < j) : r i ≠ r j := by
    intro e
    have hr : r i ∈ F (i + 1) := Finset.mem_insert_self _ _
    exact ho j (F j) (show r j ∈ F j by rw [← e]; exact hF (Nat.succ_le_of_lt h) hr)
  have hr : Function.Injective r := by
    intro i j e
    exact le_antisymm (not_lt.mp fun h ↦ hn h e.symm) (not_lt.mp fun h ↦ hn h e)
  choose m b hm using fun n ↦ show ∃ m b, Y.tag d (r n) m b ∈ u n from hp n (F n)
  let f := Function.extend r (fun n ↦ m n + 1) (fun _ ↦ 0)
  refine ⟨a, f, fun U huL hU haU ↦ ?_⟩
  obtain ⟨n, rfl⟩ := show U ∈ range u from hu ▸ (show U ∈ T from ⟨huL, haU⟩)
  have hle : f (r n) ≤ m n := hU (hm n) rfl
  rw [show f (r n) = m n + 1 from hr.extend_apply _ _ _] at hle
  exact Nat.not_succ_le_self _ hle


private def safe (d : Bool) (p : P) : Set Y :=
  {z | match z with
    | .base q => q ≠ p
    | .layer _ q => q ≠ p
    | .tag e a m b => e = d → a = row d p → b ≠ cut m (col d p)}

private theorem open_safe (d : Bool) (p : P) : IsOpen (safe d p) := by
  rw [test]
  intro e x hx
  cases x with
  | tag a m b =>
    refine ⟨0, fun z hz ↦ ?_⟩
    exact (show z = .tag a m b from hz).symm ▸ hx
  | layer k q =>
    obtain ⟨n, hn⟩ := sep (show q ≠ p from hx)
    refine ⟨n, fun z hz ↦ ?_⟩
    cases z with
    | base r => exact fun h ↦ hn (hz.symm.trans (congrArg (box n) h))
    | layer m r => exact fun h ↦ hn (hz.2.symm.trans (congrArg (box n) h))
    | tag a m b => exact False.elim hz
  | base q =>
    obtain ⟨n, hn⟩ := sep (show q ≠ p from hx)
    refine ⟨n, fun z hz ↦ ?_⟩
    cases z with
    | base r => exact fun h ↦ hn ((row_box hz.1 hz.2).symm.trans (congrArg (box n) h))
    | layer m r =>
      exact fun h ↦ hn ((row_box hz.2.1 hz.2.2).symm.trans (congrArg (box n) h))
    | tag a m b =>
      intro h ha hb
      subst e
      exact hn (row_box (hz.2.1.symm.trans ha)
        (hz.2.2.symm.trans ((congrArg (cut n) hb).trans (cut_le hz.1 _))))

private def path (d : Bool) (p : P) (m : ℕ) : Y :=
  .tag d (row d p) m (cut m (col d p))

private theorem meets (hc : IsWeakBase C) {d : Bool} {p : P}
    {f : K → ℕ} (h : ∀ U ∈ copies C, U ⊆ avoid d f → row d p ∉ rows d U)
    {U : Set Y} (hu : U ∈ C (.base p)) : ∃ m, path d p m ∈ U := by
  by_contra! hm
  let V := (range (path d p))ᶜ
  have ho : IsOpen V := by
    apply (hc.2 _).mpr
    intro y hy
    cases y with
    | layer k q =>
      obtain ⟨W, hw, hs⟩ := (hc.2 _).mp (open_avoid d f) (Y.layer k q) trivial
      refine ⟨W, hw, ?_⟩
      rintro _ hW ⟨m, rfl⟩
      exact h _ (mem_iUnion₂.mpr ⟨k, q, hw⟩) hs ⟨m, _, hW⟩
    | base q =>
      by_cases e : q = p
      · subst q
        refine ⟨U, hu, ?_⟩
        rintro _ hU ⟨m, rfl⟩
        exact hm m hU
      obtain ⟨W, hw, hs⟩ := (hc.2 _).mp (open_safe d p) (Y.base q) e
      refine ⟨W, hw, ?_⟩
      rintro _ hW ⟨m, rfl⟩
      exact hs hW rfl rfl rfl
    | tag e a m b =>
      have ht : IsOpen ({Y.tag e a m b} : Set Y) := by
        rw [test]
        intro i x hx
        change lift i x = Y.tag e a m b at hx
        cases x with
        | base q => cases hx
        | layer k q => cases hx
        | tag a' m' b' =>
          refine ⟨0, fun z hz ↦ ?_⟩
          exact (show z = .tag a' m' b' from hz).symm ▸ hx
      obtain ⟨W, hw, hs⟩ := (hc.2 _).mp ht _ rfl
      exact ⟨W, hw, hs.trans (singleton_subset_iff.mpr hy)⟩
  obtain ⟨n, hn⟩ := (test _).mp ho d (.base p) (by rintro ⟨m, he⟩; cases he)
  exact hn (.tag (row d p) n (cut n (col d p))) ⟨le_rfl, rfl, cut_le le_rfl _⟩ ⟨n, rfl⟩


/-- No weak base of the quotient is point-countable. -/
public theorem obstruction (hc : IsWeakBase C) : ¬ IsPointCountableSet (⋃ y, C y) := by
  intro hp
  have hL := countable_copies hc hp
  obtain ⟨a, f, hf⟩ := diagonal false hL
  let R := ⋃ b : K, C (Y.base (a, b))
  have hR : R.Countable := by
    refine (countable_iUnion fun m ↦ (cut_countable m).biUnion
      fun b _ ↦ hp (Y.tag false a m b)).mono ?_
    intro U hu
    obtain ⟨b, hb⟩ := mem_iUnion.mp hu
    obtain ⟨n, hn⟩ := meets hc (d := false) (p := (a, b)) (f := f) hf hb
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr
      ⟨_, mem_range_self b, mem_iUnion.mpr ⟨_, hb⟩, hn⟩⟩
  obtain ⟨b, g, hg⟩ := diagonal true (hL.union hR)
  obtain ⟨U, hu, hs⟩ := (hc.2 _).mp (open_avoid true g) (Y.base (a, b)) trivial
  obtain ⟨m, hm⟩ := meets hc (d := true) (p := (a, b)) (f := g)
    (fun V hv ↦ hg V (Or.inl hv)) hu
  exact hg U (Or.inr (mem_iUnion.mpr ⟨b, hu⟩)) hs ⟨m, _, hm⟩

/-- TBE-OP-4375, negative as stated without separation assumptions. -/
public theorem op4375 : ¬ LinZhangPointCountableWeakBaseFiniteToOneClosedImage := by
  intro h
  obtain ⟨C, hc, hp⟩ := h X Y proj cont closed onto finite ⟨_, weak, pc⟩
  exact obstruction hc hp

assert_standard_axioms op4375

end TopologyByExample.OpenProblems.Resolved.WeakSheets
