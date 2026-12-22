/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionLeaves

/-!
# Pairs of minimal points

Place two new minimal points below each member of a selected set of
minima. The retraction onto the old order moves only minimal points,
each of which has a least strict upper bound. No new maximal point
appears and no new maximal down beat point is created.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Moving

open Set FastCap FrameOrder

/-- Two new points at each member of a selected subset. -/
inductive Fork {X : Type} (S : Set X)
  | old : X → Fork S
  | tip : S → Bool → Fork S

namespace Fork

variable {X : Type} {S : Set X}

instance [Finite X] : Finite (Fork S) := by
  let f : Fork S → X ⊕ (S × Bool)
    | old x => .inl x
    | tip x i => .inr (x, i)
  apply Finite.of_injective f
  rintro (x | ⟨x, i⟩) (y | ⟨y, j⟩) h
  · exact congrArg old (Sum.inl.inj h)
  · exact (Sum.inl_ne_inr h).elim
  · exact (Sum.inr_ne_inl h).elim
  · have k := Sum.inr.inj (show (Sum.inr (x, i) : X ⊕ S × Bool) = Sum.inr (y, j) from h)
    exact congrArg (fun z : S × Bool ↦ tip z.1 z.2) k

variable [PartialOrder X]

instance : LE (Fork S) where
  le
    | old x, old y => x ≤ y
    | old _, tip _ _ => False
    | tip x _, old y => x.val ≤ y
    | tip x i, tip y j => x = y ∧ i = j

@[simp] theorem old_le {x y : X} : old x ≤ (old y : Fork S) ↔ x ≤ y := Iff.rfl

@[simp] theorem tip_le {x : S} {i : Bool} {y : X} :
    tip x i ≤ old y ↔ x.val ≤ y := Iff.rfl

@[simp] theorem not_le (x : X) (y : S) (i : Bool) : ¬ old x ≤ tip y i := id

@[simp] theorem tips {x y : S} {i j : Bool} :
    tip x i ≤ tip y j ↔ x = y ∧ i = j := Iff.rfl

instance : PartialOrder (Fork S) where
  le_refl x := by cases x <;> simp
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp <;> grind
  le_antisymm x y := by
    cases x <;> cases y <;> simp <;> grind

instance : TopologicalSpace (Fork S) := Topology.upperSet _
instance : Topology.IsUpperSet (Fork S) := ⟨rfl⟩

theorem minimum (x : S) (i : Bool) : IsMin (tip x i) := by
  rintro (y | ⟨y, j⟩) h
  · exact (not_le _ _ _ h).elim
  exact tips.mpr ⟨(tips.mp h).1.symm, (tips.mp h).2.symm⟩

theorem lower (x : S) (i : Bool) : tip x i < old x.val :=
  lt_of_le_not_ge le_rfl (not_le _ _ _)

theorem least {x : S} {i : Bool} {z : Fork S} (h : tip x i < z) : old x.val ≤ z := by
  cases z with
  | old y => exact h.le
  | tip y j => exact (h.not_ge (minimum _ _ h.le)).elim

theorem min_old {x : X} : IsMin (old x : Fork S) ↔ IsMin x ∧ x ∉ S := by
  constructor
  · intro h
    exact ⟨fun _ k ↦ old_le.mp (h (old_le.mpr k)), fun hx ↦
      (lower (⟨x, hx⟩ : S) true).not_ge (h (lower _ _).le)⟩
  rintro ⟨m, hn⟩ (y | ⟨y, j⟩) h
  · exact old_le.mpr (m (old_le.mp h))
  have he := le_antisymm (tip_le.mp h) (m (tip_le.mp h))
  exact (hn (he ▸ y.property)).elim

theorem max_old {x : X} : IsMax (old x : Fork S) ↔ IsMax x := by
  refine ⟨fun h _ k ↦ old_le.mp (h (old_le.mpr k)), ?_⟩
  rintro m (y | ⟨y, j⟩) h
  · exact old_le.mpr (m (old_le.mp h))
  exact (not_le _ _ _ h).elim

/-- Collapse each pair onto its support. -/
def project (S : Set X) : ComparableRetraction (Fork S) X where
  r
    | old x => x
    | tip x _ => x.val
  i := old
  mr := by
    rintro (x | ⟨x, i⟩) (y | ⟨y, j⟩) h
    · exact h
    · exact (not_le _ _ _ h).elim
    · exact h
    · exact (congrArg Subtype.val (tips.mp h).1).le
  mi := fun _ _ h ↦ h
  fix _ := rfl
  comparable := Or.inr (by
    rintro (x | ⟨x, i⟩)
    · exact le_rfl
    exact (lower x i).le)

theorem noBeat (hb : NoBeat X) (hn : ∀ x : X, IsMax x → ¬ IsMin x) :
    NoBeat (Fork S) := by
  rintro (x | ⟨x, i⟩) hx
  · rintro ⟨y, hy, hg⟩
    cases y with
    | old y =>
      exact hb x (max_old.mp hx) ⟨y, lt_of_le_not_ge hy.le hy.not_ge, fun z hz ↦
        hg (old z) (lt_of_le_not_ge hz.le hz.not_ge)⟩
    | tip y j =>
      obtain ⟨z, hz⟩ := not_isMin_iff.mp (hn x (max_old.mp hx))
      exact not_le _ _ _ (hg (old z) (lt_of_le_not_ge hz.le hz.not_ge))
  exact ((lower x i).not_ge (hx (lower x i).le)).elim

theorem not_semi (t : S) : ¬ SemiregularSpace (Fork S) := by
  intro h
  apply not_le t.val t true
  apply FiniteT0.semiregularSpace_iff_common_upper_bounds.mp h
  intro z l
  rcases l.eq_or_lt with rfl | hlt
  · exact ⟨_, le_rfl, (lower _ _).le⟩
  exact ⟨z, least hlt, le_rfl⟩

/-- Only the new tips have a mark. -/
def mark : Fork S → Prop
  | old _ => False
  | tip _ _ => True

theorem marks {D : Prop} (hn : ∀ x : X, IsMax x → ¬ IsMin x)
    (t : S) (hd : (∀ x : X, IsMin x → x ∈ S) ↔ D) :
    Marks (mark (S := S)) False True False D := by
  refine ⟨⟨tip t true, trivial⟩, ⟨old t.val, id⟩, ?_, iff_false_intro ?_,
    iff_true_intro ⟨tip t true, minimum _ _, trivial⟩,
    ⟨old t.val, tip t true, tip t false, (lower _ _).le, (lower _ _).le,
      minimum _ _, minimum _ _, by simp, fun _ ↦ trivial⟩, iff_false_intro ?_, ?_⟩
  · rintro (x | ⟨x, i⟩) l k
    · exact hn x (max_old.mp l) (min_old.mp k).1
    exact (lower x i).not_ge (l (lower x i).le)
  · rintro ⟨x | ⟨x, i⟩, l, k⟩
    · exact k
    exact (lower x i).not_ge (l (lower x i).le)
  · intro k
    have he := k (old t.val) (tip t true) (tip t false) (lower _ _).le (lower _ _).le
      (minimum _ _) trivial (minimum _ _) trivial
    exact Bool.false_ne_true (tip.inj he).2.symm
  rw [← hd]
  constructor
  · exact fun h x mx ↦ by_contra fun ne ↦ h (old x) (min_old.mpr ⟨mx, ne⟩)
  rintro h (x | ⟨x, i⟩) hx
  · exact ((min_old.mp hx).2 (h x (min_old.mp hx).1)).elim
  trivial

/-- Deleting one marked tip leaves a retract of the whole space. -/
theorem no_cuts : ¬ Cuts (mark (S := S)) := by
  classical
  rintro ⟨hc, x | ⟨t, i⟩, hn, hx⟩
  · exact hx
  let a := tip t i
  let f (z : Fork S) := if z = a then old t.val else z
  have hf : Monotone f := by
    intro x y l
    by_cases h : y = a
    · have hx : x = y := le_antisymm l ((show IsMin y from h.symm ▸ minimum t i) l)
      exact hx ▸ le_rfl
    dsimp only [f]
    rw [ite_eq_right h]
    split
    · next e =>
        subst x
        exact least (lt_of_le_of_ne l (Ne.symm h))
    exact l
  have eq : f '' univ = ({a}ᶜ : Set (Fork S)) := by
    ext z
    constructor
    · rintro ⟨u, -, rfl⟩
      change (if u = a then old t.val else u) ≠ a
      split
      · exact fun h ↦ not_le _ _ _ h.le
      assumption
    exact fun h ↦ ⟨z, mem_univ _, ite_eq_right h⟩
  apply hn
  rw [← eq]
  exact isPreconnected_univ.image f
    (Topology.IsUpperSet.monotone_iff_continuous.mp hf).continuousOn

/-- A simultaneous exchange of the tips over every selected point. -/
def flip : Equiv.Perm (Fork S) :=
  let f : Fork S → Fork S
    | old x => old x
    | tip x b => tip x (!b)
  have h : Function.Involutive f := by
    rintro (x | ⟨x, i⟩) <;> simp [f]
  ⟨f, f, h, h⟩

theorem flip_ok : PreservesOrder (flip (S := S)) := by
  rintro (x | ⟨x, i⟩) (y | ⟨y, j⟩)
  · rfl
  · rfl
  · rfl
  change (x = y ∧ (!i) = (!j)) ↔ x = y ∧ i = j
  simp

private theorem maps_old (hb : NoBeat Xᵒᵈ) {e : Equiv.Perm (Fork S)}
    (he : PreservesOrder e) (x : X) : ∃ y, e (old x) = old y := by
  cases eq : e (old x) with
  | old y => exact ⟨y, rfl⟩
  | tip t i =>
    have mx : IsMin (old x : Fork S) := by
      intro z l
      exact (he _ _).mp ((show IsMin (e (old x)) from eq.symm ▸ minimum t i) ((he _ _).mpr l))
    obtain ⟨y, hy⟩ := e.surjective (old t.val)
    have hl : old x < y := by
      rw [lt_iff_le_not_ge, ← he (old x) y, ← he y (old x), eq, hy, ← lt_iff_le_not_ge]
      exact lower t i
    cases y with
    | tip u j => exact (not_le _ _ _ hl.le).elim
    | old y =>
      exfalso
      apply hb (OrderDual.toDual x) (min_old.mp mx).1
      refine ⟨OrderDual.toDual y, lt_of_le_not_ge hl.le hl.not_ge, ?_⟩
      intro z hz
      apply (he (old y) (old (OrderDual.ofDual z))).mp
      rw [hy]
      apply least (x := t) (i := i)
      rw [← eq, lt_iff_le_not_ge, he, he]
      exact ⟨hz.le, hz.not_ge⟩

private theorem fixed [Finite X] (hb : NoBeat Xᵒᵈ) (hr : OrderRigid X)
    {e : Equiv.Perm (Fork S)} (he : PreservesOrder e) (x : X) : e (old x) = old x := by
  choose f hf using maps_old hb he
  have hi : Function.Injective f := fun y z h ↦
    old.inj (e.injective ((hf y).trans ((congrArg old h).trans (hf z).symm)))
  let g := Equiv.ofBijective f ⟨hi, Finite.surjective_of_injective hi⟩
  have hg : PreservesOrder g := by
    intro y z
    change f y ≤ f z ↔ y ≤ z
    rw [← old_le (S := S), ← hf, ← hf, he, old_le]
  exact (hf x).trans (congrArg old (hr g hg x))

/-- In the rigid case the full group only exchanges partners over
individual points. -/
def action [Finite X] {L : Prop} (hb : NoBeat Xᵒᵈ) (hr : OrderRigid X) :
    Action (mark (S := S)) L where
  e := flip
  order := flip_ok
  twice := by
    rintro (x | ⟨x, i⟩)
    · rfl
    cases i <;> rfl
  keep := by rintro (x | ⟨x, i⟩) <;> rfl
  move := by
    rintro (x | ⟨x, i⟩) h
    · exact h.elim
    exact fun k ↦ by simpa [flip] using (tip.inj k).2
  support := by
    rintro _ (x | ⟨x, i⟩) h
    · rfl
    exact (h trivial).elim
  orbit := by
    rintro _ e he (x | ⟨x, i⟩)
    · exact Or.inl (fixed hb hr he x)
    have hm : ∀ z, e (tip x i) ≤ old z ↔ x.val ≤ z := by
      intro z
      rw [← fixed hb hr he z, he, tip_le]
    cases eq : e (tip x i) with
    | old y => exact (not_le y x i (e.injective (eq.trans (fixed hb hr he y).symm)).ge).elim
    | tip y j =>
      simp only [eq, tip_le] at hm
      have hxy : x = y := Subtype.ext (le_antisymm ((hm _).mp le_rfl) ((hm _).mpr le_rfl))
      subst y
      cases i <;> cases j <;> first | exact Or.inl rfl | exact Or.inr rfl

variable [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
  {r : Slices.Row 32} {p s : Bool}

/-- If the original space already has dimension greater than one, all
the required data except for semiregularity are unchanged. -/
theorem body (f : Body X r p s) (hd : r 12 = false) (t : S) : Body (Fork S) r p false := by
  apply f.extend (project S)
  · exact fun k ↦ (Bool.false_ne_true (hd.symm.trans (f.dim.mp k))).elim
  · exact iff_of_false (not_semi t) Bool.false_ne_true
  apply Contracts.of_minimal (project S)
  · rintro (x | ⟨x, i⟩)
    · exact le_rfl
    exact (lower _ _).le
  rintro (x | ⟨x, i⟩) h
  · exact (h rfl).elim
  exact minimum _ _

end Fork

end TopologyByExample.FinitePoset.Extended.Moving
