/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FinishCardinalityOrbits
public import TopologyByExample.Theorems.OrbitIntersections
import all TopologyByExample.Theorems.OrbitIntersections
import TopologyByExample.Wip.FinishCardinalityBoxes
import TopologyByExample.Theorems.VectorQuotient
import all TopologyByExample.Wip.FinishCardinalityOrbits
import all TopologyByExample.Theorems.OrbitRestrictions

/-!
# Counting orbit representatives by the countable chain condition

The translates of local π-bases give boxes. Regular open separation and
commutativity force disjointness. Finite tuple separation in the Kolmogorov
quotient forces bounded multiplicity even without commutativity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CountablePiCharacter X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)

include hccc

namespace OrbitRestrictions

variable [AbelianHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]

private theorem card_ccc
    (hsep : ∀ f g : X ≃ₜ X, MeetImages f g → ∀ x, Inseparable (f x) (g x)) :
    #X ≤ 𝔠 := by
  rcases isEmpty_or_nonempty X with he | he
  · exact mk_le_aleph0.trans aleph0_le_continuum
  obtain ⟨B, hb, hm⟩ := translates (X := X)
  apply total_of_meet hsep
  intro I f hi
  apply PiBounds.disjoint_boxes hccc (fun i n ↦ f i '' B n)
    (fun i n ↦ ⟨(f i).isOpenMap _ (hb n).1, (hb n).2.image (f i)⟩)
  intro i j hne
  by_contra! h
  exact hne (hi _ _ (hm _ _ fun n ↦ not_disjoint_iff.mp (h n)))

/-- The ccc bounds cardinality in the semi-Hausdorff case. -/
theorem semi_ccc [SemiHausdorffSpace X] : #X ≤ 𝔠 :=
  card_ccc hccc fun _ _ h x ↦ by rw [eq_of_meet h x]

/-- The ccc bounds cardinality in the semiregular case. -/
theorem semiregular_ccc [SemiregularSpace X] : #X ≤ 𝔠 := by
  apply card_ccc hccc
  intro f g h x
  have h' : MeetImages g f := fun U ho hn ↦ by rw [inter_comm]; exact h U ho hn
  exact inseparable_iff_forall_isOpen.mpr fun _ ho ↦
    ⟨mem_of_intersections h ho, mem_of_intersections h' ho⟩

end OrbitRestrictions

namespace OrbitIntersections

open KolmogorovQuotient

private theorem density_of_tuples [Countable (Quotient (homeoOrbitSetoid X))] {d : ℕ}
    (hs : SeparatesTuples (SeparationQuotient X) (d + 1)) : Cardinals.density X ≤ 𝔠 := by
  have hd : Dense (range (mkSection (X := X))) := by
    intro x
    apply mem_closure_iff.mpr
    intro U ho hx
    have hi := SeparationQuotient.mk_eq_mk.mp (mk_mkSection (SeparationQuotient.mk x))
    exact ⟨_, (hi.mem_open_iff ho).mpr hx, mem_range_self _⟩
  apply (Cardinals.density_le_of_dense hd).trans
  apply max_le aleph0_le_continuum
  apply mk_range_le.trans
  let q := Quotient.mk (homeoOrbitSetoid X) ∘ mkSection
  refine le_trans (b := #(Quotient (homeoOrbitSetoid X)) * 𝔠) ?_
    ((mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) le_rfl).trans_eq continuum_mul_self)
  apply mk_le_mk_mul_of_mk_preimage_le q
  intro a
  let S := q ⁻¹' {a}
  choose f hf using fun y : S ↦ Quotient.exact
    ((Quotient.out_eq a).trans (show q y.val = a from y.property).symm)
  obtain ⟨B, ho, hb⟩ := PiBounds.local_family a.out
  apply PiBounds.bounded_boxes hccc (fun i n ↦ f i '' B n) _ d
  · intro t ht
    by_contra! h
    let e : Fin (d + 1) ↪ t := (Fin.castLEEmb h).trans t.equivFin.symm.toEmbedding
    let p (i : Fin (d + 1)) := (e i).val
    have hp : Function.Injective p := Subtype.val_injective.comp e.injective
    obtain ⟨V, hv, hm, hem⟩ := hs _ (Subtype.val_injective.comp hp)
    let g (i : Fin (d + 1)) := SeparationQuotient.mk ∘ f (p i)
    have hg (i) : Continuous (g i) :=
      SeparationQuotient.continuous_mk.comp (f (p i)).continuous
    have hx : a.out ∈ ⋂ i, g i ⁻¹' V i := by
      apply mem_iInter.mpr
      intro i
      change SeparationQuotient.mk (f (p i) a.out) ∈ V i
      rw [hf, mk_mkSection]
      exact hm i
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hb _ (isOpen_iInter_of_finite fun i ↦ (hv i).preimage (hg i)) hx
    obtain ⟨z, hz⟩ := ht n
    apply hem
    refine ⟨SeparationQuotient.mk z, fun i ↦ ?_⟩
    obtain ⟨y, hy, rfl⟩ := hz (p i) (e i).property
    exact mem_iInter.mp (hn hy) i
  · intro i n
    obtain ⟨hop, hne⟩ := ho _ (mem_range_self n)
    exact ⟨(f i).isOpenMap _ hop, hne.image (f i)⟩

/-- The R₁ condition suffices to bound density for finitely many orbits. -/
theorem r1_ccc [R1Space X] [FinitelyManyOrbitsSpace X] : Cardinals.density X ≤ 𝔠 := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  exact density_of_tuples hccc (d := 1) pairs

variable [R0Space X] [FiniteDimensionalSpace X]

private theorem dimension_ccc [Countable (Quotient (homeoOrbitSetoid X))] :
    Cardinals.density X ≤ 𝔠 := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact density_of_tuples hccc (d := n + 1) (dimension (coveringDimLe_iff.mpr hn))

/-- A finite-dimensional R₀ space of countable π-character with finitely many
orbits and the ccc has density at most continuum. -/
theorem dimension_finite_ccc [FinitelyManyOrbitsSpace X] : Cardinals.density X ≤ 𝔠 := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  exact dimension_ccc hccc

/-- Open orbits also suffice, since the ccc bounds their number. -/
theorem dimension_open_ccc [OpenOrbitsSpace X] : Cardinals.density X ≤ 𝔠 := by
  let q := Quotient.mk (homeoOrbitSetoid X)
  have : Countable (Quotient (homeoOrbitSetoid X)) := by
    apply PiBounds.countable_index hccc (fun a ↦ {y | q y = a})
    · intro a
      have he : {y | q y = a} = {y | ∃ h : X ≃ₜ X, h a.out = y} := by
        ext y
        exact ⟨fun h ↦ Quotient.exact ((Quotient.out_eq a).trans (show q y = a from h).symm),
          fun h ↦ (Quotient.sound h).symm.trans (Quotient.out_eq a)⟩
      exact ⟨he.symm ▸ OpenOrbitsSpace.out a.out, a.out, Quotient.out_eq a⟩
    intro a b h
    exact disjoint_left.mpr fun y hy hz ↦ h ((show q y = a from hy).symm.trans hz)
  exact dimension_ccc hccc

end OrbitIntersections

end TopologyByExample
