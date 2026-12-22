/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionCanopyModels
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Adding separated moving minima

Give each selected maximal point a new minimal predecessor. Each new
minimum lies below exactly one other point, so their principal filters
are disjoint. The old minima remain unchanged, and if each selected
maximum was a leaf, its principal ideal now has just two minima.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Moving

open Set FastCap Decoration FrameOrder FiniteT0

/-- The sites for lower leaves, written in the dual order. -/
def sites {X : Type} (P : X → Prop) : Set Xᵒᵈ := {x | P (OrderDual.ofDual x)}

/-- One new minimum under each selected point. -/
abbrev Arms {X : Type} (P : X → Prop) := (Decoration Xᵒᵈ (sites P))ᵒᵈ

namespace Arms

variable {X : Type} {P : X → Prop} {A B L : Prop}

/-- The old points. -/
def old (P : X → Prop) (x : X) : Arms P := of (OrderDual.toDual x)

/-- The new minimum corresponding to one of the selected points. -/
def foot (t : sites P) : Arms P := top t

theorem old_inj : Function.Injective (old P) := fun _ _ h ↦ of_injective h

theorem foot_inj : Function.Injective (foot (P := P)) := fun _ _ h ↦ top.inj h

theorem cases {Q : Arms P → Prop} (h : ∀ x, Q (old P x)) (k : ∀ t, Q (foot t))
    (z : Arms P) : Q z := by
  change Decoration Xᵒᵈ (sites P) at z
  cases z with
  | of x => exact h (OrderDual.ofDual x)
  | top t => exact k t

/-- Marks separately retained on the old sites and the new minima. -/
def mark (P : X → Prop) (A B : Prop) (z : Arms P) : Prop :=
  match (show Decoration Xᵒᵈ (sites P) from z) with
  | of x => A ∧ P (OrderDual.ofDual x)
  | top _ => B

variable [PartialOrder X]

theorem old_le {x y : X} : old P x ≤ old P y ↔ x ≤ y := Iff.rfl

theorem foot_le {t : sites P} {x : X} :
    foot t ≤ old P x ↔ OrderDual.ofDual t.val ≤ x := Iff.rfl

theorem not_le (x : X) (t : sites P) : ¬ old P x ≤ foot t := not_top_le_of _ _

theorem minimum (t : sites P) : IsMin (foot t) := Decoration.isMax_top t

theorem max_old {x : X} : IsMax (old P x) ↔ IsMax x :=
  isMin_of (S := sites P) (p := OrderDual.toDual x)

theorem lt (t : sites P) : foot t < old P (OrderDual.ofDual t.val) :=
  lt_of_le_not_ge (foot_le.mpr le_rfl) (not_le _ _)

/-- Project the new points onto their supports. -/
def project (P : X → Prop) : ComparableRetraction (Arms P) X where
  r := (collapse (sites P)).r
  i := old P
  mr := fun _ _ l ↦ (collapse (sites P)).mr l
  mi := fun _ _ l ↦ old_le.mpr l
  fix _ := rfl
  comparable := Or.inr (cases (fun _ ↦ le_rfl) (fun _ ↦ foot_le.mpr le_rfl))

theorem min_old (h : ∀ u, P u → IsMax u) (hn : ∀ u : X, IsMax u → ¬ IsMin u)
    {x : X} : IsMin (old P x) ↔ IsMin x := by
  refine ⟨fun k _ l ↦ old_le.mp (k (old_le.mpr l)), ?_⟩
  intro k z
  revert z
  apply cases
  · exact fun _ l ↦ old_le.mpr (k (old_le.mp l))
  intro t l
  have e : OrderDual.ofDual t.val = x := (h _ t.property).eq_of_le (foot_le.mp l)
  exact (hn _ (h _ t.property) (e.symm ▸ k)).elim

theorem noBeat (hn : ∀ u : X, IsMax u → ¬ IsMin u)
    (hb : ∀ x, ¬ P x → IsMax x → ¬ IsDownBeatPoint x) :
    NoBeat (Arms P) := by
  apply cases
  · intro x mx
    have m := max_old.mp mx
    rintro ⟨z, l, g⟩
    revert z
    apply cases
    · intro y l g
      by_cases k : P x
      · let t : sites P := ⟨OrderDual.toDual x, k⟩
        exact l.not_ge (foot_le.mp (g (foot t) (lt t)))
      exact hb x k m ⟨y, lt_of_le_not_ge l.le l.not_ge,
        fun w hw ↦ g (old P w) (lt_of_le_not_ge hw.le hw.not_ge)⟩
    intro t _ g
    obtain ⟨y, hy⟩ := not_isMin_iff.mp (hn x m)
    exact not_le y t (g (old P y) (lt_of_le_not_ge hy.le hy.not_ge))
  exact fun t m ↦ ((lt t).not_ge (m (lt t).le)).elim

/-- Deleting the old support isolates the new point. -/
theorem separates (h : ∀ u, P u → IsMax u) (x : X) (hx : P x)
    {y : X} (hy : y ≠ x) : Separates (old P x) := by
  let t : sites P := ⟨OrderDual.toDual x, hx⟩
  refine ⟨fun z ↦ z = foot t, ⟨_, fun l ↦ not_le _ _ l.ge, rfl⟩,
    ⟨old P y, fun l ↦ hy (old_inj l), fun l ↦ not_le _ _ l.le⟩, ?_⟩
  intro u v _ hv k
  constructor
  · rintro rfl
    revert v
    apply cases
    · exact fun _ n l ↦ (n (congrArg _ ((h _ hx).eq_of_le (foot_le.mp l)).symm)).elim
    exact fun _ _ l ↦ le_antisymm (minimum _ l) l
  rintro rfl
  exact le_antisymm k (minimum _ k)

/-- If old marks and new marks are both retained then all the original
orbit information is preserved. -/
def action (e : Action P L) (hb : L → NoBeat Xᵒᵈ) (ha : L → A) (hk : L → B) :
    Action (mark P A B) L := by
  let g : Equiv.Perm Xᵒᵈ := e.e
  have hg : PreservesOrder g := fun x y ↦ e.order y x
  have hc : ∀ x, g x ∈ sites P ↔ x ∈ sites P := fun _ ↦ e.keep _
  let f : Equiv.Perm (Arms P) := extend g hc
  refine ⟨f, fun x y ↦ preservesOrder_extend hc hg y x, ?_, ?_, ?_, ?_, ?_⟩
  · apply cases
    · exact fun x ↦ congrArg (old P) (e.twice x)
    exact fun t ↦ congrArg foot (Subtype.ext (e.twice _))
  · apply cases
    · exact fun x ↦ and_congr_right' (e.keep x)
    exact fun _ ↦ Iff.rfl
  · apply cases
    · exact fun x h k ↦ e.move x h.2 (old_inj k)
    exact fun t _ k ↦ e.move _ t.property (congrArg Subtype.val (foot_inj k))
  · intro l
    apply cases
    · exact fun x h ↦ congrArg _ (e.support l x (fun k ↦ h ⟨ha l, k⟩))
    exact fun _ h ↦ (h (hk l)).elim
  intro l u hu
  have hu' : PreservesOrder (α := Decoration Xᵒᵈ (sites P)) u := fun x y ↦ hu y x
  obtain ⟨v, hv, hh, _⟩ := Rigidify.restrict (Rigidify.semi_old (hb l)) hu'
  have k (x : X) : v (OrderDual.toDual x) = OrderDual.toDual x ∨
      v (OrderDual.toDual x) = g (OrderDual.toDual x) :=
    e.orbit l v (fun x y ↦ hv y x) x
  apply cases
  · intro x
    exact (k x).imp (fun j ↦ (hh _).trans (congrArg of j))
      (fun j ↦ (hh _).trans (congrArg of j))
  intro t
  obtain ⟨w, hw, j⟩ := Rigidify.leaves hu' hv hh t
  exact (k (OrderDual.ofDual t.val)).imp
    (fun y ↦ hw.trans (congrArg top (Subtype.ext (j.symm.trans y))))
    (fun y ↦ hw.trans (congrArg top (Subtype.ext (j.symm.trans y))))

theorem marks (h : ∀ u, P u → IsMax u) (hn : ∀ u : X, IsMax u → ¬ IsMin u)
    (hab : A ∨ B) {b x : X} (mb : IsMin b) (l : b ≤ x) (hx : P x) :
    Marks (mark P A B) A B True False := by
  let t : sites P := ⟨OrderDual.toDual x, hx⟩
  have ob := (min_old h hn).mpr mb
  have nb : ¬ mark P A B (old P b) := fun k ↦ hn _ (h _ k.2) mb
  have low (z : Arms P) (mz : IsMin z) (hz : mark P A B z) : B ∧ ∃ u, z = foot u := by
    revert z
    apply cases
    · exact fun y k j ↦ (hn y (h _ j.2) ((min_old h hn).mp k)).elim
    exact fun u _ j ↦ ⟨j, u, rfl⟩
  refine ⟨hab.elim (fun k ↦ ⟨old P x, k, hx⟩) (fun k ↦ ⟨foot t, k⟩), ⟨_, nb⟩,
    ?_, ?_, ⟨fun ⟨_, k, j⟩ ↦ (low _ k j).1, fun k ↦ ⟨foot t, minimum _, k⟩⟩,
    ⟨old P x, foot t, old P b, (lt t).le, l, minimum _, ob, fun k ↦ not_le _ _ k.le, id⟩,
    iff_true_intro ?_, iff_false_intro (fun k ↦ nb (k _ ob))⟩
  · apply cases
    · exact fun y k j ↦ hn _ (max_old.mp k) ((min_old h hn).mp j)
    exact fun u k ↦ ((lt u).not_ge (k (lt u).le)).elim
  · refine ⟨?_, fun k ↦ ⟨old P x, max_old.mpr (h x hx), k, hx⟩⟩
    rintro ⟨z, mz, hz⟩
    revert z
    apply cases
    · exact fun _ _ j ↦ j.1
    exact fun u k ↦ ((lt u).not_ge (k (lt u).le)).elim
  intro z u v lu lv mu pu mv pv
  obtain ⟨a, rfl⟩ := (low u mu pu).2
  obtain ⟨d, rfl⟩ := (low v mv pv).2
  apply congrArg foot
  apply Subtype.ext
  have h₁ : OrderDual.ofDual a.val = (project P).r z := (h _ a.property).eq_of_le
    ((project P).mr lu)
  have h₂ : OrderDual.ofDual d.val = (project P).r z := (h _ d.property).eq_of_le
    ((project P).mr lv)
  exact h₁.trans h₂.symm

variable [TopologicalSpace (Arms P)] [Topology.IsUpperSet (Arms P)]

theorem not_semi (h : ∀ u, P u → IsMax u) {x : X} (hx : P x) :
    ¬ SemiregularSpace (Arms P) := by
  intro hs
  let t : sites P := ⟨OrderDual.toDual x, hx⟩
  apply not_le x t
  apply semiregularSpace_iff_common_upper_bounds.mp hs
  apply cases
  · exact fun _ l ↦ ⟨_, le_rfl, old_le.mpr (h x hx (foot_le.mp l))⟩
  intro u l
  exact ⟨_, le_rfl, ((minimum _ l).trans (lt t).le)⟩

variable [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
  {r : Slices.Row 32} {p s : Bool}

theorem dimension (h : ∀ u, P u → IsMax u) (hn : ∀ u : X, IsMax u → ¬ IsMin u)
    (hu : ∀ x, P x → ∃ b, ∀ z, z < x → z = b) (hd : DimAtMostOneSpace X) :
    DimAtMostOneSpace (Arms P) := by
  rw [FinitePoset.dimAtMostOneSpace_iff] at hd ⊢
  apply cases
  · intro x
    by_cases k : P x
    · let t : sites P := ⟨OrderDual.toDual x, k⟩
      obtain ⟨b, hb⟩ := hu x k
      have sub : minimalBelow (old P x) ⊆ {foot t, old P b} := by
        intro z
        revert z
        apply cases
        · intro z hz
          have he : z ≠ x := fun l ↦ hn x (h x k) (l ▸ (min_old h hn).mp hz.1)
          exact Or.inr (congrArg _ (hb z (lt_of_le_of_ne (old_le.mp hz.2) he)))
        exact fun u hz ↦ Or.inl (congrArg foot (Subtype.ext
          ((h _ u.property).eq_of_le (foot_le.mp hz.2))))
      exact (ncard_le_ncard sub).trans_eq (ncard_pair (fun j ↦ not_le b t j.ge))
    have sub : minimalBelow (old P x) ⊆ old P '' minimalBelow x := by
      intro z
      revert z
      apply cases
      · exact fun y hy ↦ ⟨y, ⟨(min_old h hn).mp hy.1, hy.2⟩, rfl⟩
      intro u hu
      have he : OrderDual.ofDual u.val = x := (h _ u.property).eq_of_le (foot_le.mp hu.2)
      exact (k (he ▸ (show P (OrderDual.ofDual u.val) from u.property))).elim
    exact (ncard_le_ncard sub).trans ((ncard_image_le).trans (hd _))
  intro u
  have sub : minimalBelow (foot u) ⊆ {foot u} :=
    fun _ k ↦ le_antisymm k.2 (minimum _ k.2)
  exact (ncard_le_ncard sub).trans (by simp)

theorem body (f : Body X r p s) (h : ∀ u, P u → IsMax u)
    (hn : ∀ u : X, IsMax u → ¬ IsMin u)
    {x : X} (hu : ∀ a, P a → ∃ b, ∀ z, z < a → z = b) (hx : P x) :
    Body (Arms P) r p false := by
  apply f.extend (project P) (dimension h hn hu) (iff_of_false (not_semi h hx) Bool.false_ne_true)
  apply Contracts.of_minimal (project P)
  · exact cases (fun _ ↦ le_rfl) (fun _ ↦ foot_le.mpr le_rfl)
  exact cases (fun _ k ↦ (k rfl).elim) (fun _ _ ↦ minimum _)

end Arms

end TopologyByExample.FinitePoset.Extended.Moving
