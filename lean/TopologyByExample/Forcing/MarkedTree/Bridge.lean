/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Basic
public import TopologyByExample.Theorems.MarkedTree.Principle
import TopologyByExample.Axioms.Independence.Club
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Interpreting the marked tree principle

The labels in the first-order statement are functions with ordinal domains.
In the ambient statement the labels are total functions whose restrictions
are injective. Encoding and decoding the restricted graphs preserve the order
of the nodes, the positions of the marks and the club covering property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing

open Set TransitiveModel UniverseCode

namespace MarkedTree

open TopologyByExample.MarkedTree (Height)

private abbrev U : Set ZFSet.{0} := univ
private abbrev W := ord aleph1In_univ_eq_omegaOneOrd

private def Represents (T : ZFSet.{0}) (t : TopologyByExample.MarkedTree.Labels) : Prop :=
  ∀ (e i : Height) (n : ℕ), ZFSet.pair (W.enc i) (nat.enc n) ∈ apply T (W.enc e) ↔
    i < e ∧ t.val e i = n

private theorem unpack {T : ZFSet.{0}} (hT : Labels (aleph1In U) T) :
    ∃ t, Represents T t := by
  have hex (e i : Height) : ∃ n : ℕ,
      i < e → ZFSet.pair (W.enc i) (nat.enc n) ∈ apply T (W.enc e) := by
    by_cases hi : i < e
    · have hf := (hT.2.2 _ (W.mem e)).1
      have hie : W.enc i ∈ W.enc e := ord_mem_ord.mpr hi
      obtain ⟨n, hn⟩ := (nat.mem_iff _).mp (apply_mem_codomain hf hie)
      exact ⟨n, fun _ ↦ (pair_mem_iff_eq_apply hf hie).mpr hn⟩
    exact ⟨0, fun h ↦ (hi h).elim⟩
  choose f hf using hex
  have hinj (e) : InjOn (f e) (Iio e) := by
    intro i hi j hj h
    exact W.inj ((hT.2.2 _ (W.mem e)).2 _ (ord_mem_ord.mpr hi) _ (ord_mem_ord.mpr hj)
      _ (nat.mem _) (hf e i hi) (h.symm ▸ hf e j hj))
  refine ⟨⟨f, hinj⟩, fun e i n ↦ ⟨fun hp ↦ ?_, fun h ↦ h.2 ▸ hf e i h.1⟩⟩
  have hfi := (hT.2.2 _ (W.mem e)).1
  have hi : i < e := ord_mem_ord.mp (ZFSet.pair_mem_prod.mp (hfi.1 hp)).1
  exact ⟨hi, nat.inj ((isFunction_of_isFunc hfi).2 _ _ _ (hf e i hi) hp)⟩

private theorem pack (t : TopologyByExample.MarkedTree.Labels) :
    ∃ T, Labels (aleph1In U) T ∧ Represents T t := by
  let f (e : Height) := restrict (W.graph nat (t.val e)) (W.enc e)
  let F (e : aleph1In U) := f (W.decode e)
  let T := funGraph (aleph1In U) F
  have ht : ZFSet.IsFunc (aleph1In U) (ZFSet.range F) T :=
    isFunc_funGraph fun x ↦ ZFSet.mem_range.mpr ⟨x, rfl⟩
  have he (e : Height) : apply T (W.enc e) = f e := by
    have h : W.decode ⟨W.enc e, W.mem e⟩ = e := W.inj (W.enc_decode _)
    exact (apply_funGraph F (W.mem e)).trans (congrArg f h)
  have hr : Represents T t := by
    intro e i n
    rw [he]
    unfold f
    rw [pair_mem_restrict, W.pair_mem_graph nat, ord_mem_ord, and_comm]
  refine ⟨T, ⟨isFunction_of_isFunc ht, dom_eq_of_isFunc ht, W.all_iff.mpr fun e ↦ ?_⟩, hr⟩
  have hf : ZFSet.IsFunc (W.enc e) ZFSet.omega (apply T (W.enc e)) := by
    rw [he]
    exact isFunc_restrict_of_subset (W.isFunc_graph nat _)
      (isOrdinal_aleph1In.isTransitive _ (W.mem e))
  refine ⟨hf, fun i hi j hj n hn hp hq ↦ ?_⟩
  obtain ⟨i, hi', rfl⟩ := UniverseCode.mem_ord.mp hi
  obtain ⟨j, hj', rfl⟩ := UniverseCode.mem_ord.mp hj
  obtain ⟨n, rfl⟩ := (nat.mem_iff _).mp hn
  exact congrArg W.enc (t.inj e hi' hj' (((hr e i n).mp hp).2.trans ((hr e j n).mp hq).2.symm))

private theorem Represents.below_iff {T : ZFSet.{0}}
    {t : TopologyByExample.MarkedTree.Labels} (h : Represents T t) (hT : Labels (aleph1In U) T)
    (a e : Height) : Below T (W.enc a) (W.enc e) ↔ a < e ∧ t.Prefix a e := by
  constructor
  · rintro ⟨ha, hs⟩
    have hae : a < e := ord_mem_ord.mp ha
    exact ⟨hae, hae.le, fun i hi ↦
      ((h e i _).mp (hs ((h a i _).mpr ⟨hi, rfl⟩))).2.symm⟩
  · rintro ⟨ha, hp⟩
    refine ⟨ord_mem_ord.mpr ha, fun p hz ↦ ?_⟩
    obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp ((hT.2.2 _ (W.mem a)).1.1 hz)
    obtain ⟨i, hi', rfl⟩ := UniverseCode.mem_ord.mp hi
    obtain ⟨n, rfl⟩ := (nat.mem_iff _).mp hn
    exact (h e i n).mpr ⟨hi'.trans ha, (hp.2 i hi').symm.trans ((h a i n).mp hz).2⟩

private theorem Represents.mark_iff {T : ZFSet.{0}}
    {t : TopologyByExample.MarkedTree.Labels} (h : Represents T t) (e i : Height) (n : ℕ) :
    Mark T (W.enc e) (W.enc i) (nat.enc n) ↔ t.Mark e i n := by
  unfold Mark TopologyByExample.MarkedTree.Labels.Mark
  rw [h, all_mem_ord]
  simp only [all_mem_nat, ord_mem_ord]
  exact ⟨fun ⟨⟨hi, he⟩, hl⟩ ↦ ⟨hi, he,
      fun j hj hj' ↦ hl j hj _ hj' ((h e j _).mpr ⟨hj, rfl⟩)⟩,
    fun ⟨hi, he, hl⟩ ↦ ⟨⟨hi, he⟩,
      fun j hj m hm hp ↦ hl j hj (((h e j m).mp hp).2.symm ▸ hm)⟩⟩

private theorem club_iff (D : Set Height) : IsClubIn U (W.subsetCode D) ↔ IsClub D := by
  have h : W.subsetCode D = (setEquivSubset omegaOneOrd D : ZFSet.{0}) := by
    ext x
    rw [W.mem_subsetCode, mem_setEquivSubset]
    rfl
  rw [h, isClubIn_univ_iff]

private theorem limit_iff (e : Height) : IsLimitOrdinal (W.enc e) ↔ Order.IsSuccLimit e :=
  isLimitOrdinal_toZFSetOrderIso_iff

private theorem Represents.covers_iff {T : ZFSet.{0}}
    {t : TopologyByExample.MarkedTree.Labels} (h : Represents T t) (hT : Labels (aleph1In U) T)
    (A D : Set Height) :
    Covers T (W.subsetCode A) (W.subsetCode D) ↔ t.Covers A D := by
  unfold Covers TopologyByExample.MarkedTree.Labels.Covers
  simp only [W.all_subset_iff, W.ex_subset_iff, limit_iff, W.enc_mem, nat.ex_iff, nat.all_iff,
    all_mem_ord, nat_mem_nat, not_lt, ord_mem_ord, h.mark_iff, h.below_iff hT, and_assoc]

end MarkedTree

open TopologyByExample.Forcing.MarkedTree in
/-- In the universe of all sets the internal statement expresses the covering principle
for a tree of injections of countable ordinals. -/
theorem markedTreeIn_univ_iff :
    MarkedTreeIn (Set.univ : Set ZFSet.{0}) ↔ MarkedTreePrinciple := by
  constructor
  · rintro ⟨T, -, hT, H⟩
    obtain ⟨t, ht⟩ := unpack hT
    refine ⟨t, fun A ↦ ?_⟩
    obtain ⟨D, -, hD, hc⟩ := H _ (mem_univ _) (W.subsetCode_subset A)
    obtain ⟨D, rfl⟩ := (W.pow.mem_iff D).mp (mem_powersetIn_univ.mpr hD.1)
    exact ⟨D, (club_iff D).mp hD, (ht.covers_iff hT A D).mp hc⟩
  · rintro ⟨t, ht⟩
    obtain ⟨T, hT, hr⟩ := pack t
    refine ⟨T, mem_univ _, hT, fun A _ ha ↦ ?_⟩
    obtain ⟨A, rfl⟩ := (W.pow.mem_iff A).mp (mem_powersetIn_univ.mpr ha)
    obtain ⟨D, hd, hc⟩ := ht A
    exact ⟨_, mem_univ _, (club_iff D).mpr hd, (hr.covers_iff hT A D).mpr hc⟩

end TopologyByExample.Forcing
