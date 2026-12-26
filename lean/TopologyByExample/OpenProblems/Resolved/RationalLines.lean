/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import all TopologyByExample.OpenProblems.Resolved.AffineLineTests
import all TopologyByExample.Spaces.RationalAffinePlaneHomeomorphisms
import all TopologyByExample.Spaces.SparseTwin025

/-!
# A plane whose homeomorphism group is discrete

Let a subset of the rational affine plane be open if it contains all but finitely many points of
every line that it meets. This is a strongly 2-homogeneous `T₁` space that is neither compact nor
Hausdorff, and all homeomorphisms map lines onto lines.

Every line is compact. For every line `l` there is a closed set that is disjoint from `l` and meets
all other lines: enumerate the lines and choose on each of them a point outside `l` and the previous
lines. So in the compact-open topology the homeomorphisms that map one given line onto another
given line form an open set. A homeomorphism is determined by the images of four lines, the sides of
the unit square, and so the compact-open topology is discrete.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.RationalLines

open AffineLineTests.Refined

attribute [local instance high] AffineLineTests.Refined.top

private theorem finite_of_thin {s : Set (ℚ × ℚ)} (h : Thin s) : s.Finite :=
  h.resolve_right fun h' ↦ not_countable_iff.mpr h'.1 inferInstance

private theorem compact_line (a b : ℚ × ℚ) : IsCompact (L a b) := by
  rw [isCompact_iff_ultrafilter_le_nhds]
  intro F hF
  have hF' : L a b ∈ F := le_principal_iff.mp hF
  by_cases h : ∃ x ∈ L a b, {x} ∈ F
  · obtain ⟨x, hx, hxF⟩ := h
    exact ⟨x, hx, (le_pure_iff.mpr hxF).trans (pure_le_nhds x)⟩
  push Not at h
  have ha : a ∈ L a b := left_mem_affineSpan_pair ℚ a b
  refine ⟨a, ha, fun U hU ↦ ?_⟩
  obtain ⟨V, hVU, hV, haV⟩ := mem_nhds_iff.mp hU
  have hf := finite_of_thin (hV a b a ha haV)
  refine mem_of_superset ?_ hVU
  by_contra hn
  have hm : L a b \ V ∈ F := inter_mem hF' (Ultrafilter.compl_mem_iff_notMem.mpr hn)
  obtain ⟨x, hx, hxF⟩ := (Ultrafilter.finite_biUnion_mem_iff (f := F) (s := fun x ↦ {x}) hf).mp
    (by rwa [biUnion_of_singleton])
  exact h x hx.1 hxF

private theorem infinite_line {a b : ℚ × ℚ} (h : a ≠ b) : (L a b).Infinite :=
  fun hf ↦ large h (.inl hf)

/-- For every line there is a closed set that misses it and meets all other lines. -/
private theorem exists_transversal (p q : ℚ × ℚ) : ∃ D : Set (ℚ × ℚ), IsClosed D ∧
    Disjoint D (L p q) ∧ ∀ c d, c ≠ d → L c d ≠ L p q → (D ∩ L c d).Nonempty := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat ((ℚ × ℚ) × (ℚ × ℚ))
  let l (n : ℕ) := L (e n).1 (e n).2
  let A (n : ℕ) := l n \ (L p q ∪ ⋃ i < n, l i)
  let D : Set (ℚ × ℚ) := {x | ∃ (n : ℕ) (h : (A n).Nonempty), h.some = x}
  have hD (m : ℕ) : (l m ∩ D).Finite := by
    refine ((finite_Iic m).image fun n ↦
      if h : (A n).Nonempty then h.some else 0).subset ?_
    rintro _ ⟨hx, n, h, rfl⟩
    refine ⟨n, ?_, by simp [h]⟩
    by_contra hn
    exact h.some_mem.2 (Or.inr (mem_iUnion₂.mpr ⟨m, not_le.mp hn, hx⟩))
  refine ⟨D, closed_of_thin fun a b ↦ ?_, ?_, fun c d hcd hne ↦ ?_⟩
  · obtain ⟨m, hm⟩ := he (a, b)
    have := hD m
    simp only [l, hm] at this
    exact .inl this
  · rw [Set.disjoint_left]
    rintro _ ⟨n, h, rfl⟩ hx
    exact h.some_mem.2 (Or.inl hx)
  · have hex : ∃ n, l n = L c d := by
      obtain ⟨n, hn⟩ := he (c, d)
      exact ⟨n, by simp [l, hn]⟩
    let n := Nat.find hex
    have hn : l n = L c d := Nat.find_spec hex
    have hfin (a b : ℚ × ℚ) (h : L a b ≠ L c d) : (L c d ∩ L a b).Finite := by
      refine Set.Subsingleton.finite fun x hx y hy ↦ ?_
      by_contra hxy
      have h₁ := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.1 hy.1 hxy
      have h₂ := affineSpan_pair_eq_of_mem_of_mem_of_ne hx.2 hy.2 hxy
      exact h (congrArg _ (h₂.symm.trans h₁))
    have hA : (A n).Nonempty := by
      have hf : (L c d ∩ (L p q ∪ ⋃ i < n, l i)).Finite := by
        rw [inter_union_distrib_left, inter_iUnion₂]
        exact (hfin p q hne.symm).union ((finite_Iio n).biUnion fun i hi ↦
          hfin _ _ (Nat.find_min hex hi))
      obtain ⟨x, hx, hx'⟩ := (infinite_line hcd).exists_notMem_finite hf
      exact ⟨x, hn ▸ hx, fun h ↦ hx' ⟨hx, h⟩⟩
    exact ⟨hA.some, ⟨n, hA, rfl⟩, hn ▸ hA.some_mem.1⟩

private theorem isOpen_same_image (g : (ℚ × ℚ) ≃ₜ (ℚ × ℚ)) {a b : ℚ × ℚ} (h : a ≠ b) :
    IsOpen[compactOpenHomeoTopology (ℚ × ℚ)]
      {f : (ℚ × ℚ) ≃ₜ (ℚ × ℚ) | f '' L a b = g '' L a b} := by
  obtain ⟨D, hD, hd, hm⟩ := exists_transversal (g a) (g b)
  refine isOpen_induced_iff.mpr ⟨{f | MapsTo f (L a b) Dᶜ},
    ContinuousMap.isOpen_setOfPred_mapsTo (compact_line a b) hD.isOpen_compl, ?_⟩
  ext f
  change MapsTo f (L a b) Dᶜ ↔ f '' L a b = g '' L a b
  rw [image_line g h, image_line f h, mapsTo_iff_image_subset, image_line f h]
  constructor
  · intro hs
    by_contra hne
    obtain ⟨x, hx, hx'⟩ := hm _ _ (f.injective.ne h) hne
    exact hs hx' hx
  · intro he
    rw [he]
    exact fun x hx hxD ↦ Set.disjoint_left.mp hd hxD hx

private theorem vertical (c : ℚ) : L (c, 0) (c, 1) = {p : ℚ × ℚ | p.1 = c} := by
  ext ⟨x, y⟩
  change (x, y) ∈ line[ℚ, _, _] ↔ x = c
  rw [mem_affineSpan_pair_iff_exists_lineMap_eq]
  simp [AffineMap.lineMap_apply_module', Prod.smul_mk, eq_comm]

private theorem horizontal (c : ℚ) : L (0, c) (1, c) = {p : ℚ × ℚ | p.2 = c} := by
  ext ⟨x, y⟩
  change (x, y) ∈ line[ℚ, _, _] ↔ y = c
  rw [mem_affineSpan_pair_iff_exists_lineMap_eq]
  simp [AffineMap.lineMap_apply_module', Prod.smul_mk, eq_comm]

open Spaces.RationalAffinePlaneCoLineSpace in
private theorem eq_of_fixes (e : (ℚ × ℚ) ≃ₜ (ℚ × ℚ)) (h₀ : e 0 = 0) (h₁ : e (1, 0) = (1, 0))
    (h₂ : e (0, 1) = (0, 1)) (h₃ : e (1, 1) = (1, 1)) (p : ℚ × ℚ) : e p = p :=
  Solutions.TbeOp5701.fixes (@Homeomorph.mk Plane Plane planeTopology planeTopology e.toEquiv
    (descend e) (descend e.symm)) h₀ h₁ h₂ h₃ p

private theorem discrete :
    @DiscreteTopology ((ℚ × ℚ) ≃ₜ (ℚ × ℚ)) (compactOpenHomeoTopology (ℚ × ℚ)) := by
  let := compactOpenHomeoTopology (ℚ × ℚ)
  refine discreteTopology_iff_isOpen_singleton.mpr fun g ↦ ?_
  let V (c : ℚ) := {f : (ℚ × ℚ) ≃ₜ (ℚ × ℚ) | f '' L (c, 0) (c, 1) = g '' L (c, 0) (c, 1)}
  let H (c : ℚ) := {f : (ℚ × ℚ) ≃ₜ (ℚ × ℚ) | f '' L (0, c) (1, c) = g '' L (0, c) (1, c)}
  have hV (c : ℚ) : IsOpen (V c) := isOpen_same_image g (by simp)
  have hH (c : ℚ) : IsOpen (H c) := isOpen_same_image g (by simp)
  have hp {f : (ℚ × ℚ) ≃ₜ (ℚ × ℚ)} {c d : ℚ} (h₁ : f ∈ V c) (h₂ : f ∈ H d) :
      f (c, d) = g (c, d) := by
    change f '' _ = g '' _ at h₁ h₂
    rw [vertical] at h₁
    rw [horizontal] at h₂
    obtain ⟨x, hx, hx'⟩ := h₁ ▸ mem_image_of_mem f (show (c, d) ∈ {p : ℚ × ℚ | p.1 = c} from rfl)
    obtain ⟨y, hy, hy'⟩ := h₂ ▸ mem_image_of_mem f (show (c, d) ∈ {p : ℚ × ℚ | p.2 = d} from rfl)
    have : x = y := g.injective (hx'.trans hy'.symm)
    subst this
    exact hx'.symm.trans (congrArg g (Prod.ext hx hy))
  convert ((hV 0).inter (hV 1)).inter ((hH 0).inter (hH 1)) using 1
  refine Subset.antisymm (fun f hf ↦ ?_) fun f hf ↦ ?_
  · rw [mem_singleton_iff.mp hf]
    exact ⟨⟨rfl, rfl⟩, rfl, rfl⟩
  · refine Homeomorph.ext fun p ↦ ?_
    have := eq_of_fixes (f.trans g.symm) (g.symm_apply_eq.mpr (hp hf.1.1 hf.2.1))
      (g.symm_apply_eq.mpr (hp hf.1.2 hf.2.1)) (g.symm_apply_eq.mpr (hp hf.1.1 hf.2.2))
      (g.symm_apply_eq.mpr (hp hf.1.2 hf.2.2)) p
    exact g.symm_apply_eq.mp this

private theorem group : CompactOpenHomeoGroup (ℚ × ℚ) := by
  let := compactOpenHomeoTopology (ℚ × ℚ)
  have := discrete
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

private theorem not_t2 : ¬ T2Space (ℚ × ℚ) := by
  intro _
  have hne : ((0, 0) : ℚ × ℚ) ≠ (1, 0) := by simp
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hne
  have h₁ := hU _ _ _ (left_mem_affineSpan_pair ℚ (0, 0) (1, 0)) hx
  have h₂ := hV _ _ _ (right_mem_affineSpan_pair ℚ (0, 0) (1, 0)) hy
  refine large hne ((h₁.union h₂).subset fun z hz ↦ ?_)
  by_cases h : z ∈ U
  · exact Or.inr ⟨hz, fun h' ↦ Set.disjoint_left.mp hd h h'⟩
  · exact Or.inl ⟨hz, h⟩

/-- TBE-OP-11550 holds in the rational plane with cofinite tests on all affine lines. -/
theorem op11550 : FrontierMined.HomeomorphismObstructionRowMUA11550 :=
  ⟨ℚ × ℚ, AffineLineTests.Refined.top ℚ, inferInstance, not_torsion, group, two, not_t2,
    not_compact⟩

end TopologyByExample.OpenProblems.Resolved.RationalLines
