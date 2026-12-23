/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SmallSplitting.IterationData
import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinPair.Coherent
import all TopologyByExample.Forcing.CoherentTree.Iteration
import all TopologyByExample.Forcing.Examples.LargeMAModel
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Products of finite support iterations with a fixed poset

Let `T` be a ccc poset. If the product of each nontrivial iterand of a finite support iteration with
`T` is ccc in the extension by the previous stages, then the product of the iteration with `T` is
ccc. The proof is that of `TopologyByExample.Forcing.CoherentTree.Iteration` for the length `ω₂`. It
is given here for iterations of an arbitrary length, and the limit step is carried out in the
extensions by `T`.

* `IterationData.thinIn_limit`: the limit step.
* `IterationData.prod_hasCCC`: the products of the stages with `T` are ccc.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoherentTree.IterationData

open TransitiveModel

variable {M : CTM.{u}} {I : IterationData M} {α β : ZFSet.{u}}

/-- **The limit step.** Let `N` be an outer model. If the stages below a limit stage have no
uncountable antichain in `N`, then the limit stage has none. -/
theorem thinIn_limit (hI : I.Lawful) (hα : I.IsStage α) (h0 : α ≠ ∅)
    (hl : ∀ β ∈ α, insert β β ∈ α) {N : Set ZFSet.{u}} [TransitiveModel N] (hN : M.carrier ⊆ N)
    (hβ : ∀ β (h : β ∈ α), ThinIn N (I.stage (hα.down h))) : ThinIn N (I.stage hα) := by
  intro A hA hAP hanti
  by_contra hu
  have h1 := aleph1In_mem (M := M.carrier)
  have hαM := hα.mem
  have hd {p} (hp : p ∈ A) := (mem_fsDomain hαM).mp (hAP hp)
  have hds {p} (hp : p ∈ A) : dom p ⊆ α := fun γ hγ ↦ by
    obtain ⟨η, hη⟩ := mem_dom.mp hγ
    exact (ZFSet.pair_mem_prod.mp ((hd hp).2.1 hη)).1
  have hfin {p} (hp : p ∈ A) : IsFiniteIn N (dom p) := by
    obtain ⟨n, f, hf, h⟩ := (hd hp).2.2.2
    exact ⟨n, f, hN hf, h⟩
  -- the conditions in an antichain with incompatible restrictions are countably many
  have small {B β : ZFSet.{u}} (hB : B ∈ N) (hBA : B ⊆ A) (hβα : β ∈ α)
      (hdis : ∀ p ∈ B, ∀ q ∈ B, p ≠ q → ∀ γ, γ ∈ dom p → γ ∈ dom q → γ ∈ β) :
      IsCountableIn N B := by
    have hβM := (hα.down hβα).mem
    have hr {p} (hp : p ∈ B) : restrict p β ∈ fsDomain M.carrier β :=
      restrict_mem_fsDomain hαM hβM (hα.ord.isTransitive _ hβα) (hAP (hBA hp))
    have key {p q} (hp : p ∈ B) (hq : q ∈ B)
        (h : (I.stage (hα.down hβα)).Compat (restrict p β) (restrict q β)) : p = q := by
      by_contra hne
      exact hanti p (hBA hp) q (hBA hq) hne (hI.compat_of_disjoint α hα β hβα p (hAP (hBA hp)) q
        (hAP (hBA hq)) (hdis p hp q hq hne) h)
    let R (p q : ZFSet.{u}) := p ∈ fsDomain M.carrier α ∧ Res M.carrier β p q
    have hR : Definable2 N R := by
      have hDN := hN (fsDomain_mem hαM)
      have hβN := hN hβM
      have h1N := hN h1
      unfold R Res
      zfdef
    let C := ZFSet.sep (fun q ↦ ∃ p ∈ B, R p q) (fsDomain M.carrier β)
    have hC : C ∈ N := by
      have hDN := hN (fsDomain_mem hαM)
      exact sep_mem_of_definable (by zfdef [hR]) (hN (fsDomain_mem hβM))
    have hRr {p q} (h : R p q) : q = restrict p β := (res_iff hαM h.1).mp h.2
    refine SouslinPair.countable_of_relation hB hC (hβ β hβα C hC ZFSet.sep_subset
      fun x hx y hy hne hc ↦ hne ?_) hR (fun p hp ↦ ?_) fun p hp q hq x hx h h' ↦ ?_
    · obtain ⟨-, p, hp, h⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨-, q, hq, h'⟩ := ZFSet.mem_sep.mp hy
      obtain rfl := hRr h
      obtain rfl := hRr h'
      rw [key hp hq hc]
    · have h : R p (restrict p β) := ⟨hAP (hBA hp), (res_iff hαM (hAP (hBA hp))).mpr rfl⟩
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hr hp, p, hp, h⟩, h⟩
    · obtain rfl := hRr h
      have hq' := hr hp
      exact key hp hq (hRr h' ▸ ⟨_, hq', I.le_refl β (hα.down hβα) _ hq',
        I.le_refl β (hα.down hβα) _ hq'⟩)
  have bound {d : ZFSet.{u}} (hdα : d ⊆ α) (hdf : IsFiniteIn N d) : ∃ β ∈ α, d ⊆ β :=
    lma_exists_bound_finite_subset_limit hα.ord h0 hl hdα hdf
  -- the supports
  let D' (d p : ZFSet.{u}) := (∀ γ ∈ d, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ d
  have hDe {d p} : D' d p ↔ d = dom p :=
    ⟨fun h ↦ ZFSet.ext fun γ ↦ ⟨h.1 γ, h.2 γ⟩, fun h ↦ h ▸ ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩
  have hD' : Definable2 N D' := by
    have h0 := empty_mem N
    simp only [D']
    zfdef
  let D := ZFSet.sep (fun d ↦ ∃ p ∈ A, D' d p) (powersetIn N α)
  have hαN := hN hαM
  have hD : D ∈ N := sep_mem_of_definable (by zfdef [hD']) (powersetIn_mem hαN)
  have hDm {d} : d ∈ D ↔ ∃ p ∈ A, d = dom p := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, p, hp, h⟩ ↦ ⟨p, hp, hDe.mp h⟩, fun ⟨p, hp, h⟩ ↦
      ⟨(mem_powersetIn hαN).mpr ⟨?_, h ▸ hds hp⟩, p, hp, hDe.mpr h⟩⟩
    exact h ▸ dom_mem (trans hA hp)
  by_cases hDc : IsCountableIn N D
  · -- countably many supports, and each support belongs to countably many conditions
    let U (d : ZFSet.{u}) := ZFSet.sep (fun p ↦ D' d p) A
    have hU {d} (hd : d ∈ N) : U d ∈ N := sep_mem_of_definable (by zfdef [hD']) hA
    let 𝒰 := ZFSet.sep (fun B ↦ ∃ d ∈ D, ∀ p ∈ A, p ∈ B ↔ D' d p) (powersetIn N A)
    have h𝒰 : 𝒰 ∈ N := sep_mem_of_definable (by zfdef [hD']) (powersetIn_mem hA)
    have h𝒰m {B} (hB : B ∈ 𝒰) : ∃ d ∈ D, B = U d := by
      obtain ⟨hB, d, hd, h⟩ := ZFSet.mem_sep.mp hB
      have hBs := ((mem_powersetIn hA).mp hB).2
      exact ⟨d, hd, ZFSet.ext fun p ↦ ⟨fun hp ↦ ZFSet.mem_sep.mpr ⟨hBs hp, (h p (hBs hp)).mp hp⟩,
        fun hp ↦ (h p (ZFSet.mem_sep.mp hp).1).mpr (ZFSet.mem_sep.mp hp).2⟩⟩
    have hs : ZFSet.sUnion 𝒰 ∈ N := sUnion_mem h𝒰
    refine hu (isCountableIn_of_subset hA hs (fun p hp ↦ ?_)
      (isCountableIn_sUnion_of_isCountableIn h𝒰 ?_ fun B hB ↦ ?_))
    · have hpD : dom p ∈ D := hDm.mpr ⟨p, hp, rfl⟩
      refine ZFSet.mem_sUnion.mpr ⟨U (dom p), ZFSet.mem_sep.mpr ⟨(mem_powersetIn hA).mpr
        ⟨hU (trans hD hpD), ZFSet.sep_subset⟩, _, hpD, fun q hq ↦ ?_⟩,
        ZFSet.mem_sep.mpr ⟨hp, hDe.mpr rfl⟩⟩
      exact ZFSet.mem_sep.trans (and_iff_right hq)
    · refine SouslinPair.countable_of_relation (R := fun B d ↦ ∀ p ∈ A, p ∈ B ↔ D' d p) h𝒰 hD hDc
        (by zfdef [hD']) (fun B hB ↦ (ZFSet.mem_sep.mp hB).2) fun B hB C hC d _ h h' ↦ ?_
      have hBs := ((mem_powersetIn hA).mp (ZFSet.mem_sep.mp hB).1).2
      have hCs := ((mem_powersetIn hA).mp (ZFSet.mem_sep.mp hC).1).2
      exact ZFSet.ext fun p ↦ ⟨fun hp ↦ (h' p (hBs hp)).mpr ((h p (hBs hp)).mp hp),
        fun hp ↦ (h p (hCs hp)).mpr ((h' p (hCs hp)).mp hp)⟩
    · obtain ⟨d, hd, rfl⟩ := h𝒰m hB
      obtain ⟨p, hp, rfl⟩ := hDm.mp hd
      obtain ⟨β, hβα, hs⟩ := bound (hds hp) (hfin hp)
      exact small (hU (trans hD hd)) ZFSet.sep_subset hβα fun q hq _ _ _ γ hγ _ ↦
        hs (hDe.mp (ZFSet.mem_sep.mp hq).2 ▸ hγ)
  · -- a Δ-system of supports
    obtain ⟨B, hB, hBD, hBu, r, hr, hΔ⟩ := delta_system_lemma hD hDc fun d hd ↦ by
      obtain ⟨p, hp, rfl⟩ := hDm.mp hd
      exact hfin hp
    obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hB hA (P := D') hD' fun d hd ↦ by
      obtain ⟨p, hp, h⟩ := hDm.mp (hBD hd)
      exact ⟨p, hp, hDe.mpr h⟩
    have hFn := isFunction_of_isFunc hFf
    let C := ZFSet.sep (fun p ↦ ∃ d ∈ B, ZFSet.pair d p ∈ F) A
    have hC : C ∈ N := sep_mem_of_definable (by zfdef) hA
    have hCd {p d} (hd : d ∈ B) (h : ZFSet.pair d p ∈ F) : d = dom p := by
      have := hFs d hd
      rw [apply_eq_of_mem hFn h] at this
      exact hDe.mp this
    -- the root
    have hroot : r ⊆ α ∧ IsFiniteIn N r := by
      by_contra hno
      refine hBu ?_
      rcases ZFSet.eq_empty_or_nonempty B with rfl | ⟨d, hd⟩
      · exact isCountableIn_empty
      refine isCountableIn_of_subset hB (singleton_mem (trans hB hd)) (fun d' hd' ↦ ?_)
        (isCountableIn_singleton (trans hB hd))
      by_contra hne
      have he := hΔ d' hd' d hd fun h ↦ hne (ZFSet.mem_singleton.mpr h)
      obtain ⟨p, hp, rfl⟩ := hDm.mp (hBD hd)
      have hs : r ⊆ dom p := fun γ hγ ↦ (ZFSet.mem_inter.mp (he ▸ hγ)).2
      exact hno ⟨fun _ h ↦ hds hp (hs h), isFiniteIn_of_subset hr (trans hB hd) hs (hfin hp)⟩
    obtain ⟨β, hβα, hrβ⟩ := bound hroot.1 hroot.2
    have hCc := small hC ZFSet.sep_subset hβα fun p hp q hq hne γ hγ hγ' ↦ by
      obtain ⟨-, d, hd, h⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨-, e, he, h'⟩ := ZFSet.mem_sep.mp hq
      have hde : d ≠ e := fun h'' ↦ hne (hFn.2 _ _ _ h (h'' ▸ h'))
      exact hrβ (hΔ d hd e he hde ▸ ZFSet.mem_inter.mpr ⟨hCd hd h ▸ hγ, hCd he h' ▸ hγ'⟩)
    refine hBu (SouslinPair.countable_of_relation (R := fun d p ↦ ZFSet.pair d p ∈ F) hB hC hCc
      (by zfdef) (fun d hd ↦ ?_) fun d hd e he p _ h h' ↦ (hCd hd h).trans (hCd he h').symm)
    obtain ⟨p, hp, -⟩ := hFf.2 d hd
    exact ⟨p, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hFf.1 hp)).2, d, hd, hp⟩, hp⟩

/-- The names of the bookkeeping function. -/
theorem book_mem_names (I : IterationData M) (hβ : β ∈ I.len) :
    apply I.book β ∈ iterNames M.carrier I.len := apply_mem_codomain I.book_func hβ

/-- The iterand of a nontrivial stage. -/
noncomputable def iterand (I : IterationData M) (hI : I.Lawful) (hβ : β ∈ I.len)
    (hg : I.Good β (apply I.book β))
    {K : Set ZFSet.{u}} (hK : IsGeneric (I.stage (isStage_of_mem hβ)) K) :
    ForcingPoset (M.extend _ hK).carrier :=
  ((hI.good_iff β hβ _ (I.book_mem_names hβ)).mp hg K hK).poset
    (subset_genericExtension _ hK.one_mem aleph1In_mem)
    (fsEvalRel_mem_of_iterNames I.len_mem (N := (M.extend _ hK).carrier)
      (subset_genericExtension _ hK.one_mem)
      (I.book_mem_names hβ) (genericSet_mem_genericExtension _ hK.toIsFilter))
    ZFSet.sep_subset (omega_subset_aleph1In ZFSet.omega_zero)

/-- At all nontrivial stages, the product of the iterand with `T` is ccc in the extension by the
previous stages. -/
def StagesProdCCC (I : IterationData M) (T : ForcingPoset M.carrier) : Prop :=
  ∀ (hI : I.Lawful) (β : ZFSet.{u}) (hβ : β ∈ I.len) (hg : I.Good β (apply I.book β))
    (K : Set ZFSet.{u}) (hK : IsGeneric (I.stage (isStage_of_mem hβ)) K),
    HasCCC (M.extend _ hK).carrier (b3ProdPoset (I.iterand hI hβ hg hK)
      (T.lift (subset_genericExtension _ hK.one_mem)))

variable {T : ForcingPoset M.carrier}

/-- Conditions with compatible restrictions and compatible values at `β` are compatible. -/
private theorem compat_of_value (hI : I.Lawful) (hβ : β ∈ I.len) (hi : I.IsStage (insert β β))
    {K : Set ZFSet.{u}} (hK : IsGeneric (I.stage (isStage_of_mem hβ)) K)
    {p q η η' : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier (insert β β))
    (hq : q ∈ fsDomain M.carrier (insert β β)) (hpK : restrict p β ∈ K) (hqK : restrict q β ∈ K)
    (hη : β ∈ dom p → apply p β = η) (hη' : β ∈ dom q → apply q β = η')
    (hg : I.Good β (apply I.book β) → ∃ ζ ∈ aleph1In M.carrier, ∀ x ∈ ({η, η'} : ZFSet.{u}),
      ZFSet.pair ζ x ∈ I.eval (isStage_of_mem hβ) (apply I.book β) K) :
    (I.stage hi).Compat p q := by
  let P := I.stage (isStage_of_mem hβ)
  obtain ⟨u, hu, hup, huq⟩ := hK.directed hpK hqK
  by_cases hd : β ∈ dom p ∧ β ∈ dom q
  swap
  · have hds {p} (hp : p ∈ fsDomain M.carrier (insert β β)) {γ} (hγ : γ ∈ dom p) :
        γ ∈ insert β β := by
      obtain ⟨η, hη⟩ := mem_dom.mp hγ
      exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain hi.mem).mp hp).2.1 hη)).1
    refine hI.compat_of_disjoint _ hi β (ZFSet.mem_insert _ _) p hp q hq (fun γ h h' ↦ ?_)
      ⟨u, hK.subset hu, hup, huq⟩
    rcases ZFSet.mem_insert_iff.mp (hds hp h) with rfl | hγ
    exacts [(hd ⟨h, h'⟩).elim, hγ]
  obtain ⟨hd, hd'⟩ := hd
  by_cases hG : I.Good β (apply I.book β)
  · obtain ⟨ζ, hζ, h⟩ := hg hG
    obtain ⟨-, -, t, ht, htK⟩ := mem_fsEvalRel.mp (h η (by simp))
    obtain ⟨-, -, s, hs, hsK⟩ := mem_fsEvalRel.mp (h η' (by simp))
    have htK := (mem_genericSet hK.subset).mp htK
    have hsK := (mem_genericSet hK.subset).mp hsK
    obtain ⟨v, hv, hvt, hvs⟩ := hK.directed htK hsK
    obtain ⟨w, hw, hwu, hwv⟩ := hK.directed hu hv
    refine hI.compat_succ β hβ hi p hp q hq hd hd' w (hK.subset hw) ζ hζ (P.le_trans hwu hup)
      (P.le_trans hwu huq) fun _ ↦ ⟨?_, ?_⟩
    · rw [hη hd]
      exact fun r hr hrw ↦ ⟨r, hr, P.le_refl r hr, t, ht, hK.subset htK,
        P.le_trans hrw (P.le_trans hwv hvt)⟩
    · rw [hη' hd']
      exact fun r hr hrw ↦ ⟨r, hr, P.le_refl r hr, s, hs, hK.subset hsK,
        P.le_trans hrw (P.le_trans hwv hvs)⟩
  · exact hI.compat_succ β hβ hi p hp q hq hd hd' u (hK.subset hu) ∅
      (omega_subset_aleph1In ZFSet.omega_zero) hup huq fun h ↦ (hG h).elim

/-- The boundedness argument for the successor step. The set of indices of the members of an
antichain whose restrictions belong to a generic filter is bounded. -/
private theorem succ_bounded (hI : I.Lawful) (hst : I.StagesProdCCC T) (hβ : β ∈ I.len)
    (hi : I.IsStage (insert β β))
    (hP : HasCCC M.carrier
      (b3ProdPoset (I.stage (isStage_of_mem hβ)) T))
    {A e f : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hanti : (b3ProdPoset (I.stage hi) T).IsAntichain A)
    (he : e ∈ M.carrier) (hei : IsInjection (aleph1In M.carrier) A e)
    (hfs : ∀ ξ y, ZFSet.pair ξ y ∈ f → ∃ p ∈ fsDomain M.carrier (insert β β), ∃ t ∈ T.P,
      ZFSet.pair ξ (ZFSet.pair p t) ∈ e ∧ y = ZFSet.pair (restrict p β) t)
    {H : Set ZFSet.{u}} (hH : IsGeneric (b3ProdPoset
      (I.stage (isStage_of_mem hβ)) T) H) :
    ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ∀ y, ZFSet.pair ξ y ∈ f →
      y ∉ H := by
  let P := I.stage (isStage_of_mem hβ)
  let K : Set ZFSet.{u} := {p | ∃ t ∈ T.P, ZFSet.pair p t ∈ H}
  have hK : IsGeneric P K := (b3ProdPoset_fst_generic hH).1
  let M₁ := M.extend P hK
  have h01 : M.carrier ⊆ M₁.carrier := subset_genericExtension P hK.one_mem
  let T₁ : ForcingPoset M₁.carrier := T.lift h01
  let b : Set ZFSet.{u} := {t | ∃ p ∈ P.P, ZFSet.pair p t ∈ H}
  have hb : IsGeneric T₁ b := b3ProdPoset_snd_generic hH hK rfl
  have hPc : HasCCC M.carrier P := hI.hasCCC β _
  have hTt : ThinIn M₁.carrier T := thinIn_of_prod_hasCCC hPc (prod_hasCCC_comm hP) hK
  have hT₁ : HasCCC M₁.carrier T₁ := fun A hA h ↦ hTt A hA h.1 h.2
  let L := (M₁.extend T₁ hb).carrier
  have h1L : M₁.carrier ⊆ L := subset_genericExtension T₁ hb.one_mem
  have h0L : M.carrier ⊆ L := h01.trans h1L
  have hω : aleph1In L = aleph1In M.carrier :=
    (ccc_aleph1In_eq M₁ T₁ hT₁ hb).trans (ccc_aleph1In_eq M P hPc hK)
  have h1 := aleph1In_mem (M := M.carrier)
  have hβM : β ∈ M.carrier := M.model.trans I.len_mem hβ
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
      (h' : W ξ' η') (hg : I.Good β (apply I.book β) →
        ∃ ζ ∈ aleph1In M.carrier, ∀ x ∈ ({η, η'} : ZFSet.{u}), ZFSet.pair ζ x ∈
          I.eval (isStage_of_mem hβ) (apply I.book β) K) : ξ = ξ' := by
    obtain ⟨p, hp, t, ht, hA₁, he₁, hpK, hη, -⟩ := hval h
    obtain ⟨p', hp', t', ht', hA₂, he₂, hpK', hη', -⟩ := hval h'
    have he : ZFSet.pair p t = ZFSet.pair p' t' := by
      by_contra hne
      have htT : t ∈ T.P := hb.subset ht
      have htT' : t' ∈ T.P := hb.subset ht'
      have hcT : T.Compat t t' := hb.compat ht ht'
      have hcP := compat_of_value hI hβ hi hK hp hp' hpK hpK' hη hη' hg
      exact hanti.2 _ hA₁ _ hA₂ hne ((b3ProdPoset_compat_iff hp htT hp' htT').mpr ⟨hcP, hcT⟩)
    exact hei.2 ξ hξ ξ' hξ' _ hA₁ he₁ (he ▸ he₂)
  let J₀ := ZFSet.sep (fun ξ ↦ ∃ η ∈ aleph1In M.carrier, W ξ η) (aleph1In M.carrier)
  have hJ₀ : J₀ ∈ L := sep_mem_of_definable ((DefinablePred.bex_const trans (h0L h1)
    (hW.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) (h0L h1)
  have hIc : IsCountableIn L J₀ := by
    by_cases hG : I.Good β (apply I.book β)
    · let Q := I.iterand hI hβ hG hK
      have hQ : ThinIn L Q := thinIn_of_prod_hasCCC (M := M₁) hT₁ (hst hI β hβ hG K hK) hb
      have hJ : ZFSet.sep (fun η ↦ ∃ ξ ∈ aleph1In M.carrier, W ξ η) (aleph1In M.carrier) ∈ L :=
        sep_mem_of_definable ((DefinablePred.bex_const trans (h0L h1)
          (hW.reindex (fun | 0 => 0 | _ => 1))).of_iff fun _ _ ↦ Iff.rfl) (h0L h1)
      refine SouslinPair.countable_of_relation hJ₀ hJ (hQ _ hJ ZFSet.sep_subset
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
    · rcases ZFSet.eq_empty_or_nonempty J₀ with h0 | ⟨ξ, hξ⟩
      · rw [h0]
        exact isCountableIn_empty
      have hξL : ξ ∈ L := trans hJ₀ hξ
      refine isCountableIn_of_subset hJ₀ (singleton_mem hξL) (fun ξ' hξ' ↦ ?_)
        (isCountableIn_singleton hξL)
      obtain ⟨hξ, η, -, h⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨hξ', η', -, h'⟩ := ZFSet.mem_sep.mp hξ'
      exact ZFSet.mem_singleton.mpr (key hξ' hξ h' h fun h ↦ (hG h).elim)
  obtain ⟨γ, hγ, hγI⟩ := exists_bound_of_isCountableIn_aleph1 hJ₀ (hω.symm ▸ ZFSet.sep_subset) hIc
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

private theorem prod_hasCCC_succ (hI : I.Lawful) (hst : I.StagesProdCCC T) (hβ : β ∈ I.len)
    (hi : I.IsStage (insert β β))
    (hP : HasCCC M.carrier
      (b3ProdPoset (I.stage (isStage_of_mem hβ)) T)) :
    HasCCC M.carrier (b3ProdPoset (I.stage hi) T) := by
  intro A hA hanti
  by_contra hu
  let P := I.stage (isStage_of_mem hβ)
  have h1 := aleph1In_mem (M := M.carrier)
  have hβM : β ∈ M.carrier := M.model.trans I.len_mem hβ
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
  · obtain ⟨γ, hγ, h⟩ := succ_bounded hI hst hβ hi hP hA hanti he hei (fun ξ y hy ↦ by
      obtain ⟨-, -, x, -, hx, p, hp, t, ht, rfl, q, -, rfl, hr⟩ := (hfm ξ y).mp hy
      obtain rfl := (res_iff hiM hp).mp hr
      exact ⟨p, hp, t, ht, hx, rfl⟩) hH
    exact ⟨γ, hγ, fun ξ hξ hγξ y _ hy ↦ h ξ hξ hγξ y hy⟩

/-- **Products with iterations.** If `T` is ccc and the products of the iterands with `T` are ccc at
the nontrivial stages, then the products of the stages of the iteration with `T` are ccc. -/
theorem prod_hasCCC (hI : I.Lawful) (hT : HasCCC M.carrier T) (hst : I.StagesProdCCC T) :
    ∀ (α : ZFSet.{u}) (hα : I.IsStage α), HasCCC M.carrier (b3ProdPoset (I.stage hα) T) := by
  intro α
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  intro hα
  by_cases h0 : α = ∅
  · subst h0
    have hz {p} (hp : p ∈ (I.stage hα).P) : p = ∅ := by
      have hs := ((mem_fsDomain (empty_mem M.carrier)).mp hp).2.1
      refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
      obtain ⟨γ, hγ, -⟩ := ZFSet.mem_prod.mp (hs hz)
      exact ZFSet.notMem_empty _ hγ
    refine prod_hasCCC_of_thinIn hT fun H hH A hA hAP h ↦ ?_
    refine isCountableIn_of_subset hA (singleton_mem (empty_mem _)) (fun x hx ↦ ?_)
      (isCountableIn_singleton (empty_mem _))
    exact ZFSet.mem_singleton.mpr (hz (hAP hx))
  by_cases hl : ∀ β ∈ α, insert β β ∈ α
  · exact prod_hasCCC_of_thinIn hT fun H hH ↦ thinIn_limit hI hα h0 hl
      (subset_genericExtension T hH.one_mem) fun β hβ ↦
        thinIn_of_prod_hasCCC hT (ih β hβ (hα.down hβ)) hH
  push Not at hl
  obtain ⟨β, hβ, hn⟩ := hl
  have hio : ZFSet.IsOrdinal (insert β β) := ZFSet.isOrdinal_succ (hα.ord.mem hβ)
  obtain rfl : α = insert β β := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hio hα.ord with h | h | h
    · exact (hn h).elim
    · exact h.symm
    · rcases ZFSet.mem_insert_iff.mp h with h | h
      exacts [(ZFSet.mem_irrefl β (h ▸ hβ)).elim, (ZFSet.mem_asymm hβ h).elim]
  exact prod_hasCCC_succ hI hst (hα.sub hβ) hα (ih β hβ _)

/-- The name `F` and the name for its twist are good at the stage `α`. For the names of preorders
this says that the product with the coded poset is ccc. -/
def TwistGood (I : IterationData M) (Λ α F : ZFSet.{u}) : Prop :=
  I.Good α F ∧ ∃ F₂ ∈ iterNames M.carrier I.len, IsTwistName M.carrier Λ F F₂ ∧ I.Good α F₂

/-- If the name for the twist is good at all nontrivial stages, then the products of the iterands
with the coded poset are ccc. -/
theorem stagesProdCCC_of_twistGood {θ Λ : ZFSet.{u}} {f g : ZFSet.{u} → ZFSet.{u}}
    (hC : IsCode T θ Λ f g) (h : ∀ β ∈ I.len, I.Good β (apply I.book β) →
      I.TwistGood Λ β (apply I.book β)) : I.StagesProdCCC T := by
  intro hI β hβ hg K hK
  obtain ⟨-, F, hF, ht, hG⟩ := h β hβ hg
  have h1 := aleph1In_mem (M := M.carrier)
  let P := I.stage (isStage_of_mem hβ)
  have hMK : M.carrier ⊆ (M.extend P hK).carrier := subset_genericExtension P hK.one_mem
  let Q := I.iterand hI hβ hg hK
  have hcc := ((hI.good_iff β hβ F hF).mp hG K hK).2.2.2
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
  refine hC.prod_hasCCC hMK (Q := Q) (R := I.eval (isStage_of_mem hβ) (apply I.book β) K) hid
    hidf (fun q hq ↦ ⟨q, hq, hida q hq⟩) (fun ξ hξ η hη ↦ ?_) ?_
  · rw [hida ξ hξ, hida η hη]
    exact Iff.rfl
  · rw [← fsEvalRel_isTwistName ht]
    exact hcc

end TopologyByExample.Forcing.CoherentTree.IterationData
