/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Properness
public import TopologyByExample.Forcing.ProperIteration.Souslin
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# The generic extension

The generic filter gives every Souslin tree of the ground model an antichain with nodes of
arbitrarily large countable height. It is uncountable in every larger model with the same `ω₁`,
so the tree is not a Souslin tree there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel PPointLimit ProperIteration

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (treePoset M.carrier) G)

include hG

/-- **Generic antichains.** Every Souslin tree of the ground model has, in the extension, an
antichain with nodes of arbitrarily large countable height. -/
theorem exists_antichain {T : ZFSet.{u}} (hTM : T ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier T) :
    ∃ A ∈ (M.extend _ hG).carrier, A ⊆ T ∧ (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) ∧
      ∀ β ∈ aleph1In M.carrier, ∃ x ∈ A, β ⊆ dom x := by
  have hTt : T ∈ trees M.carrier := mem_trees.mpr ⟨hTM, hT⟩
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  let g := genericSet (treePoset M.carrier) G
  have hg : g ∈ (M.extend _ hG).carrier := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ G := mem_genericSet hG.subset
  let A := ZFSet.sep (fun x ↦ ∃ p ∈ g, ∃ a F, p = ZFSet.pair a F ∧ ∃ c ∈ a,
    c = ZFSet.pair T x) T
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ p ∈ ρ 1, ∃ a F, p = ZFSet.pair a F ∧
      ∃ c ∈ a, c = ZFSet.pair (ρ 2) (ρ 0)) :=
    .bex 1 (.bex_pair 0 (.bex 1 (PureDelta0.isPair 6 4 0)))
  have hA {x : ZFSet.{u}} : x ∈ A ↔ x ∈ T ∧ ∃ a F, ZFSet.pair a F ∈ G ∧ ZFSet.pair T x ∈ a := by
    rw [ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro ⟨_, hp, a, F, rfl, _, hc, rfl⟩
      exact ⟨a, F, hgm.mp hp, hc⟩
    · rintro ⟨a, F, hp, hc⟩
      exact ⟨_, hgm.mpr hp, a, F, rfl, _, hc, rfl⟩
  refine ⟨A, sep_mem_of_definable ((hR.toDefinable1 (M := (M.extend _ hG).carrier) [g, T]
    (by simp [hg, hs hTM])).of_iff fun _ _ ↦ Iff.rfl) (hs hTM), ZFSet.sep_subset,
    fun s hsA t htA hne hst ↦ ?_, fun β hβ ↦ ?_⟩
  · obtain ⟨-, a, F, hp, ha⟩ := hA.mp hsA
    obtain ⟨-, b, H, hq, hb⟩ := hA.mp htA
    obtain ⟨r, -, hrp, hrq⟩ := hG.directed hp hq
    obtain ⟨hr, -, hrp⟩ := le_iff.mp hrp
    obtain ⟨c, K, rfl⟩ := exists_of_mem_conds hr
    have he := (pair_mem_conds.mp hr).2.2.1 _ ((condLe_pair.mp hrp).1 ha) _
      ((condLe_pair.mp (le_iff.mp hrq).2.2).1 hb) (nodeLe_pair.mpr ⟨rfl, hst⟩)
    exact hne (ZFSet.pair_inj.mp he).2
  · let Q (q : ZFSet.{u}) := ∃ a F, q = ZFSet.pair a F ∧ ∃ c ∈ a, ∃ S x, c = ZFSet.pair S x ∧
      S = T ∧ ∀ y ∈ β, y ∈ dom x
    have hQ : Definable1 M.carrier Q := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ a F, ρ 0 = ZFSet.pair a F ∧ ∃ c ∈ a,
          ∃ S x, c = ZFSet.pair S x ∧ S = ρ 1 ∧ ∀ y ∈ ρ 2, y ∈ dom x) :=
        .bex_pair 0 (.bex 1 (.bex_pair 0 ((PureDelta0.eq 1 6).and (.ball 7
          (PureDelta0.mem_dom 0 1)))))
      exact (h.toDefinable1 (M := M.carrier) [T, β] (by
        simp [hTM, trans aleph1In_mem hβ])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨q, hqG, ⟨a, F, rfl, c, hc, S, x, rfl, rfl, hx⟩, -⟩ :=
      hG.meets_definable_denseBelow hG.one_mem hQ fun q hq _ ↦ by
        obtain ⟨r, hrq, a, F, x, rfl, hx, hβx⟩ := exists_node hq hTt hβ
        exact ⟨_, hrq.mem_left, hrq, a, F, rfl, _, hx, T, x, rfl, rfl, hβx⟩
    have hn := (pair_mem_conds.mp (hG.subset hqG)).1.2.1 hc
    exact ⟨x, hA.mpr ⟨(pair_mem_nodes.mp hn).2, a, F, hqG, hc⟩, hx⟩

/-- **Souslin trees are destroyed.** No Souslin tree of the ground model is a Souslin tree in a
model containing the extension with the same `ω₁` as the ground model. -/
theorem not_isBinarySouslinTreeIn {N : Set ZFSet.{u}} [TransitiveModel N]
    (hN : (M.extend _ hG).carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier) {T : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T) :
    ¬ IsBinarySouslinTreeIn N T := fun hTN ↦ by
  obtain ⟨A, hA, hAT, hanti, hunb⟩ := exists_antichain M hG hTM hT
  obtain ⟨α, hα, hb⟩ := exists_countable_bound (hN hA) (hTN.2.2.2.2.2 A (hN hA) hAT hanti)
    (R := fun a α ↦ dom a = α)
    ((pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    fun a ha ↦ ⟨_, hTN.isOrdinal_dom (hAT ha), rfl⟩
  obtain ⟨x, hx, hαx⟩ := hunb α (h1 ▸ hα)
  obtain ⟨_, hγ, rfl⟩ := hb x hx
  exact ZFSet.mem_irrefl _ (hαx hγ)

/-- The forcing preserves `ω₁`. -/
theorem aleph1In_extend_eq : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
  proper_preserves_aleph1 M _ isProperIn_treePoset hG

omit hG in
/-- The poset destroys all Souslin trees of the model. -/
theorem destroysSouslinTrees : DestroysSouslinTrees M (treePoset M.carrier) :=
  fun _ hH _ hTM hT ↦ not_isBinarySouslinTreeIn M hH (fun _ h ↦ h) (aleph1In_extend_eq M hH) hTM hT

end TopologyByExample.Forcing.TreePoset
