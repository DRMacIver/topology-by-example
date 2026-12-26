/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Bounding
import all TopologyByExample.Forcing.CanjarIteration.Bounding
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.HechlerIteration.Reals

/-!
# Iterations of orders which keep an unbounded family

A ccc preorder on `ω₁` keeps a family `B` of length `ω₁` if some member of `B` is hit infinitely
often by each name for a function, whatever the condition. An increasing unbounded family of the
ground model remains unbounded in every finite support iteration of such preorders.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel Codes

/-- The relation `R` is a preorder on `O` with largest element `∅`, without antichains cofinal in
`O`, which keeps the family `B`. Here `W` is the set of natural numbers. -/
structure KeepingOrder (N : Set ZFSet.{u}) (O W B R : ZFSet.{u}) : Prop where
  /-- The relation is reflexive. -/
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  /-- The first condition is the largest. -/
  top : ∀ ξ ∈ O, ∀ z ∈ O, z = ∅ → ZFSet.pair ξ z ∈ R
  /-- The relation is transitive. -/
  trans : ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
    ZFSet.pair ξ ζ ∈ R
  /-- A cofinal set has two compatible members. -/
  chain : ∀ A ∈ N, (∀ γ ∈ O, ∃ ξ ∈ O, ξ ∈ A ∧ γ ∈ ξ) → ∃ ξ ∈ O, ∃ η ∈ O, ξ ∈ A ∧ η ∈ A ∧ ξ ∈ η ∧
    ∃ ζ ∈ O, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R
  /-- The family of functions stays unbounded. -/
  keep : ∀ D ∈ N, (∀ ξ ∈ O, ∀ n ∈ W, ∃ η ∈ O, ZFSet.pair η ξ ∈ R ∧ ∃ v ∈ W,
      ZFSet.pair η (ZFSet.pair n v) ∈ D) →
    ∃ ρ ∈ O, ∀ ξ ∈ O, ∀ m ∈ W, ∃ n ∈ W, m ⊆ n ∧ ∃ η ∈ O, ∃ v ∈ W,
      ZFSet.pair η (ZFSet.pair n v) ∈ D ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ B ∧
        ∃ ζ ∈ O, ZFSet.pair ζ η ∈ R ∧ ZFSet.pair ζ ξ ∈ R

/-- The property passes to smaller models. -/
theorem KeepingOrder.anti {N N' : Set ZFSet.{u}} {O W B R : ZFSet.{u}} (hN : N ⊆ N')
    (h : KeepingOrder N' O W B R) : KeepingOrder N O W B R :=
  ⟨h.refl, h.top, h.trans, fun A hA ↦ h.chain A (hN hA), fun D hD ↦ h.keep D (hN hD)⟩

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- A name which gives keeping orders is an admissible iterand. -/
theorem stageGood_of_keepingOrder {α F B : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier)
    (h : ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
      KeepingOrder (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega B
        (fsEvalRel M.carrier F (genericSet (FSBook.before M hb hbf hα) K))) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hccc := fsIter_hasCCC M hb hbf α hα'
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    have hc := h K hK
    refine ⟨fun ξ hξ ↦ hc.refl ξ hξ, fun ξ hξ ↦ hc.top ξ hξ ∅ h0 rfl, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hc.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  refine ⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre hccc).mpr fun K hK A hA hAa ↦ ?_⟩
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hK
  have hAO : A ⊆ aleph1In (M.extend _ hK).carrier := h1.symm ▸ hAa.1
  by_contra hc
  obtain ⟨ξ, hξ, η, hη, hξA, hηA, hlt, ζ, hζ, h2, h3⟩ := (h K hK).chain A hA fun γ hγ ↦ by
    by_contra hno
    push Not at hno
    have hδ : insert γ γ ∈ aleph1In (M.extend _ hK).carrier :=
      isLimitOrdinal_aleph1In.2.2 γ (h1.symm ▸ hγ)
    refine hc (isCountableIn_of_subset hA (TransitiveModel.trans aleph1In_mem hδ) (fun ξ hξ ↦ ?_)
      (isCountableIn_of_mem_aleph1In hδ))
    have hξO := hAa.1 hξ
    rcases (isOrdinal_aleph1In.mem hξO).mem_trichotomous (isOrdinal_aleph1In.mem hγ) with h | h | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact h ▸ ZFSet.mem_insert _ _
    · exact (hno ξ hξO hξ h).elim
  exact hAa.2 ξ hξA η hηA (fun he ↦ ZFSet.mem_irrefl ξ (by rwa [← he] at hlt))
    ⟨ζ, hζ, h2, h3⟩

/-- One step of the iteration keeps the family unbounded. -/
private theorem keepingStep {B β : ZFSet.{u}} (hB : B ∈ M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (hα : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf _ hα) G)
    (hK : IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β))
    (h : KeepingOrder (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega B
      (fsEvalRel M.carrier (apply book β)
        (genericSet (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β)))) :
    Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) B := by
  intro D₀ hD₀ htot
  obtain ⟨Γ, hΓ, hΓD, -⟩ := exists_code M hb hbf hα hG hD₀
  let P := fsIterPoset M.carrier book hb hbf (insert β β) hα
  let K := FSCond.res M.carrier G β
  let N := (M.extend _ hK).carrier
  let R := fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hKs : genericSet (FSBook.before M hb hbf hβ) K ∈ N :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hββ : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have hαM := FSCond.stage_mem hα
  have hβM := FSCond.stage_mem hβ'
  have hfn {p : ZFSet.{u}} (hp : p ∈ P.P) := ((mem_fsDomain hαM).mp hp).2.2.1
  have hval {p ξ : ZFSet.{u}} (hp : p ∈ P.P) (h : ZFSet.pair β ξ ∈ p) : ξ ∈ aleph1In M.carrier :=
    (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hp).2.1 h)).2
  have hRO : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := ZFSet.sep_subset
  have hR : R ∈ N := fsEvalRel_mem_ext hsub (apply_mem_codomain hbf hβ) hKs
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hΓM := hΓ.mem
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
  obtain ⟨p₀, hp₀, htotal⟩ := hΓ.exists_forces_total hG fun n hn ↦
    let ⟨v, hv, h⟩ := htot n hn
    ⟨v, hv, (hΓD n hn v hv).mp h⟩
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ K :=
    FSCond.restrict_mem_res hG hββ hβ' hp
  have hp₀P := hG.subset hp₀
  obtain ⟨p₁, hp₁, hp₁K, hp₁₀, ξ₀, hξ₀, hξ₀'⟩ := hpass hp₀P (hres hp₀)
  have hξ₀1 := hval hp₁ hξ₀
  -- the values allowed by the conditions of the last iterand, and everything away from `ξ₀`
  let D := ZFSet.sep (fun x ↦ ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega.{u},
    ∃ v ∈ ZFSet.omega.{u}, x = ZFSet.pair ξ (ZFSet.pair n v) ∧
      ((∃ p ∈ P.P, restrict p β ∈ genericSet (FSBook.before M hb hbf hβ) K ∧ ZFSet.pair β ξ ∈ p ∧
        ∃ q ∈ P.P, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ ZFSet.pair p q ∈ P.le) ∨
      ¬ ∃ ζ ∈ aleph1In M.carrier, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ ξ₀ ∈ R))
    (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hD : D ∈ N := values_mem (hsub hO) (hsub P.P_mem) (hsub P.le_mem) hKs (hsub hβM)
    (hsub hΓM) (hsub (trans hO hξ₀1)) hR
  have hDm {ξ n v : ZFSet.{u}} : ZFSet.pair ξ (ZFSet.pair n v) ∈ D ↔ ξ ∈ aleph1In M.carrier ∧
      n ∈ ZFSet.omega.{u} ∧ v ∈ ZFSet.omega.{u} ∧
      ((∃ p ∈ P.P, restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧
        ∃ q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ P.Le p q) ∨
      ¬ ∃ ζ ∈ aleph1In M.carrier, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ ξ₀ ∈ R) := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, ξ', hξ, n', hn, v', hv, he, h⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
      subst h1 h2 h3
      refine ⟨hξ, hn, hv, h.imp_left ?_⟩
      rintro ⟨p, hp, hr, hpξ, q, -, hq⟩
      exact ⟨p, hp, (mem_genericSet hK.subset).mp hr, hpξ, q, hq⟩
    · rintro ⟨hξ, hn, hv, h⟩
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩⟩, ξ, hξ, n, hn, v, hv,
        rfl, h.imp_left ?_⟩
      rintro ⟨p, hp, hr, hpξ, q, hq, hpq⟩
      exact ⟨p, hp, (mem_genericSet hK.subset).mpr hr, hpξ, q, (hΓ.sub n v q hq).2.2, hq, hpq⟩
  -- every condition below `ξ₀` allows a value
  have hex (ξ : ZFSet.{u}) (hξ : ZFSet.pair ξ ξ₀ ∈ R) (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega.{u}) :
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair η (ZFSet.pair n v) ∈ D := by
    obtain ⟨p, hp, hpK, hpξ, hpp₁, -⟩ := hext hp₁ hp₁ hp₁K hp₁K hξ₀ hξ₀ hξ hξ
    let E := ZFSet.sep (fun u ↦ ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧
      (∃ v ∈ ZFSet.omega.{u}, ∃ q ∈ P.P, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧
        ZFSet.pair r q ∈ P.le) ∧ u = restrict r β) (fsDomain M.carrier β)
    have hE : E ∈ M.carrier := by
      have hPM := P.P_mem
      have hlM := P.le_mem
      have hpM := trans hPM hp
      have hnM := trans hw hn
      refine sep_mem' (FSBook.before M hb hbf hβ).P_mem ?_
      definable_terms
    obtain ⟨v, hv, hvE, -⟩ := hK.meets_denseBelow hpK hE fun v hv hvp ↦ by
      obtain ⟨hr, hrv, -, hrp⟩ := fsIter_compat_of_le_restrict hα hβ' hββ hp hv hvp
      obtain ⟨j, hj, q, hjq, s, hs, hsr, hsq⟩ := htotal n hn _ hr
        (P.le_trans hrp (P.le_trans hpp₁ hp₁₀))
      have hsv := fsIter_le_restrict hα hβ' hββ hsr
      rw [hrv] at hsv
      have hsv : (FSBook.before M hb hbf hβ).Le (restrict s β) v := hsv
      exact ⟨restrict s β, ZFSet.mem_sep.mpr ⟨hsv.mem_left, s, hs,
        P.le_trans hsr hrp, ⟨j, hj, q, (hΓ.sub n j q hjq).2.2, hjq, hsq⟩, rfl⟩, hsv⟩
    obtain ⟨-, r, hr, hrp, ⟨j, hj, q, hq, hjq, hrq⟩, rfl⟩ := ZFSet.mem_sep.mp hvE
    obtain ⟨η, hη, hηξ⟩ := FSCond.last_rel (hβ := hβ) hK hgood hrp hv hpξ
    exact ⟨η, hηξ, j, hj, hDm.mpr ⟨hval hr hη, hn, hj, .inl ⟨r, hr, hv, hη, q, hjq, hrq⟩⟩⟩
  obtain ⟨ρ, hρ, hkeep⟩ := h.keep D hD fun ξ hξ n hn ↦ by
    by_cases hc : ∃ ζ ∈ aleph1In M.carrier, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ ξ₀ ∈ R
    · obtain ⟨ζ, hζ, h1, h2⟩ := hc
      obtain ⟨η, hη, v, hv, h3⟩ := hex ζ h2 n hn
      have hη1 := (hDm.mp h3).1
      exact ⟨η, hη1, h.trans η hη1 ζ hζ ξ hξ hη h1, v, hv, h3⟩
    · exact ⟨ξ, hξ, h.refl ξ hξ, ∅, ZFSet.omega_zero,
        hDm.mpr ⟨hξ, hn, ZFSet.omega_zero, .inr hc⟩⟩
  refine ⟨ρ, hρ, fun m hm ↦ ?_⟩
  by_contra hno
  obtain ⟨Z, hZ, hZm⟩ := tail_mem hB (trans hO hρ) hm
  obtain ⟨p, hp, hpp₀, hav⟩ := hΓ.exists_avoid hG hZ hp₀ fun n v hnv q hq hjq ↦ by
    obtain ⟨hn, hv, hmn, h⟩ := (hZm n v).mp hnv
    exact hno ⟨n, hn, hmn, v, hv, (hΓD n hn v hv).mpr ⟨q, hq, hjq⟩, h⟩
  obtain ⟨w, hw, hwK, hwp, ζ, hζ, hζ'⟩ := hpass (hG.subset hp) (hres hp)
  have hζ1 := hval hw hζ
  have hζξ : ZFSet.pair ζ ξ₀ ∈ R := by
    rcases hξ₀' with hd | ⟨-, rfl⟩
    · obtain ⟨ζ', hζw, hrel⟩ := FSCond.last_rel (hβ := hβ) hK hgood (P.le_trans hwp hpp₀) hwK hd
      rwa [(hfn hw).2 _ _ _ hζ hζw]
    · exact h.top ζ hζ1 ∅ h0 rfl
  obtain ⟨n, hn, hmn, η, hη, v, hv, hηD, hBρ, θ, hθ, hθη, hθζ⟩ := hkeep ζ hζ1 m hm
  rcases (hDm.mp hηD).2.2.2 with ⟨r, hr, hrK, hrη, q, hjq, hrq⟩ | hc
  · obtain ⟨s, hs, -, -, hsw, hsr⟩ := hext hw hr hwK hrK hζ hrη hθζ hθη
    exact hav n v ((hZm n v).mpr ⟨hn, hv, hmn, hBρ⟩) q hjq
      ⟨s, hs, P.le_trans hsw hwp, P.le_trans hsr hrq⟩
  · exact hc ⟨θ, hθ, hθη, h.trans θ hθ ζ hζ1 ξ₀ hξ₀1 hθζ hζξ⟩

/-- An increasing unbounded family of the ground model remains unbounded at every stage of an
iteration whose iterands keep the family as long as it is unbounded. -/
theorem unbounded_of_keepingOrder {B : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hinc : Increasing (aleph1In M.carrier) B)
    (h0 : Unbounded M.carrier (aleph1In M.carrier) B)
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
      Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) B →
        KeepingOrder (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega B
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)))
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) B := by
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
    refine limit M hb hbf hB hinc h0 hα (fun β hβα hδ K hK ↦ ?_) hG
    have hβ := FSCond.stage_sub hα hβα
    have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    have hL := fsIter_generic_restrict hb hbf hδ hβ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK
    have hs (K) (hK : IsGeneric (FSBook.before M hb hbf hβ) K) :=
      hbook β hβ K hK (ih β hβα hβ' K hK)
    exact keepingStep M hb hbf hB hβ hδ
      (stageGood_of_keepingOrder M hb hbf hβ (apply_mem_codomain hbf hβ) hs) hK hL (hs _ hL)

end TopologyByExample.Forcing.CanjarIteration
