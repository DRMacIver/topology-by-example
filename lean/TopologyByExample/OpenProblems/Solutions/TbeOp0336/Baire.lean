/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0336.Reduced

/-!
# A patch with separated fibers and a clopen refinement

Baire category supplies the patch. A compactness argument lets us exclude far
collisions on an entire clopen neighborhood of a component.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua

variable {X Y : Type} [MetricSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] {f : X → Y}

/-- Quantitative separation of the two points in a fiber. -/
def Gap (f : X → Y) (ε : ℝ) (z : Y) : Prop :=
  ∀ x y, f x = z → f y = z → x ≠ y → ε ≤ dist x y

omit [CompactSpace X] [TopologicalSpace Y] [T2Space Y] in
private theorem far_iff (h : IsExactlyKToOne 2 f) (ε : ℝ) (he : 0 < ε) (z : Y) :
    Gap f ε z ↔ ∃ x y, f x = z ∧ f y = z ∧ ε ≤ dist x y := by
  constructor
  · intro hg
    obtain ⟨x, y, hxy, hx, hy, _⟩ := pair h z
    exact ⟨x, y, hx, hy, hg _ _ hx hy hxy⟩
  · rintro ⟨x, y, hx, hy, hd⟩ a b ha hb hab
    have hxy : x ≠ y := dist_pos.mp (he.trans_le hd)
    rcases pair_unique h hxy (hy.trans hx.symm) (ha.trans hx.symm) with rfl | rfl <;>
      rcases pair_unique h hxy (hy.trans hx.symm) (hb.trans hx.symm) with rfl | rfl <;>
      first | contradiction | exact hd | rwa [dist_comm]

private theorem closed_gap (hf : Continuous f) (h : IsExactlyKToOne 2 f)
    (ε : ℝ) (he : 0 < ε) : IsClosed {z | Gap f ε z} := by
  let C : Set (X × X) := {w | f w.1 = f w.2} ∩ {w | ε ≤ dist w.1 w.2}
  have hc : IsClosed C := (isClosed_eq (hf.comp continuous_fst) (hf.comp continuous_snd)).inter
    (isClosed_le continuous_const continuous_dist)
  have eq : {z | Gap f ε z} = (f ∘ Prod.fst) '' C := by
    ext z
    rw [mem_ofPred_eq, far_iff h ε he]
    constructor
    · rintro ⟨x, y, hx, hy, hd⟩
      exact ⟨(x, y), ⟨hx.trans hy.symm, hd⟩, hx⟩
    · rintro ⟨⟨x, y⟩, ⟨hx, hd⟩, heq⟩
      exact ⟨x, y, heq, hx.symm.trans heq, hd⟩
  rw [eq]
  exact (hc.isCompact.image (hf.comp continuous_fst)).isClosed

/-- A relatively open patch of a compact set has a common positive gap. -/
theorem patch [CompactSpace Y] (hf : Continuous f) (h : IsExactlyKToOne 2 f)
    {K : Set Y} (hk : Reduced f K) :
    ∃ (ε : ℝ) (V W : Set Y), 0 < ε ∧ IsOpen V ∧ IsOpen W ∧ (K ∩ W).Nonempty ∧
      closure W ⊆ V ∧ ∀ z ∈ K ∩ V, Gap f ε z := by
  let := isCompact_iff_compactSpace.mp hk.closed.isCompact
  let := hk.conn.1.to_subtype
  let C (n : ℕ) : Set K := Subtype.val ⁻¹' {z | Gap f (1 / (n + 1 : ℝ)) z}
  have hc (n) : IsClosed (C n) :=
    (closed_gap hf h _ (by positivity)).preimage continuous_subtypeVal
  have cov : ⋃ n, C n = univ := by
    refine eq_univ_of_forall fun z => mem_iUnion.mpr ?_
    obtain ⟨x, y, hxy, hx, hy, _⟩ := pair h z.val
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hxy)
    exact ⟨n, (far_iff h _ (by positivity : (0 : ℝ) < 1 / (n + 1)) _).mpr
      ⟨x, y, hx, hy, hn.le⟩⟩
  obtain ⟨n, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hc cov
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := C n))
  have hzv : z.val ∈ V := (show z ∈ Subtype.val ⁻¹' V from he.symm ▸ hz)
  obtain ⟨F, hf', cf, hfv⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hzv)
  refine ⟨1 / (n + 1), V, interior F, by positivity, hv, isOpen_interior,
    ⟨z.val, z.property, mem_interior_iff_mem_nhds.mpr hf'⟩,
    (closure_minimal interior_subset cf).trans hfv, ?_⟩
  rintro y ⟨hy, hyv⟩
  exact interior_subset (show (⟨y, hy⟩ : K) ∈ interior (C n) from he ▸
    (show (⟨y, hy⟩ : K) ∈ Subtype.val ⁻¹' V from hyv))

/-- If a compact component contains no pair from a closed relation then a clopen
neighborhood of it still avoids that relation. -/
theorem clopen_square {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    {R : Set (Z × Z)} (hr : IsClosed R) (z : Z)
    (h : ∀ a ∈ connectedComponent z, ∀ b ∈ connectedComponent z, (a, b) ∉ R) :
    ∃ U : Set Z, IsClopen U ∧ z ∈ U ∧ ∀ a ∈ U, ∀ b ∈ U, (a, b) ∉ R := by
  let I := {s : Set Z // IsClopen s ∧ z ∈ s}
  let : Nonempty I := ⟨⟨univ, isClopen_univ, mem_univ _⟩⟩
  let V (s : I) := s.val ×ˢ s.val
  have hd : Directed (· ⊇ ·) V := by
    intro s t
    exact ⟨⟨s.val ∩ t.val, s.property.1.inter t.property.1, s.property.2, t.property.2⟩,
      fun _ h => ⟨h.1.1, h.2.1⟩, fun _ h => ⟨h.1.2, h.2.2⟩⟩
  have hc (s : I) : IsClosed (V s) := s.property.1.1.prod s.property.1.1
  have hu : (⋂ i, V i) ⊆ Rᶜ := by
    rintro ⟨a, b⟩ hab
    refine h a ?_ b ?_ <;> rw [connectedComponent_eq_iInter_isClopen]
    · exact mem_iInter.mpr fun i => (mem_iInter.mp hab i).1
    · exact mem_iInter.mpr fun i => (mem_iInter.mp hab i).2
  obtain ⟨s, hs⟩ := exists_subset_nhds_of_isCompact' hd (fun i => (hc i).isCompact) hc
    (hr.isOpen_compl.mem_nhdsSet.mpr hu)
  exact ⟨s.val, s.property.1, s.property.2, fun _ ha _ hb => hs ⟨ha, hb⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0336
