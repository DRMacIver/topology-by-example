/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Fans
public import TopologyByExample.Theorems.AlphaDichotomy.Partition
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CountableCompactSubsets
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Pseudocharacter of α₂ points under the Proper Forcing Axiom

The partition theorem for hereditary families applies to converging sets
at an α₂ point. When sequences detect closure, this gives an exact test
for separation from a specified subset by a Gδ set. With unique sequential
limits the obstruction is a closed one-point compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Alpha

open SetTheory

universe u

variable {X : Type u} [TopologicalSpace X] {x : X}

/-- At an α₂ point at which sequences from subsets of Y detect closure,
failure of Gδ separation from Y is witnessed by an uncountable converging
subset, provided each point of Y can be avoided separately. -/
theorem Selects.local_pfa_dichotomy (h : Selects .two x) (hp : PFAFor.{u})
    {Y : Set X} (hs : ∀ y ∈ Y, ¬ y ⤳ x) (hf : ∀ A ⊆ Y, x ∈ closure A → x ∈ seqClosure A) :
    (¬∃ G : Set X, IsGδ G ∧ x ∈ G ∧ Disjoint G Y) ↔
      ∃ D ⊆ Y, ¬ D.Countable ∧ Converges x D := by
  constructor
  · intro hn
    let I := {A : Set X | A ⊆ Y ∧ A.Countable ∧ Converges x A}
    have hi (A B : Set X) (hab : A ⊆ B) (hb : B ∈ I) : A ∈ I :=
      ⟨hab.trans hb.1, hb.2.1.mono hab, fun U hu ↦
        (hb.2.2 U hu).subset (sdiff_subset_sdiff_left hab)⟩
    have hj : AlphaDichotomy.AlphaTwo I := by
      intro s ha
      obtain ⟨D, hd, hc, _, ht, hm⟩ := h s
        (fun n ↦ ⟨(ha n).1.2.1, (ha n).2, (ha n).1.2.2⟩) (by simp)
      exact ⟨D, ⟨hd.trans (iUnion_subset fun n ↦ (ha n).1.1), hc, ht⟩, hm⟩
    rcases AlphaDichotomy.partition hp I hi hj with ⟨B, hb, he⟩ | ⟨C, hc, he⟩
    · have ht (U : Set X) (hu : ∀ A ∈ I, (A \ U).Finite) : (B \ U).Finite :=
        he Uᶜ hu
      have hy : (B \ Y).Finite := ht Y fun _ ha ↦
        finite_empty.subset fun _ hz ↦ (hz.2 (ha.1 hz.1)).elim
      refine ⟨B ∩ Y, inter_subset_right, ?_, fun U hu ↦
        (ht U fun _ ha ↦ ha.2.2 U hu).subset (sdiff_subset_sdiff_left inter_subset_left)⟩
      intro hc
      exact hb ((hc.union hy.countable).mono fun y hm ↦ by
        by_cases h' : y ∈ Y
        · exact .inl ⟨hm, h'⟩
        exact .inr ⟨hm, h'⟩)
    exact (hn ((disjoint_gdelta_iff_orthogonal_cover hs hf).mpr
      ⟨C, by rw [hc]; exact subset_univ _, fun n A ha hc' ht ↦ he n A ⟨ha, hc', ht⟩⟩)).elim
  rintro ⟨D, hd, hc, ht⟩ ⟨G, hg, hx, hy⟩
  have hm := ht.countable_sdiff_of_isGδ hg hx
  rw [sdiff_eq_left.mpr (hy.symm.mono_left hd)] at hm
  exact hc hm

variable [FrechetUrysohnSpace X]

/-- At a Fréchet–Urysohn α₂ point of a T₁ space, uncountable converging
sets are the exact obstruction to countable pseudocharacter under PFA. -/
theorem Selects.not_isGδ_iff_convergent [T1Space X] (h : Selects .two x)
    (hp : PFAFor.{u}) :
    ¬IsGδ ({x} : Set X) ↔ ∃ D : Set X, x ∉ D ∧ ¬ D.Countable ∧ Converges x D := by
  have he := h.local_pfa_dichotomy hp (Y := {x}ᶜ)
    (fun _ hy ht ↦ hy (specializes_iff_eq.mp ht))
    (fun _ _ hx ↦ mem_closure_iff_seq_limit.mp hx)
  constructor
  · intro hn
    obtain ⟨D, hd, hc, ht⟩ := he.mp (by
      rintro ⟨G, hg, hx, hy⟩
      exact hn ((Subset.antisymm (singleton_subset_iff.mpr hx)
        (disjoint_compl_right_iff_subset.mp hy)) ▸ hg))
    exact ⟨D, fun hx ↦ hd hx rfl, hc, ht⟩
  rintro ⟨D, hd, hc, ht⟩ hg
  have hm := ht.countable_sdiff_of_isGδ hg rfl
  rw [sdiff_eq_left.mpr (disjoint_singleton_right.mpr hd)] at hm
  exact hc hm

/-- With unique sequential limits the obstruction can be required to be
a closed one-point compactification of an uncountable discrete space. -/
theorem Selects.not_isGδ_iff_closed_onePoint [UniqueSequentialLimitsSpace X]
    (h : Selects .two x) (hp : PFAFor.{u}) :
    ¬IsGδ ({x} : Set X) ↔ ∃ D : Set X, x ∉ D ∧ ¬ D.Countable ∧
      ∀ F ⊆ insert x D, IsClosed F ↔ F.Finite ∨ x ∈ F := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  rw [h.not_isGδ_iff_convergent hp]
  constructor
  · rintro ⟨D, hd, hc, ht⟩
    exact ⟨D, hd, hc, fun _ hf ↦ ht.closed_subsets hf⟩
  rintro ⟨D, hd, hc, hf⟩
  refine ⟨D, hd, hc, fun U hu ↦ ?_⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have he : IsClosed (insert x D) := (hf _ Subset.rfl).mpr (.inr (mem_insert _ _))
  have hm := (hf _ inter_subset_left).mp (he.inter ho.isClosed_compl)
  exact (hm.resolve_right fun hn ↦ hn.2 hx).subset fun _ hz ↦
    ⟨mem_insert_of_mem _ hz.1, fun hy ↦ hz.2 (hv hy)⟩

/-- Under PFA countable spread rules out the obstruction for
Fréchet–Urysohn α₂ spaces with unique sequential limits. -/
theorem gdeltaPoints_of_pfa_countableSpread [UniqueSequentialLimitsSpace X] [CountableSpread X]
    [h : Space .two X] (hp : PFAFor.{u}) (x : X) : IsGδ ({x} : Set X) := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  by_contra hn
  obtain ⟨D, hd, hc, ht⟩ := (Selects.not_isGδ_iff_convergent (h.out x) hp).mp hn
  have hm := ht.discrete_sdiff
  rw [sdiff_eq_left.mpr (disjoint_singleton_right.mpr hd)] at hm
  exact hc (CountableSpread.out D hm)

/-- Countability of compact sets suffices even when limits are not unique. -/
theorem gdeltaPoints_of_pfa_countableCompacta [T1Space X] [h : Space .two X]
    (hp : PFAFor.{u}) (hk : CompactSetsCountable X) (x : X) : IsGδ ({x} : Set X) := by
  by_contra hn
  obtain ⟨D, _, hc, ht⟩ := (Selects.not_isGδ_iff_convergent (h.out x) hp).mp hn
  exact hc ((hk _ ht.isCompact_insert).mono (subset_insert _ _))

end TopologyByExample.Alpha
