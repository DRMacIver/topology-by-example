/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.OpenProblems.Resolved.ScottCover.Limits
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Sequences
import TopologyByExample.Theorems.SparseTwin012

/-!
# Countable subcovers for spaces of ranges

On the second side the parametrisation is continuous. On the first side we
only need to find a point of continuity relative to each nonempty closed
remainder of the parameter space. At that point the validity of a limiting
code and the convergence of the ranges follow from the same local constancy
condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ScottCover

/-- The codes have the ordinary Polish topology before any restrictions on their values. -/
theorem polish_code (n : ℕ) : PolishSpace (Code n) := by
  have := countable_shape n
  have : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  infer_instance

private theorem lindelof_of_limits {E X : Type} [TopologicalSpace E] [SecondCountableTopology E]
    [TopologicalSpace X] (S : Set E) (f : S → X)
    (h : ∀ F : Set E, IsClosed F → F.Nonempty → ∃ x : F,
      ∀ (v : ℕ → F) (hv : ∀ i, (v i).val ∈ S), Tendsto v atTop (𝓝 x) →
        ∃ hx : x.val ∈ S, Tendsto (fun i ↦ f ⟨(v i).val, hv i⟩) atTop (𝓝 (f ⟨x.val, hx⟩))) :
    IsLindelof (range f) := by
  classical
  refine isLindelof_of_countable_subcover fun {ι} U ho hcov ↦ ?_
  let D (J : Set ι) := {x : E | ∀ hx : x ∈ S, f ⟨x, hx⟩ ∈ ⋃ j ∈ J, U j}
  have hd : Monotone D := fun _ _ h _ hx hxs ↦
    iUnion₂_mono' (fun i hi ↦ ⟨i, h hi, Subset.rfl⟩) (hx hxs)
  let V (J : {J : Set ι // J.Countable}) := interior (D J.val)
  obtain ⟨T, ht, he⟩ := isOpen_iUnion_countable V (fun _ ↦ isOpen_interior)
  let L := ⋃ J ∈ T, J.val
  have hl : L.Countable := ht.biUnion fun J _ ↦ J.property
  have hL : (⋃ J, V J) ⊆ D L := by
    rw [← he]
    exact iUnion₂_subset fun J hj ↦ interior_subset.trans (hd (subset_biUnion_of_mem hj))
  refine ⟨L, hl, ?_⟩
  rintro _ ⟨y, rfl⟩
  by_contra hy
  let F := (⋃ J, V J)ᶜ
  have hF : IsClosed F := (isOpen_iUnion fun _ ↦ isOpen_interior).isClosed_compl
  obtain ⟨x, hx⟩ := h F hF ⟨y.val, fun h' ↦ hy (hL h' y.property)⟩
  -- All ordinary neighbourhoods of x still need uncountably many members of
  -- the cover, even after discarding the part outside F.
  have escape (J : Set ι) (hJ : J.Countable) :
      ∃ (v : ℕ → F) (hv : ∀ i, (v i).val ∈ S), Tendsto v atTop (𝓝 x) ∧
        ∀ i, f ⟨(v i).val, hv i⟩ ∉ ⋃ j ∈ J, U j := by
    have hc : x.val ∈ closure (F \ D J) := by
      by_contra hn
      refine x.property (mem_iUnion.mpr ⟨⟨L ∪ J, hl.union hJ⟩, mem_interior_iff_mem_nhds.mpr ?_⟩)
      refine mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hn) fun w hw ↦ ?_
      by_cases hmem : w ∈ F
      · exact hd subset_union_right (show w ∈ D J from
          by_contra fun h' ↦ hw (subset_closure ⟨hmem, h'⟩))
      exact hd subset_union_left (hL (not_not.mp hmem))
    obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp hc
    have hbad (i : ℕ) : ∃ h : v i ∈ S, f ⟨v i, h⟩ ∉ ⋃ j ∈ J, U j :=
      not_forall.mp (hv i).2
    choose hmem hmiss using hbad
    exact ⟨fun i ↦ ⟨v i, (hv i).1⟩, hmem, tendsto_subtype_rng.mpr ht, hmiss⟩
  obtain ⟨v, hv, ht, _⟩ := escape ∅ countable_empty
  obtain ⟨hxs, _⟩ := hx v hv ht
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (mem_range_self (⟨x.val, hxs⟩ : S)))
  obtain ⟨w, hw, hw', hmiss⟩ := escape {j} (countable_singleton _)
  obtain ⟨_, ht'⟩ := hx w hw hw'
  obtain ⟨i, hi⟩ := (ht'.eventually ((ho j).mem_nhds hj)).exists
  exact hmiss i (mem_iUnion₂.mpr ⟨j, mem_singleton _, hi⟩)

/-- The selection property for the evaluations on the spaces of codes. -/
def Sparse (A : Set ℝ) : Prop :=
  ∀ (n : ℕ) (F : Set (Code n)), IsClosed F → F.Nonempty →
    ∃ x : F, ∀ z, x.val.1 z ∈ A → ∀ᶠ y : F in 𝓝 x, y.val.1 z = x.val.1 z

variable {A : Set ℝ}

private def atLevel (A : Set ℝ) (n : ℕ) (b : Bool) :
    {u : Code n | Valid A b u} → Point A := fun u ↦ Valid.point u.property

private theorem lindelof_level (ha : Sparse A) (n : ℕ) (b : Bool) :
    IsLindelof (range (atLevel A n b)) := by
  have := polish_code n
  cases b with
  | true =>
    apply isLindelof_range
    refine continuous_iff_seqContinuous.mpr fun v u ht ↦ ?_
    exact tendsto_point (u := u.val) (v := fun i ↦ (v i).val) u.property
      (fun i ↦ (v i).property) (tendsto_subtype_rng.mp ht) (by simp [Fixed])
  | false =>
    apply lindelof_of_limits
    intro F hc hn
    obtain ⟨x, hx⟩ := ha n F hc hn
    refine ⟨x, fun v hv ht ↦ ?_⟩
    have hf : Fixed A false (fun i ↦ (v i).val) x.val :=
      fun _ z hz ↦ ht.eventually (hx z hz)
    have hu := valid_of_tendsto hv (tendsto_subtype_rng.mp ht) hf
    exact ⟨hu, tendsto_point hu hv (tendsto_subtype_rng.mp ht) hf⟩

/-- Every point occurs at a finite level, and each such level is Lindelöf. -/
theorem lindelof (ha : Sparse A) : LindelofSpace (Point A) := by
  have he : (univ : Set (Point A)) = ⋃ n, ⋃ b, range (atLevel A n b) := by
    refine eq_univ_of_forall (fun p ↦ ?_) |>.symm
    obtain ⟨n, f, hf⟩ := p.param
    refine mem_iUnion₂.mpr ⟨n, p.side, ?_⟩
    have hv : ∃ r : Shape n → ℕ, Valid A p.side (f, r) := by
      cases hs : p.side with
      | false => exact exists_valid (hf.symm ▸ p.gaps hs)
      | true => exact ⟨fun _ ↦ 0, by simp, fun _ ↦ hf.symm ▸ p.sub hs⟩
    obtain ⟨r, hr⟩ := hv
    exact ⟨⟨(f, r), hr⟩, Point.ext rfl hf⟩
  exact ⟨he.symm ▸ isLindelof_iUnion fun n ↦ isLindelof_iUnion (lindelof_level ha n)⟩

end TopologyByExample.OpenProblems.Resolved.ScottCover
