/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointRetractions
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Connected.PathConnected

/-!
# Two path-connected closed sets with finite intersection

If the intersection contains two points, paths between them in the two
sets and a single separating function produce a fixed-point-free self-map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample

open scoped unitInterval

variable {X : Type*} [TopologicalSpace X] [T1Space X] [NormalSpace X]

/-- A closed cover of a space with the fixed-point property by two path-connected
sets cannot have a finite intersection with more than one point. -/
theorem FixedPointProperty.subsingleton_inter [h : FixedPointProperty X] {A B : Set X}
    (ha : IsClosed A) (hb : IsClosed B) (hp : IsPathConnected A) (hq : IsPathConnected B)
    (hu : A ∪ B = univ) (hf : (A ∩ B).Finite) : (A ∩ B).Subsingleton := by
  classical
  rintro x ⟨hx, hx'⟩ y ⟨hy, hy'⟩
  by_contra hne
  obtain ⟨a, hA⟩ := hp.joinedIn y hy x hx
  obtain ⟨b, hB⟩ := hq.joinedIn y hy' x hx'
  obtain ⟨f, h₀, h₁, hr⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := x)) (show ((A ∩ B) \ {x}).Finite from hf.sdiff).isClosed
    (disjoint_left.mpr fun _ hg hd ↦ hd.2 hg)
  let t : C(X, I) := ⟨fun z ↦ ⟨f z, hr z⟩, f.continuous.subtype_mk _⟩
  have ht : t x = 0 := Subtype.ext (h₀ (mem_singleton _))
  have ht' (z : X) (hz : z ∈ A ∩ B) (hn : z ≠ x) : t z = 1 :=
    Subtype.ext (h₁ ⟨hz, hn⟩)
  let g : X → X := A.piecewise (b ∘ t) (a ∘ t)
  have hgA : EqOn g (b ∘ t) A := fun z hz ↦ piecewise_eq_of_mem _ _ _ hz
  have hgB : EqOn g (a ∘ t) B := by
    intro z hz
    by_cases hz' : z ∈ A
    · rw [hgA hz']
      by_cases hn : z = x
      · subst z
        simp only [Function.comp_apply, ht, Path.source]
      simp only [Function.comp_apply, ht' z ⟨hz', hz⟩ hn, Path.target]
    exact piecewise_eq_of_notMem _ _ _ hz'
  have cg : Continuous g := by
    rw [← continuousOn_univ, ← hu, continuousOn_union_iff_of_isClosed ha hb]
    exact ⟨(b.continuous.comp t.continuous).continuousOn.congr hgA,
      (a.continuous.comp t.continuous).continuousOn.congr hgB⟩
  obtain ⟨z, hz⟩ := h.out g cg
  have hmem : z ∈ A ∩ B := by
    have hm : z ∈ A ∪ B := hu.symm ▸ mem_univ z
    rcases hm with h' | h'
    · exact ⟨h', (hgA h').symm.trans hz ▸ hB (t z)⟩
    exact ⟨(hgB h').symm.trans hz ▸ hA (t z), h'⟩
  rw [hgA hmem.1, Function.comp_apply] at hz
  by_cases hn : z = x
  · subst z
    exact hne (by simpa only [ht, Path.source] using hz.symm)
  exact hn (by simpa only [ht' z hmem hn, Path.target] using hz.symm)

end TopologyByExample
