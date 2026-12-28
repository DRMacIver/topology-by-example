/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceLift

/-!
# The common extension of a condition and an extension of its copy

Let `u` be a finite condition over the side condition `s` with a point `δ`, and let `w` be a finite
condition below `δ` that extends the copy of `u`. There is a common extension of `u` and `w`, in
which every point of `w` that is not covered by the copy belongs to the largest set of `δ`.

The argument is a variant of Lemma 8.6 in Juhász, Koszmider and Soukup, *A first countable,
initially `ω₁`-compact but non-compact space*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

variable {K Ω : Type*} [LinearOrder K] [LinearOrder Ω] [OrderBot Ω]
  {s c t r : Side K Ω} {δ : K} {e : ℕ → K → K} {u v w : Fp K}

/-- If one point `x` has at least the value of a smaller point `w` with respect to one copy of `g`,
then the same holds for the first copy. -/
theorem IsCopy.le_first (hc : IsCopy s δ e c) (h : Shift s δ e) (ht : c.Ext t) {x y g : K} {m : ℕ}
    (hx : x ∈ t.A) (hy : y ∈ t.A) (hyx : y < x) (hxδ : x < e 0 δ) (hg : g ∈ s.A) (hδ : δ ≤ g)
    (hm : 0 < m) (hle : t.ρ y (e m g) ≤ t.ρ x (e m g)) : t.ρ y (e 0 g) ≤ t.ρ x (e 0 g) := by
  have hmem (m : ℕ) : e m g ∈ c.A := (hc.A _).mpr (.inr ⟨m, g, hg, hδ, rfl⟩)
  have hx₀ : x < e 0 g := hxδ.trans_le (by
    simpa [lift_of_le hδ, lift_of_le (le_refl δ)] using h.lift_le h.mem hg hδ)
  have h₀m : e 0 g < e m g := h.step 0 m g hg g hg hδ hδ hm
  have hlow {z : K} (hz : z ∈ c.A) (hzδ : z < e 0 δ) : z ∈ s.A ∧ z < δ := by
    refine ((hc.A z).mp hz).resolve_right ?_
    rintro ⟨m, g, hg, hδ, rfl⟩
    rcases (h.lt_iff hg h.mem hδ le_rfl).mp hzδ with h₁ | h₁
    · exact absurd h₁ (Nat.not_lt_zero _)
    · exact h₁.2.not_ge hδ
  by_cases hxc : x ∈ c.A
  · have hyc := ht.mem_of_le hy hxc (hmem m) hyx (hx₀.trans h₀m) hle
    obtain ⟨hxs, hx'⟩ := hlow hxc hxδ
    obtain ⟨hys, hy'⟩ := hlow hyc (hyx.trans hxδ)
    rw [ht.agree y hyc _ (hmem m) ((hyx.trans hx₀).trans h₀m), ht.agree x hxc _ (hmem m)
      (hx₀.trans h₀m), hc.low y hys hy' m g hg hδ, hc.low x hxs hx' m g hg hδ] at hle
    rwa [ht.agree y hyc _ (hmem 0) (hyx.trans hx₀), ht.agree x hxc _ (hmem 0) hx₀,
      hc.low y hys hy' 0 g hg hδ, hc.low x hxs hx' 0 g hg hδ]
  · have h₁ : s.top ≤ t.ρ x (e 0 g) := hc.top.trans (ht.new x hx hxc _ (hmem 0) hx₀)
    have h₂ : t.ρ (e 0 g) (e m g) = s.top := by
      rw [ht.agree _ (hmem 0) _ (hmem m) h₀m, hc.diff 0 m g hg g hg hδ hδ hm]
    have h₃ := t.law.lower y hy _ (ht.sub (hmem 0)) _ (ht.sub (hmem m)) (hyx.trans hx₀) h₀m
    have h₄ := t.law.outer x hx _ (ht.sub (hmem 0)) _ (ht.sub (hmem m)) hx₀ h₀m
    rw [h₂] at h₃ h₄
    have h₅ : t.ρ x (e m g) ≤ t.ρ x (e 0 g) := h₄.elim id fun h ↦ h.trans h₁
    exact h₃.elim (fun h ↦ (h.trans hle).trans h₅) fun h ↦ h.trans h₁

/-- A condition `u` over `s`, its copy `v` over `c`, an extension `w` of the copy over `t`, and a
common extension `r` of the side conditions. -/
structure Setup (s c t r : Side K Ω) (δ : K) (e : ℕ → K → K) (u v w : Fp K) : Prop where
  /-- The maps to the copies. -/
  h : Shift s δ e
  /-- The copy of the side condition. -/
  hc : IsCopy s δ e c
  /-- The finite condition respects its side condition. -/
  hu : u.Ok s
  /-- The point `δ` belongs to the finite condition. -/
  hδu : δ ∈ u.a
  /-- The copy of the finite condition. -/
  hv : IsLift u δ e v
  /-- The side condition `t` extends the copy. -/
  hct : c.Ext t
  /-- The side condition `t` lies below `δ`. -/
  htδ : ∀ x ∈ t.A, x < δ
  /-- The finite condition `w` extends the copy. -/
  hvw : v.Ext w
  /-- The finite condition `w` respects its side condition. -/
  hw : w.Ok t
  /-- The common extension extends `t`. -/
  htr : t.Ext r
  /-- The common extension extends `s`. -/
  hsr : s.Ext r
  /-- The values below the copies. -/
  hr₁ : ∀ x ∈ t.A, x < e 0 δ → ∀ g ∈ s.A, δ ≤ g → r.ρ x g = t.ρ x (e 0 g)
  /-- The values above the first point of the copies. -/
  hr₂ : ∀ x ∈ t.A, e 0 δ ≤ x → ∀ g ∈ s.A, δ ≤ g → r.ρ x g = t.top

/-- The point `y` of `w` is not covered by the copy of `u`. -/
def Free (δ : K) (e : ℕ → K → K) (u w : Fp K) (y : K) : Prop :=
  y ∈ w.a ∧ ∀ q ∈ u.a, ¬w.h (lift δ e q) 0 y

/-- The sets of the common extension. -/
def UpperH (δ : K) (e : ℕ → K → K) (u w : Fp K) (x : K) (j : ℕ) (y : K) : Prop :=
  w.h x j y ∨ x ∈ u.a ∧ δ ≤ x ∧
    ((u.h x j y ∧ δ ≤ y) ∨ (j < u.n ∧ (w.h (e 0 x) j y ∨
      Free δ e u w y ∧ u.h x j δ ∧ (x = δ → j = 0))) ∨ u.n ≤ j ∧ j < w.n ∧ y = x)

/-- The finite sets of the common extension. -/
def UpperI (r : Side K Ω) (δ : K) (u w : Fp K) (x y : K) (j : ℕ) (z : K) : Prop :=
  w.i x y j z ∨ (δ ≤ y ∧ u.i x y j z) ∨
    (x ∈ w.a ∧ x ∉ u.a ∧ y ∈ u.a ∧ δ ≤ y ∧ j < u.n ∧ z ∈ w.a ∧ z < x ∧ r.ρ z y ≤ r.ρ x y)

omit [LinearOrder Ω] [OrderBot Ω] in
theorem upperH_iff {x y : K} {j : ℕ} (hx : x < δ) : UpperH δ e u w x j y ↔ w.h x j y :=
  or_iff_left fun h' ↦ h'.2.1.not_gt hx

namespace Setup

variable (S : Setup s c t r δ e u v w)
include S

theorem hwδ {x : K} (hx : x ∈ w.a) : x < δ := S.htδ x (S.hw.sub hx)

theorem hn : u.n ≤ w.n := S.hv.n ▸ S.hvw.le

theorem hLw {q : K} (hq : q ∈ u.a) : lift δ e q ∈ w.a := S.hvw.sub (S.hv.mem q hq)

theorem hlow {q : K} (hq : q ∈ u.a) (hqδ : q < δ) : q ∈ w.a := by
  simpa [lift_of_lt hqδ] using S.hLw hq

theorem hWh {p q : K} {j : ℕ} (hp : p ∈ u.a) (hq : q ∈ u.a) (hj : j < u.n) :
    w.h (lift δ e p) j (lift δ e q) ↔ u.h p j q :=
  (S.hvw.h (S.hv.mem p hp) (S.hv.n.symm ▸ hj) (S.hv.mem q hq)).trans (S.hv.h p hp q hq j)

theorem hWi {p q z : K} {j : ℕ} (hp : p ∈ u.a) (hq : q ∈ u.a) (hj : j < u.n) :
    w.i (lift δ e p) (lift δ e q) j z ↔ ∃ r, z = lift δ e r ∧ u.i p q j r :=
  (S.hvw.i (S.hv.mem p hp) (S.hv.mem q hq) (S.hv.n.symm ▸ hj)).trans (S.hv.i p hp q hq j z)

theorem hWi₀ {x y z : K} (hx : x ∈ v.a) (hy : y ∈ v.a) : w.i x y 0 z ↔ v.i x y 0 z :=
  S.hvw.i hx hy v.pos

theorem hCL {q : K} (hq : q ∈ u.a) : ¬Free δ e u w (lift δ e q) := fun h' ↦
  h'.2 q hq (w.h_self (S.hLw hq) w.pos)

theorem hH₂ {g y : K} {j : ℕ} (hg : g ∈ u.a) (hδ : δ ≤ g) (hj : j < u.n) (hy : y < δ) :
    UpperH δ e u w g j y ↔ w.h (e 0 g) j y ∨ Free δ e u w y ∧ u.h g j δ ∧ (g = δ → j = 0) := by
  refine ⟨?_, fun h' ↦ .inr ⟨hg, hδ, .inr (.inl ⟨hj, h'⟩)⟩⟩
  rintro (h' | ⟨-, -, ⟨-, h'⟩ | h' | h'⟩)
  · exact ((S.hwδ (w.h_dom h').1).not_ge hδ).elim
  · exact (hy.not_ge h').elim
  · exact h'.2
  · exact (hj.not_ge h'.1).elim

theorem hH₃ {g y : K} {j : ℕ} (hg : g ∈ u.a) (hδ : δ ≤ g) (hj : j < u.n) (hy : δ ≤ y) :
    UpperH δ e u w g j y ↔ u.h g j y := by
  refine ⟨?_, fun h' ↦ .inr ⟨hg, hδ, .inl ⟨h', hy⟩⟩⟩
  rintro (h' | ⟨-, -, h' | ⟨-, h' | h'⟩ | h'⟩)
  · exact ((S.hwδ (w.h_dom h').1).not_ge hδ).elim
  · exact h'.1
  · exact ((S.hwδ (w.h_dom h').2.2.1).not_ge hy).elim
  · exact ((S.hwδ h'.1.1).not_ge hy).elim
  · exact (hj.not_ge h'.1).elim

theorem hH₄ {g y : K} {j : ℕ} (hδ : δ ≤ g) (hj : u.n ≤ j) (h' : UpperH δ e u w g j y) : y = g := by
  rcases h' with h' | ⟨-, -, h' | h' | h'⟩
  · exact ((S.hwδ (w.h_dom h').1).not_ge hδ).elim
  · exact ((u.h_dom h'.1).2.1.not_ge hj).elim
  · exact (h'.1.not_ge hj).elim
  · exact h'.2.2

theorem he0 {g : K} (hg : g ∈ u.a) (hδ : δ ≤ g) : e 0 δ ≤ e 0 g := by
  simpa [lift_of_le (e := e) hδ, lift_of_le (le_refl δ)] using S.h.lift_le S.h.mem (S.hu.sub hg) hδ

theorem hCiff {g : K} (hg : g ∈ u.a) (hδ : δ ≤ g) : ∃ m m', 0 < m ∧ 0 < m' ∧ e m g ∈ w.a ∧
    e m' g ∈ w.a ∧ ∀ y, y ∈ w.a → y < e 0 δ →
      (¬Free δ e u w y ↔ w.h (e m g) 0 y ∧ w.h (e m' g) 0 y) := by
  obtain ⟨m, m', hm, hm', h₁, h₂, hlt, h₃, h₄, h₅⟩ := S.hv.dbl g hg hδ
  refine ⟨m, m', hm, hm', S.hvw.sub h₁, S.hvw.sub h₂, fun y hy hyδ ↦ ⟨fun hC ↦ ?_, fun h' hC ↦ ?_⟩⟩
  · have hC : ∃ q ∈ u.a, w.h (lift δ e q) 0 y := by
      by_contra! hno
      exact hC ⟨hy, hno⟩
    obtain ⟨q, hq, hqy⟩ := hC
    obtain ⟨⟨h₆, h₇⟩, h₈⟩ := h₅ q hq
    have key {m : ℕ} (hm : 0 < m) (h₁ : e m g ∈ v.a) (h₆ : v.h (e m g) 0 (lift δ e q))
        (h₈ : ∀ z, ¬v.i (lift δ e q) (e m g) 0 z) : w.h (e m g) 0 y := by
      have h₉ : w.h (e m g) 0 (lift δ e q) := (S.hvw.h h₁ v.pos (S.hv.mem q hq)).mpr h₆
      by_contra h'
      obtain ⟨z, hz, -⟩ := w.rel (S.hLw hq) (S.hvw.sub h₁)
        (S.h.lift_lt_copy (S.hu.sub hq) (S.hu.sub hg) hδ hm) w.pos hqy fun h'' ↦ h' (h''.mp h₉)
      exact h₈ z ((S.hWi₀ (S.hv.mem q hq) h₁).mp hz)
    exact ⟨key hm h₁ h₆ fun z ↦ (h₈ z).1, key hm' h₂ h₇ fun z ↦ (h₈ z).2⟩
  · obtain ⟨z, hz, hzy⟩ := w.rel (S.hvw.sub h₁) (S.hvw.sub h₂) hlt w.pos h'.1
      fun h'' ↦ h₃ ((S.hvw.h h₂ v.pos h₁).mp (h''.mpr h'.2))
    obtain ⟨q, hq, rfl⟩ := h₄ z ((S.hWi₀ h₁ h₂).mp hz)
    exact hC.2 q hq hzy

theorem hrel₁ {x g z : K} {j : ℕ} (hx : x ∈ u.a) (hxδ : δ ≤ x) (hg : g ∈ u.a) (hxg : x < g)
    (hj : j < u.n) (hz : UpperH δ e u w x 0 z)
    (hne : ¬(UpperH δ e u w g j x ↔ UpperH δ e u w g j z)) :
    ∃ y, UpperI r δ u w x g j y ∧ UpperH δ e u w y 0 z := by
  have hδ := hxδ.trans hxg.le
  rw [S.hH₃ hg hδ hj hxδ] at hne
  rcases lt_or_ge z δ with hzδ | hzδ
  · rw [S.hH₂ hx hxδ u.pos hzδ] at hz
    rw [S.hH₂ hg hδ hj hzδ] at hne
    by_cases hCz : Free δ e u w z
    · have h₁ : u.h x 0 δ := hz.elim
        (fun h' ↦ (hCz.2 x hx (by rwa [lift_of_le (e := e) hxδ])).elim) (·.2.1)
      have h₂ : ¬w.h (e 0 g) j z := fun h' ↦ hCz.2 g hg (by
        rw [lift_of_le (e := e) hδ]
        exact w.h_zero h')
      have h₃ : g ≠ δ := (hxδ.trans_lt hxg).ne'
      simp only [h₂, hCz, h₃, false_or, true_and, false_imp_iff, and_true] at hne
      obtain ⟨y, hy, hyδ⟩ := u.rel hx hg hxg hj h₁ hne
      have hya := (u.h_dom hyδ).1
      have hy' := (u.h_dom hyδ).2.2.2
      exact ⟨y, .inr (.inl ⟨hδ, hy⟩),
        (S.hH₂ hya hy' u.pos hzδ).mpr (.inr ⟨hCz, hyδ, fun _ ↦ rfl⟩)⟩
    · simp only [hCz, false_and, or_false] at hz hne
      rw [← S.hWh hg hx hj, lift_of_le (e := e) hδ, lift_of_le (e := e) hxδ] at hne
      have hlt := S.h.mono 0 x (S.hu.sub hx) g (S.hu.sub hg) hxδ hxg
      obtain ⟨y, hy, hyz⟩ := w.rel (w.h_dom hz).1 (lift_of_le (e := e) hδ ▸ S.hLw hg) hlt
        (hj.trans_le S.hn) hz hne
      rw [← lift_of_le (e := e) hxδ, ← lift_of_le (e := e) hδ, S.hWi hx hg hj] at hy
      obtain ⟨q, rfl, hq⟩ := hy
      have hqa := (u.i_dom hq).2.2.2.2.1
      refine ⟨q, .inr (.inl ⟨hδ, hq⟩), ?_⟩
      rcases lt_or_ge q δ with hqδ | hqδ
      · rw [lift_of_lt hqδ] at hyz
        exact .inl hyz
      · rw [lift_of_le (e := e) hqδ] at hyz
        exact (S.hH₂ hqa hqδ u.pos hzδ).mpr (.inl hyz)
  · rw [S.hH₃ hx hxδ u.pos hzδ] at hz
    rw [S.hH₃ hg hδ hj hzδ] at hne
    obtain ⟨y, hy, hyz⟩ := u.rel hx hg hxg hj hz hne
    have hy' := (u.h_dom hyz)
    exact ⟨y, .inr (.inl ⟨hδ, hy⟩),
      (S.hH₃ hy'.1 (hzδ.trans hy'.2.2.2) u.pos hzδ).mpr hyz⟩

theorem hrel₂ {x g z : K} {j : ℕ} (hx : x ∈ w.a) (hg : g ∈ u.a) (hδ : δ ≤ g)
    (hj : j < u.n) (hz : w.h x 0 z) (hne : ¬(UpperH δ e u w g j x ↔ UpperH δ e u w g j z)) :
    ∃ y, UpperI r δ u w x g j y ∧ UpperH δ e u w y 0 z := by
  have hxδ := S.hwδ hx
  have hza := (w.h_dom hz).2.2.1
  have hzx := (w.h_dom hz).2.2.2
  have hzδ := hzx.trans_lt hxδ
  rw [S.hH₂ hg hδ hj hxδ, S.hH₂ hg hδ hj hzδ] at hne
  have hga : e 0 g ∈ w.a := lift_of_le (e := e) hδ ▸ S.hLw hg
  by_cases hxu : x ∈ u.a
  · have hx' : lift δ e x = x := lift_of_lt hxδ
    have h₁ : ¬Free δ e u w x := hx' ▸ S.hCL hxu
    have h₂ : ¬Free δ e u w z := fun h' ↦ h'.2 x hxu (hx'.symm ▸ hz)
    simp only [h₁, h₂, false_and, or_false] at hne
    obtain ⟨y, hy, hyz⟩ := w.rel hx hga (S.h.above x (S.hu.sub hxu) hxδ 0 g (S.hu.sub hg) hδ)
      (hj.trans_le S.hn) hz hne
    rw [← hx', ← lift_of_le (e := e) hδ, S.hWi hxu hg hj] at hy
    obtain ⟨q, rfl, hq⟩ := hy
    rw [lift_of_lt ((u.i_dom hq).2.2.2.2.2.trans hxδ)] at hyz
    exact ⟨q, .inr (.inl ⟨hδ, hq⟩), .inl hyz⟩
  have hI {y : K} (hy : y ∈ w.a) (hyx : y < x) (hle : r.ρ y g ≤ r.ρ x g) : UpperI r δ u w x g j y :=
    .inr (.inr ⟨hx, hxu, hg, hδ, hj, hy, hyx, hle⟩)
  have hxt := S.hw.sub hx
  rcases lt_or_ge x (e 0 δ) with hxe | hxe
  · have hIt {y : K} (hy : y ∈ w.a) (hyx : y < x) (hle : t.ρ y (e 0 g) ≤ t.ρ x (e 0 g)) :
        UpperI r δ u w x g j y := hI hy hyx (by
      rwa [S.hr₁ x hxt hxe g (S.hu.sub hg) hδ,
        S.hr₁ y (S.hw.sub hy) (hyx.trans hxe) g (S.hu.sub hg) hδ])
    by_cases h₁ : w.h (e 0 g) j x ↔ w.h (e 0 g) j z
    · have h₂ : ¬(Free δ e u w x ↔ Free δ e u w z) := fun h' ↦ hne (by rw [h₁, h'])
      obtain ⟨m, m', hm, hm', h₃, h₄, h₅⟩ := S.hCiff hg hδ
      have h₆ := h₅ x hx hxe
      have h₇ := h₅ z hza (hzx.trans_lt hxe)
      obtain ⟨k, hk, hka, hkne⟩ : ∃ k, 0 < k ∧ e k g ∈ w.a ∧
          ¬(w.h (e k g) 0 x ↔ w.h (e k g) 0 z) := by
        by_contra! hno
        refine h₂ (not_iff_not.mp ?_)
        rw [h₆, h₇, hno m hm h₃, hno m' hm' h₄]
      have hxk : x < e k g := (hxe.trans_le (S.he0 hg hδ)).trans
        (S.h.step 0 k g (S.hu.sub hg) g (S.hu.sub hg) hδ hδ hk)
      obtain ⟨y, hy, hyz⟩ := w.rel hx hka hxk w.pos hz hkne
      obtain ⟨-, -, -, -, hya, hyx⟩ := w.i_dom hy
      exact ⟨y, hIt hya hyx (S.hc.le_first S.h S.hct hxt (S.hw.sub hya) hyx hxe (S.hu.sub hg) hδ hk
        (S.hw.le hy)), .inl hyz⟩
    · obtain ⟨y, hy, hyz⟩ := w.rel hx hga (hxe.trans_le (S.he0 hg hδ)) (hj.trans_le S.hn) hz h₁
      obtain ⟨-, -, -, -, hya, hyx⟩ := w.i_dom hy
      exact ⟨y, hIt hya hyx (S.hw.le hy), .inl hyz⟩
  · have hzx' : z < x := hzx.lt_of_ne fun h' ↦ hne (by rw [h'])
    refine ⟨z, hI hza hzx' ?_, .inl (w.h_self hza w.pos)⟩
    rw [S.hr₂ x hxt hxe g (S.hu.sub hg) hδ]
    rcases lt_or_ge z (e 0 δ) with hze | hze
    · rw [S.hr₁ z (S.hw.sub hza) hze g (S.hu.sub hg) hδ]
      exact (t.law.lt_top z (S.hw.sub hza) _ (S.hw.sub hga) (hze.trans_le (S.he0 hg hδ))).le
    · exact (S.hr₂ z (S.hw.sub hza) hze g (S.hu.sub hg) hδ).le

end Setup

/-- The common extension. -/
theorem Setup.exists_glue (S : Setup s c t r δ e u v w) :
    ∃ f : Fp K, f.Ok r ∧ u.Ext f ∧ w.Ext f ∧
      ∀ y ∈ w.a, (∀ q ∈ u.a, ¬w.h (lift δ e q) 0 y) → f.h δ 0 y := by
  let f : Fp K :=
    { a := w.a ∪ u.a
      n := w.n
      h := UpperH δ e u w
      i := UpperI r δ u w
      fin := w.fin.union u.fin
      pos := w.pos
      h_dom := by
        rintro x j y (h' | ⟨hx, hδ, ⟨h', -⟩ | ⟨hj, h' | h'⟩ | ⟨-, hj, rfl⟩⟩)
        · obtain ⟨h₁, h₂, h₃, h₄⟩ := w.h_dom h'
          exact ⟨.inl h₁, h₂, .inl h₃, h₄⟩
        · obtain ⟨h₁, h₂, h₃, h₄⟩ := u.h_dom h'
          exact ⟨.inr h₁, h₂.trans_le S.hn, .inr h₃, h₄⟩
        · have hy := (w.h_dom h').2.2.1
          exact ⟨.inr hx, hj.trans_le S.hn, .inl hy, (S.hwδ hy).le.trans hδ⟩
        · exact ⟨.inr hx, hj.trans_le S.hn, .inl h'.1.1, (S.hwδ h'.1.1).le.trans hδ⟩
        · exact ⟨.inr hx, hj, .inr hx, le_rfl⟩
      h_self := by
        rintro x j hx hj
        by_cases hxw : x ∈ w.a
        · exact .inl (w.h_self hxw hj)
        · have hxu := hx.resolve_left hxw
          have hδ : δ ≤ x := not_lt.mp fun h' ↦ hxw (S.hlow hxu h')
          rcases lt_or_ge j u.n with hj' | hj'
          · exact .inr ⟨hxu, hδ, .inl ⟨u.h_self hxu hj', hδ⟩⟩
          · exact .inr ⟨hxu, hδ, .inr (.inr ⟨hj', hj, rfl⟩)⟩
      h_zero := by
        rintro x j y (h' | ⟨hx, hδ, ⟨h', h''⟩ | ⟨-, h' | h'⟩ | ⟨-, -, rfl⟩⟩)
        · exact .inl (w.h_zero h')
        · exact .inr ⟨hx, hδ, .inl ⟨u.h_zero h', h''⟩⟩
        · exact .inr ⟨hx, hδ, .inr (.inl ⟨u.pos, .inl (w.h_zero h')⟩)⟩
        · exact .inr ⟨hx, hδ, .inr (.inl ⟨u.pos, .inr ⟨h'.1, u.h_zero h'.2.1, fun _ ↦ rfl⟩⟩)⟩
        · exact .inr ⟨hx, hδ, .inl ⟨u.h_self hx u.pos, hδ⟩⟩
      i_dom := by
        rintro x y j z (h' | ⟨-, h'⟩ | ⟨hx, -, hy, hδ, hj, hz, hzx, -⟩)
        · obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ := w.i_dom h'
          exact ⟨.inl h₁, .inl h₂, h₃, h₄, .inl h₅, h₆⟩
        · obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ := u.i_dom h'
          exact ⟨.inr h₁, .inr h₂, h₃, h₄.trans_le S.hn, .inr h₅, h₆⟩
        · exact ⟨.inl hx, .inr hy, (S.hwδ hx).trans_le hδ, hj.trans_le S.hn, .inl hz, hzx⟩
      rel := by
        intro x y j z hx hy hxy hj hz hne
        by_cases hyw : y ∈ w.a
        · have hyδ := S.hwδ hyw
          have hxδ := hxy.trans hyδ
          have hxw : x ∈ w.a := hx.elim id fun h' ↦ S.hlow h' hxδ
          rw [upperH_iff hxδ] at hz
          rw [upperH_iff hyδ, upperH_iff hyδ] at hne
          obtain ⟨k, hk, hkz⟩ := w.rel hxw hyw hxy hj hz hne
          exact ⟨k, .inl hk, .inl hkz⟩
        · have hyu := hy.resolve_left hyw
          have hδ : δ ≤ y := not_lt.mp fun h' ↦ hyw (S.hlow hyu h')
          rcases lt_or_ge j u.n with hj' | hj'
          · rcases lt_or_ge x δ with hxδ | hxδ
            · rw [upperH_iff hxδ] at hz
              exact S.hrel₂ (w.h_dom hz).1 hyu hδ hj' hz hne
            · exact S.hrel₁ (hx.resolve_left fun h' ↦ (S.hwδ h').not_ge hxδ) hxδ hyu hxy hj' hz hne
          · refine (hne (iff_of_false (fun h' ↦ hxy.ne (S.hH₄ hδ hj' h')) fun h' ↦ ?_)).elim
            have hzy := S.hH₄ hδ hj' h'
            subst hzy
            rcases hz with h'' | ⟨-, hδx, ⟨h'', -⟩ | ⟨-, h'' | h''⟩ | h''⟩
            · exact (w.h_dom h'').2.2.2.not_gt hxy
            · exact (u.h_dom h'').2.2.2.not_gt hxy
            · exact (S.hwδ (w.h_dom h'').2.2.1).not_ge hδ
            · exact (S.hwδ h''.1.1).not_ge hδ
            · exact hxy.ne' h''.2.2 }
  refine ⟨f, ⟨Set.union_subset (S.hw.sub.trans S.htr.sub) (S.hu.sub.trans S.hsr.sub), ?_⟩,
    ⟨Set.subset_union_right, S.hn, fun {x j y} hx hj hy ↦ ?_, fun {x y j z} hx hy hj ↦ ?_⟩,
    ⟨Set.subset_union_left, le_rfl, fun hx _ _ ↦ upperH_iff (S.hwδ hx), fun {x y j z} hx hy _ ↦ ?_⟩,
    fun y hy hC ↦ .inr ⟨S.hδu, le_rfl, .inr (.inl ⟨u.pos, .inr ⟨⟨hy, hC⟩,
      u.h_self S.hδu u.pos, fun _ ↦ rfl⟩⟩)⟩⟩
  · rintro x y j z (h' | ⟨-, h'⟩ | h')
    · exact (S.hw.mono S.htr).le h'
    · exact (S.hu.mono S.hsr).le h'
    · exact h'.2.2.2.2.2.2.2
  · rcases lt_or_ge x δ with hxδ | hxδ
    · refine (upperH_iff hxδ).trans ?_
      rcases lt_or_ge y δ with hyδ | hyδ
      · have := S.hWh hx hy hj
        rwa [lift_of_lt hxδ, lift_of_lt hyδ] at this
      · exact iff_of_false (fun h' ↦ ((w.h_dom h').2.2.2.trans_lt hxδ).not_ge hyδ)
          fun h' ↦ ((u.h_dom h').2.2.2.trans_lt hxδ).not_ge hyδ
    · rcases lt_or_ge y δ with hyδ | hyδ
      · refine (S.hH₂ hx hxδ hj hyδ).trans ?_
        have h₁ := S.hWh hx hy hj
        have h₂ : ¬Free δ e u w y := by simpa [lift_of_lt hyδ] using S.hCL hy
        rw [lift_of_le (e := e) hxδ, lift_of_lt hyδ] at h₁
        simp only [h₂, false_and, or_false, h₁]
      · exact S.hH₃ hx hxδ hj hyδ
  · rcases lt_or_ge y δ with hyδ | hyδ
    · have h₁ : UpperI r δ u w x y j z ↔ w.i x y j z := by
        refine or_iff_left ?_
        rintro (h' | h')
        · exact hyδ.not_ge h'.1
        · exact hyδ.not_ge h'.2.2.2.1
      refine h₁.trans ?_
      by_cases hxy : x < y
      · have hxδ := hxy.trans hyδ
        have h₂ := S.hWi (z := z) hx hy hj
        rw [lift_of_lt hxδ, lift_of_lt hyδ] at h₂
        refine h₂.trans ⟨?_, fun h' ↦ ⟨z, ?_, h'⟩⟩
        · rintro ⟨q, rfl, h'⟩
          rwa [lift_of_lt ((u.i_dom h').2.2.2.2.2.trans hxδ)]
        · rw [lift_of_lt ((u.i_dom h').2.2.2.2.2.trans hxδ)]
      · exact iff_of_false (fun h' ↦ hxy (w.i_dom h').2.2.1) fun h' ↦ hxy (u.i_dom h').2.2.1
    · refine ⟨?_, fun h' ↦ .inr (.inl ⟨hyδ, h'⟩)⟩
      rintro (h' | h' | h')
      · exact ((S.hwδ (w.i_dom h').2.1).not_ge hyδ).elim
      · exact h'.2
      · exact (h'.2.1 hx).elim
  · refine or_iff_left ?_
    rintro (h' | h')
    · exact (S.hwδ hy).not_ge h'.1
    · exact (S.hwδ hy).not_ge h'.2.2.2.1

end TopologyByExample.OpenProblems.Resolved.GenericSpace
