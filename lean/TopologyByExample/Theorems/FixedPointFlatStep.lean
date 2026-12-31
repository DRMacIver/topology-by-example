/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFlatHull
import TopologyByExample.Theorems.FixedPointCoordinateFibre

/-!
# A single coordinate step in the disjunction argument

First arrange that the vertical hull of the target family avoids
the obstacle in the region of interest. The previous family can
then be moved into the resulting open neighbourhood of this hull.
Each operation uses half the displacement budget.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m l : ℕ} {X P : Type} [MetricSpace X] [TopologicalSpace P] [CompactSpace P]
local notation "V" => (Fin m → ℝ)
variable {e f : (Fin m → ℝ) → X} {L B D : Set (Fin m → ℝ)} {O : Set X} {a ε : ℝ}

/-- A displacement bound in coordinates suffices for extension to
the ambient space with the given displacement and support bounds. -/
@[expose] def ExtendsWithBound (e : V → X) (D : Set V) (O : Set X) (a ε : ℝ) : Prop :=
  ∀ F ∈ Isotopy.supportedIn D, (∀ t x, dist (F.map t x) x ≤ a) →
    ∃ H ∈ Isotopy.supportedIn O, (∀ t y, dist (H.map t y) y < ε) ∧
      ∀ t x, H.map t (e x) = e (F.map t x)

/-- Move the old family off the obstacle, given a target family
which avoids the obstacle and differs in just one coordinate. -/
theorem flat_step (he : IsOpenEmbedding e) (hf : IsOpenEmbedding f)
    (hl : IsCompact L) (hL : OnFlats l L) (hd : IsCompact D) (ho : IsOpen O)
    (hs : e '' D ⊆ O) (i : Fin m) {u v : P → V} (hu : Continuous u) (hv : Continuous v)
    (heq : ∀ x j, j ≠ i → v x j = u x j) (hmiss : ∀ x, e (v x) ∉ f '' L)
    (hb : B.Finite) (hbad : ∀ x y, (∀ j, j ≠ i → v x j = v y j) → x ≠ y → v x ∈ B)
    (hline : B = ∅ ∨ FlatDisjunction X m 1 l) (ha : 0 < a)
    (hsmall : ∀ x, dist (v x i) (u x i) ≤ a)
    (hD : ∀ x y, dist y (u x) ≤ a → y ∈ D) (hε : 0 < ε)
    (hext : ExtendsWithBound e D O a (ε / 2)) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ x, H.map 1 (e (u x)) ∉ f '' L := by
  obtain ⟨R, hR, hr, hr'⟩ := clear_vertical_hull he hf hl hL hd ho hs i hv hmiss hb hbad
    hline (half_pos hε)
  let U := Dᶜ ∪ e ⁻¹' (R.map 1 ⁻¹' (f '' L)ᶜ)
  have hU : IsOpen U := hd.isClosed.isOpen_compl.union
    (((hl.image hf.continuous).isClosed.isOpen_compl.preimage
      (R.map 1).continuous).preimage he.continuous)
  have hinterval : ∀ x y, (∀ j, j ≠ i → u x j = u y j) →
      ∀ w : V, (∀ j, j ≠ i → w j = u x j) → w i ∈ Icc (v x i) (v y i) → w ∈ U := by
    intro x y hxy w hw hi
    by_cases h : w ∈ D
    · exact Or.inr (hr' x y (fun j hj ↦ by rw [heq x j hj, heq y j hj, hxy j hj]) w h
        (fun j hj ↦ (hw j hj).trans (heq x j hj).symm) hi)
    exact Or.inl h
  obtain ⟨F, -, hF, hF', hFU⟩ := coordinate_fibre i hu (continuous_pi_iff.mp hv i)
    ha hsmall hU hinterval
  have hFD : F ∈ Isotopy.supportedIn D := fun t y hy ↦ hF' t y fun x ↦
    le_of_not_gt fun h ↦ hy (hD x y h.le)
  obtain ⟨G, hG, hg, hg'⟩ := hext F hFD hF
  refine ⟨G.trans R, Isotopy.trans_mem_supportedIn hG hR, fun t x ↦ ?_, fun x ↦ ?_⟩
  · exact (dist_triangle _ (G.map t x) _).trans_lt
      ((add_lt_add (hr t (G.map t x)) (hg t x)).trans_eq (add_halves ε))
  change R.map 1 (G.map 1 (e (u x))) ∉ _
  rw [hg']
  exact (hFU x).resolve_left fun h ↦ h (hD x _ (hF 1 _))

end TopologyByExample.FixedPointIndex
