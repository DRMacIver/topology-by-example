/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.Amalgamation
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.Internal.Selector

/-!
# The countable chain condition of finite support iterations

Let `T` be a ccc poset of the ground model. If at every stage the iterand has the countable chain
condition in the extension by the earlier stages and by `T`, then the product of the iteration with
`T` has the countable chain condition. If `T` has one point, this is the countable chain condition
of the iteration.

* `FSFrame.prod_ccc`: the countable chain condition of the product.
* `FSFrame.ccc`: the countable chain condition of the iteration.
* `FSFrame.stageCCC_of_sigmaCentred`: `σ`-centred iterands satisfy the hypothesis for every `T`.
* `FSFrame.cccPreorders_hasCCC`: the countable chain condition of an iteration of ccc preorders.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace FSFrame

/-- Every subset in `N` of `W` whose members have pairwise no common lower bound in `W` with respect
to `R` is countable in `N`. -/
def RelCCC (N : Set ZFSet.{u}) (W R : ZFSet.{u}) : Prop :=
  ∀ A ∈ N, A ⊆ W → (∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ ∃ z ∈ W, ZFSet.pair z x ∈ R ∧
    ZFSet.pair z y ∈ R) → IsCountableIn N A

section CTM

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- The poset before the stage `β`. -/
abbrev before {β : ZFSet.{u}} (hβ : β ∈ I.L) : ForcingPoset M.carrier :=
  I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)

/-- If the name of the iterand at `β` is good, then the iterand has the countable chain condition in
the extensions by the product of the earlier part with `T`. -/
def StageCCC (T : ForcingPoset M.carrier) {β : ZFSet.{u}} (hβ : β ∈ I.L) : Prop :=
  I.Good β (I.le book β) (apply book β) →
    ∀ (H : Set ZFSet.{u}) (hH : IsGeneric (b3ProdPoset (I.before hb hbf hβ) T) H),
      RelCCC (M.extend _ hH).carrier I.W (I.eval (apply book β)
        (genericSet (I.before hb hbf hβ) {p | ∃ t ∈ T.P, ZFSet.pair p t ∈ H}))

/-- Two conditions of a successor stage are compatible if their restrictions belong to one generic
filter in whose extension the last coordinates have a common lower bound. -/
theorem compat_of_generic {β p₁ p₂ ζ : ZFSet.{u}} (hβ : β ∈ I.L)
    (hδ : insert β β ∈ insert I.L I.L) {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.before hb hbf hβ) K)
    (hp₁ : p₁ ∈ I.conds (insert β β)) (hp₂ : p₂ ∈ I.conds (insert β β))
    (h₁ : restrict p₁ β ∈ K) (h₂ : restrict p₂ β ∈ K) (hζ : ζ ∈ I.W)
    (h : I.Good β (I.le book β) (apply book β) →
      (β ∈ dom p₁ → ∃ t ∈ apply (apply book β) (ZFSet.pair ζ (apply p₁ β)), t ∈ K) ∧
      (β ∈ dom p₂ → ∃ t ∈ apply (apply book β) (ZFSet.pair ζ (apply p₂ β)), t ∈ K)) :
    (I.poset book hb hbf (insert β β) hδ).Compat p₁ p₂ := by
  let P := I.before hb hbf hβ
  have ht {q : ZFSet.{u}} {Q : Prop} (hQ : Q → ∃ t ∈ q, t ∈ K) : ∃ t ∈ K, Q → t ∈ q := by
    by_cases h : Q
    · obtain ⟨t, ht, htK⟩ := hQ h
      exact ⟨t, htK, fun _ ↦ ht⟩
    · exact ⟨_, hK.one_mem, fun h' ↦ (h h').elim⟩
  obtain ⟨t₁, ht₁, hq₁⟩ := ht (Q := I.Good β (I.le book β) (apply book β) ∧ β ∈ dom p₁)
    fun hQ ↦ (h hQ.1).1 hQ.2
  obtain ⟨t₂, ht₂, hq₂⟩ := ht (Q := I.Good β (I.le book β) (apply book β) ∧ β ∈ dom p₂)
    fun hQ ↦ (h hQ.1).2 hQ.2
  obtain ⟨u₁, hu₁, h11, h12⟩ := hK.directed h₁ h₂
  obtain ⟨u₂, hu₂, h21, h22⟩ := hK.directed ht₁ ht₂
  obtain ⟨u, hu, hl₁, hl₂⟩ := hK.directed hu₁ hu₂
  have hname {t F ξ : ZFSet.{u}} (ht : t ∈ K) (hut : P.Le u t) (hF : t ∈ apply F (ZFSet.pair ζ ξ)) :
      FSNameMem (I.conds β) (I.le book β) F u ζ ξ := fun q hq hqu ↦
    ⟨q, hq, P.le_refl q hq, t, hF, hK.subset ht, P.le_trans hqu hut⟩
  exact I.compat_succ hb hbf hβ hδ hp₁ hp₂ (hK.subset hu) (P.le_trans hl₁ h11)
    (P.le_trans hl₁ h12) hζ fun hgood ↦
      ⟨fun hd ↦ hname ht₁ (P.le_trans hl₂ h21) (hq₁ ⟨hgood, hd⟩),
        fun hd ↦ hname ht₂ (P.le_trans hl₂ h22) (hq₂ ⟨hgood, hd⟩)⟩

/-- The successor step for the chain condition of the product. -/
theorem prod_ccc_succ (T : ForcingPoset M.carrier) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (hδ : insert β β ∈ insert I.L I.L) (hS : I.StageCCC hb hbf T hβ)
    (ih : HasCCC M.carrier (b3ProdPoset (I.before hb hbf hβ) T)) :
    HasCCC M.carrier (b3ProdPoset (I.poset book hb hbf (insert β β) hδ) T) := by
  intro A hA hanti
  by_contra hc
  have hβM : β ∈ M.carrier := trans I.L_mem hβ
  have hδM : insert β β ∈ M.carrier := insert_mem hβM hβM
  have h1 := aleph1In_mem (M := M.carrier)
  have hsubδ : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hP2 : I.conds (insert β β) ∈ M.carrier := I.conds_mem hδM
  have hPβ : I.conds β ∈ M.carrier := I.conds_mem hβM
  obtain ⟨e, he, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hc
  have hef := isFunction_of_isFunc hei.1
  have hep {c : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) : ZFSet.pair c (apply e c) ∈ e :=
    pair_apply_mem hef ((dom_eq_of_isFunc hei.1).symm ▸ hc)
  have heA {c : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) : apply e c ∈ A :=
    apply_mem_codomain hei.1 hc
  have hex (c : ZFSet.{u}) (hc : c ∈ aleph1In M.carrier) : ∃ p ∈ I.conds (insert β β), ∃ t ∈ T.P,
      apply e c = ZFSet.pair p t := ZFSet.mem_prod.mp (hanti.1 (heA hc))
  -- the restrictions of the first coordinates
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := M.carrier)
    (P := fun c y ↦ ∃ x ∈ ran e, ZFSet.pair c x ∈ e ∧ ∃ p ∈ I.conds (insert β β), ∃ t ∈ T.P,
      x = ZFSet.pair p t ∧ ∃ q ∈ I.conds β, y = ZFSet.pair q t ∧
        (q ⊆ p ∧ ∀ z ∈ p, z ∈ q ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β))
    h1 (prod_mem hPβ T.P_mem)
    (((PureDelta0.bex_ran.{u} 2 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.bex 4
      (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 8
        ((PureDelta0.isPair 0 1 5).and (delta0_isRestrict 0 2 10)))))))).toDefinable2
          (M := M.carrier) [e, I.conds (insert β β), T.P, I.conds β, β] (by
            simp [he, hP2, T.P_mem, hPβ, hβM])).of_iff fun _ _ ↦ Iff.rfl) fun c hc ↦ by
      obtain ⟨p, hp, t, ht, hx⟩ := hex c hc
      have hq := I.restrict_mem_conds hδM hβM hsubδ hp
      exact ⟨ZFSet.pair (restrict p β) t, ZFSet.pair_mem_prod.mpr ⟨hq, ht⟩, _,
        mem_ran.mpr ⟨c, hep hc⟩, hep hc, p, hp, t, ht, hx, _, hq, rfl,
        isRestrict_iff.mpr rfl⟩
  have hgr {c p t : ZFSet.{u}} (hc : c ∈ aleph1In M.carrier) (hx : apply e c = ZFSet.pair p t) :
      apply g c = ZFSet.pair (restrict p β) t := by
    obtain ⟨x, -, hcx, p', -, t', -, rfl, q, -, hy, h⟩ := hgs c hc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hef hcx).symm.trans hx)
    rw [hy, isRestrict_iff.mp h]
  obtain ⟨H, hH, B, hB, hBs, hBc, hBH⟩ :=
    exists_generic_uncountable M _ ih h1 subset_rfl
    not_isCountableIn_aleph1In hg hgf
  let N := (M.extend _ hH).carrier
  have hκ : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ ih hH
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hH.one_mem
  let K : Set ZFSet.{u} := {p | ∃ t ∈ T.P, ZFSet.pair p t ∈ H}
  have hK : IsGeneric (I.before hb hbf hβ) K := (b3ProdPoset_fst_generic hH).1
  have hbF := apply_mem_codomain hbf hβ
  -- two indices whose last coordinates have a common lower bound give a contradiction
  have key {c c' ζ : ZFSet.{u}} (hc : c ∈ B) (hc' : c' ∈ B) (hne : c ≠ c') (hζ : ζ ∈ I.W)
      (h : ∀ p t p' t', apply e c = ZFSet.pair p t → apply e c' = ZFSet.pair p' t' →
        I.Good β (I.le book β) (apply book β) →
        (β ∈ dom p → ∃ t ∈ apply (apply book β) (ZFSet.pair ζ (apply p β)), t ∈ K) ∧
        (β ∈ dom p' → ∃ t ∈ apply (apply book β) (ZFSet.pair ζ (apply p' β)), t ∈ K)) : False := by
    obtain ⟨p, hp, t, ht, hx⟩ := hex c (hBs hc)
    obtain ⟨p', hp', t', ht', hx'⟩ := hex c' (hBs hc')
    have h1 := hBH c hc
    have h2 := hBH c' hc'
    rw [hgr (hBs hc) hx] at h1
    rw [hgr (hBs hc') hx'] at h2
    refine hanti.2 _ (heA (hBs hc)) _ (heA (hBs hc')) (fun h ↦ hne ?_) ?_
    · exact hei.2 c (hBs hc) c' (hBs hc') _ (heA (hBs hc)) (hep (hBs hc)) (h ▸ hep (hBs hc'))
    · rw [hx, hx', b3ProdPoset_compat_iff hp ht hp' ht']
      refine ⟨I.compat_of_generic hb hbf hβ hδ hK hp hp' ⟨t, ht, h1⟩ ⟨t', ht', h2⟩ hζ
        (h p t p' t' hx hx'), ?_⟩
      obtain ⟨w, hw, hw1, hw2⟩ := hH.directed h1 h2
      exact ((b3ProdPoset_compat_iff (ZFSet.pair_mem_prod.mp (hH.subset h1)).1 ht
        (ZFSet.pair_mem_prod.mp (hH.subset h2)).1 ht').mp ⟨w, hH.subset hw, hw1, hw2⟩).2
  have htwo {C : ZFSet.{u}} (hC : C ∈ N) (hCc : ¬ IsCountableIn N C) :
      ∃ c ∈ C, ∃ c' ∈ C, c ≠ c' := by
    by_contra! h
    refine hCc ?_
    by_cases hC0 : ∃ c, c ∈ C
    · obtain ⟨c, hc⟩ := hC0
      have hcM := trans hC hc
      exact isCountableIn_of_subset hC (singleton_mem hcM)
        (fun x hx ↦ ZFSet.mem_singleton.mpr (h x hx c hc)) (isCountableIn_singleton hcM)
    · have : C = ∅ := ZFSet.ext fun x ↦ ⟨fun hx ↦ (hC0 ⟨x, hx⟩).elim,
        fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩
      exact this ▸ isCountableIn_of_isFiniteIn (empty_mem N) isFiniteIn_empty
  let D := ZFSet.sep (fun c ↦ ∃ x ∈ ran e, ZFSet.pair c x ∈ e ∧ ∃ p ∈ I.conds (insert β β),
    ∃ t ∈ T.P, x = ZFSet.pair p t ∧ β ∈ dom p) B
  have hD : D ∈ N := sep_mem_of_definable (((PureDelta0.bex_ran.{u} 1
    ((PureDelta0.pair_mem 1 0 2).and (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.mem_dom 7 1)))))).toDefinable1 (M := N) [e, I.conds (insert β β), T.P, β] (by
        simp [hsub he, hsub hP2, hsub T.P_mem, hsub hβM])).of_iff fun _ _ ↦ Iff.rfl) hB
  have hDm {c p t : ZFSet.{u}} (hc : c ∈ B) (hx : apply e c = ZFSet.pair p t) :
      c ∈ D ↔ β ∈ dom p := by
    constructor
    · intro h
      obtain ⟨-, x, -, hcx, p', -, t', -, rfl, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hef hcx).symm.trans hx)
      exact h
    · intro h
      obtain ⟨p', hp, t', ht, hx'⟩ := hex c (hBs hc)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hx.symm.trans hx')
      exact ZFSet.mem_sep.mpr ⟨hc, _, mem_ran.mpr ⟨c, hep (hBs hc)⟩, hep (hBs hc), p, hp, t, ht,
        hx, h⟩
  by_cases hDc : IsCountableIn N D
  · obtain ⟨c, hc, c', hc', hne⟩ := htwo (sdiff_mem hB hD) fun h ↦ hBc
      (isCountableIn_of_subset hB (union_mem hD (sdiff_mem hB hD)) (fun c hc ↦ by
        by_cases h : c ∈ D
        · exact ZFSet.mem_union.mpr (Or.inl h)
        · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hc, h⟩)))
        (isCountableIn_union hD (sdiff_mem hB hD) hDc h))
    obtain ⟨hc, h⟩ := ZFSet.mem_sdiff.mp hc
    obtain ⟨hc', h'⟩ := ZFSet.mem_sdiff.mp hc'
    exact key hc hc' hne I.zero fun p t p' t' hx hx' _ ↦
      ⟨fun hd ↦ (h ((hDm hc hx).mpr hd)).elim, fun hd ↦ (h' ((hDm hc' hx').mpr hd)).elim⟩
  by_cases hgood : I.Good β (I.le book β) (apply book β)
  swap
  · obtain ⟨c, hc, c', hc', hne⟩ := htwo hB hBc
    exact key hc hc' hne I.zero fun _ _ _ _ _ _ h ↦ (hgood h).elim
  -- the last coordinates
  let R := I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)
  have hR : RelCCC N I.W R := hS hgood H hH
  let v := ZFSet.sep (fun z ↦ ∃ c ∈ D, ∃ η ∈ I.W, z = ZFSet.pair c η ∧ ∃ x ∈ ran e,
    ZFSet.pair c x ∈ e ∧ ∃ p ∈ I.conds (insert β β), ∃ t ∈ T.P, x = ZFSet.pair p t ∧
      ZFSet.pair β η ∈ p) (ZFSet.prod D I.W)
  have hv : v ∈ N := sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.bex 3
    ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
      (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.pair_mem 11 3 1))))))))).toDefinable1 (M := N)
          [D, I.W, e, I.conds (insert β β), T.P, β] (by
            simp [hD, hsub I.W_mem, hsub he, hsub hP2, hsub T.P_mem, hsub hβM])).of_iff
              fun _ _ ↦ Iff.rfl) (prod_mem hD (hsub I.W_mem))
  have hvm {c η p t : ZFSet.{u}} (hc : c ∈ D) (hx : apply e c = ZFSet.pair p t) :
      ZFSet.pair c η ∈ v ↔ η ∈ I.W ∧ η = apply p β := by
    have hcB := ZFSet.sep_subset hc
    obtain ⟨p', hp, t', ht, hx'⟩ := hex c (hBs hcB)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hx.symm.trans hx')
    have hpf := ((I.mem_conds hδM).mp hp).2.2.1
    constructor
    · intro h
      obtain ⟨-, c', -, η', hη, he', x, -, hcx, p', -, t', -, rfl, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hef hcx).symm.trans hx)
      exact ⟨hη, (apply_eq_of_mem hpf h).symm⟩
    · rintro ⟨hη, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hη⟩, c, hc, _, hη, rfl, _,
        mem_ran.mpr ⟨c, hep (hBs hcB)⟩, hep (hBs hcB), p, hp, t, ht, hx,
        pair_apply_mem hpf ((hDm hcB hx).mp hc)⟩
  have hval {c p t : ZFSet.{u}} (hc : c ∈ D) (hx : apply e c = ZFSet.pair p t) :
      apply p β ∈ I.W := by
    have hcB := ZFSet.sep_subset hc
    obtain ⟨p', hp, t', ht, hx'⟩ := hex c (hBs hcB)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hx.symm.trans hx')
    obtain ⟨-, hps, hpf, -⟩ := (I.mem_conds hδM).mp hp
    exact (ZFSet.pair_mem_prod.mp (hps (pair_apply_mem hpf ((hDm hcB hx).mp hc)))).2
  have hno (c : ZFSet.{u}) (hc : c ∈ D) (c' : ZFSet.{u}) (hc' : c' ∈ D) (hne : c ≠ c')
      (η η' : ZFSet.{u}) (hη : ZFSet.pair c η ∈ v) (hη' : ZFSet.pair c' η' ∈ v) :
      ¬ ∃ z ∈ I.W, ZFSet.pair z η ∈ R ∧ ZFSet.pair z η' ∈ R := by
    rintro ⟨ζ, hζ, h1, h2⟩
    refine key (ZFSet.sep_subset hc) (ZFSet.sep_subset hc') hne hζ fun p t p' t' hx hx' _ ↦ ?_
    obtain ⟨-, rfl⟩ := (hvm hc hx).mp hη
    obtain ⟨-, rfl⟩ := (hvm hc' hx').mp hη'
    obtain ⟨-, -, s, hs, hsK⟩ := I.mem_eval.mp h1
    obtain ⟨-, -, s', hs', hsK'⟩ := I.mem_eval.mp h2
    exact ⟨fun _ ↦ ⟨s, hs, (mem_genericSet hK.subset).mp hsK⟩,
      fun _ ↦ ⟨s', hs', (mem_genericSet hK.subset).mp hsK'⟩⟩
  have hrefl {η : ZFSet.{u}} (hη : η ∈ I.W) : ZFSet.pair η η ∈ R :=
    (I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) hbF hgood hK).le_refl η hη
  have hvD {c η : ZFSet.{u}} (h : ZFSet.pair c η ∈ v) : c ∈ D ∧ η ∈ I.W :=
    ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h)
  have hrc : IsCountableIn N (ran v) := by
    refine hR _ (ran_mem hv) (fun η hη ↦ ?_) fun η hη η' hη' hne ↦ ?_
    · obtain ⟨c, h⟩ := mem_ran.mp hη
      exact (hvD h).2
    · obtain ⟨c, h⟩ := mem_ran.mp hη
      obtain ⟨c', h'⟩ := mem_ran.mp hη'
      refine hno c (hvD h).1 c' (hvD h').1 (fun hcc ↦ hne ?_) η η' h h'
      subst hcc
      obtain ⟨p, -, t, -, hx⟩ := hex c (hBs (ZFSet.sep_subset (hvD h).1))
      exact ((hvm (hvD h).1 hx).mp h).2.trans ((hvm (hvD h).1 hx).mp h').2.symm
  refine hDc (isCountableIn_of_hasInjectionIn hD (ran_mem hv) ⟨v, hv, ⟨fun z hz ↦ ?_,
    fun c hc ↦ ?_⟩, fun c hc c' hc' η _ h h' ↦ ?_⟩ hrc)
  · obtain ⟨c, hc, η, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hc, mem_ran.mpr ⟨c, hz⟩⟩
  · obtain ⟨p, -, t, -, hx⟩ := hex c (hBs (ZFSet.sep_subset hc))
    exact ⟨_, (hvm hc hx).mpr ⟨hval hc hx, rfl⟩, fun η h ↦ ((hvm hc hx).mp h).2⟩
  · by_contra hne
    exact hno c hc c' hc' hne η η h h' ⟨η, (hvD h).2, hrefl (hvD h).2, hrefl (hvD h).2⟩

end CTM

/-- The one element poset. -/
def pointPoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := {∅}
  le := {ZFSet.pair ∅ ∅}
  one := ∅
  P_mem := singleton_mem (empty_mem M)
  le_mem := singleton_mem (pair_mem (empty_mem M) (empty_mem M))
  one_mem := empty_mem M
  one_mem_P := ZFSet.mem_singleton.mpr rfl
  le_subset := fun z hz ↦ by
    rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩
  le_refl := fun p hp ↦ by
    rw [ZFSet.mem_singleton.mp hp]
    exact ZFSet.mem_singleton.mpr rfl
  le_trans := fun p q r h h' ↦ by
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h')
    exact ZFSet.mem_singleton.mpr rfl
  le_one := fun p hp ↦ by
    rw [ZFSet.mem_singleton.mp hp]
    exact ZFSet.mem_singleton.mpr rfl

theorem pointPoset_ccc (M : Set ZFSet.{u}) [TransitiveModel M] : HasCCC M (pointPoset M) :=
  fun _ hA h ↦ isCountableIn_of_subset hA (pointPoset M).P_mem h.1
    (isCountableIn_singleton (empty_mem M))

section CTM

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- If the iterands have the countable chain condition in the extensions by the earlier part and by
the ccc poset `T`, then the product of every stage with `T` is ccc. -/
theorem prod_ccc (T : ForcingPoset M.carrier) (hT : HasCCC M.carrier T)
    (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L)
    (hS : ∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), β ∈ α → I.StageCCC hb hbf T hβ) :
    HasCCC M.carrier (b3ProdPoset (I.poset book hb hbf α hα) T) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  have hαO : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    exacts [I.L_ord, I.L_ord.mem h]
  by_cases h0 : α = ∅
  · subst h0
    let P := I.poset book hb hbf ∅ hα
    have hP (p : ZFSet.{u}) (hp : p ∈ P.P) : p = ∅ := by
      obtain ⟨-, hs, -, -⟩ := (I.mem_conds (empty_mem M.carrier)).mp hp
      exact ZFSet.ext fun z ↦ ⟨fun hz ↦ by
        obtain ⟨γ, hγ, _, _, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
        exact (ZFSet.notMem_empty _ hγ).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    refine b3_prod_hasCCC_of_sigmaCentred P T ⟨{P.P}, singleton_mem P.P_mem,
      isCountableIn_singleton P.P_mem, fun C hC ↦ ?_,
      fun p hp ↦ ⟨P.P, ZFSet.mem_singleton.mpr rfl, hp⟩⟩ hT
    rw [ZFSet.mem_singleton.mp hC]
    exact ⟨subset_rfl, fun F _ hF _ ↦ ⟨∅, P.one_mem_P, fun p hp ↦
      (hP p (hF hp)).symm ▸ P.le_refl _ P.one_mem_P⟩⟩
  · by_cases hlim : ∀ β ∈ α, insert β β ∈ α
    · exact I.prod_ccc_limit T hb hbf hα h0 hlim fun β hβ ↦ ih β hβ _ fun γ hγ h ↦
        hS γ hγ (hαO.isTransitive _ hβ h)
    · push Not at hlim
      obtain ⟨β, hβα, hn⟩ := hlim
      have he : α = insert β β := (eq_succ_of_notMem hαO hβα hn).symm
      have hβ : β ∈ I.L := by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | h
        · exact hβα
        · exact I.L_ord.isTransitive _ h hβα
      subst he
      exact I.prod_ccc_succ hb hbf T hβ hα (hS β hβ hβα) (ih β hβα _ fun γ hγ h ↦
        hS γ hγ (hαO.isTransitive _ hβα h))

/-- If the iterands have the countable chain condition in the extensions by the earlier part, then
the iteration is ccc. -/
theorem ccc (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L)
    (hS : ∀ (β : ZFSet.{u}) (hβ : β ∈ I.L), β ∈ α →
      I.StageCCC hb hbf (pointPoset M.carrier) hβ) :
    HasCCC M.carrier (I.poset book hb hbf α hα) :=
  hasCCC_of_prod (I.prod_ccc hb hbf _ (pointPoset_ccc _) α hα hS)

/-- A σ-centred iterand has the countable chain condition in every further extension. -/
theorem stageCCC_of_sigmaCentred (T : ForcingPoset M.carrier) {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (h : ∀ (hg : I.Good β (I.le book β) (apply book β)) (K : Set ZFSet.{u})
      (hK : IsGeneric (I.before hb hbf hβ) K), IsSigmaCentredIn (M.extend _ hK).carrier
        (I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hg hK)) :
    I.StageCCC hb hbf T hβ := by
  intro hg H hH A hA hAW hanti
  let P := I.before hb hbf hβ
  let N := (M.extend _ hH).carrier
  obtain ⟨hK, he⟩ := b3ProdPoset_fst_generic hH
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hH.one_mem
  have hKN : (M.extend _ hK).carrier ⊆ N := genericExtension_subset_of_mem P hK.subset hsub (by
    rw [he]
    exact dom_mem (genericSet_mem_genericExtension _ hH.toIsFilter))
  obtain ⟨S, hS, hSc, hcen, hcov⟩ := h hg _ hK
  have hSN := hKN hS
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (P := fun x C ↦ x ∈ C) hA hSN
    ((PureDelta0.mem.{u} 0 1).toDefinable2 (M := N) [] (by simp) |>.of_iff fun _ _ ↦ Iff.rfl)
    fun x hx ↦ hcov x (hAW hx)
  refine isCountableIn_of_hasInjectionIn hA hSN ⟨f, hf, hff, fun x hx y hy C hC h1 h2 ↦ ?_⟩
    (let ⟨i, hi, hin⟩ := hSc; ⟨i, hKN hi, hin⟩)
  by_contra hne
  have hfn := isFunction_of_isFunc hff
  have hxC : x ∈ C := apply_eq_of_mem hfn h1 ▸ hfs x hx
  have hyC : y ∈ C := apply_eq_of_mem hfn h2 ▸ hfs y hy
  have hWM := subset_genericExtension P hK.one_mem I.W_mem
  have hxM := (M.extend P hK).model.trans hWM (hAW hx)
  have hyM := (M.extend P hK).model.trans hWM (hAW hy)
  obtain ⟨z, hz, hle⟩ := (hcen C hC).2 {x, y} (upair_mem hxM hyM)
    (fun w hw ↦ (ZFSet.mem_pair.mp hw).elim (· ▸ hxC) (· ▸ hyC))
    (isFiniteIn_insert hxM (singleton_mem hyM) (by
      rw [← insert_empty_eq]
      exact isFiniteIn_insert hyM (empty_mem _) isFiniteIn_empty))
  exact hanti x hx y hy hne ⟨z, hz, hle x (ZFSet.mem_pair.mpr (Or.inl rfl)),
    hle y (ZFSet.mem_pair.mpr (Or.inr rfl))⟩

end CTM

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

/-- An iterand that is ccc in the extension by the earlier stages satisfies the condition of
`FSFrame.ccc`. -/
theorem stageCCC_pointPoset {β : ZFSet.{u}} (hβ : β ∈ I.L)
    (h : ∀ (hg : I.Good β (I.le book β) (apply book β)) (K : Set ZFSet.{u})
      (hK : IsGeneric (I.before hb hbf hβ) K), HasCCC (M.extend _ hK).carrier
        (I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hg hK)) :
    I.StageCCC hb hbf (pointPoset M.carrier) hβ := by
  intro hg H hH A hA hAW hanti
  let P := I.before hb hbf hβ
  obtain ⟨hK, -⟩ := b3ProdPoset_fst_generic hH
  let K : Set ZFSet.{u} := {p | ∃ t ∈ (pointPoset M.carrier).P, ZFSet.pair p t ∈ H}
  have hMK : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension _ hK.one_mem
  have he : genericSet (b3ProdPoset P (pointPoset M.carrier)) H =
      ZFSet.prod (genericSet P K) {∅} := by
    ext z
    rw [mem_genericSet hH.subset, ZFSet.mem_prod]
    constructor
    · intro hz
      obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hz)
      exact ⟨p, (mem_genericSet hK.subset).mpr ⟨t, ht, hz⟩, t, ht, rfl⟩
    · rintro ⟨p, hp, t, ht, rfl⟩
      obtain ⟨t', ht', h⟩ := (mem_genericSet hK.subset).mp hp
      rwa [ZFSet.mem_singleton.mp ht, ← ZFSet.mem_singleton.mp ht']
  have hs : (M.extend _ hH).carrier ⊆ (M.extend P hK).carrier :=
    genericExtension_subset_of_mem _ hH.subset hMK (he ▸ prod_mem
      (genericSet_mem_genericExtension P hK.toIsFilter) (singleton_mem (empty_mem _)))
  have hs' : (M.extend P hK).carrier ⊆ (M.extend _ hH).carrier :=
    genericExtension_subset_of_mem P hK.subset (subset_genericExtension _ hH.one_mem) (by
      rw [(b3ProdPoset_fst_generic hH).2]
      exact dom_mem (genericSet_mem_genericExtension _ hH.toIsFilter))
  obtain ⟨f, hf, hfi⟩ := h hg K hK A (hs hA) ⟨hAW, fun x hx y hy hne ⟨z, hz, h1, h2⟩ ↦
    hanti x hx y hy hne ⟨z, hz, h1, h2⟩⟩
  exact ⟨f, hs' hf, hfi⟩

/-- A name is used if and only if its values in the extensions by the stage are preorders with the
countable chain condition. -/
theorem cccPreorders_good_iff {L : ZFSet.{u}} (hL : L ∈ M.carrier) (ho : ZFSet.IsOrdinal L)
    (hbf : ZFSet.IsFunc L (cccPreorders hL ho).names book) {α F : ZFSet.{u}}
    (hα : α ∈ insert L L)
    (hP : HasCCC M.carrier ((cccPreorders hL ho).poset book hb hbf α hα))
    (hF : F ∈ (cccPreorders hL ho).names) :
    (cccPreorders hL ho).Good α ((cccPreorders hL ho).le book α) F ↔
      ∃ h : NamesPreorder (aleph1In M.carrier) ((cccPreorders hL ho).conds α)
        ((cccPreorders hL ho).le book α) ∅ F,
        ∀ (K : Set ZFSet.{u}) (hK : IsGeneric ((cccPreorders hL ho).poset book hb hbf α hα) K),
          HasCCC (M.extend _ hK).carrier
            (namedPoset (P := (cccPreorders hL ho).poset book hb hbf α hα) aleph1In_mem
              (cccPreorders hL ho).zero (trans (cccPreorders hL ho).names_mem hF) h hK) := by
  let I : FSFrame M.carrier := cccPreorders hL ho
  have hC := cntSubsetsIn_mem (I.conds_mem hL)
  have key (h) := namesCCC_iff (h0 := I.zero) hP (trans I.names_mem hF) (funsIn_mem aleph1In_mem hC)
    (fun g hg hgf ↦ ?_) h
  · exact ⟨fun h ↦ ⟨h.1, (key h.1).mp h.2⟩, fun ⟨h1, h2⟩ ↦ ⟨h1, (key h1).mpr h2⟩⟩
  refine (mem_funsIn aleph1In_mem hC).mpr ⟨hg, fun z hz ↦ ?_, hgf.2⟩
  obtain ⟨ξ, hξ, S, hS, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
  obtain ⟨hSM, hSa⟩ := (mem_antichainsIn _).mp hS
  exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn (I.conds_mem hL)).mpr ⟨hSM, fun p hp ↦
    I.conds_mono (I.stage_mem hα) hL (I.stage_subset hα) (hSa.1 hp), hP S hSM hSa⟩⟩

/-- An iteration of names for preorders on `ω₁` with the countable chain condition is ccc. -/
theorem cccPreorders_hasCCC {L : ZFSet.{u}} (hL : L ∈ M.carrier) (ho : ZFSet.IsOrdinal L)
    (hbf : ZFSet.IsFunc L (cccPreorders hL ho).names book) (α : ZFSet.{u})
    (hα : α ∈ insert L L) : HasCCC M.carrier ((cccPreorders hL ho).poset book hb hbf α hα) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  refine ccc _ hb hbf α hα fun β hβ hβα ↦ stageCCC_pointPoset _ hb hbf hβ fun hg K hK ↦ ?_
  obtain ⟨_, h⟩ := (cccPreorders_good_iff hb hL ho hbf _ (ih β hβα _)
    (apply_mem_codomain hbf hβ)).mp hg
  exact h K hK

end FSFrame

end TopologyByExample.Forcing
