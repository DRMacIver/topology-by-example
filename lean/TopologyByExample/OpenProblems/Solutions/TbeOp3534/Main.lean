/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3534.Basis

/-!
# An orthocompact `C_p(X)` is metacompact

For a Tychonoff space `X`, if `C_p(X)` is orthocompact (every open cover has an open
interior-preserving refinement) then `C_p(X)` is metacompact.

For finite `X` the space `C_p(X)` is a subspace of a finite power of `ℝ`, hence metrizable, hence
paracompact and so metacompact. For infinite `X`, refine a given open cover by the rational boxes
it contains, indexed by finite sets `s` of triples; these index sets inject into `X` by some `t`.
Cut each chosen member `U_s` of the cover down to the sets `U_s ∩ {h | |h (t s)| < n}` and take an
interior-preserving open refinement `𝒱` of this cover; grouping the members of `𝒱` according to the
index `s` they were assigned gives an open refinement `W_s` of the original cover. A point `f` lies
in only finitely many `W_s`: the intersection of the members of `𝒱` containing `f` is open, so it
contains every function agreeing with `f` on some finite set `F`, and complete regularity then
forces `t s ∈ F` whenever `f ∈ W_s`.

This answers, as it is stated in the problem catalogue, the metacompactness part of Open Problem
4.5.9 of V. V. Tkachuk, *A `C_p`-Theory Problem Book. Topological and Function Spaces* (Springer,
2011); the book itself was not read. No published source recording the answer was found. The
argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and
by Lean. Not claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3534

variable {X : Type*} [TopologicalSpace X]

/-- For finite `X`, the space `C_p(X)` is metacompact, being metrizable. -/
theorem metacompactSpace_of_finite [Finite X] : MetacompactSpace (CpSpace X) := by
  have : TopologicalSpace.PseudoMetrizableSpace (CpSpace X) :=
    TopologicalSpace.PseudoMetrizableSpace.subtype (X := X → ℝ) {f | Continuous f}
  let := TopologicalSpace.pseudoMetrizableSpacePseudoMetric (CpSpace X)
  infer_instance

/-- For an infinite Tychonoff space `X`, an orthocompact `C_p(X)` is metacompact. -/
theorem metacompactSpace_of_isOrthocompact_of_infinite [T35Space X] [Infinite X]
    (hX : IsOrthocompact (CpSpace X)) : MetacompactSpace (CpSpace X) := by
  classical
  refine ⟨fun 𝒰 h𝒰o h𝒰 ↦ ?_⟩
  obtain ⟨t, ht⟩ := exists_injective_finset (X := X)
  -- The member of the cover chosen for each rational box it contains (`∅` otherwise).
  let U : Finset (X × ℚ × ℚ) → Set (CpSpace X) := fun s ↦
    if hs : ∃ U ∈ 𝒰, cpBox s ⊆ U then hs.choose else ∅
  have hUo : ∀ s, IsOpen (U s) := by
    intro s
    simp only [U]
    split_ifs with hs
    exacts [h𝒰o _ hs.choose_spec.1, isOpen_empty]
  have hUmem : ∀ s, U s ∈ 𝒰 ∨ U s = ∅ := by
    intro s
    simp only [U]
    split_ifs with hs
    exacts [Or.inl hs.choose_spec.1, Or.inr rfl]
  have hUcov : ∀ f : CpSpace X, ∃ s, f ∈ U s := by
    intro f
    obtain ⟨V, hV, hfV⟩ := mem_sUnion.1 (h𝒰 ▸ mem_univ f)
    obtain ⟨s, hfs, hsV⟩ := exists_cpBox_subset (h𝒰o V hV) hfV
    have hs : ∃ U ∈ 𝒰, cpBox s ⊆ U := ⟨V, hV, hsV⟩
    refine ⟨s, ?_⟩
    simp only [U, dite_eq_left hs]
    exact hs.choose_spec.2 hfs
  -- The auxiliary cover, bounding the value at the point `t s`.
  let C : Finset (X × ℚ × ℚ) × ℕ → Set (CpSpace X) := fun p ↦
    U p.1 ∩ {h | |h.val (t p.1)| < p.2}
  have hCo : ∀ p, IsOpen (C p) := fun p ↦
    (hUo _).inter (isOpen_lt (continuous_eval _).abs continuous_const)
  have hCcov : ⋃₀ range C = univ := by
    refine eq_univ_of_forall fun f ↦ ?_
    obtain ⟨s, hs⟩ := hUcov f
    obtain ⟨n, hn⟩ := exists_nat_gt |f.val (t s)|
    exact mem_sUnion.2 ⟨C (s, n), mem_range_self _, hs, hn⟩
  obtain ⟨𝒱, h𝒱, h𝒱cov, h𝒱int⟩ := hX (range C) (by rintro _ ⟨p, rfl⟩; exact hCo p) hCcov
  have hσ : ∀ V : 𝒱, ∃ p, (V : Set (CpSpace X)) ⊆ C p := by
    rintro ⟨V, hV⟩
    obtain ⟨_, ⟨_, ⟨p, rfl⟩, hVp⟩⟩ := h𝒱 V hV
    exact ⟨p, hVp⟩
  choose σ hσ using hσ
  let W : Finset (X × ℚ × ℚ) → Set (CpSpace X) := fun s ↦
    ⋃ (V : 𝒱) (_ : (σ V).1 = s), (V : Set (CpSpace X))
  have hWU : ∀ s, W s ⊆ U s := by
    intro s
    refine iUnion₂_subset fun V hV ↦ ?_
    rw [← hV]
    exact (hσ V).trans inter_subset_left
  refine ⟨range W, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact isOpen_iUnion fun V ↦ isOpen_iUnion fun _ ↦ (h𝒱 V V.property).1
  · refine eq_univ_of_forall fun f ↦ ?_
    obtain ⟨V, hV, hfV⟩ := mem_sUnion.1 (h𝒱cov ▸ mem_univ f)
    exact mem_sUnion.2 ⟨W (σ ⟨V, hV⟩).1, mem_range_self _, mem_iUnion₂.2 ⟨⟨V, hV⟩, rfl, hfV⟩⟩
  · intro f
    -- The members of `𝒱` containing `f` have open intersection `O`.
    have hO : IsOpen (⋂₀ {V ∈ 𝒱 | f ∈ V}) := h𝒱int _ (sep_subset _ _)
    have hfO : f ∈ ⋂₀ {V ∈ 𝒱 | f ∈ V} := mem_sInter.2 fun V hV ↦ hV.2
    obtain ⟨F, u, hu, hFu⟩ := exists_finset_of_isOpen hO hfO
    have key : ∀ s, f ∈ W s → t s ∈ F := by
      intro s hs
      obtain ⟨V, hVs, hfV⟩ := mem_iUnion₂.1 hs
      by_contra hts
      obtain ⟨h, hhF, hh⟩ := exists_eqOn_le f F hts (σ V).2
      have hhO := hFu h fun x hx ↦ (hhF x hx) ▸ (hu x hx).2
      have hhC : h ∈ C (σ V) := hσ V (mem_sInter.1 hhO V ⟨V.property, hfV⟩)
      have hlt := hhC.2
      simp only [mem_ofPred_eq, hVs] at hlt
      linarith
    refine (((F.finite_toSet.preimage ht.injOn).image
      fun s ↦ (⟨W s, s, rfl⟩ : range W))).subset ?_
    rintro ⟨_, s, rfl⟩ hf
    exact ⟨s, key s hf, rfl⟩
  · rintro _ ⟨s, rfl⟩
    rcases hUmem s with hs | hs
    · exact ⟨U s, hs, hWU s⟩
    · obtain ⟨V, hV, -⟩ := mem_sUnion.1
        (h𝒰 ▸ mem_univ (⟨fun _ ↦ 0, continuous_const⟩ : CpSpace X))
      exact ⟨V, hV, (hWU s).trans (hs ▸ empty_subset V)⟩

/-- For a Tychonoff space `X`, an orthocompact `C_p(X)` is metacompact. -/
theorem metacompactSpace_of_isOrthocompact [T35Space X] (hX : IsOrthocompact (CpSpace X)) :
    MetacompactSpace (CpSpace X) := by
  cases finite_or_infinite X
  · exact metacompactSpace_of_finite
  · exact metacompactSpace_of_isOrthocompact_of_infinite hX

end TopologyByExample.OpenProblems.Solutions.TbeOp3534
