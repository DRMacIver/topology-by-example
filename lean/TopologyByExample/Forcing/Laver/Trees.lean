/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Restrict
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Sequence.Append

/-!
# Laver trees

Laver trees inside a transitive model, their stems and subtrees, and Laver forcing.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Forcing

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section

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

/-- `PureDelta0` predicate for `u = snoc t k` when `dom t ∈ ρ wIdx`
(indices `wIdx, tIdx, kIdx, uIdx`). -/
theorem pureDelta0_isSnoc (wIdx tIdx kIdx uIdx : ℕ) :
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

theorem isSnoc_iff_pureDelta0 {t k u : ZFSet.{u}}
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
theorem pureDelta0_isLaverStem (wIdx tIdx sIdx : ℕ) :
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

theorem isLaverStem_iff_pureDelta0 {T s : ZFSet.{u}}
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

/-- The bounded formula which says that `T` is a Laver tree, with the parameters `F = finSeqs ω` and
`w = ω`. -/
def LaverTreeOn (T F w : ZFSet.{u}) : Prop :=
  T ⊆ F ∧ (∀ t ∈ T, ∀ m ∈ dom t, ∃ r ∈ T, r = restrict t m) ∧
    ∃ s ∈ T, s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
      (∀ t ∈ T, s ⊆ t → ∀ N ∈ w, ∃ k ∈ w, N ∈ k ∧
        ∃ u ∈ T, ∃ d ∈ w, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
          (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u)

theorem pureDelta0_laverTreeOn (T F w : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ LaverTreeOn (ρ T) (ρ F) (ρ w)) :=
  (PureDelta0.subset T F).and
    ((PureDelta0.ball T (PureDelta0.ball_dom 0
        (PureDelta0.bex (T + 2) (pureDelta0_isRestrict 0 2 1)))).and
      (PureDelta0.bex T (pureDelta0_isLaverStem (w + 1) (T + 1) 0)))

omit [TransitiveModel M] in
/-- The formula describes the Laver trees of each transitive model. -/
theorem laverTreeOn_iff {T : ZFSet.{u}} (hT : T ∈ M) :
    LaverTreeOn T (finSeqs ZFSet.omega) ZFSet.omega ↔ IsLaverTree M T := by
  constructor
  · rintro ⟨hSub, hPref, s, _, hSt⟩
    refine ⟨hT, hSub, fun t ht m hm => ?_, s, (isLaverStem_iff_pureDelta0 hSub).mp hSt⟩
    obtain ⟨r, hr, rfl⟩ := hPref t ht m hm
    exact hr
  · rintro ⟨_, hSub, hPref, s, hSt⟩
    exact ⟨hSub, fun t ht m hm => ⟨restrict t m, hPref t ht m hm, rfl⟩,
      s, hSt.1, (isLaverStem_iff_pureDelta0 hSub).mpr hSt⟩

/-- The set of all Laver trees in `M`. -/
noncomputable def laverP (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun T => IsLaverTree M T)
    (TransitiveModel.powersetIn M (finSeqs ZFSet.omega.{u}))

theorem laverP_mem : laverP M ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  exact TransitiveModel.sep_mem_of_definable (((pureDelta0_laverTreeOn 0 1 2).toDefinable1 (M := M)
    [finSeqs ZFSet.omega, ZFSet.omega] (by simp [hFS, hW])).of_iff fun _ hρ ↦
      laverTreeOn_iff (hρ 0)) (TransitiveModel.powersetIn_mem hFS)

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

end

end TopologyByExample.Forcing
