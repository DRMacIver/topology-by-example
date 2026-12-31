/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoDualFinite
import all TopologyByExample.Theorems.CoverGames

/-!
# A countable cover by kernels without eventual selections

Suppose every compact subset is annihilated by some nonzero
homomorphism to a fixed finite discrete group. A countable k-cover by
their kernels can then witness the failure of countably many compact
tests for a countable family of open sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.CompactDual

open TopologicalSpace

open CoverGames

variable {G Y : Type*} [AddGroup G] [TopologicalSpace G]
  [AddGroup Y] [TopologicalSpace Y] [Finite Y] [DiscreteTopology Y]

/-- A proper kernel from the specified target group. -/
def Kernel (Y : Type*) [AddGroup Y] [TopologicalSpace Y] (U : Set G) :=
  ∃ f : G →ₜ+ Y, f ≠ 0 ∧ U = {x | f x = 0}

theorem no_gamma [CompactlyCoherentSpace G] (h : Precompact G)
    (V : ℕ → Set G) (hv : ∀ n, Kernel Y (V n)) :
    ¬∀ K : Set G, IsCompact K → ∀ᶠ n in atTop, K ⊆ V n := by
  choose f hf he using hv
  intro hg
  apply no_eventual h f hf
  intro K hk
  filter_upwards [hg K hk] with n hn
  rw [he] at hn
  exact fun _ hx ↦ hn hx

theorem fails_tests [CompactlyCoherentSpace G] (h : Precompact G)
    {V : Set (Set G)} (hv : Legal .compact V) (he : ∀ U ∈ V, Kernel Y U)
    (L : ℕ → Set G) (hl : ∀ n, IsCompact (L n)) :
    ∃ K, IsCompact K ∧ ∀ n, ∃ U ∈ V, L n ⊆ U ∧ ¬K ⊆ U := by
  choose U hu hs using fun n ↦ hv.2.2.2 _ ((finite_Iic n).isCompact_biUnion fun i _ ↦ hl i)
  by_contra! hn
  apply no_gamma h U (fun i ↦ he _ (hu i))
  intro K hk
  obtain ⟨n,hn⟩ := hn K hk
  filter_upwards [eventually_ge_atTop n] with i hi
  exact hn (U i) (hu i) ((subset_biUnion_of_mem hi).trans (hs i))

omit [Finite Y] in
theorem countable_kernels (hl : CountableSubcover .compact G)
    (hm : ∀ K : Set G, IsCompact K → ∃ f : G →ₜ+ Y, f ≠ 0 ∧ ∀ x ∈ K, f x = 0) :
    ∃ V : Set (Set G), V.Countable ∧ Legal .compact V ∧ ∀ U ∈ V, Kernel Y U := by
  let S := {U : Set G | Kernel Y U}
  have hs : Covers .compact S := by
    intro K hk
    obtain ⟨f,hf,hg⟩ := hm K hk
    exact ⟨_,⟨f,hf,rfl⟩,fun _ hx ↦ hg _ hx⟩
  have ho : ∀ U ∈ S, IsOpen U := by
    rintro _ ⟨f,_,rfl⟩
    exact (isOpen_discrete {0}).preimage f.continuous
  have hne : univ ∉ S := by
    rintro ⟨f,hf,he⟩
    exact hf (ContinuousAddMonoidHom.ext fun x ↦
      (show x ∈ {x | f x = 0} from he ▸ mem_univ x))
  obtain ⟨U,hU,_⟩ := hs _ isCompact_empty
  obtain ⟨V,hv,hc,hv'⟩ := hl.out S ⟨⟨U,hU⟩,ho,fun _ ↦ hne,hs⟩
  obtain ⟨W,hw,_⟩ := hv' _ isCompact_empty
  exact ⟨V,hc,⟨⟨W,hw⟩,fun _ hu ↦ ho _ (hv hu),fun _ hu ↦ hne (hv hu),hv'⟩,fun _ hu ↦ hv hu⟩

end TopologyByExample.Alpha.CompactDual
