/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.FinalCutHelpers
public import TopologyByExample.Forcing.CaptureFinal.Reflect
public import TopologyByExample.Forcing.CaptureSymmetry.Symmetry
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Generic equivalence across cuts under `CaptureSymmetry.Same`

Proves the helper lemmas for `no_binary_souslin_tree_final`:

1. `fins_mem_space_of_powersets`: deduces `nodes V, fins V ∈ space V θ` from
   `powersetIn V (binPairs V), powersetIn V (prod (binPairs V) ω) ∈ space V θ`.
2. `generic_of_quotient_generic`: a generic for `quotient c hG` is a generic for `Q`
   projecting back to `G`.
3. `bridge_fix_record_parts`: a `Bridge` fixing `record P ∈ K` puts `P.P, P.le, P.one ∈ K`
   and fixes all three.
4. `equiv_of_same_at_cut`: under `s.Same hg hg' a` and `recipe = markAll`, a lifted
   `CaptureHull.Bridge` at any cut `i ∈ a` maps every `p ∈ (order_i).P ∩ K_i` to a
   forcing-equivalent condition in `order_i`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset

variable {M : CTM.{u}}

/-- Local helper for transitive membership. -/
theorem memT' {V : Set ZFSet.{u}} [TransitiveModel V] {x y : ZFSet.{u}}
    (hx : x ∈ V) (hy : y ∈ x) : y ∈ V :=
  TransitiveModel.trans hx hy

/-- Monotonicity of `heredCardLtIn` in the bounding cardinal. -/
theorem space_mono {V : Set ZFSet.{u}} [TransitiveModel V] {θ₁ θ₂ x : ZFSet.{u}}
    (h₁ : Size V θ₁) (h₂ : Size V θ₂) (hle : θ₁ ⊆ θ₂) (hx : x ∈ space V θ₁) :
    x ∈ space V θ₂ := by
  obtain ⟨hxm, μ, hμ₁, hinj⟩ := (mem_heredCardLtIn h₁.mem h₁.regular.1).mp hx
  exact (mem_heredCardLtIn h₂.mem h₂.regular.1).mpr ⟨hxm, μ, hle hμ₁, hinj⟩

/-- Helper: every finite subset of `A ∈ V` is the range of a sequence in `finSeqs A`. -/
private theorem exists_finSeq_of_finite {V : Set ZFSet.{u}} [TransitiveModel V]
    {A s : ZFSet.{u}} (hAV : A ∈ V) (_hsV : s ∈ V) (hsA : s ⊆ A)
    (hfin : Set.Finite {x | x ∈ s}) :
    ∃ f ∈ finSeqs A, ran f = s := by
  have haux : ∀ (t : Set ZFSet.{u}), t.Finite → t ⊆ {x | x ∈ A} →
      ∃ n : ℕ, ∃ f ∈ V, ZFSet.IsFunc (zfNat n) A f ∧ ∀ x, x ∈ ran f ↔ x ∈ t := by
    intro t ht; induction t, ht using Set.Finite.induction_on with
    | empty =>
      intro _
      refine ⟨0, ∅, empty_mem _, ⟨ZFSet.empty_subset _, fun x h ↦
        (ZFSet.notMem_empty x (by simp [zfNat] at h)).elim⟩, fun x ↦ ?_⟩
      rw [mem_ran]; simp
    | @insert a t hat ht ih =>
      intro hsub
      have haA : a ∈ A := hsub (Set.mem_insert a t)
      have haV : a ∈ V := memT' hAV haA
      obtain ⟨n, f, hfV, hfF, hfr⟩ := ih (fun x hx ↦ hsub (Set.mem_insert_of_mem a hx))
      let f' := insert (ZFSet.pair (zfNat n) a) f
      have hf'V : f' ∈ V := insert_mem (pair_mem (memT' omega_mem (zfNat_mem_omega n)) haV) hfV
      refine ⟨n + 1, f', hf'V, ⟨fun p hp ↦ ?_, fun m hm ↦ ?_⟩, fun x ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hp with rfl | hp'
        · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.lt_succ_self n), haA⟩
        · obtain ⟨k, hk, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hp')
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk)
          exact ZFSet.pair_mem_prod.mpr
            ⟨zfNat_mem_iff.mpr (Nat.lt_succ_of_lt (zfNat_mem_iff.mp hk)), hb⟩
      · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) hm)
        have hlt := zfNat_mem_iff.mp hm
        by_cases hjn : j = n
        · subst hjn
          refine ⟨a, ZFSet.mem_insert _ _, fun b hb ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hb with he | hb'
          · exact (ZFSet.pair_inj.mp he).2
          · exact (Nat.lt_irrefl j (zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (hfF.1 hb')).1)).elim
        · have hjlt : zfNat.{u} j ∈ zfNat.{u} n := zfNat_mem_iff.mpr (by omega)
          obtain ⟨b, hb, hbu⟩ := hfF.2 (zfNat j) hjlt
          refine ⟨b, ZFSet.mem_insert_of_mem _ hb, fun b' hb' ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hb' with he | hb''
          · exact (hjn (zfNat_injective (ZFSet.pair_inj.mp he).1)).elim
          · exact hbu b' hb''
      · rw [mem_ran]; constructor
        · rintro ⟨m, hm⟩
          rcases ZFSet.mem_insert_iff.mp hm with he | hm'
          · exact (ZFSet.pair_inj.mp he).2 ▸ Set.mem_insert a t
          · exact Set.mem_insert_of_mem a ((hfr x).mp (mem_ran.mpr ⟨m, hm'⟩))
        · rintro (rfl | hxt)
          · exact ⟨zfNat n, ZFSet.mem_insert _ _⟩
          · obtain ⟨m, hm⟩ := mem_ran.mp ((hfr x).mpr hxt)
            exact ⟨m, ZFSet.mem_insert_of_mem _ hm⟩
  obtain ⟨n, f, hfV, hfF, hfr⟩ := haux {x | x ∈ s} hfin hsA
  exact ⟨f, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, hfF⟩, ZFSet.ext fun x ↦ hfr x⟩

/-- Helper: `nodes V, fins V ∈ space V θ` whenever `powersetIn V (binPairs V)` and
`powersetIn V (prod (binPairs V) ω)` lie in `space V θ`. -/
theorem fins_mem_space_of_powersets {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ : ZFSet.{u}} (hθ : Size V θ)
    (hPT : powersetIn V (binPairs V) ∈ space V θ)
    (hPf : powersetIn V (ZFSet.prod (binPairs V) ZFSet.omega) ∈ space V θ) :
    nodes V ∈ space V θ ∧ fins V ∈ space V θ := by
  have _ := hPf
  have hbpH : binPairs V ∈ space V θ :=
    hθ.down hPT ((mem_powersetIn binPairs_mem).mpr ⟨binPairs_mem, subset_rfl⟩)
  have htreesH : trees V ∈ space V θ := hθ.subset trees_mem hPT ZFSet.sep_subset
  have hnodesH : nodes V ∈ space V θ :=
    hθ.subset nodes_mem (hθ.prod htreesH hbpH) fun z hz ↦ by
      obtain ⟨T, hT, x, hxT, rfl⟩ := mem_nodes.mp hz
      exact ZFSet.pair_mem_prod.mpr
        ⟨hT, ((mem_powersetIn binPairs_mem).mp (ZFSet.mem_sep.mp hT).1).2 hxT⟩
  have hfinH : fins V ∈ space V θ := by
    have hfsH : finSeqs (nodes V) ∈ space V θ :=
      finSeqs_mem_heredCardLtIn hθ.mem hθ.regular hθ.omega hnodesH
    have hdef_ran : Definable2 V fun f s ↦ s = ran f := by
      let hraw : Definable2 V fun f s ↦
          ∀ x ∈ V, x ∈ s ↔ ∃ m ∈ V, ZFSet.pair m x ∈ f := by zfdef
      exact hraw.of_iff fun ρ hρ ↦ by
        simp only; constructor
        · intro hiff; ext x; rw [mem_ran]; by_cases hx : x ∈ V
          · rw [hiff x hx]; exact ⟨fun ⟨m, _, hm⟩ ↦ ⟨m, hm⟩,
              fun ⟨m, hm⟩ ↦ ⟨m, memT' (memT' (memT' (hρ 0) hm)
                (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl), hm⟩⟩
          · exact ⟨fun h ↦ (hx (memT' (hρ 1) h)).elim,
              fun ⟨m, hm⟩ ↦ (hx (memT' (memT' (memT' (hρ 0) hm)
                (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl)))).elim⟩
        · intro he; rw [he]; intro x _; rw [mem_ran]
          exact ⟨fun ⟨m, hm⟩ ↦ ⟨m, memT' (memT' (memT' (hρ 0) hm)
            (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl), hm⟩,
            fun ⟨m, _, hm⟩ ↦ ⟨m, hm⟩⟩
    let g := ZFSet.pairSep (fun f s ↦ s = ran f) (finSeqs (nodes V)) (fins V)
    have hgm : g ∈ V := pairSep_mem hdef_ran (finSeqs_mem_of_mem nodes_mem) fins_mem
    have hsurj : HasSurjectionIn V (finSeqs (nodes V)) (fins V) := by
      refine ⟨g, hgm, ⟨fun p hp ↦ by
          obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
          exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
        fun f hf ↦ ?_⟩, fun s hs ↦ ?_⟩
      · obtain ⟨n, hn, hfF⟩ := mem_finSeqs.mp hf
        have hran_fin : ran f ∈ fins V := by
          rw [mem_fins]
          refine ⟨fun x hx ↦
              let ⟨m, hm⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hfF.1 hm)).2, ?_⟩
          obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
          exact ((Set.finite_univ : (Set.univ : Set (Fin k)).Finite).image
            fun i ↦ apply f (zfNat i.val)).subset fun x hx ↦ by
            obtain ⟨m, hm⟩ := mem_ran.mp hx
            have hm' := (ZFSet.pair_mem_prod.mp (hfF.1 hm)).1
            obtain ⟨i, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hm')
            exact ⟨⟨i, zfNat_mem_iff.mp hm'⟩, Set.mem_univ _,
              apply_eq_of_mem (isFunction_of_isFunc hfF) hm⟩
        exact ⟨ran f, Filling.pair_mem_pairSep.mpr ⟨hf, hran_fin, rfl⟩,
          fun _ hs ↦ (Filling.pair_mem_pairSep.mp hs).2.2⟩
      · obtain ⟨hsn, hsf⟩ := mem_fins.mp hs
        obtain ⟨f, hff, hrf⟩ := exists_finSeq_of_finite nodes_mem (memT' fins_mem hs) hsn hsf
        exact ⟨f, hff, Filling.pair_mem_pairSep.mpr ⟨hff, hs, hrf.symm⟩⟩
    obtain ⟨-, μ, hμθ, hμInj⟩ := (mem_heredCardLtIn hθ.mem hθ.regular.1).mp hfsH
    have hfinInj := hasInjectionIn_trans fins_mem (finSeqs_mem_of_mem nodes_mem)
      (memT' hθ.mem hμθ)
      (hasInjectionIn_of_hasSurjectionIn fins_mem (finSeqs_mem_of_mem nodes_mem) hsurj)
      (hasInjectionIn_trans (finSeqs_mem_of_mem nodes_mem)
        (tc_mem (finSeqs_mem_of_mem nodes_mem)) (memT' hθ.mem hμθ)
        (hasInjectionIn_of_subset (finSeqs_mem_of_mem nodes_mem) (subset_tc _)) hμInj)
    exact mem_heredCardLtIn_of_subset hθ.mem hθ.regular hθ.omega fins_mem
      (fun s hs ↦ hθ.subset (memT' fins_mem hs) hnodesH (mem_fins.mp hs).1)
      ⟨μ, hμθ, hfinInj⟩
  exact ⟨hnodesH, hfinH⟩

/-- Any generic for `quotient c hG` is also generic for `Q`, projecting back to `G`. -/
theorem generic_of_quotient_generic {P Q : ForcingPoset M.carrier}
    (c : Cut P Q) {G H : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hH : IsGeneric (quotient c hG) H) :
    ∃ _hHQ : IsGeneric Q H, part P H = G := by
  have hQsub : ∀ p ∈ H, p ∈ Q.P := fun p hp ↦
    (ZFSet.mem_sep.mp (show p ∈ residual P Q G from hH.subset hp)).1
  have hfil : IsFilter Q H :=
    ⟨hQsub, hH.one_mem,
     fun p q hp hq hpq ↦ by
       have hres : q ∈ residual P Q G := by
         obtain ⟨-, r, hrG, hred⟩ := (mem_residual hG).mp (hH.subset hp)
         refine (mem_residual hG).mpr ⟨hq, r, hrG, mem_shadow.mpr
           ⟨hG.subset hrG, fun u hu hur ↦ ?_⟩⟩
         obtain ⟨w, hw, hwu, hwp⟩ := (mem_shadow.mp hred).2 u hu hur
         exact ⟨w, hw, hwu, hwp.trans hpq⟩
       exact hH.upward hp hres ((quotient_le c hG).mpr ⟨hH.subset hp, hres, hpq⟩),
     fun p q hp hq ↦ by
       obtain ⟨r, hr, h1, h2⟩ := hH.directed hp hq
       exact ⟨r, hr, ((quotient_le c hG).mp h1).2.2, ((quotient_le c hG).mp h2).2.2⟩⟩
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have _hHQ : IsGeneric Q H := ⟨hfil, fun D hDM hDd ↦ by
    let D' := D ∩ residual P Q G
    have hD'm : D' ∈ (M.extend P hG).carrier := by
      have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
      exact inter_mem (hsub hDM) (residual_mem Q hG)
    have hD'd : (quotient c hG).IsDense D' := fun q hq ↦ by
      obtain ⟨hqQ, r₀, hr₀G, hr₀red⟩ := (mem_residual hG).mp hq
      let S := ZFSet.sep (fun r ↦ (∃ d ∈ D, Q.Le d q ∧ Reduces P Q r d) ∨
          ¬ P.Compat r r₀) P.P
      have hSm : S ∈ M.carrier := by
        have : TransitiveModel M.carrier := M.model
        have hP := P.P_mem; have hPL := P.le_mem
        have hQ := Q.P_mem; have hQL := Q.le_mem
        have hqM := memT' Q.P_mem hqQ
        have hr₀M := memT' P.P_mem (hG.subset hr₀G)
        have hD := hDM
        have hred_d : Definable2 M.carrier (fun r d ↦ Reduces P Q r d) := by
          unfold Reduces ForcingPoset.Compat ForcingPoset.Le
          zfdef
        have hcp_d : Definable2 M.carrier (fun r u ↦ P.Compat r u) := by
          unfold ForcingPoset.Compat ForcingPoset.Le
          zfdef
        have hle_d : Definable2 M.carrier (fun d u ↦ Q.Le d u) := by
          unfold ForcingPoset.Le
          zfdef
        exact sep_mem_of_definable (by zfdef [hred_d, hcp_d, hle_d]) P.P_mem
      have hSd : P.IsDense S := fun u huP ↦ by
        by_cases hc : P.Compat u r₀
        · obtain ⟨v, hvP, hvu, hvr₀⟩ := hc
          obtain ⟨w, hwQ, hwv, hwq⟩ := (mem_shadow.mp hr₀red).2 v hvP hvr₀
          obtain ⟨d, hdD, hdw⟩ := hDd w hwQ
          have hdq : Q.Le d q := hdw.trans hwq
          obtain ⟨K, hK, hdK⟩ := exists_generic M Q hdw.mem_left
          obtain ⟨r, hrK, hred⟩ := c.reduction hK hdK
          have hvK : v ∈ part P K := mem_part.mpr ⟨hvP, hK.upward hdK (c.sub hvP) (hdw.trans hwv)⟩
          obtain ⟨t, htK, htr, htv⟩ := (c.generic hK).directed hrK hvK
          have htP : t ∈ P.P := (c.generic hK).subset htK
          have htd : Reduces P Q t d := fun z hz hzt ↦ (mem_shadow.mp hred).2 z hz (hzt.trans htr)
          exact ⟨t, ZFSet.mem_sep.mpr ⟨htP, .inl ⟨d, hdD, hdq, htd⟩⟩, htv.trans hvu⟩
        · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inr hc⟩, P.le_refl u huP⟩
      obtain ⟨r, hrG, hrS⟩ := hG.meets_dense S hSm hSd
      rcases (ZFSet.mem_sep.mp hrS).2 with ⟨d, hdD, hdq, hred⟩ | hnc
      · have hd_res : d ∈ residual P Q G :=
          (mem_residual hG).mpr ⟨hdq.mem_left, r, hrG, mem_shadow.mpr ⟨hG.subset hrG, hred⟩⟩
        exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hd_res⟩, (quotient_le c hG).mpr ⟨hd_res, hq, hdq⟩⟩
      · obtain ⟨w, hwG, hwr, hwr₀⟩ := hG.directed hrG hr₀G
        exact (hnc ⟨w, hG.subset hwG, hwr, hwr₀⟩).elim
    obtain ⟨d, hdH, hdD⟩ := hH.meets_dense D' hD'm hD'd
    exact ⟨d, hdH, (ZFSet.mem_inter.mp hdD).1⟩⟩
  refine ⟨_hHQ, Set.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩⟩
  · obtain ⟨hpP, hpH⟩ := mem_part.mp hp
    obtain ⟨-, r, hrG, hred⟩ := (mem_residual hG).mp (hH.subset hpH)
    have hD_m : ZFSet.sep (fun u ↦ P.Le u p ∨ ¬ P.Compat u p) P.P ∈ M.carrier := by
      have : TransitiveModel M.carrier := M.model
      have hP := P.P_mem; have hPL := P.le_mem
      have hpM := memT' P.P_mem hpP
      have hcp_d : Definable2 M.carrier (fun u v ↦ P.Compat u v) := by
        unfold ForcingPoset.Compat ForcingPoset.Le
        zfdef
      have hle_d : Definable2 M.carrier (fun u v ↦ P.Le u v) := by
        unfold ForcingPoset.Le
        zfdef
      exact sep_mem_of_definable (by zfdef [hcp_d, hle_d]) P.P_mem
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
    have hp_res : p ∈ residual P Q G :=
      (mem_residual hG).mpr ⟨c.sub hpP, p, hp, mem_shadow.mpr
        ⟨hpP, fun u hu hup ↦ ⟨u, c.sub hu, .refl (c.sub hu), c.mono hup⟩⟩⟩
    have hD_m : ZFSet.sep (fun q ↦ Q.Le q p ∨ ¬ Q.Compat q p) (residual P Q G) ∈
        (M.extend P hG).carrier := by
      have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
      have hQ := hsub Q.P_mem; have hQL := hsub Q.le_mem
      have hpM := hsub (memT' P.P_mem hpP)
      have hcp_d : Definable2 (M.extend P hG).carrier (fun u v ↦ Q.Compat u v) := by
        unfold ForcingPoset.Compat ForcingPoset.Le
        zfdef
      have hle_d : Definable2 (M.extend P hG).carrier (fun u v ↦ Q.Le u v) := by
        unfold ForcingPoset.Le
        zfdef
      exact sep_mem_of_definable (by zfdef [hcp_d, hle_d]) (residual_mem Q hG)
    obtain ⟨q, hqH, hqD⟩ := hH.meets_dense _ hD_m fun u hu ↦ by
      obtain ⟨-, r, hrG, hred⟩ := (mem_residual hG).mp hu
      obtain ⟨s, hsG, hsr, hsp⟩ := hG.directed hrG hp
      let S := ZFSet.sep (fun t ↦
        (∃ w ∈ Q.P, Q.Le w u ∧ Q.Le w p ∧ Reduces P Q t w) ∨ ¬ P.Compat t s) P.P
      have hSm : S ∈ M.carrier := by
        have : TransitiveModel M.carrier := M.model
        have hP := P.P_mem; have hPL := P.le_mem
        have hQ := Q.P_mem; have hQL := Q.le_mem
        have huM := memT' Q.P_mem ((mem_residual hG).mp hu).1
        have hpM := memT' P.P_mem hpP
        have hsM := memT' P.P_mem (hG.subset hsG)
        have hred_d : Definable2 M.carrier (fun a b ↦ Reduces P Q a b) := by
          unfold Reduces ForcingPoset.Compat ForcingPoset.Le; zfdef
        have hcp_d : Definable2 M.carrier (fun a b ↦ P.Compat a b) := by
          unfold ForcingPoset.Compat ForcingPoset.Le; zfdef
        have hle_d : Definable2 M.carrier (fun a b ↦ Q.Le a b) := by
          unfold ForcingPoset.Le; zfdef
        exact sep_mem_of_definable (by zfdef [hred_d, hcp_d, hle_d]) P.P_mem
      have hSd : P.IsDense S := fun a haP ↦ by
        by_cases hc : P.Compat a s
        · obtain ⟨u₁, hu₁P, hu₁a, hu₁s⟩ := hc
          obtain ⟨w, hwQ, hwu₁, hwu⟩ := (mem_shadow.mp hred).2 u₁ hu₁P (hu₁s.trans hsr)
          have hwp : Q.Le w p := hwu₁.trans (c.mono (hu₁s.trans hsp))
          obtain ⟨K, hK, hwK⟩ := exists_generic M Q hwQ
          obtain ⟨t₀, ht₀K, ht₀red⟩ := c.reduction hK hwK
          have hu₁K : u₁ ∈ part P K :=
            mem_part.mpr ⟨hu₁P, hK.upward hwK (c.sub hu₁P) hwu₁⟩
          obtain ⟨t, htK, htt₀, htu₁⟩ := (c.generic hK).directed ht₀K hu₁K
          have htred : Reduces P Q t w := fun z hz hzt ↦
            (mem_shadow.mp ht₀red).2 z hz (hzt.trans htt₀)
          exact ⟨t, ZFSet.mem_sep.mpr ⟨(c.generic hK).subset htK,
            .inl ⟨w, hwQ, hwu, hwp, htred⟩⟩, htu₁.trans hu₁a⟩
        · exact ⟨a, ZFSet.mem_sep.mpr ⟨haP, .inr hc⟩, P.le_refl a haP⟩
      obtain ⟨t, htG, htS⟩ := hG.meets_dense S hSm hSd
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
  have hdir {a b : ZFSet.{u}} (ha : a ∈ P.P) (hb : b ∈ P.P)
      (h : ∀ r ∈ P.P, P.Compat r a → P.Compat r b) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
      (haG : a ∈ G) : b ∈ G := by
    have : TransitiveModel V.carrier := V.model
    have hD_m : ZFSet.sep (fun u ↦ P.Le u b ∨ ¬ P.Compat u b) P.P ∈ V.carrier := by
      have hP := P.P_mem; have hPL := P.le_mem; have hbM := memT' P.P_mem hb
      have hcp_d : Definable2 V.carrier (fun u v ↦ P.Compat u v) := by
        unfold ForcingPoset.Compat ForcingPoset.Le; zfdef
      have hle_d : Definable2 V.carrier (fun u v ↦ P.Le u v) := by
        unfold ForcingPoset.Le; zfdef
      exact sep_mem_of_definable (by zfdef [hcp_d, hle_d]) P.P_mem
    obtain ⟨u, huG, huD⟩ := hG.meets_dense _ hD_m fun v hvP ↦ by
      by_cases hc : P.Compat v b
      · obtain ⟨w, hwP, hwv, hwb⟩ := hc
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, .inl hwb⟩, hwv⟩
      · exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, .inr hc⟩, P.le_refl v hvP⟩
    rcases (ZFSet.mem_sep.mp huD).2 with hub | hnc
    · exact hG.upward huG hb hub
    · exact (hnc (h u (hG.subset huG) (hG.compat huG haG))).elim
  intro G hG
  exact ⟨hdir hp hq (fun r hr ↦ (heq r hr).mp) hG,
    hdir hq hp (fun r hr ↦ (heq r hr).mpr) hG⟩

/-- Converse: conditions belonging to the same generic filters are forcing-equivalent. -/
theorem compat_iff_of_generic_iff {V : CTM.{u}} {P : ForcingPoset V.carrier}
    {p q : ZFSet.{u}} (_hp : p ∈ P.P) (_hq : q ∈ P.P)
    (heq : ∀ G, IsGeneric P G → (p ∈ G ↔ q ∈ G)) :
    ∀ r ∈ P.P, P.Compat r p ↔ P.Compat r q := by
  have hdir {a b : ZFSet.{u}} (h : ∀ G, IsGeneric P G → a ∈ G → b ∈ G)
      {r : ZFSet.{u}} (hc : P.Compat r a) : P.Compat r b := by
    obtain ⟨w, hwP, hwr, hwa⟩ := hc
    obtain ⟨G, hG, hwG⟩ := exists_generic V P hwP
    have hrG := hG.upward hwG hwr.mem_right hwr
    have haG := hG.upward hwG hwa.mem_right hwa
    have hbG := h G hG haG
    exact hG.compat hrG hbG
  intro r _
  exact ⟨hdir fun G hG ↦ (heq G hG).mp, hdir fun G hG ↦ (heq G hG).mpr⟩

/-- A `Bridge` fixing `record P ∈ K` puts `P.P, P.le, P.one ∈ K` and fixes all three. -/
theorem bridge_fix_record_parts {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}
    {P : ForcingPoset V} (b : Bridge V V θ K)
    (hK : record P ∈ K) (hm : b.map (record P) = record P) :
    P.P ∈ K ∧ P.le ∈ K ∧ P.one ∈ K ∧
    b.map P.P = P.P ∧ b.map P.le = P.le ∧ b.map P.one = P.one := by
  obtain ⟨hPK, h2K⟩ := b.source.unpair hK
  obtain ⟨hLK, h1K⟩ := b.source.unpair h2K
  rw [record, triple, b.pair hPK h2K, b.pair hLK h1K] at hm
  simp only [ZFSet.pair_inj] at hm
  exact ⟨hPK, hLK, h1K, hm.1, hm.2.1, hm.2.2⟩

end TopologyByExample.Forcing.CaptureFinal
