/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Final.CutHelpers
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Symmetry
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Interface
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Final cut helpers: `fins` bounds, quotient generics, and compatibility equivalence

Provides `space_mono`, `fins_mem_space_of_powersets`, `generic_of_quotient_generic`,
`generic_iff_of_compat_iff`, `compat_iff_of_generic_iff`, and `bridge_fix_record_parts`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureSymmetry CaptureMixed CaptureStages CaptureCuts TreePoset

variable {M : CTM.{u}}

/-- Monotonicity of `heredCardLtIn` in the bounding cardinal. -/
theorem space_mono {V : Set ZFSet.{u}} [TransitiveModel V] {θ₁ θ₂ x : ZFSet.{u}}
    (h₁ : HThetaSize V θ₁) (h₂ : HThetaSize V θ₂) (hle : θ₁ ⊆ θ₂) (hx : x ∈ HThetaSpace V θ₁) :
    x ∈ HThetaSpace V θ₂ :=
  let ⟨hxm, μ, hμ₁, hinj⟩ := (mem_heredCardLtIn h₁.mem h₁.regular.1).mp hx
  (mem_heredCardLtIn h₂.mem h₂.regular.1).mpr ⟨hxm, μ, hle hμ₁, hinj⟩

/-- `nodes V, fins V ∈ HThetaSpace V θ` from the two powersets of `binPairs V`. -/
theorem fins_mem_space_of_powersets {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ : ZFSet.{u}} (hθ : HThetaSize V θ)
    (hPT : powersetIn V (binPairs V) ∈ HThetaSpace V θ)
    (_hPf : powersetIn V (ZFSet.prod (binPairs V) ZFSet.omega) ∈ HThetaSpace V θ) :
    nodes V ∈ HThetaSpace V θ ∧ fins V ∈ HThetaSpace V θ := by
  have hbpH := hθ.down hPT ((mem_powersetIn binPairs_mem).mpr ⟨binPairs_mem, subset_rfl⟩)
  have hnodesH : nodes V ∈ HThetaSpace V θ :=
    hθ.subset nodes_mem (hθ.prod (hθ.subset trees_mem hPT ZFSet.sep_subset) hbpH) fun _ hz ↦ by
      obtain ⟨T, hT, x, hxT, rfl⟩ := mem_nodes.mp hz
      exact ZFSet.pair_mem_prod.mpr
        ⟨hT, ((mem_powersetIn binPairs_mem).mp (ZFSet.mem_sep.mp hT).1).2 hxT⟩
  have hfsH := hθ.finSeqs hnodesH
  have hdef_ran : Definable2 V fun f s ↦ s = ran f :=
    ((by zfdef : Definable2 V fun f s ↦ ∀ x ∈ V, x ∈ s ↔ ∃ m ∈ V, ZFSet.pair m x ∈ f)).of_iff
      fun ρ hρ ↦ ⟨fun hiff ↦ ZFSet.ext fun x ↦ by
          rw [mem_ran]
          by_cases hx : x ∈ V
          · exact (hiff x hx).trans
              ⟨fun ⟨m, _, hm⟩ ↦ ⟨m, hm⟩,
               fun ⟨m, hm⟩ ↦ ⟨m, trans (trans (trans (hρ 0) hm)
                 (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl), hm⟩⟩
          · exact ⟨fun h ↦ (hx (trans (hρ 1) h)).elim, fun ⟨_, hm⟩ ↦
              (hx (trans (trans (trans (hρ 0) hm) (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_pair.mpr (.inr rfl)))).elim⟩,
        fun he x _ ↦ by
          rw [he, mem_ran]
          exact ⟨fun ⟨m, hm⟩ ↦ ⟨m, trans (trans (trans (hρ 0) hm)
            (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl), hm⟩,
            fun ⟨m, _, hm⟩ ↦ ⟨m, hm⟩⟩⟩
  have hex_seq : ∀ s ∈ fins V, ∃ f ∈ finSeqs (nodes V), ran f = s := fun s hs ↦ by
    obtain ⟨hsn, hsf⟩ := mem_fins.mp hs
    classical
    let l := hsf.toFinset.toList
    let f := ZFSet.range fun i : Fin l.length ↦ ZFSet.pair (zfNat i.val) l[i]
    have hfV : f ∈ V := by
      have heq : (List.ofFn fun i : Fin l.length ↦ ZFSet.pair (zfNat i.val) l[i]).foldr
          insert ∅ = f := ZFSet.ext fun p ↦ by
        rw [mem_list_foldr_insert, List.mem_ofFn, ZFSet.mem_range]
      exact heq ▸ list_foldr_insert_mem _ fun _ hp ↦ by
        obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
        exact pair_mem (trans omega_mem (zfNat_mem_omega i.val))
          (trans nodes_mem (hsn ((Set.Finite.mem_toFinset hsf).mp
            (Finset.mem_toList.mp (List.getElem_mem i.isLt)))))
    refine ⟨f, mem_finSeqs.mpr ⟨zfNat l.length, zfNat_mem_omega l.length,
      ⟨fun _ hp ↦ let ⟨i, he⟩ := ZFSet.mem_range.mp hp
        he ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt,
          hsn ((Set.Finite.mem_toFinset hsf).mp (Finset.mem_toList.mp (List.getElem_mem i.isLt)))⟩,
       fun _ hm ↦ by
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l.length) hm)
        have hi : i < l.length := zfNat_mem_iff.mp hm
        exact ⟨l[i], ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩, fun _ hy ↦ by
          obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hy
          obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj
          have hj_eq : j = ⟨i, hi⟩ := Fin.ext (zfNat_injective h1)
          subst hj_eq; exact h2.symm⟩⟩⟩,
      ZFSet.ext fun x ↦ by
        rw [mem_ran]
        exact ⟨fun ⟨_, hm⟩ ↦ let ⟨i, he⟩ := ZFSet.mem_range.mp hm
            (ZFSet.pair_inj.mp he).2 ▸ (Set.Finite.mem_toFinset hsf).mp
              (Finset.mem_toList.mp (List.getElem_mem i.isLt)),
          fun hx ↦ by
            obtain ⟨i, hi, e⟩ := List.mem_iff_getElem.mp
              (Finset.mem_toList.mpr ((Set.Finite.mem_toFinset hsf).mpr hx))
            exact ⟨zfNat i, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, congrArg (ZFSet.pair (zfNat i)) e⟩⟩⟩⟩
  have hsurj : HasSurjectionIn V (finSeqs (nodes V)) (fins V) :=
    ⟨ZFSet.pairSep (fun f s ↦ s = ran f) (finSeqs (nodes V)) (fins V),
     pairSep_mem hdef_ran (finSeqs_mem_of_mem nodes_mem) fins_mem,
     ⟨fun _ hp ↦ let ⟨_, ha, _, hb, he, _⟩ := ZFSet.mem_pairSep.mp hp
        he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
      fun f hf ↦ by
        obtain ⟨n, hn, hfF⟩ := mem_finSeqs.mp hf
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
        have hran : ran f ∈ fins V := mem_fins.mpr
          ⟨fun _ hx ↦ let ⟨_, hm⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hfF.1 hm)).2,
           ((Set.finite_univ : (Set.univ : Set (Fin k)).Finite).image
             fun i ↦ apply f (zfNat i.val)).subset fun _ hx ↦ by
               obtain ⟨m, hm⟩ := mem_ran.mp hx
               have hm' := (ZFSet.pair_mem_prod.mp (hfF.1 hm)).1
               obtain ⟨i, rfl⟩ := mem_omega_iff.mp
                 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hm')
               exact ⟨⟨i, zfNat_mem_iff.mp hm'⟩, trivial,
                 apply_eq_of_mem (isFunction_of_isFunc hfF) hm⟩⟩
        exact ⟨ran f, Filling.pair_mem_pairSep.mpr ⟨hf, hran, rfl⟩,
          fun _ hs ↦ (Filling.pair_mem_pairSep.mp hs).2.2⟩⟩,
     fun s hs ↦ let ⟨f, hff, hrf⟩ := hex_seq s hs
       ⟨f, hff, Filling.pair_mem_pairSep.mpr ⟨hff, hs, hrf.symm⟩⟩⟩
  obtain ⟨-, μ, hμθ, hμInj⟩ := (mem_heredCardLtIn hθ.mem hθ.regular.1).mp hfsH
  exact ⟨hnodesH, hθ.of_subset fins_mem
    (fun s hs ↦ hθ.subset (trans fins_mem hs) hnodesH (mem_fins.mp hs).1)
    ⟨μ, hμθ, hasInjectionIn_trans fins_mem (finSeqs_mem_of_mem nodes_mem) (trans hθ.mem hμθ)
      (hasInjectionIn_of_hasSurjectionIn fins_mem (finSeqs_mem_of_mem nodes_mem) hsurj)
      (hasInjectionIn_trans (finSeqs_mem_of_mem nodes_mem)
        (tc_mem (finSeqs_mem_of_mem nodes_mem)) (trans hθ.mem hμθ)
        (hasInjectionIn_of_subset (finSeqs_mem_of_mem nodes_mem) (subset_tc _)) hμInj)⟩⟩

/-- Any generic for `quotient c hG` is also generic for `Q`, projecting back to `G`. -/
theorem generic_of_quotient_generic {P Q : ForcingPoset M.carrier}
    (c : Cut P Q) {G H : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hH : IsGeneric (quotient c hG) H) :
    ∃ _hHQ : IsGeneric Q H, part P H = G := by
  have hQsub : ∀ p ∈ H, p ∈ Q.P := fun p hp ↦ ((mem_residual hG).mp (hH.subset hp)).1
  have hsub := subset_genericExtension P hG.one_mem
  have hdef_cp {U : Set ZFSet.{u}} [TransitiveModel U] (R : ForcingPoset U) :
      Definable2 U fun a b ↦ R.Compat a b := by
    have := R.P_mem; have := R.le_mem; unfold ForcingPoset.Compat ForcingPoset.Le; zfdef
  have hdef_le {U : Set ZFSet.{u}} [TransitiveModel U] (R : ForcingPoset U) :
      Definable2 U fun a b ↦ R.Le a b := by
    have := R.le_mem; unfold ForcingPoset.Le; zfdef
  have hdef_red : Definable2 M.carrier fun r d ↦ Reduces P Q r d := by
    have := P.P_mem; have := P.le_mem; have := Q.P_mem; have := Q.le_mem
    unfold Reduces ForcingPoset.Compat ForcingPoset.Le; zfdef
  have hfil : IsFilter Q H :=
    ⟨hQsub, hH.one_mem,
     fun p q hp hq hpq ↦ by
       obtain ⟨-, r, hrG, hred⟩ := (mem_residual hG).mp (hH.subset hp)
       have hres : q ∈ residual P Q G := (mem_residual hG).mpr
         ⟨hq, r, hrG, mem_shadow.mpr ⟨hG.subset hrG, fun u hu hur ↦
           let ⟨w, hw, hwu, hwp⟩ := (mem_shadow.mp hred).2 u hu hur
           ⟨w, hw, hwu, hwp.trans hpq⟩⟩⟩
       exact hH.upward hp hres ((quotient_le c hG).mpr ⟨hH.subset hp, hres, hpq⟩),
     fun p q hp hq ↦ let ⟨r, hr, h1, h2⟩ := hH.directed hp hq
       ⟨r, hr, ((quotient_le c hG).mp h1).2.2, ((quotient_le c hG).mp h2).2.2⟩⟩
  refine ⟨⟨hfil, fun D hDM hDd ↦ ?_⟩, Set.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩⟩
  · have hD'm : D ∩ residual P Q G ∈ (M.extend P hG).carrier :=
      @inter_mem _ (M.extend P hG).model _ _ (hsub hDM) (residual_mem Q hG)
    obtain ⟨d, hdH, hdD⟩ := hH.meets_dense (D ∩ residual P Q G) hD'm fun q hq ↦ by
      obtain ⟨hqQ, r₀, hr₀G, hr₀red⟩ := (mem_residual hG).mp hq
      have hSm : ZFSet.sep (fun r ↦ (∃ d ∈ D, Q.Le d q ∧ Reduces P Q r d) ∨
          ¬ P.Compat r r₀) P.P ∈ M.carrier := by
        have := P.P_mem; have := P.le_mem; have := Q.P_mem; have := Q.le_mem
        have := trans Q.P_mem hqQ; have := trans P.P_mem (hG.subset hr₀G)
        exact sep_mem_of_definable (by zfdef [hdef_red, hdef_cp P, hdef_le Q]) P.P_mem
      obtain ⟨r, hrG, hrS⟩ := hG.meets_dense _ hSm fun u huP ↦ by
        by_cases hc : P.Compat u r₀
        · obtain ⟨v, hvP, hvu, hvr₀⟩ := hc
          obtain ⟨w, hwQ, hwv, hwq⟩ := (mem_shadow.mp hr₀red).2 v hvP hvr₀
          obtain ⟨d, hdD, hdw⟩ := hDd w hwQ
          obtain ⟨K, hK, hdK⟩ := exists_generic M Q hdw.mem_left
          obtain ⟨r, hrK, hred⟩ := c.reduction hK hdK
          obtain ⟨t, htK, htr, htv⟩ := (c.generic hK).directed hrK
            (mem_part.mpr ⟨hvP, hK.upward hdK (c.sub hvP) (hdw.trans hwv)⟩)
          exact ⟨t, ZFSet.mem_sep.mpr ⟨(c.generic hK).subset htK,
            .inl ⟨d, hdD, hdw.trans hwq, fun z hz hzt ↦
              (mem_shadow.mp hred).2 z hz (hzt.trans htr)⟩⟩, htv.trans hvu⟩
        · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inr hc⟩, P.le_refl u huP⟩
      rcases (ZFSet.mem_sep.mp hrS).2 with ⟨d, hdD, hdq, hred⟩ | hnc
      · have hd_res : d ∈ residual P Q G :=
          (mem_residual hG).mpr ⟨hdq.mem_left, r, hrG, mem_shadow.mpr ⟨hG.subset hrG, hred⟩⟩
        exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hd_res⟩, (quotient_le c hG).mpr ⟨hd_res, hq, hdq⟩⟩
      · obtain ⟨w, hwG, hwr, hwr₀⟩ := hG.directed hrG hr₀G
        exact (hnc ⟨w, hG.subset hwG, hwr, hwr₀⟩).elim
    exact ⟨d, hdH, (ZFSet.mem_inter.mp hdD).1⟩
  · obtain ⟨hpP, hpH⟩ := mem_part.mp hp
    obtain ⟨-, r, hrG, hred⟩ := (mem_residual hG).mp (hH.subset hpH)
    have hD_m : ZFSet.sep (fun u ↦ P.Le u p ∨ ¬ P.Compat u p) P.P ∈ M.carrier := by
      have := trans P.P_mem hpP
      exact sep_mem_of_definable (by zfdef [hdef_cp P, hdef_le P]) P.P_mem
    obtain ⟨u, huG, huD⟩ := hG.meets_dense _ hD_m fun v hvP ↦ by
      by_cases hc : P.Compat v p
      · obtain ⟨w, hwP, hwv, hwp⟩ := hc
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, .inl hwp⟩, hwv⟩
      · exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, .inr hc⟩, P.le_refl v hvP⟩
    rcases (ZFSet.mem_sep.mp huD).2 with hup | hnc
    · exact hG.upward huG hpP hup
    · obtain ⟨t, htG, htu, htr⟩ := hG.directed huG hrG
      obtain ⟨w, hwQ, hwt, hwp⟩ := (mem_shadow.mp hred).2 t (hG.subset htG) htr
      obtain ⟨s, hsP, hst, hsp⟩ := (c.compat (hG.subset htG) hpP).mp ⟨w, hwQ, hwt, hwp⟩
      exact (hnc ⟨s, hsP, hst.trans htu, hsp⟩).elim
  · have hpP := hG.subset hp
    have hp_res : p ∈ residual P Q G := (mem_residual hG).mpr
      ⟨c.sub hpP, p, hp, mem_shadow.mpr ⟨hpP, fun u hu hup ↦
        ⟨u, c.sub hu, .refl (c.sub hu), c.mono hup⟩⟩⟩
    have hD_m : ZFSet.sep (fun q ↦ Q.Le q p ∨ ¬ Q.Compat q p) (residual P Q G) ∈
        (M.extend P hG).carrier := by
      let : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
      have hpW : p ∈ (M.extend P hG).carrier := hsub (trans P.P_mem hpP)
      let hQl : ForcingPoset (M.extend P hG).carrier := later Q hsub
      exact sep_mem_of_definable
        (((hdef_le hQl |>.reindex fun | 0 => 1 | _ => 0).spec hpW).or
          (((hdef_cp hQl |>.reindex fun | 0 => 1 | _ => 0).spec hpW).not) |>.of_iff fun _ _ ↦ by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]; rfl) (residual_mem Q hG)
    obtain ⟨q, hqH, hqD⟩ := hH.meets_dense _ hD_m fun u hu ↦ by
      obtain ⟨huQ, r, hrG, hred⟩ := (mem_residual hG).mp hu
      obtain ⟨s, hsG, hsr, hsp⟩ := hG.directed hrG hp
      have hSm : ZFSet.sep (fun t ↦
          (∃ w ∈ Q.P, Q.Le w u ∧ Q.Le w p ∧ Reduces P Q t w) ∨ ¬ P.Compat t s) P.P ∈
          M.carrier := by
        have := Q.P_mem; have := trans Q.P_mem huQ; have := trans P.P_mem hpP
        have := trans P.P_mem (hG.subset hsG)
        exact sep_mem_of_definable (by zfdef [hdef_red, hdef_cp P, hdef_le Q]) P.P_mem
      obtain ⟨t, htG, htS⟩ := hG.meets_dense _ hSm fun a haP ↦ by
        by_cases hc : P.Compat a s
        · obtain ⟨u₁, hu₁P, hu₁a, hu₁s⟩ := hc
          obtain ⟨w, hwQ, hwu₁, hwu⟩ := (mem_shadow.mp hred).2 u₁ hu₁P (hu₁s.trans hsr)
          obtain ⟨K, hK, hwK⟩ := exists_generic M Q hwQ
          obtain ⟨t₀, ht₀K, ht₀red⟩ := c.reduction hK hwK
          obtain ⟨t, htK, htt₀, htu₁⟩ := (c.generic hK).directed ht₀K
            (mem_part.mpr ⟨hu₁P, hK.upward hwK (c.sub hu₁P) hwu₁⟩)
          exact ⟨t, ZFSet.mem_sep.mpr ⟨(c.generic hK).subset htK,
            .inl ⟨w, hwQ, hwu, hwu₁.trans (c.mono (hu₁s.trans hsp)),
              fun z hz hzt ↦ (mem_shadow.mp ht₀red).2 z hz (hzt.trans htt₀)⟩⟩,
            htu₁.trans hu₁a⟩
        · exact ⟨a, ZFSet.mem_sep.mpr ⟨haP, .inr hc⟩, P.le_refl a haP⟩
      rcases (ZFSet.mem_sep.mp htS).2 with ⟨w, hwQ, hwu, hwp, htred⟩ | hnc
      · have hw_res : w ∈ residual P Q G :=
          (mem_residual hG).mpr ⟨hwQ, t, htG, mem_shadow.mpr ⟨hG.subset htG, htred⟩⟩
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw_res, .inl hwp⟩,
          (quotient_le c hG).mpr ⟨hw_res, hu, hwu⟩⟩
      · obtain ⟨v, hvG, hvt, hvs⟩ := hG.directed htG hsG
        exact (hnc ⟨v, hG.subset hvG, hvt, hvs⟩).elim
    rcases (ZFSet.mem_sep.mp hqD).2 with hqp | hnc
    · exact mem_part.mpr ⟨hpP, hH.upward hqH hp_res
        ((quotient_le c hG).mpr ⟨hH.subset hqH, hp_res, hqp⟩)⟩
    · obtain ⟨-, r, hrG, hred⟩ := (mem_residual hG).mp (hH.subset hqH)
      obtain ⟨s, hsG, hsr, hsp⟩ := hG.directed hrG hp
      obtain ⟨v, hvQ, hvs, hvq⟩ := (mem_shadow.mp hred).2 s (hG.subset hsG) hsr
      exact (hnc ⟨v, hvQ, hvq, hvs.trans (c.mono hsp)⟩).elim

/-- Forcing-equivalent conditions belong to the exact same generic filters. -/
theorem generic_iff_of_compat_iff {V : CTM.{u}} {P : ForcingPoset V.carrier}
    {p q : ZFSet.{u}} (hp : p ∈ P.P) (hq : q ∈ P.P)
    (heq : ∀ r ∈ P.P, P.Compat r p ↔ P.Compat r q) :
    ∀ G, IsGeneric P G → (p ∈ G ↔ q ∈ G) := by
  have hdir {a b : ZFSet.{u}} (hb : b ∈ P.P)
      (h : ∀ r ∈ P.P, P.Compat r a → P.Compat r b) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
      (haG : a ∈ G) : b ∈ G := by
    let : TransitiveModel V.carrier := V.model
    have hD_m : ZFSet.sep (fun u ↦ P.Le u b ∨ ¬ P.Compat u b) P.P ∈ V.carrier := by
      have := P.P_mem; have := P.le_mem; have := trans P.P_mem hb
      unfold ForcingPoset.Compat ForcingPoset.Le; exact sep_mem_of_definable (by zfdef) P.P_mem
    obtain ⟨u, huG, huD⟩ := hG.meets_dense _ hD_m fun v hvP ↦ by
      by_cases hc : P.Compat v b
      · obtain ⟨w, hwP, hwv, hwb⟩ := hc; exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, .inl hwb⟩, hwv⟩
      · exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, .inr hc⟩, P.le_refl v hvP⟩
    exact (ZFSet.mem_sep.mp huD).2.elim (hG.upward huG hb)
      fun hnc ↦ (hnc (h u (hG.subset huG) (hG.compat huG haG))).elim
  intro G hG; exact ⟨hdir hq (fun r hr ↦ (heq r hr).mp) hG, hdir hp (fun r hr ↦ (heq r hr).mpr) hG⟩

/-- Converse: conditions belonging to the same generic filters are forcing-equivalent. -/
theorem compat_iff_of_generic_iff {V : CTM.{u}} {P : ForcingPoset V.carrier}
    {p q : ZFSet.{u}} (_hp : p ∈ P.P) (_hq : q ∈ P.P)
    (heq : ∀ G, IsGeneric P G → (p ∈ G ↔ q ∈ G)) :
    ∀ r ∈ P.P, P.Compat r p ↔ P.Compat r q := by
  have hdir {a b : ZFSet.{u}} (h : ∀ G, IsGeneric P G → a ∈ G → b ∈ G)
      {r : ZFSet.{u}} : P.Compat r a → P.Compat r b := fun ⟨_, hwP, hwr, hwa⟩ ↦ by
    obtain ⟨G, hG, hwG⟩ := exists_generic V P hwP
    exact hG.compat (hG.upward hwG hwr.mem_right hwr) (h G hG (hG.upward hwG hwa.mem_right hwa))
  intro r _; exact ⟨hdir fun G hG ↦ (heq G hG).mp, hdir fun G hG ↦ (heq G hG).mpr⟩

/-- A `PaneBridge` fixing `record P ∈ K` puts `P.P, P.le, P.one ∈ K` and fixes all three. -/
theorem bridge_fix_record_parts {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}
    {P : ForcingPoset V} (b : PaneBridge V V θ K)
    (hK : record P ∈ K) (hm : b.map (record P) = record P) :
    P.P ∈ K ∧ P.le ∈ K ∧ P.one ∈ K ∧
    b.map P.P = P.P ∧ b.map P.le = P.le ∧ b.map P.one = P.one := by
  obtain ⟨hPK, h2K⟩ := b.source.unpair hK
  obtain ⟨hLK, h1K⟩ := b.source.unpair h2K
  rw [record, triple, b.pair hPK h2K, b.pair hLK h1K] at hm
  simp only [ZFSet.pair_inj] at hm
  exact ⟨hPK, hLK, h1K, hm.1, hm.2.1, hm.2.2⟩

end TopologyByExample.Forcing.CaptureFinal
