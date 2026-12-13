/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish

/-!
# Connectedness of the rigid nowhere locally compact Polish space

The space is the product of Baire space `ℕ → ℕ` with the rigid dendrite, with one point deleted
above each member of a countable set of base points. Since Baire space is uncountable (indeed
every neighbourhood in it is), some base point `b` carries no deleted point, and the whole fibre
`{b} × D` lies in the space; it is a connected set with more than one point, so the space is not
totally disconnected. If the space were locally connected, the component of a point of a full
fibre would be open; but the first-coordinate projection maps it to a connected subset of the
totally disconnected Baire space, so it lies in one fibre, while every neighbourhood of the point
meets another full fibre. Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29CRigidPolish

open TopologyByExample Set Topology Filter
open TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish

/-- Baire space `ℕ → ℕ` is uncountable (diagonal argument). -/
theorem not_countable_nat_fun : ¬ Countable (ℕ → ℕ) := by
  intro h
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → ℕ)
  obtain ⟨m, hm⟩ := he fun n ↦ e n n + 1
  have := congrFun hm m
  omega

/-- Every neighbourhood in Baire space contains a point outside a given countable set. -/
theorem exists_mem_notMem {S : Set (ℕ → ℕ)} (hS : S.Countable) {b : ℕ → ℕ} {W : Set (ℕ → ℕ)}
    (hW : W ∈ 𝓝 b) : ∃ c ∈ W, c ∉ S := by
  rw [nhds_pi, Filter.mem_pi] at hW
  obtain ⟨I, hI, t, ht, hsub⟩ := hW
  obtain ⟨N, hN⟩ := hI.bddAbove
  let g : (ℕ → ℕ) → (ℕ → ℕ) := fun f n ↦ if n ≤ N then b n else f (n - (N + 1))
  have hg : Function.Injective g := by
    intro f f' h
    funext m
    have := congrFun h (m + (N + 1))
    simpa [g, show ¬ m + (N + 1) ≤ N by omega] using this
  have hgW : ∀ f, g f ∈ W := fun f ↦ hsub fun i hi ↦ by
    have : i ≤ N := hN hi
    simp only [g, this, ite_true]
    exact mem_of_mem_nhds (ht i)
  by_contra hcon
  push Not at hcon
  have hrange : (range g).Countable := hS.mono (by rintro _ ⟨f, rfl⟩; exact hcon _ (hgW f))
  have : Countable (ℕ → ℕ) := by
    have := hrange.to_subtype
    exact Function.Injective.countable (f := Set.rangeFactorization g)
      (Set.rangeFactorization_injective.mpr hg)
  exact not_countable_nat_fun this


/-- The full fibre over a base point outside the deleted base points. -/
noncomputable def fiberIncl (b : B) (hb : b ∉ range baseSeq) (d : RigidDendrite) : Space :=
  ⟨(b, d), by rintro ⟨n, hn⟩; exact hb ⟨n, congrArg Prod.fst hn⟩⟩

/-- The inclusion of a full fibre is continuous. -/
theorem continuous_fiberIncl (b : B) (hb : b ∉ range baseSeq) : Continuous (fiberIncl b hb) :=
  Continuous.subtype_mk (continuous_const.prodMk continuous_id) _

/-- Some base point carries no deleted point. -/
theorem exists_notMem_range : ∃ b : B, b ∉ range baseSeq := by
  obtain ⟨c, -, hc⟩ := exists_mem_notMem (countable_range baseSeq) (b := 0) univ_mem
  exact ⟨c, hc⟩

/-- The space is not totally disconnected: it contains a full fibre, a copy of the rigid
dendrite. -/
theorem not_totallyDisconnectedSpace : ¬ TotallyDisconnectedSpace Space := by
  intro h
  obtain ⟨b, hb⟩ := exists_notMem_range
  have := RigidDendrite.connectedSpace
  obtain ⟨d, d', hdd'⟩ := RigidDendrite.nontrivial.exists_pair_ne
  have hpc : IsPreconnected (range (fiberIncl b hb)) :=
    isPreconnected_range (continuous_fiberIncl b hb)
  have := h.isTotallyDisconnected_univ _ (subset_univ _) hpc ⟨d, rfl⟩ ⟨d', rfl⟩
  exact hdd' (congrArg (fun z : Space ↦ z.val.2) this)

/-- The space is not locally connected: components lie in single fibres (Baire space is totally
disconnected), and no fibre contains a nonempty open set. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace Space := by
  intro h
  obtain ⟨b, hb⟩ := exists_notMem_range
  obtain ⟨d⟩ := RigidDendrite.nontrivial.to_nonempty
  set x := fiberIncl b hb d
  have hC : connectedComponent x ∈ 𝓝 x :=
    isOpen_connectedComponent.mem_nhds mem_connectedComponent
  obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype _ _ _).1 hC
  have hu' : (fun c : B ↦ (c, d)) ⁻¹' u ∈ 𝓝 b :=
    (continuous_id.prodMk continuous_const).continuousAt.preimage_mem_nhds hu
  obtain ⟨c, hcu, hc⟩ := exists_mem_notMem ((countable_range baseSeq).insert b) hu'
  have hcb : c ≠ b := fun h ↦ hc (Or.inl h)
  have hcr : c ∉ range baseSeq := fun h ↦ hc (Or.inr h)
  have hy : fiberIncl c hcr d ∈ connectedComponent x := hsub hcu
  have hpc : IsPreconnected ((fun z : Space ↦ z.val.1) '' connectedComponent x) :=
    isPreconnected_connectedComponent.image _ (by fun_prop)
  exact hcb (isTotallyDisconnected_of_totallyDisconnectedSpace _ _ (subset_univ _) hpc
    ⟨_, hy, rfl⟩ ⟨x, mem_connectedComponent, rfl⟩)

end TopologyByExample.OpenProblems.Solutions.Sweep29CRigidPolish
