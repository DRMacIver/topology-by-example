/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Defs
public import TopologyByExample.OpenProblems.Solutions.TbeOp3216.Weight

/-!
# `κ`-pseudocompactness through the Stone–Čech compactification

For an infinite cardinal `κ`, a space `P` is `κ`-pseudocompact (every continuous image in a
Tychonoff space of weight at most `κ` is compact) if and only if every nonempty intersection of
at most `κ` open subsets of `StoneCech P` meets the image of `P`. This is a theorem of T. Retta
(Czechoslovak Math. J. 43(118) (1993), Theorem 1; cited as Theorem 1.3 by M. Krupski,
arXiv:2211.13266, which was read; Retta's paper was not read), extending Hewitt's
characterization of pseudocompact spaces through `G_δ`-subsets of the Stone–Čech
compactification. We prove:

* `pseudocompactSpace_of_isKappaPseudocompact`: a `κ`-pseudocompact space is pseudocompact;
* `gKappaMeets_of_isKappaPseudocompact`: the forward direction of Retta's theorem;
* `isKappaPseudocompact_of_gKappaMeets`: the backward direction.

No separation axiom on `P` is needed for these statements. The proofs are standard-style
arguments written by the agents (separating a point of a `G_κ`-set by Urysohn functions into a
cube of weight at most `κ`; embedding a Tychonoff space of weight at most `κ` into a cube), not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologyByExample.OpenProblems TopologyByExample.OpenProblems.TkachukCpVol4
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3216

variable {P : Type} [TopologicalSpace P]

/-- A `κ`-pseudocompact space, for infinite `κ`, is pseudocompact. -/
theorem pseudocompactSpace_of_isKappaPseudocompact {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (h : IsKappaPseudocompact P κ) : PseudocompactSpace P := by
  refine ⟨fun f => ?_⟩
  have hc := h ℝ f inferInstance (topWeight_real_le.trans hκ) f.continuous
  exact ⟨hc.bddAbove, hc.bddBelow⟩

/-- Forward direction of Retta's theorem: for infinite `κ`, if `P` is `κ`-pseudocompact then
every nonempty `G_κ`-subset of `StoneCech P` meets the image of `P`. -/
theorem gKappaMeets_of_isKappaPseudocompact {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (h : IsKappaPseudocompact P κ) : GKappaMeets κ P := by
  rintro G ⟨𝒰, h𝒰o, h𝒰κ, rfl⟩ ⟨p, hp⟩
  have hu : ∀ U : 𝒰, ∃ u : StoneCech P → ℝ, Continuous u ∧ u p = 0 ∧ EqOn u 1 (U.val)ᶜ ∧
      ∀ q, u q ∈ Icc (0 : ℝ) 1 := fun U => by
    obtain ⟨u, hu, h0, h1, h01⟩ := exists_urysohn isClosed_singleton
      (h𝒰o U.val U.property).isClosed_compl
      (disjoint_singleton_left.2 (fun h' => h' (hp U.val U.property)))
    exact ⟨u, hu, h0 rfl, h1, h01⟩
  choose u hu hu0 hu1 hu01 using hu
  let F : StoneCech P → (𝒰 → unitInterval) := fun q U => ⟨u U q, hu01 U q⟩
  have hF : Continuous F := continuous_pi fun U => (hu U).subtype_mk _
  have hc : IsCompact (range (F ∘ stoneCechUnit)) :=
    h _ _ inferInstance (topWeight_pi_unitInterval_le hκ h𝒰κ)
      (hF.comp continuous_stoneCechUnit)
  have hsub : closure (range (stoneCechUnit : P → StoneCech P)) ⊆
      F ⁻¹' range (F ∘ stoneCechUnit) :=
    closure_minimal (by rintro _ ⟨x, rfl⟩; exact ⟨x, rfl⟩) (hc.isClosed.preimage hF)
  rw [denseRange_stoneCechUnit.closure_range] at hsub
  obtain ⟨x, hx⟩ := hsub (mem_univ p)
  refine ⟨x, fun U hU => ?_⟩
  by_contra hxU
  have h1 : u ⟨U, hU⟩ (stoneCechUnit x) = 1 := hu1 ⟨U, hU⟩ hxU
  have h2 : u ⟨U, hU⟩ (stoneCechUnit x) = u ⟨U, hU⟩ p :=
    congrArg Subtype.val (congrFun hx ⟨U, hU⟩)
  rw [h1, hu0] at h2
  exact one_ne_zero h2

/-- Backward direction of Retta's theorem: for infinite `κ`, if every nonempty `G_κ`-subset of
`StoneCech P` meets the image of `P`, then `P` is `κ`-pseudocompact. -/
theorem isKappaPseudocompact_of_gKappaMeets {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (h : GKappaMeets κ P) : IsKappaPseudocompact P κ := by
  intro Z _ g _ hZ hg
  obtain ⟨I, e, hI, he⟩ := exists_isEmbedding_pi_unitInterval hκ hZ
  have heg : Continuous (e ∘ g) := he.continuous.comp hg
  set F := stoneCechExtend heg
  have hF : Continuous F := continuous_stoneCechExtend heg
  have hFι : ∀ x, F (stoneCechUnit x) = e (g x) := fun x => stoneCechExtend_stoneCechUnit heg x
  have hrange : range F = e '' range g := by
    apply Subset.antisymm
    · rintro _ ⟨p, rfl⟩
      let V : I × ℕ → Set (StoneCech P) := fun j =>
        {q | dist (F q j.1) (F p j.1) < 1 / ((j.2 : ℝ) + 1)}
      have hG : IsGKappa κ (⋂₀ range V) := by
        refine ⟨range V, ?_, ?_, rfl⟩
        · rintro _ ⟨j, rfl⟩
          exact isOpen_lt ((continuous_apply j.1).comp hF |>.dist continuous_const)
            continuous_const
        · refine Cardinal.mk_range_le.trans ?_
          rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
          exact (mul_le_mul' hI hκ).trans (Cardinal.mul_eq_self hκ).le
      have hpG : p ∈ ⋂₀ range V := by
        rintro _ ⟨j, rfl⟩
        change dist (F p j.1) (F p j.1) < 1 / ((j.2 : ℝ) + 1)
        rw [dist_self]
        positivity
      obtain ⟨x, hx⟩ := h _ hG ⟨p, hpG⟩
      refine ⟨g x, ⟨x, rfl⟩, ?_⟩
      rw [← hFι]
      funext i
      refine eq_of_forall_dist_le fun ε hε => ?_
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      exact (hx (V (i, n)) ⟨(i, n), rfl⟩ : _).le.trans hn.le
    · rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
      exact ⟨stoneCechUnit x, hFι x⟩
  rw [he.isInducing.isCompact_iff, ← hrange]
  exact isCompact_range hF

end TopologyByExample.OpenProblems.Solutions.TbeOp3216
