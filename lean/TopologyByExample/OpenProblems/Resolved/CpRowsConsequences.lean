/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsCompact
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
import TopologyByExample.Theorems.ExtensionTransfers
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Consequences of the diamond tower for pointwise function spaces

Every continuous map of the space of rows to a metric space has countable range.
A condensation cannot remove the compact obstruction to countable tightness.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DiamondCp

open OrdinalCombinatorics TkachukCpOpenProblems

variable {G : System}

private theorem small {Z : Type} [MetricSpace Z] [LindelofSpace (space G)]
    {f : space G → Z} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ S : Set Col, S.Countable ∧ ∀ u v : space G, EqOn u.val v.val S → dist (f u) (f v) < ε := by
  have step (w : space G) : ∃ F : Finset Col, ∃ V : Col → Set Bool,
      (∀ x ∈ F, IsOpen (V x)) ∧ w.val ∈ (F : Set Col).pi V ∧
      ∀ y : space G, y.val ∈ (F : Set Col).pi V → dist (f y) (f w) < ε / 2 := by
    obtain ⟨W, ho, he⟩ := isOpen_induced_iff.mp (Metric.isOpen_ball.preimage hf :
      IsOpen (f ⁻¹' Metric.ball (f w) (ε / 2)))
    have hw : w.val ∈ W := show w ∈ Subtype.val ⁻¹' W by
      rw [he]
      exact Metric.mem_ball_self (half_pos hε)
    obtain ⟨F, V, hV, hi⟩ := isOpen_pi_iff.mp ho _ hw
    refine ⟨F, V, fun x hx ↦ (hV x hx).1, fun x hx ↦ (hV x hx).2, fun y hy ↦ ?_⟩
    have : y ∈ Subtype.val ⁻¹' W := hi hy
    rw [he] at this
    exact this
  choose F V ho hw hd using step
  let U (w : space G) := {y : space G | y.val ∈ (F w : Set Col).pi (V w)}
  have op (w : space G) : IsOpen (U w) :=
    (isOpen_set_pi (F w).finite_toSet (ho w)).preimage continuous_subtypeVal
  obtain ⟨A, ha, hA⟩ := isLindelof_univ.elim_countable_subcover U op
    (fun w _ ↦ mem_iUnion.mpr ⟨w, hw w⟩)
  refine ⟨⋃ w ∈ A, (F w : Set Col), ha.biUnion fun w _ ↦ (F w).countable_toSet, ?_⟩
  intro u v he
  obtain ⟨w, hwa, hu⟩ := mem_iUnion₂.mp (hA (mem_univ u))
  have hv : v ∈ U w := fun x hx ↦ he (mem_iUnion₂.mpr ⟨w, hwa, hx⟩) ▸ hu x hx
  exact (dist_triangle_right _ _ (f w)).trans_lt
    ((add_lt_add (hd w u hu) (hd w v hv)).trans_eq (add_halves ε))

private theorem countable_image {Z : Type} [MetricSpace Z] [LindelofSpace (space G)]
    {f : space G → Z} (hf : Continuous f) : (range f).Countable := by
  choose S hs he using fun n : ℕ ↦ small hf (Nat.one_div_pos_of_nat (n := n))
  obtain ⟨a, ha⟩ := exists_bound_of_countable ((countable_iUnion hs).image Prod.fst)
  let g (w : space G) := cut a w.val
  have hg : (range g).Countable := by
    refine ((countable_rows G a).union ((to_countable (Iio a)).biUnion
      fun d _ ↦ countable_rows G d)).mono ?_
    rintro _ ⟨w, rfl⟩
    obtain ⟨d, hd⟩ := mem_iUnion.mp w.prop
    rcases le_or_gt a d with h | h
    · exact .inl (cut_mem fun c hc ↦ hd.1 c (hc.trans h))
    · have eq : g w = w.val := by
        funext x
        by_cases hx : x.1 ≤ a
        · exact ite_eq_left hx
        · exact (ite_eq_right hx).trans (hd.2 _ (h.trans (lt_of_not_ge hx))).symm
      rw [eq]
      exact .inr (mem_iUnion₂.mpr ⟨d, h, hd⟩)
  have key (u v : space G) (h : g u = g v) : f u = f v := by
    by_contra hn
    obtain ⟨n, hn'⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
    refine hn'.not_ge (he n u v (fun x hx ↦ ?_)).le
    have hl : x.1 < a := ha (mem_image_of_mem _ (mem_iUnion.mpr ⟨n, hx⟩))
    simpa [g, cut, hl.le] using congrFun h x
  have : Countable (range g) := hg.to_subtype
  let k (x : range g) := f x.prop.choose
  apply (countable_range k).mono
  rintro _ ⟨w, rfl⟩
  let y : range g := ⟨g w, mem_range_self _⟩
  exact ⟨y, key y.prop.choose w y.prop.choose_spec⟩

/-- The row space is ω-stable since its images of countable i-weight are countable. -/
theorem omega_stable [LindelofSpace (space G)] : IsOmegaStable (space G) := by
  rintro Y _ f _ hf hs ⟨Z, _, _, _, q, hq, hb⟩
  let := metrizableSpaceMetric Z
  have hr := countable_image (hq.comp hf)
  rw [(hb.2.comp hs).range_eq] at hr
  have : Countable Z := countable_univ_iff.mp hr
  have : Countable Y := hb.1.countable
  exact ⟨range (fun y : Y ↦ ({y} : Set Y)), countable_range _, fun _ _ x hx ↦
    ⟨_, mem_range_self x, rfl, singleton_subset_iff.mpr hx⟩⟩

/-- The ω-stable version of the question also fails under diamond. -/
theorem op1466 : Diamond → ¬ LindelofOmegaStableCpCompactaCountablyTight := by
  intro hd hp
  obtain ⟨G, h, hl⟩ := exists_tower hd
  exact h.not_tight (hp _ inferInstance hl omega_stable _ h.compact)

/-- The compact obstruction persists under any condensation to a Hausdorff space. -/
theorem op1898 : Diamond → ¬ LindelofCpCondensesOntoCountablyTight := by
  intro hd hp
  obtain ⟨G, h, hl⟩ := exists_tower hd
  obtain ⟨Y, _, _, _, f, hf, hb⟩ := hp _ inferInstance hl
  have : CompactSpace (K G) := isCompact_iff_compactSpace.mp h.compact
  have he : IsEmbedding (fun x : K G ↦ f x.val) :=
    ((hf.comp continuous_subtypeVal).isClosedEmbedding
      (hb.1.comp Subtype.val_injective)).isEmbedding
  exact h.not_tight (PointExtension.tightness he)

/-- Taking the least infinite cardinal refutes the general bound. -/
theorem op3115 : Diamond →
    ¬ Opit1MobiOrderedCpMauldin.CompactSubspaceOfCpLindelofDegreeTightness := by
  intro hd hp
  apply op0156 hd
  intro X _ ht hl K' hk
  have hdg : topLindelofDegree X ≤ ℵ₀ := by
    unfold topLindelofDegree
    apply csInf_le'
    intro U ho hu
    obtain ⟨V, hv, hc, hV⟩ := isLindelof_univ.elim_countable_subcover_image (c := id)
      ho (by simpa only [id, ← sUnion_eq_biUnion, hu] using (Subset.rfl : (univ : Set X) ⊆ univ))
    exact ⟨V, hv, Cardinal.le_aleph0_iff_set_countable.mpr hc,
      eq_univ_of_univ_subset (by simpa only [id, ← sUnion_eq_biUnion] using hV)⟩
  exact Solutions.TbeOp4634.topTightness_le_aleph0_iff.mp (hp _ X le_rfl ht hdg K' hk)

end TopologyByExample.OpenProblems.Resolved.DiamondCp
