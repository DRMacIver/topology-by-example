/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Rows
public import TopologyByExample.Forcing.PnRows.SouslinOrder
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.FarRelationRows.Components
import TopologyByExample.Forcing.Definability.Operations

/-!
# Numbered colourings on finite blocks

The ground-model numbering lists every finite relation, including relations which need not be
legal colourings. Pass to an unbounded family in which all assignments outside the numbered
blocks occur in every member. For any finite family with no edges between different blocks,
take the union of only the legal colourings. This gives a common lower bound in the numbered
order, since illegal codes represent its greatest element.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {N : Set ZFSet.{u}} [TransitiveModel N] {ρ I s d W T : ZFSet.{u}}

/-- Every assignment not present throughout the family lies in its own block. -/
theorem IsFiniteListing.blocks (h : IsFiniteListing (aleph1In N) ρ) (hr : ρ ∈ N)
    (hs : s ∈ N) (hsf : ZFSet.IsFunc (aleph1In N) (aleph1In N) s)
    (hI : I ∈ N) (hIs : I ⊆ aleph1In N) (hIu : IsCofinalAleph1In N I) :
    ∃ K ⊆ I, ∃ d m, IsBlocks N K d m ∧ ∀ k ∈ K, ∀ l ∈ K, ∀ x n,
      Tr ρ (apply s k) x n → Tr ρ (apply s l) x n ∨ ∃ a, Tr d k x a := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  let g := ZFSet.pairSep (fun k z ↦ ZFSet.pair (apply s k) z ∈ ρ) (aleph1In N)
    (ZFSet.prod (aleph1In N) ZFSet.omega)
  have hg : g ∈ N := pairSep_mem (by zfdef [DefTerm.apply]) hO (prod_mem hO hw)
  have hgs : g ⊆ ZFSet.prod (aleph1In N) (ZFSet.prod (aleph1In N) ZFSet.omega) := by
    intro z hz
    obtain ⟨k, hk, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hk, hy⟩
  have hgm {k z} (hk : k ∈ I) : ZFSet.pair k z ∈ g ↔ ZFSet.pair (apply s k) z ∈ ρ :=
    pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun hz ↦
      ⟨hIs hk, (ZFSet.pair_mem_prod.mp (h.subset hz)).2, hz⟩⟩
  obtain ⟨L, hL, hLI, hLu, r, -, -, hd, ha⟩ := exists_deltaSystem hI hIs hIu hg hgs
    fun k hk ↦ (h.finite _ (apply_mem_codomain hsf (hIs hk))).subset fun _ hx ↦ (hgm hk).mp hx
  let D := ZFSet.pairSep (fun k x ↦ ∃ n ∈ ZFSet.omega, Tr ρ (apply s k) x n)
    (aleph1In N) (aleph1In N)
  have hD : D ∈ N := pairSep_mem (by unfold Tr; zfdef [DefTerm.apply]) hO hO
  have hDs : D ⊆ ZFSet.prod (aleph1In N) (aleph1In N) := by
    intro z hz
    obtain ⟨k, hk, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hk, hx⟩
  have hDm {k x n} (hk : k ∈ L) (hx : Tr ρ (apply s k) x n) : ZFSet.pair k x ∈ D := by
    obtain ⟨hx', hn⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (h.subset hx)).2
    exact pair_mem_pairSep.mpr ⟨hIs (hLI hk), hx', n, hn, hx⟩
  obtain ⟨K, r', d, m, hKL, hshare, hblock, -, hb⟩ := exists_blocks hD hDs hL
    (fun _ hx ↦ hIs (hLI hx)) hLu fun k hk ↦ by
      refine ((h.finite _ (apply_mem_codomain hsf (hIs (hLI hk)))).image
        FarRelationRows.fst).subset fun x hx ↦ ?_
      obtain ⟨-, -, n, -, hn⟩ := pair_mem_pairSep.mp hx
      exact ⟨_, hn, FarRelationRows.fst_pair⟩
  refine ⟨K, fun _ hx ↦ hLI (hKL hx), d, m, hb, fun k hk l hl x n hx ↦ ?_⟩
  by_cases hkl : k = l
  · exact .inl (hkl ▸ hx)
  have hxD := hDm (hKL hk) hx
  by_cases hx' : x ∈ r'
  · obtain ⟨-, -, n', -, hn'⟩ := pair_mem_pairSep.mp (hshare k hk l hl x hx' hxD)
    have hxg := (hgm (hLI (hKL hk))).mpr hx
    have hyg := (hgm (hLI (hKL hl))).mpr hn'
    have hxr := hd k (hKL hk) l (hKL hl) hkl x n n' hxg hyg
    exact .inl ((hgm (hLI (hKL hl))).mp (ha k (hKL hk) l (hKL hl) x hxr n hxg))
  exact .inr (hblock k hk x hx' hxD)

/-- The union of the legal codes is a common extension. -/
theorem IsFiniteListing.combine (h : IsFiniteListing W ρ)
    (F : Finset ZFSet.{u}) (hf : ∀ k ∈ F, apply s k ∈ W)
    (hb : ∀ k ∈ F, ∀ l ∈ F, ∀ x n, Tr ρ (apply s k) x n →
      Tr ρ (apply s l) x n ∨ ∃ a, Tr d k x a)
    (hap : ∀ k ∈ F, ∀ l ∈ F, k ≠ l → ∀ x y i j,
      Tr d k x i → Tr d l y j → ZFSet.pair x y ∉ T) :
    ∃ ζ ∈ W, ∀ k ∈ F, SpecialLe W T ρ ζ (apply s k) := by
  classical
  let S := {z | ∃ k ∈ F, Fits W T ρ (apply s k) ∧ ZFSet.pair (apply s k) z ∈ ρ}
  have hs : S.Finite := by
    refine (F.finite_toSet.biUnion fun k hk ↦ h.finite _ (hf k hk)).subset ?_
    rintro z ⟨k, hk, _, hz⟩
    exact Set.mem_biUnion hk hz
  obtain ⟨ζ, hζ, he⟩ := h.surj hs.toFinset fun z hz ↦ by
    obtain ⟨k, -, -, hk⟩ := hs.mem_toFinset.mp hz
    exact (ZFSet.pair_mem_prod.mp (h.subset hk)).2
  have hm {z} : ZFSet.pair ζ z ∈ ρ ↔ z ∈ S := (he z).trans hs.mem_toFinset
  have hfit : Fits W T ρ ζ := by
    intro x n hx
    obtain ⟨k, hk, hkf, hxk⟩ := hm.mp hx
    refine ⟨(hkf x n hxk).1, fun y hy ↦ ?_⟩
    obtain ⟨l, hl, hlf, hyl⟩ := hm.mp hy
    by_cases hkl : k = l
    · subst l
      exact (hkf x n hxk).2 y hyl
    rcases hb k hk l hl x n hxk with hx' | ⟨i, hi⟩
    · exact (hlf x n hx').2 y hyl
    rcases hb l hl k hk y n hyl with hy' | ⟨j, hj⟩
    · exact (hkf x n hxk).2 y hy'
    exact hap k hk l hl hkl x y i j hi hj
  exact ⟨ζ, hζ, fun k hk hkf ↦ .inr ⟨hfit, fun _ hz ↦ hm.mpr ⟨k, hk, hkf, hz⟩⟩⟩

end TopologyByExample.Forcing.PnRows
