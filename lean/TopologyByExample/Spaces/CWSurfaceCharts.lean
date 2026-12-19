/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSurfaceChartsBase
public import TopologyByExample.Spaces.CWSurfaceChartsCone
public import TopologyByExample.Theorems.OrderRealizationCW
import all TopologyByExample.Slices.FiniteT0.BundlePart03
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.LeafBundle024

/-!
# Surfaces from cyclic links in order complexes

The open star of a vertex with cyclic link is an open disk. Its polar coordinates
come from the geometric cycle and the mass away from the central vertex. In the
interior of a triangle, the direction is obtained by normalizing the weights at
the two vertices of the opposite edge. These charts give a surface structure and,
for connected realizations, homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWSurfaceCharts

open Set Topology Function CWComplexes McCord McCord.Realization
open scoped unitInterval

variable {n : ℕ}

private theorem step (i : Fin n) :
    ((nextVertex i).val = i.val + 1 ∧ i.val + 1 < n) ∨
    ((nextVertex i).val = 0 ∧ i.val + 1 = n) := by
  by_cases h : i.val + 1 < n
  · exact .inl ⟨Nat.mod_eq_of_lt h, h⟩
  · have he : i.val + 1 = n := by omega
    exact .inr ⟨by simp only [nextVertex, he, Nat.mod_self], he⟩

private theorem step_ne (h : 4 ≤ n) (i : Fin n) : nextVertex i ≠ i := by
  have := step i
  omega

private theorem two_steps (h : 4 ≤ n) (i : Fin n) : nextVertex (nextVertex i) ≠ i := by
  have := step i
  have := step (nextVertex i)
  omega

private theorem three_steps (h : 4 ≤ n) (i : Fin n) :
    nextVertex (nextVertex (nextVertex i)) ≠ i := by
  have := step i
  have := step (nextVertex i)
  have := step (nextVertex (nextVertex i))
  omega

private abbrev polygon (n : ℕ) : FinGraph where
  V := Fin n
  E := Fin n
  src := id
  tgt := nextVertex

private theorem circle (h : 4 ≤ n) : Nonempty ((polygon n).Space ≃ₜ Circle) :=
  (polygon n).homeomorphCircle_of_cycle_equiv (p := n) (by omega)
    (Equiv.refl _) (Equiv.refl _) (fun _ ↦ false)
    (fun _ ↦ ⟨fun _ ↦ ⟨rfl, rfl⟩, fun h ↦ by contradiction⟩)

private theorem edge_rep (p : (polygon n).Space) :
    ∃ (i : Fin n) (t : I), t.val < 1 ∧ (polygon n).edge i t = p := by
  cases p with
  | vtx i => exact ⟨i, 0, zero_lt_one, FinGraph.edge_zero (G := polygon n) i⟩
  | edgePt i t => exact ⟨i, ⟨t.val, t.property.1.le, t.property.2.le⟩, t.property.2,
      FinGraph.edge_of_mem_Ioo (G := polygon n) i t.property.1 t.property.2⟩

variable {P : Type} [PartialOrder P] {v : P} {f : Fin n → P} (c : Cycle v f)

namespace Cycle

include c in
private theorem off (i : Fin n) : f i ≠ v ∧ (f i ≤ v ∨ v ≤ f i) :=
  (c.2.2.1 (f i)).mp ⟨i, rfl⟩

include c in
private theorem distinct (i : Fin n) : f (nextVertex i) ≠ f i :=
  fun h ↦ step_ne c.1 i (c.2.1 h)

variable [Fintype P]

include c in
private theorem supports (w : Realization P) (hv : 0 < w.weight v) :
    ∃ i, ∀ x, 0 < w.weight x → x = v ∨ x = f i ∨ x = f (nextVertex i) := by
  have link (x : P) (hx : 0 < w.weight x) (hne : x ≠ v) : ∃ i, f i = x :=
    (c.2.2.1 x).mpr ⟨hne, w.weight_comparable hx hv⟩
  have adj (i j : Fin n) (hi : 0 < w.weight (f i)) (hj : 0 < w.weight (f j)) :=
    (c.2.2.2 i j).mp (w.weight_comparable hi hj)
  by_cases h : ∃ i, 0 < w.weight (f i) ∧ 0 < w.weight (f (nextVertex i))
  · obtain ⟨i, hi, hj⟩ := h
    refine ⟨i, fun x hx ↦ or_iff_not_imp_left.mpr fun hne ↦ ?_⟩
    obtain ⟨k, rfl⟩ := link x hx hne
    rcases adj i k hi hx with rfl | h | h
    · exact Or.inl rfl
    · exact Or.inr (congrArg f h.symm)
    · subst i
      rcases adj (nextVertex (nextVertex k)) k hj hx with e | e | e
      · exact (two_steps c.1 k e).elim
      · exact (three_steps c.1 k e).elim
      · exact (step_ne c.1 _ e.symm).elim
  · by_cases h' : ∃ i, 0 < w.weight (f i)
    · obtain ⟨i, hi⟩ := h'
      refine ⟨i, fun x hx ↦ or_iff_not_imp_left.mpr fun hne ↦ ?_⟩
      obtain ⟨k, rfl⟩ := link x hx hne
      rcases adj i k hi hx with rfl | e | e
      · exact Or.inl rfl
      · exact Or.inr (congrArg f e.symm)
      · exact (h ⟨k, hx, e.symm ▸ hi⟩).elim
    · refine ⟨⟨0, by have := c.1; omega⟩, fun x hx ↦ or_iff_not_imp_left.mpr fun hne ↦ ?_⟩
      obtain ⟨i, rfl⟩ := link x hx hne
      exact (h' ⟨i, hx⟩).elim

include c in
private theorem edge_chain (i : Fin n) :
    JointChain (vertex (f i)) (vertex (f (nextVertex i))) := by
  intro a b ha hb
  rw [(vertex_weight_pos_iff _ _).mp ha, (vertex_weight_pos_iff _ _).mp hb]
  exact (c.2.2.2 _ _).mpr (.inr (.inl rfl))

private def segment (i : Fin n) (t : I) : Realization P :=
  mix t _ _ (c.edge_chain i)

private def direction : (polygon n).Space → Realization P
  | .vtx i => vertex (f i)
  | .edgePt i t => c.segment i ⟨t.val, t.property.1.le, t.property.2.le⟩

private theorem direction_edge (i : Fin n) (t : I) :
    c.direction ((polygon n).edge i t) = c.segment i t := by
  rcases FinGraph.unitInterval_cases t with rfl | rfl | ⟨h0, h1⟩
  · rw [FinGraph.edge_zero, segment, mix_zero]
    rfl
  · rw [FinGraph.edge_one, segment, mix_one]
    rfl
  · rw [FinGraph.edge_of_mem_Ioo (G := polygon n) i h0 h1]
    rfl

private theorem continuous_direction : Continuous c.direction := by
  rw [FinGraph.continuous_iff]
  intro i
  rw [show c.direction ∘ (polygon n).edge i = c.segment i from funext (c.direction_edge i)]
  exact continuous_mix continuous_id continuous_const continuous_const fun _ ↦ c.edge_chain i

private theorem segment_weight (i : Fin n) (t : I) (x : P) :
    (c.segment i t).weight x = (1 - t.val) * (vertex (f i)).weight x +
      t.val * (vertex (f (nextVertex i))).weight x := rfl

private theorem segment_start (i : Fin n) (t : I) :
    (c.segment i t).weight (f i) = 1 - t.val := by
  classical
  simp [c.segment_weight, (c.distinct i).symm]

private theorem segment_support (i : Fin n) (t : I) {x : P}
    (hx : 0 < (c.segment i t).weight x) : x = f i ∨ x = f (nextVertex i) :=
  (mix_pos_support t (vertex (f i)) (vertex (f (nextVertex i))) hx).imp
    (vertex_weight_pos_iff _ _).mp (vertex_weight_pos_iff _ _).mp

private theorem injective_direction : Injective c.direction := by
  intro p q
  obtain ⟨i, t, ht, rfl⟩ := edge_rep p
  obtain ⟨j, u, hu, rfl⟩ := edge_rep q
  rw [c.direction_edge, c.direction_edge]
  intro h
  have same : i = j := by
    by_contra hne
    have hi : 0 < (c.segment j u).weight (f i) := by rw [← h, c.segment_start]; exact sub_pos.mpr ht
    have hj : 0 < (c.segment i t).weight (f j) := by rw [h, c.segment_start]; exact sub_pos.mpr hu
    have he := c.2.1 ((c.segment_support j u hi).resolve_left (c.2.1.ne hne))
    have he' := c.2.1 ((c.segment_support i t hj).resolve_left (c.2.1.ne (Ne.symm hne)))
    exact two_steps c.1 i (by rw [← he', ← he])
  subst j
  have he := congrArg (fun w : Realization P ↦ w.weight (f i)) h
  change (c.segment i t).weight (f i) = (c.segment i u).weight (f i) at he
  rw [c.segment_start, c.segment_start] at he
  exact congrArg ((polygon n).edge i) (Subtype.ext (by linarith))

private theorem radial_chain (p : (polygon n).Space) : JointChain (vertex v) (c.direction p) := by
  intro x y hx hy
  obtain ⟨i, t, _, rfl⟩ := edge_rep p
  rw [c.direction_edge] at hy
  rw [(vertex_weight_pos_iff _ _).mp hx]
  rcases c.segment_support i t hy with rfl | rfl
  · exact (c.off i).2.symm
  · exact (c.off (nextVertex i)).2.symm

private def radial (r : I) (p : (polygon n).Space) : Realization P :=
  mix r _ _ (c.radial_chain p)

private theorem radial_weight (r : I) (p : (polygon n).Space) (x : P) :
    (c.radial r p).weight x = (1 - r.val) * (vertex v).weight x +
      r.val * (c.direction p).weight x := rfl

private theorem radial_center (r : I) (p : (polygon n).Space) :
    (c.radial r p).weight v = 1 - r.val := by
  classical
  obtain ⟨i, t, _, rfl⟩ := edge_rep p
  simp [c.radial_weight, c.direction_edge, c.segment_weight, (c.off i).1.symm,
    (c.off (nextVertex i)).1.symm]

private theorem radial_inj (r : I) (hr : 0 < r.val) : Injective (c.radial r) := by
  intro p q h
  apply c.injective_direction
  apply Subtype.ext
  funext x
  have he : (c.radial r p).weight x = (c.radial r q).weight x :=
    congrArg (fun w : Realization P ↦ w.weight x) h
  rw [c.radial_weight, c.radial_weight] at he
  exact mul_left_cancel₀ hr.ne' (add_left_cancel he)

private theorem radial_onto (w : Realization P) (hw : 0 < w.weight v) :
    ∃ r p, c.radial r p = w := by
  classical
  obtain ⟨i, hi⟩ := c.supports w hw
  have outside (x : P) (ha : x ≠ v) (hb : x ≠ f i) (hc : x ≠ f (nextVertex i)) :
      w.weight x = 0 :=
    le_antisymm (not_lt.mp fun hx ↦ hc (((hi x hx).resolve_left ha).resolve_left hb))
      (w.weight_nonneg x)
  have hsum : w.weight v + (w.weight (f i) + w.weight (f (nextVertex i))) = 1 := by
    have h := w.sum_weight
    rw [← Finset.sum_subset (Finset.subset_univ {v, f i, f (nextVertex i)})] at h
    · simpa [Finset.sum_insert, (c.off i).1.symm, (c.off (nextVertex i)).1.symm,
        (c.distinct i).symm] using h
    · intro x _ hx
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hx
      exact outside x hx.1 hx.2.1 hx.2.2
  let r : I := ⟨w.weight (f i) + w.weight (f (nextVertex i)),
    add_nonneg (w.weight_nonneg _) (w.weight_nonneg _), by linarith⟩
  have hr : r.val = w.weight (f i) + w.weight (f (nextVertex i)) := rfl
  obtain ⟨t, ht⟩ : ∃ t : I, r.val * t.val = w.weight (f (nextVertex i)) := by
    have ha := w.weight_nonneg (f i)
    have hb := w.weight_nonneg (f (nextVertex i))
    rcases r.property.1.eq_or_lt with he | he
    · exact ⟨0, by rw [Icc.coe_zero, mul_zero]; linarith⟩
    · exact ⟨⟨_, div_nonneg hb he.le, (div_le_one he).mpr (by linarith)⟩,
        mul_div_cancel₀ _ he.ne'⟩
  refine ⟨r, (polygon n).edge i t, ?_⟩
  apply Subtype.ext
  funext x
  change (c.radial r ((polygon n).edge i t)).weight x = w.weight x
  by_cases ha : x = v
  · rw [ha, c.radial_center]
    linarith
  rw [c.radial_weight, c.direction_edge, c.segment_weight]
  by_cases hb : x = f i
  · subst x
    simp [ha, (c.distinct i).symm]
    linarith
  by_cases hc : x = f (nextVertex i)
  · subst x
    simpa [ha, hb] using ht
  · simp [ha, hb, hc, outside x ha hb hc]

include c in
/-- The open star of a vertex with a cyclic link carries plane charts. -/
public theorem chart (w : Realization P) (hw : 0 < w.weight v) :
    LocalModels.At w (Fin 2 → ℝ) := by
  have : T2Space (Realization P) := Realization.t2Space
  obtain ⟨e⟩ := circle c.1
  refine cone_chart (fun y : Realization P ↦ y.weight v) (continuous_weight v)
    (fun p ↦ c.radial p.1 (e.symm p.2)) ?_ (fun _ ↦ c.radial_center _ _) ?_ ?_ ?_ w hw
  · exact continuous_mix continuous_fst continuous_const
      (c.continuous_direction.comp (e.symm.continuous.comp continuous_snd))
      (fun _ ↦ c.radial_chain _)
  · intro z z'
    simp only [radial, mix_zero]
  · exact fun r hr ↦ (c.radial_inj r hr).comp e.symm.injective
  · intro y hy
    obtain ⟨r, p, h⟩ := c.radial_onto y hy
    exact ⟨(r, e p), by simpa only [Homeomorph.symm_apply_apply] using h⟩

end Cycle

variable [Fintype P]

/-- Cyclic links give a chart in the plane about every point of the realization. -/
public theorem charts (h : ∀ v : P, ∃ (n : ℕ) (f : Fin n → P), Cycle v f) (w : Realization P) :
    LocalModels.At w (Fin 2 → ℝ) := by
  obtain ⟨v, hv⟩ := w.exists_pos_weight
  obtain ⟨_, _, c⟩ := h v
  exact c.chart w hv

/-- The finite order realization is a second-countable manifold without boundary. -/
public theorem manifold (h : ∀ v : P, ∃ (n : ℕ) (f : Fin n → P), Cycle v f) :
    LocalModels.Manifold false (Realization P) := by
  refine ⟨⟨2, charts h⟩, Realization.t2Space, ?_⟩
  exact inferInstanceAs (SecondCountableTopology
    {w : P → ℝ // (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
      ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a})

/-- A connected order realization with cyclic links is homogeneous. -/
public theorem homogeneous [PreconnectedSpace (Realization P)]
    (h : ∀ v : P, ∃ (n : ℕ) (f : Fin n → P), Cycle v f) : HomogeneousSpace (Realization P) := by
  have : T2Space (Realization P) := Realization.t2Space
  exact LocalModels.homogeneous (manifold h).1

end TopologyByExample.CWSurfaceCharts
