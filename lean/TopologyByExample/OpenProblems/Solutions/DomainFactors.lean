/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.FixedPointProducts
import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.DomainTheorySpaces
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers

/-!
# Fixed point products with a dense point in the second factor

Adjoin a point specializing to all old points in a space whose strict
specialization order admits a rank in the natural numbers. Iteration from the
new point has to stabilize. In a product with the real projective plane, the
first coordinate descends to the plane and the fixed point on the plane
leaves a fiber invariant.

Use the natural numbers with the upper topology for the failures of monotone
convergence, well-filteredness and sobriety.
Use the two-level noncoherent Alexandrov space for failure of coherence.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.DomainFactors

open TopologyByExample.FixedPointProducts FrontierMined

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem fixed_extension (rank : Y → ℕ)
    (h : ∀ a b, SpecLE a b → rank b ≤ rank a → a = b) :
    FixedPointProperty (ClosedExtension Y) := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  let s : Y → ClosedExtension Y := ClosedExtension.some
  let t : ClosedExtension Y := ClosedExtension.point
  have step (a : Y) (ha : s a ⤳ f (s a)) :
      ∃ b : Y, f (s a) = s b ∧ s b ⤳ f (s b) ∧ SpecLE b a := by
    cases he : f (s a) with
    | point => exact (ClosedExtension.not_some_specializes_point a (he ▸ ha)).elim
    | coe b =>
      have hb := ha
      rw [he] at hb
      have he' := hb.map hf
      rw [he] at he'
      exact ⟨b, rfl, he', specLE_iff_specializes.mpr
        (ClosedExtension.isEmbedding_some.isInducing.specializes_iff.mp hb)⟩
  cases he : f t with
  | point => exact ⟨t, he⟩
  | coe x =>
    have hp : ∃ n : ℕ, ∃ a, rank a = n ∧ s a ⤳ f (s a) := by
      have hs := (ClosedExtension.point_specializes (s x)).map hf
      change f t ⤳ f (s x) at hs
      rw [he] at hs
      exact ⟨rank x, x, rfl, hs⟩
    obtain ⟨a, ha, hstep⟩ := Nat.find_spec hp
    obtain ⟨b, hb, hb', hba⟩ := step a hstep
    have hab : rank a ≤ rank b := ha.trans_le (Nat.find_min' hp ⟨b, rfl, hb'⟩)
    exact ⟨s a, hb.trans (congrArg s (h b a hba hab))⟩

private theorem fixed_prod [T1Space X] (hx : FixedPointProperty X)
    (hy : FixedPointProperty (ClosedExtension Y)) :
    FixedPointProperty (X × ClosedExtension Y) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx'⟩ := hx.out (fun x ↦ (f (x, ClosedExtension.point)).1)
    (hf.fst.comp (continuous_id.prodMk continuous_const))
  obtain ⟨y, hy'⟩ := hy.out (fun y ↦ (f (x, y)).2)
    (hf.snd.comp (continuous_const.prodMk continuous_id))
  have he := (ClosedExtension.point_specializes y).map
    (hf.fst.comp (continuous_const (y := x) |>.prodMk continuous_id))
  exact ⟨(x, y), Prod.ext (he.eq.symm.trans hx') hy'⟩

private abbrev N := RealProjectivePlane × ClosedExtension NatUpperSpace
private abbrev K := RealProjectivePlane × ClosedExtension NonCoherentAlexandrovSpace

private theorem n_fixed : FixedPointProperty N := by
  have := RealProjectivePlane.t2Space
  apply fixed_prod PolishSpaces.realProjectivePlane_fixedPointProperty
  apply fixed_extension NatUpperSpace.val
  intro a b h h'
  exact NatUpperSpace.ext (le_antisymm (NatUpperSpace.specLE_iff.mp h) h')

private theorem k_fixed : FixedPointProperty K := by
  have := RealProjectivePlane.t2Space
  apply fixed_prod PolishSpaces.realProjectivePlane_fixedPointProperty
  apply fixed_extension (fun x ↦ if x.val.isLeft then 0 else 1)
  intro a b h h'
  rcases NonCoherentAlexandrovSpace.specLE_iff.mp h with h | ⟨ha, hb⟩
  · exact h
  have hn : ¬b.val.isLeft := by
    cases hval : b.val <;> simp_all
  simp [hn, ha] at h'

private theorem n_not_d : ¬DSpace N := by
  have := RealProjectivePlane.nonempty
  exact fun h ↦ NatUpperSpace.not_dSpace (ClosedExtension.dSpace_iff.mp (dSpace_prod_iff.mp h).2)

private theorem n_not_filtered : ¬WellFilteredSpace N := by
  have := RealProjectivePlane.nonempty
  exact fun _ ↦ NatUpperSpace.not_wellFilteredSpace (ClosedExtension.wellFilteredSpace_iff.mp
    (wellFilteredSpace_of_prod_right (X := RealProjectivePlane)))

private theorem n_not_sober : ¬SoberSpace N :=
  fun _ ↦ n_not_filtered wellFilteredSpace_of_soberSpace

private theorem k_not_coherent : ¬CoherentSpace K := by
  have := RealProjectivePlane.nonempty
  exact fun _ ↦ NonCoherentAlexandrovSpace.not_coherentSpace
    (ClosedExtension.coherentSpace_iff.mp (coherentSpace_of_prod_right (X := RealProjectivePlane)))


public section

/-- TBE-OP-8360. Fixed-point property, not torsion-free fundamental group, not well-filtered. -/
theorem op8360 : Curated100Frontier8360 := by
  exact ⟨N, inferInstance, n_fixed,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup,
    n_not_filtered⟩

/-- TBE-OP-8364. Fixed-point property, not aspherical, not well-filtered. -/
theorem op8364 : Curated100Frontier8364 := by
  exact ⟨N, inferInstance, n_fixed,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical,
    n_not_filtered⟩

/-- TBE-OP-8387. Fixed-point property, not sober, not torsion-free fundamental group. -/
theorem op8387 : Curated100Frontier8387 := by
  exact ⟨N, inferInstance, n_fixed,
    n_not_sober,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-8392. Fixed-point property, not aspherical, not sober. -/
theorem op8392 : Curated100Frontier8392 := by
  exact ⟨N, inferInstance, n_fixed,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical,
    n_not_sober⟩

/-- TBE-OP-8518. Fixed-point property, not aspherical, not $d$-space. -/
theorem op8518 : Curated100Frontier8518 := by
  exact ⟨N, inferInstance, n_fixed,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical,
    n_not_d⟩

/-- TBE-OP-8524. Fixed-point property, not $d$-space, not torsion-free fundamental group. -/
theorem op8524 : Curated100Frontier8524 := by
  exact ⟨N, inferInstance, n_fixed,
    n_not_d,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup⟩

/-- TBE-OP-8729. Fixed-point property, not aspherical, not coherent. -/
theorem op8729 : Curated100Frontier8729 := by
  exact ⟨K, inferInstance, k_fixed,
    not_aspherical_prod CWManifolds.realProjectivePlane_not_aspherical,
    k_not_coherent⟩

/-- TBE-OP-8731. Fixed-point property, not coherent, not torsion-free fundamental group. -/
theorem op8731 : Curated100Frontier8731 := by
  exact ⟨K, inferInstance, k_fixed,
    k_not_coherent,
    not_torsionFree_prod CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup⟩

end

end TopologyByExample.OpenProblems.Solutions.DomainFactors
