/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Steps
public import TopologyByExample.Forcing.ProperModels.NarrowPoset
public import TopologyByExample.Forcing.OstaszewskiFull.Usable
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.OstaszewskiModels.Runs
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.ProperPreservation.NarrowTests
import TopologyByExample.Forcing.Internal.FiniteBound
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# The forcing with narrow sets keeps full systems of neighbourhoods

Let the conditions `(s, Y)`, where `s` is a finite sequence and `Y` is a narrow set, force a family
of finite sets to be unbounded. For each finite sequence `s` and each width we consider the finite
sets `E` such that each set `Y` of this width allows an extension `v` of `s` for which `E` contains
a usable part of a member. These sets are unbounded, since the sets of a given width are compact. So
all late points are limits of them, and usable parts near a late point extend to members near it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit TreePoset Hechler ProperIteration Forcing.Narrow

variable {V : Set ZFSet.{u}} [TransitiveModel V] {L e T A D : ZFSet.{u}} {Q : ForcingPoset V}

/-- The pairs of a finite sequence and a member which is put into the family by a condition with
this sequence. -/
private noncomputable def members (V : Set ZFSet.{u}) [TransitiveModel V] (L P e A D : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.pairSep (fun v F ↦ ∃ a ∈ P, ZFSet.pair a F ∈ D ∧ ∃ Z ∈ powersetIn V ZFSet.omega,
    IsNarrow ZFSet.omega FS L Z ∧ ZFSet.pair a (ZFSet.pair v Z) ∈ e) FS A

/-- The members which are put into the family by conditions with the sequence `v`. -/
private noncomputable def part (B A v : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun F ↦ ZFSet.pair v F ∈ B) A

/-- Each set `Y` of width `w` allows an extension `v` of `s` for which `E` contains a usable set. -/
private def Serves (V : Set ZFSet.{u}) [TransitiveModel V] (L T A B s w E : ZFSet.{u}) : Prop :=
  ∀ Y ∈ powersetIn V ZFSet.omega, Thin L w Y → ∃ v ∈ FS.{u}, NLe ZFSet.omega v Y s Y ∧
    ∃ F ∈ finSets V, F ⊆ E ∧ Usable V T (part B A v) F

private theorem usable_part_iff {B v F : ZFSet.{u}} : Usable V T (part B A v) F ↔ ∀ c ∈ codes V,
    ∃ G ∈ A, ZFSet.pair v G ∈ B ∧ F ⊆ G ∧ ∀ x ∈ G, x ∈ F ∨ ¬ Cov V T c x :=
  forall₂_congr fun c _ ↦ exists_congr fun G ↦ by simp only [part, ZFSet.mem_sep, and_assoc]

/-- **There are unboundedly many sets which serve all narrow sets of a given width.** -/
private theorem exists_serves (hL : L ∈ V) (he : e ∈ V)
    (hc : IsCopy V ZFSet.omega FS L Q.le Q.P e) (hT : T ∈ V) (h : IsDenseSystemIn V T)
    (hA : A ∈ V) (hAs : A ⊆ finSets V) (hD : IsFamily Q A D)
    (hl : ∀ r ∈ Q.P, ∀ c ∈ codes V, ∃ s ∈ Q.P, Q.Le s r ∧
      ∃ F ∈ A, Miss V T c F ∧ ZFSet.pair s F ∈ D) :
    ∃ δ ∈ aleph1In V, ∀ s ∈ FS.{u}, ∀ w ∈ ZFSet.omega.{u}, ∀ c ∈ codes V, ∃ E ∈ finSets V,
      E ⊆ δ ∧ Miss V T c E ∧ Serves V L T A (members V L Q.P e A D) s w E := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hW := aleph1In_mem (M := V)
  have hF : FS.{u} ∈ V := FS_mem
  have hP := Q.P_mem
  have hDV := hD.mem
  have hPω : powersetIn V ZFSet.omega ∈ V := powersetIn_mem hω
  have hfV := finSets_mem (N := V)
  set B := members V L Q.P e A D with hBdef
  have hB : B ∈ V := pairSep_mem (by unfold IsNarrow; zfdef) hF hA
  have hBm {v F : ZFSet.{u}} : ZFSet.pair v F ∈ B ↔ v ∈ FS.{u} ∧ F ∈ A ∧ ∃ a ∈ Q.P,
      ZFSet.pair a F ∈ D ∧ ∃ Z ∈ powersetIn V ZFSet.omega, IsNarrow ZFSet.omega FS L Z ∧
        ZFSet.pair a (ZFSet.pair v Z) ∈ e := pair_mem_pairSep
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [B, A, T, codes V, FS]
    (by simp [hB, hA, hT, hF, codes_mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hBK, hAK, hTK, hCK, hFK⟩ := hk
  have hδ := hK.height_mem
  refine ⟨Model.height V K, hδ, fun s hs w hw c hcc ↦ ?_⟩
  obtain ⟨g, hg, hgf, hgs⟩ :=
    hasSurjectionIn_of_hasInjectionIn hK.elem.1 omega_mem hTK hK.elem.2.1
  have hgF := isFunction_of_isFunc hgf
  set δ := Model.height V K with hδdef
  have hδV := TransitiveModel.trans hW hδ
  have hcV := TransitiveModel.trans codes_mem hcc
  have hsV := TransitiveModel.trans hF hs
  have hwV := TransitiveModel.trans hω hw
  -- the first points outside the sets given by `c`
  let R (n x : ZFSet.{u}) : Prop := (∃ j ∈ n, ZFSet.pair j x ∈ g) ∧ ¬ Cov V T c x
  have hcov : Definable1 V (Cov V T c) := ((delta0_cov 1 2 3 0 4).toDefinable1 (M := V)
    [aleph1In V, T, c, ZFSet.omega] (by simp [hW, hT, hcV, hω])).of_iff fun _ _ ↦ Iff.rfl
  have hRf {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.sep (R n) δ ∈ finSets V := by
    refine mem_finSets.mpr ⟨fun x hx ↦ (isOrdinal_aleph1In (M := V)).isTransitive _ hδ
      (ZFSet.sep_subset hx), ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    refine ((Finset.range k).finite_toSet.image fun j ↦ apply g (zfNat.{u} j)).subset fun x hx ↦ ?_
    obtain ⟨-, ⟨j, hj, hjx⟩, -⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hj)
    exact ⟨j, by simpa using zfNat_mem_iff.mp hj, apply_eq_of_mem hgF hjx⟩
  by_contra! hno
  have hU : Definable2 V fun v F ↦ Usable V T (part B A v) F := by
    have hC := codes_mem (N := V)
    have h2 : Definable2 V (Cov V T) := ((delta0_cov 2 3 0 1 4).toDefinable2 (M := V)
      [aleph1In V, T, ZFSet.omega] (by simp [hW, hT, hω])).of_iff fun _ _ ↦ Iff.rfl
    have h3 : Definable2 V fun v F ↦ ∀ c ∈ codes V, ∃ G ∈ A, ZFSet.pair v G ∈ B ∧ F ⊆ G ∧
        ∀ x ∈ G, x ∈ F ∨ ¬ Cov V T c x := by
      zfdef [h2]
    exact h3.of_iff fun _ _ ↦ usable_part_iff.symm
  obtain ⟨f, hf, hff, hfB⟩ := exists_selector_of_definable (P := fun n Y ↦ Thin L w Y ∧
      ∀ v ∈ FS.{u}, NLe ZFSet.omega v Y s Y → ∀ F ∈ finSets V, (∀ x ∈ F, x ∈ δ ∧ R n x) →
        ¬ Usable V T (part B A v) F) hω hPω (by unfold Thin NLe; zfdef [hU, hcov]) fun n hn ↦ by
    have := hno _ (hRf hn) ZFSet.sep_subset fun x hx ↦ (ZFSet.mem_sep.mp hx).2.2
    unfold Serves at this
    push Not at this
    obtain ⟨Y, hY, hYw, hbad⟩ := this
    exact ⟨Y, hY, hYw, fun v hv hvs F hF hFn ↦ hbad v hv hvs F hF fun x hx ↦
      ZFSet.mem_sep.mpr (hFn x hx)⟩
  have hfun := isFunction_of_isFunc hff
  have hfn {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :=
    (mem_powersetIn hω).mp (apply_mem_codomain hff hn)
  let S := ZFSet.pairSep (fun n i ↦ ∃ Y ∈ powersetIn V ZFSet.omega, ZFSet.pair n Y ∈ f ∧ i ∈ Y)
    ZFSet.omega ZFSet.omega
  have hS : S ∈ V := pairSep_mem (by zfdef) hω hω
  have hSm {n i : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n i ∈ S ↔ i ∈ apply f n := by
    refine pair_mem_pairSep.trans ⟨?_, fun hi ↦ ⟨hn, (hfn hn).2 hi, _,
      apply_mem_codomain hff hn, pair_apply_mem hfun ((dom_eq_of_isFunc hff).symm ▸ hn), hi⟩⟩
    rintro ⟨-, -, Y, -, hY, hi⟩
    exact apply_eq_of_mem hfun hY ▸ hi
  obtain ⟨Y, hY, hYω, hcl⟩ := ProperPreservation.exists_clusterPoint hS
  have hYw : Thin L w Y := by
    obtain ⟨w, rfl⟩ := mem_omega_iff.mp hw
    refine ProperPreservation.thin_of_agree hYω fun k hk ↦ ?_
    obtain ⟨n, hn, -, hag⟩ := hcl k hk ∅ ZFSet.omega_zero
    exact ⟨_, (hfn hn).2, (hfB n hn).1, fun i hi hiY ↦ (hSm hn).mp ((hag i hi).mp hiY)⟩
  have hYn : IsNarrow ZFSet.omega FS L Y := ⟨hYω, w, hw, hYw⟩
  -- an extension of `(s, Y)` puts a member outside the sets given by `c`
  obtain ⟨ξ, hξ, hξs⟩ := hc.surj s hs Y hY hYn
  obtain ⟨a, ha, haξ, G, hG, hcG, haG⟩ := hl ξ hξ c hcc
  obtain ⟨v, hv, Z, hZ, hZn, hav⟩ := hc.total a ha
  have hle := (hc.le_iff a ha ξ hξ v hv s hs Z hZ Y hY hZn hYn hav hξs).mp haξ
  have hvK : v ∈ K := hK.countable_subset hFK isCountableIn_finSeqs_omega hv
  have hpK : part B A v ∈ K := hK.sep hAK (PureDelta0.pair_mem 1 0 2) [v, B] (by simp [hvK, hBK])
    fun _ _ ↦ Iff.rfl
  have hGp : G ∈ part B A v := ZFSet.mem_sep.mpr ⟨hG, hBm.mpr ⟨hv, hG, a, ha, haG, Z,
    (mem_powersetIn hω).mpr ⟨hZ, hZn.1⟩, hZn, hav⟩⟩
  have hus := usable_cut (fun _ _ _ hn _ hb ↦ h.nb_le hn hb) hK hTK hpK hCK
    (fun x hx ↦ hAs (ZFSet.sep_subset hx)) hGp
  have hGf := mem_finSets.mp (hAs hG)
  -- one of the sets avoids the new terms of the sequence and contains the part below `δ`
  have hbd (X : Set ZFSet.{u}) (hX : X.Finite) (h : ∀ x ∈ X, x ∈ δ) :
      ∃ m ∈ ZFSet.omega.{u}, ∀ x ∈ X, ∃ j ∈ m, ZFSet.pair j x ∈ g := by
    induction X, hX using Set.Finite.induction_on with
    | empty => exact ⟨∅, ZFSet.omega_zero, fun _ h ↦ h.elim⟩
    | @insert a X _ _ ih =>
      obtain ⟨m, hm, hX⟩ := ih fun x hx ↦ h x (.inr hx)
      obtain ⟨j, hj, hja⟩ := hgs a (ZFSet.mem_inter.mp (h a (.inl rfl))).1
      refine ⟨insert (m ∪ j) (m ∪ j), ZFSet.omega_succ (omega_union hm hj), fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      · exact ⟨j, mem_of_subset_of_mem hj (ZFSet.omega_succ (omega_union hm hj))
          (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) (ZFSet.mem_insert _ _), hja⟩
      · obtain ⟨i, hi, hix⟩ := hX x hx
        exact ⟨i, ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inl hi)), hix⟩
  obtain ⟨m, hm, hGm⟩ := hbd {x | x ∈ G ∩ δ} (hGf.2.subset fun x hx ↦ (ZFSet.mem_inter.mp hx).1)
    fun x hx ↦ (ZFSet.mem_inter.mp hx).2
  obtain ⟨b, hb, hbv⟩ := exists_omega_bound_finite (finite_ran_of_mem_finSeqs hv)
    fun i hi ↦ by
      obtain ⟨n, hn⟩ := mem_ran.mp hi
      exact (ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom hv).1 hn)).2
  obtain ⟨n, hn, hmn, hag⟩ := hcl b hb m hm
  refine (hfB n hn).2 v hv ⟨hle.1, fun _ h ↦ h, fun i hi q hq hqi ↦ ?_⟩ (G ∩ δ)
    (mem_finSets.mpr ⟨fun x hx ↦ hGf.1 (ZFSet.mem_inter.mp hx).1,
      hGf.2.subset fun x hx ↦ (ZFSet.mem_inter.mp hx).1⟩) (fun x hx ↦ ?_) hus
  · exact hle.2.2 i ((hag i (hbv i (mem_ran.mpr ⟨q, hqi⟩))).mpr ((hSm hn).mpr hi)) q hq hqi
  · obtain ⟨j, hj, hjx⟩ := hGm x hx
    exact ⟨(ZFSet.mem_inter.mp hx).2, ⟨j, (isOrdinal_omega.mem hn).isTransitive _ hmn hj, hjx⟩,
      hcG x (ZFSet.mem_inter.mp hx).1⟩

/-- **The forcing with narrow sets keeps full systems.** -/
theorem isFullIn_of_isCopy {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hL : L ∈ M.carrier) (he : e ∈ M.carrier) (hc : IsCopy M.carrier ZFSet.omega FS L P.le P.P e)
    (hT : T ∈ M.carrier) (h : IsDenseSystemIn M.carrier T) (hf : IsFullIn M.carrier T)
    (hG : IsGeneric P G) (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    IsFullIn (M.extend P hG).carrier T := by
  refine isFullIn_extend_of_one hG h1 hT fun A hA hAs hAm D hD hl p hp ↦ ?_
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hF : FS.{u} ∈ M.carrier := FS_mem
  have hP := P.P_mem
  have hDV := hD.mem
  have hPω : powersetIn M.carrier ZFSet.omega ∈ M.carrier := powersetIn_mem hω
  have hfV := finSets_mem (N := M.carrier)
  have hW := aleph1In_mem (M := M.carrier)
  obtain ⟨δ, hδ, hex⟩ := exists_serves hL he hc hT h hA hAs hD hl
  set B := members M.carrier L P.P e A D with hBdef
  have hB : B ∈ M.carrier := pairSep_mem (by unfold IsNarrow; zfdef) hF hA
  have hBm {v F : ZFSet.{u}} : ZFSet.pair v F ∈ B ↔ v ∈ FS.{u} ∧ F ∈ A ∧ ∃ a ∈ P.P,
      ZFSet.pair a F ∈ D ∧ ∃ Z ∈ powersetIn M.carrier ZFSet.omega, IsNarrow ZFSet.omega FS L Z ∧
        ZFSet.pair a (ZFSet.pair v Z) ∈ e := pair_mem_pairSep
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := M.carrier) [B, A, T, codes M.carrier, FS, L,
    powersetIn M.carrier ZFSet.omega, finSets M.carrier]
    (by simp [hB, hA, hT, hF, codes_mem, hL, hPω, hfV])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hBK, hAK, hTK, hCK, hFK, hLK, hPK, hSK⟩ := hk
  have h1K := hK.aleph1 hTK
  have hωK := hK.omega_mem hTK
  refine ⟨p, .refl hp, _, hK.height_mem, fun a ha hβa n hn r hr _ ↦ ?_⟩
  have haK : a ∉ Model.height M.carrier K := fun h ↦ ZFSet.mem_asymm h hβa
  obtain ⟨s, hs, Y, hY, ⟨hYω, w, hw, hYw⟩, hrs⟩ := hc.total r hr
  have hsK : s ∈ K := hK.countable_subset hFK isCountableIn_finSeqs_omega hs
  have hwK : w ∈ K := hK.countable_subset hωK isCountableIn_omega hw
  -- a set near the point which serves all sets of this width
  let 𝓔 := ZFSet.sep (Serves M.carrier L T A B s w) (finSets M.carrier)
  have h𝓔 : 𝓔 ∈ K := by
    have := hK.sep hSK (P := fun E ↦ ∀ Y ∈ powersetIn M.carrier ZFSet.omega,
      (∀ n ∈ ZFSet.omega.{u}, ∃ g ∈ FS.{u}, ∀ i ∈ Y, ZFSet.pair i n ∈ L →
        ∃ j ∈ w, ZFSet.pair j i ∈ g) → ∃ v ∈ FS.{u}, NLe ZFSet.omega v Y s Y ∧
          ∃ F ∈ finSets M.carrier, F ⊆ E ∧ ∀ c ∈ codes M.carrier, ∃ G ∈ A, ZFSet.pair v G ∈ B ∧
            F ⊆ G ∧ ∀ x ∈ G, x ∈ F ∨ ¬ Cov M.carrier T c x)
      (.ball 1 (.imp (.ball 3 (.bex 5 (.ball 2 ((PureDelta0.pair_mem 0 2 8).imp
        (.bex 9 (.pair_mem 0 1 2)))))) (.bex 4 (.and ((PureDelta0.subset 8 0).and
          ((PureDelta0.subset 1 1).and (.ball 1 (.ball 5 ((PureDelta0.pair_mem 0 1 2).imp
            (.pair_mem 0 1 10)))))) (.bex 9 ((PureDelta0.subset 0 3).and (.ball 11 (.bex 13
              ((PureDelta0.pair_mem 3 0 15).and ((PureDelta0.subset 2 0).and (.ball 0
                ((PureDelta0.mem 0 3).or (delta0_cov 17 18 2 0 8).not))))))))))))
      [powersetIn M.carrier ZFSet.omega, ZFSet.omega, FS, L, w, s, finSets M.carrier,
        codes M.carrier, A, B, aleph1In M.carrier, T]
      (by simp [hPK, hωK, hFK, hLK, hwK, hsK, hSK, hCK, hAK, hBK, h1K, hTK])
      (fun _ _ ↦ Iff.rfl)
    refine (ZFSet.ext fun E ↦ ?_ : 𝓔 = _) ▸ this
    simp only [𝓔, Serves, usable_part_iff, ZFSet.mem_sep]
    rfl
  have hlim : HasLimits M.carrier T 𝓔 := by
    have hδV := TransitiveModel.trans hW hδ
    let Y' := ZFSet.sep (fun E ↦ E ⊆ δ) 𝓔
    refine (hf Y' (sep_mem_of_definable (by zfdef) (hK.trans h𝓔))
      (fun E hE ↦ ZFSet.sep_subset (ZFSet.sep_subset hE))
      (.inl ⟨δ, hδ, fun E hE ↦ (ZFSet.mem_sep.mp hE).2⟩) fun c hcc ↦ ?_).mono ZFSet.sep_subset
    obtain ⟨E, hE, hEδ, hcE, hS⟩ := hex s hs w hw c hcc
    exact ⟨E, ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hE, hS⟩, hEδ⟩, hcE⟩
  obtain ⟨E, hE, hEK, hEa⟩ := h.reflect_family hK hTK h𝓔 hlim ha haK hn
  obtain ⟨hEf, hS⟩ := ZFSet.mem_sep.mp hE
  obtain ⟨v, hv, hvs, F, hF, hFE, hu⟩ := hS Y ((mem_powersetIn hω).mpr ⟨hY, hYω⟩) hYw
  have hvK : v ∈ K := hK.countable_subset hFK isCountableIn_finSeqs_omega hv
  have hEs : E ⊆ K := hK.countable_subset hEK (CccPrecaliber.isCountableIn_of_finite
    (hK.trans hEK) (mem_finSets.mp hEf).2)
  have hFK' : F ∈ K := hK.finite_mem hTK (mem_finSets.mp hF).2 fun x hx ↦ hEs (hFE hx)
  have hpK : part B A v ∈ K := hK.sep hAK (PureDelta0.pair_mem 1 0 2) [v, B] (by simp [hvK, hBK])
    fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, -, hCa⟩ := hu.reflect h hf hK hTK hpK hSK
    (fun x hx ↦ hAs (ZFSet.sep_subset hx)) (hAm.mono ZFSet.sep_subset) hFK' hn ha haK
    fun x hx ↦ hEa x (hFE hx)
  obtain ⟨hCA, hC⟩ := ZFSet.mem_sep.mp hC
  obtain ⟨-, -, b, hb, hbC, Z, hZ, hZn, hbv⟩ := hBm.mp hC
  have hZV := ((mem_powersetIn hω).mp hZ).1
  have hYn : IsNarrow ZFSet.omega FS L Y := ⟨hYω, w, hw, hYw⟩
  have hU := union_mem hZV hY
  have hUn := hZn.union hYn
  obtain ⟨t, ht, htv⟩ := hc.surj v hv _ hU hUn
  refine ⟨t, ht, (hc.le_iff t ht r hr v hv s hs _ hU Y hY hUn hYn htv hrs).mpr
    ⟨hvs.1, fun _ h ↦ ZFSet.mem_union.mpr (.inr h), hvs.2.2⟩, C, hCA, hCa,
    hD.down hbC ((hc.le_iff t ht b hb v hv v hv _ hU Z hZV hUn hZn htv hbv).mpr
      ⟨fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ _ _ _ h ↦ h⟩)⟩

/-- The iterands with narrow sets keep full systems. -/
theorem supplies_narrow_keepsFull (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) : Supplies (narrowSpec M hκ ho) KeepsFull :=
  (narrowBounded M (levels_binCode_mem M)).supplies hκ ho fun N hN T hT h hf H hH ↦ by
    obtain ⟨e, he, hc⟩ := exists_isCopy_narrow (levels_binCode_mem M) hN
    exact isFullIn_of_isCopy (hN (levels_binCode_mem M)) he hc hT h hf hH
      (proper_preserves_aleph1 N _ (isPicIn_narrow _ hN).proper hH)

end TopologyByExample.Forcing.SubOstaszewski
