/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductFusion

/-!
# The Prikry property

For an open family of conditions with fewer than `κ` colours, in which no condition has two
colours, every condition has a direct extension which allows only one colour. The same direct
extension can be found for fewer than `κ` families at once.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel CaptureHorizontal

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- One of fewer than `κ` colours is taken almost everywhere. -/
theorem Base.exists_colour {κ Λ U μ : ZFSet.{u}} (B : Base V κ Λ U) (hμ : μ ∈ κ)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R) (h : Ae U fun x ↦ ∃ ξ ∈ μ, R ξ x) :
    ∃ ξ ∈ μ, Ae U (R ξ) := by
  by_contra! hn
  have hd' : Definable2 V fun ξ x ↦ ¬ R ξ x := by zfdef [hd]
  obtain ⟨x, -, ⟨ξ, hξ, hr⟩, hx⟩ := B.exists_of_ae (B.and h (B.ball_mem hμ hd' fun ξ hξ ↦
    (B.em (φ := R ξ) (by
      have hξ' := trans (trans B.kmem hμ) hξ
      zfdef [hd])).resolve_left (hn ξ hξ)))
  exact hx ξ hξ hr

namespace Setup

variable {S : Setup V} {n m k F F' G A B D X p q r s t x y α i μ ξ : ZFSet.{u}}

/-- The condition `t` is the extension of `s` by one level with the point `y`. -/
structure Step (S : Setup V) (s y t : ZFSet.{u}) : Prop where
  cond : S.IsCond t
  ext : S.Ext t s
  len : ln t = insert (ln s) (ln s)
  dom : dd (fn t) = dd (fn s)
  set : lg t = ZFSet.sep (fun z ↦ ot S.T y S.l ∈ z) (lg s)
  new : ∀ α ∈ dd (fn s), (α ∈ y → vl (fn t) α (ln s) = ot S.T y α) ∧
    (α ∉ y → vl (fn t) α (ln s) = vl (fn s) α (ln s))

variable (S) in
theorem definable_step : Definable3 V S.Step := by
  have h1 := S.definable_isCond
  have h2 := S.definable_ext
  have h : Definable3 V fun s y t ↦ S.IsCond t ∧ S.Ext t s ∧ ln t = insert (ln s) (ln s) ∧
      dd (fn t) = dd (fn s) ∧ lg t = ZFSet.sep (fun z ↦ ot S.T y S.l ∈ z) (lg s) ∧
      ∀ α ∈ dd (fn s), (α ∈ y → vl (fn t) α (ln s) = ot S.T y α) ∧
        (α ∉ y → vl (fn t) α (ln s) = vl (fn s) α (ln s)) := by zfdef [h1, h2]
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨a, b, c, d, e, f⟩ ↦ ⟨a, b, c, d, e, f⟩,
    fun ⟨a, b, c, d, e, f⟩ ↦ ⟨a, b, c, d, e, f⟩⟩

theorem IsCond.exists_step (hs : S.IsCond s) (hy : y ∈ lg s) : ∃ t, S.Step s y t := by
  obtain ⟨F, A, h1, h2, h3, h4, h5⟩ := hs.valid.exists_step hy
  rw [← hs.code] at h2
  refine ⟨_, isCond_cd.2 h1, h2, by simp, by simpa using h3, by simpa using h4, fun α hα ↦ ?_⟩
  have := h5 α hα _ hs.valid.nat
  rw [fn_cd]
  exact ⟨fun h ↦ this.1 ⟨rfl, h⟩, fun h ↦ this.2 fun h' ↦ h h'.2⟩

/-- Let `q` be a direct extension of `s`. An extension of `q` is an extension of the step from
`s` given by its point at the first new level. -/
theorem Ext.exists_below (hrq : S.Ext r q) (hr : S.IsCond r) (hq : S.IsCond q)
    (hs : S.IsCond s) (hqs : Dir q s) (hl : ln s ∈ ln r) :
    ∃ y ∈ lg q, vl (fn r) S.κ (ln s) = y ∩ S.κ ∧ vl (fn r) S.l (ln s) = ot S.T y S.l ∧
      (∀ α ∈ dd (fn q), α ∈ y → vl (fn r) α (ln s) = ot S.T y α) ∧
      ∀ t, S.Step s y t → S.Ext r t := by
  have h := hrq.trans (hqs.ext hq hs) hr.len_sub
  have hsw : ln s ∈ ZFSet.omega := hs.valid.nat
  have hro : (ln r).IsOrdinal := isOrdinal_omega.mem hr.valid.nat
  obtain ⟨y, hy, h1, h2, h3⟩ := hrq.exists_point hq hl (hqs.len ▸ ZFSet.mem_irrefl _)
  obtain ⟨hqd, hqv⟩ := (hs.valid.tab.sub_iff hq.valid.tab).1 hqs.fn
  refine ⟨y, hy, h1, h2, fun α hα ↦ (h3 α hα).1, fun t ht ↦ ⟨?_, ht.dom ▸ h.dom, ?_, ?_, ?_⟩⟩
  · rw [ht.len]
    exact fun x hx ↦ (ZFSet.mem_insert_iff.1 hx).elim (fun e ↦ e ▸ hl) (hro.isTransitive _ hl ·)
  · rw [ht.set]
    exact fun z hz ↦ ZFSet.mem_sep.2 ⟨h.sub hz, h2 ▸ hr.valid.low z hz _ hl⟩
  · rw [ht.dom, ht.len]
    intro α hα i hi hh
    have key (hc : i ∈ ln s ∨ i ∉ ln r) (hc' : i ∈ ln s ∨ i ∉ ln t) :
        vl (fn r) α i = vl (fn t) α i := by
      rw [h.out α hα i hi hc, ht.ext.out α hα i hi hc']
    rcases hh with hh | hh
    · rcases ZFSet.mem_insert_iff.1 hh with rfl | hh
      · by_cases hαy : α ∈ y
        · rw [(h3 α (hqd hα)).1 hαy, (ht.new α hα).1 hαy]
        · rw [(h3 α (hqd hα)).2 hαy, (ht.new α hα).2 hαy, hqv α hα _ hsw]
      · exact key (.inl hh) (.inl hh)
    · refine key (.inr hh) (.inr fun hi' ↦ ?_)
      rw [ht.len] at hi'
      exact hh ((ZFSet.mem_insert_iff.1 hi').elim (fun e ↦ e ▸ hl) (hro.isTransitive _ hl ·))
  · rw [ht.dom, ht.len]
    intro i hi hn
    have hn1 : i ∉ ln s := fun h ↦ hn (ZFSet.mem_insert_of_mem _ h)
    have hiw := hr.len_sub hi
    obtain ⟨x, hx, h4, -, h5⟩ := h.exists_point hs hi hn1
    have hsi : ln s ∈ i := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hsw)
        (isOrdinal_omega.mem hiw) with h | h | h
      · exact h
      · exact (hn (h ▸ ZFSet.mem_insert _ _)).elim
      · exact (hn1 h).elim
    have hin := hr.valid.inc i hi _ hsi
    rw [h4, h2] at hin
    refine ⟨x, ht.set ▸ ZFSet.mem_sep.2 ⟨hx, (ZFSet.mem_inter.1 hin).1⟩,
      fun α hα ↦ ⟨(h5 α hα).1, fun h ↦ ?_⟩⟩
    rw [(h5 α hα).2 h, ht.ext.out α hα i hiw (.inr (ht.len ▸ hn))]

/-- A condition can be reduced so that it only uses points with a given property. -/
theorem IsCond.shrink (hs : S.IsCond s) {φ : ZFSet.{u} → Prop} (h : Ae S.U φ) :
    ∃ q, S.IsCond q ∧ Dir q s ∧ ln q = ln s ∧ fn q = fn s ∧ ∀ y ∈ lg q, φ y := by
  obtain ⟨B, hB, h⟩ := h
  have hv := hs.valid.reduce (S.base.normal.inter_mem _ hs.valid.large B hB)
    fun x hx ↦ (ZFSet.mem_inter.1 hx).1
  have hm {x : ZFSet.{u}} (hx : x ∈ lg (cd (ln s) (fn s) (lg s ∩ B))) : x ∈ lg s ∧ x ∈ B := by
    rwa [lg_cd, ZFSet.mem_inter] at hx
  exact ⟨_, isCond_cd.2 hv, ⟨by simp, by simp, fun x hx ↦ (hm hx).1⟩, by simp, by simp,
    fun x hx ↦ h x (hm hx).2⟩

/-- Fusion for a set which is closed under direct extensions. -/
theorem exists_decide (hXV : X ∈ V) (hX : S.DirClosed X) (hp : S.IsCond p) :
    ∃ q, S.IsCond q ∧ Dir q p ∧ ∀ r, S.IsCond r → S.Ext r q →
      (∃ s ∈ X, S.IsCond s ∧ Dir s r) → r ∈ X := by
  have hc := S.definable_isCond
  have hd := definable_dir (V := V)
  have hD : ZFSet.sep (fun p ↦ p ∈ X ∨ ¬ ∃ s ∈ X, S.IsCond s ∧ Dir s p) S.conds ∈ V :=
    sep_mem_of_definable (by zfdef [hc, hd]) S.conds_mem
  have h1 : S.DirDense (ZFSet.sep (fun p ↦ p ∈ X ∨ ¬ ∃ s ∈ X, S.IsCond s ∧ Dir s p) S.conds) := by
    intro p hp
    by_cases h : ∃ s ∈ X, S.IsCond s ∧ Dir s p
    · obtain ⟨s, hs, hsc, hsp⟩ := h
      exact ⟨s, ZFSet.mem_sep.2 ⟨mem_conds.2 hsc, .inl hs⟩, hsc, hsp⟩
    · exact ⟨p, ZFSet.mem_sep.2 ⟨mem_conds.2 hp, .inr h⟩, hp, .refl _⟩
  have h2 : S.DirClosed (ZFSet.sep (fun p ↦ p ∈ X ∨ ¬ ∃ s ∈ X, S.IsCond s ∧ Dir s p) S.conds) := by
    intro p hp q hq hqp
    obtain ⟨-, h⟩ := ZFSet.mem_sep.1 hp
    exact ZFSet.mem_sep.2 ⟨mem_conds.2 hq, h.imp (hX p · q hq hqp) fun h ⟨s, hs, hsc, hsq⟩ ↦
      h ⟨s, hs, hsc, hsq.trans hqp⟩⟩
  obtain ⟨q, hq, hqp, h⟩ := exists_fusion hD h1 h2 hp
  exact ⟨q, hq, hqp, fun r hr hrq hs ↦
    (ZFSet.mem_sep.1 (h r hr hrq)).2.resolve_right fun h ↦ h hs⟩

/-- An open family of coloured conditions, in which no condition has two colours. -/
structure Fam (S : Setup V) (D : ZFSet.{u}) : Prop where
  mem : D ∈ V
  mono : ∀ p ξ q, ZFSet.pair p ξ ∈ D → S.IsCond q → S.Ext q p → ZFSet.pair q ξ ∈ D
  single : ∀ p ξ ξ', ZFSet.pair p ξ ∈ D → ZFSet.pair p ξ' ∈ D → ξ = ξ'

/-- The colour `ξ` is dense below `p`. -/
def Den (S : Setup V) (D p ξ : ZFSet.{u}) : Prop :=
  ∀ r ∈ S.conds, S.Ext r p → ∃ t ∈ S.conds, S.Ext t r ∧ ZFSet.pair t ξ ∈ D

/-- At most the colour `ξ`, among the members of `μ`, is possible below `p`. -/
def Only (S : Setup V) (D μ p ξ : ZFSet.{u}) : Prop :=
  ∀ r ∈ S.conds, S.Ext r p → ∀ ξ' ∈ μ, ZFSet.pair r ξ' ∈ D → ξ' = ξ

variable (S) in
theorem definable_den (hD : D ∈ V) : Definable2 V (S.Den D) := by
  have h1 := S.definable_ext
  have h2 := S.conds_mem
  unfold Den
  zfdef [h1]

variable (S) in
theorem definable_only (hD : D ∈ V) : Definable3 V (S.Only D) := by
  have h1 := S.definable_ext
  have h2 := S.conds_mem
  unfold Only
  zfdef [h1]

theorem Den.mono (h : S.Den D p ξ) (hqp : S.Ext q p) : S.Den D q ξ :=
  fun r hr hrq ↦ h r hr (hrq.trans hqp (mem_conds.1 hr).len_sub)

theorem Only.mono (h : S.Only D μ p ξ) (hqp : S.Ext q p) : S.Only D μ q ξ :=
  fun r hr hrq ↦ h r hr (hrq.trans hqp (mem_conds.1 hr).len_sub)

theorem Fam.only_of_den (hD : S.Fam D) (h : S.Den D p ξ) : S.Only D μ p ξ :=
  fun r hr hrp ξ' _ hc ↦ by
    obtain ⟨t, ht, htr, hξ⟩ := h r hr hrp
    exact hD.single t _ _ (hD.mono r ξ' t hc (mem_conds.1 ht) htr) hξ

/-- **The Prikry property** for families with fewer than `κ` colours. -/
theorem Fam.prikry (hD : S.Fam D) (hμ : μ ∈ S.κ) (h0 : ∅ ∈ μ) (hp : S.IsCond p) :
    ∃ q, S.IsCond q ∧ Dir q p ∧ ∃ ξ ∈ μ, S.Only D μ q ξ := by
  have hDV := hD.mem
  have hk := S.kV
  have hμV := trans hk hμ
  have hden := S.definable_den hDV
  have hext := S.definable_ext
  have hstep := S.definable_step
  have hcV := S.conds_mem
  let N (p : ZFSet.{u}) : Prop := ∃ ξ ∈ μ, S.Den D p ξ
  have hN : Definable1 V N := by unfold N; zfdef [hden]
  have hNm {p q : ZFSet.{u}} (h : N p) (hqp : S.Ext q p) : N q := by
    obtain ⟨ξ, hξ, h⟩ := h
    exact ⟨ξ, hξ, h.mono hqp⟩
  -- the first fusion
  have hX1 : ZFSet.sep N S.conds ∈ V := sep_mem_of_definable hN hcV
  obtain ⟨q₁, hq₁, hqp₁, h₁⟩ := exists_decide hX1 (fun p hp q hq hqp ↦ by
    obtain ⟨hp, h⟩ := ZFSet.mem_sep.1 hp
    exact ZFSet.mem_sep.2 ⟨mem_conds.2 hq, hNm h (hqp.ext hq (mem_conds.1 hp))⟩) hp
  have h₁ {r s : ZFSet.{u}} (hr : S.IsCond r) (hrq : S.Ext r q₁) (hs : S.IsCond s)
      (hsr : Dir s r) (h : N s) : N r :=
    (ZFSet.mem_sep.1 (h₁ r hr hrq ⟨s, ZFSet.mem_sep.2 ⟨mem_conds.2 hs, h⟩, hs, hsr⟩)).2
  -- the second fusion
  let K (s : ZFSet.{u}) : Prop :=
    ∀ r ∈ S.conds, S.Ext r s → ln r = insert (ln s) (ln s) → ¬ N r
  have hK : Definable1 V K := by unfold K; zfdef [hN, hext]
  have hX2 : ZFSet.sep K S.conds ∈ V := sep_mem_of_definable hK hcV
  obtain ⟨q, hq, hqq, h₂⟩ := exists_decide hX2 (fun p hp q hq hqp ↦ by
    obtain ⟨hp, h⟩ := ZFSet.mem_sep.1 hp
    exact ZFSet.mem_sep.2 ⟨mem_conds.2 hq, fun r hr hrq hl ↦ h r hr
      (hrq.trans (hqp.ext hq (mem_conds.1 hp)) (mem_conds.1 hr).len_sub) (hqp.len ▸ hl)⟩) hq₁
  have hqe := hqq.ext hq hq₁
  refine ⟨q, hq, hqq.trans hqp₁, ?_⟩
  by_cases hNq : N q
  · obtain ⟨ξ, hξ, h⟩ := hNq
    exact ⟨ξ, hξ, hD.only_of_den h⟩
  -- no extension has a dense colour
  have key (j : ℕ) : ∀ r, S.IsCond r → S.Ext r q → ln r = zfNat j → ¬ N r := by
    induction j with
    | zero =>
      intro r hr hrq hl hNr
      have : ln q = ln r := by
        rw [hl]
        refine (ZFSet.eq_empty _).2 fun z hz ↦ ?_
        have := hrq.len hz
        rw [hl] at this
        exact ZFSet.notMem_empty _ this
      exact hNq (h₁ hq hqe hr (hrq.dir hr hq this.symm) hNr)
    | succ j ih =>
      intro r hr hrq hl hNr
      by_cases hlq : ln r = ln q
      · exact hNq (h₁ hq hqe hr (hrq.dir hr hq hlq) hNr)
      have hjw : zfNat.{u} j ∈ ZFSet.omega := zfNat_mem_omega j
      have hlr : ln r = insert (zfNat j) (zfNat j) := hl
      have hqj : ln q ⊆ zfNat j := by
        have ho := isOrdinal_omega.mem hq.valid.nat
        rcases ho.mem_or_subset (isOrdinal_omega.mem hjw) with h | h
        · exact (isOrdinal_omega.mem hjw).isTransitive _ h
        · rcases ZFSet.IsOrdinal.mem_trichotomous ho (isOrdinal_omega.mem hjw) with h' | h' | h'
          · exact (isOrdinal_omega.mem hjw).isTransitive _ h'
          · exact h' ▸ fun _ h ↦ h
          · refine (hlq (ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, (hrq.len ·)⟩)).elim
            rw [hlr] at hz
            exact (ZFSet.mem_insert_iff.1 hz).elim (fun e ↦ e ▸ h') (h ·)
      obtain ⟨s, hs, hrs, hsq, hsl, -⟩ := hrq.interpolate hr hq hjw hqj
        (hlr ▸ fun z hz ↦ ZFSet.mem_insert_of_mem _ hz)
      have hsq₁ := hsq.trans hqe hs.len_sub
      have hNs := ih s hs hsq hsl
      have hsV := trans hcV (mem_conds.2 hs)
      have hd1 : Definable1 V fun y ↦ ∃ t ∈ S.conds, S.Step s y t ∧ N t := by zfdef [hstep, hN]
      -- almost all steps have no dense colour
      have hae : Ae S.U fun y ↦ ¬ ∃ t ∈ S.conds, S.Step s y t ∧ N t := by
        refine (S.base.em hd1).resolve_left fun hc ↦ hNs ?_
        have hd2 : Definable2 V fun ξ y ↦ ∃ t ∈ S.conds, S.Step s y t ∧ S.Den D t ξ := by
          zfdef [hstep, hden]
        obtain ⟨ξ, hξ, hc⟩ := S.base.exists_colour hμ hd2 (S.base.mono hc
          fun y _ ⟨t, ht, hst, ξ, hξ, h⟩ ↦ ⟨ξ, hξ, t, ht, hst, h⟩)
        obtain ⟨s', hs', hss, hl', -, hy'⟩ := hs.shrink hc
        refine h₁ hs hsq₁ hs' hss ⟨ξ, hξ, ?_⟩
        have hlong {r : ZFSet.{u}} (hr : S.IsCond r) (hrs : S.Ext r s') (hl : ln s ∈ ln r) :
            ∃ t ∈ S.conds, S.Ext t r ∧ ZFSet.pair t ξ ∈ D := by
          obtain ⟨y, hy, -, -, -, hb⟩ := hrs.exists_below hr hs' hs hss hl
          obtain ⟨t, -, hst, hdt⟩ := hy' y hy
          exact hdt r (mem_conds.2 hr) (hb t hst)
        intro r hr hrs
        have hr := mem_conds.1 hr
        by_cases hl : ln s ∈ ln r
        · exact hlong hr hrs hl
        · obtain ⟨y, hy⟩ := S.base.normal.nonempty_of_mem hr.valid.large
          obtain ⟨r', hr'⟩ := hr.exists_step hy
          have hle : ln s ∈ ln r' := by
            rw [hr'.len]
            rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hs.valid.nat)
              (isOrdinal_omega.mem hr.valid.nat) with h | h | h
            · exact (hl h).elim
            · exact h ▸ ZFSet.mem_insert _ _
            · exact (ZFSet.mem_irrefl _ (hrs.len (hl' ▸ h))).elim
          obtain ⟨t, ht, htr, h⟩ := hlong hr'.cond (hr'.ext.trans hrs hr'.cond.len_sub) hle
          exact ⟨t, ht, htr.trans hr'.ext (mem_conds.1 ht).len_sub, h⟩
      obtain ⟨s', hs', hss, hl', -, hy'⟩ := hs.shrink hae
      refine (ZFSet.mem_sep.1 (h₂ s hs hsq ⟨s', ZFSet.mem_sep.2 ⟨mem_conds.2 hs', ?_⟩, hs', hss⟩)).2
        r (mem_conds.2 hr) hrs (by rw [hl, hsl]; rfl) hNr
      intro r' hr' hrs' hlr' hNr'
      have hr' := mem_conds.1 hr'
      rw [hl'] at hlr'
      obtain ⟨y, hy, -, -, -, hb⟩ := hrs'.exists_below hr' hs' hs hss
        (hlr' ▸ ZFSet.mem_insert _ _)
      obtain ⟨t, ht⟩ := hs.exists_step (hss.sub hy)
      exact hy' y hy ⟨t, mem_conds.2 ht.cond, ht, h₁ ht.cond (ht.ext.trans hsq₁ ht.cond.len_sub) hr'
        ((hb t ht).dir hr' ht.cond (hlr'.trans ht.len.symm)) hNr'⟩
  refine ⟨∅, h0, fun r hr hrq ξ hξ hc ↦ ?_⟩
  have hr' := mem_conds.1 hr
  obtain ⟨j, hj⟩ := mem_omega_iff.1 hr'.valid.nat
  exact (key j r hr' hrq hj ⟨ξ, hξ, fun t ht htr ↦ ⟨t, ht, .refl _,
    hD.mono r ξ t hc (mem_conds.1 ht) htr⟩⟩).elim

end Setup

end TopologyByExample.Forcing.ProductModel
