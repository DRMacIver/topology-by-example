/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DSeven.Local
public import TopologyByExample.Theorems.AlmostPRemainder
import TopologyByExample.Theorems.Category
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Density in a Baire almost P-space

Inside a region with large open subsets, small sets are nowhere dense.
The Baire property produces points outside countably many of their closures,
and the almost P-property gives an open set there. Apply this to the remainder
and its region of high local density.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.DSeven

open Set Filter Topology Cardinal Function

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem rich_density [T2Space X] [BaireSpace X] (hp : AlmostPSpace X)
    (s : Scale κ) {W : Set X} (hw : Rich W κ) : κ < topDensity X := by
  by_contra! hle
  obtain ⟨D, hd, hcard⟩ : ∃ D : Set X, Dense D ∧ #D = topDensity X :=
    csInf_mem (s := {μ | ∃ D : Set X, Dense D ∧ #D = μ}) ⟨_, univ, dense_univ, rfl⟩
  obtain ⟨e⟩ := (show #D ≤ #κ.ord.ToType by simpa using hcard.trans_le hle)
  let F (n : ℕ) := W ∩ Subtype.val '' (e ⁻¹' Iic (s.level n))
  have hs (n : ℕ) : #(closure (F n)) < κ := by
    apply small_closure s
    exact (mk_le_mk_of_subset inter_subset_right).trans_lt (mk_image_le.trans_lt
      ((mk_preimage_of_injective e _ e.injective).trans_lt (s.bound n)))
  have hdense (n : ℕ) : Dense (closure (F n))ᶜ := by
    rw [dense_iff_inter_open]
    rintro V hv ⟨x, hx⟩
    by_contra hem
    have hsub : V ⊆ closure (F n) := fun y hy => by_contra fun hn => hem ⟨y, hy, hn⟩
    obtain ⟨y, hyv, hyf⟩ := mem_closure_iff.mp (hsub hx) V hv hx
    have hbig := hw.2.2 (V ∩ W) inter_subset_right (hv.inter hw.1) ⟨y, hyv, hyf.1⟩
    exact hbig.not_ge ((mk_le_mk_of_subset (inter_subset_left.trans hsub)).trans (hs n).le)
  have ho (n : ℕ) : IsOpen (closure (F n))ᶜ := isClosed_closure.isOpen_compl
  let G := W ∩ ⋂ n, (closure (F n))ᶜ
  have hg : IsGδ G := hw.1.isGδ.inter (IsGδ.iInter_of_isOpen ho)
  have hgn : G.Nonempty :=
    (dense_iInter_of_isOpen_nat ho hdense).inter_open_nonempty W hw.1 hw.2.1
  obtain ⟨x, hx, hxd⟩ := hd.inter_open_nonempty _ isOpen_interior (hp G hg hgn)
  have hxg : x ∈ G := interior_subset hx
  obtain ⟨n, hn⟩ := (s.large (e ⟨x, hxd⟩)).exists
  exact mem_iInter.mp hxg.2 n (subset_closure ⟨hxg.1, ⟨x, hxd⟩, hn, rfl⟩)

theorem density_gap [T35Space X] [LocallyCompactSpace X] [SigmaCompactSpace X]
    (K : CompactExhaustion X) (s : Scale κ) (hκ : ℵ₀ < κ) (h : κ ≤ #(Rem X)) :
    κ < topDensity (Rem X) := by
  by_cases hc : Spacious True K univ κ
  · exact (lt_cellular s hc).trans_le le_density
  obtain ⟨W, hw⟩ := region_trace s hκ h hc
  have ho : IsOpen (range (stoneCechUnit : X → StoneCech X)) :=
    isOpen_range_of_isDenseInducing isDenseInducing_stoneCechUnit
  have : CompactSpace (Rem X) := isCompact_iff_compactSpace.mp ho.isClosed_compl.isCompact
  exact rich_density (almostP_stoneCechRemainder X) s hw

end TopologyByExample.OpenProblems.Resolved.DSeven
