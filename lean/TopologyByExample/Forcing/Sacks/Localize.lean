/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sacks.Spec
public import TopologyByExample.Forcing.TreeIteration.LocalBranches
public import TopologyByExample.Forcing.TreeIteration.ScheduleFusion
import TopologyByExample.Forcing.Internal.Selector

/-!
# Localization and the Sacks Property for Iterated Sacks Forcing

This module proves finite localization and the Sacks slalom property for the length-`ω₂`
countable-support iteration of Sacks forcing `sacksIterPoset M`:

- `sacks_narrow_successor`: any predense antichain `A ∈ M` at a successor stage `P_{ξ+1}` can be
  narrowed to a finite subset `C ⊆ A` of size at most `sacksWidth n = 2 ^ (n - 1)` while preserving
  fusion level `n` at coordinate `ξ`.
- `sacksIter_keep_predense_finite`: any predense set `D ∈ M` in `P_β` can be narrowed to a finite
  subset `E ⊆ D` of size at most `(sacksWidth n) ^ F.card` while preserving level `n` on a finite
  set `F ⊆ dom p` of active coordinates.
- `sacksIter_fusion_meet_bounded`: bounded-history fusion where at step `n` at most `n * n`
  coordinates are protected.
- `sacksIter_slalom`: the Sacks property — every function `f : ω → A` in `M[G]` (for arbitrary
  `A ∈ M`) is captured by a ground-model slalom `Sl : ω → 𝒫^M(A)` with `|Sl(k)| ≤ 2 ^ (k ^ 3)`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreeIterLocal TreeIterSchedule

/-! ## Section 1: Finite Antichain Narrowing at Successor Stages -/

section FiniteNarrowing

attribute [local instance] sacksTreeIteration

/-- Narrow an arbitrary predense antichain `A ∈ M` at a successor stage `P_{ξ+1}` to a finite
predense subset `C ⊆ A` of size at most `sacksWidth n`, while preserving level `n` at `ξ`. -/
theorem sacks_narrow_successor (M : CTM.{u}) {ξ p A : ZFSet.{u}}
    (hξ : ξ ∈ aleph2In M.carrier)
    (hp : p ∈ (succPoset M hξ).P) (hdp : ξ ∈ dom p)
    (hA : A ∈ M.carrier) (ha : (succPoset M hξ).IsAntichain A)
    (hd : ∀ a ∈ A, ξ ∈ dom a) (hpred : IsPredenseBelow (succPoset M hξ) A p) (n : ℕ) :
    ∃ r, (succPoset M hξ).Le r p ∧ TreeIterKeep M hξ (zfNat.{u} n) r p ∧
      ∃ f : Fin (sacksWidth n) → ZFSet.{u}, (∀ j, f j ∈ A) ∧
        let C := ZFSet.sUnion (ZFSet.range (fun j => ({f j} : ZFSet.{u})))
        C ∈ M.carrier ∧ IsCountableIn M.carrier C ∧ C ⊆ A ∧
          IsPredenseBelow (succPoset M hξ) C r := by
  have hr0 := (csIter_le_restrict (sacksIterSpec M) (ZFSet.mem_insert_of_mem _ hξ)
    (succ_mem M hξ) (.refl hp)).mem_left
  obtain ⟨G, hG, hgp⟩ := exists_generic M (prev M hξ) hr0
  let N := (M.extend _ hG).carrier
  have : TransitiveModel N := (M.extend _ hG).model
  have hT := eval_last hG hp hdp hgp
  have hpr := fibre_predense hG hp hdp hgp hA ha.1 hd hpred
  rw [TreeIteration.eval M hξ hG] at hT hpr
  have hT_tree : IsSacksTree N (val G (apply p ξ)) := mem_sacksP.mp hT
  let k := n - 1
  have hPick : ∀ w : Fin k → Bool,
      ∃ a ∈ A, restrict a ξ ∈ G ∧
        ∃ V, (sacksPoset N).Le V (sacksSubtree (val G (apply p ξ))
          (sacksBranch (val G (apply p ξ)) k w)) ∧
          (sacksPoset N).Le V (val G (apply a ξ)) := by
    intro w
    obtain ⟨v, hvF, V, _, hVT, hVv⟩ := hpr _ (sacksSubtree_le hT_tree
      (sacksBranch_mem hT_tree k w))
    obtain ⟨a, haA, hag, rfl⟩ := (mem_fibre hG ha.1 hd).mp hvF
    exact ⟨a, haA, hag, V, hVT, hVv⟩
  choose aFun haA haG V hVT hVa using hPick
  obtain ⟨hS, hPieces⟩ := sacks_keep_pieces hT_tree n V hVT
  let S := sacksUnion k V
  have hCardEq : Fintype.card (Fin k → Bool) = sacksWidth n := by
    simp [sacksWidth, k]
  let e : Fin (sacksWidth n) ≃ (Fin k → Bool) :=
    (finCongr hCardEq.symm).trans (Fintype.equivFin (Fin k → Bool)).symm
  let f : Fin (sacksWidth n) → ZFSet.{u} := fun j => aFun (e j)
  let C : ZFSet.{u} := ZFSet.sUnion (ZFSet.range (fun j => ({f j} : ZFSet.{u})))
  have hCM : C ∈ M.carrier := sUnion_mem (finite_range_mem fun j =>
    singleton_mem (M.model.trans hA (haA (e j))))
  have hMemC : ∀ x, x ∈ C ↔ ∃ w : Fin k → Bool, x = aFun w := fun x => by
    simp only [C, ZFSet.mem_sUnion, ZFSet.mem_range]
    constructor
    · rintro ⟨_, ⟨j, rfl⟩, hMem⟩
      exact ⟨e j, ZFSet.mem_singleton.mp hMem⟩
    · rintro ⟨w, rfl⟩
      exact ⟨{aFun w}, ⟨e.symm w, by simp [f]⟩, ZFSet.mem_singleton.mpr rfl⟩
  have hCsub : C ⊆ A := fun x hx => by
    obtain ⟨w, rfl⟩ := (hMemC x).mp hx; exact haA w
  have hCctbl : IsCountableIn M.carrier C := by
    have hEq : C = sacksUnion k (fun w => {aFun w}) := ZFSet.ext fun x => by
      rw [hMemC, mem_sacksUnion_iff]
      exact exists_congr fun _ => ZFSet.mem_singleton.symm
    rw [hEq]
    exact sacksUnion_isCountableIn (fun w => singleton_mem (M.model.trans hA (haA w)))
      (fun w => isCountableIn_singleton (M.model.trans hA (haA w)))
  have hCompatInC : ∀ a ∈ A, restrict a ξ ∈ G →
      ((stage M hξ).eval hG).Compat S (val G (apply a ξ)) → a ∈ C := by
    intro a haMem hag hComp
    rw [TreeIteration.eval M hξ hG] at hComp
    obtain ⟨R, _, hRS, hRa⟩ := hComp
    obtain ⟨w, R', hR'R, hR'V⟩ := hPieces R hRS
    have hR'P : R' ∈ (sacksPoset N).P := mem_sacksP.mpr (sacksPoset_le_iff.mp hR'R).1
    have hCompVal : ((stage M hξ).eval hG).Compat
        (val G (apply a ξ)) (val G (apply (aFun w) ξ)) := by
      rw [TreeIteration.eval M hξ hG]
      exact ⟨R', hR'P, (sacksPoset N).le_trans hR'R hRa, (sacksPoset N).le_trans hR'V (hVa w)⟩
    have hEq : a = aFun w := by
      by_contra hne
      exact ha.2 a haMem (aFun w) (haA w) hne
        (lift_compat hG (ha.1 haMem) (hd a haMem) hag (ha.1 (haA w)) (hd (aFun w) (haA w))
          (haG w) hCompVal)
    exact (hMemC a).mpr ⟨w, hEq⟩
  obtain ⟨r, hr, hrk, hrc⟩ := pullback hG hp hdp hgp hA hd hpred hCM hS hCompatInC
  exact ⟨r, hr, hrk, f, fun j => haA (e j), hCM, hCctbl, hCsub, hrc⟩

/-- A finite tuple of elements of `D` encoded as a set in `M`. -/
def finRangeZF {k : ℕ} (f : Fin k → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.range (fun j : Fin k => ({f j} : ZFSet.{u})))

theorem mem_finRangeZF {k : ℕ} {f : Fin k → ZFSet.{u}} {x : ZFSet.{u}} :
    x ∈ finRangeZF f ↔ ∃ j : Fin k, x = f j := by
  simp only [finRangeZF, ZFSet.mem_sUnion, ZFSet.mem_range]
  exact ⟨fun ⟨_, ⟨j, rfl⟩, h⟩ => ⟨j, ZFSet.mem_singleton.mp h⟩,
    fun ⟨j, h⟩ => ⟨{f j}, ⟨j, rfl⟩, ZFSet.mem_singleton.mpr h⟩⟩

theorem finRangeZF_mem {N : Set ZFSet.{u}} [TransitiveModel N] {k : ℕ} {f : Fin k → ZFSet.{u}}
    (hf : ∀ j, f j ∈ N) : finRangeZF f ∈ N :=
  sUnion_mem (finite_range_mem fun j => singleton_mem (hf j))

/-- Definability of `∃ g ∈ funsIn M (zfNat K) D, IsPredenseBelow P (ran g) q`. -/
private theorem definable_exists_finPredense (M : CTM.{u}) {β D : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hD : D ∈ M.carrier) (K : ℕ) :
    Definable1 M.carrier (fun q => ∃ g ∈ funsIn M.carrier (zfNat.{u} K) D,
      IsPredenseBelow (csIterPoset M (sacksIterSpec M) hβ) (ran g) q) := by
  let P := csIterPoset M (sacksIterSpec M) hβ
  have hK : zfNat.{u} K ∈ M.carrier := M.model.trans omega_mem (zfNat_mem_omega K)
  have hFuns := funsIn_mem hK hD
  have hPred : DefinablePred M.carrier (fun ρ =>
      ∀ r ∈ P.P, P.Le r (ρ 1) →
        ∃ x ∈ P.P, (∃ i ∈ zfNat.{u} K, ZFSet.pair i x ∈ ρ 0) ∧ P.Compat r x) :=
    DefinablePred.ball_const M.model.trans P.P_mem
      ((P.delta0_le 0 2).toDefinable.imp
        (DefinablePred.bex_const M.model.trans P.P_mem
          ((DefinablePred.bex_const M.model.trans hK
            (PureDelta0.pair_mem 0 1 3).toDefinablePred).and
            (P.delta0_compat 1 0).toDefinable)))
  refine (DefinablePred.bex_const M.model.trans hFuns hPred).of_iff fun ρ _ => ?_
  simp only [envCons_zero, envCons_succ]
  refine exists_congr fun g => and_congr_right fun hg => ?_
  have hgF := (mem_funsIn hK hD).mp hg
  constructor
  · intro h r hr
    obtain ⟨x, _, ⟨i, hi, hix⟩, hcomp⟩ := h r hr.mem_left hr
    exact ⟨x, mem_ran.mpr ⟨i, hix⟩, hcomp⟩
  · intro h r _ hr
    obtain ⟨x, hx, hcomp⟩ := h r hr
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    have hi : i ∈ zfNat.{u} K := (ZFSet.pair_mem_prod.mp (hgF.2.1 hix)).1
    exact ⟨x, hcomp.choose_spec.2.2.mem_right, ⟨i, hi, hix⟩, hcomp⟩

/-- Finite localization for an arbitrary predense set `D ∈ M` in
`csIterPoset M (sacksIterSpec M) hβ`, simultaneously preserving level `n` on a finite set
`F ⊆ dom p` of active coordinates. -/
theorem sacksIter_keep_predense_finite (M : CTM.{u}) {β p D : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hp : p ∈ (csIterPoset M (sacksIterSpec M) hβ).P)
    (n : ℕ) (F : Finset ZFSet.{u}) (hF : ∀ ξ ∈ F, ξ ∈ dom p)
    (hD : D ∈ M.carrier) (hd : IsPredenseBelow (csIterPoset M (sacksIterSpec M) hβ) D p) :
    ∃ q, (csIterPoset M (sacksIterSpec M) hβ).Le q p ∧
      (∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ F → TreeIterKeep M hξ (zfNat.{u} n) q p) ∧
      ∃ f : Fin ((sacksWidth n) ^ F.card) → ZFSet.{u}, (∀ j, f j ∈ D) ∧
        IsPredenseBelow (csIterPoset M (sacksIterSpec M) hβ) (finRangeZF f) q := by
  classical
  let S := sacksIterSpec M
  let P := csIterPoset M S hβ
  let L := sacksWidth n
  induction F using Finset.strongInductionOn generalizing p with
  | _ F ih =>
    rcases F.eq_empty_or_nonempty with rfl | hne
    · obtain ⟨a, ha, q, -, hqp, hqa⟩ := hd p (.refl hp)
      rw [Finset.card_empty, pow_zero]
      exact ⟨q, hqp, by simp, fun _ => a, fun _ => ha, fun v hv =>
        ⟨a, mem_finRangeZF.mpr ⟨0, rfl⟩, .of_le (hv.trans hqa)⟩⟩
    let X : Set Ordinal.{u} := {r | ∃ ξ ∈ F, ξ.rank = r}
    have hx : X.Nonempty := by
      obtain ⟨ξ, hξ⟩ := hne
      exact ⟨ξ.rank, ξ, hξ, rfl⟩
    obtain ⟨ξ, hξF, hmin⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) X hx
    have hdξ := hF _ hξF
    have hξβ := ((mem_csIterP S hβ).mp hp).2.2.1 hdξ
    have hξ := csIter_subset_kappa S hβ hξβ
    let δ := insert ξ ξ
    have hδ := succ_mem M hξ
    have hδβ : δ ⊆ β := by
      intro η hη
      rcases ZFSet.mem_insert_iff.mp hη with rfl | h
      · exact hξβ
      exact (csIter_isOrdinal S hβ).isTransitive _ hξβ h
    let E := F.erase ξ
    have hE : ∀ η ∈ E, η ∈ dom p ∧ η ∉ δ := by
      intro η hη
      obtain ⟨hne, h⟩ := Finset.mem_erase.mp hη
      refine ⟨hF η h, fun h' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp h' with he | he
      · exact hne he
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) X
        ⟨η, h, rfl⟩ (hmin ▸ ZFSet.rank_lt_of_mem he)
    let K := L ^ E.card
    let R := succPoset M hξ
    let A0 := ZFSet.sep (fun a => ∃ v ∈ P.P, a = restrict v δ ∧ Protected M hβ n E p v ∧
        ∃ g ∈ funsIn M.carrier (zfNat.{u} K) D, IsPredenseBelow P (ran g) v) R.P
    have hA0_mem : A0 ∈ M.carrier := by
      have hRestr := (Delta0Pred.isRestrict M.model.trans TransitiveModel.nonempty 2 0 1).spec
        (csIter_mem_M S hδ)
      have hBody : Definable2 M.carrier (fun a v => a = restrict v δ ∧ Protected M hβ n E p v ∧
          ∃ g ∈ funsIn M.carrier (zfNat.{u} K) D, IsPredenseBelow P (ran g) v) :=
        hRestr.toDefinable.and (((definable_protected hp n E (fun η h => (hE η h).1)).and
          (definable_exists_finPredense M hβ hD K)).reindex (fun _ => 1))
      have hEx := DefinablePred.bex_const M.model.trans P.P_mem
        (hBody.reindex (fun | 0 => 1 | _ => 0))
      exact sep_mem_of_definable (hEx.of_iff fun _ _ => Iff.rfl) R.P_mem
    have hA0_dense : R.IsDenseBelow (restrict p δ) A0 := by
      intro r hr hrp
      obtain ⟨hu, hur, hup, -⟩ := csIterConcat_props S hδ hβ hδβ hr hp hrp
      have hdom := ((csIterPoset_le_iff S hβ).mp hup).2.2.1
      obtain ⟨v, hv, hk, b, hbD, hbPred⟩ := ih E (Finset.erase_ssubset hξF) hu
        (fun η h => hdom (hE η h).1) (fun z hz => hd z (hz.trans hup))
      have hle := csIter_le_restrict S hδ hβ hv
      rw [hur] at hle
      have hk' : Protected M hβ n E p v := by
        refine ⟨hv.trans hup, fun η hη hηE G hG hg => ?_⟩
        have h := hk η hη hηE G hG hg
        rw [concat_apply ((mem_csIterP S hβ).mp hp).2.1 ((mem_csIterP S hβ).mp hu).2.1
          (hE η hηE).1 (hE η hηE).2] at h
        exact h
      let g := zfFinSeq K b
      have hgM : g ∈ M.carrier := by
        have hAux : ∀ (m : ℕ) (h : Fin m → ZFSet.{u}),
            (∀ j, h j ∈ M.carrier) → zfFinSeq m h ∈ M.carrier := by
          intro m h hh
          induction m with
          | zero => exact empty_mem M.carrier
          | succ m ihm =>
            exact insert_mem (pair_mem (M.model.trans omega_mem (zfNat_mem_omega m))
              (hh (Fin.last m))) (ihm _ fun i => hh i.castSucc)
        exact hAux K b fun j => M.model.trans hD (hbD j)
      have hgF : g ∈ funsIn M.carrier (zfNat.{u} K) D := by
        refine (mem_funsIn (M.model.trans omega_mem (zfNat_mem_omega K)) hD).mpr ⟨hgM,
          fun pr hpr => ?_, fun x hx => ?_⟩
        · obtain ⟨j, rfl⟩ := mem_zfFinSeq_iff.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr j.isLt, hbD j⟩
        · obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hx
          refine ⟨b ⟨j, hj⟩, mem_zfFinSeq_iff.mpr ⟨⟨j, hj⟩, rfl⟩, fun y hy => ?_⟩
          obtain ⟨j', hj'⟩ := mem_zfFinSeq_iff.mp hy
          obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj'
          have hFin : (⟨j, hj⟩ : Fin K) = j' := Fin.ext (zfNat_injective h1)
          exact hFin ▸ h2
      have hRanEq : ran g = finRangeZF b := ZFSet.ext fun x => by
        rw [mem_ran, mem_finRangeZF]
        constructor
        · rintro ⟨i, hix⟩
          obtain ⟨j, hj⟩ := mem_zfFinSeq_iff.mp hix
          exact ⟨j, (ZFSet.pair_inj.mp hj).2⟩
        · rintro ⟨j, rfl⟩
          exact ⟨zfNat.{u} j.val, mem_zfFinSeq_iff.mpr ⟨j, rfl⟩⟩
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hle.mem_left, v, hv.mem_left, rfl, hk', g, hgF,
        hRanEq.symm ▸ hbPred⟩, hle⟩
    have hpR := (csIter_le_restrict S hδ hβ (.refl hp)).mem_left
    have hξδ : ξ ∈ δ := ZFSet.mem_insert _ _
    have hdR : ξ ∈ dom (restrict p δ) := by
      rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hdξ, hξδ⟩
    obtain ⟨A, hA, hAA0, hmax⟩ := exists_max_antichain_in_subset R hA0_mem ZFSet.sep_subset
    obtain ⟨hAM, ha⟩ := (mem_antichainsIn R).mp hA
    have hpredA : IsPredenseBelow R A (restrict p δ) := by
      intro a h
      obtain ⟨b, hb, hba⟩ := hA0_dense a h.mem_left h
      obtain ⟨c, hc, w, hw, hwb, hwc⟩ := hmax b hb
      exact ⟨c, hc, w, hw, hwb.trans hba, hwc⟩
    have hda : ∀ a ∈ A, ξ ∈ dom a := fun a haA => by
      obtain ⟨_, v, -, rfl, hv, -⟩ := ZFSet.mem_sep.mp (hAA0 haA)
      exact ((csIterPoset_le_iff S hδ).mp (csIter_le_restrict S hδ hβ hv.1)).2.2.1 hdR
    obtain ⟨r, hr, hrk, aList, haList, hCM, hCctbl, hCA, hCr⟩ :=
      sacks_narrow_successor M hξ hpR hdR hAM ha hda hpredA n
    let C := ZFSet.sUnion (ZFSet.range (fun j : Fin L => ({aList j} : ZFSet.{u})))
    have hPickG : ∀ j : Fin L, ∃ v ∈ P.P, aList j = restrict v δ ∧ Protected M hβ n E p v ∧
        ∃ g ∈ funsIn M.carrier (zfNat.{u} K) D, IsPredenseBelow P (ran g) v := fun j =>
      (ZFSet.mem_sep.mp (hAA0 (haList j))).2
    choose vList hvList haEq hvProt gList hgList hgPred using hPickG
    have hK_mem : zfNat.{u} K ∈ M.carrier := M.model.trans omega_mem (zfNat_mem_omega K)
    let e : Fin K × Fin L ≃ Fin (K * L) := finProdFinEquiv
    let fAll : Fin (K * L) → ZFSet.{u} := fun idx =>
      let pair := e.symm idx
      apply (gList pair.2) (zfNat.{u} pair.1.val)
    have hfAll_mem : ∀ idx, fAll idx ∈ D := fun idx =>
      apply_mem_codomain ((mem_funsIn hK_mem hD).mp (hgList (e.symm idx).2)).2
        (zfNat_mem_iff.mpr (e.symm idx).1.isLt)
    let H := finRangeZF fAll
    have hHM : H ∈ M.carrier := finRangeZF_mem fun idx => M.model.trans hD (hfAll_mem idx)
    have hAntiC : R.IsAntichain C := ⟨fun _ h => ha.1 (hCA h),
      fun a h b h' => ha.2 a (hCA h) b (hCA h')⟩
    have hCsubBr : C ⊆ branches M hβ hδ n E p H := by
      intro a haC
      obtain ⟨s, hsR, has⟩ := ZFSet.mem_sUnion.mp haC
      obtain ⟨j, rfl⟩ := ZFSet.mem_range.mp hsR
      obtain rfl : a = aList j := ZFSet.mem_singleton.mp has
      unfold branches
      refine ZFSet.mem_sep.mpr
        ⟨ha.1 (haList j), vList j, hvList j, haEq j, hvProt j, fun w hw => ?_⟩
      obtain ⟨b, hbRan, hwb⟩ := hgPred j w hw
      obtain ⟨x, hxb⟩ := mem_ran.mp hbRan
      have hgF := ((mem_funsIn hK_mem hD).mp (hgList j)).2
      have hxK : x ∈ zfNat.{u} K := (ZFSet.pair_mem_prod.mp (hgF.1 hxb)).1
      obtain ⟨m, hm, rfl⟩ := mem_zfNat_nat_iff.mp hxK
      have hbEq : b = fAll (e ((⟨m, hm⟩ : Fin K), j)) := by
        dsimp only [fAll]
        rw [Equiv.symm_apply_apply]
        exact (apply_eq_of_mem (isFunction_of_isFunc hgF) hxb).symm
      exact ⟨b, mem_finRangeZF.mpr ⟨e ((⟨m, hm⟩ : Fin K), j), hbEq⟩, hwb⟩
    obtain ⟨q, hq, hres, hpr⟩ := mix_branches hδβ hp hr n E hE hHM hCM hCctbl hAntiC hCr hCsubBr
    have hkeepξ : TreeIterKeep M hξ (zfNat.{u} n) q p := by
      have hdq := ((csIterPoset_le_iff S hβ).mp hq.1).2.2.1 hdξ
      rw [← hres] at hrk
      have hξs : ξ ⊆ δ := fun _ h => ZFSet.mem_insert_of_mem _ h
      unfold TreeIterKeep at hrk
      rw [restrict_restrict_of_subset hξs,
        apply_restrict ((mem_csIterP S hβ).mp hq.1.mem_left).2.1 hdq hξδ,
        apply_restrict ((mem_csIterP S hβ).mp hp).2.1 hdξ hξδ] at hrk
      exact hrk
    refine ⟨q, hq.1, fun η hη hmem => ?_, ?_⟩
    · by_cases he : η = ξ
      · subst η; exact hkeepξ
      exact hq.2 η hη (Finset.mem_erase.mpr ⟨he, hmem⟩)
    have hPowEq : K * L = L ^ F.card := by
      dsimp only [K]; rw [← pow_succ, Finset.card_erase_add_one hξF]
    let fOut : Fin (L ^ F.card) → ZFSet.{u} := fun idx => fAll (idx.cast hPowEq.symm)
    refine ⟨fOut, fun idx => hfAll_mem _, fun v hv => ?_⟩
    obtain ⟨a, haH, hcomp⟩ := hpr v hv
    obtain ⟨idx, rfl⟩ := mem_finRangeZF.mp haH
    refine ⟨fAll idx, mem_finRangeZF.mpr ⟨idx.cast hPowEq, ?_⟩, hcomp⟩
    simp [fOut]

end FiniteNarrowing

/-! ## Section 2: Bounded-History Fusion and the Sacks Slalom Property -/

section SacksSlalom

attribute [local instance] sacksTreeIteration

/-- Length-tracking step transition: like `TreeIterSchedule.Step`, except
`dom h' = insert (dom h) (dom h)` so at step `n` the history has length `n`. -/
private def BoundedStep (M : CTM.{u}) {β : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (n u h q h' : ZFSet.{u}) : Prop :=
  Step M hβ R n u h q h' ∧ dom h = n ∧ dom h' = insert n n

private theorem pureDelta0_dom_eq (a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) = ρ b) :=
  ((PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))).and
    (PureDelta0.ball b (PureDelta0.mem_dom 0 (a + 1)))).of_iff fun ρ => by
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
      fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩

private theorem pureDelta0_dom_eq_succ (a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) = insert (ρ b) (ρ b)) :=
  ((PureDelta0.ball_dom a ((PureDelta0.eq 0 (b + 1)).or (PureDelta0.mem 0 (b + 1)))).and
    ((PureDelta0.mem_dom b a).and (PureDelta0.ball b (PureDelta0.mem_dom 0 (a + 1))))).of_iff
      fun ρ => by
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨h1, h2, h3⟩
      exact ZFSet.ext fun x => by
        rw [ZFSet.mem_insert_iff]
        exact ⟨h1 x, fun hx => hx.elim (fun h => h ▸ h2) (h3 x)⟩
    · intro h
      refine ⟨fun x hx => ZFSet.mem_insert_iff.mp (h ▸ hx),
        h.symm ▸ ZFSet.mem_insert _ _,
        fun x hx => h.symm ▸ ZFSet.mem_insert_of_mem _ hx⟩

private theorem boundedStep_def (M : CTM.{u}) {β : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R) :
    DefinablePred M.carrier (fun ρ => BoundedStep M hβ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
  (step_def M hβ hR).and
    ((pureDelta0_dom_eq 2 0).toDefinablePred.and (pureDelta0_dom_eq_succ 4 0).toDefinablePred)

/-- Cardinality bound on `Marked h (zfNat n) u` when `dom h = zfNat n`. -/
private theorem card_marked_le {N : Set ZFSet.{u}} [TransitiveModel N] {β u h : ZFSet.{u}}
    (hs : dom u ⊆ β) (hh : h ∈ finSeqs (rows N β)) {n : ℕ} (hdh : dom h = zfNat.{u} n) :
    (finite_marked hs hh n).toFinset.card ≤ n * n := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hh
  have hmEq : m = zfNat.{u} n := (dom_eq_of_isFunc hf).symm.trans hdh
  subst hmEq
  let X := {ξ | Marked h (zfNat.{u} n) u ξ}
  have hex (x : X) : ∃ z : Fin n × Fin n,
      ZFSet.pair x.val (zfNat.{u} z.2.val) ∈ apply h (zfNat.{u} z.1.val) := by
    obtain ⟨_, f, hr, j, hj, hx⟩ := x.property
    obtain ⟨i, hi⟩ := mem_ran.mp hr
    have hi' := (ZFSet.pair_mem_prod.mp (hf.1 hi)).1
    obtain ⟨a, ha, rfl⟩ := mem_zfNat_nat_iff.mp hi'
    obtain ⟨b, hb, rfl⟩ := mem_zfNat_nat_iff.mp hj
    exact ⟨(⟨a, ha⟩, ⟨b, hb⟩), (apply_eq_of_mem (isFunction_of_isFunc hf) hi).symm ▸ hx⟩
  choose e he using hex
  have hi : Function.Injective e := by
    intro x y hxy
    have hr := apply_mem_codomain hf (zfNat_mem_iff.mpr (e y).1.isLt)
    have hx := he x
    rw [hxy] at hx
    exact Subtype.ext ((ZFSet.mem_sep.mp hr).2 _ (hs x.property.1) _ (hs y.property.1)
      _ (zfNat_mem_omega (e y).2.val) hx (he y))
  have : Fintype X := (finite_marked hs hh n).fintype
  calc (finite_marked hs hh n).toFinset.card
      = Fintype.card X := by rw [Set.Finite.card_toFinset]
    _ ≤ Fintype.card (Fin n × Fin n) := Fintype.card_le_of_injective e hi
    _ = n * n := by simp

private theorem dom_consFinSeq_zfNat {A f h : ZFSet.{u}} {i : ℕ}
    (hh : h ∈ finSeqs A) (hdh : dom h = zfNat.{u} i) :
    dom (consFinSeq f h) = insert (zfNat.{u} i) (zfNat.{u} i) := by
  obtain ⟨m, _, hx⟩ := mem_finSeqs.mp hh
  have hmEq : m = zfNat.{u} i := (dom_eq_of_isFunc hx).symm.trans hdh
  subst hmEq
  have hF_ran : ZFSet.IsFunc (zfNat.{u} i) (ran h) h := by
    have h1 := (isFunction_of_isFunc hx).isFunc_dom_ran
    rwa [dom_eq_of_isFunc hx] at h1
  have hMemC : ∀ pr, pr ∈ consFinSeq f h ↔
      pr = ZFSet.pair ∅ f ∨ ∃ k g, ZFSet.pair k g ∈ h ∧ pr = ZFSet.pair (insert k k) g := by
    intro pr
    have h1 := mem_consFinSeq (p := pr) (s := h) (x := f) ⟨zfNat i, zfNat_mem_omega i, hF_ran⟩
    simpa only [zfNat] using h1
  refine ZFSet.ext fun x => ?_
  rw [mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    rcases (hMemC _).mp hy with h0 | ⟨k, g, hkg, hk⟩
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h0
      exact zfNat_mem_iff.mpr (Nat.zero_lt_succ i)
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hk
      have hkI : k ∈ zfNat.{u} i := (ZFSet.pair_mem_prod.mp (hx.1 hkg)).1
      obtain ⟨a, ha, rfl⟩ := mem_zfNat_nat_iff.mp hkI
      exact zfNat_mem_iff.mpr (Nat.succ_lt_succ ha)
  · intro hxI
    change x ∈ zfNat.{u} (i + 1) at hxI
    obtain ⟨a, ha, rfl⟩ := mem_zfNat_nat_iff.mp hxI
    cases a with
    | zero => exact ⟨f, (hMemC _).mpr (Or.inl rfl)⟩
    | succ a =>
      have haI : zfNat.{u} a ∈ zfNat.{u} i := zfNat_mem_iff.mpr (Nat.lt_of_succ_lt_succ ha)
      obtain ⟨y, hy, _⟩ := hx.2 (zfNat a) haI
      exact ⟨y, (hMemC _).mpr (Or.inr ⟨zfNat a, y, hy, rfl⟩)⟩

/-- Bounded-history tree fusion: identical to `treeIter_fusion_meet`, except the step hypothesis
receives `F.card ≤ n * n`. -/
theorem sacksIter_fusion_meet_bounded (M : CTM.{u}) {β p : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hp : p ∈ (csIterPoset M (sacksIterSpec M) hβ).P)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (hm : ∀ n ∈ ZFSet.omega.{u}, ∀ q r, (csIterPoset M (sacksIterSpec M) hβ).Le r q →
      R n q → R n r)
    (hs : ∀ (n : ℕ) u, (csIterPoset M (sacksIterSpec M) hβ).Le u p →
      ∀ F : Finset ZFSet.{u}, F.card ≤ n * n → (∀ ξ ∈ F, ξ ∈ dom u) →
      ∃ q, (csIterPoset M (sacksIterSpec M) hβ).Le q u ∧
        (∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ F → TreeIterKeep M hξ (zfNat.{u} n) q u) ∧
          R (zfNat.{u} n) q) :
    ∃ q, (csIterPoset M (sacksIterSpec M) hβ).Le q p ∧ ∀ n ∈ ZFSet.omega.{u}, R n q := by
  classical
  let P := csIterPoset M (sacksIterSpec M) hβ
  let A := ZFSet.sep (fun u => P.Le u p) P.P
  let B := finSeqs (rows M.carrier β)
  have hβM := csIter_mem_M (sacksIterSpec M) hβ
  have hA : A ∈ M.carrier := sep_mem_of_definable
    (((P.delta0_le 1 0).spec (M.model.trans P.P_mem hp)).toDefinable.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) P.P_mem
  have hB : B ∈ M.carrier := finSeqs_mem_of_mem (rows_mem hβM)
  have hpA : p ∈ A := ZFSet.mem_sep.mpr ⟨hp, .refl hp⟩
  have he : (∅ : ZFSet.{u}) ∈ B := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  have hDomEmpty : dom (∅ : ZFSet.{u}) = ∅ := ZFSet.ext fun x =>
    ⟨fun hx => let ⟨_, hy⟩ := mem_dom.mp hx; (ZFSet.notMem_empty _ hy).elim,
     fun hx => (ZFSet.notMem_empty _ hx).elim⟩
  let R' (n u h q h' : ZFSet.{u}) : Prop :=
    (dom h = n → BoundedStep M hβ R n u h q h') ∧ (dom h ≠ n → q = u ∧ h' = h)
  have hR'_def : DefinablePred M.carrier (fun ρ => R' (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
    ((pureDelta0_dom_eq 2 0).toDefinablePred.imp (boundedStep_def M hβ hR)).and
      ((pureDelta0_dom_eq 2 0).toDefinablePred.not.imp
        ((PureDelta0.eq 3 1).and (PureDelta0.eq 4 2)).toDefinablePred)
  have ht : ∀ n ∈ ZFSet.omega.{u}, ∀ u ∈ A, ∀ h ∈ B,
      ∃ q ∈ A, ∃ h' ∈ B, R' n u h q h' := by
    intro n hn u hu h hh
    by_cases hdh : dom h = n
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨huP, hup⟩ := ZFSet.mem_sep.mp hu
      have hspec := (mem_csIterP (sacksIterSpec M) hβ).mp huP
      obtain ⟨f, hfM, hF, hi⟩ := hspec.2.2.2.1
      have hr : f ∈ rows M.carrier β := by
        refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn (prod_mem hβM omega_mem)).mpr ⟨hfM, ?_⟩, ?_⟩
        · intro z hz
          obtain ⟨ξ, hξ, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hspec.2.2.1 hξ, hk⟩
        · intro ξ _ η _ k hk hξ hη
          exact hi ξ (ZFSet.pair_mem_prod.mp (hF.1 hξ)).1 η
            (ZFSet.pair_mem_prod.mp (hF.1 hη)).1 k hk hξ hη
      let h' := consFinSeq f h
      have hh' : h' ∈ B := consFinSeq_mem_finSeqs hr hh
      have hRec : Records u h h' := by
        refine ⟨?_, f, mem_ran.mpr ⟨_, ZFSet.mem_insert _ _⟩, fun ξ hξ => ?_⟩
        · obtain ⟨m, hmW, hx⟩ := mem_finSeqs.mp hh
          have hd : dom h ∈ ZFSet.omega.{u} := (dom_eq_of_isFunc hx).symm ▸ hmW
          intro g hg
          obtain ⟨k, hk⟩ := mem_ran.mp hg
          exact mem_ran.mpr ⟨insert k k, (mem_consFinSeq
            ⟨dom h, hd, (isFunction_of_isFunc hx).isFunc_dom_ran⟩).mpr (.inr ⟨k, g, hk, rfl⟩)⟩
        · obtain ⟨k, hk, -⟩ := hF.2 ξ hξ
          exact ⟨k, (ZFSet.pair_mem_prod.mp (hF.1 hk)).2, hk⟩
      have hDomH' : dom h' = insert (zfNat.{u} i) (zfNat.{u} i) :=
        dom_consFinSeq_zfNat hh hdh
      have hf := finite_marked hspec.2.2.1 hh i
      have hCard := card_marked_le hspec.2.2.1 hh hdh
      obtain ⟨q, hq, hkeep, hrR⟩ := hs i u hup hf.toFinset hCard
        (fun _ hx => (hf.mem_toFinset.mp hx).1)
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq.mem_left, hq.trans hup⟩, h', hh',
        ⟨fun _ => ⟨⟨hq, hrR, hRec, fun ξ _ h hξ => hkeep ξ hξ (hf.mem_toFinset.mpr h)⟩,
          hdh, hDomH'⟩, fun hne => (hne hdh).elim⟩⟩
    · exact ⟨u, hu, h, hh, ⟨fun hEq => (hdh hEq).elim, fun _ => ⟨rfl, rfl⟩⟩⟩
  let X := ZFSet.prod A B
  have hX : X ∈ M.carrier := prod_mem hA hB
  let Q (n z z' : ZFSet.{u}) : Prop :=
    ∃ a ∈ A, ∃ b ∈ B, z = ZFSet.pair a b ∧ ∃ c ∈ A, ∃ d ∈ B, z' = ZFSet.pair c d ∧ R' n a b c d
  have hQ : Definable3 M.carrier Q :=
    (DefinablePred.bex_const M.model.trans hA (DefinablePred.bex_const M.model.trans hB
      ((PureDelta0.isPair 1 0 3).toDefinablePred.and
        (DefinablePred.bex_const M.model.trans hA (DefinablePred.bex_const M.model.trans hB
          ((PureDelta0.isPair 1 0 6).toDefinablePred.and
            (hR'_def.reindex (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)))))))).of_iff
      fun _ _ => Iff.rfl
  obtain ⟨seq, hseqM, hseqF, hseq0, hseqR⟩ := exists_sequence_of_definable hX
    (ZFSet.pair_mem_prod.mpr ⟨hpA, he⟩) hQ (fun n hn z hz => by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨c, hc, d, hd, hR'⟩ := ht n hn a ha b hb
      exact ⟨ZFSet.pair c d, ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩, a, ha, b, hb, rfl,
        c, hc, d, hd, rfl, hR'⟩)
  let First (n a : ZFSet.{u}) : Prop :=
    ∃ b ∈ B, ∃ z ∈ X, z = ZFSet.pair a b ∧ ZFSet.pair n z ∈ seq
  have hFirstDef : Definable2 M.carrier First :=
    (Delta0Pred.bex_const M.model.trans hB (Delta0Pred.bex_const M.model.trans hX
      ((Delta0Pred.isPair M.model.trans TransitiveModel.nonempty 3 1 0).and
        (Delta0Pred.pair_mem_const M.model.trans TransitiveModel.nonempty hseqM 2 0)))).toDefinable
  obtain ⟨s, hsM, hsF, hfs⟩ := exists_selector_of_definable omega_mem hA hFirstDef (fun n hn => by
    have hv := apply_mem_codomain hseqF hn
    obtain ⟨a, ha, b, hb, heq⟩ := ZFSet.mem_prod.mp hv
    exact ⟨a, ha, b, hb, _, hv, heq, pair_apply_mem (isFunction_of_isFunc hseqF)
      ((dom_eq_of_isFunc hseqF).symm ▸ hn)⟩)
  have hPairAt (i : ℕ) : ∃ b, apply seq (zfNat.{u} i) = ZFSet.pair (apply s (zfNat.{u} i)) b := by
    obtain ⟨b, -, _, -, heq, hz⟩ := hfs _ (zfNat_mem_omega i)
    exact ⟨b, (apply_eq_of_mem (isFunction_of_isFunc hseqF) hz).trans heq⟩
  choose g hg using hPairAt
  have hs0 : apply s ∅ = p := (ZFSet.pair_inj.mp ((hg 0).symm.trans hseq0)).1
  have hg0 : g 0 = ∅ := (ZFSet.pair_inj.mp ((hg 0).symm.trans hseq0)).2
  have hStepR' : ∀ i : ℕ,
      R' (zfNat.{u} i) (apply s (zfNat.{u} i)) (g i) (apply s (zfNat.{u} (i + 1))) (g (i + 1)) := by
    intro i
    obtain ⟨a, -, b, -, ha, c, -, d, -, hc, hr'⟩ := hseqR _ (zfNat_mem_omega i)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hg i).symm.trans ha)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hg (i + 1)).symm.trans hc)
    exact hr'
  have hDomG : ∀ i : ℕ, dom (g i) = zfNat.{u} i := by
    intro i
    induction i with
    | zero => rw [hg0]; exact hDomEmpty
    | succ i ih => exact ((hStepR' i).1 ih).2.2
  have hStep : ∀ i : ℕ, Step M hβ R (zfNat.{u} i) (apply s (zfNat.{u} i))
      (g i) (apply s (zfNat.{u} (i + 1))) (g (i + 1)) := fun i => ((hStepR' i).1 (hDomG i)).1
  have hF : ZFSet.IsFunc ZFSet.omega.{u} P.P s := by
    refine ⟨fun z hz => ?_, hsF.2⟩
    obtain ⟨i, hi, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.sep_subset hq⟩
  have hd : ∀ n ∈ ZFSet.omega.{u}, P.Le (apply s (insert n n)) (apply s n) := by
    intro n hn
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact (hStep i).1
  obtain ⟨q, -, -, hq⟩ := treeIterFusion M hβ hsM hF hd (eventual M hβ hF g hStep)
  refine ⟨q, hs0 ▸ hq _ ZFSet.omega_zero, fun n hn => ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  exact hm _ hn _ q (hq _ (zfNat_mem_omega (i + 1))) (hStep i).2.1

/-- The ground-model index set for step `n` of a Sacks slalom: functions from `n × n` to
binary sequences of length `n`, of cardinality `2 ^ (k ^ 3)` at `n = zfNat k`. -/
def sacksIndexSet (M : Set ZFSet.{u}) [TransitiveModel M] (n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun h => ∀ x ∈ ZFSet.prod n n, ∀ s ∈ rndBinSeqs.{u},
      ZFSet.pair x s ∈ h → dom s = n)
    (funsIn M (ZFSet.prod n n) rndBinSeqs.{u})

theorem sacksIndexSet_mem {N : Set ZFSet.{u}} [TransitiveModel N] {n : ZFSet.{u}}
    (hn : n ∈ N) : sacksIndexSet N n ∈ N := by
  refine sep_mem_of_definable ?_ (funsIn_mem (prod_mem hn hn) rndBinSeqs_mem)
  have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ x ∈ ρ 1, ∀ s ∈ ρ 2, ZFSet.pair x s ∈ ρ 0 →
        (∀ a ∈ dom s, a ∈ ρ 3) ∧ (∀ a ∈ ρ 3, a ∈ dom s)) :=
    PureDelta0.ball 1 (PureDelta0.ball 3
      ((PureDelta0.pair_mem 1 0 2).imp
        ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 6)).and
          (PureDelta0.ball 5 (PureDelta0.mem_dom 0 1)))))
  refine (hForm.toDefinable1 [ZFSet.prod n n, rndBinSeqs.{u}, n] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact prod_mem hn hn
    · exact rndBinSeqs_mem
    · exact hn)).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD]
      refine forall_congr' fun x => imp_congr_right fun _ =>
        forall_congr' fun s => imp_congr_right fun _ => imp_congr_right fun _ =>
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun a => ⟨h1 a, h2 a⟩,
           fun h => ⟨fun a ha => h ▸ ha, fun a ha => h.symm ▸ ha⟩⟩

/-- Canonical bijection between `Fin (2 ^ (k ^ 3))` and `sacksIndexSet M (zfNat k)`. -/
theorem sacksIndexSet_equiv {N : Set ZFSet.{u}} [TransitiveModel N] (k : ℕ) :
    Nonempty (Fin (2 ^ (k ^ 3)) ≃ { h : ZFSet.{u} // h ∈ sacksIndexSet N (zfNat.{u} k) }) := by
  let e1 : (Fin k → Bool) ≃ { s : ZFSet.{u} // s ∈ rndBinSeqs.{u} ∧ dom s = zfNat.{u} k } := by
    refine
      { toFun := fun w => ⟨zfFinSeq k (fun i => bitToZF (w i)), ?_, ?_⟩
        invFun := fun s i =>
          open Classical in if apply s.val (zfNat.{u} i.val) = zfNat.{u} 1 then true else false
        left_inv := ?_
        right_inv := ?_ }
    · refine mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, fun pr hpr => ?_, fun x hx => ?_⟩
      · obtain ⟨j, rfl⟩ := mem_zfFinSeq_iff.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr j.isLt, bitToZF_mem _⟩
      · obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hx
        refine ⟨bitToZF (w ⟨j, hj⟩), mem_zfFinSeq_iff.mpr ⟨⟨j, hj⟩, rfl⟩, fun y hy => ?_⟩
        obtain ⟨j', hj'⟩ := mem_zfFinSeq_iff.mp hy
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj'
        exact (Fin.ext (zfNat_injective h1) : (⟨j, hj⟩ : Fin k) = j') ▸ h2
    · refine ZFSet.ext fun x => ⟨fun hx => ?_, fun hx => ?_⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hx
        obtain ⟨j, hj⟩ := mem_zfFinSeq_iff.mp hy
        exact (ZFSet.pair_inj.mp hj).1 ▸ zfNat_mem_iff.mpr j.isLt
      · obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hx
        exact mem_dom.mpr ⟨_, mem_zfFinSeq_iff.mpr ⟨⟨j, hj⟩, rfl⟩⟩
    · intro w
      funext i
      classical
      have hF : IsFunction (zfFinSeq k (fun j => bitToZF (w j))) := by
        refine ⟨fun pr hpr => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
        · obtain ⟨j, rfl⟩ := mem_zfFinSeq_iff.mp hpr; exact ⟨_, _, rfl⟩
        · obtain ⟨j₁, hj1⟩ := mem_zfFinSeq_iff.mp h1
          obtain ⟨j₂, hj2⟩ := mem_zfFinSeq_iff.mp h2
          obtain ⟨hx1, hy1⟩ := ZFSet.pair_inj.mp hj1
          obtain ⟨hx2, hy2⟩ := ZFSet.pair_inj.mp hj2
          have hjEq : j₁ = j₂ := Fin.ext (zfNat_injective (hx1.symm.trans hx2))
          exact hy1.trans (hjEq ▸ hy2.symm)
      have hApp : apply (zfFinSeq k (fun j => bitToZF (w j))) (zfNat.{u} i.val) =
          bitToZF (w i) := apply_eq_of_mem hF (mem_zfFinSeq_iff.mpr ⟨i, rfl⟩)
      dsimp only
      rw [hApp]
      cases w i <;> simp [bitToZF, empty_ne_zfNat_one]
    · intro ⟨s, hsB, hds⟩
      apply Subtype.ext
      have hsF := rndBinSeqs_subset_finSeqs hsB
      obtain ⟨_, _, hsIsF⟩ := mem_finSeqs.mp hsB
      refine ZFSet.ext fun pr => ⟨fun hpr => ?_, fun hpr => ?_⟩
      · obtain ⟨j, rfl⟩ := mem_zfFinSeq_iff.mp hpr
        have hjD : zfNat.{u} j.val ∈ dom s := hds.symm ▸ zfNat_mem_iff.mpr j.isLt
        have hb2 : apply s (zfNat.{u} j.val) ∈ zfNat.{u} 2 :=
          apply_mem_codomain hsIsF (dom_eq_of_isFunc hsIsF ▸ hjD)
        have hBit : bitToZF (open Classical in
            if apply s (zfNat.{u} j.val) = zfNat.{u} 1 then true else false) =
            apply s (zfNat.{u} j.val) := by
          classical
          rcases mem_zfNat_two_iff.mp hb2 with h0 | h1
          · rw [h0, ite_eq_right_iff.mpr fun h => (empty_ne_zfNat_one h).elim]; rfl
          · rw [h1, ite_eq_left_iff.mpr fun h => (h rfl).elim]; rfl
        dsimp only
        rw [hBit]
        exact pair_apply_mem (finSeqs_isFunction hsF) hjD
      · obtain ⟨x, y, rfl⟩ := (finSeqs_isFunction hsF).1 pr hpr
        have hxD : x ∈ zfNat.{u} k := hds ▸ mem_dom.mpr ⟨y, hpr⟩
        obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hxD
        have hyEq : y = apply s (zfNat.{u} j) :=
          (apply_eq_of_mem (finSeqs_isFunction hsF) hpr).symm
        have hb2 : y ∈ zfNat.{u} 2 :=
          (ZFSet.pair_mem_prod.mp (hsIsF.1 hpr)).2
        refine mem_zfFinSeq_iff.mpr ⟨⟨j, hj⟩, by
          congr 1
          classical
          dsimp only
          rw [← hyEq]
          rcases mem_zfNat_two_iff.mp hb2 with rfl | rfl
          · rw [ite_eq_right_iff.mpr fun h => (empty_ne_zfNat_one h).elim]; rfl
          · rw [ite_eq_left_iff.mpr fun h => (h rfl).elim]; rfl⟩
  let e2 : (Fin k × Fin k → (Fin k → Bool)) ≃
      { h : ZFSet.{u} // h ∈ sacksIndexSet N (zfNat.{u} k) } := by
    let eDom : Fin (k * k) ≃ Fin k × Fin k := finProdFinEquiv.symm
    let pairOf (p : Fin k × Fin k) (g : Fin k × Fin k → (Fin k → Bool)) : ZFSet.{u} :=
      ZFSet.pair (ZFSet.pair (zfNat.{u} p.1.val) (zfNat.{u} p.2.val)) (e1 (g p)).val
    have hPairMem : ∀ (g : Fin k × Fin k → (Fin k → Bool)),
        ZFSet.sep (fun pr => ∃ p : Fin k × Fin k, pr = pairOf p g)
          (ZFSet.prod (ZFSet.prod (zfNat.{u} k) (zfNat.{u} k)) rndBinSeqs.{u}) ∈
            sacksIndexSet N (zfNat.{u} k) := by
      intro g
      let hSet := ZFSet.sUnion (ZFSet.range (fun i : Fin (k * k) =>
        ({pairOf (eDom i) g} : ZFSet.{u})))
      have hEq : ZFSet.sep (fun pr => ∃ p : Fin k × Fin k, pr = pairOf p g)
          (ZFSet.prod (ZFSet.prod (zfNat.{u} k) (zfNat.{u} k)) rndBinSeqs.{u}) = hSet := by
        refine ZFSet.ext fun pr => ?_
        simp only [ZFSet.mem_sep, hSet, ZFSet.mem_sUnion, ZFSet.mem_range]
        constructor
        · rintro ⟨_, p, rfl⟩
          exact ⟨{pairOf p g}, ⟨eDom.symm p, by simp⟩, ZFSet.mem_singleton.mpr rfl⟩
        · rintro ⟨_, ⟨i, rfl⟩, hMem⟩
          rw [ZFSet.mem_singleton.mp hMem]
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨zfNat_mem_iff.mpr (eDom i).1.isLt, zfNat_mem_iff.mpr (eDom i).2.isLt⟩,
            (e1 (g (eDom i))).property.1⟩, eDom i, rfl⟩
      rw [hEq]
      have hMemN : hSet ∈ N := sUnion_mem (finite_range_mem fun i => singleton_mem (pair_mem
        (pair_mem (trans omega_mem (zfNat_mem_omega _)) (trans omega_mem (zfNat_mem_omega _)))
        (trans rndBinSeqs_mem (e1 (g (eDom i))).property.1)))
      have hMemH : ∀ pr, pr ∈ hSet ↔ ∃ p : Fin k × Fin k, pr = pairOf p g :=
        fun pr => by
          rw [← hEq, ZFSet.mem_sep]
          exact ⟨fun h => h.2, fun ⟨p, hp⟩ => ⟨hp ▸ ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr p.1.isLt, zfNat_mem_iff.mpr p.2.isLt⟩,
              (e1 (g p)).property.1⟩, p, hp⟩⟩
      refine ZFSet.mem_sep.mpr ⟨(mem_funsIn (prod_mem (trans omega_mem (zfNat_mem_omega k))
        (trans omega_mem (zfNat_mem_omega k))) rndBinSeqs_mem).mpr ⟨hMemN, fun pr hpr => ?_,
        fun x hx => ?_⟩, fun x _ s _ hpr => ?_⟩
      · obtain ⟨p, rfl⟩ := (hMemH pr).mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_iff.mpr p.1.isLt, zfNat_mem_iff.mpr p.2.isLt⟩, (e1 (g p)).property.1⟩
      · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
        obtain ⟨a', ha', rfl⟩ := mem_zfNat_nat_iff.mp ha
        obtain ⟨b', hb', rfl⟩ := mem_zfNat_nat_iff.mp hb
        refine ⟨(e1 (g (⟨a', ha'⟩, ⟨b', hb'⟩))).val,
          (hMemH _).mpr ⟨(⟨a', ha'⟩, ⟨b', hb'⟩), rfl⟩, fun y hy => ?_⟩
        obtain ⟨p, hp⟩ := (hMemH _).mp hy
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨haEq, hbEq⟩ := ZFSet.pair_inj.mp h1
        have hpEq : (⟨a', ha'⟩, ⟨b', hb'⟩) = p :=
          Prod.ext (Fin.ext (zfNat_injective haEq)) (Fin.ext (zfNat_injective hbEq))
        exact hpEq ▸ h2
      · obtain ⟨p, hp⟩ := (hMemH _).mp hpr
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (e1 (g p)).property.2
    refine
      { toFun := fun g => ⟨_, hPairMem g⟩
        invFun := fun h p => e1.symm
          ⟨apply h.val (ZFSet.pair (zfNat.{u} p.1.val) (zfNat.{u} p.2.val)), by
          obtain ⟨hF, hDom⟩ := ZFSet.mem_sep.mp h.property
          have hIsF := ((mem_funsIn (prod_mem (trans omega_mem (zfNat_mem_omega k))
            (trans omega_mem (zfNat_mem_omega k))) rndBinSeqs_mem).mp hF).2
          have hpProd : ZFSet.pair (zfNat.{u} p.1.val) (zfNat.{u} p.2.val) ∈
              ZFSet.prod (zfNat.{u} k) (zfNat.{u} k) :=
            ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr p.1.isLt, zfNat_mem_iff.mpr p.2.isLt⟩
          have hsMem := apply_mem_codomain hIsF hpProd
          exact ⟨hsMem, hDom _ hpProd _ hsMem
            (pair_apply_mem (isFunction_of_isFunc hIsF) (dom_eq_of_isFunc hIsF ▸ hpProd))⟩⟩
        left_inv := ?_
        right_inv := ?_ }
    · intro g
      funext p
      have hIsF := ((mem_funsIn (prod_mem (trans omega_mem (zfNat_mem_omega k))
        (trans omega_mem (zfNat_mem_omega k))) rndBinSeqs_mem).mp
        (ZFSet.mem_sep.mp (hPairMem g)).1).2
      have hMem : pairOf p g ∈
          ZFSet.sep (fun pr => ∃ q : Fin k × Fin k, pr = pairOf q g)
            (ZFSet.prod (ZFSet.prod (zfNat.{u} k) (zfNat.{u} k)) rndBinSeqs.{u}) :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_iff.mpr p.1.isLt, zfNat_mem_iff.mpr p.2.isLt⟩, (e1 (g p)).property.1⟩, p, rfl⟩
      have hApp : apply _ (ZFSet.pair (zfNat.{u} p.1.val) (zfNat.{u} p.2.val)) =
          (e1 (g p)).val :=
        apply_eq_of_mem (isFunction_of_isFunc hIsF) hMem
      dsimp only
      calc e1.symm _ = e1.symm (e1 (g p)) := congrArg e1.symm (Subtype.ext hApp)
        _ = g p := e1.symm_apply_apply (g p)
    · intro ⟨h, hh⟩
      apply Subtype.ext
      obtain ⟨hF, hDom⟩ := ZFSet.mem_sep.mp hh
      have hIsF := ((mem_funsIn (prod_mem (trans omega_mem (zfNat_mem_omega k))
        (trans omega_mem (zfNat_mem_omega k))) rndBinSeqs_mem).mp hF).2
      refine ZFSet.ext fun pr => ?_
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨_, p, rfl⟩
        have hpProd : ZFSet.pair (zfNat.{u} p.1.val) (zfNat.{u} p.2.val) ∈
            ZFSet.prod (zfNat.{u} k) (zfNat.{u} k) :=
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr p.1.isLt, zfNat_mem_iff.mpr p.2.isLt⟩
        dsimp only [pairOf]
        simpa only [Equiv.apply_symm_apply] using
          pair_apply_mem (isFunction_of_isFunc hIsF) (dom_eq_of_isFunc hIsF ▸ hpProd)
      · intro hpr
        obtain ⟨x, s, rfl⟩ := (isFunction_of_isFunc hIsF).1 pr hpr
        have hxProd := (ZFSet.pair_mem_prod.mp (hIsF.1 hpr)).1
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hxProd
        obtain ⟨a', ha', rfl⟩ := mem_zfNat_nat_iff.mp ha
        obtain ⟨b', hb', rfl⟩ := mem_zfNat_nat_iff.mp hb
        refine ⟨hIsF.1 hpr, (⟨a', ha'⟩, ⟨b', hb'⟩), ?_⟩
        dsimp only [pairOf]
        congr 1
        simp only [Equiv.apply_symm_apply]
        exact (apply_eq_of_mem (isFunction_of_isFunc hIsF) hpr).symm
  have hCard : Fintype.card (Fin k × Fin k → (Fin k → Bool)) = 2 ^ (k ^ 3) := by
    simp only [Fintype.card_fun, Fintype.card_prod, Fintype.card_fin, Fintype.card_bool]
    rw [← Nat.pow_mul]
    congr 1
    rw [pow_succ, pow_succ, pow_one, Nat.mul_assoc]
  exact ⟨(finCongr hCard.symm).trans ((Fintype.equivFin _).symm.trans e2)⟩

/-- Helper: `sacksWidth k ^ (k * k) ≤ 2 ^ (k ^ 3)`. -/
theorem sacksWidth_pow_le (k : ℕ) : (sacksWidth k) ^ (k * k) ≤ 2 ^ (k ^ 3) := by
  have h1 : sacksWidth k ≤ 2 ^ k := Nat.pow_le_pow_right (by omega) (Nat.sub_le k 1)
  calc (sacksWidth k) ^ (k * k)
      ≤ (2 ^ k) ^ (k * k) := Nat.pow_le_pow_left h1 _
    _ = 2 ^ (k * (k * k)) := (Nat.pow_mul 2 k (k * k)).symm
    _ = 2 ^ (k ^ 3) := by rw [pow_succ, pow_succ, pow_one, Nat.mul_assoc]

/-- Definability of `ZFSet.IsFunc (sacksIndexSet M n) A g` in `(n, g)`. -/
private theorem definable_isFunc_sacksIndexSet {N : Set ZFSet.{u}} [TransitiveModel N]
    {A : ZFSet.{u}} (hA : A ∈ N) :
    DefinablePred N (fun ρ => ZFSet.IsFunc (sacksIndexSet N (ρ 0)) A (ρ 1)) := by
  have hInIdx : DefinablePred N (fun ρ => ρ 0 ∈ sacksIndexSet N (ρ 1)) := by
    have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 0, ∃ a ∈ ρ 2, ∃ b ∈ ρ 2, z = ZFSet.pair a b) ∧
        (∀ a ∈ ρ 2, ∀ b ∈ ρ 2, ZFSet.pair a b ∈ ρ 0) ∧
        ZFSet.IsFunc (ρ 0) (ρ 3) (ρ 1) ∧
        ∀ x ∈ ρ 0, ∀ s ∈ ρ 3, ZFSet.pair x s ∈ ρ 1 →
          (∀ a ∈ dom s, a ∈ ρ 2) ∧ (∀ a ∈ ρ 2, a ∈ dom s)) :=
      (PureDelta0.ball 0 (PureDelta0.bex 3 (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))).and
        ((PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 2))).and
          ((PureDelta0.isFunc 0 3 1).and
            (PureDelta0.ball 0 (PureDelta0.ball 4
              ((PureDelta0.pair_mem 1 0 3).imp
                ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 5)).and
                  (PureDelta0.ball 4 (PureDelta0.mem_dom 0 1))))))))
    have hU := DefinablePred.ex ((h1.toDefinablePred.reindex
      (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec (rndBinSeqs_mem (M := N)))
    refine hU.of_iff fun ρ hρ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    constructor
    · rintro ⟨pr, -, h1', h2, hFunc, hDom⟩
      have hPrEq : pr = ZFSet.prod (ρ 1) (ρ 1) := ZFSet.ext fun z => by
        rw [ZFSet.mem_prod]
        exact ⟨fun hz => let ⟨a, ha, b, hb, he⟩ := h1' z hz; ⟨a, ha, b, hb, he⟩,
          fun ⟨a, ha, b, hb, he⟩ => he ▸ h2 a ha b hb⟩
      subst hPrEq
      refine ZFSet.mem_sep.mpr ⟨(mem_funsIn (prod_mem (hρ 1) (hρ 1)) rndBinSeqs_mem).mpr
        ⟨hρ 0, hFunc⟩, fun x hx s hs hpr => ZFSet.ext fun a =>
          ⟨(hDom x hx s hs hpr).1 a, (hDom x hx s hs hpr).2 a⟩⟩
    · intro hMem
      obtain ⟨hF, hDom⟩ := ZFSet.mem_sep.mp hMem
      have hFunc := ((mem_funsIn (prod_mem (hρ 1) (hρ 1)) rndBinSeqs_mem).mp hF).2
      refine ⟨ZFSet.prod (ρ 1) (ρ 1), prod_mem (hρ 1) (hρ 1),
        fun z hz => ZFSet.mem_prod.mp hz,
        fun a ha b hb => ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, hFunc,
        fun x hx s hs hpr => ⟨fun a ha => hDom x hx s hs hpr ▸ ha,
          fun a ha => (hDom x hx s hs hpr).symm ▸ ha⟩⟩
  have hFuncForm : DefinablePred N (fun ρ =>
      (∀ pr ∈ ρ 1, ∃ x ∈ N, ∃ a ∈ A, pr = ZFSet.pair x a ∧ x ∈ sacksIndexSet N (ρ 0)) ∧
      (∀ x ∈ N, x ∈ sacksIndexSet N (ρ 0) →
        ∃ a ∈ A, ZFSet.pair x a ∈ ρ 1 ∧ ∀ b ∈ A, ZFSet.pair x b ∈ ρ 1 → b = a)) :=
    (DefinablePred.ball trans 1 (DefinablePred.ex
      (DefinablePred.bex_const trans hA
        ((PureDelta0.isPair 1 0 2).toDefinablePred.and
          (hInIdx.reindex (fun | 0 => 1 | _ => 3)))))).and
    (DefinablePred.all
      ((hInIdx.reindex (fun | 0 => 0 | _ => 1)).imp
        (DefinablePred.bex_const trans hA
          ((PureDelta0.pair_mem 1 0 3).toDefinablePred.and
            (DefinablePred.ball_const trans hA
              ((PureDelta0.pair_mem 2 0 4).toDefinablePred.imp
                (PureDelta0.eq 0 1).toDefinablePred))))))
  refine hFuncForm.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun pr hpr => ?_, fun x hx => ?_⟩
    · obtain ⟨x, _, a, ha, rfl, hxIdx⟩ := h1 pr hpr
      exact ZFSet.pair_mem_prod.mpr ⟨hxIdx, ha⟩
    · obtain ⟨a, ha, hxa, hu⟩ := h2 x (trans (sacksIndexSet_mem (hρ 0)) hx) hx
      refine ⟨a, hxa, fun b hxb => hu b ?_ hxb⟩
      obtain ⟨_, _, c, hc, hpr, _⟩ := h1 _ hxb
      exact (ZFSet.pair_inj.mp hpr).2 ▸ hc
  · intro hF
    refine ⟨fun pr hpr => ?_, fun x _ hx => ?_⟩
    · obtain ⟨x, hx, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hpr)
      exact ⟨x, trans (sacksIndexSet_mem (hρ 0)) hx, a, ha, rfl, hx⟩
    · obtain ⟨a, hxa, hu⟩ := hF.2 x hx
      exact ⟨a, (ZFSet.pair_mem_prod.mp (hF.1 hxa)).2, hxa, fun b _ hxb => hu b hxb⟩

/-- Helper: pack a finite list `aList : Fin m → A` (with `m ≤ 2 ^ (k ^ 3)`) into a function
`g : sacksIndexSet M (zfNat k) → A` in `M` whose range contains every `aList j`. -/
private theorem sacksSlalom_packFunc {N : Set ZFSet.{u}} [TransitiveModel N]
    {A a₀ : ZFSet.{u}} (hA : A ∈ N) (ha₀ : a₀ ∈ A) {k m : ℕ} (hm : m ≤ 2 ^ (k ^ 3))
    (aList : Fin m → ZFSet.{u}) (haList : ∀ j, aList j ∈ A) :
    ∃ g ∈ N, ZFSet.IsFunc (sacksIndexSet N (zfNat.{u} k)) A g ∧
      ∀ j : Fin m, ∃ x ∈ dom g, ZFSet.pair x (aList j) ∈ g := by
  obtain ⟨eIdx⟩ := sacksIndexSet_equiv (N := N) k
  let valOf : Fin (2 ^ (k ^ 3)) → ZFSet.{u} := fun idx =>
    if h : idx.val < m then aList ⟨idx.val, h⟩ else a₀
  let g := ZFSet.sUnion (ZFSet.range (fun idx : Fin (2 ^ (k ^ 3)) =>
    ({ZFSet.pair (eIdx idx).val (valOf idx)} : ZFSet.{u})))
  have hgMem : ∀ pr, pr ∈ g ↔ ∃ idx : Fin (2 ^ (k ^ 3)),
      pr = ZFSet.pair (eIdx idx).val (valOf idx) := fun pr => by
    simp only [g, ZFSet.mem_sUnion, ZFSet.mem_range]
    exact ⟨fun ⟨_, ⟨idx, rfl⟩, hmem⟩ => ⟨idx, ZFSet.mem_singleton.mp hmem⟩,
      fun ⟨idx, hmem⟩ => ⟨_, ⟨idx, rfl⟩, ZFSet.mem_singleton.mpr hmem⟩⟩
  have hgM : g ∈ N := sUnion_mem (finite_range_mem fun idx =>
    singleton_mem (pair_mem (trans (sacksIndexSet_mem (trans omega_mem (zfNat_mem_omega k)))
      (eIdx idx).property) (by dsimp only [valOf]; split_ifs with h
                               · exact trans hA (haList _)
                               · exact trans hA ha₀)))
  have hgFunc : ZFSet.IsFunc (sacksIndexSet N (zfNat.{u} k)) A g := by
    refine ⟨fun pr hpr => ?_, fun x hx => ?_⟩
    · obtain ⟨idx, rfl⟩ := (hgMem pr).mp hpr
      refine ZFSet.pair_mem_prod.mpr ⟨(eIdx idx).property, ?_⟩
      dsimp only [valOf]; split_ifs with h
      · exact haList _
      · exact ha₀
    · let idx := eIdx.symm ⟨x, hx⟩
      refine ⟨valOf idx, (hgMem _).mpr ⟨idx, by simp [idx]⟩, fun y hy => ?_⟩
      obtain ⟨idx', hEq⟩ := (hgMem _).mp hy
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
      have hIdxEq : idx' = idx := eIdx.injective (Subtype.ext (by simpa [idx] using h1.symm))
      exact hIdxEq ▸ h2
  refine ⟨g, hgM, hgFunc, fun j => ?_⟩
  let idx : Fin (2 ^ (k ^ 3)) := ⟨j.val, Nat.lt_of_lt_of_le j.isLt hm⟩
  have hPair : ZFSet.pair (eIdx idx).val (aList j) ∈ g :=
    (hgMem _).mpr ⟨idx, by dsimp only [valOf, idx]; rw [dite_eq_left_of_eq_true (eq_true j.isLt)]⟩
  exact ⟨(eIdx idx).val, mem_dom.mpr ⟨aList j, hPair⟩, hPair⟩

/-- The Sacks property for the length-`ω₂` countable-support Sacks iteration: every function
`f : ω → A` in `M[G]` (for any `A ∈ M`) is captured by a ground-model slalom `Sl : ω → 𝒫^M(A)`
whose `k`-th slice is the image of `sacksIndexSet M (zfNat k)` (cardinality `2 ^ (k ^ 3)`). -/
theorem sacksIter_slalom (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {A f : ZFSet.{u}}
    (hA : A ∈ M.carrier)
    (hf : f ∈ funsIn (M.extend (sacksIterPoset M) hG).carrier ZFSet.omega.{u} A) :
    ∃ Sl ∈ funsIn M.carrier ZFSet.omega.{u} (powersetIn M.carrier A),
      ∀ k : ℕ, apply f (zfNat.{u} k) ∈ apply Sl (zfNat.{u} k) ∧
        ∃ g ∈ funsIn M.carrier (sacksIndexSet M.carrier (zfNat.{u} k)) A,
          apply Sl (zfNat.{u} k) = ran g := by
  let P := sacksIterPoset M
  have hβ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hwM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  have hExtTM : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  obtain ⟨hfM, hfFunc⟩ := (mem_funsIn (M := (M.extend P hG).carrier)
    (subset_genericExtension P hG.one_mem hwM) (subset_genericExtension P hG.one_mem hA)).mp hf
  obtain ⟨τ, hτM, hτName, hτVal⟩ := hfM
  obtain ⟨a₀, ha₀⟩ : ∃ a₀, a₀ ∈ A := ⟨apply f ∅, apply_mem_codomain hfFunc ZFSet.omega_zero⟩
  obtain ⟨φF, _, hφF⟩ := PureDelta0.isFunc.{u} 1 2 0
  let envF : ℕ → ZFSet.{u} := fun | 0 => τ | 1 => check ∅ ZFSet.omega.{u} | _ => check ∅ A
  have hEnvFM : ∀ i, envF i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _
    · exact hτM
    · exact check_mem h0M hwM
    · exact check_mem h0M hA
  have hEnvFN : ∀ i, IsName P.P (envF i) := fun i => by
    rcases i with _ | _ | _
    · exact hτName
    · exact isName_check P.one_mem_P _
    · exact isName_check P.one_mem_P _
  have hRealF : Realize (M.extend P hG).carrier φF (val G ∘ envF) := by
    refine (hφF (M.extend P hG).carrier hExtTM.trans (val G ∘ envF)
      (fun i => ⟨_, hEnvFM i, hEnvFN i, rfl⟩)).mpr ?_
    have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
    simpa only [Function.comp_apply, envF, val_check h0G, hτVal] using hfFunc
  obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG φF hEnvFM hEnvFN).mp hRealF
  have hpP : p ∈ P.P := hG.subset hpG
  -- `Decides q n a`: `q` forces `(check n, check a) ∈ τ`.
  let Decides (q n a : ZFSet.{u}) : Prop :=
    ForcesMem P q (opairName P.one (check P.one n) (check P.one a)) τ
  have hDecDef : Definable3 M.carrier Decides := definable3_forcesPairMem_public P hτM
  -- `DenseInRan q n g`: conditions deciding `τ(n) = a` for some `a ∈ ran g` are dense below `q`.
  let DenseInRan (q n g : ZFSet.{u}) : Prop :=
    ∀ r ∈ P.P, P.Le r q → ∃ w ∈ P.P, P.Le w r ∧
      ∃ a ∈ A, (∃ x ∈ dom g, ZFSet.pair x a ∈ g) ∧ Decides w n a
  have hDenseInRanDef : DefinablePred M.carrier (fun ρ => DenseInRan (ρ 0) (ρ 1) (ρ 2)) :=
    DefinablePred.ball_const M.model.trans P.P_mem
      ((P.delta0_le 0 1).toDefinable.imp
        (DefinablePred.bex_const M.model.trans P.P_mem
          ((P.delta0_le 0 1).toDefinable.and
            (DefinablePred.bex_const M.model.trans hA
              ((PureDelta0.bex_dom 5 (PureDelta0.pair_mem 0 1 6)).toDefinablePred.and
                (hDecDef.reindex (fun | 0 => 1 | 1 => 4 | _ => 0)))))))
  have hIdxFuncDef := definable_isFunc_sacksIndexSet (N := M.carrier) hA
  let R (n q : ZFSet.{u}) : Prop :=
    ∃ g ∈ M.carrier, ZFSet.IsFunc (sacksIndexSet M.carrier n) A g ∧ DenseInRan q n g
  have hR_def : Definable2 M.carrier R :=
    DefinablePred.ex ((hIdxFuncDef.reindex (fun | 0 => 1 | _ => 0)).and
      (hDenseInRanDef.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)))
  have hDense : ∀ v ∈ P.P, P.Le v p → ∃ q ∈ P.P, P.Le q v ∧ ∀ n ∈ ZFSet.omega.{u}, R n q := by
    intro v hvP hvp
    obtain ⟨q, hqv, hqR⟩ := sacksIter_fusion_meet_bounded M hβ hvP hR_def
      (fun _ _ _ _ hrq ⟨g, hgM, hgF, hD⟩ =>
        ⟨g, hgM, hgF, fun t htP htr => hD t htP (htr.trans hrq)⟩)
      (fun k u huv F hFcard hFdom => by
        let Dk := ZFSet.sep (fun w => ∃ a ∈ A, Decides w (zfNat.{u} k) a) P.P
        have hDk_mem : Dk ∈ M.carrier := sep_mem_of_definable
          ((DefinablePred.bex_const M.model.trans hA
            ((hDecDef.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec
              (M.model.trans hwM (zfNat_mem_omega k)))).of_iff fun _ _ => by
                simp only [Function.comp_apply, envCons_zero, envCons_succ]) P.P_mem
        have hDk_pred : IsPredenseBelow P Dk u := by
          intro r hru
          obtain ⟨H, hH, hrH⟩ := exists_generic M P hru.mem_left
          have hpH : p ∈ H := hH.upward hrH hpP ((hru.trans huv).trans hvp)
          have hFuncH : ZFSet.IsFunc ZFSet.omega.{u} A (val H τ) := by
            have hR := (truth_lemma hH φF hEnvFM hEnvFN).mpr ⟨p, hpH, hpF⟩
            have hR' := (hφF (M.extend P hH).carrier (M.extend P hH).model.trans (val H ∘ envF)
              (fun i => ⟨_, hEnvFM i, hEnvFN i, rfl⟩)).mp hR
            have h0H : (∅ : ZFSet.{u}) ∈ H := hH.one_mem
            simpa only [Function.comp_apply, envF, val_check h0H] using hR'
          let a := apply (val H τ) (zfNat.{u} k)
          have haA : a ∈ A := apply_mem_codomain hFuncH (zfNat_mem_omega k)
          have hPair : ZFSet.pair (zfNat.{u} k) a ∈ val H τ :=
            pair_apply_mem (isFunction_of_isFunc hFuncH)
              (dom_eq_of_isFunc hFuncH ▸ zfNat_mem_omega k)
          have hValOp : val H (opairName P.one (check P.one (zfNat.{u} k)) (check P.one a)) =
              ZFSet.pair (zfNat.{u} k) a := by
            rw [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem]
          obtain ⟨s, hsH, hsF⟩ := (truth_mem hH
            (opairName_mem P.one_mem (check_mem P.one_mem (M.model.trans hwM (zfNat_mem_omega k)))
              (check_mem P.one_mem (M.model.trans hA haA))) hτM
            (isName_opairName P.one_mem_P (isName_check P.one_mem_P _)
              (isName_check P.one_mem_P _)) hτName).mp (hValOp.symm ▸ hPair)
          obtain ⟨w, hwH, hwr, hws⟩ := hH.directed hrH hsH
          have hwDk : w ∈ Dk := ZFSet.mem_sep.mpr ⟨hH.subset hwH, a, haA, hsF.mono hws⟩
          exact ⟨w, hwDk, w, hH.subset hwH, hwr, .refl (hH.subset hwH)⟩
        obtain ⟨q, hqu, hkeep, fD, hfD, hfPred⟩ :=
          sacksIter_keep_predense_finite M hβ huv.mem_left k F hFdom hDk_mem hDk_pred
        have hPickA : ∀ j : Fin ((sacksWidth k) ^ F.card),
            ∃ a ∈ A, Decides (fD j) (zfNat.{u} k) a := fun j => (ZFSet.mem_sep.mp (hfD j)).2
        choose aList haList haDec using hPickA
        have hPowLe : (sacksWidth k) ^ F.card ≤ 2 ^ (k ^ 3) :=
          (Nat.pow_le_pow_right (Nat.one_le_pow _ _ (by omega)) hFcard).trans (sacksWidth_pow_le k)
        obtain ⟨g, hgM, hgFunc, hgMemJ⟩ := sacksSlalom_packFunc hA ha₀ hPowLe aList haList
        have hDenseQ : DenseInRan q (zfNat.{u} k) g := by
          intro r _ hrq
          obtain ⟨d, hdE, w, hwP, hwr, hwd⟩ := hfPred r hrq
          obtain ⟨j, rfl⟩ := mem_finRangeZF.mp hdE
          exact ⟨w, hwP, hwr, aList j, haList j, hgMemJ j, (haDec j).mono hwd⟩
        exact ⟨q, hqu, hkeep, g, hgM, hgFunc, hDenseQ⟩)
    exact ⟨q, hqv.mem_left, hqv, hqR⟩
  have hAllDef : Definable1 M.carrier (fun q => ∀ n ∈ ZFSet.omega.{u}, R n q) :=
    DefinablePred.ball_const M.model.trans hwM hR_def
  obtain ⟨q, hqG, hqAll, -⟩ := hG.meets_definable_denseBelow hpG hAllDef hDense
  have hRanSubDef : DefinablePred M.carrier (fun ρ =>
      ∀ x ∈ dom (ρ 0), ∀ a ∈ A, ZFSet.pair x a ∈ ρ 0 → a ∈ ρ 2) :=
    ((PureDelta0.ball_dom 1 (PureDelta0.ball 1
      ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.mem 0 5)))).toDefinablePred.spec hA).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hSelBDef : Definable2 M.carrier (fun n B =>
      ∃ g ∈ M.carrier, ZFSet.IsFunc (sacksIndexSet M.carrier n) A g ∧
        (∀ a ∈ B, ∃ x ∈ dom g, ZFSet.pair x a ∈ g) ∧
        (∀ x ∈ dom g, ∀ a ∈ A, ZFSet.pair x a ∈ g → a ∈ B) ∧
        DenseInRan q n g) :=
    (DefinablePred.ex
      ((hIdxFuncDef.reindex (fun | 0 => 1 | _ => 0)).and
        ((PureDelta0.ball 2 (PureDelta0.bex_dom 1 (PureDelta0.pair_mem 0 1 2))).toDefinablePred.and
          (hRanSubDef.and
            ((hDenseInRanDef.reindex (fun | 0 => 0 | 1 => 2 | _ => 1)).spec
              (M.model.trans P.P_mem (hG.subset hqG))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨Sl, hSlM, hSlF, hSlSpec⟩ := exists_selector_of_definable hwM (powersetIn_mem hA)
    hSelBDef (fun n hn => by
      obtain ⟨g, hgM, hgF, hDq⟩ := hqAll n hn
      have hRanSub : ran g ⊆ A := fun y hy => by
        obtain ⟨x, hxy⟩ := mem_ran.mp hy
        exact (ZFSet.pair_mem_prod.mp (hgF.1 hxy)).2
      exact ⟨ran g, (mem_powersetIn hA).mpr ⟨ran_mem hgM, hRanSub⟩, g, hgM, hgF,
        fun a ha => let ⟨x, hxa⟩ := mem_ran.mp ha; ⟨x, mem_dom.mpr ⟨a, hxa⟩, hxa⟩,
        fun x _ a _ hxa => mem_ran.mpr ⟨x, hxa⟩, hDq⟩)
  refine ⟨Sl, (mem_funsIn hwM (powersetIn_mem hA)).mpr ⟨hSlM, hSlF⟩, fun k => ?_⟩
  obtain ⟨g, hgM, hgF, hB1, hB2, hDq⟩ := hSlSpec (zfNat k) (zfNat_mem_omega k)
  have hBM : apply Sl (zfNat.{u} k) ∈ M.carrier :=
    M.model.trans (powersetIn_mem hA) (apply_mem_codomain hSlF (zfNat_mem_omega k))
  have hBSub : apply Sl (zfNat.{u} k) ⊆ A :=
    ((mem_powersetIn hA).mp (apply_mem_codomain hSlF (zfNat_mem_omega k))).2
  have hBeq : apply Sl (zfNat.{u} k) = ran g := ZFSet.ext fun a => by
    rw [mem_ran]
    exact ⟨fun ha => let ⟨x, _, hxa⟩ := hB1 a ha; ⟨x, hxa⟩,
      fun ⟨x, hxa⟩ => hB2 x (mem_dom.mpr ⟨a, hxa⟩) a (ZFSet.pair_mem_prod.mp (hgF.1 hxa)).2 hxa⟩
  -- Meet the dense set `{ w ∈ P.P | ∃ a ∈ ran g, Decides w (zfNat k) a }` below `q ∈ G`.
  have hMeetDef : Definable1 M.carrier (fun w =>
      ∃ a ∈ A, (∃ x ∈ dom g, ZFSet.pair x a ∈ g) ∧ Decides w (zfNat.{u} k) a) :=
    (DefinablePred.bex_const M.model.trans hA
      (((PureDelta0.bex_dom 0 (PureDelta0.pair_mem 0 2 1)).toDefinablePred.spec hgM).and
        ((hDecDef.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec
          (M.model.trans hwM (zfNat_mem_omega k))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨w, hwG, ⟨a, _, ⟨x, _, hxa⟩, hwDec⟩, -⟩ :=
    hG.meets_definable_denseBelow hqG hMeetDef hDq
  have hPair : ZFSet.pair (zfNat.{u} k) a ∈ f := by
    have hValOp : val G (opairName P.one (check P.one (zfNat.{u} k)) (check P.one a)) =
        ZFSet.pair (zfNat.{u} k) a := by
      rw [val_opairName hG.one_mem, val_check hG.one_mem, val_check hG.one_mem]
    rw [← hτVal, ← hValOp]
    exact (truth_mem hG
      (opairName_mem P.one_mem (check_mem P.one_mem (M.model.trans hwM (zfNat_mem_omega k)))
        (check_mem P.one_mem (M.model.trans hA (ZFSet.pair_mem_prod.mp (hgF.1 hxa)).2))) hτM
      (isName_opairName P.one_mem_P (isName_check P.one_mem_P _)
        (isName_check P.one_mem_P _)) hτName).mpr ⟨w, hwG, hwDec⟩
  have haEq : apply f (zfNat.{u} k) = a := apply_eq_of_mem (isFunction_of_isFunc hfFunc) hPair
  refine ⟨haEq ▸ (hBeq.symm ▸ mem_ran.mpr ⟨x, hxa⟩),
    g, (mem_funsIn (sacksIndexSet_mem (M.model.trans hwM (zfNat_mem_omega k))) hA).mpr
      ⟨hgM, hgF⟩, hBeq⟩

end SacksSlalom

end TopologyByExample.Forcing
