/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Codes
public import TopologyByExample.Forcing.Definability.Choice

/-!
# A labelling of all possible conditions at each stage

Choose the enumerations in the ground model, before the iteration is
defined. Their domains and the finite sets they list will be absolute
in every intermediate extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d p : ZFSet.{u}}

private def Possible (V : Set ZFSet.{u}) [TransitiveModel V] (d p : ZFSet.{u}) : Prop :=
  (∃ s ∈ V, ∃ P ∈ V, p = ZFSet.pair s P ∧ IsFiniteIn V s ∧ IsFiniteIn V P ∧
    (∀ b ∈ s, ∃ x ∈ d, ∃ F ∈ V, b = ZFSet.pair x F ∧ F ⊆ d ∧ IsFiniteIn V F) ∧
    ∀ a ∈ P, ∃ n ∈ ZFSet.omega, ∃ x ∈ d, a = ZFSet.pair n x) ∨
  (IsFiniteIn V p ∧ ∀ m ∈ p, ∃ x ∈ d, ∃ y ∈ d, ∃ n ∈ ZFSet.omega, m = mark x y n)

private theorem possible_iff (hd : d ∈ V) (hp : p ∈ V) :
    Possible V d p ↔ p ∈ codes V d := by
  rw [codes, ZFSet.mem_union]
  constructor
  · rintro (⟨s, hs, P, hP, rfl, hf, hg, hu, hv⟩ | ⟨hf, h⟩)
    · refine .inl (ZFSet.pair_mem_prod.mpr ⟨(mem_finSubsetsIn (pieces_mem hd)).mpr
        ⟨hs, ?_, hf⟩, (mem_finSubsetsIn (tags_mem hd)).mpr ⟨hP, ?_, hg⟩⟩)
      · intro b hb
        obtain ⟨x, hx, F, hF, rfl, hsub, hfin⟩ := hu b hb
        exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_finSubsetsIn hd).mpr ⟨hF, hsub, hfin⟩⟩
      exact fun _ h ↦ ZFSet.mem_prod.mpr (hv _ h)
    refine .inr ((mem_finSubsetsIn (triples_mem hd)).mpr ⟨hp, ?_, hf⟩)
    intro m hm
    obtain ⟨x, hx, y, hy, n, hn, rfl⟩ := h _ hm
    exact mark_mem hx hy hn
  rintro (h | h)
  · obtain ⟨s, hs, P, hP, rfl⟩ := ZFSet.mem_prod.mp h
    obtain ⟨hsm, hu, hf⟩ := (mem_finSubsetsIn (pieces_mem hd)).mp hs
    obtain ⟨hPm, hv, hg⟩ := (mem_finSubsetsIn (tags_mem hd)).mp hP
    refine .inl ⟨s, hsm, P, hPm, rfl, hf, hg, ?_, fun _ h ↦ ZFSet.mem_prod.mp (hv h)⟩
    intro b hb
    obtain ⟨x, hx, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hu hb)
    obtain ⟨hFm, hsub, hfin⟩ := (mem_finSubsetsIn hd).mp hF
    exact ⟨x, hx, F, hFm, rfl, hsub, hfin⟩
  obtain ⟨-, hs, hf⟩ := (mem_finSubsetsIn (triples_mem hd)).mp h
  refine .inr ⟨hf, fun m hm ↦ ?_⟩
  obtain ⟨b, hb, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hs hm)
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hb
  exact ⟨x, hx, y, hy, n, hn, rfl⟩

/-- A table listing every potential condition for both orders at every stage. -/
theorem exists_labels (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ v ∈ V, ∀ d ∈ aleph2In V, Lists (aleph1In V) (codes V d) (apply v d) := by
  have h₁ := aleph1In_mem (M := V)
  have h₂ := aleph2In_mem (M := V)
  have hc := codes_mem h₂
  let P (d e : ZFSet.{u}) := apply e ∅ = ∅ ∧ ∀ p ∈ codes V (aleph2In V),
    Possible V d p → ∃ i ∈ aleph1In V, apply e i = p
  have hh : Definable2 V (Possible V) := by
    unfold Possible mark
    zfdef [definable1_isFiniteIn (M := V)]
  have hP : Definable2 V P := by unfold P; zfdef [hh]
  have h (d) (hd : d ∈ aleph2In V) :
      ∃ e ∈ funsIn V (aleph1In V) (codes V (aleph2In V)), P d e := by
    have hdV := trans h₂ hd
    obtain ⟨e, he, ⟨hf, hs⟩, he0⟩ := exists_surjection_apply_empty h₁
      (omega_subset_aleph1In ZFSet.omega_zero) (codes_mem hdV) (codes_zero hdV)
      (codes_small hdV (hasInjectionIn_of_mem_cardSuccIn h₁ hd))
    refine ⟨e, (mem_funsIn h₁ hc).mpr ⟨he, ?_, hf.2⟩, he0, fun p hp hpd ↦ ?_⟩
    · intro z hz
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr
        ⟨hx, codes_mono hdV h₂ (isOrdinal_aleph2In.isTransitive _ hd) hy⟩
    obtain ⟨x, hx, hxe⟩ := hs _ ((possible_iff hdV (trans hc hp)).mp hpd)
    exact ⟨x, hx, apply_eq_of_mem (isFunction_of_isFunc hf) hxe⟩
  obtain ⟨v, hv, -, hvp⟩ := exists_selector_of_definable h₂ (funsIn_mem h₁ hc) hP h
  refine ⟨v, hv, fun d hd ↦ ⟨(hvp d hd).1, fun p hp ↦ ?_⟩⟩
  have hdV := trans h₂ hd
  exact (hvp d hd).2 p (codes_mono hdV h₂ (isOrdinal_aleph2In.isTransitive _ hd) hp)
    ((possible_iff hdV (trans (codes_mem hdV) hp)).mpr hp)

end TopologyByExample.Forcing.DowCompacta
