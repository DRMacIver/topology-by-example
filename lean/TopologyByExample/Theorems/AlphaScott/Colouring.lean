/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Patterns
public import TopologyByExample.Spaces.CompactHausdorffBatch10NSVGammaN
public import TopologyByExample.Theorems.CountableSpread

/-!
# An open colouring for neighbourhood traces in C-spaces

Use a pair of traces, one refining the other. Either OCA supplies an
uncountable family in which neither smaller trace fits in the opposite
larger one, or the pairs split into countably many classes of comparable
pairs in this sense. Countable spread rules out the former. In the latter
case countably many of the smaller traces refine all the larger ones.

The coding step is related to `OpenColouring.countable_colouring`. Here
we work with traces of countable sets in spaces of arbitrary universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X I A : Type*} [Countable I]

namespace ClosedPatterns

/-- Within one colour class, countably many lower traces suffice. -/
theorem refine_colour (R T : A → Set I) (C : Set A)
    (h : ∀ p ∈ C, ∀ q ∈ C, R p ⊆ T q ∨ R q ⊆ T p) :
    ∃ B ⊆ C, B.Countable ∧ ∀ p ∈ C, ∃ q ∈ B, R q ⊆ T p := by
  let D := {i | ∃ p ∈ C, i ∉ T p}
  choose s hs hn using fun i : D ↦ i.property
  by_cases he : ∀ p ∈ C, ∃ q ∈ range s, R q ⊆ T p
  · exact ⟨range s, range_subset_iff.mpr hs, countable_range _, he⟩
  push Not at he
  obtain ⟨q, hq, hq'⟩ := he
  refine ⟨{q}, singleton_subset_iff.mpr hq, countable_singleton _,
    fun p hp ↦ ⟨q, rfl, fun i hi ↦ ?_⟩⟩
  by_contra hn'
  let j : D := ⟨i, p, hp, hn'⟩
  exact hn j (((h q hq _ (hs j)).resolve_right (hq' _ (mem_range_self j))) hi)

variable [TopologicalSpace X] [CountableSpread X]

/-- If a smaller trace lies in a larger one whenever the corresponding
point lies in a specified open set, OCA gives countably many classes in
which one containment always holds. -/
theorem colour (oca : SetTheory.OCA)
    (z : A → X) (U : A → Set X) (ho : ∀ p, IsOpen (U p)) (hz : ∀ p, z p ∈ U p)
    (R T : A → Set I) (h : ∀ p q, z p ∈ U q → R p ⊆ T q) :
    ∃ c : A → ℕ, ∀ p q, c p = c q → R p ⊆ T q ∨ R q ⊆ T p := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  let code (p : A) : (ℕ → Bool) × (ℕ → Bool) :=
    (fun n ↦ decide (n ∈ e '' R p), fun n ↦ decide (n ∈ e '' T p))
  let v := rangeFactorization code
  let G : Set (range code × range code) :=
    ⋃ i : I, {t | t.1.val.1 (e i) = true ∧ t.2.val.2 (e i) = false}
  have hg : IsOpen G := by
    apply isOpen_iUnion
    intro i
    have hl : Continuous (fun t : range code × range code ↦ t.1.val.1 (e i)) :=
      (continuous_apply _).comp
        (continuous_fst.comp (continuous_subtypeVal.comp continuous_fst))
    have hr : Continuous (fun t : range code × range code ↦ t.2.val.2 (e i)) :=
      (continuous_apply _).comp
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))
    exact ((isOpen_discrete {true}).preimage hl).inter ((isOpen_discrete {false}).preimage hr)
  have hg' (p q) : (v p, v q) ∈ G ↔ ¬R p ⊆ T q := by
    rw [not_subset]
    simp only [G, mem_iUnion, mem_ofPred_eq, v, rangeFactorization, code, decide_eq_true_eq,
      decide_eq_false_iff_not, he.mem_set_image]
  let K := G ∩ Prod.swap ⁻¹' G
  have hk : IsOpen K := hg.inter (hg.preimage continuous_swap)
  let := metrizableSpaceMetric (range code)
  rcases oca (range code) K hk (fun _ _ h ↦ ⟨h.2, h.1⟩) with
    ⟨H, hu, hH⟩ | ⟨C, hu, hC⟩
  · obtain ⟨g, hh⟩ := (rangeFactorization_surjective (f := code)).hasRightInverse
    exfalso
    apply hu
    refine countable_coe_iff.mp (CountableSpread.countable_index (fun i : H ↦ z (g i))
      (fun i ↦ U (g i)) (fun _ ↦ ho _) ?_)
    intro i j
    refine ⟨fun hm ↦ ?_, by rintro rfl; exact hz _⟩
    by_contra hn
    have ht : (v (g j), v (g i)) ∈ K := by
      rw [show v (g j) = j.val from hh _, show v (g i) = i.val from hh _]
      exact hH _ j.property _ i.property (fun e ↦ hn (Subtype.ext e.symm))
    exact (hg' _ _).mp ht.1 (h _ _ hm)
  have ex (p : A) : ∃ n, v p ∈ C n := mem_iUnion.mp (hu.symm ▸ mem_univ _)
  choose c hc using ex
  refine ⟨c, fun p q hpq ↦ ?_⟩
  by_contra! hn
  have ne : v p ≠ v q := by
    intro eq
    have eg := (hg' p q).mpr hn.1
    rw [eq] at eg
    exact (hg' q q).mp eg (h _ _ (hz q))
  exact hC _ _ (hc p) _ (hpq.symm ▸ hc q) ne ⟨(hg' _ _).mpr hn.1, (hg' _ _).mpr hn.2⟩

end ClosedPatterns

variable [TopologicalSpace X] [CountableSpread X] [CSpace X]

/-- Under OCA each neighbourhood filter of a C-space of countable spread
has countable character when restricted to a countable set. -/
theorem CSpace.countable_traces_of_oca (oca : SetTheory.OCA)
    (x : X) (D : Set X) (hD : D.Countable) : (𝓝[D] x).IsCountablyGenerated := by
  have : Countable D := hD.to_subtype
  let B := {p : X | saturation {p} ∈ 𝓝 x}
  let U (p : B) := interior (saturation {p.val})
  have ex (p : B) : ∃ q ∈ U p, q ∈ B := by
    obtain ⟨q, hq, hn⟩ := CSpace.exists_mem_interior_saturation (U p) isOpen_interior x
      (mem_interior_iff_mem_nhds.mpr p.property)
    exact ⟨q, hq, mem_interior_iff_mem_nhds.mp hn⟩
  choose z hz hb using ex
  let S (p : X) := {i : D | SpecLE p i.val}
  let T (p : B) := S p.val
  let R (p : B) := S (z p)
  have sub (p q : B) (h : z p ∈ U q) : R p ⊆ T q := by
    have hm : z p ∈ saturation {q.val} := interior_subset h
    rw [saturation_singleton_eq] at hm
    exact fun _ hi ↦ SpecLE.trans hm hi
  obtain ⟨c, hc⟩ := ClosedPatterns.colour oca z U (fun _ ↦ isOpen_interior) hz R T sub
  choose E _ hE ht using fun n ↦ ClosedPatterns.refine_colour R T {p | c p = n}
    (fun p hp q hq ↦ hc p q (Eq.trans hp (Eq.symm hq)))
  apply CSpace.countable_traces_of_coinitial
  refine ⟨z '' ⋃ n, E n, image_subset_iff.mpr (fun p _ ↦ hb p),
    (countable_iUnion hE).image _, fun p hp ↦ ?_⟩
  let q : B := ⟨p, hp⟩
  obtain ⟨r, hr, hsub⟩ := ht (c q) q rfl
  exact ⟨z r, mem_image_of_mem _ (mem_iUnion.mpr ⟨_, hr⟩), hsub⟩

end TopologyByExample
