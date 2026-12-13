/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.UpperBoundDefs

/-!
# Stars and biconnected finite posets

In a partial order with the topology of upper sets, a point comparable with no other point is
clopen, so in a preconnected space with another point every point is comparable with some other
point (`exists_ne_comparable`).

A *star* centre is a point lying in every strict comparability. In a preconnected finite poset
every other point is comparable with a star centre `p`, and no point lies below `p` while
another lies above it (their comparability would avoid `p`): so `p` is the least or the
greatest point (`HasDispersionPoint.exists_star`). A finite biconnected poset has a star centre
or is a chain (`BiconnectedSpace.star_or_chain`): with at most three points and two
incomparable points `x` and `y`, the third point is comparable with both and is a star centre.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

variable {α : Type*} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- A point comparable with no other point is clopen. -/
theorem isClopen_singleton_of_incomparable {v : α}
    (hv : ∀ w, v ≤ w ∨ w ≤ v → w = v) : IsClopen ({v} : Set α) := by
  refine ⟨Topology.IsUpperSet.isClosed_iff_isLower.mpr fun a b hab ha ↦ ?_,
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun a b hab ha ↦ ?_⟩
  · rw [mem_singleton_iff] at ha ⊢
    subst ha
    exact hv b (Or.inr hab)
  · rw [mem_singleton_iff] at ha ⊢
    subst ha
    exact hv b (Or.inl hab)

/-- In a preconnected space, a point comparable with no other point is the only point. -/
theorem eq_of_incomparable [PreconnectedSpace α] {v : α}
    (hv : ∀ w, v ≤ w ∨ w ≤ v → w = v) (w : α) : w = v := by
  rcases isClopen_iff.mp (isClopen_singleton_of_incomparable hv) with h | h
  · exact absurd h (singleton_nonempty v).ne_empty
  · exact mem_singleton_iff.mp (h ▸ mem_univ w)

/-- In a preconnected space with a point other than `v`, some other point is comparable
with `v`. -/
theorem exists_ne_comparable [PreconnectedSpace α] {v u : α} (hu : u ≠ v) :
    ∃ w, w ≠ v ∧ (v ≤ w ∨ w ≤ v) := by
  by_contra h
  push Not at h
  refine hu (eq_of_incomparable (fun w hw ↦ by_contra fun hne ↦ ?_) u)
  obtain ⟨h1, h2⟩ := h w hne
  rcases hw with hw | hw
  exacts [h1 hw, h2 hw]

/-- A point lying in every strict comparability. -/
def IsStarCentre (p : α) : Prop := ∀ x y : α, x ≠ p → y ≠ p → x ≤ y → x = y

/-- In a preconnected space every point is comparable with a star centre. -/
theorem IsStarCentre.comparable [PreconnectedSpace α] {p : α} (hp : IsStarCentre p) (x : α) :
    p ≤ x ∨ x ≤ p := by
  by_contra h
  push Not at h
  have hxp : x ≠ p := fun e ↦ h.1 (e ▸ le_rfl)
  refine hxp (eq_of_incomparable (v := x) (fun w hw ↦ ?_) p).symm
  by_contra hwx
  have hwp : w ≠ p := by
    rintro rfl
    rcases hw with hw | hw
    · exact h.2 hw
    · exact h.1 hw
  rcases hw with hw | hw
  · exact hwx (hp x w hxp hwp hw).symm
  · exact hwx (hp w x hwp hxp hw)

/-- A star centre of a preconnected space is its least or its greatest point. -/
theorem IsStarCentre.least_or_greatest [PreconnectedSpace α] {p : α} (hp : IsStarCentre p) :
    (∀ x, p ≤ x) ∨ ∀ x, x ≤ p := by
  by_contra h
  push Not at h
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := h
  have ha' : a < p := lt_of_le_not_ge ((hp.comparable a).resolve_left ha) ha
  have hb' : p < b := lt_of_le_not_ge ((hp.comparable b).resolve_right hb) hb
  exact (ha'.trans hb').ne (hp a b ha'.ne hb'.ne' (ha'.trans hb').le)

/-- **Dispersion points of finite posets.** A finite poset with the topology of upper sets has
a dispersion point exactly when it is preconnected and has a star centre, which is then its
least or its greatest point. -/
theorem HasDispersionPoint.exists_star (h : HasDispersionPoint α) :
    ∃ p : α, IsStarCentre p ∧ ((∀ x, p ≤ x) ∨ ∀ x, x ≤ p) := by
  obtain ⟨hc, p, hp⟩ := hasDispersionPoint_iff.mp h
  have := hc
  exact ⟨p, hp, IsStarCentre.least_or_greatest hp⟩

theorem hasDispersionPoint_of_star [PreconnectedSpace α] {p : α} (hp : IsStarCentre p) :
    HasDispersionPoint α :=
  hasDispersionPoint_iff.mpr ⟨inferInstance, p, hp⟩

/-- A finite biconnected poset has a star centre or is a chain. -/
theorem BiconnectedSpace.star_or_chain [Finite α] [h : BiconnectedSpace α] :
    (∃ p : α, IsStarCentre p) ∨ ∀ x y : α, x ≤ y ∨ y ≤ x := by
  classical
  obtain ⟨hc, h3 | hstar⟩ := biconnectedSpace_iff.mp h
  · by_contra hno
    push Not at hno
    obtain ⟨hns, x, y, hxy, hyx⟩ := hno
    have hne : x ≠ y := fun e ↦ hxy (e ▸ le_rfl)
    obtain ⟨z, hzx, hz⟩ := exists_ne_comparable hne.symm
    obtain ⟨z', hz'y, hz'⟩ := exists_ne_comparable hne
    have hzy : z ≠ y := by rintro rfl; rcases hz with hz | hz <;> contradiction
    have hz'x : z' ≠ x := by rintro rfl; rcases hz' with hz' | hz' <;> contradiction
    have _ := Fintype.ofFinite α
    have hall (v : α) (hvx : v ≠ x) (hvy : v ≠ y) : v = z := by
      by_contra hvz
      have hcard : ({x, y, z, v} : Finset α).card = 4 := by
        rw [Finset.card_insert_of_notMem (by simp [hne, hzx.symm, hvx.symm]),
          Finset.card_insert_of_notMem (by simp [hzy.symm, hvy.symm]),
          Finset.card_pair (Ne.symm hvz)]
      have := hcard ▸ Finset.card_le_univ ({x, y, z, v} : Finset α)
      rw [← Nat.card_eq_fintype_card] at this
      omega
    have hzz' : z' = z := hall z' hz'x hz'y
    subst hzz'
    refine hns z' fun a b ha hb hab ↦ ?_
    by_contra hab'
    have hax : a = x ∨ a = y := by
      by_contra h'; push Not at h'; exact ha (hall a h'.1 h'.2)
    have hbx : b = x ∨ b = y := by
      by_contra h'; push Not at h'; exact hb (hall b h'.1 h'.2)
    rcases hax with rfl | rfl <;> rcases hbx with rfl | rfl
    · exact hab' rfl
    · exact hxy hab
    · exact hyx hab
    · exact hab' rfl
  · exact Or.inl hstar

end TopologyByExample.FinitePoset
