/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceSide

/-!
# Copies of the upper part of a side condition

Let `δ` be a point of a side condition `s`. The part of `s` above `δ` has countably many disjoint
copies below `δ` and above the lower part of `s`. A side condition `t` below `δ` that extends the
copies has a common extension with `s`, in which the values of the pairs with one point from `t` and
one point above `δ` are copied from `t`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

variable {K Ω : Type*} [LinearOrder K] [LinearOrder Ω] [OrderBot Ω]

/-- The maps `e m` send the points of `s` above `δ` to consecutive blocks between the points of `s`
below `δ` and the point `δ`. -/
structure Shift (s : Side K Ω) (δ : K) (e : ℕ → K → K) : Prop where
  /-- The point belongs to the side condition. -/
  mem : δ ∈ s.A
  /-- The copies lie below `δ`. -/
  lt : ∀ m, ∀ g ∈ s.A, δ ≤ g → e m g < δ
  /-- The copies lie above the lower part. -/
  above : ∀ x ∈ s.A, x < δ → ∀ m, ∀ g ∈ s.A, δ ≤ g → x < e m g
  /-- A copy has the same order. -/
  mono : ∀ m, ∀ g ∈ s.A, ∀ g' ∈ s.A, δ ≤ g → g < g' → e m g < e m g'
  /-- The copies are consecutive. -/
  step : ∀ m m', ∀ g ∈ s.A, ∀ g' ∈ s.A, δ ≤ g → δ ≤ g' → m < m' → e m g < e m' g'

/-- The side condition `c` consists of the lower part of `s` and the copies of the upper part. -/
structure IsCopy (s : Side K Ω) (δ : K) (e : ℕ → K → K) (c : Side K Ω) : Prop where
  /-- The points of the copy. -/
  A : ∀ x, x ∈ c.A ↔ (x ∈ s.A ∧ x < δ) ∨ ∃ m, ∃ g ∈ s.A, δ ≤ g ∧ x = e m g
  /-- The bound of the copy. -/
  top : s.top ≤ c.top
  /-- The values in the lower part. -/
  old : ∀ x ∈ s.A, ∀ y ∈ s.A, x < y → y < δ → c.ρ x y = s.ρ x y
  /-- The values between the lower part and a copy. -/
  low : ∀ x ∈ s.A, x < δ → ∀ m, ∀ g ∈ s.A, δ ≤ g → c.ρ x (e m g) = s.ρ x g
  /-- The values in a copy. -/
  same : ∀ m, ∀ g ∈ s.A, ∀ g' ∈ s.A, δ ≤ g → g < g' → c.ρ (e m g) (e m g') = s.ρ g g'
  /-- The values between different copies. -/
  diff : ∀ m m', ∀ g ∈ s.A, ∀ g' ∈ s.A, δ ≤ g → δ ≤ g' → m < m' →
    c.ρ (e m g) (e m' g') = s.top

variable {s s₀ c t : Side K Ω} {δ x : K} {e : ℕ → K → K}

theorem Shift.lt_iff (h : Shift s δ e) {m m' : ℕ} {g g' : K} (hg : g ∈ s.A) (hg' : g' ∈ s.A)
    (hδ : δ ≤ g) (hδ' : δ ≤ g') : e m g < e m' g' ↔ m < m' ∨ m = m' ∧ g < g' := by
  constructor
  · intro hlt
    rcases lt_trichotomy m m' with hm | rfl | hm
    · exact .inl hm
    · refine .inr ⟨rfl, not_le.mp fun hle ↦ ?_⟩
      rcases hle.lt_or_eq with h' | rfl
      · exact (h.mono m g' hg' g hg hδ' h').not_gt hlt
      · exact hlt.false
    · exact ((h.step m' m g' hg' g hg hδ' hδ hm).not_gt hlt).elim
  · rintro (hm | ⟨rfl, hlt⟩)
    · exact h.step m m' g hg g' hg' hδ hδ' hm
    · exact h.mono m g hg g' hg' hδ hlt

theorem Shift.inj (h : Shift s δ e) {m m' : ℕ} {g g' : K} (hg : g ∈ s.A) (hg' : g' ∈ s.A)
    (hδ : δ ≤ g) (hδ' : δ ≤ g') (he : e m g = e m' g') : m = m' ∧ g = g' := by
  have h₁ := (h.lt_iff (m := m) (m' := m') hg hg' hδ hδ').not.mp he.not_lt
  have h₂ := (h.lt_iff (m := m') (m' := m) hg' hg hδ' hδ).not.mp he.not_gt
  push Not at h₁ h₂
  have hm := h₂.1.antisymm h₁.1
  exact ⟨hm, (h₂.2 hm.symm).antisymm (h₁.2 hm)⟩

theorem Shift.not_mem (h : Shift s δ e) {m : ℕ} {g : K} (hg : g ∈ s.A) (hδ : δ ≤ g) :
    e m g ∉ s.A := fun h' ↦ (h.above _ h' (h.lt m g hg hδ) m g hg hδ).false

/-- The copies exist. -/
theorem Shift.exists_copy (hΩ : ∀ ν : Ω, ∃ μ, ν < μ) (h : Shift s δ e) :
    ∃ c : Side K Ω, IsCopy s δ e c := by
  classical
  obtain ⟨μ, hμ⟩ := hΩ s.top
  let Up (x : K) : Prop := ∃ m, ∃ g ∈ s.A, δ ≤ g ∧ x = e m g
  let σ (x : K) : K := if h : Up x then h.choose_spec.choose else x
  let N (x : K) : Option ℕ := if h : Up x then some h.choose else none
  have hσ {m : ℕ} {g : K} (hg : g ∈ s.A) (hδ : δ ≤ g) : σ (e m g) = g ∧ N (e m g) = some m := by
    have hu : Up (e m g) := ⟨m, g, hg, hδ, rfl⟩
    simp only [σ, N, hu, dite_true]
    obtain ⟨h₁, h₂, h₃⟩ := hu.choose_spec.choose_spec
    obtain ⟨h₄, h₅⟩ := h.inj hg h₁ hδ h₂ h₃
    exact ⟨h₅.symm, congrArg some h₄.symm⟩
  have hσ₀ {x : K} (hx : x ∈ s.A) : σ x = x ∧ N x = none := by
    have hu : ¬Up x := by
      rintro ⟨m, g, hg, hδ, rfl⟩
      exact h.not_mem hg hδ hx
    simp only [σ, N, hu, dite_false, and_self]
  let ρ (x y : K) : Ω := if N x ≠ none ∧ N y ≠ none ∧ N x ≠ N y then s.top else s.ρ (σ x) (σ y)
  have old {x y : K} (hx : x ∈ s.A) (hy : y ∈ s.A) : ρ x y = s.ρ x y := by
    simp [ρ, hσ₀ hx, hσ₀ hy]
  have low {x : K} (hx : x ∈ s.A) {m : ℕ} {g : K} (hg : g ∈ s.A) (hδ : δ ≤ g) :
      ρ x (e m g) = s.ρ x g := by
    simp [ρ, hσ₀ hx, hσ hg hδ]
  have same {m : ℕ} {g g' : K} (hg : g ∈ s.A) (hδ : δ ≤ g) (hg' : g' ∈ s.A) (hδ' : δ ≤ g') :
      ρ (e m g) (e m g') = s.ρ g g' := by
    simp [ρ, hσ hg hδ, hσ hg' hδ']
  have diff {m m' : ℕ} {g g' : K} (hg : g ∈ s.A) (hδ : δ ≤ g) (hg' : g' ∈ s.A) (hδ' : δ ≤ g')
      (hm : m < m') : ρ (e m g) (e m' g') = s.top := by
    simp [ρ, hσ hg hδ, hσ hg' hδ', hm.ne]
  let A : Set K := {x | (x ∈ s.A ∧ x < δ) ∨ Up x}
  have hA : A.Countable := by
    refine (s.countable.union (Set.countable_iUnion fun m ↦ s.countable.image (e m))).mono ?_
    rintro x (hx | ⟨m, g, hg, -, rfl⟩)
    · exact .inl hx.1
    · exact .inr (Set.mem_iUnion.mpr ⟨m, g, hg, rfl⟩)
  have hle : ∀ x ∈ A, ∀ y ∈ A, x < y → ρ x y ≤ s.top := by
    rintro x (⟨hx, hxδ⟩ | ⟨m, g, hg, hδ, rfl⟩) y (⟨hy, hyδ⟩ | ⟨m', g', hg', hδ', rfl⟩) hxy
    · rw [old hx hy]
      exact (s.law.lt_top x hx y hy hxy).le
    · rw [low hx hg' hδ']
      exact (s.law.lt_top x hx g' hg' (hxδ.trans_le hδ')).le
    · exact ((h.above y hy hyδ m g hg hδ).not_gt hxy).elim
    · rcases (h.lt_iff hg hg' hδ hδ').mp hxy with hm | ⟨rfl, hlt⟩
      · exact (diff hg hδ hg' hδ' hm).le
      · rw [same hg hδ hg' hδ']
        exact (s.law.lt_top g hg g' hg' hlt).le
  have hlaw : Law A μ ρ := by
    refine ⟨fun x hx y hy hxy ↦ (hle x hx y hy hxy).trans_lt hμ, ?_, ?_⟩
    · rintro x hxA y (⟨hy, hyδ⟩ | ⟨m', g', hg', hδ', rfl⟩) z hzA hxy hyz
      · obtain ⟨hx, hxδ⟩ : x ∈ s.A ∧ x < δ := by
          refine hxA.resolve_right ?_
          rintro ⟨m, g, hg, hδ, rfl⟩
          exact (h.above y hy hyδ m g hg hδ).not_gt hxy
        rcases hzA with ⟨hz, -⟩ | ⟨m, g, hg, hδ, rfl⟩
        · rw [old hx hy, old hy hz, old hx hz]
          exact s.law.outer x hx y hy z hz hxy hyz
        · rw [old hx hy, low hy hg hδ, low hx hg hδ]
          exact s.law.outer x hx y hy g hg hxy (hyδ.trans_le hδ)
      · obtain ⟨m, g, hg, hδ, rfl⟩ : Up z := by
          refine hzA.resolve_left fun hz ↦ ?_
          exact (h.above z hz.1 hz.2 m' g' hg' hδ').not_gt hyz
        rcases (h.lt_iff hg' hg hδ' hδ).mp hyz with hm | ⟨rfl, hlt⟩
        · right
          rw [diff hg' hδ' hg hδ hm]
          exact hle _ hxA _ hzA (hxy.trans hyz)
        · rcases hxA with ⟨hx, hxδ⟩ | ⟨m, g₁, hg₁, hδ₁, rfl⟩
          · rw [low hx hg' hδ', low hx hg hδ, same hg' hδ' hg hδ]
            exact s.law.outer x hx g' hg' g hg (hxδ.trans_le hδ') hlt
          · rcases (h.lt_iff hg₁ hg' hδ₁ hδ').mp hxy with hm | ⟨rfl, hlt'⟩
            · left
              rw [diff hg₁ hδ₁ hg' hδ' hm]
              exact hle _ (.inr ⟨m, g₁, hg₁, hδ₁, rfl⟩) _ hzA (hxy.trans hyz)
            · rw [same hg₁ hδ₁ hg' hδ', same hg₁ hδ₁ hg hδ, same hg' hδ' hg hδ]
              exact s.law.outer g₁ hg₁ g' hg' g hg hlt' hlt
    · rintro x hxA y (⟨hy, hyδ⟩ | ⟨m', g', hg', hδ', rfl⟩) z hzA hxy hyz
      · obtain ⟨hx, hxδ⟩ : x ∈ s.A ∧ x < δ := by
          refine hxA.resolve_right ?_
          rintro ⟨m, g, hg, hδ, rfl⟩
          exact (h.above y hy hyδ m g hg hδ).not_gt hxy
        rcases hzA with ⟨hz, -⟩ | ⟨m, g, hg, hδ, rfl⟩
        · rw [old hx hy, old hy hz, old hx hz]
          exact s.law.lower x hx y hy z hz hxy hyz
        · rw [old hx hy, low hy hg hδ, low hx hg hδ]
          exact s.law.lower x hx y hy g hg hxy (hyδ.trans_le hδ)
      · obtain ⟨m, g, hg, hδ, rfl⟩ : Up z := by
          refine hzA.resolve_left fun hz ↦ ?_
          exact (h.above z hz.1 hz.2 m' g' hg' hδ').not_gt hyz
        rcases (h.lt_iff hg' hg hδ' hδ).mp hyz with hm | ⟨rfl, hlt⟩
        · right
          rw [diff hg' hδ' hg hδ hm]
          exact hle _ hxA _ (.inr ⟨m', g', hg', hδ', rfl⟩) hxy
        · rcases hxA with ⟨hx, hxδ⟩ | ⟨m, g₁, hg₁, hδ₁, rfl⟩
          · rw [low hx hg' hδ', low hx hg hδ, same hg' hδ' hg hδ]
            exact s.law.lower x hx g' hg' g hg (hxδ.trans_le hδ') hlt
          · rcases (h.lt_iff hg₁ hg' hδ₁ hδ').mp hxy with hm | ⟨rfl, hlt'⟩
            · left
              rw [diff hg₁ hδ₁ hg hδ hm]
              exact hle _ (.inr ⟨m, g₁, hg₁, hδ₁, rfl⟩) _ (.inr ⟨m', g', hg', hδ', rfl⟩) hxy
            · rw [same hg₁ hδ₁ hg' hδ', same hg₁ hδ₁ hg hδ, same hg' hδ' hg hδ]
              exact s.law.lower g₁ hg₁ g' hg' g hg hlt' hlt
  have hup {m : ℕ} {g : K} (hg : g ∈ s.A) (hδ : δ ≤ g) : e m g ∈ A := .inr ⟨m, g, hg, hδ, rfl⟩
  refine ⟨.of A μ ρ hA hlaw, fun x ↦ Iff.rfl, hμ.le, fun x hx y hy hxy hyδ ↦ ?_,
    fun x hx hxδ m g hg hδ ↦ ?_, fun m g hg g' hg' hδ hlt ↦ ?_,
    fun m m' g hg g' hg' hδ hδ' hm ↦ ?_⟩
  · rw [Side.of_ρ hA hlaw (.inl ⟨hx, hxy.trans hyδ⟩) (.inl ⟨hy, hyδ⟩) hxy, old hx hy]
  · rw [Side.of_ρ hA hlaw (.inl ⟨hx, hxδ⟩) (hup hg hδ) (h.above x hx hxδ m g hg hδ), low hx hg hδ]
  · have hδ' := hδ.trans hlt.le
    rw [Side.of_ρ hA hlaw (hup hg hδ) (hup hg' hδ') (h.mono m g hg g' hg' hδ hlt),
      same hg hδ hg' hδ']
  · rw [Side.of_ρ hA hlaw (hup hg hδ) (hup hg' hδ') (h.step m m' g hg g' hg' hδ hδ' hm),
      diff hg hδ hg' hδ' hm]

/-- The copies extend every side condition below `δ` that is extended by `s`. -/
theorem IsCopy.ext (hc : IsCopy s δ e c) (h : Shift s δ e) (hs : s₀.Ext s)
    (hδ : ∀ x ∈ s₀.A, x < δ) : s₀.Ext c := by
  refine ⟨fun x hx ↦ (hc.A x).mpr (.inl ⟨hs.sub hx, hδ x hx⟩), hs.top.trans hc.top,
    fun x hx y hy hxy ↦ ?_, fun x hx hxs y hy hxy ↦ ?_, fun g hg hgs ↦ ?_⟩
  · rw [hc.old x (hs.sub hx) y (hs.sub hy) hxy (hδ y hy), hs.agree x hx y hy hxy]
  · rcases (hc.A x).mp hx with ⟨hx', -⟩ | ⟨m, g, hg, hδg, rfl⟩
    · rw [hc.old x hx' y (hs.sub hy) hxy (hδ y hy)]
      exact hs.new x hx' hxs y hy hxy
    · exact ((h.above y (hs.sub hy) (hδ y hy) m g hg hδg).not_gt hxy).elim
  · have hold {z b : K} (hz : z ∈ s₀.A) (hb : b ∈ s₀.A) (hzb : z < b) : c.ρ z b = s.ρ z b :=
      hc.old z (hs.sub hz) b (hs.sub hb) hzb (hδ b hb)
    rcases (hc.A g).mp hg with ⟨hg', hgδ⟩ | ⟨m, g, hg', hδg, rfl⟩
    · obtain ⟨F, hF, hFs, hz⟩ := hs.trace g hg' hgs
      refine ⟨F, hF, hFs, fun z hz₁ hzg ↦ ?_⟩
      rw [hc.old z (hs.sub hz₁) g hg' hzg hgδ]
      refine (hz z hz₁ hzg).imp_right (Or.imp_right ?_)
      rintro ⟨b, hb, hzb, hle⟩
      exact ⟨b, hb, hzb, by rwa [hold hz₁ (hFs hb) hzb]⟩
    · obtain ⟨F, hF, hFs, hz⟩ := hs.trace g hg' fun h' ↦ (hδ g h').not_ge hδg
      refine ⟨F, hF, hFs, fun z hz₁ _ ↦ ?_⟩
      rw [hc.low z (hs.sub hz₁) (hδ z hz₁) m g hg' hδg]
      refine (hz z hz₁ ((hδ z hz₁).trans_le hδg)).imp_right (Or.imp_right ?_)
      rintro ⟨b, hb, hzb, hle⟩
      exact ⟨b, hb, hzb, by rwa [hold hz₁ (hFs hb) hzb]⟩

/-- A side condition below `δ` that extends the copies has a common extension with `s`. -/
theorem IsCopy.exists_glue (hΩ : ∀ ν : Ω, ∃ μ, ν < μ) (hc : IsCopy s δ e c) (h : Shift s δ e)
    (ht : c.Ext t) (htδ : ∀ x ∈ t.A, x < δ) :
    ∃ r : Side K Ω, t.Ext r ∧ s.Ext r ∧
      (∀ x ∈ t.A, x < e 0 δ → ∀ g ∈ s.A, δ ≤ g → r.ρ x g = t.ρ x (e 0 g)) ∧
      ∀ x ∈ t.A, e 0 δ ≤ x → ∀ g ∈ s.A, δ ≤ g → r.ρ x g = t.top := by
  classical
  obtain ⟨μ, hμ⟩ := hΩ t.top
  have hδs := h.mem
  let ρ (x y : K) : Ω := if y < δ then t.ρ x y else if δ ≤ x then s.ρ x y else
    if x < e 0 δ then t.ρ x (e 0 y) else t.top
  have hρ₁ {x y : K} (hy : y < δ) : ρ x y = t.ρ x y := by simp [ρ, hy]
  have hρ₂ {x y : K} (hx : δ ≤ x) (hy : δ ≤ y) : ρ x y = s.ρ x y := by simp [ρ, hx, hy.not_gt]
  have hρ₃ {x y : K} (hx : x < e 0 δ) (hy : δ ≤ y) : ρ x y = t.ρ x (e 0 y) := by
    simp [ρ, hy.not_gt, hx, (hx.trans (h.lt 0 δ hδs le_rfl)).not_ge]
  have hρ₄ {x y : K} (hx : e 0 δ ≤ x) (hxδ : x < δ) (hy : δ ≤ y) : ρ x y = t.top := by
    simp [ρ, hy.not_gt, hx.not_gt, hxδ.not_ge]
  have heA {g : K} (hg : g ∈ s.A) (hδ : δ ≤ g) (m : ℕ) : e m g ∈ c.A :=
    (hc.A _).mpr (.inr ⟨m, g, hg, hδ, rfl⟩)
  have het {g : K} (hg : g ∈ s.A) (hδ : δ ≤ g) (m : ℕ) : e m g ∈ t.A := ht.sub (heA hg hδ m)
  have hmin {g : K} (hg : g ∈ s.A) (hδ : δ ≤ g) : e 0 δ ≤ e 0 g := by
    rcases hδ.eq_or_lt with rfl | h'
    · exact le_rfl
    · exact (h.mono 0 δ hδs g hg le_rfl h').le
  have hsame {g g' : K} (hg : g ∈ s.A) (hg' : g' ∈ s.A) (hδ : δ ≤ g) (hlt : g < g') :
      t.ρ (e 0 g) (e 0 g') = s.ρ g g' := by
    rw [ht.agree _ (heA hg hδ 0) _ (heA hg' (hδ.trans hlt.le) 0) (h.mono 0 g hg g' hg' hδ hlt),
      hc.same 0 g hg g' hg' hδ hlt]
  -- a point of `t` that belongs to `s`
  have hlow {x : K} (hx : x ∈ s.A) (hxδ : x < δ) : x ∈ c.A ∧ x < e 0 δ :=
    ⟨(hc.A x).mpr (.inl ⟨hx, hxδ⟩), h.above x hx hxδ 0 δ hδs le_rfl⟩
  have hlowρ {x g : K} (hx : x ∈ s.A) (hxδ : x < δ) (hg : g ∈ s.A) (hδ : δ ≤ g) :
      ρ x g = s.ρ x g := by
    rw [hρ₃ (hlow hx hxδ).2 hδ, ht.agree x (hlow hx hxδ).1 _ (heA hg hδ 0)
      (h.above x hx hxδ 0 g hg hδ), hc.low x hx hxδ 0 g hg hδ]
  let A : Set K := t.A ∪ {g | g ∈ s.A ∧ δ ≤ g}
  have hA : A.Countable := t.countable.union (s.countable.mono fun _ h ↦ h.1)
  have hle : ∀ x ∈ A, ∀ y ∈ A, x < y → ρ x y ≤ t.top := by
    rintro x hxA y (hy | ⟨hy, hδy⟩) hxy
    · have hx : x ∈ t.A := hxA.resolve_right fun h' ↦ (h'.2.trans_lt (hxy.trans (htδ y hy))).false
      rw [hρ₁ (htδ y hy)]
      exact (t.law.lt_top x hx y hy hxy).le
    · rcases hxA with hx | ⟨hx, hδx⟩
      · rcases lt_or_ge x (e 0 δ) with hx' | hx'
        · rw [hρ₃ hx' hδy]
          exact (t.law.lt_top x hx _ (het hy hδy 0) (hx'.trans_le (hmin hy hδy))).le
        · exact (hρ₄ hx' (htδ x hx) hδy).le
      · rw [hρ₂ hδx hδy]
        exact (s.law.lt_top x hx y hy hxy).le.trans (hc.top.trans ht.top)
  have hlaw : Law A μ ρ := by
    refine ⟨fun x hx y hy hxy ↦ (hle x hx y hy hxy).trans_lt hμ, ?_, ?_⟩
    · rintro x hxA y hyA z (hz | ⟨hz, hδz⟩) hxy hyz
      · have hzδ := htδ z hz
        have hx : x ∈ t.A := hxA.resolve_right fun h' ↦
          (h'.2.trans_lt ((hxy.trans hyz).trans hzδ)).false
        have hy : y ∈ t.A := hyA.resolve_right fun h' ↦ (h'.2.trans_lt (hyz.trans hzδ)).false
        rw [hρ₁ hzδ, hρ₁ (hyz.trans hzδ), hρ₁ hzδ]
        exact t.law.outer x hx y hy z hz hxy hyz
      · have hez := het hz hδz 0
        rcases hyA with hy | ⟨hy, hδy⟩
        · have hyδ := htδ y hy
          have hx : x ∈ t.A := hxA.resolve_right fun h' ↦ (h'.2.trans_lt (hxy.trans hyδ)).false
          rcases lt_or_ge y (e 0 δ) with hy' | hy'
          · rw [hρ₃ (hxy.trans hy') hδz, hρ₁ hyδ, hρ₃ hy' hδz]
            exact t.law.outer x hx y hy _ hez hxy (hy'.trans_le (hmin hz hδz))
          · right
            rw [hρ₄ hy' hyδ hδz]
            exact hle x (.inl hx) z (.inr ⟨hz, hδz⟩) (hxy.trans hyz)
        · rcases hxA with hx | ⟨hx, hδx⟩
          · rcases lt_or_ge x (e 0 δ) with hx' | hx'
            · rw [hρ₃ hx' hδz, hρ₃ hx' hδy, hρ₂ hδy hδz, ← hsame hy hz hδy hyz]
              exact t.law.outer x hx _ (het hy hδy 0) _ hez (hx'.trans_le (hmin hy hδy))
                (h.mono 0 y hy z hz hδy hyz)
            · left
              rw [hρ₄ hx' (htδ x hx) hδz, hρ₄ hx' (htδ x hx) hδy]
          · rw [hρ₂ hδx hδz, hρ₂ hδx hδy, hρ₂ hδy hδz]
            exact s.law.outer x hx y hy z hz hxy hyz
    · rintro x hxA y hyA z (hz | ⟨hz, hδz⟩) hxy hyz
      · have hzδ := htδ z hz
        have hx : x ∈ t.A := hxA.resolve_right fun h' ↦
          (h'.2.trans_lt ((hxy.trans hyz).trans hzδ)).false
        have hy : y ∈ t.A := hyA.resolve_right fun h' ↦ (h'.2.trans_lt (hyz.trans hzδ)).false
        rw [hρ₁ hzδ, hρ₁ (hyz.trans hzδ), hρ₁ hzδ]
        exact t.law.lower x hx y hy z hz hxy hyz
      · have hez := het hz hδz 0
        rcases hyA with hy | ⟨hy, hδy⟩
        · have hyδ := htδ y hy
          have hx : x ∈ t.A := hxA.resolve_right fun h' ↦ (h'.2.trans_lt (hxy.trans hyδ)).false
          rcases lt_or_ge y (e 0 δ) with hy' | hy'
          · rw [hρ₃ (hxy.trans hy') hδz, hρ₁ hyδ, hρ₃ hy' hδz]
            exact t.law.lower x hx y hy _ hez hxy (hy'.trans_le (hmin hz hδz))
          · right
            rw [hρ₄ hy' hyδ hδz]
            exact hle x (.inl hx) y (.inl hy) hxy
        · rcases hxA with hx | ⟨hx, hδx⟩
          · rcases lt_or_ge x (e 0 δ) with hx' | hx'
            · rw [hρ₃ hx' hδz, hρ₃ hx' hδy, hρ₂ hδy hδz, ← hsame hy hz hδy hyz]
              exact t.law.lower x hx _ (het hy hδy 0) _ hez (hx'.trans_le (hmin hy hδy))
                (h.mono 0 y hy z hz hδy hyz)
            · left
              rw [hρ₄ hx' (htδ x hx) hδz, hρ₄ hx' (htδ x hx) hδy]
          · rw [hρ₂ hδx hδz, hρ₂ hδx hδy, hρ₂ hδy hδz]
            exact s.law.lower x hx y hy z hz hxy hyz
  have hsA : s.A ⊆ A := fun x hx ↦ (lt_or_ge x δ).elim
    (fun h' ↦ .inl (ht.sub (hlow hx h').1)) fun h' ↦ .inr ⟨hx, h'⟩
  -- the values of the common extension at the pairs from `s`
  have hsρ {x y : K} (hx : x ∈ s.A) (hy : y ∈ s.A) (hxy : x < y) : ρ x y = s.ρ x y := by
    rcases lt_or_ge y δ with hyδ | hyδ
    · rw [hρ₁ hyδ, ht.agree x (hlow hx (hxy.trans hyδ)).1 y (hlow hy hyδ).1 hxy,
        hc.old x hx y hy hxy hyδ]
    · rcases lt_or_ge x δ with hxδ | hxδ
      · exact hlowρ hx hxδ hy hyδ
      · exact hρ₂ hxδ hyδ
  refine ⟨.of A μ ρ hA hlaw, ⟨Set.subset_union_left, hμ.le, fun x hx y hy hxy ↦ ?_,
    fun x hx hxt y hy hxy ↦ ?_, fun g hg hgt ↦ ?_⟩, ⟨hsA, (hc.top.trans ht.top).trans hμ.le,
      fun x hx y hy hxy ↦ ?_, fun x hx hxs y hy hxy ↦ ?_, fun g hg hgs ↦ ?_⟩,
      fun x hx hx' g hg hδ ↦ ?_, fun x hx hx' g hg hδ ↦ ?_⟩
  · rw [Side.of_ρ hA hlaw (.inl hx) (.inl hy) hxy, hρ₁ (htδ y hy)]
  · obtain ⟨-, hx⟩ := hx.resolve_left hxt
    exact ((hx.trans_lt hxy).trans (htδ y hy)).false.elim
  · obtain ⟨hg', hδg⟩ := hg.resolve_left hgt
    refine ⟨{e 0 g}, Set.finite_singleton _, Set.singleton_subset_iff.mpr (het hg' hδg 0),
      fun z hz hzg ↦ ?_⟩
    rw [Side.of_ρ hA hlaw (.inl hz) hg hzg]
    rcases lt_or_ge z (e 0 δ) with hz' | hz'
    · have hlt := hz'.trans_le (hmin hg' hδg)
      refine .inr (.inr ⟨e 0 g, rfl, hlt, ?_⟩)
      rw [Side.of_ρ hA hlaw (.inl hz) (.inl (het hg' hδg 0)) hlt, hρ₃ hz' hδg,
        hρ₁ (h.lt 0 g hg' hδg)]
    · exact .inr (.inl (hρ₄ hz' (htδ z hz) hδg).ge)
  · rw [Side.of_ρ hA hlaw (hsA hx) (hsA hy) hxy, hsρ hx hy hxy]
  · have hxt : x ∈ t.A := hx.resolve_right fun h' ↦ hxs h'.1
    have hxc (h' : x < e 0 δ) : x ∉ c.A := fun hxc ↦ by
      rcases (hc.A x).mp hxc with h₁ | ⟨m, g, hg, hδ, rfl⟩
      · exact hxs h₁.1
      · rcases (h.lt_iff hg hδs hδ le_rfl).mp h' with h₁ | h₁
        · exact absurd h₁ (Nat.not_lt_zero _)
        · exact h₁.2.not_ge hδ
    rw [Side.of_ρ hA hlaw hx (hsA hy) hxy]
    rcases lt_or_ge y δ with hyδ | hyδ
    · obtain ⟨hyc, hy'⟩ := hlow hy hyδ
      rw [hρ₁ hyδ]
      exact hc.top.trans (ht.new x hxt (hxc (hxy.trans hy')) y hyc hxy)
    · rcases lt_or_ge x (e 0 δ) with hx' | hx'
      · rw [hρ₃ hx' hyδ]
        exact hc.top.trans (ht.new x hxt (hxc hx') _ (heA hy hyδ 0) (hx'.trans_le (hmin hy hyδ)))
      · rw [hρ₄ hx' (htδ x hxt) hyδ]
        exact hc.top.trans ht.top
  · have hgt : g ∈ t.A := hg.resolve_right fun h' ↦ hgs h'.1
    have hgδ := htδ g hgt
    have hval {z b : K} (hz : z ∈ s.A) (hb : b ∈ s.A) (hzb : z < b) :
        (Side.of A μ ρ hA hlaw).ρ z b = s.ρ z b := by
      rw [Side.of_ρ hA hlaw (hsA hz) (hsA hb) hzb, hsρ hz hb hzb]
    by_cases hgc : g ∈ c.A
    · obtain ⟨m, k, hk, hδk, rfl⟩ := ((hc.A g).mp hgc).resolve_left fun h' ↦ hgs h'.1
      refine ⟨{k}, Set.finite_singleton _, Set.singleton_subset_iff.mpr hk, fun z hz hzg ↦ ?_⟩
      have hzδ := hzg.trans hgδ
      refine .inr (.inr ⟨k, rfl, hzδ.trans_le hδk, ?_⟩)
      rw [Side.of_ρ hA hlaw (hsA hz) hg hzg, hρ₁ hgδ, hval hz hk (hzδ.trans_le hδk),
        ht.agree z (hlow hz hzδ).1 _ hgc hzg, hc.low z hz hzδ m k hk hδk]
    · obtain ⟨F, hF, hFc, hz⟩ := ht.trace g hgt hgc
      have hex : ∀ b ∈ F, ∃ k ∈ s.A, ∀ z ∈ s.A, z < δ → z < b → z < k ∧ s.ρ z k = t.ρ z b := by
        intro b hb
        rcases (hc.A b).mp (hFc hb) with ⟨hb', hbδ⟩ | ⟨m, k, hk, hδk, rfl⟩
        · exact ⟨b, hb', fun z hz hzδ hzb ↦ ⟨hzb, by
            rw [ht.agree z (hlow hz hzδ).1 b (hFc hb) hzb, hc.old z hz b hb' hzb hbδ]⟩⟩
        · exact ⟨k, hk, fun z hz hzδ hzb ↦ ⟨hzδ.trans_le hδk, by
            rw [ht.agree z (hlow hz hzδ).1 _ (hFc hb) hzb, hc.low z hz hzδ m k hk hδk]⟩⟩
      choose! f hf hf' using hex
      refine ⟨f '' F ∪ F ∩ s.A, (hF.image f).union (hF.subset Set.inter_subset_left), ?_,
        fun z hzs hzg ↦ ?_⟩
      · rintro _ (⟨b, hb, rfl⟩ | hb)
        · exact hf b hb
        · exact hb.2
      · have hzδ := hzg.trans hgδ
        rw [Side.of_ρ hA hlaw (hsA hzs) hg hzg, hρ₁ hgδ]
        rcases hz z (hlow hzs hzδ).1 hzg with h₁ | h₁ | ⟨b, hb, hzb, hle⟩
        · exact .inl (.inr ⟨h₁, hzs⟩)
        · exact .inr (.inl (hc.top.trans h₁))
        · obtain ⟨h₁, h₂⟩ := hf' b hb z hzs hzδ hzb
          refine .inr (.inr ⟨f b, .inl ⟨b, hb, rfl⟩, h₁, ?_⟩)
          rwa [hval hzs (hf b hb) h₁, h₂]
  · rw [Side.of_ρ hA hlaw (.inl hx) (.inr ⟨hg, hδ⟩) ((htδ x hx).trans_le hδ), hρ₃ hx' hδ]
  · rw [Side.of_ρ hA hlaw (.inl hx) (.inr ⟨hg, hδ⟩) ((htδ x hx).trans_le hδ),
      hρ₄ hx' (htδ x hx) hδ]

end TopologyByExample.OpenProblems.Resolved.GenericSpace
