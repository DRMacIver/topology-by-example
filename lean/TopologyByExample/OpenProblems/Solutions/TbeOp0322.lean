/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Cover
public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Central

/-!
# A locally compact group with no embedding into a locally compact minimal group

The group `Cover` consists of matrices in `SL₂(ℝ)` equipped with a real lift of the
argument of the automorphy factor at `i`. Two one-parameter subgroups
satisfy a Weyl relation for positive real parameters. The fourth power of the corresponding
Weyl element generates a subgroup with noncompact closure. In a locally compact minimal
group the analogous cyclic closure must be compact, by the following steps.

* Analytic continuation of the Weyl relation shows that every continuous representation
  of the identity component into a complex Banach algebra kills the fourth power.
* Compact normal subgroups with NSS quotients and a first-order representation on the
  quotients show that this fourth power is central in the identity component.
* Minimality and a character coarsening argument give compact closure of every cyclic
  subgroup of the centre of the identity component.

This answers the subgroup question TBE-OP-0682, the retract questions TBE-OP-0322 and
TBE-OP-1578, and their Lie variants TBE-OP-2003 and TBE-OP-2865. The argument also
obstructs quotients admitting specified lifts of the root subgroups. It does not itself
settle the general quotient question TBE-OP-0888.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open QagtPartQ3 RecentProgress3Part1

variable {G M : Type} [Group G] [Group M]

private theorem map_weyl (f : G →* M) (x y : ℝ → G) (t : ℝ) :
    f (weyl x y t) = weyl (f ∘ x) (f ∘ y) t := by
  simp [weyl]

private theorem image_zpowers (f : G →* M) (x : G) :
    f '' (Subgroup.zpowers x : Set G) = (Subgroup.zpowers (f x) : Set M) := by
  ext y
  constructor
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hz
    exact Subgroup.mem_zpowers_iff.mpr ⟨n, (map_zpow _ _ _).symm⟩
  · intro hy
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    exact ⟨_, Subgroup.mem_zpowers_iff.mpr ⟨n, rfl⟩, map_zpow _ _ _⟩

variable [TopologicalSpace G] [TopologicalSpace M]

/-- The root relations and the noncompact cyclic closure preclude embedding into a locally
compact minimal group. -/
theorem no_embedding [LocallyCompactSpace G] [LocallyCompactSpace M]
    (p : RootPair G) (hM : IsMinimalGroup M) (i : G →* M) (hi : IsEmbedding i) : False := by
  have : IsTopologicalGroup M := hM.1
  have : T2Space M := hM.2.1
  have hx : Continuous (i ∘ p.x) := hi.continuous.comp p.continuous_x
  have hy : Continuous (i ∘ p.y) := hi.continuous.comp p.continuous_y
  have ha (s t : ℝ) : (i ∘ p.x) (s + t) = (i ∘ p.x) s * (i ∘ p.x) t := by
    simp [p.x_add]
  have hb (s t : ℝ) : (i ∘ p.y) (s + t) = (i ∘ p.y) s * (i ∘ p.y) t := by
    simp [p.y_add]
  have hc := compact_weyl_fourth hM hx hy ha hb (fun t ht => by
    simpa only [map_mul, map_inv, map_weyl] using congrArg i (p.weyl_mul t ht))
  apply p.unbounded
  rw [hi.isCompact_iff, ← (isClosedEmbedding_of_locallyCompact i hi).closure_image_eq,
    image_zpowers, map_pow, map_weyl]
  exact hc

/-- A continuous homomorphism from a locally compact minimal group cannot carry a pair of
one-parameter subgroups satisfying the positive Weyl relation to the designated root pair.
In particular an open quotient with these lifts cannot exist. -/
theorem no_lifted_roots [T2Space G] [LocallyCompactSpace M]
    (p : RootPair G) (hM : IsMinimalGroup M) (q : M →* G) (hq : Continuous q)
    {x y : ℝ → M} (hcx : Continuous x) (hcy : Continuous y)
    (ha : ∀ s t, x (s + t) = x s * x t) (hb : ∀ s t, y (s + t) = y s * y t)
    (hmul : ∀ t : ℝ, 0 < t → weyl x y t * (weyl x y 1)⁻¹ * weyl x y t = weyl x y (t ^ 2))
    (hx : q ∘ x = p.x) (hy : q ∘ y = p.y) : False := by
  have : IsTopologicalGroup M := hM.1
  have : T2Space M := hM.2.1
  have hc := compact_weyl_fourth hM hcx hcy ha hb hmul
  apply p.unbounded
  apply (hc.image hq).closure_of_subset
  rw [← hx, ← hy, ← map_weyl, ← map_pow, ← image_zpowers]
  exact image_mono subset_closure

/-- TBE-OP-0682. The cover does not embed into any locally compact minimal group. -/
theorem not_subgroup : ¬ DikranjanLocallyCompactGroupSubgroupOfLocallyCompactMinimal := by
  intro h
  obtain ⟨M, _, _, i, hm, _, hi⟩ := h Cover inferInstance inferInstance inferInstance
  exact no_embedding coverPair hm i hi

/-- TBE-OP-0322. A group retract would supply a forbidden embedding. -/
theorem not_retract : ¬ DikranjanLocallyCompactGroupRetractOfLocallyCompactMinimal := by
  intro h
  apply not_subgroup
  intro G _ _ hg ht hl
  obtain ⟨M, g, t, i, _, hm, hc, hi, -⟩ := h G hg ht hl
  exact ⟨M, g, t, i, hm, hc, hi⟩

/-- TBE-OP-1578. The equivalent retract formulation has the same obstruction. -/
theorem not_retract_rp : ¬ LocallyCompactGroupRetractOfMinimalLocallyCompactGroup := by
  intro h
  apply not_retract
  intro G _ _ hg ht hl
  obtain ⟨M, g, t, hm, hc, i, r, hi, hr, he⟩ := h G hg ht hl
  exact ⟨M, g, t, i, r, hm, hc, hi, hr, he⟩

/-- TBE-OP-2865. The group with lifted angle has no small subgroups. -/
theorem not_lie_retract : ¬ LieGroupRetractOfMinimalLocallyCompactGroup := by
  intro h
  obtain ⟨M, _, _, hm, _, i, _, hi, -⟩ :=
    h Cover inferInstance inferInstance inferInstance cover_nss
  exact no_embedding coverPair hm i hi

/-- TBE-OP-2003. Adding the Lie hypothesis on the ambient group cannot help. -/
theorem not_lie_retract_lie : ¬ LieGroupRetractOfMinimalLieGroup := by
  intro h
  apply not_lie_retract
  intro G _ _ hg ht hl hn
  obtain ⟨M, g, t, hm, hc, -, hr⟩ := h G hg ht hl hn
  exact ⟨M, g, t, hm, hc, hr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
