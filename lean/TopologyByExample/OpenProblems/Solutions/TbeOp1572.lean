/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.ReznichenkoExample
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# An arbitrary product of `ℝ`-factorizable groups need not be `ℝ`-factorizable

Tkachenko asked (Recent Progress in General Topology II, ch. 19, Problems 4.3(C) and 4.23(a))
whether an arbitrary product of `ℝ`-factorizable Hausdorff topological groups is
`ℝ`-factorizable. E. Reznichenko's 2023 example answers it negatively already for two factors; we
disprove `RecentProgress2.TkachenkoArbitraryProductRFactorizableGroupsRFactorizable` with the
family indexed by `Bool` whose members are his groups `G₂ = B(L(A])` and `H₂ = B(R[B))`
(`ReznichenkoExample.lean`). They are Lindelöf, hence `ℝ`-factorizable by Tkachenko's theorem, and
the product `∀ i : Bool, _` is isomorphic, as a topological group, to `G₂ × H₂`, which is not
`ℝ`-factorizable.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023), Theorem 5.
* O. Okunev, K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916.
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.
* A. Arhangel'skii, M. Tkachenko, *Topological Groups and Related Structures*, Atlantis Press,
  2008, Theorem 8.1.6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1572

universe u

/-- `ℝ`-factorizability is invariant under isomorphisms of groups that are homeomorphisms. -/
theorem isRFactorizableGroup_of_mulEquiv {G G' : Type u} [Group G] [Group G'] [TopologicalSpace G]
    [TopologicalSpace G'] (e : G ≃* G') (he : Continuous e) (he' : Continuous e.symm)
    (h : IsRFactorizableGroup G) : IsRFactorizableGroup G' := by
  intro f hf
  obtain ⟨H, _, _, π, g, hH, hT2, hsc, hπ, hs, hg, hfg⟩ := h (f ∘ e) (hf.comp he)
  refine ⟨H, inferInstance, inferInstance, π.comp e.symm.toMonoidHom, g, hH, hT2, hsc,
    hπ.comp he', hs.comp e.symm.surjective, hg, fun x => ?_⟩
  simpa using hfg (e.symm x)

/-- The arbitrary-product question has a negative answer, already for a family of two groups. -/
theorem disproved : ¬ TkachenkoArbitraryProductRFactorizableGroupsRFactorizable := by
  intro h
  obtain ⟨G, H, _, _, _, _, hG, hG2, -, -, hGR, hH, hH2, -, -, hHR, hGH, -⟩ :=
    FreeBoolean.exists_reznichenko_groups
  let F : Bool → Type := fun b => cond b G H
  let iG : ∀ b, Group (F b) := fun b => match b with
    | true => ‹Group G›
    | false => ‹Group H›
  let iT : ∀ b, TopologicalSpace (F b) := fun b => match b with
    | true => ‹TopologicalSpace G›
    | false => ‹TopologicalSpace H›
  have hF : ∀ b, IsTopologicalGroup (F b) ∧ T2Space (F b) ∧ IsRFactorizableGroup (F b) := by
    intro b
    cases b
    · exact ⟨hH, hH2, hHR⟩
    · exact ⟨hG, hG2, hGR⟩
  let e : (∀ b, F b) ≃* G × H :=
    { toFun := fun p => (p true, p false)
      invFun := fun q b => match b with
        | true => q.1
        | false => q.2
      left_inv := fun p => by funext b; cases b <;> rfl
      right_inv := fun q => rfl
      map_mul' := fun _ _ => rfl }
  have he : Continuous e := (continuous_apply true).prodMk (continuous_apply false)
  have he' : Continuous e.symm := continuous_pi fun b => by
    cases b
    · exact continuous_snd
    · exact continuous_fst
  exact hGH (isRFactorizableGroup_of_mulEquiv e he he' (h Bool F hF))

end TopologyByExample.OpenProblems.Solutions.TbeOp1572
