/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactTests.Patterns
import Mathlib.Tactic

/-!
# Condensation from finite blocks

A common root and a countable family of the disjoint petals suffice to
cover uncountably many points in a family of basic neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactTests

@[expose] public noncomputable section

local notation "Ω" => OmegaOne
open FinallyDense

/-- Uncountable indexed Δ-system lemma, allowing repeated supports. -/
theorem petals {I : Type} [Uncountable I] (F : I → Finset Ω) :
    ∃ S : Set I, Uncountable S ∧ ∃ R : Finset Ω,
      Pairwise (Disjoint on fun i : S ↦ F i \ R) := by
  classical
  by_cases hc : (range F).Countable
  · have : Countable (range F) := hc
    obtain ⟨S, hS, r, hr⟩ := stable (rangeFactorization F)
    refine ⟨S, hS, r.val, ?_⟩
    intro i j _
    have hi : F i = r.val := congrArg Subtype.val (hr i)
    simp [onFun, hi]
  let f (i : I) : Set Ω := F i
  have h : ¬ (range f).Countable := by
    intro he
    apply hc
    exact (he.preimage (f := fun u : Finset Ω ↦ (u : Set Ω)) Finset.coe_injective).mono
      (by rintro _ ⟨i, rfl⟩; exact mem_range_self i)
  obtain ⟨C, hC, hu, Δ, hΔ, hroot⟩ := SetTheory.exists_uncountable_delta_system (range f)
    (by rintro _ ⟨i, rfl⟩; exact (F i).finite_toSet) h
  choose g hg using fun t : C ↦ hC t.property
  have hi : Injective g := fun i j he ↦ Subtype.ext (by rw [← hg, he, hg])
  have hr : Uncountable (range g) := by
    have h' : Uncountable C := (uncountable_iff_not_countable _).mpr
      (fun hc ↦ hu (countable_coe_iff.mp hc))
    exact (show Injective (rangeFactorization g) from
      fun _ _ he ↦ hi (congrArg Subtype.val he)).uncountable
  refine ⟨range g, hr, hΔ.toFinset, ?_⟩
  rintro ⟨_, i, rfl⟩ ⟨_, j, rfl⟩ hne
  have ne : i.val ≠ j.val := fun he ↦ hne (Subtype.ext (congrArg g (Subtype.ext he)))
  apply Finset.disjoint_left.mpr
  intro t ht ht'
  apply (Finset.mem_sdiff.mp ht).2
  rw [Finite.mem_toFinset, ← hroot _ i.property _ j.property ne, ← hg i, ← hg j]
  exact ⟨(Finset.mem_sdiff.mp ht).1, (Finset.mem_sdiff.mp ht').1⟩

/-- Restrict an uncountable block system so all centres agree on the root. -/
theorem blocks {I : Type} [Uncountable I] (F : I → Finset Ω) (a : I → Cube) :
    ∃ S : Set I, Uncountable S ∧ ∃ R : Finset Ω,
      Pairwise (Disjoint on fun i : S ↦ F i \ R) ∧
        ∀ i j : S, EqOn (a i) (a j) (R : Set Ω) := by
  obtain ⟨U, hU, R, hR⟩ := petals F
  obtain ⟨T, hT, v, hv⟩ := stable (fun i : U ↦ fun t : R ↦ a i.val t)
  let f (i : T) : I := i.val.val
  have hf : Injective f := fun _ _ h ↦ Subtype.ext (Subtype.ext h)
  have hs : Uncountable (range f) := by
    exact (show Injective (rangeFactorization f) from
      fun i j he ↦ hf (congrArg (fun y : range f ↦ y.val) he)).uncountable
  refine ⟨range f, hs, R, ?_, ?_⟩
  · rintro ⟨_, i, rfl⟩ ⟨_, j, rfl⟩ hne
    exact hR (i := i.val) (j := j.val)
      (fun he ↦ hne (Subtype.ext (show f i = f j from congrArg Subtype.val he)))
  rintro ⟨_, i, rfl⟩ ⟨_, j, rfl⟩ t ht
  exact congrFun ((hv i).trans (hv j).symm) ⟨t, ht⟩

/-- Every uncountable row family with countable lower sets has a point of
condensation, even when the rows are sampled with repetition. -/
theorem Rich.cluster {x : Ω → Cube} (hx : Rich x) {I : Type} [Uncountable I] (p : I → Ω)
    (hp : ∀ α, {i | p i < α}.Countable) :
    ∃ i, ∀ F : Finset Ω, ¬ {j | EqOn (x (p j)) (x (p i)) (F : Set Ω)}.Countable := by
  classical
  by_contra! h
  choose F hF using h
  obtain ⟨S, hS, R, hd, hr⟩ := blocks F (x ∘ p)
  obtain ⟨T, ht, β, hβ⟩ := hx S (fun i ↦ F i \ R) (fun i ↦ x (p i))
    (fun i ↦ x (p i)) hd
  apply not_countable (α := S)
  rw [countable_coe_iff]
  refine ((hp β).union (ht.biUnion (fun i _ ↦ hF i))).mono fun i hi ↦ ?_
  by_cases hb : p i < β
  · exact Or.inl hb
  obtain ⟨j, hj, hmatch⟩ := hβ {p i} (by simpa using not_lt.mp hb) (fun _ ↦ true)
  refine Or.inr (mem_iUnion₂.mpr ⟨j, hj, fun t ht ↦ ?_⟩)
  by_cases h : t ∈ R
  · exact hr ⟨i, hi⟩ j h
  exact hmatch (p i) (Finset.mem_singleton_self _) (Finset.mem_sdiff.mpr ⟨ht, h⟩)

/-- Removing countably many indices leaves uncountably many. -/
theorem keep {I : Type} [Uncountable I] (P : I → Prop) (h : {i | ¬P i}.Countable) :
    Uncountable {i | P i} := by
  rw [uncountable_iff_not_countable, countable_coe_iff]
  intro he
  apply not_countable (α := I)
  rw [← countable_univ_iff]
  exact (he.union h).mono (fun i _ ↦ em (P i))

/-- Uncountably many of the disjoint petals avoid a given finite set. -/
theorem avoid {I : Type} [Uncountable I] (F : I → Finset Ω) (h : Pairwise (Disjoint on F))
    (T : Finset Ω) : Uncountable {i | Disjoint (F i) T} := by
  apply keep
  have ht (t : Ω) : {i | t ∈ F i}.Subsingleton := by
    intro i hi j hj
    exact by_contra fun hn ↦ Finset.disjoint_left.mp (h hn) hi hj
  refine (T.finite_toSet.countable.biUnion (fun t _ ↦ (ht t).countable)).mono fun i hi ↦ ?_
  obtain ⟨t, h1, h2⟩ := Finset.not_disjoint_iff.mp hi
  exact mem_iUnion₂.mpr ⟨t, h2, h1⟩

end

end TopologyByExample.OpenProblems.Resolved.CompactTests
