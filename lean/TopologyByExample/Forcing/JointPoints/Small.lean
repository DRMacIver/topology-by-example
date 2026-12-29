/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Compact

/-!
# Sets separated from the omitted point

We separate sets of tuples from an omitted point by a single pair of far sets
of natural numbers. Such sets are closed under finite unions. One can preserve
a separation from all further terms by requiring them to avoid a small open
set on that coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I i T U W A B x y : ZFSet.{u}}

/-- A set of tuples separated from the omitted point at one coordinate. -/
def SmallAt (V : Set ZFSet.{u}) [TransitiveModel V] (i T : ZFSet.{u}) :=
  ∃ A ∈ realsIn V, ∃ a ∈ omitted i, Far (rel i) A a ∧ ∀ x ∈ T, Has i x A

theorem definable_smallAt : Definable2 V (SmallAt V) :=
  .bex' (.const realsIn_mem) (.bex' (defTerm_snd (defTerm_snd (.var 1))) (.and
    (.mem' (.pair (.var 1) (.var 0)) (defTerm_fst (.var 2)))
    (.ball' (.var 3) (definable_has.app (.var 3) (.var 0) (.var 2)))))

theorem SmallAt.mono (h : SmallAt V i T) (hs : U ⊆ T) : SmallAt V i U := by
  obtain ⟨A, hA, a, ha, hf, h⟩ := h
  exact ⟨A, hA, a, ha, hf, fun x hx ↦ h _ (hs hx)⟩

theorem exists_tuple (hI : I ∈ V) : ∃ x, x ∈ tuples V I := by
  have h0 := empty_mem V
  obtain ⟨x, hx, hxf, -⟩ := exists_selector_of_definable hI realsIn_mem
    (P := fun _ t ↦ t = ∅) (by zfdef) fun _ _ ↦
      ⟨∅, mem_reals.mpr ⟨h0, ZFSet.empty_subset _⟩, rfl⟩
  exact ⟨x, (mem_tuples hI).mpr ⟨hx, hxf⟩⟩

namespace System

variable (S : System V I)
include S

theorem small_singleton (hi : i ∈ I) (hx : x ∈ tuples V I) : SmallAt V i {x} := by
  obtain ⟨A, hA, hx, a, ha, hf⟩ := S.has_far_omitted hi hx
  exact ⟨A, hA, a, ha, hf, fun _ hy ↦ ZFSet.mem_singleton.mp hy ▸ hx⟩

theorem small_empty (hi : i ∈ I) : SmallAt V i ∅ := by
  obtain ⟨x, hx⟩ := exists_tuple S.mem
  exact (S.small_singleton hi hx).mono (ZFSet.empty_subset _)

theorem small_union (hi : i ∈ I) (ht : T ⊆ tuples V I) (hu : U ⊆ tuples V I)
    (hT : SmallAt V i T) (hU : SmallAt V i U) : SmallAt V i (T ∪ U) := by
  obtain ⟨A, hA, a, ha, hf, h⟩ := hT
  obtain ⟨B, hB, b, hb, hg, h'⟩ := hU
  have hab := (S.ultra_omitted hi).inter ha hb
  have ha' := S.sub_omitted i hi ha
  have hb' := S.sub_omitted i hi hb
  have hm := S.sub_omitted i hi hab
  have hR := S.far hi
  refine ⟨_, union_reals hA hB, _, hab, hR.union hA hB hm
    (hR.mono_right hA hm ha' (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hf)
    (hR.mono_right hB hm hb' (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hg), fun x hx ↦ ?_⟩
  rcases ZFSet.mem_union.mp hx with hx | hx
  · exact (S.ultra hi (ht hx)).up (h x hx) (union_reals hA hB)
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  · exact (S.ultra hi (hu hx)).up (h' x hx) (union_reals hA hB)
      fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

theorem small_open (hi : i ∈ I) (hx : x ∈ tuples V I) :
    ∃ U ∈ opens V I {i}, x ∈ U ∧ SmallAt V i U := by
  obtain ⟨A, hA, hxA, a, ha, hf⟩ := S.has_far_omitted hi hx
  obtain ⟨B, hB, hAB, hBa⟩ := (S.far hi).between hA (S.sub_omitted i hi ha) hf
  refine ⟨_, slice_open S.mem hi (ZFSet.mem_singleton.mpr rfl) (co_mem hB),
    mem_slice.mpr ⟨hx, A, hA, hxA, ?_⟩, _, co_mem hB, a, ha, hBa, fun y hy ↦ ?_⟩
  · rw [co_co (sub_omega hB)]
    exact (S.far hi).symm hA hB hAB
  · obtain ⟨hy, h⟩ := mem_slice.mp hy
    exact S.has_of_within hi hy (co_mem hB) h

theorem separate (hi : i ∈ I) (ht : SmallAt V i T) :
    ∃ U ∈ opens V I {i}, SmallAt V i U ∧ ∃ A ∈ realsIn V, ∃ B ∈ realsIn V,
      Far (rel i) A B ∧ (∀ x ∈ T, Has i x A) ∧ ∀ y ∈ tuples V I, y ∉ U → Has i y B := by
  obtain ⟨A, hA, a, ha, hf, h⟩ := ht
  have ha' := S.sub_omitted i hi ha
  have hR := S.far hi
  obtain ⟨B, hB, hAB, hBa⟩ := hR.between hA ha' hf
  obtain ⟨C, hC, hBC, hCa⟩ := hR.between (co_mem hB) ha' hBa
  refine ⟨_, slice_open S.mem hi (ZFSet.mem_singleton.mpr rfl) (co_mem hC),
    ⟨_, co_mem hC, a, ha, hCa, fun x hx ↦ ?_⟩, A, hA, B, hB, hAB, h, fun y hy hn ↦ ?_⟩
  · obtain ⟨hx, h⟩ := mem_slice.mp hx
    exact S.has_of_within hi hx (co_mem hC) h
  · refine ((S.ultra hi hy).ultra hB).resolve_right fun h ↦ hn
      (mem_slice.mpr ⟨hy, _, co_mem hB, h, ?_⟩)
    rw [co_co (sub_omega hC)]
    exact hR.symm (co_mem hB) hC hBC

/-- Finitely many small open sets leave at least one tuple. -/
theorem avoid_small (hF : T ∈ finSubsetsIn V (basis V I))
    (hs : ∀ U ∈ T, ∃ i ∈ I, SmallAt V i U) :
    ∃ x ∈ tuples V I, ∀ U ∈ T, x ∉ U := by
  let P (i t : ZFSet.{u}) := ∀ U ∈ T, SmallAt V i U →
    ∃ B ∈ realsIn V, (∀ x ∈ U, Has i x B) ∧ ¬ In (fam i) t B
  have hT := mem_of_mem_finSubsetsIn (basis_mem S.mem) hF
  have hP := realsIn_mem (V := V)
  have hd : Definable3 V fun i t B ↦ In (fam i) t B :=
    .mem' (.pair (.var 1) (.var 2)) (defTerm_fst (defTerm_snd (.var 0)))
  have hp : Definable2 V P := by zfdef [definable_smallAt, definable_has, hd]
  suffices key : ∀ i ∈ I, ∃ t ∈ realsIn V, P i t by
    obtain ⟨x, hx, hxf, he⟩ := exists_selector_of_definable S.mem hP hp key
    refine ⟨x, (mem_tuples S.mem).mpr ⟨hx, hxf⟩, fun U hu hx ↦ ?_⟩
    obtain ⟨i, hi, h⟩ := hs U hu
    obtain ⟨B, -, hB, hn⟩ := he i hi U hu h
    exact hn (hB x hx)
  intro i hi
  have hz := S.ultra_omitted hi
  suffices ∃ a ∈ omitted i, ∀ U ∈ T, SmallAt V i U →
      ∃ B ∈ realsIn V, (∀ x ∈ U, Has i x B) ∧ Far (rel i) B a by
    obtain ⟨a, ha, h⟩ := this
    obtain ⟨n, hn⟩ := hz.nonempty ha
    have ha' := S.sub_omitted i hi ha
    obtain ⟨t, ht, he⟩ := (S.omits i hi).compact.1 n (sub_omega ha' hn)
    refine ⟨t, ht, fun U hu hs ↦ ?_⟩
    obtain ⟨B, hb, hB, hf⟩ := h U hu hs
    exact ⟨B, hb, hB, he a ha' B hb ((S.far hi).symm hb ha' hf) hn⟩
  refine fin_induction (basis_mem S.mem) hF
    (P := fun T ↦ ∃ a ∈ omitted i, ∀ U ∈ T, SmallAt V i U →
      ∃ B ∈ realsIn V, (∀ x ∈ U, Has i x B) ∧ Far (rel i) B a) ?_ ?_
  · obtain ⟨_, _, a, ha, -⟩ := S.small_empty hi
    exact ⟨a, ha, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  intro U _ T _ ih
  obtain ⟨a, ha, h⟩ := ih
  by_cases hu : SmallAt V i U
  · obtain ⟨B, hb, b, hb', hf, hB⟩ := hu
    have hab := hz.inter ha hb'
    have hab' := S.sub_omitted i hi hab
    refine ⟨_, hab, fun W hw hs ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hw with rfl | hw
    · exact ⟨B, hb, hB, (S.far hi).mono_right hb hab' (S.sub_omitted i hi hb')
        (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hf⟩
    · obtain ⟨C, hc, hC, hf⟩ := h W hw hs
      exact ⟨C, hc, hC, (S.far hi).mono_right hc hab' (S.sub_omitted i hi ha)
        (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hf⟩
  · refine ⟨a, ha, fun W hw hs ↦ ?_⟩
    exact h W ((ZFSet.mem_insert_iff.mp hw).resolve_left fun e ↦ hu (e ▸ hs)) hs

end System

end TopologyByExample.Forcing.CompactPoints.Joint
