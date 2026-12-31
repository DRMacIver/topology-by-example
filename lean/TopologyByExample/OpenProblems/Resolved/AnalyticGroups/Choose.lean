/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Diagonal

/-!
# Selecting a sequence without convergent subsequences

A relative countable base would provide uniformly small rows without
convergent subsequences, hence diagonalization. Sequential density and the
capture hypothesis contradict diagonalization. Thus one can select a point
in each prescribed neighborhood with no convergent subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.AnalyticGroups

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Diagonalization at the identity. -/
def Diagonalizes (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ f : ℕ → ℕ → G, (∀ i, Tendsto (f i) atTop (𝓝 (1 : G))) →
    ∃ r s : ℕ → ℕ, Tendsto r atTop atTop ∧
      Tendsto (fun i ↦ f (r i) (s i)) atTop (𝓝 (1 : G))

/-- An increasing family capturing null sequences and having sequentially
dense complements rules out diagonalization. -/
theorem not_diagonalizes [IsTopologicalGroup G] (P : ℕ → Set G) (ha : Monotone P)
    (hd : ∀ n, ∀ F : Set G, IsSeqClosed F → (P n)ᶜ ⊆ F → F = univ)
    (ht : ∀ s : ℕ → G, Tendsto s atTop (𝓝 (1 : G)) →
      ∃ i, ∀ᶠ n in atTop, s n ∈ P i) : ¬ Diagonalizes G := by
  intro D
  have h (i : ℕ) : (1 : G) ∈ seqClosure (P i)ᶜ := by
    rw [hd i _ (one_step D _) subset_seqClosure]
    exact mem_univ _
  choose f hf hl using h
  obtain ⟨r, s, hr, hs⟩ := D f hl
  obtain ⟨i, hi⟩ := ht _ hs
  obtain ⟨n, hn, hn'⟩ := (hi.and (hr.eventually (eventually_ge_atTop i))).exists
  exact hf (r n) (s n) (ha hn' hn)

/-- Points can be selected from prescribed neighborhoods within the set
so that no subsequence converges in the ambient group. -/
def Escapes (H : Set G) : Prop :=
  ∀ U : ℕ → Set G, (∀ n, U n ∈ 𝓝 (1 : G)) →
    ∃ d : ℕ → G, (∀ n, d n ∈ H ∩ U n) ∧
      ∀ x (p : ℕ → ℕ), StrictMono p → ¬ Tendsto (d ∘ p) atTop (𝓝 x)

/-- In the absence of diagonalization, sequences without convergent
subsequences inside fixed neighborhoods yield selections of this kind. -/
theorem escapes [Countable G] [IsTopologicalGroup G] [T2Space G]
    (hr : QagtPartQ3.IsRemotelySequentialSpace G) (hd : ¬ Diagonalizes G)
    (H : Set G) (hu : ∀ V ∈ 𝓝 (1 : G), ∃ d : ℕ → G, (∀ n, d n ∈ H ∩ V) ∧
      ∀ x (p : ℕ → ℕ), StrictMono p → ¬ Tendsto (d ∘ p) atTop (𝓝 x)) :
    Escapes H := by
  intro U hU
  by_contra h
  obtain ⟨W, hw⟩ := shrinking (1 : G)
  let V (n : ℕ) := U n ∩ W n
  have hv (n : ℕ) : V n ∈ 𝓝 (1 : G) := inter_mem (hU n) (hw.nhds n)
  have hbase (B : Set G) (hb : B ∈ 𝓝 (1 : G)) : ∃ n, H ∩ V n ⊆ B := by
    by_contra! h'
    choose d he hn using fun n ↦ not_subset.mp (h' n)
    refine h ⟨d, fun n ↦ ⟨(he n).1, (he n).2.1⟩, ?_⟩
    intro x p hp hl
    have hx := hw.limit hp.tendsto_atTop (fun n ↦ (he (p n)).2.2) hl
    subst x
    obtain ⟨n, hpn⟩ := (hl.eventually (eventually_mem_set.mpr hb)).exists
    exact hn (p n) hpn
  have ht (i : ℕ) : (⋂ n ≤ i, V n) ∈ 𝓝 (1 : G) :=
    (biInter_mem (finite_le_nat i)).mpr fun n _ ↦ hv n
  choose d hd' he using fun i ↦ hu _ (ht i)
  refine hd (diagonal hr d he ?_)
  intro B hb
  obtain ⟨n, hn⟩ := hbase B hb
  filter_upwards [eventually_ge_atTop n] with i hi j
  exact hn ⟨(hd' i j).1, mem_iInter₂.mp (hd' i j).2 n hi⟩

end TopologyByExample.OpenProblems.Resolved.AnalyticGroups
