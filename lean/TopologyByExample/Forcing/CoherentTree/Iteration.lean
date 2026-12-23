/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Book
import all TopologyByExample.Forcing.CoherentTree.Twist
import all TopologyByExample.Forcing.CoherentTree.Book
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Iterations whose product with a fixed poset is ccc

Let `T` be a poset. If the product of each nontrivial iterand of a finite support iteration with
`T` is ccc in the extension by the previous stages, then the product of the iteration with `T` is
ccc.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

variable {M : CTM.{u}}

section Product

variable {P T : ForcingPoset M.carrier}

/-- The second coordinates of a generic filter for a product form a generic filter over the
extension by the first coordinates. -/
theorem b3ProdPoset_snd_generic {H : Set ZFSet.{u}} (hH : IsGeneric (b3ProdPoset P T) H)
    {K : Set ZFSet.{u}} (hK : IsGeneric P K) (hKH : K = {p | ∃ t ∈ T.P, ZFSet.pair p t ∈ H}) :
    IsGeneric (T.lift (subset_genericExtension P hK.one_mem) :
      ForcingPoset (M.extend P hK).carrier) {t | ∃ p ∈ P.P, ZFSet.pair p t ∈ H} := by
  have hle {p t q s} (hp : p ∈ P.P) (ht : t ∈ T.P) (hq : q ∈ P.P) (hs : s ∈ T.P) (h : P.Le p q)
      (h' : T.Le t s) : (b3ProdPoset P T).Le (ZFSet.pair p t) (ZFSet.pair q s) :=
    b3ProdPoset_le_iff.mpr ⟨hp, ht, hq, hs, h, h'⟩
  have hm {p t} (h : ZFSet.pair p t ∈ H) : p ∈ P.P ∧ t ∈ T.P := ZFSet.pair_mem_prod.mp (hH.subset h)
  refine ⟨⟨fun t ⟨p, _, h⟩ ↦ (hm h).2, ⟨P.one, P.one_mem_P, hH.one_mem⟩, ?_, ?_⟩, fun D hD hd ↦ ?_⟩
  · rintro t s ⟨p, hp, h⟩ hs hts
    exact ⟨p, hp, hH.upward h (ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩)
      (hle hp (hm h).2 hp hs (P.le_refl p hp) hts)⟩
  · rintro t s ⟨p, hp, h⟩ ⟨q, hq, h'⟩
    obtain ⟨w, hw, h1, h2⟩ := hH.directed h h'
    obtain ⟨r, hr, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hw)
    exact ⟨v, ⟨r, hr, hw⟩, (b3ProdPoset_le_iff.mp h1).2.2.2.2.2,
      (b3ProdPoset_le_iff.mp h2).2.2.2.2.2⟩
  obtain ⟨τ, hτ, hτn, rfl⟩ := hD
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => τ
    | 1 => check P.one T.P
    | _ => check P.one T.le
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ t ∈ ρ 1, ∃ s ∈ ρ 0, ZFSet.pair s t ∈ ρ 2) :=
    PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4))
  have hv {H} (hH : IsGeneric P H) (x : ZFSet.{u}) : val H (check P.one x) = x :=
    val_check hH.one_mem x
  obtain ⟨p₀, hp₀, hf⟩ := hP.toPureFormula.exists_forcing M P hK (ρ := ρ)
    (fun i ↦ by
      rcases i with _ | _ | i
      exacts [hτ, check_mem P.one_mem T.P_mem, check_mem P.one_mem T.le_mem])
    (fun i ↦ by
      rcases i with _ | _ | i
      exacts [hτn, isName_check P.one_mem_P _, isName_check P.one_mem_P _])
    (by
      change ∀ t ∈ val K (check P.one T.P), ∃ s ∈ val K τ,
        ZFSet.pair s t ∈ val K (check P.one T.le)
      rw [hv hK, hv hK]
      exact hd)
  have hp₀P := hK.subset hp₀
  let R (x : ZFSet.{u}) := ∃ p ∈ P.P, ∃ t ∈ T.P, x = ZFSet.pair p t ∧
    ((t ∈ T.P ∧ ForcesMem P p (check P.one t) τ) ∨
      ∀ r ∈ P.P, ¬ ((∃ s ∈ ({p₀} : ZFSet.{u}), ZFSet.pair r s ∈ P.le) ∧ ZFSet.pair r p ∈ P.le))
  have hR : Definable1 M.carrier R := by
    refine (DefinablePred.bex_const trans P.P_mem (DefinablePred.bex_const trans T.P_mem
      ((Delta0Pred.isPair trans nonempty 1 0 2).toDefinable.and
        ((((definable3_forcesMem_check M P T.P_mem).reindex
          (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hτ).or
        (Delta0Pred.ball_const trans P.P_mem ((Delta0Pred.bex_const trans
          (singleton_mem (M.model.trans P.P_mem hp₀P))
          (Delta0Pred.pair_mem_const trans nonempty P.le_mem 1 0)).and
            (Delta0Pred.pair_mem_const trans nonempty P.le_mem 0 2)).not).toDefinable)))).of_iff
        fun _ _ ↦ Iff.rfl
  have hE := sep_mem_of_definable hR (b3ProdPoset P T).P_mem
  obtain ⟨x, hxH, hx⟩ := hH.meets_dense _ hE fun x hx ↦ by
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
    by_cases hc : ∃ r ∈ P.P, P.Le r p₀ ∧ P.Le r p
    · obtain ⟨r, hr, hr₀, hrp⟩ := hc
      obtain ⟨K', hK', hrK⟩ := exists_generic M P hr
      have := hf K' hK' (hK'.upward hrK hp₀P hr₀)
      change ∀ t ∈ val K' (check P.one T.P), ∃ s ∈ val K' τ,
        ZFSet.pair s t ∈ val K' (check P.one T.le) at this
      rw [hv hK', hv hK'] at this
      obtain ⟨s, hs, hst⟩ := this t ht
      have hsP := (ZFSet.pair_mem_prod.mp (T.le_subset hst)).1
      have ht' := truth_mem hK' (check_mem P.one_mem (M.model.trans T.P_mem hsP)) hτ
        (isName_check P.one_mem_P s) hτn
      rw [hv hK'] at ht'
      obtain ⟨q, hq, hqf⟩ := ht'.mp hs
      obtain ⟨w, hw, hwq, hwr⟩ := hK'.directed hq hrK
      have hwP := hK'.subset hw
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hwP, hsP⟩, w, hwP, s, hsP, rfl,
        .inl ⟨hsP, hqf.mono hwq⟩⟩, hle hwP hsP hp ht (P.le_trans hwr hrp) hst⟩
    · refine ⟨_, ZFSet.mem_sep.mpr ⟨hx, p, hp, t, ht, rfl, .inr ?_⟩, (b3ProdPoset P T).le_refl _ hx⟩
      rintro r hr ⟨⟨s, hs, h⟩, h'⟩
      rw [ZFSet.mem_singleton.mp hs] at h
      exact hc ⟨r, hr, h, h'⟩
  obtain ⟨-, p, hp, t, ht, rfl, h⟩ := ZFSet.mem_sep.mp hx
  have hpK : p ∈ K := hKH ▸ ⟨t, ht, hxH⟩
  refine ⟨t, ⟨p, hp, hxH⟩, ?_⟩
  rcases h with ⟨-, h⟩ | h
  · have := (truth_mem hK (check_mem P.one_mem (M.model.trans T.P_mem ht)) hτ
      (isName_check P.one_mem_P t) hτn).mpr ⟨p, hpK, h⟩
    rwa [hv hK] at this
  · obtain ⟨r, hr, h1, h2⟩ := hK.directed hp₀ hpK
    exact (h r (hK.subset hr) ⟨⟨p₀, ZFSet.mem_singleton.mpr rfl, h1⟩, h2⟩).elim

/-- The chain condition of a product does not depend on the order of the factors. -/
theorem prod_hasCCC_comm {N : Set ZFSet.{u}} [TransitiveModel N] {P T : ForcingPoset N}
    (h : HasCCC N (b3ProdPoset P T)) : HasCCC N (b3ProdPoset T P) := by
  intro A hA ha
  let R (x y : ZFSet.{u}) := ∃ p ∈ P.P, ∃ t ∈ T.P, x = ZFSet.pair t p ∧ y = ZFSet.pair p t
  have hR : Definable2 N R := ((Delta0Pred.bex_const trans P.P_mem (Delta0Pred.bex_const trans
    T.P_mem ((Delta0Pred.isPair trans nonempty 0 1 2).and
      (Delta0Pred.isPair trans nonempty 1 0 3)))).toDefinable).of_iff fun _ _ ↦ Iff.rfl
  have hB : ZFSet.sep (fun y ↦ ∃ x ∈ A, R x y) (b3ProdPoset P T).P ∈ N :=
    sep_mem_of_definable ((DefinablePred.bex_const trans hA (hR.reindex
      (fun | 0 => 0 | _ => 1))).of_iff fun _ _ ↦ Iff.rfl) (b3ProdPoset P T).P_mem
  refine SouslinPair.countable_of_relation hA hB (h _ hB ⟨ZFSet.sep_subset,
    fun x hx y hy hne hc ↦ ?_⟩) hR (fun x hx ↦ ?_) fun x _ y _ z _ h1 h2 ↦ ?_
  · obtain ⟨-, x', hx', p, hp, t, ht, rfl, rfl⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨-, y', hy', q, hq, s, hs, rfl, rfl⟩ := ZFSet.mem_sep.mp hy
    refine ha.2 _ hx' _ hy' (fun he ↦ hne ?_) ((b3ProdPoset_compat_iff ht hp hs hq).mpr
      ((b3ProdPoset_compat_iff hp ht hq hs).mp hc).symm)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl
  · obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp (ha.1 hx)
    have hr : R (ZFSet.pair t p) (ZFSet.pair p t) := ⟨p, hp, t, ht, rfl, rfl⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩, _, hx, hr⟩, hr⟩
  · obtain ⟨p, -, t, -, rfl, rfl⟩ := h1
    obtain ⟨q, -, s, -, rfl, he⟩ := h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rfl

end Product

section Iteration

variable {book β : ZFSet.{u}} (hB : book ∈ M.carrier)
  (hf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- At all nontrivial stages, the product of the iterand with `T` is ccc in the extension by the
previous stages. -/
@[expose] def StagesProdCCC (hB : book ∈ M.carrier)
    (hf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (T : ForcingPoset M.carrier) : Prop :=
  ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier)
    (hg : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β)) (K : Set ZFSet.{u})
    (hK : IsGeneric (fsIterPoset M.carrier book hB hf β (ZFSet.mem_insert_of_mem _ hβ)) K),
    HasCCC (M.extend _ hK).carrier (b3ProdPoset
      (fsStagePoset M hB hf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hf hβ) hg.1 hK)
      (T.lift (subset_genericExtension _ hK.one_mem)))

variable {T : ForcingPoset M.carrier}

/-- `q` is the restriction of `p` to `β`. -/
private def Res (M : Set ZFSet.{u}) [TransitiveModel M] (β p q : ZFSet.{u}) : Prop :=
  (∀ w ∈ q, w ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M, w = ZFSet.pair γ η) ∧
    ∀ w ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M, w = ZFSet.pair γ η) → w ∈ q

private theorem res_iff {M : Set ZFSet.{u}} [TransitiveModel M] {α β p q : ZFSet.{u}} (hα : α ∈ M)
    (hp : p ∈ fsDomain M α) : Res M β p q ↔ q = restrict p β := by
  have hsub := ((mem_fsDomain hα).mp hp).2.1
  constructor
  · refine fun ⟨h1, h2⟩ ↦ ZFSet.ext fun w ↦ ⟨fun hw ↦ ?_, fun hw ↦ ?_⟩
    · obtain ⟨hw, γ, hγ, η, -, rfl⟩ := h1 w hw
      exact mem_restrict.mpr ⟨hw, γ, hγ, η, rfl⟩
    · obtain ⟨hw, γ, hγ, η, rfl⟩ := mem_restrict.mp hw
      exact h2 _ hw ⟨γ, hγ, η, (ZFSet.pair_mem_prod.mp (hsub hw)).2, rfl⟩
  · rintro rfl
    refine ⟨fun w hw ↦ ?_, fun w hw ⟨γ, hγ, η, _, he⟩ ↦ mem_restrict.mpr ⟨hw, γ, hγ, η, he⟩⟩
    obtain ⟨hw, γ, hγ, η, rfl⟩ := mem_restrict.mp hw
    exact ⟨hw, γ, hγ, η, (ZFSet.pair_mem_prod.mp (hsub hw)).2, rfl⟩

/-- Conditions with compatible restrictions and compatible values at `β` are compatible. -/
private theorem compat_of_value (hβ : β ∈ aleph2In M.carrier)
    (hi : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hB hf β (ZFSet.mem_insert_of_mem _ hβ)) K)
    {p q η η' : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier (insert β β))
    (hq : q ∈ fsDomain M.carrier (insert β β)) (hpK : restrict p β ∈ K) (hqK : restrict q β ∈ K)
    (hη : β ∈ dom p → apply p β = η) (hη' : β ∈ dom q → apply q β = η')
    (hg : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) →
      ∃ ζ ∈ aleph1In M.carrier, ∀ x ∈ ({η, η'} : ZFSet.{u}), ZFSet.pair ζ x ∈
        fsEvalRel M.carrier (apply book β) (genericSet (fsIterPoset M.carrier book hB hf β
          (ZFSet.mem_insert_of_mem _ hβ)) K)) :
    (fsIterPoset M.carrier book hB hf (insert β β) hi).Compat p q := by
  let P := fsIterPoset M.carrier book hB hf β (ZFSet.mem_insert_of_mem _ hβ)
  obtain ⟨u, hu, hup, huq⟩ := hK.directed hpK hqK
  by_cases hG : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β)
  · obtain ⟨ζ, hζ, h⟩ := hg hG
    obtain ⟨-, -, t, ht, htK⟩ := mem_fsEvalRel.mp (h η (by simp))
    obtain ⟨-, -, s, hs, hsK⟩ := mem_fsEvalRel.mp (h η' (by simp))
    have htK := (mem_genericSet hK.subset).mp htK
    have hsK := (mem_genericSet hK.subset).mp hsK
    obtain ⟨v, hv, hvt, hvs⟩ := hK.directed htK hsK
    obtain ⟨w, hw, hwu, hwv⟩ := hK.directed hu hv
    refine b3_fsIter_succ_amalgamate hB hf hβ hi hp hq (hK.subset hw) (P.le_trans hwu hup)
      (P.le_trans hwu huq) hζ fun _ ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · rw [hη h]
      exact fun r hr hrw ↦ ⟨r, hr, P.le_refl r hr, t, ht, hK.subset htK,
        P.le_trans hrw (P.le_trans hwv hvt)⟩
    · rw [hη' h]
      exact fun r hr hrw ↦ ⟨r, hr, P.le_refl r hr, s, hs, hK.subset hsK,
        P.le_trans hrw (P.le_trans hwv hvs)⟩
  · exact b3_fsIter_succ_amalgamate hB hf hβ hi hp hq (hK.subset hu) hup huq
      (omega_subset_aleph1In ZFSet.omega_zero) fun h ↦ (hG h).elim

/-- The condition of the member of `A` with the index `ξ` has the value `η` at `β`, and its two
coordinates belong to the filters `K` and `b`. A missing value is replaced by `∅`. -/
private def Val (M : Set ZFSet.{u}) [TransitiveModel M] (β A e K b ξ η : ZFSet.{u}) : Prop :=
  ∃ x ∈ A, ZFSet.pair ξ x ∈ e ∧ ∃ p ∈ fsDomain M (insert β β), ∃ t ∈ b,
    x = ZFSet.pair p t ∧ (∃ q ∈ K, Res M β p q) ∧
      ∃ d ∈ ({β} : ZFSet.{u}), ZFSet.pair d η ∈ p ∨
        (η = ∅ ∧ ∀ ζ ∈ aleph1In M, ZFSet.pair d ζ ∉ p)

private theorem definable2_val {M L : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel L]
    (h0L : M ⊆ L) {β A e K b : ZFSet.{u}} (hβM : β ∈ M) (hA : A ∈ M) (he : e ∈ M) (hKL : K ∈ L)
    (hbL : b ∈ L) : Definable2 L (Val M β A e K b) := by
  have h1 := aleph1In_mem (M := M)
  have hD : fsDomain M (insert β β) ∈ M := fsDomain_mem (insert_mem hβM hβM)
  refine (Delta0Pred.bex_const trans (h0L hA) ((Delta0Pred.pair_mem_const trans nonempty
    (h0L he) 1 0).and (Delta0Pred.bex_const trans (h0L hD) (Delta0Pred.bex_const trans hbL
    ((Delta0Pred.isPair trans nonempty 1 0 2).and ((Delta0Pred.bex_const trans hKL
    ((Delta0Pred.ball trans 0 ((Delta0Pred.mem nonempty 0 3).and (Delta0Pred.bex_const trans
      (h0L hβM) (Delta0Pred.bex_const trans (h0L h1) (Delta0Pred.isPair trans nonempty 1 0 2)))))
      |>.and (Delta0Pred.ball trans 2 ((Delta0Pred.bex_const trans (h0L hβM)
        (Delta0Pred.bex_const trans (h0L h1) (Delta0Pred.isPair trans nonempty 1 0 2))).imp
          (Delta0Pred.mem nonempty 0 1))))).and
    (Delta0Pred.bex_const trans (singleton_mem (h0L hβM))
      ((Delta0Pred.pair_mem trans nonempty 0 5 2).or ((Delta0Pred.eq_const (empty_mem L) 5).and
        (Delta0Pred.ball_const trans (h0L h1)
          (Delta0Pred.pair_mem trans nonempty 1 0 3).not)))))))))).toDefinable.of_iff
            fun _ _ ↦ Iff.rfl

/-- The boundedness argument for the successor step. The set of indices of the members of an
antichain whose restrictions belong to a generic filter is bounded. -/
private theorem succ_bounded (hst : StagesProdCCC hB hf T) (hβ : β ∈ aleph2In M.carrier)
    (hi : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hP : HasCCC M.carrier
      (b3ProdPoset (fsIterPoset M.carrier book hB hf β (ZFSet.mem_insert_of_mem _ hβ)) T))
    {A e f : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hanti : (b3ProdPoset (fsIterPoset M.carrier book hB hf (insert β β) hi) T).IsAntichain A)
    (he : e ∈ M.carrier) (hei : IsInjection (aleph1In M.carrier) A e)
    (hfs : ∀ ξ y, ZFSet.pair ξ y ∈ f → ∃ p ∈ fsDomain M.carrier (insert β β), ∃ t ∈ T.P,
      ZFSet.pair ξ (ZFSet.pair p t) ∈ e ∧ y = ZFSet.pair (restrict p β) t)
    {H : Set ZFSet.{u}} (hH : IsGeneric (b3ProdPoset
      (fsIterPoset M.carrier book hB hf β (ZFSet.mem_insert_of_mem _ hβ)) T) H) :
    ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ∀ y, ZFSet.pair ξ y ∈ f →
      y ∉ H := by
  let P := fsIterPoset M.carrier book hB hf β (ZFSet.mem_insert_of_mem _ hβ)
  let K : Set ZFSet.{u} := {p | ∃ t ∈ T.P, ZFSet.pair p t ∈ H}
  have hK : IsGeneric P K := (b3ProdPoset_fst_generic hH).1
  let M₁ := M.extend P hK
  have h01 : M.carrier ⊆ M₁.carrier := subset_genericExtension P hK.one_mem
  let T₁ : ForcingPoset M₁.carrier := T.lift h01
  let b : Set ZFSet.{u} := {t | ∃ p ∈ P.P, ZFSet.pair p t ∈ H}
  have hb : IsGeneric T₁ b := b3ProdPoset_snd_generic hH hK rfl
  have hPc : HasCCC M.carrier P := fsIter_hasCCC M hB hf β _
  have hTt : ThinIn M₁.carrier T := thinIn_of_prod_hasCCC hPc (prod_hasCCC_comm hP) hK
  have hT₁ : HasCCC M₁.carrier T₁ := fun A hA h ↦ hTt A hA h.1 h.2
  let L := (M₁.extend T₁ hb).carrier
  have h1L : M₁.carrier ⊆ L := subset_genericExtension T₁ hb.one_mem
  have h0L : M.carrier ⊆ L := h01.trans h1L
  have hω : aleph1In L = aleph1In M.carrier :=
    (ccc_aleph1In_eq M₁ T₁ hT₁ hb).trans (ccc_aleph1In_eq M P hPc hK)
  have h1 := aleph1In_mem (M := M.carrier)
  have hβM : β ∈ M.carrier := M.model.trans aleph2In_mem hβ
  have hiM : insert β β ∈ M.carrier := insert_mem hβM hβM
  have hKL : genericSet P K ∈ L := h1L (genericSet_mem_genericExtension P hK.toIsFilter)
  have hbL : genericSet T₁ b ∈ L := genericSet_mem_genericExtension T₁ hb.toIsFilter
  have hen := isFunction_of_isFunc hei.1
  let D := fsDomain M.carrier (insert β β)
  -- the indices, with the values of the conditions at `β`
  let W := Val M.carrier β A e (genericSet P K) (genericSet T₁ b)
  have hW : Definable2 L W := definable2_val h0L hβM hA he hKL hbL
  have hval {ξ η} (h : W ξ η) : ∃ p ∈ D, ∃ t ∈ b, ZFSet.pair p t ∈ A ∧
      ZFSet.pair ξ (ZFSet.pair p t) ∈ e ∧ restrict p β ∈ K ∧ (β ∈ dom p → apply p β = η) ∧
        η ∈ aleph1In M.carrier := by
    obtain ⟨x, hx, hξ, p, hp, t, ht, rfl, ⟨q, hq, hr⟩, d, hd, h⟩ := h
    obtain rfl := ZFSet.mem_singleton.mp hd
    obtain rfl := (res_iff hiM hp).mp hr
    have hpd := (mem_fsDomain hiM).mp hp
    refine ⟨p, hp, t, (mem_genericSet hb.subset).mp ht, hx, hξ, (mem_genericSet hK.subset).mp hq,
      ?_⟩
    rcases h with h | ⟨rfl, h⟩
    · exact ⟨fun _ ↦ apply_eq_of_mem hpd.2.2.1 h, (ZFSet.pair_mem_prod.mp (hpd.2.1 h)).2⟩
    · refine ⟨fun hd ↦ ?_, omega_subset_aleph1In ZFSet.omega_zero⟩
      obtain ⟨ζ, hζ⟩ := mem_dom.mp hd
      exact (h ζ (ZFSet.pair_mem_prod.mp (hpd.2.1 hζ)).2 hζ).elim
  have key {ξ ξ' η η'} (hξ : ξ ∈ aleph1In M.carrier) (hξ' : ξ' ∈ aleph1In M.carrier) (h : W ξ η)
      (h' : W ξ' η') (hg : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) →
        ∃ ζ ∈ aleph1In M.carrier, ∀ x ∈ ({η, η'} : ZFSet.{u}), ZFSet.pair ζ x ∈
          fsEvalRel M.carrier (apply book β) (genericSet P K)) : ξ = ξ' := by
    obtain ⟨p, hp, t, ht, hA₁, he₁, hpK, hη, -⟩ := hval h
    obtain ⟨p', hp', t', ht', hA₂, he₂, hpK', hη', -⟩ := hval h'
    have he : ZFSet.pair p t = ZFSet.pair p' t' := by
      by_contra hne
      have htT : t ∈ T.P := hb.subset ht
      have htT' : t' ∈ T.P := hb.subset ht'
      have hcT : T.Compat t t' := hb.compat ht ht'
      have hcP := compat_of_value hB hf hβ hi hK hp hp' hpK hpK' hη hη' hg
      exact hanti.2 _ hA₁ _ hA₂ hne ((b3ProdPoset_compat_iff hp htT hp' htT').mpr ⟨hcP, hcT⟩)
    exact hei.2 ξ hξ ξ' hξ' _ hA₁ he₁ (he ▸ he₂)
  let I := ZFSet.sep (fun ξ ↦ ∃ η ∈ aleph1In M.carrier, W ξ η) (aleph1In M.carrier)
  have hI : I ∈ L := sep_mem_of_definable ((DefinablePred.bex_const trans (h0L h1)
    (hW.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) (h0L h1)
  have hIc : IsCountableIn L I := by
    by_cases hG : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β)
    · let Q := fsStagePoset M hB hf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hf hβ)
        hG.1 hK
      have hQ : ThinIn L Q := thinIn_of_prod_hasCCC (M := M₁) hT₁ (hst β hβ hG K hK) hb
      have hJ : ZFSet.sep (fun η ↦ ∃ ξ ∈ aleph1In M.carrier, W ξ η) (aleph1In M.carrier) ∈ L :=
        sep_mem_of_definable ((DefinablePred.bex_const trans (h0L h1)
          (hW.reindex (fun | 0 => 0 | _ => 1))).of_iff fun _ _ ↦ Iff.rfl) (h0L h1)
      refine SouslinPair.countable_of_relation hI hJ (hQ _ hJ ZFSet.sep_subset
        fun η hη η' hη' hne hc ↦ hne ?_) hW (fun ξ hξ ↦ ?_) fun ξ hξ ξ' hξ' η hη h h' ↦ ?_
      · obtain ⟨-, ξ, hξ, h⟩ := ZFSet.mem_sep.mp hη
        obtain ⟨-, ξ', hξ', h'⟩ := ZFSet.mem_sep.mp hη'
        obtain ⟨ζ, hζ, h₁, h₂⟩ := hc
        obtain rfl := key hξ hξ' h h' fun _ ↦ ⟨ζ, hζ, fun x hx ↦ by
          rcases ZFSet.mem_pair.mp hx with rfl | rfl
          exacts [h₁, h₂]⟩
        obtain ⟨x, -, hx, p, hp, t, -, rfl, -, d, hd, h⟩ := h
        obtain ⟨x', -, hx', p', -, t', -, rfl, -, d', hd', h'⟩ := h'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hen.2 _ _ _ hx hx')
        obtain rfl := ZFSet.mem_singleton.mp hd
        obtain rfl := ZFSet.mem_singleton.mp hd'
        have hη₁ := (ZFSet.mem_sep.mp hη).1
        have hη₂ := (ZFSet.mem_sep.mp hη').1
        rcases h with h | ⟨rfl, h⟩ <;> rcases h' with h' | ⟨rfl, h'⟩
        · exact ((mem_fsDomain hiM).mp hp).2.2.1.2 _ _ _ h h'
        · exact (h' _ hη₁ h).elim
        · exact (h _ hη₂ h').elim
        · rfl
      · obtain ⟨hξ, η, hη, h⟩ := ZFSet.mem_sep.mp hξ
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, ξ, hξ, h⟩, h⟩
      · have hηQ : η ∈ Q.P := (ZFSet.mem_sep.mp hη).1
        exact key (ZFSet.mem_sep.mp hξ).1 (ZFSet.mem_sep.mp hξ').1 h h' fun _ ↦
          ⟨η, hηQ, fun x hx ↦ by
            rcases ZFSet.mem_pair.mp hx with rfl | rfl <;> exact Q.le_refl _ hηQ⟩
    · rcases ZFSet.eq_empty_or_nonempty I with h0 | ⟨ξ, hξ⟩
      · rw [h0]
        exact isCountableIn_empty
      have hξL : ξ ∈ L := trans hI hξ
      refine isCountableIn_of_subset hI (singleton_mem hξL) (fun ξ' hξ' ↦ ?_)
        (isCountableIn_singleton hξL)
      obtain ⟨hξ, η, -, h⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨hξ', η', -, h'⟩ := ZFSet.mem_sep.mp hξ'
      exact ZFSet.mem_singleton.mpr (key hξ' hξ h' h fun h ↦ (hG h).elim)
  obtain ⟨γ, hγ, hγI⟩ := exists_bound_of_isCountableIn_aleph1 hI (hω.symm ▸ ZFSet.sep_subset) hIc
  refine ⟨γ, hω ▸ hγ, fun ξ hξ hγξ y hy hyH ↦ ZFSet.mem_asymm hγξ (hγI ξ (ZFSet.mem_sep.mpr
    ⟨hξ, ?_⟩))⟩
  obtain ⟨p, hp, t, ht, hpe, rfl⟩ := hfs ξ y hy
  have hr := restrict_mem_fsDomain hiM hβM (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hp
  have hA' := (ZFSet.pair_mem_prod.mp (hei.1.1 hpe)).2
  have hmain (η) (h : ZFSet.pair β η ∈ p ∨ (η = ∅ ∧ ∀ ζ ∈ aleph1In M.carrier,
      ZFSet.pair β ζ ∉ p)) : W ξ η := ⟨_, hA', hpe, p, hp, t,
    (mem_genericSet hb.subset).mpr ⟨_, hr, hyH⟩, rfl,
    ⟨_, (mem_genericSet hK.subset).mpr ⟨t, ht, hyH⟩, (res_iff hiM hp).mpr rfl⟩, β,
    ZFSet.mem_singleton.mpr rfl, h⟩
  by_cases hd : ∃ η, ZFSet.pair β η ∈ p
  · obtain ⟨η, hη⟩ := hd
    exact ⟨η, (ZFSet.pair_mem_prod.mp (((mem_fsDomain hiM).mp hp).2.1 hη)).2, hmain η (.inl hη)⟩
  · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, hmain ∅ (.inr ⟨rfl, fun ζ _ h ↦ hd ⟨ζ, h⟩⟩)⟩

private theorem prod_hasCCC_succ (hst : StagesProdCCC hB hf T) (hβ : β ∈ aleph2In M.carrier)
    (hi : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hP : HasCCC M.carrier
      (b3ProdPoset (fsIterPoset M.carrier book hB hf β (ZFSet.mem_insert_of_mem _ hβ)) T)) :
    HasCCC M.carrier (b3ProdPoset (fsIterPoset M.carrier book hB hf (insert β β) hi) T) := by
  intro A hA hanti
  by_contra hu
  let P := fsIterPoset M.carrier book hB hf β (ZFSet.mem_insert_of_mem _ hβ)
  have h1 := aleph1In_mem (M := M.carrier)
  have hβM : β ∈ M.carrier := M.model.trans aleph2In_mem hβ
  have hiM : insert β β ∈ M.carrier := insert_mem hβM hβM
  have hD : fsDomain M.carrier (insert β β) ∈ M.carrier := fsDomain_mem hiM
  obtain ⟨e, he, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  let R (ξ y : ZFSet.{u}) := ∃ x ∈ A, ZFSet.pair ξ x ∈ e ∧ ∃ p ∈ fsDomain M.carrier (insert β β),
    ∃ t ∈ T.P, x = ZFSet.pair p t ∧ ∃ q ∈ P.P, y = ZFSet.pair q t ∧ Res M.carrier β p q
  have hR : Definable2 M.carrier R := by
    refine (Delta0Pred.bex_const trans hA ((Delta0Pred.pair_mem_const trans nonempty he 1 0).and
      (Delta0Pred.bex_const trans hD (Delta0Pred.bex_const trans T.P_mem
      ((Delta0Pred.isPair trans nonempty 1 0 2).and (Delta0Pred.bex_const trans P.P_mem
      ((Delta0Pred.isPair trans nonempty 0 1 5).and
      ((Delta0Pred.ball trans 0 ((Delta0Pred.mem nonempty 0 3).and (Delta0Pred.bex_const trans
        hβM (Delta0Pred.bex_const trans h1 (Delta0Pred.isPair trans nonempty 1 0 2)))))
        |>.and (Delta0Pred.ball trans 2 ((Delta0Pred.bex_const trans hβM
          (Delta0Pred.bex_const trans h1 (Delta0Pred.isPair trans nonempty 1 0 2))).imp
            (Delta0Pred.mem nonempty 0 1)))))))))))
    |>.toDefinable.of_iff fun _ _ ↦ Iff.rfl
  let Pr := b3ProdPoset P T
  have hfm (ξ y) : ZFSet.pair ξ y ∈ ZFSet.pairSep R (aleph1In M.carrier) Pr.P ↔
      ξ ∈ aleph1In M.carrier ∧ y ∈ Pr.P ∧ R ξ y := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨_, ha, _, hb, rfl, h⟩⟩
  have hfM := pairSep_mem hR h1 Pr.P_mem
  refine b3_fsIter_prod_succ_contra M Pr hP hfM (fun ξ hξ ↦ ?_) fun H hH ↦ ?_
  · obtain ⟨x, hx, -⟩ := hei.1.2 ξ hξ
    have hxA := (ZFSet.pair_mem_prod.mp (hei.1.1 hx)).2
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hxA)
    have hr := restrict_mem_fsDomain hiM hβM (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hp
    have hy : ZFSet.pair (restrict p β) t ∈ Pr.P := ZFSet.pair_mem_prod.mpr ⟨hr, ht⟩
    exact ⟨_, hy, (hfm _ _).mpr ⟨hξ, hy, _, hxA, hx, p, hp, t, ht, rfl, _, hr, rfl,
      (res_iff hiM hp).mpr rfl⟩⟩
  · obtain ⟨γ, hγ, h⟩ := succ_bounded hB hf hst hβ hi hP hA hanti he hei (fun ξ y hy ↦ by
      obtain ⟨-, -, x, -, hx, p, hp, t, ht, rfl, q, -, rfl, hr⟩ := (hfm ξ y).mp hy
      obtain rfl := (res_iff hiM hp).mp hr
      exact ⟨p, hp, t, ht, hx, rfl⟩) hH
    exact ⟨γ, hγ, fun ξ hξ hγξ y _ hy ↦ h ξ hξ hγξ y hy⟩

/-- **Products with iterations.** If `T` is ccc and the products of the iterands with `T` are ccc at
the nontrivial stages, then the products of the stages of the iteration with `T` are ccc. -/
theorem fsIter_prod_hasCCC (hT : HasCCC M.carrier T) (hst : StagesProdCCC hB hf T) :
    ∀ (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      HasCCC M.carrier (b3ProdPoset (fsIterPoset M.carrier book hB hf α hα) T) := by
  intro α
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  intro hα
  have h2 := isOrdinal_aleph2In (M := M.carrier)
  have hαo : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    exacts [h2, h2.mem h]
  have hin {β} (hβ : β ∈ α) : β ∈ aleph2In M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    exacts [hβ, h2.isTransitive _ h hβ]
  by_cases h0 : α = ∅
  · subst h0
    let P := fsIterPoset M.carrier book hB hf ∅ hα
    have hz {p} (hp : p ∈ P.P) : p = ∅ := by
      have hs := ((mem_fsDomain (empty_mem M.carrier)).mp hp).2.1
      refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
      obtain ⟨γ, hγ, -⟩ := ZFSet.mem_prod.mp (hs hz)
      exact ZFSet.notMem_empty _ hγ
    refine prod_hasCCC_of_thinIn hT fun H hH A hA hAP h ↦ ?_
    refine isCountableIn_of_subset hA (singleton_mem (empty_mem _)) (fun x hx ↦ ?_)
      (isCountableIn_singleton (empty_mem _))
    exact ZFSet.mem_singleton.mpr (hz (hAP hx))
  by_cases hl : ∀ β ∈ α, insert β β ∈ α
  · exact b3_fsIter_prod_hasCCC_limit T hB hf hα h0 hl fun β hβ ↦ ih β hβ _
  push Not at hl
  obtain ⟨β, hβ, hn⟩ := hl
  have hio : ZFSet.IsOrdinal (insert β β) := ZFSet.isOrdinal_succ (hαo.mem hβ)
  obtain rfl : α = insert β β := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hio hαo with h | h | h
    · exact (hn h).elim
    · exact h.symm
    · rcases ZFSet.mem_insert_iff.mp h with h | h
      exacts [(ZFSet.mem_irrefl β (h ▸ hβ)).elim, (ZFSet.mem_asymm hβ h).elim]
  exact prod_hasCCC_succ hB hf hst (hin hβ) hα (ih β hβ _)

/-- If the name for the twist is valid at all nontrivial stages, then the products of the iterands
with the coded poset are ccc. -/
theorem stagesProdCCC_of_twistGood {θ Λ : ZFSet.{u}} {f g : ZFSet.{u} → ZFSet.{u}}
    (hC : IsCode T θ Λ f g) (h : ∀ β ∈ aleph2In M.carrier,
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) →
        TwistGood M.carrier Λ β (fsIterLe M.carrier book β) (apply book β)) :
    StagesProdCCC hB hf T := by
  intro β hβ hg K hK
  obtain ⟨-, F, hF, ht, hG⟩ := h β hβ hg
  have h1 := aleph1In_mem (M := M.carrier)
  have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  let P := fsIterPoset M.carrier book hB hf β hβ'
  have hMK : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension P hK.one_mem
  let Q := fsStagePoset M hB hf hβ' (apply_mem_codomain hf hβ) hg.1 hK
  have hcc := (fsIter_isCCC_iff M hB hf hβ' hF hG.1 (fsIter_hasCCC M hB hf β hβ')).mp hG.2 K hK
  have hid := pairSep_mem (M := (M.extend P hK).carrier) (P := fun x y ↦ y = x)
    ((Delta0Pred.eq nonempty 1 0).toDefinable.of_iff fun _ _ ↦ Iff.rfl) (hMK h1) (hMK h1)
  have hidf : ZFSet.IsFunc (aleph1In M.carrier) Q.P
      (ZFSet.pairSep (fun x y ↦ y = x) (aleph1In M.carrier) (aleph1In M.carrier)) := by
    refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ⟨ξ, ZFSet.mem_pairSep.mpr ⟨ξ, hξ, ξ, hξ, rfl, rfl⟩,
      fun y hy ↦ ?_⟩⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨a, -, b, -, he, rfl⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
  have hida (ξ) (hξ : ξ ∈ aleph1In M.carrier) : apply (ZFSet.pairSep (fun x y ↦ y = x)
      (aleph1In M.carrier) (aleph1In M.carrier)) ξ = ξ :=
    apply_eq_of_mem (isFunction_of_isFunc hidf) (ZFSet.mem_pairSep.mpr ⟨ξ, hξ, ξ, hξ, rfl, rfl⟩)
  refine hC.prod_hasCCC hMK (Q := Q) (R := fsEvalRel M.carrier (apply book β) (genericSet P K)) hid
    hidf (fun q hq ↦ ⟨q, hq, hida q hq⟩) (fun ξ hξ η hη ↦ ?_) ?_
  · rw [hida ξ hξ, hida η hη]
    exact Iff.rfl
  · intro A hA hAs ha
    rw [← fsEvalRel_isTwistName ht] at ha
    exact hcc A hA ⟨hAs, fun ξ hξ η hη hne ⟨ζ, hζ, h1, h2⟩ ↦ ha ξ hξ η hη hne ζ hζ ⟨h1, h2⟩⟩

end Iteration

end TopologyByExample.Forcing.CoherentTree
