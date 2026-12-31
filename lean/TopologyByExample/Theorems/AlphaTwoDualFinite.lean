/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoDualFan
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# Compact families of homomorphisms on a precompact group

If compact subsets determine the topology, the common kernel of a
compact family of homomorphisms to a finite discrete group is open.
Precompactness then bounds the number of homomorphisms in the family.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.CompactDual

open TopologicalSpace

variable {G Y : Type*} [AddGroup G] [TopologicalSpace G]
  [AddGroup Y] [TopologicalSpace Y] [Finite Y] [DiscreteTopology Y]

theorem common_open [CompactlyCoherentSpace G] {A : Set (G →ₜ+ Y)} (ha : IsCompact A) :
    IsOpen {x : G | ∀ f ∈ A, f x = 0} := by
  refine CompactlyCoherentSpace.isOpen_iff.mpr fun K hk ↦ ?_
  let V (f : A) := {g : G →ₜ+ Y | EqOn g f.val K}
  have hv (f : A) : IsOpen (V f) :=
    (agree_open f.val.toContinuousMap hk).preimage
      (ContinuousAddMonoidHom.isInducing_toContinuousMap G Y).continuous
  obtain ⟨u,hu⟩ := ha.elim_finite_subcover V hv fun f hf ↦
    mem_iUnion.mpr ⟨⟨f,hf⟩,fun _ _ ↦ rfl⟩
  have he : (Subtype.val : K → G) ⁻¹' {x | ∀ f ∈ A, f x = 0} =
      ⋂ f ∈ (u : Set A), {x : K | f.val x.val = 0} := by
    ext x
    constructor
    · exact fun hx ↦ mem_iInter₂.mpr fun f _ ↦ hx f.val f.property
    · intro hx g hg
      obtain ⟨f,hf,hgf⟩ := mem_iUnion₂.mp (hu hg)
      exact (hgf x.property).trans (mem_iInter₂.mp hx f hf)
  rw [he]
  exact u.finite_toSet.isOpen_biInter fun f _ ↦
    (isOpen_discrete {0}).preimage (f.val.continuous.comp continuous_subtypeVal)

/-- A finite family of translates of each identity neighbourhood covers G. -/
def Precompact (G : Type*) [AddGroup G] [TopologicalSpace G] : Prop :=
  ∀ U : Set G, U ∈ 𝓝 0 → ∃ d : Finset G, ∀ x, ∃ g ∈ d, x - g ∈ U

theorem anti [CompactlyCoherentSpace G] (h : Precompact G) :
    AnticompactSpace (G →ₜ+ Y) := by
  constructor
  intro A ha
  obtain ⟨d,hd⟩ := h _ ((common_open ha).mem_nhds (show ∀ f ∈ A, f 0 = 0 from
    fun f _ ↦ map_zero f))
  let t (f : A) (x : d) := f.val x.val
  have ht : Injective t := by
    intro f g he
    apply Subtype.ext
    apply ContinuousAddMonoidHom.ext
    intro x
    obtain ⟨y,hy,hm⟩ := hd x
    have he' : f.val y = g.val y := congrFun he ⟨y,hy⟩
    have hm' (r : A) : r.val x = r.val y :=
      sub_eq_zero.mp ((map_sub _ _ _).symm.trans (hm r.val r.property))
    exact (hm' f).trans (he'.trans (hm' g).symm)
  exact Finite.of_injective t ht

/-- In particular no sequence of nonzero homomorphisms can eventually
vanish on every compact subset of G. -/
theorem no_eventual [CompactlyCoherentSpace G] (h : Precompact G)
    (u : ℕ → (G →ₜ+ Y)) (hne : ∀ n, u n ≠ 0) :
    ¬∀ K : Set G, IsCompact K → ∀ᶠ n in atTop, ∀ x ∈ K, u n x = 0 := by
  intro he
  have ht : Tendsto u atTop (𝓝 0) := by
    apply (ContinuousAddMonoidHom.isInducing_toContinuousMap G Y).tendsto_nhds_iff.mpr
    refine ContinuousMap.tendsto_nhds_compactOpen.mpr fun K hk U _ hu ↦ ?_
    filter_upwards [he K hk] with n hn
    intro x hx
    exact (hn x hx).symm ▸ (show (0 : Y) ∈ U from hu hx)
  have hf := (anti h).finite_of_isCompact _ ht.isCompact_insert_range
  have hz : (0 : G →ₜ+ Y) ∈ range u :=
    (hf.subset (subset_insert _ _)).isClosed.mem_of_tendsto ht
      (Eventually.of_forall fun i ↦ mem_range_self i)
  obtain ⟨n,hn⟩ := hz
  exact hne n hn

end TopologyByExample.Alpha.CompactDual
