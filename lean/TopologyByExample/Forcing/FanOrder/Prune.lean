/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.FanOrder.Basic
import TopologyByExample.Forcing.Mathias.Basic

/-!
# Pruning ultrafilter Laver trees

A definable requirement on each edge above the stem can be enforced without changing
the stem if a large set of outgoing edges at each node satisfies it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel
open CreatureQSet (lab lab_mem snoc_mem_model)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s t T U : ZFSet.{u}}

/-- Every member of the ultrafilter is a subset of the naturals. -/
theorem sub_omega (h : Narrow.IsUltra V U) {A : ZFSet.{u}} (ha : A ∈ U) : A ⊆ ZFSet.omega :=
  ((mem_powersetIn omega_mem).mp (h.sub ha)).2

/-- A requirement holding on a large subset for each of finitely many indices holds on
a single large subset for all indices. -/
theorem common {ι : Type*} (h : Narrow.IsUltra V U) {D : Set ι} (hd : D.Finite)
    {R : ι → ZFSet.{u} → Prop} (ha : ∀ i ∈ D, ∃ A ∈ U, ∀ k ∈ A, R i k) :
    ∃ B ∈ U, ∀ k ∈ B, ∀ i ∈ D, R i k := by
  induction D, hd using Set.Finite.induction_on with
  | empty => exact ⟨_, h.top, fun _ _ _ hi ↦ hi.elim⟩
  | @insert i D _ _ ih =>
    obtain ⟨A, hA, h'⟩ := ha i (Set.mem_insert _ _)
    obtain ⟨B, hB, h''⟩ := ih fun j hj ↦ ha j (Set.mem_insert_of_mem _ hj)
    refine ⟨_, h.inter _ hA _ hB, fun k hk j hj ↦ ?_⟩
    obtain ⟨hka, hkb⟩ := ZFSet.mem_inter.mp hk
    rcases hj with rfl | hj
    exacts [h' k hka, h'' k hkb j hj]

namespace System

variable {F : System V}

/-- Edge constraints can be imposed simultaneously by pruning the tree. -/
theorem Stem.prune (hs : F.Stem T s) (hT : T ∈ F.poset.P)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R)
    (h : ∀ t ∈ T, s ⊆ t → ∃ A ∈ F.fan t, ∀ k ∈ A, snoc t k ∈ T → R t k) :
    ∃ S, F.poset.Le S T ∧ F.Stem S s ∧
      ∀ t ∈ S, s ⊆ t → ∀ k ∈ ZFSet.omega.{u}, snoc t k ∈ S → R t k := by
  have ht := (F.mem_poset.mp hT).1
  have htv := ht.1
  have hsv := trans htv hs.1
  let S := ZFSet.sep
    (fun u ↦ ∀ v ∈ T, s ⊆ v → ∀ l ∈ ZFSet.omega.{u}, snoc v l ⊆ u → R v l) T
  have hS : S ∈ V :=
    sep_mem_of_definable (by zfdef [hd, definable_snoc, snoc_mem_model]) htv
  have sub : S ⊆ T := ZFSet.sep_subset
  have seq : S ⊆ finSeqs ZFSet.omega := fun _ h ↦ ht.2.1 (sub h)
  have hstem : F.Stem S s := by
    refine ⟨ZFSet.mem_sep.mpr ⟨hs.1, ?_⟩, fun _ h ↦ hs.2.1 _ (sub h), fun t htS hst ↦ ?_⟩
    · intro v _ hsv l _ hsub
      exact (ZFSet.mem_irrefl (dom v)
        (mem_dom.mpr ⟨l, hsv (hsub (mem_snoc.mpr (.inl rfl)))⟩)).elim
    · obtain ⟨A, hA, ha⟩ := h t (sub htS) hst
      have hu := F.ultra _ (seq htS)
      refine upward hu (hu.inter _ (hs.2.2 _ (sub htS) hst) _ hA)
        (lab_mem hS (trans hS htS)) ZFSet.sep_subset ?_
      intro k hk
      obtain ⟨htk, hka⟩ := ZFSet.mem_inter.mp hk
      obtain ⟨hkω, htk⟩ := ZFSet.mem_sep.mp htk
      refine ZFSet.mem_sep.mpr ⟨hkω, ZFSet.mem_sep.mpr ⟨htk, ?_⟩⟩
      intro v hv hsv l hl hsub
      rcases (subset_snoc_iff (snoc_mem_finSeqs (ht.2.1 hv) hl) (seq htS) hkω).mp hsub with
        he | hsub
      · obtain rfl := Mathias.snoc_stem_inj (ht.2.1 hv) (seq htS) hl hkω he
        obtain rfl := snoc_inj (ht.2.1 hv) hl hkω he
        exact ha _ hka htk
      exact (ZFSet.mem_sep.mp htS).2 _ hv hsv _ hl hsub
  have htree : IsLaverTree V S := by
    refine ⟨hS, seq, fun t htS m hm ↦ ?_, s, hstem.laver seq⟩
    exact ZFSet.mem_sep.mpr ⟨ht.2.2.1 t (sub htS) m hm, fun v hv hsv l hl hsub ↦
      (ZFSet.mem_sep.mp htS).2 v hv hsv l hl fun _ hx ↦ (mem_restrict.mp (hsub hx)).1⟩
  exact ⟨S, F.le_iff.mpr ⟨F.mem_poset.mpr ⟨htree, _, hstem⟩, hT, sub⟩, hstem,
    fun t htS hst k hk htk ↦ (ZFSet.mem_sep.mp htk).2 t (sub htS) hst k hk fun _ h ↦ h⟩

/-- Induction on the nodes above the stem, starting at the stem. -/
theorem Stem.induct (hs : F.Stem T s) (hT : T ∈ F.poset.P) {P : ZFSet.{u} → Prop} (h₀ : P s)
    (step : ∀ t ∈ T, s ⊆ t → P t → ∀ k ∈ ZFSet.omega.{u}, snoc t k ∈ T → P (snoc t k))
    (ht : t ∈ T) (hst : s ⊆ t) : P t := by
  have h := (F.mem_poset.mp hT).1
  obtain ⟨n, hn⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (h.2.1 ht))
  induction n generalizing t with
  | zero =>
    by_cases he : s = t
    · exact he ▸ h₀
    have hm := (exists_snoc_subset_of_ssubset (h.2.1 hs.1) (h.2.1 ht) hst he).1
    exact (ZFSet.notMem_empty _ (hn ▸ hm)).elim
  | succ n ih =>
    have hm : zfNat n ∈ dom t := hn.symm ▸ ZFSet.mem_insert _ _
    have hv := h.2.2.1 t ht _ hm
    have hd : dom (restrict t (zfNat n)) = zfNat n :=
      dom_restrict_of_subset ((isOrdinal_omega.mem (finSeqs_dom_mem_omega
        (h.2.1 ht))).isTransitive _ hm)
    have he : t = snoc (restrict t (zfNat n)) (apply t (zfNat n)) := by
      rw [← restrict_succ_eq_snoc (h.2.1 ht) hm, ← show dom t = insert (zfNat n) (zfNat n)
        from hn, finSeqs_restrict_self (h.2.1 ht)]
    have hk := finSeqs_apply_mem_omega (h.2.1 ht) hm
    rcases (subset_snoc_iff (h.2.1 hs.1) (h.2.1 hv) hk).mp (he ▸ hst) with hEq | hsub
    · exact (hEq.trans he.symm) ▸ h₀
    rw [he]
    exact step _ hv hsub (ih hv hsub hd) _ hk (he ▸ ht)

end System

end TopologyByExample.Forcing.CaptureFan
