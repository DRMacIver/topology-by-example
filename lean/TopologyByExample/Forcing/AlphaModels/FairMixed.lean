/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.AvoidFair
public import TopologyByExample.Forcing.AlphaModels.TraceFair
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.AlphaModels.Catching
import all TopologyByExample.Forcing.AlphaModels.FairIteration

/-!
# Fair sequences in finite support iterations with several kinds of iterands

If each iterand of a finite support iteration keeps a fair sequence of the ground model fair, then
the sequence remains fair at every stage. This applies to iterations of copies of the poset of
strings, posets which avoid an ideal, and ccc posets with countable traces (`fair_mixed`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- One step of the iteration keeps a sequence fair if the iterand does. -/
theorem fair_step_of_keepsFair {X β : ZFSet.{u}} (hX : X ∈ M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (hα : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf _ hα) G)
    (hK : IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β))
    (h : KeepsFair (M.extend _ hK).carrier X (fsEvalRel M.carrier (apply book β)
      (genericSet (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β)))) :
    Fair (M.extend _ hG).carrier X (aleph1In M.carrier) := by
  intro b T hT ho
  obtain ⟨Γ, hΓ, hΓx, -⟩ := exists_code M hb hbf hα hG hT
  let P := fsIterPoset M.carrier book hb hbf (insert β β) hα
  let K := FSCond.res M.carrier G β
  let N := (M.extend _ hK).carrier
  let R := fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) hK
  have hKs : genericSet (FSBook.before M hb hbf hβ) K ∈ N :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hββ : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have hαM := FSCond.stage_mem hα
  have hfn {p : ZFSet.{u}} (hp : p ∈ P.P) := ((mem_fsDomain hαM).mp hp).2.2.1
  have hval {p ξ : ZFSet.{u}} (hp : p ∈ P.P) (h : ZFSet.pair β ξ ∈ p) : ξ ∈ aleph1In M.carrier :=
    (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hp).2.1 h)).2
  have hRO : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := ZFSet.sep_subset
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  -- the relation between numbers and conditions of the last iterand
  let Pos := ZFSet.sep (fun x ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M.carrier,
    x = ZFSet.pair j ξ ∧ ∃ p ∈ P.P, restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧
      ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Le p q) (ZFSet.prod ZFSet.omega (aleph1In M.carrier))
  have hPos : Pos ∈ N := by
    let Pos' := ZFSet.sep (fun x ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M.carrier,
      x = ZFSet.pair j ξ ∧ ∃ p ∈ P.P, (∃ r ∈ genericSet (FSBook.before M hb hbf hβ) K,
        r ⊆ p ∧ ∀ z ∈ p, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β) ∧ ZFSet.pair β ξ ∈ p ∧
        ∃ q ∈ P.P, ZFSet.pair j q ∈ Γ ∧ ZFSet.pair p q ∈ P.le)
      (ZFSet.prod ZFSet.omega (aleph1In M.carrier))
    have hPos' : Pos' ∈ N := by
      have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.bex 7 (delta0_isRestrict 0 1 9)).and
          ((PureDelta0.pair_mem 8 1 0).and (PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 10).and
            (PureDelta0.pair_mem 1 0 11))))))))
      refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [ZFSet.omega, aleph1In M.carrier,
        P.P, genericSet (FSBook.before M hb hbf hβ) K, β, Γ, P.le] fun z hz ↦ ?_).of_iff
          fun _ _ ↦ Iff.rfl) (prod_mem (hsub hw) (hsub hO))
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [hsub hw, hsub hO, hsub P.P_mem, hKs, hsub (FSCond.stage_mem hβ'), hsub hΓ.mem,
        hsub P.le_mem]
    convert hPos' using 1
    ext x
    refine ZFSet.mem_sep.trans (Iff.trans ?_ ZFSet.mem_sep.symm)
    refine and_congr_right fun _ ↦ exists_congr fun j ↦ and_congr_right fun _ ↦
      exists_congr fun ξ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun p ↦ and_congr_right fun _ ↦ and_congr ?_ (and_congr_right fun _ ↦ ?_)
    · constructor
      · exact fun hr ↦ ⟨_, (mem_genericSet hK.subset).mpr hr, isRestrict_iff.mpr rfl⟩
      · rintro ⟨r, hr, hrp⟩
        obtain rfl := isRestrict_iff.mp hrp
        exact (mem_genericSet hK.subset).mp hr
    · exact ⟨fun ⟨q, hq, hpq⟩ ↦ ⟨q, (hΓ.sub j q hq).2, hq, hpq⟩, fun ⟨q, _, hq, hpq⟩ ↦
        ⟨q, hq, hpq⟩⟩
  have hPosm {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Pos ↔ j ∈ ZFSet.omega.{u} ∧ ∃ p ∈ P.P,
      restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧ ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Le p q := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, j', hj, ξ', -, hp, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hj, h⟩
    · rintro ⟨hj, p, hpP, hr, hξ, hq⟩
      have hξ1 := hval hpP hξ
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hξ1⟩, j, hj, ξ, hξ1, rfl, p, hpP, hr, hξ, hq⟩
  -- extension of one condition, or of two, to a prescribed last value
  have hext {p q ξ η ζ : ZFSet.{u}} (hp : p ∈ P.P) (hq : q ∈ P.P) (hpK : restrict p β ∈ K)
      (hqK : restrict q β ∈ K) (hpξ : ZFSet.pair β ξ ∈ p) (hqη : ZFSet.pair β η ∈ q)
      (h1 : ZFSet.pair ζ ξ ∈ R) (h2 : ZFSet.pair ζ η ∈ R) : ∃ w ∈ P.P, restrict w β ∈ K ∧
        ZFSet.pair β ζ ∈ w ∧ P.Le w p ∧ P.Le w q := by
    refine FSCond.exists_ext (hβ := hβ) hK hp hq hpK hqK
      (ZFSet.pair_mem_prod.mp (hRO h1)).1 (fun _ ↦ ?_) fun _ ↦ ?_
    · rwa [apply_eq_of_mem (hfn hp) hpξ]
    · rwa [apply_eq_of_mem (hfn hq) hqη]
  have hpass {p : ZFSet.{u}} (hp : p ∈ P.P) (hpK : restrict p β ∈ K) :
      ∃ w ∈ P.P, restrict w β ∈ K ∧ P.Le w p ∧ ∃ ξ, ZFSet.pair β ξ ∈ w ∧
        (ZFSet.pair β ξ ∈ p ∨ β ∉ dom p ∧ ξ = ∅) := by
    by_cases hd : β ∈ dom p
    · obtain ⟨ξ, hξ⟩ := mem_dom.mp hd
      exact ⟨p, hp, hpK, P.le_refl p hp, ξ, hξ, Or.inl hξ⟩
    · obtain ⟨w, hw, hwK, hwβ, hwp, -⟩ := FSCond.exists_ext (hβ := hβ) (hα := hα) hK hp hp hpK hpK
        h0 (fun h ↦ (hd h).elim) fun h ↦ (hd h).elim
      exact ⟨w, hw, hwK, hwp, ∅, hwβ, Or.inr ⟨hd, rfl⟩⟩
  obtain ⟨E, hE, hEm⟩ := exists_rows M.carrier
  obtain ⟨p₀, hp₀, hinf⟩ := exists_forces_rows hΓ hG hE fun m hm ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨f, hf, hfT⟩ := ho m
    exact ⟨_, zfNat_mem_omega _, (hEm _ _).mpr ⟨f, hf, rfl⟩,
      (hΓx _ (zfNat_mem_omega _)).mp (zfNat_mem_natSet.mpr hfT)⟩
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ K :=
    FSCond.restrict_mem_res hG hββ hβ' hp
  have hp₀P := hG.subset hp₀
  obtain ⟨p₁, hp₁, hp₁K, hp₁₀, ξ₀, hξ₀, hξ₀'⟩ := hpass hp₀P (hres hp₀)
  have hξ₀1 := hval hp₁ hξ₀
  -- every condition below `ξ₀` allows a member of each row
  have hex (ξ : ZFSet.{u}) (hξ : ZFSet.pair ξ ξ₀ ∈ R) (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega.{u}) :
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair m j ∈ E ∧
        ZFSet.pair j η ∈ Pos := by
    obtain ⟨p, hp, hpK, hpξ, hpp₁, -⟩ := hext hp₁ hp₁ hp₁K hp₁K hξ₀ hξ₀ hξ hξ
    let D := ZFSet.sep (fun u ↦ ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧
      (∃ j ∈ ZFSet.omega.{u}, ZFSet.pair m j ∈ E ∧ ∃ q ∈ P.P, ZFSet.pair j q ∈ Γ ∧
        ZFSet.pair r q ∈ P.le) ∧
      (u ⊆ r ∧ ∀ z ∈ r, z ∈ u ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β)) (fsDomain M.carrier β)
    have hPβ : fsDomain M.carrier β ∈ M.carrier := (FSBook.before M hb hbf hβ).P_mem
    have hD : D ∈ M.carrier := by
      have hraw := PureDelta0.bex.{u} 1 ((PureDelta0.pair_mem 0 3 4).and
        ((PureDelta0.bex 5 ((PureDelta0.pair_mem 7 0 10).and (PureDelta0.bex 3
          ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.pair_mem 2 0 6))))).and
            (delta0_isRestrict 1 0 8)))
      refine sep_mem_of_definable ((hraw.toDefinable1 (M := M.carrier) [P.P, p, P.le, ZFSet.omega,
        m, Γ, β, E] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hPβ
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [P.P_mem, trans P.P_mem hp, P.le_mem, hw, trans hw hm, hΓ.mem, FSCond.stage_mem hβ',
        hE]
    obtain ⟨v, hv, hvD, -⟩ := hK.meets_denseBelow hpK hD fun v hv hvp ↦ by
      obtain ⟨hr, hrv, -, hrp⟩ := fsIter_compat_of_le_restrict hα hβ' hββ hp hv hvp
      obtain ⟨j, hj, hmj, q, hjq, s, hs, hsr, hsq⟩ := hinf m hm _ hr
        (P.le_trans hrp (P.le_trans hpp₁ hp₁₀))
      have hsv := fsIter_le_restrict hα hβ' hββ hsr
      rw [hrv] at hsv
      have hsv : (FSBook.before M hb hbf hβ).Le (restrict s β) v := hsv
      exact ⟨restrict s β, ZFSet.mem_sep.mpr ⟨hsv.mem_left, s, hs,
        P.le_trans hsr hrp, ⟨j, hj, hmj, q, (hΓ.sub j q hjq).2, hjq, hsq⟩,
          isRestrict_iff.mpr rfl⟩, hsv⟩
    obtain ⟨-, r, hr, hrp, ⟨j, hj, hmj, q, hq, hjq, hrq⟩, hvr⟩ := ZFSet.mem_sep.mp hvD
    obtain rfl := isRestrict_iff.mp hvr
    obtain ⟨η, hη, hηξ⟩ := FSCond.last_rel (hβ := hβ) hK hgood hrp hv hpξ
    exact ⟨η, hηξ, j, hj, hmj, hPosm.mpr ⟨hj, r, hr, hv, hη, q, hjq, hrq⟩⟩
  have hPosd (j ξ η : ZFSet.{u}) (hj : ZFSet.pair j ξ ∈ Pos) (hηξ : ZFSet.pair η ξ ∈ R) :
      ZFSet.pair j η ∈ Pos := by
    obtain ⟨hj, p, hp, hpK, hpξ, q, hjq, hpq⟩ := hPosm.mp hj
    obtain ⟨w, hw, hwK, hwη, hwp, -⟩ := hext hp hp hpK hpK hpξ hpξ hηξ hηξ
    exact hPosm.mpr ⟨hj, w, hw, hwK, hwη, q, hjq, P.le_trans hwp hpq⟩
  obtain ⟨H, hH, hHm⟩ := exists_test hX hO b
  obtain ⟨ξ, hξ, hc⟩ := h Pos hPos hPosd b ξ₀ fun ξ hξ m ↦ by
    obtain ⟨η, hη, j, -, hmj, hjP⟩ := hex ξ hξ _ (zfNat_mem_omega m)
    obtain ⟨f, hf, rfl⟩ := (hEm _ _).mp hmj
    exact ⟨η, hη, f, hf, hjP⟩
  rw [h1] at hξ hc
  refine ⟨ξ, hξ, fun η hη hξη ↦ ?_⟩
  by_contra! hno
  have hηM := TransitiveModel.trans hO hη
  let B := ZFSet.sep (fun j ↦ ZFSet.pair η j ∈ H) ZFSet.omega
  have hB : B ∈ M.carrier := sep_mem_of_definable (by zfdef) hw
  obtain ⟨p, hp, hpp₀, hav⟩ := SummableLaver.exists_avoid M hΓ hG hB hp₀ fun j hj hjB q hq hjq ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨f, rfl, hl⟩ := (hHm η hη n).mp (ZFSet.mem_sep.mp hjB).2
    exact hno f (zfNat_mem_natSet.mp ((hΓx _ hj).mpr ⟨q, hq, hjq⟩)) hl
  obtain ⟨w, hw', hwK, hwp, ζ, hζ, hζ'⟩ := hpass (hG.subset hp) (hres hp)
  have hζ1 := hval hw' hζ
  have hζξ : ZFSet.pair ζ ξ₀ ∈ R := by
    rcases hξ₀' with hd | ⟨-, rfl⟩
    · obtain ⟨ζ', hζw, hrel⟩ := FSCond.last_rel (hβ := hβ) hK hgood (P.le_trans hwp hpp₀) hwK hd
      rwa [(hfn hw').2 _ _ _ hζ hζw]
    · exact (fsStagePoset M hb hbf hβ' (apply_mem_codomain hbf hβ) hgood.1 hK).le_one _ hζ1
  obtain ⟨ζ', hζ', f, hfP, hl⟩ := hc η hη hξη ζ hζξ
  obtain ⟨-, p', hp', hpK', hpξ', q, hjq, hpq⟩ := hPosm.mp hfP
  obtain ⟨x, hx, -, -, hxw, hxp⟩ := hext hw' hp' hwK hpK' hζ hpξ' hζ'
    ((fsStagePoset M hb hbf hβ' (apply_mem_codomain hbf hβ) hgood.1 hK).le_refl _
      (ZFSet.pair_mem_prod.mp (hRO hζ')).1)
  exact hav _ (zfNat_mem_omega (encode f)) (ZFSet.mem_sep.mpr ⟨zfNat_mem_omega _,
    (hHm η hη _).mpr ⟨f, rfl, hl⟩⟩) q hjq ⟨x, hx, P.le_trans hxw hwp, P.le_trans hxp hpq⟩

/-- A fair sequence of the ground model remains fair at every stage of an iteration of copies of
the poset of strings, copies of posets which avoid an ideal, and posets with countable traces. -/
theorem fair_mixed {X B : ZFSet.{u}} (hX : X ∈ M.carrier) (hB : B ∈ M.carrier)
    (h0 : Fair M.carrier X (aleph1In M.carrier))
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        (∃ e ∈ (M.extend _ hK).carrier, IsRealCopy summablePoset (M.extend _ hK).carrier
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
          (aleph1In M.carrier) e) ∨
        (∃ S ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier,
          Avoid.IsCopy (Avoid.small (M.extend _ hK).carrier B S)
            (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
            (aleph1In M.carrier) e) ∨
        CountableTraces (aleph1In M.carrier)
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)))
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Fair (M.extend _ hG).carrier X (aleph1In M.carrier) := by
  choose H hH hHm using exists_test hX (aleph1In_mem (M := M.carrier))
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
    refine (fair_iff hHm).mpr fun b ↦ catches_limit M hb hbf (hH b) ((fair_iff hHm).mp h0 b) hα
      (fun β hβα hδ K hK ↦ (fair_iff hHm).mp ?_ b) hG
    have hβ := FSCond.stage_sub hα hβα
    have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    have hL := fsIter_generic_restrict hb hbf hδ hβ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK
    have hgood := (hbook β hβ).1
    refine fair_step_of_keepsFair M hb hbf hX hβ hδ hgood hK hL ?_
    have hf := ih β hβα hβ' _ hL
    have hcc := fsIter_hasCCC M hb hbf β hβ'
    have h1 : aleph1In (M.extend _ hL).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hcc hL
    have hsub : M.carrier ⊆ (M.extend _ hL).carrier := subset_genericExtension _ hL.one_mem
    have hF := apply_mem_codomain hbf hβ
    let Q := fsStagePoset M hb hbf hβ' hF hgood.1 hL
    have hO : aleph1In M.carrier ∈ (M.extend _ hL).carrier := hsub aleph1In_mem
    rcases (hbook β hβ).2 _ hL with ⟨e, he, hc⟩ | ⟨S, hS, e, he, hc⟩ | ht
    · exact keepsFair_of_isRealCopy hc hO he ZFSet.sep_subset (hsub hX) (h1.symm ▸ hf)
    · exact hc.keepsFair (hsub hB) hS hO Q.le_mem he ZFSet.sep_subset (hsub hX) (h1.symm ▸ hf)
    · exact keepsFair_of_countableTraces (Q := Q)
        ((fsIter_isCCC_iff M hb hbf hβ' hF hgood.1 hcc).mp hgood.2 _ hL) h1.symm (h1.symm ▸ ht)
          (hsub hX) (h1.symm ▸ hf)

end TopologyByExample.Forcing.SummableLaver
