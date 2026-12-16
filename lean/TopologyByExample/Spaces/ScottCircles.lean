/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteHomotopyExamples
import all TopologyByExample.Theorems.PairLoops

/-!
# A Scott space containing small essential circles

Two increasing chains have a common supremum and additional maximal points above
successive initial segments. Each level carries a retract homeomorphic to the
four-point circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ScottCircles

/-- The labels of the two chains. -/
abbrev Label := Multiplicative (ZMod 2)

/-- The maximal points and the two chains of ordinary points. -/
inductive Point
  | tip (i : Option ℕ)
  | pt (s : Label) (n : ℕ)

open Point

instance : Countable Point := by
  let f : Point → Option ℕ ⊕ (Label × ℕ)
    | tip i => .inl i
    | pt s n => .inr (s, n)
  exact Function.Injective.countable (f := f) (by
    rintro (_ | _) (_ | _) <;> simp [f])

instance : Nontrivial Point := ⟨tip none, pt 1 0, by simp⟩

/-- A chain point precedes the common supremum and all tips at its own or later levels. -/
def rel : Point → Point → Prop
  | tip i, tip j => i = j
  | tip _, pt _ _ => False
  | pt s n, pt t m => s = t ∧ n ≤ m
  | pt _ _, tip none => True
  | pt _ n, tip (some m) => n ≤ m

variable {s t : Label} {n m : ℕ} {x y z : Point}

private theorem rel_self (x : Point) : rel x x := by cases x <;> simp [rel]

private theorem rel_trans (h : rel x y) (g : rel y z) : rel x z := by
  cases y with
  | tip i =>
    cases z with
    | pt _ _ => contradiction
    | tip j => rw [← show i = j from g]; exact h
  | pt t m =>
    cases x with
    | tip _ => contradiction
    | pt s n =>
      cases z with
      | tip i => cases i with
        | none => trivial
        | some k => exact h.2.trans g
      | pt u k => exact ⟨h.1.trans g.1, h.2.trans g.2⟩

private theorem rel_antisymm (h : rel x y) (g : rel y x) : x = y := by
  cases x <;> cases y <;> simp only [rel] at *
  · exact congrArg tip h
  · rw [h.1, le_antisymm h.2 g.2]

private theorem rel_all (h : ∀ n, rel (pt s n) x) : rel (tip none) x := by
  cases x with
  | pt t m => exact (Nat.not_succ_le_self m (h (m + 1)).2).elim
  | tip i => cases i with
    | none => rfl
    | some m => exact (Nat.not_succ_le_self m (h (m + 1))).elim

instance : TopologicalSpace Point where
  IsOpen U := (∀ x ∈ U, ∀ y, rel x y → y ∈ U) ∧ (∀ s, tip none ∈ U → ∃ n, pt s n ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun _ hx _ h ↦ ⟨hu.1 _ hx.1 _ h, hv.1 _ hx.2 _ h⟩, fun s hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 s hs.1
    obtain ⟨m, hm⟩ := hv.2 s hs.2
    exact ⟨max n m, hu.1 _ hn _ ⟨rfl, le_max_left _ _⟩, hv.1 _ hm _ ⟨rfl, le_max_right _ _⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun _ ⟨u, hu, hx⟩ _ h ↦ ⟨u, hu, (hs u hu).1 _ hx _ h⟩, ?_⟩
    rintro s ⟨u, hu, hx⟩
    obtain ⟨n, hn⟩ := (hs u hu).2 s hx
    exact ⟨n, u, hu, hn⟩

private theorem spec_iff : SpecLE x y ↔ rel x y := by
  rw [specLE_iff_forall_isOpen]
  refine ⟨fun h ↦ ?_, fun g _ ho hx ↦ ho.1 _ hx _ g⟩
  have ho : IsOpen {z | ¬rel z y} := by
    refine ⟨fun a ha b hab hby ↦ ha (rel_trans hab hby), fun s hs ↦ ?_⟩
    exact not_forall.mp (fun g ↦ hs (rel_all g))
  by_contra hn
  exact h _ ho hn (rel_self y)

instance : T0Space Point := (t0Space_iff_inseparable _).mpr fun _ _ h ↦
  rel_antisymm (spec_iff.mp (specLE_iff_specializes.mpr h.symm.specializes))
    (spec_iff.mp (specLE_iff_specializes.mpr h.specializes))

private theorem directed_cases {D : Set Point} (hne : D.Nonempty) (hd : DirectedOn SpecLE D) :
    (∃ x ∈ D, IsSpecLUB D x) ∨
    (IsSpecLUB D (tip none) ∧ ∃ s, ∀ n, ∃ m ≥ n, pt s m ∈ D) := by
  by_cases hg : ∃ x ∈ D, IsSpecLUB D x
  · exact .inl hg
  right
  have no (i) : tip i ∉ D := by
    intro hi
    refine hg ⟨_, hi, fun x hx ↦ ?_, fun y h ↦ h _ hi⟩
    obtain ⟨y, _, h, g⟩ := hd _ hi _ hx
    have e : y = tip i := by
      have hy := spec_iff.mp h
      cases y with
      | pt _ _ => contradiction
      | tip j => exact congrArg tip (Eq.symm hy)
    exact e ▸ g
  obtain ⟨a, ha⟩ := hne
  cases a with
  | tip i => exact (no i ha).elim
  | pt s k =>
    have sub (d) (h : d ∈ D) : ∃ j, d = pt s j := by
      obtain ⟨b, hb, h₁, h₂⟩ := hd _ ha _ h
      cases b with
      | tip i => exact (no i hb).elim
      | pt t m =>
        have h₃ : s = t := (spec_iff.mp h₁).1
        subst t
        cases d with
        | tip i => exact (no i h).elim
        | pt t n => exact ⟨n, by rw [(show t = s from (spec_iff.mp h₂).1)]⟩
    have late (n) : ∃ m ≥ n, pt s m ∈ D := by
      by_contra! g
      have hf : {j | pt s j ∈ D}.Finite := (finite_lt_nat n).subset fun j hj ↦
        lt_of_not_ge fun h ↦ g j h hj
      obtain ⟨l, hl, hmax⟩ := hf.exists_maximal ⟨k, ha⟩
      refine hg ⟨pt s l, hl, fun d h ↦ ?_, fun _ h ↦ h _ hl⟩
      obtain ⟨j, rfl⟩ := sub d h
      exact spec_iff.mpr ⟨rfl, le_of_not_gt fun h' ↦ h'.not_ge (hmax h h'.le)⟩
    refine ⟨⟨fun d h ↦ ?_, fun y hy ↦ spec_iff.mpr (rel_all (s := s) ?_)⟩, s, late⟩
    · obtain ⟨j, rfl⟩ := sub d h
      exact spec_iff.mpr trivial
    · intro n
      obtain ⟨m, hm, h⟩ := late n
      exact rel_trans (y := pt s m) ⟨rfl, hm⟩ (spec_iff.mp (hy _ h))

instance : ScottTopologySpace Point where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn hd a ha hu ↦ ?_⟩
      rcases directed_cases hn hd with ⟨x, hx, hl⟩ | ⟨hl, s, hs⟩
      · exact ⟨_, hx, ho.1 _ hu _ (spec_iff.mp (ha.2 _ hl.1))⟩
      obtain ⟨n, hn⟩ := ho.2 s (ho.1 _ hu _ (spec_iff.mp (ha.2 _ hl.1)))
      obtain ⟨m, hm, hD⟩ := hs n
      exact ⟨_, hD, ho.1 _ hn _ ⟨rfl, hm⟩⟩
    · rintro ⟨hu, hd⟩
      refine ⟨fun _ hx _ h ↦ isSaturated_iff_forall_specLE.mp hu _ hx _ (spec_iff.mpr h),
        fun s hs ↦ ?_⟩
      have hdir : DirectedOn SpecLE (range (pt s)) := by
        rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
        exact ⟨_, mem_range_self (max i j), spec_iff.mpr ⟨rfl, le_max_left _ _⟩,
          spec_iff.mpr ⟨rfl, le_max_right _ _⟩⟩
      have hl : IsSpecLUB (range (pt s)) (tip none) := by
        constructor
        · rintro _ ⟨n, rfl⟩
          exact spec_iff.mpr trivial
        · exact fun _ h ↦ spec_iff.mpr (rel_all fun n ↦ spec_iff.mp (h _ (mem_range_self n)))
      obtain ⟨_, ⟨n, rfl⟩, hh⟩ := hd _ (range_nonempty _) hdir _ hl hs
      exact ⟨n, hh⟩

instance : DSpace Point where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    obtain ⟨x, hx⟩ : ∃ x, IsSpecLUB D x := by
      rcases directed_cases hn hd with ⟨x, _, h⟩ | ⟨h, _⟩
      · exact ⟨x, h⟩
      exact ⟨_, h⟩
    refine ⟨x, hx, mem_closure_iff.mpr fun U hu h ↦ ?_⟩
    obtain ⟨d, hd, hU⟩ := ((ScottTopologySpace.isOpen_iff_isScottOpenSpec U).mp hu).2 D hn hd x hx h
    exact ⟨d, hU, hd⟩

/-- The two least chain points already force a subcover. -/
theorem compact : CompactSpace Point := by
  classical
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_⟩
  obtain ⟨t, ht⟩ := (finite_range (fun s ↦ pt s 0)).isCompact.elim_finite_subcover U hu
    ((subset_univ _).trans hcov)
  refine ⟨t, fun x _ ↦ ?_⟩
  obtain ⟨s, hs⟩ : ∃ s, rel (pt s 0) x := by
    cases x with
    | tip i => exact ⟨1, by cases i <;> simp [rel]⟩
    | pt s n => exact ⟨s, rfl, Nat.zero_le n⟩
  obtain ⟨i, hi, hu'⟩ := mem_iUnion₂.mp (ht (mem_range_self s))
  exact mem_biUnion hi ((hu i).1 _ hu' x hs)

open TwoTops

private def branch (n : ℕ) : TwoTops Label → Point
  | a => tip none
  | b => tip (some n)
  | TwoTops.lower s => pt s n

private def collapse (n : ℕ) : Point → TwoTops Label
  | tip none => a
  | tip (some m) => if m = n then b else a
  | pt s m => if m ≤ n then lower s else a

private theorem retract (n : ℕ) : Function.LeftInverse (collapse n) (branch n) := by
  rintro (_ | _ | s) <;> simp [branch, collapse]

private theorem continuous_branch (n : ℕ) : Continuous (branch n) := by
  apply continuous_def.mpr
  intro U hu s hs
  exact ⟨hu.1 (pt s n) hs (tip none) trivial, hu.1 (pt s n) hs (tip (some n)) le_rfl⟩

private theorem continuous_collapse (n : ℕ) : Continuous (collapse n) := by
  apply continuous_def.mpr
  intro U hu
  constructor
  · intro x hx y hy
    change collapse n x ∈ U at hx
    change collapse n y ∈ U
    cases x with
    | tip i =>
      cases y with
      | pt _ _ => contradiction
      | tip j => exact (show i = j from hy) ▸ hx
    | pt s m =>
      have ha : a ∈ U := by
        by_cases hm : m ≤ n
        · exact (hu s (by simpa [collapse, hm] using hx)).1
        simpa [collapse, hm] using hx
      cases y with
      | tip i =>
        cases i with
        | none => exact ha
        | some j =>
          by_cases h : j = n
          · subst j
            have hm : m ≤ n := hy
            simpa [collapse] using (hu s (by simpa [collapse, hm] using hx)).2
          simpa [collapse, h] using ha
      | pt t j =>
        obtain ⟨rfl, hm⟩ : s = t ∧ m ≤ j := hy
        by_cases h : j ≤ n
        · simpa [collapse, h, hm.trans h] using hx
        simpa [collapse, h] using ha
  intro s h
  exact ⟨n + 1, by simpa [mem_preimage, collapse] using h⟩

/-- Each level and the common supremum carry a retract homeomorphic to the pseudocircle. -/
theorem circle_retract (n : ℕ) :
    ∃ i : C(TwoTops Label, Point), ∃ r : C(Point, TwoTops Label), Function.LeftInverse r i ∧
      i a = tip none ∧ i b = tip (some n) ∧ ∀ s, i (lower s) = pt s n :=
  ⟨⟨branch n, continuous_branch n⟩, ⟨collapse n, continuous_collapse n⟩,
    retract n, rfl, rfl, fun _ ↦ rfl⟩

/-- Every point belongs to a path connected four-point subspace through the common tip. -/
theorem pathConnected : PathPreconnectedSpace Point := by
  have h : PathPreconnectedSpace (TwoTops Label) := TwoTops.pathConnected
  have hj (n : ℕ) (x : TwoTops Label) : Joined (tip none) (branch n x) :=
    (h.joined a x).map (continuous_branch n)
  have hh (v : Point) : Joined (tip none) v := by
    cases v with
    | tip i => cases i with
      | none => exact Joined.refl _
      | some n => exact hj n b
    | pt s n => exact hj n (lower s)
  exact ⟨fun x y ↦ (hh x).symm.trans (hh y)⟩

/-- Every neighbourhood of the common tip contains a retract carrying an essential loop. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple Point := by
  intro h
  obtain ⟨V, hv, hc⟩ := h (tip none)
  obtain ⟨U, hu, ho, hh⟩ := mem_nhds_iff.mp hv
  have hlate : ∀ᶠ n : ℕ in Filter.atTop, ∀ s, pt s n ∈ U := by
    rw [Filter.eventually_all]
    intro s
    obtain ⟨m, hm⟩ := ho.2 s hh
    exact (Filter.eventually_ge_atTop m).mono fun n hn ↦ ho.1 _ hm _ ⟨rfl, hn⟩
  obtain ⟨n, hn⟩ := hlate.exists
  have hi : ∀ v, branch n v ∈ V := by
    rintro (_ | _ | s)
    · exact hu hh
    · exact hu (ho.1 _ (hn 1) (tip (some n)) le_rfl)
    exact hu (hn s)
  have hs : Subsingleton (FundamentalGroup (TwoTops Label) a) := by
    apply LocalHomotopy.subsingleton_of_loops
    intro p
    exact LocalHomotopy.contract_section ⟨branch n, continuous_branch n⟩
      ⟨collapse n, continuous_collapse n⟩ (retract n) a V hc p (fun _ ↦ hi _)
  obtain ⟨f, hf⟩ := TwoTops.quotient (G := Label)
  exact not_subsingleton Label hf.subsingleton

end TopologyByExample.ScottCircles
