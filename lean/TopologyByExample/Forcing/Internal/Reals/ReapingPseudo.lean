/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MillerQuotient
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Pseudointersections from a small ultrafilter base

Given countably many members of the base, number them by distinct natural
numbers. For each member `d` of the base choose a function whose value at `n`
belongs to `d` and to all numbered members through `n`. A function exceeding
each of these functions infinitely often gives a pseudointersection meeting
every member of the base, and therefore containing one of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr.Base

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D I T d e : ZFSet.{u}}

private theorem refine_finite (h : Base M D) (ht : ZFSet.IsFunc I D T) (hd : d ∈ D)
    {S : Set ZFSet.{u}} (hs : S.Finite) (hi : ∀ ξ ∈ S, ξ ∈ I) :
    ∃ c ∈ D, c ⊆ d ∧ ∀ ξ ∈ S, c ⊆ apply T ξ := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨d, hd, fun _ h ↦ h, by simp⟩
  | @insert ξ S _ _ ih =>
    obtain ⟨c, hc, hcd, hc'⟩ := ih fun η hη ↦ hi η (.inr hη)
    have hξ := apply_mem_codomain ht (hi ξ (.inl rfl))
    obtain ⟨b, hb, hbc, hbξ⟩ := h.directed _ hc _ hξ
    refine ⟨b, hb, hbc.trans hcd, fun η hη ↦ ?_⟩
    rcases hη with rfl | hη
    · exact hbξ
    · exact hbc.trans (hc' _ hη)

private def Hit (I e T n m : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ I, apply e ξ ⊆ n → m ∈ apply T ξ

private theorem hit (h : Base M D) (hTf : ZFSet.IsFunc I D T)
    (he : IsInjection I ZFSet.omega e) (hd : d ∈ D) {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    ∃ m ∈ ZFSet.omega, m ∈ d ∧ Hit I e T n m := by
  let S := {ξ | ξ ∈ I ∧ apply e ξ ⊆ n}
  have hs : S.Finite := by
    refine Set.Finite.of_finite_image (f := apply e) ?_
      (fun _ h _ h' hEq ↦ he.apply_inj h.1 h'.1 hEq)
    obtain ⟨k, hk⟩ := mem_omega_iff.mp hn
    apply (finite_zfNat (k + 1)).subset
    rintro _ ⟨ξ, hξ, rfl⟩
    obtain ⟨j, hj⟩ := mem_omega_iff.mp (apply_mem_codomain he.1 hξ.1)
    have hle := hξ.2
    rw [hj, hk, zfNat_subset_iff] at hle
    rw [hj]
    exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le hle)
  obtain ⟨c, hc, hcd, hc'⟩ := refine_finite h hTf hd hs fun _ h ↦ h.1
  obtain ⟨m, hm, -⟩ := (h.infinite _ hc).2 n hn
  exact ⟨m, (h.infinite _ hc).1 hm, hcd hm, fun ξ hξ hle ↦ hc' ξ ⟨hξ, hle⟩ hm⟩

private theorem exists_bounds (h : Base M D)
    (hI : I ∈ M) (hT : T ∈ M) (hTf : ZFSet.IsFunc I D T)
    (heM : e ∈ M) (he : IsInjection I ZFSet.omega e) :
    ∃ g ∈ omegaFunsIn M, ∀ d ∈ D, ∃ n ∈ ZFSet.omega, ∃ m ∈ d,
      m ∈ apply g n ∧ Hit I e T n m := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨F, hF, hFf, hF'⟩ := exists_selector_of_definable h.mem omegaFunsIn_mem
    (P := fun d f ↦ ∀ n ∈ ZFSet.omega, apply f n ∈ d ∧ Hit I e T n (apply f n))
    (by unfold Hit; in_model) fun d hd ↦ by
      obtain ⟨f, hf, hff, hf'⟩ := exists_selector_of_definable hw hw
        (P := fun n m ↦ m ∈ d ∧ Hit I e T n m) (by unfold Hit; in_model)
        fun _ hn ↦ h.hit hTf he hd hn
      exact ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, hf'⟩
  obtain ⟨g, hg, hg'⟩ := frequently_above h.below h.mem hF hFf
  refine ⟨g, hg, fun d hd ↦ ?_⟩
  obtain ⟨n, hn, -, hlt⟩ := hg' _ hd _ ZFSet.omega_zero
  exact ⟨n, hn, _, (hF' d hd n hn).1, hlt, (hF' d hd n hn).2⟩

/-- Every countable sequence in this base has a pseudointersection in the base. -/
theorem pseudo (h : Base M D)
    (hI : I ∈ M) (hi : IsCountableIn M I) (hT : T ∈ M) (hTf : ZFSet.IsFunc I D T) :
    ∃ c ∈ D, ∀ ξ ∈ I, AlmostSubset c (apply T ξ) := by
  obtain ⟨e, heM, he⟩ := hi
  obtain ⟨g, hg, hg'⟩ := h.exists_bounds hI hT hTf heM he
  let Y := ZFSet.sep (fun m ↦ ∃ n ∈ ZFSet.omega, m ∈ apply g n ∧ Hit I e T n m) ZFSet.omega
  have hY : Y ∈ M := by unfold Y Hit; in_model [(mem_omegaFunsIn.mp hg).1]
  obtain ⟨c, hc, hcy⟩ := h.decides Y hY
  have hsub : c ⊆ Y := by
    refine hcy.resolve_right fun hn ↦ ?_
    obtain ⟨n, hn', m, hm, hlt, hhit⟩ := hg' _ hc
    exact hn m hm (ZFSet.mem_sep.mpr ⟨(h.infinite _ hc).1 hm, n, hn', hlt, hhit⟩)
  refine ⟨c, hc, fun ξ hξ ↦ ?_⟩
  have hξw := apply_mem_codomain he.1 hξ
  have hs : {n | n ∈ apply e ξ}.Finite := by
    obtain ⟨k, hk⟩ := mem_omega_iff.mp hξw
    rw [hk]
    exact finite_zfNat k
  obtain ⟨l, hl, hbound⟩ := exists_omega_bound_finite (hs.image (apply g)) (by
    rintro _ ⟨n, hn, rfl⟩
    exact apply_mem_codomain (mem_omegaFunsIn.mp hg).2 (isOrdinal_omega.isTransitive _ hξw hn))
  refine ⟨l, hl, fun m hm hlm ↦ ?_⟩
  obtain ⟨-, n, hn, hlt, hhit⟩ := ZFSet.mem_sep.mp (hsub hm)
  apply hhit ξ hξ
  refine ((isOrdinal_omega.mem hn).mem_or_subset (isOrdinal_omega.mem hξw)).resolve_left ?_
  intro hn'
  exact ZFSet.mem_asymm hlm ((isOrdinal_omega.mem hl).isTransitive
    _ (hbound _ (Set.mem_image_of_mem _ hn')) hlt)

end TopologyByExample.Forcing.Internal.Tr.Base
