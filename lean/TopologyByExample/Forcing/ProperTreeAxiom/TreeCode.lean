/-
Copyright (c) 2026 Lucas Wiman and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
import all TopologyByExample.Axioms.Independence.BinarySouslinTree

/-!
# Codes of a given Souslin tree

Every binary Souslin tree in the universe of sets corresponds to a binary Souslin tree in the sense
of `SuslinLine.BinarySouslinTree` with the same nodes and the same order, and conversely.

The proofs are taken from `TopologyByExample.Axioms.Independence.BinarySouslinTree`, which was
written by Claude (Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman),
and which has the statements without the correspondence of the nodes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open OrdinalCombinatorics SuslinLine

/-- The function `f` is an isomorphism of the tree `B` onto the tree of sets `T`. -/
structure IsTreeCode (B : BinarySouslinTree) (T : ZFSet.{0}) (f : B.Node → ZFSet.{0}) : Prop where
  /-- The values are nodes. -/
  mem : ∀ n, f n ∈ T
  /-- All nodes are values. -/
  surj : ∀ t ∈ T, ∃ n, f n = t
  /-- Different nodes have different values. -/
  inj : ∀ n m, f n = f m → n = m
  /-- The orders correspond. -/
  prefix_iff : ∀ n m, B.Prefix n m ↔ f n ⊆ f m

/-- Every Souslin tree of sets is isomorphic to a tree of integer sequences. -/
theorem exists_isTreeCode_of_isBinarySouslinTreeIn {T : ZFSet.{0}}
    (hT : IsBinarySouslinTreeIn (Set.univ : Set ZFSet.{0}) T) : ∃ B f, IsTreeCode B T f := by
  classical
  obtain ⟨hfun, hne, hinit, hsplit, hnorm, hanti⟩ := hT
  rw [aleph1In_univ] at hfun hnorm
  have hseq : ∀ t ∈ T, ∃ h : TopologyByExample.OmegaOne,
      ZFSet.IsFunc (toZFSetOrderIso (Ordinal.omega.{0} 1) h : ZFSet.{0}) (zfNat 2) t := by
    intro t ht
    obtain ⟨α, hα, hf⟩ := hfun t ht
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
    exact ⟨a, hf⟩
  let nodes : Set (Lex (TopologyByExample.OmegaOne → ℤ)) :=
    (fun t => toLex (binaryCode (Ordinal.omega.{0} 1) t)) '' (T : Set ZFSet.{0})
  let height : nodes → TopologyByExample.OmegaOne := fun n => heightOf (ofLex n.val)
  let mk : ∀ t, t ∈ T → nodes := fun t ht => ⟨toLex (binaryCode _ t), t, ht, rfl⟩
  have hmk : ∀ n : nodes, ∃ t, ∃ ht : t ∈ T, n = mk t ht := by
    rintro ⟨_, t, ht, rfl⟩
    exact ⟨t, ht, rfl⟩
  have height_mk : ∀ {t : ZFSet.{0}} {h : TopologyByExample.OmegaOne} (ht : t ∈ T),
      ZFSet.IsFunc (toZFSetOrderIso (Ordinal.omega.{0} 1) h : ZFSet.{0}) (zfNat 2) t →
        height (mk t ht) = h :=
    fun _ hf => heightOf_binaryCode hf
  have prefix_mk : ∀ {t s : ZFSet.{0}} {h k : TopologyByExample.OmegaOne} (ht : t ∈ T) (hs : s ∈ T),
      ZFSet.IsFunc (toZFSetOrderIso (Ordinal.omega.{0} 1) h : ZFSet.{0}) (zfNat 2) t →
      ZFSet.IsFunc (toZFSetOrderIso (Ordinal.omega.{0} 1) k : ZFSet.{0}) (zfNat 2) s →
        (IsPrefix height (mk t ht) (mk s hs) ↔ t ⊆ s) := by
    intro t s h k ht hs htf hsf
    rw [subset_iff_binaryCode htf hsf, IsPrefix, height_mk ht htf, height_mk hs hsf]
    rfl
  have hinj : ∀ {t s : ZFSet.{0}} (ht : t ∈ T) (hs : s ∈ T), mk t ht = mk s hs → t = s := by
    intro t s ht hs he
    obtain ⟨h, htf⟩ := hseq t ht
    obtain ⟨k, hsf⟩ := hseq s hs
    exact eq_of_binaryCode_eq htf hsf (toLex.injective (congrArg Subtype.val he))
  suffices H : ∃ B : BinarySouslinTree, ∃ e : B.Node ≃ nodes, ∀ n m,
      B.Prefix n m ↔ IsPrefix height (e n) (e m) by
    obtain ⟨B, e, hB⟩ := H
    choose f hf hfm using hmk
    refine ⟨B, fun n ↦ f (e n), fun n ↦ hf (e n), fun t ht ↦ ⟨e.symm (mk t ht), ?_⟩,
      fun n m he ↦ e.injective ?_, fun n m ↦ ?_⟩
    · rw [e.apply_symm_apply]
      exact (hinj ht (hf _) (hfm (mk t ht))).symm
    · rw [hfm (e n), hfm (e m)]
      exact Subtype.ext (congrArg (fun t ↦ toLex (binaryCode _ t)) he)
    · obtain ⟨h, hn⟩ := hseq _ (hf (e n))
      obtain ⟨k, hm⟩ := hseq _ (hf (e m))
      rw [hB, ← prefix_mk (hf (e n)) (hf (e m)) hn hm, ← hfm, ← hfm]
  refine ⟨⟨nodes, ?_, height, ?_, ?_, ?_, ?_, ?_, ?_⟩, Equiv.refl _, fun _ _ ↦ Iff.rfl⟩
  · obtain ⟨t, ht⟩ : ∃ t, t ∈ T := by
      by_contra hc
      exact hne ((ZFSet.eq_empty T).2 fun y hy => hc ⟨y, hy⟩)
    exact ⟨_, t, ht, rfl⟩
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    exact binaryCode_eq_neg_one_or_one htf ha
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    exact binaryCode_of_le htf ha
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    rcases ha.lt_or_eq with ha | rfl
    · have hr := hinit t ht (toZFSetOrderIso (Ordinal.omega.{0} 1) a)
        (by rw [dom_eq_of_isFunc htf]; exact toZFSetOrderIso_mem_iff.2 ha)
      have hrf := isFunc_sep_restrict htf ha.le
      exact ⟨mk _ hr, height_mk hr hrf, (prefix_mk hr ht hrf htf).2 ZFSet.sep_subset⟩
    · exact ⟨mk t ht, height_mk ht htf, le_rfl, fun _ _ => rfl⟩
  · intro n e he
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    let c : ZFSet.{0} := if e = 1 then zfNat 1 else zfNat 0
    have hc : c ∈ zfNat.{0} 2 := by
      by_cases he1 : e = 1
      · simp only [c, he1, ↓reduceIte]; exact mem_zfNat_two.2 (Or.inr rfl)
      · simp only [c, he1, ↓reduceIte]; exact mem_zfNat_two.2 (Or.inl rfl)
    have hs := hsplit t ht c hc
    rw [dom_eq_of_isFunc htf] at hs
    have hcov := Order.covBy_succ h
    have hsf := isFunc_insert_pair htf hcov hc
    refine ⟨mk _ hs, ?_, ?_, ?_⟩
    · rw [height_mk hs hsf, height_mk ht htf]
    · exact (prefix_mk ht hs htf hsf).2 fun x hx => ZFSet.mem_insert_of_mem _ hx
    · rw [height_mk ht htf]
      change binaryCode _ _ h = e
      rw [binaryCode_insert_pair_self htf hcov hc]
      rcases he with rfl | rfl
      · have h01 := zfNat_zero_ne_zfNat_one.{0}
        simp [c, h01]
      · simp [c]
  · intro n a ha
    obtain ⟨t, ht, rfl⟩ := hmk n
    obtain ⟨h, htf⟩ := hseq t ht
    rw [height_mk ht htf] at ha
    obtain ⟨s, hs, hdom, hts⟩ := hnorm t ht _ (toZFSetOrderIso (Ordinal.omega.{0} 1) a).property
      (by rw [dom_eq_of_isFunc htf]; exact toZFSetOrderIso_subset_iff.2 ha)
    obtain ⟨k, hsf⟩ := hseq s hs
    have hka : k = a := toZFSetOrderIso_injective ((dom_eq_of_isFunc hsf).symm.trans hdom)
    subst hka
    exact ⟨mk s hs, height_mk hs hsf, (prefix_mk ht hs htf hsf).2 hts⟩
  · intro A hA
    let A' : ZFSet.{0} := ZFSet.sep (fun t => ∃ ht : t ∈ T, mk t ht ∈ A) T
    have hA' : IsCountableIn (Set.univ : Set ZFSet.{0}) A' := by
      refine hanti A' (Set.mem_univ _) ZFSet.sep_subset fun s hs t ht hne hst => ?_
      obtain ⟨hsT, hsT', hsA⟩ := ZFSet.mem_sep.1 hs
      obtain ⟨htT, htT', htA⟩ := ZFSet.mem_sep.1 ht
      obtain ⟨h, hsf⟩ := hseq s hsT
      obtain ⟨k, htf⟩ := hseq t htT
      refine hA _ hsA _ htA (fun he => hne ?_) ((prefix_mk hsT' htT' hsf htf).2 hst)
      exact eq_of_binaryCode_eq hsf htf (toLex.injective (congrArg Subtype.val he))
    rw [isCountableIn_univ_iff, card_le_aleph0_iff_countable] at hA'
    refine Set.MapsTo.countable_of_injOn (f := Subtype.val) (fun n hn => ?_)
      Subtype.val_injective.injOn
      (hA'.image fun t => toLex (binaryCode (Ordinal.omega.{0} 1) t))
    obtain ⟨t, ht, rfl⟩ := hmk n
    exact ⟨t, ZFSet.mem_sep.2 ⟨ht, ht, hn⟩, rfl⟩

/-- Every Souslin tree of integer sequences is isomorphic to a tree of sets. -/
theorem exists_isTreeCode (B : BinarySouslinTree) :
    ∃ T f, IsBinarySouslinTreeIn (Set.univ : Set ZFSet.{0}) T ∧ IsTreeCode B T f := by
  classical
  suffices H : ∃ T, IsBinarySouslinTreeIn (Set.univ : Set ZFSet.{0}) T ∧ ∃ f, IsTreeCode B T f from
    let ⟨T, hT, f, hf⟩ := H; ⟨T, f, hT, hf⟩
  let D : B.nodes → ZFSet.{0} := fun n =>
    binaryDecode (Ordinal.omega.{0} 1) (B.height n) (ofLex n.val)
  have hD : ∀ n, ZFSet.IsFunc
      (toZFSetOrderIso (Ordinal.omega.{0} 1) (B.height n) : ZFSet.{0}) (zfNat 2) (D n) :=
    fun n => isFunc_binaryDecode _ _
  have hcode : ∀ n, binaryCode (Ordinal.omega.{0} 1) (D n) = ofLex n.val :=
    fun n => binaryCode_binaryDecode (B.binary n) (B.zero n)
  have hsub : ∀ n m, D n ⊆ D m ↔ B.Prefix n m := by
    intro n m
    rw [subset_iff_binaryCode (hD n) (hD m), hcode, hcode]
    rfl
  have hinj : ∀ n m, D n = D m → n = m := by
    intro n m he
    have := congrArg (binaryCode (Ordinal.omega.{0} 1)) he
    rw [hcode, hcode] at this
    exact Subtype.ext (ofLex.injective this)
  have hmemT : ∀ {t}, t ∈ ZFSet.range D ↔ ∃ n, D n = t := ZFSet.mem_range
  refine ⟨ZFSet.range D, ⟨?_, ?_, ?_, ?_, ?_, ?_⟩, D, fun n ↦ hmemT.2 ⟨n, rfl⟩,
    fun t ht ↦ hmemT.1 ht, fun n m ↦ hinj n m, fun n m ↦ (hsub n m).symm⟩
  · intro t ht
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    exact ⟨_, by rw [aleph1In_univ]; exact (toZFSetOrderIso _ (B.height n)).property, hD n⟩
  · obtain ⟨x, hx⟩ := B.nonempty
    intro he
    have hmem : D ⟨x, hx⟩ ∈ ZFSet.range D := hmemT.2 ⟨_, rfl⟩
    rw [he] at hmem
    exact ZFSet.notMem_empty _ hmem
  · intro t ht β hβ
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    rw [dom_eq_of_isFunc (hD n)] at hβ
    obtain ⟨a, ha, rfl⟩ := mem_toZFSetOrderIso_iff.1 hβ
    obtain ⟨s, hsa, hpre⟩ := B.initial n a ha.le
    have hr := isFunc_sep_restrict (hD n) ha.le
    have hDs : ZFSet.IsFunc (toZFSetOrderIso (Ordinal.omega.{0} 1) a : ZFSet.{0}) (zfNat 2) (D s) :=
      by rw [← hsa]; exact hD s
    have heq := eq_of_binaryCode_eq_of_lt hr hDs fun b hb => by
      rw [((subset_iff_binaryCode hr (hD n)).1 ZFSet.sep_subset).2 b hb, hcode, hcode]
      exact (hpre.2 b (hsa ▸ hb)).symm
    rw [heq]
    exact hmemT.2 ⟨s, rfl⟩
  · intro t ht b hb
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    let e : ℤ := if b = zfNat 1 then 1 else -1
    have he : e = -1 ∨ e = 1 := by
      by_cases hb1 : b = zfNat 1
      · exact Or.inr (by simp [e, hb1])
      · exact Or.inl (by simp [e, hb1])
    obtain ⟨s, hsh, hpre, hval⟩ := B.split n e he
    rw [dom_eq_of_isFunc (hD n)]
    have hcov := Order.covBy_succ (B.height n)
    have hins := isFunc_insert_pair (hD n) hcov hb
    have hDs : ZFSet.IsFunc
        (toZFSetOrderIso (Ordinal.omega.{0} 1)
          (Order.succ (B.height n) : TopologyByExample.OmegaOne) : ZFSet.{0})
        (zfNat 2) (D s) := by
      rw [← hsh]; exact hD s
    have heq := eq_of_binaryCode_eq_of_lt hins hDs fun x hx => by
      rcases ((Order.lt_succ_iff (α := TopologyByExample.OmegaOne)).1 hx).lt_or_eq with hx | rfl
      · rw [((subset_iff_binaryCode (hD n) hins).1
          fun y hy => ZFSet.mem_insert_of_mem _ hy).2 x hx |>.symm, hcode, hcode]
        exact hpre.2 x hx
      · rw [binaryCode_insert_pair_self (hD n) hcov hb, hcode]
        exact hval.symm
    rw [heq]
    exact hmemT.2 ⟨s, rfl⟩
  · intro t ht β hβ hle
    obtain ⟨n, rfl⟩ := hmemT.1 ht
    rw [aleph1In_univ] at hβ
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hβ
    rw [dom_eq_of_isFunc (hD n)] at hle
    replace hle := toZFSetOrderIso_subset_iff.1 hle
    obtain ⟨s, hsa, hpre⟩ := B.normal n a hle
    exact ⟨D s, hmemT.2 ⟨s, rfl⟩, by rw [dom_eq_of_isFunc (hD s), hsa], (hsub n s).2 hpre⟩
  · intro A _ hAT hA
    rw [isCountableIn_univ_iff, card_le_aleph0_iff_countable]
    have hA'' : {n | D n ∈ A}.Countable :=
      B.antichains {n | D n ∈ A} fun s hs t ht hne hpre =>
        hA (D s) hs (D t) ht (fun he => hne (hinj _ _ he)) ((hsub s t).2 hpre)
    refine (hA''.image D).mono fun t ht => ?_
    obtain ⟨n, rfl⟩ := hmemT.1 (hAT ht)
    exact ⟨n, ht, rfl⟩

end TopologyByExample.Forcing
