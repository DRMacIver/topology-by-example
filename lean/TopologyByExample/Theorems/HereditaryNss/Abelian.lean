/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Descending
public import TopologyByExample.Theorems.HereditaryNss.Cyclic
public import TopologyByExample.Theorems.HereditaryNss.Avoid

/-!
# Connected compact abelian groups with the local test

Baire's theorem makes a countable increasing chain of character groups
visible on one closed cyclic subgroup. The cyclic subgroup has no small
subgroups, forcing a repeat in the chain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open OpenProblems.Solutions.CompactAbelian

variable {A : Type} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A]
  [T2Space A] [CompactSpace A]

local notation "Char" => ContinuousMonoidHom A Circle

/-- Finite generation of the dual implies absence of small subgroups. -/
theorem small_of_dual_fg (h : IsMulFG Char) : Small A := by
  obtain ⟨s, hs⟩ := Group.isMulFG_iff.mp h
  apply small_of_separating s
  intro a ha
  by_contra hn
  obtain ⟨χ, hχ⟩ := charsSeparate_of_compact A a hn
  let e : Char →* Circle :=
    { toFun := fun χ ↦ χ a
      map_one' := rfl
      map_mul' := fun _ _ ↦ rfl }
  have hk : Subgroup.closure (s : Set Char) ≤ e.ker :=
    (Subgroup.closure_le _).mpr fun ψ hψ ↦ ha ψ hψ
  rw [hs] at hk
  exact hχ (hk (Subgroup.mem_top χ))

/-- The local test gives the no-small-subgroups property in a connected
compact abelian group. -/
theorem abelian_small [ConnectedSpace A] (h : LocalTest A) : Small A := by
  apply small_of_dual_fg
  by_contra hn
  obtain ⟨S, hs, hc⟩ := strict_chain hn
  obtain ⟨x, hx⟩ := avoids_kernels hc
  obtain ⟨χ, hχ, he⟩ := exists_mem_notMem_of_lt (hs (Nat.zero_lt_one))
  have hx' : ¬ IsOfFinOrder (χ x) := by
    intro hf
    obtain ⟨n, hₙ, hp⟩ := hf.exists_pow_eq_one
    have hχn : χ ^ n = 1 :=
      hx _ (mem_iUnion.mpr ⟨1, (S 1).pow_mem hχ n⟩)
        (by rw [ContinuousMonoidHom.pow_apply]; exact hp)
    have h₁ : χ = 1 := by
      refine ContinuousMonoidHom.ext (trivial_of_bounded small_circle
        (f := χ.toMonoidHom) χ.continuous hₙ ?_)
      intro y
      change χ y ^ n = 1
      rw [← ContinuousMonoidHom.pow_apply, hχn]
      rfl
    exact he (h₁.symm ▸ (S 0).one_mem)
  let W := (Subgroup.zpowers x).topologicalClosure
  have : CompactSpace W := isCompact_iff_compactSpace.mp
    (Subgroup.isClosed_topologicalClosure _).isCompact
  have : IsMulFG (ContinuousMonoidHom W Circle) := dual_fg (small_cyclic h χ hx')
  let e : ContinuousMonoidHom W A := ⟨W.subtype, continuous_subtypeVal⟩
  let f : Char →* ContinuousMonoidHom W Circle :=
    { toFun := fun ψ ↦ ψ.comp e
      map_one' := ContinuousMonoidHom.ext fun _ ↦ rfl
      map_mul' := fun _ _ ↦ ContinuousMonoidHom.ext fun _ ↦ rfl }
  obtain ⟨m, hm⟩ := chain_repeat (fun i ↦ (S i).map f)
    fun _ _ hij ↦ Subgroup.map_mono (hs.monotone hij)
  obtain ⟨ψ, hψ, heψ⟩ := exists_mem_notMem_of_lt (hs (Nat.lt_succ_self m))
  have hf : f ψ ∈ (S m).map f := hm.symm ▸ Subgroup.mem_map_of_mem f hψ
  obtain ⟨φ, hφ, hfφ⟩ := hf
  have hφψ : φ x = ψ x := DFunLike.congr_fun hfφ
    ⟨x, Subgroup.le_topologicalClosure _ (Subgroup.mem_zpowers x)⟩
  have heq : φ / ψ = 1 := by
    refine hx _ (mem_iUnion.mpr ⟨m + 1, (S _).div_mem
      (hs.monotone (Nat.le_succ m) hφ) hψ⟩) ?_
    change φ x / ψ x = 1
    exact div_eq_one.mpr hφψ
  exact heψ (div_eq_one.mp heq ▸ hφ)

end TopologyByExample.HereditaryNss
