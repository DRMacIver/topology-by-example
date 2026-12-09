/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.RealPowerWords

/-!
# Čech-complete summands of a power of the real line

A point in a Čech-complete space has a countable family of neighborhoods such that each
continuous real function is bounded above on one of them. Use a decreasing family of compact
neighborhoods in the Stone–Čech compactification whose intersection stays in the original
space. In the product of two Čech-complete subspaces of the real power, pairs of these
neighborhoods bound each coordinate of addition. The diagonal argument rules out surjectivity.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section
open Set Filter Function Topology TopologicalSpace Cardinal
open scoped Cardinal
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Solutions.RealPowerCech

/-- Near a point of a Čech-complete space, countably many neighborhoods suffice to
bound all continuous real functions, with the neighborhood depending on the function. -/
theorem cech_bounds {X : Type} [TopologicalSpace X] (h : IsCechComplete X) (x : X) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝓝 x) ∧
      ∀ (f : X → ℝ), Continuous f → ∃ n b, ∀ y ∈ U n, f y < b := by
  classical
  obtain ⟨inst, hG⟩ := h
  let e : X → StoneCech X := stoneCechUnit
  obtain ⟨O, hO, heO⟩ := hG.eq_iInter_nat
  have hx (n : ℕ) : e x ∈ O n := by
    exact mem_iInter.mp (heO ▸ (mem_range_self x : e x ∈ range e)) n
  choose C hC hCc hCO using fun n => exists_mem_nhds_isClosed_subset ((hO n).mem_nhds (hx n))
  let F (n : ℕ) := ⋂ i ∈ Finset.range (n + 1), C i
  have fc (n : ℕ) : IsClosed (F n) := isClosed_biInter (fun i _ => hCc i)
  have fn (n : ℕ) : F n ∈ 𝓝 (e x) := (biInter_finset_mem _).mpr (fun i _ => hC i)
  have fd (n : ℕ) : F (n + 1) ⊆ F n := by
    intro y hy
    exact mem_iInter₂.mpr fun i hi => mem_iInter₂.mp hy i (Finset.mem_range.mpr (by
      have := Finset.mem_range.mp hi
      omega))
  let K := ⋂ n, F n
  have kr : K ⊆ range e := by
    intro y hy
    rw [show range e = ⋂ n, O n from heO]
    exact mem_iInter.mpr fun n => hCO n (mem_iInter₂.mp (mem_iInter.mp hy n) n (by simp))
  have kc : IsCompact (e ⁻¹' K) := isEmbedding_stoneCechUnit.isInducing.isCompact_preimage'
    (isClosed_iInter fc).isCompact kr
  refine ⟨fun n => e ⁻¹' F n, fun n => continuous_stoneCechUnit.continuousAt (fn n), ?_⟩
  intro f hf
  obtain ⟨b, hb⟩ := kc.bddAbove_image hf.continuousOn
  let U := {y | f y < b + 1}
  have ho : IsOpen U := isOpen_lt hf continuous_const
  obtain ⟨V, hv, hev⟩ := isEmbedding_stoneCechUnit.isInducing.isOpen_iff.mp ho
  have kv : K ⊆ V := by
    intro y hy
    obtain ⟨z, rfl⟩ := kr hy
    change z ∈ e ⁻¹' V
    rw [show e ⁻¹' V = U from hev]
    exact lt_of_le_of_lt (hb (mem_image_of_mem _ hy)) (lt_add_one _)
  have hn : ∃ n, F n ⊆ V := by
    by_contra! hall
    let T (n : ℕ) := F n ∩ Vᶜ
    have tc (n : ℕ) : IsClosed (T n) := (fc n).inter hv.isClosed_compl
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed T
      (fun n z hz => ⟨fd n hz.1, hz.2⟩) (by
        intro n
        obtain ⟨z, hf, hv⟩ := not_subset.mp (hall n)
        exact ⟨z, hf, hv⟩) (tc 0).isCompact tc
    exact (mem_iInter.mp hy 0).2 (kv (mem_iInter.mpr (fun n => (mem_iInter.mp hy n).1)))
  obtain ⟨n, hn⟩ := hn
  exact ⟨n, b + 1, fun y hy => (show y ∈ U from hev ▸ (hn hy : y ∈ e ⁻¹' V))⟩

open RealPowerWords RealPowerDiagonal

/-- A sum of two Čech-complete subspaces cannot exhaust the product of ℵ₁ real lines. -/
theorem noCechCompleteSum : ¬ At466RealPowerOmegaOneCechCompleteSelfGrasp := by
  classical
  intro h
  let I := (ℵ₁ : Cardinal.{0}).out
  have hI : #I = ℵ₁ := mk_out _
  obtain ⟨A, B, hA, hB, hsum⟩ := h I hI
  obtain ⟨C, hC, hcard⟩ := (smallBasis_subspace hI A).prod (smallBasis_subspace hI B)
  let f (z : A × B) := z.1.val + z.2.val
  have hloc (x : A × B) : ∃ W ∈ C, x ∈ W ∧ ℵ₁ ≤ #(boundedCoords f W) := by
    obtain ⟨U, hU, hu⟩ := cech_bounds hA x.1
    obtain ⟨V, hV, hv⟩ := cech_bounds hB x.2
    let pair := Nat.pairEquiv
    let N (n : ℕ) := U (pair.symm n).1 ×ˢ V (pair.symm n).2
    choose W hw hxw hsub using fun n => hC.mem_nhds_iff.mp
      (prod_mem_nhds (hU (pair.symm n).1) (hV (pair.symm n).2) : N n ∈ 𝓝 x)
    have hh (i : I) : ∃ n, i ∈ boundedCoords f (W n) := by
      obtain ⟨j, a, ha⟩ :=
        hu (fun z : A => z.val i) ((continuous_apply i).comp continuous_subtypeVal)
      obtain ⟨k, b, hb⟩ :=
        hv (fun z : B => z.val i) ((continuous_apply i).comp continuous_subtypeVal)
      refine ⟨pair (j, k), a + b, fun y hy => ?_⟩
      have hy' : y ∈ U j ×ˢ V k := by simpa [N] using hsub _ hy
      exact add_lt_add (ha _ hy'.1) (hb _ hy'.2)
    obtain ⟨n, hn⟩ := local_of_sequence hI f W hh
    exact ⟨W n, hw n, hxw n, hn⟩
  obtain ⟨g, hg⟩ := misses_of_local hI (fun _ => A × B) (fun _ => C) (fun _ => hcard)
    (fun _ => f) (fun _ => hloc)
  obtain ⟨a, ha, b, hb, hab⟩ := hsum g
  exact hg 0 (⟨a, ha⟩, ⟨b, hb⟩) hab

end TopologyByExample.OpenProblems.Solutions.RealPowerCech
