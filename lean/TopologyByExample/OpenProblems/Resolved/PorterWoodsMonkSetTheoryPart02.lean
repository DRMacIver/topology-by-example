/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster, Lucas Wiman
-/
module

import Mathlib.Algebra.Order.Chebyshev
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.MeasureTheory.Measure.Haar.OfBasis
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.Prod
public import Mathlib.Topology.Algebra.FilterBasis
import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Algebra.SeparationQuotient.Basic
import Mathlib.Topology.MetricSpace.Closeds
public import TopologyByExample.Theorems.Consolidated.GeneralLayer023
import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
import TopologyByExample.OpenProblems.Resolved.Helpers.FreeBoolean
public import TopologyByExample.OpenProblems.Resolved.PorterWoodsMonkSetTheory

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.PorterWoodsMonkSetTheoryPart02`

Consolidated from 13 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp3956.lean
section _Consolidated_001

/-!
# Resolution of TBE-OP-3956

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Topology Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3956

/-- The semidirect product `G^ℤ ⋊ ℤ` with the shift action. -/
def W (G : Type) := (ℤ → G) × ℤ

variable {G : Type} [Group G]

instance : Mul (W G) := ⟨fun p q => ((fun n => p.1 n * q.1 (n + p.2)), p.2 + q.2)⟩
instance : One (W G) := ⟨((fun _ => 1 : ℤ → G), (0 : ℤ))⟩
instance : Inv (W G) := ⟨fun p => ((fun n => (p.1 (n - p.2))⁻¹), -p.2)⟩

theorem mul_def (p q : W G) :
    p * q = (((fun n => p.1 n * q.1 (n + p.2)), p.2 + q.2) : (ℤ → G) × ℤ) := rfl
theorem one_def : (1 : W G) = (((fun _ => 1 : ℤ → G), (0 : ℤ)) : (ℤ → G) × ℤ) := rfl
theorem inv_def (p : W G) : p⁻¹ = (((fun n => (p.1 (n - p.2))⁻¹), -p.2) : (ℤ → G) × ℤ) := rfl

instance : Group (W G) where
  mul_assoc a b c := by
    change (_ : (ℤ → G) × ℤ) = _
    refine Prod.ext ?_ ?_
    · funext n
      change a.1 n * b.1 (n + a.2) * c.1 (n + (a.2 + b.2)) =
        a.1 n * (b.1 (n + a.2) * c.1 (n + a.2 + b.2))
      rw [mul_assoc, add_assoc]
    · change a.2 + b.2 + c.2 = a.2 + (b.2 + c.2)
      rw [add_assoc]
  one_mul a := by
    change (_ : (ℤ → G) × ℤ) = a
    refine Prod.ext ?_ ?_
    · funext n
      change 1 * a.1 (n + 0) = a.1 n
      simp only [add_zero, one_mul]
    · change 0 + a.2 = a.2
      simp only [zero_add]
  mul_one a := by
    change (_ : (ℤ → G) × ℤ) = a
    refine Prod.ext ?_ ?_
    · funext n
      change a.1 n * 1 = a.1 n
      simp only [mul_one]
    · change a.2 + 0 = a.2
      simp only [add_zero]
  inv_mul_cancel a := by
    change (_ : (ℤ → G) × ℤ) = ((fun _ => 1 : ℤ → G), (0 : ℤ))
    refine Prod.ext ?_ ?_
    · funext n
      change (a.1 (n - a.2))⁻¹ * a.1 (n + -a.2) = 1
      rw [← sub_eq_add_neg]; simp only [inv_mul_cancel]
    · change -a.2 + a.2 = 0
      simp only [neg_add_cancel]

variable [TopologicalSpace G]

instance : TopologicalSpace (W G) := inferInstanceAs (TopologicalSpace ((ℤ → G) × ℤ))

instance [T2Space G] : T2Space (W G) := inferInstanceAs (T2Space ((ℤ → G) × ℤ))

omit [Group G] in
/-- Continuity of `(k, x) ↦ x (n + k)`. -/
theorem continuous_shiftEval (n : ℤ) (s : ℤ → ℤ) :
    Continuous (fun p : ℤ × (ℤ → G) => p.2 (n + s p.1)) :=
  continuous_prod_of_discrete_left.2 fun a => continuous_apply (n + s a)

instance [IsTopologicalGroup G] : IsTopologicalGroup (W G) where
  continuous_mul := by
    change Continuous (fun pq : ((ℤ → G) × ℤ) × ((ℤ → G) × ℤ) =>
      (((fun n => pq.1.1 n * pq.2.1 (n + pq.1.2)), pq.1.2 + pq.2.2) : (ℤ → G) × ℤ))
    refine Continuous.prodMk (continuous_pi fun n => ?_) ?_
    · refine (continuous_apply n |>.comp (continuous_fst.comp continuous_fst)).mul ?_
      exact (continuous_shiftEval (G := G) n id).comp
        ((continuous_snd.comp continuous_fst).prodMk (continuous_fst.comp continuous_snd))
    · exact (continuous_snd.comp continuous_fst).add (continuous_snd.comp continuous_snd)
  continuous_inv := by
    change Continuous (fun p : (ℤ → G) × ℤ =>
      (((fun n => (p.1 (n - p.2))⁻¹), -p.2) : (ℤ → G) × ℤ))
    refine Continuous.prodMk (continuous_pi fun n => ?_) continuous_snd.neg
    refine Continuous.inv ?_
    have := (continuous_shiftEval (G := G) n (fun k => -k)).comp
        (continuous_snd.prodMk continuous_fst)
    simp only [sub_eq_add_neg]; exact this

/-- Embedding `G → W G` in coordinate `0`. -/
def e : G →* W G where
  toFun g := (((Pi.mulSingle (0 : ℤ) g : ℤ → G), (0 : ℤ)) : (ℤ → G) × ℤ)
  map_one' := by
    change ((((Pi.mulSingle (0 : ℤ) (1 : G) : ℤ → G), (0 : ℤ)) : (ℤ → G) × ℤ)) =
      ((fun _ => 1 : ℤ → G), (0 : ℤ))
    simp only [Pi.mulSingle_one, Prod.mk.injEq, and_true]; rfl
  map_mul' g h := by
    change (_ : (ℤ → G) × ℤ) = (((fun n => (Pi.mulSingle (0 : ℤ) g : ℤ → G) n *
      (Pi.mulSingle (0 : ℤ) h : ℤ → G) (n + 0)), 0 + 0) : (ℤ → G) × ℤ)
    refine Prod.ext ?_ ?_
    · funext n; simp only [Pi.mulSingle_mul, Pi.mul_apply, add_zero]
    · simp only [add_zero]

/-- The shift generator. -/
def t : W G := (((fun _ => 1 : ℤ → G), (1 : ℤ)) : (ℤ → G) × ℤ)

/-- Embedding a function at shift `0`. -/
def emb0 (x : ℤ → G) : W G := ((x, (0 : ℤ)) : (ℤ → G) × ℤ)

omit [TopologicalSpace G] in
theorem conj_t (x : ℤ → G) : t * emb0 x * t⁻¹ = emb0 (fun n => x (n + 1)) := by
  change (_ : (ℤ → G) × ℤ) = (_ : (ℤ → G) × ℤ)
  refine Prod.ext ?_ ?_
  · funext n
    change 1 * x (n + 1) * (1 : G)⁻¹ = x (n + 1)
    simp only [one_mul, inv_one, mul_one]
  · change (1 : ℤ) + 0 + -1 = 0
    simp only [add_zero, Int.reduceNeg, add_neg_cancel]

omit [TopologicalSpace G] in
theorem shift_mem (S : Subgroup (W G)) (ht : t ∈ S) (x : ℤ → G) (hx : emb0 x ∈ S) (k : ℕ) :
    emb0 (fun n => x (n + k)) ∈ S := by
  induction k with
  | zero => simpa only [CharP.cast_eq_zero, add_zero] using hx
  | succ k ih =>
    have := S.mul_mem (S.mul_mem ht ih) (S.inv_mem ht)
    rw [conj_t] at this
    convert this using 3
    push_cast; ring_nf

open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory in
/-- Verified resolution of TBE-OP-3956. -/
public theorem proved : SigmaCompactGroupEmbedsInCompactlyGenerated := by
  intro G _ _ hG hT2 hσ
  let C : ℕ → Set G := compactCovering G
  let box : Set (ℤ → G) := Set.pi univ (fun n => insert 1 (C n.toNat))
  let K : Set (W G) := insert t (emb0 '' box)
  let S := Subgroup.closure K
  have htS : t ∈ S := Subgroup.subset_closure (mem_insert _ _)
  have hsingle : ∀ (m : ℕ) (g : G), g ∈ C m → emb0 (Pi.mulSingle (m : ℤ) g) ∈ S := by
    intro m g hg
    refine Subgroup.subset_closure (mem_insert_of_mem _ ⟨_, ?_, rfl⟩)
    intro n _
    by_cases h : n = m
    · subst h; simp only [Int.toNat_natCast, Pi.mulSingle_eq_same, mem_insert_iff, hg, or_true]
    · simp only [Pi.mulSingle_eq_of_ne h, mem_insert_iff, true_or]
  have he : ∀ g, e g ∈ S := by
    intro g
    obtain ⟨m, hm⟩ := mem_iUnion.1 (by rw [iUnion_compactCovering]; trivial : g ∈ ⋃ n, C n)
    have := shift_mem S htS _ (hsingle m g hm) m
    convert this using 1
    change (_ : (ℤ → G) × ℤ) = (_ : (ℤ → G) × ℤ)
    refine Prod.ext ?_ rfl
    funext n
    change (Pi.mulSingle (0 : ℤ) g : ℤ → G) n = (Pi.mulSingle (m : ℤ) g : ℤ → G) (n + m)
    simp only [Pi.mulSingle_apply, add_eq_right]
  have hemb0 : Continuous (emb0 : (ℤ → G) → W G) := by
    change Continuous (fun x : ℤ → G => ((x, (0 : ℤ)) : (ℤ → G) × ℤ))
    exact continuous_id.prodMk continuous_const
  have hecont : Continuous (e : G → W G) := by
    change Continuous (fun g : G => (((Pi.mulSingle (0 : ℤ) g : ℤ → G), (0 : ℤ)) : (ℤ → G) × ℤ))
    exact (continuous_mulSingle (A := fun _ : ℤ => G) 0).prodMk continuous_const
  let f : G →* S := (e).codRestrict S he
  refine ⟨S, inferInstance, inferInstance, f, inferInstance, inferInstance, ?_, ?_⟩
  · refine ⟨((↑) : S → W G) ⁻¹' K, ?_, ?_⟩
    · rw [Subtype.isCompact_iff, image_preimage_eq_inter_range, Subtype.range_coe,
        inter_eq_left.2 Subgroup.subset_closure]
      exact ((isCompact_univ_pi (X := fun _ : ℤ => G) fun n =>
        (isCompact_compactCovering G _).insert 1).image
        hemb0).insert t
    · intro H h1 hmul hinv hK
      let T : Subgroup S :=
        { carrier := H, one_mem' := h1, mul_mem' := fun ha hb => hmul _ ha _ hb,
          inv_mem' := fun ha => hinv _ ha }
      have hle : Subgroup.closure (((↑) : S → W G) ⁻¹' K) ≤ T := (Subgroup.closure_le T).2 hK
      rw [Subgroup.closure_closure_coe_preimage] at hle
      exact eq_univ_of_forall fun x => hle (Subgroup.mem_top x)
  · refine Function.LeftInverse.isEmbedding (f := fun s : S => (s : W G).1 0) (g := f) ?_ ?_ ?_
    · intro g
      change (Pi.mulSingle (0 : ℤ) g : ℤ → G) 0 = g
      simp only [Pi.mulSingle_eq_same]
    · show Continuous (fun s : S => ((s : W G) : (ℤ → G) × ℤ).1 0)
      exact (continuous_apply 0).comp (continuous_fst.comp continuous_subtypeVal)
    · exact hecont.subtype_mk _

end TopologyByExample.OpenProblems.Solutions.TbeOp3956

end _Consolidated_001

-- Source: AbelianCompactGeneration.lean
section _Consolidated_002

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
    simp only [mem_of_mem_nhds hU, not_true_eq_false, ofPred_false, measure_empty,
        ENNReal.ofReal_pos, hr]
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
      simpa only [inv_one] using hU
    exact ⟨_, ⟨_, hv, r, hr, rfl⟩, fun _ hf => hf⟩
  conj' := by
    rintro f _ ⟨U, hU, r, hr, rfl⟩
    refine ⟨_, ⟨U, hU, r, hr, rfl⟩, ?_⟩
    intro g hg
    simpa only [mul_inv_cancel_comm, preimage_id'] using hg

private abbrev carrierSpace : TopologicalSpace (Carrier G) := (basis G).topology
attribute [local instance] carrierSpace
private theorem carrierTopGroup : IsTopologicalGroup (Carrier G) := (basis G).isTopologicalGroup
attribute [local instance] carrierTopGroup

private noncomputable def put (I : Set ℝ) : G →* Carrier G := by
  classical
  exact {
    toFun := fun g x => if x ∈ I then g else 1
    map_one' := by funext x; change (if x ∈ I then (1 : G) else 1) = 1; simp only [ite_self]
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
  simp only [hbad, measure_empty, ENNReal.ofReal_pos, hr]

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
    simp only [he, Real.volume_Ico, sub_zero, ENNReal.ofReal_one, lt_self_iff_false] at hg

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
      simpa only [Nat.cast_add, Nat.cast_one, one_mul] using mul_lt_mul_of_pos_right hx.2 hpos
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
        lt_of_mul_lt_mul_right (by simpa only [one_mul] using h2.trans_le hi') hpos.le⟩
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

end
end _Consolidated_002

-- Source: TbeOp0769/Fibres.lean
section _Consolidated_003

/-!
# TBE-OP-0769. Proper ideals from vertical sections

For an arbitrary set L of base points we take the ideal generated by Borel sets
whose sections above L have Lebesgue measure zero. A condition has a refinement
on one fibre. On that fibre a countable subfamily of any dense set suffices
for predensity, by σ-finiteness. No regularity of L is required.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0769

open Set Function Filter Topology
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.OrdinalCombinatorics

open MeasureTheory TopologicalSpace

variable {Z : Type} [MeasurableSpace Z] {L S T : Set Z}

/-- Sets covered by a Borel set null on all fibres over the designated points. -/
def fibres (L : Set Z) : Set (Set (Z × ℝ)) :=
  {A | ∃ B, MeasurableSet B ∧ A ⊆ B ∧ ∀ z ∈ L, volume (Prod.mk z ⁻¹' B) = 0}

private theorem null_section {A : Set (Z × ℝ)} (hA : A ∈ fibres L) {z} (hz : z ∈ L) :
    volume (Prod.mk z ⁻¹' A) = 0 := by
  obtain ⟨_, _, h, hB⟩ := hA
  exact measure_mono_null (preimage_mono h) (hB z hz)

private theorem fibres_of_null {A : Set (Z × ℝ)} (ha : MeasurableSet A)
    (h : ∀ z ∈ L, volume (Prod.mk z ⁻¹' A) = 0) : A ∈ fibres L :=
  ⟨A, ha, Subset.rfl, h⟩

/-- An inseparable pair of base sets yields a nontrivial generated ideal. -/
theorem nontrivial_generated
    (h : ∀ C : Set Z, MeasurableSet C → S ⊆ C → Disjoint T C → False) :
    univ ∉ generated (fibres S) (fibres T) := by
  rintro ⟨A, ⟨B, hb, hab, hs⟩, F, hf, hc⟩
  let C := {z | volume (Prod.mk z ⁻¹' B) = 0}
  refine h C ((measurableSet_singleton 0).preimage
    (measurable_measure_prodMk_left (ν := volume) hb)) (fun z hz => hs z hz) ?_
  refine Set.disjoint_left.mpr fun z hz hz' => ?_
  have hcov : (univ : Set ℝ) ⊆ (Prod.mk z ⁻¹' B) ∪ (Prod.mk z ⁻¹' F) :=
    fun y _ => (hc (show (z, y) ∈ univ from trivial)).imp_left (fun h => hab h)
  have hzero := measure_mono_null hcov (measure_union_null hz' (null_section hf hz))
  simp only [measure_univ_of_isAddLeftInvariant, ENNReal.top_ne_zero] at hzero

/-- Splitting a Borel cylinder along a Borel separator makes it small in the join. -/
theorem cylinder_small {H C : Set Z} (hh : MeasurableSet H) (hc : MeasurableSet C)
    (hs : S ∩ H ⊆ C) (ht : Disjoint T C) :
    Prod.fst ⁻¹' H ∈ generated (fibres S) (fibres T) := by
  refine ⟨Prod.fst ⁻¹' (H \ C), fibres_of_null ((hh.diff hc).preimage measurable_fst) ?_,
    Prod.fst ⁻¹' (H ∩ C), fibres_of_null ((hh.inter hc).preimage measurable_fst) ?_, ?_⟩
  · intro z hz
    exact measure_mono_null (fun _ hy => (hy.2 (hs ⟨hz, hy.1⟩)).elim) measure_empty
  · intro z hz
    exact measure_mono_null (fun _ hy => (Set.disjoint_left.mp ht hz hy.2).elim) measure_empty
  · intro x hx
    by_cases h : x.1 ∈ C
    · exact Or.inr ⟨hx, h⟩
    · exact Or.inl ⟨hx, h⟩

variable [TopologicalSpace Z] [BorelSpace Z]

/-- A nonempty base set gives a nontrivial Borel-generated σ-ideal. -/
theorem fibres_ideal (hl : L.Nonempty) : IsBorelSigmaIdeal (fibres L) := by
  refine ⟨⟨fibres_of_null MeasurableSet.empty (by simp), ?_, ?_, ?_⟩, ?_⟩
  · obtain ⟨z, hz⟩ := hl
    intro h
    have := null_section h hz
    simp only [preimage_univ, measure_univ_of_isAddLeftInvariant, ENNReal.top_ne_zero] at this
  · rintro A B ⟨C, hc, hbc, h⟩ hab
    exact ⟨C, hc, hab.trans hbc, h⟩
  · intro f hf
    choose g hg hsub hn using hf
    refine ⟨⋃ n, g n, MeasurableSet.iUnion hg, iUnion_mono hsub, ?_⟩
    intro z hz
    rw [preimage_iUnion]
    exact measure_iUnion_null fun n => hn n z hz
  · rintro A ⟨B, hb, hab, hn⟩
    exact ⟨B, borel_iff.mpr hb, fibres_of_null hb hn, hab⟩

/-- The fibre ideals contain every singleton. -/
theorem singleton_small [T1Space Z] (L : Set Z) (p : Z × ℝ) : {p} ∈ fibres L := by
  refine fibres_of_null (measurableSet_singleton p) fun z _ => ?_
  exact measure_mono_null (fun _ hy => congrArg Prod.snd (show (_, _) = p from hy))
    (measure_singleton p.2)

private theorem positive_section (p : IdealPoset (Z × ℝ) (fibres L)) :
    ∃ z ∈ L, volume (Prod.mk z ⁻¹' p.val) ≠ 0 := by
  by_contra! h
  exact p.property.2 (fibres_of_null (borel_iff.mp p.property.1) h)

private theorem one_fibre [T1Space Z] (p : IdealPoset (Z × ℝ) (fibres L)) :
    ∃ z ∈ L, ∃ q : IdealPoset (Z × ℝ) (fibres L), IdealLe q p ∧
      ∀ r, IdealLe r q → volume (Prod.mk z ⁻¹' r.val) ≠ 0 := by
  obtain ⟨z, hz, hpos⟩ := positive_section p
  let A := p.val ∩ (Prod.fst ⁻¹' {z})
  have hA : A ∉ fibres L := fun h => hpos (measure_mono_null (t := Prod.mk z ⁻¹' A)
    (fun _ hy => ⟨hy, rfl⟩) (null_section h hz))
  let q : IdealPoset (Z × ℝ) (fibres L) := ⟨A,
    borel_iff.mpr ((borel_iff.mp p.property.1).inter
      ((measurableSet_singleton z).preimage measurable_fst)), hA⟩
  refine ⟨z, hz, q, le_of_subset (fibres_ideal ⟨z, hz⟩).1 inter_subset_left, ?_⟩
  intro r hle
  obtain ⟨w, hw, hpos'⟩ := positive_section r
  by_cases h : w = z
  · exact h ▸ hpos'
  · exact (hpos' (measure_mono_null (t := Prod.mk w ⁻¹' (r.val \ q.val))
      (fun _ hy => ⟨hy, fun hq => h hq.2⟩)
      (null_section hle hw))).elim

private theorem representatives (z : Z) {D : Set (IdealPoset (Z × ℝ) (fibres L))}
    (hne : D.Nonempty) :
    ∃ f : ℕ → IdealPoset (Z × ℝ) (fibres L), (∀ n, f n ∈ D) ∧
      ∀ d ∈ D, Prod.mk z ⁻¹' d.val ≤ᵐ[volume] ⋃ n, Prod.mk z ⁻¹' (f n).val := by
  let C := (fun d : IdealPoset (Z × ℝ) (fibres L) => Prod.mk z ⁻¹' d.val) '' D
  have hC : ∀ s ∈ C, MeasurableSet s := by
    rintro _ ⟨d, _, rfl⟩
    exact (borel_iff.mp d.property.1).preimage measurable_prodMk_left
  obtain ⟨B, hbc, hb, hcover⟩ := (volume : Measure ℝ).exists_ae_subset_biUnion_countable hC
  obtain ⟨d₀, hd₀⟩ := hne
  let t := Prod.mk z ⁻¹' d₀.val
  obtain ⟨g, hg⟩ := (hb.insert t).exists_eq_range (insert_nonempty _ _)
  have hex (n) : ∃ d ∈ D, Prod.mk z ⁻¹' d.val = g n := by
    have hn : g n ∈ insert t B := hg.symm ▸ mem_range_self n
    rcases hn with h | h
    · exact ⟨d₀, hd₀, h.symm⟩
    · exact hbc h
  choose f hf he using hex
  refine ⟨f, hf, fun d hd => (hcover _ ⟨d, hd, rfl⟩).trans (Eventually.of_forall ?_)⟩
  intro y hy
  obtain ⟨s, hs, hy⟩ := mem_sUnion.mp hy
  have h : s ∈ range g := hg ▸ mem_insert_of_mem t hs
  obtain ⟨n, rfl⟩ := h
  exact mem_iUnion.mpr ⟨n, by rw [he]; exact hy⟩

private theorem predense (hl : L.Nonempty) {D : Set (IdealPoset (Z × ℝ) (fibres L))}
    (hd : ∀ p, ∃ d ∈ D, IdealLe d p) {z : Z} (hz : z ∈ L)
    {q : IdealPoset (Z × ℝ) (fibres L)}
    (hq : ∀ r, IdealLe r q → volume (Prod.mk z ⁻¹' r.val) ≠ 0) :
    ∃ f : ℕ → IdealPoset (Z × ℝ) (fibres L), (∀ n, f n ∈ D) ∧
      ∀ r, IdealLe r q → ∃ n w, IdealLe w r ∧ IdealLe w (f n) := by
  obtain ⟨d₀, hd₀, _⟩ := hd q
  obtain ⟨f, hf, hcover⟩ := representatives z (D := D) ⟨d₀, hd₀⟩
  refine ⟨f, hf, ?_⟩
  intro r hr
  obtain ⟨d, hD, hdr⟩ := hd r
  have hi := (fibres_ideal hl).1
  have hpos := hq d (le_trans_ideal hi hdr hr)
  have hex : ∃ n, r.val ∩ (f n).val ∉ fibres L := by
    by_contra! h
    have hnull : volume (⋃ n, Prod.mk z ⁻¹' (r.val ∩ (f n).val)) = 0 :=
      measure_iUnion_null fun n => null_section (h n) hz
    apply hpos
    refine nonpos_iff_eq_zero.mp (le_trans (measure_mono_ae ?_) hnull.le)
    have hle : Prod.mk z ⁻¹' d.val ≤ᵐ[volume] Prod.mk z ⁻¹' r.val :=
      ae_subset.mpr (null_section hdr hz)
    filter_upwards [hle, hcover d hD] with y hy hy' using fun hdy => by
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hy' hdy)
      exact mem_iUnion.mpr ⟨n, hy hdy, hn⟩
  obtain ⟨n, hn⟩ := hex
  refine ⟨n, ⟨r.val ∩ (f n).val, borel_iff.mpr
    ((borel_iff.mp r.property.1).inter (borel_iff.mp (f n).property.1)), hn⟩,
    le_of_subset hi inter_subset_left, le_of_subset hi inter_subset_right⟩

/-- Refinement to one fibre gives a master condition. Closure under the displayed
function puts a countable predense family for each relevant dense set into the model. -/
theorem fibres_proper [T1Space Z] (hl : L.Nonempty) :
    IsProperIdealForcing (Z × ℝ) (fibres L) := by
  classical
  let P := IdealPoset (Z × ℝ) (fibres L)
  intro 𝒟 h𝒟
  choose z hz q hle hpos using (fun p : P => one_fibre p)
  choose f hf hpred using fun (p : P) (D : 𝒟) =>
    predense hl (h𝒟 D.val D.property).1 (hz p) (hpos p)
  let F : List (P ⊕ Set P) → P ⊕ Set P
    | .inl p :: .inr D :: l => if h : D ∈ 𝒟 then .inl (f p ⟨D, h⟩ l.length) else .inl p
    | _ => .inr ∅
  refine ⟨F, ?_⟩
  intro M _ hm p hp
  refine ⟨q p, hle p, ?_⟩
  intro D hd hD r hr
  obtain ⟨n, w, hw, hw'⟩ := hpred p ⟨D, hd⟩ r hr
  refine ⟨_, hf p ⟨D, hd⟩ n, ?_, w, hw, hw'⟩
  have h := hm (.inl p :: .inr D :: List.replicate n (.inl p)) (by
    intro x hx
    simp only [List.mem_cons, List.mem_replicate] at hx
    rcases hx with rfl | rfl | ⟨_, rfl⟩ <;> assumption)
  simpa [F, hd] using h

end TopologyByExample.OpenProblems.Solutions.TbeOp0769

end
end _Consolidated_003

-- Source: TbeOp1984.lean
section _Consolidated_004

/-!
# A metric continuum homeomorphic to its nonempty hyperspace

Problem TBE-OP-1984 (M. M. Marjanović and S. Todorčević; S. Todorčević, *Topics in Topology*,
Ch. IV, §27, Ex. 9(2)) asks whether the Hilbert cube is the only nondegenerate metric continuum
`X` that is exponentially complete, that is, homeomorphic to its hyperspace `exp X` of nonempty
closed sets with the Vietoris topology. It is not. Let `E` be the comb space, `P₀ = exp E` and
`Pₙ₊₁ = exp Pₙ`. The union map `exp (exp E) → exp E` is a continuous surjection, and applying
`exp` to it repeatedly gives continuous surjections `Pₙ₊₁ → Pₙ`. The hyperspace functor commutes
with inverse limits of compact metric spaces, so the inverse limit `X` of this sequence is
homeomorphic to `exp X`. It is a nondegenerate metric continuum mapping onto `exp E`; since local
connectedness passes to quotients and from `exp E` to `E`, the comb would be locally connected if
`X` were, so `X` is not a Hilbert cube.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1984

open SequentialInverseLimit

private abbrev H (T : Type) [TopologicalSpace T] := NonemptyCompacts T

private def flatten {T : Type} [TopologicalSpace T] (A : H (H T)) : H T :=
  ⟨⟨⋃ C ∈ A, (C : Set T), NonemptyCompacts.isCompact_biUnion_coe_of_isCompact A.isCompact⟩, by
    obtain ⟨C, hC⟩ := A.nonempty
    obtain ⟨x, hx⟩ := C.nonempty
    exact ⟨x, mem_iUnion₂.mpr ⟨C, hC, hx⟩⟩⟩

private theorem continuous_flatten {T : Type} [TopologicalSpace T] :
    Continuous (flatten (T := T)) := by
  let : TopologicalSpace (Set T) := TopologicalSpace.vietoris T
  apply NonemptyCompacts.isEmbedding_coe.continuous_iff.mpr
  apply vietoris.continuous_iff.mpr
  have he (S : Set T) : ((SetLike.coe : H T → Set T) ∘ flatten) ⁻¹' S.powerset =
      {A : H (H T) | (A : Set (H T)) ⊆ {B : H T | (B : Set T) ⊆ S}} := by
    ext A
    change (⋃ C ∈ A, (C : Set T)) ⊆ S ↔ _
    simp only [iUnion_subset_iff]
    rfl
  exact ⟨fun U hU => he U ▸ NonemptyCompacts.isOpen_subsets_of_isOpen
    (NonemptyCompacts.isOpen_subsets_of_isOpen hU),
    fun F hF => he F ▸ NonemptyCompacts.isClosed_subsets_of_isClosed
      (NonemptyCompacts.isClosed_subsets_of_isClosed hF)⟩

private theorem surjective_flatten {T : Type} [TopologicalSpace T] :
    Surjective (flatten (T := T)) := by
  intro B
  refine ⟨{B}, SetLike.ext fun x => ?_⟩
  change x ∈ ⋃ C ∈ ({B} : H (H T)), (C : Set T) ↔ x ∈ B
  simp only [NonemptyCompacts.mem_singleton, iUnion_iUnion_eq_left, SetLike.mem_coe]

private structure Stage where
  space : Type
  [metric : MetricSpace space]
  [compact : CompactSpace space]
  [connected : ConnectedSpace space]

attribute [local instance] Stage.metric Stage.compact Stage.connected

private def stage : ℕ → Stage
  | 0 => ⟨H CombSpace⟩
  | n + 1 => ⟨H (stage n).space⟩

private abbrev P (n : ℕ) := (stage n).space

private def bond : (n : ℕ) → C(P (n + 1), P n)
  | 0 => ⟨flatten, continuous_flatten⟩
  | n + 1 => expMap (bond n)

private theorem onto_bond (n : ℕ) : Surjective (bond n) := by
  induction n with
  | zero => exact surjective_flatten
  | succ n ih => exact surjective_expMap (bond n) ih

private abbrev X := Limit (X := P) bond
private abbrev Tail := Limit (X := fun n => P (n + 1)) (fun n => bond (n + 1))

private def dropHead : X ≃ₜ Tail where
  toFun x := ⟨fun n => x.val (n + 1), fun n => x.property (n + 1)⟩
  invFun x := ⟨Nat.rec (motive := P) (bond 0 (x.val 0)) (fun n _ => x.val n), by
    rintro (n | n)
    · rfl
    · exact x.property n⟩
  left_inv x := Subtype.ext (funext (fun n => by cases n with
    | zero => exact x.property 0
    | succ => rfl))
  right_inv _ := rfl
  continuous_toFun := (continuous_pi fun n => (projection bond (n + 1)).continuous).subtype_mk _
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    rintro (n | n)
    · exact (bond 0).continuous.comp (projection _ 0).continuous
    · exact (projection _ n).continuous

private def catalogueHomeo {T : Type} [TopologicalSpace T] [CompactSpace T] [T2Space T] :
    VietorisHyperspace T ≃ₜ H T where
  toFun A := ⟨⟨A.val, A.property.1.isCompact⟩, A.property.2⟩
  invFun A := ⟨A, A.isCompact.isClosed, A.nonempty⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_invFun := by
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact NonemptyCompacts.isOpen_subsets_of_isOpen hU
    · exact NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU
  continuous_toFun := by
    apply continuous_induced_rng.mpr
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact isOpen_generateFrom_of_mem (.inl ⟨U, hU, rfl⟩)
    · exact isOpen_generateFrom_of_mem (.inr ⟨U, hU, rfl⟩)

/-- A nondegenerate metric continuum homeomorphic to its hyperspace need not be a Hilbert cube. -/
theorem disproved :
    ¬ PorterWoodsMonkSetTheory.ExponentiallyCompleteMetricContinuumIsHilbertCube := by
  intro h
  have onto := surjective_projection (X := P) bond onto_bond 0
  have : Nontrivial X := onto.nontrivial (α := X) (β := H CombSpace)
  have hX : IsMetricContinuum X := ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩,
    inferInstance⟩
  let e : H X ≃ₜ Tail := expLimitHomeo (P := P) bond
  obtain ⟨c⟩ := h X hX inferInstance ⟨catalogueHomeo.trans (e.trans dropHead.symm)⟩
  have : LocallyPathConnectedSpace (Icc (0 : ℝ) 1) :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : LocallyConnectedSpace X := c.symm.isQuotientMap.isCoinducing.locallyConnectedSpace
  have : LocallyConnectedSpace (H CombSpace) :=
    (Topology.IsQuotientMap.of_surjective_continuous onto (projection bond 0).continuous
      ).isCoinducing.locallyConnectedSpace
  exact CombSpace.not_locallyConnectedSpace (NonemptyCompacts.locallyConnectedSpace_iff.mp this)

end TopologyByExample.OpenProblems.Solutions.TbeOp1984

end
end _Consolidated_004

-- Source: TbeOp0768/Shells.lean
section _Consolidated_005

/-!
# TBE-OP-0768. Counting grid locations in square shells

At scale k place k² small balls above a k by k grid. The points with the
same supremum distance q from a given integer location inject into the
boundary of a square with 2q+1 integer positions per axis. This controls the
sum of interactions with the coarse level, uniformly in the finer location.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Finset Metric
open scoped ENNReal

/-- Distance between two natural numbers. -/
def gap (a b : ℕ) : ℕ := max (a - b) (b - a)

/-- Supremum distance of a grid index from a rounded location. -/
def shell {k : ℕ} (a b : ℕ) (i : Fin k × Fin k) : ℕ :=
  max (gap i.1 a) (gap i.2 b)

private theorem shell_le {k a b : ℕ} (ha : a ≤ k) (hb : b ≤ k) (i : Fin k × Fin k) :
    shell a b i ≤ k := by
  unfold shell gap
  omega

/-- Exactly the cell at the chosen location lies in the zero shell. -/
theorem shell_eq_zero_iff {k a b : ℕ} (i : Fin k × Fin k) :
    shell a b i = 0 ↔ i.1.val = a ∧ i.2.val = b := by
  unfold shell gap
  omega

private theorem shell_zero (k a b : ℕ) :
    #{i : Fin k × Fin k | shell a b i = 0} ≤ 1 := by
  apply card_le_one.mpr
  intro i hi j hj
  have hi' := (shell_eq_zero_iff i).mp (mem_filter.mp hi).2
  have hj' := (shell_eq_zero_iff j).mp (mem_filter.mp hj).2
  exact Prod.ext (Fin.ext (hi'.1.trans hj'.1.symm)) (Fin.ext (hi'.2.trans hj'.2.symm))

private theorem shell_card (k a b q : ℕ) (hq : 0 < q) :
    #{i : Fin k × Fin k | shell a b i = q} ≤ 8 * q := by
  let large := range (2 * q + 1)
  let small := Ico 1 (2 * q)
  have hsub : small ×ˢ small ⊆ large ×ˢ large := by
    intro p hp
    simp only [small, large, mem_product, mem_Ico, mem_range] at hp ⊢
    omega
  have axis (i o : ℕ) (hi : gap i o ≤ q) : i + q - o < 2 * q + 1 ∧
      (1 ≤ i + q - o → i + q - o < 2 * q → gap i o < q) := by
    unfold gap at *
    omega
  have inj (i j o : ℕ) (hi : gap i o ≤ q) (hj : gap j o ≤ q)
      (heq : i + q - o = j + q - o) : i = j := by
    unfold gap at *
    omega
  let f (i : Fin k × Fin k) := (i.1.val + q - a, i.2.val + q - b)
  have hle : #{i : Fin k × Fin k | shell a b i = q} ≤
      #(large ×ˢ large \ small ×ˢ small) := by
    apply card_le_card_of_injOn f
    · intro i hi
      have hi := (mem_filter.mp hi).2
      obtain ⟨h₁, h₂⟩ := max_le_iff.mp (show max _ _ ≤ q from hi.le)
      obtain ⟨hu, hv⟩ := axis _ _ h₁
      obtain ⟨hw, hz⟩ := axis _ _ h₂
      simp only [mem_coe, f, small, large, mem_sdiff, mem_product, mem_Ico, mem_range]
      exact ⟨⟨hu, hw⟩, fun h => (not_lt_of_ge hi.ge)
        (max_lt (hv h.1.1 h.1.2) (hz h.2.1 h.2.2))⟩
    · intro i hi j hj heq
      have hi := (mem_filter.mp hi).2
      have hj := (mem_filter.mp hj).2
      obtain ⟨h₁, h₂⟩ := max_le_iff.mp (show max _ _ ≤ q from hi.le)
      obtain ⟨h₃, h₄⟩ := max_le_iff.mp (show max _ _ ≤ q from hj.le)
      simp only [f, Prod.mk.injEq] at heq
      exact Prod.ext (Fin.ext (inj _ _ _ h₁ h₃ heq.1)) (Fin.ext (inj _ _ _ h₂ h₄ heq.2))
  rw [card_sdiff_of_subset hsub, card_product, card_product] at hle
  simp only [large, small, Nat.card_Ico, card_range] at hle
  have hid : (2 * q + 1) * (2 * q + 1) = (2 * q - 1) * (2 * q - 1) + 8 * q := by
    zify [show 1 ≤ 2 * q by omega]
    ring
  omega

/-- Uniform majorant for the interactions of a cell with a fixed finer cell.
There is a separate estimate for shell zero. -/
def shellWeight (k q : ℕ) : ℝ := if q = 0 then 16 * k else 16 * k / q

/-- Shell weights are nonnegative. -/
theorem shellWeight_nonneg (k q : ℕ) : 0 ≤ shellWeight k q := by
  unfold shellWeight
  split <;> positivity

private theorem shell_sum (k a b q : ℕ) (hq : 0 < q) :
    ∑ i : Fin k × Fin k with shell a b i = q, shellWeight k (shell a b i) ≤
      128 * (k : ℝ) := by
  let s : Finset (Fin k × Fin k) := {i | shell a b i = q}
  have hcard : (#s : ℝ) ≤ 8 * (q : ℝ) := by exact_mod_cast shell_card k a b q hq
  calc
    _ = ∑ _i ∈ s, shellWeight k q := sum_congr rfl fun i hi =>
      congrArg _ (mem_filter.mp hi).2
    _ ≤ 8 * (q : ℝ) * shellWeight k q := by
      rw [sum_const, nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right hcard (shellWeight_nonneg _ _)
    _ = 128 * (k : ℝ) := by
      rw [shellWeight, ite_eq_right hq.ne']
      have h : (0 : ℝ) < q := by exact_mod_cast hq
      field_simp
      ring

/-- Summing the shell majorant over the coarser grid costs at most a constant
times the number of coarse cells. The rounded location may be on the outer edge. -/
theorem sum_shellWeight {k a b : ℕ} (hk : 0 < k) (ha : a ≤ k) (hb : b ≤ k) :
    ∑ i : Fin k × Fin k, shellWeight k (shell a b i) ≤ 1000 * (k : ℝ)^2 := by
  have hm : ∀ i ∈ (univ : Finset (Fin k × Fin k)), shell a b i ∈ range (k + 1) :=
    fun i _ => mem_range.mpr (Nat.lt_succ_of_le (shell_le ha hb i))
  rw [← sum_fiberwise_of_maps_to hm, sum_range_succ']
  apply le_trans (b := (∑ _i ∈ range k, 128 * (k : ℝ)) + 16 * k)
  · refine add_le_add (sum_le_sum fun q _ => shell_sum k a b _ (Nat.succ_pos q)) ?_
    let s : Finset (Fin k × Fin k) := {i | shell a b i = 0}
    have hcard : (#s : ℝ) ≤ 1 := by exact_mod_cast shell_zero k a b
    calc
      _ = ∑ _i ∈ s, 16 * (k : ℝ) := sum_congr rfl fun i hi => by
        rw [(mem_filter.mp hi).2, shellWeight, ite_eq_left rfl]
      _ ≤ _ := by
        rw [sum_const, nsmul_eq_mul]
        exact mul_le_of_le_one_left (by positivity) hcard
  · rw [sum_const, card_range, nsmul_eq_mul]
    have h : (1 : ℝ) ≤ k := by exact_mod_cast hk
    nlinarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0768

end
end _Consolidated_005

-- Source: TbeOp0768/Upper.lean
section _Consolidated_006

/-!
# Bounding the capacity of a grid of small balls

Splitting a measure according to disjoint open balls discards only nonnegative terms
of its energy. On each ball the energy of the rescaled probability measure is at least
the infimum for the unit ball. Cauchy–Schwarz then bounds the total mass.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Set Metric MeasureTheory
open scoped ENNReal

variable {E : Type} [NormedAddCommGroup E] [MeasureSpace E]

/-- The reference energy as a real number. -/
def cost (E : Type) [NormedAddCommGroup E] [MeasureSpace E] := (baseEnergy E).toReal

theorem cost_lower (hfinE : baseEnergy E < ∞) : 1 / 2 ≤ cost E := by
  have h := ENNReal.toReal_mono hfinE.ne (baseEnergy_lower E)
  norm_num [cost] at h ⊢
  linarith

theorem cost_pos (hfinE : baseEnergy E < ∞) : 0 < cost E := by linarith [cost_lower hfinE]

/-- Mass scale of the example. -/
def unitMass (E : Type) [NormedAddCommGroup E] [MeasureSpace E] := Real.sqrt (budget / cost E)

theorem unitMass_pos (hfinE : baseEnergy E < ∞) : 0 < unitMass E :=
  Real.sqrt_pos.mpr (div_pos budget_pos (cost_pos hfinE))

theorem unitMass_sq (hfinE : baseEnergy E < ∞) : unitMass E ^ 2 * cost E = budget := by
  rw [unitMass, Real.sq_sqrt (div_pos budget_pos (cost_pos hfinE)).le,
    div_mul_cancel₀ _ (cost_pos hfinE).ne']

variable [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E]

private theorem local_bound (μ : Measure E) (p : E) {r : ℝ} (hr : 0 < r)
    (hs : μ (ball p r)ᶜ = 0) (he : energy μ μ ≠ ∞) :
    μ univ ≠ ∞ ∧ (μ univ).toReal ^ 2 * (cost E) ≤ r * (energy μ μ).toReal := by
  have ht : μ univ ≠ ∞ := by
    have h : ∀ᵐ x ∂μ, x ∈ ball p r := ae_iff.mpr hs
    have hi : (ENNReal.ofReal (2 * r))⁻¹ * μ univ * μ univ ≤ energy μ μ := by
      calc
        _ = ∫⁻ _x, ∫⁻ _y, (ENNReal.ofReal (2 * r))⁻¹ ∂μ ∂μ := by simp only [Nat.ofNat_nonneg,
            ENNReal.ofReal_mul, ENNReal.ofReal_ofNat, lintegral_const]
        _ ≤ energy μ μ := by
          refine lintegral_mono_ae (h.mono fun x hx => lintegral_mono_ae (h.mono fun y hy => ?_))
          apply ENNReal.inv_le_inv.mpr
          rw [edist_dist]
          exact ENNReal.ofReal_le_ofReal ((dist_triangle_right x y p).trans
            (by linarith [mem_ball.mp hx, mem_ball.mp hy]))
    intro ht
    rw [ht, ENNReal.mul_top (ENNReal.inv_ne_zero.mpr ENNReal.ofReal_ne_top),
      ENNReal.top_mul ENNReal.top_ne_zero] at hi
    exact he (top_unique hi)
  have : IsFiniteMeasure μ := ⟨lt_top_iff_ne_top.mpr ht⟩
  let f : E → E := fun x => -(r⁻¹ • p) + r⁻¹ • x
  have hf : Measurable f := by unfold f; fun_prop
  have hm : μ.map f bodyᶜ = 0 := by
    rw [body, Measure.map_apply hf isClosed_closedBall.measurableSet.compl]
    refine measure_mono_null ?_ hs
    intro x hx h
    apply hx
    change dist (f x) 0 ≤ 1
    rw [dist_zero_right, show f x = r⁻¹ • (x - p) by simp [f, sub_eq_neg_add],
      norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hr), ← dist_eq_norm,
      inv_mul_le_iff₀ hr, mul_one]
    exact (mem_ball.mp h).le
  have hb := body_lower _ hm
  rw [Measure.map_apply hf MeasurableSet.univ, preimage_univ,
    show energy (μ.map f) (μ.map f) = _ from energy_scale μ μ (-(r⁻¹ • p)) (inv_pos.mpr hr),
    ENNReal.ofReal_inv_of_pos hr, inv_inv] at hb
  have hh := ENNReal.toReal_mono (ENNReal.mul_ne_top ENNReal.ofReal_ne_top he) hb
  simpa only [pow_two, cost, ENNReal.toReal_mul, ENNReal.toReal_ofReal hr.le] using And.intro ht hh

private theorem split_bound (hfinE : baseEnergy E < ∞) {n : ℕ} (p : Cell n → E)
    (hd : Pairwise (Function.onFun Disjoint (enlarged p)))
    (μ : Measure E) (hs : μ (⋃ i, enlarged p i)ᶜ = 0) (he : energy μ μ ≤ 1) :
    μ univ ≤ ENNReal.ofReal (1.05 * (unitMass E)) := by
  let ν := fun i => μ.restrict (enlarged p i)
  have hm : ∀ i, MeasurableSet (enlarged p i) := fun _ => measurableSet_ball
  have hμ : μ.restrict (⋃ i, enlarged p i) = μ :=
    Measure.restrict_eq_self_of_ae_mem (ae_iff.mpr hs)
  have htotal : μ univ = ∑ i, ν i univ := by
    have hh := congrArg (fun η : Measure E => η univ) hμ
    simpa only [ν, Measure.restrict_apply_univ, measure_iUnion hd hm, tsum_fintype] using hh.symm
  have hsum : ∑ i, energy (ν i) (ν i) ≤ 1 := by
    refine le_trans (b := ∑ i, energy (ν i) μ) (Finset.sum_le_sum fun i _ =>
      lintegral_mono fun _ => lintegral_mono' Measure.restrict_le_self le_rfl) ?_
    have hi := lintegral_iUnion (μ := μ) hm hd (fun x => ∫⁻ y, (edist x y)⁻¹ ∂μ)
    rw [tsum_fintype, hμ] at hi
    simp only [energy, ν]
    rw [← hi]
    exact he
  have hfin : ∀ i, energy (ν i) (ν i) ≠ ∞ :=
    fun i => ENNReal.sum_ne_top.mp (ne_top_of_le_ne_top ENNReal.one_ne_top hsum) i
      (Finset.mem_univ i)
  have hi (i : Cell n) := local_bound (ν i) (p i)
    (show 0 < 1.01 * rad n by have := rad_pos n; positivity)
    (ae_iff.mp (ae_restrict_mem (hm i))) (hfin i)
  have hu := (unitMass_pos hfinE)
  rw [htotal, ENNReal.le_ofReal_iff_toReal_le
    (ENNReal.sum_ne_top.mpr fun i _ => (hi i).1) (by positivity),
    ENNReal.toReal_sum fun i _ => (hi i).1]
  have hreal := ENNReal.toReal_mono ENNReal.one_ne_top hsum
  rw [ENNReal.toReal_sum fun i _ => hfin i, ENNReal.toReal_one] at hreal
  have hsize : 0 < (size n : ℝ) := by exact_mod_cast size_pos n
  have hsq : (∑ i, (ν i univ).toReal) ^ 2 * (cost E) ≤ 1.01 * budget := by
    calc
      _ ≤ (Finset.univ : Finset (Cell n)).card *
          (∑ i, (ν i univ).toReal ^ 2) * (cost E) :=
        mul_le_mul_of_nonneg_right sq_sum_le_card_mul_sum_sq (cost_pos hfinE).le
      _ = (size n : ℝ) ^ 2 * (∑ i, (ν i univ).toReal ^ 2 * (cost E)) := by
        rw [mul_assoc, Finset.sum_mul]
        simp only [Cell, Finset.card_univ, Fintype.card_prod, Fintype.card_fin, Nat.cast_mul,
            pow_two]
      _ ≤ (size n : ℝ) ^ 2 * ∑ i, 1.01 * rad n * (energy (ν i) (ν i)).toReal :=
        mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun i _ => (hi i).2) (sq_nonneg _)
      _ ≤ (size n : ℝ) ^ 2 * (1.01 * rad n * 1) := by
        rw [← Finset.mul_sum]
        have := rad_pos n
        gcongr
      _ = _ := by unfold rad; field_simp
  have h := (mul_le_mul_iff_left₀ (cost_pos hfinE)).mp
    (show (∑ i, (ν i univ).toReal) ^ 2 * (cost E) ≤ (1.05 * (unitMass E)) ^ 2 * (cost E) by
      nlinarith [(unitMass_sq hfinE), budget_pos])
  nlinarith

/-- The union of the closed balls at one level. -/
def layer {n : ℕ} (p : Cell n → E) : Set E := ⋃ i, tile p i

omit [BorelSpace E] [MeasureSpace E] in
theorem layer_compact {n : ℕ} (p : Cell n → E) : IsCompact (layer p) :=
  isCompact_iUnion (fun _ => isCompact_closedBall _ _)

theorem capacity_upper (hfinE : baseEnergy E < ∞) {n : ℕ} (p : Cell n → E)
    (hd : Pairwise (Function.onFun Disjoint (enlarged p))) :
    outerCapacity (layer p) ≤ ENNReal.ofReal (1.05 * (unitMass E)) := by
  have ho : IsOpen (⋃ i, enlarged p i) := isOpen_iUnion fun _ => isOpen_ball
  have hsub : layer p ⊆ ⋃ i, enlarged p i :=
    iUnion_mono fun _ => closedBall_subset_ball (by linarith [rad_pos n])
  refine iInf_le_of_le (⋃ i, enlarged p i) (iInf_le_of_le ho (iInf_le_of_le hsub ?_))
  refine iSup_le fun K => iSup_le fun _ => iSup_le fun hK => iSup_le fun μ =>
    iSup_le fun hμ => iSup_le fun he => ?_
  exact split_bound hfinE p hd μ (measure_mono_null (compl_subset_compl.mpr hK) hμ) he

end TopologyByExample.OpenProblems.Solutions.TbeOp0768

end
end _Consolidated_006

-- Source: TbeOp0281/Cube.lean
section _Consolidated_007

/-!
# An open subspace of a cube with a Cantor set as Stone–Čech remainder

Remove the copy of the Cantor set over the origin of the continuum cube. Given a real
continuous function on what remains, changing one suitable coordinate to true everywhere
extends it to the entire product. This yields the counterexamples to 0281 and 2601.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0281

private abbrev K := (ℝ → Bool) × (ℕ → Bool)

private def origin : ℝ → Bool := fun _ ↦ false

private def domain : Set K := {x | x.1 ≠ origin}

private abbrev X := ↥domain

private lemma open_domain : IsOpen domain :=
  isClosed_singleton.isOpen_compl.preimage continuous_fst

private instance : SeparableSpace X := by
  let : SeparableSpace (ℝ → Bool) := CantorCubeContinuum.separableSpace
  exact open_domain.isOpenEmbedding_subtypeVal.separableSpace

private def turn (i : ℝ) (x : K) : X :=
  ⟨(update x.1 i true, x.2), by
    intro h
    have : update x.1 i true i = false := congrFun h i
    simp only [update_self, Bool.true_eq_false] at this⟩

private lemma continuous_turn (i : ℝ) : Continuous (turn i) := by
  exact (((continuous_update i).comp
    (continuous_fst.prodMk continuous_const)).prodMk continuous_snd).subtype_mk _

private lemma tends_turn (x : K) :
    Tendsto (fun i ↦ (turn i x).val) cofinite (𝓝 x) := by
  refine Tendsto.prodMk_nhds ?_ tendsto_const_nhds
  refine tendsto_pi_nhds.2 fun j ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_cofinite_ne j] with i hi
  exact (update_of_ne hi.symm _ _).symm

private lemma dense_domain : Dense domain :=
  fun x ↦ mem_closure_of_tendsto (tends_turn x) (.of_forall fun i ↦ (turn i x).property)

private lemma noncompact : ¬ CompactSpace X := by
  intro h
  have hclosed : IsClosed domain := (isCompact_iff_compactSpace.mpr h).isClosed
  have hx : (origin, fun _ ↦ false) ∈ domain :=
    hclosed.closure_eq ▸ dense_domain (origin, fun _ ↦ false)
  exact hx rfl

private lemma real_extension (f : X → ℝ) (hf : Continuous f) :
    ∃ g : K → ℝ, Continuous g ∧ g ∘ Subtype.val = f := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  let bad (x : X) := {i : ℝ | f (turn i x.val) ≠ f x}
  have hc (x : X) : (bad x).Countable := by
    have h : Tendsto (fun i ↦ f (turn i x.val)) cofinite (𝓝 (f x)) :=
      hf.continuousAt.tendsto.comp (tendsto_subtype_rng.2 (tends_turn x.val))
    simpa only [ker_nhds] using! h.countable_compl_preimage_ker
  have hsmall := hD.biUnion (fun x _ ↦ hc x)
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ x ∈ D, bad x := by
    by_contra! hall
    exact not_countable_univ (α := ℝ) (hsmall.mono fun i _ ↦ hall i)
  refine ⟨f ∘ turn i, hf.comp (continuous_turn i), ?_⟩
  apply Continuous.ext_on hd ((hf.comp (continuous_turn i)).comp continuous_subtypeVal) hf
  intro x hx
  exact by_contra fun h ↦ hi (mem_iUnion₂.mpr ⟨x, hx, h⟩)

private def project : StoneCech X → K :=
  stoneCechExtend (continuous_subtypeVal : Continuous (Subtype.val : X → K))

private lemma project_cont : Continuous project :=
  continuous_stoneCechExtend continuous_subtypeVal

private lemma project_unit (x : X) : project (stoneCechUnit x) = x.val :=
  stoneCechExtend_stoneCechUnit continuous_subtypeVal x

private lemma project_bijective : Bijective project := by
  constructor
  · intro x y he
    by_contra hn
    obtain ⟨f, hx, hy, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
      isClosed_singleton (disjoint_singleton.mpr hn)
    obtain ⟨g, hg, hgf⟩ := real_extension (f ∘ stoneCechUnit)
      (f.continuous.comp continuous_stoneCechUnit)
    have eq : g ∘ project = f := by
      apply stoneCech_hom_ext (hg.comp project_cont) f.continuous
      funext a
      simp only [comp_apply, project_unit]
      exact congrFun hgf a
    have hxy : f x = f y := by rw [← eq]; exact congrArg g he
    have h0 : f x = 0 := hx rfl
    have h1 : f y = 1 := hy rfl
    exact zero_ne_one (h0.symm.trans (hxy.trans h1))
  · intro y
    have hclosed : IsClosed (range project) := (isCompact_range project_cont).isClosed
    change y ∈ range project
    rw [← hclosed.closure_eq]
    have hsub : domain ⊆ range project := fun a ha ↦
      ⟨stoneCechUnit (⟨a, ha⟩ : X), project_unit _⟩
    exact closure_mono hsub (dense_domain y)

private def ontoCube : StoneCech X ≃ₜ K :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective project project_bijective)
    project_cont

private abbrev R := {q : StoneCech X // q ∉ range (stoneCechUnit : X → StoneCech X)}

private lemma no_weak (p : R) : ¬ IsWeakPPoint p := by
  let x := ontoCube p.val
  have hmiss : x ∉ domain := by
    intro hx
    exact p.property ⟨⟨x, hx⟩, project_bijective.1 (project_unit _)⟩
  let altered (n : ℕ) : K := (x.1, update x.2 n (!x.2 n))
  have havoid (n : ℕ) : ontoCube.symm (altered n) ∉ range (stoneCechUnit : X → _) := by
    rintro ⟨z, hz⟩
    have he : z.val = altered n := by
      calc z.val = ontoCube (stoneCechUnit z) := (project_unit z).symm
           _ = altered n := by rw [hz, ontoCube.apply_symm_apply]
    exact hmiss (show altered n ∈ domain from he ▸ z.property)
  let seq (n : ℕ) : R := ⟨_, havoid n⟩
  have hlim : Tendsto altered cofinite (𝓝 x) := by
    refine Tendsto.prodMk_nhds tendsto_const_nhds ?_
    refine tendsto_pi_nhds.2 fun j ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_cofinite_ne j] with n hn
    exact (update_of_ne hn.symm _ _).symm
  have hseq : Tendsto seq cofinite (𝓝 p) := by
    apply tendsto_subtype_rng.2
    have he : ontoCube.symm x = p.val := ontoCube.symm_apply_apply _
    rw [← he]
    exact (ontoCube.symm.continuous.tendsto x).comp hlim
  intro hp
  refine hp (range seq) (countable_range seq) ?_
    (mem_closure_of_tendsto hseq (.of_forall fun n ↦ mem_range_self n))
  rintro ⟨n, hn⟩
  have he : altered n = x :=
    (ontoCube.apply_symm_apply _).symm.trans (congrArg (ontoCube ∘ Subtype.val) hn)
  have hbit : (!x.2 n) = x.2 n := by simpa [altered] using congrFun (congrArg Prod.snd he) n
  cases h : x.2 n <;> simp [h] at hbit

/-- Countable cellularity still allows a remainder with no weak P-point. -/
theorem ccc_disproved : ¬ CccLocallyCompactNonCompactRemainderHasWeakPPoint := by
  intro h
  obtain ⟨p, hp⟩ := h X inferInstance open_domain.locallyCompactSpace
    (topCellularity_le_aleph0_of_separableSpace X) noncompact
  exact no_weak p hp

/-- Local compactness and noncompactness alone do not guarantee a weak P-point. -/
theorem disproved : ¬ LocallyCompactNonCompactRemainderHasWeakPPoint := by
  intro h
  exact ccc_disproved fun Y _ hY hL _ hN ↦ h Y hY hL hN

end TopologyByExample.OpenProblems.Solutions.TbeOp0281

end
end _Consolidated_007

-- Source: TbeOp2168.lean
section _Consolidated_008

/-!
# A universal Fσ set for the proper Fσ subsets of Baire space

Miller asks about universal sets for proper additive Borel classes immediately after
Question 33.8 in *Descriptive Set Theory and Forcing*. Hjorth, Humphries and Miller,
*Universal sets for pointsets properly on the nth level of the projective hierarchy*,
Proposition 2.4, treat proper Gδ sets in Cantor space with Baire
parameters. Here both the parameter and the section space are Baire space.

Given a proper Fσ set, adjoin to a closed-set code two sequences on opposite sides
with the same closure. The resulting codes form a nonempty Borel set and so are
continuously parametrized by Baire space. Reading off their closed rows gives an Fσ
universal set, whose every section is proper.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace MeasureTheory
namespace TopologyByExample.OpenProblems.Solutions.ProperFsigma

open PorterWoodsMonkSetTheory

private theorem level_iff {X : Type} [TopologicalSpace X] (A : Set X) :
    A ∈ BorelLevelNat 1 ↔ IsGδ Aᶜ := by
  constructor
  · rintro ⟨F,hF,rfl⟩
    rw [compl_iUnion]
    exact .iInter_of_isOpen hF
  · intro h
    obtain ⟨G,hG,hA⟩ := h.eq_iInter_nat
    refine ⟨fun n ↦ (G n)ᶜ, fun n ↦ ?_, ?_⟩
    · change IsOpen ((G n)ᶜ)ᶜ
      simpa only [compl_compl] using hG n
    · simpa only [compl_compl, compl_iInter] using congrArg compl hA

private theorem proper_iff (A : Set Baire) :
    (A ∈ BorelLevelNat 1 ∧ Aᶜ ∉ BorelLevelNat 1) ↔ (IsGδ Aᶜ ∧ ¬ IsGδ A) := by
  exact and_congr (level_iff A) (not_congr (by simpa only [compl_compl] using level_iff Aᶜ))

private theorem eval_compl (b : Bits) : IsGδ (eval b)ᶜ := by
  have he : eval b = ⋃ n, {x | Row b n x} := ofPred_exists _
  rw [he, compl_iUnion]
  exact .iInter_of_isOpen fun n ↦
    ((closed_row n).preimage (continuous_const.prodMk continuous_id)).isOpen_compl

/-- A single Fσ set on the product has exactly the proper Fσ sets as sections. -/
theorem universal : ∃ U : Set (Baire × Baire), U ∈ BorelLevelNat 1 ∧
    (∀ x : Baire, ({y | (x,y) ∈ U} : Set Baire) ∈ BorelLevelNat 1 ∧
      ({y | (x,y) ∈ U} : Set Baire)ᶜ ∉ BorelLevelNat 1) ∧
    (∀ A : Set Baire, A ∈ BorelLevelNat 1 ∧ Aᶜ ∉ BorelLevelNat 1 →
      ∃ x : Baire, {y | (x,y) ∈ U} = A) := by
  obtain ⟨f,hf,hr⟩ := parameterization
  let U := {z : Baire × Baire | z.2 ∈ eval (f z.1).1}
  refine ⟨U, ?_, ?_, ?_⟩
  · let F (n : ℕ) := {z : Baire × Baire | Row (f z.1).1 n z.2}
    refine ⟨F,fun n ↦ ?_, ?_⟩
    · exact ((closed_row n).preimage
        (((continuous_fst.comp hf).comp continuous_fst).prodMk continuous_snd)).isOpen_compl
    · exact ofPred_exists _
  · intro x
    have h : f x ∈ valid := hr ▸ mem_range_self x
    change eval (f x).1 ∈ BorelLevelNat 1 ∧ (eval (f x).1)ᶜ ∉ BorelLevelNat 1
    exact (proper_iff _).mpr ⟨eval_compl _, h.not_gdelta (eval_compl _)⟩
  · rintro A hA
    obtain ⟨F,hF,hAF⟩ := hA.1
    obtain ⟨b,hb⟩ := code_for F fun n ↦ isOpen_compl_iff.mp (hF n)
    have he : eval b = A := by
      rw [hAF]
      ext x
      simp only [eval, mem_ofPred_eq, hb, mem_iUnion]
    obtain ⟨p,q,hpq⟩ := exists_cert ((proper_iff A).mp hA).2
    have hw : (b,p,q) ∈ valid := show Cert (eval b) p q from he ▸ hpq
    obtain ⟨x,hx⟩ := hr.symm ▸ hw
    refine ⟨x,?_⟩
    change eval (f x).1 = A
    simpa only [hx] using he

private theorem borel_of_level {X : Type} [TopologicalSpace X] {A : Set X}
    (h : A ∈ BorelLevelNat 1) : IsBorelSet A := by
  obtain ⟨F,hF,rfl⟩ := h
  intro S hO hC hU
  apply hU
  intro n
  simpa only [compl_compl] using hC _ (hO _ (hF n))

private theorem coanalytic_of_level {A : Set (Baire × Baire)} (h : A ∈ BorelLevelNat 1) :
    IsCoanalyticSet A := by
  have hA := ((level_iff A).mp h).measurableSet.analyticSet
  obtain ⟨Y,tY,hY,g,hg,hr⟩ := analyticSet_iff_exists_polishSpace_range.mp hA
  cases isEmpty_or_nonempty Y with
  | inl hi => exact Or.inl (hr.symm.trans (range_eq_empty g))
  | inr hn =>
    obtain ⟨f,hf,hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
    exact Or.inr ⟨g ∘ f,hg.comp hf,(hs.range_comp g).trans hr⟩

end TopologyByExample.OpenProblems.Solutions.ProperFsigma

namespace TopologyByExample.OpenProblems.Solutions

/-- The universal Fσ set provides the requested Borel universal set. -/
theorem TbeOp2168.proved : PorterWoodsMonkSetTheory.UniversalBorelSetForTrueSigmaZeroTwoSets := by
  obtain ⟨U,hU,h⟩ := ProperFsigma.universal
  exact ⟨U, ProperFsigma.borel_of_level hU,h⟩

/-- The same universal Fσ set is coanalytic. -/
theorem TbeOp2614.proved :
    PorterWoodsMonkSetTheory.UniversalPiOneOneSetForTrueSigmaZeroTwoSets := by
  obtain ⟨U,hU,h⟩ := ProperFsigma.universal
  exact ⟨U, ProperFsigma.coanalytic_of_level hU,h⟩

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_008

-- Source: TbeOp0768/Grid.lean
section _Consolidated_009

/-!
# TBE-OP-0768. The square grid and its shell estimate

At scale k place k² small balls above a k by k grid. Round a finer centre
to the nearest coarse grid location. Horizontal separation controls all
nonzero shells, while vertical separation controls the remaining cell.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Finset Metric
open scoped ENNReal

/-- The mesh also gives the height of each centre above the horizontal plane. -/
def mesh (n : ℕ) : ℝ := 1 / (4 * size n)

/-- The two metric estimates that the coordinate map must satisfy. -/
structure Coordinates (E : Type) [NormedAddCommGroup E] where
  /-- Interpret a coordinate triple in the ambient space. -/
  place : (Fin 3 → ℝ) → E
  bound (x : Fin 3 → ℝ) : (∀ j, |x j| ≤ 1 / 4) → dist (place x) 0 ≤ 3 / 4
  sep (x y : Fin 3 → ℝ) (j : Fin 3) : dist (x j) (y j) ≤ dist (place x) (place y)

variable {E : Type} [NormedAddCommGroup E] (c : Coordinates E)

/-- Coordinates in a square mesh, raised above the first two coordinate axes. -/
def loc (n : ℕ) (i : Cell n) : Fin 3 → ℝ :=
  ![(i.1.val : ℝ) * mesh n, (i.2.val : ℝ) * mesh n, mesh n]

/-- Centres of the balls in the nth layer. -/
abbrev center (n : ℕ) (i : Cell n) : E := c.place (loc n i)

private theorem mesh_pos (n : ℕ) : 0 < mesh n := by
  have := size_pos n
  unfold mesh
  positivity

private theorem length_mesh (n : ℕ) : (size n : ℝ) * mesh n = 1 / 4 := by
  have := size_pos n
  unfold mesh
  field_simp

private theorem mesh_le (n : ℕ) : mesh n ≤ 1 / 4 := by
  have h : (1 : ℝ) ≤ size n := by exact_mod_cast size_pos n
  nlinarith [length_mesh n, mesh_pos n]

private theorem rad_le (n : ℕ) : rad n ≤ mesh n / 16 := by
  have h : (1 : ℝ) ≤ size n := by exact_mod_cast size_pos n
  have hp : (0 : ℝ) < size n := by linarith
  unfold rad budget mesh
  field_simp
  linarith

private theorem mesh_half {n m : ℕ} (h : n < m) : mesh m ≤ mesh n / 2 := by
  have hsize : size n * 2 ≤ size m := by
    unfold size
    rw [← Nat.pow_succ]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have hs : (size n : ℝ) * 2 ≤ size m := by exact_mod_cast hsize
  have := size_pos n
  have := size_pos m
  unfold mesh
  field_simp
  linarith

private theorem mesh_anti {n m : ℕ} (h : n ≤ m) : mesh m ≤ mesh n := by
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  · linarith [mesh_half h, mesh_pos n]

private theorem horiz_bound {n : ℕ} (i : Fin (size n)) :
    (i.val : ℝ) * mesh n ≤ 1 / 4 :=
  (mul_le_mul_of_nonneg_right (by exact_mod_cast i.isLt.le) (mesh_pos n).le).trans_eq
    (length_mesh n)

/-- Each closed ball lies in the ambient unit ball. -/
theorem tile_subset (n : ℕ) (i : Cell n) : tile (center c n) i ⊆ body := by
  have hc : dist (center c n i) 0 ≤ 3 / 4 := by
    apply c.bound
    intro j
    have hp := mesh_pos n
    fin_cases j
    · exact (abs_of_nonneg (by change 0 ≤ (_ : ℝ) * mesh n; positivity)).le.trans (horiz_bound i.1)
    · exact (abs_of_nonneg (by change 0 ≤ (_ : ℝ) * mesh n; positivity)).le.trans (horiz_bound i.2)
    · exact (abs_of_pos hp).le.trans (mesh_le n)
  intro x hx
  rw [body, mem_closedBall]
  exact (dist_triangle x (center c n i) 0).trans
    (by linarith [rad_le n, mesh_le n, show dist x (center c n i) ≤ rad n from hx])

private theorem gap_cast (a b : ℕ) : (gap a b : ℝ) = |(a : ℝ) - b| := by
  rcases le_total a b with h | h
  · rw [gap, max_eq_right (by omega), Nat.cast_sub h, abs_sub_comm, abs_of_nonneg]
    exact sub_nonneg.mpr (by exact_mod_cast h)
  · rw [gap, max_eq_left (by omega), Nat.cast_sub h, abs_of_nonneg]
    exact sub_nonneg.mpr (by exact_mod_cast h)

private theorem axis_bound (n : ℕ) (i a : ℕ) (y : ℝ)
    (hy : |y - a * mesh n| ≤ mesh n / 2) :
    (gap i a : ℝ) * mesh n - mesh n / 2 ≤ |(i : ℝ) * mesh n - y| := by
  have h := abs_sub_le ((i : ℝ) * mesh n) y ((a : ℝ) * mesh n)
  rw [← sub_mul, abs_mul, abs_of_pos (mesh_pos n), ← gap_cast] at h
  linarith

private theorem horiz_separation {n : ℕ} (i : Cell n) (y : Fin 3 → ℝ) {a b : ℕ}
    (ha : |y 0 - a * mesh n| ≤ mesh n / 2) (hb : |y 1 - b * mesh n| ≤ mesh n / 2) :
    (shell a b i : ℝ) * mesh n - mesh n / 2 ≤ dist (center c n i) (c.place y) := by
  unfold shell
  rcases le_total (gap i.1.val a) (gap i.2.val b) with h | h
  · rw [max_eq_right h]
    exact (axis_bound n i.2.val b (y 1) hb).trans
      (by rw [← Real.dist_eq]; exact c.sep (loc n i) y 1)
  · rw [max_eq_left h]
    exact (axis_bound n i.1.val a (y 0) ha).trans
      (by rw [← Real.dist_eq]; exact c.sep (loc n i) y 0)

private theorem same_shell_pos {n : ℕ} {i j : Cell n} (h : i ≠ j) :
    0 < shell j.1.val j.2.val i := by
  apply Nat.pos_of_ne_zero
  intro heq
  have h₀ := (shell_eq_zero_iff _).mp heq
  exact h (Prod.ext (Fin.ext h₀.1) (Fin.ext h₀.2))

private theorem center_zero (n : ℕ) (j : Cell n) :
    |loc n j 0 - j.1.val * mesh n| ≤ mesh n / 2 ∧
    |loc n j 1 - j.2.val * mesh n| ≤ mesh n / 2 := by
  have h := mesh_pos n
  have hh : 0 ≤ mesh n / 2 := by positivity
  simp only [loc, Fin.isValue, Matrix.cons_val_zero, sub_self, abs_zero, hh, Matrix.cons_val_one,
      and_self]

/-- Different enlarged balls at one level are still disjoint. -/
theorem enlarged_disjoint (n : ℕ) :
    Pairwise (Function.onFun Disjoint (enlarged (center c n))) := by
  intro i j hij
  obtain ⟨ha, hb⟩ := center_zero n j
  have hs := horiz_separation c i _ ha hb
  have hq : (1 : ℝ) ≤ shell j.1.val j.2.val i := by exact_mod_cast same_shell_pos hij
  apply ball_disjoint_ball
  nlinarith [rad_le n, mesh_pos n]

private theorem rounded {n m : ℕ} (i : Fin (size m)) :
    ∃ a : ℕ, a ≤ size n ∧ |(i.val : ℝ) * mesh m - a * mesh n| ≤ mesh n / 2 := by
  let x := ((i.val : ℝ) * mesh m) / mesh n
  have hp := mesh_pos n
  have hx : 0 ≤ x := by
    have := mesh_pos m
    unfold x
    positivity
  have hle : x ≤ size n := (div_le_iff₀ hp).mpr
    ((horiz_bound i).trans_eq (length_mesh n).symm)
  let a := ⌊x + 1 / 2⌋₊
  have ha : (a : ℝ) ≤ x + 1 / 2 := Nat.floor_le (by positivity)
  have hb : x + 1 / 2 < (a : ℝ) + 1 := Nat.lt_floor_add_one _
  have hc : a < size n + 1 := by
    have h : (a : ℝ) < size n + 1 := by linarith
    exact_mod_cast h
  refine ⟨a, Nat.le_of_lt_succ hc, abs_le.mpr ?_⟩
  have hd : (i.val : ℝ) * mesh m = x * mesh n := (div_mul_cancel₀ _ hp.ne').symm
  rw [hd]
  constructor <;> nlinarith

private theorem choose_location {n m : ℕ} (hnm : n ≤ m) (j : Cell m) :
    ∃ a b : ℕ, a ≤ size n ∧ b ≤ size n ∧
      |loc m j 0 - a * mesh n| ≤ mesh n / 2 ∧
      |loc m j 1 - b * mesh n| ≤ mesh n / 2 ∧
      ∀ i : Cell n, (∀ h : n = m, cast (congrArg Cell h) i ≠ j) →
        shell a b i = 0 → n < m := by
  rcases hnm.eq_or_lt with rfl | hnm
  · obtain ⟨ha, hb⟩ := center_zero n j
    exact ⟨j.1.val, j.2.val, j.1.isLt.le, j.2.isLt.le, ha, hb,
      fun _ h he => ((same_shell_pos (h rfl)).ne' he).elim⟩
  obtain ⟨a, ha, ha'⟩ := rounded (n := n) j.1
  obtain ⟨b, hb, hb'⟩ := rounded (n := n) j.2
  exact ⟨a, b, ha, hb, ha', hb', fun _ _ _ => hnm⟩

private theorem vertical_separation {n m : ℕ} (hnm : n < m) (i : Cell n) (j : Cell m) :
    mesh n / 2 ≤ dist (center c n i) (center c m j) := by
  apply le_trans _ (c.sep (loc n i) (loc m j) 2)
  rw [Real.dist_eq]
  change mesh n / 2 ≤ |mesh n - mesh m|
  exact le_trans (by linarith [mesh_half hnm]) (le_abs_self _)

private theorem distance_lower {n m : ℕ} (hnm : n ≤ m) (i : Cell n) (j : Cell m)
    (a b : ℕ) (ha : |loc m j 0 - a * mesh n| ≤ mesh n / 2)
    (hb : |loc m j 1 - b * mesh n| ≤ mesh n / 2)
    (hzero : shell a b i = 0 → n < m)
    (x : E) (hx : x ∈ tile (center c n) i) (y : E) (hy : y ∈ tile (center c m) j) :
    ((max 1 (shell a b i) : ℕ) : ℝ) * mesh n / 4 ≤ dist x y := by
  have ht := dist_triangle4 (center c n i) x y (center c m j)
  rw [dist_comm _ x] at ht
  change dist x (center c n i) ≤ rad n at hx
  change dist y (center c m j) ≤ rad m at hy
  have hr : rad m ≤ mesh n / 16 := (rad_le m).trans (by linarith [mesh_anti hnm])
  have hp := mesh_pos n
  by_cases h : shell a b i = 0
  · rw [h, max_eq_left (by decide), Nat.cast_one]
    linarith [vertical_separation c (hzero h) i j, rad_le n]
  · have hq := Nat.pos_of_ne_zero h
    rw [max_eq_right hq]
    have hg : (1 : ℝ) ≤ shell a b i := by exact_mod_cast hq
    nlinarith [horiz_separation c i _ ha hb, rad_le n]

private theorem kernel_bound {n q : ℕ} {x y : E}
    (h : ((max 1 q : ℕ) : ℝ) * mesh n / 4 ≤ dist x y) :
    (edist x y)⁻¹ ≤ ENNReal.ofReal (shellWeight (size n) q) := by
  have hs := size_pos n
  have hq : 0 < max 1 q := by omega
  have hp := mesh_pos n
  have he : shellWeight (size n) q = (((max 1 q : ℕ) : ℝ) * mesh n / 4)⁻¹ := by
    unfold shellWeight mesh
    split
    next hz =>
      rw [hz, max_eq_left (by decide), Nat.cast_one]
      field_simp
      norm_num
    next hz =>
      have hq' := Nat.pos_of_ne_zero hz
      rw [max_eq_right hq']
      field_simp
      norm_num
  rw [he, edist_dist, ENNReal.ofReal_inv_of_pos (by positivity), ENNReal.inv_le_inv]
  exact ENNReal.ofReal_le_ofReal h

/-- For a fixed fine cell, all interactions with the coarse level except an identical
cell admit uniform bounds summing to at most 1000 times the number of coarse cells. -/
theorem grid_bound {n m : ℕ} (hnm : n ≤ m) (j : Cell m) :
    ∃ b : Cell n → ℝ, (∀ i, 0 ≤ b i) ∧ (∑ i, b i) ≤ 1000 * (size n : ℝ)^2 ∧
      ∀ i, (∀ h : n = m, cast (congrArg Cell h) i ≠ j) →
        ∀ x ∈ tile (center c n) i, ∀ y ∈ tile (center c m) j,
          (edist x y)⁻¹ ≤ ENNReal.ofReal (b i) := by
  obtain ⟨a, b, ha, hb, ha', hb', hz⟩ := choose_location hnm j
  refine ⟨fun i => shellWeight (size n) (shell a b i), fun _ => shellWeight_nonneg _ _,
    sum_shellWeight (size_pos n) ha hb, ?_⟩
  intro i hi x hx y hy
  exact kernel_bound (distance_lower c hnm i j a b ha' hb' (hz i hi) x hx y hy)

end TopologyByExample.OpenProblems.Solutions.TbeOp0768

end
end _Consolidated_009

-- Source: TbeOp0768/Trial.lean
section _Consolidated_010

/-!
# Trial measures for the capacity lower bound

Each ball receives a scaled and translated copy of a probability measure whose
energy is within ten percent of the infimum for the unit ball. Averaging gives
a probability measure on the layer.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Set Metric MeasureTheory
open scoped ENNReal

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasureSpace E] [BorelSpace E]

/-- Each ball has a unit mass with controlled energy. -/
structure Trial {n : ℕ} (p : Cell n → E) where
  /-- The measures indexed by the grid. -/
  μ : Cell n → Measure E
  supported (i : Cell n) : μ i (tile p i)ᶜ = 0
  mass (i : Cell n) : μ i univ = 1
  bound (i : Cell n) : energy (μ i) (μ i) ≤ ENNReal.ofReal (1.1 * (cost E) / rad n)

theorem exists_trial (hfinE : baseEnergy E < ∞) {n : ℕ} (p : Cell n → E) : Nonempty (Trial p) := by
  have hh : baseEnergy E < ENNReal.ofReal (1.1 * (cost E)) := by
    have : (cost E) < 1.1 * (cost E) := by linarith [(cost_pos hfinE)]
    have h := (ENNReal.ofReal_lt_ofReal_iff (lt_trans (cost_pos hfinE) this)).mpr this
    rw [cost, ENNReal.ofReal_toReal hfinE.ne] at h
    exact h
  obtain ⟨ρ, hρ, he⟩ := exists_near (E := E) _ hh
  have : IsProbabilityMeasure ρ := ⟨hρ.2⟩
  let f : Cell n → E → E := fun i x => p i + rad n • x
  have hf (i : Cell n) : Measurable (f i) := by unfold f; fun_prop
  refine ⟨⟨fun i => ρ.map (f i), fun i => ?_, fun i => ?_, fun i => ?_⟩⟩
  · rw [tile, Measure.map_apply (hf i) isClosed_closedBall.measurableSet.compl]
    refine measure_mono_null ?_ hρ.1
    intro x hx h
    apply hx
    change dist (p i + rad n • x) (p i) ≤ rad n
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos (rad_pos n)]
    have hb := mem_closedBall.mp h
    rw [dist_zero_right] at hb
    exact mul_le_of_le_one_right (rad_pos n).le hb
  · rw [Measure.map_apply (hf i) MeasurableSet.univ, preimage_univ, hρ.2]
  · unfold f
    rw [energy_scale ρ ρ (p i) (rad_pos n), ENNReal.ofReal_div_of_pos (rad_pos n),
      div_eq_mul_inv, mul_comm]
    gcongr

variable {n m : ℕ} {p : Cell n → E} {q : Cell m → E}

instance isProbabilityPiece (t : Trial p) (i : Cell n) : IsProbabilityMeasure (t.μ i) := ⟨t.mass i⟩

/-- Number of balls, represented as a real for estimates. -/
def count (n : ℕ) : ℝ := (size n : ℝ) ^ 2

theorem count_pos (n : ℕ) : 0 < count n := by have := size_pos n; unfold count; positivity

theorem card_count (n : ℕ) :
    ((Finset.univ : Finset (Cell n)).card : ℝ≥0∞) = ENNReal.ofReal (count n) := by
  simp only [Cell, Finset.card_univ, Fintype.card_prod, Fintype.card_fin, Nat.cast_mul, count,
      pow_two, Nat.cast_nonneg, ENNReal.ofReal_mul, ENNReal.ofReal_natCast]

/-- Uniform mixture over a whole layer. -/
def Trial.mix (t : Trial p) : Measure E :=
  ENNReal.ofReal (count n)⁻¹ • ∑ i, t.μ i

omit [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] in
theorem Trial.mass_mix (t : Trial p) : t.mix univ = 1 := by
  simp only [Trial.mix, smul_apply, sum_apply, Trial.mass, Finset.sum_const,
    nsmul_eq_mul, mul_one, smul_eq_mul, card_count]
  rw [← ENNReal.ofReal_mul (inv_pos.mpr (count_pos n)).le,
    inv_mul_cancel₀ (count_pos n).ne', ENNReal.ofReal_one]

instance isProbabilityMix (t : Trial p) : IsProbabilityMeasure t.mix := ⟨t.mass_mix⟩

omit [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] in
theorem Trial.support_mix (t : Trial p) : t.mix (layer p)ᶜ = 0 := by
  have h (i : Cell n) : t.μ i (layer p)ᶜ = 0 :=
    measure_mono_null (compl_subset_compl.mpr (subset_iUnion (tile p) i)) (t.supported i)
  simp only [mix, smul_apply, sum_apply, h, Finset.sum_const_zero, smul_eq_mul, mul_zero]

theorem energy_comm (μ ν : Measure E) [SFinite μ] [SFinite ν] : energy μ ν = energy ν μ := by
  rw [energy, lintegral_lintegral_swap
    (show AEMeasurable (Function.uncurry fun x y : E => (edist x y)⁻¹) (μ.prod ν)
      from (measurable_fst.edist measurable_snd).inv.aemeasurable)]
  exact lintegral_congr fun y => lintegral_congr fun x => by rw [edist_comm]

omit [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] in
theorem Trial.energy_le (t : Trial p) (u : Trial q) {i : Cell n} {j : Cell m} {b : ℝ}
    (hb : ∀ x ∈ tile p i, ∀ y ∈ tile q j, (edist x y)⁻¹ ≤ ENNReal.ofReal b) :
    energy (t.μ i) (u.μ j) ≤ ENNReal.ofReal b := by
  have hx : ∀ᵐ x ∂t.μ i, x ∈ tile p i := ae_iff.mpr (t.supported i)
  have hy : ∀ᵐ y ∂u.μ j, y ∈ tile q j := ae_iff.mpr (u.supported j)
  calc
    _ ≤ ∫⁻ _x, ∫⁻ _y, ENNReal.ofReal b ∂u.μ j ∂t.μ i :=
      lintegral_mono_ae (hx.mono fun x h => lintegral_mono_ae (hy.mono (hb x h)))
    _ = _ := by simp only [lintegral_const, measure_univ, mul_one]

theorem Trial.energy_sum (t : Trial p) (u : Trial q) :
    energy t.mix u.mix = ENNReal.ofReal (count n)⁻¹ * ENNReal.ofReal (count m)⁻¹ *
      ∑ j, ∑ i, energy (t.μ i) (u.μ j) := by
  unfold Trial.mix
  rw [energy_smul, energy_comm]
  congr 1
  rw [energy, lintegral_finsetSum_measure]
  refine Finset.sum_congr rfl fun j _ => ?_
  change energy (u.μ j) (∑ i, t.μ i) = _
  rw [energy_comm, energy, lintegral_finsetSum_measure]
  rfl

theorem Trial.mix_bound (t : Trial p) (u : Trial q) {v : ℝ}
    (h : ∀ j, ∑ i, energy (t.μ i) (u.μ j) ≤ ENNReal.ofReal (count n * v)) :
    energy t.mix u.mix ≤ ENNReal.ofReal v := by
  have hn := count_pos n
  have hm := count_pos m
  rw [Trial.energy_sum]
  refine le_trans (mul_le_mul_right (Finset.sum_le_card_nsmul _ _ _ fun j _ => h j) _) ?_
  rw [nsmul_eq_mul, card_count,
    ← ENNReal.ofReal_mul (inv_pos.mpr hn).le, ← ENNReal.ofReal_mul hm.le,
    ← ENNReal.ofReal_mul (by positivity)]
  exact le_of_eq (congrArg ENNReal.ofReal (by field_simp))

end TopologyByExample.OpenProblems.Solutions.TbeOp0768

end
end _Consolidated_010

-- Source: TbeOp0281.lean
section _Consolidated_011

/-!
# Weak P-points in Stone–Čech remainders

The cube example refutes TBE-OP-0281 and TBE-OP-2601. The compact exhaustion argument
proves TBE-OP-1310 using Kunen's weak P-point of the natural-number remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

end _Consolidated_011

-- Source: TbeOp0768/Lower.lean
section _Consolidated_012

/-!
# Capacity of the union of two layers

The shell estimate bounds the energy of the interaction between two different
layers. For a single layer we add the diagonal terms using the individual trial
measures. Combining the two estimates gives an admissible measure on the union.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Set Metric MeasureTheory
open scoped ENNReal

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasureSpace E] [BorelSpace E]

variable {n m : ℕ} (c : Coordinates E)

theorem cross_bound (hnm : n < m)
    (t : Trial (center c n)) (u : Trial (center c m)) :
    energy t.mix u.mix ≤ ENNReal.ofReal 1000 := by
  apply Trial.mix_bound
  intro j
  obtain ⟨b, hb, hs, hd⟩ := grid_bound c hnm.le j
  calc
    _ ≤ ∑ i, ENNReal.ofReal (b i) :=
      Finset.sum_le_sum fun i _ => t.energy_le u (hd i fun h => (hnm.ne h).elim)
    _ ≤ _ := by
      rw [← ENNReal.ofReal_sum_of_nonneg (fun i _ => hb i), mul_comm]
      exact ENNReal.ofReal_le_ofReal hs

theorem self_bound (hfinE : baseEnergy E < ∞) (t : Trial (center c n)) :
    energy t.mix t.mix ≤ ENNReal.ofReal (1000 + 1.1 * (cost E) / budget) := by
  apply Trial.mix_bound
  intro j
  obtain ⟨b, hb, hs, hd⟩ := grid_bound c (le_refl n) j
  let d := 1.1 * (cost E) / rad n
  have hd0 : 0 ≤ d := by have := (cost_pos hfinE); have := rad_pos n; unfold d; positivity
  calc
    _ ≤ ∑ i, (ENNReal.ofReal (b i) + if i = j then ENNReal.ofReal d else 0) := by
      refine Finset.sum_le_sum fun i _ => ?_
      split
      · subst i
        exact (t.bound j).trans le_add_self
      · rename_i hij
        rw [add_zero]
        exact t.energy_le t (hd i fun h => by simpa only [cast_eq, ne_eq] using hij)
    _ ≤ _ := by
      rw [Finset.sum_add_distrib, ← ENNReal.ofReal_sum_of_nonneg (fun i _ => hb i),
        Finset.sum_ite_eq', ite_eq_left (Finset.mem_univ j),
        ← ENNReal.ofReal_add (Finset.sum_nonneg fun i _ => hb i) hd0]
      apply ENNReal.ofReal_le_ofReal
      refine (add_le_add_left hs d).trans_eq ?_
      have := size_pos n
      have := budget_pos
      unfold count d rad
      field_simp

omit [NormedSpace ℝ E] [FiniteDimensional ℝ E] [BorelSpace E] in
private theorem addition (μ ν ρ : Measure E) :
    energy (μ + ν) ρ = energy μ ρ + energy ν ρ := by
  rw [energy, lintegral_add_measure]
  rfl

private theorem pair_bound (hfinE : baseEnergy E < ∞) (hnm : n < m)
    (t : Trial (center c n)) (u : Trial (center c m)) :
    let ρ := ENNReal.ofReal (0.625 * (unitMass E)) • (t.mix + u.mix)
    energy ρ ρ ≤ 1 := by
  let a := 1000 + 1.1 * (cost E) / budget
  have hp := (cost_pos hfinE)
  have ht := (unitMass_pos hfinE)
  have ha : 0 ≤ a := by have := budget_pos; unfold a; positivity
  dsimp only
  rw [energy_smul, addition, energy_comm t.mix (t.mix + u.mix),
    energy_comm u.mix (t.mix + u.mix), addition, addition, energy_comm u.mix t.mix]
  have hc := cross_bound c hnm t u
  refine le_trans (mul_le_mul_right (add_le_add (add_le_add (self_bound c hfinE t) hc)
    (add_le_add hc (self_bound c hfinE u))) _) ?_
  change _ * _ * (ENNReal.ofReal a + ENNReal.ofReal 1000 +
    (ENNReal.ofReal 1000 + ENNReal.ofReal a)) ≤ 1
  rw [← ENNReal.ofReal_add ha (by norm_num), ← ENNReal.ofReal_add (by norm_num) ha,
    ← ENNReal.ofReal_add (by positivity) (by positivity), ← ENNReal.ofReal_mul (by positivity),
    ← ENNReal.ofReal_mul (by positivity), ← ENNReal.ofReal_one]
  apply ENNReal.ofReal_le_ofReal
  have hs := (unitMass_sq hfinE)
  have hsmall := mul_le_mul_of_nonneg_left (cost_lower hfinE) (sq_nonneg (unitMass E))
  unfold a budget
  unfold budget at hs
  norm_num at hs ⊢
  nlinarith

theorem capacity_lower (hfinE : baseEnergy E < ∞) (hnm : n < m) :
    ENNReal.ofReal (1.25 * (unitMass E)) ≤
      outerCapacity (layer (center c n) ∪ layer (center c m)) := by
  obtain ⟨t⟩ := exists_trial hfinE (center c n)
  obtain ⟨u⟩ := exists_trial hfinE (center c m)
  let K := layer (center c n) ∪ layer (center c m)
  have hk : IsCompact K := (layer_compact _).union (layer_compact _)
  let ρ := ENNReal.ofReal (0.625 * (unitMass E)) • (t.mix + u.mix)
  have hs : ρ Kᶜ = 0 := by
    have h : t.mix Kᶜ = 0 :=
      measure_mono_null (compl_subset_compl.mpr subset_union_left) t.support_mix
    have h' : u.mix Kᶜ = 0 :=
      measure_mono_null (compl_subset_compl.mpr subset_union_right) u.support_mix
    simp only [smul_add, add_apply, smul_apply, h, smul_eq_mul, mul_zero, h', add_zero, ρ]
  have he : energy ρ ρ ≤ 1 := pair_bound c hfinE hnm t u
  have hm : ENNReal.ofReal (1.25 * (unitMass E)) = ρ univ := by
    have := (unitMass_pos hfinE)
    simp only [ρ, smul_apply, add_apply, t.mass_mix, u.mass_mix, smul_eq_mul,
      mul_add, mul_one]
    rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
    congr 1
    ring
  refine le_iInf fun U => le_iInf fun _ => le_iInf fun hU =>
    le_iSup_of_le K (le_iSup_of_le hk (le_iSup_of_le hU ?_))
  exact le_iSup_of_le ρ (le_iSup_of_le hs (le_iSup_of_le he hm.le))

end TopologyByExample.OpenProblems.Solutions.TbeOp0768

end
end _Consolidated_012

-- Source: TbeOp0768.lean
section _Consolidated_013

/-!
# Newtonian capacity on the unit ball fails the Ramsey condition

The catalogue statement of TBE-OP-0768 uses the supremum metric on `Fin 3 → ℝ`.
We also prove the result for the Euclidean metric. Both assertions use the same
mass normalization. A layer at scale `k` consists of a square array of `k²` closed balls
of radius `10⁻⁶ / k²` at height `1 / (4k)`. We double `k` between layers.

The sum of the radii controls the capacity of a layer from above. The energy of
probability measures on different layers has a bounded interaction term, small
compared to the self-energy of a layer. The same calculation within one layer
controls all the off-diagonal terms. This gives a uniform gap between the
capacities of single layers and of unions of two distinct layers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Set Metric MeasureTheory PorterWoodsMonkSetTheory

/-- Ramsey condition for the outer capacity in the given norm. -/
def IsRamsey (E : Type) [NormedAddCommGroup E] [MeasureSpace E] : Prop :=
  ∀ (ε δ : ℝ), 0 < ε → 0 < δ →
    ∀ A : ℕ → Set E,
      (∀ n, A n ⊆ closedBall (0 : E) 1) →
      (∀ n, outerCapacity (A n) < ENNReal.ofReal ε) →
      ∃ m n : ℕ, m ≠ n ∧ outerCapacity (A m ∪ A n) < ENNReal.ofReal (ε + δ)

/-- A grid with the coordinate bounds suffices in any of the indicated norms. -/
theorem not_ramsey_of_coordinates {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasureSpace E] [BorelSpace E]
    [Nontrivial E] [Measure.IsAddHaarMeasure (volume : Measure E)]
    (hd : Module.finrank ℝ E = 3) (c : Coordinates E) : ¬ IsRamsey E := by
  have hfinE := baseEnergy_lt_top hd
  have hp := (unitMass_pos hfinE)
  intro h
  obtain ⟨m, n, hne, hlt⟩ := h (1.1 * (unitMass E)) (0.1 * (unitMass E))
    (by positivity) (by positivity) (fun n => layer (center c n))
    (fun n => iUnion_subset (tile_subset c n)) (fun n =>
      (capacity_upper hfinE _ (enlarged_disjoint c n)).trans_lt
        ((ENNReal.ofReal_lt_ofReal_iff (by positivity)).mpr (by linarith)))
  have hl : ENNReal.ofReal (1.25 * (unitMass E)) ≤
      outerCapacity (layer (center c m) ∪ layer (center c n)) := by
    rcases hne.lt_or_gt with hmn | hnm
    · exact capacity_lower c hfinE hmn
    · rw [union_comm]
      exact capacity_lower c hfinE hnm
  exact (not_lt_of_ge ((ENNReal.ofReal_le_ofReal (by linarith :
    1.1 * (unitMass E) + 0.1 * (unitMass E) ≤ 1.25 * (unitMass E))).trans hl)) hlt

/-- TBE-OP-0768 with the catalogue's supremum metric. -/
theorem not_ramsey : ¬ NewtonianCapacityOnUnitBallIsRamsey := by
  change ¬ IsRamsey (Fin 3 → ℝ)
  refine not_ramsey_of_coordinates (by simp) ⟨id, ?_, dist_le_pi_dist⟩
  intro x hx
  refine (dist_pi_le_iff (by norm_num : (0 : ℝ) ≤ 3 / 4)).mpr fun j => ?_
  simp only [id, Pi.zero_apply, Real.dist_eq, sub_zero]
  linarith [hx j]

/-- The same negative answer for the Euclidean unit ball and Euclidean kernel. -/
theorem euclidean_not_ramsey : ¬ IsRamsey (EuclideanSpace ℝ (Fin 3)) := by
  refine not_ramsey_of_coordinates (by simp) ⟨WithLp.toLp 2, ?_, ?_⟩
  · intro x hx
    rw [dist_zero_right]
    have hsq : ‖(WithLp.toLp 2 x : EuclideanSpace ℝ (Fin 3))‖ ^ 2 ≤
        ∑ _i : Fin 3, (1 / 4 : ℝ) ^ 2 := by
      rw [EuclideanSpace.norm_sq_eq]
      refine Finset.sum_le_sum fun j _ => pow_le_pow_left₀ (norm_nonneg _) ?_ 2
      simpa only [Real.norm_eq_abs, one_div] using hx j
    norm_num at hsq
    nlinarith
  · intro x y j
    exact PiLp.dist_apply_le (WithLp.toLp 2 x) (WithLp.toLp 2 y) j

end TopologyByExample.OpenProblems.Solutions.TbeOp0768

end
end _Consolidated_013
