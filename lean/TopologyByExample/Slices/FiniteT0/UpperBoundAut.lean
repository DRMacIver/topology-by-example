/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.UpperBoundOrder
public import TopologyByExample.Slices.FiniteT0.Maps
public import TopologyByExample.Theorems.FinitePosetDimension

/-!
# Valid clauses on automorphisms of finite posets

Six valid clauses about the automorphisms of a finite poset with the topology of upper sets.

Two permutations moving only points of a set with at most two points commute
(`perm_comm_of_three`). In a discrete space every permutation is an automorphism, so a discrete
space with an abelian homeomorphism group has at most two points, and one with the homeomorphism
fixed-point property has exactly one point (a cyclic rotation of two or more points has no fixed
point).

If `p` is a star centre and the least or the greatest point, the other points (the *leaves*)
form an antichain, and swapping two leaves is an automorphism (`IsStarCentre.preservesOrder_swap`).
So a space with a dispersion point is a chain or is not rigid; it has at most two minimal points
below any point or a nonabelian homeomorphism group; and if it is not normal and of dimension at
most one, then `p` is the greatest point with exactly two leaves below it, fixed by every
automorphism, so the automorphisms commute.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

/-- Two permutations fixing every point outside a set `S` of at most two points commute. -/
theorem perm_comm_of_three {α : Type*} (S : Set α)
    (h3 : ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ S, x = y ∨ x = z ∨ y = z) (e f : Equiv.Perm α)
    (he : ∀ x, x ∉ S → e x = x) (hf : ∀ x, x ∉ S → f x = x) (a : α) :
    e (f a) = f (e a) := by
  have hS (g : Equiv.Perm α) (hg : ∀ x, x ∉ S → g x = x) (x : α) (hx : x ∈ S) : g x ∈ S := by
    by_contra h
    exact h (by rwa [g.injective (hg _ h)])
  by_cases ha : a ∈ S
  swap
  · rw [hf a ha, he a ha, hf a ha]
  have hfa := hS f hf a ha
  have hea := hS e he a ha
  by_cases h1 : f a = a
  · rw [h1]
    by_cases h2 : e a = a
    · rw [h2, h1]
    · have hne : f (e a) ≠ a := fun h ↦ h2 (f.injective (h.trans h1.symm))
      rcases h3 _ hea _ (hS f hf _ hea) _ ha with h | h | h
      exacts [h, absurd h h2, absurd h hne]
  by_cases h2 : e a = a
  · rw [h2]
    have hne : e (f a) ≠ a := fun h ↦ h1 (e.injective (h.trans h2.symm))
    rcases h3 _ (hS e he _ hfa) _ hfa _ ha with h | h | h
    exacts [h, absurd h hne, absurd h h1]
  rcases h3 _ hfa _ hea _ ha with hu | h | h
  · rw [hu]
    have hne1 : e (e a) ≠ e a := fun h ↦ h2 (e.injective h)
    have hne2 : f (e a) ≠ e a := fun h ↦ by
      rw [← hu] at h
      exact h1 (f.injective h)
    rcases h3 _ (hS e he _ hea) _ (hS f hf _ hea) _ hea with h | h | h
    exacts [h, absurd h hne1, absurd h hne2]
  · exact absurd h h1
  · exact absurd h h2

/-- Two permutations of a type with at most two points commute. -/
theorem perm_comm_of_card_le_two {α : Type*} [Finite α] (hc : Nat.card α ≤ 2)
    (e f : Equiv.Perm α) (a : α) : e (f a) = f (e a) := by
  have _ := Fintype.ofFinite α
  refine perm_comm_of_three univ (fun x _ y _ z _ ↦ ?_) e f (by simp) (by simp) a
  by_contra h
  push Not at h
  rw [Nat.card_eq_fintype_card] at hc
  exact absurd (Fintype.two_lt_card_iff.mpr ⟨x, y, z, h.1, h.2.1, h.2.2⟩) (by omega)

section UpperSet

variable {α : Type*} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- In a discrete poset every permutation preserves the order. -/
theorem preservesOrder_of_discrete [DiscreteTopology α] (e : Equiv.Perm α) :
    PreservesOrder e := by
  have hd := FiniteT0.discreteTopology_iff_le_eq.mp (inferInstance : DiscreteTopology α)
  have hle (x y : α) : x ≤ y ↔ x = y := ⟨hd x y, fun h ↦ h ▸ le_rfl⟩
  intro a b
  rw [hle, hle, e.injective.eq_iff]

omit [TopologicalSpace α] [Topology.IsUpperSet α] in
/-- Swapping two leaves of a star centre that is the least or the greatest point preserves the
order. -/
theorem IsStarCentre.preservesOrder_swap [DecidableEq α] {p : α} (hp : IsStarCentre p)
    (hlg : (∀ x, p ≤ x) ∨ ∀ x, x ≤ p) {a b : α} (ha : a ≠ p) (hb : b ≠ p) :
    PreservesOrder (Equiv.swap a b) := by
  -- the relations of `p` with `a` and with `b` agree
  have hpa : (p ≤ a ↔ p ≤ b) ∧ (a ≤ p ↔ b ≤ p) := by
    rcases hlg with h | h
    · refine ⟨⟨fun _ ↦ h b, fun _ ↦ h a⟩, ⟨fun h' ↦ ?_, fun h' ↦ ?_⟩⟩
      · exact absurd (h'.antisymm (h a)) ha
      · exact absurd (h'.antisymm (h b)) hb
    · refine ⟨⟨fun h' ↦ ?_, fun h' ↦ ?_⟩, ⟨fun _ ↦ h b, fun _ ↦ h a⟩⟩
      · exact absurd ((h a).antisymm h') ha
      · exact absurd ((h b).antisymm h') hb
  -- a leaf is comparable only with itself and `p`
  have hleaf (x y : α) (hx : x ≠ p) (hy : y ≠ p) : x ≤ y ↔ x = y :=
    ⟨hp x y hx hy, fun h ↦ h ▸ le_rfl⟩
  have hswap (x : α) : Equiv.swap a b x = p ↔ x = p := by
    constructor
    · intro h
      rw [← Equiv.swap_apply_self a b x, h,
        Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (Ne.symm hb)]
    · intro hx
      rw [hx]
      exact Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (Ne.symm hb)
  intro x y
  by_cases hx : x = p
  · rw [hx]
    rw [Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (Ne.symm hb)]
    by_cases hy : y = p
    · rw [hy]
      rw [Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (Ne.symm hb)]
    rcases eq_or_ne y a with rfl | hya
    · rw [Equiv.swap_apply_left]; exact hpa.1.symm
    rcases eq_or_ne y b with rfl | hyb
    · rw [Equiv.swap_apply_right]; exact hpa.1
    rw [Equiv.swap_apply_of_ne_of_ne hya hyb]
  by_cases hy : y = p
  · rw [hy]
    rw [Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (Ne.symm hb)]
    rcases eq_or_ne x a with rfl | hxa
    · rw [Equiv.swap_apply_left]; exact hpa.2.symm
    rcases eq_or_ne x b with rfl | hxb
    · rw [Equiv.swap_apply_right]; exact hpa.2
    rw [Equiv.swap_apply_of_ne_of_ne hxa hxb]
  rw [hleaf _ _ (fun h ↦ hx ((hswap x).mp h)) (fun h ↦ hy ((hswap y).mp h)), hleaf _ _ hx hy,
    (Equiv.swap a b).injective.eq_iff]

/-- Of two distinct minimal points of a preconnected space, neither is a star centre. -/
theorem IsStarCentre.ne_of_isMin [PreconnectedSpace α] {p a b : α} (hp : IsStarCentre p)
    (ha : IsMin a) (hb : IsMin b) (hab : a ≠ b) : a ≠ p := by
  intro hap
  rw [hap] at ha hab
  rcases hp.comparable b with h | h
  · exact hab (le_antisymm h (hb h))
  · exact hab (le_antisymm (ha h) h)

end UpperSet

namespace UpperBound

open Slices.Sparse

/-- A uniquely homogeneous finite T₀ space has an abelian homeomorphism group. -/
theorem clause_uniquelyHomogeneous_abelian : ClauseValid [(5, false), (7, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_cases h : UniquelyHomogeneousSpace α
    · right
      have hc := (uniquelyHomogeneousSpace_iff.mp h).2
      exact abelianHomeomorphismGroup_iff.mpr fun e f _ _ a ↦ perm_comm_of_card_le_two hc e f a
    · exact Or.inl h

/-- A discrete finite T₀ space with the homeomorphism fixed-point property has one point. -/
theorem clause_discrete_hfpp_sizeOne : ClauseValid [(0, false), (3, true), (20, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra h
    push Not at h
    obtain ⟨hd, hc, hf⟩ := h
    have hfix := homeomorphismFixedPointProperty_iff.mp hf
    have _ := Fintype.ofFinite α
    rw [Nat.card_eq_fintype_card] at hc
    obtain ⟨a, -⟩ := hfix 1 fun _ _ ↦ Iff.rfl
    have h2 : 2 ≤ Fintype.card α := by
      have : 0 < Fintype.card α := Fintype.card_pos_iff.mpr ⟨a⟩
      omega
    obtain ⟨n, hn⟩ : ∃ n, Fintype.card α = n + 2 := ⟨_, (Nat.sub_add_cancel h2).symm⟩
    let E := Fintype.equivFinOfCardEq hn
    let e : Equiv.Perm α := (E.trans (finRotate (n + 2))).trans E.symm
    obtain ⟨x, hx⟩ := hfix e (preservesOrder_of_discrete e)
    have hE := congrArg E hx
    simp [e] at hE

/-- A discrete finite T₀ space with an abelian homeomorphism group is uniquely homogeneous. -/
theorem clause_discrete_abelian_uniquelyHomogeneous :
    ClauseValid [(0, false), (5, true), (7, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra h
    push Not at h
    obtain ⟨hd, hu, ha⟩ := h
    refine hu (uniquelyHomogeneousSpace_iff.mpr ⟨hd, ?_⟩)
    have hcomm := abelianHomeomorphismGroup_iff.mp ha
    have _ := Fintype.ofFinite α
    classical
    by_contra hc
    rw [Nat.card_eq_fintype_card, not_le] at hc
    obtain ⟨a, b, c, hab, hac, hbc⟩ := Fintype.two_lt_card_iff.mp hc
    have := hcomm (Equiv.swap a b) (Equiv.swap b c) (preservesOrder_of_discrete _)
      (preservesOrder_of_discrete _) a
    rw [Equiv.swap_apply_of_ne_of_ne hab hac, Equiv.swap_apply_left, Equiv.swap_apply_left] at this
    exact hbc this

/-- A finite T₀ space with a dispersion point is rigid only if it is hereditarily connected. -/
theorem clause_dispersion_rigid_hereditarilyConnected :
    ClauseValid [(6, false), (14, true), (18, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra h
    push Not at h
    obtain ⟨hr, hhc, hd⟩ := h
    apply hhc
    have := (hasDispersionPoint_iff.mp hd).1
    obtain ⟨p, hp, hlg⟩ := HasDispersionPoint.exists_star hd
    refine FiniteT0.hereditarilyConnectedSpace_iff_comparable.mpr fun a b ↦ ?_
    by_cases ha : a = p
    · rw [ha]; exact hp.comparable b
    by_cases hb : b = p
    · rw [hb]; exact (hp.comparable a).symm
    classical
    have := rigidSpace_iff.mp hr _ (hp.preservesOrder_swap hlg ha hb) a
    rw [Equiv.swap_apply_left] at this
    rw [this]
    exact Or.inl le_rfl

/-- In a finite T₀ space with a dispersion point and an abelian homeomorphism group, at most
two minimal points lie below any point. -/
theorem clause_dispersion_abelian_dimAtMostOne :
    ClauseValid [(7, false), (12, true), (18, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra h
    push Not at h
    obtain ⟨hab, hdim, hd⟩ := h
    have := (hasDispersionPoint_iff.mp hd).1
    obtain ⟨p, hp, hlg⟩ := HasDispersionPoint.exists_star hd
    apply hdim
    refine dimAtMostOneSpace_iff.mpr fun x ↦ ?_
    by_contra hx
    rw [not_le, Set.two_lt_ncard_iff (Set.toFinite _)] at hx
    obtain ⟨a, b, c, ha, hb, hc, hab', hac, hbc⟩ := hx
    classical
    have := abelianHomeomorphismGroup_iff.mp hab (Equiv.swap a b) (Equiv.swap b c)
      (hp.preservesOrder_swap hlg (hp.ne_of_isMin ha.1 hb.1 hab')
        (hp.ne_of_isMin hb.1 ha.1 (Ne.symm hab')))
      (hp.preservesOrder_swap hlg (hp.ne_of_isMin hb.1 hc.1 hbc)
        (hp.ne_of_isMin hc.1 hb.1 (Ne.symm hbc))) a
    rw [Equiv.swap_apply_of_ne_of_ne hab' hac, Equiv.swap_apply_left,
      Equiv.swap_apply_left] at this
    exact hbc this

/-- A finite T₀ space with a dispersion point and of dimension at most one that is not normal
has an abelian homeomorphism group. -/
theorem clause_dispersion_dimAtMostOne_abelian_normal :
    ClauseValid [(7, true), (8, true), (12, false), (18, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_contra h
    push Not at h
    obtain ⟨hab, hn, hdim, hd⟩ := h
    apply hab
    have := (hasDispersionPoint_iff.mp hd).1
    obtain ⟨p, hp, hlg⟩ := HasDispersionPoint.exists_star hd
    obtain ⟨x, a, b, ha, hb, hax, hbx, hne⟩ :
        ∃ x a b : α, IsMin a ∧ IsMin b ∧ a ≤ x ∧ b ≤ x ∧ a ≠ b := by
      by_contra h'
      push Not at h'
      exact hn (FiniteT0.normalSpace_iff_unique_minimum_below.mpr h')
    have hap := hp.ne_of_isMin ha hb hne
    have hbp := hp.ne_of_isMin hb ha (Ne.symm hne)
    have hxp : x = p := by
      by_contra hxp
      exact hne ((hp a x hap hxp hax).trans (hp b x hbp hxp hbx).symm)
    rw [hxp] at hax hbx
    have hgr : ∀ y, y ≤ p := by
      rcases hlg with h | h
      · exact absurd (le_antisymm hax (h a)) hap
      · exact h
    have hmin (z : α) (hz : z ≠ p) : z ∈ minimalBelow p := by
      refine ⟨fun w hw ↦ ?_, hgr z⟩
      by_cases hwp : w = p
      · rw [hwp] at hw
        exact absurd (le_antisymm (hgr z) hw) hz
      · exact (hp w z hwp hz hw).symm.le
    have hleaf (y : α) (hy : y ≠ p) : y = a ∨ y = b := by
      by_contra h'
      push Not at h'
      have h3 : ({a, b, y} : Set α).ncard = 3 :=
        Set.ncard_eq_three.mpr ⟨a, b, y, hne, Ne.symm h'.1, Ne.symm h'.2, rfl⟩
      have hsub : ({a, b, y} : Set α) ⊆ minimalBelow p := by
        rintro z (rfl | rfl | rfl)
        exacts [hmin _ hap, hmin _ hbp, hmin _ hy]
      have h1 := dimAtMostOneSpace_iff.mp hdim p
      have h2 := Set.ncard_le_ncard hsub (Set.toFinite _)
      omega
    have hfix (e : Equiv.Perm α) (he : PreservesOrder e) : e p = p :=
      le_antisymm (hgr _) (by simpa using (he (e.symm p) p).mpr (hgr _))
    refine abelianHomeomorphismGroup_iff.mpr fun e f he hf ↦
      perm_comm_of_three {p}ᶜ (fun x hx y hy z hz ↦ ?_) e f ?_ ?_
    · rcases hleaf x hx with h1 | h1 <;> rcases hleaf y hy with h2 | h2 <;>
        rcases hleaf z hz with h3 | h3 <;> simp [h1, h2, h3]
    · intro y hy
      simp only [mem_compl_iff, mem_singleton_iff, not_not] at hy
      rw [hy]
      exact hfix e he
    · intro y hy
      simp only [mem_compl_iff, mem_singleton_iff, not_not] at hy
      rw [hy]
      exact hfix f hf

end UpperBound

end TopologyByExample.FinitePoset
