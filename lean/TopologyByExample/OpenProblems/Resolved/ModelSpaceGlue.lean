/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceFin

/-!
# Amalgamation of finite conditions

Two finite conditions that agree on their common points have a common extension, if the values of
the colouring at the pairs with one point in each condition are large. A further set of a common
point can then be chosen in such a way that it contains only the points covered by the smaller
points of the first condition.

The arguments are those of Lemma 5.3 and Lemma 6.1 in Juhász, Koszmider and Soukup, *A first
countable, initially `ω₁`-compact but non-compact space*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

variable {K Ω : Type*} [LinearOrder K] [LinearOrder Ω] [OrderBot Ω]
  {s : Side K Ω} {u v w : Fp K} {x y z d : K} {j : ℕ}

/-- The point `z` belongs only to the first and the point `g` only to the second of two finite
conditions, or conversely. -/
def Apart (u w : Fp K) (z g : K) : Prop :=
  (z ∈ u.a ∧ z ∉ w.a ∧ g ∈ w.a ∧ g ∉ u.a) ∨ (z ∈ w.a ∧ z ∉ u.a ∧ g ∈ u.a ∧ g ∉ w.a)

/-- Two finite conditions agree on their common points, and the values of the colouring at the
other pairs are large. -/
structure Match (s : Side K Ω) (u w : Fp K) : Prop where
  /-- The numbers of sets are equal. -/
  n : u.n = w.n
  /-- The sets agree. -/
  h : ∀ {x j y}, x ∈ u.a → x ∈ w.a → y ∈ u.a → y ∈ w.a → (u.h x j y ↔ w.h x j y)
  /-- The finite sets agree. -/
  i : ∀ {x y j z}, x ∈ u.a → x ∈ w.a → y ∈ u.a → y ∈ w.a → (u.i x y j z ↔ w.i x y j z)
  /-- The values are large in comparison with common points below the pair. -/
  low : ∀ {z g t}, Apart u w z g → t ∈ u.a → t ∈ w.a → t < z → z < g → s.ρ t g ≤ s.ρ z g
  /-- The values are large in comparison with common points between the two points. -/
  mid : ∀ {z g t}, Apart u w z g → t ∈ u.a → t ∈ w.a → z < t → t < g → s.ρ z t ≤ s.ρ z g

theorem Match.symm (h : Match s u w) : Match s w u :=
  ⟨h.n.symm, fun h₁ h₂ h₃ h₄ ↦ (h.h h₂ h₁ h₄ h₃).symm, fun h₁ h₂ h₃ h₄ ↦ (h.i h₂ h₁ h₄ h₃).symm,
    fun h₁ h₂ h₃ ↦ h.low h₁.symm h₃ h₂, fun h₁ h₂ h₃ ↦ h.mid h₁.symm h₃ h₂⟩

/-- The point `d` is the least common point whose largest set in `u` contains `y`. -/
def Least (u w : Fp K) (d y : K) : Prop :=
  d ∈ u.a ∧ d ∈ w.a ∧ u.h d 0 y ∧ ∀ e ∈ u.a, e ∈ w.a → u.h e 0 y → d ≤ e

theorem Least.unique {e : K} (h : Least u w d y) (h' : Least u w e y) : d = e :=
  (h.2.2.2 e h'.1 h'.2.1 h'.2.2.1).antisymm (h'.2.2.2 d h.1 h.2.1 h.2.2.1)

theorem exists_least {e : K} (h₁ : e ∈ u.a) (h₂ : e ∈ w.a) (h : u.h e 0 y) :
    ∃ d, Least u w d y := by
  obtain ⟨d, hd, hmin⟩ := Set.exists_min_image {e | e ∈ u.a ∧ e ∈ w.a ∧ u.h e 0 y} id
    (u.fin.subset fun _ h ↦ h.1) ⟨e, h₁, h₂, h⟩
  exact ⟨d, hd.1, hd.2.1, hd.2.2, fun e h₁ h₂ h ↦ hmin e ⟨h₁, h₂, h⟩⟩

theorem least_self (h₁ : y ∈ u.a) (h₂ : y ∈ w.a) : Least u w y y :=
  ⟨h₁, h₂, u.h_self h₁ u.pos, fun _ _ _ h ↦ (u.h_dom h).2.2.2⟩

/-- The sets of the amalgamation. -/
def GlueH (u w : Fp K) (x : K) (j : ℕ) (y : K) : Prop :=
  (u.h x j y ∨ w.h x j y) ∨ (x ∈ w.a ∧ x ∉ u.a ∧ y ∉ w.a ∧ ∃ d, Least u w d y ∧ w.h x j d) ∨
    (x ∈ u.a ∧ x ∉ w.a ∧ y ∉ u.a ∧ ∃ d, Least w u d y ∧ u.h x j d)

theorem glueH_comm : GlueH u w x j y ↔ GlueH w u x j y := by
  unfold GlueH
  rw [or_comm (a := u.h x j y), or_comm (b := x ∈ u.a ∧ _)]

theorem Match.glueH_iff (hM : Match s u w) (hx : x ∈ u.a) (hy : y ∈ u.a) :
    GlueH u w x j y ↔ u.h x j y := by
  refine ⟨?_, fun h ↦ .inl (.inl h)⟩
  rintro ((h | h) | ⟨-, h, -⟩ | ⟨-, -, h, -⟩)
  · exact h
  · exact (hM.h hx (w.h_dom h).1 hy (w.h_dom h).2.2.1).mpr h
  · exact (h hx).elim
  · exact (h hy).elim

/-- A common point contains `y` if and only if it contains the least common point over `y`. -/
theorem Match.least_iff (hM : Match s u w) (hx : x ∈ u.a) (hx' : x ∈ w.a) (hj : j < u.n)
    (hd : Least u w d y) (h0 : d = x → j = 0) : u.h x j y ↔ u.h x j d := by
  rcases lt_trichotomy d x with h | rfl | h
  · by_contra hne
    obtain ⟨e, he, hy⟩ := u.rel hd.1 hx h hj hd.2.2.1 fun h' ↦ hne h'.symm
    have he' := (hM.i hd.1 hd.2.1 hx hx').mp he
    exact (hd.2.2.2 e (u.i_dom he).2.2.2.2.1 (w.i_dom he').2.2.2.2.1 hy).not_gt
      (u.i_dom he).2.2.2.2.2
  · obtain rfl := h0 rfl
    exact iff_of_true hd.2.2.1 (u.h_self hx hj)
  · exact iff_of_false (fun h' ↦ (hd.2.2.2 x hx hx' (u.h_zero h')).not_gt h)
      fun h' ↦ (u.h_dom h').2.2.2.not_gt h

theorem Match.glueH_iff_least (hM : Match s u w) (hx : x ∈ w.a) (hy : y ∈ u.a) (hj : j < u.n)
    (hd : Least u w d y) (h0 : d = x → j = 0) : GlueH u w x j y ↔ w.h x j d := by
  by_cases hx' : x ∈ u.a
  · rw [hM.glueH_iff hx' hy, hM.least_iff hx' hx hj hd h0, hM.h hx' hx hd.1 hd.2.1]
  · by_cases hy' : y ∈ w.a
    · obtain rfl := hd.unique (least_self hy hy')
      rw [glueH_comm, hM.symm.glueH_iff hx hy']
    · refine ⟨?_, fun h ↦ .inr (.inl ⟨hx, hx', hy', d, hd, h⟩)⟩
      rintro ((h | h) | ⟨-, -, -, e, he, h⟩ | ⟨h, -⟩)
      · exact (hx' (u.h_dom h).1).elim
      · exact (hy' (w.h_dom h).2.2.1).elim
      · rwa [hd.unique he]
      · exact (hx' h).elim

theorem glueH_zero (h : GlueH u w x j y) : GlueH u w x 0 y := by
  rcases h with (h | h) | ⟨h₁, h₂, h₃, d, hd, h⟩ | ⟨h₁, h₂, h₃, d, hd, h⟩
  · exact .inl (.inl (u.h_zero h))
  · exact .inl (.inr (w.h_zero h))
  · exact .inr (.inl ⟨h₁, h₂, h₃, d, hd, w.h_zero h⟩)
  · exact .inr (.inr ⟨h₁, h₂, h₃, d, hd, u.h_zero h⟩)

theorem Match.exists_least (hM : Match s u w) (hx : x ∈ w.a) (hy : y ∈ u.a)
    (h : GlueH u w x j y) : ∃ d, Least u w d y ∧ w.h x 0 d := by
  replace h := glueH_zero h
  by_cases hx' : x ∈ u.a
  · rw [hM.glueH_iff hx' hy] at h
    obtain ⟨d, hd⟩ := GenericSpace.exists_least hx' hx h
    exact ⟨d, hd, by rwa [← hM.h hx' hx hd.1 hd.2.1, ← hM.least_iff hx' hx u.pos hd fun _ ↦ rfl]⟩
  · by_cases hy' : y ∈ w.a
    · exact ⟨y, least_self hy hy', (hM.symm.glueH_iff hx hy').mp (glueH_comm.mp h)⟩
    · rcases h with (h | h) | ⟨-, -, -, d, hd, h⟩ | ⟨h, -⟩
      · exact (hx' (u.h_dom h).1).elim
      · exact (hy' (w.h_dom h).2.2.1).elim
      · exact ⟨d, hd, h⟩
      · exact (hx' h).elim

/-- The finite sets of the amalgamation. -/
def GlueI (s : Side K Ω) (u w : Fp K) (x y : K) (j : ℕ) (z : K) : Prop :=
  (u.i x y j z ∨ w.i x y j z) ∨ Apart u w x y ∧ x < y ∧ j < u.n ∧ (z ∈ u.a ∨ z ∈ w.a) ∧ z < x ∧
    s.ρ z y ≤ s.ρ x y

theorem Match.glueI_comm (hM : Match s u w) {j : ℕ} :
    GlueI s u w x y j z ↔ GlueI s w u x y j z := by
  unfold GlueI Apart
  rw [hM.n, or_comm (a := u.i x y j z), or_comm (a := z ∈ u.a),
    or_comm (a := x ∈ u.a ∧ x ∉ w.a ∧ _)]

theorem Match.rel_same (hM : Match s u w) (hx : x ∈ u.a) (hy : y ∈ u.a) (hxy : x < y)
    (hj : j < u.n) (hz : GlueH u w x 0 z) (hzm : z ∈ u.a ∨ z ∈ w.a)
    (hne : ¬(GlueH u w y j x ↔ GlueH u w y j z)) :
    ∃ e, GlueI s u w x y j e ∧ GlueH u w e 0 z := by
  rw [hM.glueH_iff hy hx] at hne
  by_cases hzu : z ∈ u.a
  · rw [hM.glueH_iff hx hzu] at hz
    rw [hM.glueH_iff hy hzu] at hne
    obtain ⟨e, he, h⟩ := u.rel hx hy hxy hj hz hne
    exact ⟨e, .inl (.inl he), .inl (.inl h)⟩
  · have hzw := hzm.resolve_left hzu
    obtain ⟨d, hd, hxd⟩ := hM.symm.exists_least hx hzw (glueH_comm.mp hz)
    have hdx := (u.h_dom hxd).2.2.2
    rw [glueH_comm, hM.symm.glueH_iff_least hy hzw (hM.n ▸ hj) hd
      fun h ↦ ((hdx.trans_lt hxy).ne h).elim] at hne
    obtain ⟨e, he, h⟩ := u.rel hx hy hxy hj hxd hne
    exact ⟨e, .inl (.inl he), glueH_comm.mpr ((hM.symm.glueH_iff_least (u.h_dom h).1 hzw
      w.pos hd fun _ ↦ rfl).mpr h)⟩

theorem Match.rel_apart (hM : Match s u w) (hu : u.Ok s) (hw : w.Ok s) (hx : x ∈ u.a)
    (hx' : x ∉ w.a) (hy : y ∈ w.a) (hy' : y ∉ u.a) (hxy : x < y)
    (hj : j < u.n) (hz : GlueH u w x 0 z) (hzm : z ∈ u.a ∨ z ∈ w.a)
    (hne : ¬(GlueH u w y j x ↔ GlueH u w y j z)) :
    ∃ e, GlueI s u w x y j e ∧ GlueH u w e 0 z := by
  have hap : Apart u w x y := .inl ⟨hx, hx', hy, hy'⟩
  have hI {e : K} (he : e ∈ u.a ∨ e ∈ w.a) (hex : e < x) (hle : s.ρ e y ≤ s.ρ x y) :
      GlueI s u w x y j e := .inr ⟨hap, hxy, hj, he, hex, hle⟩
  by_cases hzu : z ∈ u.a
  · rw [hM.glueH_iff hx hzu] at hz
    -- the least common point that contains `x` or `z`
    have hex : ∃ d ∈ u.a, d ∈ w.a ∧ d < y ∧ (u.h d 0 x ∨ u.h d 0 z) := by
      by_contra hno
      refine hne ⟨fun h ↦ (hno ?_).elim, fun h ↦ (hno ?_).elim⟩
      · obtain ⟨d, hd, h'⟩ := hM.exists_least hy hx h
        exact ⟨d, hd.1, hd.2.1, (w.h_dom h').2.2.2.lt_of_ne fun he ↦ hy' (he ▸ hd.1),
          .inl hd.2.2.1⟩
      · obtain ⟨d, hd, h'⟩ := hM.exists_least hy hzu h
        exact ⟨d, hd.1, hd.2.1, (w.h_dom h').2.2.2.lt_of_ne fun he ↦ hy' (he ▸ hd.1),
          .inr hd.2.2.1⟩
    obtain ⟨d, ⟨hdu, hdw, hdy, hd⟩, hmin⟩ := Set.exists_min_image
      {d | d ∈ u.a ∧ d ∈ w.a ∧ d < y ∧ (u.h d 0 x ∨ u.h d 0 z)} id
      (u.fin.subset fun _ h ↦ h.1) (by
        obtain ⟨d, h₁, h₂, h₃, h₄⟩ := hex
        exact ⟨d, h₁, h₂, h₃, h₄⟩)
    have hleast {p : K} (h : u.h d 0 p) (hp : p = x ∨ p = z) : Least u w d p := by
      refine ⟨hdu, hdw, h, fun e h₁ h₂ h₃ ↦ ?_⟩
      rcases lt_or_ge e y with hey | hey
      · exact hmin e ⟨h₁, h₂, hey, by rcases hp with rfl | rfl <;> simp [h₃]⟩
      · exact hdy.le.trans hey
    rcases lt_trichotomy d x with hdx | rfl | hxd
    · have hdz := hd.resolve_left fun h ↦ (u.h_dom h).2.2.2.not_gt hdx
      exact ⟨d, hI (.inl hdu) hdx (hM.low hap hdu hdw hdx hxy), .inl (.inl hdz)⟩
    · exact (hx' hdw).elim
    · have hone : ¬(u.h d 0 x ↔ u.h d 0 z) := by
        intro h
        have h₁ := hleast (by tauto : u.h d 0 x) (.inl rfl)
        have h₂ := hleast (by tauto : u.h d 0 z) (.inr rfl)
        rw [hM.glueH_iff_least hy hx hj h₁ fun h ↦ (hdy.ne h).elim,
          hM.glueH_iff_least hy hzu hj h₂ fun h ↦ (hdy.ne h).elim] at hne
        exact hne .rfl
      obtain ⟨e, he, hez⟩ := u.rel hx hdu hxd u.pos hz hone
      obtain ⟨-, -, -, -, hea, hex⟩ := u.i_dom he
      refine ⟨e, hI (.inl hea) hex ?_, .inl (.inl hez)⟩
      have h₁ := hM.mid hap hdu hdw hxd hdy
      have h₂ := hu.le he
      have h₃ := s.law.lower e (hu.sub hea) x (hu.sub hx) d (hu.sub hdu) hex hxd
      have h₄ := s.law.outer e (hu.sub hea) x (hu.sub hx) y (hw.sub hy) hex hxy
      rcases h₄ with h₄ | h₄
      · rcases h₃ with h₃ | h₃
        · exact h₄.trans (h₃.trans (h₂.trans h₁))
        · exact h₄.trans (h₃.trans h₁)
      · exact h₄
  · have hzw := hzm.resolve_left hzu
    obtain ⟨d, hd, hxd⟩ := hM.symm.exists_least hx hzw (glueH_comm.mp hz)
    have hdx : d < x := (u.h_dom hxd).2.2.2.lt_of_ne fun h ↦ hx' (h ▸ hd.1)
    exact ⟨d, hI (.inl hd.2.1) hdx (hM.low hap hd.2.1 hd.1 hdx hxy), .inl (.inr hd.2.2.1)⟩

theorem glueH_dom (hn : u.n = w.n) (h : GlueH u w x j y) :
    (x ∈ u.a ∨ x ∈ w.a) ∧ j < u.n ∧ (y ∈ u.a ∨ y ∈ w.a) ∧ y ≤ x := by
  rcases h with (h | h) | ⟨h₁, -, -, d, hd, h⟩ | ⟨h₁, -, -, d, hd, h⟩
  · obtain ⟨h₁, h₂, h₃, h₄⟩ := u.h_dom h
    exact ⟨.inl h₁, h₂, .inl h₃, h₄⟩
  · obtain ⟨h₁, h₂, h₃, h₄⟩ := w.h_dom h
    exact ⟨.inr h₁, hn ▸ h₂, .inr h₃, h₄⟩
  · have h₂ := u.h_dom hd.2.2.1
    have h₃ := w.h_dom h
    exact ⟨.inr h₁, hn ▸ h₃.2.1, .inl h₂.2.2.1, h₂.2.2.2.trans h₃.2.2.2⟩
  · have h₂ := w.h_dom hd.2.2.1
    have h₃ := u.h_dom h
    exact ⟨.inl h₁, h₃.2.1, .inr h₂.2.2.1, h₂.2.2.2.trans h₃.2.2.2⟩

/-- The amalgamation of two finite conditions. -/
def Match.glue (hM : Match s u w) (hu : u.Ok s) (hw : w.Ok s) : Fp K where
  a := u.a ∪ w.a
  n := u.n
  h := GlueH u w
  i := GlueI s u w
  fin := u.fin.union w.fin
  pos := u.pos
  h_dom := glueH_dom hM.n
  h_self := by
    rintro x j (hx | hx) hj
    · exact .inl (.inl (u.h_self hx hj))
    · exact .inl (.inr (w.h_self hx (hM.n ▸ hj)))
  h_zero := glueH_zero
  i_dom := by
    rintro x y j z ((h | h) | ⟨h, h₁, h₂, h₃, h₄, -⟩)
    · obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ := u.i_dom h
      exact ⟨.inl h₁, .inl h₂, h₃, h₄, .inl h₅, h₆⟩
    · obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ := w.i_dom h
      exact ⟨.inr h₁, .inr h₂, h₃, hM.n ▸ h₄, .inr h₅, h₆⟩
    · refine ⟨?_, ?_, h₁, h₂, h₃, h₄⟩
      · exact h.imp (·.1) (·.1)
      · exact h.symm.imp (·.2.2.1) (·.2.2.1)
  rel := by
    intro x y j z hx hy hxy hj hz hne
    have hzm : z ∈ u.a ∨ z ∈ w.a := (glueH_dom hM.n hz).2.2.1
    have hsymm (h : ∃ e, GlueI s w u x y j e ∧ GlueH w u e 0 z) :
        ∃ e, GlueI s u w x y j e ∧ GlueH u w e 0 z := by
      obtain ⟨e, h₁, h₂⟩ := h
      exact ⟨e, hM.glueI_comm.mpr h₁, glueH_comm.mpr h₂⟩
    have hne' : ¬(GlueH w u y j x ↔ GlueH w u y j z) := by rwa [glueH_comm, @glueH_comm _ _ w]
    by_cases hxu : x ∈ u.a
    · by_cases hyu : y ∈ u.a
      · exact hM.rel_same hxu hyu hxy hj hz hzm hne
      · have hyw := hy.resolve_left hyu
        by_cases hxw : x ∈ w.a
        · exact hsymm (hM.symm.rel_same hxw hyw hxy (hM.n ▸ hj) (glueH_comm.mp hz) hzm.symm hne')
        · exact hM.rel_apart hu hw hxu hxw hyw hyu hxy hj hz hzm hne
    · have hxw := hx.resolve_left hxu
      by_cases hyw : y ∈ w.a
      · exact hsymm (hM.symm.rel_same hxw hyw hxy (hM.n ▸ hj) (glueH_comm.mp hz) hzm.symm hne')
      · exact hsymm (hM.symm.rel_apart hw hu hxw hxu (hy.resolve_right hyw) hyw hxy (hM.n ▸ hj)
          (glueH_comm.mp hz) hzm.symm hne')

theorem Match.glue_ok (hM : Match s u w) (hu : u.Ok s) (hw : w.Ok s) : (hM.glue hu hw).Ok s := by
  refine ⟨Set.union_subset hu.sub hw.sub, fun {x y j z} h ↦ ?_⟩
  rcases h with (h | h) | h
  · exact hu.le h
  · exact hw.le h
  · exact h.2.2.2.2.2

theorem Match.ext_glue (hM : Match s u w) (hu : u.Ok s) (hw : w.Ok s) :
    u.Ext (hM.glue hu hw) := by
  refine ⟨Set.subset_union_left, le_rfl, fun hx _ hy ↦ hM.glueH_iff hx hy, fun {x y j z} hx hy _ ↦
    ⟨?_, fun h ↦ .inl (.inl h)⟩⟩
  rintro ((h | h) | ⟨(h | h), -⟩)
  · exact h
  · exact (hM.i hx (w.i_dom h).1 hy (w.i_dom h).2.1).mpr h
  · exact (h.2.2.2 hy).elim
  · exact (h.2.1 hx).elim

theorem Match.ext_glue' (hM : Match s u w) (hu : u.Ok s) (hw : w.Ok s) :
    w.Ext (hM.glue hu hw) := by
  have h := hM.symm.ext_glue hw hu
  exact ⟨Set.subset_union_right, hM.n.ge, fun hx hj hy ↦ glueH_comm.trans (h.h hx hj hy),
    fun hx hy hj ↦ hM.glueI_comm.trans (h.i hx hy hj)⟩

/-- A point from one of the conditions in a set of the other one is covered by a common point. -/
theorem Match.cover (hM : Match s u w) (hu : u.Ok s) (hw : w.Ok s) (hx : x ∈ w.a) (hy : y ∈ u.a)
    (h : (hM.glue hu hw).h x 0 y) : ∃ d ∈ u.a, d ∈ w.a ∧ d ≤ x ∧ (hM.glue hu hw).h d 0 y := by
  obtain ⟨d, hd, h'⟩ := hM.exists_least hx hy h
  exact ⟨d, hd.1, hd.2.1, (w.h_dom h').2.2.2, .inl (.inl hd.2.2.1)⟩

theorem Match.cover' (hM : Match s u w) (hu : u.Ok s) (hw : w.Ok s) (hx : x ∈ u.a) (hy : y ∈ w.a)
    (h : (hM.glue hu hw).h x 0 y) : ∃ d ∈ u.a, d ∈ w.a ∧ d ≤ x ∧ (hM.glue hu hw).h d 0 y := by
  obtain ⟨d, hd, h'⟩ := hM.symm.exists_least hx hy (glueH_comm.mp h)
  exact ⟨d, hd.2.1, hd.1, (u.h_dom h').2.2.2, .inl (.inr hd.2.2.1)⟩

/-- The properties of the amalgamation. -/
theorem Match.exists_glue (hM : Match s u w) (hu : u.Ok s) (hw : w.Ok s) :
    ∃ g : Fp K, g.Ok s ∧ u.Ext g ∧ w.Ext g ∧ g.a = u.a ∪ w.a ∧ g.n = u.n ∧
      (∀ x ∈ w.a, ∀ y ∈ u.a, g.h x 0 y → ∃ d ∈ u.a, d ∈ w.a ∧ d ≤ x ∧ g.h d 0 y) ∧
      ∀ x ∈ u.a, ∀ y ∈ w.a, g.h x 0 y → ∃ d ∈ u.a, d ∈ w.a ∧ d ≤ x ∧ g.h d 0 y :=
  ⟨hM.glue hu hw, hM.glue_ok hu hw, hM.ext_glue hu hw, hM.ext_glue' hu hw, rfl, rfl,
    fun _ hx _ hy ↦ hM.cover hu hw hx hy, fun _ hx _ hy ↦ hM.cover' hu hw hx hy⟩

/-- The amalgamation has an extension with a further set of a common point `α` that contains only
points covered by the first condition below `α`. -/
theorem Match.exists_split (hM : Match s u w) (hu : u.Ok s) (hw : w.Ok s) {α : K} (hα : α ∈ u.a)
    (hα' : α ∈ w.a)
    (hlow : ∀ {η d}, η ∈ w.a → η ∉ u.a → d ∈ u.a → d ∈ w.a → d < η → η < α → s.ρ d α ≤ s.ρ η α)
    (hmid : ∀ {η d}, η ∈ w.a → η ∉ u.a → d ∈ u.a → d ∈ w.a → η < d → d < α → s.ρ η d ≤ s.ρ η α) :
    ∃ e : Fp K, e.Ok s ∧ u.Ext e ∧ w.Ext e ∧ u.n < e.n ∧ ∀ y, e.h α u.n y ↔
      y = α ∨ e.h α 0 y ∧ ∃ ξ ∈ u.a, ξ < α ∧ e.h ξ 0 y := by
  obtain ⟨g, hg, hug, hwg, hga, hgn, hcov₁, hcov₂⟩ := hM.exists_glue hu hw
  have hga' {x : K} : x ∈ g.a ↔ x ∈ u.a ∨ x ∈ w.a := by rw [hga, Set.mem_union]
  have hαg : α ∈ g.a := hug.sub hα
  let P (y : K) : Prop := ∃ ξ ∈ u.a, ξ < α ∧ g.h ξ 0 y
  let H (x : K) (j : ℕ) (y : K) : Prop :=
    g.h x j y ∨ x ∈ g.a ∧ j = g.n ∧ (y = x ∨ x = α ∧ g.h α 0 y ∧ P y)
  let I (x y : K) (j : ℕ) (z : K) : Prop :=
    g.i x y j z ∨ y = α ∧ x ∈ g.a ∧ x < α ∧ j = g.n ∧ z ∈ g.a ∧ z < x ∧ s.ρ z α ≤ s.ρ x α
  have hH {x y : K} {j : ℕ} (hj : j < g.n) : H x j y ↔ g.h x j y :=
    or_iff_left fun h ↦ hj.ne h.2.1
  have hHn {x y : K} (hx : x ∈ g.a) : H x g.n y ↔ y = x ∨ x = α ∧ g.h α 0 y ∧ P y := by
    refine ⟨fun h ↦ ?_, fun h ↦ .inr ⟨hx, rfl, h⟩⟩
    exact (h.resolve_left fun h' ↦ (g.h_dom h').2.1.false).2.2
  have hPα {y : K} (h : P y) : y ≠ α := by
    rintro rfl
    obtain ⟨ξ, -, h₁, h₂⟩ := h
    exact (g.h_dom h₂).2.2.2.not_gt h₁
  -- the main point: a point `z` below `η` that is separated from `η` by the new set is covered
  have key {η z : K} (hη : η ∈ g.a) (hηα : η < α) (hz : g.h η 0 z)
      (hne : ¬(g.h α 0 η ∧ P η ↔ g.h α 0 z ∧ P z)) :
      ∃ e ∈ g.a, e < η ∧ s.ρ e α ≤ s.ρ η α ∧ g.h e 0 z := by
    have hcov : ¬(g.h α 0 η ↔ g.h α 0 z) →
        ∃ e ∈ g.a, e < η ∧ s.ρ e α ≤ s.ρ η α ∧ g.h e 0 z := fun h ↦ by
      obtain ⟨e, he, h'⟩ := g.rel hη hαg hηα g.pos hz h
      exact ⟨e, (g.i_dom he).2.2.2.2.1, (g.i_dom he).2.2.2.2.2, hg.le he, h'⟩
    by_cases hηu : η ∈ u.a
    · have h₁ : P η := ⟨η, hηu, hηα, g.h_self hη g.pos⟩
      have h₂ : P z := ⟨η, hηu, hηα, hz⟩
      exact hcov fun h ↦ hne (by simp [h₁, h₂, h])
    · have hηw : η ∈ w.a := (hga'.mp hη).resolve_left hηu
      by_cases hsep : g.h α 0 η ↔ g.h α 0 z
      swap
      · exact hcov hsep
      have hPne : ¬(P η ↔ P z) := fun h ↦ hne (by rw [h, hsep])
      -- a common point that contains exactly one of the two points
      have hex : ∃ d ∈ u.a, d ∈ w.a ∧ d < α ∧ (g.h d 0 η ∨ g.h d 0 z) := by
        by_cases hPη : P η
        · obtain ⟨ξ, hξ, hξα, h⟩ := hPη
          obtain ⟨d, h₁, h₂, h₃, h₄⟩ := hcov₂ ξ hξ η hηw h
          exact ⟨d, h₁, h₂, h₃.trans_lt hξα, .inl h₄⟩
        · obtain ⟨ξ, hξ, hξα, h⟩ : P z := by tauto
          by_cases hzw : z ∈ w.a
          · obtain ⟨d, h₁, h₂, h₃, h₄⟩ := hcov₂ ξ hξ z hzw h
            exact ⟨d, h₁, h₂, h₃.trans_lt hξα, .inr h₄⟩
          · obtain ⟨d, h₁, h₂, h₃, h₄⟩ := hcov₁ η hηw z
              ((hga'.mp (g.h_dom hz).2.2.1).resolve_right hzw) hz
            exact ⟨d, h₁, h₂, h₃.trans_lt hηα, .inr h₄⟩
      obtain ⟨d, hdu, hdw, hdα, hd⟩ := hex
      have hdg : d ∈ g.a := hug.sub hdu
      have hone : ¬(g.h d 0 η ↔ g.h d 0 z) := fun h ↦ hPne
        (iff_of_true ⟨d, hdu, hdα, by tauto⟩ ⟨d, hdu, hdα, by tauto⟩)
      rcases lt_trichotomy d η with h | rfl | h
      · refine ⟨d, hdg, h, hlow hηw hηu hdu hdw h hηα, hd.resolve_left fun h' ↦ ?_⟩
        exact (g.h_dom h').2.2.2.not_gt h
      · exact (hηu hdu).elim
      · obtain ⟨e, he, h'⟩ := g.rel hη hdg h g.pos hz hone
        obtain ⟨-, -, -, -, hea, heη⟩ := g.i_dom he
        refine ⟨e, hea, heη, ?_, h'⟩
        have h₁ := hmid hηw hηu hdu hdw h hdα
        have h₂ := hg.le he
        have h₃ := s.law.lower e (hg.sub hea) η (hg.sub hη) d (hg.sub hdg) heη h
        have h₄ := s.law.outer e (hg.sub hea) η (hg.sub hη) α (hg.sub hαg) heη hηα
        rcases h₄ with h₄ | h₄
        · rcases h₃ with h₃ | h₃
          · exact h₄.trans (h₃.trans (h₂.trans h₁))
          · exact h₄.trans (h₃.trans h₁)
        · exact h₄
  let e : Fp K :=
    { a := g.a
      n := g.n + 1
      h := H
      i := I
      fin := g.fin
      pos := Nat.succ_pos _
      h_dom := by
        rintro x j y (h | ⟨hx, rfl, h⟩)
        · obtain ⟨h₁, h₂, h₃, h₄⟩ := g.h_dom h
          exact ⟨h₁, h₂.trans (Nat.lt_succ_self _), h₃, h₄⟩
        · refine ⟨hx, Nat.lt_succ_self _, ?_⟩
          rcases h with rfl | ⟨rfl, h, -⟩
          · exact ⟨hx, le_rfl⟩
          · exact (g.h_dom h).2.2
      h_self := by
        intro x j hx hj
        rcases (Nat.lt_succ_iff.mp hj).lt_or_eq with h | rfl
        · exact .inl (g.h_self hx h)
        · exact .inr ⟨hx, rfl, .inl rfl⟩
      h_zero := by
        rintro x j y (h | ⟨hx, rfl, h⟩)
        · exact .inl (g.h_zero h)
        · rcases h with rfl | ⟨rfl, h, -⟩
          · exact .inl (g.h_self hx g.pos)
          · exact .inl h
      i_dom := by
        rintro x y j z (h | ⟨rfl, h₁, h₂, rfl, h₃, h₄, -⟩)
        · obtain ⟨h₁, h₂, h₃, h₄, h₅⟩ := g.i_dom h
          exact ⟨h₁, h₂, h₃, h₄.trans (Nat.lt_succ_self _), h₅⟩
        · exact ⟨h₁, hαg, h₂, Nat.lt_succ_self _, h₃, h₄⟩
      rel := by
        intro x y j z hx hy hxy hj hz hne
        rw [hH g.pos] at hz
        rcases (Nat.lt_succ_iff.mp hj).lt_or_eq with h | rfl
        · rw [hH h, hH h] at hne
          obtain ⟨e, he, h'⟩ := g.rel hx hy hxy h hz hne
          exact ⟨e, .inl he, .inl h'⟩
        · rw [hHn hy, hHn hy] at hne
          have hzy := ((g.h_dom hz).2.2.2.trans_lt hxy).ne
          simp only [hxy.ne, hzy, false_or] at hne
          by_cases hyα : y = α
          · subst hyα
            simp only [true_and] at hne
            obtain ⟨e, h₁, h₂, h₃, h₄⟩ := key hx hxy hz hne
            exact ⟨e, .inr ⟨rfl, hx, hxy, rfl, h₁, h₂, h₃⟩, .inl h₄⟩
          · simp [hyα] at hne }
  have he : g.Ext e := ⟨subset_rfl, Nat.le_succ _, fun _ hj _ ↦ hH hj,
    fun _ _ hj ↦ or_iff_left fun h ↦ hj.ne h.2.2.2.1⟩
  refine ⟨e, ⟨hg.sub, fun {x y j z} h ↦ ?_⟩, hug.trans he, hwg.trans he,
    hgn ▸ Nat.lt_succ_self _, fun y ↦ ?_⟩
  · rcases h with h | ⟨rfl, -, -, -, -, -, h⟩
    · exact hg.le h
    · exact h
  · rw [← hgn]
    refine (hHn hαg).trans (or_congr_right ?_)
    simp only [true_and]
    refine and_congr (hH g.pos).symm (exists_congr fun ξ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ (hH g.pos).symm)

end TopologyByExample.OpenProblems.Resolved.GenericSpace
