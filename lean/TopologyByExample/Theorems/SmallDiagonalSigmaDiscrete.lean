/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTree
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.CountableCompactSubsets
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Compact σ-discrete spaces with a small diagonal are countable

An uncountable discrete set has uncountably many condensation points.
They let us thin an uncountable node away from a prescribed discrete
layer before splitting it in two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function
open Cardinal hiding univ

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X]

/-- Points whose every open neighbourhood meets the set uncountably. -/
@[expose] def condensation (A : Set X) :=
  {x : X | ∀ U : Set X, IsOpen U → x ∈ U → ¬ (U ∩ A).Countable}

private theorem closed_condensation (A : Set X) : IsClosed (condensation A) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  change ¬ ∀ U : Set X, IsOpen U → x ∈ U → ¬ (U ∩ A).Countable at hx
  push Not at hx
  obtain ⟨U, hu, hm, hc⟩ := hx
  exact Filter.mem_of_superset (hu.mem_nhds hm) fun _ hy hn ↦ hn U hu hy hc

variable [CompactSpace X]

private theorem meets_condensation {A B : Set X} (hs : B ⊆ A) (hb : ¬ B.Countable) :
    (closure B ∩ condensation A).Nonempty := by
  classical
  by_contra hn
  have hd (x : closure B) : ∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ (U ∩ A).Countable := by
    have hx : ¬ ∀ U : Set X, IsOpen U → x.val ∈ U → ¬ (U ∩ A).Countable :=
      fun h ↦ hn ⟨x, x.property, h⟩
    push Not at hx
    exact hx
  choose U ho hx hc using hd
  obtain ⟨s, hcov⟩ := isClosed_closure.isCompact.elim_finite_subcover U ho
    (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩)
  refine hb ((s.countable_toSet.biUnion (t := fun x _ ↦ U x ∩ A) fun x _ ↦ hc x).mono ?_)
  intro x hm
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hcov (subset_closure hm))
  exact mem_iUnion₂.mpr ⟨i, hi, hxi, hs hm⟩

/-- Each uncountable set has uncountably many condensation points. -/
theorem uncountable_condensation (h : SmallDiagonal X) {A : Set X} (ha : ¬ A.Countable) :
    ¬ (condensation A).Countable := by
  intro hc
  obtain ⟨x, -, hx⟩ := meets_condensation subset_rfl ha
  obtain ⟨f, hf⟩ := hc.exists_eq_range ⟨x, hx⟩
  let P := {B : Set X // B ⊆ A ∧ ¬ B.Countable}
  have step (n : ℕ) (B : P) : ∃ C : P, C.val ⊆ B.val ∧ f n ∉ closure C.val := by
    obtain ⟨C, hC, D, hD, hc, hd, hs⟩ := h.split_uncountable B.property.2
    by_cases hm : f n ∈ closure C
    · exact ⟨⟨D, hD.trans B.property.1, hd⟩, hD, disjoint_left.mp hs hm⟩
    exact ⟨⟨C, hC.trans B.property.1, hc⟩, hC, hm⟩
  choose child hsub homit using step
  let B : ℕ → P := Nat.rec ⟨A, subset_rfl, ha⟩ child
  let E (n : ℕ) := closure (B n).val ∩ condensation A
  have he (n : ℕ) : IsClosed (E n) := isClosed_closure.inter (closed_condensation A)
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed E
    (fun n ↦ inter_subset_inter_left _ (closure_mono (hsub n (B n))))
    (fun n ↦ meets_condensation (B n).property.1 (B n).property.2) (he 0).isCompact he
  obtain ⟨n, rfl⟩ := hf.subset (mem_iInter.mp hz 0).2
  exact homit n (B n) (mem_iInter.mp hz (n + 1)).1

private theorem thin_discrete (h : SmallDiagonal X) {D F : Set X} (hd : IsDiscrete D)
    (hc : IsClosed F) (hu : ¬ F.Countable) :
    ∃ G ⊆ F, IsClosed G ∧ ¬ G.Countable ∧ (G ∩ D).Countable := by
  by_cases he : (F ∩ D).Countable
  · exact ⟨F, subset_rfl, hc, hu, he⟩
  refine ⟨condensation (F ∩ D), ?_, closed_condensation _, h.uncountable_condensation he,
    countable_empty.mono ?_⟩
  · intro x hx
    by_contra hn
    exact hx Fᶜ hc.isOpen_compl hn (countable_empty.mono fun _ hy ↦ hy.1 hy.2.1)
  rintro x ⟨hx, hxD⟩
  obtain ⟨U, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hxD
  have hm : x ∈ U := (show x ∈ U ∩ D from he.symm ▸ mem_singleton _).1
  exact hx U ho hm ((countable_singleton x).mono fun _ hy ↦ he.subset ⟨hy.1, hy.2.2⟩)

omit [CompactSpace X] in
private theorem finite_level (T : Splitting X) (n : ℕ) :
    (range fun u ↦ T.node u n).Finite := by
  let ext (v : Fin n → Bool) (k : ℕ) := if hk : k < n then v ⟨k, hk⟩ else false
  refine (finite_range fun v ↦ T.node (ext v) n).subset ?_
  rintro _ ⟨u, rfl⟩
  exact ⟨fun k ↦ u k, T.agree _ _ _ fun i hi ↦ by simp [ext, hi]⟩

/-- An uncountable compact space with a small diagonal cannot have a countable
cover by discrete layers. -/
theorem countable_of_sigmaDiscrete [SigmaDiscreteSpace X] (h : SmallDiagonal X) :
    Countable X := by
  by_contra hu
  obtain ⟨D, he, hd⟩ := SigmaDiscreteSpace.out (X := X)
  obtain ⟨T, ht⟩ := h.splitting_thinning hu D fun n _ hc hn ↦ h.thin_discrete (hd n) hc hn
  obtain ⟨f, hf, hp⟩ := T.points
  have hc (n : ℕ) : (range f ∩ D n).Countable := by
    let G := range fun u ↦ T.node u (n + 1)
    have hg : (⋃ F ∈ G, F ∩ D n).Countable := by
      refine (finite_level T (n + 1)).countable.biUnion ?_
      rintro _ ⟨u, rfl⟩
      exact ht u n
    refine hg.mono ?_
    rintro _ ⟨⟨u, rfl⟩, hm⟩
    exact mem_iUnion₂.mpr ⟨T.node u (n + 1), ⟨u, rfl⟩, hp _ _, hm⟩
  have hr : (range f).Countable := by
    simpa only [← inter_iUnion, he, inter_univ] using countable_iUnion hc
  have heq : #(ℕ → Bool) = 𝔠 := by simp
  have : Countable (ℕ → Bool) := countable_univ_iff.mp (by simpa using hr.preimage hf)
  have hs : #(ℕ → Bool) ≤ ℵ₀ := mk_le_aleph0
  exact aleph0_lt_continuum.not_ge (heq ▸ hs)

end TopologyByExample.SmallDiagonal

namespace TopologyByExample.SigmaDiscreteSpace

/-- Compact subspaces inherit the small diagonal and the discrete covering. -/
theorem compactSetsCountable_of_smallDiagonal {X : Type*} [TopologicalSpace X]
    [SigmaDiscreteSpace X] (hs : SmallDiagonal X) : CompactSetsCountable X := by
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  have : SigmaDiscreteSpace K := of_injective continuous_subtypeVal Subtype.val_injective
  have hd : SmallDiagonal K := hs.of_injective continuous_subtypeVal Subtype.val_injective
  exact countable_coe_iff.mp hd.countable_of_sigmaDiscrete

end TopologyByExample.SigmaDiscreteSpace
