/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CountableDiagonal
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart03
import TopologyByExample.Theorems.Consolidated.TbeOp0201

/-!
# Escaping a proposed largest Katětov degree of a MAD family

Given a MAD family M, build another one whose ideal does not reduce to the ideal of M.
If an attempted reduction pulls all members built so far into the ideal of M, countably
many such preimages leave uncountably many members of M almost untouched. A diagonal
selection meeting infinitely many of them in infinite sets has positive preimage
after taking its image. We add that image to defeat the attempted reduction.

Hrušák and García Ferreira proved the corresponding result under 𝔟 = 𝔠. This is a direct
argument under CH.

We use Evgenii Pavlov’s countable diagonal step for TBE-OP-0425 and
Lucas Wiman's lemmas on ideals of almost disjoint families for TBE-OP-0201.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.KatetovEscape

open RecentProgress3Part2 Solutions.TbeOp0201 Solutions.AgySetTheoryWave6B

private theorem reserve {M P : Set (Set ℕ)} (hm : IsMADFamily M)
    (hc : P.Countable) (hp : P.Nonempty) (hi : ∀ a ∈ P, InIdeal M a) :
    ∃ C : Set ℕ, ¬ InIdeal M C ∧ ∀ a ∈ P, (C ∩ a).Finite := by
  classical
  choose F hF hfin using hi
  let U := ⋃ a, ⋃ ha : a ∈ P, (F a ha : Set (Set ℕ))
  have cu : U.Countable := hc.biUnion fun a ha ↦ (F a ha).countable_toSet
  have inf : (M \ U).Infinite := by
    intro h
    have hcount : M.Countable := (h.countable.union cu).mono fun a ha ↦ by
      by_cases h' : a ∈ U
      · exact Or.inr h'
      exact Or.inl ⟨ha, h'⟩
    exact not_lt_of_ge (le_aleph0_iff_set_countable.mpr hcount)
      (aleph_one_le_iff.mp (aleph_one_le_almostDisjointNumber.trans
        (almostDisjointNumber_le_of_witness hm)))
  let e := inf.natEmbedding _
  let B (i) := (e i).val
  have hB i : B i ∈ M := (e i).property.1
  have pos (i) : ¬ InIdeal P (B i) := by
    refine not_inIdeal_of_ad (hm.2.1.1 _ (hB i)) fun a ha ↦ ?_
    rw [inter_comm]
    exact finite_inter_of_ad (mad_pairwiseAD hm) (hF a ha) (hfin a ha) (hB i)
      fun hin ↦ (e i).property.2 (mem_iUnion₂.mpr ⟨a, ha, hin⟩)
  obtain ⟨C, _, hC, hmeet⟩ := exists_strong_mad_step P hc hp B
    (fun i G hG hsmall ↦ pos i ⟨G, hG, hsmall⟩)
  exact ⟨C, not_inIdeal_of_seq (mad_pairwiseAD hm)
    (fun i j h ↦ e.injective (Subtype.ext h)) hB hmeet, hC⟩

private def Compatible (a b : Set ℕ) : Prop :=
  (a = b → a.Infinite) ∧ (a = b ∨ (a ∩ b).Finite)

private def Good (M : Set (Set ℕ)) (f : ℕ → ℕ) (B : Set (Set ℕ)) : Prop :=
  ∀ a, InIdeal B a → InIdeal M (f ⁻¹' a)

private def Defeats (M : Set (Set ℕ)) (f : ℕ → ℕ) (a : Set ℕ) : Prop :=
  a.Infinite ∧ ¬ InIdeal M (f ⁻¹' a)

private theorem image_step {M : Set (Set ℕ)} (hm : IsMADFamily M) (f : ℕ → ℕ)
    (A : Set (Set ℕ)) (hs : range initPart ⊆ A) (hc : A.Countable) (hg : Good M f A) :
    ∃ b, Defeats M f b ∧ Compatible b b ∧ ∀ a ∈ A, Compatible b a := by
  let P := (fun a : Set ℕ ↦ f ⁻¹' a) '' A
  have hp : P.Nonempty := (range_nonempty initPart).mono hs |>.image _
  have small : ∀ p ∈ P, InIdeal M p := by
    rintro _ ⟨a, ha, rfl⟩
    exact hg a (inIdeal_of_mem ha)
  obtain ⟨C, hC, ha⟩ := reserve hm (hc.image _) hp small
  have bad : ¬ InIdeal M (f ⁻¹' (f '' C)) :=
    fun h ↦ hC (h.mono (subset_preimage_image f C))
  have inf : (f '' C).Infinite := fun h ↦ bad (hg _ (inIdeal_of_finite h))
  refine ⟨f '' C, ⟨inf, bad⟩, ⟨fun _ ↦ inf, Or.inl rfl⟩, fun a h ↦ ?_⟩
  have fin := ha _ (mem_image_of_mem (fun b ↦ f ⁻¹' b) h)
  refine ⟨fun _ ↦ inf, Or.inr ((fin.image f).subset ?_)⟩
  rintro _ ⟨⟨x, hx, rfl⟩, he⟩
  exact ⟨x, ⟨hx, he⟩, rfl⟩

private theorem maximal {M A : Set (Set ℕ)} (hs : range initPart ⊆ A)
    (hc : ∀ a ∈ A, ∀ b ∈ A, Compatible a b) (hn : ∀ f, ¬ Good M f A) :
    IsMADFamily A := by
  have inj : Function.Injective initPart := by
    intro i j eq
    by_contra h
    obtain ⟨n, hi⟩ := (initPart_infinite i).nonempty
    exact disjoint_left.mp (initPart_disjoint h) hi (eq ▸ hi)
  refine ⟨(infinite_range_of_injective inj).mono hs,
    ⟨fun a ha ↦ (hc a ha a ha).1 rfl, fun a ha b hb h ↦
      (hc a ha b hb).2.resolve_left h⟩, ?_⟩
  intro B hB sub
  refine Subset.antisymm (fun a ha ↦ ?_) sub
  by_contra h
  let e := (hB.1 _ ha).natEmbedding _
  let f (n : ℕ) := (e n).val
  have fi : Function.Injective f := fun _ _ he ↦ e.injective (Subtype.ext he)
  apply hn f
  intro X hx
  obtain ⟨F, hF, hf⟩ := hx
  have fin : (X ∩ a).Finite := finite_inter_of_ad (𝒜 := B) hB.2 (hF.trans sub)
    hf ha fun haF ↦ h (hF haF)
  refine inIdeal_of_finite ((fin.preimage fi.injOn).subset ?_)
  exact fun n h ↦ ⟨h, (e n).property⟩

/-- TBE-OP-2140 holds under CH. For each MAD family there is one whose ideal
is not Katětov below its ideal. -/
public theorem op2140 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    HrusakNoKatetovLargestMadFamilyZfc := by
  rintro ⟨M, hm, top⟩
  have ht : #(ℕ → ℕ) ≤ 𝔠 := by simp [aleph0_power_aleph0]
  have symm (a b) (h : Compatible a b) : Compatible b a := by
    refine ⟨fun e ↦ e.symm ▸ h.1 e.symm, h.2.imp Eq.symm ?_⟩
    rw [inter_comm]
    exact id
  have seed : ∀ a ∈ range initPart, ∀ b ∈ range initPart, Compatible a b := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    refine ⟨fun _ ↦ initPart_infinite i, ?_⟩
    by_cases e : i = j
    · exact Or.inl (congrArg _ e)
    right
    rw [disjoint_iff_inter_eq_empty.mp (initPart_disjoint e)]
    exact finite_empty
  obtain ⟨A, hs, ha, hq⟩ := CountableDiagonal.build ch ht (countable_range initPart)
    Compatible symm seed (Good M) (Defeats M)
    (fun _ _ _ s h X hx ↦ h X (hx.mono_family s)) (image_step hm)
  have hn (f) : ¬ Good M f A := by
    intro h
    obtain ⟨a, hA, bad⟩ := hq f h
    exact bad.2 (h a (inIdeal_of_mem hA))
  obtain ⟨f, hf⟩ := top A (maximal hs ha hn)
  exact hn f hf

end TopologyByExample.OpenProblems.Resolved.KatetovEscape
