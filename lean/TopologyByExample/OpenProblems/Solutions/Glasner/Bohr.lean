/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.TbeOp0898.Metrizable
public import TopologyByExample.OpenProblems.Solutions.Glasner.Graph

/-!
# Bohr neighborhoods in a minimally almost periodic monothetic group

Pair the powers of a generator with their values under all characters of the integers.
The closure of this graph contains every pair `(g, 1)`. Otherwise a character of the
compact factor separating a point from the vertical kernel would descend to a nontrivial
continuous character of the original group. Consequently the exponents in any Bohr
neighborhood of zero already give a dense set of powers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set Topology Filter TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.Glasner

variable {G : Type} [CommGroup G] [TopologicalSpace G]

/-- A closed subgroup with dense first projection contains the horizontal factor
if the first group has no nontrivial continuous characters and the second is compact. -/
theorem horizontal_mem {K : Type} [CommGroup K] [TopologicalSpace K] [IsTopologicalGroup K]
    [CompactSpace K] (L : Subgroup (G × K)) (hl : IsClosed (L : Set (G × K)))
    (hd : Dense (Prod.fst '' (L : Set (G × K))))
    (hc : ∀ χ : G →* Circle, Continuous χ → ∀ g : G, χ g = 1) (g : G) :
    (g, 1) ∈ L := by
  let H := L.comap (MonoidHom.inr G K)
  have hH : IsClosed (H : Set K) := hl.preimage (continuous_const.prodMk continuous_id)
  have hclosed : IsClosedMap (Prod.fst : G × K → G) := isClosedMap_fst_of_compactSpace
  have hg := (hclosed _ hl).closure_eq ▸ hd g
  obtain ⟨⟨_, k⟩, hk, rfl⟩ := hg
  have h : k ∈ H := by
    by_contra hn
    obtain ⟨χ, ht, hne⟩ :=
      OpenProblems.Solutions.TbeOp0898.exists_char_of_notMem H hH hn
    obtain ⟨ψ, hψ, he⟩ := graph_lift L hl hd χ.toMonoidHom χ.continuous ht
    exact hne ((he _ hk).symm.trans (hc ψ hψ _))
  simpa only [Prod.inv_mk, Prod.mk_mul_mk, inv_one, mul_one, mul_inv_cancel] using
    L.mul_mem hk (L.inv_mem (show (1, k) ∈ L from h))

/-- Every Bohr neighborhood of zero provides a dense set of powers of the generator. -/
theorem dense_powers_of_bohr [IsTopologicalGroup G] (a : G)
    (ha : Dense {g : G | ∃ k : ℤ, g = a ^ k})
    (hc : ∀ χ : G →* Circle, Continuous χ → ∀ g : G, χ g = 1)
    {D : Set ℤ} (hD : D ∈ @nhds ℤ (addBohrTopology ℤ) 0) :
    Dense ((fun n : ℤ ↦ a ^ n) '' D) := by
  let I := {f : ℤ → Circle // ∀ x y, f (x + y) = f x * f y}
  let b (n : ℤ) : I → Circle := fun χ ↦ χ.val n
  have ht : addBohrTopology ℤ = TopologicalSpace.induced b inferInstance := by
    simp only [Pi.topologicalSpace, induced_iInf, induced_compose]
    rfl
  have hz : b 0 = 1 := by
    funext χ
    exact mul_eq_left.mp ((χ.property 0 0).symm.trans (by rw [zero_add]))
  rw [ht, nhds_induced, hz, mem_comap] at hD
  obtain ⟨V, hv, hsub⟩ := hD
  let f : Multiplicative ℤ →* G × (I → Circle) :=
    MonoidHom.mk' (fun n ↦ (a ^ n.toAdd, b n.toAdd)) (fun m n ↦
      Prod.ext (zpow_add a m.toAdd n.toAdd) (funext fun χ ↦ χ.property m.toAdd n.toAdd))
  have hd : Dense (Prod.fst '' (f.range.topologicalClosure : Set (G × (I → Circle)))) := by
    apply ha.mono
    rintro _ ⟨k, rfl⟩
    exact ⟨f (.ofAdd k), f.range.le_topologicalClosure ⟨.ofAdd k, rfl⟩, rfl⟩
  intro g
  have hg := horizontal_mem _ f.range.isClosed_topologicalClosure hd hc g
  change (g, (1 : I → Circle)) ∈ closure (f.range : Set (G × (I → Circle))) at hg
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨_, ⟨hu', hv'⟩, n, rfl⟩ :=
    mem_closure_iff_nhds.mp hg (U ×ˢ V) (prod_mem_nhds hu hv)
  exact ⟨_, hu', n.toAdd, hsub hv', rfl⟩

end TopologyByExample.Glasner
