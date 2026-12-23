/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanStep

/-!
# Complete embeddings and countable covering for Laver-fan steps

We prove the core structural theorems for `CaptureFan.System` and
`fanProdPoset P U_name` (`notes/forcing/eight-models/extensions.md`
lines 236–250, 281–300, 391–409):

1. `fan_outer_countable`: for ANY `F : CaptureFan.System M.carrier`, any
   generic `K` for `F.poset`, and any countable subset `D ⊆ X` in `M[K]`
   with `X ∈ M.carrier`, there exists a countable subset `E ⊆ X` already
   in `M.carrier` with `D ⊆ E` (by `Stem.inter` compatibility on equal stems).
2. `fanProd_fst_generic`: projecting a `fanProdPoset`-generic filter `H` onto
   its first coordinate gives a `P`-generic filter `G`.
3. `fanProd_complete_embed`: whenever `i : CompleteEmbedding P Q` and `U_Q`
   extends `U_P` on `P(ω)^{M[i.preimage G_Q]}`, the pullback map
   `(p, s, τ) ↦ (apply i.fn p, s, mapNiceName i τ)` is a `CompleteEmbedding`
   from `fanProdPoset P U_P` into `fanProdPoset Q U_Q` (via the dense
   decision set `D_t` and `U_Q ∩ M[G_P] = U_P`), inducing an exact forcing
   projection and Galois-adjoint embedding on `roPoset` via
   `CaptureTheta.RegularOpen`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureIteration CaptureFan

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {U_P U_Q p p' q r s t τ σ X D : ZFSet.{u}}

/-! ### Countable covering for `CaptureFan.System` -/

/-- Uniform requirement stating that `f` is a function on `ω` with `f(n) = x`. -/
def fanEvalReq : Requirement.{u} where
  test _ _ f n x _ := IsFunction f ∧ ZFSet.pair n x ∈ f
  uniform := by
    have h : TreePoset.Uniform.{u} fun V _ ρ ↦
        (∀ z ∈ ρ 0, ∃ a ∈ V, ∃ b ∈ V, z = ZFSet.pair a b) ∧
        (∀ a ∈ V, ∀ b ∈ V, ∀ c ∈ V, ZFSet.pair a b ∈ ρ 0 → ZFSet.pair a c ∈ ρ 0 → b = c) ∧
        ZFSet.pair (ρ 1) (ρ 2) ∈ ρ 0 := by
      uform
    exact h.of_iff fun V _ ρ hρ ↦ by
      constructor
      · rintro ⟨hrel, huniq, hpair⟩
        exact ⟨⟨fun z hz ↦ let ⟨a, _, b, _, hze⟩ := hrel z hz; ⟨a, b, hze⟩,
          fun a b c hab hac ↦
            huniq a (trans (sUnion_mem (sUnion_mem (hρ 0))) (fst_mem_sUnion_sUnion hab))
              b (trans (sUnion_mem (sUnion_mem (hρ 0))) (snd_mem_sUnion_sUnion hab))
              c (trans (sUnion_mem (sUnion_mem (hρ 0))) (snd_mem_sUnion_sUnion hac)) hab hac⟩,
          hpair⟩
      · rintro ⟨⟨hrel, huniq⟩, hpair⟩
        exact ⟨fun z hz ↦ let ⟨a, b, hze⟩ := hrel z hz
            ⟨a, trans (sUnion_mem (sUnion_mem (hρ 0))) (fst_mem_sUnion_sUnion (hze ▸ hz)),
             b, trans (sUnion_mem (sUnion_mem (hρ 0))) (snd_mem_sUnion_sUnion (hze ▸ hz)), hze⟩,
          fun a _ b _ c _ hab hac ↦ huniq a b c hab hac, hpair⟩

/-- Uniform requirement stating that `f` is a function from `ω` into `D`. -/
def fanFuncReq : Requirement.{u} where
  test _ _ f D _ _ := ZFSet.IsFunc ZFSet.omega.{u} D f
  uniform := by uform

/-- Every countable subset `D ⊆ X` (`X ∈ M.carrier`) in a `CaptureFan.System`
generic extension is covered by a countable subset `E ⊆ X` already in `M.carrier`
(by stem compatibility via `Stem.inter`). -/
theorem fan_outer_countable (F : CaptureFan.System M.carrier)
    (hK : IsGeneric F.poset H) (hX : X ∈ M.carrier)
    (hDm : D ∈ (M.extend F.poset hK).carrier) (hDsub : D ⊆ X)
    (hDcnt : IsCountableIn (M.extend F.poset hK).carrier D) :
    ∃ E ∈ M.carrier, E ⊆ X ∧ IsCountableIn M.carrier E ∧ D ⊆ E := by
  by_cases hempty : D = ∅
  · subst hempty
    refine ⟨∅, empty_mem M.carrier, fun _ h ↦ (ZFSet.notMem_empty _ h).elim, ?_, fun _ h ↦ h⟩
    exact isCountableIn_of_subset (empty_mem M.carrier) omega_mem
      (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) isCountableIn_omega
  obtain ⟨d₀, hd₀D⟩ : ∃ d, d ∈ D := by
    by_contra h
    push Not at h
    exact hempty (ZFSet.ext fun x ↦
      ⟨fun hx ↦ (h x hx).elim, fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩)
  have hd₀X : d₀ ∈ X := hDsub hd₀D
  have hsub : M.carrier ⊆ (M.extend F.poset hK).carrier :=
    subset_genericExtension F.poset hK.one_mem
  obtain ⟨f, hfm, hff, hfr⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn (M := (M.extend F.poset hK).carrier)
      hDm hDm (fun _ h ↦ h) hDcnt hd₀D
  obtain ⟨hfm', hfunc⟩ := (mem_funsIn omega_mem hDm).mp hfm
  obtain ⟨τD, hτDm, hτDn, hτDeq⟩ := hDm
  obtain ⟨τf, hτfm, hτfn, hτfeq⟩ := hfm'
  have hND : Name F.poset τD := ⟨hτDm, hτDn⟩
  have hNf : Name F.poset τf := ⟨hτfm, hτfn⟩
  have heN : Name F.poset (check F.poset.one ∅) :=
    ⟨check_mem F.poset.one_mem (empty_mem M.carrier), isName_check F.poset.one_mem_P ∅⟩
  obtain ⟨T₀, hT₀K, hT₀f⟩ := (fanFuncReq.truth hNf hND heN heN hK).mp (by
    rw [hτfeq, hτDeq]; exact hfunc)
  have hT₀P : T₀ ∈ F.poset.P := hK.subset hT₀K
  have hT₀m : T₀ ∈ M.carrier := trans F.poset.P_mem hT₀P
  have hfm_seq : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hPm : F.poset.P ∈ M.carrier := F.poset.P_mem
  have hlm : F.poset.le ∈ M.carrier := F.poset.le_mem
  have hcm : check F.poset.one ∅ ∈ M.carrier := check_mem F.poset.one_mem (empty_mem M.carrier)
  have hchk := definable2_check (M := M.carrier) F.poset.one_mem
  have hst := F.definable_stem
  have hfe := fanEvalReq.forced_term (V := M.carrier)
    (P := fun _ ↦ F.poset.P) (l := fun _ ↦ F.poset.le) (p := fun ρ ↦ ρ 0)
    (a := fun _ ↦ τf) (b := fun ρ ↦ ρ 1) (c := fun ρ ↦ ρ 2) (d := fun _ ↦ check F.poset.one ∅)
    (.const hPm) (.const hlm) (.var 0) (.const hτfm) (.var 1) (.var 2) (.const hcm)
  let domX := dom (check F.poset.one X)
  let domω := dom (check F.poset.one ZFSet.omega.{u})
  have hdXm : domX ∈ M.carrier := dom_mem (check_mem F.poset.one_mem hX)
  have hdωm : domω ∈ M.carrier := dom_mem (check_mem F.poset.one_mem omega_mem)
  let R (ns x : ZFSet.{u}) : Prop :=
    x ∈ X ∧ ∃ n ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
      ns = ZFSet.pair n s ∧
      ∃ T ∈ F.poset.P, F.poset.Le T T₀ ∧ F.Stem T s ∧
        fanEvalReq.Forced M.carrier F.poset.P F.poset.le T τf
          (check F.poset.one n) (check F.poset.one x) (check F.poset.one ∅)
  have hR_def : Definable2 M.carrier R := by
    have h : Definable2 M.carrier fun ns x ↦
        x ∈ X ∧ ∃ n ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
          ns = ZFSet.pair n s ∧
          ∃ T ∈ F.poset.P, F.poset.Le T T₀ ∧ F.Stem T s ∧
            ∃ xn ∈ domX, xn = check F.poset.one x ∧
            ∃ nn ∈ domω, nn = check F.poset.one n ∧
              fanEvalReq.Forced M.carrier F.poset.P F.poset.le T τf
                nn xn (check F.poset.one ∅) := by
      have hfe' : DefinablePred M.carrier fun ρ ↦
          fanEvalReq.Forced M.carrier F.poset.P F.poset.le (ρ 2) τf (ρ 0) (ρ 1)
            (check F.poset.one ∅) :=
        hfe.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)
      zfdef [CapturePatterns.le_def F.poset, hst, hchk, hfe']
    refine h.of_iff fun ρ _ ↦ and_congr_right fun _ ↦
      exists_congr fun n ↦ and_congr_right fun hn ↦
      exists_congr fun s ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun T ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, hf⟩; exact hf
    · intro hf
      refine ⟨check F.poset.one (ρ 1), mem_dom.mpr ⟨F.poset.one, mem_check.mpr ⟨ρ 1, ?_, rfl⟩⟩,
        rfl, check F.poset.one n, mem_dom.mpr ⟨F.poset.one, mem_check.mpr ⟨n, hn, rfl⟩⟩, rfl, hf⟩
      exact by assumption
  have huniq : ∀ ns x₁ x₂, R ns x₁ → R ns x₂ → x₁ = x₂ := by
    rintro ns x₁ x₂ ⟨hx₁, n, hn, s, -, rfl, T₁, hT₁P, hT₁0, hs₁, hf₁⟩
      ⟨hx₂, n', hn', s', -, heq, T₂, hT₂P, hT₂0, hs₂, hf₂⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨hIT, -⟩ := hs₁.inter hT₁P hs₂ hT₂P
    have hle₁ : F.poset.Le (T₁ ∩ T₂) T₁ :=
      F.le_iff.mpr ⟨hIT, hT₁P, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
    have hle₂ : F.poset.Le (T₁ ∩ T₂) T₂ :=
      F.le_iff.mpr ⟨hIT, hT₂P, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
    obtain ⟨K', hK', hmemK'⟩ := exists_generic M F.poset hIT
    have hT₁K' := hK'.upward hmemK' hT₁P hle₁
    have hT₂K' := hK'.upward hmemK' hT₂P hle₂
    have hnN : Name F.poset (check F.poset.one n) :=
      ⟨check_mem F.poset.one_mem (trans omega_mem hn), isName_check F.poset.one_mem_P n⟩
    have hx₁N : Name F.poset (check F.poset.one x₁) :=
      ⟨check_mem F.poset.one_mem (trans hX hx₁), isName_check F.poset.one_mem_P x₁⟩
    have hx₂N : Name F.poset (check F.poset.one x₂) :=
      ⟨check_mem F.poset.one_mem (trans hX hx₂), isName_check F.poset.one_mem_P x₂⟩
    have ht₁ := (fanEvalReq.truth hNf hnN hx₁N heN hK').mpr ⟨T₁, hT₁K', hf₁⟩
    have ht₂ := (fanEvalReq.truth hNf hnN hx₂N heN hK').mpr ⟨T₂, hT₂K', hf₂⟩
    rw [val_check hK'.one_mem n, val_check hK'.one_mem x₁] at ht₁
    rw [val_check hK'.one_mem n, val_check hK'.one_mem x₂] at ht₂
    have hp₁ := apply_eq_of_mem ht₁.1 ht₁.2
    have hp₂ := apply_eq_of_mem ht₂.1 ht₂.2
    exact hp₁.symm.trans hp₂
  let E := ZFSet.sep (fun x ↦ ∃ ns ∈ ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}),
    R ns x) X
  have hprod_m : ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) ∈ M.carrier :=
    prod_mem omega_mem hfm_seq
  have hEm : E ∈ M.carrier := sep_mem_of_definable (by zfdef [hR_def]) hX
  have hEcnt : IsCountableIn M.carrier E := by
    have hpc : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})) :=
      CapturePatterns.size_product 0 omega_mem hfm_seq isCountableIn_omega
        isCountableIn_finSeqs_omega
    let S := ZFSet.sep (fun ns ↦ ∃ x ∈ X, R ns x)
      (ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}))
    have hSm : S ∈ M.carrier := sep_mem_of_definable (by zfdef [hR_def]) hprod_m
    have hSc : IsCountableIn M.carrier S :=
      isCountableIn_of_subset hSm hprod_m ZFSet.sep_subset hpc
    obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable hSm hX hR_def
      fun ns hns ↦ (ZFSet.mem_sep.mp hns).2
    refine isCountableIn_of_subset hEm (ran_mem hgm) ?_
      (CapturePatterns.values_countable hSm hSc hgm hgf)
    intro x hx
    obtain ⟨-, ns, hnsP, hRnsx⟩ := ZFSet.mem_sep.mp hx
    have hnsS : ns ∈ S := ZFSet.mem_sep.mpr ⟨hnsP, x, (ZFSet.mem_sep.mp hx).1, hRnsx⟩
    have hgx : apply g ns = x := huniq ns (apply g ns) x (hgr ns hnsS) hRnsx
    exact mem_ran.mpr ⟨ns, hgx ▸ pair_apply_mem (isFunction_of_isFunc hgf)
      ((dom_eq_of_isFunc hgf).symm ▸ hnsS)⟩
  refine ⟨E, hEm, ZFSet.sep_subset, hEcnt, fun x hxD ↦ ?_⟩
  have hxX : x ∈ X := hDsub hxD
  obtain ⟨n, hn⟩ := mem_ran.mp hxD
  have hnω : n ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hfunc.1 hn)).1
  have hnN : Name F.poset (check F.poset.one n) :=
    ⟨check_mem F.poset.one_mem (trans omega_mem hnω), isName_check F.poset.one_mem_P n⟩
  have hxN : Name F.poset (check F.poset.one x) :=
    ⟨check_mem F.poset.one_mem (trans hX hxX), isName_check F.poset.one_mem_P x⟩
  obtain ⟨T₁, hT₁K, hf₁⟩ := (fanEvalReq.truth hNf hnN hxN heN hK).mp (by
    rw [hτfeq, val_check hK.one_mem n, val_check hK.one_mem x]
    exact ⟨isFunction_of_isFunc hfunc, hn⟩)
  obtain ⟨T, hTK, hTT₁, hTT₀⟩ := hK.directed hT₁K hT₀K
  obtain ⟨-, s, hs⟩ := F.mem_poset.mp (hK.subset hTK)
  have hfs := (fanEvalReq.forced_iff hNf hnN hxN heN (hK.subset hTK)).mpr fun K' hK' hTK' ↦
    (fanEvalReq.truth hNf hnN hxN heN hK').mpr ⟨T₁, hK'.upward hTK' (hK.subset hT₁K) hTT₁, hf₁⟩
  exact ZFSet.mem_sep.mpr ⟨hxX, ZFSet.pair n s,
    ZFSet.pair_mem_prod.mpr ⟨hnω, (F.mem_poset.mp (hK.subset hTK)).1.2.1 hs.1⟩,
    hxX, n, hnω, s, (F.mem_poset.mp (hK.subset hTK)).1.2.1 hs.1, rfl,
    T, hK.subset hTK, hTT₀, hs, hfs⟩

/-! ### First-coordinate projection of `fanProdPoset` -/

/-- The first-coordinate projection of a `fanProdPoset`-filter onto `P`. -/
def fanFst (P : ForcingPoset M.carrier) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p | p ∈ P.P ∧ ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
      ZFSet.pair p (ZFSet.pair s τ) ∈ H }

/-- Helper: every condition `(p, s, τ) ∈ fanCarrier P U_P` strengthens cleanly
to `(p', s, τ)` for any `P.Le p' p`. -/
theorem fanProd_strengthen_fst {hUn : Name P U_P}
    {hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_P)}
    (hc : ZFSet.pair p (ZFSet.pair s τ) ∈ (fanProdPoset P U_P hUn hfam).P)
    (hp' : p' ∈ P.P) (hlep : P.Le p' p) :
    (fanProdPoset P U_P hUn hfam).Le
      (ZFSet.pair p' (ZFSet.pair s τ)) (ZFSet.pair p (ZFSet.pair s τ)) := by
  obtain ⟨p₀, _, s₀, hs₀, τ₀, hτ₀, he, hf⟩ := mem_fanCarrier.mp hc
  obtain ⟨rfl, hr⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hr
  have hp := hlep.mem_right
  have hc' : ZFSet.pair p' (ZFSet.pair s τ) ∈ fanCarrier P U_P :=
    mem_fanCarrier.mpr ⟨p', hp', s, hs₀, τ, hτ₀, rfl,
      forced_fanCond (hUn := hUn) (hp := hp') (hs := hs₀) (hτ := hτ₀)
        fun G hG hp'G ↦
          fanCond_of_forced (hUn := hUn) (hs := hs₀) (hτ := hτ₀) hf hG
            (hG.upward hp'G hp hlep)⟩
  exact fanProd_le_iff.mpr ⟨hc', hc, p', hp', s, hs₀, τ, hτ₀,
    p, hp, s, hs₀, τ, hτ₀, rfl, rfl, hlep, fun _ h ↦ h,
    (forced_fanSub_iff (hq := hp') (hσ := hτ₀) (hτ := hτ₀)).mpr
      fun _ _ _ _ h ↦ h⟩

/-- The first-coordinate projection of a `fanProdPoset`-generic filter is `P`-generic. -/
theorem fanProd_fst_generic {hUn : Name P U_P}
    {hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_P)}
    (hH : IsGeneric (fanProdPoset P U_P hUn hfam) H) :
    IsGeneric P (fanFst P H) := by
  let F := fanProdPoset P U_P hUn hfam
  have hfilt : IsFilter P (fanFst P H) := by
    refine ⟨fun _ h ↦ h.1, ⟨P.one_mem_P, ∅, empty_mem_finSeqs_omega,
      fullTreeName P, fullTreeName_mem P, hH.one_mem⟩, ?_, ?_⟩
    · intro p q ⟨hp, s, hs, τ, hτ, hcH⟩ hq hpq
      have hc := hH.subset hcH
      have hone : ZFSet.pair q (ZFSet.pair ∅ (fullTreeName P)) ∈ F.P :=
        mem_fanCarrier.mpr ⟨q, hq, ∅, empty_mem_finSeqs_omega, fullTreeName P, fullTreeName_mem P,
          rfl, forced_fanCond (hUn := hUn) (hp := hq) (hs := empty_mem_finSeqs_omega)
            (hτ := fullTreeName_mem P) fun G hG _ ↦
              ⟨hfam G hG,
                by rw [val_fullTreeName hG]
                   exact (familySystem (hUn.value hG) (hfam G hG)).poset.one_mem_P,
                by rw [val_fullTreeName hG]
                   exact (familySystem (hUn.value hG) (hfam G hG)).stem_full⟩⟩
      have hle : F.Le (ZFSet.pair p (ZFSet.pair s τ))
          (ZFSet.pair q (ZFSet.pair ∅ (fullTreeName P))) :=
        fanProd_le_iff.mpr ⟨hc, hone, p, hp, s, hs, τ, hτ, q, hq, ∅, empty_mem_finSeqs_omega,
          fullTreeName P, fullTreeName_mem P, rfl, rfl, hpq,
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
          (forced_fanSub_iff (hq := hp) (hσ := hτ) (hτ := fullTreeName_mem P)).mpr fun _ hG _ ↦ by
            rw [val_fullTreeName hG]; exact val_nicePool_sub hG hτ⟩
      exact ⟨hq, ∅, empty_mem_finSeqs_omega, fullTreeName P, fullTreeName_mem P,
        hH.upward hcH hone hle⟩
    · intro p₁ p₂ ⟨_, s₁, _, τ₁, _, h₁⟩ ⟨_, s₂, _, τ₂, _, h₂⟩
      obtain ⟨c, hcH, hle₁, hle₂⟩ := hH.directed h₁ h₂
      obtain ⟨r, hr, t, ht, σ, hσ, rfl, -⟩ := mem_fanCarrier.mp (hH.subset hcH)
      obtain ⟨-, -, r', _, t', _, σ', _, p₁', _, s₁', _, τ₁', _, he₁, he₁', hle₁p, -, -⟩ :=
        fanProd_le_iff.mp hle₁
      obtain ⟨rfl, h1⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, h1'⟩ := ZFSet.pair_inj.mp he₁'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
      obtain ⟨-, -, r'', _, t'', _, σ'', _, p₂', _, s₂', _, τ₂', _, he₂, he₂', hle₂p, -, -⟩ :=
        fanProd_le_iff.mp hle₂
      obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      obtain ⟨rfl, h2'⟩ := ZFSet.pair_inj.mp he₂'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2'
      exact ⟨r, ⟨hr, t, ht, σ, hσ, hcH⟩, hle₁p, hle₂p⟩
  refine ⟨hfilt, fun D hDm hDd ↦ ?_⟩
  let D' := ZFSet.sep (fun c ↦ ∃ p ∈ D, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
    c = ZFSet.pair p (ZFSet.pair s τ)) F.P
  have hPm := P.P_mem
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hnp := nicePool_mem P
  have hD'm : D' ∈ M.carrier := sep_mem_of_definable (by zfdef) F.P_mem
  have hD'd : F.IsDense D' := by
    intro c hc
    obtain ⟨p, hp, s, hs, τ, hτ, rfl, -⟩ := mem_fanCarrier.mp hc
    obtain ⟨p', hp'D, hp'p⟩ := hDd p hp
    have hp'P := hp'p.mem_left
    have hle := fanProd_strengthen_fst hc hp'P hp'p
    exact ⟨ZFSet.pair p' (ZFSet.pair s τ),
      ZFSet.mem_sep.mpr ⟨hle.mem_left, p', hp'D, s, hs, τ, hτ, rfl⟩, hle⟩
  obtain ⟨c, hcH, hcD'⟩ := hH.meets_dense D' hD'm hD'd
  obtain ⟨-, p, hpD, s, hs, τ, hτ, rfl⟩ := ZFSet.mem_sep.mp hcD'
  have hpP : p ∈ P.P := (mem_fanCarrier.mp (hH.subset hcH)).elim fun p' ⟨hp', _, _, _, _, he, _⟩ ↦
    (ZFSet.pair_inj.mp he).1 ▸ hp'
  exact ⟨p, ⟨hpP, s, hs, τ, hτ, hcH⟩, hpD⟩

end TopologyByExample.Forcing.CaptureTheta
