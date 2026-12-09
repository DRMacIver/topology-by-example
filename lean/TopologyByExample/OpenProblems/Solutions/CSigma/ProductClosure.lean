/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CSigma.ProductRows

/-!
# The retained set `P×` has the Scott-closed sets of `K × (0, 1]`

For the retained set `P× ⊆ X = K × (0, 1]` of `ProductRows`, this file proves the three
conditions of `IsTwoEquable` and that `P×` has no greatest element, following Chen and He
(*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint):

* `dirSupClosed_PSet` (Chen–He, Theorem 5.7): `P×` is closed under directed suprema. Chen–He pass
  to a cofinal increasing sequence (using countability of `P×`) and then to a subsequence with a
  fixed certificate; we instead restrict a directed set to the part above one of its members,
  where only finitely many certificates occur, and take a cofinal class of points with one
  certificate (`exists_cofinal_fiber`). A marker class has constant marker index, because the
  marker heights decrease while the profile values increase; a row class lies on one private row
  and has either a greatest element or the endpoint of the row as supremum.
* `lifting_PSet` (Chen–He, Proposition 5.9): directed lifting, by the rows along the row datum
  `(sup E, supp y₀, b, r)` for a member `y₀` of the directed set `E`.
* `dense_PSet` (Chen–He, Lemma 5.8): the markers are dense below every point.
* `exists_not_le_PSet` (Chen–He, Proposition 5.6): `P×` has no greatest element.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

namespace Product

/-! ### Generalities -/

/-- The image of a directed set under a monotone map is directed. -/
theorem directedOn_image {α β : Type*} [Preorder α] [Preorder β] {f : α → β} (hf : Monotone f)
    {s : Set α} (hs : DirectedOn (· ≤ ·) s) : DirectedOn (· ≤ ·) (f '' s) := by
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  obtain ⟨c, hc, hac, hbc⟩ := hs a ha b hb
  exact ⟨f c, ⟨c, hc, rfl⟩, hf hac, hf hbc⟩

/-- A dcpo provides least upper bounds of nonempty directed sets. -/
theorem exists_isLUB_of_isDcpo {D : Type} [PartialOrder D] (hD : IsDcpo D) {A : Set D}
    (hne : A.Nonempty) (hdir : DirectedOn (· ≤ ·) A) : ∃ s, IsLUB A s := by
  obtain ⟨s, hs1, hs2⟩ := hD A hne fun a ha b hb ↦ hdir a ha b hb
  exact ⟨s, hs1, fun u hu ↦ hs2 u hu⟩

/-- `X = K × (0, 1]` is a dcpo. -/
theorem isDcpo_X : IsDcpo X := by
  intro d hne hdir
  have hdir' : DirectedOn (· ≤ ·) d := fun a ha b hb ↦ hdir a ha b hb
  obtain ⟨a, ha⟩ := exists_isLUB_of_isDcpo KDcpo.isDcpo (hne.image Prod.fst)
    (directedOn_image monotone_fst hdir')
  obtain ⟨t, ht⟩ := exists_isLUB_of_isDcpo UnitIoc.isDcpo (hne.image Prod.snd)
    (directedOn_image monotone_snd hdir')
  have h : IsLUB d (a, t) := isLUB_prod.2 ⟨ha, ht⟩
  exact ⟨(a, t), h.1, fun _ hu ↦ h.2 hu⟩

/-- A finite value below a supremum in `ℕ∞` is below some member. -/
theorem exists_le_of_le_biSup {α : Type*} {s : Set α} (hs : s.Nonempty) (g : α → ℕ∞) {m : ℕ}
    (hm : (m : ℕ∞) ≤ ⨆ a ∈ s, g a) : ∃ a ∈ s, (m : ℕ∞) ≤ g a := by
  cases m with
  | zero => obtain ⟨a, ha⟩ := hs; exact ⟨a, ha, by simp⟩
  | succ k =>
    have hk : (k : ℕ∞) < ⨆ a ∈ s, g a :=
      lt_of_lt_of_le (by exact_mod_cast Nat.lt_succ_self k) hm
    obtain ⟨a, ha, hka⟩ := lt_biSup_iff.1 hk
    exact ⟨a, ha, by push_cast; exact Order.add_one_le_of_lt hka⟩

/-- The first coordinate of the supremum of a nonempty set in `X` is coordinatewise. -/
theorem fst_val_of_isLUB {C : Set X} (hC : C.Nonempty) {x : X} (hx : IsLUB C x) (i : ℕ) :
    x.1.val i = ⨆ f ∈ Prod.fst '' C, f.val i :=
  KDcpo.val_of_isLUB (hC.image _) (isLUB_prod.1 hx).1 i

/-! ### Certificates -/

open Classical in
/-- A chosen certificate of a point: a marker or row coordinate. -/
noncomputable def cert (p : X) : Bool × ℕ :=
  if h : ∃ i, MarkerAt p i then (true, h.choose)
  else if h' : ∃ k, RowAt p k then (false, h'.choose) else (true, 0)

theorem cert_mem_supp {p : X} (hp : InP p) : (cert p).2 ∈ p.1.supp := by
  unfold cert
  split_ifs with h h'
  · exact h.choose_spec.mem_supp
  · exact h'.choose_spec.mem_supp
  · rcases hp.cert with h1 | h1
    · exact absurd h1 h
    · exact absurd h1 h'

theorem markerAt_of_cert {p : X} (hp : InP p) {i : ℕ} (h : cert p = (true, i)) :
    MarkerAt p i := by
  unfold cert at h
  split_ifs at h with h1 h2
  · cases h; exact h1.choose_spec
  · cases h
  · rcases hp.cert with h3 | h3
    · exact absurd h3 h1
    · exact absurd h3 h2

theorem rowAt_of_cert {p : X} {k : ℕ} (h : cert p = (false, k)) : RowAt p k := by
  unfold cert at h
  split_ifs at h with h1 h2
  · cases h
  · cases h; exact h2.choose_spec
  · simp at h

/-! ### Closure under directed suprema -/

/-- **Chen–He, Theorem 5.7.** The retained set is closed under directed suprema in `X`. -/
theorem dirSupClosed_PSet : DirSupClosed PSet := by
  intro d hd hne hdir x hx
  obtain ⟨p0, hp0⟩ := hne
  let d0 := d ∩ Ici p0
  have hd0 : d0 ⊆ d := inter_subset_left
  have hcof : ∀ a ∈ d, ∃ c ∈ d0, a ≤ c := fun a ha ↦ by
    obtain ⟨c, hc, h0c, hac⟩ := hdir p0 hp0 a ha
    exact ⟨c, ⟨hc, h0c⟩, hac⟩
  have hdir0 : DirectedOn (· ≤ ·) d0 := DirectedOn.of_cofinal hdir hd0 hcof
  have hx0 : IsLUB d0 x := (isLUB_iff_of_cofinal hd0 hcof).2 hx
  classical
  let S : Finset (Bool × ℕ) := Finset.univ ×ˢ p0.1.supp_finite.toFinset
  have hS : ∀ p ∈ d0, cert p ∈ S := fun p hp ↦ by
    refine Finset.mem_product.2 ⟨Finset.mem_univ _, ?_⟩
    rw [Set.Finite.mem_toFinset]
    exact KDcpo.supp_anti hp.2.1 (cert_mem_supp (hd hp.1))
  obtain ⟨c, hc⟩ := exists_cofinal_fiber hdir0 ⟨p0, hp0, mem_Ici.2 le_rfl⟩ cert S hS
  let C := {p | p ∈ d0 ∧ cert p = c}
  have hCd0 : C ⊆ d0 := fun p hp ↦ hp.1
  have hcofC : ∀ a ∈ d0, ∃ b ∈ C, a ≤ b := fun a ha ↦ by
    obtain ⟨b, hb, hbc, hab⟩ := hc a ha
    exact ⟨b, ⟨hb, hbc⟩, hab⟩
  have hdirC : DirectedOn (· ≤ ·) C := DirectedOn.of_cofinal hdir0 hCd0 hcofC
  have hxC : IsLUB C x := (isLUB_iff_of_cofinal hCd0 hcofC).2 hx0
  have hInP : ∀ p ∈ C, InP p := fun p hp ↦ hd (hd0 (hCd0 hp))
  obtain ⟨p1, hp1, -⟩ := hcofC p0 ⟨hp0, mem_Ici.2 le_rfl⟩
  obtain ⟨b, k⟩ := c
  cases b with
  | true =>
    -- a marker class: the marker index is constant
    have hmk : ∀ p ∈ C, MarkerAt p k := fun p hp ↦ markerAt_of_cert (hInP p hp) hp.2
    obtain ⟨n1, hn1, hh1⟩ := hmk p1 hp1
    have hidx : ∀ p ∈ C, ∀ q ∈ C, p ≤ q → ∀ n m : ℕ, p.1.val k = n →
        p.2 = toI (βq k n) → q.1.val k = m → q.2 = toI (βq k m) → n = m := by
      intro p _ q _ hpq n m hn hpn hm hqm
      have h1 : (n : ℕ∞) ≤ m := by rw [← hn, ← hm]; exact KDcpo.le_def.1 hpq.1 k
      have h2 : toI (βq k n) ≤ toI (βq k m) := by rw [← hpn, ← hqm]; exact hpq.2
      exact le_antisymm (by exact_mod_cast h1) (le_of_β_le (toI_le_toI.1 h2))
    have hall : ∀ p ∈ C, p.1.val k = n1 ∧ p.2 = toI (βq k n1) := fun p hp ↦ by
      obtain ⟨n, hn, hpn⟩ := hmk p hp
      obtain ⟨q, hq, hpq, hp1q⟩ := hdirC p hp p1 hp1
      obtain ⟨m, hm, hqm⟩ := hmk q hq
      have e1 := hidx p hp q hq hpq n m hn hpn hm hqm
      have e2 := hidx p1 hp1 q hq hp1q n1 m hn1 hh1 hm hqm
      exact ⟨by rw [hn, e1, ← e2], by rw [hpn, e1, ← e2]⟩
    have hx1 : x.1.val k = n1 := by
      rw [fst_val_of_isLUB ⟨p1, hp1⟩ hxC k]
      refine le_antisymm (iSup₂_le ?_) ?_
      · rintro _ ⟨p, hp, rfl⟩; exact (hall p hp).1.le
      · rw [← (hall p1 hp1).1]
        exact le_iSup₂ (f := fun (f : KDcpo) (_ : f ∈ Prod.fst '' C) ↦ f.val k) p1.1
          ⟨p1, hp1, rfl⟩
    have hx2 : x.2 = toI (βq k n1) := by
      have h := (isLUB_prod.1 hxC).2
      refine le_antisymm (h.2 ?_) ?_
      · rintro _ ⟨p, hp, rfl⟩; exact (hall p hp).2.le
      · rw [← (hall p1 hp1).2]; exact h.1 ⟨p1, hp1, rfl⟩
    have : x = (x.1, toI (βq k n1)) := Prod.ext rfl hx2
    rw [this]
    exact InP.marker x.1 k n1 hx1
  | false =>
    -- a row class: one private row
    have hrw : ∀ p ∈ C, RowAt p k := fun p hp ↦ rowAt_of_cert hp.2
    obtain ⟨τ, n1, hτk, hba, hq, hp1eq⟩ := hrw p1 hp1
    have hon : ∀ p ∈ C, ∃ n, p = row τ n := fun p hp ↦ by
      obtain ⟨τ', n, hτ'k, -, -, rfl⟩ := hrw p hp
      have : τ' = τ := priv_injective (hτ'k.trans hτk.symm)
      exact ⟨n, by rw [this]⟩
    let N := {n | row τ n ∈ C}
    have hCN : C = row τ '' N := by
      ext p
      refine ⟨fun hp ↦ ?_, ?_⟩
      · obtain ⟨n, rfl⟩ := hon p hp; exact ⟨n, hp, rfl⟩
      · rintro ⟨n, hn, rfl⟩; exact hn
    have hn1N : n1 ∈ N := by
      change row τ n1 ∈ C
      rw [← hp1eq]; exact hp1
    by_cases hbdd : BddAbove N
    · have hmax : sSup N ∈ N := Nat.sSup_mem ⟨n1, hn1N⟩ hbdd
      have hgr : IsGreatest C (row τ (sSup N)) := by
        refine ⟨hmax, ?_⟩
        rw [hCN]
        rintro _ ⟨n, hn, rfl⟩
        exact row_mono τ (le_csSup hbdd hn)
      rw [hxC.unique hgr.isLUB]
      exact hInP _ hmax
    · have hunb : ∀ m, ∃ n ∈ N, m ≤ n := fun m ↦ by
        by_contra hcon
        push Not at hcon
        exact hbdd ⟨m, fun n hn ↦ (hcon n hn).le⟩
      have h := isLUB_row hba hunb
      rw [← hCN] at h
      rw [hxC.unique h]
      exact hq

/-! ### Directed lifting -/

/-- **Chen–He, Proposition 5.9.** The retained set has directed lifting. -/
theorem lifting_PSet : ∀ E : Set X, E.Nonempty → DirectedOn (· ≤ ·) E → ∀ x, IsLUB E x →
    ∀ p ∈ PSet, p ≤ x →
      ∃ B ⊆ PSet, B.Nonempty ∧ DirectedOn (· ≤ ·) B ∧ IsLUB B p ∧ ∀ b ∈ B, ∃ e ∈ E, b ≤ e := by
  intro E hne hdir x hx p hp hpx
  obtain ⟨r, hr⟩ := InP.exists_height hp
  obtain ⟨y0, hy0⟩ := hne
  let τ : Tau := ⟨x.1, y0.1.supp_finite.toFinset, p.1, r⟩
  have hba : τ.b ≤ τ.a := hpx.1
  have hpeq : (τ.b, toI τ.r) = p := Prod.ext rfl hr.symm
  have hq : InP (τ.b, toI τ.r) := by rw [hpeq]; exact hp
  refine ⟨range (row τ), ?_, ⟨_, ⟨0, rfl⟩⟩, ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩; exact InP.row τ n hba hq
  · rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
    exact ⟨row τ (max n m), ⟨_, rfl⟩, row_mono τ (le_max_left n m),
      row_mono τ (le_max_right n m)⟩
  · have h := isLUB_row hba (N := univ) fun m ↦ ⟨m, mem_univ m, le_rfl⟩
    rwa [image_univ, hpeq] at h
  · rintro _ ⟨n, rfl⟩
    -- coordinates on `H`
    have hcoord : ∀ i, ∃ e ∈ E, min (x.1.val i) n ≤ e.1.val i := fun i ↦ by
      have hle : min (x.1.val i) n ≤ ⨆ f ∈ Prod.fst '' E, f.val i := by
        rw [← fst_val_of_isLUB ⟨y0, hy0⟩ hx i]; exact min_le_left _ _
      have hfin : min (x.1.val i) n ≠ ⊤ :=
        ne_top_of_le_ne_top (ENat.natCast_ne_top n) (min_le_right _ _)
      obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 hfin
      rw [← hm] at hle ⊢
      obtain ⟨f, ⟨e, he, rfl⟩, hf⟩ := exists_le_of_le_biSup (s := Prod.fst '' E)
        ⟨y0.1, y0, hy0, rfl⟩
        (fun f : KDcpo ↦ f.val i) (m := m) hle
      exact ⟨e, he, hf⟩
    choose eI heI hle using hcoord
    -- the height
    have hheight : ∃ e ∈ E, ((rowH τ n).val : ℝ) < e.2.val := by
      have h := UnitIoc.isLUB_val ((show E.Nonempty from ⟨y0, hy0⟩).image Prod.snd)
        (isLUB_prod.1 hx).2
      have hlt : ((rowH τ n).val : ℝ) < x.2.val := by
        have h1 : ((rowH τ n).val : ℝ) < τ.r.val := by exact_mod_cast rowH_lt τ n
        have h2 : (τ.r.val : ℝ) ≤ x.2.val := by
          have := hpx.2
          rw [hr] at this
          exact this
        linarith
      obtain ⟨_, ⟨_, ⟨e, he, rfl⟩, rfl⟩, hlt', -⟩ := h.exists_between hlt
      exact ⟨e, he, hlt'⟩
    obtain ⟨e', he', he'h⟩ := hheight
    classical
    obtain ⟨u, huE, hu⟩ := DirectedOn.exists_ub_finset hdir ⟨y0, hy0⟩
      (insert y0 (insert e' (τ.H.image eI))) (by
        intro z hz
        simp only [Finset.mem_insert, Finset.mem_image] at hz
        rcases hz with rfl | rfl | ⟨i, -, rfl⟩
        · exact hy0
        · exact he'
        · exact heI i)
    refine ⟨u, huE, row_le_of (fun i hi ↦ ?_) (fun i hi ↦ ?_) ?_⟩
    · exact (hle i).trans (KDcpo.le_def.1 (hu _ (Finset.mem_insert_of_mem
      (Finset.mem_insert_of_mem (Finset.mem_image_of_mem eI hi)))).1 i)
    · have hy0i : y0.1.val i = ⊤ := by
        refine KDcpo.not_mem_supp.1 fun hmem ↦ hi ?_
        simpa [τ] using hmem
      exact top_unique ((le_of_eq hy0i.symm).trans (KDcpo.le_def.1 (hu y0 (by simp)).1 i))
    · exact he'h.le.trans (hu e' (by simp)).2

/-! ### Density -/

/-- **Chen–He, Lemma 5.8.** A Scott-closed set containing every retained point below `x`
contains `x`. -/
theorem dense_PSet : ∀ x : X, ∀ G : Set X, ScottClosed G → (∀ p ∈ PSet, p ≤ x → p ∈ G) →
    x ∈ G := by
  rintro ⟨a, t⟩ G hG hP
  -- every point `(a, c)` with `c` rational in `(0, t)` lies in `G`
  have step1 : ∀ c : Qr, (c.val : ℝ) < t.val → (a, toI c) ∈ G := by
    intro c hct
    have hc1 : c.val < 1 := by
      have : (c.val : ℝ) < 1 := lt_of_lt_of_le hct t.property.2
      exact_mod_cast this
    obtain ⟨i, hi, hθ⟩ := exists_θ_eq c.property.1 hc1 a.supp_finite.toFinset
    have hai : a.val i = ⊤ := KDcpo.not_mem_supp.1 fun h ↦ hi (by simpa using h)
    obtain ⟨N, hN⟩ := exists_β_le (i := i) (t := t.val) (by rw [hθ]; exact hct)
    have hupd_le : ∀ n, upd a i n ≤ a := fun n ↦ KDcpo.le_def.2 fun j ↦ by
      by_cases hj : j = i
      · subst hj; rw [hai]; exact le_top
      · rw [upd_ne n hj]
    have hmem : ∀ n ≥ N, (upd a i n, toI c) ∈ G := fun n hn ↦ by
      have hm : (upd a i n, toI (βq i n)) ∈ G :=
        hP _ (InP.marker _ i n (upd_self a i n)) ⟨hupd_le n, hN n hn⟩
      refine hG.1 (show ((upd a i n, toI c) : X) ≤ (upd a i n, toI (βq i n)) from
        ⟨le_rfl, toI_le_toI.2 ?_⟩) hm
      rw [← hθ]; exact (θ_lt_β i n).le
    let D := (fun n ↦ (upd a i n, toI c)) '' Ici N
    have hmono : Monotone fun n ↦ upd a i n := fun n m hnm ↦ KDcpo.le_def.2 fun j ↦ by
      by_cases hj : j = i
      · subst hj; rw [upd_self, upd_self]; exact_mod_cast hnm
      · rw [upd_ne n hj, upd_ne m hj]
    refine hG.2 (d := D) (by rintro _ ⟨n, hn, rfl⟩; exact hmem n hn)
      ⟨_, N, mem_Ici.2 le_rfl, rfl⟩ ?_ ⟨?_, ?_⟩
    · rintro _ ⟨n, hn, rfl⟩ _ ⟨m, -, rfl⟩
      refine ⟨_, ⟨max n m, mem_Ici.2 (le_max_of_le_left (mem_Ici.1 hn)), rfl⟩,
        ⟨hmono (le_max_left n m),
        le_rfl⟩, ⟨hmono (le_max_right n m), le_rfl⟩⟩
    · rintro _ ⟨n, -, rfl⟩; exact ⟨hupd_le n, le_rfl⟩
    · intro u hu
      refine ⟨KDcpo.le_def.2 fun j ↦ ?_, (hu ⟨N, mem_Ici.2 le_rfl, rfl⟩).2⟩
      by_cases hj : j = i
      · subst hj
        rw [hai]
        refine ENat.forall_natCast_le_iff_le.1 fun m _ ↦ ?_
        have h := KDcpo.le_def.1 (hu ⟨max m N, mem_Ici.2 (le_max_right m N), rfl⟩).1 j
        rw [upd_self] at h
        exact le_trans (by exact_mod_cast le_max_left m N) h
      · have h := KDcpo.le_def.1 (hu ⟨N, mem_Ici.2 le_rfl, rfl⟩).1 j
        rwa [upd_ne N hj] at h
  -- the points `(a, c)` have supremum `(a, t)`
  have hrat : ∀ s : ℝ, 0 ≤ s → s < t.val → ∃ c : Qr, s < c.val ∧ (c.val : ℝ) < t.val := by
    intro s hs hst
    obtain ⟨q, hsq, hqt⟩ := exists_rat_btwn hst
    have hq0 : 0 < q := by exact_mod_cast lt_of_le_of_lt hs hsq
    have hq1 : q ≤ 1 := by exact_mod_cast (hqt.trans_le t.property.2).le
    exact ⟨⟨q, hq0, hq1⟩, hsq, hqt⟩
  obtain ⟨c0, -, hc0⟩ := hrat 0 le_rfl t.property.1
  let D := (fun c : Qr ↦ ((a, toI c) : X)) '' {c : Qr | (c.val : ℝ) < t.val}
  refine hG.2 (d := D) (by rintro _ ⟨c, hc, rfl⟩; exact step1 c hc) ⟨_, c0, hc0, rfl⟩ ?_ ⟨?_, ?_⟩
  · rintro _ ⟨c, hc, rfl⟩ _ ⟨c', hc', rfl⟩
    rcases le_total c.val c'.val with h | h
    · exact ⟨_, ⟨c', hc', rfl⟩, ⟨le_rfl, toI_le_toI.2 h⟩, le_rfl⟩
    · exact ⟨_, ⟨c, hc, rfl⟩, le_rfl, ⟨le_rfl, toI_le_toI.2 h⟩⟩
  · rintro _ ⟨c, hc, rfl⟩; exact ⟨le_rfl, hc.le⟩
  · intro u hu
    refine ⟨(hu ⟨c0, hc0, rfl⟩).1, ?_⟩
    change t.val ≤ u.2.val
    by_contra hlt
    push Not at hlt
    obtain ⟨c, hc1, hc2⟩ := hrat u.2.val u.2.property.1.le hlt
    exact absurd (hu ⟨c, hc2, rfl⟩).2 (not_le.2 hc1)

/-! ### Conclusion -/

/-- The retained set satisfies the three conditions of Chen–He's Proposition 3.4. -/
theorem isTwoEquable_PSet : IsTwoEquable PSet :=
  ⟨dirSupClosed_PSet, lifting_PSet, dense_PSet⟩

/-- **Chen–He, Proposition 5.6.** The retained set has no greatest element. -/
theorem exists_not_le_PSet (q : PSet) : ∃ q' : PSet, ¬ q' ≤ q := by
  have hq : InP q.val := q.property
  obtain ⟨s, hs⟩ : (q.val.1.supp).Nonempty := by
    rcases hq.cert with ⟨i, hi⟩ | ⟨k, hk⟩
    · exact ⟨i, hi.mem_supp⟩
    · exact ⟨k, hk.mem_supp⟩
  obtain ⟨r, hr⟩ := Set.Infinite.exists_notMem_finset Set.infinite_univ
    q.val.1.supp_finite.toFinset
  refine ⟨⟨(zK r 0, toI (βq r 0)), InP.marker _ r 0 (zK_self r 0)⟩, fun hle ↦ ?_⟩
  have hsr : s ≠ r := fun h ↦ hr.2 (by rw [← h]; simpa using hs)
  have h := KDcpo.le_def.1 (show (zK r 0, toI (βq r 0)) ≤ q.val from hle).1 s
  rw [zK_ne hsr] at h
  exact hs (top_unique h)

/-- The greatest point of `X`. -/
noncomputable def topX : X := (KDcpo.top, ⟨1, one_pos, le_rfl⟩)

theorem le_topX (x : X) : x ≤ topX := ⟨KDcpo.le_top' x.1, x.2.property.2⟩

end Product

end TopologyByExample.OpenProblems.Solutions.CSigma
