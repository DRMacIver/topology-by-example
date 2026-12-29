/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Dense
public import TopologyByExample.Forcing.Unpredictable.Crossing
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.DiamondModels.Flip
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.Unpredictable.Choose
import TopologyByExample.Forcing.Unpredictable.NameRelation
import TopologyByExample.Forcing.Unpredictable.Values

/-!
# Involutions of the generic filters of the last iterand

An iterand may have no suitable automorphism, although a dense open set of its conditions has one.
Such an automorphism still acts on the generic filters. We show that a uniformly definable
involution of the generic filters of the last iterand gives an involution of the generic filters
for the next stage of the iteration, and that a system of swapped conditions exists if this is so
at limit stages.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit LaverHitting.Successor

/-- The conditions which are related to a member of `H` by the relation `T` with the parameter
`c`. -/
@[expose] def moved (T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (c : ZFSet.{u})
    (N : CTM.{u}) (Q : ForcingPoset N.carrier) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {p | p ∈ Q.P ∧ ∃ q ∈ H, T N.carrier p q c}

/-- The relation `T`, with the parameter `c`, gives an involution of the generic filters of the
poset `Q`, and no generic filter which contains `e` is moved to one which contains `e`. -/
@[expose] def HasSwap (T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (c e : ZFSet.{u}) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  e ∈ Q.P ∧ ∀ H, IsGeneric Q H → IsGeneric Q (moved T c N Q H) ∧
    moved T c N Q (moved T c N Q H) ⊆ H ∧ (e ∈ H → e ∉ moved T c N Q H)

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {d c e : ZFSet.{u}}
  {T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The last coordinate of a condition is a name for a member of the iterand. -/
private theorem last_name (hd : d ∈ κ) (hs : insert d d ∈ insert κ κ) {t : ZFSet.{u}}
    (ht : t ∈ (P S hs).P) (hdt : d ∈ dom t) :
    apply t d ∈ M.carrier ∧ IsName (stage S hd).P (apply t d) ∧
      ∀ K (hK : IsGeneric (stage S hd) K), restrict t d ∈ K →
        val K (apply t d) ∈ ((csIterStageQ M S hd).eval hK).P := by
  have hdi := ZFSet.mem_insert_of_mem κ hd
  have hn := coord_name hs (ZFSet.mem_insert d d) ht hdt hdi
  refine ⟨hn.1, hn.2, fun K hK h ↦ ?_⟩
  rw [(csIterStageQ M S hd).eval_P hK]
  exact (forcesMem_iff_forall_generic M _ (hK.subset h) hn.1 (csIterStageQ M S hd).Q_P_mem hn.2
    (csIterStageQ M S hd).Q_P_name).mp
      (((mem_csIterP S hs).mp ht).2.2.2.2 d (ZFSet.mem_insert d d) hdt).2 K hK h

/-- A name for the image of a generic filter under the relation `T` at the last iterand. -/
private theorem exists_moved_name (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2))
    (hc : c ∈ M.carrier) (hd : d ∈ κ) (hs : insert d d ∈ insert κ κ) :
    ∃ ν ∈ M.carrier, IsName (P S hs).P ν ∧ ∀ A (hA : IsGeneric (P S hs) A),
      ∀ t, t ∈ val A ν ↔ t ∈ (P S hs).P ∧
        restrict t d ∈ upTo S (ZFSet.mem_insert_of_mem κ hd) A ∧
          (d ∈ dom t → ∃ q ∈ coord A d, T (M.extend _ (upTo_generic
            (ZFSet.mem_insert_of_mem κ hd) subset_succ hA)).carrier (val A (apply t d)) q c) := by
  have := M.model
  have hdi := ZFSet.mem_insert_of_mem κ hd
  obtain ⟨R, hR, hR1, hR2⟩ := exists_name_relation (stage S hd) hT hc
  have hPs := (P S hs).P_mem
  have hPd := (stage S hd).P_mem
  have hB := (csIterStageQ M S hd).B_mem
  have hdM := csIter_mem_M S hdi
  have hle := definable_le (stage S hd)
  let E (t s : ZFSet.{u}) := (∃ v ∈ (stage S hd).P, v = restrict s d ∧
    ∃ w ∈ (stage S hd).P, w = restrict t d ∧ (stage S hd).Le v w ∧
      (d ∈ dom t → ∃ σ ∈ (csIterStageQ M S hd).B, ∃ τ ∈ (csIterStageQ M S hd).B,
        ZFSet.pair d σ ∈ t ∧ ZFSet.pair d τ ∈ s ∧ R v σ τ))
  have hE : Definable2 M.carrier E := by zfdef [hle, hR]
  obtain ⟨ν, hν, hνn, hνv⟩ := exists_set_name (P S hs) hPs (pairSep_mem hE hPs hPs)
    fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  refine ⟨ν, hν, hνn, fun A hA t ↦ ?_⟩
  have hK := upTo_generic hdi subset_succ hA
  have hap {t σ : ZFSet.{u}} (ht : t ∈ (P S hs).P) (h : ZFSet.pair d σ ∈ t) : apply t d = σ :=
    apply_eq_of_mem ((mem_csIterP S hs).mp ht).2.1 h
  have hvK {t : ZFSet.{u}} (ht : t ∈ (P S hs).P) (hdt : d ∈ dom t) :
      val (upTo S hdi A) (apply t d) = val A (apply t d) :=
    val_upTo A (last_name hd hs ht hdt).2.1
  rw [hνv A hA]
  constructor
  · rintro ⟨s, hsA, hz⟩
    obtain ⟨t', ht, s', hs', hp, v, hv, rfl, w, hw, rfl, hvw, hl⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hsK := restrict_mem_generic hdi subset_succ hA hsA
    have htK := hK.upward hsK hw hvw
    refine ⟨ht, htK, fun hdt ↦ ?_⟩
    obtain ⟨σ, hσ, τ, hτ, h1, h2, h3⟩ := hl hdt
    have hds : d ∈ dom s := mem_dom.mpr ⟨τ, h2⟩
    obtain ⟨m1, n1, v1⟩ := last_name hd hs ht hdt
    obtain ⟨m2, n2, v2⟩ := last_name hd hs hs' hds
    rw [← hap ht h1, ← hap hs' h2, hR1 _ hv _ m1 _ m2 n1 n2] at h3
    have h4 := h3 _ hK hsK
    rw [hvK ht hdt, hvK hs' hds] at h4
    exact ⟨_, ⟨s, hsA, hds, rfl⟩, h4⟩
  · rintro ⟨ht, htK, hl⟩
    by_cases hdt : d ∈ dom t
    · obtain ⟨_, ⟨r, hr, hdr, rfl⟩, hrv⟩ := hl hdt
      have hrP := hA.subset hr
      have hrK := restrict_mem_generic hdi subset_succ hA hr
      obtain ⟨m1, n1, v1⟩ := last_name hd hs ht hdt
      obtain ⟨m2, n2, v2⟩ := last_name hd hs hrP hdr
      obtain ⟨p, hp, hpR⟩ := hR2 _ hK _ m1 _ m2 n1 n2
        (by rw [hvK ht hdt, hvK hrP hdr]; exact hrv)
      obtain ⟨a, ha, ha1, ha2⟩ := hK.directed hp htK
      obtain ⟨b, hb, hb1, hb2⟩ := hK.directed ha hrK
      have hbP := hK.subset hb
      obtain ⟨hrB, hrF⟩ := ((mem_csIterP S hs).mp hrP).2.2.2.2 d (ZFSet.mem_insert d d) hdr
      obtain ⟨hsP, hsd, hsa⟩ := csIter_succ_insert S hd hs (mem_twoStepP.mpr
        ⟨hbP, hrB, hrF.mono hb2⟩)
      have hds : d ∈ dom (insert (ZFSet.pair d (apply r d)) b) :=
        mem_dom.mpr ⟨_, ZFSet.mem_insert _ _⟩
      refine ⟨insert (ZFSet.pair d (apply r d)) b, (mem_succ_iff hd hA hsP).mpr
        ⟨hsd.symm ▸ hb, fun _ ↦ ?_⟩, ZFSet.mem_pairSep.mpr ⟨t, ht, _, hsP, rfl, b, hbP, hsd.symm,
          _, hK.subset htK, rfl, hb1.trans ha2, fun _ ↦ ⟨apply t d, ?_, apply r d, hrB, ?_,
            ZFSet.mem_insert _ _, ?_⟩⟩⟩
      · rw [hsa]
        exact ⟨r, hr, hdr, rfl⟩
      · exact (((mem_csIterP S hs).mp ht).2.2.2.2 d (ZFSet.mem_insert d d) hdt).1
      · exact pair_apply_mem ((mem_csIterP S hs).mp ht).2.1 hdt
      · refine (hR1 _ hbP _ m1 _ m2 n1 n2).mpr fun G hG hbG ↦ ?_
        exact (hR1 _ (hK.subset hp) _ m1 _ m2 n1 n2).mp hpR G hG
          (hG.upward hbG (hK.subset hp) (hb1.trans ha1))
    · have hte : restrict t d = t := by
        refine CSIter.restrict_self ((mem_csIterP S hs).mp ht).2.1 fun z hz ↦ ?_
        rcases ZFSet.mem_insert_iff.mp (((mem_csIterP S hs).mp ht).2.2.1 hz) with rfl | h
        exacts [(hdt hz).elim, h]
      have htA : t ∈ A := by rw [← hte]; exact htK.2
      exact ⟨t, htA, ZFSet.mem_pairSep.mpr ⟨t, ht, t, ht, rfl, _, hK.subset htK, rfl, _,
        hK.subset htK, rfl, .refl (hK.subset htK), fun h ↦ (hdt h).elim⟩⟩

/-- **The involution at the last iterand gives an involution of the generic filters for the next
stage.** -/
theorem exists_swap_flip_coord
    (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) (hc : c ∈ M.carrier)
    (hd : d ∈ κ) (hs : insert d d ∈ insert κ κ)
    (h : ∀ K (hK : IsGeneric (stage S hd) K),
      HasSwap T c e (M.extend _ hK) ((csIterStageQ M S hd).eval hK)) :
    ∃ F : Flip (P S hs), ∀ A (hA : IsGeneric (P S hs) A),
      upTo S (ZFSet.mem_insert_of_mem κ hd) (F.map A) =
        upTo S (ZFSet.mem_insert_of_mem κ hd) A ∧
      coord (F.map A) d = moved T c
        (M.extend _ (upTo_generic (ZFSet.mem_insert_of_mem κ hd) subset_succ hA))
        ((csIterStageQ M S hd).eval
          (upTo_generic (ZFSet.mem_insert_of_mem κ hd) subset_succ hA)) (coord A d) := by
  have hdi := ZFSet.mem_insert_of_mem κ hd
  obtain ⟨ν, hν, hνn, hνv⟩ := exists_moved_name hT hc hd hs
  have hgen (A) (hA : IsGeneric (P S hs) A) : IsGeneric (P S hs) {p | p ∈ val A ν} ∧
      upTo S hdi {p | p ∈ val A ν} = upTo S hdi A ∧
        coord {p | p ∈ val A ν} d = moved T c (M.extend _ (upTo_generic hdi subset_succ hA))
          ((csIterStageQ M S hd).eval (upTo_generic hdi subset_succ hA)) (coord A d) := by
    have hK := upTo_generic hdi subset_succ hA
    have hH := ((h _ hK).2 _ (coord_generic hd hA)).1
    have he : {p | p ∈ val A ν} = RandomGuess.join S hs (upTo S hdi A)
        (moved T c (M.extend _ hK) ((csIterStageQ M S hd).eval hK) (coord A d)) := by
      ext t
      refine (hνv A hA t).trans (and_congr_right fun ht ↦ and_congr_right fun htK ↦
        forall_congr' fun hdt ↦ ?_)
      obtain ⟨-, hn, hv⟩ := last_name hd hs ht hdt
      have hv := hv _ hK htK
      have he : val (upTo S hdi A) (apply t d) = val A (apply t d) := val_upTo A hn
      rw [he] at hv ⊢
      exact ⟨fun h ↦ ⟨hv, h⟩, fun h ↦ h.2⟩
    rw [he]
    exact ⟨join_generic hs hK hH, upTo_join hs hK hH, DiamondModels.coord_join hs hK hH⟩
  have key {A} (hA : IsGeneric (P S hs) A) : ∀ K (hK' : IsGeneric (stage S hd) K),
      K = upTo S hdi A → ∀ H, moved T c (M.extend _ hK') ((csIterStageQ M S hd).eval hK') H =
        moved T c (M.extend _ (upTo_generic hdi subset_succ hA))
          ((csIterStageQ M S hd).eval (upTo_generic hdi subset_succ hA)) H := by
    rintro K hK' rfl H
    rfl
  refine ⟨⟨ν, hν, hνn, fun A hA ↦ (hgen A hA).1, fun A hA ↦ ?_⟩, fun A hA ↦ (hgen A hA).2⟩
  · obtain ⟨hB, hBA, hBd⟩ := hgen A hA
    obtain ⟨hC, hCB, hCd⟩ := hgen _ hB
    have hK := upTo_generic hdi subset_succ hA
    refine IsGeneric.eq_of_subset_filter hC hA.toIsFilter fun t ht ↦ ?_
    have htP := hC.subset ht
    refine (mem_succ_iff hd hA htP).mpr ⟨?_, fun hdt ↦ ?_⟩
    · rw [← hBA, ← hCB]
      exact restrict_mem_generic hdi subset_succ hC ht
    · have h1 := ((mem_succ_iff hd hC htP).mp ht).2 hdt
      rw [hCd, key hA _ _ hBA, hBd] at h1
      have h2 := ((h _ hK).2 _ (coord_generic hd hA)).2.1 h1
      obtain ⟨-, hn, -⟩ := last_name hd hs htP hdt
      rwa [← val_upTo (hc := hdi) _ hn, hCB, hBA, val_upTo (hc := hdi) _ hn] at h2

/-- A condition requiring the moved element at the last coordinate moves off itself. -/
theorem exists_swap_flip (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) (hc : c ∈ M.carrier)
    (hd : d ∈ κ) (hs : insert d d ∈ insert κ κ)
    (h : ∀ K (hK : IsGeneric (stage S hd) K),
      HasSwap T c e (M.extend _ hK) ((csIterStageQ M S hd).eval hK)) :
    ∃ F : Flip (P S hs), ∀ A, IsGeneric (P S hs) A →
      upTo S (ZFSet.mem_insert_of_mem κ hd) (F.map A) =
        upTo S (ZFSet.mem_insert_of_mem κ hd) A ∧
      ∀ t ∈ A, d ∈ dom t → val A (apply t d) = e → t ∉ F.map A := by
  obtain ⟨F, hF⟩ := exists_swap_flip_coord hT hc hd hs h
  refine ⟨F, fun A hA ↦ ⟨(hF A hA).1, fun t ht hdt hte htF ↦ ?_⟩⟩
  have hK := upTo_generic (ZFSet.mem_insert_of_mem κ hd) subset_succ hA
  have h1 := ((h _ hK).2 _ (coord_generic hd hA)).2.2 ⟨t, ht, hdt, hte⟩
  rw [← (hF A hA).2] at h1
  refine h1 ⟨t, htF, hdt, ?_⟩
  obtain ⟨-, hn, -⟩ := last_name hd hs (hA.subset ht) hdt
  rwa [← val_upTo (hc := ZFSet.mem_insert_of_mem κ hd) _ hn, (hF A hA).1, val_upTo _ hn]

/-- **A system of swapped conditions.** If the iterands at limit stages have a uniformly definable
involution of the generic filters which moves a condition of the ground model off itself, then the
iteration has a system of conditions which are moved off themselves. -/
theorem exists_swapSystem_of_hasSwap (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2))
    (hc : c ∈ M.carrier) (he : e ∈ M.carrier) (hκl : ∀ d ∈ κ, insert d d ∈ κ)
    (h : ∀ d (hd : d ∈ κ), d ≠ ∅ → (∀ b ∈ d, insert b b ∈ d) →
      ∀ K (hK : IsGeneric (stage S hd) K),
        HasSwap T c e (M.extend _ hK) ((csIterStageQ M S hd).eval hK)) :
    ∃ Z, SwapSystem S Z := by
  have := M.model
  have hκ := ZFSet.mem_insert κ κ
  have hκo := S.κ_ord
  have hκM := S.κ_mem
  let W := P S hκ
  have hW := W.P_mem
  have h1W : (∅ : ZFSet.{u}) ∈ W.P := W.one_mem_P
  have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hck := check_mem h0 he
  have hcn {Q : ZFSet.{u}} (hQ : ∅ ∈ Q) : IsName Q (check ∅ e) := isName_check hQ e
  have hF := definable3_forcesEq W
  let X := ZFSet.sep (fun d ↦ d ≠ ∅ ∧ ∀ b ∈ d, insert b b ∈ d) κ
  have hX : X ∈ M.carrier := sep_mem_of_definable (by zfdef) hκM
  have hdomM : ZFSet.sUnion (ZFSet.sUnion W.P) ∈ M.carrier := sUnion_mem (sUnion_mem hW)
  let U := ran (ZFSet.sUnion W.P)
  have hU : U ∈ M.carrier := ran_mem (sUnion_mem hW)
  let R (d t : ZFSet.{u}) := dom t ⊆ insert d d ∧ d ∈ dom t ∧ restrict t d = ∅ ∧
    ∃ σ ∈ U, ZFSet.pair d σ ∈ t ∧ ForcesEq W ∅ σ (check ∅ e)
  have hR : Definable2 M.carrier R := by zfdef [hF]
  have hex (d) (hd : d ∈ X) : ∃ t ∈ W.P, R d t := by
    obtain ⟨hdκ, hd0, hdl⟩ := ZFSet.mem_sep.mp hd
    have hdi := ZFSet.mem_insert_of_mem κ hdκ
    let Q := csIterStageQ M S hdκ
    have h1 : (∅ : ZFSet.{u}) ∈ (stage S hdκ).P := (stage S hdκ).one_mem_P
    have hf : ForcesMem (stage S hdκ) ∅ (check ∅ e) Q.qP := by
      rw [forcesMem_iff_forall_generic M _ h1 hck Q.Q_P_mem (hcn h1) Q.Q_P_name]
      intro G hG _
      obtain ⟨h2, -⟩ := h d hdκ hd0 hdl G hG
      rw [← Q.eval_P hG, val_check (show (∅ : ZFSet.{u}) ∈ G from hG.one_mem)]
      exact h2
    obtain ⟨τ, hτ, hτe⟩ := Q.B_full ∅ h1 _ hck (hcn h1) hf
    have hτM := trans Q.B_mem hτ
    have hτn := Q.B_names τ hτ
    rw [forcesEq_iff_forall_generic M _ h1 hτM hck hτn (hcn h1)] at hτe
    have htP : ({ZFSet.pair d τ} : ZFSet.{u}) ∈ W.P := (singleton_mem_iff hκ hdκ hdκ).mpr ⟨hτ, by
      rw [forcesMem_iff_forall_generic M _ h1 hτM Q.Q_P_mem hτn Q.Q_P_name]
      intro G hG hG0
      rw [hτe G hG hG0]
      exact (forcesMem_iff_forall_generic M _ h1 hck Q.Q_P_mem (hcn h1) Q.Q_P_name).mp hf G hG
        hG0⟩
    have hp : ZFSet.pair d τ ∈ ({ZFSet.pair d τ} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    have hdom {z : ZFSet.{u}} (hz : z ∈ dom ({ZFSet.pair d τ} : ZFSet.{u})) : z = d := by
      obtain ⟨y, hy⟩ := mem_dom.mp hz
      exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).1
    refine ⟨_, htP, fun z hz ↦ hdom hz ▸ ZFSet.mem_insert _ _, mem_dom.mpr ⟨τ, hp⟩,
      (ZFSet.eq_empty _).mpr fun z hz ↦ ?_, τ,
      mem_ran.mpr ⟨d, ZFSet.mem_sUnion.mpr ⟨_, htP, hp⟩⟩, hp, ?_⟩
    · obtain ⟨hz1, a, ha, b, rfl⟩ := mem_restrict.mp hz
      have := hdom (mem_dom.mpr ⟨b, hz1⟩)
      subst this
      exact ZFSet.mem_irrefl _ ha
    · have hτW : IsName W.P τ := isName_of_subset
        (fun p hp ↦ mem_mono hκ (hκo.isTransitive d hdκ) hp) hτn
      rw [forcesEq_iff_forall_generic M W h1W hτM hck hτW (hcn h1W)]
      intro G hG hG0
      rw [← val_upTo (hc := hdi) G hτn,
        hτe _ (upTo_generic hdi (hκo.isTransitive d hdκ) hG) ⟨h1, hG0⟩,
        val_check (show (∅ : ZFSet.{u}) ∈ upTo S hdi G from ⟨h1, hG0⟩), val_check hG0]
  obtain ⟨g, hg, hgf, hgR⟩ := Singular.select_rel hX hW hR hex
  have hgfun := isFunction_of_isFunc hgf
  have hstage (d t : ZFSet.{u}) (hdt : ZFSet.pair d t ∈ g) : d ∈ κ ∧ t ∈ W.P ∧
      ∀ hs : insert d d ∈ insert κ κ, t ∈ (P S hs).P := by
    obtain ⟨hdX, htW⟩ := ZFSet.pair_mem_prod.mp (hgf.1 hdt)
    refine ⟨(ZFSet.mem_sep.mp hdX).1, htW, fun hs ↦ ?_⟩
    have h := res_mem hs htW
    rwa [CSIter.restrict_self ((mem_csIterP S hκ).mp htW).2.1 (hgR d t hdt).1] at h
  refine ⟨g, hg, fun d t hdt ↦ ?_, fun d t t' h h' ↦ hgfun.2 _ _ _ h h', fun d hd hs hd0 hdl ↦ ?_⟩
  · obtain ⟨hd, -, h⟩ := hstage d t hdt
    exact ⟨hd, h (ZFSet.mem_insert_of_mem _ (hκl d hd))⟩
  · have hdX : d ∈ X := ZFSet.mem_sep.mpr ⟨hd, hd0, hdl⟩
    obtain ⟨t, hdt⟩ := mem_dom.mp ((dom_eq_of_isFunc hgf).symm ▸ hdX)
    obtain ⟨-, hdd, hr0, σ, -, hσ, hσe⟩ := hgR d t hdt
    obtain ⟨-, htW, ht⟩ := hstage d t hdt
    have ht := ht hs
    refine ⟨t, hdt, ht, hdd, hr0, ?_⟩
    obtain ⟨F, hF⟩ := exists_swap_flip hT hc hd hs (h d hd hd0 hdl)
    refine ⟨F, fun A hA ↦ ⟨(hF A hA).1, fun htA ↦ (hF A hA).2 t htA hdd ?_⟩⟩
    obtain ⟨hm, hn, -⟩ := last_name hd hs ht hdd
    have hsκ := csIter_subset_kappa S hs
    have hσt : apply t d = σ := apply_eq_of_mem ((mem_csIterP S hs).mp ht).2.1 hσ
    obtain ⟨B, hB, -, hBA⟩ := exists_generic_extending (hb := hκ) hsκ hA W.one_mem_P
      ((res_mem hs W.one_mem_P : _) |> fun h ↦ by
        have h2 : restrict W.one (insert d d) = ∅ :=
          (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (mem_restrict.mp hz).1
        rw [h2]
        exact hA.one_mem)
    have hdκ := hκo.isTransitive d hd
    have hnW : IsName W.P (apply t d) := isName_of_subset
      (fun p hp ↦ mem_mono hκ hdκ hp) hn
    have hns : IsName (P S hs).P (apply t d) := isName_of_subset
      (fun p hp ↦ mem_mono hs subset_succ hp) hn
    rw [← hσt, forcesEq_iff_forall_generic M W h1W hm hck hnW (hcn h1W)] at hσe
    rw [← hBA, val_upTo B hns, hσe B hB hB.one_mem,
      val_check (show (∅ : ZFSet.{u}) ∈ B from hB.one_mem)]

end TopologyByExample.Forcing.Unpredictable
