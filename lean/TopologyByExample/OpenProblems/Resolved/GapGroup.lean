/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Differences indexed by a gap

Suppose one side converges to a point while the other avoids a neighbourhood of
the same point. Multiplication recovers either side from the other and the
difference. If the two sides never agree, even the closure of the differences
misses the identity.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.FrechetGap

variable {D G : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G] [T2Space G]

omit [IsTopologicalGroup G] in
private theorem avoids (z w : D → G) (p : G) (A : Set D) (hw : ∀ d, w d ≠ 1)
    (hz : Tendsto (fun d : A ↦ z d.val) cofinite (𝓝 p))
    (g : G × G → G) (hg : Continuous g) (hp : g (p, 1) = p)
    (hsep : p ∉ closure ((fun d ↦ g (z d, w d)) '' A)) : (1 : G) ∉ closure (w '' A) := by
  let C := closure ((fun d ↦ g (z d, w d)) '' A)
  have hC : g ⁻¹' Cᶜ ∈ 𝓝 (p, (1 : G)) :=
    hg.continuousAt (isClosed_closure.isOpen_compl.mem_nhds (by rwa [hp]))
  rw [nhds_prod_eq] at hC
  obtain ⟨U, hU, V, hV, hsub⟩ := Filter.mem_prod_iff.mp hC
  let bad := {d : A | z d.val ∉ U}
  have hbad : bad.Finite := mem_cofinite.mp (hz hU)
  let E := (fun d : A ↦ w d.val) '' bad
  have hE : Eᶜ ∈ 𝓝 (1 : G) := by
    apply (hbad.image (fun d : A ↦ w d.val)).isClosed.isOpen_compl.mem_nhds
    rintro ⟨d, _, he⟩
    exact hw d.val he
  intro h
  obtain ⟨_, ⟨hv, he⟩, d, hd, rfl⟩ := mem_closure_iff_nhds.mp h _ (inter_mem hV hE)
  have hu : z d ∈ U := by_contra fun hn ↦ he ⟨⟨d, hd⟩, hn, rfl⟩
  exact hsub (show (z d, w d) ∈ U ×ˢ V from ⟨hu, hv⟩) (subset_closure ⟨d, hd, rfl⟩)

/-- The right side converges and the left side stays away from its limit. -/
public theorem avoids_one (x y : D → G) (p : G) (A : Set D) (hxy : ∀ d, x d ≠ y d)
    (hx : p ∉ closure (x '' A)) (hy : Tendsto (fun d : A ↦ y d.val) cofinite (𝓝 p)) :
    (1 : G) ∉ closure ((fun d ↦ (x d)⁻¹ * y d) '' A) := by
  apply avoids y _ p A _ hy (fun u ↦ u.1 * u.2⁻¹)
    (continuous_fst.mul continuous_snd.inv) (by simp)
  · simpa [mul_assoc] using hx
  · intro d
    exact fun h ↦ hxy d (inv_mul_eq_one.mp h)

/-- The left side converges and the right side stays away from its limit. -/
public theorem avoids_one' (x y : D → G) (p : G) (A : Set D) (hxy : ∀ d, x d ≠ y d)
    (hx : Tendsto (fun d : A ↦ x d.val) cofinite (𝓝 p)) (hy : p ∉ closure (y '' A)) :
    (1 : G) ∉ closure ((fun d ↦ (x d)⁻¹ * y d) '' A) := by
  apply avoids x _ p A _ hx (fun u ↦ u.1 * u.2)
    (continuous_fst.mul continuous_snd) (by simp)
  · simpa using hy
  · intro d
    exact fun h ↦ hxy d (inv_mul_eq_one.mp h)

end TopologyByExample.OpenProblems.Resolved.FrechetGap
