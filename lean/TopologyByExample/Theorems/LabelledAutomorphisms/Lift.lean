/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LabelledAutomorphisms.Selectors
public import TopologyByExample.Theorems.LabelledAutomorphisms.TreeCover
import Mathlib.Tactic.Lemma

/-!
# Completely additive liftings from labelled crossing

Shift the common sequence by an even number of steps on each part of the cover.
This preserves the missing intervals on each half of a branch. The selectors of
the parts cover the power set of that half, so the small-family reduction puts
both halves in the ideal of countably liftable sets. One such branch for each
perfect family suffices for the partition and final selector arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial.Labelled

open Set Filter Topology Cardinal OcaTrivial.Tree FinalCore PN

variable {Φ : Set ℕ → Set ℕ} {𝒥 : PerfectTL} {ι : Type}

private lemma half (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hΦ : LiftedAut Φ)
    (hi : #ι ≤ ℵ₁) (c : ι → FreeData Φ 𝒥) {f : ℕ → Bool} {a : ℕ → ℕ}
    (hc : ∀ x, ∃ i n, x ∈ (c i).C n) (hf : ∀ i n, ∀ d ∈ (c i).D n, pF d ≠ f)
    (ha : StrictMono a) (he : ∀ i, ∀ᶠ j in atTop, MPlus (c i) f (a j) (a (j + 1)))
    (t : ℕ) (B : Set ℕ) (hB : B ⊆ 𝒥.branch f)
    (hgap : ∀ j, ∀ p ∈ B, p < a (2 * j + 1 + t) ∨ a (2 * j + 2 + t) ≤ p) :
    B ∈ Jsigma Φ := by
  choose N hN using fun i ↦ eventually_atTop.1 (he i)
  let b (i : ι) (j : ℕ) := a (j + 2 * N i + t)
  have hb (i : ι) : StrictMono (b i) := fun _ _ h ↦ ha (by omega)
  have hp (i : ι) (j : ℕ) : MPlus (c i) f (b i j) (b i (j + 1)) := by
    unfold b
    rw [show j + 1 + 2 * N i + t = j + 2 * N i + t + 1 by omega]
    exact hN i _ (by omega)
  have hg (i : ι) (j : ℕ) (p : ℕ) (h : p ∈ B) :
      p < b i (2 * j + 1) ∨ b i (2 * j + 2) ≤ p := by
    unfold b
    rw [show 2 * j + 1 + 2 * N i + t = 2 * (j + N i) + 1 + t by omega,
      show 2 * j + 2 + 2 * N i + t = 2 * (j + N i) + 2 + t by omega]
    exact hgap _ _ h
  choose Θ hm hl using fun i ↦
    half_selectors (c i) (hb i) (hp i) hB (hg i) hΦ.toLiftedHom (hf i)
  have his : #(ι × ℕ) ≤ ℵ₁ := by
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact Cardinal.mul_le_of_le (aleph0_le_aleph 1) hi (aleph0_le_aleph 1)
  refine mem_Jsigma_of_small_baire hMA hΦ his (fun p ↦ Θ p.1 p.2)
    (fun p ↦ hm p.1 p.2) fun X hX ↦ ?_
  obtain ⟨i, n, hn⟩ := hc (mkPt Φ 𝒥 hB hX)
  exact ⟨(i, n), hl i X hX n hn⟩

/-- A perfect family has at least one branch on which there is a countable cover
by continuous liftings. -/
theorem good_branch (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hl : LabelledCrossing)
    (hΦ : LiftedAut Φ) (𝒥 : PerfectTL) : ∃ f, 𝒥.branch f ∈ Jsigma Φ := by
  obtain ⟨ι, hi, c, f, a, hc, hf, ha, he⟩ := tree_data hMA hl hΦ.toLiftedHom 𝒥
  exact ⟨f, branch_mem_Jsigma_of_halves hΦ.toLiftedHom ha (half hMA hΦ hi c hc hf ha he)⟩

/-- Martin's axiom at ℵ₁ and labelled crossing give a completely additive lifting
with finite values for every automorphism of the power set modulo finite sets. -/
theorem exists_addMap_lift (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (hl : LabelledCrossing)
    (hΦ : LiftedAut Φ) :
    ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ ∀ X, addMap g X =* Φ X := by
  have h := hΦ.toLiftedHom
  have hp : StepI.PartitionProp Φ := fun A hd hx ↦ mem_Jcont_of_Jsigma_partition h A hd hx
  have hc := StepI.Jcont_meets_perfect_of_branch h (good_branch hMA hl hΦ) hp
  have hm (𝒥 : PerfectTL) : ∃ f, 𝒥.branch f ∈ Jca Φ :=
    (hc 𝒥).imp fun _ hg ↦ Jcont_subset_Jca h hg
  have hn : ¬ IsMeagre (Jca Φ) :=
    fun he ↦ StepI.not_isMeagre_Jcont_of_meets hc (he.mono (Jcont_subset_Jca h))
  obtain ⟨ι, hi, hs⟩ := selector_cover hMA hl _ (not_selAlt2 hm)
  exact exists_addMap_lift_of_cover hΦ
    (fun H hH he D hD ↦ exists_infinite_subset_mem H hH he hD) hm hn
    (fun _ ha ↦ hMA.isMeagre_iUnion hi ha) (Or.inl hs)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial.Labelled
