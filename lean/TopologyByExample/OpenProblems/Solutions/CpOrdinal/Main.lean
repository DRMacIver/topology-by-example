/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpOrdinal.Refine
public import TopologyByExample.OpenProblems.Solutions.CpOrdinal.Ordinal
public import TopologyByExample.OpenProblems.Solutions.CpOrdinal.NotLindelof

/-!
# `C_p(ω₁ + 1)` is hereditarily `σ`-metacompact but not Lindelöf

Let `K = [0, ω₁]`, the one-point compactification of the countable ordinals. Every subspace of
the pointwise function space `C_p(K)` is `σ`-metacompact, while `C_p(K)` itself is not Lindelöf.

Hereditary `σ`-metacompactness of `C_p(K)` is a special case of Corollary 1.7 of A. Dow,
H. Junnila and J. Pelant, *Weak covering properties of weak topologies*, Proc. London Math. Soc.
(3) 75 (1997), 349–368 (read in the authors' manuscript): for every tree `T` whose bounded chains
have suprema, the function space of the one-point compactification of `T` is hereditarily
`σ`-metacompact; the chain `[0, ω₁)` is such a tree. The proof here does not follow the
sheltering-base argument of that paper. Each continuous function on `K` has only finitely many
jumps `|f (i + 1) - f i|` above any positive threshold, and is uniformly approximated by a step
function with rational values whose cuts are finitely many positive jumps of `f`; layers indexed
by the precision, the threshold and the rational values give the refinement. This argument was
proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. The failure of the Lindelöf property comes from the
uncountable closed discrete set of indicators of the initial intervals `[0, i]`, `i < ω₁`.
Not claimed as new; not checked by a human.

## Main statements

* `TopologyByExample.CpOrdinal.isSigmaMetacompact_cpSpace_subset`: every subspace of
  `C_p([0, ω₁])` is `σ`-metacompact.
* `TopologyByExample.CpOrdinal.isSigmaMetacompact_cpSpace`: `C_p([0, ω₁])` is `σ`-metacompact.
* `TopologyByExample.CpOrdinal.isSigmaMetacompact_of_homeomorph`: invariance under homeomorphisms.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.CpOrdinal

/-- **Dow–Junnila–Pelant.** Every subspace of `C_p([0, ω₁])` is `σ`-metacompact. -/
theorem isSigmaMetacompact_cpSpace_subset (S : Set (CpSpace (OnePoint OmegaOne))) :
    IsSigmaMetacompact ↥S := by
  set e := OmegaOnePlusOne.homeomorphWithTop
  refine isSigmaMetacompact_of_approx (fun i ↦ e.symm (Order.succ i)) (fun i ↦ e.symm i)
    (fun F q x ↦ stepFn F q (e x)) (fun f hf η hη ↦ ?_) (fun f hf δ hδ ↦ ?_) S
  · exact finite_jumps (f ∘ e.symm) (hf.comp e.symm.continuous) η hη
  · obtain ⟨F, q, hF, hq⟩ := exists_step_approx (f ∘ e.symm) (hf.comp e.symm.continuous) δ hδ
    exact ⟨F, q, hF, fun x ↦ by simpa using hq (e x)⟩

/-- `σ`-metacompactness is invariant under homeomorphisms. -/
theorem isSigmaMetacompact_of_homeomorph {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    (hY : IsSigmaMetacompact Y) (e : Y ≃ₜ Z) : IsSigmaMetacompact Z := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, h𝒱, hcov'⟩ := hY ((e ⁻¹' ·) '' 𝒰)
    (by rintro _ ⟨U, hU, rfl⟩; exact (h𝒰 U hU).preimage e.continuous)
    (by rw [Set.sUnion_image, ← Set.preimage_sUnion, hcov, Set.preimage_univ])
  refine ⟨fun n ↦ (e '' ·) '' 𝒱 n, fun n ↦ ⟨?_, fun z ↦ ?_⟩, ?_⟩
  · rintro _ ⟨V, hV, rfl⟩
    obtain ⟨hVo, _, ⟨U, hU, rfl⟩, hVU⟩ := (h𝒱 n).1 V hV
    exact ⟨e.isOpenMap V hVo, U, hU, by
      rw [Set.image_subset_iff]; exact hVU⟩
  · refine ((h𝒱 n).2 (e.symm z)).image (e '' ·) |>.subset ?_
    rintro _ ⟨⟨V, hV, rfl⟩, hz⟩
    refine ⟨V, ⟨hV, ?_⟩, rfl⟩
    obtain ⟨y, hy, rfl⟩ := hz
    simpa using hy
  · refine Set.eq_univ_of_forall fun z ↦ ?_
    obtain ⟨_, ⟨n, rfl⟩, h⟩ := (Set.eq_univ_iff_forall.1 hcov' (e.symm z))
    obtain ⟨V, hV, hzV⟩ := h
    exact Set.mem_iUnion.2 ⟨n, ⟨e '' V, ⟨V, hV, rfl⟩, ⟨e.symm z, hzV, by simp⟩⟩⟩

/-- `C_p([0, ω₁])` is `σ`-metacompact. -/
theorem isSigmaMetacompact_cpSpace : IsSigmaMetacompact (CpSpace (OnePoint OmegaOne)) :=
  isSigmaMetacompact_of_homeomorph (isSigmaMetacompact_cpSpace_subset Set.univ)
    (Homeomorph.Set.univ _)

end TopologyByExample.CpOrdinal
