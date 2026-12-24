/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanPureEval
public import TopologyByExample.Forcing.CaptureTheta.FanCodeEval
public import TopologyByExample.Forcing.CaptureTheta.FanQuotient
public import TopologyByExample.Forcing.CaptureTheta.FanNames
public import TopologyByExample.Forcing.CaptureTheta.FamilyLimits
public import TopologyByExample.Forcing.CaptureTheta.ReadTable
public import TopologyByExample.Forcing.CaptureTheta.ReadingFan

/-!
# Assembling the Laver-fan (`L`) step on `ReadTableTower`

Using the verified building blocks in `FanPureEval`, `FanCodeEval`, `FanPureK1`,
`FanQuotient`, `FanNames`, `FamilyLimits`, `FanReadAll`, `TupleFan`, and
`ReadTable`, this file supplies:
1. `largeTransfer_zero` and `largeTransfer_pos`: thin wrappers adapting
   `FanPureEval.familyLift_large_transfer_{zero,pos}` to `LargeTransfer`.
2. `fan_hcode_nonpos`: non-positive Cantor codes in `M[G_n][K_n]` miss
   `dropFirst n k z_{n+k}` in `M[G_{n+k}][K_{n+k}]` (via `evalCodeOn_iff_pureK1`,
   `fan_nonpos_covered_ground`, and `pureK1_false_of_avoid`).
3. `fan_hcode_pos_of_avoid`: helper giving the regular-open condition `evalRO`
   for any positive Cantor code, plus `fan_hquot_of_code_eval` wrapping
   `FanQuotient.fan_hquot_of_forced_map`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration CaptureGuides CaptureFrame CaptureEvents
open CaptureFan Capture.Trace

variable {M : CTM.{u}} {X : ZFSet.{u}}

/-! ### 1. `LargeTransfer` wrappers around `FanPureEval` -/

/-- Package `FanPureEval.familyLift_large_transfer_zero` as `LargeTransfer`. -/
theorem largeTransfer_zero
    {W₀ W₁ : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W₁]
    {S U₀ y : ZFSet.{u}} {k : ℕ}
    {F₀ : CaptureFan.System W₀} {F₁ : CaptureFan.System W₁}
    (hW₀W₁ : W₀ ⊆ W₁) (hBase : CaptureFrame.Base W₀ X S)
    (hXsub : X ⊆ cantorRealsIn W₀) (hsec : Sections W₀ X)
    (hU₀m : U₀ ∈ W₀) (hU₀ : IsFamily W₀ U₀)
    (hMeas : ∀ v ∈ finSeqs ZFSet.omega.{u}, Measurable S (tests W₀ X S) (fanAt U₀ v))
    (hk : 0 < k)
    (hF₀_eq : ∀ v ∈ finSeqs ZFSet.omega.{u}, F₀.fan v = fanAt U₀ v)
    (hF₁_eq : ∀ v ∈ finSeqs ZFSet.omega.{u},
      F₁.fan v = liftUltraOfPairs W₁ y (pairOfUltraC W₀ X (fanAt U₀ v) k) k)
    (hy : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k))
    (hnonpos : ∀ C D, C ∈ W₀ → HasEval W₀ X (zfNat k) C D →
      ¬ Positive W₀ X (zfNat k) D → ¬ evalCodeOn W₁ k C y) :
    LargeTransfer W₀ W₁ F₀ F₁ X y k := by
  intro v hv R hR B hB hL C_B hCBm hB_ev C_seq hCs_mem hCs_ev hCBy
  have hlt := familyLift_large_transfer_zero hW₀W₁ hBase hXsub hsec hU₀m hU₀ hMeas hk hv
    hR hB (fun t ht htB ↦ by
      have := hL t ht htB
      have hU := hF₀_eq v hv
      exact hU ▸ this)
    hCBm hB_ev hCs_mem hCs_ev hy hnonpos hCBy
  rwa [← hF₁_eq v hv] at hlt

set_option linter.longDeclaration false in
/-- Package `FanPureEval.familyLift_large_transfer_pos` as `LargeTransfer`. -/
theorem largeTransfer_pos
    {W_base W₀ W₁ : Set ZFSet.{u}} [TransitiveModel W_base] [TransitiveModel W₀]
    [TransitiveModel W₁]
    {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    {S U₀ f_read z_n z_nk y : ZFSet.{u}} {n k : ℕ}
    {F₀ : CaptureFan.System W₀} {F₁ : CaptureFan.System W₁}
    (hccc : HasCCC M.carrier P) (hMWb : M.carrier ⊆ W_base)
    (hG : IsGeneric P G) (hWbW₀ : W_base ⊆ W₀) (hW₀_eq : W₀ = (M.extend P hG).carrier)
    (hW₀W₁ : W₀ ⊆ W₁)
    (hBase : CaptureFrame.Base W_base X S)
    (hXsub : X ⊆ cantorRealsIn W_base) (hsec : Sections W_base X)
    (hU₀m : U₀ ∈ W_base) (hU₀ : IsFamily W_base U₀)
    (hMeas : ∀ v ∈ finSeqs ZFSet.omega.{u}, Measurable S (tests W_base X S) (fanAt U₀ v))
    (hn : 0 < n) (hk : 0 < k)
    (hf_mem : f_read ∈ W_base)
    (hf_func : ZFSet.IsFunc P.P (powersetIn W_base (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ P.P,
      ∃ D ∈ W_base, HasEval W_base (cantorRealsIn W_base) (zfNat n) (apply f_read q) D)
    (hf_read : ∀ q ∈ P.P, q ∈ G ↔ evalCodeOn W₀ n (apply f_read q) z_n)
    (hz_n : z_n ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n))
    (hz_nk : z_nk ∈ tuples W₁ (cantorRealsIn W₁) (zfNat (n + k)))
    (hconcat : concatTuple n k z_n y = z_nk)
    (hnonpos_0 : ∀ C D, C ∈ W_base → HasEval W_base X (zfNat n) C D →
      ¬ Positive W_base X (zfNat n) D → ¬ evalCodeOn W₀ n C z_n)
    (hcov_0 : ∀ A ∈ powersetIn W₀ ZFSet.omega.{u},
      ∃ R' ∈ funsIn W_base ZFSet.omega.{u} (borel W_base X (zfNat n)),
        ∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
          ∃ C ∈ W_base, ∃ D ∈ W_base, HasEval W_base (cantorRealsIn W_base) (zfNat n) C D ∧
            D ∩ tuples W_base X (zfNat n) = apply R' m ∧ evalCodeOn W₀ n C z_n)
    (hF₀_eq : ∀ v ∈ finSeqs ZFSet.omega.{u},
      F₀.fan v = fanAt (familyLift W₀ z_n (pairOfUltraFam W_base X U₀ n) n) v)
    (hF₁_eq : ∀ v ∈ finSeqs ZFSet.omega.{u},
      F₁.fan v = liftUltraOfPairs W₁ z_nk (pairOfUltraC W_base X (fanAt U₀ v) (n + k)) (n + k))
    (hy : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k))
    (hnonpos_1 : ∀ C D, C ∈ W₀ → HasEval W₀ X (zfNat k) C D →
      ¬ Positive W₀ X (zfNat k) D → ¬ evalCodeOn W₁ k C y) :
    LargeTransfer W₀ W₁ F₀ F₁ X y k := by
  intro v hv R hR B hB hL C_B hCBm hB_ev C_seq hCs_mem hCs_ev hCBy
  have hlt := familyLift_large_transfer_pos hccc hMWb hG hWbW₀ hW₀_eq hW₀W₁ hBase hXsub hsec
    hU₀m hU₀ hMeas hn hk hv hf_mem hf_func hf_ev hf_read hz_n hz_nk hconcat hnonpos_0 hcov_0
    hR hB (fun t ht htB ↦ by
      have := hL t ht htB
      have hU := hF₀_eq v hv
      exact hU ▸ this)
    hCBm hB_ev hCs_mem hCs_ev hy hnonpos_1 hCBy
  rwa [← hF₁_eq v hv] at hlt

/-! ### 2. `hcode_nonpos` for a fan step -/

/-- If `K₀` is generic for `F₀.poset` over `M₀` and `eval (tuples M₀ X k) E K₀`
misses all distinct `k`-tuples avoiding a ground countable `E₀ ∈ M₀`, then some
`q₀ ∈ K₀` forces this avoidance for every `r ≤ q₀`. -/
theorem exists_cond_forcing_avoid {M₀ : CTM.{u}}
    {F₀ : CaptureFan.System M₀.carrier} {K₀ : Set ZFSet.{u}}
    (hK₀ : IsGeneric F₀.poset K₀)
    {E E₀ : ZFSet.{u}} {k : ℕ}
    (hX : X ∈ M₀.carrier) (hE : CaptureEvents.Borel F₀.poset X (zfNat k) E)
    (hE₀m : E₀ ∈ M₀.carrier)
    (hmiss : ∀ t ∈ tuples M₀.carrier X (zfNat k), Distinct (zfNat k) t →
      CaptureVertices.Avoids (zfNat k) t E₀ → t ∉ eval (tuples M₀.carrier X (zfNat k)) E K₀) :
    ∃ q₀ ∈ K₀, ∀ r ∈ F₀.poset.P, F₀.poset.Le r q₀ →
      ∀ t ∈ tuples M₀.carrier X (zfNat k), Distinct (zfNat k) t →
        CaptureVertices.Avoids (zfNat k) t E₀ → ¬ CaptureEvents.Forces F₀.poset E r t := by
  let P := F₀.poset
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ M₀.carrier := TransitiveModel.trans (M := M₀.carrier) omega_mem hkw
  have hTx : tuples M₀.carrier X (zfNat k) ∈ M₀.carrier := tuples_mem _ hX _ hkv
  have hEm : E ∈ M₀.carrier := hE.toCode.mem
  have hPm : P.P ∈ M₀.carrier := P.P_mem
  have hdef_dist : Definable1 M₀.carrier fun t ↦ Distinct (zfNat k) t := by
    unfold Distinct; zfdef [def_app, app_mem]
  have hdef_av : Definable1 M₀.carrier fun t ↦ CaptureVertices.Avoids (zfNat k) t E₀ := by
    unfold CaptureVertices.Avoids; zfdef [def_app, app_mem]
  let D : ZFSet.{u} := ZFSet.sep (fun p ↦
    (∀ r ∈ P.P, P.Le r p → ∀ t ∈ tuples M₀.carrier X (zfNat k),
      Distinct (zfNat k) t → CaptureVertices.Avoids (zfNat k) t E₀ →
        ¬ CaptureEvents.Forces P E r t) ∨
    (∃ t ∈ tuples M₀.carrier X (zfNat k),
      Distinct (zfNat k) t ∧ CaptureVertices.Avoids (zfNat k) t E₀ ∧
        CaptureEvents.Forces P E p t)) P.P
  have hDm : D ∈ M₀.carrier := sep_mem_of_definable (by
    zfdef [definable_le P, hdef_dist, hdef_av, def_forces P]) hPm
  have hDd : P.IsDense D := fun p hp ↦ by
    by_cases h : ∃ r ∈ P.P, P.Le r p ∧ ∃ t ∈ tuples M₀.carrier X (zfNat k),
        Distinct (zfNat k) t ∧ CaptureVertices.Avoids (zfNat k) t E₀ ∧
          CaptureEvents.Forces P E r t
    · obtain ⟨r, hr, hrp, t, ht, hd, ha, hf⟩ := h
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr ⟨t, ht, hd, ha, hf⟩⟩, hrp⟩
    · push Not at h
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl fun r hr hrp t ht hd ha ↦ h r hr hrp t ht hd ha⟩,
        P.le_refl p hp⟩
  obtain ⟨q₀, hq₀K, hq₀D⟩ := hK₀.meets_dense D hDm hDd
  rcases (ZFSet.mem_sep.mp hq₀D).2 with hall | ⟨t, ht, hd, ha, hf⟩
  · exact ⟨q₀, hq₀K, hall⟩
  · exfalso
    let D' : ZFSet.{u} := ZFSet.sep (fun r ↦ At E r t ∨ ¬ P.Compat r q₀) P.P
    have hD'm : D' ∈ M₀.carrier := by
      have _ : q₀ ∈ M₀.carrier := TransitiveModel.trans (M := M₀.carrier) hPm (hK₀.subset hq₀K)
      have _ : t ∈ M₀.carrier := TransitiveModel.trans (M := M₀.carrier) hTx ht
      have h1 : Definable1 M₀.carrier fun r ↦ At E r t := by zfdef [def_at (V := M₀.carrier)]
      have h2 : Definable1 M₀.carrier fun r ↦ ∃ u ∈ P.P, P.Le u r ∧ P.Le u q₀ := by
        zfdef [definable_le P]
      exact sep_mem_of_definable ((h1.or h2.not).of_iff fun _ _ ↦ Iff.rfl) hPm
    have hD'd : P.IsDense D' := fun p hp ↦ by
      by_cases hc : P.Compat p q₀
      · obtain ⟨u, hu, hup, huq⟩ := hc
        obtain ⟨r, hr, hru, hat⟩ := hf u hu huq
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl hat⟩, hru.trans hup⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr hc⟩, P.le_refl p hp⟩
    obtain ⟨r, hrK, hrD'⟩ := hK₀.meets_dense D' hD'm hD'd
    rcases (ZFSet.mem_sep.mp hrD').2 with hat | hnc
    · exact hmiss t ht hd ha (ZFSet.mem_sep.mpr ⟨ht, r, hrK, hat⟩)
    · obtain ⟨u, hu, hur, huq⟩ := hK₀.directed hrK hq₀K
      exact hnc ⟨u, hK₀.subset hu, hur, huq⟩

set_option linter.longDeclaration false in
/-- `hcode_nonpos` for a fan step: given `LargeTransfer` and ground
`hnonpos_ground`, every non-positive Cantor code in `M₀[K₀]` misses `y` in `W_ev`. -/
theorem fan_hcode_nonpos
    {M₀ : CTM.{u}} {W₁ W_ev : Set ZFSet.{u}}
    [TransitiveModel W₁] [TransitiveModel W_ev]
    {F₀ : CaptureFan.System M₀.carrier} {F₁ : CaptureFan.System W₁}
    {K₀ K₁ : Set ZFSet.{u}}
    (hK₀ : IsGeneric F₀.poset K₀) (hK₁ : IsGeneric F₁.poset K₁)
    (hb_eq : branch K₁ = branch K₀)
    {C D y : ZFSet.{u}} {k : ℕ}
    (hW₀W₁ : M₀.carrier ⊆ W₁) (hW₁Wev : W₁ ⊆ W_ev)
    (hK₀Wev : (M₀.extend F₀.poset hK₀).carrier ⊆ W_ev)
    (hX : X ∈ M₀.carrier) (hXsub : X ⊆ cantorRealsIn M₀.carrier)
    (hTrace : TraceCCC M₀.carrier X)
    (hLim : CaptureRank.Limits F₀ X (zfNat k))
    (htr : 0 < k → LargeTransfer M₀.carrier W₁ F₀ F₁ X y k)
    (hy : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k))
    (hnonpos_g : ∀ C' D', C' ∈ M₀.carrier → HasEval M₀.carrier X (zfNat k) C' D' →
      ¬ Positive M₀.carrier X (zfNat k) D' → ¬ evalCodeOn W₁ k C' y)
    (hC : C ∈ (M₀.extend F₀.poset hK₀).carrier)
    (hCD : HasEval (M₀.extend F₀.poset hK₀).carrier X (zfNat k) C D)
    (hnp : ¬ Positive (M₀.extend F₀.poset hK₀).carrier X (zfNat k) D) :
    ¬ evalCodeOn W_ev k C y := by
  let N₀ := M₀.extend F₀.poset hK₀
  have hsub₀ : M₀.carrier ⊆ N₀.carrier := subset_genericExtension F₀.poset hK₀.one_mem
  have hX₀ : X ∈ N₀.carrier := hsub₀ hX
  have hXsub₀ : X ⊆ cantorRealsIn N₀.carrier := hXsub.trans (cantorRealsIn_sub_of_subset hsub₀)
  by_cases hk0 : k = 0
  · subst hk0
    have hD_empty : D = ∅ := by
      ext t
      refine ⟨fun htD ↦ ?_, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
      exfalso; apply hnp
      intro E hEm hEX hEc
      have htT : t ∈ tuples N₀.carrier X (zfNat 0) := by
        obtain ⟨_, _, Ev, _, _, _, _, _, hce, hd0, hval⟩ := hCD
        rw [← hval] at htD
        rcases hce.node ∅ hd0 with ⟨i, hi, _, _, _, _, _, _⟩ | ⟨_, _, _, hE⟩ | ⟨_, _, hE⟩
        · exact (ZFSet.notMem_empty i hi).elim
        · rw [hE] at htD; exact (CaptureTraces.mem_neg.mp htD).1
        · rw [hE] at htD; exact (ZFSet.mem_sep.mp htD).1
      exact ⟨t, htT, fun i hi ↦ (ZFSet.notMem_empty i hi).elim,
        fun i hi ↦ (ZFSet.notMem_empty i hi).elim, htD⟩
    intro hev
    have ⟨_, hCD_ev⟩ := hCD.2.2
    -- Lift `hCD` to `W_ev` using `hasEval_cantor_lift` on `HasEval N₀ X 0 C D`.
    have hDb : D ∈ borel N₀.carrier X (zfNat 0) :=
      hCD.borel hX₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
    have hCD_c : ∃ B ∈ N₀.carrier, HasEval N₀.carrier (cantorRealsIn N₀.carrier) (zfNat 0) C B ∧
        B ∩ tuples N₀.carrier X (zfNat 0) = D := by
      obtain ⟨hCsub, hdet, Ev, hEvm, α, hαm, r, hrm, hce, hd0, hval⟩ := hCD
      have h0T : ∀ {t}, t ∈ tuples N₀.carrier X (zfNat 0) → t = ∅ := fun ht ↦
        ZFSet.ext fun z ↦ ⟨fun hz ↦ by
            obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp
              (((mem_tuples hX₀ (zfNat_mem_omega 0)).mp ht).1 hz)
            exact (ZFSet.notMem_empty i hi).elim,
          fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
      have hTc0 : tuples N₀.carrier (cantorRealsIn N₀.carrier) (zfNat 0) =
          tuples N₀.carrier X (zfNat 0) := by
        ext t; simp only [mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0),
          mem_tuples hX₀ (zfNat_mem_omega 0)]
        refine ⟨fun hf ↦ ⟨fun z hz ↦ by
              obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp (hf.1 hz)
              exact (ZFSet.notMem_empty i hi).elim,
            fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩,
          fun hf ↦ ⟨fun z hz ↦ by
              obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp (hf.1 hz)
              exact (ZFSet.notMem_empty i hi).elim,
            fun i hi ↦ (ZFSet.notMem_empty i hi).elim⟩⟩
      refine ⟨D, hval ▸ apply_mem hEvm (empty_mem N₀.carrier),
        ⟨hCsub, hdet, Ev, hEvm, α, hαm, r, hrm,
          ⟨hce.ord, hce.eFun, hce.rFun, hce.dom_eq, hce.rank_mem, fun s hs ↦ by
            rcases hce.node s hs with ⟨i, hi, _, _, _, _, _, _⟩ | h2 | h3
            · exact (ZFSet.notMem_empty i hi).elim
            · rw [hTc0]; exact .inr (.inl h2)
            · rw [hTc0]; exact .inr (.inr h3)⟩,
          hd0, hval⟩,
        by rw [hD_empty]; ext z; simp⟩
    obtain ⟨B, _, hCB, hBeq⟩ := hCD_c
    obtain ⟨BW, _, hBW⟩ := hasEval_cantor_lift hK₀Wev hC hCB
    have hy0 : y = ∅ := ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
          obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp
            (((mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mp hy).1 hz)
          exact (ZFSet.notMem_empty i hi).elim,
       fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
    have hy_in_BW : y ∈ BW := by
      obtain ⟨B', _, hB', hm⟩ := hev
      rwa [HasEval.unique hB' hBW] at hm
    have h0_in_B : (∅ : ZFSet.{u}) ∈ B := by
      rw [hy0] at hy_in_BW
      obtain ⟨_, _, Ev, _, α, _, r, _, hce, hd0, hval⟩ := hCB
      obtain ⟨_, _, EvW, _, _, _, _, _, hceW, hd0W, hvalW⟩ := hBW
      have h0_eval : ∀ β, ∀ s ∈ dom Ev, apply r s = β → s ∈ dom EvW →
          ((∅ : ZFSet.{u}) ∈ apply Ev s ↔ (∅ : ZFSet.{u}) ∈ apply EvW s) := by
        intro β
        induction β using ZFSet.inductionOn with
        | h β ih =>
          intro s hs hβ hsW
          rcases hce.node s hs with ⟨i, hi, _, _, _, _, _, _⟩ | ⟨hc, hsn, hr, hE⟩ |
              ⟨hc, hsn, hE⟩ <;>
          rcases hceW.node s hsW with ⟨i', hi', _, _, _, _, _, _⟩ | ⟨hc', hsn', _, hE'⟩ |
              ⟨hc', hsn', hE'⟩
          · exact (ZFSet.notMem_empty i hi).elim
          · exact (ZFSet.notMem_empty i hi).elim
          · exact (ZFSet.notMem_empty i hi).elim
          · exact (ZFSet.notMem_empty i' hi').elim
          · rw [hE, hE', CaptureTraces.mem_neg, CaptureTraces.mem_neg]
            have h0c : (∅ : ZFSet.{u}) ∈ tuples N₀.carrier (cantorRealsIn N₀.carrier) (zfNat 0) :=
              (mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mpr
                ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
                 fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
            have h0cW : (∅ : ZFSet.{u}) ∈ tuples W_ev (cantorRealsIn W_ev) (zfNat 0) :=
              (mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mpr
                ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
                 fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
            rw [and_iff_right h0c, and_iff_right h0cW]
            exact not_congr (ih _ (hβ ▸ hr) _ hsn rfl hsn')
          · exfalso; have := hCD.2.1 s _ _ hc hc'
            have := zfNat_injective this; omega
          · exact (ZFSet.notMem_empty i' hi').elim
          · exfalso; have := hCD.2.1 s _ _ hc' hc
            have := zfNat_injective this; omega
          · rw [hE, hE', ZFSet.mem_sep, ZFSet.mem_sep]
            have h0c : (∅ : ZFSet.{u}) ∈ tuples N₀.carrier (cantorRealsIn N₀.carrier) (zfNat 0) :=
              (mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mpr
                ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
                 fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
            have h0cW : (∅ : ZFSet.{u}) ∈ tuples W_ev (cantorRealsIn W_ev) (zfNat 0) :=
              (mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mpr
                ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
                 fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
            rw [and_iff_right h0c, and_iff_right h0cW]
            exact exists_congr fun m ↦ and_congr_right fun hm ↦
              ih _ (hβ ▸ (hsn m hm).2) _ (hsn m hm).1 rfl (hsn' m hm).1
      rw [← hval]
      exact (h0_eval _ ∅ hd0 rfl hd0W).mpr (hvalW.symm ▸ hy_in_BW)
    have h0_X : (∅ : ZFSet.{u}) ∈ tuples N₀.carrier X (zfNat 0) :=
      (mem_tuples hX₀ (zfNat_mem_omega 0)).mpr
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    have : (∅ : ZFSet.{u}) ∈ D := hBeq ▸ ZFSet.mem_inter.mpr ⟨h0_in_B, h0_X⟩
    rw [hD_empty] at this; exact ZFSet.notMem_empty _ this
  -- Positive arity `k > 0`.
  have hk : 0 < k := Nat.pos_of_ne_zero hk0
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hDb : D ∈ borel N₀.carrier X (zfNat k) :=
    hCD.borel hX₀ (TransitiveModel.trans omega_mem hkw)
  -- Express `C` as a Cantor-space evaluation in `N₀` (via `exists_cantor_code_of_borel`? No,
  -- `hCD` already gives `HasEval N₀ X k C D`, so lift `C` onto `cantorRealsIn N₀` directly!).
  have hCB_ex : ∃ B ∈ N₀.carrier,
      HasEval N₀.carrier (cantorRealsIn N₀.carrier) (zfNat k) C B ∧
      B ∩ tuples N₀.carrier X (zfNat k) = D := by
    obtain ⟨hCsub, hdet, Ev, hEvm, α, hαm, r, hrm, hce, hd0, hval⟩ := hCD
    obtain ⟨Ec, hEcm, hcec, hdomc⟩ := exists_eval_of_rank (W := N₀.carrier)
      cantorRealsIn_mem hkw hC (dom_mem hEvm) hαm hrm hce.ord hce.rFun hce.dom_eq
      (fun s hs ↦ hce.rank_mem s hs)
      (fun s hs ↦ by
        rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hc, _⟩ | ⟨hc, hsn, hr, _⟩ |
            ⟨hc, hsn, _⟩
        · exact .inl ⟨i, hi, j, hj, b, hb, hc⟩
        · exact .inr (.inl ⟨hc, hsn, hr⟩)
        · exact .inr (.inr ⟨hc, hsn⟩))
      hdet
    have htr_eq : ∀ β, ∀ s ∈ dom Ev, apply r s = β →
        apply Ec s ∩ tuples N₀.carrier X (zfNat k) = apply Ev s := by
      intro β
      induction β using ZFSet.inductionOn with
      | h β ih =>
        intro s hs hβ
        have hsc : s ∈ dom Ec := hdomc.symm ▸ hs
        rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hc, hEs⟩ | ⟨hc, hsn, hr, hEs⟩ |
            ⟨hc, hsn, hEs⟩ <;>
        rcases hcec.node s hsc with ⟨i', _, j', _, b', _, hc', hEc'⟩ | ⟨hc', hsn', _, hEc'⟩ |
            ⟨hc', hsn', hEc'⟩
        · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet _ _ _ hc hc')
          obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rw [hEs, hEc']; ext t; simp only [ZFSet.mem_inter, cylSet, ZFSet.mem_sep]
          exact ⟨fun ⟨⟨_, h⟩, ht⟩ ↦ ⟨ht, h⟩,
            fun ⟨ht, h⟩ ↦ ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ hkw ht, h⟩, ht⟩⟩
        · exfalso; have := hdet _ _ _ hc' hc
          have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
            this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          simp [zfNat] at hm
        · exfalso; have := hdet _ _ _ hc' hc
          have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
            this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
          exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)
        · exfalso; have := hdet _ _ _ hc hc'
          have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
            this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          simp [zfNat] at hm
        · rw [hEs, hEc']; ext t; simp only [ZFSet.mem_inter, CaptureTraces.mem_neg]
          have hsub_ih := ih _ (hβ ▸ hr) _ hsn rfl
          constructor
          · rintro ⟨⟨_, hn⟩, ht⟩
            exact ⟨ht, fun h ↦ hn (ZFSet.mem_inter.mp (hsub_ih.symm ▸ h)).1⟩
          · rintro ⟨ht, hn⟩
            exact ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ hkw ht,
              fun h ↦ hn (hsub_ih ▸ ZFSet.mem_inter.mpr ⟨h, ht⟩)⟩, ht⟩
        · exfalso; have := hdet _ _ _ hc hc'
          have := zfNat_injective this; omega
        · exfalso; have := hdet _ _ _ hc hc'
          have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
            this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
          exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)
        · exfalso; have := hdet _ _ _ hc' hc
          have := zfNat_injective this; omega
        · rw [hEs, hEc']; ext t; simp only [ZFSet.mem_inter, ZFSet.mem_sep]
          constructor
          · rintro ⟨⟨_, m, hm, htm⟩, ht⟩
            exact ⟨ht, m, hm,
              (ih _ (hβ ▸ (hsn m hm).2) _ (hsn m hm).1 rfl) ▸ ZFSet.mem_inter.mpr ⟨htm, ht⟩⟩
          · rintro ⟨ht, m, hm, htm⟩
            have hsub_ih := ih _ (hβ ▸ (hsn m hm).2) _ (hsn m hm).1 rfl
            exact ⟨⟨tuples_sub_cantor hX₀ hXsub₀ _ hkw ht,
              m, hm, (ZFSet.mem_inter.mp (hsub_ih.symm ▸ htm)).1⟩, ht⟩
    exact ⟨apply Ec ∅, apply_mem hEcm (empty_mem N₀.carrier),
      ⟨hCsub, hdet, Ec, hEcm, α, hαm, r, hrm, hcec, hdomc.symm ▸ hd0, rfl⟩,
      by rw [htr_eq _ ∅ hd0 rfl, hval]⟩
  obtain ⟨B, hBm, hCB, hBeq⟩ := hCB_ex
  obtain ⟨E, hEm, hEB, hEeval, hiff⟩ :=
    evalCodeOn_iff_pureK1 hK₀ hK₁ hb_eq hW₀W₁ hW₁Wev hK₀Wev hX hXsub hk hTrace hLim (htr hk)
      hy hnonpos_g hC hBm hCB
  rw [hiff]
  obtain ⟨E₀, hE₀m, hE₀X, hE₀c, hmiss⟩ := fan_nonpos_covered_ground F₀ hK₀ hX hkw hDb hnp
  obtain ⟨q₀, hq₀K, havoid⟩ := exists_cond_forcing_avoid hK₀ hX hEB hE₀m fun t ht hd ha hm ↦ by
    have htN : t ∈ tuples N₀.carrier X (zfNat k) := (tuples_ext hsub₀ hX hkw).symm ▸ ht
    have htB : t ∈ B := (ZFSet.mem_inter.mp (hEeval ▸ hm)).1
    exact hmiss t htN hd ha (hBeq ▸ ZFSet.mem_inter.mpr ⟨htB, htN⟩)
  rw [hb_eq]
  exact pureK1_false_of_avoid hK₀ hW₀W₁ hX hXsub hk hq₀K hE₀m hE₀X hE₀c havoid hy hnonpos_g

end TopologyByExample.Forcing.CaptureTheta
