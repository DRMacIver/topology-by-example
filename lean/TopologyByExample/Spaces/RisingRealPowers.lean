/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RealsContinuumPower
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.TinyBundle062
import TopologyByExample.Theorems.LeafBundle031

/-!
# A sum of real powers with strictly increasing cardinalities

The connected components are strongly locally homogeneous but pairwise
nonhomeomorphic. This gives infinitely many orbits and no isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.RisingRealPowers

/-- The first index set is the unit interval. Later ones are the preceding powers. -/
def Index : ℕ → Type
  | 0 => unitInterval
  | n + 1 => Index n → ℝ

/-- The real power at stage n. -/
abbrev Block (n : ℕ) := Index n → ℝ

/-- The topological sum, with a separate copy of each real power. -/
abbrev Space := Σ n, Block n

private theorem strict : StrictMono (fun n ↦ #(Block n)) := by
  apply strictMono_nat_of_lt_succ
  intro n
  change #(Block n) < #(Block n → ℝ)
  rw [mk_arrow, lift_uzero, lift_uzero]
  exact cantor' _ (b := #ℝ) (by rw [mk_real]; exact one_lt_aleph0.trans aleph0_lt_continuum)

/-- The second summand already exceeds the cardinal bound for separable Hausdorff spaces. -/
theorem large : ¬ #Space ≤ 2 ^ 𝔠 := by
  have h : #(Block 0) = 2 ^ 𝔠 := RealsContinuumPower.cardinality
  rw [← h]
  exact not_le_of_gt ((strict (Nat.zero_lt_succ 0)).trans_le
    (mk_le_of_injective (f := Sigma.mk (β := Block) 1) sigma_mk_injective))

/-- A copy of the continuum power of the real line obstructs first countability. -/
theorem not_firstCountable : ¬ FirstCountableTopology Space := by
  intro h
  have he : IsEmbedding (Sigma.mk (β := Block) 0) := .sigmaMk
  exact RealsContinuumPower.not_firstCountableTopology he.firstCountableTopology

/-- The compact-open group property would pass to the clopen first summand. -/
theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space := by
  intro h
  have he : IsEmbedding (Sigma.mk (β := Block) 0) := .sigmaMk
  have hc := HomeoGroups.compactOpenHomeoGroup_of_isClopen
    (show IsClopen (range (Sigma.mk (β := Block) 0)) from isClopen_range_sigmaMk)
  exact HomeoGroups.infinitePower_real_not_compactOpenHomeoGroup (ι := unitInterval)
    ((Homeomorph.compactOpenHomeoGroup_iff he.toHomeomorph).mpr hc)

private theorem bound (e : Space ≃ₜ Space) (z : Space) :
    #(Block z.1) ≤ #(Block (e z).1) := by
  let f : Block z.1 → Space := e ∘ Sigma.mk z.1
  have h : range f ⊆ range (Sigma.mk (β := Block) (e z).1) :=
    (isPreconnected_range (e.continuous.comp continuous_sigmaMk)).subset_isClopen
      isClopen_range_sigmaMk ⟨e z, ⟨z.2, rfl⟩, ⟨(e z).2, rfl⟩⟩
  have hle := mk_le_mk_of_subset h
  rwa [mk_range_eq f (e.injective.comp sigma_mk_injective),
    mk_range_eq _ sigma_mk_injective] at hle

private theorem preserves (e : Space ≃ₜ Space) (z : Space) : z.1 = (e z).1 := by
  apply strict.injective
  exact le_antisymm (bound e z) (by simpa using bound e.symm (e z))

/-- Different summands cannot belong to the same orbit. -/
theorem not_finitelyManyOrbits : ¬ FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, hcover⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  apply infinite_univ (α := ℕ)
  apply (hs.image Sigma.fst).subset
  intro n _
  obtain ⟨z, hz, e, he⟩ := hcover ⟨n, 0⟩
  exact ⟨z, hz, (preserves e z).trans (congrArg Sigma.fst he)⟩

private def onBlocks (g : ∀ n, Block n ≃ₜ Block n) : Space ≃ₜ Space where
  toEquiv := Equiv.sigmaCongrRight fun i ↦ (g i).toEquiv
  continuous_toFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (g i).continuous
  continuous_invFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (g i).symm.continuous

/-- Translating all coordinates by one moves every point. -/
theorem not_hfpp : ¬ HomeomorphismFixedPointProperty Space := by
  intro h
  obtain ⟨⟨n, x⟩, he⟩ := h.out (onBlocks fun n ↦ Homeomorph.addRight (1 : Block n))
  have hi : Nonempty (Index n) := by
    cases n with
    | zero => exact ⟨(0 : unitInterval)⟩
    | succ k => exact ⟨(0 : Block k)⟩
  have hx : x + 1 = x := sigma_mk_injective he
  exact one_ne_zero (add_left_cancel (hx.trans (add_zero x).symm))

/-- The local motions in each real power extend by the identity. -/
theorem slh : StronglyLocallyHomogeneousSpace Space := by
  refine ⟨?_⟩
  rintro ⟨n, x⟩ W hw hx
  have : RealVectorTopologySpace (Block n) :=
    ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  obtain ⟨V, hv, hxv, hsub, ht⟩ := (RealVectorTopologySpace.slh (E := Block n)).out x
    (Sigma.mk n ⁻¹' W) (hw.preimage continuous_sigmaMk) hx
  refine ⟨Sigma.mk n '' V, isOpenMap_sigmaMk V hv, mem_image_of_mem _ hxv,
    image_subset_iff.mpr hsub, ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  obtain ⟨e, he, hfix⟩ := ht a ha b hb
  let g : ∀ i, Block i ≃ₜ Block i := Function.update (fun _ ↦ Homeomorph.refl _) n e
  refine ⟨onBlocks g, ?_, ?_⟩
  · change Sigma.mk n (g n a) = _
    simp only [g, Function.update_self, he]
  · rintro ⟨i, y⟩ hy
    change Sigma.mk i (g i y) = _
    by_cases h : i = n
    · subst i
      rw [show g n = e from Function.update_self .., hfix y (fun hu ↦ hy ⟨y, hu, rfl⟩)]
    · rw [show g i = Homeomorph.refl _ from Function.update_of_ne h ..]
      rfl

end TopologyByExample.RisingRealPowers
