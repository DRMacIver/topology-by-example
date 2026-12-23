/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanComplete
public import TopologyByExample.Forcing.CaptureTheta.FanTower

/-!
# Generic-filter decomposition for `roPoset` and `fanProdPoset`

We prove the two-step generic decomposition lemmas connecting `roPoset`,
`fanProdPoset`, and `CaptureFan.familySystem`:

1. `roPreFilter_generic`: every `roPoset P`-generic filter `H` yields a
   `P`-generic filter `G := roPreFilter P H` with `roFilter P G = H` and
   identical extension `M[G] = M[H]` (dual to `ro_generic_of`).
2. `fanSnd`, `fanProd_snd_generic`, `fanProd_extension`: every
   `fanProdPoset P U_name`-generic filter `H` splits into a `P`-generic
   `G := fanFst P H` and a `familySystem (val G U_name)`-generic
   `K := fanSnd G H` over `M[G]` with `M[H] = M[G][K]`.
3. `fanProd_fst_preimage`: for `e.fn = fanEmbedFn i U_P U_Q`,
   `fanFst P (e.preimage G_Q) = i.preimage (fanFst Q G_Q)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureIteration CaptureFan

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {U_name U_P U_Q p q s t τ σ : ZFSet.{u}}

/-! ### Helpers -/

private theorem ne_empty_exists_mem {x : ZFSet.{u}} (hne : x ≠ ∅) : ∃ y, y ∈ x := by
  by_contra h
  push Not at h
  exact hne (ZFSet.ext fun y ↦
    ⟨fun hy ↦ (h y hy).elim, fun hy ↦ (ZFSet.notMem_empty y hy).elim⟩)

private theorem roCone_mono' (P : ForcingPoset M.carrier) {a b : ZFSet.{u}} (hle : P.Le a b) :
    (roPoset P).Le (roCone P a) (roCone P b) := by
  refine roPoset_le.mpr ⟨roCone_mem_ro hle.mem_left, roCone_mem_ro hle.mem_right, ?_⟩
  intro x hx
  refine mem_roClose.mpr ⟨roClose_sub hx, fun x' hx' hx'x ↦ ?_⟩
  obtain ⟨y, hy, r, hr, hrx', hry⟩ := (mem_roClose.mp hx).2 x' hx' hx'x
  rw [ZFSet.mem_singleton] at hy
  exact ⟨b, ZFSet.mem_singleton.mpr rfl, r, hr, hrx', (hy ▸ hry).trans hle⟩

private theorem def_eq_roCone (P : ForcingPoset M.carrier) :
    Definable2 M.carrier fun r A ↦ A = roCone P r := by
  have hPm := P.P_mem; have hlm := P.le_mem
  have h : Definable2 M.carrier fun r A ↦ ∀ x ∈ M.carrier,
      x ∈ A ↔ x ∈ P.P ∧ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' r := by
    zfdef [CapturePatterns.le_def P, compat_def P]
  refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun x ↦ ?_, fun he x _ ↦ ?_⟩
  · by_cases hx : x ∈ M.carrier
    · refine (hall x hx).trans ?_
      unfold roCone; rw [mem_roClose]
      exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
        ⟨fun hc ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, hc⟩,
          fun ⟨y, hy, hc⟩ ↦ (ZFSet.mem_singleton.mp hy) ▸ hc⟩
    · exact ⟨fun h1 ↦ (hx (trans (hρ 1) h1)).elim,
        fun h1 ↦ (hx (trans P.P_mem (roClose_sub h1))).elim⟩
  · rw [show ρ 1 = roCone P (ρ 0) from he, roCone, mem_roClose]
    exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
      ⟨fun ⟨y, hy, hc⟩ ↦ (ZFSet.mem_singleton.mp hy) ▸ hc,
        fun hc ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, hc⟩⟩

/-! ### Dual generic decomposition for `roPoset` -/

/-- For any `roPoset P`-generic filter `H`, `roPreFilter P H` is `P`-generic,
satisfies `roFilter P (roPreFilter P H) = H`, and gives the exact same
extension `M[roPreFilter P H] = M[H]`. -/
theorem roPreFilter_generic (hH : IsGeneric (roPoset P) H) :
    ∃ hG : IsGeneric P (roPreFilter P H),
      roFilter P (roPreFilter P H) = H ∧
      (M.extend P hG).carrier = (M.extend (roPoset P) hH).carrier := by
  have hG : IsGeneric P (roPreFilter P H) := by
    refine ⟨⟨fun _ h ↦ h.1, ⟨P.one_mem_P, ?_⟩, ?_, ?_⟩, fun D hDm hDd ↦ ?_⟩
    · have htop : roCone P P.one = P.P := ZFSet.ext fun x ↦ by
        rw [roCone, mem_roClose]
        exact ⟨And.left, fun hx ↦ ⟨hx, fun x' hx' _ ↦
          ⟨P.one, ZFSet.mem_singleton.mpr rfl, x', hx', P.le_refl x' hx', P.le_one x' hx'⟩⟩⟩
      exact htop.symm ▸ hH.one_mem
    · intro a b ⟨_, haH⟩ hb hle
      exact ⟨hb, hH.upward haH (roCone_mem_ro hb) (roCone_mono' P hle)⟩
    · intro a b ⟨ha, haH⟩ ⟨hb, hbH⟩
      obtain ⟨C, hCH, hCa, hCb⟩ := hH.directed haH hbH
      have hPm := P.P_mem; have hlm := P.le_mem
      have ham : a ∈ M.carrier := trans P.P_mem ha
      have hbm : b ∈ M.carrier := trans P.P_mem hb
      have hEd : Definable1 M.carrier fun A ↦
          ∃ r ∈ P.P, A = roCone P r ∧ P.Le r a ∧ P.Le r b := by
        zfdef [def_eq_roCone P, CapturePatterns.le_def P]
      obtain ⟨B, hBH, ⟨r, hr, rfl, hra, hrb⟩, -⟩ := hH.meets_definable_denseBelow hCH hEd
        fun A hA hAC ↦ by
          obtain ⟨_, hAsub, hAne, hAreg⟩ := mem_roCarrier.mp hA
          obtain ⟨w, hwA⟩ := ne_empty_exists_mem hAne
          have hwP := hAsub hwA
          have hwC := (roPoset_le.mp hAC).2.2 hwA
          obtain ⟨y₁, hy₁, s₁, hs₁, hs₁w, hs₁a⟩ :=
            (mem_roClose.mp ((roPoset_le.mp hCa).2.2 hwC)).2 w hwP (P.le_refl w hwP)
          rw [ZFSet.mem_singleton] at hy₁
          have hs₁A : s₁ ∈ A := hAreg.down hwA hs₁ hs₁w
          have hs₁C : s₁ ∈ C := (roPoset_le.mp hAC).2.2 hs₁A
          obtain ⟨y₂, hy₂, s₂, hs₂, hs₂s₁, hs₂b⟩ :=
            (mem_roClose.mp ((roPoset_le.mp hCb).2.2 hs₁C)).2 s₁ hs₁ (P.le_refl s₁ hs₁)
          rw [ZFSet.mem_singleton] at hy₂
          have hs₂A : s₂ ∈ A := hAreg.down hs₁A hs₂ hs₂s₁
          exact ⟨roCone P s₂, roCone_mem_ro hs₂,
            roPoset_le.mpr ⟨roCone_mem_ro hs₂, hA, roCone_sub_of_mem hA hs₂A⟩,
            s₂, hs₂, rfl, hs₂s₁.trans (hy₁ ▸ hs₁a), hy₂ ▸ hs₂b⟩
      exact ⟨r, ⟨hr, hBH⟩, hra, hrb⟩
    · let E := ZFSet.sep (fun A ↦ ∃ d ∈ D, d ∈ P.P ∧ A ⊆ roCone P d) (roCarrier P)
      have hPm := P.P_mem; have hlm := P.le_mem
      have hdef_sub : Definable2 M.carrier fun A d ↦ A ⊆ roCone P d := by
        have h : Definable2 M.carrier fun A d ↦ ∀ x ∈ A,
            x ∈ P.P ∧ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' d := by
          zfdef [CapturePatterns.le_def P, compat_def P]
        refine h.of_iff fun _ _ ↦ forall₂_congr fun x _ ↦ ?_
        unfold roCone; rw [mem_roClose]
        exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
          ⟨fun hc ↦ ⟨_, ZFSet.mem_singleton.mpr rfl, hc⟩,
            fun ⟨y, hy, hc⟩ ↦ (ZFSet.mem_singleton.mp hy) ▸ hc⟩
      have hEm : E ∈ M.carrier := sep_mem_of_definable (by zfdef [hdef_sub]) (roCarrier_mem P)
      have hEd : (roPoset P).IsDense E := by
        intro A hA
        obtain ⟨_, hAsub, hAne, hAreg⟩ := mem_roCarrier.mp hA
        obtain ⟨a, haA⟩ := ne_empty_exists_mem hAne
        obtain ⟨d, hdD, hda⟩ := hDd a (hAsub haA)
        have hdP := hda.mem_left
        have hdA := hAreg.down haA hdP hda
        exact ⟨roCone P d, ZFSet.mem_sep.mpr ⟨roCone_mem_ro hdP, d, hdD, hdP, fun _ h ↦ h⟩,
          roPoset_le.mpr ⟨roCone_mem_ro hdP, hA, roCone_sub_of_mem hA hdA⟩⟩
      obtain ⟨A, hAH, hAE⟩ := hH.meets_dense E hEm hEd
      obtain ⟨hA, d, hdD, hdP, hsub⟩ := ZFSet.mem_sep.mp hAE
      exact ⟨d, ⟨hdP, hH.upward hAH (roCone_mem_ro hdP)
        (roPoset_le.mpr ⟨hA, roCone_mem_ro hdP, hsub⟩)⟩, hdD⟩
  have hro_eq : roFilter P (roPreFilter P H) = H := by
    ext A
    constructor
    · rintro ⟨hA, p, ⟨hp, hpH⟩, hpA⟩
      exact hH.upward hpH hA (roPoset_le.mpr ⟨roCone_mem_ro hp, hA, roCone_sub_of_mem hA hpA⟩)
    · intro hAH
      have hA := hH.subset hAH
      have hAm : A ∈ M.carrier := (mem_roCarrier.mp hA).1
      have hEd : Definable1 M.carrier fun B ↦ ∃ p ∈ A, B = roCone P p := by
        zfdef [def_eq_roCone P]
      obtain ⟨B, hBH, ⟨p, hpA, rfl⟩, -⟩ := hH.meets_definable_denseBelow hAH hEd
        fun C hC hCA ↦ by
          obtain ⟨_, hCsub, hCne, -⟩ := mem_roCarrier.mp hC
          obtain ⟨p, hpC⟩ := ne_empty_exists_mem hCne
          have hpP := hCsub hpC
          exact ⟨roCone P p, roCone_mem_ro hpP,
            roPoset_le.mpr ⟨roCone_mem_ro hpP, hC, roCone_sub_of_mem hC hpC⟩,
            p, (roPoset_le.mp hCA).2.2 hpC, rfl⟩
      exact ⟨hA, p, ⟨(mem_roCarrier.mp hA).2.1 hpA, hBH⟩, hpA⟩
  obtain ⟨hH', hext⟩ := ro_generic_of hG
  have heq_ext : ∀ {H₁ H₂ : Set ZFSet.{u}}
      (h₁ : IsGeneric (roPoset P) H₁) (h₂ : IsGeneric (roPoset P) H₂),
      H₁ = H₂ → (M.extend (roPoset P) h₁).carrier = (M.extend (roPoset P) h₂).carrier := by
    rintro _ _ _ _ rfl; rfl
  exact ⟨hG, hro_eq, hext.symm.trans (heq_ext hH' hH hro_eq)⟩

/-! ### Helper: nice name for a subset of `finSeqs ω` in a `P`-extension -/

private theorem exists_niceName_of_sub {hG : IsGeneric P G} {T : ZFSet.{u}}
    (hTm : T ∈ (M.extend P hG).carrier) (hTsub : T ⊆ finSeqs ZFSet.omega.{u}) :
    ∃ σ ∈ nicePool P, val G σ = T := by
  obtain ⟨σ₀, hσ₀m, hσ₀n, hσ₀eq⟩ := hTm
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  let σ := ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ P.P,
    z = ZFSet.pair (check P.one t) q ∧ ForcesMem P q (check P.one t) σ₀)
    (ZFSet.prod (checkSeqs P.one) P.P)
  have hσ_mem : σ ∈ nicePool P := by
    have hcm := checkSeqs_mem P.one_mem
    have hPm := P.P_mem
    have hfm_c := definable3_forcesMem P
    have hchk := definable2_check (M := M.carrier) P.one_mem
    have hdef : Definable1 M.carrier fun z ↦
        ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ P.P, ∃ x ∈ checkSeqs P.one,
          x = check P.one t ∧ z = ZFSet.pair x q ∧ ForcesMem P q x σ₀ := by
      zfdef [hfm_c, hchk]
    have heq : σ = ZFSet.sep (fun z ↦
        ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ P.P, ∃ x ∈ checkSeqs P.one,
          x = check P.one t ∧ z = ZFSet.pair x q ∧ ForcesMem P q x σ₀)
        (ZFSet.prod (checkSeqs P.one) P.P) := by
      ext z; simp only [σ, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
        exists_congr fun q ↦ and_congr_right fun _ ↦
          ⟨fun ⟨hz, hf⟩ ↦ ⟨check P.one t, mem_checkSeqs.mpr ⟨t, ht, rfl⟩, rfl, hz, hf⟩,
            fun ⟨_, _, rfl, hz, hf⟩ ↦ ⟨hz, hf⟩⟩
    exact (mem_powersetIn (prod_mem hcm hPm)).mpr
      ⟨by rw [heq]; exact sep_mem_of_definable hdef (prod_mem hcm hPm), ZFSet.sep_subset⟩
  refine ⟨σ, hσ_mem, ?_⟩
  rw [← hσ₀eq]; ext t
  rw [mem_val_nicePool hG hσ_mem]
  constructor
  · rintro ⟨ht, q, hqG, hpair⟩
    obtain ⟨-, t', _, q', _, hpeq, hf⟩ := ZFSet.mem_sep.mp hpair
    obtain ⟨hce, rfl⟩ := ZFSet.pair_inj.mp hpeq
    have hte : t = t' := by
      have h1 := val_check hG.one_mem t; have h2 := val_check hG.one_mem t'
      rw [hce] at h1; exact h1.symm.trans h2
    subst hte
    have ht' := (truth_mem hG (check_mem P.one_mem (trans hfm ht)) hσ₀m
      (isName_check P.one_mem_P t) hσ₀n).mpr ⟨q, hqG, hf⟩
    rwa [val_check hG.one_mem] at ht'
  · intro ht_in
    have ht_seq : t ∈ finSeqs ZFSet.omega.{u} := hTsub (hσ₀eq ▸ ht_in)
    have htm : t ∈ M.carrier := trans hfm ht_seq
    obtain ⟨q, hqG, hf⟩ := (truth_mem hG (check_mem P.one_mem htm) hσ₀m
      (isName_check P.one_mem_P t) hσ₀n).mp (by rwa [val_check hG.one_mem])
    exact ⟨ht_seq, q, hqG, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checkSeqs.mpr ⟨t, ht_seq, rfl⟩, hG.subset hqG⟩,
        t, ht_seq, q, hG.subset hqG, rfl, hf⟩⟩

/-! ### Second-coordinate projection of `fanProdPoset` -/

/-- Second-coordinate projection of a `fanProdPoset`-filter into
`familySystem (val G U_name)` (upward-closed in `F.poset.P`). -/
def fanSnd (P : ForcingPoset M.carrier) (U_name : ZFSet.{u})
    (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name))
    (H : Set ZFSet.{u}) (hH : IsGeneric (fanProdPoset P U_name hUn hfam) H) : Set ZFSet.{u} :=
  let hG := fanProd_fst_generic hH
  let F := familySystem (hUn.value hG) (hfam (fanFst P H) hG)
  { T | T ∈ F.poset.P ∧ ∃ p ∈ fanFst P H, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
      ZFSet.pair p (ZFSet.pair s τ) ∈ H ∧ val (fanFst P H) τ ⊆ T }

/-- Helper: in any `CaptureFan.System W`, shrinking a Laver tree can only
lengthen its stem (because every node above a stem branches into an
unbounded subset of `ω`). -/
private theorem stem_mono_of_sub {W : Set ZFSet.{u}} [TransitiveModel W]
    {F : CaptureFan.System W} {T₁ T₂ s₁ s₂ : ZFSet.{u}}
    (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (hst₁ : F.Stem T₁ s₁) (hst₂ : F.Stem T₂ s₂) (hsub : T₁ ⊆ T₂) :
    s₂ ⊆ s₁ := by
  rcases hst₂.2.1 s₁ (hsub hst₁.1) with h12 | h21
  · obtain ⟨n₁, hn₁, hf₁⟩ := mem_finSeqs.mp hs₁
    obtain ⟨n₂, hn₂, hf₂⟩ := mem_finSeqs.mp hs₂
    obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁
    obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂
    by_cases hme : m₁ = m₂
    · subst hme
      have heq : s₁ = s₂ := ZFSet.ext fun z ↦ by
        constructor
        · intro hz; exact h12 hz
        · intro hz
          obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hf₂.1 hz)
          obtain ⟨b', hb'⟩ := hf₁.2 a ha
          have hbb : b' = b :=
            (apply_eq_of_mem (finSeqs_isFunction hs₂) (h12 hb'.1)).symm.trans
              (apply_eq_of_mem (finSeqs_isFunction hs₂) hz)
          exact hbb ▸ hb'.1
      rw [heq]
    · exfalso
      have hm_lt : m₁ < m₂ := by
        rcases lt_or_gt_of_ne hme with h | h
        · exact h
        · exfalso
          have hm₂_mem : zfNat.{u} m₂ ∈ zfNat m₁ := CaptureVertices.index_mem ⟨m₂, h⟩
          obtain ⟨y, hy⟩ := hf₁.2 (zfNat m₂) hm₂_mem
          have hmem_z : zfNat.{u} m₂ ∈ dom s₂ := mem_dom.mpr ⟨y, h12 hy.1⟩
          rw [dom_eq_of_isFunc hf₂] at hmem_z
          exact ZFSet.mem_irrefl _ hmem_z
      have hm₁_mem : zfNat.{u} m₁ ∈ zfNat m₂ := CaptureVertices.index_mem ⟨m₁, hm_lt⟩
      have hk₀_mem : ZFSet.pair (zfNat m₁) (apply s₂ (zfNat m₁)) ∈ s₂ :=
        pair_apply_mem (isFunction_of_isFunc hf₂) ((dom_eq_of_isFunc hf₂).symm ▸ hm₁_mem)
      have hk₀_ω : apply s₂ (zfNat m₁) ∈ ZFSet.omega.{u} :=
        apply_mem_codomain hf₂ hm₁_mem
      have hlab_in := hst₁.2.2 s₁ hst₁.1 (fun _ h ↦ h)
      have h_u := F.ultra s₁ hs₁
      obtain ⟨k, hk_ω, hk_gt, hk_lab⟩ := h_u.unbounded _ hlab_in _ hk₀_ω
      have hsn_T₂ : snoc s₁ k ∈ T₂ := hsub (ZFSet.mem_sep.mp hk_lab).2
      have hdom_s₁ : dom s₁ = zfNat m₁ := dom_eq_of_isFunc hf₁
      have hpair_k : ZFSet.pair (zfNat m₁) k ∈ snoc s₁ k :=
        mem_snoc.mpr (.inl (by rw [hdom_s₁]))
      rcases hst₂.2.1 (snoc s₁ k) hsn_T₂ with ha | hb
      · have hk_eq : k = apply s₂ (zfNat m₁) :=
          (apply_eq_of_mem (finSeqs_isFunction hs₂) (ha hpair_k)).symm
        exact ZFSet.mem_irrefl _ (hk_eq ▸ hk_gt)
      · rcases mem_snoc.mp (hb hk₀_mem) with he | hs₁m
        · have hk_eq : k = apply s₂ (zfNat m₁) := (ZFSet.pair_inj.mp he).2.symm
          exact ZFSet.mem_irrefl _ (hk_eq ▸ hk_gt)
        · have hd : zfNat.{u} m₁ ∈ dom s₁ := mem_dom.mpr ⟨_, hs₁m⟩
          rw [hdom_s₁] at hd; exact ZFSet.mem_irrefl _ hd
  · exact h21

/-- The second-coordinate projection of a `fanProdPoset`-generic filter `H`
is generic for `familySystem (val (fanFst P H) U_name)` over `M[fanFst P H]`. -/
theorem fanProd_snd_generic {hUn : Name P U_name}
    {hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name)}
    (hH : IsGeneric (fanProdPoset P U_name hUn hfam) H) :
    IsGeneric (familySystem (hUn.value (fanProd_fst_generic hH))
        (hfam (fanFst P H) (fanProd_fst_generic hH))).poset
      (fanSnd P U_name hUn hfam H hH) := by
  let FP := fanProdPoset P U_name hUn hfam
  let G := fanFst P H
  have hG : IsGeneric P G := fanProd_fst_generic hH
  let W := (M.extend P hG).carrier
  let F := familySystem (hUn.value hG) (hfam G hG)
  let K := fanSnd P U_name hUn hfam H hH
  have hfilt : IsFilter F.poset K := by
    refine ⟨fun _ h ↦ h.1, ⟨F.poset.one_mem_P, P.one, hG.one_mem, ∅, empty_mem_finSeqs_omega,
      fullTreeName P, fullTreeName_mem P, hH.one_mem, fun _ h ↦ by
        rwa [val_fullTreeName hG] at h⟩, ?_, ?_⟩
    · rintro T₁ T₂ ⟨_, p₁, hp₁G, s₁, hs₁, τ₁, hτ₁, hc₁H, hsub₁⟩ hT₂ hle
      exact ⟨hT₂, p₁, hp₁G, s₁, hs₁, τ₁, hτ₁, hc₁H, hsub₁.trans (F.le_iff.mp hle).2.2⟩
    · rintro T₁ T₂ ⟨_, p₁, hp₁G, s₁, hs₁, τ₁, hτ₁, hc₁H, hsub₁⟩
        ⟨_, p₂, hp₂G, s₂, hs₂, τ₂, hτ₂, hc₂H, hsub₂⟩
      obtain ⟨c, hcH, hle₁, hle₂⟩ := hH.directed hc₁H hc₂H
      obtain ⟨r, hr, t, ht, σ, hσ, rfl, hf⟩ := mem_fanCarrier.mp (hH.subset hcH)
      obtain ⟨-, -, _, _, _, _, _, _, _, _, _, _, _, _, he₁, he₁', hr₁, -, hf₁⟩ :=
        fanProd_le_iff.mp hle₁
      obtain ⟨rfl, h1⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, h1'⟩ := ZFSet.pair_inj.mp he₁'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
      obtain ⟨-, -, _, _, _, _, _, _, _, _, _, _, _, _, he₂, he₂', hr₂, -, hf₂⟩ :=
        fanProd_le_iff.mp hle₂
      obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      obtain ⟨rfl, h2'⟩ := ZFSet.pair_inj.mp he₂'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2'
      have hrG : r ∈ G := ⟨hr, t, ht, σ, hσ, hcH⟩
      obtain ⟨_, hTσ, -⟩ := fanCond_of_forced (hUn := hUn) (hs := ht) (hτ := hσ) hf hG hrG
      have hτ₁_sub : val G σ ⊆ val G τ₁ :=
        (forced_fanSub_iff (hq := hr) (hσ := hσ) (hτ := hτ₁)).mp hf₁ G hG hrG
      have hτ₂_sub : val G σ ⊆ val G τ₂ :=
        (forced_fanSub_iff (hq := hr) (hσ := hσ) (hτ := hτ₂)).mp hf₂ G hG hrG
      exact ⟨val G σ, ⟨hTσ, r, hrG, t, ht, σ, hσ, hcH, fun _ h ↦ h⟩,
        F.le_iff.mpr ⟨hTσ, ‹T₁ ∈ F.poset.P›, hτ₁_sub.trans hsub₁⟩,
        F.le_iff.mpr ⟨hTσ, ‹T₂ ∈ F.poset.P›, hτ₂_sub.trans hsub₂⟩⟩
  refine ⟨hfilt, fun D hDW hDd ↦ ?_⟩
  obtain ⟨D_name, hDm, hDN, rfl⟩ := hDW
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hPm := P.P_mem; have hlm := P.le_mem; have hnp := nicePool_mem P
  have heN : Name P (check P.one ∅) :=
    ⟨check_mem P.one_mem (empty_mem M.carrier), isName_check P.one_mem_P ∅⟩
  let Good (p s τ : ZFSet.{u}) : Prop :=
    ∃ r ∈ P.P, P.Le r p ∧ ∃ t ∈ finSeqs ZFSet.omega.{u}, s ⊆ t ∧
      ∃ σ ∈ nicePool P,
        fanCondReq.Forced M.carrier P.P P.le r U_name (check P.one t) (check P.one ∅) σ ∧
        fanSubReq.Forced M.carrier P.P P.le r σ τ (check P.one ∅) (check P.one ∅) ∧
        ForcesMem P r σ D_name
  have hGood_def : Definable3 M.carrier Good := by
    have hfm_c := definable3_forcesMem P
    have hchk := definable2_check (M := M.carrier) P.one_mem
    have hcs := checkSeqs_mem P.one_mem
    have hcm := check_mem P.one_mem (empty_mem M.carrier)
    have hfc := fanCondReq.forced_term (V := M.carrier)
      (P := fun _ ↦ P.P) (l := fun _ ↦ P.le) (p := fun ρ ↦ ρ 3)
      (a := fun _ ↦ U_name) (b := fun ρ ↦ ρ 0) (c := fun _ ↦ check P.one ∅) (d := fun ρ ↦ ρ 1)
      (.const hPm) (.const hlm) (.var 3) (.const hUn.mem) (.var 0) (.const hcm) (.var 1)
    have hfs : Definable3 M.carrier fun r σ τ ↦
        fanSubReq.Forced M.carrier P.P P.le r σ τ (check P.one ∅) (check P.one ∅) :=
      fanSubReq.forced_term (V := M.carrier)
        (P := fun _ ↦ P.P) (l := fun _ ↦ P.le) (p := fun ρ ↦ ρ 0)
        (a := fun ρ ↦ ρ 1) (b := fun ρ ↦ ρ 2)
        (c := fun _ ↦ check P.one ∅) (d := fun _ ↦ check P.one ∅)
        (.const hPm) (.const hlm) (.var 0) (.var 1) (.var 2) (.const hcm) (.const hcm)
    have h1 : Definable3 M.carrier fun p s τ ↦
        ∃ r ∈ P.P, P.Le r p ∧ ∃ t ∈ finSeqs ZFSet.omega.{u}, s ⊆ t ∧
          ∃ σ ∈ nicePool P,
            (∃ xt ∈ checkSeqs P.one, xt = check P.one t ∧
              fanCondReq.Forced M.carrier P.P P.le r U_name xt (check P.one ∅) σ) ∧
            fanSubReq.Forced M.carrier P.P P.le r σ τ (check P.one ∅) (check P.one ∅) ∧
            ForcesMem P r σ D_name := by
      zfdef [CapturePatterns.le_def P, hchk, hfc, hfs, hfm_c]
    exact h1.of_iff fun _ _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
      and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
      and_congr
        ⟨fun ⟨_, _, rfl, hf⟩ ↦ hf,
          fun hf ↦ ⟨check P.one t, mem_checkSeqs.mpr ⟨t, ht, rfl⟩, rfl, hf⟩⟩
        Iff.rfl
  let E := ZFSet.sep (fun c ↦ ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
    c = ZFSet.pair p (ZFSet.pair s τ) ∧ (ForcesMem P p τ D_name ∨ ¬ Good p s τ)) FP.P
  have hEm : E ∈ M.carrier := by
    have hfm_c := definable3_forcesMem P
    exact sep_mem_of_definable (by zfdef [hfm_c, hGood_def]) FP.P_mem
  have hEd : FP.IsDense E := by
    intro c hc
    obtain ⟨p, hp, s, hs, τ, hτ, rfl, hfc⟩ := mem_fanCarrier.mp hc
    by_cases hG_ex : Good p s τ
    · obtain ⟨r, hr, hrp, t, ht, hst, σ, hσ, hfr, hfsub, hfm'⟩ := hG_ex
      have hrm : ZFSet.pair r (ZFSet.pair t σ) ∈ FP.P :=
        mem_fanCarrier.mpr ⟨r, hr, t, ht, σ, hσ, rfl, hfr⟩
      exact ⟨ZFSet.pair r (ZFSet.pair t σ),
        ZFSet.mem_sep.mpr ⟨hrm, r, hr, t, ht, σ, hσ, rfl, .inl hfm'⟩,
        fanProd_le_iff.mpr ⟨hrm, hc, r, hr, t, ht, σ, hσ, p, hp, s, hs, τ, hτ,
          rfl, rfl, hrp, hst, hfsub⟩⟩
    · exact ⟨ZFSet.pair p (ZFSet.pair s τ),
        ZFSet.mem_sep.mpr ⟨hc, p, hp, s, hs, τ, hτ, rfl, .inr hG_ex⟩,
        FP.le_refl _ hc⟩
  obtain ⟨c, hcH, hcE⟩ := hH.meets_dense E hEm hEd
  obtain ⟨-, p, hp, s, hs, τ, hτ, rfl, hcase⟩ := ZFSet.mem_sep.mp hcE
  have hpG : p ∈ G := ⟨hp, s, hs, τ, hτ, hcH⟩
  rcases hcase with hfm' | hno
  · have hmemD : val G τ ∈ val G D_name :=
      (truth_mem hG (name_of_mem_nicePool hτ).mem hDm (name_of_mem_nicePool hτ).isName hDN).mpr
        ⟨p, hpG, hfm'⟩
    have hTτ : val G τ ∈ F.poset.P := by
      obtain ⟨_, _, _, _, _, _, he, hf⟩ := mem_fanCarrier.mp (hH.subset hcH)
      obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
      exact (fanCond_of_forced (hUn := hUn) (hs := hs) (hτ := hτ) hf hG hpG).2.1
    exact ⟨val G τ, ⟨hTτ, p, hpG, s, hs, τ, hτ, hcH, fun _ h ↦ h⟩, hmemD⟩
  · exfalso
    obtain ⟨_, _, _, _, _, _, he, hf⟩ := mem_fanCarrier.mp (hH.subset hcH)
    obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
    obtain ⟨_, hTτ, hstτ⟩ := fanCond_of_forced (hUn := hUn) (hs := hs) (hτ := hτ) hf hG hpG
    obtain ⟨T', hT'D, hT'le⟩ := hDd (val G τ) hTτ
    have hT'P := hT'le.mem_left
    have hT'sub := (F.mem_poset.mp hT'P).1.2.1
    obtain ⟨-, t₀, ht₀_stem⟩ := F.mem_poset.mp hT'P
    have hs_sub_t₀ : s ⊆ t₀ :=
      stem_mono_of_sub (hT'sub ht₀_stem.1) hs
        ht₀_stem hstτ (F.le_iff.mp hT'le).2.2
    obtain ⟨σ, hσ, hval_σ⟩ := exists_niceName_of_sub (hG := hG)
      (F.mem_poset.mp hT'P).1.1 hT'sub
    have hσ_N := name_of_mem_nicePool hσ
    have ht₀_seq : t₀ ∈ finSeqs ZFSet.omega.{u} := hT'sub ht₀_stem.1
    have ht₀N : Name P (check P.one t₀) :=
      ⟨check_mem P.one_mem (trans hfm ht₀_seq), isName_check P.one_mem_P t₀⟩
    obtain ⟨r₁, hr₁G, hf₁⟩ := (fanCondReq.truth hUn ht₀N heN hσ_N hG).mp (by
      rw [val_check hG.one_mem t₀, val_check hG.one_mem ∅, hval_σ]
      exact (fanCondReq_iff (hUn.value hG) (hval_σ ▸ (F.mem_poset.mp hT'P).1.1)).mpr
        ⟨hfam G hG, hT'P, ht₀_stem⟩)
    obtain ⟨r₂, hr₂G, hf₂⟩ := (fanSubReq.truth hσ_N (name_of_mem_nicePool hτ) heN heN hG).mp (by
      rw [hval_σ]; exact (F.le_iff.mp hT'le).2.2)
    obtain ⟨r₃, hr₃G, hf₃⟩ :=
      (truth_mem hG hσ_N.mem hDm hσ_N.isName hDN).mp (by rwa [hval_σ])
    obtain ⟨r', hr'G, hr'₁, hr'₂⟩ := hG.directed hr₁G hr₂G
    obtain ⟨r'', hr''G, hr''₃, hr''r'⟩ := hG.directed hr₃G hr'G
    obtain ⟨r, hrG, hr_r'', hr_p⟩ := hG.directed hr''G hpG
    have hrP := hG.subset hrG
    exact hno ⟨r, hrP, hr_p, t₀, ht₀_seq, hs_sub_t₀, σ, hσ,
      (fanCondReq.forced_iff hUn ht₀N heN hσ_N hrP).mpr fun G' hG' hrG' ↦
        (fanCondReq.truth hUn ht₀N heN hσ_N hG').mpr
          ⟨r₁, hG'.upward hrG' (hG.subset hr₁G) ((hr_r''.trans hr''r').trans hr'₁), hf₁⟩,
      (forced_fanSub_iff (hq := hrP) (hσ := hσ) (hτ := hτ)).mpr fun G' hG' hrG' ↦
        (fanSubReq.truth hσ_N (name_of_mem_nicePool hτ) heN heN hG').mpr
          ⟨r₂, hG'.upward hrG' (hG.subset hr₂G) ((hr_r''.trans hr''r').trans hr'₂), hf₂⟩,
      hf₃.mono (hr_r''.trans hr''₃)⟩

/-- Helper: `t ∈ val G τ` is definable on `τ ∈ nicePool P` inside any model
containing `genericSet P G`. -/
private theorem def_val_nicePool_in {V : Set ZFSet.{u}} [TransitiveModel V]
    (hG : IsGeneric P G) (hMV : M.carrier ⊆ V)
    (hGm : genericSet P G ∈ V) :
    Definable2 V fun τ T ↦ τ ∈ nicePool P ∧ T = val G τ := by
  have hTV := TransitiveModel.trans (M := V)
  have hNV := TransitiveModel.nonempty (M := V)
  have hfm : finSeqs ZFSet.omega.{u} ∈ V := hMV (finSeqs_mem_of_mem omega_mem)
  have hnp : nicePool P ∈ V := hMV (nicePool_mem P)
  have ho : P.one ∈ V := hMV P.one_mem
  have hchk := definable2_check (M := V) ho
  have h : Definable2 V fun τ T ↦ τ ∈ nicePool P ∧ ∀ t ∈ V,
      t ∈ T ↔ t ∈ finSeqs ZFSet.omega.{u} ∧
        ∃ p ∈ genericSet P G, ∃ x ∈ V, x = check P.one t ∧ ZFSet.pair x p ∈ τ := by
    zfdef [hchk]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hτ ↦ ?_
  have hvm : val G (ρ 0) ∈ V := by
    have hτm : ρ 0 ∈ M.carrier := (name_of_mem_nicePool hτ).mem
    have hval_sub : val G (ρ 0) ⊆ finSeqs ZFSet.omega.{u} := val_nicePool_sub hG hτ
    have hdef : Definable1 V fun t ↦
        ∃ p ∈ genericSet P G, ∃ x ∈ V, x = check P.one t ∧ ZFSet.pair x p ∈ ρ 0 :=
      (DefinablePred.bex_const hTV hGm (DefinablePred.ex
        (((hchk.reindex (fun | 0 => 2 | _ => 0))).and
          (Delta0Pred.pair_mem_const hTV hNV (hρ 0) 0 1).toDefinable))).of_iff fun _ _ ↦ by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have heq : val G (ρ 0) = ZFSet.sep (fun t ↦
        ∃ p ∈ genericSet P G, ∃ x ∈ V, x = check P.one t ∧ ZFSet.pair x p ∈ ρ 0)
        (finSeqs ZFSet.omega.{u}) := ZFSet.ext fun t ↦ by
      rw [mem_val_nicePool hG hτ, ZFSet.mem_sep]
      refine and_congr_right fun ht ↦ exists_congr fun p ↦ ?_
      rw [mem_genericSet hG.subset]
      constructor
      · rintro ⟨hpG, hpair⟩
        exact ⟨hpG, check P.one t,
          hMV (check_mem P.one_mem (TransitiveModel.trans (M := M.carrier)
            (finSeqs_mem_of_mem omega_mem) ht)), rfl, hpair⟩
      · rintro ⟨hpG, _, _, rfl, hpair⟩
        exact ⟨hpG, hpair⟩
    rw [heq]; exact sep_mem_of_definable (M := V) hdef hfm
  constructor
  · intro hall
    refine ZFSet.ext fun t ↦ ?_
    by_cases htV : t ∈ V
    · refine (hall t htV).trans ?_
      rw [mem_val_nicePool hG hτ]
      refine and_congr_right fun ht ↦ exists_congr fun p ↦ ?_
      rw [mem_genericSet hG.subset]
      constructor
      · rintro ⟨hpG, _, _, rfl, hpair⟩; exact ⟨hpG, hpair⟩
      · rintro ⟨hpG, hpair⟩
        exact ⟨hpG, check P.one t,
          hMV (check_mem P.one_mem (TransitiveModel.trans (M := M.carrier)
            (finSeqs_mem_of_mem omega_mem) ht)), rfl, hpair⟩
    · exact ⟨fun h1 ↦ (htV (hTV (hρ 1) h1)).elim,
        fun h1 ↦ (htV (hTV hvm h1)).elim⟩
  · intro he t _
    rw [show ρ 1 = val G (ρ 0) from he, mem_val_nicePool hG hτ]
    refine and_congr_right fun ht ↦ exists_congr fun p ↦ ?_
    rw [mem_genericSet hG.subset]
    constructor
    · rintro ⟨hpG, hpair⟩
      exact ⟨hpG, check P.one t,
        hMV (check_mem P.one_mem (TransitiveModel.trans (M := M.carrier)
          (finSeqs_mem_of_mem omega_mem) ht)), rfl, hpair⟩
    · rintro ⟨hpG, _, _, rfl, hpair⟩; exact ⟨hpG, hpair⟩

set_option linter.longDeclaration false in
/-- The generic extension by `fanProdPoset P U_name` coincides with the
two-step generic extension by `P` followed by `familySystem (val G U_name)`. -/
theorem fanProd_extension {hUn : Name P U_name}
    {hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name)}
    (hH : IsGeneric (fanProdPoset P U_name hUn hfam) H) :
    (M.extend (fanProdPoset P U_name hUn hfam) hH).carrier =
      ((M.extend P (fanProd_fst_generic hH)).extend
        (familySystem (hUn.value (fanProd_fst_generic hH))
          (hfam (fanFst P H) (fanProd_fst_generic hH))).poset
        (fanProd_snd_generic hH)).carrier := by
  let FP := fanProdPoset P U_name hUn hfam
  let hG := fanProd_fst_generic hH
  let hK := fanProd_snd_generic hH
  let G := fanFst P H
  let W := (M.extend P hG).carrier
  let F := familySystem (hUn.value hG) (hfam G hG)
  let K := fanSnd P U_name hUn hfam H hH
  let V := (M.extend FP hH).carrier
  let WK := ((M.extend P hG).extend F.poset hK).carrier
  have hsubMV : M.carrier ⊆ V := subset_genericExtension FP hH.one_mem
  have hsubMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have hsubWK : W ⊆ WK := subset_genericExtension F.poset hK.one_mem
  have h1 : W ⊆ V := by
    refine genericExtension_subset_of_mem P hG.subset hsubMV ?_
    have heq : genericSet P G = ZFSet.sep (fun p ↦ ∃ s ∈ finSeqs ZFSet.omega.{u},
        ∃ τ ∈ nicePool P, ZFSet.pair p (ZFSet.pair s τ) ∈ genericSet FP H) P.P := by
      ext p; rw [mem_genericSet hG.subset, ZFSet.mem_sep]
      constructor
      · rintro ⟨hp, s, hs, τ, hτ, hcH⟩
        exact ⟨hp, s, hs, τ, hτ, (mem_genericSet hH.subset).mpr hcH⟩
      · rintro ⟨hp, s, hs, τ, hτ, hcH⟩
        exact ⟨hp, s, hs, τ, hτ, (mem_genericSet hH.subset).mp hcH⟩
    rw [heq]
    have hTV := TransitiveModel.trans (M := V)
    have hNV := TransitiveModel.nonempty (M := V)
    have hfm := hsubMV (finSeqs_mem_of_mem (M := M.carrier) omega_mem)
    have hnp := hsubMV (nicePool_mem P)
    have hHm := genericSet_mem_genericExtension FP hH.toIsFilter
    have hdef1 : Definable1 V fun p ↦ ∃ s ∈ finSeqs ZFSet.omega.{u},
        ∃ τ ∈ nicePool P, ZFSet.pair p (ZFSet.pair s τ) ∈ genericSet FP H :=
      (DefinablePred.bex_const hTV hfm (DefinablePred.bex_const hTV hnp
        (DefinablePred.ex ((Delta0Pred.isPair hTV hNV 2 1 0).toDefinable.and
          (Delta0Pred.pair_mem_const hTV hNV hHm 3 0).toDefinable)))).of_iff fun ρ _ ↦ by
            simp only [envCons_zero, envCons_succ]
            constructor
            · rintro ⟨s, hs, τ, hτ, w, _, hw, hm⟩
              exact ⟨s, hs, τ, hτ, hw ▸ hm⟩
            · rintro ⟨s, hs, τ, hτ, hm⟩
              exact ⟨s, hs, τ, hτ, ZFSet.pair s τ, pair_mem (hTV hfm hs) (hTV hnp hτ), rfl, hm⟩
    exact sep_mem_of_definable (M := V) hdef1 (hsubMV P.P_mem)
  have h2 : WK ⊆ V := by
    refine genericExtension_subset_of_mem F.poset hK.subset h1 ?_
    have heq : genericSet F.poset K =
        ZFSet.sep (fun T ↦ ∃ p ∈ genericSet P G, ∃ s ∈ finSeqs ZFSet.omega.{u},
          ∃ τ ∈ nicePool P, ZFSet.pair p (ZFSet.pair s τ) ∈ genericSet FP H ∧
            ∃ T₀ ∈ V, (τ ∈ nicePool P ∧ T₀ = val G τ) ∧ T₀ ⊆ T) F.poset.P := by
      ext T; rw [mem_genericSet hK.subset, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
      · rintro ⟨p, hpG, s, hs, τ, hτ, hcH, hsub⟩
        have hTm : val G τ ∈ V := h1 ((name_of_mem_nicePool hτ).value hG)
        exact ⟨p, (mem_genericSet hG.subset).mpr hpG, s, hs, τ, hτ,
          (mem_genericSet hH.subset).mpr hcH, val G τ, hTm, ⟨hτ, rfl⟩, hsub⟩
      · rintro ⟨p, hpG, s, hs, τ, hτ, hcH, _, _, ⟨-, rfl⟩, hsub⟩
        exact ⟨p, (mem_genericSet hG.subset).mp hpG, s, hs, τ, hτ,
          (mem_genericSet hH.subset).mp hcH, hsub⟩
    rw [heq]
    have hTV := TransitiveModel.trans (M := V)
    have hNV := TransitiveModel.nonempty (M := V)
    have hGm := h1 (genericSet_mem_genericExtension P hG.toIsFilter)
    have hfm := hsubMV (finSeqs_mem_of_mem (M := M.carrier) omega_mem)
    have hnp := hsubMV (nicePool_mem P)
    have hHm := genericSet_mem_genericExtension FP hH.toIsFilter
    have hdv := def_val_nicePool_in hG hsubMV hGm
    have hdef2 : Definable1 V fun T ↦
        ∃ p ∈ genericSet P G, ∃ s ∈ finSeqs ZFSet.omega.{u},
          ∃ τ ∈ nicePool P, ZFSet.pair p (ZFSet.pair s τ) ∈ genericSet FP H ∧
            ∃ T₀ ∈ V, (τ ∈ nicePool P ∧ T₀ = val G τ) ∧ T₀ ⊆ T :=
      (DefinablePred.bex_const hTV hGm (DefinablePred.bex_const hTV hfm
        (DefinablePred.bex_const hTV hnp
          ((DefinablePred.ex ((Delta0Pred.isPair hTV hNV 2 1 0).toDefinable.and
            (Delta0Pred.pair_mem_const hTV hNV hHm 3 0).toDefinable)).and
           (DefinablePred.ex ((hdv.reindex (fun | 0 => 1 | _ => 0)).and
            (Delta0Pred.subset hTV hNV 0 4).toDefinable)))))).of_iff fun ρ _ ↦ by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
              constructor
              · rintro ⟨p, hp, s, hs, τ, hτ, ⟨w, _, hw, hm⟩, T₀, hT₀, hval, hsub⟩
                exact ⟨p, hp, s, hs, τ, hτ, hw ▸ hm, T₀, hT₀, hval, hsub⟩
              · rintro ⟨p, hp, s, hs, τ, hτ, hm, T₀, hT₀, hval, hsub⟩
                exact ⟨p, hp, s, hs, τ, hτ,
                  ⟨ZFSet.pair s τ, pair_mem (hTV hfm hs) (hTV hnp hτ), rfl, hm⟩,
                  T₀, hT₀, hval, hsub⟩
    exact sep_mem_of_definable (M := V) hdef2 (h1 F.poset.P_mem)
  have h3 : V ⊆ WK := by
    refine genericExtension_subset_of_mem FP hH.subset (fun _ hm ↦ hsubWK (hsubMW hm)) ?_
    have heq : genericSet FP H =
        ZFSet.sep (fun c ↦ ∃ p ∈ genericSet P G, ∃ s ∈ finSeqs ZFSet.omega.{u},
          ∃ τ ∈ nicePool P, c = ZFSet.pair p (ZFSet.pair s τ) ∧
          ∃ T ∈ genericSet F.poset K, (τ ∈ nicePool P ∧ T = val G τ) ∧
          s ∈ T ∧
          (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
          ∀ t ∈ T, s ⊆ t → CreatureQSet.lab T t ∈ fanAt (val G U_name) t) FP.P := by
      ext c; rw [mem_genericSet hH.subset, ZFSet.mem_sep]
      constructor
      · intro hcH
        have hcP := hH.subset hcH
        obtain ⟨p, hp, s, hs, τ, hτ, rfl, hf⟩ := mem_fanCarrier.mp hcP
        have hpG : p ∈ G := ⟨hp, s, hs, τ, hτ, hcH⟩
        obtain ⟨_, hTτ, hst⟩ := fanCond_of_forced (hUn := hUn) (hs := hs) (hτ := hτ) hf hG hpG
        have hTK : val G τ ∈ K := ⟨hTτ, p, hpG, s, hs, τ, hτ, hcH, fun _ h ↦ h⟩
        exact ⟨hcP, p, (mem_genericSet hG.subset).mpr hpG, s, hs, τ, hτ, rfl,
          val G τ, (mem_genericSet hK.subset).mpr hTK, ⟨hτ, rfl⟩, hst.1, hst.2.1, hst.2.2⟩
      · rintro ⟨hcP, p, hpG, s, hs, τ, hτ, rfl, T, hTK, ⟨-, rfl⟩, hst1, hst2, hst3⟩
        have hpG' := (mem_genericSet hG.subset).mp hpG
        obtain ⟨hTτ, p', hp'G, s', hs', τ', hτ', hc'H, hsub'⟩ :=
          (mem_genericSet hK.subset).mp hTK
        have hTτ' : val G τ' ∈ F.poset.P ∧ F.Stem (val G τ') s' := by
          obtain ⟨_, _, _, _, _, _, he', hf'⟩ := mem_fanCarrier.mp (hH.subset hc'H)
          obtain ⟨rfl, hr'⟩ := ZFSet.pair_inj.mp he'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr'
          exact (fanCond_of_forced (hUn := hUn) (hs := hs') (hτ := hτ') hf' hG hp'G).2
        have hstem_le : s ⊆ s' :=
          stem_mono_of_sub hs' hs hTτ'.2 ⟨hst1, hst2, hst3⟩ hsub'
        have heN : Name P (check P.one ∅) :=
          ⟨check_mem P.one_mem (empty_mem M.carrier), isName_check P.one_mem_P ∅⟩
        obtain ⟨r₀, hr₀G, hfr₀⟩ :=
          (fanSubReq.truth (name_of_mem_nicePool hτ') (name_of_mem_nicePool hτ) heN heN hG).mp
            hsub'
        obtain ⟨r₁, hr₁G, hr₁p, hr₁p'⟩ := hG.directed hpG' hp'G
        obtain ⟨r, hrG, hrr₁, hrr₀⟩ := hG.directed hr₁G hr₀G
        obtain ⟨hrP, s'', _, τ'', _, hc_r⟩ := hrG
        obtain ⟨d, hdH, hdl1, hdl2⟩ := hH.directed hc_r hc'H
        obtain ⟨r_d, hrd, sd, hsd, τd, hτd, rfl, _⟩ := mem_fanCarrier.mp (hH.subset hdH)
        obtain ⟨-, -, _, _, _, _, _, _, _, _, _, _, _, _, hde1, hde1', hr_dr, -, -⟩ :=
          fanProd_le_iff.mp hdl1
        obtain ⟨rfl, hd1⟩ := ZFSet.pair_inj.mp hde1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hd1
        obtain ⟨rfl, hd1'⟩ := ZFSet.pair_inj.mp hde1'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hd1'
        obtain ⟨-, -, _, _, _, _, _, _, _, _, _, _, _, _, hde2, hde2', -, hst2', hsub2'⟩ :=
          fanProd_le_iff.mp hdl2
        obtain ⟨rfl, hd2⟩ := ZFSet.pair_inj.mp hde2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hd2
        obtain ⟨rfl, hd2'⟩ := ZFSet.pair_inj.mp hde2'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hd2'
        have hpP : p ∈ P.P := (mem_fanCarrier.mp hcP).elim fun _ ⟨hp', _, _, _, _, he, _⟩ ↦
          (ZFSet.pair_inj.mp he).1 ▸ hp'
        have hle_d : FP.Le (ZFSet.pair r_d (ZFSet.pair sd τd))
            (ZFSet.pair p (ZFSet.pair s τ)) :=
          fanProd_le_iff.mpr ⟨hH.subset hdH, hcP, r_d, hrd, sd, hsd, τd, hτd,
            p, hpP, s, hs, τ, hτ, rfl, rfl,
            hr_dr.trans (hrr₁.trans hr₁p),
            fun _ hx ↦ hst2' (hstem_le hx),
            (forced_fanSub_iff (hq := hrd) (hσ := hτd) (hτ := hτ)).mpr fun G' hG' hrdG' ↦ by
              have h1' := (forced_fanSub_iff (hq := hrd) (hσ := hτd) (hτ := hτ')).mp
                hsub2' G' hG' hrdG'
              have h2' := (fanSubReq.truth (name_of_mem_nicePool hτ') (name_of_mem_nicePool hτ)
                heN heN hG').mpr
                ⟨r₀, hG'.upward hrdG' (hG.subset hr₀G) (hr_dr.trans hrr₀), hfr₀⟩
              exact h1'.trans h2'⟩
        exact hH.upward hdH hcP hle_d
    rw [heq]
    have hTW := TransitiveModel.trans (M := WK)
    have hNW := TransitiveModel.nonempty (M := WK)
    have hGm := hsubWK (genericSet_mem_genericExtension P hG.toIsFilter)
    have hKm := genericSet_mem_genericExtension F.poset hK.toIsFilter
    have hfm := hsubWK (hsubMW (finSeqs_mem_of_mem (M := M.carrier) omega_mem))
    have hnp := hsubWK (hsubMW (nicePool_mem P))
    have hFPm := hsubWK (hsubMW FP.P_mem)
    have hUm := hsubWK (hUn.value hG)
    have hdv := def_val_nicePool_in hG (hsubMW.trans hsubWK) hGm
    have hlab_def : Definable2 WK fun T t ↦ CreatureQSet.lab T t ∈ fanAt (val G U_name) t := by
      have hω := omega_mem (M := WK)
      have hfan_eq : Definable2 WK fun B t ↦ B = fanAt (val G U_name) t := by
        by_cases hmem : ZFSet.omega.{u} ∈ val G U_name
        · have h : Definable2 WK fun B _ ↦ B = val G U_name := by zfdef
          exact h.of_iff fun _ _ ↦ by simp [fanAt, hmem]
        · have h : Definable2 WK fun B t ↦
              ∀ y ∈ WK, y ∈ B ↔ ∃ z ∈ WK, ZFSet.pair t z ∈ val G U_name ∧ y ∈ z :=
            (DefinablePred.all (DefinablePred.iff
              (Delta0Pred.mem hNW 0 1).toDefinable
              (DefinablePred.ex ((Delta0Pred.pair_mem_const hTW hNW hUm 3 0).toDefinable.and
                (Delta0Pred.mem hNW 1 0).toDefinable)))).of_iff fun _ _ ↦ by
                  simp only [envCons_zero, envCons_succ]; exact Iff.rfl
          exact h.of_iff fun ρ hρ ↦ by
            have hpair_r {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ WK) : b ∈ WK :=
              hTW (hTW hp (by
                unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
            have hmem_app {y : ZFSet.{u}} :
                y ∈ apply (val G U_name) (ρ 1) ↔
                  ∃ z ∈ WK, ZFSet.pair (ρ 1) z ∈ val G U_name ∧ y ∈ z := by
              rw [apply, ZFSet.mem_sUnion]
              constructor
              · rintro ⟨z, hz, hy⟩
                exact ⟨z, hpair_r (hTW hUm (ZFSet.mem_sep.mp hz).2), (ZFSet.mem_sep.mp hz).2, hy⟩
              · rintro ⟨z, _, hp, hy⟩
                exact ⟨z, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ρ 1, hp⟩, hp⟩, hy⟩
            constructor
            · intro hall; simp only [fanAt, hmem, ite_false]
              exact ZFSet.ext fun y ↦ by
                by_cases hy : y ∈ WK
                · exact (hall y hy).trans hmem_app.symm
                · exact ⟨fun h1 ↦ (hy (hTW (hρ 0) h1)).elim, fun h1 ↦ by
                    obtain ⟨z, hzW, _, hyz⟩ := hmem_app.mp h1
                    exact (hy (hTW hzW hyz)).elim⟩
            · intro heq y hy; simp only [fanAt, hmem, ite_false] at heq; rw [heq, hmem_app]
      have h : Definable2 WK fun T t ↦
          ∃ B ∈ WK, B = fanAt (val G U_name) t ∧
            ∃ L ∈ WK, (∀ k ∈ WK, k ∈ L ↔ k ∈ ZFSet.omega.{u} ∧ snoc t k ∈ T) ∧ L ∈ B := by
        have hsn := CreatureQSet.definable_snoc (V := WK)
        have hsm := CreatureQSet.snoc_mem_model (V := WK)
        zfdef [hsn, hsm, hfan_eq]
      exact h.of_iff fun ρ hρ ↦ by
        have hfm' := fanAt_mem hUm (hρ 1)
        have hlm' := CreatureQSet.lab_mem (hρ 0) (hρ 1)
        constructor
        · rintro ⟨_, _, rfl, L, hLm, hiff, hLB⟩
          have heq' : L = CreatureQSet.lab (ρ 0) (ρ 1) := ZFSet.ext fun k ↦ by
            by_cases hk : k ∈ WK
            · exact (hiff k hk).trans (by
                change (k ∈ ZFSet.omega.{u} ∧ snoc (ρ 1) k ∈ ρ 0) ↔
                  k ∈ ZFSet.sep (fun k ↦ snoc (ρ 1) k ∈ ρ 0) ZFSet.omega.{u}
                rw [ZFSet.mem_sep])
            · exact ⟨fun hk' ↦ (hk (hTW hLm hk')).elim,
                fun hk' ↦ (hk (hTW hω (ZFSet.mem_sep.mp hk').1)).elim⟩
          exact heq' ▸ hLB
        · intro hL
          exact ⟨fanAt (val G U_name) (ρ 1), hfm', rfl,
            CreatureQSet.lab (ρ 0) (ρ 1), hlm', fun k _ ↦ by
              change k ∈ ZFSet.sep (fun k ↦ snoc (ρ 1) k ∈ ρ 0) ZFSet.omega.{u} ↔ _
              exact ZFSet.mem_sep, hL⟩
    have hdef3 : Definable1 WK fun c ↦
        ∃ p ∈ genericSet P G, ∃ s ∈ finSeqs ZFSet.omega.{u},
          ∃ τ ∈ nicePool P, c = ZFSet.pair p (ZFSet.pair s τ) ∧
          ∃ T ∈ genericSet F.poset K, (τ ∈ nicePool P ∧ T = val G τ) ∧
          s ∈ T ∧
          (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
          ∀ t ∈ T, s ⊆ t → CreatureQSet.lab T t ∈ fanAt (val G U_name) t := by
      have hpair_eq : DefinablePred WK fun ρ ↦
          ρ 3 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)) :=
        (DefinablePred.ex ((Delta0Pred.isPair hTW hNW 2 1 0).toDefinable.and
          (Delta0Pred.isPair hTW hNW 3 0 4).toDefinable)).of_iff fun ρ hρ ↦ by
            simp only [envCons_zero, envCons_succ]
            constructor
            · rintro ⟨w, _, hw, he⟩; exact he.trans (by rw [hw])
            · intro he; exact ⟨ZFSet.pair (ρ 1) (ρ 0), pair_mem (hρ 1) (hρ 0), rfl, he⟩
      exact (DefinablePred.bex_const hTW hGm (DefinablePred.bex_const hTW hfm
        (DefinablePred.bex_const hTW hnp (hpair_eq.and
          (DefinablePred.bex_const hTW hKm
            ((hdv.reindex (fun | 0 => 1 | _ => 0)).and
            ((Delta0Pred.mem hNW 2 0).toDefinable.and
            ((DefinablePred.ball hTW 0 ((Delta0Pred.subset hTW hNW 0 3).toDefinable.or
              (Delta0Pred.subset hTW hNW 3 0).toDefinable)).and
             (DefinablePred.ball hTW 0 ((Delta0Pred.subset hTW hNW 3 0).toDefinable.imp
               (hlab_def.reindex (fun | 0 => 1 | _ => 0)))))))))))).of_iff fun _ _ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]; exact Iff.rfl
    exact sep_mem_of_definable (M := WK) hdef3 hFPm
  exact Set.Subset.antisymm h3 h2

/-- For `e.fn = fanEmbedFn i U_P U_Q`, projecting the pulled-back generic
`e.preimage G_Q` onto its first coordinate equals pulling back `fanFst Q G_Q`
along `i`. -/
theorem fanProd_fst_preimage (i : CompleteEmbedding P Q)
    {hUP : Name P U_P} {hUQ : Name Q U_Q}
    {hfP : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_P)}
    {hfQ : ∀ G, ∀ hG : IsGeneric Q G, IsFamily (M.extend Q hG).carrier (val G U_Q)}
    (e : CompleteEmbedding (fanProdPoset P U_P hUP hfP) (fanProdPoset Q U_Q hUQ hfQ))
    (he : e.fn = fanEmbedFn i U_P U_Q)
    {G_Q : Set ZFSet.{u}} (hGQ : IsGeneric (fanProdPoset Q U_Q hUQ hfQ) G_Q) :
    fanFst P (e.preimage G_Q) = i.preimage (fanFst Q G_Q) := by
  ext p
  simp only [fanFst, CompleteEmbedding.preimage, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨hp, s, hs, τ, hτ, hc, hmem⟩
    rw [fanEmbedFn_apply i e he hc] at hmem
    exact ⟨hp, i.apply_mem_P hp, s, hs, mapNiceName i τ,
      mapNiceName_mem i (name_of_mem_nicePool hτ).mem, hmem⟩
  · rintro ⟨hp, _, s, hs, σ, hσ, hmem⟩
    have hc_full : ZFSet.pair p (ZFSet.pair ∅ (fullTreeName P)) ∈
        (fanProdPoset P U_P hUP hfP).P :=
      mem_fanCarrier.mpr ⟨p, hp, ∅, empty_mem_finSeqs_omega, fullTreeName P, fullTreeName_mem P,
        rfl, forced_fanCond (hUn := hUP) (hp := hp) (hs := empty_mem_finSeqs_omega)
          (hτ := fullTreeName_mem P) fun G hG _ ↦
            ⟨hfP G hG, by
              rw [val_fullTreeName hG]
              exact (familySystem (hUP.value hG) (hfP G hG)).poset.one_mem_P,
            by rw [val_fullTreeName hG]
               exact (familySystem (hUP.value hG) (hfP G hG)).stem_full⟩⟩
    have happ := fanEmbedFn_apply i e he hc_full
    rw [mapNiceName_fullTreeName i] at happ
    have hle : (fanProdPoset Q U_Q hUQ hfQ).Le
        (ZFSet.pair (apply i.fn p) (ZFSet.pair s σ))
        (ZFSet.pair (apply i.fn p) (ZFSet.pair ∅ (fullTreeName Q))) :=
      fanProd_le_iff.mpr ⟨hGQ.subset hmem, happ ▸ e.apply_mem_P hc_full,
        apply i.fn p, i.apply_mem_P hp, s, hs, σ, hσ,
        apply i.fn p, i.apply_mem_P hp, ∅, empty_mem_finSeqs_omega,
        fullTreeName Q, fullTreeName_mem Q, rfl, rfl,
        Q.le_refl _ (i.apply_mem_P hp), fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        (forced_fanSub_iff (hq := i.apply_mem_P hp) (hσ := hσ)
          (hτ := fullTreeName_mem Q)).mpr fun _ hG _ ↦ by
            rw [val_fullTreeName hG]; exact val_nicePool_sub hG hσ⟩
    exact ⟨hp, ∅, empty_mem_finSeqs_omega, fullTreeName P, fullTreeName_mem P, hc_full,
      happ.symm ▸ hGQ.upward hmem (happ ▸ e.apply_mem_P hc_full) hle⟩

end TopologyByExample.Forcing.CaptureTheta
