/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BranchingTower.Tower
public import TopologyByExample.Forcing.PartitionQSet.Partition

/-!
# Lines whose marks form a branching tower

There are a partition of the Cantor space into closed sets and a tower formed by the marks on its
lines, such that the difference of any two successive rows meets every cone of the tree of finite
binary sequences infinitely often. Hence the rows `A` of the tower can be chosen converging to
different branches.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel PartitionForcing BoundedQSet PartitionTight PPointLimit Encodable
open PartitionQSet (Lines)

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A system and a tower formed by its marks give good lines. -/
theorem exists_lines_of_system {E ι C B A e : ZFSet.{u}} {G U : ZFSet.{u} → Set ℕ}
    (h : System V E ι C B G U) (hs : Setting V B A e ∅) : ∃ X, Lines V C B A e X := by
  have h1 := aleph1In_mem (M := V)
  have hp (W : Set ZFSet.{u}) [TransitiveModel W] {θ N x y : ZFSet.{u}} (hm : Model W θ N)
      (h : ZFSet.pair x y ∈ N) := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  refine ⟨ZFSet.pair (ZFSet.pair primSet ι) (ZFSet.pair (ZFSet.pair (aleph1In V) C)
    (ZFSet.pair (ZFSet.pair (Index V) B) (ZFSet.pair A (ZFSet.pair e rndBinSeqs)))), h.memC,
    pair_mem (pair_mem primSet_mem h.memι) (pair_mem (pair_mem h1 h.memC)
      (pair_mem (pair_mem (prod_mem h1 omega_mem) hs.memB)
        (pair_mem hs.memA (pair_mem hs.meme rndBinSeqs_mem)))), h.isDisjoint, hs,
    fun θ N hm hX ↦ ?_, fun W _ θ N hm hX ↦ ?_⟩
  · obtain ⟨h₁, h₂⟩ := hp V hm hX
    obtain ⟨hprim, hι⟩ := hp V hm h₁
    obtain ⟨h₃, h₄⟩ := hp V hm h₂
    obtain ⟨h1N, hC⟩ := hp V hm h₃
    obtain ⟨hΩ, hB⟩ := hp V hm (hp V hm h₄).1
    obtain ⟨ℓ, hℓ, hk⟩ := h.exists_isGoodLine hm hι h1N
    exact ⟨⟨hm, hprim⟩, hC, hΩ, hB, ℓ,
      ⟨hℓ.idx, hℓ.steep, hℓ.arith, hℓ.mono, fun j ↦ (hℓ.bound j).2, hk⟩, hℓ.fast, hℓ.covers⟩
  · obtain ⟨hA, h₁⟩ := hp W hm.model (hp W hm.model (hp W hm.model hX).2).2 |>.2 |> hp W hm.model
    exact ⟨hA, hp W hm.model h₁⟩

/-- **The branching tower of marks.** Under the continuum hypothesis there are a tower and a family
with good lines such that the rows of `A` are separated by a countable family of sets. -/
theorem exists_branchingLines (hCH : CHIn V) :
    ∃ C B A e X P, Lines V C B A e X ∧ P ∈ V ∧ Separated (aleph1In V) A P := by
  obtain ⟨g, W, hWV, hW, hWi⟩ := exists_isCones (V := V)
  obtain ⟨E, ι, C, B, A, e, G, U, h, hs, hdense⟩ := exists_denseSystem hCH hWV hWi
  obtain ⟨A', hA', -, hT, hsep⟩ := exists_separated hW hs.memA hs.tower hdense
  obtain ⟨X, hX⟩ := exists_lines_of_system h ⟨hs.memB, hA', hs.meme, hs.memY, hs.code, hT⟩
  exact ⟨C, B, A', e, X, W, hX, hWV, hsep⟩

end TopologyByExample.Forcing.BranchingTower
