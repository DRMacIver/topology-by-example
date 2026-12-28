/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceCopy
public import TopologyByExample.OpenProblems.Resolved.ModelSpaceFin

/-!
# Copies of finite conditions

The upper part of a finite condition is copied below a point `δ`, together with two further points
for each point of the upper part, whose sets contain the whole copy and nothing else. A finite
condition below `δ` that extends the copy has a common extension with the original condition, in
which every point that is not covered by the copy belongs to the largest set of `δ`.

The construction is a variant of Definition 8.3 and Lemma 8.6 in Juhász, Koszmider and Soukup, *A
first countable, initially `ω₁`-compact but non-compact space*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

variable {K Ω : Type*} [LinearOrder K] [LinearOrder Ω] [OrderBot Ω]

/-- The points below `δ` are fixed, and the other points are replaced by their first copy. -/
def lift (δ : K) (e : ℕ → K → K) (y : K) : K := if y < δ then y else e 0 y

variable {s c : Side K Ω} {δ : K} {e : ℕ → K → K} {u u₀ v : Fp K} {p q g : K} {m : ℕ}

theorem lift_of_lt (h : q < δ) : lift δ e q = q := by simp [lift, h]

theorem lift_of_le (h : δ ≤ q) : lift δ e q = e 0 q := by simp [lift, h.not_gt]

theorem Shift.lift_lt (h : Shift s δ e) (hq : q ∈ s.A) : lift δ e q < δ := by
  rcases lt_or_ge q δ with hδ | hδ
  · rwa [lift_of_lt hδ]
  · rw [lift_of_le hδ]
    exact h.lt 0 q hq hδ

theorem Shift.lift_mono (h : Shift s δ e) (hp : p ∈ s.A) (hq : q ∈ s.A) (hpq : p < q) :
    lift δ e p < lift δ e q := by
  rcases lt_or_ge q δ with hδ | hδ
  · rwa [lift_of_lt hδ, lift_of_lt (hpq.trans hδ)]
  · rw [lift_of_le hδ]
    rcases lt_or_ge p δ with hδ' | hδ'
    · rw [lift_of_lt hδ']
      exact h.above p hp hδ' 0 q hq hδ
    · rw [lift_of_le hδ']
      exact h.mono 0 p hp q hq hδ' hpq

theorem Shift.lift_inj (h : Shift s δ e) (hp : p ∈ s.A) (hq : q ∈ s.A)
    (hpq : lift δ e p = lift δ e q) : p = q := by
  rcases lt_trichotomy p q with h' | h' | h'
  · exact ((h.lift_mono hp hq h').ne hpq).elim
  · exact h'
  · exact ((h.lift_mono hq hp h').ne' hpq).elim

theorem Shift.lift_le (h : Shift s δ e) (hp : p ∈ s.A) (hq : q ∈ s.A) (hpq : p ≤ q) :
    lift δ e p ≤ lift δ e q := by
  rcases hpq.lt_or_eq with h' | rfl
  · exact (h.lift_mono hp hq h').le
  · exact le_rfl

theorem Shift.lift_lt_copy (h : Shift s δ e) (hq : q ∈ s.A) (hg : g ∈ s.A) (hδ : δ ≤ g)
    (hm : 0 < m) : lift δ e q < e m g := by
  rcases lt_or_ge q δ with hδ' | hδ'
  · rw [lift_of_lt hδ']
    exact h.above q hq hδ' m g hg hδ
  · rw [lift_of_le hδ']
    exact h.step 0 m q hq g hg hδ' hδ hm

theorem IsCopy.lift_mem (hc : IsCopy s δ e c) (hq : q ∈ s.A) : lift δ e q ∈ c.A := by
  rcases lt_or_ge q δ with hδ | hδ
  · rw [lift_of_lt hδ]
    exact (hc.A q).mpr (.inl ⟨hq, hδ⟩)
  · rw [lift_of_le hδ]
    exact (hc.A _).mpr (.inr ⟨0, q, hq, hδ, rfl⟩)

theorem IsCopy.lift_ρ (hc : IsCopy s δ e c) (hp : p ∈ s.A) (hq : q ∈ s.A) (hpq : p < q) :
    c.ρ (lift δ e p) (lift δ e q) = s.ρ p q := by
  rcases lt_or_ge q δ with hδ | hδ
  · rw [lift_of_lt hδ, lift_of_lt (hpq.trans hδ)]
    exact hc.old p hp q hq hpq hδ
  · rw [lift_of_le hδ]
    rcases lt_or_ge p δ with hδ' | hδ'
    · rw [lift_of_lt hδ']
      exact hc.low p hp hδ' 0 q hq hδ
    · rw [lift_of_le hδ']
      exact hc.same 0 p hp q hq hδ' hpq

/-- The finite condition `v` is a copy of `u` with two further points for each upper point. -/
structure IsLift (u : Fp K) (δ : K) (e : ℕ → K → K) (v : Fp K) : Prop where
  /-- The number of sets does not change. -/
  n : v.n = u.n
  /-- The points of the copy. -/
  mem : ∀ q ∈ u.a, lift δ e q ∈ v.a
  /-- The sets are copied. -/
  h : ∀ p ∈ u.a, ∀ q ∈ u.a, ∀ j, v.h (lift δ e p) j (lift δ e q) ↔ u.h p j q
  /-- The finite sets are copied. -/
  i : ∀ p ∈ u.a, ∀ q ∈ u.a, ∀ j z, v.i (lift δ e p) (lift δ e q) j z ↔
    ∃ r, z = lift δ e r ∧ u.i p q j r
  /-- The two further points. -/
  dbl : ∀ g ∈ u.a, δ ≤ g → ∃ m m', 0 < m ∧ 0 < m' ∧ e m g ∈ v.a ∧ e m' g ∈ v.a ∧
    e m g < e m' g ∧ ¬v.h (e m' g) 0 (e m g) ∧
      (∀ z, v.i (e m g) (e m' g) 0 z → ∃ q ∈ u.a, z = lift δ e q) ∧
        ∀ q ∈ u.a, (v.h (e m g) 0 (lift δ e q) ∧ v.h (e m' g) 0 (lift δ e q)) ∧
          ∀ z, ¬v.i (lift δ e q) (e m g) 0 z ∧ ¬v.i (lift δ e q) (e m' g) 0 z

theorem Shift.exists_lift (h : Shift s δ e) (hc : IsCopy s δ e c) (hu : u.Ok s) :
    ∃ v : Fp K, v.Ok c ∧ IsLift u δ e v ∧
      ∀ u₀ : Fp K, u₀.Ext u → (∀ x ∈ u₀.a, x < δ) → u₀.Ext v := by
  obtain ⟨k, hk⟩ := Set.countable_iff_exists_injOn.mp u.fin.countable
  let L := lift δ e
  let Φ (x : K) : Prop := ∃ g ∈ u.a, δ ≤ g ∧ (x = e (2 * k g + 1) g ∨ x = e (2 * k g + 2) g)
  have hΦ {x : K} (hx : Φ x) : ∃ m, ∃ g ∈ u.a, δ ≤ g ∧ x = e m g ∧ 0 < m ∧
      (m = 2 * k g + 1 ∨ m = 2 * k g + 2) := by
    obtain ⟨g, hg, hδ, rfl | rfl⟩ := hx
    · exact ⟨_, g, hg, hδ, rfl, Nat.succ_pos _, .inl rfl⟩
    · exact ⟨_, g, hg, hδ, rfl, Nat.succ_pos _, .inr rfl⟩
  have hLΦ {x q : K} (hx : Φ x) (hq : q ∈ u.a) : L q < x := by
    obtain ⟨m, g, hg, hδ, rfl, hm, -⟩ := hΦ hx
    exact h.lift_lt_copy (hu.sub hq) (hu.sub hg) hδ hm
  have hinj {p q : K} (hp : p ∈ u.a) (hq : q ∈ u.a) (he : L p = L q) : p = q :=
    h.lift_inj (hu.sub hp) (hu.sub hq) he
  let H (x : K) (j : ℕ) (y : K) : Prop := (∃ p q, u.h p j q ∧ x = L p ∧ y = L q) ∨
    Φ x ∧ j < u.n ∧ (y = x ∨ ∃ q ∈ u.a, y = L q)
  let I (x y : K) (j : ℕ) (z : K) : Prop :=
    (∃ p q r, u.i p q j r ∧ x = L p ∧ y = L q ∧ z = L r) ∨
      Φ x ∧ Φ y ∧ x < y ∧ j < u.n ∧ ∃ q ∈ u.a, z = L q
  have hH {p q : K} {j : ℕ} (hp : p ∈ u.a) (hq : q ∈ u.a) : H (L p) j (L q) ↔ u.h p j q := by
    refine ⟨?_, fun h' ↦ .inl ⟨p, q, h', rfl, rfl⟩⟩
    rintro (⟨p', q', h', h₁, h₂⟩ | ⟨h', -⟩)
    · rwa [hinj hp (u.h_dom h').1 h₁, hinj hq (u.h_dom h').2.2.1 h₂]
    · exact (hLΦ h' hp).false.elim
  have hHΦ {x y : K} {j : ℕ} (hx : Φ x) : H x j y ↔ j < u.n ∧ (y = x ∨ ∃ q ∈ u.a, y = L q) := by
    refine ⟨?_, fun h' ↦ .inr ⟨hx, h'⟩⟩
    rintro (⟨p, q, h', rfl, -⟩ | h')
    · exact (hLΦ hx (u.h_dom h').1).false.elim
    · exact h'.2
  let v : Fp K :=
    { a := L '' u.a ∪ {x | Φ x}
      n := u.n
      h := H
      i := I
      fin := (u.fin.image L).union (((u.fin.image fun g ↦ e (2 * k g + 1) g).union
        (u.fin.image fun g ↦ e (2 * k g + 2) g)).subset (by
          rintro x ⟨g, hg, -, rfl | rfl⟩
          · exact .inl ⟨g, hg, rfl⟩
          · exact .inr ⟨g, hg, rfl⟩))
      pos := u.pos
      h_dom := by
        rintro x j y (⟨p, q, h', rfl, rfl⟩ | ⟨hx, hj, rfl | ⟨q, hq, rfl⟩⟩)
        · obtain ⟨h₁, h₂, h₃, h₄⟩ := u.h_dom h'
          exact ⟨.inl ⟨p, h₁, rfl⟩, h₂, .inl ⟨q, h₃, rfl⟩, h.lift_le (hu.sub h₃) (hu.sub h₁) h₄⟩
        · exact ⟨.inr hx, hj, .inr hx, le_rfl⟩
        · exact ⟨.inr hx, hj, .inl ⟨q, hq, rfl⟩, (hLΦ hx hq).le⟩
      h_self := by
        rintro x j (⟨p, hp, rfl⟩ | hx) hj
        · exact .inl ⟨p, p, u.h_self hp hj, rfl, rfl⟩
        · exact .inr ⟨hx, hj, .inl rfl⟩
      h_zero := by
        rintro x j y (⟨p, q, h', rfl, rfl⟩ | ⟨hx, -, h'⟩)
        · exact .inl ⟨p, q, u.h_zero h', rfl, rfl⟩
        · exact .inr ⟨hx, u.pos, h'⟩
      i_dom := by
        rintro x y j z (⟨p, q, r, h', rfl, rfl, rfl⟩ | ⟨hx, hy, hxy, hj, q, hq, rfl⟩)
        · obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ := u.i_dom h'
          exact ⟨.inl ⟨p, h₁, rfl⟩, .inl ⟨q, h₂, rfl⟩, h.lift_mono (hu.sub h₁) (hu.sub h₂) h₃, h₄,
            .inl ⟨r, h₅, rfl⟩, h.lift_mono (hu.sub h₅) (hu.sub h₁) h₆⟩
        · exact ⟨.inr hx, .inr hy, hxy, hj, .inl ⟨q, hq, rfl⟩, hLΦ hx hq⟩
      rel := by
        rintro x y j z hx (⟨q, hq, rfl⟩ | hy) hxy hj hz hne
        · obtain ⟨p, hp, rfl⟩ := hx.resolve_right fun h' ↦ (hLΦ h' hq).not_gt hxy
          rcases hz with ⟨p', r, h', h₁, rfl⟩ | ⟨h', -⟩
          · obtain rfl := hinj hp (u.h_dom h').1 h₁
            have hr := (u.h_dom h').2.2.1
            rw [hH hq hp, hH hq hr] at hne
            have hpq : p < q := not_le.mp fun h' ↦
              (h.lift_le (hu.sub hq) (hu.sub hp) h').not_gt hxy
            obtain ⟨w, hw, h''⟩ := u.rel hp hq hpq hj h' hne
            exact ⟨L w, .inl ⟨p, q, w, hw, rfl, rfl, rfl⟩, .inl ⟨w, r, h'', rfl, rfl⟩⟩
          · exact (hLΦ h' hp).false.elim
        · rw [hHΦ hy, hHΦ hy] at hne
          rcases hx with ⟨p, hp, rfl⟩ | hx
          · rcases hz with ⟨p', r, h', -, rfl⟩ | ⟨h', -⟩
            · exact (hne (iff_of_true ⟨hj, .inr ⟨p, hp, rfl⟩⟩
                ⟨hj, .inr ⟨r, (u.h_dom h').2.2.1, rfl⟩⟩)).elim
            · exact (hLΦ h' hp).false.elim
          · rcases (hHΦ hx).mp hz with ⟨-, rfl | ⟨q, hq, rfl⟩⟩
            · exact (hne .rfl).elim
            · exact ⟨L q, .inr ⟨hx, hy, hxy, hj, q, hq, rfl⟩,
                .inl ⟨q, q, u.h_self hq u.pos, rfl, rfl⟩⟩ }
  have hvi {p q z : K} {j : ℕ} (hp : p ∈ u.a) (hq : q ∈ u.a) :
      v.i (L p) (L q) j z ↔ ∃ r, z = L r ∧ u.i p q j r := by
    constructor
    · rintro (⟨p', q', r, h', h₁, h₂, rfl⟩ | ⟨h', -⟩)
      · obtain rfl := hinj hp (u.i_dom h').1 h₁
        obtain rfl := hinj hq (u.i_dom h').2.1 h₂
        exact ⟨r, rfl, h'⟩
      · exact (hLΦ h' hp).false.elim
    · rintro ⟨r, rfl, h'⟩
      exact .inl ⟨p, q, r, h', rfl, rfl, rfl⟩
  refine ⟨v, ⟨?_, ?_⟩, ⟨rfl, fun q hq ↦ .inl ⟨q, hq, rfl⟩, fun p hp q hq j ↦ hH hp hq,
    fun p hp q hq j z ↦ hvi hp hq, fun g hg hδ ↦ ?_⟩, fun u₀ h₀ hδ ↦ ?_⟩
  · rintro x (⟨p, hp, rfl⟩ | hx)
    · exact hc.lift_mem (hu.sub hp)
    · obtain ⟨m, g, hg, hδ, rfl, -⟩ := hΦ hx
      exact (hc.A _).mpr (.inr ⟨m, g, hu.sub hg, hδ, rfl⟩)
  · rintro x y j z (⟨p, q, r, h', rfl, rfl, rfl⟩ | ⟨hx, hy, hxy, -, q, hq, rfl⟩)
    · obtain ⟨h₁, h₂, h₃, -, h₅, h₆⟩ := u.i_dom h'
      rw [hc.lift_ρ (hu.sub h₅) (hu.sub h₂) (h₆.trans h₃), hc.lift_ρ (hu.sub h₁) (hu.sub h₂) h₃]
      exact hu.le h'
    · obtain ⟨m, g, hg, hδ, rfl, hm, hm'⟩ := hΦ hx
      obtain ⟨m', g', hg', hδ', rfl, hm₁, hm₁'⟩ := hΦ hy
      have hlt : m < m' := by
        refine ((h.lt_iff (hu.sub hg) (hu.sub hg') hδ hδ').mp hxy).resolve_right ?_
        rintro ⟨rfl, hlt⟩
        have hkk : k g = k g' := by omega
        exact hlt.ne (hk hg hg' hkk)
      rw [hc.diff m m' g (hu.sub hg) g' (hu.sub hg') hδ hδ' hlt]
      rcases lt_or_ge q δ with hq' | hq'
      · simp only [L, lift_of_lt hq']
        rw [hc.low q (hu.sub hq) hq' m' g' (hu.sub hg') hδ']
        exact (s.law.lt_top q (hu.sub hq) g' (hu.sub hg') (hq'.trans_le hδ')).le
      · simp only [L, lift_of_le hq']
        exact (hc.diff 0 m' q (hu.sub hq) g' (hu.sub hg') hq' hδ' hm₁).le
  · have h₁ : Φ (e (2 * k g + 1) g) := ⟨g, hg, hδ, .inl rfl⟩
    have h₂ : Φ (e (2 * k g + 2) g) := ⟨g, hg, hδ, .inr rfl⟩
    have hlt : e (2 * k g + 1) g < e (2 * k g + 2) g :=
      h.step _ _ g (hu.sub hg) g (hu.sub hg) hδ hδ (Nat.lt_succ_self _)
    have hno {x q z : K} (hx : Φ x) (hq : q ∈ u.a) : ¬v.i (L q) x 0 z := by
      rintro (⟨p', q', r, h', -, rfl, -⟩ | ⟨h', -⟩)
      · exact (hLΦ hx (u.i_dom h').2.1).false
      · exact (hLΦ h' hq).false
    refine ⟨_, _, Nat.succ_pos _, Nat.succ_pos _, .inr h₁, .inr h₂, hlt, fun h' ↦ ?_, ?_,
      fun q hq ↦ ⟨⟨(hHΦ h₁).mpr ⟨u.pos, .inr ⟨q, hq, rfl⟩⟩,
        (hHΦ h₂).mpr ⟨u.pos, .inr ⟨q, hq, rfl⟩⟩⟩, fun z ↦ ⟨hno h₁ hq, hno h₂ hq⟩⟩⟩
    · rcases ((hHΦ h₂).mp h').2 with h' | ⟨q, hq, h'⟩
      · exact hlt.ne h'
      · exact (hLΦ h₁ hq).ne' h'
    · rintro z (⟨p, q, r, h', h₃, -⟩ | ⟨-, -, -, -, h'⟩)
      · exact ((hLΦ h₁ (u.i_dom h').1).ne' h₃).elim
      · exact h'
  · have hL {x : K} (hx : x ∈ u₀.a) : L x = x := lift_of_lt (hδ x hx)
    refine ⟨fun x hx ↦ .inl ⟨x, h₀.sub hx, hL hx⟩, h₀.le, fun {x j y} hx hj hy ↦ ?_,
      fun {x y j z} hx hy hj ↦ ?_⟩
    · have h₁ := hH (j := j) (h₀.sub hx) (h₀.sub hy)
      rw [hL hx, hL hy] at h₁
      exact h₁.trans (h₀.h hx hj hy)
    · have h₁ := hvi (j := j) (z := z) (h₀.sub hx) (h₀.sub hy)
      rw [hL hx, hL hy] at h₁
      refine h₁.trans ⟨?_, fun h' ↦ ⟨z, (hL (u₀.i_dom h').2.2.2.2.1).symm, (h₀.i hx hy hj).mpr h'⟩⟩
      rintro ⟨r, rfl, h'⟩
      have h'' := (h₀.i hx hy hj).mp h'
      rwa [hL (u₀.i_dom h'').2.2.2.2.1]

end TopologyByExample.OpenProblems.Resolved.GenericSpace
