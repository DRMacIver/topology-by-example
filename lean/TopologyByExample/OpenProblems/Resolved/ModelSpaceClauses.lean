/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceFusion

/-!
# Generic covers by finitely and countably many sets

The conditions with countable colourings and finite sets decide the finite covers of the separated
points. By the fusion lemma, the points whose membership in the sets of a point `α` is given by a
generic set of numbers are covered by countably many smaller sets, and a generic sequence has
values in a countable set of the ground model.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

variable {K Ω : Type*} [LinearOrder K] [LinearOrder Ω] [OrderBot Ω] {p q r : Cond K Ω}
  {α β γ x : K} {n : ℕ}

/-- The condition `p` puts `x` into the set with number `n` of `α`. -/
def Cond.T (p : Cond K Ω) (α : K) (n : ℕ) (x : K) : Prop := p.u.h α n x

theorem Cond.T_mono (h : p.Ext q) (hx : p.T α n x) : q.T α n x := by
  obtain ⟨h₁, h₂, h₃, -⟩ := p.u.h_dom hx
  exact (h.2.h h₁ h₂ h₃).mpr hx

theorem Cond.T_iff (h : p.Ext q) (hα : α ∈ p.u.a) (hn : n < p.u.n) (hx : x ∈ p.u.a) :
    q.T α n x ↔ p.T α n x := h.2.h hα hn hx

theorem Cond.exists_self (hΩ : ∀ ν : Ω, ∃ μ, ν < μ) (p : Cond K Ω) (α : K) (n : ℕ) :
    ∃ q : Cond K Ω, p.Ext q ∧ q.T α n α := by
  obtain ⟨q, h, hα, hn⟩ := p.exists_grow hΩ (Set.finite_singleton α) (n + 1)
  exact ⟨q, h, q.u.h_self (hα rfl) hn⟩

omit [LinearOrder K] in
theorem exists_enum {F : Set K} (hF : F.Finite) (d : K) :
    ∃ (k : ℕ) (e : ℕ → K), ∀ x, x ∈ F ↔ ∃ j < k, e j = x := by
  let l := hF.toFinset.toList
  refine ⟨l.length, fun j ↦ l.getD j d, fun x ↦ ?_⟩
  rw [← hF.mem_toFinset, ← Finset.mem_toList, List.mem_iff_getElem]
  refine exists_congr fun j ↦ ⟨fun ⟨h, h'⟩ ↦ ⟨h, ?_⟩, fun ⟨h, h'⟩ ↦ ⟨h, ?_⟩⟩
  · exact (List.getD_eq_getElem _ _ h).trans h'
  · exact (List.getD_eq_getElem _ _ h).symm.trans h'

theorem Cond.exists_fin (hΩ : ∀ ν : Ω, ∃ μ, ν < μ) (p : Cond K Ω) (α β : K) (n : ℕ) (hαβ : α < β) :
    ∃ q : Cond K Ω, p.Ext q ∧ ∃ (k : ℕ) (e : ℕ → K), (∀ j < k, e j < α) ∧
      ((q.T β n α ∧ ∀ r x, q.Ext r → r.T α 0 x →
          ∃ r', r.Ext r' ∧ (r'.T β n x ∨ ∃ j < k, r'.T (e j) 0 x)) ∨
        ((∀ r, q.Ext r → ¬r.T β n α) ∧ ∀ r x, q.Ext r → r.T α 0 x → r.T β n x →
          ∃ r', r.Ext r' ∧ ∃ j < k, r'.T (e j) 0 x)) := by
  obtain ⟨q, hpq, hC, hn⟩ := p.exists_grow hΩ ((Set.finite_singleton β).insert α) (n + 1)
  have hα : α ∈ q.u.a := hC (.inl rfl)
  have hβ : β ∈ q.u.a := hC (.inr rfl)
  obtain ⟨k, e, he⟩ := exists_enum (F := {w | q.u.i α β n w})
    (q.u.fin.subset fun w hw ↦ (q.u.i_dom hw).2.2.2.2.1) α
  have hrel {r : Cond K Ω} {x : K} (hr : q.Ext r) (hx : r.T α 0 x)
      (hne : ¬(r.T β n α ↔ r.T β n x)) : ∃ j < k, r.T (e j) 0 x := by
    obtain ⟨w, hw, h⟩ := r.u.rel (hr.2.sub hα) (hr.2.sub hβ) hαβ (hn.trans hr.2.le) hx hne
    obtain ⟨j, hj, rfl⟩ := (he w).mp ((hr.2.i hα hβ hn).mp hw)
    exact ⟨j, hj, h⟩
  refine ⟨q, hpq, k, e, fun j hj ↦ (q.u.i_dom ((he _).mpr ⟨j, hj, rfl⟩)).2.2.2.2.2, ?_⟩
  by_cases h : q.T β n α
  · refine .inl ⟨h, fun r x hr hx ↦ ⟨r, .refl _, ?_⟩⟩
    by_contra! hno
    obtain ⟨j, hj, h'⟩ := hrel hr hx fun h' ↦ hno.1 (h'.mp (Cond.T_mono hr h))
    exact hno.2 j hj h'
  · have hr' (r) (hr : q.Ext r) : ¬r.T β n α := fun h' ↦ h ((Cond.T_iff hr hβ hn hα).mp h')
    exact .inr ⟨hr', fun r x hr hx hx' ↦ ⟨r, .refl _, hrel hr hx fun h' ↦ hr' r hr (h'.mpr hx')⟩⟩

theorem Cond.exists_base (hΩ : ∀ C : Set Ω, C.Countable → ∃ ν, ∀ c ∈ C, c < ν) (p : Cond K Ω)
    (α : K) (R : Cond K Ω → ℕ → Prop) :
    ∃ q : Cond K Ω, p.Ext q ∧ ∃ e : ℕ → K, ∀ r γ, q.Ext r → γ < α → ∃ r', r.Ext r' ∧
      ((∃ j, e j < α ∧ r'.T (e j) 0 γ) ∨ (∀ r'', r'.Ext r'' → ¬r''.T α 0 γ) ∨
        (∃ n, R r' n ∧ ∀ r'', r'.Ext r'' → ¬r''.T α n γ) ∨
          ∃ n, (∀ r'', r'.Ext r'' → ¬R r'' n) ∧ r'.T α n γ) := by
  have hΩ₁ (ν : Ω) : ∃ μ, ν < μ := by simpa using hΩ {ν} (Set.countable_singleton ν)
  have hΩ₂ (C : Set Ω) (hC : C.Countable) : ∃ ν, ∀ c ∈ C, c ≤ ν :=
    (hΩ C hC).imp fun _ h c hc ↦ (h c hc).le
  obtain ⟨p', hpp', hα, -⟩ := p.exists_grow hΩ₁ (Set.finite_singleton α) 0
  replace hα : α ∈ p'.u.a := hα rfl
  let Bad (r : Cond K Ω) (γ : K) : Prop := ∀ r', r.Ext r' →
    ¬(∀ r'', r'.Ext r'' → ¬r''.T α 0 γ) ∧
      (∀ n, R r' n → ¬∀ r'', r'.Ext r'' → ¬r''.T α n γ) ∧
        ∀ n, (∀ r'', r'.Ext r'' → ¬R r'' n) → ¬r'.T α n γ
  let D : ℕ → Set (Cond K Ω) := fun _ ↦ {r | ∃ γ ∈ r.u.a, γ < α ∧ Bad r γ}
  obtain ⟨t, hpt, Q, -, hQ⟩ := exists_fusion hΩ₂ p' D fun _ q r ⟨γ, hγ, hγα, h⟩ hqr ↦
    ⟨γ, hqr.2.sub hγ, hγα, fun r' hr' ↦ h r' (hqr.trans hr')⟩
  have hαt : α ∈ t.A := hpt.sub (p'.ok.sub hα)
  obtain ⟨e, he⟩ := t.countable.exists_eq_range ⟨α, hαt⟩
  let q : Cond K Ω := ⟨t, p'.u, p'.ok.mono hpt⟩
  have hp'q : p'.Ext q := ⟨hpt, .refl _⟩
  refine ⟨q, hpp'.trans hp'q, e, fun r γ hqr hγα ↦ ?_⟩
  by_contra! hno
  have hbad : Bad r γ := fun r' hr' ↦ by
    obtain ⟨-, ⟨r₂, h₁, h₂⟩, h₃, h₄⟩ := hno r' hr'
    refine ⟨fun h ↦ h r₂ h₁ h₂, fun n hn h ↦ ?_, h₄⟩
    obtain ⟨r₃, h₅, h₆⟩ := h₃ n hn
    exact h r₃ h₅ h₆
  have hcov {r' : Cond K Ω} (hr' : r.Ext r') {d : K} (hd : d ∈ t.A) (hdα : d < α) :
      ¬r'.T d 0 γ := by
    obtain ⟨j, rfl⟩ : d ∈ Set.range e := he ▸ hd
    exact (hno r' hr').1 j hdα
  obtain ⟨r₁, hr₁, hγ, -⟩ := r.exists_grow hΩ₁ (Set.finite_singleton γ) 0
  replace hγ : γ ∈ r₁.u.a := hγ rfl
  have hqr₁ := hqr.trans hr₁
  obtain ⟨w, hw, hrw, q', -, ⟨γ', hγ', hγα', hbad'⟩, hqt, hpq', hM, hnew⟩ :=
    hQ r₁ hqr₁.1 hqr₁.2 0 ⟨γ, hγ, hγα, fun r' hr' ↦ hbad r' (hr₁.trans hr')⟩
  have hq'r := hqt.trans hqr₁.1
  have hq't : q'.u.a ⊆ t.A := q'.ok.sub.trans hqt.sub
  have hαq : α ∈ q'.u.a := hpq'.sub hα
  have hαw : α ∈ w.a := hrw.sub (hqr₁.2.sub hα)
  have hbig {η : K} (hη : η ∈ w.a) (hη' : η ∉ q'.u.a) (hηα : η < α) : t.top ≤ r₁.s.ρ η α :=
    hqr₁.1.new η (hw.sub hη) (hnew η hη hη') α hαt hηα
  obtain ⟨g, hg, hqg, hwg, hn, hsplit⟩ := hM.exists_split (q'.ok.mono hq'r) hw hαq hαw
    (fun {η d} hη hη' hd _ hdη hηα ↦
      (hqr₁.1.lt_top (hq't hd) hαt (hdη.trans hηα)).le.trans (hbig hη hη' hηα))
    (fun {η d} hη hη' hd _ hηd hdα ↦ by
      rcases r₁.s.law.lower η (hw.sub hη) d (hqr₁.1.sub (hq't hd)) α (hqr₁.1.sub hαt) hηd hdα
        with h | h
      · exact h
      · exact h.trans ((hqr₁.1.lt_top (hq't hd) hαt hdα).le.trans (hbig hη hη' (hηd.trans hdα))))
  let c : Cond K Ω := ⟨r₁.s, g, hg⟩
  have hrc : r₁.Ext c := ⟨.refl _, hrw.trans hwg⟩
  have hqc : q'.Ext c := ⟨hq'r, hqg⟩
  have hαc : α ∈ c.u.a := hqg.sub hαq
  have hγc : γ ∈ c.u.a := hrc.2.sub hγ
  have hγ'c : γ' ∈ c.u.a := hqg.sub hγ'
  have h₁ : ¬c.T α q'.u.n γ := fun h ↦ by
    rcases (hsplit γ).mp h with rfl | ⟨-, ξ, hξ, hξα, h⟩
    · exact hγα.false
    · exact hcov (hr₁.trans hrc) (hq't hξ) hξα h
  by_cases h : ∃ c', c.Ext c' ∧ R c' q'.u.n
  · obtain ⟨c', hc', h⟩ := h
    exact (hbad c' ((hr₁.trans hrc).trans hc')).2.1 _ h fun r'' hr'' h₂ ↦
      h₁ ((Cond.T_iff (hc'.trans hr'') hαc hn hγc).mp h₂)
  · push Not at h
    obtain ⟨h₂, -, h₃⟩ := hbad' c hqc
    refine h₃ _ h ((hsplit γ').mpr (.inr ⟨?_, γ', hγ', hγα', g.h_self hγ'c g.pos⟩))
    by_contra h₄
    exact h₂ fun r'' hr'' h₅ ↦ h₄ ((Cond.T_iff hr'' hαc g.pos hγ'c).mp h₅)

theorem Cond.exists_unc (hΩ : ∀ C : Set Ω, C.Countable → ∃ ν, ∀ c ∈ C, c < ν) {ι : K}
    (hι : ¬(Set.Iio ι).Countable) (R : Cond K Ω → ℕ → K → Prop)
    (hR : ∀ p q n y, p.Ext q → R p n y → R q n y) (p : Cond K Ω) :
    ∃ q : Cond K Ω, p.Ext q ∧ ((∃ n y y', y ≠ y' ∧ R q n y ∧ R q n y') ∨
      ∃ y < ι, ∀ n r, q.Ext r → ¬R r n y) := by
  have hΩ₂ (C : Set Ω) (hC : C.Countable) : ∃ ν, ∀ c ∈ C, c ≤ ν :=
    (hΩ C hC).imp fun _ h c hc ↦ (h c hc).le
  by_cases hconf : ∃ q : Cond K Ω, p.Ext q ∧ ∃ n y y', y ≠ y' ∧ R q n y ∧ R q n y'
  · obtain ⟨q, hq, h⟩ := hconf
    exact ⟨q, hq, .inl h⟩
  obtain ⟨t, hpt, Q, hQc, hQ⟩ := exists_fusion hΩ₂ p (fun n ↦ {r | ∃ y, R r n y})
    fun _ q r ⟨y, hy⟩ hqr ↦ ⟨y, hR _ _ _ _ hqr hy⟩
  classical
  let val (z : Cond K Ω × ℕ) : K := if h : ∃ y, R z.1 z.2 y then h.choose else ι
  have hval {z : Cond K Ω × ℕ} (h : ∃ y, R z.1 z.2 y) : R z.1 z.2 (val z) := by
    simp only [val, h, dite_true]
    exact h.choose_spec
  have hY : (val '' (Q ×ˢ Set.univ)).Countable := (hQc.prod Set.countable_univ).image _
  obtain ⟨y, hy, hyY⟩ : ∃ y < ι, y ∉ val '' (Q ×ˢ Set.univ) := by
    by_contra! h
    exact hι (hY.mono fun y hy ↦ h y hy)
  refine ⟨⟨t, p.u, p.ok.mono hpt⟩, ⟨hpt, .refl _⟩, .inr ⟨y, hy, fun n r hr h ↦ ?_⟩⟩
  obtain ⟨w, hw, hrw, q, hqQ, hqD, hqt, hpq, hM, -⟩ := hQ r hr.1 hr.2 n ⟨y, h⟩
  have hqr := hqt.trans hr.1
  obtain ⟨g, hg, hqg, hwg, -⟩ := hM.exists_glue (q.ok.mono hqr) hw
  let c : Cond K Ω := ⟨r.s, g, hg⟩
  have hrc : r.Ext c := ⟨.refl _, hrw.trans hwg⟩
  have hqc : q.Ext c := ⟨hqr, hqg⟩
  refine hconf ⟨c, Cond.Ext.trans ⟨hpt.trans hr.1, hr.2⟩ hrc, n, y, val (q, n), ?_,
    hR _ _ _ _ hrc h, hR _ _ _ _ hqc (hval (z := (q, n)) hqD)⟩
  rintro rfl
  exact hyY ⟨(q, n), ⟨hqQ, trivial⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.GenericSpace
