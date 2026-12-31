/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsRefinement
public import TopologyByExample.Theorems.AlphaProductsCones

/-!
# Finite blade fans

An ideal supported on finitely many blades bounded away from the apex
has countably generated traces on countable sets. The height-one slice
of the original cone has an extra Cantor factor for recovering the
properties of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function Cardinal

namespace TopologyByExample.Alpha.Refinement

open CardinalCharacteristics UniformCone

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind}

/-- The ideal consists of subsets of finitely many blades bounded away from the apex. -/
def BladeIdeal (J : Order.Ideal (Set (UniformCone Y))) : Prop :=
  ∀ E : Set (UniformCone Y), E ∈ J ↔ ∃ ε > 0, ∃ F : Set Y, F.Finite ∧
    E ⊆ {z | ε ≤ height z ∧ Option.map Prod.fst z ∈ some '' F}

/-- Finite blade refinement preserves all five α-properties of the cone. -/
theorem preserve_blades {J : Order.Ideal (Set (UniformCone Y))} (hj : BladeIdeal J)
    (h : Space k (UniformCone Y)) : Space k (IdealRefinement J) := by
  refine preserve h fun D hd ↦ ?_
  let label : UniformCone Y → Option Y := Option.map Prod.fst
  let L := some ⁻¹' (label '' D)
  have hl : L.Countable := (hd.image label).preimage (Option.some_injective Y)
  obtain ⟨c, hc⟩ := countable_iff_exists_injOn.mp hl
  let E (j : ℕ) := {a ∈ L | c a = j}
  have he (j) : (E j).Finite := Set.Subsingleton.finite fun _ ha _ hb ↦
    hc ha.1 hb.1 (ha.2.trans hb.2.symm)
  let B (i : ℕ × ℕ) := {z : UniformCone Y |
    1 / ((i.2 : ℝ) + 1) ≤ height z ∧ label z ∈ some '' E i.1}
  refine ⟨ℕ × ℕ, B, mk_le_aleph0.trans_lt aleph0_lt_boundingNumber, fun i ↦
    (hj _).mpr ⟨1 / ((i.2 : ℝ) + 1), by positivity, E i.1, he _, Subset.rfl⟩, ?_⟩
  intro A ha
  obtain ⟨ε, hε, F, hF, hs⟩ := (hj _).mp ha
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨_, hF.image (fun a ↦ (c a, n)), fun z hz ↦ ?_⟩
  obtain ⟨ht, a, ha, he⟩ := hs hz.2
  have hm : a ∈ L := ⟨z, hz.1, he.symm⟩
  exact mem_iUnion₂.mpr ⟨(c a, n), ⟨a, ha, rfl⟩, hn.le.trans ht, a, ⟨hm, rfl⟩, he⟩

/-- If the auxiliary space can be split into two copies of itself,
one copy serves as a label and the other detects α₁ via the cylinder. -/
theorem blades_iff [FirstCountableTopology Y]
    {J : Order.Ideal (Set (UniformCone (X × Y)))} (hj : BladeIdeal J)
    (hy : HasNontrivialConvergentSequence Y) (e : Y × Y ≃ₜ Y) :
    Space k (IdealRefinement J) ↔ Space (coneRequirement k) X := by
  constructor
  · intro h
    let g : (X × Y) × Y ≃ₜ X × Y := (Homeomorph.prodAssoc X Y Y).trans
      ((Homeomorph.refl X).prodCongr e)
    refine (cylinder_iff hy).mp (reflect (isEmbedding_base.comp g.isEmbedding) hy ?_ h)
    intro E he
    obtain ⟨_, _, F, hf, hs⟩ := (hj _).mp he
    apply ((hf.preimage g.injective.injOn).image Prod.snd).subset
    rintro _ ⟨u, hu, rfl⟩
    obtain ⟨a, ha, he⟩ := (hs hu).2
    have ha' : a = g u := Option.some_injective _ he
    exact ⟨u, (show g u ∈ F from ha' ▸ ha), rfl⟩
  intro h
  refine preserve_blades hj (uniform_cone_iff.mpr ((cylinder_iff hy).mpr ?_))
  cases k <;> exact h

private theorem cantor_sequence : HasNontrivialConvergentSequence (ℕ → Bool) := by
  let u (i j : ℕ) := decide (i = j)
  refine ⟨u, fun _ ↦ false, fun i j he ↦ ?_, tendsto_pi_nhds.mpr fun j ↦ ?_⟩
  · simpa [u] using congrFun he j
  refine tendsto_const_nhds.congr' ((eventually_gt_atTop j).mono fun i hi ↦ ?_)
  simp [u, hi.ne']

/-- In particular the criterion applies to the Cantor space as auxiliary factor. -/
theorem cantor_blades_iff {J : Order.Ideal (Set (UniformCone (X × (ℕ → Bool))))}
    (hj : BladeIdeal J) : Space k (IdealRefinement J) ↔ Space (coneRequirement k) X := by
  let e := Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) Equiv.natSumNatEquivNat
  exact blades_iff hj cantor_sequence (Homeomorph.sumArrowHomeomorphProdArrow.symm.trans e)

end TopologyByExample.Alpha.Refinement
