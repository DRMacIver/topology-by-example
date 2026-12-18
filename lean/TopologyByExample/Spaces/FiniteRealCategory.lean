/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteRealPower
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle028
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Data.Set.Card

/-!
# Category and separation of finitely supported real families

Bounding both the support size and all absolute values by a natural number gives a compact
set. In an infinite power one can exceed any such bound by changing just one fresh coordinate,
so these compact sets are nowhere dense. In an uncountable power split off a real factor.
The zero vector in the remaining factor fails to be a Gδ point, as each neighbourhood
contains all but finitely many unit vectors. Katětov's theorem rules out complete normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.FiniteRealPower

variable {ι : Type}

private def small (n : ℕ) : Set (ι → ℝ) :=
  {x | ∀ S : Set ι, S.Finite → S ⊆ support x → S.ncard ≤ n}

private theorem small_closed (n : ℕ) : IsClosed (small n : Set (ι → ℝ)) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  change ¬∀ S : Set ι, S.Finite → S ⊆ support x → S.ncard ≤ n at hx
  push Not at hx
  obtain ⟨S, hS, hs, hn⟩ := hx
  refine ⟨⋂ i ∈ S, {y : ι → ℝ | y i ≠ 0}, ?_,
    hS.isOpen_biInter fun i _ ↦ isOpen_ne_fun (continuous_apply i) continuous_const,
    mem_iInter₂.mpr fun i hi ↦ hs hi⟩
  exact fun y hy h ↦ hn.not_ge (h S hS fun i hi ↦ mem_iInter₂.mp hy i hi)

private def piece (n : ℕ) : Set (FiniteRealPower ι) :=
  Subtype.val ⁻¹' (pi univ (fun _ ↦ Icc (-(n : ℝ)) n) ∩ small n)

private theorem compact_piece (n : ℕ) : IsCompact (piece n : Set (FiniteRealPower ι)) := by
  refine IsInducing.subtypeVal.isCompact_preimage'
    ((isCompact_univ_pi fun _ ↦ isCompact_Icc).inter_right (small_closed n)) ?_
  rintro x ⟨_, hx⟩
  refine ⟨⟨x, ?_⟩, rfl⟩
  by_contra h
  obtain ⟨S, hs, hf, hn⟩ := Set.Infinite.exists_subset_ncard_eq
    (show (support x).Infinite from h) (n + 1)
  exact Nat.not_succ_le_self n (by simpa only [hn] using hx S hf hs)

private theorem cover : (⋃ n, piece n : Set (FiniteRealPower ι)) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  have hf : (support x.val).Finite := x.property
  obtain ⟨b, hb⟩ := (hf.image fun i ↦ |x.val i|).bddAbove
  obtain ⟨m, hm⟩ := exists_nat_gt b
  let n := max m (support x.val).ncard
  refine mem_iUnion.mpr ⟨n, ?_, fun S _ hs ↦
    (ncard_le_ncard hs hf).trans (le_max_right _ _)⟩
  intro i _
  apply abs_le.mp
  by_cases hi : x.val i = 0
  · simp [hi]
  exact (hb (mem_image_of_mem _ hi)).trans (hm.le.trans (Nat.cast_le.mpr (le_max_left _ _)))

/-- Simultaneously bounding the support size and coordinate values gives a compact cover. -/
theorem sigmaCompactSpace : SigmaCompactSpace (FiniteRealPower ι) :=
  ⟨piece, compact_piece, cover⟩

open scoped Classical in
private noncomputable def changeAt (x : FiniteRealPower ι) (r : ℝ) (i : ι) : FiniteRealPower ι :=
  ⟨update x.val i r, by
    have hf : (support x.val).Finite := x.property
    refine (hf.insert i).subset fun j hj ↦ ?_
    by_cases h : j = i
    · exact Or.inl h
    exact Or.inr (by simpa [mem_support, h] using hj)⟩

private theorem tendsto_change (x : FiniteRealPower ι) (r : ℝ) :
    Tendsto (changeAt x r) cofinite (𝓝 x) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro j
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [eventually_cofinite_ne j] with i hi
  simp [changeAt, hi.symm]

/-- Every compact piece has empty interior when there are infinitely many coordinates. -/
theorem meagre [Infinite ι] : IsMeagre (univ : Set (FiniteRealPower ι)) := by
  rw [← cover]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  rw [IsNowhereDense, (compact_piece n).isClosed.closure_eq]
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  obtain ⟨i, hi⟩ := ((tendsto_change x (n + 1)).eventually
    (mem_interior_iff_mem_nhds.mp hx)).exists
  have h := (hi.1 i (mem_univ i)).2
  norm_num [changeAt] at h

private theorem continuous_change (i : ι) :
    Continuous fun p : FiniteRealPower ι × ℝ ↦ changeAt p.1 p.2 i := by
  apply Continuous.subtype_mk
  refine continuous_pi fun j ↦ ?_
  by_cases h : j = i
  · simpa [h] using (continuous_snd : Continuous (Prod.snd : FiniteRealPower ι × ℝ → ℝ))
  · classical
    simp only [update_of_ne h]
    exact (continuous_apply j).comp (continuous_subtypeVal.comp continuous_fst)

private def slice (a : ι) : Set (FiniteRealPower ι) := {x | x.val a = 0}

private theorem not_perfect_slice [Uncountable ι] (a : ι) :
    ¬PerfectlyNormalSpace (slice a) := by
  classical
  intro _
  let z : FiniteRealPower ι := ⟨fun _ ↦ 0, by change (support _).Finite; simp [support]⟩
  let p : slice a := ⟨z, rfl⟩
  let g : FiniteRealPower ι → slice a := fun x ↦
    ⟨changeAt x 0 a, by simp [slice, changeAt]⟩
  have hg : Continuous g :=
    ((continuous_change a).comp (continuous_id.prodMk continuous_const)).subtype_mk _
  have he : g z = p := by
    apply Subtype.ext
    apply Subtype.ext
    funext j
    by_cases h : j = a <;> simp [g, p, changeAt, z, h]
  have ht : Tendsto (g ∘ changeAt z 1) cofinite (𝓝 p) :=
    he ▸ (hg.tendsto z).comp (tendsto_change z 1)
  obtain ⟨U, ho, hu⟩ := (isClosed_singleton (x := p)).isGδ.eq_iInter_nat
  have hf (n : ℕ) : {i | g (changeAt z 1 i) ∉ U n}.Finite :=
    ht ((ho n).mem_nhds (mem_iInter.mp (hu ▸ mem_singleton _) n))
  have hc := (countable_iUnion fun n ↦ (hf n).countable).insert a
  obtain ⟨i, hi⟩ := nonempty_compl.mpr (fun h ↦ not_countable_univ (α := ι) (h ▸ hc))
  have hia : i ≠ a := fun h ↦ hi (Or.inl h)
  have hh : g (changeAt z 1 i) ∈ ({p} : Set (slice a)) := by
    rw [hu]
    exact mem_iInter.mpr fun n ↦ by_contra fun hn ↦ hi (Or.inr (mem_iUnion.mpr ⟨n, hn⟩))
  have h := congrArg (fun x : slice a ↦ x.val.val i) (show g (changeAt z 1 i) = p from hh)
  simp [g, p, changeAt, z, hia] at h

/-- Splitting off a coordinate gives a real factor and a non-perfectly normal factor. -/
theorem not_completelyNormalSpace [Uncountable ι] :
    ¬CompletelyNormalSpace (FiniteRealPower ι) := by
  intro _
  let a : ι := Classical.arbitrary ι
  let f : slice a × ℝ → FiniteRealPower ι := fun p ↦ changeAt p.1.val p.2 a
  let g : FiniteRealPower ι → slice a × ℝ := fun x ↦
    (⟨changeAt x 0 a, by simp [slice, changeAt]⟩, x.val a)
  have hf : Continuous f :=
    (continuous_change a).comp ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  have hg : Continuous g :=
    (((continuous_change a).comp (continuous_id.prodMk continuous_const)).subtype_mk _).prodMk
      ((continuous_apply a).comp continuous_subtypeVal)
  have he : g ∘ f = id := by
    funext p
    apply Prod.ext
    · apply Subtype.ext
      apply Subtype.ext
      funext j
      have h₀ : p.1.val.val a = 0 := p.1.property
      by_cases h : j = a <;> simp [g, f, changeAt, h, h₀]
    · simp [g, f, changeAt]
  have hi := IsInducing.of_comp hf hg (show IsInducing (g ∘ f) by rw [he]; exact IsInducing.id)
  exact not_completelyNormalSpace_prod_of_firstCountable (Y := ℝ)
    (not_perfect_slice a) (fun _ ↦ not_isOpen_singleton (0 : ℝ) (isOpen_discrete _))
    hi.completelyNormalSpace

end TopologyByExample.FiniteRealPower
