/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFlatLocal
public import TopologyByExample.Theorems.FixedPointFlatProjection
public import TopologyByExample.Theorems.FixedPointFibrePlacement
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.FixedPointPlanarPatch
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Small ambient isotopies separating compact subsets of flats

Work in a compact patch surrounding all near contacts. For the smaller
dimension, a local argument suffices except at the threshold for double
points in a projection. At that threshold a second application to lines
takes care of the finitely many exceptional fibres. In dimension at least
four no further application is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m k l : ℕ} {X : Type} [MetricSpace X]
local notation "V" => (Fin m → ℝ)

/-- Restrict the argument to a compact neighbourhood of all
contacts inside both charts. -/
theorem FlatDisjunction.of_lines (hdim : k + l < m) (hsmall : 2 * k < m)
    (hedge : 2 * k + 1 = m → FlatDisjunction X m 1 l) :
    FlatDisjunction X m k l := by
  intro e f he hf K L hk hl hK hL O ho hs ε hε
  have hs' : f '' L ∩ e '' K ⊆ O ∩ range f := by
    intro x hx
    exact ⟨hs ⟨hx.2, hx.1⟩, image_subset_range _ _ hx.1⟩
  obtain ⟨Q, r, hq, hsub, hr, hnear⟩ := contact_patch he.continuous (hl.image hf.continuous)
    hk (ho.inter hf.isOpen_range) hs'
  have hin : e '' (K ∩ Q) ⊆ O ∩ range f := image_subset_iff.mpr (inter_subset_right.trans hsub)
  obtain ⟨H, hH, hd, hdis⟩ := local_flat_disjunction hdim hsmall hedge he hf (hk.inter hq) hl
    (hK.mono inter_subset_left) hL ho (hin.trans inter_subset_left) (hin.trans inter_subset_right)
    (lt_min hε hr)
  refine ⟨H, hH, fun t x ↦ (lt_min_iff.mp (hd t x)).1, Set.disjoint_left.mpr ?_⟩
  rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩ hy
  have hmem := hnear _ hy x hx ((dist_comm _ _).trans_lt (lt_min_iff.mp (hd 1 (e x))).2)
  exact Set.disjoint_left.mp hdis ⟨_, ⟨x, ⟨hx, interior_subset hmem⟩, rfl⟩, rfl⟩ hy

theorem FlatDisjunction.of_smaller (hm : 4 ≤ m) (hdim : k + l < m) (hkl : k ≤ l) :
    FlatDisjunction X m k l := by
  apply FlatDisjunction.of_lines hdim (by omega)
  intro h
  exact FlatDisjunction.of_lines (by omega) (by omega) (by omega)

/-- In dimension at least four, compacta on finitely many affine
flats in two possibly different charts
can be separated by an arbitrarily small ambient isotopy supported in
any prescribed open neighbourhood of their intersection, provided
the sum of the two dimensions is less than the chart dimension. -/
theorem move_off_flats (hm : 4 ≤ m) (hdim : k + l < m)
    {e f : V → X} (he : IsOpenEmbedding e) (hf : IsOpenEmbedding f)
    {K L : Set V} (hk : IsCompact K) (hl : IsCompact L) (hK : OnFlats k K) (hL : OnFlats l L)
    {O : Set X} (ho : IsOpen O) (hs : e '' K ∩ f '' L ⊆ O) {ε : ℝ} (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      Disjoint (H.map 1 '' (e '' K)) (f '' L) := by
  have h : FlatDisjunction X m k l := by
    rcases le_total k l with h | h
    · exact FlatDisjunction.of_smaller hm hdim h
    exact FlatDisjunction.symm (FlatDisjunction.of_smaller hm (by omega : l + k < m) h)
  exact h he hf hk hl hK hL ho hs hε

assert_standard_axioms OnFlats.choose_coordinates
assert_standard_axioms fibre_placement
assert_standard_axioms move_off_flats

end TopologyByExample.FixedPointIndex
