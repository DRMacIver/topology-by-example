/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionForkModels

/-!
# Two isolated points over a chosen minimum

Adding a pair of isolated points with the same minimal predecessor makes
it possible to move all marked points without marking any closed point.
A witness to failure of semiregularity remains effective if the attachment
point is chosen away from its lower test point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Moving

open Set FastCap FrameOrder FiniteT0

/-- Two maximal points immediately above a single chosen point. -/
abbrev Canopy {X : Type} (b : X) := (Fork {OrderDual.toDual b})ᵒᵈ

namespace Canopy

variable {X : Type} {b : X} {L : Prop}

/-- The old points of the extended order. -/
def old (b x : X) : Canopy b := Fork.old (OrderDual.toDual x)

/-- Either one of the two maximal tips. -/
def apex (b : X) (i : Bool) : Canopy b := Fork.tip ⟨OrderDual.toDual b, rfl⟩ i

/-- Mark the two new points. -/
def mark (b : X) : Canopy b → Prop := Fork.mark

theorem old_inj : Function.Injective (old b) := fun _ _ h ↦ Fork.old.inj h

theorem apex_inj : Function.Injective (apex b) := fun _ _ h ↦ (Fork.tip.inj h).2

theorem cases {Q : Canopy b → Prop} (h : ∀ x, Q (old b x)) (k : ∀ i, Q (apex b i))
    (z : Canopy b) : Q z := by
  change Fork {OrderDual.toDual b} at z
  cases z with
  | old x => exact h (OrderDual.ofDual x)
  | tip t i =>
    obtain ⟨t, ht⟩ := t
    obtain rfl := mem_singleton_iff.mp ht
    exact k i

variable [PartialOrder X]

theorem old_le {x y : X} : old b x ≤ old b y ↔ x ≤ y := Iff.rfl

theorem le_apex {x : X} {i : Bool} : old b x ≤ apex b i ↔ x ≤ b := Iff.rfl

theorem not_le (x : X) (i : Bool) : ¬ apex b i ≤ old b x :=
  Fork.not_le (S := {OrderDual.toDual b}) (OrderDual.toDual x) ⟨_, rfl⟩ i

theorem max (b : X) (i : Bool) : IsMax (apex b i) :=
  Fork.minimum (S := {OrderDual.toDual b}) ⟨OrderDual.toDual b, rfl⟩ i

theorem lt (b : X) (i : Bool) : old b b < apex b i :=
  lt_of_le_not_ge (le_apex.mpr le_rfl) (not_le _ _)

theorem min_old {x : X} : IsMin (old b x) ↔ IsMin x :=
  Fork.max_old (S := {OrderDual.toDual b}) (x := OrderDual.toDual x)

theorem max_old {x : X} : IsMax (old b x) ↔ IsMax x ∧ x ≠ b :=
  Fork.min_old (S := {OrderDual.toDual b}) (x := OrderDual.toDual x)

theorem below {z : Canopy b} {i : Bool} (h : z < apex b i) : z ≤ old b b :=
  Fork.least (S := {OrderDual.toDual b}) (x := ⟨OrderDual.toDual b, rfl⟩) (i := i)
    (lt_of_le_not_ge h.le h.not_ge)

/-- Collapse the new tips. -/
def project (b : X) : ComparableRetraction (Canopy b) X where
  r := (Fork.project {OrderDual.toDual b}).r
  i := old b
  mr := fun _ _ h ↦ (Fork.project {OrderDual.toDual b}).mr h
  mi := fun _ _ h ↦ old_le.mpr h
  fix _ := rfl
  comparable := Or.inl (cases (fun _ ↦ le_rfl) (fun _ ↦ le_apex.mpr le_rfl))

/-- The order dual preserves the support and the orbit restriction of the motion. -/
def action [Finite X] (hb : NoBeat X) (hg : OrderRigid X) (b : X) :
    Action (mark b) L := by
  have h : OrderRigid Xᵒᵈ := fun e he x ↦ hg e (fun _ _ ↦ he _ _) x
  let a := Fork.action (L := L) (S := {OrderDual.toDual b}) hb h
  exact ⟨a.e, fun x y ↦ a.order y x, a.twice, a.keep, a.move, a.support,
    fun l f hf ↦ a.orbit l f (fun x y ↦ hf y x)⟩

theorem marks (hn : ∀ x : X, IsMax x → ¬ IsMin x)
    {x u v : X} (hu : IsMin u) (hv : IsMin v) (ux : u ≤ x) (vx : v ≤ x) (ne : u ≠ v) :
    Marks (mark b) True False True False := by
  have closed (z : Canopy b) : IsMin z → ¬ mark b z := by
    revert z
    apply cases
    · exact fun _ _ k ↦ k
    exact fun i h ↦ ((lt b i).not_ge (h (lt b i).le)).elim
  refine ⟨⟨apex b true, trivial⟩, ⟨old b b, id⟩, ?_,
    iff_true_intro ⟨apex b true, max _ _, trivial⟩,
    iff_false_intro (fun ⟨z, h, k⟩ ↦ closed z h k),
    ⟨old b x, old b u, old b v, ux, vx, min_old.mpr hu, min_old.mpr hv,
      fun h ↦ ne (old_inj h.symm), False.elim⟩,
    iff_true_intro (fun _ _ _ _ _ h k ↦ (closed _ h k).elim),
    iff_false_intro (fun h ↦ h (old b u) (min_old.mpr hu))⟩
  apply cases
  · exact fun z k h ↦ hn z (max_old.mp k).1 (min_old.mp h)
  exact fun i _ h ↦ (lt b i).not_ge (h (lt b i).le)

variable [TopologicalSpace (Canopy b)] [Topology.IsUpperSet (Canopy b)]

theorem no_cuts : ¬ Cuts (mark b) := by
  classical
  rintro ⟨h, z, k, hz⟩
  revert z
  apply cases
  · exact fun _ _ h ↦ h
  intro i hn _
  let a := apex b i
  let f (z : Canopy b) := if z = a then old b b else z
  have hf : Monotone f := by
    intro x y l
    by_cases h : x = a
    · have hx : x = y := (show IsMax x from h.symm ▸ max b i).eq_of_le l
      exact hx ▸ le_rfl
    dsimp only [f]
    rw [ite_eq_right h]
    split
    · next e =>
        subst y
        exact below (lt_of_le_of_ne l h)
    exact l
  have eq : f '' univ = ({a}ᶜ : Set (Canopy b)) := by
    ext z
    constructor
    · rintro ⟨u, -, rfl⟩
      change (if u = a then old b b else u) ≠ a
      split
      · exact fun h ↦ not_le _ _ h.ge
      assumption
    exact fun h ↦ ⟨z, mem_univ _, ite_eq_right h⟩
  apply hn
  rw [← eq]
  exact isPreconnected_univ.image f
    (Topology.IsUpperSet.monotone_iff_continuous.mp hf).continuousOn

variable [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
  {r : Slices.Row 32} {p s : Bool}

theorem dimension (mb : IsMin b) (hd : DimAtMostOneSpace X) :
    DimAtMostOneSpace (Canopy b) := by
  rw [FinitePoset.dimAtMostOneSpace_iff] at hd ⊢
  apply cases
  · intro z
    have sub : minimalBelow (old b z) ⊆ old b '' minimalBelow z := by
      intro y
      revert y
      apply cases
      · exact fun x h ↦ ⟨x, ⟨min_old.mp h.1, h.2⟩, rfl⟩
      exact fun i h ↦ (not_le z i h.2).elim
    exact (ncard_le_ncard sub).trans ((ncard_image_le).trans (hd z))
  intro i
  have sub : minimalBelow (apex b i) ⊆ {old b b} := by
    intro y
    revert y
    apply cases
    · exact fun _ h ↦ congrArg _ (le_antisymm (le_apex.mp h.2) (mb (le_apex.mp h.2)))
    exact fun j h ↦ ((lt b j).not_ge (h.1 (lt b j).le)).elim
  exact (ncard_le_ncard sub).trans (by simp)

theorem semiregular (nb : ¬ IsMax b) (h : SemiregularSpace X) :
    SemiregularSpace (Canopy b) := by
  rw [semiregularSpace_iff_common_upper_bounds] at h ⊢
  apply cases
  · intro x
    apply cases
    · intro y test
      apply old_le.mpr
      apply h
      intro w l
      obtain ⟨q, h₁, h₂⟩ := test (old b w) (old_le.mpr l)
      exact ⟨(project b).r q, (project b).mr h₁, (project b).mr h₂⟩
    · intro i test
      obtain ⟨q, h₁, h₂⟩ := test _ le_rfl
      exact h₁.trans (max b i h₂)
  intro i
  apply cases
  · intro y test
    obtain ⟨w, l, mw⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := y) trivial
    have hw : IsMax w := fun _ k ↦ mw.2 trivial k
    have k : IsMax (old b w) := max_old.mpr ⟨hw, fun e ↦ nb (e ▸ hw)⟩
    obtain ⟨q, h₁, h₂⟩ := test _ (old_le.mpr l)
    exact (not_le _ _ (h₁.trans (k h₂))).elim
  intro j test
  obtain ⟨q, h₁, h₂⟩ := test _ le_rfl
  exact h₁.trans (max b j h₂)

theorem body {t : Bool} (f : Body X r p s) (mb : IsMin b)
    (hs : SemiregularSpace (Canopy b) ↔ t = true) : Body (Canopy b) r p t := by
  apply f.extend (project b) (dimension mb) hs
  apply Contracts.of_maximal (project b)
  · exact cases (fun _ ↦ le_rfl) (fun _ ↦ le_apex.mpr le_rfl)
  exact cases (fun _ h ↦ (h rfl).elim) (fun _ _ ↦ max _ _)

end Canopy

end TopologyByExample.FinitePoset.Extended.Moving
