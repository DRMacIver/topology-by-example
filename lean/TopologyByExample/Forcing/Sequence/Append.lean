/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Definability.Restrict
public import TopologyByExample.Forcing.Satisfaction.Basic

/-!
# Appending a term to a sequence

An extension by a single term works for every ordinal domain and any set of values.
For sequences in `ω^{<ω}` we also compare initial segments.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
The general extension lemma adapts the proof from `HigherSouslin.Sequences`.
The shared extension and restriction lemmas were written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

namespace TopologyByExample.Forcing

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section

/-- Append the value `k` at the index `dom t` of a sequence `t`. -/
def snoc (t k : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (dom t) k) t

theorem mem_snoc {t k x : ZFSet.{u}} : x ∈ snoc t k ↔ x = ZFSet.pair (dom t) k ∨ x ∈ t :=
  ZFSet.mem_insert_iff

theorem subset_snoc (t k : ZFSet.{u}) : t ⊆ snoc t k := fun _ hx =>
  mem_snoc.mpr (Or.inr hx)

theorem snoc_mem_of_mem {t k : ZFSet.{u}} (ht : t ∈ M) (hk : k ∈ M) : snoc t k ∈ M :=
  TransitiveModel.insert_mem (TransitiveModel.pair_mem (dom_mem ht) hk) ht

/-- The last value can be read off even if the original set was not a function. -/
theorem snoc_right_injective (t : ZFSet.{u}) : Function.Injective (snoc t) := by
  intro i j h
  have hp : ZFSet.pair (dom t) i ∈ snoc t j := h ▸ mem_snoc.mpr (Or.inl rfl)
  rcases mem_snoc.mp hp with he | he
  · exact (ZFSet.pair_inj.mp he).2
  exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨_, he⟩)).elim

/-- The new domain is the successor of the old one. -/
theorem isFunc_snoc {β u b A : ZFSet.{u}}
    (hu : ZFSet.IsFunc β A u) (hb : b ∈ A) :
    ZFSet.IsFunc (zfSucc β) A (snoc u b) := by
  have hdom : dom u = β := dom_eq_of_isFunc hu
  refine ⟨fun z hz => ?_, fun x hx => ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
    · rw [hdom]
      exact ZFSet.pair_mem_prod.mpr ⟨mem_zfSucc_self β, hb⟩
    · obtain ⟨x, hx, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hzu)
      exact ZFSet.pair_mem_prod.mpr ⟨mem_zfSucc.mpr (Or.inr hx), hc⟩
  · rcases mem_zfSucc.mp hx with rfl | hxβ
    · refine ⟨b, ZFSet.mem_insert_iff.mpr (Or.inl (by rw [hdom])), fun y hy => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy with heq | hyu
      · exact (ZFSet.pair_inj.mp heq).2
      · exact (ZFSet.mem_irrefl x (ZFSet.pair_mem_prod.mp (hu.1 hyu)).1).elim
    · obtain ⟨y, hxy, huniq⟩ := hu.2 x hxβ
      refine ⟨y, ZFSet.mem_insert_iff.mpr (Or.inr hxy), fun y' hy' => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy' with heq | hy'u
      · rw [hdom] at heq
        exact (ZFSet.mem_irrefl β ((ZFSet.pair_inj.mp heq).1 ▸ hxβ)).elim
      · exact huniq y' hy'u

theorem dom_snoc_of_isFunc {β u b A : ZFSet.{u}}
    (hu : ZFSet.IsFunc β A u) (hb : b ∈ A) :
    dom (snoc u b) = zfSucc β :=
  dom_eq_of_isFunc (isFunc_snoc hu hb)

theorem restrict_snoc_of_isFunc {β u b A : ZFSet.{u}}
    (hu : ZFSet.IsFunc β A u) :
    restrict (snoc u b) β = u := by
  have hdom : dom u = β := dom_eq_of_isFunc hu
  ext z
  rw [mem_restrict]
  constructor
  · rintro ⟨hz, x, hxβ, y, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hz with heq | hzu
    · rw [hdom] at heq
      exact (ZFSet.mem_irrefl β ((ZFSet.pair_inj.mp heq).1 ▸ hxβ)).elim
    · exact hzu
  · intro hzu
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hu.1 hzu)
    exact ⟨ZFSet.mem_insert_iff.mpr (Or.inr hzu), x, hx, y, rfl⟩

theorem restrict_snoc_of_mem {β γ t k A : ZFSet.{u}} (ho : ZFSet.IsOrdinal β)
    (ht : ZFSet.IsFunc β A t) (hγ : γ ∈ β) :
    restrict (snoc t k) γ = restrict t γ := by
  rw [← restrict_restrict_of_subset (p := snoc t k) (ho.isTransitive _ hγ),
    restrict_snoc_of_isFunc ht]

theorem finSeqs_dom_mem_omega {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u}) :
    dom t ∈ ZFSet.omega.{u} := by
  obtain ⟨n, hnW, htF⟩ := mem_finSeqs.mp ht
  rwa [dom_eq_of_isFunc htF]

theorem finSeqs_isFunc_dom {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u}) :
    ZFSet.IsFunc (dom t) ZFSet.omega.{u} t := by
  obtain ⟨n, _, htF⟩ := mem_finSeqs.mp ht
  rwa [dom_eq_of_isFunc htF]

theorem finSeqs_isFunction {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u}) :
    IsFunction t :=
  isFunction_of_isFunc (finSeqs_isFunc_dom ht)

theorem finSeqs_apply_mem_omega {t m : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hm : m ∈ dom t) : apply t m ∈ ZFSet.omega.{u} :=
  apply_mem_codomain (finSeqs_isFunc_dom ht) hm

/-- Restricting the length of a finite sequence works over any alphabet. -/
theorem restrict_mem_finSeqs {A t m : ZFSet.{u}} (ht : t ∈ finSeqs A)
    (hm : m ⊆ dom t) (hmW : m ∈ ZFSet.omega.{u}) : restrict t m ∈ finSeqs A := by
  obtain ⟨n, -, hf⟩ := mem_finSeqs.mp ht
  exact mem_finSeqs.mpr ⟨m, hmW, isFunc_restrict_of_subset hf (dom_eq_of_isFunc hf ▸ hm)⟩

theorem dom_restrict_of_subset {t m : ZFSet.{u}} (hm : m ⊆ dom t) :
    dom (restrict t m) = m := by
  rw [dom_restrict]
  ext x; rw [ZFSet.mem_inter]; exact ⟨fun h => h.2, fun hx => ⟨hm hx, hx⟩⟩

theorem finSeqs_restrict_self {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u}) :
    restrict t (dom t) = t := by
  ext pr; rw [mem_restrict]
  constructor
  · exact fun h => h.1
  · intro hpr
    obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction ht).1 pr hpr
    exact ⟨hpr, a, mem_dom.mpr ⟨b, hpr⟩, b, rfl⟩

theorem finSeqs_restrict_subset {s t : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega.{u})
    (ht : t ∈ finSeqs ZFSet.omega.{u}) (hst : s ⊆ t) :
    restrict t (dom s) = s := by
  have hsF := finSeqs_isFunction hs
  have htF := finSeqs_isFunction ht
  ext pr; rw [mem_restrict]
  constructor
  · rintro ⟨hprt, a, has, b, rfl⟩
    obtain ⟨b', hab'⟩ := mem_dom.mp has
    have hbb : b = b' := htF.2 a b b' hprt (hst hab')
    rwa [hbb]
  · intro hprs
    obtain ⟨a, b, rfl⟩ := hsF.1 pr hprs
    exact ⟨hst hprs, a, mem_dom.mpr ⟨b, hprs⟩, b, rfl⟩

theorem finSeqs_eq_of_subset_dom_eq {s t : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega.{u})
    (ht : t ∈ finSeqs ZFSet.omega.{u}) (hst : s ⊆ t) (hdom : dom s = dom t) : s = t := by
  rw [← finSeqs_restrict_subset hs ht hst, hdom, finSeqs_restrict_self ht]

theorem finSeqs_prefix_linear {s₁ s₂ t : ZFSet.{u}} (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u})
    (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u}) (ht : t ∈ finSeqs ZFSet.omega.{u})
    (h1 : s₁ ⊆ t) (h2 : s₂ ⊆ t) : s₁ ⊆ s₂ ∨ s₂ ⊆ s₁ := by
  have hO1 := isOrdinal_omega.mem (finSeqs_dom_mem_omega hs₁)
  have hO2 := isOrdinal_omega.mem (finSeqs_dom_mem_omega hs₂)
  rcases hO1.subset_total hO2 with hsub | hsub
  · left; intro pr hpr
    have hpr1 := finSeqs_restrict_subset hs₁ ht h1 ▸ hpr
    obtain ⟨hprt, a, ha1, b, rfl⟩ := mem_restrict.mp hpr1
    rw [← finSeqs_restrict_subset hs₂ ht h2]
    exact pair_mem_restrict.mpr ⟨hprt, hsub ha1⟩
  · right; intro pr hpr
    have hpr2 := finSeqs_restrict_subset hs₂ ht h2 ▸ hpr
    obtain ⟨hprt, a, ha2, b, rfl⟩ := mem_restrict.mp hpr2
    rw [← finSeqs_restrict_subset hs₁ ht h1]
    exact pair_mem_restrict.mpr ⟨hprt, hsub ha2⟩

theorem snoc_mem_finSeqs {A t k : ZFSet.{u}} (ht : t ∈ finSeqs A)
    (hk : k ∈ A) : snoc t k ∈ finSeqs A := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp ht
  exact mem_finSeqs.mpr ⟨_, ZFSet.omega_succ hn, isFunc_snoc hf hk⟩

theorem dom_snoc {t k : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hk : k ∈ ZFSet.omega.{u}) : dom (snoc t k) = insert (dom t) (dom t) :=
  dom_snoc_of_isFunc (finSeqs_isFunc_dom ht) hk

theorem apply_snoc_dom {t k : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hk : k ∈ ZFSet.omega.{u}) : apply (snoc t k) (dom t) = k :=
  apply_eq_of_mem (finSeqs_isFunction (snoc_mem_finSeqs ht hk)) (mem_snoc.mpr (Or.inl rfl))

theorem snoc_inj {t k₁ k₂ : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hk₁ : k₁ ∈ ZFSet.omega.{u}) (hk₂ : k₂ ∈ ZFSet.omega.{u})
    (h : snoc t k₁ = snoc t k₂) : k₁ = k₂ := by
  have h1 := apply_snoc_dom ht hk₁
  have h2 := apply_snoc_dom ht hk₂
  rw [h] at h1; exact h1.symm.trans h2

theorem restrict_snoc_dom {t k : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hk : k ∈ ZFSet.omega.{u}) : restrict (snoc t k) (dom t) = t :=
  finSeqs_restrict_subset ht (snoc_mem_finSeqs ht hk) (subset_snoc t k)

theorem subset_snoc_iff {s t k : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega.{u})
    (ht : t ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    s ⊆ snoc t k ↔ s = snoc t k ∨ s ⊆ t := by
  constructor
  · intro hsub
    by_cases hdom : dom t ∈ dom s
    · left
      have hsd : dom s ⊆ insert (dom t) (dom t) :=
        dom_snoc ht hk ▸ finSeqs_subset_dom_of_subset hsub
      have hds : insert (dom t) (dom t) ⊆ dom s := fun x hx => by
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hxt
        · exact hdom
        · exact (isOrdinal_omega.mem (finSeqs_dom_mem_omega hs)).isTransitive _ hdom hxt
      exact finSeqs_eq_of_subset_dom_eq hs (snoc_mem_finSeqs ht hk) hsub
        ((ZFSet.ext fun x => ⟨fun h => hsd h, fun h => hds h⟩).trans (dom_snoc ht hk).symm)
    · right
      intro pr hpr
      rcases mem_snoc.mp (hsub hpr) with rfl | hprt
      · exact (hdom (mem_dom.mpr ⟨k, hpr⟩)).elim
      · exact hprt
  · rintro (rfl | hst)
    · exact fun _ h => h
    · exact fun _ h => subset_snoc t k (hst h)

theorem restrict_succ_eq_snoc {t m : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hm : m ∈ dom t) :
    restrict t (insert m m) = snoc (restrict t m) (apply t m) := by
  have hO := isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)
  have hmsub : m ⊆ dom t := fun x hx => hO.isTransitive _ hm hx
  have hdm : dom (restrict t m) = m := dom_restrict_of_subset hmsub
  ext pr
  rw [mem_restrict, mem_snoc, mem_restrict, hdm]
  constructor
  · rintro ⟨hprt, a, ha, b, rfl⟩
    rcases ZFSet.mem_insert_iff.mp ha with rfl | ham
    · left
      have hba : b = apply t a := (apply_eq_of_mem (finSeqs_isFunction ht) hprt).symm
      rw [hba]
    · right; exact ⟨hprt, a, ham, b, rfl⟩
  · rintro (rfl | ⟨hprt, a, ham, b, rfl⟩)
    · exact ⟨pair_apply_mem (finSeqs_isFunction ht) hm, m, ZFSet.mem_insert _ _, apply t m, rfl⟩
    · exact ⟨hprt, a, ZFSet.mem_insert_of_mem _ ham, b, rfl⟩

theorem exists_snoc_subset_of_ssubset {s t : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega.{u})
    (ht : t ∈ finSeqs ZFSet.omega.{u}) (hst : s ⊆ t) (hne : s ≠ t) :
    dom s ∈ dom t ∧ snoc s (apply t (dom s)) ⊆ t := by
  have hOs := isOrdinal_omega.mem (finSeqs_dom_mem_omega hs)
  have hOt := isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)
  have hds : dom s ⊆ dom t := finSeqs_subset_dom_of_subset hst
  have hmem : dom s ∈ dom t := by
    rcases hOs.mem_trichotomous hOt with hlt | heq | hgt
    · exact hlt
    · exact (hne (finSeqs_eq_of_subset_dom_eq hs ht hst heq)).elim
    · exact (ZFSet.mem_irrefl (dom t) (hds hgt)).elim
  refine ⟨hmem, fun pr hpr => ?_⟩
  rcases mem_snoc.mp hpr with rfl | hprs
  · exact pair_apply_mem (finSeqs_isFunction ht) hmem
  · exact hst hprs

theorem empty_mem_finSeqs_omega : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
    fun _ h => (ZFSet.notMem_empty _ h).elim⟩

end

end TopologyByExample.Forcing
