/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureRank.Fan
public import TopologyByExample.Forcing.CaptureTheta.RegularOpen

/-!
# Generic branch and exact tree-membership characterization for `CaptureFan`

We prove the elementary generic-branch and antichain lemmas used by
`ReadTupleTower` at Laver-fan (`L`) steps:

1. `dense_sub_or_miss_stem`: for any condition `T₀ ∈ F.poset.P`, the set
   `{ q ∈ F.poset.P | q ⊆ T₀ ∨ ∃ u, F.Stem q u ∧ u ∉ T₀ }` is dense in
   `F.poset` (via `CaptureRank.chain` with `CaptureRank.Add`, pigeonhole on
   countable `finSeqs ω`, and `System.Stem.prune`).
2. `generic_mem_iff_branch`: given the generic branch `b ∈ omegaFunsIn W`
   extending every stem of a `F.poset`-generic filter `K`, a condition
   `T₀ ∈ F.poset.P` belongs to `K` iff `∀ m ∈ ω, restrict b m ∈ T₀`.
3. `ro_generic_mem_iff_antichain`: for any forcing poset `P`, any
   `A ∈ roCarrier P`, and any maximal antichain `D ⊆ A` of `A` in `P`,
   `A ∈ roFilter P G ↔ ∃ p ∈ D, p ∈ G`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureFan CaptureRank
open CreatureQSet (lab definable_snoc snoc_mem_model)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {F : System V} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {K : Set ZFSet.{u}}
  {T T₀ q s t u b A D : ZFSet.{u}}

/-! ### Helpers -/

/-- If `s ⊆ b` and `s ∈ finSeqs ω`, then `m ∈ dom s` implies `m ∈ dom b` and
`restrict b m = restrict s m`. -/
private theorem restrict_eq_of_sub {s b m : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u})
    (hb : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} b)
    (hsub : s ⊆ b) (hm : m ∈ dom s) :
    restrict b m = restrict s m := by
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
  have hds : dom s = n := dom_eq_of_isFunc hsf
  have hmn : m ∈ n := hds ▸ hm
  ext z; rw [mem_restrict, mem_restrict]
  constructor
  · rintro ⟨hzb, a, ha, y, rfl⟩
    have han : a ∈ n := (isOrdinal_omega.mem hn).isTransitive m hmn ha
    have hp : ZFSet.pair a (apply s a) ∈ b :=
      hsub (pair_apply_mem (isFunction_of_isFunc hsf) (hds.symm ▸ han))
    have heq : y = apply s a :=
      (apply_eq_of_mem (isFunction_of_isFunc hb) hzb).symm.trans
        (apply_eq_of_mem (isFunction_of_isFunc hb) hp)
    exact ⟨heq ▸ pair_apply_mem (isFunction_of_isFunc hsf) (hds.symm ▸ han), a, ha, y, rfl⟩
  · rintro ⟨hzs, a, ha, y, rfl⟩
    exact ⟨hsub hzs, a, ha, y, rfl⟩

omit [TransitiveModel V] in
/-- Every `IsLaverStem` inside a Laver tree `q` extends to a node whose domain
contains any given `m ∈ ω`. -/
private theorem stem_extend_len {q s m : ZFSet.{u}}
    (hq : IsLaverTree V q) (hqs : IsLaverStem q s) (hm : m ∈ ZFSet.omega.{u}) :
    ∃ u ∈ q, s ⊆ u ∧ m ∈ dom u := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  induction k with
  | zero =>
    obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp (hq.2.1 hqs.1)
    obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn
    cases n' with
    | zero =>
      obtain ⟨j, hj, -, hsn⟩ := hqs.2.2 s hqs.1 (fun _ h ↦ h) ∅ (zfNat_mem_omega 0)
      have hds : dom s = zfNat 0 := dom_eq_of_isFunc hsf
      refine ⟨snoc s j, hsn, fun x hx ↦ subset_snoc s j hx, ?_⟩
      change zfNat 0 ∈ dom (insert (ZFSet.pair (dom s) j) s)
      exact mem_dom.mpr ⟨j, hds ▸ ZFSet.mem_insert _ _⟩
    | succ n' =>
      exact ⟨s, hqs.1, fun _ h ↦ h, (dom_eq_of_isFunc hsf).symm ▸ zfNat_mem_iff.mpr (by omega)⟩
  | succ k ih =>
    obtain ⟨u, huq, hsu, hkd⟩ := ih (zfNat_mem_omega k)
    obtain ⟨n, hn, huf⟩ := mem_finSeqs.mp (hq.2.1 huq)
    obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn
    have hdu : dom u = zfNat n' := dom_eq_of_isFunc huf
    have hklt : k < n' := zfNat_mem_iff.mp (hdu ▸ hkd)
    by_cases hlt : k + 1 < n'
    · exact ⟨u, huq, hsu, hdu.symm ▸ zfNat_mem_iff.mpr hlt⟩
    · have heq : n' = k + 1 := by omega
      subst heq
      obtain ⟨j, hj, -, hsn⟩ := hqs.2.2 u huq hsu ∅ (zfNat_mem_omega 0)
      refine ⟨snoc u j, hsn, fun x hx ↦ subset_snoc u j (hsu hx), ?_⟩
      change zfNat (k + 1) ∈ dom (insert (ZFSet.pair (dom u) j) u)
      exact mem_dom.mpr ⟨j, hdu ▸ ZFSet.mem_insert _ _⟩

/-! ### Least-fixed-point density for Laver trees -/

/-- For every condition `T₀ ∈ F.poset.P`, the set of conditions `q` that either
strengthen `T₀` (`q ⊆ T₀`) or have their stem outside `T₀` is dense in
`F.poset`. -/
theorem dense_sub_or_miss_stem (F : System V) (hT₀ : T₀ ∈ F.poset.P) :
    F.poset.IsDense (ZFSet.sep (fun q ↦ q ⊆ T₀ ∨ ∃ u, F.Stem q u ∧ u ∉ T₀) F.poset.P) := by
  have hT₀m : T₀ ∈ V := (F.mem_poset.mp hT₀).1.1
  have hT₀down := (F.mem_poset.mp hT₀).1.2.2.1
  have hfm : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have h1m : aleph1In V ∈ V := aleph1In_mem
  have h0m : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  let R (s _ : ZFSet.{u}) : Prop := s ∉ T₀
  have hRdef : Definable2 V R := by unfold R; zfdef
  obtain ⟨H, hh⟩ := CaptureRank.chain hfm (singleton_mem h0m) (def_add F hRdef)
  have hmem_add : ∀ {α : ZFSet.{u}}, α ∈ aleph1In V → ∀ {s : ZFSet.{u}},
      s ∈ finSeqs ZFSet.omega.{u} →
      (ZFSet.pair s ∅ ∈ apply H α ↔
        ∃ β ∈ α, s ∉ T₀ ∨ Capture.Trace.Large (F.fan s)
          fun k ↦ ZFSet.pair (snoc s k) ∅ ∈ apply H β) := fun {α} hα {s} hs ↦
    hh.iff α hα s hs ∅ (ZFSet.mem_singleton.mpr rfl)
  -- Pigeonhole on countable `finSeqs ω` yields a stabilization stage `α₀ ∈ ω₁`.
  have hstab : ∃ α₀ ∈ aleph1In V, ∀ s ∈ finSeqs ZFSet.omega.{u},
      (s ∉ T₀ ∨ Capture.Trace.Large (F.fan s)
        fun k ↦ ZFSet.pair (snoc s k) ∅ ∈ apply H α₀) →
      ZFSet.pair s ∅ ∈ apply H α₀ := by
    by_contra hno
    push Not at hno
    have hHmem : H ∈ V := hh.mem
    have hsucc_mem : ∀ α ∈ aleph1In V, ∃ γ ∈ aleph1In V, α ∈ γ := fun α hα ↦ by
      obtain ⟨γ, hγ, h1, -⟩ := CaptureVertices.higher hα hα
      exact ⟨γ, hγ, h1⟩
    have hdef_s : Definable2 V fun α s ↦
        s ∈ finSeqs ZFSet.omega.{u} ∧
          ∃ γ ∈ aleph1In V, α ∈ γ ∧
            (∀ β ∈ γ, α ∈ β → False) ∧
            (∃ A ∈ V, ZFSet.pair γ A ∈ H ∧ ZFSet.pair s ∅ ∈ A) ∧
            (∃ B ∈ V, ZFSet.pair α B ∈ H ∧ ZFSet.pair s ∅ ∉ B) := by
      zfdef
    obtain ⟨f, hfM, hfF, hfR⟩ := exists_selector_of_definable h1m hfm hdef_s
      fun α hα ↦ by
        obtain ⟨s, hs, hadd, hsno⟩ := hno α hα
        obtain ⟨δ, hδ, hαδ⟩ := hsucc_mem α hα
        have hγ : insert α α ∈ aleph1In V := by
          have hsub : insert α α ⊆ δ := fun x hx ↦ by
            rcases ZFSet.mem_insert_iff.mp hx with rfl | hxα
            · exact hαδ
            · exact (isOrdinal_aleph1In.mem hδ).isTransitive α hαδ hxα
          rcases (ZFSet.isOrdinal_succ (isOrdinal_aleph1In.mem hα)).mem_trichotomous
            (isOrdinal_aleph1In.mem hδ) with h | h | h
          · exact isOrdinal_aleph1In.isTransitive δ hδ h
          · exact h ▸ hδ
          · exact (ZFSet.mem_irrefl _ (hsub h)).elim
        refine ⟨s, hs, hs, insert α α, hγ, ZFSet.mem_insert α α, fun β hβ hαβ ↦ ?_,
          ⟨apply H (insert α α), hh.stage hγ,
            pair_apply_mem (isFunction_of_isFunc hh.func)
              ((dom_eq_of_isFunc hh.func).symm ▸ hγ),
            (hmem_add hγ hs).mpr ⟨α, ZFSet.mem_insert α α, hadd⟩⟩,
          ⟨apply H α, hh.stage hα,
            pair_apply_mem (isFunction_of_isFunc hh.func)
              ((dom_eq_of_isFunc hh.func).symm ▸ hα), hsno⟩⟩
        rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβα
        · exact ZFSet.mem_irrefl _ hαβ
        · exact ZFSet.mem_irrefl _ ((isOrdinal_aleph1In.mem hα).isTransitive β hβα hαβ)
    have hfinj : IsInjection (aleph1In V) (finSeqs ZFSet.omega.{u}) f := by
      refine isInjection_of_apply_inj hfF fun α₁ hα₁ α₂ hα₂ heq ↦ ?_
      have hstep : ∀ {a b : ZFSet.{u}}, a ∈ aleph1In V → b ∈ aleph1In V → a ∈ b →
          apply f a = apply f b → False := by
        intro a b ha hb hab hyeq
        obtain ⟨-, γ, hγ, haγ, hmin, ⟨A, -, hgA, hin⟩, -⟩ := hfR a ha
        have hAeq : A = apply H γ := (apply_eq_of_mem (isFunction_of_isFunc hh.func) hgA).symm
        rw [hAeq] at hin
        have hle : γ ⊆ b := by
          intro x hx
          by_contra hxno
          have hbx : b ∈ x ∨ b = x := by
            rcases (isOrdinal_aleph1In.mem hb).mem_trichotomous
              ((isOrdinal_aleph1In.mem hγ).mem hx) with h | h | h
            · exact .inl h
            · exact .inr h
            · exact (hxno h).elim
          rcases hbx with hbx | rfl
          · exact hmin b ((isOrdinal_aleph1In.mem hγ).isTransitive x hx hbx) hab
          · exact hmin b hx hab
        have hmem : ZFSet.pair (apply f a) ∅ ∈ apply H b := by
          by_cases he : γ = b
          · exact he ▸ hin
          · have hlt : γ ∈ b := by
              rcases (isOrdinal_aleph1In.mem hγ).mem_trichotomous (isOrdinal_aleph1In.mem hb)
                with h | h | h
              · exact h
              · exact (he h).elim
              · exact (ZFSet.mem_irrefl _ (hle h)).elim
            exact hh.mono hb hlt hin
        obtain ⟨-, -, -, -, -, -, B, -, hbB, hbno⟩ := hfR b hb
        have hBeq : B = apply H b := (apply_eq_of_mem (isFunction_of_isFunc hh.func) hbB).symm
        exact hbno (hBeq.symm ▸ hyeq ▸ hmem)
      rcases (isOrdinal_aleph1In.mem hα₁).mem_trichotomous (isOrdinal_aleph1In.mem hα₂)
        with h12 | rfl | h21
      · exact (hstep hα₁ hα₂ h12 heq).elim
      · rfl
      · exact (hstep hα₂ hα₁ h21 heq.symm).elim
    obtain ⟨g, hgM, hgF, hginj⟩ := isCountableIn_finSeqs_omega (M := V)
    exact not_isCountableIn_aleph1In
      (hasInjectionIn_trans h1m hfm omega_mem ⟨f, hfM, hfinj⟩ ⟨g, hgM, hgF, hginj⟩)
  obtain ⟨α₀, hα₀, hclosed⟩ := hstab
  have hB₀m : apply H α₀ ∈ V := hh.stage hα₀
  have hreach : ∀ {q s : ZFSet.{u}}, q ∈ F.poset.P → F.Stem q s →
      ∀ β, β ∈ aleph1In V → ∀ t ∈ q, s ⊆ t → ZFSet.pair t ∅ ∈ apply H β →
      ∃ u ∈ q, s ⊆ u ∧ u ∉ T₀ := by
    intro q s hq hqs β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ t ht hst htB
      have hqsub := (F.mem_poset.mp hq).1.2.1
      obtain ⟨γ, hγβ, hmiss | ⟨A, hA, hall⟩⟩ := (hmem_add hβ (hqsub ht)).mp htB
      · exact ⟨t, ht, hst, hmiss⟩
      · have hlab := hqs.2.2 t ht hst
        obtain ⟨k, _, -, hk⟩ := (F.ultra t (hqsub ht)).unbounded _
          ((F.ultra t (hqsub ht)).inter _ hlab _ hA) ∅ (zfNat_mem_omega 0)
        obtain ⟨hkl, hkA⟩ := ZFSet.mem_inter.mp hk
        have hsnq : snoc t k ∈ q := (ZFSet.mem_sep.mp hkl).2
        have hss : s ⊆ snoc t k := fun x hx ↦ subset_snoc t k (hst hx)
        exact ih γ hγβ (isOrdinal_aleph1In.isTransitive β hβ hγβ) (snoc t k) hsnq hss (hall k hkA)
  intro q hq
  obtain ⟨hqlav, s, hqs⟩ := F.mem_poset.mp hq
  by_cases hsB : ZFSet.pair s ∅ ∈ apply H α₀
  · obtain ⟨u, huq, hsu, humiss⟩ := hreach hq hqs α₀ hα₀ s hqs.1 (fun _ h ↦ h) hsB
    obtain ⟨hle, hus⟩ := hqs.cone hq huq hsu
    exact ⟨laverSubtree q u,
      ZFSet.mem_sep.mpr ⟨hle.mem_left, .inr ⟨u, hus, humiss⟩⟩, hle⟩
  · have hd : Definable2 V fun t k ↦
        ZFSet.pair t ∅ ∉ apply H α₀ → ZFSet.pair (snoc t k) ∅ ∉ apply H α₀ := by
      zfdef [definable_snoc, snoc_mem_model]
    obtain ⟨q', hq'le, hq's, hq'good⟩ := hqs.prune hq hd fun t ht _ ↦ by
      have htω := hqlav.2.1 ht
      by_cases htB : ZFSet.pair t ∅ ∈ apply H α₀
      · exact ⟨ZFSet.omega.{u}, (F.ultra t htω).top, fun _ _ _ hno ↦ (hno htB).elim⟩
      · let Gset := ZFSet.sep (fun k ↦ ZFSet.pair (snoc t k) ∅ ∉ apply H α₀) ZFSet.omega.{u}
        have htm : t ∈ V := TransitiveModel.trans hqlav.1 ht
        have hGm : Gset ∈ V :=
          sep_mem_of_definable (by zfdef [definable_snoc, snoc_mem_model]) omega_mem
        rcases (F.ultra t htω).ultra Gset ((mem_powersetIn omega_mem).mpr ⟨hGm, ZFSet.sep_subset⟩)
          with hG | hG
        · exact ⟨Gset, hG, fun _ hk _ _ ↦ (ZFSet.mem_sep.mp hk).2⟩
        · exfalso
          refine htB (hclosed t htω (.inr ⟨ZFSet.omega.{u} \ Gset, hG, fun k hk ↦ ?_⟩))
          by_contra hno
          exact (ZFSet.mem_sdiff.mp hk).2 (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hk).1, hno⟩)
    have hq'sub : q' ⊆ T₀ := by
      intro t ht
      rcases hq's.2.1 t ht with hts | hst
      · have hsT₀ : s ∈ T₀ := by
          by_contra hno
          exact hsB (hclosed s (hqlav.2.1 hqs.1) (.inl hno))
        obtain ⟨ms, hms, hsf⟩ := mem_finSeqs.mp (hqlav.2.1 hqs.1)
        obtain ⟨mt, hmt, htf⟩ := mem_finSeqs.mp (hqlav.2.1 ((F.le_iff.mp hq'le).2.2 ht))
        have hdsub : dom t ⊆ dom s := fun a ha ↦ by
          obtain ⟨y, hy⟩ := mem_dom.mp ha; exact mem_dom.mpr ⟨y, hts hy⟩
        have hmt_le : mt ⊆ ms := by
          rwa [dom_eq_of_isFunc htf, dom_eq_of_isFunc hsf] at hdsub
        have htri := (isOrdinal_omega.mem hmt).mem_trichotomous (isOrdinal_omega.mem hms)
        rcases htri with hlt | rfl | hgt
        · have hmdom : mt ∈ dom s := (dom_eq_of_isFunc hsf).symm ▸ hlt
          have hres : restrict s mt = t := by
            ext z; rw [mem_restrict]
            constructor
            · rintro ⟨hzs, a, ha, y, rfl⟩
              have hap : y = apply t a :=
                (apply_eq_of_mem (isFunction_of_isFunc hsf) hzs).symm.trans
                  (apply_eq_of_mem (isFunction_of_isFunc hsf)
                    (hts (pair_apply_mem (isFunction_of_isFunc htf)
                      ((dom_eq_of_isFunc htf).symm ▸ ha))))
              exact hap ▸ pair_apply_mem (isFunction_of_isFunc htf)
                ((dom_eq_of_isFunc htf).symm ▸ ha)
            · intro hz
              obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
              exact ⟨hts hz, a, ha, b, rfl⟩
          exact hres ▸ hT₀down s hsT₀ mt hmdom
        · have heq : t = s := ZFSet.ext fun z ↦ ⟨fun hz ↦ hts hz, fun hz ↦ by
            obtain ⟨a, ha, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
            have hp := pair_apply_mem (isFunction_of_isFunc htf)
              ((dom_eq_of_isFunc htf).symm ▸ ha)
            have he := (apply_eq_of_mem (isFunction_of_isFunc hsf) hz).symm.trans
              (apply_eq_of_mem (isFunction_of_isFunc hsf) (hts hp))
            exact he.symm ▸ hp⟩
          exact heq ▸ hsT₀
        · exact (ZFSet.mem_irrefl _ (hmt_le hgt)).elim
      · have htno : ZFSet.pair t ∅ ∉ apply H α₀ :=
          hq's.induct hq'le.mem_left hsB
            (fun v hv hvs hno k hk hvk ↦ hq'good v hv hvs k hk hvk hno) ht hst
        by_contra hno
        exact htno (hclosed t (hqlav.2.1 ((F.le_iff.mp hq'le).2.2 ht)) (.inl hno))
    exact ⟨q', ZFSet.mem_sep.mpr ⟨hq'le.mem_left, .inl hq'sub⟩, hq'le⟩

/-- In any `F.poset`-generic filter `K` with generic branch `b`, a condition
`T₀ ∈ F.poset.P` belongs to `K` iff every finite initial segment of `b` lies
in `T₀`. -/
theorem generic_mem_iff_branch (F : System V) (hK : IsGeneric F.poset K)
    (hb : ∀ T ∈ K, ∀ s, F.Stem T s → s ⊆ b)
    (hb_func : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} b)
    (hT₀ : T₀ ∈ F.poset.P) :
    T₀ ∈ K ↔ ∀ m ∈ ZFSet.omega.{u}, restrict b m ∈ T₀ := by
  have hT₀lav := (F.mem_poset.mp hT₀).1
  have hT₀m : T₀ ∈ V := hT₀lav.1
  constructor
  · intro hT₀K m hm
    have hmm : m ∈ V := TransitiveModel.trans omega_mem hm
    have hd : F.poset.IsDense (ZFSet.sep (fun q ↦ ∃ s, F.Stem q s ∧ m ∈ dom s) F.poset.P) := by
      intro q hq
      obtain ⟨hqlav, s, hqs⟩ := F.mem_poset.mp hq
      by_cases hm' : m ∈ dom s
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, s, hqs, hm'⟩, F.poset.le_refl q hq⟩
      · obtain ⟨u, huq, hsu, hmdom⟩ := stem_extend_len hqlav (hqs.laver hqlav.2.1) hm
        obtain ⟨hle, hus⟩ := hqs.cone hq huq hsu
        exact ⟨laverSubtree q u, ZFSet.mem_sep.mpr ⟨hle.mem_left, u, hus, hmdom⟩, hle⟩
    have hdef_d : Definable1 V fun q ↦ ∃ s, F.Stem q s ∧ m ∈ dom s := by
      have h : Definable1 V fun q ↦ ∃ s ∈ V, F.Stem q s ∧ m ∈ dom s := by
        zfdef [F.definable_stem, def_dom]
      exact h.of_iff fun ρ hρ ↦ exists_congr fun s ↦ by
        exact ⟨fun ⟨_, h1, h2⟩ ↦ ⟨h1, h2⟩, fun ⟨h1, h2⟩ ↦
          ⟨TransitiveModel.trans (hρ 0) h1.1, h1, h2⟩⟩
    have hdm : ZFSet.sep (fun q ↦ ∃ s, F.Stem q s ∧ m ∈ dom s) F.poset.P ∈ V :=
      sep_mem_of_definable hdef_d F.poset.P_mem
    obtain ⟨q₀, hq₀K, hq₀D⟩ := hK.meets_dense _ hdm hd
    obtain ⟨q, hqK, hqq₀, hqT₀⟩ := hK.directed hq₀K hT₀K
    obtain ⟨-, s₀, hqs₀, hm₀⟩ := ZFSet.mem_sep.mp hq₀D
    obtain ⟨hqlav, s, hqs⟩ := F.mem_poset.mp (hK.subset hqK)
    have hss₀ : s₀ ⊆ s := hqs.mono hqq₀ hqs₀
    have hms : m ∈ dom s := by
      obtain ⟨y, hy⟩ := mem_dom.mp hm₀; exact mem_dom.mpr ⟨y, hss₀ hy⟩
    have hres : restrict b m = restrict s m :=
      restrict_eq_of_sub (hqlav.2.1 hqs.1) hb_func (hb q hqK s hqs) hms
    rw [hres]
    exact hT₀lav.2.2.1 s ((F.le_iff.mp hqT₀).2.2 hqs.1) m hms
  · intro hall
    have hdef_d : Definable1 V fun q ↦ q ⊆ T₀ ∨ ∃ u, F.Stem q u ∧ u ∉ T₀ := by
      have h : Definable1 V fun q ↦ q ⊆ T₀ ∨ ∃ u ∈ V, F.Stem q u ∧ u ∉ T₀ := by
        zfdef [F.definable_stem]
      exact h.of_iff fun ρ hρ ↦ or_congr_right (exists_congr fun u ↦
        ⟨fun ⟨_, h1, h2⟩ ↦ ⟨h1, h2⟩, fun ⟨h1, h2⟩ ↦
          ⟨TransitiveModel.trans (hρ 0) h1.1, h1, h2⟩⟩)
    have hdm : ZFSet.sep (fun q ↦ q ⊆ T₀ ∨ ∃ u, F.Stem q u ∧ u ∉ T₀) F.poset.P ∈ V :=
      sep_mem_of_definable hdef_d F.poset.P_mem
    obtain ⟨q, hqK, hqD⟩ := hK.meets_dense _ hdm (dense_sub_or_miss_stem F hT₀)
    rcases (ZFSet.mem_sep.mp hqD).2 with hsub | ⟨u, hus, humiss⟩
    · exact hK.upward hqK hT₀ (F.le_iff.mpr ⟨hK.subset hqK, hT₀, hsub⟩)
    · exfalso
      have hqlav := (F.mem_poset.mp (hK.subset hqK)).1
      obtain ⟨m, hm, huf⟩ := mem_finSeqs.mp (hqlav.2.1 hus.1)
      have heq : restrict b m = u := by
        ext z; rw [mem_restrict]
        constructor
        · rintro ⟨hzb, a, ha, y, rfl⟩
          have he := apply_eq_of_mem (isFunction_of_isFunc hb_func) hzb
          have hp := pair_apply_mem (isFunction_of_isFunc huf)
            ((dom_eq_of_isFunc huf).symm ▸ ha)
          have hbe := apply_eq_of_mem (isFunction_of_isFunc hb_func) (hb q hqK u hus hp)
          rw [← he, hbe]; exact hp
        · intro hz
          obtain ⟨a, ha, c, _, rfl⟩ := ZFSet.mem_prod.mp (huf.1 hz)
          exact ⟨hb q hqK u hus hz, a, ha, c, rfl⟩
      exact humiss (heq ▸ hall m hm)

/-- For any forcing poset `P`, any `A ∈ roCarrier P`, and any maximal antichain
`D ⊆ A` of `A` in `P`, `A` lies in `roFilter P G` iff `G` meets `D`. -/
theorem ro_generic_mem_iff_antichain (P : ForcingPoset M.carrier)
    (hG : IsGeneric P G) {A D : ZFSet.{u}}
    (hA : A ∈ roCarrier P) (hDm : D ∈ M.carrier) (hDsub : D ⊆ A)
    (hDmax : ∀ q ∈ A, ∃ d ∈ D, P.Compat q d) :
    A ∈ roFilter P G ↔ ∃ d ∈ D, d ∈ G := by
  have hAsub := (mem_roCarrier.mp hA).2.1
  constructor
  · rintro ⟨-, p, hpG, hpA⟩
    have hPm := P.P_mem; have hlm := P.le_mem
    have hdef : Definable1 M.carrier fun r ↦
        (∃ d ∈ D, P.Le r d) ∨ ¬ P.Compat r p := by
      have hpm := TransitiveModel.trans P.P_mem (hG.subset hpG)
      zfdef [CapturePatterns.le_def P, compat_def P]
    have hd : P.IsDense (ZFSet.sep (fun r ↦
        (∃ d ∈ D, P.Le r d) ∨ ¬ P.Compat r p) P.P) := by
      intro r hr
      by_cases hc : P.Compat r p
      · obtain ⟨w, hw, hwr, hwp⟩ := hc
        have hwA : w ∈ A := (mem_roCarrier.mp hA).2.2.2.down hpA hw hwp
        obtain ⟨d, hdD, w', hw', hw'w, hw'd⟩ := hDmax w hwA
        exact ⟨w', ZFSet.mem_sep.mpr ⟨hw', .inl ⟨d, hdD, hw'd⟩⟩, hw'w.trans hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
    obtain ⟨r, hrG, hrE⟩ := hG.meets_dense _ (sep_mem_of_definable hdef P.P_mem) hd
    rcases (ZFSet.mem_sep.mp hrE).2 with ⟨d, hdD, hrd⟩ | hinc
    · exact ⟨d, hdD, hG.upward hrG (hAsub (hDsub hdD)) hrd⟩
    · exfalso
      obtain ⟨w, hwG, hwr, hwp⟩ := hG.directed hrG hpG
      exact hinc ⟨w, hG.subset hwG, hwr, hwp⟩
  · rintro ⟨d, hdD, hdG⟩
    exact ⟨hA, d, hdG, hDsub hdD⟩

end TopologyByExample.Forcing.CaptureTheta
