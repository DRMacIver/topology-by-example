/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Directed.Family
public import TopologyByExample.Theorems.Transversal.Directed.BranchTests
public import TopologyByExample.Theorems.UniverseProperties.ReapingGroupwiseDensity
public import TopologyByExample.Theorems.UniverseProperties.DistributivityBounds
import all TopologyByExample.Theorems.Transversal.Basic
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Simultaneous power thresholds

An obstruction given by ℵ₁ groupwise dense directed ideals when
ℵ₁ < 𝔟 = 𝔠 yields a countable space with first failure of both
transversal dichotomies at ℵ₁. Each failure is visible already at
a constant tuple.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.DirectedIdeals

open Cardinal hiding univ
open CardinalCharacteristics

open Reduction

/-- Constant tuples reflect both conditions downwards in the exponent. -/
theorem larger {I K X : Type} [Nonempty I] [TopologicalSpace X] {x : X} (h : #I ≤ #K)
    (hn : ¬FullAt (fun _ : I ↦ x) ∧ ¬PartialAt (fun _ : I ↦ x)) :
    ¬FullAt (fun _ : K ↦ x) ∧ ¬PartialAt (fun _ : K ↦ x) := by
  let e := h.some
  let f (t : I → X) (j : K) := t (invFun e j)
  let g (s : K → X) (i : I) := s (e i)
  have hl : LeftInverse g f :=
    fun t ↦ funext fun i ↦ congrArg t (leftInverse_invFun e.injective i)
  have he := hl.isEmbedding (continuous_pi fun i ↦ continuous_apply (e i))
    (continuous_pi fun j ↦ continuous_apply (invFun e j))
  have hc := converges_image_iff (y := fun _ : I ↦ x) he rfl
  exact ⟨fun h ↦ hn.1 (h.restrict he.injective hc), fun h ↦ hn.2 (h.restrict he.injective hc)⟩

variable {I : Type} {J : I → Set (Set ℕ)}

/-- A family witnessing the common obstruction bounds the groupwise
density number, independently of the required directedness. -/
theorem groupwise_le [Nonempty I] (hj : ∀ i, Good (J i))
    (hf : ∀ E, (∀ i, E ∈ J i) → E.Finite) : groupwiseDensityNumber ≤ #I := by
  by_contra! hn
  let G (i) := {E | E.Infinite ∧ E ∈ J i}
  obtain ⟨E, he⟩ := nonempty_sInter_of_lt_groupwiseDensityNumber (C := range G)
    (forall_mem_range.mpr fun i ↦ (hj i).blocks) (mk_range_le.trans_lt hn)
  have hm (i) : E.Infinite ∧ E ∈ J i := he _ (mem_range_self i)
  exact (hm (Classical.arbitrary I)).1 (hf E fun i ↦ (hm i).2)

/-- Transfer to a countable base. Under the two assumptions on the
cardinals, both dichotomies and the unrestricted one hold precisely
up to and including the countable power. -/
theorem simultaneous (hi : #I = ℵ₁) (hb : ℵ₁ < boundingNumber)
    (hj : ∀ i, Good (J i)) (hf : ∀ E, (∀ i, E ∈ J i) → E.Finite)
    (B : ∀ i, Bounds (J i)) (P : Supply) :
    ∃ _ : TopologicalSpace ℕ, T2Space ℕ ∧ FrechetUrysohnSpace ℕ ∧ AlmostDiscreteSpace ℕ ∧
      ¬Space .four ℕ ∧ UnrestrictedFullTransversalDichotomy ℕ ∧ PartialTransversalDichotomy ℕ ∧
      ∀ K : Type, (FullTransversalDichotomy (K → ℕ) ↔ #K < ℵ₁) ∧
        (UnrestrictedFullTransversalDichotomy (K → ℕ) ↔ #K < ℵ₁) ∧
        (PartialTransversalDichotomy (K → ℕ) ↔ #K < ℵ₁) ∧
        (ℵ₁ ≤ #K → ¬FullAt (fun _ : K ↦ (0 : ℕ)) ∧ ¬PartialAt (fun _ : K ↦ (0 : ℕ))) := by
  have : Infinite I := aleph0_le_mk_iff.mp (aleph0_lt_aleph_one.le.trans_eq hi.symm)
  have hs := hi.trans_lt hb
  obtain ⟨C⟩ := branches (hs.le.trans boundingNumber_le_continuum)
  let T (i) := (B i).numbered P
  let t := C.top T 0
  have hu (i) : @UnrestrictedFullAt ℕ (T i) 0 := ((B i).numbered_positive P (hj i)).1
  have h₃ (i) : @Selects ℕ (T i) .three 0 := ((B i).numbered_positive P (hj i)).2.1
  have hr (i) : ∃ A, A.Infinite ∧ @Converges ℕ (T i) 0 A :=
    ((B i).numbered_positive P (hj i)).2.2
  let i := Classical.arbitrary I
  obtain ⟨A, ha, hc⟩ := hr i
  refine ⟨t, Apex.hausdorff _ _, Apex.frechet _ _,
    Apex.almost _ (C.prescribed T 0) ⟨i, A, hc, rfl⟩ (ha.image (C.inj i).injOn),
    C.not_four hs hr, C.unrestricted hs hu, ?_, fun K ↦ ?_⟩
  · let e (n : ℕ) (_ : ℕ) := n
    have hl : LeftInverse (fun f : ℕ → ℕ ↦ f 0) e := fun _ ↦ rfl
    exact (C.countable_powers hs hu h₃ ℕ).2.of_embedding
      (hl.isEmbedding (continuous_apply _) (continuous_pi fun _ ↦ continuous_id))
  have hn (h : ℵ₁ ≤ #K) := larger (hi.trans_le h) (power B P hj hf C)
  have hp (h : #K < ℵ₁) :
      UnrestrictedFullTransversalDichotomy (K → ℕ) ∧ PartialTransversalDichotomy (K → ℕ) := by
    have : Countable K := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp h)
    exact C.countable_powers hs hu h₃ K
  have hfull : FullTransversalDichotomy (K → ℕ) → #K < ℵ₁ :=
    fun h ↦ lt_of_not_ge fun he ↦ (hn he).1 (h.out _)
  exact ⟨⟨hfull, fun h ↦ (hp h).1.full⟩, ⟨fun h ↦ hfull h.full, fun h ↦ (hp h).1⟩,
    ⟨fun h ↦ lt_of_not_ge fun he ↦ (hn he).2 (h.out _), fun h ↦ (hp h).2⟩, hn⟩

end TopologyByExample.Alpha.Transversal.DirectedIdeals
