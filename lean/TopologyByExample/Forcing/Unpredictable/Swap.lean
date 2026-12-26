/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer007
public import TopologyByExample.Forcing.Unpredictable.Crossing
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.Layer026
import TopologyByExample.Forcing.MeasuredModel.EarlyNames
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomGuess.Join
import TopologyByExample.Forcing.Unpredictable.Choose
import TopologyByExample.Forcing.Unpredictable.NameRelation
import TopologyByExample.Forcing.Unpredictable.Values

/-!
# Involutions of the last iterand

Let an iterand of a countable support iteration have a uniformly definable automorphism of order
two which moves some condition of the ground model to an incompatible one. Applying it to the last
coordinate gives an involution of the generic filters for the next stage which fixes the earlier
coordinates. If this is so at all limit stages, the iteration has a system of conditions which are
moved off themselves.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit LaverHitting.Successor

/-- The relation `T`, with the parameter `c`, is the graph of an automorphism of order two of the
poset `Q` which moves the condition `e` to an incompatible one. -/
@[expose] def HasInvolution (T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (c e : ZFSet.{u}) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∃ f : ZFSet.{u} → ZFSet.{u}, (∀ p ∈ Q.P, f p ∈ Q.P ∧ f (f p) = p) ∧
    (∀ p ∈ Q.P, ∀ q ∈ Q.P, T N.carrier p q c ↔ q = f p) ∧
    (∀ p q, Q.Le p q → Q.Le (f p) (f q)) ∧ e ∈ Q.P ∧ Q.Incompat e (f e)

/-- The image of a generic filter under an involution is generic. -/
private theorem generic_image {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    {T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) {c : ZFSet.{u}} (hc : c ∈ N.carrier)
    {f : ZFSet.{u} → ZFSet.{u}} (hf : ∀ p ∈ Q.P, f p ∈ Q.P ∧ f (f p) = p)
    (hTf : ∀ p ∈ Q.P, ∀ q ∈ Q.P, T N.carrier p q c ↔ q = f p)
    (hfl : ∀ p q, Q.Le p q → Q.Le (f p) (f q)) {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    IsGeneric Q {p | p ∈ Q.P ∧ f p ∈ H} := by
  have := N.model
  have h1 := hf _ Q.one_mem_P
  refine ⟨⟨fun p hp ↦ hp.1, ⟨Q.one_mem_P, ?_⟩, fun p q hp hq h ↦ ⟨hq, ?_⟩, fun p q hp hq ↦ ?_⟩,
    fun D hD hd ↦ ?_⟩
  · refine hH.upward hH.one_mem h1.1 ?_
    have h := hfl _ _ (Q.le_one _ h1.1)
    rwa [h1.2] at h
  · exact hH.upward hp.2 (hf q hq).1 (hfl _ _ h)
  · obtain ⟨r, hr, hr1, hr2⟩ := hH.directed hp.2 hq.2
    have hrP := hH.subset hr
    refine ⟨f r, ⟨(hf r hrP).1, (hf r hrP).2.symm ▸ hr⟩, ?_, ?_⟩
    · have h := hfl _ _ hr1
      rwa [(hf p hp.1).2] at h
    · have h := hfl _ _ hr2
      rwa [(hf q hq.1).2] at h
  · have hR : Definable2 N.carrier fun q p ↦ T N.carrier q p c :=
      ((hT.toDefinablePred (M := N.carrier)).reindex
        (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hc
    have hQM := Q.P_mem
    have hD' : ZFSet.sep (fun q ↦ ∃ p ∈ D, p ∈ Q.P ∧ T N.carrier q p c) Q.P ∈ N.carrier :=
      sep_mem_of_definable (by zfdef [hR]) hQM
    obtain ⟨q, hq, hqD⟩ := hH.meets_dense _ hD' fun p hp ↦ by
      obtain ⟨d, hd, hdp⟩ := hd _ (hf p hp).1
      have hdP := hdp.mem_left
      have h := hfl _ _ hdp
      rw [(hf p hp).2] at h
      exact ⟨f d, ZFSet.mem_sep.mpr ⟨(hf d hdP).1, d, hd, hdP,
        (hTf _ (hf d hdP).1 _ hdP).mpr (hf d hdP).2.symm⟩, h⟩
    obtain ⟨hqP, p, hp, hpP, h⟩ := ZFSet.mem_sep.mp hqD
    rw [hTf q hqP p hpP] at h
    subst h
    exact ⟨f q, ⟨hpP, (hf q hqP).2.symm ▸ hq⟩, hp⟩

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

/-- A name for the image of a generic filter under the involution of the last iterand. -/
private theorem exists_flip_name (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2))
    (hc : c ∈ M.carrier) (hd : d ∈ κ) (hs : insert d d ∈ insert κ κ)
    (h : ∀ K (hK : IsGeneric (stage S hd) K),
      HasInvolution T c e (M.extend _ hK) ((csIterStageQ M S hd).eval hK)) :
    ∃ ν ∈ M.carrier, IsName (P S hs).P ν ∧ ∀ A (hA : IsGeneric (P S hs) A),
      ∀ f : ZFSet.{u} → ZFSet.{u},
      (∀ p ∈ ((csIterStageQ M S hd).eval (upTo_generic (ZFSet.mem_insert_of_mem κ hd)
        subset_succ hA)).P, ∀ q ∈ ((csIterStageQ M S hd).eval (upTo_generic
          (ZFSet.mem_insert_of_mem κ hd) subset_succ hA)).P,
        T (M.extend _ (upTo_generic (ZFSet.mem_insert_of_mem κ hd) subset_succ hA)).carrier p q c ↔
          q = f p) →
      ∀ t, t ∈ val A ν ↔ t ∈ (P S hs).P ∧
        restrict t d ∈ upTo S (ZFSet.mem_insert_of_mem κ hd) A ∧
          (d ∈ dom t → f (val A (apply t d)) ∈ coord A d) := by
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
  refine ⟨ν, hν, hνn, fun A hA f hf t ↦ ?_⟩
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
    have h4 := (hf _ (v1 _ hK htK) _ (v2 _ hK hsK)).mp (h3 _ hK hsK)
    rw [hvK ht hdt, hvK hs' hds] at h4
    rw [← h4]
    exact ⟨s, hsA, hds, rfl⟩
  · rintro ⟨ht, htK, hl⟩
    by_cases hdt : d ∈ dom t
    · obtain ⟨r, hr, hdr, hrv⟩ := hl hdt
      have hrP := hA.subset hr
      have hrK := restrict_mem_generic hdi subset_succ hA hr
      obtain ⟨m1, n1, v1⟩ := last_name hd hs ht hdt
      obtain ⟨m2, n2, v2⟩ := last_name hd hs hrP hdr
      obtain ⟨p, hp, hpR⟩ := hR2 _ hK _ m1 _ m2 n1 n2
        ((hf _ (v1 _ hK htK) _ (v2 _ hK hrK)).mpr (by rw [hvK ht hdt, hvK hrP hdr, hrv]))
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

/-- **The involution of the last iterand gives an involution of the generic filters for the next
stage.** -/
theorem exists_flip (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) (hc : c ∈ M.carrier)
    (hd : d ∈ κ) (hs : insert d d ∈ insert κ κ)
    (h : ∀ K (hK : IsGeneric (stage S hd) K),
      HasInvolution T c e (M.extend _ hK) ((csIterStageQ M S hd).eval hK)) :
    ∃ F : Flip (P S hs), ∀ A, IsGeneric (P S hs) A →
      upTo S (ZFSet.mem_insert_of_mem κ hd) (F.map A) =
        upTo S (ZFSet.mem_insert_of_mem κ hd) A ∧
      ∀ t ∈ A, d ∈ dom t → val A (apply t d) = e → t ∉ F.map A := by
  have hdi := ZFSet.mem_insert_of_mem κ hd
  obtain ⟨ν, hν, hνn, hνv⟩ := exists_flip_name hT hc hd hs h
  have hgen (A) (hA : IsGeneric (P S hs) A) : IsGeneric (P S hs) {p | p ∈ val A ν} ∧
      upTo S hdi {p | p ∈ val A ν} = upTo S hdi A := by
    have hK := upTo_generic hdi subset_succ hA
    obtain ⟨f, hf, hTf, hfl, -⟩ := h _ hK
    have hH := generic_image hT (subset_genericExtension _ hK.one_mem hc) hf hTf hfl
      (coord_generic hd hA)
    have he : {p | p ∈ val A ν} = RandomGuess.join S hs (upTo S hdi A)
        {p | p ∈ ((csIterStageQ M S hd).eval hK).P ∧ f p ∈ coord A d} := by
      ext t
      refine (hνv A hA f hTf t).trans (and_congr_right fun ht ↦ and_congr_right fun htK ↦
        forall_congr' fun hdt ↦ ?_)
      obtain ⟨-, hn, hv⟩ := last_name hd hs ht hdt
      have hv := hv _ hK htK
      have he : val (upTo S hdi A) (apply t d) = val A (apply t d) := val_upTo A hn
      rw [he] at hv ⊢
      exact ⟨fun h ↦ ⟨hv, h⟩, fun h ↦ h.2⟩
    rw [he]
    exact ⟨join_generic hs hK hH, upTo_join hs hK hH⟩
  refine ⟨⟨ν, hν, hνn, fun A hA ↦ (hgen A hA).1, fun A hA ↦ ?_⟩, fun A hA ↦ ⟨(hgen A hA).2,
    fun t ht hdt hte htF ↦ ?_⟩⟩
  · obtain ⟨hB, hBA⟩ := hgen A hA
    have hK := upTo_generic hdi subset_succ hA
    refine eq_of_subset (hgen _ hB).1 hA.toIsFilter fun t ht ↦ ?_
    obtain ⟨f, hf, hTf, -⟩ := h _ hK
    have key : ∀ K (hK' : IsGeneric (stage S hd) K), K = upTo S hdi A →
        ∀ p ∈ ((csIterStageQ M S hd).eval hK').P, ∀ q ∈ ((csIterStageQ M S hd).eval hK').P,
          T (M.extend _ hK').carrier p q c ↔ q = f p := by
      rintro K hK' rfl
      exact hTf
    obtain ⟨htP, htK, hl⟩ := (hνv _ hB f (key _ _ hBA) t).mp ht
    rw [hBA] at htK
    refine (mem_succ_iff hd hA htP).mpr ⟨htK, fun hdt ↦ ?_⟩
    obtain ⟨-, hn, hv⟩ := last_name hd hs htP hdt
    have hv := hv _ hK htK
    have hBv {τ : ZFSet.{u}} (hτ : IsName (stage S hd).P τ) :
        val {p | p ∈ val A ν} τ = val A τ := by
      rw [← val_upTo (hc := hdi) _ hτ, hBA, val_upTo (hc := hdi) _ hτ]
    have he : val (upTo S hdi A) (apply t d) = val A (apply t d) := val_upTo A hn
    rw [he] at hv
    obtain ⟨r, hr, hdr, hrv⟩ := hl hdt
    obtain ⟨hrP, -, hrl⟩ := (hνv A hA f hTf r).mp hr
    have h1 := hrl hdr
    rw [← hBv (last_name hd hs hrP hdr).2.1, hrv, hBv hn, (hf _ hv).2] at h1
    exact h1
  · have hK := upTo_generic hdi subset_succ hA
    obtain ⟨f, hf, hTf, -, -, hi⟩ := h _ hK
    have h1 := ((hνv A hA f hTf t).mp htF).2.2 hdt
    rw [hte] at h1
    exact hi ((coord_generic hd hA).toIsFilter.compat ⟨t, ht, hdt, hte⟩ h1)

/-- **A system of swapped conditions.** If the iterands at limit stages have a uniformly definable
involution which moves a condition of the ground model off itself, then the iteration has a system
of conditions which are moved off themselves. -/
theorem exists_swapSystem (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) (hc : c ∈ M.carrier)
    (he : e ∈ M.carrier) (hκl : ∀ d ∈ κ, insert d d ∈ κ)
    (h : ∀ d (hd : d ∈ κ), d ≠ ∅ → (∀ b ∈ d, insert b b ∈ d) →
      ∀ K (hK : IsGeneric (stage S hd) K),
        HasInvolution T c e (M.extend _ hK) ((csIterStageQ M S hd).eval hK)) :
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
      obtain ⟨-, -, -, -, h2, -⟩ := h d hdκ hd0 hdl G hG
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
    · have hτW : IsName W.P τ := MeasuredModel.isName_of_subset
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
    obtain ⟨F, hF⟩ := exists_flip hT hc hd hs (h d hd hd0 hdl)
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
    have hnW : IsName W.P (apply t d) := MeasuredModel.isName_of_subset
      (fun p hp ↦ mem_mono hκ hdκ hp) hn
    have hns : IsName (P S hs).P (apply t d) := MeasuredModel.isName_of_subset
      (fun p hp ↦ mem_mono hs subset_succ hp) hn
    rw [← hσt, forcesEq_iff_forall_generic M W h1W hm hck hnW (hcn h1W)] at hσe
    rw [← hBA, val_upTo B hns, hσe B hB hB.one_mem,
      val_check (show (∅ : ZFSet.{u}) ∈ B from hB.one_mem)]

end TopologyByExample.Forcing.Unpredictable
