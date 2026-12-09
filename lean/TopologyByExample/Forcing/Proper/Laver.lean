/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.Basic

/-!
# Laver Forcing is Axiom A and Proper

This file defines Laver forcing `laverPoset M` inside an arbitrary transitive model `M` of ZFC
and proves that it satisfies Baumgartner's Axiom A (`laverPoset_isAxiomA`), and therefore is
proper (`laverPoset_isProper`).

## Main definitions

- `IsLaverStem T s`: `s ∈ T` is the stem of a Laver tree `T ⊆ ω^{<ω}`.
- `IsLaverTree M T`: `T ∈ M` is a Laver tree (prefix-closed subset of `ω^{<ω}` with a stem above
  which every node has infinitely many immediate successors).
- `laverPoset M`: Laver forcing as a `ForcingPoset M`, ordered by inclusion `T' ⊆ T`.
- `IsInitialSuccs T u n f`, `FirstK T u n k`, `KeepNodes T s n`: finite-branching initial
  successor machinery powering the Axiom A orderings `≤_n`.
- `LaverLeAt M n T' T`, `laverLeSeq M`: the Axiom A sequence of partial orders on `laverPoset M`.

## Main theorems

- `laverPoset_isAxiomA`: `IsAxiomAIn M (laverPoset M)`.
- `laverPoset_isProper`: `IsProperIn M (laverPoset M)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Forcing

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Section 1: Finite Sequences in `ω^{<ω}` (`finSeqs ZFSet.omega`) -/

section OmegaFinSeqs

/-- Immediate extension of a finite sequence `t ∈ ω^{<ω}` by `k ∈ ω`. -/
def snoc (t k : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (dom t) k) t

theorem mem_snoc {t k x : ZFSet.{u}} : x ∈ snoc t k ↔ x = ZFSet.pair (dom t) k ∨ x ∈ t :=
  ZFSet.mem_insert_iff

theorem subset_snoc (t k : ZFSet.{u}) : t ⊆ snoc t k := fun _ hx =>
  mem_snoc.mpr (Or.inr hx)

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

theorem restrict_mem_finSeqs {t m : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hm : m ⊆ dom t) (hmW : m ∈ ZFSet.omega.{u}) : restrict t m ∈ finSeqs ZFSet.omega.{u} := by
  have htF := finSeqs_isFunc_dom ht
  refine mem_finSeqs.mpr ⟨m, hmW, fun pr hpr => ?_, fun x hx => ?_⟩
  · obtain ⟨hprt, a, ham, b, rfl⟩ := mem_restrict.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨ham, (ZFSet.pair_mem_prod.mp (htF.1 hprt)).2⟩
  · obtain ⟨y, hxy, huniq⟩ := htF.2 x (hm hx)
    exact ⟨y, pair_mem_restrict.mpr ⟨hxy, hx⟩, fun y' hy' => huniq y' (pair_mem_restrict.mp hy').1⟩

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

theorem finSeqs_subset_dom_of_subset {s t : ZFSet.{u}} (hst : s ⊆ t) : dom s ⊆ dom t :=
  fun _ ha => let ⟨b, hab⟩ := mem_dom.mp ha; mem_dom.mpr ⟨b, hst hab⟩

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

theorem snoc_mem_finSeqs {t k : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hk : k ∈ ZFSet.omega.{u}) : snoc t k ∈ finSeqs ZFSet.omega.{u} := by
  have htF := finSeqs_isFunc_dom ht
  have hdW := finSeqs_dom_mem_omega ht
  refine mem_finSeqs.mpr ⟨insert (dom t) (dom t), ZFSet.omega_succ hdW, fun pr hpr => ?_,
    fun x hx => ?_⟩
  · rcases mem_snoc.mp hpr with rfl | hprt
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hk⟩
    · obtain ⟨a, b, rfl⟩ := (isFunction_of_isFunc htF).1 pr hprt
      obtain ⟨ha, hb⟩ := ZFSet.pair_mem_prod.mp (htF.1 hprt)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ ha, hb⟩
  · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxd
    · refine ⟨k, mem_snoc.mpr (Or.inl rfl), fun y hy => ?_⟩
      rcases mem_snoc.mp hy with heq | hyt
      · exact (ZFSet.pair_inj.mp heq).2
      · exact (ZFSet.mem_irrefl (dom t) (mem_dom.mpr ⟨y, hyt⟩)).elim
    · obtain ⟨y, hxy, huniq⟩ := htF.2 x hxd
      refine ⟨y, mem_snoc.mpr (Or.inr hxy), fun y' hy' => ?_⟩
      rcases mem_snoc.mp hy' with heq | hyt
      · have hxEq : x = dom t := (ZFSet.pair_inj.mp heq).1
        exact (ZFSet.mem_irrefl (dom t) (hxEq ▸ hxd)).elim
      · exact huniq y' hyt

theorem dom_snoc {t k : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u})
    (_hk : k ∈ ZFSet.omega.{u}) : dom (snoc t k) = insert (dom t) (dom t) := by
  have htF := finSeqs_isFunc_dom ht
  ext x; rw [mem_dom, ZFSet.mem_insert_iff]
  constructor
  · rintro ⟨y, hy⟩
    rcases mem_snoc.mp hy with heq | hyt
    · exact Or.inl (ZFSet.pair_inj.mp heq).1
    · exact Or.inr (mem_dom.mpr ⟨y, hyt⟩)
  · rintro (rfl | hxd)
    · exact ⟨k, mem_snoc.mpr (Or.inl rfl)⟩
    · obtain ⟨y, hxy, _⟩ := htF.2 x hxd
      exact ⟨y, mem_snoc.mpr (Or.inr hxy)⟩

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

theorem isCountableIn_finSeqs_omega :
    IsCountableIn M (finSeqs ZFSet.omega.{u}) :=
  hasInjectionIn_finSeqs_card TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h => h) (finSeqs_mem_of_mem TransitiveModel.omega_mem)

theorem empty_mem_finSeqs_omega : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
    fun _ h => (ZFSet.notMem_empty _ h).elim⟩

end OmegaFinSeqs

/-! ## Section 2: Laver Trees and Laver Forcing `laverPoset M` -/

section LaverPoset

/-- `IsLaverStem T s`: `s ∈ T` is the stem of `T` — every node in `T` is comparable with `s`, and
every node in `T` extending `s` has infinitely many immediate successors in `T`. -/
def IsLaverStem (T s : ZFSet.{u}) : Prop :=
  s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
  ∀ t ∈ T, s ⊆ t → ∀ N ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧ snoc t k ∈ T

/-- `IsLaverTree M T`: `T ∈ M` is a prefix-closed subset of `ω^{<ω}` with a stem. -/
def IsLaverTree (M : Set ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  T ∈ M ∧ T ⊆ finSeqs ZFSet.omega.{u} ∧
  (∀ t ∈ T, ∀ m ∈ dom t, restrict t m ∈ T) ∧
  ∃ s, IsLaverStem T s

omit [TransitiveModel M] in
theorem IsLaverTree.prefix_mem {T s t : ZFSet.{u}} (hT : IsLaverTree M T)
    (ht : t ∈ T) (hs : s ∈ finSeqs ZFSet.omega.{u}) (hst : s ⊆ t) : s ∈ T := by
  by_cases hEq : s = t
  · exact hEq ▸ ht
  · have ⟨hdom, _⟩ := exists_snoc_subset_of_ssubset hs (hT.2.1 ht) hst hEq
    rw [← finSeqs_restrict_subset hs (hT.2.1 ht) hst]
    exact hT.2.2.1 t ht (dom s) hdom

theorem IsLaverStem.unique {T s₁ s₂ : ZFSet.{u}}
    (h1 : IsLaverStem T s₁) (hSub : T ⊆ finSeqs ZFSet.omega.{u}) (h2 : IsLaverStem T s₂) :
    s₁ = s₂ := by
  have aux : ∀ a b, IsLaverStem T a → IsLaverStem T b → a ⊆ b → a = b := by
    intro a b ha hb hab
    by_contra hne
    have ⟨hdom, _⟩ := exists_snoc_subset_of_ssubset (hSub ha.1) (hSub hb.1) hab hne
    let k₀ := apply b (dom a)
    have hk₀W : k₀ ∈ ZFSet.omega.{u} := finSeqs_apply_mem_omega (hSub hb.1) hdom
    obtain ⟨k, hkW, hkGt, hsnocT⟩ := ha.2.2 a ha.1 (fun _ h => h) k₀ hk₀W
    have hkne : k ≠ k₀ := fun h => ZFSet.mem_irrefl k₀ (h ▸ hkGt)
    rcases hb.2.1 (snoc a k) hsnocT with hle | hge
    · have hpair : ZFSet.pair (dom a) k ∈ b := hle (mem_snoc.mpr (Or.inl rfl))
      exact hkne (apply_eq_of_mem (finSeqs_isFunction (hSub hb.1)) hpair).symm
    · have hpair : ZFSet.pair (dom a) k₀ ∈ snoc a k :=
        hge (pair_apply_mem (finSeqs_isFunction (hSub hb.1)) hdom)
      have heq := apply_eq_of_mem (finSeqs_isFunction (snoc_mem_finSeqs (hSub ha.1) hkW)) hpair
      rw [apply_snoc_dom (hSub ha.1) hkW] at heq
      exact hkne heq
  rcases h1.2.1 s₂ h2.1 with hle | hge
  · exact (aux s₂ s₁ h2 h1 hle).symm
  · exact aux s₁ s₂ h1 h2 hge

theorem IsLaverStem.subset_of_tree_subset {T' T s' s : ZFSet.{u}}
    (hs' : IsLaverStem T' s') (hSub : T ⊆ finSeqs ZFSet.omega.{u}) (hTT : T' ⊆ T)
    (hs : IsLaverStem T s) : s ⊆ s' := by
  rcases hs.2.1 s' (hTT hs'.1) with hle | hge
  · by_cases hEq : s' = s
    · exact hEq ▸ fun _ h => h
    · have ⟨hdom, _⟩ := exists_snoc_subset_of_ssubset (hSub (hTT hs'.1)) (hSub hs.1) hle hEq
      let k₀ := apply s (dom s')
      have hk₀W : k₀ ∈ ZFSet.omega.{u} := finSeqs_apply_mem_omega (hSub hs.1) hdom
      obtain ⟨k, hkW, hkGt, hsnocT'⟩ := hs'.2.2 s' hs'.1 (fun _ h => h) k₀ hk₀W
      have hkne : k ≠ k₀ := fun h => ZFSet.mem_irrefl k₀ (h ▸ hkGt)
      rcases hs.2.1 (snoc s' k) (hTT hsnocT') with h1 | h2
      · have hpair : ZFSet.pair (dom s') k ∈ s := h1 (mem_snoc.mpr (Or.inl rfl))
        exact (hkne (apply_eq_of_mem (finSeqs_isFunction (hSub hs.1)) hpair).symm).elim
      · have hpair : ZFSet.pair (dom s') k₀ ∈ snoc s' k :=
          h2 (pair_apply_mem (finSeqs_isFunction (hSub hs.1)) hdom)
        have heq := apply_eq_of_mem
          (finSeqs_isFunction (snoc_mem_finSeqs (hSub (hTT hs'.1)) hkW)) hpair
        rw [apply_snoc_dom (hSub (hTT hs'.1)) hkW] at heq
        exact (hkne heq).elim
  · exact hge

/-- Subtree of `T` determined by a node `t ∈ T`: `{ u ∈ T | u ⊆ t ∨ t ⊆ u }`. -/
def laverSubtree (T t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u => u ⊆ t ∨ t ⊆ u) T

theorem laverSubtree_mem {T t : ZFSet.{u}} (hTM : T ∈ M) (htM : t ∈ M) :
    laverSubtree T t ∈ M := by
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 ⊆ ρ 1 ∨ ρ 1 ⊆ ρ 0) :=
    (PureDelta0.subset 0 1).or (PureDelta0.subset 1 0)
  have hD1 := hP.toDefinable1 (M := M) [t] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ htM)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hTM

theorem laverSubtree_subset (T t : ZFSet.{u}) : laverSubtree T t ⊆ T := ZFSet.sep_subset

theorem isLaverTree_laverSubtree {T s t : ZFSet.{u}} (hT : IsLaverTree M T)
    (hs : IsLaverStem T s) (htT : t ∈ T) (hst : s ⊆ t) :
    IsLaverTree M (laverSubtree T t) ∧ IsLaverStem (laverSubtree T t) t := by
  have hTrans := TransitiveModel.trans (M := M)
  have htM : t ∈ M := hTrans hT.1 htT
  have hStem : IsLaverStem (laverSubtree T t) t := by
    refine ⟨ZFSet.mem_sep.mpr ⟨htT, Or.inl (fun _ h => h)⟩,
      fun u hu => (ZFSet.mem_sep.mp hu).2, fun u hu htu N hNW => ?_⟩
    obtain ⟨k, hkW, hNk, hsn⟩ :=
      hs.2.2 u (ZFSet.mem_sep.mp hu).1 (fun _ h => htu (hst h)) N hNW
    exact ⟨k, hkW, hNk, ZFSet.mem_sep.mpr ⟨hsn, Or.inr (fun _ h => subset_snoc u k (htu h))⟩⟩
  refine ⟨⟨laverSubtree_mem hT.1 htM, fun _ hu => hT.2.1 (ZFSet.mem_sep.mp hu).1,
    fun u hu m hm => ?_, t, hStem⟩, hStem⟩
  obtain ⟨huT, hcomp⟩ := ZFSet.mem_sep.mp hu
  have hresT : restrict u m ∈ T := hT.2.2.1 u huT m hm
  have hresSub : restrict u m ⊆ u := ZFSet.sep_subset
  refine ZFSet.mem_sep.mpr ⟨hresT, ?_⟩
  rcases hcomp with hut | htu
  · exact Or.inl (fun _ h => hut (hresSub h))
  · exact finSeqs_prefix_linear (hT.2.1 hresT) (hT.2.1 htT) (hT.2.1 huT) hresSub htu

/-- `PureDelta0` predicate for `r = restrict t m` (indices `tIdx, mIdx, rIdx`). -/
private theorem pureDelta0_isRestrict (tIdx mIdx rIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ rIdx = restrict (ρ tIdx) (ρ mIdx)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ pr ∈ ρ rIdx, pr ∈ ρ tIdx ∧ ∃ a b, pr = ZFSet.pair a b ∧ a ∈ ρ mIdx) ∧
      (∀ pr ∈ ρ tIdx, ∀ a b, pr = ZFSet.pair a b → a ∈ ρ mIdx → pr ∈ ρ rIdx)) :=
    (PureDelta0.ball rIdx ((PureDelta0.mem 0 (tIdx + 1)).and
      (PureDelta0.bex_pair 0 (PureDelta0.mem 1 (mIdx + 3))))).and
    (PureDelta0.ball tIdx (PureDelta0.ball_pair 0
      ((PureDelta0.mem 1 (mIdx + 3)).imp (PureDelta0.mem 2 (rIdx + 3)))))
  refine h.of_iff fun ρ => ?_
  constructor
  · rintro ⟨h1, h2⟩
    ext pr; rw [mem_restrict]
    constructor
    · intro hpr
      obtain ⟨hprt, a, b, hEq, ham⟩ := h1 pr hpr
      exact ⟨hprt, a, ham, b, hEq⟩
    · rintro ⟨hprt, a, ham, b, hEq⟩
      exact h2 pr hprt a b hEq ham
  · intro heq; rw [heq]
    constructor
    · intro pr hpr
      obtain ⟨hprt, a, ham, b, hEq⟩ := mem_restrict.mp hpr
      exact ⟨hprt, a, b, hEq, ham⟩
    · intro pr hprt a b hEq ham
      exact mem_restrict.mpr ⟨hprt, a, ham, b, hEq⟩

/-- `PureDelta0` predicate for `u = snoc t k` when `dom t ∈ ρ wIdx`
(indices `wIdx, tIdx, kIdx, uIdx`). -/
private theorem pureDelta0_isSnoc (wIdx tIdx kIdx uIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom (ρ tIdx)) ∧ (∀ a ∈ dom (ρ tIdx), a ∈ d) ∧
        (∀ x ∈ ρ uIdx, x = ZFSet.pair d (ρ kIdx) ∨ x ∈ ρ tIdx) ∧
        ZFSet.pair d (ρ kIdx) ∈ ρ uIdx ∧ ρ tIdx ⊆ ρ uIdx) :=
  PureDelta0.bex wIdx
    ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 (tIdx + 2))).and
      ((PureDelta0.ball_dom (tIdx + 1) (PureDelta0.mem 0 1)).and
        ((PureDelta0.ball (uIdx + 1)
            ((PureDelta0.isPair 1 (kIdx + 2) 0).or (PureDelta0.mem 0 (tIdx + 2)))).and
          ((PureDelta0.pair_mem 0 (kIdx + 1) (uIdx + 1)).and
            (PureDelta0.subset (tIdx + 1) (uIdx + 1))))))

private theorem isSnoc_iff_pureDelta0 {t k u : ZFSet.{u}}
    (ht : t ∈ finSeqs ZFSet.omega.{u}) :
    (∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
      (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ↔
    u = snoc t k := by
  constructor
  · rintro ⟨d, _, hd1, hd2, hu1, hu2, hu3⟩
    have hd : d = dom t := ZFSet.ext fun a => ⟨hd1 a, hd2 a⟩
    subst hd
    ext x; rw [mem_snoc]
    exact ⟨hu1 x, fun h => h.elim (fun heq => heq ▸ hu2) (fun hxt => hu3 hxt)⟩
  · rintro rfl
    exact ⟨dom t, finSeqs_dom_mem_omega ht, fun _ h => h, fun _ h => h,
      fun _ hx => mem_snoc.mp hx, mem_snoc.mpr (Or.inl rfl), subset_snoc t k⟩

/-- `PureDelta0` predicate for `IsLaverStem (ρ tIdx) (ρ sIdx)` (given `ρ tIdx ⊆ finSeqs ω`,
with `ρ wIdx = ω`). -/
private theorem pureDelta0_isLaverStem (wIdx tIdx sIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ sIdx ∈ ρ tIdx ∧
      (∀ t ∈ ρ tIdx, t ⊆ ρ sIdx ∨ ρ sIdx ⊆ t) ∧
      (∀ t ∈ ρ tIdx, ρ sIdx ⊆ t → ∀ N ∈ ρ wIdx, ∃ k ∈ ρ wIdx, N ∈ k ∧
        ∃ u ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
          (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u)) :=
  (PureDelta0.mem sIdx tIdx).and
    ((PureDelta0.ball tIdx
        ((PureDelta0.subset 0 (sIdx + 1)).or (PureDelta0.subset (sIdx + 1) 0))).and
      (PureDelta0.ball tIdx ((PureDelta0.subset (sIdx + 1) 0).imp
        (PureDelta0.ball (wIdx + 1) (PureDelta0.bex (wIdx + 2) ((PureDelta0.mem 1 0).and
          (PureDelta0.bex (tIdx + 3) (pureDelta0_isSnoc (wIdx + 4) 3 1 0))))))))

private theorem isLaverStem_iff_pureDelta0 {T s : ZFSet.{u}}
    (hSub : T ⊆ finSeqs ZFSet.omega.{u}) :
    (s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
      (∀ t ∈ T, s ⊆ t → ∀ N ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
        ∃ u ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
          (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u)) ↔
    IsLaverStem T s := by
  unfold IsLaverStem
  refine and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun t => imp_congr_right fun htT => imp_congr_right fun _ =>
    forall_congr' fun N => imp_congr_right fun _ => exists_congr fun k =>
    and_congr_right fun _ => and_congr_right fun _ => ?_
  constructor
  · rintro ⟨u, huT, hsn⟩
    have hEq := (isSnoc_iff_pureDelta0 (hSub htT)).mp hsn
    exact hEq ▸ huT
  · intro hsnT
    exact ⟨snoc t k, hsnT, (isSnoc_iff_pureDelta0 (hSub htT)).mpr rfl⟩

/-- The set of all Laver trees in `M`. -/
noncomputable def laverP (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun T => IsLaverTree M T)
    (TransitiveModel.powersetIn M (finSeqs ZFSet.omega.{u}))

theorem laverP_mem : laverP M ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hPow : TransitiveModel.powersetIn M (finSeqs ZFSet.omega.{u}) ∈ M :=
    TransitiveModel.powersetIn_mem hFS
  -- Indices: `0 = T, 1 = finSeqs ω, 2 = ω`
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 1 ∧
      (∀ t ∈ ρ 0, ∀ m ∈ dom t, ∃ r ∈ ρ 0, r = restrict t m) ∧
      ∃ s ∈ ρ 0, s ∈ ρ 0 ∧ (∀ t ∈ ρ 0, t ⊆ s ∨ s ⊆ t) ∧
        (∀ t ∈ ρ 0, s ⊆ t → ∀ N ∈ ρ 2, ∃ k ∈ ρ 2, N ∈ k ∧
          ∃ u ∈ ρ 0, ∃ d ∈ ρ 2, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
            (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u)) :=
    (PureDelta0.subset 0 1).and
      ((PureDelta0.ball 0 (PureDelta0.ball_dom 0
          (PureDelta0.bex 2 (pureDelta0_isRestrict 2 1 0)))).and
        (PureDelta0.bex 0 (pureDelta0_isLaverStem 3 1 0)))
  have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have hD1' : Definable1 M (fun T => IsLaverTree M T) := hD1.of_iff fun ρ hρ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    unfold IsLaverTree
    have hTM : ρ 0 ∈ M := hρ 0
    constructor
    · rintro ⟨hSub, hPref, s, _, hSt⟩
      refine ⟨hTM, hSub, fun t ht m hm => ?_, s, (isLaverStem_iff_pureDelta0 hSub).mp hSt⟩
      obtain ⟨r, hr, rfl⟩ := hPref t ht m hm
      exact hr
    · rintro ⟨_, hSub, hPref, s, hSt⟩
      exact ⟨hSub, fun t ht m hm => ⟨restrict t m, hPref t ht m hm, rfl⟩,
        s, hSt.1, (isLaverStem_iff_pureDelta0 hSub).mpr hSt⟩
  exact TransitiveModel.sep_mem_of_definable hD1' hPow

theorem mem_laverP {T : ZFSet.{u}} : T ∈ laverP M ↔ IsLaverTree M T := by
  unfold laverP
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (finSeqs_mem_of_mem TransitiveModel.omega_mem)]
  exact ⟨fun h => h.2, fun h => ⟨⟨h.1, h.2.1⟩, h⟩⟩

/-- Ordering on Laver trees: `T' ≤ T` iff `T' ⊆ T`. -/
noncomputable def laverLe (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ a b, pr = ZFSet.pair a b ∧ a ⊆ b) (ZFSet.prod (laverP M) (laverP M))

theorem laverLe_mem : laverLe M ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ a b, ρ 0 = ZFSet.pair a b ∧ a ⊆ b) :=
    PureDelta0.bex_pair 0 (PureDelta0.subset 1 0)
  have hD1 := hRaw.toDefinable1 (M := M) [] (fun _ h => by simp at h)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero]) (TransitiveModel.prod_mem laverP_mem laverP_mem)

theorem finSeqs_omega_isLaverTree : IsLaverTree M (finSeqs ZFSet.omega.{u}) := by
  refine ⟨finSeqs_mem_of_mem TransitiveModel.omega_mem, fun _ h => h, fun t ht m hm => ?_,
    ∅, empty_mem_finSeqs_omega, fun _ _ => Or.inr (fun _ h => (ZFSet.notMem_empty _ h).elim),
    fun t ht _ N hNW => ⟨insert N N, ZFSet.omega_succ hNW, ZFSet.mem_insert _ _,
      snoc_mem_finSeqs ht (ZFSet.omega_succ hNW)⟩⟩
  have hO := isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)
  exact restrict_mem_finSeqs ht (fun x hx => hO.isTransitive _ hm hx)
    (isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega ht) hm)

/-- Laver forcing `laverPoset M` as a `ForcingPoset M`. -/
noncomputable def laverPoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := laverP M
  le := laverLe M
  one := finSeqs ZFSet.omega.{u}
  P_mem := laverP_mem
  le_mem := laverLe_mem
  one_mem := finSeqs_mem_of_mem TransitiveModel.omega_mem
  one_mem_P := mem_laverP.mpr finSeqs_omega_isLaverTree
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp => ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, p, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨hpr1, a, b, heq1, hab⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨hap, hbq⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨hpr2, c, d, heq2, hcd⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨hcq, hdr⟩ := ZFSet.pair_inj.mp heq2
    subst hap; subst hbq; subst hcq; subst hdr
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp hpr1).1, (ZFSet.pair_mem_prod.mp hpr2).2⟩,
      p, r, rfl, fun _ h => hcd (hab h)⟩
  le_one := fun p hp => ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hp, mem_laverP.mpr finSeqs_omega_isLaverTree⟩,
      p, finSeqs ZFSet.omega.{u}, rfl, (mem_laverP.mp hp).2.1⟩

theorem laverPoset_le_iff {T' T : ZFSet.{u}} :
    (laverPoset M).Le T' T ↔ IsLaverTree M T' ∧ IsLaverTree M T ∧ T' ⊆ T := by
  change ZFSet.pair T' T ∈ laverLe M ↔ _
  unfold laverLe
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, mem_laverP, mem_laverP]
  constructor
  · rintro ⟨⟨h1, h2⟩, a, b, heq, hab⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨h1, h2, hab⟩
  · rintro ⟨h1, h2, hsub⟩
    exact ⟨⟨h1, h2⟩, T', T, rfl, hsub⟩

end LaverPoset

/-! ## Section 3: Initial Successors (`FirstK`) and Kept Nodes (`KeepNodes`) -/

section InitialSuccessors

/-- `IsInitialSuccs T u n f`: `f : n → ω` strictly enumerates the first `n` immediate successors
of `u` in `T`. -/
def IsInitialSuccs (T u n f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc n ZFSet.omega.{u} f ∧
  (∀ i ∈ n, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ f → snoc u k ∈ T) ∧
  (∀ i ∈ n, ∀ j ∈ n, i ∈ j → ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
    ∀ kj ∈ ZFSet.omega.{u}, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
  (∀ i ∈ n, ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
    ∀ k' ∈ ki, snoc u k' ∈ T → ∃ j ∈ i, ZFSet.pair j k' ∈ f)

/-- `FirstK T u n k`: `k` is among the first `n` immediate successors of `u` in `T`. -/
def FirstK (T u n k : ZFSet.{u}) : Prop :=
  ∃ f ∈ finSeqs ZFSet.omega.{u}, IsInitialSuccs T u n f ∧ ∃ i ∈ n, ZFSet.pair i k ∈ f

/-- `KeepNodes T s n`: nodes `t ∈ T` extending `s` of length `≤ n` whose every branching step
at or above `dom s` picks one of the first `n` immediate successors. -/
def KeepNodes (T s n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => s ⊆ t ∧ dom t ∈ insert n n ∧
    ∀ m ∈ dom t, dom s ⊆ m → FirstK T (restrict t m) n (apply t m)) T

theorem IsInitialSuccs.unique {T u n f g : ZFSet.{u}} (hnW : n ∈ ZFSet.omega.{u})
    (hf : IsInitialSuccs T u n f) (hg : IsInitialSuccs T u n g) : f = g := by
  have hAppEq : ∀ j : ℕ, zfNat.{u} j ∈ n → apply f (zfNat.{u} j) = apply g (zfNat.{u} j) := by
    intro j
    induction j using Nat.strong_induction_on with
    | ind j ih =>
      intro hjn
      have hfp := pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hjn)
      have hgp := pair_apply_mem (isFunction_of_isFunc hg.1) ((dom_eq_of_isFunc hg.1).symm ▸ hjn)
      have hfaW := apply_mem_codomain hf.1 hjn
      have hgaW := apply_mem_codomain hg.1 hjn
      have hfaO := isOrdinal_omega.mem hfaW
      have hgaO := isOrdinal_omega.mem hgaW
      rcases hfaO.mem_trichotomous hgaO with hlt | heq | hgt
      · obtain ⟨i, hij, hig⟩ := hg.2.2.2 (zfNat j) hjn _ hgaW hgp _ hlt
          (hf.2.1 (zfNat j) hjn _ hfaW hfp)
        obtain ⟨i', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hij)
        have hi'lt : i' < j := zfNat_mem_iff.mp hij
        have hi'n : zfNat.{u} i' ∈ n := (isOrdinal_omega.mem hnW).isTransitive _ hjn hij
        have hEq := ih i' hi'lt hi'n
        have hfi' : apply f (zfNat.{u} i') = apply f (zfNat.{u} j) := by
          rw [hEq]; exact apply_eq_of_mem (isFunction_of_isFunc hg.1) hig
        have hlt' := hf.2.2.1 (zfNat i') hi'n (zfNat j) hjn hij _
          (apply_mem_codomain hf.1 hi'n)
          (pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hi'n))
          _ hfaW hfp
        exact (ZFSet.mem_irrefl _ (hfi' ▸ hlt')).elim
      · exact heq
      · obtain ⟨i, hij, hif⟩ := hf.2.2.2 (zfNat j) hjn _ hfaW hfp _ hgt
          (hg.2.1 (zfNat j) hjn _ hgaW hgp)
        obtain ⟨i', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega j) hij)
        have hi'lt : i' < j := zfNat_mem_iff.mp hij
        have hi'n : zfNat.{u} i' ∈ n := (isOrdinal_omega.mem hnW).isTransitive _ hjn hij
        have hEq := ih i' hi'lt hi'n
        have hgi' : apply g (zfNat.{u} i') = apply g (zfNat.{u} j) := by
          rw [← hEq]; exact apply_eq_of_mem (isFunction_of_isFunc hf.1) hif
        have hlt' := hg.2.2.1 (zfNat i') hi'n (zfNat j) hjn hij _
          (apply_mem_codomain hg.1 hi'n)
          (pair_apply_mem (isFunction_of_isFunc hg.1) ((dom_eq_of_isFunc hg.1).symm ▸ hi'n))
          _ hgaW hgp
        exact (ZFSet.mem_irrefl _ (hgi' ▸ hlt')).elim
  ext pr
  constructor
  · intro hpr
    obtain ⟨x, y, rfl⟩ := (isFunction_of_isFunc hf.1).1 pr hpr
    have hxn : x ∈ n := (ZFSet.pair_mem_prod.mp (hf.1.1 hpr)).1
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hnW hxn)
    have hy : y = apply g (zfNat.{u} j) :=
      (apply_eq_of_mem (isFunction_of_isFunc hf.1) hpr).symm.trans (hAppEq j hxn)
    rw [hy]
    exact pair_apply_mem (isFunction_of_isFunc hg.1) ((dom_eq_of_isFunc hg.1).symm ▸ hxn)
  · intro hpr
    obtain ⟨x, y, rfl⟩ := (isFunction_of_isFunc hg.1).1 pr hpr
    have hxn : x ∈ n := (ZFSet.pair_mem_prod.mp (hg.1.1 hpr)).1
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hnW hxn)
    have hy : y = apply f (zfNat.{u} j) :=
      (apply_eq_of_mem (isFunction_of_isFunc hg.1) hpr).symm.trans (hAppEq j hxn).symm
    rw [hy]
    exact pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hxn)

theorem exists_isInitialSuccs {T s u : ZFSet.{u}} (hs : IsLaverStem T s)
    (huT : u ∈ T) (hsu : s ⊆ u) :
    ∀ n : ℕ, ∃ f ∈ finSeqs ZFSet.omega.{u}, IsInitialSuccs T u (zfNat.{u} n) f := by
  intro n
  induction n with
  | zero =>
    refine ⟨∅, empty_mem_finSeqs_omega, ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  | succ m ih =>
    obtain ⟨f, hfFin, hf⟩ := ih
    have hdf : dom f = zfNat.{u} m := dom_eq_of_isFunc hf.1
    -- Find the least `k ∈ ω` with `snoc u k ∈ T` and `∀ i < m, f(i) < k`.
    let S : Set ℕ := { k | snoc u (zfNat.{u} k) ∈ T ∧
      ∀ i ∈ zfNat.{u} m, apply f i ∈ zfNat.{u} k }
    have hSNonempty : S.Nonempty := by
      rcases m with _ | m'
      · obtain ⟨k, hkW, _, hsn⟩ := hs.2.2 u huT hsu ∅ ZFSet.omega_zero
        obtain ⟨k', rfl⟩ := mem_omega_iff.mp hkW
        exact ⟨k', hsn, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
      · have hm' : zfNat.{u} m' ∈ zfNat.{u} (m' + 1) := ZFSet.mem_insert _ _
        let bound := apply f (zfNat.{u} m')
        have hbW : bound ∈ ZFSet.omega.{u} := apply_mem_codomain hf.1 hm'
        obtain ⟨k, hkW, hbk, hsn⟩ := hs.2.2 u huT hsu bound hbW
        obtain ⟨k', rfl⟩ := mem_omega_iff.mp hkW
        refine ⟨k', hsn, fun i hi => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hi with rfl | him'
        · exact hbk
        · have hlt := hf.2.2.1 i hi (zfNat m') hm' him' (apply f i) (apply_mem_codomain hf.1 hi)
            (pair_apply_mem (isFunction_of_isFunc hf.1) (hdf.symm ▸ hi))
            bound hbW (pair_apply_mem (isFunction_of_isFunc hf.1) (hdf.symm ▸ hm'))
          exact (isOrdinal_omega.mem hkW).isTransitive _ hbk hlt
    let k₀ : ℕ := WellFounded.min (wellFounded_lt (α := ℕ)) S hSNonempty
    obtain ⟨hk₀T, hk₀Gt⟩ := WellFounded.min_mem (wellFounded_lt (α := ℕ)) S hSNonempty
    have hk₀Min : ∀ k' : ℕ, k' ∈ S → ¬ k' < k₀ :=
      fun k' hk' => WellFounded.not_lt_min (wellFounded_lt (α := ℕ)) S hk'
    have hSnFin := snoc_mem_finSeqs hfFin (zfNat_mem_omega k₀)
    have hSnFunc : ZFSet.IsFunc (zfNat.{u} (m + 1)) ZFSet.omega.{u} (snoc f (zfNat.{u} k₀)) := by
      have hF := finSeqs_isFunc_dom hSnFin
      rwa [dom_snoc hfFin (zfNat_mem_omega k₀), hdf] at hF
    refine ⟨snoc f (zfNat.{u} k₀), hSnFin, hSnFunc, ?_, ?_, ?_⟩
    · intro i hi k hkW hik
      rcases mem_snoc.mp hik with heq | hif
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp heq; exact hk₀T
      · exact hf.2.1 i (ZFSet.pair_mem_prod.mp (hf.1.1 hif)).1 k hkW hif
    · intro i hi j hj hij ki hkiW hiki kj hkjW hjkj
      rcases mem_snoc.mp hjkj with heq | hjf
      · obtain ⟨hjEq, rfl⟩ := ZFSet.pair_inj.mp heq
        rw [hdf] at hjEq
        have him : i ∈ zfNat.{u} m := hjEq ▸ hij
        have hif : ZFSet.pair i ki ∈ f := by
          rcases mem_snoc.mp hiki with heq' | hif
          · exact (ZFSet.mem_irrefl (zfNat m) ((hdf ▸ (ZFSet.pair_inj.mp heq').1) ▸ him)).elim
          · exact hif
        have hkiEq : ki = apply f i := (apply_eq_of_mem (isFunction_of_isFunc hf.1) hif).symm
        exact hkiEq ▸ hk₀Gt i him
      · have hjm : j ∈ zfNat.{u} m := (ZFSet.pair_mem_prod.mp (hf.1.1 hjf)).1
        have him : i ∈ zfNat.{u} m :=
          (isOrdinal_omega.mem (zfNat_mem_omega m)).isTransitive _ hjm hij
        have hif : ZFSet.pair i ki ∈ f := by
          rcases mem_snoc.mp hiki with heq' | hif
          · exact (ZFSet.mem_irrefl (zfNat m) ((hdf ▸ (ZFSet.pair_inj.mp heq').1) ▸ him)).elim
          · exact hif
        exact hf.2.2.1 i him j hjm hij ki hkiW hif kj hkjW hjf
    · intro i hi ki hkiW hiki k' hk'ki hsn'
      rcases mem_snoc.mp hiki with heq | hif
      · obtain ⟨hiEq, rfl⟩ := ZFSet.pair_inj.mp heq
        rw [hdf] at hiEq; subst hiEq
        obtain ⟨k'', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k₀) hk'ki)
        have hlt : k'' < k₀ := zfNat_mem_iff.mp hk'ki
        have hnotS : ¬ k'' ∈ S := fun h => hk₀Min k'' h hlt
        simp only [S, Set.mem_ofPred_eq, not_and, not_forall] at hnotS
        obtain ⟨j, hjm, hnotlt⟩ := hnotS hsn'
        have hfjW := apply_mem_codomain hf.1 hjm
        have hfjp := pair_apply_mem (isFunction_of_isFunc hf.1) (hdf.symm ▸ hjm)
        rcases (isOrdinal_omega.mem hfjW).mem_trichotomous (isOrdinal_omega.mem
            (zfNat_mem_omega k'')) with h1 | h2 | h3
        · exact (hnotlt h1).elim
        · exact ⟨j, hjm, subset_snoc f (zfNat k₀) (h2 ▸ hfjp)⟩
        · obtain ⟨j', hj'j, hj'f⟩ := hf.2.2.2 j hjm _ hfjW hfjp _ h3 hsn'
          exact ⟨j', (isOrdinal_omega.mem (zfNat_mem_omega m)).isTransitive _ hjm hj'j,
            subset_snoc f (zfNat k₀) hj'f⟩
      · have him : i ∈ zfNat.{u} m := (ZFSet.pair_mem_prod.mp (hf.1.1 hif)).1
        obtain ⟨j, hji, hjf⟩ := hf.2.2.2 i him ki hkiW hif k' hk'ki hsn'
        exact ⟨j, hji, subset_snoc f (zfNat k₀) hjf⟩

theorem IsInitialSuccs.ge_index {T u n f : ZFSet.{u}} (hnW : n ∈ ZFSet.omega.{u})
    (hf : IsInitialSuccs T u n f) :
    ∀ j : ℕ, zfNat.{u} j ∈ n → zfNat.{u} j ⊆ apply f (zfNat.{u} j) := by
  intro j
  induction j with
  | zero => intro _ _ hx; exact (ZFSet.notMem_empty _ hx).elim
  | succ m ih =>
    intro hm1n
    have hmn : zfNat.{u} m ∈ n :=
      (isOrdinal_omega.mem hnW).isTransitive _ hm1n (ZFSet.mem_insert _ _)
    have hSub := ih hmn
    have hfmW := apply_mem_codomain hf.1 hmn
    have hfm1W := apply_mem_codomain hf.1 hm1n
    have hlt := hf.2.2.1 (zfNat m) hmn (zfNat (m + 1)) hm1n (ZFSet.mem_insert _ _)
      (apply f (zfNat m)) hfmW
      (pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hmn))
      (apply f (zfNat (m + 1))) hfm1W
      (pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hm1n))
    intro x hx
    have hO := isOrdinal_omega.mem hfm1W
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hxm
    · -- `zfNat m ⊆ apply f (zfNat m) ∈ apply f (zfNat (m+1))`, so `zfNat m ∈ apply f (zfNat (m+1))`
      have hOm := isOrdinal_omega.mem (zfNat_mem_omega m)
      have hOfm := isOrdinal_omega.mem hfmW
      rcases hOm.mem_trichotomous hOfm with h1 | h2 | h3
      · exact hO.isTransitive _ hlt h1
      · exact h2 ▸ hlt
      · exact (ZFSet.mem_irrefl _ (hSub h3)).elim
    · exact hO.isTransitive _ hlt (hSub hxm)

theorem IsInitialSuccs.restrict_le {T u n m f : ZFSet.{u}}
    (hmW : m ∈ ZFSet.omega.{u}) (hm : m ⊆ n) (hf : IsInitialSuccs T u n f) :
    IsInitialSuccs T u m (restrict f m) := by
  refine ⟨⟨fun pr hpr => ?_, fun x hx => ?_⟩, ?_, ?_, ?_⟩
  · obtain ⟨hprf, a, ham, b, rfl⟩ := mem_restrict.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨ham, (ZFSet.pair_mem_prod.mp (hf.1.1 hprf)).2⟩
  · obtain ⟨y, hxy, huniq⟩ := hf.1.2 x (hm hx)
    exact ⟨y, pair_mem_restrict.mpr ⟨hxy, hx⟩, fun y' hy' => huniq y' (pair_mem_restrict.mp hy').1⟩
  · intro i hi k hkW hik
    exact hf.2.1 i (hm hi) k hkW (pair_mem_restrict.mp hik).1
  · intro i hi j hj hij ki hkiW hiki kj hkjW hjkj
    exact hf.2.2.1 i (hm hi) j (hm hj) hij ki hkiW (pair_mem_restrict.mp hiki).1
      kj hkjW (pair_mem_restrict.mp hjkj).1
  · intro i hi ki hkiW hiki k' hk'ki hsn
    obtain ⟨j, hji, hjf⟩ := hf.2.2.2 i (hm hi) ki hkiW (pair_mem_restrict.mp hiki).1 k' hk'ki hsn
    have hjm : j ∈ m := (isOrdinal_omega.mem hmW).isTransitive _ hi hji
    exact ⟨j, hji, pair_mem_restrict.mpr ⟨hjf, hjm⟩⟩

theorem FirstK.snoc_mem {T u n k : ZFSet.{u}} (h : FirstK T u n k) : snoc u k ∈ T := by
  obtain ⟨f, _, hf, i, hi, hik⟩ := h
  exact hf.2.1 i hi k (ZFSet.pair_mem_prod.mp (hf.1.1 hik)).2 hik

theorem FirstK.mem_omega {T u n k : ZFSet.{u}} (h : FirstK T u n k) : k ∈ ZFSet.omega.{u} := by
  obtain ⟨f, _, hf, _, _, hik⟩ := h
  exact (ZFSet.pair_mem_prod.mp (hf.1.1 hik)).2

theorem FirstK.mono {T s u m n k : ZFSet.{u}} (hs : IsLaverStem T s)
    (huT : u ∈ T) (hsu : s ⊆ u) (hmW : m ∈ ZFSet.omega.{u}) (hnW : n ∈ ZFSet.omega.{u})
    (hmn : m ⊆ n) (h : FirstK T u m k) : FirstK T u n k := by
  obtain ⟨f, _, hf, i, him, hik⟩ := h
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
  obtain ⟨g, hgFin, hg⟩ := exists_isInitialSuccs hs huT hsu N
  have hRes := hg.restrict_le hmW hmn
  have hfEq : f = restrict g m := hf.unique hmW hRes
  exact ⟨g, hgFin, hg, i, hmn him, (pair_mem_restrict.mp (hfEq ▸ hik)).1⟩

theorem FirstK.of_lt {T s u n k : ZFSet.{u}} (hs : IsLaverStem T s)
    (huT : u ∈ T) (hsu : s ⊆ u) (hnW : n ∈ ZFSet.omega.{u})
    (hkn : k ∈ n) (hsn : snoc u k ∈ T) : FirstK T u n k := by
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
  rcases N with _ | m
  · exact (ZFSet.notMem_empty k hkn).elim
  · obtain ⟨f, hfFin, hf⟩ := exists_isInitialSuccs hs huT hsu (m + 1)
    have hmn : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert _ _
    have hfmW := apply_mem_codomain hf.1 hmn
    have hfmp := pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hmn)
    have hGe : zfNat.{u} m ⊆ apply f (zfNat.{u} m) := hf.ge_index (zfNat_mem_omega (m + 1)) m hmn
    have hkW : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hkn
    have hOk := isOrdinal_omega.mem hkW
    have hOfm := isOrdinal_omega.mem hfmW
    have hkle : k ∈ apply f (zfNat.{u} m) ∨ k = apply f (zfNat.{u} m) := by
      rcases ZFSet.mem_insert_iff.mp hkn with rfl | hkm
      · rcases hOk.mem_trichotomous hOfm with h1 | h2 | h3
        · exact Or.inl h1
        · exact Or.inr h2
        · exact (ZFSet.mem_irrefl _ (hGe h3)).elim
      · exact Or.inl (hGe hkm)
    rcases hkle with hlt | heq
    · obtain ⟨j, hjm, hjk⟩ := hf.2.2.2 (zfNat m) hmn _ hfmW hfmp k hlt hsn
      exact ⟨f, hfFin, hf, j, ZFSet.mem_insert_of_mem _ hjm, hjk⟩
    · exact ⟨f, hfFin, hf, zfNat m, hmn, heq ▸ hfmp⟩

theorem FirstK.bounded {T s u n : ZFSet.{u}} (hs : IsLaverStem T s)
    (huT : u ∈ T) (hsu : s ⊆ u) (hnW : n ∈ ZFSet.omega.{u}) :
    ∃ B ∈ ZFSet.omega.{u}, ∀ k, FirstK T u n k → k ∈ B := by
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
  rcases N with _ | m
  · refine ⟨∅, ZFSet.omega_zero, fun k hk => ?_⟩
    obtain ⟨_, _, _, i, hi, _⟩ := hk
    exact (ZFSet.notMem_empty i hi).elim
  · obtain ⟨f, _, hf⟩ := exists_isInitialSuccs hs huT hsu (m + 1)
    have hmn : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert _ _
    have hfmW := apply_mem_codomain hf.1 hmn
    have hfmp := pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hmn)
    refine ⟨insert (apply f (zfNat.{u} m)) (apply f (zfNat.{u} m)), ZFSet.omega_succ hfmW,
      fun k hk => ?_⟩
    obtain ⟨g, _, hg, i, hi, hik⟩ := hk
    have hgf : g = f := hg.unique (zfNat_mem_omega (m + 1)) hf
    subst g
    have hkW := (ZFSet.pair_mem_prod.mp (hf.1.1 hik)).2
    rcases ZFSet.mem_insert_iff.mp hi with rfl | him
    · have hkEq : k = apply f (zfNat.{u} m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hf.1) hik).symm
      exact hkEq ▸ ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _
        (hf.2.2.1 i hi (zfNat m) hmn him k hkW hik _ hfmW hfmp)

theorem FirstK.iff_of_subset {T' T s u n : ZFSet.{u}}
    (hTT : T' ⊆ T) (hs : IsLaverStem T s) (huT : u ∈ T) (hsu : s ⊆ u)
    (hnW : n ∈ ZFSet.omega.{u}) (hKeep : ∀ k, FirstK T u n k → snoc u k ∈ T') :
    ∀ k, FirstK T' u n k ↔ FirstK T u n k := by
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
  obtain ⟨f, hfFin, hf⟩ := exists_isInitialSuccs hs huT hsu N
  have hf' : IsInitialSuccs T' u (zfNat.{u} N) f :=
    ⟨hf.1, fun i hi k _ hik => hKeep k ⟨f, hfFin, hf, i, hi, hik⟩,
     hf.2.2.1, fun i hi ki hkiW hiki k' hk' hsn' => hf.2.2.2 i hi ki hkiW hiki k' hk' (hTT hsn')⟩
  intro k
  constructor
  · rintro ⟨g, _, hg, i, hi, hik⟩
    have hgf : g = f := hg.unique (zfNat_mem_omega N) hf'
    exact ⟨f, hfFin, hf, i, hi, hgf ▸ hik⟩
  · rintro ⟨g, _, hg, i, hi, hik⟩
    have hgf : g = f := hg.unique (zfNat_mem_omega N) hf
    exact ⟨f, hfFin, hf', i, hi, hgf ▸ hik⟩

theorem KeepNodes.subset (T s n : ZFSet.{u}) : KeepNodes T s n ⊆ T := ZFSet.sep_subset

omit [TransitiveModel M] in
theorem KeepNodes.prefix_mem {T s n u t : ZFSet.{u}} (hT : IsLaverTree M T)
    (hnW : n ∈ ZFSet.omega.{u}) (ht : t ∈ KeepNodes T s n)
    (huFin : u ∈ finSeqs ZFSet.omega.{u}) (hsu : s ⊆ u) (hut : u ⊆ t) :
    u ∈ KeepNodes T s n := by
  obtain ⟨htT, _, hdomt, hStep⟩ := ZFSet.mem_sep.mp ht
  have huT : u ∈ T := hT.prefix_mem htT huFin hut
  have hdu : dom u ⊆ dom t := finSeqs_subset_dom_of_subset hut
  have hduIn : dom u ∈ insert n n := by
    have hOu := isOrdinal_omega.mem (finSeqs_dom_mem_omega huFin)
    have hOt := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 htT))
    rcases hOu.mem_trichotomous hOt with hlt | heq | hgt
    · exact (isOrdinal_omega.mem (ZFSet.omega_succ hnW)).isTransitive _ hdomt hlt
    · exact heq ▸ hdomt
    · exact (ZFSet.mem_irrefl _ (hdu hgt)).elim
  refine ZFSet.mem_sep.mpr ⟨huT, hsu, hduIn, fun m hm hsm => ?_⟩
  have hmt : m ∈ dom t := hdu hm
  have hResEq : restrict u m = restrict t m := by
    ext pr; rw [mem_restrict, mem_restrict]
    constructor
    · rintro ⟨hpru, a, ham, b, rfl⟩; exact ⟨hut hpru, a, ham, b, rfl⟩
    · rintro ⟨hprt, a, ham, b, rfl⟩
      have haU := (isOrdinal_omega.mem (finSeqs_dom_mem_omega huFin)).isTransitive _ hm ham
      have hpr := finSeqs_restrict_subset huFin (hT.2.1 htT) hut ▸
        pair_mem_restrict.mpr ⟨hprt, haU⟩
      exact ⟨hpr, a, ham, b, rfl⟩
  have hAppEq : apply u m = apply t m :=
    (apply_eq_of_mem (finSeqs_isFunction (hT.2.1 htT))
      (hut (pair_apply_mem (finSeqs_isFunction huFin) hm))).symm
  rw [hResEq, hAppEq]
  exact hStep m hmt hsm

omit [TransitiveModel M] in
theorem KeepNodes.snoc_mem {T s n t k : ZFSet.{u}} (hT : IsLaverTree M T)
    (hnW : n ∈ ZFSet.omega.{u}) (ht : t ∈ KeepNodes T s n)
    (hdom : dom t ∈ n) (hk : FirstK T t n k) : snoc t k ∈ KeepNodes T s n := by
  obtain ⟨htT, hst, _, hStep⟩ := ZFSet.mem_sep.mp ht
  have htFin := hT.2.1 htT
  have hkW := hk.mem_omega
  have hSnFin := snoc_mem_finSeqs htFin hkW
  have hDomSn : dom (snoc t k) = insert (dom t) (dom t) := dom_snoc htFin hkW
  have hDomIn : dom (snoc t k) ∈ insert n n := by
    rw [hDomSn]
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega htFin)
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
    rw [hm] at hdom ⊢
    have hlt : m < N := zfNat_mem_iff.mp hdom
    exact zfNat_mem_iff.mpr (Nat.succ_lt_succ hlt)
  refine ZFSet.mem_sep.mpr ⟨hk.snoc_mem, fun _ h => subset_snoc t k (hst h), hDomIn,
    fun m hm hsm => ?_⟩
  rw [hDomSn] at hm
  rcases ZFSet.mem_insert_iff.mp hm with rfl | hmt
  · rw [restrict_snoc_dom htFin hkW, apply_snoc_dom htFin hkW]
    exact hk
  · have hResEq : restrict (snoc t k) m = restrict t m := by
      ext pr; rw [mem_restrict, mem_restrict]
      constructor
      · rintro ⟨hprs, a, ham, b, rfl⟩
        rcases mem_snoc.mp hprs with heq | hprt
        · have haEq : a = dom t := (ZFSet.pair_inj.mp heq).1
          have hmt' := (isOrdinal_omega.mem (finSeqs_dom_mem_omega htFin)).isTransitive _ hmt
            (haEq ▸ ham)
          exact (ZFSet.mem_irrefl (dom t) hmt').elim
        · exact ⟨hprt, a, ham, b, rfl⟩
      · rintro ⟨hprt, a, ham, b, rfl⟩; exact ⟨subset_snoc t k hprt, a, ham, b, rfl⟩
    have hAppEq : apply (snoc t k) m = apply t m :=
      apply_eq_of_mem (finSeqs_isFunction hSnFin)
        (subset_snoc t k (pair_apply_mem (finSeqs_isFunction htFin) hmt))
    rw [hResEq, hAppEq]
    exact hStep m hmt hsm

omit [TransitiveModel M] in
theorem KeepNodes.eq_of_le {T' T s n : ZFSet.{u}} (hT' : IsLaverTree M T') (hT : IsLaverTree M T)
    (hTT : T' ⊆ T) (hs : IsLaverStem T s) (hnW : n ∈ ZFSet.omega.{u})
    (hKeep : KeepNodes T s n ⊆ T') : KeepNodes T' s n = KeepNodes T s n := by
  have hByLen : ∀ d : ℕ, ∀ t ∈ finSeqs ZFSet.omega.{u}, dom t = zfNat.{u} d →
      (t ∈ KeepNodes T' s n ↔ t ∈ KeepNodes T s n) := by
    intro d
    induction d with
    | zero =>
      intro t htFin hd0
      have hd0' : dom t = ∅ := hd0
      have htEmpty : t = ∅ := by
        ext pr; constructor
        · intro hpr
          obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction htFin).1 pr hpr
          exact (ZFSet.notMem_empty a (hd0' ▸ mem_dom.mpr ⟨b, hpr⟩)).elim
        · intro h; exact (ZFSet.notMem_empty _ h).elim
      subst htEmpty
      constructor
      · intro h
        obtain ⟨htT', hst, hdom, _⟩ := ZFSet.mem_sep.mp h
        exact ZFSet.mem_sep.mpr ⟨hTT htT', hst, hdom,
          fun m hm => (ZFSet.notMem_empty m (hd0' ▸ hm)).elim⟩
      · intro h
        obtain ⟨_, hst, hdom, _⟩ := ZFSet.mem_sep.mp h
        exact ZFSet.mem_sep.mpr ⟨hKeep h, hst, hdom,
          fun m hm => (ZFSet.notMem_empty m (hd0' ▸ hm)).elim⟩
    | succ m ih =>
      intro t htFin hdm1
      have hmIn : zfNat.{u} m ∈ dom t := hdm1 ▸ ZFSet.mem_insert _ _
      let u := restrict t (zfNat.{u} m)
      have hmsub : zfNat.{u} m ⊆ dom t := fun x hx =>
        (isOrdinal_omega.mem (finSeqs_dom_mem_omega htFin)).isTransitive _ hmIn hx
      have huFin : u ∈ finSeqs ZFSet.omega.{u} :=
        restrict_mem_finSeqs htFin hmsub (zfNat_mem_omega m)
      have hdu : dom u = zfNat.{u} m := dom_restrict_of_subset hmsub
      have htSnoc : t = snoc u (apply t (zfNat.{u} m)) := by
        have h1 := restrict_succ_eq_snoc htFin hmIn
        have h2 : restrict t (insert (zfNat.{u} m) (zfNat.{u} m)) = t := by
          have : insert (zfNat.{u} m) (zfNat.{u} m) = dom t := hdm1.symm
          rw [this, finSeqs_restrict_self htFin]
        exact h2.symm.trans h1
      have hKiff : u ∈ KeepNodes T' s n ↔ u ∈ KeepNodes T s n := ih u huFin hdu
      constructor
      · intro htK'
        obtain ⟨htT', hst, hdomt, hStep'⟩ := ZFSet.mem_sep.mp htK'
        have htT : t ∈ T := hTT htT'
        by_cases hsm : dom s ⊆ zfNat.{u} m
        · have hsu : s ⊆ u := by
            intro pr hpr
            obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 hs.1)).1 pr hpr
            exact pair_mem_restrict.mpr ⟨hst hpr, hsm (mem_dom.mpr ⟨b, hpr⟩)⟩
          have huK' : u ∈ KeepNodes T' s n :=
            KeepNodes.prefix_mem hT' hnW htK' huFin hsu ZFSet.sep_subset
          have huK : u ∈ KeepNodes T s n := hKiff.mp huK'
          have hduIn : dom u ∈ n := by
            rw [hdu]; rw [hdm1] at hdomt
            obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
            exact zfNat_mem_iff.mpr (Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hdomt))
          have hFKeq : ∀ k, FirstK T' u n k ↔ FirstK T u n k :=
            FirstK.iff_of_subset hTT hs (KeepNodes.subset T s n huK) hsu hnW
              (fun k hk => hKeep (KeepNodes.snoc_mem hT hnW huK hduIn hk))
          have hAppFK : FirstK T u n (apply t (zfNat.{u} m)) :=
            (hFKeq _).mp (hStep' (zfNat m) hmIn hsm)
          exact htSnoc ▸ KeepNodes.snoc_mem hT hnW huK hduIn hAppFK
        · -- `dom s ⊈ m`, so since `dom s ⊆ m + 1`, we have `dom s = m + 1 = dom t`, so `s = t`!
          have hOs := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 hs.1))
          have hOm := isOrdinal_omega.mem (zfNat_mem_omega m)
          have hdsSub : dom s ⊆ dom t := finSeqs_subset_dom_of_subset hst
          have hdsEq : dom s = dom t := by
            rcases hOs.subset_total hOm with hle | hge
            · exact (hsm hle).elim
            · have hmInS : zfNat.{u} m ∈ dom s := by
                rcases hOm.mem_trichotomous hOs with h1 | h2 | h3
                · exact h1
                · exact (hsm (h2 ▸ fun _ h => h)).elim
                · exact (ZFSet.mem_irrefl _ (hge h3)).elim
              ext x; constructor
              · exact fun hx => hdsSub hx
              · intro hxt; rw [hdm1] at hxt
                rcases ZFSet.mem_insert_iff.mp hxt with rfl | hxm
                · exact hmInS
                · exact hOs.isTransitive _ hmInS hxm
          have hts : t = s := (finSeqs_eq_of_subset_dom_eq (hT.2.1 hs.1) htFin hst hdsEq).symm
          exact ZFSet.mem_sep.mpr ⟨htT, hst, hdomt, fun j hj hjs => by
            rw [← hts] at hjs
            exact (ZFSet.mem_irrefl j (hjs hj)).elim⟩
      · intro htK
        obtain ⟨htT, hst, hdomt, hStep⟩ := ZFSet.mem_sep.mp htK
        have htT' : t ∈ T' := hKeep htK
        by_cases hsm : dom s ⊆ zfNat.{u} m
        · have hsu : s ⊆ u := by
            intro pr hpr
            obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 hs.1)).1 pr hpr
            exact pair_mem_restrict.mpr ⟨hst hpr, hsm (mem_dom.mpr ⟨b, hpr⟩)⟩
          have huK : u ∈ KeepNodes T s n :=
            KeepNodes.prefix_mem hT hnW htK huFin hsu ZFSet.sep_subset
          have huK' : u ∈ KeepNodes T' s n := hKiff.mpr huK
          have hduIn : dom u ∈ n := by
            rw [hdu]; rw [hdm1] at hdomt
            obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
            exact zfNat_mem_iff.mpr (Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hdomt))
          have hFKeq : ∀ k, FirstK T' u n k ↔ FirstK T u n k :=
            FirstK.iff_of_subset hTT hs (KeepNodes.subset T s n huK) hsu hnW
              (fun k hk => hKeep (KeepNodes.snoc_mem hT hnW huK hduIn hk))
          have hAppFK' : FirstK T' u n (apply t (zfNat.{u} m)) :=
            (hFKeq _).mpr (hStep (zfNat m) hmIn hsm)
          exact htSnoc ▸ KeepNodes.snoc_mem hT' hnW huK' hduIn hAppFK'
        · have hOs := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 hs.1))
          have hOm := isOrdinal_omega.mem (zfNat_mem_omega m)
          have hdsSub : dom s ⊆ dom t := finSeqs_subset_dom_of_subset hst
          have hdsEq : dom s = dom t := by
            rcases hOs.subset_total hOm with hle | hge
            · exact (hsm hle).elim
            · have hmInS : zfNat.{u} m ∈ dom s := by
                rcases hOm.mem_trichotomous hOs with h1 | h2 | h3
                · exact h1
                · exact (hsm (h2 ▸ fun _ h => h)).elim
                · exact (ZFSet.mem_irrefl _ (hge h3)).elim
              ext x; constructor
              · exact fun hx => hdsSub hx
              · intro hxt; rw [hdm1] at hxt
                rcases ZFSet.mem_insert_iff.mp hxt with rfl | hxm
                · exact hmInS
                · exact hOs.isTransitive _ hmInS hxm
          have hts : t = s := (finSeqs_eq_of_subset_dom_eq (hT.2.1 hs.1) htFin hst hdsEq).symm
          exact ZFSet.mem_sep.mpr ⟨htT', hst, hdomt, fun j hj hjs => by
            rw [← hts] at hjs
            exact (ZFSet.mem_irrefl j (hjs hj)).elim⟩
  ext t; constructor
  · intro h
    have htFin := hT'.2.1 (KeepNodes.subset T' s n h)
    obtain ⟨d, hd⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega htFin)
    exact (hByLen d t htFin hd).mp h
  · intro h
    have htFin := hT.2.1 (KeepNodes.subset T s n h)
    obtain ⟨d, hd⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega htFin)
    exact (hByLen d t htFin hd).mpr h

omit [TransitiveModel M] in
theorem KeepNodes.mono {T s m n : ZFSet.{u}} (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    (hmW : m ∈ ZFSet.omega.{u}) (hnW : n ∈ ZFSet.omega.{u}) (hmn : m ⊆ n) :
    KeepNodes T s m ⊆ KeepNodes T s n := by
  intro t ht
  obtain ⟨htT, hst, hdom, hStep⟩ := ZFSet.mem_sep.mp ht
  have hdom' : dom t ∈ insert n n := by
    rcases ZFSet.mem_insert_iff.mp hdom with hEq | hlt
    · rw [hEq]
      rcases (isOrdinal_omega.mem hmW).mem_trichotomous (isOrdinal_omega.mem hnW) with h1 | h2 | h3
      · exact ZFSet.mem_insert_of_mem _ h1
      · exact h2 ▸ ZFSet.mem_insert _ _
      · exact (ZFSet.mem_irrefl _ (hmn h3)).elim
    · exact ZFSet.mem_insert_of_mem _ (hmn hlt)
  refine ZFSet.mem_sep.mpr ⟨htT, hst, hdom', fun j hj hsj => ?_⟩
  have hResT : restrict t j ∈ T := hT.2.2.1 t htT j hj
  have hsRes : s ⊆ restrict t j := fun pr hpr => by
    obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 hs.1)).1 pr hpr
    exact pair_mem_restrict.mpr ⟨hst hpr, hsj (mem_dom.mpr ⟨b, hpr⟩)⟩
  exact FirstK.mono hs hResT hsRes hmW hnW hmn (hStep j hj hsj)

/-- `PureDelta0` predicate for `IsInitialSuccs (ρ tIdx) (ρ uIdx) (ρ nIdx) (ρ fIdx)`
given `ρ uIdx ∈ finSeqs ω` and `ρ wIdx = ω`. -/
private theorem pureDelta0_isInitialSuccs (wIdx tIdx uIdx nIdx fIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.IsFunc (ρ nIdx) (ρ wIdx) (ρ fIdx) ∧
      (∀ i ∈ ρ nIdx, ∀ k ∈ ρ wIdx, ZFSet.pair i k ∈ ρ fIdx →
        ∃ v ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom (ρ uIdx)) ∧ (∀ a ∈ dom (ρ uIdx), a ∈ d) ∧
          (∀ x ∈ v, x = ZFSet.pair d k ∨ x ∈ ρ uIdx) ∧ ZFSet.pair d k ∈ v ∧ ρ uIdx ⊆ v) ∧
      (∀ i ∈ ρ nIdx, ∀ j ∈ ρ nIdx, i ∈ j → ∀ ki ∈ ρ wIdx, ZFSet.pair i ki ∈ ρ fIdx →
        ∀ kj ∈ ρ wIdx, ZFSet.pair j kj ∈ ρ fIdx → ki ∈ kj) ∧
      (∀ i ∈ ρ nIdx, ∀ ki ∈ ρ wIdx, ZFSet.pair i ki ∈ ρ fIdx →
        ∀ k' ∈ ki, (∃ v ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom (ρ uIdx)) ∧
            (∀ a ∈ dom (ρ uIdx), a ∈ d) ∧
            (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ ρ uIdx) ∧ ZFSet.pair d k' ∈ v ∧ ρ uIdx ⊆ v) →
          ∃ j ∈ i, ZFSet.pair j k' ∈ ρ fIdx)) :=
  (PureDelta0.isFunc nIdx wIdx fIdx).and
    ((PureDelta0.ball nIdx (PureDelta0.ball (wIdx + 1) ((PureDelta0.pair_mem 1 0 (fIdx + 2)).imp
        (PureDelta0.bex (tIdx + 2) (pureDelta0_isSnoc (wIdx + 3) (uIdx + 3) 1 0))))).and
      ((PureDelta0.ball nIdx (PureDelta0.ball (nIdx + 1) ((PureDelta0.mem 1 0).imp
          (PureDelta0.ball (wIdx + 2) ((PureDelta0.pair_mem 2 0 (fIdx + 3)).imp
            (PureDelta0.ball (wIdx + 3) ((PureDelta0.pair_mem 2 0 (fIdx + 4)).imp
              (PureDelta0.mem 1 0)))))))).and
        (PureDelta0.ball nIdx (PureDelta0.ball (wIdx + 1) ((PureDelta0.pair_mem 1 0 (fIdx + 2)).imp
          (PureDelta0.ball 0 (((PureDelta0.bex (tIdx + 3)
              (pureDelta0_isSnoc (wIdx + 4) (uIdx + 4) 1 0))).imp
            (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 (fIdx + 4))))))))))

private theorem isInitialSuccs_iff_pureDelta0 {T u n f : ZFSet.{u}}
    (huFin : u ∈ finSeqs ZFSet.omega.{u}) :
    (ZFSet.IsFunc n ZFSet.omega.{u} f ∧
      (∀ i ∈ n, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ f →
        ∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
          (∀ x ∈ v, x = ZFSet.pair d k ∨ x ∈ u) ∧ ZFSet.pair d k ∈ v ∧ u ⊆ v) ∧
      (∀ i ∈ n, ∀ j ∈ n, i ∈ j → ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
        ∀ kj ∈ ZFSet.omega.{u}, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
      (∀ i ∈ n, ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
        ∀ k' ∈ ki, (∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧
            (∀ a ∈ dom u, a ∈ d) ∧
            (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
          ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ↔
    IsInitialSuccs T u n f := by
  unfold IsInitialSuccs
  have hSn : ∀ k, (∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧
      (∀ a ∈ dom u, a ∈ d) ∧ (∀ x ∈ v, x = ZFSet.pair d k ∨ x ∈ u) ∧
      ZFSet.pair d k ∈ v ∧ u ⊆ v) ↔ snoc u k ∈ T := fun k =>
    ⟨fun ⟨v, hvT, h⟩ => (isSnoc_iff_pureDelta0 huFin).mp h ▸ hvT,
     fun hsnT => ⟨snoc u k, hsnT, (isSnoc_iff_pureDelta0 huFin).mpr rfl⟩⟩
  simp_rw [hSn]

/-- `PureDelta0` predicate for `FirstK (ρ tIdx) (ρ uIdx) (ρ nIdx) (ρ kIdx)`
given `ρ uIdx ∈ finSeqs ω`, `ρ fsIdx = finSeqs ω`, `ρ wIdx = ω`. -/
private theorem pureDelta0_firstK (fsIdx wIdx tIdx uIdx nIdx kIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ f ∈ ρ fsIdx,
        (ZFSet.IsFunc (ρ nIdx) (ρ wIdx) f ∧
          (∀ i ∈ ρ nIdx, ∀ k ∈ ρ wIdx, ZFSet.pair i k ∈ f →
            ∃ v ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom (ρ uIdx)) ∧
              (∀ a ∈ dom (ρ uIdx), a ∈ d) ∧
              (∀ x ∈ v, x = ZFSet.pair d k ∨ x ∈ ρ uIdx) ∧ ZFSet.pair d k ∈ v ∧ ρ uIdx ⊆ v) ∧
          (∀ i ∈ ρ nIdx, ∀ j ∈ ρ nIdx, i ∈ j → ∀ ki ∈ ρ wIdx, ZFSet.pair i ki ∈ f →
            ∀ kj ∈ ρ wIdx, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
          (∀ i ∈ ρ nIdx, ∀ ki ∈ ρ wIdx, ZFSet.pair i ki ∈ f →
            ∀ k' ∈ ki, (∃ v ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom (ρ uIdx)) ∧
                (∀ a ∈ dom (ρ uIdx), a ∈ d) ∧
                (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ ρ uIdx) ∧
                ZFSet.pair d k' ∈ v ∧ ρ uIdx ⊆ v) →
              ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
        ∃ i ∈ ρ nIdx, ZFSet.pair i (ρ kIdx) ∈ f) :=
  PureDelta0.bex fsIdx
    ((pureDelta0_isInitialSuccs (wIdx + 1) (tIdx + 1) (uIdx + 1) (nIdx + 1) 0).and
      (PureDelta0.bex (nIdx + 1) (PureDelta0.pair_mem 0 (kIdx + 2) 1)))

/-- `PureDelta0` predicate for `ρ xIdx ∈ KeepNodes (ρ tIdx) (ρ sIdx) (ρ nIdx)`
given `ρ tIdx ⊆ finSeqs ω`, `ρ fsIdx = finSeqs ω`, `ρ wIdx = ω`. -/
private theorem pureDelta0_mem_keepNodes (fsIdx wIdx tIdx sIdx nIdx xIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ xIdx ∈ ρ tIdx ∧ ρ sIdx ⊆ ρ xIdx ∧
      (∃ d ∈ ρ wIdx, (d ∈ ρ nIdx ∨ d = ρ nIdx) ∧
        (∀ a ∈ d, a ∈ dom (ρ xIdx)) ∧ (∀ a ∈ dom (ρ xIdx), a ∈ d)) ∧
      ∀ m ∈ dom (ρ xIdx), (∀ a ∈ dom (ρ sIdx), a ∈ m) →
        ∃ u ∈ ρ tIdx, u = restrict (ρ xIdx) m ∧
          ∃ k ∈ ρ wIdx, ZFSet.pair m k ∈ ρ xIdx ∧
            ∃ f ∈ ρ fsIdx,
              (ZFSet.IsFunc (ρ nIdx) (ρ wIdx) f ∧
                (∀ i ∈ ρ nIdx, ∀ k' ∈ ρ wIdx, ZFSet.pair i k' ∈ f →
                  ∃ v ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
                    (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) ∧
                (∀ i ∈ ρ nIdx, ∀ j ∈ ρ nIdx, i ∈ j → ∀ ki ∈ ρ wIdx, ZFSet.pair i ki ∈ f →
                  ∀ kj ∈ ρ wIdx, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
                (∀ i ∈ ρ nIdx, ∀ ki ∈ ρ wIdx, ZFSet.pair i ki ∈ f →
                  ∀ k' ∈ ki, (∃ v ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom u) ∧
                      (∀ a ∈ dom u, a ∈ d) ∧
                      (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
                    ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
              ∃ i ∈ ρ nIdx, ZFSet.pair i k ∈ f) :=
  (PureDelta0.mem xIdx tIdx).and
    ((PureDelta0.subset sIdx xIdx).and
      ((PureDelta0.bex wIdx (((PureDelta0.mem 0 (nIdx + 1)).or (PureDelta0.eq 0 (nIdx + 1))).and
          ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 (xIdx + 2))).and
            (PureDelta0.ball_dom (xIdx + 1) (PureDelta0.mem 0 1))))).and
        (PureDelta0.ball_dom xIdx ((PureDelta0.ball_dom (sIdx + 1) (PureDelta0.mem 0 1)).imp
          (PureDelta0.bex (tIdx + 1) ((pureDelta0_isRestrict (xIdx + 2) 1 0).and
            (PureDelta0.bex (wIdx + 2) ((PureDelta0.pair_mem 2 0 (xIdx + 3)).and
              (pureDelta0_firstK (fsIdx + 3) (wIdx + 3) (tIdx + 3) 1 (nIdx + 3) 0)))))))))

omit [TransitiveModel M] in
theorem mem_keepNodes_iff_pureDelta0 {T s n t : ZFSet.{u}} (hT : IsLaverTree M T) :
    (t ∈ T ∧ s ⊆ t ∧
      (∃ d ∈ ZFSet.omega.{u}, (d ∈ n ∨ d = n) ∧
        (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d)) ∧
      ∀ m ∈ dom t, (∀ a ∈ dom s, a ∈ m) →
        ∃ u ∈ T, u = restrict t m ∧
          ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair m k ∈ t ∧
            ∃ f ∈ finSeqs ZFSet.omega.{u},
              (ZFSet.IsFunc n ZFSet.omega.{u} f ∧
                (∀ i ∈ n, ∀ k' ∈ ZFSet.omega.{u}, ZFSet.pair i k' ∈ f →
                  ∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
                    (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) ∧
                (∀ i ∈ n, ∀ j ∈ n, i ∈ j → ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
                  ∀ kj ∈ ZFSet.omega.{u}, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
                (∀ i ∈ n, ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
                  ∀ k' ∈ ki, (∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧
                      (∀ a ∈ dom u, a ∈ d) ∧
                      (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
                    ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
              ∃ i ∈ n, ZFSet.pair i k ∈ f) ↔
    t ∈ KeepNodes T s n := by
  unfold KeepNodes
  rw [ZFSet.mem_sep]
  refine and_congr_right fun htT => and_congr_right fun _ => ?_
  have htFin := hT.2.1 htT
  have hDomIff : (∃ d ∈ ZFSet.omega.{u}, (d ∈ n ∨ d = n) ∧
      (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d)) ↔ dom t ∈ insert n n := by
    rw [ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨d, _, hd, h1, h2⟩
      have heq : d = dom t := ZFSet.ext fun a => ⟨h1 a, h2 a⟩
      exact heq ▸ hd.symm
    · intro h
      exact ⟨dom t, finSeqs_dom_mem_omega htFin, h.symm, fun _ hx => hx, fun _ hx => hx⟩
  refine and_congr hDomIff (forall_congr' fun m => imp_congr_right fun hm =>
    imp_congr_right fun _ => ?_)
  constructor
  · rintro ⟨u, huT, rfl, k, _, hmk, f, hfFin, hfRaw, hi⟩
    have hkEq : k = apply t m := (apply_eq_of_mem (finSeqs_isFunction htFin) hmk).symm
    rw [← hkEq]
    exact ⟨f, hfFin, (isInitialSuccs_iff_pureDelta0 (hT.2.1 huT)).mp hfRaw, hi⟩
  · rintro ⟨f, hfFin, hf, hi⟩
    have hResT : restrict t m ∈ T := hT.2.2.1 t htT m hm
    exact ⟨restrict t m, hResT, rfl, apply t m, finSeqs_apply_mem_omega htFin hm,
      pair_apply_mem (finSeqs_isFunction htFin) hm, f, hfFin,
      (isInitialSuccs_iff_pureDelta0 (hT.2.1 hResT)).mpr hf, hi⟩

theorem KeepNodes.mem_M {T s n : ZFSet.{u}} (hT : IsLaverTree M T)
    (hsM : s ∈ M) (hnM : n ∈ M) : KeepNodes T s n ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hD1 := (pureDelta0_mem_keepNodes 1 2 3 4 5 0).toDefinable1 (M := M)
    [finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, T, s, n] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hFS
      · exact hW
      · exact hT.1
      · exact hsM
      · exact hnM)
  have hEq : KeepNodes T s n = ZFSet.sep (fun t => t ∈ KeepNodes T s n) T := by
    ext t; rw [ZFSet.mem_sep]
    exact ⟨fun h => ⟨KeepNodes.subset T s n h, h⟩, fun h => h.2⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact mem_keepNodes_iff_pureDelta0 hT) hT.1

end InitialSuccessors

/-! ## Section 4: Axiom A Orderings `≤_n` and Fusion for Laver Forcing -/

section LaverFusion

/-- `LaverLeAt M n T' T`: `T' ≤_n T` in Laver forcing — `T' ⊆ T` share the same stem `s` and
`KeepNodes T s n ⊆ T'`. -/
def LaverLeAt (M : Set ZFSet.{u}) (n T' T : ZFSet.{u}) : Prop :=
  IsLaverTree M T' ∧ IsLaverTree M T ∧ T' ⊆ T ∧
  ∃ s, IsLaverStem T s ∧ IsLaverStem T' s ∧ KeepNodes T s n ⊆ T'

omit [TransitiveModel M] in
theorem LaverLeAt.refl {n T : ZFSet.{u}} (hT : IsLaverTree M T) : LaverLeAt M n T T :=
  let ⟨s, hs⟩ := hT.2.2.2
  ⟨hT, hT, fun _ h => h, s, hs, hs, KeepNodes.subset T s n⟩

omit [TransitiveModel M] in
theorem LaverLeAt.trans {n T₂ T₁ T₀ : ZFSet.{u}} (hnW : n ∈ ZFSet.omega.{u})
    (h21 : LaverLeAt M n T₂ T₁) (h10 : LaverLeAt M n T₁ T₀) : LaverLeAt M n T₂ T₀ := by
  obtain ⟨hT₂, hT₁, hSub21, s₁, hs₁, hs₂, hKeep21⟩ := h21
  obtain ⟨_, hT₀, hSub10, s₀, hs₀, hs₁', hKeep10⟩ := h10
  have hsEq : s₁ = s₀ := hs₁.unique hT₁.2.1 hs₁'
  subst hsEq
  have hEq := KeepNodes.eq_of_le hT₁ hT₀ hSub10 hs₀ hnW hKeep10
  exact ⟨hT₂, hT₀, fun _ h => hSub10 (hSub21 h), s₁, hs₀, hs₂, hEq ▸ hKeep21⟩

omit [TransitiveModel M] in
theorem LaverLeAt.mono {m n T' T : ZFSet.{u}} (hmW : m ∈ ZFSet.omega.{u})
    (hnW : n ∈ ZFSet.omega.{u}) (hmn : m ⊆ n) (h : LaverLeAt M n T' T) : LaverLeAt M m T' T := by
  obtain ⟨hT', hT, hSub, s, hs, hs', hKeep⟩ := h
  exact ⟨hT', hT, hSub, s, hs, hs', fun t ht => hKeep (KeepNodes.mono hT hs hmW hnW hmn ht)⟩

/-- The sequence `n ↦ ≤_n` of Axiom A partial orders on `laverPoset M` as a set in `M`. -/
noncomputable def laverLeAtSet (M : Set ZFSet.{u}) [TransitiveModel M] (n : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ T' T, pr = ZFSet.pair T' T ∧ LaverLeAt M n T' T)
    (ZFSet.prod (laverP M) (laverP M))

/-- The full function `ω → 𝒫^M(P × P)` mapping `n ↦ laverLeAtSet M n`. -/
noncomputable def laverLeSeq (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u},
      ∃ R ∈ TransitiveModel.powersetIn M (ZFSet.prod (laverP M) (laverP M)),
        pr = ZFSet.pair n R ∧ R = laverLeAtSet M n)
    (ZFSet.prod ZFSet.omega.{u}
      (TransitiveModel.powersetIn M (ZFSet.prod (laverP M) (laverP M))))

theorem laverLeAt_iff_pureDelta0 {n T' T : ZFSet.{u}}
    (hT' : T' ∈ laverP M) (hT : T ∈ laverP M) :
    (T' ⊆ T ∧ ∃ s ∈ T,
      (s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
        ∀ t ∈ T, s ⊆ t → ∀ N ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
          ∃ u ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
            (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
      (s ∈ T' ∧ (∀ t ∈ T', t ⊆ s ∨ s ⊆ t) ∧
        ∀ t ∈ T', s ⊆ t → ∀ N ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
          ∃ u ∈ T', ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
            (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
      ∀ t ∈ T, (t ∈ T ∧ s ⊆ t ∧
        (∃ d ∈ ZFSet.omega.{u}, (d ∈ n ∨ d = n) ∧
          (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d)) ∧
        ∀ m ∈ dom t, (∀ a ∈ dom s, a ∈ m) →
          ∃ u ∈ T, u = restrict t m ∧
            ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair m k ∈ t ∧
              ∃ f ∈ finSeqs ZFSet.omega.{u},
                (ZFSet.IsFunc n ZFSet.omega.{u} f ∧
                  (∀ i ∈ n, ∀ k' ∈ ZFSet.omega.{u}, ZFSet.pair i k' ∈ f →
                    ∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
                      (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) ∧
                  (∀ i ∈ n, ∀ j ∈ n, i ∈ j → ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
                    ∀ kj ∈ ZFSet.omega.{u}, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
                  (∀ i ∈ n, ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
                    ∀ k' ∈ ki, (∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧
                        (∀ a ∈ dom u, a ∈ d) ∧
                        (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
                      ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
                ∃ i ∈ n, ZFSet.pair i k ∈ f) → t ∈ T') ↔
    LaverLeAt M n T' T := by
  have hLT' := mem_laverP.mp hT'
  have hLT := mem_laverP.mp hT
  unfold LaverLeAt
  rw [and_iff_right hLT', and_iff_right hLT]
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨s, _, hs1, hs2, hKeep⟩
    refine ⟨s, (isLaverStem_iff_pureDelta0 hLT.2.1).mp hs1,
      (isLaverStem_iff_pureDelta0 hLT'.2.1).mp hs2, fun t ht => ?_⟩
    exact hKeep t (KeepNodes.subset T s n ht) ((mem_keepNodes_iff_pureDelta0 hLT).mpr ht)
  · rintro ⟨s, hs1, hs2, hKeep⟩
    refine ⟨s, hs1.1, (isLaverStem_iff_pureDelta0 hLT.2.1).mpr hs1,
      (isLaverStem_iff_pureDelta0 hLT'.2.1).mpr hs2, fun t _ htRaw => ?_⟩
    exact hKeep ((mem_keepNodes_iff_pureDelta0 hLT).mp htRaw)

theorem laverLeAtSet_mem {n : ZFSet.{u}} (hnM : n ∈ M) : laverLeAtSet M n ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  -- Indices for `bex_pair 0`: `0 = T, 1 = T', 2 = pr, 3 = fs, 4 = ω, 5 = n`
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ T' T, ρ 0 = ZFSet.pair T' T ∧
        T' ⊆ T ∧ ∃ s ∈ T,
          (s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
            ∀ t ∈ T, s ⊆ t → ∀ N ∈ ρ 2, ∃ k ∈ ρ 2, N ∈ k ∧
              ∃ u ∈ T, ∃ d ∈ ρ 2, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
          (s ∈ T' ∧ (∀ t ∈ T', t ⊆ s ∨ s ⊆ t) ∧
            ∀ t ∈ T', s ⊆ t → ∀ N ∈ ρ 2, ∃ k ∈ ρ 2, N ∈ k ∧
              ∃ u ∈ T', ∃ d ∈ ρ 2, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
          ∀ t ∈ T, (t ∈ T ∧ s ⊆ t ∧
            (∃ d ∈ ρ 2, (d ∈ ρ 3 ∨ d = ρ 3) ∧
              (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d)) ∧
            ∀ m ∈ dom t, (∀ a ∈ dom s, a ∈ m) →
              ∃ u ∈ T, u = restrict t m ∧
                ∃ k ∈ ρ 2, ZFSet.pair m k ∈ t ∧
                  ∃ f ∈ ρ 1,
                    (ZFSet.IsFunc (ρ 3) (ρ 2) f ∧
                      (∀ i ∈ ρ 3, ∀ k' ∈ ρ 2, ZFSet.pair i k' ∈ f →
                        ∃ v ∈ T, ∃ d ∈ ρ 2, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
                          (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧
                          ZFSet.pair d k' ∈ v ∧ u ⊆ v) ∧
                      (∀ i ∈ ρ 3, ∀ j ∈ ρ 3, i ∈ j → ∀ ki ∈ ρ 2, ZFSet.pair i ki ∈ f →
                        ∀ kj ∈ ρ 2, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
                      (∀ i ∈ ρ 3, ∀ ki ∈ ρ 2, ZFSet.pair i ki ∈ f →
                        ∀ k' ∈ ki, (∃ v ∈ T, ∃ d ∈ ρ 2, (∀ a ∈ d, a ∈ dom u) ∧
                            (∀ a ∈ dom u, a ∈ d) ∧
                            (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧
                            ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
                          ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
                    ∃ i ∈ ρ 3, ZFSet.pair i k ∈ f) → t ∈ T') :=
    PureDelta0.bex_pair 0 ((PureDelta0.subset 1 0).and
      (PureDelta0.bex 0 ((pureDelta0_isLaverStem 5 1 0).and
        ((pureDelta0_isLaverStem 5 2 0).and
          (PureDelta0.ball 1 ((pureDelta0_mem_keepNodes 5 6 2 1 7 0).imp
            (PureDelta0.mem 0 3)))))))
  have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, n]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
  have hEq : laverLeAtSet M n = ZFSet.sep (fun pr =>
      ∃ T' T, pr = ZFSet.pair T' T ∧ T' ∈ laverP M ∧ T ∈ laverP M ∧ LaverLeAt M n T' T)
      (ZFSet.prod (laverP M) (laverP M)) := by
    ext pr; simp only [laverLeAtSet, ZFSet.mem_sep]
    refine and_congr_right fun hpr => exists_congr fun T' => exists_congr fun T =>
      and_congr_right fun heq => ?_
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (heq ▸ hpr)
    exact ⟨fun h => ⟨h1, h2, h⟩, fun h => h.2.2⟩
  rw [hEq]
  refine TransitiveModel.sep_mem_of_definable
    (hD1.and (Delta0Pred.mem_const (TransitiveModel.prod_mem laverP_mem laverP_mem) 0).toDefinable
      |>.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem laverP_mem laverP_mem)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  constructor
  · rintro ⟨⟨T', T, heq, hBody⟩, hpr⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (heq ▸ hpr)
    exact ⟨T', T, heq, h1, h2, (laverLeAt_iff_pureDelta0 h1 h2).mp hBody⟩
  · rintro ⟨T', T, heq, h1, h2, hLe⟩
    exact ⟨⟨T', T, heq, (laverLeAt_iff_pureDelta0 h1 h2).mpr hLe⟩,
      heq ▸ ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩⟩

theorem laverLeSeq_mem : laverLeSeq M ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hPP : ZFSet.prod (laverP M) (laverP M) ∈ M :=
    TransitiveModel.prod_mem laverP_mem laverP_mem
  have hPowPP : TransitiveModel.powersetIn M (ZFSet.prod (laverP M) (laverP M)) ∈ M :=
    TransitiveModel.powersetIn_mem hPP
  -- Indices for `bex_pair 0`: `0 = R, 1 = n, 2 = pr, 3 = PP, 4 = fs, 5 = ω`
  -- Inside `ball 3 (p ∈ PP)`: `0 = p, 1 = R, 2 = n, 3 = pr, 4 = PP, 5 = fs, 6 = ω`
  -- Inside `bex_pair 0`: `0 = T, 1 = T', 2 = p, 3 = R, 4 = n, 5 = pr, 6 = PP, 7 = fs, 8 = ω`
  have hBody : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ T' T, ρ 0 = ZFSet.pair T' T ∧
        T' ⊆ T ∧ ∃ s ∈ T,
          (s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
            ∀ t ∈ T, s ⊆ t → ∀ N ∈ ρ 6, ∃ k ∈ ρ 6, N ∈ k ∧
              ∃ u ∈ T, ∃ d ∈ ρ 6, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
          (s ∈ T' ∧ (∀ t ∈ T', t ⊆ s ∨ s ⊆ t) ∧
            ∀ t ∈ T', s ⊆ t → ∀ N ∈ ρ 6, ∃ k ∈ ρ 6, N ∈ k ∧
              ∃ u ∈ T', ∃ d ∈ ρ 6, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
          ∀ t ∈ T, (t ∈ T ∧ s ⊆ t ∧
            (∃ d ∈ ρ 6, (d ∈ ρ 2 ∨ d = ρ 2) ∧
              (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d)) ∧
            ∀ m ∈ dom t, (∀ a ∈ dom s, a ∈ m) →
              ∃ u ∈ T, u = restrict t m ∧
                ∃ k ∈ ρ 6, ZFSet.pair m k ∈ t ∧
                  ∃ f ∈ ρ 5,
                    (ZFSet.IsFunc (ρ 2) (ρ 6) f ∧
                      (∀ i ∈ ρ 2, ∀ k' ∈ ρ 6, ZFSet.pair i k' ∈ f →
                        ∃ v ∈ T, ∃ d ∈ ρ 6, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
                          (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧
                          ZFSet.pair d k' ∈ v ∧ u ⊆ v) ∧
                      (∀ i ∈ ρ 2, ∀ j ∈ ρ 2, i ∈ j → ∀ ki ∈ ρ 6, ZFSet.pair i ki ∈ f →
                        ∀ kj ∈ ρ 6, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
                      (∀ i ∈ ρ 2, ∀ ki ∈ ρ 6, ZFSet.pair i ki ∈ f →
                        ∀ k' ∈ ki, (∃ v ∈ T, ∃ d ∈ ρ 6, (∀ a ∈ d, a ∈ dom u) ∧
                            (∀ a ∈ dom u, a ∈ d) ∧
                            (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧
                            ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
                          ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
                    ∃ i ∈ ρ 2, ZFSet.pair i k ∈ f) → t ∈ T') :=
    PureDelta0.bex_pair 0 ((PureDelta0.subset 1 0).and
      (PureDelta0.bex 0 ((pureDelta0_isLaverStem 9 1 0).and
        ((pureDelta0_isLaverStem 9 2 0).and
          (PureDelta0.ball 1 ((pureDelta0_mem_keepNodes 9 10 2 1 6 0).imp
            (PureDelta0.mem 0 3)))))))
  -- Indices for `hRaw`: `0 = pr, 1 = PP, 2 = fs, 3 = ω, 4 = PowPP`
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n R, ρ 0 = ZFSet.pair n R ∧ n ∈ ρ 3 ∧ R ∈ ρ 4 ∧
        R ⊆ ρ 1 ∧ ∀ p ∈ ρ 1, (p ∈ R ↔
          ∃ T' T, p = ZFSet.pair T' T ∧
            T' ⊆ T ∧ ∃ s ∈ T,
              (s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
                ∀ t ∈ T, s ⊆ t → ∀ N ∈ ρ 3, ∃ k ∈ ρ 3, N ∈ k ∧
                  ∃ u ∈ T, ∃ d ∈ ρ 3, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                    (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
              (s ∈ T' ∧ (∀ t ∈ T', t ⊆ s ∨ s ⊆ t) ∧
                ∀ t ∈ T', s ⊆ t → ∀ N ∈ ρ 3, ∃ k ∈ ρ 3, N ∈ k ∧
                  ∃ u ∈ T', ∃ d ∈ ρ 3, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                    (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
              ∀ t ∈ T, (t ∈ T ∧ s ⊆ t ∧
                (∃ d ∈ ρ 3, (d ∈ n ∨ d = n) ∧
                  (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d)) ∧
                ∀ m ∈ dom t, (∀ a ∈ dom s, a ∈ m) →
                  ∃ u ∈ T, u = restrict t m ∧
                    ∃ k ∈ ρ 3, ZFSet.pair m k ∈ t ∧
                      ∃ f ∈ ρ 2,
                        (ZFSet.IsFunc n (ρ 3) f ∧
                          (∀ i ∈ n, ∀ k' ∈ ρ 3, ZFSet.pair i k' ∈ f →
                            ∃ v ∈ T, ∃ d ∈ ρ 3, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
                              (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧
                              ZFSet.pair d k' ∈ v ∧ u ⊆ v) ∧
                          (∀ i ∈ n, ∀ j ∈ n, i ∈ j → ∀ ki ∈ ρ 3, ZFSet.pair i ki ∈ f →
                            ∀ kj ∈ ρ 3, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
                          (∀ i ∈ n, ∀ ki ∈ ρ 3, ZFSet.pair i ki ∈ f →
                            ∀ k' ∈ ki, (∃ v ∈ T, ∃ d ∈ ρ 3, (∀ a ∈ d, a ∈ dom u) ∧
                                (∀ a ∈ dom u, a ∈ d) ∧
                                (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧
                                ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
                              ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
                        ∃ i ∈ n, ZFSet.pair i k ∈ f) → t ∈ T')) :=
    PureDelta0.bex_pair 0 ((PureDelta0.mem 1 5).and ((PureDelta0.mem 0 6).and
      ((PureDelta0.subset 0 3).and (PureDelta0.ball 3 ((PureDelta0.mem 0 1).iff hBody)))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [ZFSet.prod (laverP M) (laverP M), finSeqs ZFSet.omega.{u}, ZFSet.omega.{u},
     TransitiveModel.powersetIn M (ZFSet.prod (laverP M) (laverP M))] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hW hPowPP)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  constructor
  · rintro ⟨n, R, heq, hnW, hRPow, hRSub, hRiff⟩
    refine ⟨n, hnW, R, hRPow, heq, ZFSet.ext fun p => ?_⟩
    rw [laverLeAtSet, ZFSet.mem_sep]
    constructor
    · intro hpR
      have hpPP : p ∈ ZFSet.prod (laverP M) (laverP M) := hRSub hpR
      obtain ⟨T', T, hpEq, hB⟩ := (hRiff p hpPP).mp hpR
      obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hpEq ▸ hpPP)
      exact ⟨hpPP, T', T, hpEq, (laverLeAt_iff_pureDelta0 h1 h2).mp hB⟩
    · rintro ⟨hpPP, T', T, hpEq, hLe⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hpEq ▸ hpPP)
      exact (hRiff p hpPP).mpr ⟨T', T, hpEq, (laverLeAt_iff_pureDelta0 h1 h2).mpr hLe⟩
  · rintro ⟨n, hnW, R, hRPow, heq, rfl⟩
    refine ⟨n, laverLeAtSet M n, heq, hnW, hRPow, ZFSet.sep_subset, fun p hpPP => ?_⟩
    rw [laverLeAtSet, ZFSet.mem_sep, and_iff_right hpPP]
    refine exists_congr fun T' => exists_congr fun T => and_congr_right fun hpEq => ?_
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hpEq ▸ hpPP)
    exact (laverLeAt_iff_pureDelta0 h1 h2).symm

theorem laverLeSeq_isFunction : IsFunction (laverLeSeq M) ∧ dom (laverLeSeq M) = ZFSet.omega.{u} ∧
    ∀ n ∈ ZFSet.omega.{u}, apply (laverLeSeq M) n = laverLeAtSet M n := by
  have hTrans := TransitiveModel.trans (M := M)
  have hPP := TransitiveModel.prod_mem (M := M) laverP_mem laverP_mem
  have hFn : IsFunction (laverLeSeq M) := by
    refine ⟨fun pr hpr => ?_, fun n R₁ R₂ h1 h2 => ?_⟩
    · obtain ⟨_, n, _, R, _, rfl, _⟩ := ZFSet.mem_sep.mp hpr; exact ⟨n, R, rfl⟩
    · obtain ⟨_, n1, _, R1, _, heq1, hR1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
      obtain ⟨_, n2, _, R2, _, heq2, hR2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
      rw [hR1, hR2]
  have hPair : ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair n (laverLeAtSet M n) ∈ laverLeSeq M := by
    intro n hnW
    have hRM : laverLeAtSet M n ∈ M := laverLeAtSet_mem (hTrans TransitiveModel.omega_mem hnW)
    have hRPow : laverLeAtSet M n ∈
        TransitiveModel.powersetIn M (ZFSet.prod (laverP M) (laverP M)) :=
      (TransitiveModel.mem_powersetIn hPP).mpr ⟨hRM, ZFSet.sep_subset⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hRPow⟩,
      n, hnW, laverLeAtSet M n, hRPow, rfl, rfl⟩
  have hDom : dom (laverLeSeq M) = ZFSet.omega.{u} := by
    ext n; rw [mem_dom]; constructor
    · rintro ⟨R, hR⟩
      obtain ⟨_, n', hn', _, _, heq, _⟩ := ZFSet.mem_sep.mp hR
      exact (ZFSet.pair_inj.mp heq).1 ▸ hn'
    · intro hn; exact ⟨laverLeAtSet M n, hPair n hn⟩
  exact ⟨hFn, hDom, fun n hn => apply_eq_of_mem hFn (hPair n hn)⟩

theorem pair_mem_laverLeAtSet {n T' T : ZFSet.{u}} :
    ZFSet.pair T' T ∈ laverLeAtSet M n ↔ LaverLeAt M n T' T := by
  unfold laverLeAtSet
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, mem_laverP, mem_laverP]
  constructor
  · rintro ⟨_, a, b, heq, hLe⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact hLe
  · intro hLe
    exact ⟨⟨hLe.1, hLe.2.1⟩, T', T, rfl, hLe⟩

/-- **Fusion Lemma for Laver Forcing**: any sequence `T_0 ≥_0 T_1 ≥_1 T_2 ≥_2 ...` in `M` has a
fusion lower bound `T_∞ = ⋂_n T_n ∈ laverP M` with `T_∞ ≤_n T_n` for all `n ∈ ω`. -/
theorem laver_fusion {seq : ZFSet.{u}} (hseqM : seq ∈ M)
    (hseqF : ZFSet.IsFunc ZFSet.omega.{u} (laverP M) seq)
    (hDesc : ∀ n ∈ ZFSet.omega.{u},
      LaverLeAt M n (apply seq (insert n n)) (apply seq n)) :
    ∃ Tinf ∈ laverP M, ∀ n ∈ ZFSet.omega.{u}, LaverLeAt M n Tinf (apply seq n) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hT0 : IsLaverTree M (apply seq (zfNat.{u} 0)) :=
    mem_laverP.mp (apply_mem_codomain hseqF ZFSet.omega_zero)
  obtain ⟨s, hs0⟩ := hT0.2.2.2
  have hTn : ∀ m : ℕ, IsLaverTree M (apply seq (zfNat.{u} m)) ∧
      IsLaverStem (apply seq (zfNat.{u} m)) s := by
    intro m; induction m with
    | zero => exact ⟨hT0, hs0⟩
    | succ k ih =>
      obtain ⟨_, _, _, s', hs', hs'1, _⟩ := hDesc (zfNat k) (zfNat_mem_omega k)
      have heq : s' = s := hs'.unique ih.1.2.1 ih.2
      exact ⟨mem_laverP.mp (apply_mem_codomain hseqF (zfNat_mem_omega (k + 1))), heq ▸ hs'1⟩
  have hLeStep : ∀ n j : ℕ, n ≤ j →
      LaverLeAt M (zfNat.{u} n) (apply seq (zfNat.{u} j)) (apply seq (zfNat.{u} n)) := by
    intro n j hnj
    induction j with
    | zero =>
      have hn0 : n = 0 := Nat.eq_zero_of_le_zero hnj
      subst hn0; exact LaverLeAt.refl (hTn 0).1
    | succ k ih =>
      rcases Nat.eq_or_lt_of_le hnj with rfl | hlt
      · exact LaverLeAt.refl (hTn (k + 1)).1
      · have hnk : n ≤ k := Nat.le_of_lt_succ hlt
        have hSub : zfNat.{u} n ⊆ zfNat.{u} k := zfNat_subset_iff.mpr hnk
        have hStep : LaverLeAt M (zfNat.{u} n) (apply seq (zfNat.{u} (k + 1)))
            (apply seq (zfNat.{u} k)) :=
          (hDesc (zfNat k) (zfNat_mem_omega k)).mono (zfNat_mem_omega n) (zfNat_mem_omega k) hSub
        exact hStep.trans (zfNat_mem_omega n) (ih hnk)
  have hSubAll : ∀ i j : ℕ, i ≤ j → apply seq (zfNat.{u} j) ⊆ apply seq (zfNat.{u} i) :=
    fun i j hij => (hLeStep i j hij).2.2.1
  -- Define `Tinf = ⋂_{n ∈ ω} apply seq n`.
  let Tinf := ZFSet.sep (fun t => ∀ n ∈ ZFSet.omega.{u}, ∀ T ∈ ran seq,
      ZFSet.pair n T ∈ seq → t ∈ T) (apply seq (zfNat.{u} 0))
  have hTinfM : Tinf ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ n ∈ ρ 1, ∀ T ∈ ran (ρ 2), ZFSet.pair n T ∈ ρ 2 → ρ 0 ∈ T) :=
      PureDelta0.ball 1 (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp
        (PureDelta0.mem 2 0)))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hT0.1
  have hMemTinf : ∀ t, t ∈ Tinf ↔ ∀ m : ℕ, t ∈ apply seq (zfNat.{u} m) := by
    intro t; simp only [Tinf, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, hall⟩ m
      have hp := pair_apply_mem (isFunction_of_isFunc hseqF)
        ((dom_eq_of_isFunc hseqF).symm ▸ zfNat_mem_omega m)
      exact hall (zfNat m) (zfNat_mem_omega m) _ (mem_ran.mpr ⟨zfNat m, hp⟩) hp
    · intro hall
      refine ⟨hall 0, fun n hn T _ hnT => ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      have hTEq : T = apply seq (zfNat.{u} m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hseqF) hnT).symm
      exact hTEq ▸ hall m
  have hKeepInTinf : ∀ m : ℕ, KeepNodes (apply seq (zfNat.{u} m)) s (zfNat.{u} m) ⊆ Tinf := by
    intro m t ht
    rw [hMemTinf]; intro j
    by_cases hmj : m ≤ j
    · obtain ⟨_, _, _, s', hs', _, hK⟩ := hLeStep m j hmj
      have hsEq : s' = s := hs'.unique (hTn m).1.2.1 (hTn m).2
      exact hK (hsEq.symm ▸ ht)
    · exact hSubAll j m (Nat.le_of_not_le hmj) (KeepNodes.subset _ s _ ht)
  have hStemInf : IsLaverStem Tinf s := by
    refine ⟨(hMemTinf s).mpr (fun m => (hTn m).2.1),
      fun t ht => hs0.2.1 t ((hMemTinf t).mp ht 0), fun t ht hst M_bd hMW => ?_⟩
    have htFin := hT0.2.1 ((hMemTinf t).mp ht 0)
    obtain ⟨dt, hdt⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega htFin)
    obtain ⟨Mb, rfl⟩ := mem_omega_iff.mp hMW
    -- Find `N : ℕ` strictly larger than `dt`, `Mb + 1`, and every `apply t i` (`i < dt`).
    have hMaxBound : ∃ B : ℕ, ∀ i : ℕ, i < dt → apply t (zfNat.{u} i) ∈ zfNat.{u} B := by
      have aux : ∀ d : ℕ, (∀ i : ℕ, i < d → zfNat.{u} i ∈ dom t) →
          ∃ B : ℕ, ∀ i : ℕ, i < d → apply t (zfNat.{u} i) ∈ zfNat.{u} B := by
        intro d; induction d with
        | zero => intro _; exact ⟨0, fun _ h => (Nat.not_lt_zero _ h).elim⟩
        | succ k ih =>
          intro hdom
          obtain ⟨B, hB⟩ := ih fun i hi => hdom i (Nat.lt_succ_of_lt hi)
          have hkIn : zfNat.{u} k ∈ dom t := hdom k (Nat.lt_succ_self k)
          obtain ⟨val, hval⟩ := mem_omega_iff.mp (finSeqs_apply_mem_omega htFin hkIn)
          refine ⟨max B (val + 1), fun i hi => ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
          · exact zfNat_subset_iff.mpr (Nat.le_max_left B (val + 1)) (hB i hlt)
          · rw [hval]
            exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le (Nat.lt_succ_self val)
              (Nat.le_max_right B (val + 1)))
      exact aux dt fun i hi => hdt.symm ▸ zfNat_mem_iff.mpr hi
    obtain ⟨B, hB⟩ := hMaxBound
    let N := max (max (dt + 1) (Mb + 2)) (B + 1)
    have hdtN : dt < N :=
      Nat.lt_of_lt_of_le (Nat.lt_succ_self dt)
        (Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_left _ _))
    have hMbN : Mb + 1 < N :=
      Nat.lt_of_lt_of_le (Nat.lt_succ_self (Mb + 1))
        (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_left _ _))
    have hBN : B ≤ N :=
      Nat.le_trans (Nat.le_succ B) (Nat.le_max_right _ _)
    have htKeepN : t ∈ KeepNodes (apply seq (zfNat.{u} N)) s (zfNat.{u} N) := by
      refine ZFSet.mem_sep.mpr ⟨(hMemTinf t).mp ht N, hst,
        hdt.symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_lt hdtN), fun m hm hsm => ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega htFin) hm)
      have hidt : i < dt := zfNat_mem_iff.mp (hdt ▸ hm)
      have hAppLt : apply t (zfNat.{u} i) ∈ zfNat.{u} N :=
        zfNat_subset_iff.mpr hBN (hB i hidt)
      have hResT : restrict t (zfNat.{u} i) ∈ apply seq (zfNat.{u} N) :=
        (hTn N).1.2.2.1 t ((hMemTinf t).mp ht N) (zfNat i) hm
      have hsRes : s ⊆ restrict t (zfNat.{u} i) := fun pr hpr => by
        obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT0.2.1 hs0.1)).1 pr hpr
        exact pair_mem_restrict.mpr ⟨hst hpr, hsm (mem_dom.mpr ⟨b, hpr⟩)⟩
      have hSnT : snoc (restrict t (zfNat.{u} i)) (apply t (zfNat.{u} i)) ∈
          apply seq (zfNat.{u} N) := by
        rw [← restrict_succ_eq_snoc htFin hm]
        have hSub : insert (zfNat.{u} i) (zfNat.{u} i) ⊆ dom t := by
          rw [hdt]; exact zfNat_subset_iff.mpr hidt
        exact (hTn N).1.prefix_mem ((hMemTinf t).mp ht N)
          (restrict_mem_finSeqs htFin hSub (zfNat_mem_omega (i + 1))) ZFSet.sep_subset
      exact FirstK.of_lt (hTn N).2 hResT hsRes (zfNat_mem_omega N) hAppLt hSnT
    obtain ⟨f, hfFin, hf⟩ := exists_isInitialSuccs (hTn N).2 ((hMemTinf t).mp ht N) hst N
    have hMb1In : zfNat.{u} (Mb + 1) ∈ zfNat.{u} N := zfNat_mem_iff.mpr hMbN
    let k := apply f (zfNat.{u} (Mb + 1))
    have hkW : k ∈ ZFSet.omega.{u} := apply_mem_codomain hf.1 hMb1In
    have hGe : zfNat.{u} (Mb + 1) ⊆ k := hf.ge_index (zfNat_mem_omega N) (Mb + 1) hMb1In
    have hMbK : zfNat.{u} Mb ∈ k := hGe (ZFSet.mem_insert _ _)
    have hkFK : FirstK (apply seq (zfNat.{u} N)) t (zfNat.{u} N) k :=
      ⟨f, hfFin, hf, zfNat (Mb + 1), hMb1In,
        pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hMb1In)⟩
    have hSnKeep : snoc t k ∈ KeepNodes (apply seq (zfNat.{u} N)) s (zfNat.{u} N) :=
      KeepNodes.snoc_mem (hTn N).1 (zfNat_mem_omega N) htKeepN
        (hdt.symm ▸ zfNat_mem_iff.mpr hdtN) hkFK
    exact ⟨k, hkW, hMbK, hKeepInTinf N hSnKeep⟩
  have hTinfTree : IsLaverTree M Tinf :=
    ⟨hTinfM, fun t ht => hT0.2.1 ((hMemTinf t).mp ht 0),
     fun t ht m hm => (hMemTinf _).mpr fun k => (hTn k).1.2.2.1 t ((hMemTinf t).mp ht k) m hm,
     s, hStemInf⟩
  refine ⟨Tinf, mem_laverP.mpr hTinfTree, fun n hnW => ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
  exact ⟨hTinfTree, (hTn m).1, fun t ht => (hMemTinf t).mp ht m,
    s, (hTn m).2, hStemInf, hKeepInTinf m⟩

end LaverFusion

/-! ## Section 5: Countable Compatibility for Laver Forcing -/

section LaverCountableCompat

private theorem mem_of_union_mem_omega {a b c : ZFSet.{u}}
    (ha : a ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) (hc : c ∈ ZFSet.omega.{u})
    (h : a ∪ b ∈ c) : a ∈ c ∧ b ∈ c := by
  have hO := isOrdinal_omega.mem hc
  rcases (isOrdinal_omega.mem ha).mem_trichotomous (isOrdinal_omega.mem hb) with h1 | h2 | h3
  · have hEq : a ∪ b = b := ZFSet.ext fun x => by
      rw [ZFSet.mem_union]
      exact ⟨fun h' => h'.elim (fun hx => (isOrdinal_omega.mem hb).isTransitive _ h1 hx) id, Or.inr⟩
    rw [hEq] at h; exact ⟨hO.isTransitive _ h h1, h⟩
  · have hEq : a ∪ b = a := by
      rw [← h2]; ext x; rw [ZFSet.mem_union]; exact ⟨fun h' => h'.elim id id, Or.inl⟩
    rw [hEq] at h; exact ⟨h, h2 ▸ h⟩
  · have hEq : a ∪ b = a := ZFSet.ext fun x => by
      rw [ZFSet.mem_union]
      exact ⟨fun h' => h'.elim id (fun hx => (isOrdinal_omega.mem ha).isTransitive _ h3 hx), Or.inl⟩
    rw [hEq] at h; exact ⟨h, hO.isTransitive _ h h3⟩

/-- A node `t ∈ T` is *good* (for antichain `A`) if there is a Laver subtree `S ⊆ laverSubtree T t`
with stem `t` compatible with only countably many elements of `A`. -/
private def LaverGood (M : Set ZFSet.{u}) [TransitiveModel M] (T A t : ZFSet.{u}) : Prop :=
  ∃ S ∈ laverP M, S ⊆ laverSubtree T t ∧ IsLaverStem S t ∧
    IsCountableIn M (ZFSet.sep (fun a => (laverPoset M).Compat S a) A)

/-- Helper: `LaverGoodWit M T A t S` says `S ∈ laverP M` witnesses `LaverGood M T A t`. -/
private def LaverGoodWit (M : Set ZFSet.{u}) [TransitiveModel M] (T A t S : ZFSet.{u}) : Prop :=
  S ∈ laverP M ∧ S ⊆ laverSubtree T t ∧ IsLaverStem S t ∧
    IsCountableIn M (ZFSet.sep (fun a => (laverPoset M).Compat S a) A)

private theorem definable2_laverGoodWit {T A : ZFSet.{u}} (hT : IsLaverTree M T) (hAM : A ∈ M) :
    Definable2 M (fun t S => LaverGoodWit M T A t S) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  -- `0 = t, 1 = S`
  have hSMem : DefinablePred M (fun ρ => ρ 1 ∈ laverP M) :=
    (Delta0Pred.mem_const (laverP_mem (M := M)) 1).toDefinable
  have hSub : DefinablePred M (fun ρ => ρ 1 ⊆ T ∧ ∀ u ∈ ρ 1, u ⊆ ρ 0 ∨ ρ 0 ⊆ u) :=
    ((Delta0Pred.ball hTrans 1 (Delta0Pred.mem_const hT.1 0)).and
      (Delta0Pred.ball hTrans 1
        ((Delta0Pred.subset hTrans TransitiveModel.nonempty 0 1).or
          (Delta0Pred.subset hTrans TransitiveModel.nonempty 1 0)))).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
  -- `IsLaverStem (ρ 1) (ρ 0)` using `pureDelta0_isLaverStem`:
  -- params: `[ω]`, vars: `0 = t, 1 = S, 2 = ω`
  have hStemRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ∈ ρ 1 ∧ (∀ t ∈ ρ 1, t ⊆ ρ 0 ∨ ρ 0 ⊆ t) ∧
      ∀ t ∈ ρ 1, ρ 0 ⊆ t → ∀ N ∈ ρ 2, ∃ k ∈ ρ 2, N ∈ k ∧
        ∃ u ∈ ρ 1, ∃ d ∈ ρ 2, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
          (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) :=
    pureDelta0_isLaverStem 2 1 0
  have hStem : DefinablePred M (fun ρ =>
      ρ 0 ∈ ρ 1 ∧ (∀ t ∈ ρ 1, t ⊆ ρ 0 ∨ ρ 0 ⊆ t) ∧
      ∀ t ∈ ρ 1, ρ 0 ⊆ t → ∀ N ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
        ∃ u ∈ ρ 1, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
          (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) :=
    ((hStemRaw.toDefinablePred (M := M)).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hW
      |>.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  -- Countable compatibility: `∃ B ∈ M, B ⊆ A ∧ (∀ a ∈ A, a ∈ B ↔ Compat S a) ∧ IsCountableIn M B`
  have hBSpec : DefinablePred M (fun ρ =>
      -- `0 = B, 1 = t, 2 = S`
      ρ 0 ⊆ A ∧ (∀ a ∈ A, a ∈ ρ 0 ↔ (laverPoset M).Compat (ρ 2) a) ∧ IsCountableIn M (ρ 0)) :=
    (((Delta0Pred.ball hTrans 0 (Delta0Pred.mem_const hAM 0)).and
      (Delta0Pred.ball_const hTrans hAM
        ((Delta0Pred.mem TransitiveModel.nonempty 0 1).iff
          ((laverPoset M).delta0_compat 3 0)))).toDefinable.and
      (definable1_isCountableIn (M := M))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ZFSet.subset_def, and_assoc]
  have hCnt : DefinablePred M (fun ρ =>
      ∃ B ∈ M, B ⊆ A ∧ (∀ a ∈ A, a ∈ B ↔ (laverPoset M).Compat (ρ 1) a) ∧ IsCountableIn M B) :=
    DefinablePred.ex hBSpec
  refine (hSMem.and (hSub.and (hStem.and hCnt))).of_iff fun ρ _ => ?_
  unfold LaverGoodWit
  refine and_congr_right fun hSP => ?_
  have hSSub := (mem_laverP.mp hSP).2.1
  have hSubIff : (ρ 1 ⊆ T ∧ ∀ u ∈ ρ 1, u ⊆ ρ 0 ∨ ρ 0 ⊆ u) ↔ ρ 1 ⊆ laverSubtree T (ρ 0) :=
    ⟨fun ⟨h1, h2⟩ u hu => ZFSet.mem_sep.mpr ⟨h1 hu, h2 u hu⟩,
     fun h => ⟨fun u hu => (ZFSet.mem_sep.mp (h hu)).1, fun u hu => (ZFSet.mem_sep.mp (h hu)).2⟩⟩
  have hCntIff : (∃ B ∈ M, B ⊆ A ∧ (∀ a ∈ A, a ∈ B ↔ (laverPoset M).Compat (ρ 1) a) ∧
      IsCountableIn M B) ↔
      IsCountableIn M (ZFSet.sep (fun a => (laverPoset M).Compat (ρ 1) a) A) := by
    constructor
    · rintro ⟨B, _, hBA, hBiff, hBCnt⟩
      have hEq : B = ZFSet.sep (fun a => (laverPoset M).Compat (ρ 1) a) A := by
        ext a; rw [ZFSet.mem_sep]; exact ⟨fun ha => ⟨hBA ha, (hBiff a (hBA ha)).mp ha⟩,
          fun ⟨haA, hc⟩ => (hBiff a haA).mpr hc⟩
      exact hEq ▸ hBCnt
    · intro hCnt
      have hBM : ZFSet.sep (fun a => (laverPoset M).Compat (ρ 1) a) A ∈ M := by
        have hP : Definable1 M (fun a => (laverPoset M).Compat (ρ 1) a) :=
          (((laverPoset M).delta0_compat 0 1).spec (hTrans laverP_mem hSP)).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP hAM
      exact ⟨_, hBM, ZFSet.sep_subset, fun a haA => by rw [ZFSet.mem_sep]; exact and_iff_right haA,
        hCnt⟩
  exact and_congr hSubIff (and_congr (isLaverStem_iff_pureDelta0 hSSub) hCntIff)

private theorem definable1_laverGood {T A : ZFSet.{u}} (hT : IsLaverTree M T) (hAM : A ∈ M) :
    Definable1 M (fun t => LaverGood M T A t) := by
  have hW2 := definable2_laverGoodWit hT hAM
  refine (DefinablePred.bex_const TransitiveModel.trans (laverP_mem (M := M))
    (hW2.reindex (fun | 0 => 1 | _ => 0))).of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, LaverGood, LaverGoodWit]
  exact exists_congr fun S => ⟨fun ⟨hSP, _, h2, h3, h4⟩ => ⟨hSP, h2, h3, h4⟩,
    fun ⟨hSP, h2, h3, h4⟩ => ⟨hSP, hSP, h2, h3, h4⟩⟩

/-- Given a countable index set `I ∈ M` and a function `F : I → laverP M` in `M` such that each
`F(i)` is compatible with only countably many elements of `A`, the union of their compatible
subsets in `A` is countable in `M`. -/
private theorem isCountableIn_compat_union {A I F : ZFSet.{u}}
    (hAM : A ∈ M) (hIM : I ∈ M) (hICnt : IsCountableIn M I)
    (hFM : F ∈ M) (hFFunc : ZFSet.IsFunc I (laverP M) F)
    (hEach : ∀ i ∈ I,
      IsCountableIn M (ZFSet.sep (fun a => (laverPoset M).Compat (apply F i) a) A)) :
    IsCountableIn M (ZFSet.sep (fun a => ∃ i ∈ I, (laverPoset M).Compat (apply F i) a) A) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hPowA : TransitiveModel.powersetIn M A ∈ M := TransitiveModel.powersetIn_mem hAM
  -- Build the family `𝒞 = { {a ∈ A | Compat (F i) a} | i ∈ I } ∈ M`.
  let 𝒞 := ZFSet.sep (fun B => ∃ i ∈ I, ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧
      B ⊆ A ∧ ∀ a ∈ A, a ∈ B ↔ (laverPoset M).Compat S a) (TransitiveModel.powersetIn M A)
  have h𝒞M : 𝒞 ∈ M := by
    have hD1 : Definable1 M (fun B => ∃ i ∈ I, ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧
        B ⊆ A ∧ ∀ a ∈ A, a ∈ B ↔ (laverPoset M).Compat S a) :=
      (Delta0Pred.bex_const hTrans hIM
        (Delta0Pred.bex_const hTrans (ran_mem hFM)
          ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hFM 1 0).and
            ((Delta0Pred.ball hTrans 2 (Delta0Pred.mem_const hAM 0)).and
              (Delta0Pred.ball_const hTrans hAM
                ((Delta0Pred.mem TransitiveModel.nonempty 0 3).iff
                  ((laverPoset M).delta0_compat 1 0))))))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
    exact TransitiveModel.sep_mem_of_definable hD1 hPowA
  have h𝒞Cnt : IsCountableIn M 𝒞 := by
    rcases ZFSet.eq_empty_or_nonempty I with rfl | ⟨i₀, hi₀I⟩
    · have h𝒞0 : 𝒞 = ∅ := by
        ext B; simp only [𝒞, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false, not_and]
        intro _; rintro ⟨_, hi, _⟩; exact hi
      rw [h𝒞0]; exact isCountableIn_empty
    · -- Surjection `g : I → 𝒞` mapping `i ↦ {a ∈ A | Compat (F i) a}`.
      let g := ZFSet.sep (fun pr => ∃ i ∈ I, ∃ B ∈ 𝒞, pr = ZFSet.pair i B ∧
          ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧
            ∀ a ∈ A, a ∈ B ↔ (laverPoset M).Compat S a) (ZFSet.prod I 𝒞)
      have hgM : g ∈ M := by
        have hD1 : Definable1 M (fun pr => ∃ i ∈ I, ∃ B ∈ 𝒞, pr = ZFSet.pair i B ∧
            ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧
              ∀ a ∈ A, a ∈ B ↔ (laverPoset M).Compat S a) :=
          (Delta0Pred.bex_const hTrans hIM (Delta0Pred.bex_const hTrans h𝒞M
            ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).and
              (Delta0Pred.bex_const hTrans (ran_mem hFM)
                ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hFM 2 0).and
                  (Delta0Pred.ball_const hTrans hAM
                    ((Delta0Pred.mem TransitiveModel.nonempty 0 2).iff
                      ((laverPoset M).delta0_compat 1 0)))))))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hIM h𝒞M)
      have hgSurj : HasSurjectionIn M I 𝒞 := by
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun i hi => ?_⟩, fun B hB => ?_⟩
        · let Bi := ZFSet.sep (fun a => (laverPoset M).Compat (apply F i) a) A
          have hBiM : Bi ∈ M := by
            have hP : Definable1 M (fun a => (laverPoset M).Compat (apply F i) a) :=
              (((laverPoset M).delta0_compat 0 1).spec
                (hTrans laverP_mem (apply_mem_codomain hFFunc hi))).toDefinable.of_iff
                fun _ _ => by simp only [envCons_zero, envCons_succ]
            exact TransitiveModel.sep_mem_of_definable hP hAM
          have hip : ZFSet.pair i (apply F i) ∈ F :=
            pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hi)
          have hBi𝒞 : Bi ∈ 𝒞 := ZFSet.mem_sep.mpr
            ⟨(TransitiveModel.mem_powersetIn hAM).mpr ⟨hBiM, ZFSet.sep_subset⟩,
              i, hi, apply F i, mem_ran.mpr ⟨i, hip⟩, hip, ZFSet.sep_subset,
              fun a haA => by simp only [Bi, ZFSet.mem_sep]; exact and_iff_right haA⟩
          refine ⟨Bi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hBi𝒞⟩, i, hi, Bi, hBi𝒞,
            rfl, apply F i, mem_ran.mpr ⟨i, hip⟩, hip,
            fun a haA => by simp only [Bi, ZFSet.mem_sep]; exact and_iff_right haA⟩,
            fun B' hB' => ?_⟩
          obtain ⟨_, i', _, B'', hB''𝒞, heq, S', _, hi'S', hiff⟩ := ZFSet.mem_sep.mp hB'
          obtain ⟨hiEq, hBEq⟩ := ZFSet.pair_inj.mp heq
          subst hiEq; subst hBEq
          have hS'Eq : S' = apply F i :=
            (isFunction_of_isFunc hFFunc).2 i S' (apply F i) hi'S' hip
          subst hS'Eq
          have hB'Sub : B' ⊆ A := ((TransitiveModel.mem_powersetIn hAM).mp
            (ZFSet.mem_sep.mp hB''𝒞).1).2
          ext a; simp only [Bi, ZFSet.mem_sep]
          exact ⟨fun ha => ⟨hB'Sub ha, (hiff a (hB'Sub ha)).mp ha⟩,
            fun ⟨haA, hc⟩ => (hiff a haA).mpr hc⟩
        · obtain ⟨_, i, hi, S, hSran, hiS, _, hiff⟩ := ZFSet.mem_sep.mp hB
          exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hB⟩, i, hi, B, hB, rfl,
            S, hSran, hiS, hiff⟩⟩
      have hSurjW : HasSurjectionIn M ZFSet.omega.{u} 𝒞 := by
        obtain ⟨h, hhM, hhSurj⟩ :=
          hasSurjectionIn_of_hasInjectionIn hIM TransitiveModel.omega_mem hi₀I hICnt
        obtain ⟨g', hg'M, hg'Surj⟩ := hgSurj
        exact hasSurjectionIn_trans TransitiveModel.omega_mem hIM h𝒞M
          ⟨h, hhM, hhSurj⟩ ⟨g', hg'M, hg'Surj⟩
      exact hasInjectionIn_of_hasSurjectionIn h𝒞M TransitiveModel.omega_mem hSurjW
  have hEach𝒞 : ∀ B ∈ 𝒞, IsCountableIn M B := by
    intro B hB
    obtain ⟨hBPow, i, hi, S, _, hiS, hBA, hiff⟩ := ZFSet.mem_sep.mp hB
    have hSEq : S = apply F i := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hiS).symm
    subst hSEq
    have hBEq : B = ZFSet.sep (fun a => (laverPoset M).Compat (apply F i) a) A := by
      ext a; rw [ZFSet.mem_sep]
      exact ⟨fun ha => ⟨hBA ha, (hiff a (hBA ha)).mp ha⟩, fun ⟨haA, hc⟩ => (hiff a haA).mpr hc⟩
    exact hBEq ▸ hEach i hi
  have hUnionCnt : IsCountableIn M (ZFSet.sUnion 𝒞) :=
    isCountableIn_sUnion_of_isCountableIn h𝒞M h𝒞Cnt hEach𝒞
  have hEq : ZFSet.sep (fun a => ∃ i ∈ I, (laverPoset M).Compat (apply F i) a) A =
      ZFSet.sUnion 𝒞 := by
    ext a; rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨haA, i, hi, hComp⟩
      let Bi := ZFSet.sep (fun x => (laverPoset M).Compat (apply F i) x) A
      have hBiM : Bi ∈ M := by
        have hP : Definable1 M (fun x => (laverPoset M).Compat (apply F i) x) :=
          (((laverPoset M).delta0_compat 0 1).spec
            (hTrans laverP_mem (apply_mem_codomain hFFunc hi))).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP hAM
      have hip := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hi)
      refine ⟨Bi, ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hAM).mpr
        ⟨hBiM, ZFSet.sep_subset⟩, i, hi, apply F i, mem_ran.mpr ⟨i, hip⟩, hip, ZFSet.sep_subset,
        fun x hx => by simp only [Bi, ZFSet.mem_sep]; exact and_iff_right hx⟩,
        ZFSet.mem_sep.mpr ⟨haA, hComp⟩⟩
    · rintro ⟨B, hB𝒞, haB⟩
      obtain ⟨_, i, hi, S, _, hiS, hBA, hiff⟩ := ZFSet.mem_sep.mp hB𝒞
      have hSEq : S = apply F i := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hiS).symm
      exact ⟨hBA haB, i, hi, hSEq ▸ (hiff a (hBA haB)).mp haB⟩
  exact hEq ▸ hUnionCnt

/-- Canonical choice of a `LaverGoodWit` function `F : I → laverP M` in `M` for any `I ∈ M`
whose elements `u ∈ I` all satisfy `LaverGood M T A u`. -/
private theorem exists_laverGood_selector {T A I : ZFSet.{u}} (hT : IsLaverTree M T)
    (hAM : A ∈ M) (hIM : I ∈ M) (hAll : ∀ u ∈ I, LaverGood M T A u) :
    ∃ F ∈ M, ZFSet.IsFunc I (laverP M) F ∧
      ∀ u ∈ I, LaverGoodWit M T A u (apply F u) := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice (laverP_mem (M := M))
  have hW2 := definable2_laverGoodWit hT hAM
  let F := ZFSet.sep (fun pr => ∃ u ∈ I, ∃ S ∈ laverP M, pr = ZFSet.pair u S ∧
      LaverGoodWit M T A u S ∧ ∃ ξ ∈ γ, ZFSet.pair ξ S ∈ e ∧
        ∀ η ∈ ξ, ∀ S' ∈ laverP M, ZFSet.pair η S' ∈ e → ¬ LaverGoodWit M T A u S')
    (ZFSet.prod I (laverP M))
  have hFM : F ∈ M := by
    have hD1 : Definable1 M (fun pr => ∃ u ∈ I, ∃ S ∈ laverP M, pr = ZFSet.pair u S ∧
        LaverGoodWit M T A u S ∧ ∃ ξ ∈ γ, ZFSet.pair ξ S ∈ e ∧
          ∀ η ∈ ξ, ∀ S' ∈ laverP M, ZFSet.pair η S' ∈ e → ¬ LaverGoodWit M T A u S') :=
      (DefinablePred.bex_const hTrans hIM (DefinablePred.bex_const hTrans laverP_mem
        ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
          ((hW2.reindex (fun | 0 => 1 | _ => 0)).and
            (DefinablePred.bex_const hTrans hγM
              ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty heM 0 1).toDefinable.and
                (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans laverP_mem
                  ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty
                      heM 1 0).toDefinable.imp
                    (hW2.reindex (fun | 0 => 4 | _ => 0)).not))))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hIM laverP_mem)
  have hFFunc : ZFSet.IsFunc I (laverP M) F := by
    refine ⟨ZFSet.sep_subset, fun u hu => ?_⟩
    obtain ⟨S₁, hS₁P, hS₁Sub, hS₁St, hS₁Cnt⟩ := hAll u hu
    obtain ⟨ξ₁, hξ₁γ, hξ₁S₁⟩ := heSurj S₁ hS₁P
    let R : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ S ∈ laverP M, ZFSet.pair ξ S ∈ e ∧ LaverGoodWit M T A u S }
    obtain ⟨ξ, hξγ, hξrk, S₀, hS₀P, hξS₀, hS₀Wit⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R
        ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, S₁, hS₁P, hξ₁S₁, hS₁P, hS₁Sub, hS₁St, hS₁Cnt⟩
    have hMin : ∀ η ∈ ξ, ∀ S' ∈ laverP M, ZFSet.pair η S' ∈ e → ¬ LaverGoodWit M T A u S' :=
      fun η hη S' hS' hηS' hW' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
          ⟨η, hγOrd.isTransitive _ hξγ hη, rfl, S', hS', hηS', hW'⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨S₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hS₀P⟩,
      u, hu, S₀, hS₀P, rfl, hS₀Wit, ξ, hξγ, hξS₀, hMin⟩, fun S' hS' => ?_⟩
    obtain ⟨_, u', _, S'', hS''P, heq, hW'', ξ', hξ'γ, hξ'S'', hMin'⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨huEq, hSEq⟩ := ZFSet.pair_inj.mp heq
    subst huEq; subst hSEq
    have hξEq : ξ' = ξ := by
      rcases (hγOrd.mem hξ'γ).mem_trichotomous (hγOrd.mem hξγ) with h1 | h2 | h3
      · exact (hMin ξ' h1 S' hS''P hξ'S'' hW'').elim
      · exact h2
      · exact (hMin' ξ h3 S₀ hS₀P hξS₀ hS₀Wit).elim
    subst hξEq
    exact (isFunction_of_isFunc heFunc).2 ξ' S' S₀ hξ'S'' hξS₀
  refine ⟨F, hFM, hFFunc, fun u hu => ?_⟩
  have hp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hu)
  obtain ⟨_, u', _, S', _, heq, hWit, _⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨rfl, hSEq⟩ := ZFSet.pair_inj.mp heq
  exact hSEq ▸ hWit

/-- If `t ∈ T` has infinitely many good immediate successors in `T`, then `t` is good. -/
private theorem laver_good_of_inf_good_succs {T A t : ZFSet.{u}}
    (hT : IsLaverTree M T) (hAM : A ∈ M) (htT : t ∈ T)
    (hInf : ∀ N ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
      snoc t k ∈ T ∧ LaverGood M T A (snoc t k)) :
    LaverGood M T A t := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have htFin := hT.2.1 htT
  have htM : t ∈ M := hTrans hT.1 htT
  let I := ZFSet.sep (fun u => (∃ k ∈ ZFSet.omega.{u}, u = snoc t k) ∧ LaverGood M T A u) T
  have hIM : I ∈ M := by
    have hDGood := definable1_laverGood hT hAM
    have hDSnoc : Definable1 M (fun u => ∃ k ∈ ZFSet.omega.{u},
        ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
          (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) :=
      ((PureDelta0.bex 1 (pureDelta0_isSnoc 2 3 0 1)).toDefinable1 (M := M)
        [ZFSet.omega.{u}, t] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine TransitiveModel.sep_mem_of_definable ((hDSnoc.and hDGood).of_iff fun ρ _ => ?_) hT.1
    refine and_congr_left fun _ => exists_congr fun k => and_congr_right fun _ => ?_
    exact isSnoc_iff_pureDelta0 htFin
  have hICnt : IsCountableIn M I :=
    isCountableIn_of_subset hIM (finSeqs_mem_of_mem hW)
      (fun u hu => hT.2.1 (ZFSet.mem_sep.mp hu).1) isCountableIn_finSeqs_omega
  obtain ⟨F, hFM, hFFunc, hFWit⟩ :=
    exists_laverGood_selector hT hAM hIM (fun u hu => (ZFSet.mem_sep.mp hu).2.2)
  let Base := ZFSet.sep (fun u => u ⊆ t) T
  have hBaseM : Base ∈ M := by
    have hD1 : Definable1 M (fun u => u ⊆ t) :=
      ((PureDelta0.subset 0 1).toDefinable1 (M := M) [t] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ htM)).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    exact TransitiveModel.sep_mem_of_definable hD1 hT.1
  let S := Base ∪ ZFSet.sUnion (ran F)
  have hSM : S ∈ M :=
    TransitiveModel.union_mem hBaseM (TransitiveModel.sUnion_mem (ran_mem hFM))
  have hMemS : ∀ v, v ∈ S ↔ (v ∈ T ∧ v ⊆ t) ∨ ∃ u ∈ I, v ∈ apply F u := by
    intro v; simp only [S, Base, ZFSet.mem_union, ZFSet.mem_sep, ZFSet.mem_sUnion]
    refine or_congr Iff.rfl ⟨?_, ?_⟩
    · rintro ⟨W, hWran, hvW⟩
      obtain ⟨u, huW⟩ := mem_ran.mp hWran
      have huI : u ∈ I := (ZFSet.pair_mem_prod.mp (hFFunc.1 huW)).1
      have hWEq : W = apply F u := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) huW).symm
      exact ⟨u, huI, hWEq ▸ hvW⟩
    · rintro ⟨u, huI, hvF⟩
      exact ⟨apply F u, mem_ran.mpr ⟨u, pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ huI)⟩, hvF⟩
  have hSSub : S ⊆ laverSubtree T t := by
    intro v hv
    rcases (hMemS v).mp hv with ⟨hvT, hvt⟩ | ⟨u, huI, hvF⟩
    · exact ZFSet.mem_sep.mpr ⟨hvT, Or.inl hvt⟩
    · obtain ⟨_, ⟨k, hkW, rfl⟩, _⟩ := ZFSet.mem_sep.mp huI
      obtain ⟨hvT, hcomp⟩ := ZFSet.mem_sep.mp ((hFWit (snoc t k) huI).2.1 hvF)
      refine ZFSet.mem_sep.mpr ⟨hvT, ?_⟩
      rcases hcomp with hle | hge
      · rcases (subset_snoc_iff (hT.2.1 hvT) htFin hkW).mp hle with rfl | hvt
        · exact Or.inr (subset_snoc t k)
        · exact Or.inl hvt
      · exact Or.inr (fun x hx => hge (subset_snoc t k hx))
  have hStemS : IsLaverStem S t := by
    refine ⟨(hMemS t).mpr (Or.inl ⟨htT, fun _ h => h⟩),
      fun v hv => (ZFSet.mem_sep.mp (hSSub hv)).2, fun v hv htv N hNW => ?_⟩
    by_cases hEq : v = t
    · subst hEq
      obtain ⟨k, hkW, hNk, hsnT, hsnGood⟩ := hInf N hNW
      have huI : snoc v k ∈ I := ZFSet.mem_sep.mpr ⟨hsnT, ⟨k, hkW, rfl⟩, hsnGood⟩
      exact ⟨k, hkW, hNk, (hMemS _).mpr (Or.inr ⟨snoc v k, huI, (hFWit _ huI).2.2.1.1⟩)⟩
    · rcases (hMemS v).mp hv with ⟨_, hvt⟩ | ⟨u, huI, hvF⟩
      · exact (hEq (ZFSet.ext fun x => ⟨fun hx => hvt hx, fun hx => htv hx⟩)).elim
      · obtain ⟨_, ⟨k, hkW, rfl⟩, _⟩ := ZFSet.mem_sep.mp huI
        have hcomp := (hFWit _ huI).2.2.1.2.1 v hvF
        have huv : snoc t k ⊆ v := by
          rcases hcomp with hle | hge
          · rcases (subset_snoc_iff (hT.2.1 (laverSubtree_subset T t (hSSub hv))) htFin hkW).mp hle
              with rfl | hvt
            · exact fun _ h => h
            · exact (hEq (ZFSet.ext fun x => ⟨fun hx => hvt hx, fun hx => htv hx⟩)).elim
          · exact hge
        obtain ⟨k', hk'W, hNk', hsnF⟩ := (hFWit _ huI).2.2.1.2.2 v hvF huv N hNW
        exact ⟨k', hk'W, hNk', (hMemS _).mpr (Or.inr ⟨snoc t k, huI, hsnF⟩)⟩
  have hSTree : IsLaverTree M S := by
    refine ⟨hSM, fun v hv => hT.2.1 (laverSubtree_subset T t (hSSub hv)), fun v hv m hm => ?_,
      t, hStemS⟩
    rcases (hMemS v).mp hv with ⟨hvT, hvt⟩ | ⟨u, huI, hvF⟩
    · exact (hMemS _).mpr (Or.inl ⟨hT.2.2.1 v hvT m hm, fun x hx => hvt (ZFSet.sep_subset hx)⟩)
    · have hFTree := mem_laverP.mp (hFWit u huI).1
      exact (hMemS _).mpr (Or.inr ⟨u, huI, hFTree.2.2.1 v hvF m hm⟩)
  -- Show `{a ∈ A | Compat S a} ⊆ {a ∈ A | ∃ u ∈ I, Compat (F u) a}`!
  have hCompatSub : ZFSet.sep (fun a => (laverPoset M).Compat S a) A ⊆
      ZFSet.sep (fun a => ∃ u ∈ I, (laverPoset M).Compat (apply F u) a) A := by
    intro a ha
    obtain ⟨haA, W, hWP, hWS, hWa⟩ := ZFSet.mem_sep.mp ha
    have hWT := mem_laverP.mp hWP
    have hWSSub : W ⊆ S := (laverPoset_le_iff.mp hWS).2.2
    have hWaSub : W ⊆ a := (laverPoset_le_iff.mp hWa).2.2
    obtain ⟨w, hwSt⟩ := hWT.2.2.2
    have htw : t ⊆ w := hwSt.subset_of_tree_subset hSTree.2.1 hWSSub hStemS
    -- Pick a node `v ∈ W` extending `w` and strictly extending `t`:
    have ⟨v, hvW, hwv, htv, hvne⟩ : ∃ v ∈ W, w ⊆ v ∧ t ⊆ v ∧ v ≠ t := by
      by_cases hEq : w = t
      · subst hEq
        obtain ⟨k, hkW, _, hsnW⟩ := hwSt.2.2 w hwSt.1 (fun _ h => h) ∅ ZFSet.omega_zero
        refine ⟨snoc w k, hsnW, subset_snoc w k, subset_snoc w k, fun heq => ?_⟩
        have hdom := congrArg dom heq
        rw [dom_snoc (hWT.2.1 hwSt.1) hkW] at hdom
        have hmem : dom w ∈ insert (dom w) (dom w) := ZFSet.mem_insert _ _
        rw [hdom] at hmem
        exact ZFSet.mem_irrefl (dom w) hmem
      · exact ⟨w, hwSt.1, fun _ h => h, htw, hEq⟩
    have ⟨hdomt, hsnSubV⟩ := exists_snoc_subset_of_ssubset htFin (hWT.2.1 hvW) htv hvne.symm
    let k₀ := apply v (dom t)
    have hk₀W : k₀ ∈ ZFSet.omega.{u} := finSeqs_apply_mem_omega (hWT.2.1 hvW) hdomt
    -- Show `v ∈ apply F (snoc t k₀)` with `snoc t k₀ ∈ I`!
    have hvNotLe : ¬ v ⊆ t := fun hvt => hvne (ZFSet.ext fun x => ⟨fun h => hvt h, fun h => htv h⟩)
    obtain ⟨u, huI, hvFu⟩ : ∃ u ∈ I, v ∈ apply F u :=
      ((hMemS v).mp (hWSSub hvW)).resolve_left fun h => hvNotLe h.2
    obtain ⟨_, ⟨k₁, hk₁W, rfl⟩, _⟩ := ZFSet.mem_sep.mp huI
    have hk₁Eq : k₁ = k₀ := by
      have hcomp := (hFWit _ huI).2.2.1.2.1 v hvFu
      rcases hcomp with hle | hge
      · rcases (subset_snoc_iff (hWT.2.1 hvW) htFin hk₁W).mp hle with rfl | hvt
        · exact (apply_snoc_dom htFin hk₁W).symm
        · exact (hvNotLe hvt).elim
      · exact (apply_eq_of_mem (finSeqs_isFunction (hWT.2.1 hvW))
          (hge (mem_snoc.mpr (Or.inl rfl)))).symm
    subst hk₁Eq
    -- Now `laverSubtree W v ⊆ apply F (snoc t k₀) ∩ a`!
    have hSubW : IsLaverTree M (laverSubtree W v) :=
      (isLaverTree_laverSubtree hWT hwSt hvW hwv).1
    have hSubF : laverSubtree W v ⊆ apply F (snoc t k₀) := by
      intro x hx
      obtain ⟨hxW, hcomp⟩ := ZFSet.mem_sep.mp hx
      rcases hcomp with hxv | hvx
      · exact (mem_laverP.mp (hFWit _ huI).1).prefix_mem hvFu (hWT.2.1 hxW) hxv
      · have hxNotLe : ¬ x ⊆ t := fun hxt => hvNotLe (fun z hz => hxt (hvx hz))
        obtain ⟨u', hu'I, hxFu'⟩ := ((hMemS x).mp (hWSSub hxW)).resolve_left fun h => hxNotLe h.2
        obtain ⟨_, ⟨k', hk'W, rfl⟩, _⟩ := ZFSet.mem_sep.mp hu'I
        have hk'Eq : k' = k₀ := by
          rcases (hFWit _ hu'I).2.2.1.2.1 x hxFu' with hle | hge
          · rcases (subset_snoc_iff (hWT.2.1 hxW) htFin hk'W).mp hle with rfl | hxt
            · have hp : ZFSet.pair (dom t) k₀ ∈ snoc t k' :=
                hvx (hsnSubV (mem_snoc.mpr (Or.inl rfl)))
              exact (apply_snoc_dom htFin hk'W).symm.trans
                (apply_eq_of_mem (finSeqs_isFunction (snoc_mem_finSeqs htFin hk'W)) hp)
            · exact (hxNotLe hxt).elim
          · have h1 := apply_eq_of_mem (finSeqs_isFunction (hWT.2.1 hxW))
              (hge (mem_snoc.mpr (Or.inl rfl)))
            have h2 := apply_eq_of_mem (finSeqs_isFunction (hWT.2.1 hxW))
              (hvx (hsnSubV (mem_snoc.mpr (Or.inl rfl))))
            exact h1.symm.trans h2
        exact hk'Eq ▸ hxFu'
    exact ZFSet.mem_sep.mpr ⟨haA, snoc t k₀, huI, laverSubtree W v, mem_laverP.mpr hSubW,
      laverPoset_le_iff.mpr ⟨hSubW, mem_laverP.mp (hFWit _ huI).1, hSubF⟩,
      laverPoset_le_iff.mpr ⟨hSubW, (laverPoset_le_iff.mp hWa).2.1,
        fun z hz => hWaSub (laverSubtree_subset W v hz)⟩⟩
  have hUnionCnt := isCountableIn_compat_union hAM hIM hICnt hFM hFFunc
    (fun u hu => (hFWit u hu).2.2.2)
  have hSCntM : ZFSet.sep (fun a => (laverPoset M).Compat S a) A ∈ M := by
    have hP : Definable1 M (fun a => (laverPoset M).Compat S a) :=
      (((laverPoset M).delta0_compat 0 1).spec hSM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP hAM
  have hUnionM : ZFSet.sep (fun a => ∃ u ∈ I, (laverPoset M).Compat (apply F u) a) A ∈ M := by
    have hP : Definable1 M (fun a => ∃ u ∈ I, ∃ W ∈ ran F, ZFSet.pair u W ∈ F ∧
        (laverPoset M).Compat W a) :=
      (Delta0Pred.bex_const hTrans hIM (Delta0Pred.bex_const hTrans (ran_mem hFM)
        ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hFM 1 0).and
          ((laverPoset M).delta0_compat 0 2)))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun a => ∃ u ∈ I, (laverPoset M).Compat (apply F u) a) :=
      hP.of_iff fun _ _ => exists_congr fun u => and_congr_right fun hu =>
        ⟨fun ⟨W, _, huW, hC⟩ => (apply_eq_of_mem (isFunction_of_isFunc hFFunc) huW) ▸ hC,
         fun hC => ⟨apply F u, mem_ran.mpr ⟨u, pair_apply_mem (isFunction_of_isFunc hFFunc)
           ((dom_eq_of_isFunc hFFunc).symm ▸ hu)⟩,
           pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hu), hC⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' hAM
  exact ⟨S, mem_laverP.mpr hSTree, hSSub, hStemS,
    isCountableIn_of_subset hSCntM hUnionM hCompatSub hUnionCnt⟩

/-- **Axiom A Countable Compatibility at level `0`**: for every Laver tree `T` with stem `s` and
every antichain `A ∈ M`, there is `S ≤_0 T` compatible with only countably many elements of `A`. -/
private theorem laver_axiomA_zero {T s A : ZFSet.{u}} (hT : IsLaverTree M T)
    (hs : IsLaverStem T s) (hAM : A ∈ M) (hAnti : (laverPoset M).IsAntichain A) :
    LaverGood M T A s := by
  by_contra hNotGood
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hsM : s ∈ M := hTrans hT.1 hs.1
  let Bad := ZFSet.sep (fun u => ¬ LaverGood M T A u) T
  have hBadM : Bad ∈ M :=
    TransitiveModel.sep_mem_of_definable
      ((definable1_laverGood hT hAM).not.of_iff fun _ _ => Iff.rfl) hT.1
  -- Build `Tbad = { u ∈ T | u ⊆ s ∨ (s ⊆ u ∧ u ∈ Bad ∧ ∀ m ∈ dom u, dom s ⊆ m → u|m ∈ Bad) }`.
  let Tbad := ZFSet.sep (fun u => u ⊆ s ∨
      (s ⊆ u ∧ u ∈ Bad ∧ ∀ m ∈ dom u, dom s ⊆ m → restrict u m ∈ Bad)) T
  have hTbadM : Tbad ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ⊆ ρ 1 ∨ (ρ 1 ⊆ ρ 0 ∧ ρ 0 ∈ ρ 2 ∧
          ∀ m ∈ dom (ρ 0), (∀ a ∈ dom (ρ 1), a ∈ m) → ∃ r ∈ ρ 2, r = restrict (ρ 0) m)) :=
      (PureDelta0.subset 0 1).or
        ((PureDelta0.subset 1 0).and ((PureDelta0.mem 0 2).and
          (PureDelta0.ball_dom 0 ((PureDelta0.ball_dom 2 (PureDelta0.mem 0 1)).imp
            (PureDelta0.bex 3 (pureDelta0_isRestrict 2 1 0))))))
    have hD1 := hRaw.toDefinable1 (M := M) [s, Bad] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hT.1
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine or_congr Iff.rfl (and_congr_right fun _ => and_congr_right fun _ =>
      forall_congr' fun m => imp_congr_right fun _ => imp_congr_right fun _ => ?_)
    exact ⟨fun ⟨r, hr, hEq⟩ => hEq ▸ hr, fun hr => ⟨restrict (ρ 0) m, hr, rfl⟩⟩
  have hStemBad : IsLaverStem Tbad s := by
    refine ⟨ZFSet.mem_sep.mpr ⟨hs.1, Or.inl (fun _ h => h)⟩,
      fun u hu => hs.2.1 u (ZFSet.mem_sep.mp hu).1, fun u hu hsu N hNW => ?_⟩
    obtain ⟨huT, hcase⟩ := ZFSet.mem_sep.mp hu
    have huBad : u ∈ Bad := by
      rcases hcase with hus | ⟨_, huB, _⟩
      · have heq : u = s := ZFSet.ext fun x => ⟨fun h => hus h, fun h => hsu h⟩
        exact heq ▸ ZFSet.mem_sep.mpr ⟨hs.1, hNotGood⟩
      · exact huB
    have huNotGood : ¬ LaverGood M T A u := (ZFSet.mem_sep.mp huBad).2
    have hNotInf : ¬ ∀ M_bd ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, M_bd ∈ k ∧
        snoc u k ∈ T ∧ LaverGood M T A (snoc u k) :=
      fun hInf => huNotGood (laver_good_of_inf_good_succs hT hAM huT hInf)
    push Not at hNotInf
    obtain ⟨M₀, hM₀W, hAllBad⟩ := hNotInf
    -- Pick `k > max N M₀` with `snoc u k ∈ T`.
    let B := N ∪ M₀
    have hBW : B ∈ ZFSet.omega.{u} :=
      union_mem_of_isOrdinal isOrdinal_omega hNW hM₀W
    obtain ⟨k, hkW, hBk, hsnT⟩ := hs.2.2 u huT hsu B hBW
    obtain ⟨hNk, hM₀k⟩ := mem_of_union_mem_omega hNW hM₀W hkW hBk
    have hsnNotGood : ¬ LaverGood M T A (snoc u k) := hAllBad k hkW hM₀k hsnT
    refine ⟨k, hkW, hNk, ZFSet.mem_sep.mpr ⟨hsnT, Or.inr ⟨fun z hz => subset_snoc u k (hsu hz),
      ZFSet.mem_sep.mpr ⟨hsnT, hsnNotGood⟩, fun m hm hsm => ?_⟩⟩⟩
    rw [dom_snoc (hT.2.1 huT) hkW] at hm
    rcases ZFSet.mem_insert_iff.mp hm with rfl | hmu
    · rwa [restrict_snoc_dom (hT.2.1 huT) hkW]
    · have hResEq : restrict (snoc u k) m = restrict u m := by
        ext pr; rw [mem_restrict, mem_restrict]
        constructor
        · rintro ⟨hprs, a, ham, b, rfl⟩
          rcases mem_snoc.mp hprs with heq | hpru
          · have haEq : a = dom u := (ZFSet.pair_inj.mp heq).1
            exact (ZFSet.mem_irrefl (dom u)
              ((isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 huT))).isTransitive _ hmu
                (haEq ▸ ham))).elim
          · exact ⟨hpru, a, ham, b, rfl⟩
        · rintro ⟨hpru, a, ham, b, rfl⟩; exact ⟨subset_snoc u k hpru, a, ham, b, rfl⟩
      rw [hResEq]
      rcases hcase with hus | ⟨_, _, hPrev⟩
      · have hdu : dom u ⊆ dom s := finSeqs_subset_dom_of_subset hus
        exact (ZFSet.mem_irrefl m (hsm (hdu hmu))).elim
      · exact hPrev m hmu hsm
  have hTbadTree : IsLaverTree M Tbad := by
    refine ⟨hTbadM, fun u hu => hT.2.1 (ZFSet.mem_sep.mp hu).1, fun u hu m hm => ?_, s, hStemBad⟩
    obtain ⟨huT, hcase⟩ := ZFSet.mem_sep.mp hu
    have hResT : restrict u m ∈ T := hT.2.2.1 u huT m hm
    refine ZFSet.mem_sep.mpr ⟨hResT, ?_⟩
    rcases hcase with hus | ⟨hsu, _, hPrev⟩
    · exact Or.inl fun z hz => hus (ZFSet.sep_subset hz)
    · have hOs := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 hs.1))
      have hOm := isOrdinal_omega.mem (isOrdinal_omega.isTransitive _
        (finSeqs_dom_mem_omega (hT.2.1 huT)) hm)
      rcases hOs.subset_total hOm with hsm | hms
      · refine Or.inr ⟨fun pr hpr => ?_, hPrev m hm hsm, fun j hj hsj => ?_⟩
        · obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 hs.1)).1 pr hpr
          exact pair_mem_restrict.mpr ⟨hsu hpr, hsm (mem_dom.mpr ⟨b, hpr⟩)⟩
        · have hjInM : j ∈ m := (ZFSet.mem_inter.mp (dom_restrict ▸ hj)).2
          have hjInU : j ∈ dom u := (ZFSet.mem_inter.mp (dom_restrict ▸ hj)).1
          have hRR : restrict (restrict u m) j = restrict u j := by
            ext pr; rw [mem_restrict, mem_restrict, mem_restrict]
            constructor
            · rintro ⟨⟨hpru, _⟩, a, haj, b, rfl⟩; exact ⟨hpru, a, haj, b, rfl⟩
            · rintro ⟨hpru, a, haj, b, rfl⟩
              exact ⟨⟨hpru, a, hOm.isTransitive _ hjInM haj, b, rfl⟩, a, haj, b, rfl⟩
          rw [hRR]; exact hPrev j hjInU hsj
      · exact Or.inl fun pr hpr => by
          obtain ⟨hpru, a, ham, b, rfl⟩ := mem_restrict.mp hpr
          have haS : a ∈ dom s := hms ham
          obtain ⟨b', hab'⟩ := mem_dom.mp haS
          have hbb : b = b' := (finSeqs_isFunction (hT.2.1 huT)).2 a b b' hpru (hsu hab')
          rwa [hbb]
  -- Now consider `{a ∈ A | Compat Tbad a}`:
  by_cases hEx : ∃ a ∈ A, (laverPoset M).Compat Tbad a
  · obtain ⟨a, haA, W, hWP, hWTbad, hWa⟩ := hEx
    have hWT := mem_laverP.mp hWP
    have hWSubBad : W ⊆ Tbad := (laverPoset_le_iff.mp hWTbad).2.2
    obtain ⟨t, htSt⟩ := hWT.2.2.2
    have hst : s ⊆ t := htSt.subset_of_tree_subset hTbadTree.2.1 hWSubBad hStemBad
    have htNotGood : ¬ LaverGood M T A t := by
      obtain ⟨_, hcase⟩ := ZFSet.mem_sep.mp (hWSubBad htSt.1)
      rcases hcase with hts | ⟨_, htBad, _⟩
      · have heq : t = s := ZFSet.ext fun x => ⟨fun h => hts h, fun h => hst h⟩
        exact heq ▸ hNotGood
      · exact (ZFSet.mem_sep.mp htBad).2
    -- Yet `W` witnesses `LaverGood M T A t`!
    have hWSubTree : W ⊆ laverSubtree T t := fun u hu =>
      ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp (hWSubBad hu)).1, htSt.2.1 u hu⟩
    have hOnlyA : ZFSet.sep (fun a' => (laverPoset M).Compat W a') A ⊆ ({a} : ZFSet.{u}) := by
      intro a' ha'
      obtain ⟨ha'A, W', hW'P, hW'W, hW'a'⟩ := ZFSet.mem_sep.mp ha'
      rw [ZFSet.mem_singleton]
      by_contra hne
      exact hAnti.2 a' ha'A a haA hne ⟨W', hW'P, hW'a', hW'W.trans hWa⟩
    have hSepM : ZFSet.sep (fun a' => (laverPoset M).Compat W a') A ∈ M := by
      have hP : Definable1 M (fun a' => (laverPoset M).Compat W a') :=
        (((laverPoset M).delta0_compat 0 1).spec hWT.1).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP hAM
    have hWCnt : IsCountableIn M (ZFSet.sep (fun a' => (laverPoset M).Compat W a') A) :=
      isCountableIn_of_subset hSepM (TransitiveModel.singleton_mem (hTrans hAM haA))
        hOnlyA (isCountableIn_singleton (hTrans hAM haA))
    exact htNotGood ⟨W, hWP, hWSubTree, htSt, hWCnt⟩
  · -- Empty compatible set -> `Tbad` witnesses `LaverGood M T A s`!
    have hEmpty : ZFSet.sep (fun a => (laverPoset M).Compat Tbad a) A = ∅ := by
      ext a; simp only [ZFSet.mem_sep, ZFSet.notMem_empty, iff_false, not_and]
      intro haA hComp; exact hEx ⟨a, haA, hComp⟩
    have hTbadSub : Tbad ⊆ laverSubtree T s := fun u hu =>
      ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hu).1, hs.2.1 u (ZFSet.mem_sep.mp hu).1⟩
    exact hNotGood ⟨Tbad, mem_laverP.mpr hTbadTree, hTbadSub, hStemBad,
      hEmpty ▸ isCountableIn_empty⟩

omit [TransitiveModel M] in
/-- Unique frontier ancestor of any node `v ∈ T \ KeepNodes T s n` extending `s`. -/
private theorem laver_unique_frontier_ancestor {T s n v : ZFSet.{u}}
    (hT : IsLaverTree M T) (hs : IsLaverStem T s) (hnW : n ∈ ZFSet.omega.{u})
    (hsK : s ∈ KeepNodes T s n) (hvT : v ∈ T) (hsv : s ⊆ v) (hvNotK : v ∉ KeepNodes T s n) :
    let K := KeepNodes T s n
    let Fr := ZFSet.sep (fun u => u ∉ K ∧
      ∃ m ∈ dom u, dom u = insert m m ∧ restrict u m ∈ K) T
    ∃ u ∈ Fr, u ⊆ v ∧ ∀ u' ∈ Fr, u' ⊆ v → u' = u := by
  intro K Fr
  have hvFin := hT.2.1 hvT
  have hsFin := hT.2.1 hs.1
  obtain ⟨ds, hds⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hsFin)
  obtain ⟨dv, hdv⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hvFin)
  have hdsLeDv : ds ≤ dv :=
    zfNat_subset_iff.mp (hds ▸ hdv ▸ finSeqs_subset_dom_of_subset hsv)
  let P : Set ℕ := { d | ds ≤ d ∧ d ≤ dv ∧ restrict v (zfNat.{u} d) ∉ K }
  have hPNon : P.Nonempty := ⟨dv, hdsLeDv, Nat.le_refl dv, by
    rwa [← hdv, finSeqs_restrict_self hvFin]⟩
  let d₀ := WellFounded.min (wellFounded_lt (α := ℕ)) P hPNon
  obtain ⟨hdsLe, hd₀Le, hd₀NotK⟩ := WellFounded.min_mem (wellFounded_lt (α := ℕ)) P hPNon
  have hd₀Min : ∀ d < d₀, ¬ (ds ≤ d ∧ d ≤ dv ∧ restrict v (zfNat.{u} d) ∉ K) :=
    fun d hd hP => WellFounded.not_lt_min (wellFounded_lt (α := ℕ)) P hP hd
  have hdsLt : ds < d₀ := by
    rcases Nat.eq_or_lt_of_le hdsLe with hEq | hlt
    · exfalso; apply hd₀NotK
      rw [← hEq, ← hds, finSeqs_restrict_subset hsFin hvFin hsv]; exact hsK
    · exact hlt
  obtain ⟨m, hm⟩ : ∃ m, d₀ = m + 1 := Nat.exists_eq_succ_of_ne_zero (Nat.ne_zero_of_lt hdsLt)
  change d₀ ≤ dv at hd₀Le
  change restrict v (zfNat.{u} d₀) ∉ K at hd₀NotK
  rw [hm] at hdsLt hd₀Le hd₀NotK hd₀Min
  have hdsLeM : ds ≤ m := Nat.le_of_lt_succ hdsLt
  have hmLeDv : m ≤ dv := Nat.le_of_lt (Nat.lt_of_succ_le hd₀Le)
  have hmInK : restrict v (zfNat.{u} m) ∈ K := by
    by_contra hnot
    exact hd₀Min m (Nat.lt_succ_self m) ⟨hdsLeM, hmLeDv, hnot⟩
  let u := restrict v (zfNat.{u} (m + 1))
  have huSubDom : zfNat.{u} (m + 1) ⊆ dom v := hdv.symm ▸ zfNat_subset_iff.mpr hd₀Le
  have huFin : u ∈ finSeqs ZFSet.omega.{u} :=
    restrict_mem_finSeqs hvFin huSubDom (zfNat_mem_omega (m + 1))
  have huT : u ∈ T := hT.prefix_mem hvT huFin ZFSet.sep_subset
  have hdomu : dom u = insert (zfNat.{u} m) (zfNat.{u} m) := dom_restrict_of_subset huSubDom
  have hResU : restrict u (zfNat.{u} m) = restrict v (zfNat.{u} m) := by
    ext pr; rw [mem_restrict, mem_restrict, mem_restrict]
    constructor
    · rintro ⟨⟨hpv, _⟩, a, ham, b, rfl⟩; exact ⟨hpv, a, ham, b, rfl⟩
    · rintro ⟨hpv, a, ham, b, rfl⟩
      exact ⟨⟨hpv, a, ZFSet.mem_insert_of_mem _ ham, b, rfl⟩, a, ham, b, rfl⟩
  have huFr : u ∈ Fr := ZFSet.mem_sep.mpr ⟨huT, hd₀NotK, zfNat m,
    hdomu.symm ▸ ZFSet.mem_insert _ _, hdomu, hResU ▸ hmInK⟩
  refine ⟨u, huFr, ZFSet.sep_subset, fun u' hu'Fr hu'v => ?_⟩
  obtain ⟨hu'T, hu'NotK, m', hm', hdomu', hres'K⟩ := ZFSet.mem_sep.mp hu'Fr
  have hsu' : s ⊆ u' := fun z hz => ZFSet.sep_subset ((ZFSet.mem_sep.mp hres'K).2.1 hz)
  have hsu : s ⊆ u := fun z hz => ZFSet.sep_subset (hResU ▸ (ZFSet.mem_sep.mp hmInK).2.1 hz)
  rcases finSeqs_prefix_linear (hT.2.1 hu'T) huFin hvFin hu'v ZFSet.sep_subset with hle | hge
  · by_cases hEq : u' = u
    · exact hEq
    · have ⟨hdomu', _⟩ := exists_snoc_subset_of_ssubset (hT.2.1 hu'T) huFin hle hEq
      have hdu'Sub : dom u' ⊆ zfNat.{u} m := by
        rw [hdomu] at hdomu'
        rcases ZFSet.mem_insert_iff.mp hdomu' with hEq' | hlt
        · exact hEq' ▸ fun _ h => h
        · exact fun z hz => (isOrdinal_omega.mem (zfNat_mem_omega m)).isTransitive _ hlt hz
      have hu'm : u' ⊆ restrict v (zfNat.{u} m) := fun pr hpr => by
        obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 hu'T)).1 pr hpr
        exact pair_mem_restrict.mpr ⟨hu'v hpr, hdu'Sub (mem_dom.mpr ⟨b, hpr⟩)⟩
      exact (hu'NotK (KeepNodes.prefix_mem hT hnW hmInK (hT.2.1 hu'T) hsu' hu'm)).elim
  · by_cases hEq : u = u'
    · exact hEq.symm
    · have ⟨hdomu, _⟩ := exists_snoc_subset_of_ssubset huFin (hT.2.1 hu'T) hge hEq
      have hduSub : dom u ⊆ m' := by
        rw [hdomu'] at hdomu
        rcases ZFSet.mem_insert_iff.mp hdomu with hEq' | hlt
        · exact hEq' ▸ fun _ h => h
        · exact fun z hz => (isOrdinal_omega.mem (isOrdinal_omega.isTransitive _
            (finSeqs_dom_mem_omega (hT.2.1 hu'T)) hm')).isTransitive _ hlt hz
      have hum' : u ⊆ restrict u' m' := fun pr hpr => by
        obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction huFin).1 pr hpr
        exact pair_mem_restrict.mpr ⟨hge hpr, hduSub (mem_dom.mpr ⟨b, hpr⟩)⟩
      exact (hd₀NotK (KeepNodes.prefix_mem hT hnW hres'K huFin hsu hum')).elim

omit [TransitiveModel M] in
private theorem laver_extend_past_length {W w : ZFSet.{u}} (hW : IsLaverTree M W)
    (hw : IsLaverStem W w) :
    ∀ d : ℕ, ∃ v ∈ W, w ⊆ v ∧ zfNat.{u} d ⊆ dom v := by
  intro d; induction d with
  | zero => exact ⟨w, hw.1, fun _ h => h, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  | succ m ih =>
    obtain ⟨v, hvW, hwv, hmv⟩ := ih
    by_cases hmIn : zfNat.{u} m ∈ dom v
    · exact ⟨v, hvW, hwv, fun z hz => by
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hzm
        · exact hmIn
        · exact hmv hzm⟩
    · obtain ⟨k, hkW, _, hsnW⟩ := hw.2.2 v hvW hwv ∅ ZFSet.omega_zero
      have hdvEq : dom v = zfNat.{u} m := by
        have hOv := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hW.2.1 hvW))
        have hOm := isOrdinal_omega.mem (zfNat_mem_omega m)
        rcases hOv.mem_trichotomous hOm with h1 | h2 | h3
        · exact (ZFSet.mem_irrefl _ (hmv h1)).elim
        · exact h2
        · exact (hmIn h3).elim
      refine ⟨snoc v k, hsnW, fun z hz => subset_snoc v k (hwv hz), ?_⟩
      rw [dom_snoc (hW.2.1 hvW) hkW, hdvEq]; exact fun _ h => h

omit [TransitiveModel M] in
private theorem laver_proper_prefix_of_frontier_in_K {T s n u v : ZFSet.{u}}
    (hT : IsLaverTree M T) (hnW : n ∈ ZFSet.omega.{u})
    (huFr : u ∈ ZFSet.sep (fun x => x ∉ KeepNodes T s n ∧
      ∃ m ∈ dom x, dom x = insert m m ∧ restrict x m ∈ KeepNodes T s n) T)
    (hvFin : v ∈ finSeqs ZFSet.omega.{u}) (hsv : s ⊆ v) (hvu : v ⊆ u) (hne : v ≠ u) :
    v ∈ KeepNodes T s n := by
  obtain ⟨huT, _, m, hm, hdomu, hresK⟩ := ZFSet.mem_sep.mp huFr
  have ⟨hdomv, _⟩ := exists_snoc_subset_of_ssubset hvFin (hT.2.1 huT) hvu hne
  have hdvSub : dom v ⊆ m := by
    rw [hdomu] at hdomv
    rcases ZFSet.mem_insert_iff.mp hdomv with hEq' | hlt
    · exact hEq' ▸ fun _ h => h
    · exact fun z hz => (isOrdinal_omega.mem (isOrdinal_omega.isTransitive _
        (finSeqs_dom_mem_omega (hT.2.1 huT)) hm)).isTransitive _ hlt hz
  have hvm : v ⊆ restrict u m := fun pr hpr => by
    obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction hvFin).1 pr hpr
    exact pair_mem_restrict.mpr ⟨hvu hpr, hdvSub (mem_dom.mpr ⟨b, hpr⟩)⟩
  exact KeepNodes.prefix_mem hT hnW hresK hvFin hsv hvm

private theorem laver_frontier_mem {T s n : ZFSet.{u}} (hT : IsLaverTree M T)
    (hsM : s ∈ M) (hnM : n ∈ M) :
    let K := KeepNodes T s n
    ZFSet.sep (fun u => u ∉ K ∧
      ∃ m ∈ dom u, dom u = insert m m ∧ restrict u m ∈ K) T ∈ M := by
  intro K
  have hKM : K ∈ M := KeepNodes.mem_M hT hsM hnM
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ∉ ρ 1 ∧ ∃ m ∈ dom (ρ 0),
        (∀ a ∈ dom (ρ 0), a = m ∨ a ∈ m) ∧ m ∈ dom (ρ 0) ∧ (∀ a ∈ m, a ∈ dom (ρ 0)) ∧
        ∃ r ∈ ρ 1, r = restrict (ρ 0) m) :=
    (PureDelta0.mem 0 1).not.and (PureDelta0.bex_dom 0
      ((PureDelta0.ball_dom 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
        ((PureDelta0.mem_dom 0 1).and
          ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
            (PureDelta0.bex 2 (pureDelta0_isRestrict 2 1 0))))))
  have hD1 := hRaw.toDefinable1 (M := M) [K] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hKM)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hT.1
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
  refine and_congr_right fun _ => exists_congr fun m => and_congr_right fun hm => ?_
  constructor
  · rintro ⟨h1, h2, h3, r, hrK, hEq⟩
    exact ⟨ZFSet.ext fun a => by
      rw [ZFSet.mem_insert_iff]
      exact ⟨h1 a, fun h => h.elim (fun ha => ha ▸ h2) (h3 a)⟩, hEq ▸ hrK⟩
  · rintro ⟨hdom, hrK⟩
    refine ⟨fun a ha => ZFSet.mem_insert_iff.mp (hdom ▸ ha), hm,
      fun a ha => hdom.symm ▸ ZFSet.mem_insert_of_mem _ ha, restrict (ρ 0) m, hrK, rfl⟩

private theorem laver_compat_subset_frontier {T s n A Fr F T' : ZFSet.{u}}
    (hT : IsLaverTree M T) (hs : IsLaverStem T s) (hnW : n ∈ ZFSet.omega.{u})
    (hsK : s ∈ KeepNodes T s n)
    (hFrEq : Fr = ZFSet.sep (fun u => u ∉ KeepNodes T s n ∧
      ∃ m ∈ dom u, dom u = insert m m ∧ restrict u m ∈ KeepNodes T s n) T)
    (hFWit : ∀ u ∈ Fr, LaverGoodWit M T A u (apply F u))
    (hT'Tree : IsLaverTree M T') (hStemT' : IsLaverStem T' s) (hT'Sub : T' ⊆ T)
    (hMemT' : ∀ v, v ∈ T' ↔ (v ∈ T ∧ v ⊆ s) ∨ v ∈ KeepNodes T s n ∨
      ∃ u ∈ Fr, v ∈ apply F u) :
    ZFSet.sep (fun a => (laverPoset M).Compat T' a) A ⊆
      ZFSet.sep (fun a => ∃ u ∈ Fr, (laverPoset M).Compat (apply F u) a) A := by
  let K := KeepNodes T s n
  intro a ha
  obtain ⟨haA, W, hWP, hWT', hWa⟩ := ZFSet.mem_sep.mp ha
  have hWT := mem_laverP.mp hWP
  have hWT'Sub : W ⊆ T' := (laverPoset_le_iff.mp hWT').2.2
  have hWaSub : W ⊆ a := (laverPoset_le_iff.mp hWa).2.2
  obtain ⟨w, hwSt⟩ := hWT.2.2.2
  have hsw : s ⊆ w := hwSt.subset_of_tree_subset hT'Tree.2.1 hWT'Sub hStemT'
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
  obtain ⟨v, hvW, hwv, hvLong⟩ := laver_extend_past_length hWT hwSt (N + 1)
  have hvNotK : v ∉ K := fun hvK =>
    ZFSet.mem_irrefl (dom v) (hvLong (ZFSet.mem_sep.mp hvK).2.2.1)
  have hsv : s ⊆ v := fun z hz => hwv (hsw hz)
  obtain ⟨u, huFr, huv, huUniq⟩ :=
    laver_unique_frontier_ancestor hT hs (zfNat_mem_omega N) hsK
      (hT'Sub (hWT'Sub hvW)) hsv hvNotK
  rw [← hFrEq] at huFr huUniq
  have hvNotS : ¬ v ⊆ s := fun hvs =>
    hvNotK (ZFSet.ext (fun z => ⟨fun h => hvs h, fun h => hsv h⟩) ▸ hsK)
  have hvInFu : v ∈ apply F u := by
    obtain ⟨u', hu'Fr, hvFu'⟩ := ((hMemT' v).mp (hWT'Sub hvW)).resolve_left
      (fun h => hvNotS h.2) |>.resolve_left hvNotK
    have hu'v : u' ⊆ v := by
      rcases (hFWit u' hu'Fr).2.2.1.2.1 v hvFu' with hvu' | hu'v
      · by_cases hEq : v = u'
        · exact hEq ▸ fun _ h => h
        · exact (hvNotK (laver_proper_prefix_of_frontier_in_K hT (zfNat_mem_omega N)
            (hFrEq ▸ hu'Fr) (hWT.2.1 hvW) hsv hvu' hEq)).elim
      · exact hu'v
    exact (huUniq u' hu'Fr hu'v) ▸ hvFu'
  have hSubW := (isLaverTree_laverSubtree hWT hwSt hvW hwv).1
  have hSubFu : laverSubtree W v ⊆ apply F u := by
    intro x hx
    obtain ⟨hxW, hcomp⟩ := ZFSet.mem_sep.mp hx
    rcases hcomp with hxv | hvx
    · exact (mem_laverP.mp (hFWit u huFr).1).prefix_mem hvInFu (hWT.2.1 hxW) hxv
    · have hxNotK : x ∉ K := fun hxK =>
        hvNotK (KeepNodes.prefix_mem hT (zfNat_mem_omega N) hxK (hWT.2.1 hvW) hsv hvx)
      have hxNotS : ¬ x ⊆ s := fun hxs => hvNotS (fun z hz => hxs (hvx hz))
      obtain ⟨u', hu'Fr, hxFu'⟩ := ((hMemT' x).mp (hWT'Sub hxW)).resolve_left
        (fun h => hxNotS h.2) |>.resolve_left hxNotK
      have hu'x : u' ⊆ x := by
        rcases (hFWit u' hu'Fr).2.2.1.2.1 x hxFu' with hxu' | hu'x
        · by_cases hEq : x = u'
          · exact hEq ▸ fun _ h => h
          · exact (hxNotK (laver_proper_prefix_of_frontier_in_K hT (zfNat_mem_omega N)
              (hFrEq ▸ hu'Fr) (hWT.2.1 hxW) (fun z hz => hvx (hsv hz)) hxu' hEq)).elim
        · exact hu'x
      have hu'Eq : u' = u := by
        rcases finSeqs_prefix_linear (hT.2.1 (ZFSet.mem_sep.mp (hFrEq ▸ hu'Fr)).1)
            (hT.2.1 (ZFSet.mem_sep.mp (hFrEq ▸ huFr)).1) (hWT.2.1 hxW) hu'x
            (fun z hz => hvx (huv hz)) with hle | hge
        · exact huUniq u' hu'Fr (fun z hz => huv (hle hz))
        · by_cases hEq : u = u'
          · exact hEq.symm
          · obtain ⟨_, _, _, _, _, hresK⟩ := ZFSet.mem_sep.mp (hFrEq ▸ huFr)
            have hsu : s ⊆ u := fun z hz => ZFSet.sep_subset ((ZFSet.mem_sep.mp hresK).2.1 hz)
            exact ((ZFSet.mem_sep.mp (hFrEq ▸ huFr)).2.1
              (laver_proper_prefix_of_frontier_in_K hT (zfNat_mem_omega N) (hFrEq ▸ hu'Fr)
                (hT.2.1 (ZFSet.mem_sep.mp (hFrEq ▸ huFr)).1) hsu hge hEq)).elim
      exact hu'Eq ▸ hxFu'
  exact ZFSet.mem_sep.mpr ⟨haA, u, huFr, laverSubtree W v, mem_laverP.mpr hSubW,
    laverPoset_le_iff.mpr ⟨hSubW, mem_laverP.mp (hFWit u huFr).1, hSubFu⟩,
    laverPoset_le_iff.mpr ⟨hSubW, (laverPoset_le_iff.mp hWa).2.1,
      fun z hz => hWaSub (laverSubtree_subset W v hz)⟩⟩

/-- **Axiom A Countable Compatibility at arbitrary level `n ∈ ω`**: for any `T ∈ laverP M`,
`n ∈ ω`, and antichain `A ∈ M`, there is `T' ≤_n T` compatible with only countably many `a ∈ A`. -/
theorem laver_axiomA_compat {T n A : ZFSet.{u}} (hT : IsLaverTree M T)
    (hnW : n ∈ ZFSet.omega.{u}) (hAM : A ∈ M) (hAnti : (laverPoset M).IsAntichain A) :
    ∃ T' ∈ laverP M, LaverLeAt M n T' T ∧
      IsCountableIn M (ZFSet.sep (fun a => (laverPoset M).Compat T' a) A) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨s, hs⟩ := hT.2.2.2
  have hsM : s ∈ M := hTrans hT.1 hs.1
  have hnM : n ∈ M := hTrans hW hnW
  by_cases hdomLt : dom s ∈ insert n n
  · let K := KeepNodes T s n
    have hKM : K ∈ M := KeepNodes.mem_M hT hsM hnM
    have hsK : s ∈ K := ZFSet.mem_sep.mpr ⟨hs.1, fun _ h => h, hdomLt,
      fun m hm hsm => (ZFSet.mem_irrefl m (hsm hm)).elim⟩
    let Fr := ZFSet.sep (fun u => u ∉ K ∧
        ∃ m ∈ dom u, dom u = insert m m ∧ restrict u m ∈ K) T
    have hFrM : Fr ∈ M := laver_frontier_mem hT hsM hnM
    have hFrCnt : IsCountableIn M Fr :=
      isCountableIn_of_subset hFrM (finSeqs_mem_of_mem hW)
        (fun u hu => hT.2.1 (ZFSet.mem_sep.mp hu).1) isCountableIn_finSeqs_omega
    have hFrGood : ∀ u ∈ Fr, LaverGood M T A u := by
      intro u hu
      obtain ⟨huT, _, m, hm, _, hresK⟩ := ZFSet.mem_sep.mp hu
      have hsu : s ⊆ u := fun z hz => ZFSet.sep_subset ((ZFSet.mem_sep.mp hresK).2.1 hz)
      have ⟨hSubT, hSubSt⟩ := isLaverTree_laverSubtree hT hs huT hsu
      obtain ⟨S, hSP, hSSub, hSSt, hSCnt⟩ := laver_axiomA_zero hSubT hSubSt hAM hAnti
      have hSubSub : laverSubtree (laverSubtree T u) u ⊆ laverSubtree T u := fun z hz =>
        ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hz).1).1, (ZFSet.mem_sep.mp hz).2⟩
      exact ⟨S, hSP, fun z hz => hSubSub (hSSub hz), hSSt, hSCnt⟩
    obtain ⟨F, hFM, hFFunc, hFWit⟩ := exists_laverGood_selector hT hAM hFrM hFrGood
    let Base := ZFSet.sep (fun v => v ⊆ s) T
    have hBaseM : Base ∈ M := by
      have hD1 : Definable1 M (fun v => v ⊆ s) :=
        ((PureDelta0.subset 0 1).toDefinable1 (M := M) [s] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hsM)).of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact TransitiveModel.sep_mem_of_definable hD1 hT.1
    let T' := (Base ∪ K) ∪ ZFSet.sUnion (ran F)
    have hT'M : T' ∈ M :=
      TransitiveModel.union_mem (TransitiveModel.union_mem hBaseM hKM)
        (TransitiveModel.sUnion_mem (ran_mem hFM))
    have hMemT' : ∀ v, v ∈ T' ↔ (v ∈ T ∧ v ⊆ s) ∨ v ∈ K ∨ ∃ u ∈ Fr, v ∈ apply F u := by
      intro v
      simp only [T', Base, ZFSet.mem_union, ZFSet.mem_sep, ZFSet.mem_sUnion, or_assoc]
      refine or_congr Iff.rfl (or_congr Iff.rfl ⟨?_, ?_⟩)
      · rintro ⟨W, hWran, hvW⟩
        obtain ⟨u, huW⟩ := mem_ran.mp hWran
        have huFr : u ∈ Fr := (ZFSet.pair_mem_prod.mp (hFFunc.1 huW)).1
        have hWEq : W = apply F u := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) huW).symm
        exact ⟨u, huFr, hWEq ▸ hvW⟩
      · rintro ⟨u, huFr, hvF⟩
        exact ⟨apply F u, mem_ran.mpr ⟨u, pair_apply_mem (isFunction_of_isFunc hFFunc)
          ((dom_eq_of_isFunc hFFunc).symm ▸ huFr)⟩, hvF⟩
    have hT'Sub : T' ⊆ T := by
      intro v hv
      rcases (hMemT' v).mp hv with ⟨hvT, _⟩ | hvK | ⟨u, huFr, hvF⟩
      · exact hvT
      · exact KeepNodes.subset T s n hvK
      · exact laverSubtree_subset T u ((hFWit u huFr).2.1 hvF)
    have hStemT' : IsLaverStem T' s := by
      refine ⟨(hMemT' s).mpr (Or.inr (Or.inl hsK)),
        fun v hv => hs.2.1 v (hT'Sub hv), fun v hv hsv N hNW => ?_⟩
      by_cases hvK : v ∈ K
      · obtain ⟨B, hBW, hBBd⟩ := FirstK.bounded hs (hT'Sub hv) hsv hnW
        let M_bd := N ∪ B
        have hM_bdW : M_bd ∈ ZFSet.omega.{u} := union_mem_of_isOrdinal isOrdinal_omega hNW hBW
        obtain ⟨k, hkW, hMk, hsnT⟩ := hs.2.2 v (hT'Sub hv) hsv M_bd hM_bdW
        obtain ⟨hNk, hBk⟩ := mem_of_union_mem_omega hNW hBW hkW hMk
        have hsnNotK : snoc v k ∉ K := by
          intro hsnK
          have hdomV : dom v ∈ dom (snoc v k) := by
            rw [dom_snoc (hT.2.1 (hT'Sub hv)) hkW]; exact ZFSet.mem_insert _ _
          have hFK := (ZFSet.mem_sep.mp hsnK).2.2.2 (dom v) hdomV
            (finSeqs_subset_dom_of_subset hsv)
          rw [restrict_snoc_dom (hT.2.1 (hT'Sub hv)) hkW,
            apply_snoc_dom (hT.2.1 (hT'Sub hv)) hkW] at hFK
          exact ZFSet.mem_irrefl B ((isOrdinal_omega.mem hBW).isTransitive k (hBBd k hFK) hBk)
        have hsnFr : snoc v k ∈ Fr := ZFSet.mem_sep.mpr ⟨hsnT, hsnNotK,
          dom v, by rw [dom_snoc (hT.2.1 (hT'Sub hv)) hkW]; exact ZFSet.mem_insert _ _,
          dom_snoc (hT.2.1 (hT'Sub hv)) hkW,
          by rwa [restrict_snoc_dom (hT.2.1 (hT'Sub hv)) hkW]⟩
        exact ⟨k, hkW, hNk, (hMemT' _).mpr (Or.inr (Or.inr ⟨snoc v k, hsnFr,
          (hFWit _ hsnFr).2.2.1.1⟩))⟩
      · have hvNotLe : ¬ v ⊆ s := fun hvs =>
          hvK (ZFSet.ext (fun x => ⟨fun h => hvs h, fun h => hsv h⟩) ▸ hsK)
        obtain ⟨u, huFr, hvFu⟩ := ((hMemT' v).mp hv).resolve_left (fun h => hvNotLe h.2)
          |>.resolve_left hvK
        have huv : u ⊆ v := by
          rcases (hFWit u huFr).2.2.1.2.1 v hvFu with hvu | huv
          · by_cases hEq : v = u
            · exact hEq ▸ fun _ h => h
            · exact (hvK (laver_proper_prefix_of_frontier_in_K hT hnW huFr
                (hT.2.1 (hT'Sub hv)) hsv hvu hEq)).elim
          · exact huv
        obtain ⟨k, hkW, hNk, hsnFu⟩ := (hFWit u huFr).2.2.1.2.2 v hvFu huv N hNW
        exact ⟨k, hkW, hNk, (hMemT' _).mpr (Or.inr (Or.inr ⟨u, huFr, hsnFu⟩))⟩
    have hT'Tree : IsLaverTree M T' := by
      refine ⟨hT'M, fun v hv => hT.2.1 (hT'Sub hv), fun v hv m hm => ?_, s, hStemT'⟩
      rcases (hMemT' v).mp hv with ⟨hvT, hvs⟩ | hvK | ⟨u, huFr, hvFu⟩
      · exact (hMemT' _).mpr (Or.inl ⟨hT.2.2.1 v hvT m hm, fun z hz => hvs (ZFSet.sep_subset hz)⟩)
      · have hvT := KeepNodes.subset T s n hvK
        have hResT := hT.2.2.1 v hvT m hm
        rcases finSeqs_prefix_linear (hT.2.1 hs.1) (hT.2.1 hResT) (hT.2.1 hvT)
            (ZFSet.mem_sep.mp hvK).2.1 ZFSet.sep_subset with hsRes | hResS
        · exact (hMemT' _).mpr (Or.inr (Or.inl
            (KeepNodes.prefix_mem hT hnW hvK (hT.2.1 hResT) hsRes ZFSet.sep_subset)))
        · exact (hMemT' _).mpr (Or.inl ⟨hResT, hResS⟩)
      · exact (hMemT' _).mpr (Or.inr (Or.inr
          ⟨u, huFr, (mem_laverP.mp (hFWit u huFr).1).2.2.1 v hvFu m hm⟩))
    have hLeAt : LaverLeAt M n T' T :=
      ⟨hT'Tree, hT, hT'Sub, s, hs, hStemT', fun t ht => (hMemT' t).mpr (Or.inr (Or.inl ht))⟩
    have hCompatSub := laver_compat_subset_frontier hT hs hnW hsK rfl hFWit
      hT'Tree hStemT' hT'Sub hMemT'
    have hUnionCnt := isCountableIn_compat_union hAM hFrM hFrCnt hFM hFFunc
      (fun u hu => (hFWit u hu).2.2.2)
    have hT'CntM : ZFSet.sep (fun a => (laverPoset M).Compat T' a) A ∈ M := by
      have hP : Definable1 M (fun a => (laverPoset M).Compat T' a) :=
        (((laverPoset M).delta0_compat 0 1).spec hT'M).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP hAM
    have hUnionM : ZFSet.sep (fun a => ∃ u ∈ Fr, (laverPoset M).Compat (apply F u) a) A ∈ M := by
      have hP : Definable1 M (fun a => ∃ u ∈ Fr, ∃ W ∈ ran F, ZFSet.pair u W ∈ F ∧
          (laverPoset M).Compat W a) :=
        (Delta0Pred.bex_const hTrans hFrM (Delta0Pred.bex_const hTrans (ran_mem hFM)
          ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hFM 1 0).and
            ((laverPoset M).delta0_compat 0 2)))).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      have hP' : Definable1 M (fun a => ∃ u ∈ Fr, (laverPoset M).Compat (apply F u) a) :=
        hP.of_iff fun _ _ => exists_congr fun u => and_congr_right fun hu =>
          ⟨fun ⟨W, _, huW, hC⟩ => (apply_eq_of_mem (isFunction_of_isFunc hFFunc) huW) ▸ hC,
           fun hC => ⟨apply F u, mem_ran.mpr ⟨u, pair_apply_mem (isFunction_of_isFunc hFFunc)
             ((dom_eq_of_isFunc hFFunc).symm ▸ hu)⟩,
             pair_apply_mem (isFunction_of_isFunc hFFunc)
               ((dom_eq_of_isFunc hFFunc).symm ▸ hu), hC⟩⟩
      exact TransitiveModel.sep_mem_of_definable hP' hAM
    exact ⟨T', mem_laverP.mpr hT'Tree, hLeAt,
      isCountableIn_of_subset hT'CntM hUnionM hCompatSub hUnionCnt⟩
  · obtain ⟨S, hSP, hSSub, hSSt, hSCnt⟩ := laver_axiomA_zero hT hs hAM hAnti
    have hK0 : KeepNodes T s n ⊆ S := fun t ht => by
      obtain ⟨htT, hst, hdomt, _⟩ := ZFSet.mem_sep.mp ht
      have hds := finSeqs_subset_dom_of_subset hst
      have hOs := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 hs.1))
      have hOt := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 htT))
      rcases hOs.mem_trichotomous hOt with hlt | heq | hgt
      · exact (hdomLt ((isOrdinal_omega.mem (ZFSet.omega_succ hnW)).isTransitive _ hdomt hlt)).elim
      · exact (hdomLt (heq ▸ hdomt)).elim
      · exact (ZFSet.mem_irrefl _ (hds hgt)).elim
    exact ⟨S, hSP, ⟨mem_laverP.mp hSP, hT, fun z hz => laverSubtree_subset T s (hSSub hz),
      s, hs, hSSt, hK0⟩, hSCnt⟩

end LaverCountableCompat

/-! ## Section 6: Flagship Validation — Laver Forcing is Axiom A and Proper -/

section LaverMain

/-- **Laver forcing satisfies Baumgartner's Axiom A** in any transitive model `M` of ZFC! -/
theorem laverPoset_isAxiomA : IsAxiomAIn M (laverPoset M) := by
  obtain ⟨hFn, hDom, hApp⟩ := laverLeSeq_isFunction (M := M)
  refine ⟨laverLeSeq M, laverLeSeq_mem, hFn, hDom, ?_, ?_, ?_⟩
  · intro n hnW
    rw [hApp n hnW, hApp (insert n n) (ZFSet.omega_succ hnW)]
    refine ⟨ZFSet.sep_subset, fun T hTP => pair_mem_laverLeAtSet.mpr
        (LaverLeAt.refl (mem_laverP.mp hTP)),
      fun T₂ T₁ T₀ h21 h10 => pair_mem_laverLeAtSet.mpr
        ((pair_mem_laverLeAtSet.mp h21).trans hnW (pair_mem_laverLeAtSet.mp h10)),
      fun T' T hLe => ?_, fun T' T hLe => pair_mem_laverLeAtSet.mpr
        ((pair_mem_laverLeAtSet.mp hLe).mono hnW (ZFSet.omega_succ hnW)
          (fun _ hx => ZFSet.mem_insert_of_mem _ hx))⟩
    obtain ⟨hT', hT, hSub, _⟩ := pair_mem_laverLeAtSet.mp hLe
    exact laverPoset_le_iff.mpr ⟨hT', hT, hSub⟩
  · intro seq hseqM hseqF hDesc
    obtain ⟨Tinf, hTinfP, hTinfLe⟩ := laver_fusion hseqM hseqF fun n hnW => by
      have h := hDesc n hnW
      rw [hApp n hnW] at h
      exact pair_mem_laverLeAtSet.mp h
    exact ⟨Tinf, hTinfP, fun n hnW => by
      rw [hApp n hnW]; exact pair_mem_laverLeAtSet.mpr (hTinfLe n hnW)⟩
  · intro T hTP n hnW A hAM hAnti
    obtain ⟨T', hT'P, hLe, hCnt⟩ := laver_axiomA_compat (mem_laverP.mp hTP) hnW hAM hAnti
    exact ⟨T', hT'P, by rw [hApp n hnW]; exact pair_mem_laverLeAtSet.mpr hLe, hCnt⟩

/-- **Laver forcing is proper** in any transitive model `M` of ZFC! -/
theorem laverPoset_isProper : IsProperIn M (laverPoset M) :=
  isProperIn_of_isAxiomA (laverPoset M) laverPoset_isAxiomA

end LaverMain

end TopologyByExample.Forcing
