/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitFrameSites
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Supplying both a closed and an isolated separating point

Start from any rigid finite order that is neither normal nor extremally
disconnected. A rigid product prepares it for a branch of length two.
Place the branch at one of a pair of closed points with intersecting
principal filters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.FrameOrder

open Set FastCap Decoration FiniteT0

variable {X : Type} [PartialOrder X] {r : Slices.Row 32} {p s : Bool}

/-- Enough sites and separating points to realise all the prescribed markings. -/
def Prepared (r : Slices.Row 32) (p : Bool) : Prop :=
  ∃ (X : Type) (_ : PartialOrder X) (_ : TopologicalSpace X)
    (_ : Topology.IsUpperSet X) (_ : Finite X) (z : Sites X),
    Form X r p false ∧ NoBeat X ∧ Separates z.a ∧ Separates z.b

namespace Lower

variable {a b : X}

theorem separates_a (ha : IsMax a) (hl : b < a) : Separates (old a a) := by
  refine ⟨fun x ↦ x = tip a, ⟨_, fun h ↦ not_le a h.ge, rfl⟩,
    ⟨old a b, fun h ↦ hl.ne (old_inj h), fun h ↦ not_le b h.le⟩, ?_⟩
  intro x y _ hy l
  constructor
  · rintro rfl
    revert y
    apply cases
    · exact fun _ k h ↦ (k (congrArg _ (ha.eq_of_le (tip_le.mp h)).symm)).elim
    exact fun _ _ ↦ rfl
  rintro rfl
  exact le_antisymm l (min a l)

theorem separates_b {c : X} (ha : IsMax a) (hl : b < a)
    (hu : ∀ x, x < a → x = b) (hc : c ≠ b) (hn : c ≠ a) :
    Separates (old a b) := by
  have hca : ¬ c ≤ a := fun k ↦ hc (hu c (lt_of_le_of_ne k hn))
  refine ⟨fun x ↦ x ≤ old a a, ⟨old a a, fun h ↦ hl.ne (old_inj h.symm), le_rfl⟩,
    ⟨old a c, fun h ↦ hc (old_inj h), fun k ↦ hca (old_le.mp k)⟩, ?_⟩
  intro x y hx _ l
  refine ⟨fun h ↦ ?_, l.trans⟩
  revert x
  apply cases
  · intro z hz hzy hza
    by_cases e : z = a
    · subst z
      exact max.mpr ha hzy
    exact (hz (congrArg _ (hu z (lt_of_le_of_ne (old_le.mp hza) e)))).elim
  intro _ l _
  revert y
  apply cases
  · exact fun _ _ l ↦ old_le.mpr (ha (tip_le.mp l))
  exact fun _ _ ↦ tip_le.mpr le_rfl

variable [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]

theorem prepare (h : Form X r p s) (hup : NoBeat Xᵒᵈ)
    (hn : ∀ x : X, IsMax x → ¬ IsMin x)
    (hdown : ∀ x : X, x ≠ a → IsMax x → ¬ IsDownBeatPoint x)
    (ha : IsMax a) (hl : b < a) (hu : ∀ x, x < a → x = b)
    {c d u v w : X} (hmin : IsMin b ∧ IsMin c)
    (hc : c ≠ b) (hd : b ≤ d ∧ c ≤ d)
    (hmax : IsMax u ∧ IsMax v) (hne : u ≠ a ∧ v ≠ a ∧ u ≠ v)
    (hw : ¬ IsMax w ∧ ¬ IsMin w) : Prepared r p := by
  let : TopologicalSpace (Lower a) := Topology.upperSet _
  let : Topology.IsUpperSet (Lower a) := ⟨rfl⟩
  have hh := h.extend (project a) (fun k ↦ h.not_normal (normal hl k))
    (fun k ↦ h.not_extremal (extremal k)) (dimension ha hl hu)
    (rigid hup h.rigid) (iff_of_false (not_semiregular ha) Bool.false_ne_true) contracts
  have hmin' {x : X} (hx : IsMin x) : IsMin (old a x) :=
    (minimum (a := a) (fun l ↦ hl.not_ge (l.trans (hx (hl.le.trans l))))).mpr hx
  have sep : ∀ x : Lower a, IsMax x → ¬ IsMin x := by
    apply cases
    · exact fun z hz k ↦ hn z (max.mp hz) (fun _ l ↦ old_le.mp (k (old_le.mpr l)))
    exact fun k ↦ (not_le a (k (tip_le.mpr le_rfl))).elim
  let z : Sites (Lower a) :=
    { a := old a a, u := old a u, v := old a v, b := old a b, c := old a c,
      t := tip a, w := old a w, r := old a d,
      high := ⟨max.mpr ha, max.mpr hmax.1, max.mpr hmax.2⟩
      low := ⟨hmin' hmin.1, hmin' hmin.2, min a⟩
      separate := sep
      distinct_high := ⟨fun k ↦ hne.1 (old_inj k), fun k ↦ hne.2.1 (old_inj k),
        fun k ↦ hne.2.2 (old_inj k)⟩
      distinct_low := ⟨fun k ↦ hc (old_inj k), fun k ↦ not_le b k.ge,
        fun k ↦ not_le c k.ge⟩
      middle := ⟨fun k ↦ hw.1 (max.mp k), fun k ↦ hw.2 (fun _ l ↦ old_le.mp (k (old_le.mpr l)))⟩
      above := hd }
  exact ⟨_, inferInstance, inferInstance, inferInstance, inferInstance, z, hh,
    noBeat ha hl hdown, separates_a ha hl,
    separates_b ha hl hu hc (fun k ↦ hn _ ha (k ▸ hmin.2))⟩

end Lower

variable [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]

/-- Add leaves above a prescribed subset without changing any of the fixed data. -/
theorem Form.decorate {S : Set X} {t : Bool} (h : Form X r p s) (hb : NoBeat X)
    (hs : SemiregularSpace (Decoration X S) ↔ t = true) :
    Form (Decoration X S) r p t := by
  have : Nontrivial X := h.nontrivial
  have : Nontrivial (Decoration X S) := Function.Injective.nontrivial of_injective
  have hg := hb.decorate (S := S) h.rigid
  have h' := decorated h.row rfl rfl (iff_of_true hg rfl)
    (iff_of_true (abelian hg) rfl) hs (iff_of_true (fixed hg) rfl)
  rw [decorate_twice] at h'
  exact ⟨h', (Contracts.decoration _).trans h.pointed⟩

/-- Place one leaf at a minimum witnessing failure of normality, then one
new minimum below the leaf. -/
theorem Form.prepare (h : Form X r p s) (hup : NoBeat Xᵒᵈ) (hdown : NoBeat X)
    (hn : ∀ x : X, IsMax x → ¬ IsMin x)
    (mid : ∃ w : X, ¬ IsMax w ∧ ¬ IsMin w) : Prepared r p := by
  classical
  have n := h.not_normal
  have e := h.not_extremal
  rw [normalSpace_iff_unique_minimum_below] at n
  rw [extremallyDisconnected_iff_unique_maximum_above] at e
  push Not at n e
  obtain ⟨d, b, c, mb, mc, bd, cd, bc⟩ := n
  obtain ⟨_, u, v, mu, mv, _, _, uv⟩ := e
  obtain ⟨w, hw, hw'⟩ := mid
  let S := ({b} : Set X)
  let a : Decoration X S := top ⟨b, rfl⟩
  have ha : IsMax a := isMax_top _
  have hl : of b < a := lt_of_le_not_ge (of_le_top.mpr le_rfl) (not_top_le_of _ _)
  have hu (x : Decoration X S) (l : x < a) : x = of b := by
    cases x with
    | of x =>
      have hxb : x ≤ b := of_le_top.mp l.le
      exact congrArg _ (le_antisymm hxb (mb hxb))
    | top t => exact (l.not_ge (top_le_top.mpr (top_le_top.mp l.le).symm)).elim
  have hm {x : X} (k : IsMax x) : IsMax (of x : Decoration X S) := by
    rintro (y | t) l
    · exact of_le_of.mpr (k (of_le_of.mp l))
    have eq : x = b := (k.eq_of_le (of_le_top.mp l)).trans t.property
    exact (hn b (eq ▸ k) mb).elim
  have he : ∀ z : Decoration X S, IsMax z → ¬ IsMin z := by
    rintro (x | t) l j
    · exact hn x (fun _ k ↦ of_le_of.mp (l (of_le_of.mpr k))) (isMin_of.mp j)
    exact not_top_le_of t t.val (j (of_le_top.mpr le_rfl))
  have hb : ∀ z : Decoration X S, z ≠ a → IsMax z → ¬ IsDownBeatPoint z := by
    rintro (x | t) ne l
    · rintro ⟨y, hxy, greatest⟩
      cases y with
      | top t => exact not_top_le_of _ _ hxy.le
      | of y =>
        exact hdown x (fun _ k ↦ of_le_of.mp (l (of_le_of.mpr k)))
          ⟨y, lt_of_le_not_ge hxy.le hxy.not_ge, fun z hz ↦
            greatest (of z) (lt_of_le_not_ge hz.le hz.not_ge)⟩
    exact (ne (congrArg top (Subtype.ext t.property))).elim
  exact Lower.prepare (h.decorate (S := S) hdown decide_eq_true_iff.symm)
    (no_beat_upper hup hn) he hb ha hl hu
    ⟨isMin_of.mpr mb, isMin_of.mpr mc⟩ (fun k ↦ bc (of_injective k.symm))
    (d := of d) ⟨bd, cd⟩ ⟨hm mu, hm mv⟩
    ⟨fun k ↦ not_top_le_of _ _ k.ge, fun k ↦ not_top_le_of _ _ k.ge,
      fun k ↦ uv (of_injective k)⟩ (w := of w)
    ⟨fun k ↦ hw (fun _ l ↦ of_le_of.mp (k (of_le_of.mpr l))), fun k ↦ hw' (isMin_of.mp k)⟩

/-- Any rigid seed outside the normal and extremally disconnected classes
can be prepared, including seeds with several components. -/
theorem prepare {u v : Bool} (hr : Pointed r u v p)
    (hn : r 8 = false) (he : r 11 = false) (hg : r 6 = true) : Prepared r p := by
  obtain ⟨A, _, _, _, h, _, _, hp⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  obtain ⟨Y, _, _, _, _, _, _, _, hy, hu, _, _⟩ := Marker.trivial
  let : Topology.IsUpperSet (Single.Space A × Y) := Topology.IsUpperSet.prod
  have h' := Form.single h hp hn he hg
  have hl : ShortLeaves (Single.Space A) := short (fun _ _ ↦ trivial)
  have hs : ∀ x : Single.Space A, IsMax x → ¬ IsMin x := by
    rintro (x | t) hx hm
    · exact not_top_le_of ⟨x, trivial⟩ x (hx (of_le_top.mpr le_rfl))
    exact not_top_le_of t t.val (hm (of_le_top.mpr le_rfl))
  apply (h'.product hl hy (hu.mpr rfl)).prepare (no_beat_dual hl)
    (RootedProduct.noBeat hs)
  · exact fun _ l k ↦ hs _ (Prod.isMax_iff.mp l).1 (Prod.isMin_iff.mp k).1
  have : Nontrivial (Single.Space A) := h'.nontrivial
  obtain ⟨x, _, hx⟩ := Finite.exists_le_maximal (p := fun _ : Single.Space A ↦ True)
    (a := Classical.arbitrary _) trivial
  have mx : IsMax x := fun _ l ↦ hx.2 trivial l
  exact ⟨(x, ⊥), fun k ↦ not_isMax_bot (Prod.isMax_iff.mp k).2,
    fun k ↦ hs x mx (Prod.isMin_iff.mp k).1⟩

end TopologyByExample.FinitePoset.Extended.FrameOrder
