/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Sequences
public import TopologyByExample.Theorems.AlphaReplacement.Tests

/-!
# Reading compactified Ψ-spaces with arbitrary labels

A labelling that respects convergence of sets and has finite fibres
away from one distinguished label needs only countably many extra
tests on any countable support. They simply prevent repetition
of any nonlimit value infinitely often. The receiving space need
not satisfy any separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {D : Set X} {A : Set (Set ℕ)}

/-- A labelling with finite fibres away from one point. -/
theorem SimulatesOn.of_labels [T1Space X] (hd : D.Countable) (f : X → Y)
    (hf : ∀ b ≠ f x, (f ⁻¹' {b}).Finite)
    (he : ∀ S : Set X, Converges (f x) (f '' S) ↔ Converges x S) :
    SimulatesOn x D (Y × (ℕ → Bool)) := by
  let B (i : ↥(D \ {x} : Set X)) : Set X := {i.val}ᶜ
  have : Countable ↥(D \ {x} : Set X) := hd.mono sdiff_subset
  refine of_tests f B (fun i ↦ Ne.symm i.property.2) fun a ha ↦ ?_
  constructor
  · intro ht
    have H := tendsto_iff_range.mp ht
    refine ⟨tendsto_iff_exceptions.mpr ⟨?_, fun b hb ↦ ?_⟩, fun i ↦
      ht.eventually (isOpen_compl_singleton.mem_nhds (Ne.symm i.property.2))⟩
    · rw [range_comp]
      exact (he _).mpr H.1
    have hn : b ≠ f x := fun h ↦ hb (h.symm ▸ fun _ hu ↦ mem_of_mem_nhds hu)
    refine ((hf b hn).biUnion fun v hv ↦ H.2 v fun e ↦ hn (Eq.symm (e ▸ hv))).subset ?_
    exact fun n h ↦ mem_iUnion₂.mpr ⟨a n, h, rfl⟩
  rintro ⟨ht, hs⟩
  have h := converges_range_of_tendsto ht
  rw [range_comp] at h
  refine tendsto_iff_range.mpr ⟨(he _).mp h, fun b hb ↦ ?_⟩
  by_cases hm : b ∈ D
  · have hu := hs ⟨b, hm, hb⟩
    rw [← Nat.cofinite_eq_atTop] at hu
    exact (mem_cofinite.mp hu).subset fun n hn he ↦ he hn
  exact finite_empty.subset fun n hn ↦ (hm (hn ▸ ha n)).elim

namespace Companion.Code

variable (c : Code x A)

include c

/-- The whole compactification can be read at the labelled space with a Cantor factor. -/
theorem back : Simulates (OnePoint (PsiSpace A)) (X × (ℕ → Bool)) := by
  have := PsiSpace.t2Space c.ad.finite_inter
  intro y D hd
  induction y using OnePoint.rec with
  | infty => exact SimulatesOn.of_labels hd c.read c.finite c.read_iff
  | coe y =>
    apply SimulatesOn.of_first x
    rw [nhds_coe_eq]
    infer_instance

/-- Read directly in an ambient space containing the labelled subspace. -/
theorem back_embed {i : X → Y} (hi : IsEmbedding i) :
    Simulates (OnePoint (PsiSpace A)) (Y × (ℕ → Bool)) := by
  intro y D hd
  exact (c.back y D hd).embed (hi.prodMap .id)

/-- The five global properties still agree, including α₁.₅. -/
theorem profile (k : Kind) : Space k (OnePoint (PsiSpace A)) ↔ Selects k x := by
  rw [Psi.space_iff_selects c.ad (Orthogonal.converges_iff A)]
  exact (@selects_iff X ℕ _ (Orthogonal.topology A) k x 0 c.e c.e.injective
    fun S ↦ (c.sets S).trans (Orthogonal.converges_iff A _).symm).symm

end Companion.Code

end TopologyByExample.Alpha
