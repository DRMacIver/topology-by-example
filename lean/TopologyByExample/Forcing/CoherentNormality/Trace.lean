/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Families of sets which are almost contained in one set

Let `T` be an uncountable family of sets, each of which has only finitely many members outside a
fixed set `B`. By the Δ-system lemma, `T` has an uncountable subfamily whose members agree outside
`B`: there is a set `r` such that for each countable set `C` all but countably many members of the
subfamily have the trace `r` on the part of `C` outside `B`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel SouslinPair

variable {K : Set ZFSet.{u}} [TransitiveModel K] {T B : ZFSet.{u}}

/-- The set `f` consists of `t` and the members of `t` outside `B`. -/
private def Marked (B t f : ZFSet.{u}) : Prop :=
  t ∈ f ∧ (∀ z ∈ f, z = t ∨ z ∈ t ∧ z ∉ B) ∧ ∀ z ∈ t, z ∉ B → z ∈ f

private theorem Marked.eq_left {t t' f : ZFSet.{u}} (h : Marked B t f) (h' : Marked B t' f) :
    t = t' := by
  rcases h.2.1 _ h'.1 with he | ⟨h₁, -⟩
  · exact he.symm
  rcases h'.2.1 _ h.1 with he | ⟨h₂, -⟩
  · exact he
  exact (ZFSet.mem_asymm h₁ h₂).elim

private theorem Marked.eq_right {t f f' : ZFSet.{u}} (h : Marked B t f) (h' : Marked B t f') :
    f = f' := by
  have key {f f'} (h : Marked B t f) (h' : Marked B t f') : f ⊆ f' := fun z hz ↦ by
    rcases h.2.1 z hz with rfl | ⟨hz, hzB⟩
    · exact h'.1
    · exact h'.2.2 z hz hzB
  exact ZFSet.ext fun z ↦ ⟨fun hz ↦ key h h' hz, fun hz ↦ key h' h hz⟩

private theorem marked_def (hB : B ∈ K) : Definable2 K (Marked B) := by
  unfold Marked
  zfdef

/-- An uncountable family of sets with finitely many members outside `B` has an uncountable
subfamily such that, for each countable set, all but countably many members agree on the part
outside `B`. -/
theorem exists_common_trace (hT : T ∈ K) (hu : ¬ IsCountableIn K T) (hB : B ∈ K)
    (hf : ∀ t ∈ T, Set.Finite {z | z ∈ t ∧ z ∉ B}) :
    ∃ T₁ ∈ K, T₁ ⊆ T ∧ ¬ IsCountableIn K T₁ ∧ ∃ r ∈ K, ∀ C ∈ K, IsCountableIn K C →
      IsCountableIn K (ZFSet.sep (fun t ↦ ∃ z ∈ C, ¬ ((z ∈ t ∧ z ∉ B) ↔ z ∈ r)) T₁) := by
  have hm := marked_def (K := K) hB
  let V := ZFSet.sUnion T ∪ T
  have hV : V ∈ K := union_mem (sUnion_mem hT) hT
  let F := ZFSet.sep (fun f ↦ ∃ t ∈ T, Marked B t f) (b3FinSubsetsIn K V)
  have hF : F ∈ K := sep_mem_of_definable (by zfdef [hm]) (b3FinSubsetsIn_mem hV)
  have hFt (t) (ht : t ∈ T) : ∃ f ∈ F, Marked B t f := by
    have hfin : Set.Finite (insert t {z | z ∈ t ∧ z ∉ B}) := (hf t ht).insert t
    obtain ⟨f, hfK, hff, hfm⟩ := CohenSymmetry.realise_finite (M := K) hfin (by
      rintro z (rfl | ⟨hz, -⟩)
      exacts [trans hT ht, trans (trans hT ht) hz])
    have hmk : Marked B t f :=
      ⟨(hfm _).mpr (.inl rfl), fun z hz ↦ (hfm z).mp hz,
        fun z hz hzB ↦ (hfm z).mpr (.inr ⟨hz, hzB⟩)⟩
    refine ⟨f, ZFSet.mem_sep.mpr ⟨(mem_b3FinSubsetsIn hV).mpr ⟨hfK, fun z hz ↦ ?_, hff⟩, t, ht,
      hmk⟩, hmk⟩
    rcases hmk.2.1 z hz with rfl | ⟨hz, -⟩
    · exact ZFSet.mem_union.mpr (.inr ht)
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sUnion.mpr ⟨t, ht, hz⟩))
  have hFu : ¬ IsCountableIn K F := fun h ↦ hu (countable_of_relation hT hF h hm hFt
    fun t _ t' _ f _ h h' ↦ h.eq_left h')
  obtain ⟨D, hD, hDF, hDu, r, hr, hDr⟩ := delta_system_lemma hF hFu fun f hf ↦
    ((mem_b3FinSubsetsIn hV).mp (ZFSet.mem_sep.mp hf).1).2.2
  let T₁ := ZFSet.sep (fun t ↦ ∃ f ∈ D, Marked B t f) T
  have hT₁ : T₁ ∈ K := sep_mem_of_definable (by zfdef [hm]) hT
  have hm' : Definable2 K (fun f t ↦ Marked B t f) := by zfdef [hm]
  refine ⟨T₁, hT₁, ZFSet.sep_subset, fun h ↦ hDu (countable_of_relation hD hT₁ h hm' (fun f hf ↦ ?_)
    fun f _ f' _ t _ h h' ↦ h.eq_right h'), r, hr, fun C hC hCc ↦ ?_⟩
  · obtain ⟨-, t, ht, h⟩ := ZFSet.mem_sep.mp (hDF hf)
    exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, f, hf, h⟩, h⟩
  -- the root is contained in each member of the system
  have hrf (f) (hf : f ∈ D) : r ⊆ f := by
    by_contra hn
    refine hDu (isCountableIn_of_isFiniteIn hD (CohenSymmetry.finite_in hD
      ((Set.finite_singleton f).subset fun f' hf' ↦ ?_)))
    by_contra hne
    exact hn (hDr f hf f' hf' (Ne.symm hne) ▸ fun z hz ↦ (ZFSet.mem_inter.mp hz).1)
  let C' := ZFSet.sep (fun t ↦ ∃ z ∈ C, z ∉ r ∧ z ∈ t ∧ z ∉ B) T₁
  have hC' : C' ∈ K := sep_mem_of_definable (by zfdef) hT₁
  have hCc' : IsCountableIn K C' := by
    refine countable_of_relation hC' hC hCc (R := fun t z ↦ z ∉ r ∧ z ∈ t ∧ z ∉ B) (by zfdef)
      (fun t ht ↦ (ZFSet.mem_sep.mp ht).2) fun t ht t' ht' z _ hz hz' ↦ ?_
    obtain ⟨-, f, hf, h⟩ := ZFSet.mem_sep.mp (ZFSet.mem_sep.mp ht).1
    obtain ⟨-, f', hf', h'⟩ := ZFSet.mem_sep.mp (ZFSet.mem_sep.mp ht').1
    by_cases he : f = f'
    · exact h.eq_left (he ▸ h')
    exact (hz.1 (hDr f hf f' hf' he ▸ ZFSet.mem_inter.mpr
      ⟨h.2.2 z hz.2.1 hz.2.2, h'.2.2 z hz'.2.1 hz'.2.2⟩)).elim
  refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hT₁) (union_mem hC hC')
    (fun t ht ↦ ?_) (isCountableIn_union hC hC' hCc hCc')
  obtain ⟨ht, z, hz, h⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨-, f, hf, hmk⟩ := ZFSet.mem_sep.mp ht
  by_cases hzr : z ∈ r
  · rcases hmk.2.1 z (hrf f hf hzr) with rfl | hz'
    · exact ZFSet.mem_union.mpr (.inl hz)
    · exact (h (iff_of_true hz' hzr)).elim
  · refine ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨ht, z, hz, hzr, ?_⟩))
    by_contra hz'
    exact h (iff_of_false hz' hzr)

end TopologyByExample.Forcing.CoherentNormality
