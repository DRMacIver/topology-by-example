/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactClusterSelection
public import TopologyByExample.Theorems.CompactTestConstraints
import all TopologyByExample.Theorems.CompactTestLayers

/-!
# Compact generation in Δ-spaces and σ-discrete spaces

An obstruction to closedness contains a compact subset in which
every countable intersection of nonempty relatively open sets
is uncountable. Discrete layers and the closed sublevels of a
natural-valued function give two ways to rule this out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactRadialLayers

universe u

variable {X : Type u} [TopologicalSpace X] [CompactlyGeneratedSpace X]

/-- Every countable family of opens meeting the compact subset has
uncountably many common points in it. -/
theorem compact_obstruction {A : Set X} (ha : IsSeqClosed A)
    (hcomp : ∀ {C : Set X}, IsCompact C → IsCompact (A ∩ C))
    (hcc : ∀ {K : Type u} [TopologicalSpace K] [CompactSpace K] [T2Space K]
      {f : K → X}, Continuous f → IsCountablyCompact (f ⁻¹' A))
    (hn : ¬ IsClosed A) :
    ∃ H ⊆ A, IsCompact H ∧ H.Nonempty ∧
      ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (H ∩ U n).Nonempty) →
        ¬ (H ∩ ⋂ n, U n).Countable := by
  obtain ⟨C, D, p, hc, hd, -, hp, hp', h⟩ := constraints_of_compact_tests hcomp hcc hn
  let H := A ∩ C ∩ D
  obtain ⟨x, hx, -⟩ := h (fun _ ↦ univ) (fun _ ↦ isOpen_univ)
    (fun _ ↦ ⟨p, hp, mem_univ p⟩)
  refine ⟨H, fun _ hb ↦ hb.1.1, (hcomp hc).inter_right hd, ⟨x, hx⟩, ?_⟩
  intro U ho he hct
  have hdU : ∀ n, (D ∩ U n).Nonempty :=
    fun n ↦ by
      obtain ⟨y, hy, hyu⟩ := he n
      exact ⟨y, hy.2, hyu⟩
  obtain ⟨z, hz, hzu⟩ := h U ho hdU
  obtain ⟨g, hg⟩ := hct.exists_eq_range ⟨z, hz, mem_iInter.mpr hzu⟩
  have hg' : ∀ n, g n ∈ A :=
    range_subset_iff.mp (hg.symm.subset.trans fun _ hy ↦ hy.1.1.1)
  choose V hv hpv hnot using fun n ↦ open_omitting ha hp' (hg' n)
  let W := Sum.elim U V
  have hw : ∀ i, IsOpen (W i) ∧ (D ∩ W i).Nonempty := by
    rintro (n | n)
    · exact ⟨ho n, hdU n⟩
    · exact ⟨hv n, p, hp, hpv n⟩
  obtain ⟨a, hsur⟩ := exists_surjective_nat (ℕ ⊕ ℕ)
  obtain ⟨y, hy, hyw⟩ := h (W ∘ a) (fun n ↦ (hw (a n)).1) (fun n ↦ (hw (a n)).2)
  have hy' (i) : y ∈ W i := by
    obtain ⟨n, rfl⟩ := hsur i
    exact hyw n
  have hyr : y ∈ H ∩ ⋂ n, U n := ⟨hy, mem_iInter.mpr fun n ↦ hy' (.inl n)⟩
  obtain ⟨n, rfl⟩ := show y ∈ range g from hg ▸ hyr
  exact hnot n (hy' (.inr n))

/-- A σ-discrete space cannot contain such a subset. -/
theorem sequential_sigmaDiscrete [SigmaDiscreteSpace X] : SequentialSpace X := by
  constructor
  intro A ha
  by_contra hn
  have hs : DeltaSetSpace X ∨ SigmaDiscreteSpace X := .inr ‹_›
  obtain ⟨H, -, -, hne, hm⟩ := compact_obstruction ha
    (fun hc ↦ CompactRefinements.compact_inter hs ha hc)
    (fun hf ↦ CompactRefinements.preimage_countablyCompact hs hf ha) hn
  obtain ⟨E, hcov, he⟩ := SigmaDiscreteSpace.out (X := X)
  have step (n : ℕ) : ∃ U, IsOpen U ∧ (H ∩ U).Nonempty ∧ (H ∩ U ∩ E n).Countable := by
    by_cases hd : Disjoint H (E n)
    · exact ⟨_, isOpen_univ, hne.mono (inter_univ H).ge,
        countable_empty.mono fun _ h ↦ (disjoint_left.mp hd h.1.1 h.2).elim⟩
    obtain ⟨x, hx, hxe⟩ := not_disjoint_iff.mp hd
    obtain ⟨U, ho, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (he n) x hxe
    exact ⟨U, ho, ⟨x, hx, (hu.symm.subset rfl).1⟩, (countable_singleton x).mono fun _ h ↦
      hu.subset ⟨h.1.2, h.2⟩⟩
  choose U ho hu hc using step
  refine hm U ho hu ((countable_iUnion hc).mono ?_)
  rintro x ⟨hx, hxu⟩
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hcov x
  exact mem_iUnion.mpr ⟨n, ⟨hx, mem_iInter.mp hxu n⟩, hn⟩

/-- Every compactly generated Δ-space is sequential. -/
theorem sequential_delta (h : DeltaSetSpace X) : SequentialSpace X := by
  constructor
  intro A ha
  by_contra hn
  have hs : DeltaSetSpace X ∨ SigmaDiscreteSpace X := .inl h
  obtain ⟨D, -, -, hne, meet⟩ := compact_obstruction ha
    (fun hc ↦ CompactRefinements.compact_inter hs ha hc)
    (fun hf ↦ CompactRefinements.preimage_countablyCompact hs hf ha) hn
  have hi : D.Infinite := by
    intro hfin
    exact meet (fun _ ↦ univ) (fun _ ↦ isOpen_univ)
      (fun _ ↦ hne.mono (inter_univ D).ge) (hfin.countable.mono inter_subset_left)
  let u := hi.natEmbedding D
  let p : ℕ → X := Subtype.val ∘ u
  have hpinj : Function.Injective p := Subtype.val_injective.comp u.injective
  let r := Function.extend p id (fun _ ↦ 0)
  obtain ⟨g, hg, hg'⟩ := DeltaSetSpace.iff_majorants.mp h r
  have hmeet (n : ℕ) : (D ∩ {x | g x ≤ n}ᶜ).Nonempty := by
    refine ⟨p (n + 1), (u (n + 1)).property, fun hle ↦ ?_⟩
    have he : r (p (n+1)) = n+1 := hpinj.extend_apply id (fun _ ↦ 0) _
    exact Nat.not_succ_le_self n (he.symm.le.trans ((hg _).trans hle))
  refine meet _ (fun n ↦ (hg' n).isOpen_compl) hmeet (countable_empty.mono ?_)
  rintro x ⟨-, hx⟩
  exact (mem_iInter.mp hx (g x) (le_refl (g x))).elim

end TopologyByExample.CompactRadialLayers
