/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Recovering families from small sets of conditions

An indexed family of subsets can be encoded as a single relation. If a nice
name for the relation only uses conditions from an initial stage, the family
itself belongs to the corresponding intermediate extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing

universe u

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Recover a family in a transitive model from a relation encoding its sections.
The enumeration and the family need only be available in the ambient universe. -/
theorem family_mem_of_sections {I B E F : ZFSet.{u}} (hI : I ∈ N) (hB : B ∈ N) (hE : E ∈ N)
    (hF : ∀ f, f ∈ F ↔ f ⊆ B ∧ ∃ i ∈ I, ∀ x ∈ B, x ∈ f ↔ ZFSet.pair i x ∈ E) :
    F ∈ N := by
  have hsec (f i : ZFSet.{u}) (hi : i ∈ I) (hs : f ⊆ B)
      (hf : ∀ x ∈ B, x ∈ f ↔ ZFSet.pair i x ∈ E) : f ∈ N := by
    have he : f = ZFSet.sep (fun x ↦ ZFSet.pair i x ∈ E) B := by
      ext x
      rw [ZFSet.mem_sep]
      exact ⟨fun hx ↦ ⟨hs hx, (hf _ (hs hx)).mp hx⟩, fun hx ↦ (hf _ hx.1).mpr hx.2⟩
    rw [he]
    have hiN := TransitiveModel.trans hI hi
    refine TransitiveModel.sep_mem_of_definable ?_ hB
    apply ((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := N) [i, E] ?_).of_iff
    · intro ρ _
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl) <;> assumption
  have he : F = ZFSet.sep (fun f ↦ ∃ i ∈ I, ∀ x ∈ B, x ∈ f ↔ ZFSet.pair i x ∈ E)
      (TransitiveModel.powersetIn N B) := by
    ext f
    rw [hF, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hB]
    exact ⟨fun ⟨hs, i, hi, hf⟩ ↦ ⟨⟨hsec f i hi hs hf, hs⟩, i, hi, hf⟩,
      fun h ↦ ⟨h.1.2, h.2⟩⟩
  rw [he]
  have hr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ i ∈ ρ 1, ∀ x ∈ ρ 2, x ∈ ρ 0 ↔ ZFSet.pair i x ∈ ρ 3) :=
    PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.mem 0 2).iff (PureDelta0.pair_mem 1 0 5)))
  refine TransitiveModel.sep_mem_of_definable ?_ (TransitiveModel.powersetIn_mem hB)
  apply (hr.toDefinable1 (M := N) [I, B, E] ?_).of_iff
  · intro ρ _
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  rintro _ (rfl | rfl | rfl) <;> assumption

/-- A nice name can be evaluated from any restriction of the generic
filter containing all its supporting conditions. -/
theorem mem_of_nice_support {a b X F H : ZFSet.{u}} {G : Set ZFSet.{u}}
    (ha : a ∈ N) (hF : F ∈ N) (hf : ZFSet.IsFunc a b F) (hH : H ∈ N)
    (hs : X ⊆ a) (hx : ∀ x ∈ a, x ∈ X ↔ ∃ p ∈ apply F x, p ∈ G)
    (he : ∀ p ∈ ZFSet.sUnion (ran F), p ∈ G ↔ p ∈ H) : X ∈ N := by
  have eq : X = ZFSet.sep (fun x ↦ ∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ q ∈ A, q ∈ H) a := by
    ext x
    rw [ZFSet.mem_sep]
    constructor
    · intro h
      obtain ⟨p, hp, hg⟩ := (hx x (hs h)).mp h
      have hxF := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hs h)
      have hr := mem_ran.mpr ⟨x, hxF⟩
      exact ⟨hs h, _, hr, hxF, p, hp, (he p (ZFSet.mem_sUnion.mpr ⟨_, hr, hp⟩)).mp hg⟩
    rintro ⟨hm, A, hr, hA, p, hp, hph⟩
    exact (hx x hm).mpr ⟨p, (apply_eq_of_mem (isFunction_of_isFunc hf) hA).symm ▸ hp,
      (he p (ZFSet.mem_sUnion.mpr ⟨_, hr, hp⟩)).mpr hph⟩
  rw [eq]
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ A ∈ ran (ρ 1), ZFSet.pair (ρ 0) A ∈ ρ 1 ∧ ∃ q ∈ A, q ∈ ρ 2) :=
    PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
  refine TransitiveModel.sep_mem_of_definable ?_ ha
  apply (hRaw.toDefinable1 (M := N) [F, H] ?_).of_iff
  · intro ρ _
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  rintro _ (rfl | rfl) <;> assumption

end TopologyByExample.Forcing
