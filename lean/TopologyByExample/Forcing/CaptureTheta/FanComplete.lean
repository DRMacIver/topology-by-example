/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanEmbed

/-!
# Complete embeddings for `fanProdPoset`

Given a complete embedding `i : CompleteEmbedding P Q` and `P`- and `Q`-names
`U_P`, `U_Q` for ultrafilter families such that `U_Q` extends `U_P` on
`P(ω)^{M[i.preimage G_Q]}` for every `Q`-generic `G_Q`, we prove that
`(p, s, τ) ↦ (apply i.fn p, s, mapNiceName i τ)` defines a
`CompleteEmbedding` from `fanProdPoset P U_P` into `fanProdPoset Q U_Q`
(`notes/forcing/eight-models/extensions.md` lines 236–250, 281–300).

Via `CaptureTheta.RegularOpen`, this immediately yields an exact forcing
projection `HasProjection (roPoset (fanProdPoset P U_P))
(roPoset (fanProdPoset Q U_Q))` and Galois-adjoint right-padding
`roEmbedFn`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureIteration CaptureFan

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {U_P U_Q p q r s t τ σ : ZFSet.{u}}

/-! ### Helper: `mapNiceName` on `fullTreeName` -/

/-- `mapNiceName i` maps `fullTreeName P` identically to `fullTreeName Q`. -/
theorem mapNiceName_fullTreeName (i : CompleteEmbedding P Q) :
    mapNiceName i (fullTreeName P) = fullTreeName Q := by
  have hfun := isFunction_of_isFunc i.isFunc
  ext z
  rw [mapNiceName, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, t, ht, q, _, rfl, p, _, htp, hpq⟩
    obtain ⟨t', -, he⟩ := mem_check.mp htp
    have hp1 : p = P.one := (ZFSet.pair_inj.mp he).2
    subst hp1
    have hq1 : q = Q.one := (apply_eq_of_mem hfun hpq).symm.trans i.map_one
    subst hq1
    exact mem_check.mpr ⟨t, ht, rfl⟩
  · intro hz
    obtain ⟨t, ht, rfl⟩ := mem_check.mp hz
    have hgp : ZFSet.pair P.one Q.one ∈ i.fn := by
      rw [← i.map_one]
      exact pair_apply_mem hfun ((dom_eq_of_isFunc i.isFunc).symm ▸ P.one_mem_P)
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checkSeqs.mpr ⟨t, ht, rfl⟩, Q.one_mem_P⟩,
      t, ht, Q.one, Q.one_mem_P, rfl, P.one, P.one_mem_P,
      mem_check.mpr ⟨t, ht, rfl⟩, hgp⟩

/-! ### Helper: compatibility of two stems in `finSeqs ZFSet.omega` -/

/-- Two initial segments of a common finite sequence are comparable. -/
theorem subset_or_subset_of_subset {s₁ s₂ t : ZFSet.{u}}
    (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (ht : t ∈ finSeqs ZFSet.omega.{u}) (h₁ : s₁ ⊆ t) (h₂ : s₂ ⊆ t) :
    s₁ ⊆ s₂ ∨ s₂ ⊆ s₁ := by
  obtain ⟨n₁, hn₁, hf₁⟩ := mem_finSeqs.mp hs₁
  obtain ⟨n₂, hn₂, hf₂⟩ := mem_finSeqs.mp hs₂
  obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hn₁
  obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hn₂
  have hsub_nat : ∀ a b : ℕ, a ≤ b → zfNat.{u} a ⊆ zfNat b := by
    intro a b hab x hx
    obtain ⟨j, rfl⟩ := CaptureVertices.index_cases hx
    exact CaptureVertices.index_mem ⟨j.val, lt_of_lt_of_le j.isLt hab⟩
  rcases le_total k₁ k₂ with hle | hle
  · left
    intro z hz
    obtain ⟨a, ha, b, _, rfl⟩ := mem_of_isFunc hf₁.1 hz
    obtain ⟨b', hb'⟩ := hf₂.2 a (hsub_nat k₁ k₂ hle ha)
    have hft : IsFunction t := finSeqs_isFunction ht
    have hbb : b = b' :=
      (apply_eq_of_mem hft (h₁ hz)).symm.trans (apply_eq_of_mem hft (h₂ hb'.1))
    exact hbb ▸ hb'.1
  · right
    intro z hz
    obtain ⟨a, ha, b, _, rfl⟩ := mem_of_isFunc hf₂.1 hz
    obtain ⟨b', hb'⟩ := hf₁.2 a (hsub_nat k₂ k₁ hle ha)
    have hft : IsFunction t := finSeqs_isFunction ht
    have hbb : b = b' :=
      (apply_eq_of_mem hft (h₂ hz)).symm.trans (apply_eq_of_mem hft (h₁ hb'.1))
    exact hbb ▸ hb'.1
where
  mem_of_isFunc {a b f z : ZFSet.{u}} (h : f ⊆ ZFSet.prod a b) (hz : z ∈ f) :
      ∃ x ∈ a, ∃ y ∈ b, z = ZFSet.pair x y := ZFSet.mem_prod.mp (h hz)

/-! ### Helper: lifting a `P`-generic to a `Q`-generic along a complete embedding -/

/-- Helper: `ZFSet.pair a (apply f a) ∈ f` for `a ∈ A` when `f : A → B`. -/
private theorem graphOf {A B f a : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (ha : a ∈ A) :
    ZFSet.pair a (apply f a) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)

/-- Helper: for any `P`-generic `G_P`, any condition `w ∈ Q.P` compatible with `i '' G_P`,
and any ground set `D ∈ M.carrier` dense in `Q`, there is `d ∈ D` extending `w` that stays
compatible with all of `i '' G_P`. -/
private theorem exists_dense_in_quotient (i : CompleteEmbedding P Q)
    {G_P : Set ZFSet.{u}} (hGP : IsGeneric P G_P)
    {D w : ZFSet.{u}} (hDm : D ∈ M.carrier) (hDd : Q.IsDense D) (hwQ : w ∈ Q.P)
    (hw_comp : ∀ p ∈ G_P, Q.Compat w (apply i.fn p)) :
    ∃ d ∈ D, d ∈ Q.P ∧ Q.Le d w ∧ ∀ p ∈ G_P, Q.Compat d (apply i.fn p) := by
  let E := ZFSet.sep (fun a ↦
    (∃ d ∈ D, d ∈ Q.P ∧ Q.Le d w ∧
      ∀ a' ∈ P.P, P.Le a' a → Q.Compat d (apply i.fn a')) ∨
    (∀ d ∈ D, d ∈ Q.P → Q.Le d w → Q.Incompat d (apply i.fn a))) P.P
  have hEm : E ∈ M.carrier := by
    have hPm := P.P_mem; have hPlm := P.le_mem
    have hQm := Q.P_mem; have hQlm := Q.le_mem
    have him' := i.fn_mem
    have hwm : w ∈ M.carrier := trans Q.P_mem hwQ
    have hdef : Definable1 M.carrier fun a ↦
        (∃ d ∈ D, d ∈ Q.P ∧ Q.Le d w ∧ ∀ a' ∈ P.P, P.Le a' a →
          ∃ y ∈ Q.P, ZFSet.pair a' y ∈ i.fn ∧ Q.Compat d y) ∨
        (∀ d ∈ D, d ∈ Q.P → Q.Le d w →
          ∀ y ∈ Q.P, ZFSet.pair a y ∈ i.fn → ¬ Q.Compat d y) := by
      zfdef [CapturePatterns.le_def P, CapturePatterns.le_def Q, compat_def Q]
    have heq : E = ZFSet.sep (fun a ↦
        (∃ d ∈ D, d ∈ Q.P ∧ Q.Le d w ∧ ∀ a' ∈ P.P, P.Le a' a →
          ∃ y ∈ Q.P, ZFSet.pair a' y ∈ i.fn ∧ Q.Compat d y) ∨
        (∀ d ∈ D, d ∈ Q.P → Q.Le d w →
          ∀ y ∈ Q.P, ZFSet.pair a y ∈ i.fn → ¬ Q.Compat d y)) P.P := by
      ext a; simp only [E, ZFSet.mem_sep]
      refine and_congr_right fun ha ↦ or_congr ?_ ?_
      · refine exists_congr fun d ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦
          forall₂_congr fun a' ha' ↦ imp_congr_right fun _ ↦
            ⟨fun hc ↦ ⟨apply i.fn a', i.apply_mem_P ha', graphOf i.isFunc ha', hc⟩,
              fun ⟨y, _, hpr, hc⟩ ↦
                (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpr).symm ▸ hc⟩
      · refine forall₂_congr fun d _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
          ⟨fun hi y _ hpr ↦
              (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpr).symm ▸ hi,
            fun hi ↦ hi (apply i.fn a) (i.apply_mem_P ha) (graphOf i.isFunc ha)⟩
    rw [heq]; exact sep_mem_of_definable hdef P.P_mem
  have hEd : P.IsDense E := by
    intro a ha
    by_cases hc : ∃ d ∈ D, d ∈ Q.P ∧ Q.Le d w ∧ Q.Compat d (apply i.fn a)
    · obtain ⟨d, hdD, hdQ, hdw, z, hz, hzd, hza⟩ := hc
      obtain ⟨a₁, ha₁, hred₁⟩ := i.reduction z hz
      have hca : P.Compat a₁ a := by
        by_contra hi
        obtain ⟨x, hx, hxa₁, hxz⟩ := hred₁ a₁ ha₁ (P.le_refl a₁ ha₁)
        exact i.incompat a₁ ha₁ a ha hi ⟨x, hx, hxa₁, hxz.trans hza⟩
      obtain ⟨a₂, ha₂, ha₂a₁, ha₂a⟩ := hca
      exact ⟨a₂, ZFSet.mem_sep.mpr ⟨ha₂, .inl ⟨d, hdD, hdQ, hdw,
        fun a' ha' ha'a₂ ↦
          let ⟨x, hx, hxa', hxz⟩ := hred₁ a' ha' (ha'a₂.trans ha₂a₁)
          ⟨x, hx, hxz.trans hzd, hxa'⟩⟩⟩, ha₂a⟩
    · push Not at hc
      exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, .inr hc⟩, P.le_refl a ha⟩
  obtain ⟨a, haG, haE⟩ := hGP.meets_dense E hEm hEd
  rcases (ZFSet.mem_sep.mp haE).2 with ⟨d, hdD, hdQ, hdw, hvc⟩ | hno
  · refine ⟨d, hdD, hdQ, hdw, fun p' hp' ↦ ?_⟩
    obtain ⟨a', ha'G, ha'a, ha'p'⟩ := hGP.directed haG hp'
    obtain ⟨z, hz, hzd, hza'⟩ := hvc a' (hGP.subset ha'G) ha'a
    exact ⟨z, hz, hzd, hza'.trans (i.mono a' (hGP.subset ha'G) p' (hGP.subset hp') ha'p')⟩
  · obtain ⟨z, hz, hzw, hza⟩ := hw_comp a haG
    obtain ⟨d, hdD, hdz⟩ := hDd z hz
    exact (hno d hdD hdz.mem_left (hdz.trans hzw)
      ⟨d, hdz.mem_left, Q.le_refl d hdz.mem_left, hdz.trans hza⟩).elim

/-- Any condition `r ∈ Q.P` compatible with `apply i.fn '' G_P` extends to a
`Q`-generic filter `G_Q` whose pullback along `i` equals `G_P`. -/
theorem exists_generic_extending (i : CompleteEmbedding P Q)
    {G_P : Set ZFSet.{u}} (hGP : IsGeneric P G_P)
    {r : ZFSet.{u}} (hr : r ∈ Q.P) (hcomp : ∀ p ∈ G_P, Q.Compat r (apply i.fn p)) :
    ∃ G_Q : Set ZFSet.{u}, ∃ _ : IsGeneric Q G_Q,
      r ∈ G_Q ∧ G_P ⊆ i.preimage G_Q := by
  let N := M.extend P hGP
  have hsub : M.carrier ⊆ N.carrier := subset_genericExtension P hGP.one_mem
  have hQm : Q.P ∈ N.carrier := hsub Q.P_mem
  have hQlm : Q.le ∈ N.carrier := hsub Q.le_mem
  have hPm : P.P ∈ N.carrier := hsub P.P_mem
  have him : i.fn ∈ N.carrier := hsub i.fn_mem
  have hGm : genericSet P G_P ∈ N.carrier := genericSet_mem_genericExtension P hGP.toIsFilter
  let qC := ZFSet.sep (fun w ↦ ∀ p ∈ genericSet P G_P, Q.Compat w (apply i.fn p)) Q.P
  have hqC_mem : qC ∈ N.carrier := by
    have hT := TransitiveModel.trans (M := N.carrier)
    have hNe := TransitiveModel.nonempty (M := N.carrier)
    have hdef : Definable1 N.carrier fun w ↦
        ∀ p ∈ genericSet P G_P, ∃ yp ∈ Q.P, ZFSet.pair p yp ∈ i.fn ∧
          ∃ u ∈ Q.P, ZFSet.pair u w ∈ Q.le ∧ ZFSet.pair u yp ∈ Q.le := by
      zfdef [hT, hNe]
    have heq : qC = ZFSet.sep (fun w ↦
        ∀ p ∈ genericSet P G_P, ∃ yp ∈ Q.P, ZFSet.pair p yp ∈ i.fn ∧
          ∃ u ∈ Q.P, ZFSet.pair u w ∈ Q.le ∧ ZFSet.pair u yp ∈ Q.le) Q.P := by
      ext w; simp only [qC, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ forall₂_congr fun p hp ↦ ?_
      have hpP := hGP.subset ((mem_genericSet hGP.subset).mp hp)
      constructor
      · rintro ⟨u, hu, huw, hup⟩
        exact ⟨apply i.fn p, i.apply_mem_P hpP, graphOf i.isFunc hpP, u, hu, huw, hup⟩
      · rintro ⟨yp, _, hpair, u, hu, huw, hup⟩
        exact ⟨u, hu, huw, (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpair).symm ▸ hup⟩
    rw [heq]; exact sep_mem_of_definable hdef hQm
  have hr_qC : r ∈ qC := ZFSet.mem_sep.mpr
    ⟨hr, fun p hp ↦ hcomp p ((mem_genericSet hGP.subset).mp hp)⟩
  have h1_qC : Q.one ∈ qC := ZFSet.mem_sep.mpr ⟨Q.one_mem_P, fun p hp ↦
    let hpP := hGP.subset ((mem_genericSet hGP.subset).mp hp)
    ⟨apply i.fn p, i.apply_mem_P hpP, Q.le_one _ (i.apply_mem_P hpP),
      Q.le_refl _ (i.apply_mem_P hpP)⟩⟩
  let qL := ZFSet.sep (fun pr ↦ ∃ a ∈ qC, ∃ b ∈ qC, pr = ZFSet.pair a b) Q.le
  have hqL_mem : qL ∈ N.carrier := by
    have hT := TransitiveModel.trans (M := N.carrier)
    have hNe := TransitiveModel.nonempty (M := N.carrier)
    exact sep_mem_of_definable (by zfdef [hT, hNe]) hQlm
  let QP : ForcingPoset N.carrier := {
    P := qC
    le := qL
    one := Q.one
    P_mem := hqC_mem
    le_mem := hqL_mem
    one_mem := hsub Q.one_mem
    one_mem_P := h1_qC
    le_subset := fun _ h ↦ by
      obtain ⟨-, a, ha, b, hb, rfl⟩ := ZFSet.mem_sep.mp h
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    le_refl := fun a ha ↦ ZFSet.mem_sep.mpr
      ⟨Q.le_refl a (ZFSet.mem_sep.mp ha).1, a, ha, a, ha, rfl⟩
    le_trans := fun a b c h₁ h₂ ↦ by
      obtain ⟨h1, a', ha, b', hb, he1⟩ := ZFSet.mem_sep.mp h₁
      obtain ⟨h2, _, _, c', hc, he2⟩ := ZFSet.mem_sep.mp h₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
      exact ZFSet.mem_sep.mpr ⟨ForcingPoset.Le.trans h1 h2, a, ha, c, hc, rfl⟩
    le_one := fun a ha ↦ ZFSet.mem_sep.mpr
      ⟨Q.le_one a (ZFSet.mem_sep.mp ha).1, a, ha, Q.one, h1_qC, rfl⟩ }
  obtain ⟨K, hK, hrK⟩ := exists_generic N QP hr_qC
  have hK_sub : ∀ w ∈ K, w ∈ Q.P := fun w hw ↦ (ZFSet.mem_sep.mp (show w ∈ qC from hK.subset hw)).1
  have hK_le : ∀ {a b}, QP.Le a b ↔ a ∈ qC ∧ b ∈ qC ∧ Q.Le a b := by
    intro a b; rw [ForcingPoset.Le, ZFSet.mem_sep]
    exact ⟨fun ⟨hab, a', ha, b', hb, he⟩ ↦
        let ⟨h1, h2⟩ := ZFSet.pair_inj.mp he; ⟨h1 ▸ ha, h2 ▸ hb, hab⟩,
      fun ⟨ha, hb, hab⟩ ↦ ⟨hab, a, ha, b, hb, rfl⟩⟩
  have hG_sub : ∀ p ∈ G_P, apply i.fn p ∈ K := by
    intro p hpG
    have hpP := hGP.subset hpG
    have hip_qC : apply i.fn p ∈ qC := ZFSet.mem_sep.mpr ⟨i.apply_mem_P hpP, fun p' hp' ↦ by
      obtain ⟨s, hsG, hsp, hsp'⟩ := hGP.directed hpG ((mem_genericSet hGP.subset).mp hp')
      have hsP := hGP.subset hsG
      exact ⟨apply i.fn s, i.apply_mem_P hsP, i.mono s hsP p hpP hsp,
        i.mono s hsP p' (hGP.subset ((mem_genericSet hGP.subset).mp hp')) hsp'⟩⟩
    let D := ZFSet.sep (fun w ↦ Q.Le w (apply i.fn p)) qC
    have hDm : D ∈ N.carrier := by
      have hipm : apply i.fn p ∈ N.carrier := hsub (trans Q.P_mem (i.apply_mem_P hpP))
      have hT := TransitiveModel.trans (M := N.carrier)
      have hNe := TransitiveModel.nonempty (M := N.carrier)
      exact sep_mem_of_definable (by unfold ForcingPoset.Le; zfdef [hT, hNe]) hqC_mem
    have hDd : QP.IsDense D := by
      intro w hw
      have hwQ := (ZFSet.mem_sep.mp (show w ∈ qC from hw)).1
      let Dp := ZFSet.sep (fun x ↦ Q.Le x (apply i.fn p) ∨ ¬ Q.Compat x (apply i.fn p)) Q.P
      have hDpm : Dp ∈ M.carrier := by
        have hQm' := Q.P_mem; have hQlm' := Q.le_mem
        have hipm' : apply i.fn p ∈ M.carrier := trans Q.P_mem (i.apply_mem_P hpP)
        exact sep_mem_of_definable
          (by zfdef [CapturePatterns.le_def Q, compat_def Q]) Q.P_mem
      have hDpd : Q.IsDense Dp := fun x hx ↦ by
        by_cases hc : Q.Compat x (apply i.fn p)
        · obtain ⟨y, hy, hyx, hyp⟩ := hc
          exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, .inl hyp⟩, hyx⟩
        · exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, .inr hc⟩, Q.le_refl x hx⟩
      obtain ⟨d, hdDp, hdQ, hdw, hd_comp⟩ := exists_dense_in_quotient i hGP hDpm hDpd hwQ
        (fun a ha ↦ (ZFSet.mem_sep.mp (show w ∈ qC from hw)).2 a
          ((mem_genericSet hGP.subset).mpr ha))
      rcases (ZFSet.mem_sep.mp hdDp).2 with hdp | hinc
      · have hd_qC : d ∈ qC := ZFSet.mem_sep.mpr
          ⟨hdQ, fun a ha ↦ hd_comp a ((mem_genericSet hGP.subset).mp ha)⟩
        exact ⟨d, ZFSet.mem_sep.mpr ⟨hd_qC, hdp⟩, hK_le.mpr ⟨hd_qC, hw, hdw⟩⟩
      · exact (hinc (hd_comp p hpG)).elim
    obtain ⟨w, hwK, hwD⟩ := hK.meets_dense D hDm hDd
    exact hK.upward hwK hip_qC (hK_le.mpr ⟨hK.subset hwK, hip_qC, (ZFSet.mem_sep.mp hwD).2⟩)
  have hGQ : IsGeneric Q K := by
    refine ⟨⟨hK_sub, hK.one_mem, ?_, ?_⟩, fun D hDm hDd ↦ ?_⟩
    · intro a b haK hbQ hab
      have hb_qC : b ∈ qC := ZFSet.mem_sep.mpr ⟨hbQ, fun p hp ↦ by
        have ha_qC : a ∈ qC := hK.subset haK
        obtain ⟨u, hu, hua, hup⟩ := (ZFSet.mem_sep.mp ha_qC).2 p hp
        exact ⟨u, hu, hua.trans hab, hup⟩⟩
      exact hK.upward haK hb_qC (hK_le.mpr ⟨hK.subset haK, hb_qC, hab⟩)
    · intro a b haK hbK
      obtain ⟨c, hcK, hca, hcb⟩ := hK.directed haK hbK
      exact ⟨c, hcK, (hK_le.mp hca).2.2, (hK_le.mp hcb).2.2⟩
    · let D' := D ∩ qC
      have hD'm : D' ∈ N.carrier := inter_mem (hsub hDm) hqC_mem
      have hD'd : QP.IsDense D' := by
        intro w hw
        have hwQ := (ZFSet.mem_sep.mp (show w ∈ qC from hw)).1
        obtain ⟨d, hdD, hdQ, hdw, hd_comp⟩ := exists_dense_in_quotient i hGP hDm hDd hwQ
          (fun a ha ↦ (ZFSet.mem_sep.mp (show w ∈ qC from hw)).2 a
            ((mem_genericSet hGP.subset).mpr ha))
        have hd_qC : d ∈ qC := ZFSet.mem_sep.mpr
          ⟨hdQ, fun a ha ↦ hd_comp a ((mem_genericSet hGP.subset).mp ha)⟩
        exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hd_qC⟩, hK_le.mpr ⟨hd_qC, hw, hdw⟩⟩
      obtain ⟨d, hdK, hdD'⟩ := hK.meets_dense D' hD'm hD'd
      exact ⟨d, hdK, (ZFSet.mem_inter.mp hdD').1⟩
  exact ⟨K, hGQ, hrK, fun p hpG ↦ ⟨hGP.subset hpG, hG_sub p hpG⟩⟩

/-! ### Helper: `mapNiceName` preserves `fanCarrier` -/

/-- `mapNiceName i` preserves `fanCarrier` when `U_Q` extends `U_P`. -/
theorem mapNiceName_mem_fanCarrier (i : CompleteEmbedding P Q)
    {hUP : Name P U_P} {hUQ : Name Q U_Q}
    {hfQ : ∀ G, ∀ hG : IsGeneric Q G, IsFamily (M.extend Q hG).carrier (val G U_Q)}
    (hext : ∀ G, ∀ hG : IsGeneric Q G, ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn (M.extend P (i.preimage_isGeneric hG)).carrier ZFSet.omega.{u},
        A ∈ fanAt (val (i.preimage G) U_P) t ↔ A ∈ fanAt (val G U_Q) t)
    (hc : ZFSet.pair p (ZFSet.pair s τ) ∈ fanCarrier P U_P) :
    ZFSet.pair (apply i.fn p) (ZFSet.pair s (mapNiceName i τ)) ∈ fanCarrier Q U_Q := by
  obtain ⟨_, hp, _, hs, _, hτ, he, hf⟩ := mem_fanCarrier.mp hc
  obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
  have hτm := (name_of_mem_nicePool hτ).mem
  have hm := mapNiceName_mem i hτm
  refine mem_fanCarrier.mpr ⟨apply i.fn p, i.apply_mem_P hp, s, hs, mapNiceName i τ, hm, rfl,
    forced_fanCond (hUn := hUQ) (hp := i.apply_mem_P hp) (hs := hs) (hτ := hm)
      fun G hG hipG ↦ ?_⟩
  have hGp := i.preimage_isGeneric hG
  have hpGp : p ∈ i.preimage G := ⟨hp, hipG⟩
  obtain ⟨hfp, hTp, hst⟩ := fanCond_of_forced (hUn := hUP) (hs := hs) (hτ := hτ) hf hGp hpGp
  have hl := ((familySystem (hUP.value hGp) hfp).mem_poset.mp hTp).1
  have hveq : val G (mapNiceName i τ) = val (i.preimage G) τ := val_mapNiceName i hG hτ
  have hstemQ : (familySystem (hUQ.value hG) (hfQ G hG)).Stem (val G (mapNiceName i τ)) s := by
    rw [hveq]
    refine ⟨hst.1, hst.2.1, fun t htT hst' ↦ ?_⟩
    have hlab_old : CreatureQSet.lab (val (i.preimage G) τ) t ∈ fanAt (val (i.preimage G) U_P) t :=
      hst.2.2 t htT hst'
    have ht_seq : t ∈ finSeqs ZFSet.omega.{u} := hl.2.1 htT
    have hlab_pow : CreatureQSet.lab (val (i.preimage G) τ) t ∈
        powersetIn (M.extend P hGp).carrier ZFSet.omega.{u} :=
      (mem_powersetIn omega_mem).mpr
        ⟨CreatureQSet.lab_mem hl.1 (trans (finSeqs_mem_of_mem omega_mem) ht_seq),
          fun _ h ↦ (ZFSet.mem_sep.mp h).1⟩
    exact (hext G hG t ht_seq _ hlab_pow).mp hlab_old
  refine ⟨hfQ G hG, (familySystem (hUQ.value hG) (hfQ G hG)).mem_poset.mpr
    ⟨⟨hveq ▸ ((name_of_mem_nicePool hτ).value hGp |> fun _ ↦
        (name_of_mem_nicePool hm).value hG |> fun hmG ↦ by rwa [← hveq]),
      hveq ▸ hl.2.1, hveq ▸ hl.2.2.1,
      s, hstemQ.laver (hveq ▸ hl.2.1)⟩, s, hstemQ⟩, hstemQ⟩

/-! ### Helper: `fanProd_incompat` -/

/-- Helper: `coneTreeName` preserves `fanCarrier` for any node forced into `τ`. -/
theorem fanProd_cone {hUn : Name P U_P}
    {hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_P)}
    (hc : ZFSet.pair p (ZFSet.pair s τ) ∈ fanCarrier P U_P)
    (ht : t ∈ finSeqs ZFSet.omega.{u}) (hst : s ⊆ t)
    (hmem : ∀ G, IsGeneric P G → p ∈ G → t ∈ val G τ) :
    ZFSet.pair p (ZFSet.pair t (coneTreeName P τ t)) ∈ fanCarrier P U_P ∧
    (fanProdPoset P U_P hUn hfam).Le
      (ZFSet.pair p (ZFSet.pair t (coneTreeName P τ t))) (ZFSet.pair p (ZFSet.pair s τ)) := by
  obtain ⟨_, hp, _, hs, _, hτ, he, hf⟩ := mem_fanCarrier.mp hc
  obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
  have hτm := (name_of_mem_nicePool hτ).mem
  have htm : t ∈ M.carrier := trans (finSeqs_mem_of_mem omega_mem) ht
  have hcm := coneTreeName_mem (P := P) hτm htm
  have hcc : ZFSet.pair p (ZFSet.pair t (coneTreeName P τ t)) ∈ fanCarrier P U_P :=
    mem_fanCarrier.mpr ⟨p, hp, t, ht, coneTreeName P τ t, hcm, rfl,
      forced_fanCond (hUn := hUn) (hp := hp) (hs := ht) (hτ := hcm) fun G hG hpG ↦ by
        obtain ⟨hfp, hTp, hsp⟩ := fanCond_of_forced (hUn := hUn) (hs := hs) (hτ := hτ) hf hG hpG
        have htT : t ∈ val G τ := hmem G hG hpG
        obtain ⟨hle, hst'⟩ := hsp.cone hTp htT hst
        refine ⟨hfp, ?_, ?_⟩
        · rw [val_coneTreeName hG hτ htm]; exact hle.mem_left
        · rw [val_coneTreeName hG hτ htm]; exact hst'⟩
  refine ⟨hcc, fanProd_le_iff.mpr ⟨hcc, hc, p, hp, t, ht, coneTreeName P τ t, hcm,
    p, hp, s, hs, τ, hτ, rfl, rfl, P.le_refl p hp, hst,
    (forced_fanSub_iff (hq := hp) (hσ := hcm) (hτ := hτ)).mpr fun _ _ _ ↦ by
      rw [val_coneTreeName ‹_› hτ htm]; exact laverSubtree_subset _ _⟩⟩

/-! ### Main theorem: `fanProd_complete_embed` -/

/-- The internal graph of `(p, s, τ) ↦ (apply i.fn p, s, mapNiceName i τ)`. -/
def fanEmbedFn (i : CompleteEmbedding P Q) (U_P U_Q : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep
    (fun c d ↦ ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
      c = ZFSet.pair p (ZFSet.pair s τ) ∧
      d = ZFSet.pair (apply i.fn p) (ZFSet.pair s (mapNiceName i τ)))
    (fanCarrier P U_P) (fanCarrier Q U_Q)

/-- Definability of `mapNiceName i` inside `M.carrier`. -/
theorem def_mapNiceName (i : CompleteEmbedding P Q) :
    Definable2 M.carrier fun τ σ ↦ τ ∈ nicePool P ∧ σ = mapNiceName i τ := by
  have hcQm := checkSeqs_mem Q.one_mem
  have hcPm := checkSeqs_mem P.one_mem
  have hQm := Q.P_mem
  have hPm := P.P_mem
  have him := i.fn_mem
  have hnp := nicePool_mem P
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hcP := definable2_check (M := M.carrier) P.one_mem
  have hcQ := definable2_check (M := M.carrier) Q.one_mem
  have h : Definable2 M.carrier fun τ σ ↦ τ ∈ nicePool P ∧ ∀ z ∈ M.carrier,
      z ∈ σ ↔ z ∈ ZFSet.prod (checkSeqs Q.one) Q.P ∧
        ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ Q.P, ∃ xQ ∈ checkSeqs Q.one,
          xQ = check Q.one t ∧ z = ZFSet.pair xQ q ∧
          ∃ p ∈ P.P, ∃ xP ∈ checkSeqs P.one,
            xP = check P.one t ∧ ZFSet.pair xP p ∈ τ ∧ ZFSet.pair p q ∈ i.fn := by
    have hprod : ZFSet.prod (checkSeqs Q.one) Q.P ∈ M.carrier := prod_mem hcQm hQm
    zfdef [hcP, hcQ, hprod]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hτ ↦ ?_
  have hiff (z : ZFSet.{u}) :
      (z ∈ ZFSet.prod (checkSeqs Q.one) Q.P ∧
        ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ Q.P, ∃ xQ ∈ checkSeqs Q.one,
          xQ = check Q.one t ∧ z = ZFSet.pair xQ q ∧
          ∃ p ∈ P.P, ∃ xP ∈ checkSeqs P.one,
            xP = check P.one t ∧ ZFSet.pair xP p ∈ ρ 0 ∧ ZFSet.pair p q ∈ i.fn) ↔
      z ∈ mapNiceName i (ρ 0) := by
    rw [mapNiceName, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
      exists_congr fun q ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, rfl, hz, p, hp, _, _, rfl, htp, hpq⟩ ↦ ⟨hz, p, hp, htp, hpq⟩,
          fun ⟨hz, p, hp, htp, hpq⟩ ↦
            ⟨check Q.one t, mem_checkSeqs.mpr ⟨t, ht, rfl⟩, rfl, hz,
              p, hp, check P.one t, mem_checkSeqs.mpr ⟨t, ht, rfl⟩, rfl, htp, hpq⟩⟩
  constructor
  · intro hall
    exact ZFSet.ext fun z ↦ by
      by_cases hzM : z ∈ M.carrier
      · exact (hall z hzM).trans (hiff z)
      constructor
      · intro hz1; exact (hzM (TransitiveModel.trans (M := M.carrier) (hρ 1) hz1)).elim
      · intro hz2
        exact (hzM (TransitiveModel.trans (M := M.carrier)
          (prod_mem hcQm hQm) (ZFSet.mem_sep.mp hz2).1)).elim
  · intro heq z _
    rw [show ρ 1 = mapNiceName i (ρ 0) from heq]
    exact (hiff z).symm

set_option linter.longDeclaration false in
/-- Whenever `i : CompleteEmbedding P Q` and `U_Q` extends `U_P` on
`P(ω)^{M[i.preimage G_Q]}`, `(p, s, τ) ↦ (apply i.fn p, s, mapNiceName i τ)`
is a `CompleteEmbedding` from `fanProdPoset P U_P` into `fanProdPoset Q U_Q`. -/
theorem fanProd_complete_embed_spec (i : CompleteEmbedding P Q)
    {hUP : Name P U_P} {hUQ : Name Q U_Q}
    {hfP : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_P)}
    {hfQ : ∀ G, ∀ hG : IsGeneric Q G, IsFamily (M.extend Q hG).carrier (val G U_Q)}
    (hext : ∀ G, ∀ hG : IsGeneric Q G, ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn (M.extend P (i.preimage_isGeneric hG)).carrier ZFSet.omega.{u},
        A ∈ fanAt (val (i.preimage G) U_P) t ↔ A ∈ fanAt (val G U_Q) t) :
    ∃ e : CompleteEmbedding
      (fanProdPoset P U_P hUP hfP) (fanProdPoset Q U_Q hUQ hfQ),
      e.fn = fanEmbedFn i U_P U_Q := by
  let FP := fanProdPoset P U_P hUP hfP
  let FQ := fanProdPoset Q U_Q hUQ hfQ
  let fn := fanEmbedFn i U_P U_Q
  have hfn_mem : fn ∈ M.carrier := by
    have hPm := P.P_mem
    have him := i.fn_mem
    have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
    have hnpP := nicePool_mem P
    have hnpQ := nicePool_mem Q
    have hdm := def_mapNiceName i
    have hdef : Definable2 M.carrier fun c d ↦
        ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
          c = ZFSet.pair p (ZFSet.pair s τ) ∧
          ∃ q ∈ Q.P, ZFSet.pair p q ∈ i.fn ∧
          ∃ σ ∈ nicePool Q, (τ ∈ nicePool P ∧ σ = mapNiceName i τ) ∧
          d = ZFSet.pair q (ZFSet.pair s σ) := by
      have hQm := Q.P_mem
      zfdef [hdm]
    have heq : fn = ZFSet.pairSep (fun c d ↦
        ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
          c = ZFSet.pair p (ZFSet.pair s τ) ∧
          ∃ q ∈ Q.P, ZFSet.pair p q ∈ i.fn ∧
          ∃ σ ∈ nicePool Q, (τ ∈ nicePool P ∧ σ = mapNiceName i τ) ∧
          d = ZFSet.pair q (ZFSet.pair s σ)) (fanCarrier P U_P) (fanCarrier Q U_Q) := by
      ext z; simp only [fn, fanEmbedFn, ZFSet.mem_pairSep]
      refine exists_congr fun c ↦ and_congr_right fun _ ↦
        exists_congr fun d ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun p ↦ and_congr_right fun hp ↦
        exists_congr fun s ↦ and_congr_right fun _ ↦
        exists_congr fun τ ↦ and_congr_right fun hτ ↦ and_congr_right fun _ ↦ ?_
      have hgp : ZFSet.pair p (apply i.fn p) ∈ i.fn :=
        pair_apply_mem (isFunction_of_isFunc i.isFunc) ((dom_eq_of_isFunc i.isFunc).symm ▸ hp)
      have hσm : mapNiceName i τ ∈ nicePool Q :=
        mapNiceName_mem i (name_of_mem_nicePool hτ).mem
      constructor
      · intro hd
        exact ⟨apply i.fn p, i.apply_mem_P hp, hgp, mapNiceName i τ, hσm, ⟨hτ, rfl⟩, hd⟩
      · rintro ⟨q, _, hpq, σ, _, ⟨-, rfl⟩, hd⟩
        have hqe := apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpq
        exact hd.trans (by rw [hqe])
    rw [heq]
    exact pairSep_mem hdef FP.P_mem FQ.P_mem
  have hmap : ∀ {p s τ : ZFSet.{u}},
      ZFSet.pair p (ZFSet.pair s τ) ∈ fanCarrier P U_P →
      ZFSet.pair (apply i.fn p) (ZFSet.pair s (mapNiceName i τ)) ∈ fanCarrier Q U_Q :=
    fun hc ↦ mapNiceName_mem_fanCarrier (hUP := hUP) (hUQ := hUQ) (hfQ := hfQ) i hext hc
  have hfunc : ZFSet.IsFunc FP.P FQ.P fn := by
    refine ⟨Filling.pairSep_subset, fun c hc ↦ ?_⟩
    obtain ⟨p, hp, s, hs, τ, hτ, rfl, hf⟩ := mem_fanCarrier.mp hc
    refine ⟨ZFSet.pair (apply i.fn p) (ZFSet.pair s (mapNiceName i τ)),
      Filling.pair_mem_pairSep.mpr ⟨hc, hmap hc, p, hp, s, hs, τ, hτ, rfl, rfl⟩, ?_⟩
    intro d hd
    obtain ⟨-, -, p', _, s', _, τ', _, hce, hde⟩ := Filling.pair_mem_pairSep.mp hd
    obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp hce
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
    exact hde
  have happ {p s τ : ZFSet.{u}} (hc : ZFSet.pair p (ZFSet.pair s τ) ∈ FP.P) :
      apply fn (ZFSet.pair p (ZFSet.pair s τ)) =
        ZFSet.pair (apply i.fn p) (ZFSet.pair s (mapNiceName i τ)) := by
    obtain ⟨p', hp', s', hs', τ', hτ', he, _⟩ := mem_fanCarrier.mp hc
    obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
    exact apply_eq_of_mem (isFunction_of_isFunc hfunc)
      (Filling.pair_mem_pairSep.mpr ⟨hc, hmap hc, p, hp', s, hs', τ, hτ', rfl, rfl⟩)
  refine ⟨{
    fn := fn
    fn_mem := hfn_mem
    isFunc := hfunc
    map_one := by
      change apply fn (ZFSet.pair P.one (ZFSet.pair ∅ (fullTreeName P))) =
        ZFSet.pair Q.one (ZFSet.pair ∅ (fullTreeName Q))
      rw [happ FP.one_mem_P, i.map_one, mapNiceName_fullTreeName i]
    mono := by
      intro c₁ hc₁ c₂ hc₂ hle
      obtain ⟨-, -, q, hq, t, ht, σ, hσ, p, hp, s, hs, τ, hτ, rfl, rfl, hqp, hst, hfsub⟩ :=
        fanProd_le_iff.mp hle
      rw [happ hc₁, happ hc₂]
      refine fanProd_le_iff.mpr
        ⟨hmap hc₁, hmap hc₂,
          apply i.fn q, i.apply_mem_P hq, t, ht, mapNiceName i σ,
          mapNiceName_mem i (name_of_mem_nicePool hσ).mem,
          apply i.fn p, i.apply_mem_P hp, s, hs, mapNiceName i τ,
          mapNiceName_mem i (name_of_mem_nicePool hτ).mem,
          rfl, rfl, i.mono q hq p hp hqp, hst,
          (forced_fanSub_iff (hq := i.apply_mem_P hq)
            (hσ := mapNiceName_mem i (name_of_mem_nicePool hσ).mem)
            (hτ := mapNiceName_mem i (name_of_mem_nicePool hτ).mem)).mpr fun G hG hiqG ↦ ?_⟩
      rw [val_mapNiceName i hG hσ, val_mapNiceName i hG hτ]
      exact (forced_fanSub_iff (hq := hq) (hσ := hσ) (hτ := hτ)).mp hfsub
        (i.preimage G) (i.preimage_isGeneric hG) ⟨hq, hiqG⟩
    incompat := by
      intro c₁ hc₁ c₂ hc₂ hinc ⟨d, hd, hd₁, hd₂⟩
      obtain ⟨p₁, hp₁, s₁, hs₁, τ₁, hτ₁, rfl, hf₁⟩ := mem_fanCarrier.mp hc₁
      obtain ⟨p₂, hp₂, s₂, hs₂, τ₂, hτ₂, rfl, hf₂⟩ := mem_fanCarrier.mp hc₂
      rw [happ hc₁] at hd₁
      rw [happ hc₂] at hd₂
      obtain ⟨-, -, q, hq, t, ht, σ, hσ, _, _, _, _, _, _, rfl, he₁, hq₁, hs₁t, hsub₁⟩ :=
        fanProd_le_iff.mp hd₁
      obtain ⟨rfl, hr₁⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr₁
      obtain ⟨-, -, _, _, _, _, _, _, _, _, _, _, _, _, he₂', he₂, hq₂, hs₂t, hsub₂⟩ :=
        fanProd_le_iff.mp hd₂
      obtain ⟨rfl, hr₂'⟩ := ZFSet.pair_inj.mp he₂'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr₂'
      obtain ⟨rfl, hr₂⟩ := ZFSet.pair_inj.mp he₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr₂
      obtain ⟨r₀, hr₀, hred⟩ := i.reduction q hq
      have hcrp₁ : P.Compat r₀ p₁ := by
        by_contra hi
        obtain ⟨u, hu, hur₀, huq⟩ := hred r₀ hr₀ (P.le_refl r₀ hr₀)
        exact i.incompat r₀ hr₀ p₁ hp₁ hi ⟨u, hu, hur₀, huq.trans hq₁⟩
      obtain ⟨r₁, hr₁, hr₁r₀, hr₁p₁⟩ := hcrp₁
      have hcrp₂ : P.Compat r₁ p₂ := by
        by_contra hi
        obtain ⟨u, hu, hur₁, huq⟩ := hred r₁ hr₁ hr₁r₀
        exact i.incompat r₁ hr₁ p₂ hp₂ hi ⟨u, hu, hur₁, huq.trans hq₂⟩
      obtain ⟨r₂, hr₂, hr₂r₁, hr₂p₂⟩ := hcrp₂
      obtain ⟨u₀, hu₀, hur₂, hu₀q⟩ := hred r₂ hr₂ (hr₂r₁.trans hr₁r₀)
      obtain ⟨G, hG, hu₀G⟩ := exists_generic M Q hu₀
      have hqG : q ∈ G := hG.upward hu₀G hq hu₀q
      have hr₂G : r₂ ∈ i.preimage G := ⟨hr₂, hG.upward hu₀G (i.apply_mem_P hr₂) hur₂⟩
      have hGp := i.preimage_isGeneric hG
      obtain ⟨_, _, _, _, _, _, hed, hfd⟩ := mem_fanCarrier.mp hd
      obtain ⟨rfl, hrd⟩ := ZFSet.pair_inj.mp hed
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hrd
      obtain ⟨hfQ', hTσ, hstσ⟩ := fanCond_of_forced (hUn := hUQ) (hs := ht) (hτ := hσ) hfd hG hqG
      have hsubσ₁ : val G σ ⊆ val (i.preimage G) τ₁ := by
        rw [← val_mapNiceName i hG hτ₁]
        exact (forced_fanSub_iff (hq := hq) (hσ := hσ)
          (hτ := mapNiceName_mem i (name_of_mem_nicePool hτ₁).mem)).mp hsub₁ G hG hqG
      have hsubσ₂ : val G σ ⊆ val (i.preimage G) τ₂ := by
        rw [← val_mapNiceName i hG hτ₂]
        exact (forced_fanSub_iff (hq := hq) (hσ := hσ)
          (hτ := mapNiceName_mem i (name_of_mem_nicePool hτ₂).mem)).mp hsub₂ G hG hqG
      have hlσ := ((familySystem (hUQ.value hG) hfQ').mem_poset.mp hTσ).1
      have hs₁T : s₁ ∈ val (i.preimage G) τ₁ := hsubσ₁ (hlσ.prefix_mem hstσ.1 hs₁ hs₁t)
      have hs₂T : s₂ ∈ val (i.preimage G) τ₂ := hsubσ₂ (hlσ.prefix_mem hstσ.1 hs₂ hs₂t)
      have hs₁T₂ : s₁ ∈ val (i.preimage G) τ₂ := hsubσ₂ (hlσ.prefix_mem hstσ.1 hs₁ hs₁t)
      have hs₂T₁ : s₂ ∈ val (i.preimage G) τ₁ := hsubσ₁ (hlσ.prefix_mem hstσ.1 hs₂ hs₂t)
      obtain ⟨-, a₁, ha₁G, ha₁m⟩ := (mem_val_nicePool hGp hτ₁).mp hs₁T
      obtain ⟨-, a₂, ha₂G, ha₂m⟩ := (mem_val_nicePool hGp hτ₂).mp hs₂T
      obtain ⟨-, b₁, hb₁G, hb₁m⟩ := (mem_val_nicePool hGp hτ₂).mp hs₁T₂
      obtain ⟨-, b₂, hb₂G, hb₂m⟩ := (mem_val_nicePool hGp hτ₁).mp hs₂T₁
      obtain ⟨w₁, hw₁G, hw₁r, hw₁a₁⟩ := hGp.directed hr₂G ha₁G
      obtain ⟨w₂, hw₂G, hw₂w₁, hw₂a₂⟩ := hGp.directed hw₁G ha₂G
      obtain ⟨w₃, hw₃G, hw₃w₂, hw₃b₁⟩ := hGp.directed hw₂G hb₁G
      obtain ⟨w, hwG, hw₃', hwb₂⟩ := hGp.directed hw₃G hb₂G
      have hwP := hGp.subset hwG
      have hwp₁ : P.Le w p₁ :=
        ((hw₃'.trans hw₃w₂).trans (hw₂w₁.trans hw₁r)).trans (hr₂r₁.trans hr₁p₁)
      have hwp₂ : P.Le w p₂ := ((hw₃'.trans hw₃w₂).trans (hw₂w₁.trans hw₁r)).trans hr₂p₂
      have hw_tau₁_s₂ : ∀ G', IsGeneric P G' → w ∈ G' → s₂ ∈ val G' τ₁ := fun G' hG' hwG' ↦
        (mem_val_nicePool hG' hτ₁).mpr ⟨hs₂, b₂, hG'.upward hwG' (hGp.subset hb₂G) hwb₂, hb₂m⟩
      have hw_tau₂_s₁ : ∀ G', IsGeneric P G' → w ∈ G' → s₁ ∈ val G' τ₂ := fun G' hG' hwG' ↦
        (mem_val_nicePool hG' hτ₂).mpr ⟨hs₁, b₁, hG'.upward hwG' (hGp.subset hb₁G)
          (hw₃'.trans hw₃b₁), hb₁m⟩
      have hc₁w := fanProd_strengthen_fst (hUn := hUP) (hfam := hfP) hc₁ hwP hwp₁
      have hc₂w := fanProd_strengthen_fst (hUn := hUP) (hfam := hfP) hc₂ hwP hwp₂
      rcases subset_or_subset_of_subset hs₁ hs₂ ht hs₁t hs₂t with hle | hle
      · obtain ⟨hc₁', hlc₁'⟩ := fanProd_cone (hUn := hUP) (hfam := hfP) hc₁w.mem_left hs₂ hle
          hw_tau₁_s₂
        have hcomp := fanProd_compat_same_stem hwP hwP hs₂
          (coneTreeName_mem (name_of_mem_nicePool hτ₁).mem
            (trans (finSeqs_mem_of_mem omega_mem) hs₂))
          hτ₂ hc₁' hc₂w.mem_left (compat_refl P hwP)
        obtain ⟨x, hx, hx₁, hx₂⟩ := hcomp
        exact hinc ⟨x, hx, hx₁.trans (hlc₁'.trans hc₁w), hx₂.trans hc₂w⟩
      · obtain ⟨hc₂', hlc₂'⟩ := fanProd_cone (hUn := hUP) (hfam := hfP) hc₂w.mem_left hs₁ hle
          hw_tau₂_s₁
        have hcomp := fanProd_compat_same_stem hwP hwP hs₁
          hτ₁
          (coneTreeName_mem (name_of_mem_nicePool hτ₂).mem
            (trans (finSeqs_mem_of_mem omega_mem) hs₁))
          hc₁w.mem_left hc₂' (compat_refl P hwP)
        obtain ⟨x, hx, hx₁, hx₂⟩ := hcomp
        exact hinc ⟨x, hx, hx₁.trans hc₁w, hx₂.trans (hlc₂'.trans hc₂w)⟩
    reduction := by
      intro d hd
      obtain ⟨q, hq, s, hs, σ, hσ, rfl, hfq⟩ := mem_fanCarrier.mp hd
      obtain ⟨p₀, hp₀, hred⟩ := i.reduction q hq
      have hσm := (name_of_mem_nicePool hσ).mem
      let τq := ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ p ∈ P.P,
        z = ZFSet.pair (check P.one t) p ∧ P.Le p p₀ ∧
        ∃ r ∈ Q.P, Q.Le r q ∧
          (∃ r' ∈ Q.P, Q.Le r r' ∧ ZFSet.pair (check Q.one t) r' ∈ σ) ∧
          ∀ p' ∈ P.P, P.Le p' p → Q.Compat r (apply i.fn p'))
        (ZFSet.prod (checkSeqs P.one) P.P)
      have hτq_mem : τq ∈ nicePool P := by
        have hcm := checkSeqs_mem P.one_mem
        have hPm := P.P_mem
        have hPlm := P.le_mem
        have hQm := Q.P_mem
        have hQlm := Q.le_mem
        have him := i.fn_mem
        have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
        have hcP := definable2_check (M := M.carrier) P.one_mem
        have hcQ := definable2_check (M := M.carrier) Q.one_mem
        have hcQm := checkSeqs_mem Q.one_mem
        have hm : τq ∈ M.carrier := by
          have hdef : Definable1 M.carrier fun z ↦
              ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ p ∈ P.P,
              ∃ xP ∈ checkSeqs P.one, xP = check P.one t ∧ z = ZFSet.pair xP p ∧ P.Le p p₀ ∧
              ∃ r ∈ Q.P, Q.Le r q ∧
                (∃ r' ∈ Q.P, ∃ xQ ∈ checkSeqs Q.one,
                  xQ = check Q.one t ∧ Q.Le r r' ∧ ZFSet.pair xQ r' ∈ σ) ∧
                ∀ p' ∈ P.P, P.Le p' p →
                  ∃ yp ∈ Q.P, ZFSet.pair p' yp ∈ i.fn ∧ Q.Compat r yp := by
            have hq₀ : p₀ ∈ M.carrier := trans P.P_mem hp₀
            have hqm : q ∈ M.carrier := trans Q.P_mem hq
            zfdef [hcP, hcQ, CapturePatterns.le_def P, CapturePatterns.le_def Q, compat_def Q]
          have heq : τq = ZFSet.sep (fun z ↦
              ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ p ∈ P.P,
              ∃ xP ∈ checkSeqs P.one, xP = check P.one t ∧ z = ZFSet.pair xP p ∧ P.Le p p₀ ∧
              ∃ r ∈ Q.P, Q.Le r q ∧
                (∃ r' ∈ Q.P, ∃ xQ ∈ checkSeqs Q.one,
                  xQ = check Q.one t ∧ Q.Le r r' ∧ ZFSet.pair xQ r' ∈ σ) ∧
                ∀ p' ∈ P.P, P.Le p' p →
                  ∃ yp ∈ Q.P, ZFSet.pair p' yp ∈ i.fn ∧ Q.Compat r yp)
              (ZFSet.prod (checkSeqs P.one) P.P) := by
            ext z; simp only [τq, ZFSet.mem_sep]
            refine and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
              exists_congr fun p ↦ and_congr_right fun _ ↦ ?_
            constructor
            · rintro ⟨hz, hp0, r, hr, hrq, ⟨r', hr', hrr', htr'⟩, hcomp⟩
              exact ⟨check P.one t, mem_checkSeqs.mpr ⟨t, ht, rfl⟩, rfl, hz, hp0,
                r, hr, hrq,
                ⟨r', hr', check Q.one t, mem_checkSeqs.mpr ⟨t, ht, rfl⟩, rfl, hrr', htr'⟩,
                fun p' hp' hpp' ↦ ⟨apply i.fn p', i.apply_mem_P hp',
                  graphOf i.isFunc hp', hcomp p' hp' hpp'⟩⟩
            · rintro ⟨_, _, rfl, hz, hp0, r, hr, hrq, ⟨r', hr', _, _, rfl, hrr', htr'⟩, hcomp⟩
              refine ⟨hz, hp0, r, hr, hrq, ⟨r', hr', hrr', htr'⟩, fun p' hp' hpp' ↦ ?_⟩
              obtain ⟨yp, _, hpair, hc'⟩ := hcomp p' hp' hpp'
              exact (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpair).symm ▸ hc'
          rw [heq]; exact sep_mem_of_definable hdef (prod_mem hcm hPm)
        exact (mem_powersetIn (prod_mem hcm hPm)).mpr ⟨hm, ZFSet.sep_subset⟩
      -- Helper: for any `t ∈ finSeqs ω`, `t ∈ val G_P τq` iff some `r ≤ q` compatible with
      -- all of `G_P` forces `t ∈ σ`.
      have hmem_τq {G_P : Set ZFSet.{u}} (hGP : IsGeneric P G_P) (hp₀G : p₀ ∈ G_P)
          {t : ZFSet.{u}} :
          t ∈ val G_P τq ↔ t ∈ finSeqs ZFSet.omega.{u} ∧
            ∃ p ∈ G_P, ∃ r ∈ Q.P, Q.Le r q ∧
              (∃ r' ∈ Q.P, Q.Le r r' ∧ ZFSet.pair (check Q.one t) r' ∈ σ) ∧
              ∀ p' ∈ P.P, P.Le p' p → Q.Compat r (apply i.fn p') := by
        rw [mem_val_nicePool hGP hτq_mem]
        refine and_congr_right fun ht ↦ ⟨?_, ?_⟩
        · rintro ⟨p, hpG, hpair⟩
          obtain ⟨-, t', _, p', _, hpeq, _, r, hr, hrq, hfor, hcomp⟩ := ZFSet.mem_sep.mp hpair
          obtain ⟨hce, rfl⟩ := ZFSet.pair_inj.mp hpeq
          have hte : t = t' := by
            have h1 := val_check hGP.one_mem t; have h2 := val_check hGP.one_mem t'
            rw [hce] at h1; exact h1.symm.trans h2
          subst hte
          exact ⟨p, hpG, r, hr, hrq, hfor, hcomp⟩
        · rintro ⟨p, hpG, r, hr, hrq, hfor, hcomp⟩
          obtain ⟨p₁, hp₁G, hp₁p, hp₁0⟩ := hGP.directed hpG hp₀G
          refine ⟨p₁, hp₁G, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checkSeqs.mpr ⟨t, ht, rfl⟩, hGP.subset hp₁G⟩,
              t, ht, p₁, hGP.subset hp₁G, rfl, hp₁0, r, hr, hrq, hfor,
              fun p' hp' hp'p₁ ↦ hcomp p' hp' (hp'p₁.trans hp₁p)⟩⟩
      -- Density lemma: if `t ∉ val G_P τq`, some `p ∈ G_P` forbids every `r ≤ q` forcing `t ∈ σ`.
      have hnot_mem_τq {G_P : Set ZFSet.{u}} (hGP : IsGeneric P G_P) (hp₀G : p₀ ∈ G_P)
          {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u}) (hnot : t ∉ val G_P τq) :
          ∃ p ∈ G_P, ∀ r ∈ Q.P, Q.Le r q →
            (∃ r' ∈ Q.P, Q.Le r r' ∧ ZFSet.pair (check Q.one t) r' ∈ σ) →
            Q.Incompat r (apply i.fn p) := by
        let D := ZFSet.sep (fun p ↦
          (∃ r ∈ Q.P, Q.Le r q ∧
            (∃ r' ∈ Q.P, Q.Le r r' ∧ ZFSet.pair (check Q.one t) r' ∈ σ) ∧
            ∀ p' ∈ P.P, P.Le p' p → Q.Compat r (apply i.fn p')) ∨
          (∀ r ∈ Q.P, Q.Le r q →
            (∃ r' ∈ Q.P, Q.Le r r' ∧ ZFSet.pair (check Q.one t) r' ∈ σ) →
            Q.Incompat r (apply i.fn p))) P.P
        have hDm : D ∈ M.carrier := by
          have hPm := P.P_mem; have hPlm := P.le_mem
          have hQm := Q.P_mem; have hQlm := Q.le_mem
          have him := i.fn_mem
          have hqm : q ∈ M.carrier := trans Q.P_mem hq
          have hctm : check Q.one t ∈ M.carrier :=
            check_mem Q.one_mem (trans (finSeqs_mem_of_mem omega_mem) ht)
          have hdef : Definable1 M.carrier fun p ↦
              (∃ r ∈ Q.P, Q.Le r q ∧
                (∃ r' ∈ Q.P, Q.Le r r' ∧ ZFSet.pair (check Q.one t) r' ∈ σ) ∧
                ∀ p' ∈ P.P, P.Le p' p →
                  ∃ yp ∈ Q.P, ZFSet.pair p' yp ∈ i.fn ∧ Q.Compat r yp) ∨
              (∀ r ∈ Q.P, Q.Le r q →
                (∃ r' ∈ Q.P, Q.Le r r' ∧ ZFSet.pair (check Q.one t) r' ∈ σ) →
                ∀ yp ∈ Q.P, ZFSet.pair p yp ∈ i.fn → ¬ Q.Compat r yp) := by
            zfdef [CapturePatterns.le_def P, CapturePatterns.le_def Q, compat_def Q]
          have heq : D = ZFSet.sep (fun p ↦
              (∃ r ∈ Q.P, Q.Le r q ∧
                (∃ r' ∈ Q.P, Q.Le r r' ∧ ZFSet.pair (check Q.one t) r' ∈ σ) ∧
                ∀ p' ∈ P.P, P.Le p' p →
                  ∃ yp ∈ Q.P, ZFSet.pair p' yp ∈ i.fn ∧ Q.Compat r yp) ∨
              (∀ r ∈ Q.P, Q.Le r q →
                (∃ r' ∈ Q.P, Q.Le r r' ∧ ZFSet.pair (check Q.one t) r' ∈ σ) →
                ∀ yp ∈ Q.P, ZFSet.pair p yp ∈ i.fn → ¬ Q.Compat r yp)) P.P := by
            ext p; simp only [D, ZFSet.mem_sep]
            refine and_congr_right fun hp ↦ or_congr ?_ ?_
            · refine exists_congr fun r ↦ and_congr_right fun _ ↦
                and_congr_right fun _ ↦ and_congr_right fun _ ↦
                forall₂_congr fun p' hp' ↦ imp_congr_right fun _ ↦
                  ⟨fun hc ↦ ⟨apply i.fn p', i.apply_mem_P hp', graphOf i.isFunc hp', hc⟩,
                    fun ⟨yp, _, hpr, hc⟩ ↦
                      (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpr).symm ▸ hc⟩
            · refine forall₂_congr fun r _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
                ⟨fun hi yp _ hpr ↦
                    (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpr).symm ▸ hi,
                  fun hi ↦ hi (apply i.fn p) (i.apply_mem_P hp) (graphOf i.isFunc hp)⟩
          rw [heq]; exact sep_mem_of_definable hdef P.P_mem
        have hDd : P.IsDense D := by
          intro p hp
          by_cases h : ∃ r ∈ Q.P, Q.Le r q ∧
              (∃ r' ∈ Q.P, Q.Le r r' ∧ ZFSet.pair (check Q.one t) r' ∈ σ) ∧
              Q.Compat r (apply i.fn p)
          · obtain ⟨r, hr, hrq, ⟨r', hr', hrr', htr'⟩, u, hu, hur, hup⟩ := h
            obtain ⟨p₁, hp₁, hred₁⟩ := i.reduction u hu
            have hcp : P.Compat p₁ p := by
              by_contra hi
              obtain ⟨v, hv, hvp₁, hvu⟩ := hred₁ p₁ hp₁ (P.le_refl p₁ hp₁)
              exact i.incompat p₁ hp₁ p hp hi ⟨v, hv, hvp₁, hvu.trans hup⟩
            obtain ⟨p₂, hp₂, hp₂p₁, hp₂p⟩ := hcp
            refine ⟨p₂, ZFSet.mem_sep.mpr ⟨hp₂, .inl ⟨u, hu, hur.trans hrq,
              ⟨r', hr', hur.trans hrr', htr'⟩, fun p' hp' hp'p₂ ↦
                (hred₁ p' hp' (hp'p₂.trans hp₂p₁)).symm⟩⟩, hp₂p⟩
          · push Not at h
            exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr h⟩, P.le_refl p hp⟩
        obtain ⟨p, hpG, hpD⟩ := hGP.meets_dense D hDm hDd
        rcases (ZFSet.mem_sep.mp hpD).2 with hl | hr
        · exact (hnot ((hmem_τq hGP hp₀G).mpr ⟨ht, p, hpG, hl⟩)).elim
        · exact ⟨p, hpG, hr⟩
      -- Prove `(p₀, s, τq) ∈ FP.P`.
      have hcond : ZFSet.pair p₀ (ZFSet.pair s τq) ∈ FP.P := by
        refine mem_fanCarrier.mpr ⟨p₀, hp₀, s, hs, τq, hτq_mem, rfl,
          forced_fanCond (hUn := hUP) (hp := hp₀) (hs := hs) (hτ := hτq_mem)
            fun G_P hGP hp₀G ↦ ?_⟩
        have hsub_seq : val G_P τq ⊆ finSeqs ZFSet.omega.{u} := val_nicePool_sub hGP hτq_mem
        have hstem_in : s ∈ val G_P τq := by
          by_contra hnot
          obtain ⟨p, hpG, hforbid⟩ := hnot_mem_τq hGP hp₀G hs hnot
          obtain ⟨p', hp'G, hp'p, hp'0⟩ := hGP.directed hpG hp₀G
          obtain ⟨u₀, hu₀, hup', hu₀q⟩ := hred p' (hGP.subset hp'G) hp'0
          obtain ⟨G_Q, hGQ, hu₀G⟩ := exists_generic M Q hu₀
          have hqG : q ∈ G_Q := hGQ.upward hu₀G hq hu₀q
          obtain ⟨_, _, hstσ⟩ := fanCond_of_forced (hUn := hUQ) (hs := hs) (hτ := hσ) hfq hGQ hqG
          obtain ⟨_, r', hr'G, hsr'⟩ := (mem_val_nicePool hGQ hσ).mp hstσ.1
          obtain ⟨w, hwG, hwu₀, hwr'⟩ := hGQ.directed hu₀G hr'G
          have hwq : Q.Le w q := hwu₀.trans hu₀q
          have hwp : Q.Le w (apply i.fn p) :=
            (hwu₀.trans hup').trans (i.mono p' (hGP.subset hp'G) p (hGP.subset hpG) hp'p)
          exact hforbid w (hGQ.subset hwG) hwq ⟨r', hGQ.subset hr'G, hwr', hsr'⟩
            ⟨w, hGQ.subset hwG, Q.le_refl w (hGQ.subset hwG), hwp⟩
        have hstem : (familySystem (hUP.value hGP) (hfP G_P hGP)).Stem (val G_P τq) s := by
          refine ⟨hstem_in, ?_, ?_⟩
          · intro t htT
            obtain ⟨ht, _, _, r, hr, hrq, ⟨r', hr', hrr', htr'⟩, _⟩ := (hmem_τq hGP hp₀G).mp htT
            obtain ⟨G_Q, hGQ, hrG⟩ := exists_generic M Q hr
            obtain ⟨_, _, hstσ⟩ := fanCond_of_forced (hUn := hUQ) (hs := hs) (hτ := hσ)
              hfq hGQ (hGQ.upward hrG hq hrq)
            exact hstσ.2.1 t ((mem_val_nicePool hGQ hσ).mpr
              ⟨ht, r', hGQ.upward hrG hr' hrr', htr'⟩)
          · intro t htT hst
            obtain ⟨ht, p, hpG, r, hr, hrq, ⟨r', hr', hrr', htr'⟩, hcomp⟩ :=
              (hmem_τq hGP hp₀G).mp htT
            have hBm : CreatureQSet.lab (val G_P τq) t ∈
                powersetIn (M.extend P hGP).carrier ZFSet.omega.{u} :=
              (mem_powersetIn omega_mem).mpr
                ⟨CreatureQSet.lab_mem ((name_of_mem_nicePool hτq_mem).value hGP)
                  (subset_genericExtension P hGP.one_mem (trans (finSeqs_mem_of_mem omega_mem) ht)),
                  fun _ h ↦ (ZFSet.mem_sep.mp h).1⟩
            by_contra hnotB
            have hcompB := ((hfP G_P hGP t ht).ultra _ hBm).resolve_left hnotB
            have hr_comp_GP : ∀ p₁ ∈ G_P, Q.Compat r (apply i.fn p₁) := fun p₁ hp₁G ↦ by
              obtain ⟨p₂, hp₂G, hp₂p, hp₂p₁⟩ := hGP.directed hpG hp₁G
              obtain ⟨z, hz, hzr, hzp₂⟩ := hcomp p₂ (hGP.subset hp₂G) hp₂p
              exact ⟨z, hz, hzr, hzp₂.trans
                (i.mono p₂ (hGP.subset hp₂G) p₁ (hGP.subset hp₁G) hp₂p₁)⟩
            obtain ⟨G_Q, hGQ, hrG, hsubG⟩ := exists_generic_extending i hGP hr hr_comp_GP
            have hqG : q ∈ G_Q := hGQ.upward hrG hq hrq
            obtain ⟨_, _, hstσ⟩ := fanCond_of_forced (hUn := hUQ) (hs := hs) (hτ := hσ)
              hfq hGQ hqG
            have htσ : t ∈ val G_Q σ :=
              (mem_val_nicePool hGQ hσ).mpr ⟨ht, r', hGQ.upward hrG hr' hrr', htr'⟩
            have hlabQ := hstσ.2.2 t htσ hst
            have hcomp_pow : ZFSet.omega.{u} \ CreatureQSet.lab (val G_P τq) t ∈
                powersetIn (M.extend P hGP).carrier ZFSet.omega.{u} :=
              (mem_powersetIn omega_mem).mpr
                ⟨sdiff_mem (subset_genericExtension P hGP.one_mem omega_mem)
                  ((mem_powersetIn omega_mem).mp hBm).1, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩
            have hcompQ : ZFSet.omega.{u} \ CreatureQSet.lab (val G_P τq) t ∈
                fanAt (val G_Q U_Q) t := by
              have hpre : i.preimage G_Q = G_P :=
                Set.Subset.antisymm (fun a ha ↦ by
                  by_contra hna
                  have hG' := i.preimage_isGeneric hGQ
                  have hba_ex : ∃ b ∈ G_P, P.Incompat b a := by
                    let D := ZFSet.sep (fun x ↦ P.Le x a ∨ ¬ P.Compat x a) P.P
                    have hDm : D ∈ M.carrier := by
                      have hPm := P.P_mem; have hPlm := P.le_mem
                      have ham := trans P.P_mem ha.1
                      exact sep_mem_of_definable
                        (by zfdef [CapturePatterns.le_def P, compat_def P]) P.P_mem
                    have hDd : P.IsDense D := fun x hx ↦ by
                      by_cases hc : P.Compat x a
                      · obtain ⟨y, hy, hyx, hya⟩ := hc
                        exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, .inl hya⟩, hyx⟩
                      · exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, .inr hc⟩, P.le_refl x hx⟩
                    obtain ⟨b, hb, hbD⟩ := hGP.meets_dense D hDm hDd
                    rcases (ZFSet.mem_sep.mp hbD).2 with hba | hinc
                    · exact (hna (hGP.upward hb ha.1 hba)).elim
                    · exact ⟨b, hb, hinc⟩
                  obtain ⟨b, hbG, hba⟩ := hba_ex
                  obtain ⟨c, hc, hcb, hca⟩ := hG'.directed (hsubG hbG) ha
                  exact hba ⟨c, hc.1, hcb, hca⟩) hsubG
              have haux : ∀ (G₁ G₂ : Set ZFSet.{u}) (h₁ : IsGeneric P G₁) (h₂ : IsGeneric P G₂),
                  G₁ = G₂ →
                  ZFSet.omega.{u} \ CreatureQSet.lab (val G_P τq) t ∈
                    powersetIn (M.extend P h₂).carrier ZFSet.omega.{u} →
                  ZFSet.omega.{u} \ CreatureQSet.lab (val G_P τq) t ∈ fanAt (val G₂ U_P) t →
                  ZFSet.omega.{u} \ CreatureQSet.lab (val G_P τq) t ∈
                    powersetIn (M.extend P h₁).carrier ZFSet.omega.{u} ∧
                  ZFSet.omega.{u} \ CreatureQSet.lab (val G_P τq) t ∈ fanAt (val G₁ U_P) t := by
                rintro _ _ h₁ h₂ rfl hp hv; exact ⟨hp, hv⟩
              obtain ⟨hpow', hv'⟩ := haux (i.preimage G_Q) G_P (i.preimage_isGeneric hGQ) hGP
                hpre hcomp_pow hcompB
              exact (hext G_Q hGQ t ht _ hpow').mp hv'
            obtain ⟨k, -, -, hk⟩ :=
              (hfQ G_Q hGQ t ht).unbounded _ ((hfQ G_Q hGQ t ht).inter _ hlabQ _ hcompQ)
                ∅ (zfNat_mem_omega 0)
            obtain ⟨hk1, hk2⟩ := ZFSet.mem_inter.mp hk
            obtain ⟨hkω, hsnoc_σ⟩ := ZFSet.mem_sep.mp hk1
            have hnot_snoc : snoc t k ∉ val G_P τq := fun hmem ↦
              (ZFSet.mem_sdiff.mp hk2).2 (ZFSet.mem_sep.mpr ⟨hkω, hmem⟩)
            obtain ⟨pk, hpkG, hforbid⟩ :=
              hnot_mem_τq hGP hp₀G (snoc_mem_finSeqs ht hkω) hnot_snoc
            have hpkQ : apply i.fn pk ∈ G_Q := (hsubG hpkG).2
            obtain ⟨-, w', hw'G, hsnoc_w'⟩ := (mem_val_nicePool hGQ hσ).mp hsnoc_σ
            obtain ⟨w₁, hw₁G, hw₁q, hw₁w'⟩ := hGQ.directed hqG hw'G
            obtain ⟨w, hwG, hww₁, hwpk⟩ := hGQ.directed hw₁G hpkQ
            exact hforbid w (hGQ.subset hwG) (hww₁.trans hw₁q)
              ⟨w', hGQ.subset hw'G, hww₁.trans hw₁w', hsnoc_w'⟩
              ⟨w, hGQ.subset hwG, Q.le_refl w (hGQ.subset hwG), hwpk⟩
        have hpref : ∀ t ∈ val G_P τq, ∀ m ∈ dom t, restrict t m ∈ val G_P τq := by
          intro t htT m hm
          obtain ⟨ht, p, hpG, r, hr, hrq, ⟨r', hr', hrr', htr'⟩, hcomp⟩ :=
            (hmem_τq hGP hp₀G).mp htT
          have hres_seq : restrict t m ∈ finSeqs ZFSet.omega.{u} :=
            (finSeqs_omega_isLaverTree (M := M.carrier)).2.2.1 t ht m hm
          by_contra hnot
          obtain ⟨p₁, hp₁G, hforbid⟩ := hnot_mem_τq hGP hp₀G hres_seq hnot
          obtain ⟨p₂, hp₂G, hp₂p, hp₂p₁⟩ := hGP.directed hpG hp₁G
          obtain ⟨w₀, hw₀, hw₀r, hw₀p₂⟩ := hcomp p₂ (hGP.subset hp₂G) hp₂p
          obtain ⟨G_Q, hGQ, hw₀G⟩ := exists_generic M Q hw₀
          have hqG : q ∈ G_Q := hGQ.upward hw₀G hq (hw₀r.trans hrq)
          obtain ⟨hfQ', hTσ, -⟩ := fanCond_of_forced (hUn := hUQ) (hs := hs) (hτ := hσ) hfq hGQ hqG
          have hlσ := ((familySystem (hUQ.value hGQ) hfQ').mem_poset.mp hTσ).1
          have htσ : t ∈ val G_Q σ := (mem_val_nicePool hGQ hσ).mpr
            ⟨ht, r', hGQ.upward hw₀G hr' (hw₀r.trans hrr'), htr'⟩
          obtain ⟨-, w', hw'G, hres_w'⟩ := (mem_val_nicePool hGQ hσ).mp (hlσ.2.2.1 t htσ m hm)
          obtain ⟨w, hwG, hww₀, hww'⟩ := hGQ.directed hw₀G hw'G
          have hwp₁ : Q.Le w (apply i.fn p₁) :=
            (hww₀.trans hw₀p₂).trans (i.mono p₂ (hGP.subset hp₂G) p₁ (hGP.subset hp₁G) hp₂p₁)
          exact hforbid w (hGQ.subset hwG) (hww₀.trans (hw₀r.trans hrq))
            ⟨w', hGQ.subset hw'G, hww', hres_w'⟩
            ⟨w, hGQ.subset hwG, Q.le_refl w (hGQ.subset hwG), hwp₁⟩
        exact ⟨hfP G_P hGP, (familySystem (hUP.value hGP) (hfP G_P hGP)).mem_poset.mpr
          ⟨⟨(name_of_mem_nicePool hτq_mem).value hGP, hsub_seq, hpref,
            s, hstem.laver hsub_seq⟩, s, hstem⟩, hstem⟩
      -- Prove every strengthening of `(p₀, s, τq)` maps to a condition compatible with `(q, s, σ)`.
      refine ⟨ZFSet.pair p₀ (ZFSet.pair s τq), hcond, fun c' hc' hle ↦ ?_⟩
      obtain ⟨p', hp', t', ht', τ', hτ', rfl, hfc'⟩ := mem_fanCarrier.mp hc'
      obtain ⟨-, -, _, _, _, _, _, _, _, _, _, _, _, _, he₁, he₂, hp'p₀, hst', hsub⟩ :=
        fanProd_le_iff.mp hle
      obtain ⟨rfl, hr₁⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr₁
      obtain ⟨rfl, hr₂⟩ := ZFSet.pair_inj.mp he₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr₂
      obtain ⟨G_P, hGP, hp'G⟩ := exists_generic M P hp'
      have hp₀G : p₀ ∈ G_P := hGP.upward hp'G hp₀ hp'p₀
      obtain ⟨_, _, hstem'⟩ := fanCond_of_forced (hUn := hUP) (hs := ht') (hτ := hτ') hfc' hGP hp'G
      have ht'q : t' ∈ val G_P τq :=
        ((forced_fanSub_iff (hq := hp') (hσ := hτ') (hτ := hτq_mem)).mp hsub G_P hGP hp'G) hstem'.1
      obtain ⟨-, p₁, hp₁G, r, hr, hrq, ⟨r', hr', hrr', htr'⟩, hcomp⟩ :=
        (hmem_τq hGP hp₀G).mp ht'q
      obtain ⟨p'', hp''G, hp''p₁, hp''p'⟩ := hGP.directed hp₁G hp'G
      obtain ⟨w, hw, hwr, hwp''⟩ := hcomp p'' (hGP.subset hp''G) hp''p₁
      have hwp' : Q.Le w (apply i.fn p') :=
        hwp''.trans (i.mono p'' (hGP.subset hp''G) p' hp' hp''p')
      have hwq : Q.Le w q := hwr.trans hrq
      have hdw := fanProd_strengthen_fst (hUn := hUQ) (hfam := hfQ) hd hw hwq
      have hcw := fanProd_strengthen_fst (hUn := hUQ) (hfam := hfQ) (hmap hc') hw hwp'
      obtain ⟨hcone, hcone_le⟩ := fanProd_cone (hUn := hUQ) (hfam := hfQ) hdw.mem_left ht' hst'
        fun G_Q hGQ hwG ↦ (mem_val_nicePool hGQ hσ).mpr
          ⟨ht', r', hGQ.upward hwG hr' (hwr.trans hrr'), htr'⟩
      obtain ⟨x, hx, hx₁, hx₂⟩ := fanProd_compat_same_stem hw hw ht'
        (coneTreeName_mem hσm (trans (finSeqs_mem_of_mem omega_mem) ht'))
        (mapNiceName_mem i (name_of_mem_nicePool hτ').mem)
        hcone hcw.mem_left (compat_refl Q hw)
      rw [happ hc']
      exact ⟨x, hx, hx₂.trans hcw, hx₁.trans (hcone_le.trans hdw)⟩
  }, rfl⟩

set_option linter.longDeclaration false in
/-- Nonemptiness corollary of `fanProd_complete_embed_spec`. -/
theorem fanProd_complete_embed (i : CompleteEmbedding P Q)
    {hUP : Name P U_P} {hUQ : Name Q U_Q}
    {hfP : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_P)}
    {hfQ : ∀ G, ∀ hG : IsGeneric Q G, IsFamily (M.extend Q hG).carrier (val G U_Q)}
    (hext : ∀ G, ∀ hG : IsGeneric Q G, ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn (M.extend P (i.preimage_isGeneric hG)).carrier ZFSet.omega.{u},
        A ∈ fanAt (val (i.preimage G) U_P) t ↔ A ∈ fanAt (val G U_Q) t) :
    Nonempty (CompleteEmbedding
      (fanProdPoset P U_P hUP hfP) (fanProdPoset Q U_Q hUQ hfQ)) :=
  let ⟨e, _⟩ := fanProd_complete_embed_spec i hext
  ⟨e⟩

end TopologyByExample.Forcing.CaptureTheta
