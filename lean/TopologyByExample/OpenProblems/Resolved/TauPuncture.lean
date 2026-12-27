/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TauTrace
public import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.Theorems.TsabanSelection.BorelFamilies

/-!
# Finite selections of τ-covers from ω-covers

For second countable spaces, if every open ω-cover contains a τ-cover, then finite selections
from any sequence of open ω-covers can be made to form a τ-cover. The members of the `n`-th cover
are punctured at a point `x n`; a τ-cover inside the family of all punctured sets can be reduced
so that it uses only finitely many members of each row.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.TauSelections

open SelectionPrinciples

variable {X : Type} [TopologicalSpace X]

/-- An ω-cover has infinitely many points beneath it. -/
theorem infinite_of_omegaCover {U : Set (Set X)} (hU : U ∈ omegaCovers X) : Infinite X := by
  by_contra h
  rw [not_infinite_iff_finite] at h
  obtain ⟨u, hu, hs⟩ := hU.2.finite_subset (Set.finite_univ (α := X)).toFinset
  rw [Finite.coe_toFinset, univ_subset_iff] at hs
  exact hU.1.not_univ (hs ▸ hu)

/-- Every ω-cover of a second countable space contains a countable one. -/
theorem omegaCovers_countable [SecondCountableTopology X] {U : Set (Set X)}
    (hU : U ∈ omegaCovers X) : ∃ V ⊆ U, V ∈ omegaCovers X ∧ V.Countable := by
  obtain ⟨V, hV, hc, hcount, -⟩ := CoverKind.thin (X := X) (i := .omega) le_rfl hU
  exact ⟨V, hV, ⟨⟨hc.toIsCover, fun u hu ↦ hU.1.isOpen u (hV hu)⟩, hc⟩, hcount⟩

/-- If every open ω-cover contains an open τ-cover, then finite selections from a sequence of
open ω-covers can be made to form a τ-cover. -/
theorem sfin_omegaTau [T1Space X] [SecondCountableTopology X]
    (h : ∀ U ∈ omegaCovers X, ∃ V ⊆ U, V ∈ tauCovers X) :
    SelectionSfin (omegaCovers X) (tauCovers X) := by
  classical
  intro 𝒰 h𝒰
  have : Infinite X := infinite_of_omegaCover (h𝒰 0)
  -- thin the covers so that every set occurs in finitely many rows
  choose 𝒱 h𝒱 h𝒱ω h𝒱c using fun n ↦ omegaCovers_countable (h𝒰 n)
  obtain ⟨D, hD, hD'⟩ := trim_countable h𝒱c
  let R (n : ℕ) : Set (Set X) := 𝒱 n \ D n
  have hR (n) : R n ∈ omegaCovers X := omegaCovers_sdiff (h𝒱ω n) (hD n)
  have hRf (u : Set X) : {n | u ∈ R n}.Finite := by
    have := hD' u
    rw [← Nat.cofinite_eq_atTop] at this
    exact this.subset fun n hn ↦ not_not.mpr hn
  -- puncture the rows
  let x := Infinite.natEmbedding X
  let S : Set (Set X) := {s | ∃ n, ∃ u ∈ R n, s = u \ {x n}}
  have hS : S ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun F ↦ ?_
    · rintro _ ⟨n, u, hu, rfl⟩
      exact ((hR n).1.isOpen u hu).sdiff isClosed_singleton
    · rintro ⟨n, u, hu, he⟩
      exact ((he ▸ mem_univ (x n) : x n ∈ u \ {x n})).2 rfl
    · obtain ⟨n, hn⟩ := ((F.finite_toSet.preimage x.injective.injOn).infinite_compl).nonempty
      obtain ⟨u, hu, hs⟩ := (hR n).2.finite_subset F
      exact ⟨_, ⟨n, u, hu, rfl⟩, fun y hy ↦ ⟨hs hy, fun he ↦ hn (by
        rw [mem_singleton_iff] at he
        rw [mem_preimage, ← he]
        exact hy)⟩⟩
  obtain ⟨T₀, hT₀, hT₀τ⟩ := h S hS
  obtain ⟨T, hTT, hT, hTc⟩ := tauCovers_countable hT₀τ
  have hi : T.Infinite := (hT.2.1 (x 0)).mono (sep_subset _ _)
  have : Countable T := hTc.to_subtype
  have : Infinite T := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ T) := nonempty_equiv_of_countable
  let V (i : ℕ) : Set X := e i
  have hr : range V = T := by
    rw [show V = Subtype.val ∘ e from rfl, e.surjective.range_comp, Subtype.range_coe]
  have hVinj : Injective V := Subtype.val_injective.comp e.injective
  have hV : IsTauFamily V := isTauFamily_of_range
    (fun E ↦ Set.Subsingleton.finite fun i hi j hj ↦ hVinj (hi.trans hj.symm)) (by rwa [hr])
  choose n u hu hVu using fun i ↦ hT₀ (hTT (e i).property)
  -- reduce to finitely many members of each row
  have claim : ∃ A : Set ℕ, (∀ m, {i ∈ A | n i = m}.Finite) ∧ ∀ y, {i ∈ A | y ∈ V i}.Infinite := by
    have hmiss {i m : ℕ} (him : n i = m) : x m ∉ V i := by
      rw [show V i = u i \ {x (n i)} from hVu i, him]
      exact fun hc ↦ hc.2 rfl
    by_cases hp : HasGammaPart V univ
    · obtain ⟨A, hA, hAf⟩ := hp
      refine ⟨A, fun m ↦ (hAf (x m) (mem_univ _)).subset fun i hi ↦ ⟨hi.1, hmiss hi.2⟩,
        fun y hy ↦ hA ((hy.union (hAf y (mem_univ y))).subset fun i hi ↦ ?_)⟩
      by_cases hyi : y ∈ V i
      · exact Or.inl ⟨hi, hyi⟩
      · exact Or.inr ⟨hi, hyi⟩
    · obtain ⟨z, hz⟩ := hV.exists_lower hp (countable_range x)
      exact ⟨{i | z ∈ V i}, fun m ↦ (hz (x m) (mem_range_self m)).subset
        fun i hi ↦ ⟨hi.1, hmiss hi.2⟩, fun y ↦ hV.inter_infinite y z⟩
  obtain ⟨A, hAn, hAV⟩ := claim
  refine ⟨fun m ↦ u '' {i ∈ A | n i = m}, fun m ↦ ⟨(hAn m).image u, ?_⟩, ?_⟩
  · rintro _ ⟨i, hi, rfl⟩
    exact h𝒱 m (hi.2 ▸ (hu i).1)
  have hun : ⋃ m, u '' {i ∈ A | n i = m} = range fun i : A ↦ u i := by
    ext s
    simp only [mem_iUnion, mem_image, mem_ofPred_eq, mem_range, Subtype.exists]
    exact ⟨fun ⟨m, i, hi, hs⟩ ↦ ⟨i, hi.1, hs⟩, fun ⟨i, hi, hs⟩ ↦ ⟨n i, i, ⟨hi, rfl⟩, hs⟩⟩
  rw [hun]
  have hfib (E : Set X) : {i : A | u i = E}.Finite := by
    have : {i ∈ A | u i = E}.Finite := by
      refine ((hRf E).biUnion fun m _ ↦ hAn m).subset fun i hi ↦ ?_
      exact mem_iUnion₂.mpr ⟨n i, by simpa only [mem_ofPred_eq, ← hi.2] using hu i, hi.1, rfl⟩
    exact (this.preimage Subtype.val_injective.injOn).subset fun i hi ↦ ⟨i.property, hi⟩
  have hVs (i) : V i ⊆ u i := by
    rw [show V i = u i \ {x (n i)} from hVu i]
    exact sdiff_subset
  refine range_mem_tauCovers hfib (fun i ↦ (hR _).1.isOpen _ (hu i))
    (fun i hi ↦ (hR _).1.not_univ (hi ▸ hu i)) ⟨fun y hy ↦ hAV y ?_, fun y y' ↦ ?_⟩
  · refine (hy.image Subtype.val).subset fun i hi ↦ ⟨⟨i, hi.1⟩, hVs i hi.2, rfl⟩
  · have hone (y : X) : {i ∈ A | y = x (n i)}.Finite := by
      by_cases hy : ∃ m, x m = y
      · obtain ⟨m, rfl⟩ := hy
        exact (hAn m).subset fun i hi ↦ ⟨hi.1, x.injective hi.2.symm⟩
      · exact finite_empty.subset fun i hi ↦ hy ⟨_, hi.2.symm⟩
    have key (y y' : X) (hs : {i | y ∈ V i ∧ y' ∉ V i}.Finite) :
        {i : A | y ∈ u i ∧ y' ∉ u i}.Finite := by
      refine ((hs.union (hone y)).preimage Subtype.val_injective.injOn).subset fun i hi ↦ ?_
      by_cases hyi : y = x (n i)
      · exact Or.inr ⟨i.property, hyi⟩
      · refine Or.inl ⟨?_, fun hc ↦ hi.2 (hVs i hc)⟩
        rw [show V i = u i \ {x (n i)} from hVu i]
        exact ⟨hi.1, hyi⟩
    exact (hV.2 y y').imp (key y y') (key y' y)

/-- TBE-OP-4091. For sets of reals, every open ω-cover contains a τ-cover exactly when
`S_fin(Ω, Τ)` holds. -/
theorem op4091 : SelectionAndReals.OmegaTauEqualsSfinOmegaTau := by
  intro X _
  refine ⟨sfin_omegaTau, fun h U hU ↦ ?_⟩
  obtain ⟨F, hF, hτ⟩ := h (fun _ ↦ U) fun _ ↦ hU
  exact ⟨_, iUnion_subset fun n ↦ (hF n).2, hτ⟩

end TopologyByExample.OpenProblems.Resolved.TauSelections
