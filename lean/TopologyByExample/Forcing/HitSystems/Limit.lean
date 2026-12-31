/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Late
public import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
public import TopologyByExample.Forcing.PartitionForcing.LabelFusion
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.NoNewReals.Successor
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.PartitionTight.Quotient

/-!
# Limits of iterations which keep systems with hits

A proper countable support iteration of limit length keeps the hits of a system of neighbourhoods if
all its proper initial segments do so. The proof is a fusion, with the reflection of families at the
earlier stages.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PPointLimit PPointLimit.Setup PartitionForcing

variable {w : ℕ∞} {M : CTM.{u}} {κ β k s q x n T A D θ N p : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {K : Set ZFSet.{u}}

/-- The values which some extension of `s` compatible with the earlier generic puts into
the family. The same definition applies to arbitrary ground sets of values. -/
@[expose] noncomputable def stageValues (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ)
    (hk : k ∈ insert κ κ) (K : Set ZFSet.{u}) (s A D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun v ↦ ∃ t ∈ (P S hβ).P, (P S hβ).Le t s ∧ ZFSet.pair t v ∈ D ∧
    ∃ u ∈ genericSet (P S hk) K, u = restrict t k) A

theorem stageValues_mem (hK : IsGeneric (P S hk) K) (hs : s ∈ (P S hβ).P)
    (hA : A ∈ M.carrier) (hD : D ∈ M.carrier) :
    stageValues S hβ hk K s A D ∈ (M.extend _ hK).carrier := by
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hP := hsub (P S hβ).P_mem
  have hL := hsub (P S hβ).le_mem
  have hs' := trans hP hs
  have hk' := hsub (trans (insert_mem S.κ_mem S.κ_mem) hk)
  have hG : genericSet (P S hk) K ∈ (M.extend _ hK).carrier :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hD' := hsub hD
  exact sep_mem_of_definable (by unfold ForcingPoset.Le; zfdef) (hsub hA)

/-- Quotient density gives possible values missing each compact test, with a choice of
support map `σ` for the values. -/
theorem stageValues_miss (σ : ZFSet.{u} → ZFSet.{u})
    (hm : Definable2 M.carrier fun c v ↦ Miss M.carrier T c (σ v))
    (hkb : k ⊆ β) (hK : IsGeneric (P S hk) K) (hs : s ∈ (P S hβ).P)
    (hsK : restrict s k ∈ K) (hA : A ∈ M.carrier) (hD : D ∈ M.carrier)
    (hl : ∀ r ∈ (P S hβ).P, (P S hβ).Le r s → ∀ c ∈ codes M.carrier,
      ∃ t ∈ (P S hβ).P, (P S hβ).Le t r ∧ ∃ v ∈ A, Miss M.carrier T c (σ v) ∧
        ZFSet.pair t v ∈ D) :
    ∀ c ∈ codes M.carrier, ∃ v ∈ stageValues S hβ hk K s A D, Miss M.carrier T c (σ v) := by
  have hsQ : s ∈ PartitionTight.quot S hβ k K := PartitionTight.mem_quot.mpr ⟨hs, hsK⟩
  intro c hc
  have hcM := trans codes_mem hc
  obtain ⟨t, ht, hts, v, hv, hcv, htv⟩ := PartitionTight.quot_dense hkb hK
    (R := fun t ↦ ∃ v ∈ A, Miss M.carrier T c (σ v) ∧ ZFSet.pair t v ∈ D) (by zfdef [hm]) hsQ
    fun r hr ↦ by
      obtain ⟨t, -, htr, v, hv, h⟩ := hl r hr.mem_left hr c hc
      exact ⟨t, htr, v, hv, h⟩
  exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, t, hts.mem_left, hts, htv, _,
    (mem_genericSet hK.subset).mpr (PartitionTight.mem_quot.mp ht).2, rfl⟩, hcv⟩

/-- At an earlier stage a condition of the submodel can be extended in the submodel so that it puts
a member contained in a given late neighbourhood into the family. -/
private theorem exists_next_fam (hprop : CSIterAllProper M S)
    (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N) (hkb : k ⊆ β) (hkN : k ∈ N) (hT : T ∈ N)
    (hAN : A ∈ N) (hDN : D ∈ N)
    (hK : IsGeneric (P S hk) K) (h : IsDenseSystemIn (M.extend _ hK).carrier T)
    (hlim : HasLimits (M.extend _ hK).carrier T (stageValues S hβ hk K s A D)) (hqK : q ∈ K)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hsN : s ∈ N) (hx : x ∈ aleph1In M.carrier)
    (hxN : x ∉ Model.height M.carrier N) (hn : n ∈ ZFSet.omega.{u}) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ K ∧
      ∃ v ∈ A, Near T x n v ∧ ZFSet.pair r v ∈ D := by
  obtain ⟨hPk, hLk, hpowk⟩ := csIter_reflect_stage S hm.mem hm.regular hβ hpow hm.elem hP hL
    hk hkb hkN
  have ho : (P S hk).one ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  have h1 := NoNewReals.aleph1_stage hprop hk hK
  have hV := (M.extend _ hK).model
  have hE := NoNewReals.model_extend hK h1 hm hPk hLk hpowk hq hqK
  let E := genericSubmodel (P S hk) N K
  have hNE {z : ZFSet.{u}} (hz : z ∈ N) : z ∈ E :=
    (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨_, hm.check_mem ho hz,
      isName_check (P S hk).one_mem_P z, val_check hK.one_mem z⟩
  have hground {z A : ZFSet.{u}} (hz : z ∈ E) (hA : A ∈ N) (hzA : z ∈ A) : z ∈ N := by
    obtain ⟨τ, hτ, hτn, rfl⟩ := (mem_genericSubmodel_iff _ hK.one_mem).mp hz
    exact genericSubmodel_val_mem_ground M _ hm.mem hm.regular hm.omega hpowk hm.elem hPk hLk ho hA
      hτ hτn hq hK hqK hzA
  have hGE : genericSet (P S hk) K ∈ E := (mem_genericSubmodel_iff _ hK.one_mem).mpr
    ⟨_, NoNewReals.gDot_mem_model hm ho hPk, isName_gDot (P S hk).one_mem_P,
      val_gDot hK.toIsFilter⟩
  have hWN := hm.aleph1 hP
  -- the members which can still be put into the family
  let R (v t : ZFSet.{u}) := (P S hβ).Le t s ∧ ZFSet.pair t v ∈ D ∧
    ∃ u ∈ genericSet (P S hk) K, u = restrict t k
  let W := stageValues S hβ hk K s A D
  have hW : W ∈ E := hE.sep (hNE hAN) (.bex 1 ((PureDelta0.pair_mem 0 4 3).and
    ((PureDelta0.pair_mem 0 1 5).and (.bex 6 (pureDelta0_isRestrict 0 1 8)))))
    [(P S hβ).P, (P S hβ).le, s, D, genericSet (P S hk) K, k] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hNE hP, hNE hL, hNE hsN, hNE hDN, hGE, hNE hkN]) fun _ _ ↦ Iff.rfl
  obtain ⟨v, hv, hvE, hxv⟩ := h.reflect_family hE (hNE hT) hW
    hlim (h1.symm ▸ hx) (fun hx' ↦ hxN (by
      obtain ⟨hxE, -⟩ := ZFSet.mem_inter.mp hx'
      exact ZFSet.mem_inter.mpr ⟨hground hxE hWN hx, hx⟩)) hn
  obtain ⟨hvW, ht⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨t, htE, htP, hts, htv, u, hu, rfl⟩ := hE.witness (hNE hP) (P := R v)
    ((PureDelta0.pair_mem 0 3 2).and
      ((PureDelta0.pair_mem 0 1 4).and (.bex 5 (pureDelta0_isRestrict 0 1 7))))
    [v, (P S hβ).le, s, D, genericSet (P S hk) K, k] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hvE, hNE hL, hNE hsN, hNE hDN, hGE, hNE hkN]) (fun _ _ ↦ Iff.rfl) ht
  exact ⟨t, hground htE hP htP, hts, (mem_genericSet hK.subset).mp hu, v, hvW, hxv, htv⟩

/-- It suffices to find late limits for the possible values over every earlier stage. -/
theorem settle_limit (hprop : CSIterAllProper M S) (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hne : β ≠ ∅) (hlim : ∀ k ∈ β, insert k k ∈ β)
    (hA : A ∈ M.carrier) (hD : IsFamily (P S hβ) A D) (hp : p ∈ (P S hβ).P)
    (ih : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K) s,
      (P S hβ).Le s p → restrict s k ∈ K → IsDenseSystemIn (M.extend _ hK).carrier T ∧
        HasLimits (M.extend _ hK).carrier T (stageValues S hβ hk K s A D)) :
    ∃ q, (P S hβ).Le q p ∧ ∃ γ ∈ aleph1In M.carrier, SettledFam T (P S hβ) A D q γ := by
  have hPm := (P S hβ).P_mem
  have hDm := hD.mem
  obtain ⟨θ, N, hm, hN⟩ := PartitionForcing.exists_model (V := M.carrier) (xs := [(P S hβ).P,
    (P S hβ).le, powersetIn M.carrier (P S hβ).P, T, D, p, A]) (by
      simp [hPm, hT, hDm, hA, trans hPm hp, (P S hβ).le_mem, powersetIn_mem hPm])
  have hPN := hN (P S hβ).P (by simp)
  have hTN := hN T (by simp)
  obtain ⟨ρ, H⟩ := LabelFusion.Route.exists_route hprop hne hlim hm
    (hm.elem.2.2.1 (hN _ (by simp))) hPN (hN (P S hβ).le (by simp))
  obtain ⟨e, he, x, m, hx, hxe, β', hβ', hcl⟩ := h.exists_list hT hm.height_mem
  -- the requirements
  have hnb := definable_near hT
  have hle := definable_le (P S hβ)
  have hpM : p ∈ M.carrier := trans hPm hp
  have hW := aleph1In_mem (M := M.carrier)
  let J (i s : ZFSet.{u}) : Prop := (P S hβ).Le s p ∧ ∀ j ∈ i, ∀ x ∈ aleph1In M.carrier,
    ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair j (ZFSet.pair x n) ∈ e →
      ∃ v ∈ A, Near T x n v ∧ ZFSet.pair s v ∈ D
  obtain ⟨q, hqp, hq⟩ := LabelFusion.exists_fusion H (J := J) (by unfold J; zfdef [hle, hnb])
    (fun i K hK q hqK hq s hsN _ hsK ⟨hsp, hJ⟩ ↦ by
      obtain ⟨hd, hvals⟩ := ih _ (H.info i).2 _ K hK s hsp hsK
      obtain ⟨r, hrN, hrs, hrK, hr⟩ := exists_next_fam hprop hm H.power hPN H.order (H.sub i)
        (H.info i).1 hTN (hN A (by simp)) (hN D (by simp)) hK hd hvals hqK hq hsN
        (hx i).1 (hx i).2 (zfNat_mem_omega (m i))
      refine ⟨r, hrN, hrs, hrK, hrs.trans hsp, fun j hj y hy n hn hjy ↦ ?_⟩
      obtain ⟨j, hji, rfl⟩ := mem_zfNat_nat_iff.mp hj
      rcases (Nat.lt_succ_iff.mp hji).lt_or_eq with hlt | rfl
      · obtain ⟨v, hv, hnv, hsv⟩ := hJ _ (mem_zfNat_nat_iff.mpr ⟨j, hlt, rfl⟩) y hy n hn hjy
        exact ⟨v, hv, hnv, hD.down hsv hrs⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hxe j _).mp hjy)
        exact hr) hp (hN p (by simp))
    ⟨.refl hp, fun j hj ↦ (ZFSet.notMem_empty j hj).elim⟩
  refine ⟨q, hqp, β', hβ', fun a ha hβa n hn r hr hrq ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl a ha hβa n hn
  obtain ⟨u, hur, s, -, hus, -, hJ⟩ := hq (j + 1) r hrq
  obtain ⟨v, hv, hxv, hsv⟩ := hJ _ (mem_zfNat_nat_iff.mpr ⟨j, by omega, rfl⟩) _ (hx j).1 _
    (zfNat_mem_omega (m j)) ((hxe j _).mpr rfl)
  exact ⟨u, hur.mem_left, hur, v, hv, fun b hb ↦ hj b (hxv b hb), hD.down hsv hus⟩

/-- **Limit stages.** A system with hits at all stages before a limit stage of a proper
countable support iteration has them at this stage. -/
theorem isHitIn_limit (hw1 : 1 ≤ w) (hprop : CSIterAllProper M S) (hT : T ∈ M.carrier)
    (h : IsDenseSystemIn M.carrier T) (hne : β ≠ ∅) (hlim : ∀ k ∈ β, insert k k ∈ β)
    (ih : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      IsHitIn w (M.extend _ hK).carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (P S hβ) G) :
    IsHitIn w (M.extend _ hG).carrier T := by
  refine isHitIn_extend hG (NoNewReals.aleph1_stage hprop hβ hG) hT
    fun A hA hAs hAm D hD p hp hl ↦ ?_
  refine settle_limit hprop hT h hne hlim hA hD hp ?_
  intro k hkb hk K hK s hsp hsK
  have h1 := NoNewReals.aleph1_stage hprop hk hK
  have hd := ih _ hkb hk K hK
  refine ⟨h.mono_hit hw1 (subset_genericExtension _ hK.one_mem) h1 hd,
    hd _ (stageValues_mem hK hsp.mem_left hA hD.mem)
      (fun _ hv ↦ finSets_congr h1 ▸ hAs (ZFSet.sep_subset hv))
      ((narrow_congr h1).mpr (hAm.mono ZFSet.sep_subset)) ((unbdd_congr h1).mpr ?_)⟩
  have ho := (ZFSet.isOrdinal_succ S.κ_ord).mem hβ
  exact stageValues_miss id (definable_miss hT) (ho.isTransitive _ hkb)
    hK hsp.mem_left hsK hA hD.mem (hl.mono hsp)

end TopologyByExample.Forcing.SubOstaszewski
