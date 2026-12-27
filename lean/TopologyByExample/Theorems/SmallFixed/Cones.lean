/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallFixed.Layers

/-!
# Common bounds in small fixed-point cores

At up to ten points every pair in the middle has shared extrema.
Triangles can be filled using cones, sometimes after inserting an
extra middle point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.SmallFixed

/-! ## The three-cycle obstruction

Suppose the middle points have three patterns of comparison with the
extrema. If each pair has common bounds but the three have no common
lower bound, cycling them forces a unique common maximum.
-/

section

open Set Function

variable {P : Type*} [PartialOrder P] {u v x y z : P}

/-- Minimal points shared by a triple. -/
def low (x y z : P) := {a | IsMin a ∧ a ≤ x ∧ a ≤ y ∧ a ≤ z}

/-- Maximal points shared by a triple. -/
def high (x y z : P) := {b | IsMax b ∧ x ≤ b ∧ y ≤ b ∧ z ≤ b}

/-- The triple has a common minimum or a common maximum. -/
def flat (x y z : P) := (low x y z).Nonempty ∨ (high x y z).Nonempty

/-- Every pair in the middle layer admits a shared minimum and a shared maximum. -/
structure Shared (P : Type*) [PartialOrder P] : Prop where
  left : ∀ x ∈ body P, ∀ y ∈ body P, (lower x ∩ lower y).Nonempty
  right : ∀ x ∈ body P, ∀ y ∈ body P, (higher x ∩ higher y).Nonempty

/-- Identical incidences with the two extremal layers. -/
structure Same (x y : P) : Prop where
  left : lower x = lower y
  right : higher x = higher y

theorem Same.refl (x : P) : Same x x := ⟨rfl, rfl⟩

theorem Same.mono (hu : Same u x) (hv : Same v y) (e : u ≤ v) : lower x ⊆ lower y := by
  rw [← hu.left, ← hv.left]
  exact fun _ ha ↦ ⟨ha.1, ha.2.trans e⟩

theorem Same.below (hu : Same u x) {a : P} (ha : IsMin a) (h : a ≤ u) : a ≤ x := by
  have k : a ∈ lower u := ⟨ha, h⟩
  rw [hu.left] at k
  exact k.2

theorem Same.above (hu : Same u x) {b : P} (hb : IsMax b) (h : u ≤ b) : x ≤ b := by
  have k : b ∈ higher u := ⟨hb, h⟩
  rw [hu.right] at k
  exact k.2

/-- A cyclic motion of lower neighbors compatible with sending x to y, y to z, and z to x. -/
def Moves (x y z : P) (f : P → P) := ∀ a, IsMin a →
  f a ≠ a ∧ (a ≤ x → f a ≤ y) ∧ (a ≤ y → f a ≤ z) ∧ (a ≤ z → f a ≤ x)

theorem moves (hxy : (lower x ∩ lower y).Nonempty)
    (hyz : (lower y ∩ lower z).Nonempty) (hzx : (lower z ∩ lower x).Nonempty)
    (h : ¬ (low x y z).Nonempty ∨ (low x y z).Nontrivial) : ∃ f, Moves x y z f := by
  classical
  rcases h with h|h
  · obtain ⟨a, ha, ha'⟩ := hxy
    obtain ⟨b, hb, hb'⟩ := hyz
    obtain ⟨c, hc, hc'⟩ := hzx
    refine ⟨fun i ↦ if i ≤ x then if i ≤ y then b else a else c, fun i hi ↦ ?_⟩
    dsimp only
    split <;> rename_i hx
    · split <;> rename_i hy
      · have hz : ¬ i ≤ z := fun k ↦ h ⟨i, hi, hx, hy, k⟩
        exact ⟨fun e ↦ hz (e ▸ hb'.2), fun _ ↦ hb.2, fun _ ↦ hb'.2, fun k ↦ (hz k).elim⟩
      exact ⟨fun e ↦ hy (e ▸ ha'.2), fun _ ↦ ha'.2, fun k ↦ (hy k).elim, fun _ ↦ ha.2⟩
    exact ⟨fun e ↦ hx (e ▸ hc'.2), fun k ↦ (hx k).elim, fun _ ↦ hc.2, fun _ ↦ hc'.2⟩
  obtain ⟨f, hf, hn⟩ := exists_move h
  exact ⟨f, fun i _ ↦ ⟨hn i, fun _ ↦ (hf i).2.2.1,
    fun _ ↦ (hf i).2.2.2, fun _ ↦ (hf i).2.1⟩⟩

theorem Layered.rotate (s : Layered P) (q : Shared P)
    (hx : x ∈ body P) (hy : y ∈ body P) (hz : z ∈ body P)
    (cov : ∀ u ∈ body P, Same u x ∨ Same u y ∨ Same u z)
    (hn : ¬ (low x y z).Nonempty)
    (hu : ¬ (high x y z).Nonempty ∨ (high x y z).Nontrivial) : False := by
  classical
  have lxy := q.left x hx y hy
  have lyz := q.left y hy z hz
  have lzx := q.left z hz x hx
  obtain ⟨f, hf⟩ := moves lxy lyz lzx (Or.inl hn)
  obtain ⟨j, hj⟩ := moves (P := Pᵒᵈ) (x := OrderDual.toDual x) (y := OrderDual.toDual y)
    (z := OrderDual.toDual z) (q.right x hx y hy) (q.right y hy z hz) (q.right z hz x hx) hu
  obtain ⟨a, ax, ay⟩ := lxy
  obtain ⟨b, by', bz⟩ := lyz
  obtain ⟨c, cz, cx⟩ := lzx
  have az : a ∉ lower z := fun k ↦ hn ⟨a, ax.1, ax.2, ay.2, k.2⟩
  have bx : b ∉ lower x := fun k ↦ hn ⟨b, by'.1, k.2, by'.2, bz.2⟩
  have cy : c ∉ lower y := fun k ↦ hn ⟨c, cz.1, cx.2, k.2, cz.2⟩
  have pick (u : P) : ∃ v, u ∈ body P →
      (Same u x ∧ v = y) ∨ (Same u y ∧ v = z) ∨ (Same u z ∧ v = x) := by
    by_cases h : u ∈ body P
    · rcases cov u h with e|e|e
      · exact ⟨y, fun _ ↦ .inl ⟨e, rfl⟩⟩
      · exact ⟨z, fun _ ↦ .inr (.inl ⟨e, rfl⟩)⟩
      exact ⟨x, fun _ ↦ .inr (.inr ⟨e, rfl⟩)⟩
    exact ⟨x, fun e ↦ (h e).elim⟩
  choose g hg using pick
  refine s.obstruction f g (fun i ↦ OrderDual.ofDual (j (OrderDual.toDual i)))
    (fun i hi ↦ (hf i hi).1) ?_ (fun i hi ↦ (hj i hi).1) ?_ ?_ ?_
  · intro u hu e
    rcases hg _ hu with ⟨t, h⟩|⟨t, h⟩|⟨t, h⟩
    · exact cy (t.mono (Same.refl _) (e.symm.trans h).le cx)
    · exact az (t.mono (Same.refl _) (e.symm.trans h).le ay)
    exact bx (t.mono (Same.refl _) (e.symm.trans h).le bz)
  · intro i u hi hm he
    rcases hg u hm with ⟨t, h⟩|⟨t, h⟩|⟨t, h⟩ <;> rw [h]
    · exact (hf i hi).2.1 (t.below hi he)
    · exact (hf i hi).2.2.1 (t.below hi he)
    exact (hf i hi).2.2.2 (t.below hi he)
  · intro u v h₁ h₂ he
    rcases hg u h₁ with ⟨p, hp⟩|⟨p, hp⟩|⟨p, hp⟩ <;>
      rcases hg v h₂ with ⟨q, hq⟩|⟨q, hq⟩|⟨q, hq⟩ <;> rw [hp, hq]
    · exact (cy (p.mono q he cx)).elim
    · exact (az (p.mono q he ax)).elim
    · exact (bx (p.mono q he by')).elim
    · exact (az (p.mono q he ay)).elim
    · exact (bx (p.mono q he bz)).elim
    exact (cy (p.mono q he cz)).elim
  intro u i hm hi he
  rcases hg u hm with ⟨t, h⟩|⟨t, h⟩|⟨t, h⟩ <;> rw [h]
  · exact (hj i hi).2.1 (t.above hi he)
  · exact (hj i hi).2.2.1 (t.above hi he)
  exact (hj i hi).2.2.2 (t.above hi he)

end

/-! ## Incidences in three-point layers

Any two two-element subsets of a three-element set meet. The degree
bounds on a fixed-point core let us use this observation in both the
middle layer and either extremal layer.
-/

section

open Set Function

variable {P : Type*} [PartialOrder P] {x y z a b u : P}

omit [PartialOrder P] in
theorem meet_three [Finite P] {A L H : Set P} (hc : A.ncard = 3)
    (hl : L ⊆ A) (hh : H ⊆ A) (h₁ : L.Nontrivial) (h₂ : H.Nontrivial) :
    (L ∩ H).Nonempty := by
  have hm := ncard_le_ncard (union_subset hl hh)
  have hu := ncard_union_add_ncard_inter L H
  have lo := one_lt_ncard_iff_nontrivial.mpr h₁
  have hi := one_lt_ncard_iff_nontrivial.mpr h₂
  apply (ncard_pos (toFinite _)).mp
  omega

omit [PartialOrder P] in
theorem third [Finite P] {A : Set P} (hc : A.ncard = 3) (x y : P) :
    ∃ z ∈ A, z ≠ x ∧ z ≠ y := by
  by_contra! hn
  have he : A ⊆ {x, y} := by
    intro z hz
    exact (eq_or_ne z x).imp_right (hn z hz)
  have hm := ncard_le_ncard he
  have hi := ncard_insert_le x ({y} : Set P)
  rw [ncard_singleton] at hi
  omega

theorem Core.shared_lower [Finite P] (s : Core P) (hc : (mins P).ncard = 3)
    (x : P) (hx : x ∈ body P) (y : P) (hy : y ∈ body P) : (lower x ∩ lower y).Nonempty :=
  meet_three hc (lower_sub x) (lower_sub y) (s.two_lower hx.1) (s.two_lower hy.1)

theorem Core.shared_higher [Finite P] (s : Core P) (hc : (maxes P).ncard = 3)
    (x : P) (hx : x ∈ body P) (y : P) (hy : y ∈ body P) : (higher x ∩ higher y).Nonempty :=
  meet_three hc (higher_sub x) (higher_sub y) (s.two_higher hx.2) (s.two_higher hy.2)

/-- An enumeration of the middle layer by three distinct points. -/
structure Triple (x y z : P) : Prop where
  left : x ∈ body P
  mid : y ∈ body P
  right : z ∈ body P
  xy : x ≠ y
  xz : x ≠ z
  yz : y ≠ z
  cover : ∀ u ∈ body P, u = x ∨ u = y ∨ u = z

namespace Triple

theorem of_card [Finite P] (hc : (body P).ncard = 3)
    (hx : x ∈ body P) (hy : y ∈ body P) (hz : z ∈ body P)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) : Triple x y z := by
  have he : ({x, y, z} : Set P) = body P := by
    refine eq_of_subset_of_ncard_le
      (insert_subset hx (insert_subset hy (singleton_subset_iff.mpr hz))) ?_
    have hn : x ∉ ({y, z} : Set P) := by simp [hxy, hxz]
    rw [ncard_insert_of_notMem hn, ncard_pair hyz, hc]
  refine ⟨hx, hy, hz, hxy, hxz, hyz, fun u hu ↦ ?_⟩
  rwa [← he, mem_insert_iff, mem_insert_iff, mem_singleton_iff] at hu

theorem exists_third [Finite P] (hc : (body P).ncard = 3)
    (hx : x ∈ body P) (hy : y ∈ body P) (hxy : x ≠ y) : ∃ z, Triple x y z := by
  obtain ⟨z, hz, h₁, h₂⟩ := third hc x y
  exact ⟨z, of_card hc hx hy hz hxy h₁.symm h₂.symm⟩

theorem exists_of_card [Finite P] (hc : (body P).ncard = 3) : ∃ x y z : P, Triple x y z := by
  obtain ⟨x, hx, y, hy, hxy⟩ :=
    one_lt_ncard_iff_nontrivial.mp (hc.symm ▸ (by decide : 1 < 3))
  obtain ⟨z, h⟩ := exists_third hc hx hy hxy
  exact ⟨x, y, z, h⟩

variable (t : Triple x y z)
include t

theorem card : (body P).ncard = 3 := by
  have he : body P = {x, y, z} := by
    apply Subset.antisymm
    · intro u hu
      exact t.cover u hu
    exact insert_subset t.left (insert_subset t.mid (singleton_subset_iff.mpr t.right))
  have hn : x ∉ ({y, z} : Set P) := by simp [t.xy, t.xz]
  rw [he, ncard_insert_of_notMem hn, ncard_pair t.yz]

theorem dual : Triple (P := Pᵒᵈ) x y z :=
  ⟨⟨t.left.2, t.left.1⟩, ⟨t.mid.2, t.mid.1⟩, ⟨t.right.2, t.right.1⟩, t.xy, t.xz, t.yz,
    fun u hu ↦ t.cover u ⟨hu.2, hu.1⟩⟩

theorem same (u : P) (hu : u ∈ body P) : Same u x ∨ Same u y ∨ Same u z := by
  rcases t.cover u hu with rfl|rfl|rfl
  · exact .inl (Same.refl _)
  · exact .inr (.inl (Same.refl _))
  exact .inr (.inr (Same.refl _))

theorem lower_ends (ha : a ∈ low x y z) (hu : u ∈ body P) : a ≤ u := by
  rcases t.cover u hu with rfl|rfl|rfl
  · exact ha.2.1
  · exact ha.2.2.1
  exact ha.2.2.2

theorem higher_ends (hb : b ∈ high x y z) (hu : u ∈ body P) : u ≤ b :=
  t.dual.lower_ends hb ⟨hu.2, hu.1⟩

theorem lower_choice [Finite P] (s : Layered P) (ha : IsMin a) : a ≤ x ∨ a ≤ y := by
  by_contra! hn
  obtain ⟨u, hu, hne⟩ := (s.two_branches ha).exists_ne z
  rcases t.cover u hu.1 with e|e|e
  · exact hn.1 (hu.2.trans e.le)
  · exact hn.2 (hu.2.trans e.le)
  exact hne e

theorem higher_choice [Finite P] (s : Layered P) (hb : IsMax b) : x ≤ b ∨ y ≤ b :=
  t.dual.lower_choice s.dual hb

theorem covers_point [Finite P] (s : Layered P) (hc : (mins P).ncard = 3)
    (hl : (low x y z).Nonempty) : ∃ u ∈ body P, ∀ a, IsMin a → a ≤ u := by
  obtain ⟨a, ha⟩ := hl
  have hk : (mins P \ {a}).ncard = 2 := by
    rw [ncard_sdiff_singleton_of_mem (show a ∈ mins P from ha.1), hc]
  obtain ⟨b, c, -, he⟩ := ncard_eq_two.mp hk
  have hb : b ∈ mins P \ {a} := he.symm ▸ mem_insert b {c}
  have hd : c ∈ mins P \ {a} := he.symm ▸ mem_insert_of_mem b (mem_singleton c)
  obtain ⟨u, hu, hu'⟩ := meet_three t.card inter_subset_left inter_subset_left
    (s.two_branches hb.1) (s.two_branches hd.1)
  refine ⟨u, hu.1, ?_⟩
  intro d h
  rcases eq_or_ne d a with rfl|hn
  · exact t.lower_ends ha hu.1
  have hm : d ∈ mins P \ {a} := ⟨h, hn⟩
  rw [he, mem_insert_iff, mem_singleton_iff] at hm
  exact hm.elim (fun e ↦ e.le.trans hu.2) (fun e ↦ e.le.trans hu'.2)

end Triple

end

/-! ## Shared neighbors with three minima and three middle points

If two middle points have no common upper bound, each maximum sees
exactly one of those points and the third. A swap on two
levels combined with a collapse of the middle layer gives a
fixed-point-free endomap.
-/

section

open Set Function

variable {P : Type*} [PartialOrder P] [Finite P] {x y z : P}

namespace Triple

variable (t : Triple x y z) (s : Layered P)
include t s

theorem through_last (hn : ¬ (higher x ∩ higher y).Nonempty)
    {b : P} (hb : IsMax b) : z ≤ b := by
  obtain ⟨u, hu, he⟩ := (s.two_stems hb).exists_ne z
  obtain ⟨v, hv, hvu⟩ := (s.two_stems hb).exists_ne u
  rcases t.cover u hu.1 with rfl|rfl|rfl
  · rcases t.cover v hv.1 with rfl|rfl|rfl
    · exact (hvu rfl).elim
    · exact (hn ⟨b, ⟨hb, hu.2⟩, hb, hv.2⟩).elim
    exact hv.2
  · rcases t.cover v hv.1 with rfl|rfl|rfl
    · exact (hn ⟨b, ⟨hb, hv.2⟩, hb, hu.2⟩).elim
    · exact (hvu rfl).elim
    exact hv.2
  exact (he rfl).elim

theorem no_common_below (hn : ¬ (higher x ∩ higher y).Nonempty) :
    ¬ (low x y z).Nonempty := by
  rintro ⟨a, ha⟩
  obtain ⟨l, hl, hne⟩ := (s.two_lower t.right.1).exists_ne a
  rcases t.lower_choice s hl.1 with h|h
  · refine s.no_square t.card.le t.xz
      ⟨l, ⟨⟨hl.1, h⟩, hl⟩, a, ⟨⟨ha.1, ha.2.1⟩, ha.1, ha.2.2.2⟩, hne⟩ ?_
    exact (s.two_higher t.left.2).mono fun _ e ↦ ⟨e, e.1, t.through_last s hn e.1⟩
  refine s.no_square t.card.le t.yz
    ⟨l, ⟨⟨hl.1, h⟩, hl⟩, a, ⟨⟨ha.1, ha.2.2.1⟩, ha.1, ha.2.2.2⟩, hne⟩ ?_
  exact (s.two_higher t.mid.2).mono fun _ e ↦ ⟨e, e.1, t.through_last s hn e.1⟩

theorem upper_pair (hl : (mins P).ncard = 3) : (higher x ∩ higher y).Nonempty := by
  classical
  by_contra hn
  obtain ⟨c, cx, cy⟩ := s.shared_lower hl x t.left y t.mid
  have cz : ¬ c ≤ z := fun e ↦ t.no_common_below s hn ⟨c, cx.1, cx.2, cy.2, e⟩
  obtain ⟨d, hd⟩ := (s.two_lower t.right.1).nonempty
  obtain ⟨a, ha, hx⟩ := (s.two_higher t.left.2).nonempty
  obtain ⟨b, hb, hy⟩ := (s.two_higher t.mid.2).nonempty
  have hxb : ¬ x ≤ b := fun e ↦ hn ⟨b, ⟨hb, e⟩, hb, hy⟩
  have ha' := t.through_last s hn ha
  have hb' := t.through_last s hn hb
  let f (i : P) := if i ≤ z then c else d
  let g (u : P) := if u = x then b else if u = y then a else c
  let j (v : P) := if x ≤ v then b else a
  have gx : g x = b := ite_eq_left rfl
  have gy : g y = a := by simp [g, t.xy.symm]
  have gz : g z = c := by simp only [g, ite_eq_right t.xz.symm, ite_eq_right t.yz.symm]
  refine s.obstruction f g j ?_ ?_ ?_ ?_ ?_ ?_
  · intro i _
    dsimp only [f]
    split <;> rename_i e
    · exact fun k ↦ cz (k.le.trans e)
    exact fun k ↦ e (k.ge.trans hd.2)
  · intro u hu
    rcases t.cover u hu with e|e|e <;> rw [e]
    · exact gx.trans_ne (fun e ↦ hxb e.ge)
    · exact gy.trans_ne (fun e ↦ t.mid.2 (e ▸ ha))
    exact gz.trans_ne (fun e ↦ cz e.le)
  · intro i _
    dsimp only [j]
    split <;> rename_i e
    · exact fun k ↦ hxb (e.trans k.ge)
    exact fun k ↦ e (hx.trans k.le)
  · intro i u _ hu e
    dsimp only [f]
    rcases t.cover u hu with k|k|k <;> rw [k]
    · rw [gx]
      split
      · exact cy.2.trans hy
      exact hd.2.trans hb'
    · rw [gy]
      split
      · exact cx.2.trans hx
      exact hd.2.trans ha'
    rw [gz, ite_eq_left (e.trans k.le)]
  · intro u v hu hv e
    rw [s.antichain t.card.le hu hv e]
  intro u i hu hi e
  dsimp only [j]
  rcases t.cover u hu with k|k|k <;> rw [k]
  · rw [gx, ite_eq_left (k.ge.trans e)]
  · have ex : ¬ x ≤ i := fun h ↦ hn ⟨i, ⟨hi, h⟩, hi, k.ge.trans e⟩
    rw [gy, ite_eq_right ex]
  rw [gz]
  split
  · exact cy.2.trans hy
  exact cx.2.trans hx

omit [Finite P] in
theorem high_unique (q : Shared P) (hn : ¬ (low x y z).Nonempty) :
    (high x y z).Nonempty ∧ (high x y z).Subsingleton := by
  constructor
  · by_contra he
    exact s.rotate q t.left t.mid t.right t.same hn (Or.inl he)
  by_contra! he
  exact s.rotate q t.left t.mid t.right t.same hn (Or.inr he)

end Triple

theorem Layered.shared (s : Layered P)
    (hl : (mins P).ncard = 3) (hc : (body P).ncard = 3) : Shared P := by
  refine ⟨s.shared_lower hl, fun x hx y hy ↦ ?_⟩
  rcases eq_or_ne x y with rfl|hne
  · rw [inter_self]
    exact (s.two_higher hx.2).nonempty
  obtain ⟨z, t⟩ := Triple.exists_third hc hx hy hne
  exact t.upper_pair s hl

end

/-! ## Cones over triples of middle points

With three minima and three maxima every pair of middle points has
common bounds. If a triple has no common bound on either side, the
cyclic obstruction gives a fourth point splitting the triple into
three triples, each with a common bound.
-/

section

open Set Function

variable {P : Type*} [PartialOrder P] {x y z w : P}

/-- A system of shared extrema supporting all triangles in the middle layer. -/
structure Cones (P : Type*) [PartialOrder P] : Prop extends Shared P where
  fill : ∀ x ∈ body P, ∀ y ∈ body P, ∀ z ∈ body P,
    flat x y z ∨ ∃ w ∈ body P, flat x y w ∧ flat y z w ∧ flat x z w

theorem not_flat_cycle (h : ¬ flat x y z) : ¬ flat y z x := by
  rintro (⟨i, hi, hy, hz, hx⟩|⟨i, hi, hy, hz, hx⟩)
  · exact h (.inl ⟨i, hi, hx, hy, hz⟩)
  exact h (.inr ⟨i, hi, hx, hy, hz⟩)

theorem not_flat_swap (h : ¬ flat x y z) : ¬ flat x z y := by
  rintro (⟨i, hi, hx, hz, hy⟩|⟨i, hi, hx, hz, hy⟩)
  · exact h (.inl ⟨i, hi, hx, hy, hz⟩)
  exact h (.inr ⟨i, hi, hx, hy, hz⟩)

theorem Shared.of_dual (q : Shared Pᵒᵈ) : Shared P where
  left x hx y hy := q.right x ⟨hx.2, hx.1⟩ y ⟨hy.2, hy.1⟩
  right x hx y hy := q.left x ⟨hx.2, hx.1⟩ y ⟨hy.2, hy.1⟩

variable [Finite P]

theorem Core.omitted_min (s : Core P) (hl : (mins P).ncard = 3)
    (hz : z ∈ body P) {a : P} (ha : IsMin a) (hn : ¬ a ≤ z) :
    lower z = mins P \ {a} := by
  refine eq_of_subset_of_ncard_le (fun i hi ↦ ⟨hi.1, fun e ↦ hn (e ▸ hi.2)⟩) ?_
  rw [ncard_sdiff_singleton_of_mem (show a ∈ mins P from ha), hl]
  exact one_lt_ncard_iff_nontrivial.mpr (s.two_lower hz.1)

theorem Core.omitted_max (s : Core P) (hh : (maxes P).ncard = 3)
    (hz : z ∈ body P) {a : P} (ha : IsMax a) (hn : ¬ z ≤ a) :
    higher z = maxes P \ {a} :=
  s.dual.omitted_min hh ⟨hz.2, hz.1⟩ ha hn

theorem Core.duplicate (s : Core P) (hl : (mins P).ncard = 3) (hh : (maxes P).ncard = 3)
    (hx : x ∈ body P) (hy : y ∈ body P) (hz : z ∈ body P) (hw : w ∈ body P)
    (hn : ¬ flat x y z) (hm : ¬ flat x y w) : Same w z := by
  obtain ⟨a, ha, ha'⟩ := s.shared_lower hl _ hx _ hy
  obtain ⟨b, hb, hb'⟩ := s.shared_higher hh _ hx _ hy
  have lo (u : P) (hu : u ∈ body P) (h : ¬ flat x y u) :
      lower u = mins P \ {a} :=
    s.omitted_min hl hu ha.1 fun e ↦ h (.inl ⟨a, ha.1, ha.2, ha'.2, e⟩)
  have hi (u : P) (hu : u ∈ body P) (h : ¬ flat x y u) :
      higher u = maxes P \ {b} :=
    s.omitted_max hh hu hb.1 fun e ↦ h (.inr ⟨b, hb.1, hb.2, hb'.2, e⟩)
  exact ⟨(lo w hw hm).trans (lo z hz hn).symm, (hi w hw hm).trans (hi z hz hn).symm⟩

/-- Three points in each extremal layer suffice. There is no bound on the middle layer. -/
theorem Layered.extremal_cones (s : Layered P)
    (hl : (mins P).ncard = 3) (hh : (maxes P).ncard = 3) : Cones P := by
  have q : Shared P := ⟨s.shared_lower hl, s.shared_higher hh⟩
  refine ⟨q, fun x hx y hy z hz ↦ ?_⟩
  by_cases h : flat x y z
  · exact Or.inl h
  have hn : ¬ ∀ u ∈ body P, Same u x ∨ Same u y ∨ Same u z :=
    fun cov ↦ s.rotate q hx hy hz cov (fun k ↦ h (.inl k)) (Or.inl fun k ↦ h (.inr k))
  push Not at hn
  obtain ⟨w, hw, h₁, h₂, h₃⟩ := hn
  refine Or.inr ⟨w, hw, ?_, ?_, ?_⟩
  · exact by_contra fun he ↦ h₃ (s.duplicate hl hh hx hy hz hw h he)
  · exact by_contra fun he ↦ h₁ (s.duplicate hl hh hy hz hx hw (not_flat_cycle h) he)
  exact by_contra fun he ↦ h₂ (s.duplicate hl hh hx hz hy hw (not_flat_swap h) he)

/-- If three middle points have shared bounds, all three have a common bound on some side. -/
theorem Layered.middle_cones (s : Layered P)
    (hm : (body P).ncard = 3) (q : Shared P) : Cones P := by
  obtain ⟨x, y, z, t⟩ := Triple.exists_of_card hm
  refine ⟨q, fun i hi j hj k hk ↦ Or.inl ?_⟩
  by_cases e : (low x y z).Nonempty
  · obtain ⟨a, ha⟩ := e
    exact .inl ⟨a, ha.1, t.lower_ends ha hi, t.lower_ends ha hj, t.lower_ends ha hk⟩
  obtain ⟨a, ha⟩ := (t.high_unique s q e).1
  exact .inr ⟨a, ha.1, t.higher_ends ha hi, t.higher_ends ha hj, t.higher_ends ha hk⟩

theorem Core.cones (s : Core P) (hc : Nat.card P ≤ 10) : Cones P := by
  have h := s.layered (by omega)
  have := h.three
  have := s.layers
  have := s.three_mins hc
  have := s.three_maxes hc
  by_cases he : (body P).ncard = 3
  · apply h.middle_cones he
    by_cases hl : (mins P).ncard = 3
    · exact h.shared hl he
    have hu : (maxes P).ncard = 3 := by omega
    exact Shared.of_dual (h.dual.shared hu (by rw [dual_body_eq]; exact he))
  exact h.extremal_cones (by omega) (by omega)

end

end TopologyByExample.FinitePoset.SmallFixed
