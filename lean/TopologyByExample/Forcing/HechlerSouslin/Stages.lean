/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Admissible
public import TopologyByExample.Forcing.HechlerSouslin.Book
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.SouslinPair.Coherent
import all TopologyByExample.Forcing.Constructible.Axioms
import all TopologyByExample.Forcing.CoherentTree.Iteration
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Iterations of Hechler forcing and admissible orders

Let `S` be a Souslin tree. Consider a finite support iteration of length `ω₂` whose iterands are
copies of Hechler forcing or admissible orders on `ω₁`. The product of each stage with `S` is ccc,
so that `S` remains a Souslin tree. If each name for an admissible order is used, then in the final
model a poset of size at most `ℵ₁` with countable traces and a ccc product with `S` has filters
which meet `ℵ₁` given dense sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.HechlerSouslin

open TransitiveModel CoherentTree Hechler Filling

section Truncate

variable {M : Set ZFSet.{u}} [TransitiveModel M] {book α : ZFSet.{u}}

/-- The book which agrees with the given one below `α` and has invalid entries from `α` on. -/
private noncomputable def trunc (M : Set ZFSet.{u}) [TransitiveModel M] (book α : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.pairSep (fun β F ↦ (β ∈ α ∧ ZFSet.pair β F ∈ book) ∨ (β ∉ α ∧ F = b3FBad M))
    (aleph2In M) (fsNicePreorders M)

private theorem trunc_mem (hb : book ∈ M) (hα : α ∈ M) : trunc M book α ∈ M := by
  have hB : b3FBad M ∈ M := trans fsNicePreorders_mem b3FBad_mem_fsNicePreorders
  exact pairSep_mem (((((PureDelta0.mem 0 2).and (PureDelta0.pair_mem 0 1 3)).or
    ((PureDelta0.mem 0 2).not.and (PureDelta0.eq 1 4))).toDefinable2 (M := M)
      [α, book, b3FBad M] (by simp [hα, hb, hB])).of_iff fun _ _ ↦ Iff.rfl)
        aleph2In_mem fsNicePreorders_mem

private theorem trunc_func (hbf : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book) :
    ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) (trunc M book α) := by
  refine ⟨pairSep_subset, fun β hβ ↦ ?_⟩
  by_cases h : β ∈ α
  · obtain ⟨F, hF, hu⟩ := hbf.2 β hβ
    refine ⟨F, pair_mem_pairSep.mpr ⟨hβ, (ZFSet.pair_mem_prod.mp (hbf.1 hF)).2, .inl ⟨h, hF⟩⟩,
      fun F' hF' ↦ ?_⟩
    rcases (pair_mem_pairSep.mp hF').2.2 with h' | h'
    exacts [hu _ h'.2, (h'.1 h).elim]
  · refine ⟨b3FBad M, pair_mem_pairSep.mpr ⟨hβ, b3FBad_mem_fsNicePreorders, .inr ⟨h, rfl⟩⟩,
      fun F' hF' ↦ ?_⟩
    rcases (pair_mem_pairSep.mp hF').2.2 with h' | h'
    exacts [(h h'.1).elim, h'.2]

private theorem apply_trunc (hbf : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M) (h : β ∈ α) :
    apply (trunc M book α) β = apply book β :=
  apply_eq_of_mem (isFunction_of_isFunc (trunc_func hbf)) (pair_mem_pairSep.mpr
    ⟨hβ, apply_mem_codomain hbf hβ, .inl ⟨h, pair_apply_mem (isFunction_of_isFunc hbf)
      ((dom_eq_of_isFunc hbf).symm ▸ hβ)⟩⟩)

private theorem apply_trunc_of_notMem
    (hbf : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M) (h : β ∉ α) : apply (trunc M book α) β = b3FBad M :=
  apply_eq_of_mem (isFunction_of_isFunc (trunc_func hbf)) (pair_mem_pairSep.mpr
    ⟨hβ, b3FBad_mem_fsNicePreorders, .inr ⟨h, rfl⟩⟩)

private theorem poset_trunc (hb : book ∈ M) (hαM : α ∈ M)
    (hbf : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book) (γ : ZFSet.{u})
    (hγ : γ ∈ insert (aleph2In M) (aleph2In M)) (hγα : γ ⊆ α) :
    fsIterPoset M (trunc M book α) (trunc_mem hb hαM) (trunc_func hbf) γ hγ =
      fsIterPoset M book hb hbf γ hγ := by
  have h2 := isOrdinal_aleph2In (M := M)
  have hle : fsIterLe M (trunc M book α) γ = fsIterLe M book γ := by
    induction γ using ZFSet.inductionOn with
    | _ γ ih =>
    have hs : γ ⊆ aleph2In M := by
      rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
      exacts [fun _ h ↦ h, h2.isTransitive _ h]
    have hγM : γ ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
      exacts [aleph2In_mem, trans aleph2In_mem h]
    have hγo : ZFSet.IsOrdinal γ := by
      rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
      exacts [h2, h2.mem h]
    have hiff (p q : ZFSet.{u}) : ZFSet.pair p q ∈ fsIterLe M (trunc M book α) γ ↔
        ZFSet.pair p q ∈ fsIterLe M book γ := by
      rw [mem_fsIterLe_iff hs hγM, mem_fsIterLe_iff hs hγM]
      refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun hd ↦
        forall₂_congr fun β hβ ↦ ?_
      have hβγ : β ∈ γ := by
        have hq : q ∈ fsDomain M γ := by assumption
        exact ((mem_fsDomain_iff_dom_subset hγM aleph2In_mem hs).mp hq).2 hβ
      rw [ih β hβγ (ZFSet.mem_insert_of_mem _ (hs hβγ))
        fun _ h ↦ hγα (hγo.isTransitive _ hβγ h), apply_trunc hbf (hs hβγ) (hγα hβγ)]
    ext z
    constructor
    · intro hz
      obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp
        ((fsIterPoset M (trunc M book α) (trunc_mem hb hαM) (trunc_func hbf) γ hγ).le_subset hz)
      exact (hiff p q).mp hz
    · intro hz
      obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp
        ((fsIterPoset M book hb hbf γ hγ).le_subset hz)
      exact (hiff p q).mpr hz
  unfold fsIterPoset
  simp only [hle]

end Truncate

variable {M : CTM.{u}} {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
  {S : ZFSet.{u}} {hS : S ∈ M.carrier} {hT : IsBinarySouslinTreeIn M.carrier S}

/-- The product of the poset named by `F` with `T` is ccc in all extensions by `P`. -/
private def ProdAt (T P : ForcingPoset M.carrier) (F : ZFSet.{u}) : Prop :=
  ∀ (K : Set ZFSet.{u}) (hK : IsGeneric P K) (Q : ForcingPoset (M.extend P hK).carrier),
    Q.P = aleph1In M.carrier → Q.le = fsEvalRel M.carrier F (genericSet P K) →
      HasCCC (M.extend P hK).carrier
        (b3ProdPoset Q (T.lift (subset_genericExtension _ hK.one_mem)))

private theorem prodAt {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (h : FSBook.Always M hb hbf Adm S F hα ∨ AlwaysCopy M hb hbf F hα)
    (hP : HasCCC M.carrier (b3ProdPoset (FSBook.before M hb hbf hα)
      (b3SouslinTreePoset S hS hT))) :
    ProdAt (b3SouslinTreePoset S hS hT) (FSBook.before M hb hbf hα) F := by
  intro K hK Q hQP hQl
  let T := b3SouslinTreePoset S hS hT
  let P := FSBook.before M hb hbf hα
  have hPc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf α _
  have hs : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension P hK.one_mem
  have h1 : aleph1In (M.extend P hK).carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hPc hK
  rcases h with h | h
  · have hA : Admissible (M.extend P hK).carrier S (aleph1In M.carrier)
      (fsEvalRel M.carrier F (genericSet P K)) := h K hK
    refine Linked.prod_hasCCC (S := S) (hQP.trans h1.symm) rfl (fun s hs s' hs' ⟨t, ht, h, h'⟩ ↦ ?_)
      (by rw [h1, hQl]; exact hA.linked)
    have hle := @b3SouslinTreePoset_le_iff M.carrier _ S hS hT
    exact ⟨t, ht, hle.mpr ⟨ht, hs, h⟩, hle.mpr ⟨ht, hs', h'⟩⟩
  · obtain ⟨e, he, hc⟩ := h K hK
    have hTt := thinIn_of_prod_hasCCC hPc (prod_hasCCC_comm hP) hK
    exact b3_prod_hasCCC_of_sigmaCentred Q _ (hc.isSigmaCentredIn hQP hQl he)
      fun A hA h ↦ hTt A hA h.1 h.2

/-- The first factor of a ccc product is ccc. -/
private theorem hasCCC_of_prod {N : Set ZFSet.{u}} [TransitiveModel N] {Q T : ForcingPoset N}
    (hp : HasCCC N (b3ProdPoset Q T)) : HasCCC N Q := by
  intro A hA hanti
  have hA' := prod_mem hA (singleton_mem T.one_mem)
  refine SouslinPair.countable_of_relation hA hA' (hp _ hA' ⟨fun x hx ↦ ?_, fun x hx y hy hne hc ↦
    ?_⟩) (R := fun p x ↦ ∃ t ∈ ({T.one} : ZFSet.{u}), x = ZFSet.pair p t)
      ((Delta0Pred.bex_const trans (singleton_mem T.one_mem)
        (Delta0Pred.isPair trans nonempty 1 0 2)).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
          (fun p hp ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_singleton.mpr rfl⟩, _,
            ZFSet.mem_singleton.mpr rfl, rfl⟩) ?_
  · obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hanti.1 hp, ZFSet.mem_singleton.mp ht ▸ T.one_mem_P⟩
  · obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨q, hq, t', ht', rfl⟩ := ZFSet.mem_prod.mp hy
    obtain rfl := ZFSet.mem_singleton.mp ht
    obtain rfl := ZFSet.mem_singleton.mp ht'
    exact hanti.2 p hp q hq (fun he ↦ hne (he ▸ rfl)) ((b3ProdPoset_compat_iff (hanti.1 hp)
      T.one_mem_P (hanti.1 hq) T.one_mem_P).mp hc).1
  · rintro p - q - x - ⟨t, -, rfl⟩ ⟨t', -, he⟩
    exact (ZFSet.pair_inj.mp he).1

variable (hbook : ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
  FSBook.Always M hb hbf Adm S (apply book α) hα ∨ AlwaysCopy M hb hbf (apply book α) hα)
include hbook

/-- The product of each stage of the iteration with the tree is ccc. -/
theorem stage_prod_hasCCC (α : ZFSet.{u})
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasCCC M.carrier (b3ProdPoset (fsIterPoset M.carrier book hb hbf α hα)
      (b3SouslinTreePoset S hS hT)) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    exacts [aleph2In_mem, trans aleph2In_mem h]
  have hαo : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    exacts [isOrdinal_aleph2In, isOrdinal_aleph2In.mem h]
  have hst : StagesProdCCC (trunc_mem hb hαM) (trunc_func (α := α) hbf)
      (b3SouslinTreePoset S hS hT) := by
    intro β hβ hg K hK
    have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    by_cases hβα : β ∈ α
    · have h := prodAt hb hbf hβ (hbook β hβ) (ih β hβα hβ')
      have h' : ProdAt (b3SouslinTreePoset S hS hT) (fsIterPoset M.carrier
          (trunc M.carrier book α) (trunc_mem hb hαM) (trunc_func hbf) β hβ')
            (apply (trunc M.carrier book α) β) := by
        rw [poset_trunc hb hαM hbf β hβ' (hαo.isTransitive _ hβα), apply_trunc hbf hβ hβα]
        exact h
      exact h' K hK _ rfl rfl
    · let P := fsIterPoset M.carrier (trunc M.carrier book α) (trunc_mem hb hαM)
        (trunc_func hbf) β hβ'
      have hp := hg.1
      rw [apply_trunc_of_notMem hbf hβ hβα] at hp
      exact (b3_not_fsIsPreorder_fBad P.one_mem_P (P.le_refl ∅ P.one_mem_P) hp).elim
  have h := fsIter_prod_hasCCC _ _ (b3SouslinTreePoset_hasCCC S hS hT) hst α hα
  rwa [poset_trunc hb hαM hbf α hα fun _ h ↦ h] at h

/-- The tree remains a Souslin tree at each stage of the iteration. -/
theorem stage_souslin (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S) {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier S :=
  b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS hT
    (stage_prod_hasCCC hb hbf hbook α hα) hG

/-- A name for an admissible order gives a ccc poset. -/
theorem stageGood_of_always (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S)
    {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hF : F ∈ fsNicePreorders M.carrier)
    (h : FSBook.Always M hb hbf Adm S F hα) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    have hA : Admissible _ S (aleph1In M.carrier) (fsEvalRel M.carrier F _) := h K hK
    refine ⟨hA.refl, fun ξ hξ ↦ hA.top ξ hξ ∅ h0 rfl, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hA.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  refine ⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ ?_⟩
  exact hasCCC_of_prod (T := (b3SouslinTreePoset S hS hT).lift
    (subset_genericExtension _ hK.one_mem)) (prodAt hb hbf hα (.inl h)
      (stage_prod_hasCCC hb hbf hbook α hα') K hK (fsStagePoset M hb hbf hα' hF hpre hK) rfl rfl)

/-- **Martin's axiom for posets with countable traces.** Suppose that the book uses each name for an
admissible order. In the final model a poset of size at most `ℵ₁` with countable traces and a ccc
product with the tree has a filter which meets any `ℵ₁` given dense sets. -/
theorem exists_filter
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        FSBook.Always M hb hbf Adm S F hα) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    {hSN : S ∈ (M.extend _ hG).carrier} {hTN : IsBinarySouslinTreeIn (M.extend _ hG).carrier S}
    {Q : ForcingPoset (M.extend _ hG).carrier}
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hQc : HasCCC (M.extend _ hG).carrier (b3ProdPoset Q (b3SouslinTreePoset S hSN hTN)))
    (hQt : HasCountableTraces (M.extend _ hG).carrier Q)
    {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In (M.extend _ hG).carrier))
    (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ _) hG
  have hw := aleph1In_mem (M := M.carrier)
  rw [h1] at hQ h𝒟i
  refine FilteredBook.exists_filter hb hbf
    (A := fun α _ F ↦ ∀ hα : α ∈ aleph2In M.carrier, FSBook.Always M hb hbf Adm S F hα)
    (fun F hF α₀ hα₀ h ↦ hhit F hF α₀ hα₀ fun α hα h0 ↦ h α hα h0 hα) hG Q hQ
    (fun π hπ l hl hπf hπ0 hπs hls hlπ ↦ ?_) h𝒟 h𝒟i h𝒟d
  rw [← h1] at hπf hπs hlπ
  have hadm := admissible_of_poset hQc hQt hπ hπf hπ0 hπs hlπ
  rw [h1] at hadm
  obtain ⟨F, hF, α₀, hα₀, hFα⟩ := FilteredBook.exists_name hb hbf (Φ := Adm)
    (σ := envCons (aleph1In M.carrier) fun _ ↦ S) pureFormula_adm
    (fun | 0 => hw | _ + 1 => hS) (fun N N' hN X _ h ↦ Admissible.anti hN h)
    (fun α hα K hK ↦ by
      have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
      have h := admissible_full (N := (M.extend _ hK).carrier)
        (subset_genericExtension _ hK.one_mem hS) (stage_souslin hb hbf hbook hS hT hα' hK)
      rw [ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf _ hα') hK] at h
      exact h) hG hl hls hadm
  exact ⟨F, hF, α₀, hα₀, fun α hα h0 ↦ ⟨fun _ ↦ (hFα α hα h0).1,
    stageGood_of_always hb hbf hbook hS hT hα hF (hFα α hα h0).1, (hFα α hα h0).2⟩⟩

end TopologyByExample.Forcing.HechlerSouslin
