/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactGeneration
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Algebra.SeparationQuotient.Basic

/-!
# Compact generation around a σ-compact abelian group

We use the convergence-in-measure topology underlying the Hartman–Mycielski construction.
For a compact set in a countable cover of the group, place its elements on shorter and
shorter subintervals. All these families together with the identity are compact, and their
products recover the copy of the original group supported on the whole unit interval.

This formalization was developed with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology MeasureTheory
open scoped Pointwise ENNReal
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

namespace TopologyByExample.OpenProblems.Solutions.AbelianCompactGeneration

private def Carrier (G : Type) := ℝ → G
private abbrev val {G : Type} (f : Carrier G) : ℝ → G := f
private abbrev carrierGroup {G : Type} [CommGroup G] : CommGroup (Carrier G) :=
  inferInstanceAs (CommGroup (ℝ → G))
attribute [local instance] carrierGroup

variable {G : Type} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]

private def ball (U : Set G) (r : ℝ) : Set (Carrier G) :=
  {f | volume {x | val f x ∉ U} < ENNReal.ofReal r}

private abbrev basis (G : Type) [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G] :
    GroupFilterBasis (Carrier G) where
  sets := {S | ∃ U ∈ 𝓝 (1 : G), ∃ r > (0 : ℝ), S = ball U r}
  nonempty := ⟨ball univ 1, univ, univ_mem, 1, zero_lt_one, rfl⟩
  inter_sets := by
    rintro _ _ ⟨U, hU, r, hr, rfl⟩ ⟨V, hV, t, ht, rfl⟩
    refine ⟨ball (U ∩ V) (min r t), ⟨_, inter_mem hU hV, _, lt_min hr ht, rfl⟩, ?_⟩
    intro f hf
    change volume {x | val f x ∉ U ∩ V} < _ at hf
    change volume {x | val f x ∉ U} < _ ∧ volume {x | val f x ∉ V} < _
    exact ⟨(measure_mono (s := {x | val f x ∉ U}) (t := {x | val f x ∉ U ∩ V})
      (fun _ hx huv => hx huv.1)).trans_lt
        (hf.trans_le (ENNReal.ofReal_le_ofReal (min_le_left _ _))),
      (measure_mono (s := {x | val f x ∉ V}) (t := {x | val f x ∉ U ∩ V})
        (fun _ hx huv => hx huv.2)).trans_lt
        (hf.trans_le (ENNReal.ofReal_le_ofReal (min_le_right _ _)))⟩
  one' := by
    rintro _ ⟨U, hU, r, hr, rfl⟩
    change volume {x : ℝ | (1 : G) ∉ U} < _
    simp [mem_of_mem_nhds hU, hr]
  mul' := by
    rintro _ ⟨U, hU, r, hr, rfl⟩
    obtain ⟨V, hV, hv⟩ := exists_nhds_one_split hU
    refine ⟨ball V (r/2), ⟨V, hV, _, by positivity, rfl⟩, ?_⟩
    rintro _ ⟨f, hf, g, hg, rfl⟩
    change volume {x | val f x * val g x ∉ U} < _
    calc
      _ ≤ volume ({x | val f x ∉ V} ∪ {x | val g x ∉ V}) := by
        apply measure_mono
        intro x hx
        by_cases hfx : val f x ∈ V
        · exact Or.inr fun hgx => hx (hv _ hfx _ hgx)
        · exact Or.inl hfx
      _ ≤ _ := measure_union_le _ _
      _ < _ := ENNReal.add_lt_add hf hg
      _ = _ := by rw [← ENNReal.ofReal_add (by positivity) (by positivity), add_halves]
  inv' := by
    rintro _ ⟨U, hU, r, hr, rfl⟩
    have hv : (fun g : G => g⁻¹) ⁻¹' U ∈ 𝓝 1 := by
      apply continuous_inv.continuousAt.preimage_mem_nhds
      simpa using hU
    exact ⟨_, ⟨_, hv, r, hr, rfl⟩, fun _ hf => hf⟩
  conj' := by
    rintro f _ ⟨U, hU, r, hr, rfl⟩
    refine ⟨_, ⟨U, hU, r, hr, rfl⟩, ?_⟩
    intro g hg
    simpa [mul_comm f g] using hg

private abbrev carrierSpace : TopologicalSpace (Carrier G) := (basis G).topology
attribute [local instance] carrierSpace
private theorem carrierTopGroup : IsTopologicalGroup (Carrier G) := (basis G).isTopologicalGroup
attribute [local instance] carrierTopGroup

private noncomputable def put (I : Set ℝ) : G →* Carrier G := by
  classical
  exact {
    toFun := fun g x => if x ∈ I then g else 1
    map_one' := by funext x; change (if x ∈ I then (1 : G) else 1) = 1; simp
    map_mul' := fun g h => by
      funext x
      change (if x ∈ I then g * h else 1) =
        (if x ∈ I then g else 1) * (if x ∈ I then h else 1)
      by_cases hx : x ∈ I <;> simp [hx] }

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem put_val (I : Set ℝ) (g : G) (x : ℝ) [Decidable (x ∈ I)] :
    val (put I g) x = if x ∈ I then g else 1 := by
  classical
  change (@ite G (x ∈ I) (Classical.propDecidable _) g 1) = _
  split_ifs <;> rfl

private theorem continuous_put (I : Set ℝ) : Continuous (put (G := G) I) := by
  classical
  apply continuous_of_continuousAt_one
  rw [ContinuousAt, map_one]
  apply (basis G).nhds_one_hasBasis.tendsto_right_iff.mpr
  rintro _ ⟨U, hU, r, hr, rfl⟩
  filter_upwards [hU] with g hg
  change volume {x | val (put I g) x ∉ U} < _
  have hbad : {x | val (put I g) x ∉ U} = ∅ := by
    ext x
    by_cases hx : x ∈ I <;> simp [put_val, hx, hg, mem_of_mem_nhds hU]
  simp [hbad, hr]

private theorem inducing_put_unit : IsInducing (put (G := G) (Ico 0 1)) := by
  classical
  rw [IsTopologicalGroup.isInducing_iff_nhds_one]
  apply le_antisymm
  · apply Filter.map_le_iff_le_comap.mp
    simpa only [ContinuousAt, Filter.Tendsto, map_one] using
      (continuous_put (G := G) (Ico 0 1)).continuousAt (x := 1)
  · intro U hU
    apply Filter.mem_comap.mpr
    refine ⟨ball U 1, (basis G).mem_nhds_one ⟨U, hU, 1, zero_lt_one, rfl⟩, ?_⟩
    intro g hg
    by_contra h
    change volume {x | val (put (Ico 0 1) g) x ∉ U} < ENNReal.ofReal 1 at hg
    have he : {x | val (put (Ico 0 1) g) x ∉ U} = Ico 0 1 := by
      ext x
      change (val (put (Ico 0 1) g) x ∉ U) ↔ x ∈ Ico (0 : ℝ) 1
      rw [put_val]
      split_ifs with hx <;> simp_all only [not_true_eq_false, not_false_eq_true, mem_of_mem_nhds hU]
    simp [he, Real.volume_Ico] at hg

/-- A countable union of compact sets is compact after adjoining a point if every
neighborhood of that point contains all but finitely many of the compact sets. -/
private theorem compact_insert_iUnion {X : Type} [TopologicalSpace X] (x : X) (s : ℕ → Set X)
    (hc : ∀ n, IsCompact (s n))
    (ht : ∀ U ∈ 𝓝 x, ∀ᶠ n in atTop, s n ⊆ U) : IsCompact (insert x (⋃ n, s n)) := by
  classical
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcover
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (mem_insert _ _))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ht (U i) ((hU i).mem_nhds hi))
  have hsmall := (Finset.range N).isCompact_biUnion (fun n _ => hc n)
  obtain ⟨T, hT⟩ := hsmall.elim_finite_subcover U hU (by
    intro y hy
    obtain ⟨n, _, hyn⟩ := mem_iUnion₂.mp hy
    exact hcover (mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, hyn⟩)))
  refine ⟨insert i T, ?_⟩
  intro y hy
  rcases hy with rfl | hy
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨n, hyn⟩ := mem_iUnion.mp hy
  by_cases hn : n < N
  · obtain ⟨a, ha, hya⟩ := mem_iUnion₂.mp (hT (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hn, hyn⟩))
    exact mem_iUnion₂.mpr ⟨a, Finset.mem_insert_of_mem ha, hya⟩
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hN n (by omega) hyn⟩

private noncomputable def cell (n k : ℕ) := Ico ((k : ℝ) / (n + 1)) ((k + 1 : ℝ) / (n + 1))

private theorem volume_cell (n k : ℕ) : volume (cell n k) = ENNReal.ofReal (1 / (n + 1)) := by
  rw [cell, Real.volume_Ico, ← sub_div]
  congr 2
  ring

omit [IsTopologicalGroup G] in
private theorem put_cell_small {U : Set G} (hU : U ∈ 𝓝 1) {r : ℝ} (hr : 0 < r) :
    ∀ᶠ n : ℕ in atTop, ∀ (k : ℕ) (g : G), put (cell n k) g ∈ ball U r := by
  classical
  filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hr] with n hn k g
  change volume {x | val (put (cell n k) g) x ∉ U} < ENNReal.ofReal r
  apply lt_of_le_of_lt (measure_mono (t := cell n k) ?_)
  · rw [volume_cell, ENNReal.ofReal_lt_ofReal_iff hr]
    exact hn
  · intro x hx
    by_contra hx'
    exact hx (by simpa only [put_val, ite_eq_right hx'] using mem_of_mem_nhds hU)

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem prod_put_cell (n : ℕ) (g : G) :
    ∏ i : Fin (n + 1), put (cell n i) g = put (Ico 0 1) g := by
  classical
  funext x
  let ev : Carrier G →* G := {
    toFun := fun f => val f x
    map_one' := rfl
    map_mul' := fun _ _ => rfl }
  change ev (∏ i : Fin (n + 1), put (cell n i) g) = val (put (Ico 0 1) g) x
  rw [map_prod, put_val]
  have hpos : 0 < (n : ℝ) + 1 := by positivity
  have hcell (i : Fin (n + 1)) : x ∈ cell n i ↔
      (i.val : ℝ) ≤ x * (n + 1) ∧ x * (n + 1) < i.val + 1 := by
    exact and_congr (div_le_iff₀ hpos) (lt_div_iff₀ hpos)
  split_ifs with hx
  · have hnon : 0 ≤ x * (n + 1) := mul_nonneg hx.1 hpos.le
    have hlt : x * (n + 1) < ((n + 1 : ℕ) : ℝ) := by
      simpa using mul_lt_mul_of_pos_right hx.2 hpos
    let i : Fin (n + 1) := ⟨⌊x * (n + 1)⌋₊, (Nat.floor_lt' (by omega)).mpr hlt⟩
    have hh : x ∈ cell n i :=
      (hcell i).mpr ⟨Nat.floor_le hnon, Nat.lt_floor_add_one _⟩
    rw [Finset.prod_eq_single_of_mem i (Finset.mem_univ i)]
    · exact (put_val _ _ _).trans (ite_eq_left hh)
    · intro j _ hji
      have hj : x ∉ cell n j := fun h =>
        hji (Fin.ext ((Nat.floor_eq_iff hnon).mpr ((hcell j).mp h)).symm)
      exact (put_val _ _ _).trans (ite_eq_right hj)
  · apply Finset.prod_eq_one
    intro i _
    have hj : x ∉ cell n i := by
      intro h
      obtain ⟨h1, h2⟩ := (hcell i).mp h
      have hi' : (i.val : ℝ) + 1 ≤ (n : ℝ) + 1 := by exact_mod_cast (by omega : i.val + 1 ≤ n + 1)
      apply hx
      exact ⟨nonneg_of_mul_nonneg_left ((Nat.cast_nonneg _).trans h1) hpos,
        lt_of_mul_lt_mul_right (by simpa using h2.trans_le hi' : x * (n + 1) < 1 * (n + 1)) hpos.le⟩
    exact (put_val _ _ _).trans (ite_eq_right hj)

/-- Every σ-compact Hausdorff abelian group is a topological subgroup of a compactly
generated Hausdorff abelian group (TBE-OP-3577). -/
theorem abelianSigmaCompactGroupEmbedsInCompactlyGeneratedAbelian :
    AbelianSigmaCompactGroupEmbedsInCompactlyGeneratedAbelian := by
  classical
  intro G _ _ hG hT hσ
  obtain ⟨K, hc, hcov⟩ := SigmaCompactSpace.exists_compact_covering (X := G)
  let layer (n : ℕ) : Set (Carrier G) := ⋃ i : Fin (n + 1), put (cell n i) '' K n
  have hlayer (n : ℕ) : IsCompact (layer n) := isCompact_iUnion fun i =>
    (hc n).image (continuous_put (cell n i))
  let S := insert (1 : Carrier G) (⋃ n, layer n)
  have hS : IsCompact S := by
    apply compact_insert_iUnion _ _ hlayer
    intro W hW
    obtain ⟨_, ⟨U, hU, r, hr, rfl⟩, hsub⟩ := (basis G).nhds_one_hasBasis.mem_iff.mp hW
    filter_upwards [put_cell_small hU hr] with n hn
    intro x hx
    obtain ⟨i, g, _, rfl⟩ := mem_iUnion.mp hx
    exact hsub (hn i g)
  let q : Carrier G →* SeparationQuotient (Carrier G) := SeparationQuotient.mkMonoidHom
  let H := Subgroup.closure (q '' S)
  let f := q.comp (put (G := G) (Ico 0 1))
  have hf (g : G) : f g ∈ H := by
    obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hcov g
    change q (put (Ico 0 1) g) ∈ H
    rw [← prod_put_cell n g, map_prod]
    apply H.prod_mem
    intro i _
    apply Subgroup.subset_closure
    refine ⟨_, mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, ?_⟩), rfl⟩
    exact mem_iUnion.mpr ⟨i, g, hn, rfl⟩
  have hEmb : IsEmbedding f :=
    (SeparationQuotient.isInducing_mk.comp (inducing_put_unit (G := G))).isEmbedding
  refine ⟨H, inferInstance, inferInstance, f.codRestrict H hf, inferInstance, inferInstance,
    CompactGeneration.compactlyGenerated_closure (hS.image SeparationQuotient.continuous_mk), ?_⟩
  exact IsEmbedding.subtypeVal.of_comp_iff.mp hEmb

end TopologyByExample.OpenProblems.Solutions.AbelianCompactGeneration
