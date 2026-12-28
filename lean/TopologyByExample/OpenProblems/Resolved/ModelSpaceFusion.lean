/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceGlue

/-!
# Fusion of side conditions

For countably many open sets of conditions there are a side condition `t` and a countable set `Q`
of conditions weaker than `t` such that every condition over `t` in one of the open sets can be
amalgamated with an element of `Q` in the same open set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

variable {K Ω : Type*} [LinearOrder K] [LinearOrder Ω] [OrderBot Ω]

/-- The finite condition `v` has been treated for the set `D` in the side condition `t`: either a
condition in `D` over `v` has been chosen, or there is no such condition. -/
def Handled (D : Set (Cond K Ω)) (v : Fp K) (t : Side K Ω) : Prop :=
  ∃ σ : Side K Ω, σ.Ext t ∧ v.a ⊆ σ.A ∧
    ((∃ q ∈ D, σ.Ext q.s ∧ q.s.Ext t ∧ v.Ext q.u ∧ q.u.n = v.n ∧ q.u.a ∩ σ.A = v.a) ∨
      ∀ q ∈ D, σ.Ext q.s → v.Ext q.u → q.u.n = v.n → q.u.a ∩ σ.A = v.a → False)

theorem Handled.mono {D : Set (Cond K Ω)} {v : Fp K} {s t : Side K Ω} (h : Handled D v s)
    (hs : s.Ext t) : Handled D v t := by
  obtain ⟨σ, hσ, hv, h⟩ := h
  refine ⟨σ, hσ.trans hs, hv, h.imp_left ?_⟩
  rintro ⟨q, hq, h₁, h₂, h₃⟩
  exact ⟨q, hq, h₁, h₂.trans hs, h₃⟩

theorem exists_handled (D : Set (Cond K Ω)) {v : Fp K} {s : Side K Ω} (hv : v.a ⊆ s.A) :
    ∃ t : Side K Ω, s.Ext t ∧ Handled D v t := by
  by_cases h : ∃ q ∈ D, s.Ext q.s ∧ v.Ext q.u ∧ q.u.n = v.n ∧ q.u.a ∩ s.A = v.a
  · obtain ⟨q, hq, h₁, h₂, h₃⟩ := h
    exact ⟨q.s, h₁, s, h₁, hv, .inl ⟨q, hq, h₁, .refl _, h₂, h₃⟩⟩
  · exact ⟨s, .refl _, s, .refl _, hv, .inr fun q hq h₁ h₂ h₃ h₄ ↦ h ⟨q, hq, h₁, h₂, h₃, h₄⟩⟩

/-- Countably many tasks can be treated in one step. -/
theorem exists_handle_countable (hΩ : ∀ C : Set Ω, C.Countable → ∃ ν, ∀ c ∈ C, c ≤ ν)
    (D : ℕ → Set (Cond K Ω)) (s : Side K Ω) (T : Set (ℕ × Fp K)) (hT : T.Countable)
    (hTs : ∀ τ ∈ T, τ.2.a ⊆ s.A) :
    ∃ t : Side K Ω, s.Ext t ∧ ∀ τ ∈ T, Handled (D τ.1) τ.2 t := by
  rcases T.eq_empty_or_nonempty with rfl | hne
  · exact ⟨s, .refl _, fun _ h ↦ h.elim⟩
  obtain ⟨f, rfl⟩ := hT.exists_eq_range hne
  have hstep (n : ℕ) (r : {r : Side K Ω // s.Ext r}) :
      ∃ r' : {r : Side K Ω // s.Ext r}, r.val.Ext r'.val ∧ Handled (D (f n).1) (f n).2 r'.val := by
    obtain ⟨t, h₁, h₂⟩ := exists_handled (D (f n).1) ((hTs _ ⟨n, rfl⟩).trans r.property.sub)
    exact ⟨⟨t, r.property.trans h₁⟩, h₁, h₂⟩
  choose g hg hg' using hstep
  let S (n : ℕ) : {r : Side K Ω // s.Ext r} := Nat.rec ⟨s, .refl _⟩ (fun n r ↦ g n r) n
  obtain ⟨t, ht, -⟩ := Side.exists_limit hΩ (fun n ↦ (S n).val) fun n ↦ hg n (S n)
  refine ⟨t, ht 0, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact (hg' n (S n)).mono (ht (n + 1))

/-- There is a side condition in which every finite condition has been treated. -/
theorem exists_all_handled (hΩ : ∀ C : Set Ω, C.Countable → ∃ ν, ∀ c ∈ C, c ≤ ν)
    (D : ℕ → Set (Cond K Ω)) (s : Side K Ω) :
    ∃ t : Side K Ω, s.Ext t ∧ ∀ e, ∀ v : Fp K, v.a ⊆ t.A → Handled (D e) v t := by
  have hstep (r : Side K Ω) : ∃ r' : Side K Ω, r.Ext r' ∧
      ∀ e, ∀ v : Fp K, v.a ⊆ r.A → Handled (D e) v r' := by
    obtain ⟨t, h₁, h₂⟩ := exists_handle_countable hΩ D r
      (Set.univ ×ˢ {v : Fp K | v.a ⊆ r.A}) (Set.countable_univ.prod (Fp.countable r.countable))
      fun τ hτ ↦ hτ.2
    exact ⟨t, h₁, fun e v hv ↦ h₂ (e, v) ⟨trivial, hv⟩⟩
  choose g hg hg' using hstep
  let S (n : ℕ) : Side K Ω := Nat.rec s (fun _ r ↦ g r) n
  have hS (n : ℕ) : (S n).Ext (S (n + 1)) := hg (S n)
  obtain ⟨t, ht, hA⟩ := Side.exists_limit hΩ S hS
  refine ⟨t, ht 0, fun e v hv ↦ ?_⟩
  have hmono : ∀ m n, m ≤ n → (S m).A ⊆ (S n).A := fun m n h ↦
    monotone_nat_of_le_succ (f := fun n ↦ (S n).A) (fun n ↦ (hS n).sub) h
  have hex : ∀ x ∈ v.a, ∃ n, x ∈ (S n).A := fun x hx ↦ Set.mem_iUnion.mp (hA ▸ hv hx)
  choose! N hN using hex
  obtain ⟨n, hn⟩ := (v.fin.image N).bddAbove
  replace hn : v.a ⊆ (S n).A := fun x hx ↦ hmono _ _ (hn ⟨x, hx, rfl⟩) (hN x hx)
  exact (hg' (S n) e v hn).mono (ht (n + 1))

/-- The fusion lemma. -/
theorem exists_fusion (hΩ : ∀ C : Set Ω, C.Countable → ∃ ν, ∀ c ∈ C, c ≤ ν) (p : Cond K Ω)
    (D : ℕ → Set (Cond K Ω)) (hD : ∀ e, ∀ q r : Cond K Ω, q ∈ D e → q.Ext r → r ∈ D e) :
    ∃ t : Side K Ω, p.s.Ext t ∧ ∃ Q : Set (Cond K Ω), Q.Countable ∧
      ∀ r : Cond K Ω, t.Ext r.s → p.u.Ext r.u → ∀ e, r ∈ D e →
        ∃ w : Fp K, w.Ok r.s ∧ r.u.Ext w ∧ ∃ q ∈ Q, q ∈ D e ∧ q.s.Ext t ∧ p.u.Ext q.u ∧
          Match r.s q.u w ∧ ∀ η ∈ w.a, η ∉ q.u.a → η ∉ t.A := by
  classical
  obtain ⟨t, hpt, ht⟩ := exists_all_handled hΩ D p.s
  let Sel (τ : ℕ × Fp K) (q : Cond K Ω) : Prop :=
    ∃ σ : Side K Ω, σ.Ext t ∧ τ.2.a ⊆ σ.A ∧ q ∈ D τ.1 ∧ σ.Ext q.s ∧ q.s.Ext t ∧
      τ.2.Ext q.u ∧ q.u.n = τ.2.n ∧ q.u.a ∩ σ.A = τ.2.a
  let pick (τ : ℕ × Fp K) : Cond K Ω := if h : ∃ q, Sel τ q then h.choose else p
  have hpick {τ : ℕ × Fp K} (h : ∃ q, Sel τ q) : Sel τ (pick τ) := by
    simp only [pick, h, dite_true]
    exact h.choose_spec
  refine ⟨t, hpt, pick '' (Set.univ ×ˢ {v : Fp K | v.a ⊆ t.A}),
    (Set.countable_univ.prod (Fp.countable t.countable)).image _, fun r htr hpr e hr ↦ ?_⟩
  -- add the finite sets that control the small values
  choose! E hE hEt hEz using htr.trace
  let F := ⋃ g ∈ r.u.a ∩ {g | g ∉ t.A}, E g
  have hF : F.Finite := (r.u.fin.subset Set.inter_subset_left).biUnion
    fun g hg ↦ hE g (r.ok.sub hg.1) hg.2
  have hFt : F ⊆ t.A := Set.iUnion₂_subset fun g hg ↦ hEt g (r.ok.sub hg.1) hg.2
  let w := r.u.grow F hF r.u.n le_rfl
  have hw : w.Ok r.s := r.ok.grow hF (hFt.trans htr.sub) le_rfl
  have hrw : r.u.Ext w := r.u.ext_grow hF le_rfl
  have hwD : (⟨r.s, w, hw⟩ : Cond K Ω) ∈ D e := hD e r _ hr ⟨.refl _, hrw⟩
  let v := w.restrict t.A (hw.closed htr)
  have hvt : v.a ⊆ t.A := Set.inter_subset_right
  have hvw : v.Ext w := w.restrict_ext _
  have hsel : ∃ q, Sel (e, v) q := by
    obtain ⟨σ, hσ, hvσ, ⟨q, hq, h⟩ | h⟩ := ht e v hvt
    · exact ⟨q, σ, hσ, hvσ, hq, h⟩
    · refine (h ⟨r.s, w, hw⟩ hwD (hσ.trans htr) hvw rfl ?_).elim
      exact Set.Subset.antisymm (fun x hx ↦ ⟨hx.1, hσ.sub hx.2⟩) fun x hx ↦ ⟨hx.1, hvσ hx⟩
  obtain ⟨σ, hσt, hvσ, hqD, hσq, hqt, hvq, hqn, hqa⟩ := hpick hsel
  have hqQ : pick (e, v) ∈ pick '' (Set.univ ×ˢ {v : Fp K | v.a ⊆ t.A}) :=
    ⟨_, ⟨trivial, hvt⟩, rfl⟩
  generalize pick (e, v) = q at *
  dsimp only at hvσ hqD hvq hqn hqa
  have hqtA : q.u.a ⊆ t.A := q.ok.sub.trans hqt.sub
  have hroot {x : K} (h₁ : x ∈ q.u.a) (h₂ : x ∈ w.a) : x ∈ v.a := ⟨h₂, hqtA h₁⟩
  have hnew {x : K} (h₁ : x ∈ w.a) (h₂ : x ∉ q.u.a) : x ∉ t.A := fun h ↦ h₂ (hvq.sub ⟨h₁, h⟩)
  have hnr : v.n = r.u.n := rfl
  refine ⟨w, hw, hrw, q, hqQ, hqD, hqt, ?_, ⟨hqn, ?_, ?_, ?_, ?_⟩, fun η ↦ hnew⟩
  · have hpv : p.u.Ext v := by
      have h := hpr.trans hrw
      have hpa : p.u.a ⊆ t.A := p.ok.sub.trans hpt.sub
      exact ⟨fun x hx ↦ ⟨h.sub hx, hpa hx⟩, h.le,
        fun hx hj hy ↦ (and_iff_left ⟨hpa hx, hpa hy⟩).trans (h.h hx hj hy),
        fun hx hy hj ↦ (and_iff_left ⟨hpa hx, hpa hy⟩).trans (h.i hx hy hj)⟩
    exact hpv.trans hvq
  · intro x j y hx hx' hy hy'
    by_cases hj : j < v.n
    · exact (hvq.h (hroot hx hx') hj (hroot hy hy')).trans
        (hvw.h (hroot hx hx') hj (hroot hy hy')).symm
    · exact iff_of_false (fun h ↦ hj (hqn ▸ (q.u.h_dom h).2.1)) fun h ↦ hj (w.h_dom h).2.1
  · intro x y j z hx hx' hy hy'
    by_cases hj : j < v.n
    · exact (hvq.i (hroot hx hx') (hroot hy hy') hj).trans
        (hvw.i (hroot hx hx') (hroot hy hy') hj).symm
    · exact iff_of_false (fun h ↦ hj (hqn ▸ (q.u.i_dom h).2.2.2.1)) fun h ↦ hj (w.i_dom h).2.2.2.1
  all_goals
    intro z g x hap hx hx' h₁ h₂
    have hxσ : x ∈ σ.A := hvσ (hroot hx hx')
    have hxt : x ∈ t.A := hσt.sub hxσ
    have hxr : x ∈ r.s.A := htr.sub hxt
    rcases hap with ⟨hz, hz', hg, hg'⟩ | ⟨hz, hz', hg, hg'⟩
  · have hzt := hqtA hz
    have hzr := htr.sub hzt
    have hgt := hnew hg hg'
    have hgr := hw.sub hg
    have hzσ : z ∉ σ.A := fun h ↦ hz' (hqa.le ⟨hz, h⟩).1
    have hgu : g ∈ r.u.a := hg.resolve_right fun h ↦ hgt (hFt h)
    have ho := r.s.law.outer x hxr z hzr g hgr h₁ h₂
    rcases hEz g hgr hgt z hzt h₂ with h | h | ⟨b, hb, hzb, hle⟩
    · exact (hz' (.inr (Set.mem_iUnion₂.mpr ⟨g, ⟨hgu, hgt⟩, h⟩))).elim
    · exact ho.elim (fun h' ↦ h'.trans ((htr.lt_top hxt hzt h₁).le.trans h)) id
    · have hbt := hEt g hgr hgt hb
      have hbσ : b ∈ σ.A := hvσ ⟨.inr (Set.mem_iUnion₂.mpr ⟨g, ⟨hgu, hgt⟩, hb⟩), hbt⟩
      have h₃ : σ.top ≤ r.s.ρ z b := by
        rw [(hqt.trans htr).agree z (q.ok.sub hz) b (hσq.sub hbσ) hzb]
        exact hσq.new z (q.ok.sub hz) hzσ b hbσ hzb
      have h₄ := (hσt.trans htr).lt_top hxσ hbσ (h₁.trans hzb)
      rcases r.s.law.lower x hxr z hzr b (htr.sub hbt) h₁ hzb with h₅ | h₅
      · exact ho.elim (fun h' ↦ h'.trans (h₅.trans (h₄.le.trans (h₃.trans hle)))) id
      · exact ho.elim (fun h' ↦ h'.trans (h₅.trans hle)) id
  · have hzt := hnew hz hz'
    have hgt := hqtA hg
    exact (htr.lt_top hxt hgt (h₁.trans h₂)).le.trans (htr.new z (hw.sub hz) hzt g hgt h₂)
  · have hzt := hqtA hz
    have hzr := htr.sub hzt
    have hgt := hnew hg hg'
    have hgr := hw.sub hg
    have hzσ : z ∉ σ.A := fun h ↦ hz' (hqa.le ⟨hz, h⟩).1
    have hgu : g ∈ r.u.a := hg.resolve_right fun h ↦ hgt (hFt h)
    rcases hEz g hgr hgt z hzt (h₁.trans h₂) with h | h | ⟨b, hb, hzb, hle⟩
    · exact (hz' (.inr (Set.mem_iUnion₂.mpr ⟨g, ⟨hgu, hgt⟩, h⟩))).elim
    · exact (htr.lt_top hzt hxt h₁).le.trans h
    · have hbt := hEt g hgr hgt hb
      have hbσ : b ∈ σ.A := hvσ ⟨.inr (Set.mem_iUnion₂.mpr ⟨g, ⟨hgu, hgt⟩, hb⟩), hbt⟩
      have h₃ : σ.top ≤ r.s.ρ z b := by
        rw [(hqt.trans htr).agree z (q.ok.sub hz) b (hσq.sub hbσ) hzb]
        exact hσq.new z (q.ok.sub hz) hzσ b hbσ hzb
      rcases lt_trichotomy x b with h | rfl | h
      · rcases r.s.law.lower z hzr x hxr b (htr.sub hbt) h₁ h with h₅ | h₅
        · exact h₅.trans hle
        · exact h₅.trans (((hσt.trans htr).lt_top hxσ hbσ h).le.trans (h₃.trans hle))
      · exact hle
      · rcases r.s.law.outer z hzr b (htr.sub hbt) x hxr hzb h with h₅ | h₅
        · exact h₅.trans hle
        · exact h₅.trans (((hσt.trans htr).lt_top hbσ hxσ h).le.trans (h₃.trans hle))
  · have hzt := hnew hz hz'
    have hgt := hqtA hg
    have h₃ := htr.new z (hw.sub hz) hzt g hgt (h₁.trans h₂)
    rcases r.s.law.lower z (hw.sub hz) x hxr g (htr.sub hgt) h₁ h₂ with h₄ | h₄
    · exact h₄
    · exact h₄.trans ((htr.lt_top hxt hgt h₂).le.trans h₃)

end TopologyByExample.OpenProblems.Resolved.GenericSpace
