/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Step
public import TopologyByExample.Forcing.HechlerSouslin.Preserve
import all TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Eventually splitting sequences in the mixed iteration

An eventually splitting sequence of the ground model survives a finite support iteration whose
iterands are copies of Hechler forcing, copies of posets which avoid an ideal, and ccc posets with
countable traces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Avoid

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- A stage keeps an eventually splitting sequence if each name for an infinite set of natural
numbers in its iterand has countably many test sets in the previous model. Here `Neg` and `Pos`
relate a number to the conditions that exclude it and that include it. -/
theorem step_of_test_sets {A β : ZFSet.{u}} (hA : A ∈ M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (hα : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf _ hα) G)
    (hK : IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β))
    {R : ZFSet.{u}} (hR : R = fsEvalRel M.carrier (apply book β)
      (genericSet (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β)))
    (hrefl : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R)
    (hzero : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ R)
    (htests : ∀ Neg ∈ (M.extend _ hK).carrier, ∀ Pos : ZFSet.{u},
      (∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg) →
      (∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos) →
      (∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) →
      ∀ ξ₀, (∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
        ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) →
      ∃ V ∈ (M.extend _ hK).carrier, ∃ W ∈ (M.extend _ hK).carrier, ∀ a : ZFSet.{u},
        Hechler.Meets V FS a → Hechler.Meets W FS a → ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R →
          ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∉ Neg)
    (h : EventuallySplits (M.extend _ hK).carrier A (aleph1In M.carrier)) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  subst hR
  intro x hx ho
  obtain ⟨Γ, hΓ, hΓx, -⟩ := exists_code M hb hbf hα hG hx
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
  -- the two relations between numbers and conditions of the last iterand
  let Neg := ZFSet.sep (fun x ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M.carrier,
    x = ZFSet.pair j ξ ∧ ∃ p ∈ P.P, (∃ r ∈ genericSet (FSBook.before M hb hbf hβ) K,
      r ⊆ p ∧ ∀ z ∈ p, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β) ∧ ZFSet.pair β ξ ∈ p ∧
      ∀ q ∈ P.P, ZFSet.pair j q ∈ Γ → ¬ ∃ s ∈ P.P, ZFSet.pair s p ∈ P.le ∧ ZFSet.pair s q ∈ P.le)
    (ZFSet.prod ZFSet.omega (aleph1In M.carrier))
  let Pos := ZFSet.sep (fun x ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M.carrier,
    x = ZFSet.pair j ξ ∧ ∃ p ∈ P.P, restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧
      ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Le p q) (ZFSet.prod ZFSet.omega (aleph1In M.carrier))
  have hNeg : Neg ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 ((PureDelta0.bex 7 (delta0_isRestrict 0 1 9)).and
        ((PureDelta0.pair_mem 8 1 0).and (PureDelta0.ball 6 ((PureDelta0.pair_mem 3 0 10).imp
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 2 12).and
            (PureDelta0.pair_mem 0 1 12))).not)))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [ZFSet.omega, aleph1In M.carrier,
      P.P, genericSet (FSBook.before M hb hbf hβ) K, β, Γ, P.le] fun z hz ↦ ?_).of_iff
        fun _ _ ↦ Iff.rfl) (prod_mem (hsub hw) (hsub hO))
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [hsub hw, hsub hO, hsub P.P_mem, hKs, hsub (FSCond.stage_mem hβ'), hsub hΓ.mem,
      hsub P.le_mem]
  have hNegm {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Neg ↔ j ∈ ZFSet.omega.{u} ∧ ∃ p ∈ P.P,
      restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧ ∀ q, ZFSet.pair j q ∈ Γ → ¬ P.Compat p q := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, j', hj, ξ', -, hp, p, hpP, ⟨r, hr, hrp⟩, hξ, hq⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain rfl := isRestrict_iff.mp hrp
      exact ⟨hj, p, hpP, (mem_genericSet hK.subset).mp hr, hξ,
        fun q hjq ↦ hq q (hΓ.sub j q hjq).2 hjq⟩
    · rintro ⟨hj, p, hpP, hr, hξ, hq⟩
      have hξ1 := hval hpP hξ
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hξ1⟩, j, hj, ξ, hξ1, rfl, p, hpP,
        ⟨_, (mem_genericSet hK.subset).mpr hr, isRestrict_iff.mpr rfl⟩, hξ, fun q _ ↦ hq q⟩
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
  obtain ⟨p₀, hp₀, hinf⟩ := hΓ.exists_forces_often hG (ho.mono fun j hj hjx ↦ (hΓx j hj).mp hjx)
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ K :=
    FSCond.restrict_mem_res hG hββ hβ' hp
  have hp₀P := hG.subset hp₀
  obtain ⟨p₁, hp₁, hp₁K, hp₁₀, ξ₀, hξ₀, hξ₀'⟩ := hpass hp₀P (hres hp₀)
  have hξ₀1 := hval hp₁ hξ₀
  -- every condition below `ξ₀` allows arbitrarily large members
  have hex (ξ : ZFSet.{u}) (hξ : ZFSet.pair ξ ξ₀ ∈ R) (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega.{u}) :
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos := by
    obtain ⟨p, hp, hpK, hpξ, hpp₁, -⟩ := hext hp₁ hp₁ hp₁K hp₁K hξ₀ hξ₀ hξ hξ
    let D := ZFSet.sep (fun u ↦ ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧
      (∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ∃ q ∈ P.P, ZFSet.pair j q ∈ Γ ∧ ZFSet.pair r q ∈ P.le) ∧
      (u ⊆ r ∧ ∀ z ∈ r, z ∈ u ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β)) (fsDomain M.carrier β)
    have hPβ : fsDomain M.carrier β ∈ M.carrier := (FSBook.before M hb hbf hβ).P_mem
    have hD : D ∈ M.carrier := by
      have hraw := PureDelta0.bex.{u} 1 ((PureDelta0.pair_mem 0 3 4).and
        ((PureDelta0.bex 5 ((PureDelta0.mem 7 0).and (PureDelta0.bex 3
          ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.pair_mem 2 0 6))))).and
            (delta0_isRestrict 1 0 8)))
      refine sep_mem_of_definable ((hraw.toDefinable1 (M := M.carrier) [P.P, p, P.le, ZFSet.omega,
        m, Γ, β] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hPβ
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [P.P_mem, trans P.P_mem hp, P.le_mem, hw, trans hw hm, hΓ.mem, FSCond.stage_mem hβ']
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
  obtain ⟨V, hV, W, hW, htest⟩ := htests Neg hNeg Pos
    (fun j ξ η hξ hηξ ↦ by
      obtain ⟨hj, p, hp, hpK, hpξ, hq⟩ := hNegm.mp hξ
      obtain ⟨w, hw, hwK, hwη, hwp, -⟩ := hext hp hp hpK hpK hpξ hpξ hηξ hηξ
      exact hNegm.mpr ⟨hj, w, hw, hwK, hwη, fun q hjq ⟨s, hs, hsw, hsq⟩ ↦
        hq q hjq ⟨s, hs, P.le_trans hsw hwp, hsq⟩⟩)
    (fun j ξ η hξ hηξ ↦ by
      obtain ⟨hj, p, hp, hpK, hpξ, q, hjq, hpq⟩ := hPosm.mp hξ
      obtain ⟨w, hw, hwK, hwη, hwp, -⟩ := hext hp hp hpK hpK hpξ hpξ hηξ hηξ
      exact hPosm.mpr ⟨hj, w, hw, hwK, hwη, q, hjq, P.le_trans hwp hpq⟩)
    (fun j ξ hξ hξ' ↦ by
      obtain ⟨hj, p, hp, hpK, hpξ, hq⟩ := hNegm.mp hξ
      obtain ⟨-, p', hp', hpK', hpξ', q, hjq, hpq⟩ := hPosm.mp hξ'
      have hr := hrefl _ (hval hp hpξ)
      obtain ⟨w, hw, -, -, hwp, hwp'⟩ := hext hp hp' hpK hpK' hpξ hpξ' hr hr
      exact hq q hjq ⟨w, hw, hwp, P.le_trans hwp' hpq⟩) ξ₀ hex
  have h' : EventuallySplits N A (aleph1In N) := h1.symm ▸ h
  obtain ⟨ξ₁, hξ₁, hc₁⟩ := h'.sections (hsub hA) FS_mem isCountableIn_finSeqs_omega hV
  obtain ⟨ξ₂, hξ₂, hc₂⟩ := h'.sections (hsub hA) FS_mem isCountableIn_finSeqs_omega hW
  rw [h1] at hξ₁ hc₁ hξ₂ hc₂
  obtain ⟨ξ, hξ, hs₁, hs₂⟩ := exists_upper_index M hξ₁ hξ₂
  refine ⟨ξ, hξ, fun η hη hξη ↦ (cuts_of_sides M (P := fun j ↦ ∃ q ∈ G, ZFSet.pair j q ∈ Γ) hA
    (trans hO hη) fun B hB hBs ↦ ?_).congr fun j hj ↦ (hΓx j hj).symm⟩
  intro m hm
  by_contra hno
  obtain ⟨p, hp, hpp₀, hav⟩ := hΓ.exists_avoid hG hB hm hp₀ fun j hj hmj hjB q hq hjq ↦
    hno ⟨j, hj, hmj, hjB, q, hq, hjq⟩
  obtain ⟨w, hw, hwK, hwp, ζ, hζ, hζ'⟩ := hpass (hG.subset hp) (hres hp)
  have hζ1 := hval hw hζ
  have hζξ : ZFSet.pair ζ ξ₀ ∈ R := by
    rcases hξ₀' with hd | ⟨-, rfl⟩
    · obtain ⟨ζ', hζw, hrel⟩ := FSCond.last_rel (hβ := hβ) hK hgood (P.le_trans hwp hpp₀) hwK hd
      rwa [(hfn hw).2 _ _ _ hζ hζw]
    · exact hzero _ hζ1
  obtain ⟨j, hjB, hmj, hjn⟩ := htest (B ∩ ZFSet.omega)
    (fun i hi ho ↦ ((hc₁ η hη (hs₁ hη hξη) i hi ho).side hBs).mono fun j hj h ↦
      ⟨ZFSet.mem_inter.mpr ⟨h.1, hj⟩, h.2⟩)
    (fun i hi ho ↦ ((hc₂ η hη (hs₂ hη hξη) i hi ho).side hBs).mono fun j hj h ↦
      ⟨ZFSet.mem_inter.mpr ⟨h.1, hj⟩, h.2⟩) ζ hζξ m hm
  obtain ⟨hjB, hj⟩ := ZFSet.mem_inter.mp hjB
  exact hjn (hNegm.mpr ⟨hj, w, hw, hwK, hζ, fun q hjq ⟨s, hs, hsw, hsq⟩ ↦
    hav j hj hmj hjB q hjq ⟨s, hs, P.le_trans hsw hwp, hsq⟩⟩)

/-- An eventually splitting sequence of the ground model remains eventually splitting at every
stage of a finite support iteration of copies of Hechler forcing, posets which avoid an ideal, and
ccc posets with countable traces. -/
theorem eventuallySplits_mixed {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : EventuallySplits M.carrier A (aleph1In M.carrier))
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        CountableTraces (aleph1In M.carrier)
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)) ∨
        (∃ e ∈ (M.extend _ hK).carrier, Hechler.IsCopy (M.extend _ hK).carrier
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
          (aleph1In M.carrier) e) ∨
        ∃ X ∈ (M.extend _ hK).carrier, ∃ S ∈ (M.extend _ hK).carrier,
          ∃ e ∈ (M.extend _ hK).carrier, IsCopy (small (M.extend _ hK).carrier X S)
            (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
            (aleph1In M.carrier) e)
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
    refine limit M hb hbf hA h0 hα (fun β hβα hδ K hK ↦ ?_) hG
    have hβ := FSCond.stage_sub hα hβα
    have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    have hL := fsIter_generic_restrict hb hbf hδ hβ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK
    rcases (hbook β hβ).2 _ hL with ht | ⟨e, he, hc⟩ | ⟨X, hX, S, hS, e, he, hc⟩
    · exact eventuallySplits_of_countableTraces M (B := ⟨book, hb, hbf⟩) hA hβ (hbook β hβ).1 hK hL
        ht (ih β hβα hβ' _ hL)
    · exact step M hb hbf hA hβ hδ (hbook β hβ).1 hK hL he hc (ih β hβα hβ' _ hL)
    · exact step_of_test_sets M hb hbf hA hβ hδ (hbook β hβ).1 hK hL rfl (fun _ ↦ hc.refl)
        (fun _ ↦ hc.le_zero) (fun _ hn _ hnm hpm hnp _ hex ↦ exists_test_sets hc hX hS
          (subset_genericExtension _ hL.one_mem aleph1In_mem) he hn hnm hpm hnp ZFSet.sep_subset
            hex)
        (ih β hβα hβ' _ hL)

end Avoid

end TopologyByExample.Forcing
