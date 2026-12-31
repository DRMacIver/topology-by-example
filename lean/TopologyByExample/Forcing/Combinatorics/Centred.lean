/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import Mathlib.Data.Set.Finite.Lemmas
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Extending centred families in a transitive model

Given a family with the finite intersection property, list all subsets
of the underlying set and add either the listed set or its complement
at each step. At a limit, each finite subfamily was already present at
an earlier stage. The resulting family decides every subset, so it is
an ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Each finite part of the family has a common point in `K`. -/
@[expose] def CentredOn (V : Set ZFSet.{u}) (K F : ZFSet.{u}) : Prop :=
  ∀ H ∈ V, H ⊆ F → IsFiniteIn V H → ∃ x ∈ K, ∀ A ∈ H, x ∈ A

/-- A centred family of subsets deciding every subset of `K` in the model. -/
structure DecidesOn (V : Set ZFSet.{u}) (K U : ZFSet.{u}) : Prop where
  mem : U ∈ V
  sub : ∀ A ∈ U, A ⊆ K
  centred : CentredOn V K U
  decides : ∀ A ∈ V, A ⊆ K → A ∈ U ∨ K \ A ∈ U

variable {V : Set ZFSet.{u}} [TransitiveModel V] {K U A F : ZFSet.{u}}

theorem CentredOn.exists_common (h : CentredOn V K F) (hF : F ∈ V)
    {S : Set ZFSet.{u}} (hS : S.Finite) (hs : ∀ A ∈ S, A ∈ F) :
    ∃ x ∈ K, ∀ A ∈ S, x ∈ A := by
  obtain ⟨H, hH, hm⟩ := exists_mem_finSubsetsIn hF hS hs
  obtain ⟨x, hx, hu⟩ := h H (trans (finSubsetsIn_mem hF) hH)
    (subset_of_mem_finSubsetsIn hF hH) ((mem_finSubsetsIn hF).mp hH).2.2
  exact ⟨x, hx, fun A hA ↦ hu A ((hm A).mpr hA)⟩

/-- A set containing the intersection of finitely many chosen sets is chosen. -/
theorem DecidesOn.mem_of_finite (h : DecidesOn V K U) {S : Set ZFSet.{u}} (hS : S.Finite)
    (hs : ∀ B ∈ S, B ∈ U) (hA : A ∈ V) (hAK : A ⊆ K)
    (hu : ∀ x ∈ K, (∀ B ∈ S, x ∈ B) → x ∈ A) : A ∈ U := by
  rcases h.decides A hA hAK with h | hc
  · exact h
  obtain ⟨x, hx, h'⟩ := h.centred.exists_common h.mem (hS.insert (K \ A)) fun B hB ↦
    hB.elim (· ▸ hc) (hs B)
  exact ((ZFSet.mem_sdiff.mp (h' _ (.inl rfl))).2 (hu x hx fun B hB ↦ h' B (.inr hB))).elim

namespace CentredOn

private theorem either (h : CentredOn V K F) (hF : F ∈ V) (A : ZFSet.{u}) :
    CentredOn V K (insert A F) ∨ CentredOn V K (insert (K \ A) F) := by
  by_contra! hn
  unfold CentredOn at hn
  push Not at hn
  obtain ⟨⟨B, -, hs, hf, hb⟩, C, -, ht, hg, hc⟩ := hn
  let S := {D | D ∈ F ∧ (D ∈ B ∨ D ∈ C)}
  have hS : S.Finite := (hf.finite.union hg.finite).subset fun _ h ↦ h.2
  obtain ⟨x, hx, he⟩ := h.exists_common hF hS fun _ h ↦ h.1
  by_cases ha : x ∈ A
  · obtain ⟨D, hD, hn⟩ := hb _ hx
    rcases ZFSet.mem_insert_iff.mp (hs hD) with rfl | hd
    exacts [hn ha, hn (he D ⟨hd, .inl hD⟩)]
  · obtain ⟨D, hD, hn⟩ := hc _ hx
    rcases ZFSet.mem_insert_iff.mp (ht hD) with rfl | hd
    exacts [hn (ZFSet.mem_sdiff.mpr ⟨hx, ha⟩), hn (he D ⟨hd, .inr hD⟩)]

omit [TransitiveModel V] in
private theorem along {a f X : ZFSet.{u}} (h : CentredOn V K F) (ha : ZFSet.IsOrdinal a)
    (hf : ZFSet.IsFunc a X f) (hc : ∀ b ∈ a,
      CentredOn V K (insert (apply f b) (F ∪ ran (restrict f b)))) :
    CentredOn V K (F ∪ ran f) := by
  intro H hH hs hfin
  by_cases hsub : H ⊆ F
  · exact h H hH hsub hfin
  have hh (B) (hB : B ∈ H) (hn : B ∉ F) : ∃ i ∈ a, ZFSet.pair i B ∈ f := by
    obtain ⟨i, hi⟩ := mem_ran.mp ((ZFSet.mem_union.mp (hs hB)).resolve_left hn)
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hf.1 hi)).1, hi⟩
  choose! i him hip using hh
  let D := {B | B ∈ H ∧ B ∉ F}
  have hd : D.Finite := hfin.finite.subset fun _ h ↦ h.1
  have he : D.Nonempty := by
    by_contra hn
    exact hsub fun B hb ↦ by by_contra h; exact hn ⟨B, hb, h⟩
  obtain ⟨B, ⟨hb, hn⟩, hmax⟩ := Set.exists_max_image D (fun C ↦ ZFSet.rank (i C)) hd he
  have hib := him B hb hn
  refine hc _ hib H hH (fun C hC ↦ ?_) hfin
  by_cases hm : C ∈ F
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inl hm))
  have hic := him C hC hm
  have hp := hip C hC hm
  rcases (ha.mem hic).mem_trichotomous (ha.mem hib) with hlt | heq | hgt
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (.inr
      (mem_ran.mpr ⟨_, pair_mem_restrict.mpr ⟨hp, hlt⟩⟩)))
  · have he := (apply_eq_of_mem (isFunction_of_isFunc hf) hp).symm
    rw [heq] at he
    exact ZFSet.mem_insert_iff.mpr (.inl he)
  · exact ((hmax C ⟨hC, hm⟩).not_gt (ZFSet.rank_lt_of_mem hgt)).elim

omit [TransitiveModel V] in
/-- A decreasing sequence meeting `G` forms a centred family together with `G`. -/
theorem of_decreasing {G X f : ZFSet.{u}} (hG : G ⊆ K) (hf : ZFSet.IsFunc ZFSet.omega X f)
    (hm : ∀ i ∈ ZFSet.omega, ∃ x ∈ G, x ∈ apply f i)
    (hs : ∀ i ∈ ZFSet.omega, apply f (insert i i) ⊆ apply f i) :
    CentredOn V K (insert G (ran f)) := by
  have hle (i) (hi : i ∈ ZFSet.omega) : ∀ j ∈ i, apply f i ⊆ apply f j := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    clear hi
    induction n with
    | zero => exact fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    | succ n ih =>
      intro j hj x hx
      have hx' := hs _ (zfNat_mem_omega n) hx
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
      · exact hx'
      exact ih _ hj hx'
  have h₀ : CentredOn V K {G} := by
    obtain ⟨x, hx, -⟩ := hm _ ZFSet.omega_zero
    exact fun _ _ h _ ↦ ⟨x, hG hx, fun _ hy ↦ (ZFSet.mem_singleton.mp (h hy)) ▸ hx⟩
  have he : insert G (ran f) = {G} ∪ ran f := by
    ext
    rw [ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton]
  rw [he]
  refine h₀.along isOrdinal_omega hf ?_
  intro i hi H _ hH _
  obtain ⟨x, hx, hx'⟩ := hm i hi
  refine ⟨x, hG hx, fun B hB ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp (hH hB) with rfl | hb
  · exact hx'
  rcases ZFSet.mem_union.mp hb with hb | hb
  · exact (ZFSet.mem_singleton.mp hb) ▸ hx
  obtain ⟨j, hj⟩ := mem_ran.mp hb
  obtain ⟨hj', hji⟩ := pair_mem_restrict.mp hj
  exact apply_eq_of_mem (isFunction_of_isFunc hf) hj' ▸ hle i hi j hji hx'

/-- Extend the given family to one which decides every subset of `K` in the model. -/
theorem exists_decides (h : CentredOn V K F) (hK : K ∈ V) (hF : F ∈ V)
    (hsub : ∀ A ∈ F, A ⊆ K) : ∃ U, DecidesOn V K U ∧ F ⊆ U := by
  have hP := powersetIn_mem hK
  obtain ⟨θ, hθ, ho, e, he, hef, hes⟩ := TransitiveModel.choice hP
  let Step (a r Y : ZFSet.{u}) :=
    (Y = apply e a ∨ ∀ x ∈ K, x ∈ Y ↔ x ∉ apply e a) ∧
      CentredOn V K (insert Y (F ∪ ran r))
  have hd : Definable3 V Step := by
    unfold Step CentredOn
    zfdef [definable1_isFiniteIn]
  have h₀ : K ∈ powersetIn V K := (mem_powersetIn hK).mpr ⟨hK, fun _ hx ↦ hx⟩
  obtain ⟨f, hf, hfstep⟩ := exists_ord_seq_of_step hθ ho hP h₀ hd
    fun a ha r hr hrf hprev ↦ by
      have hh := h.along (ho.mem ha) hrf fun b hb ↦ (hprev b hb).2
      have hm := union_mem hF (ran_mem hr)
      have hs := apply_mem_codomain hef ha
      rcases hh.either hm (apply e a) with hy | hy
      · exact ⟨_, hs, .inl rfl, hy⟩
      · have hY := sdiff_mem hK (trans hP hs)
        exact ⟨_, (mem_powersetIn hK).mpr ⟨hY, fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1⟩,
          .inr fun x hx ↦ ZFSet.mem_sdiff.trans (and_iff_right hx), hy⟩
  obtain ⟨hfV, hff⟩ := (mem_funsIn hθ hP).mp hf
  have hs (A) (hA : A ∈ ran f) : A ⊆ K := by
    obtain ⟨a, ha⟩ := mem_ran.mp hA
    exact ((mem_powersetIn hK).mp (ZFSet.pair_mem_prod.mp (hff.1 ha)).2).2
  refine ⟨F ∪ ran f, ⟨union_mem hF (ran_mem hfV), fun A hA ↦
    (ZFSet.mem_union.mp hA).elim (hsub A) (hs A),
    h.along ho hff (fun a ha ↦ (hfstep a ha).2), ?_⟩,
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩
  intro A hA hAK
  obtain ⟨a, ha, heA⟩ := hes A ((mem_powersetIn hK).mpr ⟨hA, hAK⟩)
  have he' := apply_eq_of_mem (isFunction_of_isFunc hef) heA
  have hm : apply f a ∈ ran f := mem_ran.mpr ⟨a, pair_apply_mem (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ ha)⟩
  have hY : apply f a ∈ F ∪ ran f := ZFSet.mem_union.mpr (.inr hm)
  rcases (hfstep a ha).1 with hy | hy
  · exact .inl (hy.trans he' ▸ hY)
  · rw [he'] at hy
    have hco : apply f a = K \ A := ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_sdiff]
      exact ⟨fun hx ↦ ⟨hs _ hm hx, (hy _ (hs _ hm hx)).mp hx⟩,
        fun hx ↦ (hy _ hx.1).mpr hx.2⟩
    exact .inr (hco ▸ hY)

end CentredOn

end TopologyByExample.Forcing
