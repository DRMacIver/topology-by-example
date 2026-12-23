/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.PnAronszajn.Chains
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.CoveredNodes.Delta

/-!
# Incomparable candidates above the nodes of a tree order

A family of `k` nodes for each index `ξ` in an unbounded set `J` is given by functions `s m` on
`ω₁`, `m < k`. Let `S` be a tree order with countably many traces below each countable ordinal, and
let `L` be a finite set of coordinates in which the family has no unbounded chain. Above each live
node `e` of the coordinate `i` we find any finite number of indices such that in the coordinates
in `L` their nodes are pairwise incomparable and have the same trace below `e`.

* `HasTraces`: there are countably many traces.
* `nodes`: the nodes of a coordinate.
* `exists_candidates`: the indices for one node, by a uniform ultrafilter.
* `exists_candidate_functions`: the indices as functions of the node, in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S J A s : ZFSet.{u}}

/-- For each countable `δ` there are countably many sets of predecessors in `δ`. -/
@[expose] def HasTraces (O S : ZFSet.{u}) : Prop :=
  ∀ δ ∈ O, ∃ δ' ∈ O, ∀ y ∈ O, ∃ y' ∈ δ', ∀ x ∈ δ, ZFSet.pair x y ∈ S ↔ ZFSet.pair x y' ∈ S

/-- The values of the function `s` on `J`. -/
@[expose] noncomputable def nodes (O s J : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y ↦ ∃ ξ ∈ J, ZFSet.pair ξ y ∈ s) O

/-- The nodes belong to the model. -/
theorem nodes_mem (hs : s ∈ N) (hJ : J ∈ N) : nodes (aleph1In N) s J ∈ N :=
  sep_mem_of_definable (by zfdef) aleph1In_mem

/-- The nodes are the values of the function. -/
theorem mem_nodes (hsf : ZFSet.IsFunc (aleph1In N) (aleph1In N) s) (hJO : J ⊆ aleph1In N)
    {y : ZFSet.{u}} : y ∈ nodes (aleph1In N) s J ↔ ∃ ξ ∈ J, apply s ξ = y := by
  have hsi := isFunction_of_isFunc hsf
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, ξ, hξ, h⟩ ↦ ⟨ξ, hξ, apply_eq_of_mem hsi h⟩, ?_⟩
  rintro ⟨ξ, hξ, rfl⟩
  exact ⟨apply_mem_codomain hsf (hJO hξ), ξ, hξ,
    pair_apply_mem hsi ((dom_eq_of_isFunc hsf).symm ▸ hJO hξ)⟩

/-- A function on `ω₁` which is injective on `J`. -/
structure IsCoordinate (N : Set ZFSet.{u}) [TransitiveModel N] (J s : ZFSet.{u}) : Prop where
  /-- The function belongs to the model. -/
  mem : s ∈ N
  /-- It is a function from `ω₁` to `ω₁`. -/
  func : ZFSet.IsFunc (aleph1In N) (aleph1In N) s
  /-- Different indices have different nodes. -/
  inj : ∀ ξ ∈ J, ∀ η ∈ J, apply s ξ = apply s η → ξ = η

namespace IsCoordinate

/-- The function in terms of pairs. -/
theorem pair_iff (h : IsCoordinate N J s) {ξ y : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) :
    ZFSet.pair ξ y ∈ s ↔ apply s ξ = y := by
  have hsi := isFunction_of_isFunc h.func
  refine ⟨apply_eq_of_mem hsi, ?_⟩
  rintro rfl
  exact pair_apply_mem hsi ((dom_eq_of_isFunc h.func).symm ▸ hξ)

/-- The values are countable ordinals. -/
theorem apply_mem (h : IsCoordinate N J s) {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) :
    apply s ξ ∈ aleph1In N := apply_mem_codomain h.func hξ

/-- The function is also a coordinate for smaller sets of indices. -/
theorem mono (h : IsCoordinate N J s) (hA : A ⊆ J) : IsCoordinate N A s :=
  ⟨h.mem, h.func, fun ξ hξ η hη ↦ h.inj ξ (hA hξ) η (hA hη)⟩

/-- Unboundedly many indices have large nodes. -/
theorem isCofinal_large (h : IsCoordinate N J s) (hA : A ∈ N) (hAJ : A ⊆ J)
    (hJO : J ⊆ aleph1In N) (hAu : IsCofinalAleph1In N A) {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In N) :
    IsCofinalAleph1In N (ZFSet.sep (fun ξ ↦ ∃ y ∈ aleph1In N, ZFSet.pair ξ y ∈ s ∧ γ ∈ y) A) := by
  have hO := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have hs := h.mem
  have hγN := trans hO hγ
  have hAO : A ⊆ aleph1In N := fun _ h ↦ hJO (hAJ h)
  have hγ' := isLimitOrdinal_aleph1In.2.2 γ hγ
  have hγN' := trans hO hγ'
  let B := ZFSet.sep (fun ξ ↦ ∃ y ∈ insert γ γ, ZFSet.pair ξ y ∈ s) A
  have hB : B ∈ N := sep_mem_of_definable (by zfdef) hA
  have hBc : IsCountableIn N B := SouslinPair.countable_of_relation hB hγN'
    (isCountableIn_of_mem_aleph1In hγ') (R := fun ξ y ↦ ZFSet.pair ξ y ∈ s) (by zfdef)
      (fun ξ hξ ↦ (ZFSet.mem_sep.mp hξ).2) fun ξ hξ η hη y _ h1 h2 ↦ by
        have hξ := (ZFSet.mem_sep.mp hξ).1
        have hη := (ZFSet.mem_sep.mp hη).1
        exact h.inj ξ (hAJ hξ) η (hAJ hη)
          (((h.pair_iff (hAO hξ)).mp h1).trans ((h.pair_iff (hAO hη)).mp h2).symm)
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hB
    (fun ξ hξ ↦ hAO (ZFSet.mem_sep.mp hξ).1) hBc
  intro δ hδ
  obtain ⟨ξ, hξ, hδξ⟩ := isCofinal_above hAO hAu hβ δ hδ
  obtain ⟨hξ, hβξ⟩ := ZFSet.mem_sep.mp hξ
  have hy := h.apply_mem (hAO hξ)
  refine ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, _, hy, (h.pair_iff (hAO hξ)).mpr rfl, ?_⟩, hδξ⟩
  by_contra hno
  refine ZFSet.mem_asymm hβξ (hb ξ (ZFSet.mem_sep.mpr ⟨hξ, _, ?_,
    (h.pair_iff (hAO hξ)).mpr rfl⟩))
  rcases (ho.mem hy).mem_trichotomous (ho.mem hγ) with h' | h' | h'
  · exact ZFSet.mem_insert_iff.mpr (.inr h')
  · exact ZFSet.mem_insert_iff.mpr (.inl h')
  · exact (hno h').elim

/-- The nodes of an unbounded set of indices are unbounded. -/
theorem isCofinal_nodes (h : IsCoordinate N J s) (hA : A ∈ N) (hAJ : A ⊆ J)
    (hJO : J ⊆ aleph1In N) (hAu : IsCofinalAleph1In N A) :
    IsCofinalAleph1In N (nodes (aleph1In N) s A) := fun γ hγ ↦
  let ⟨ξ, hξ, _⟩ := h.isCofinal_large hA hAJ hJO hAu hγ γ hγ
  let ⟨hξ, y, hy, h1, h2⟩ := ZFSet.mem_sep.mp hξ
  ⟨y, ZFSet.mem_sep.mpr ⟨hy, ξ, hξ, h1⟩, h2⟩

end IsCoordinate

/-- Unboundedly many indices have large nodes in finitely many coordinates. -/
private theorem exists_large {s : ℕ → ZFSet.{u}} {k : ℕ} (hs : ∀ m < k, IsCoordinate N J (s m))
    (hA : A ∈ N) (hAJ : A ⊆ J) (hJO : J ⊆ aleph1In N) (hAu : IsCofinalAleph1In N A)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In N) (n : ℕ) (hn : n ≤ k) :
    ∃ B ∈ N, B ⊆ A ∧ IsCofinalAleph1In N B ∧ ∀ ξ ∈ B, ∀ m < n, γ ∈ apply (s m) ξ := by
  induction n with
  | zero => exact ⟨A, hA, fun _ h ↦ h, hAu, fun _ _ _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ n ih =>
    obtain ⟨B, hB, hBA, hBu, h⟩ := ih (by omega)
    have hsn := hs n (by omega)
    have hsm := hsn.mem
    have hBJ : B ⊆ J := fun _ h ↦ hAJ (hBA h)
    have hO := aleph1In_mem (M := N)
    have hγN := trans hO hγ
    refine ⟨_, sep_mem_of_definable (by zfdef) hB, fun ξ hξ ↦ hBA (ZFSet.mem_sep.mp hξ).1,
      hsn.isCofinal_large hB hBJ hJO hBu hγ, fun ξ hξ m hm ↦ ?_⟩
    obtain ⟨hξB, y, -, h1, h2⟩ := ZFSet.mem_sep.mp hξ
    rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hm | rfl
    · exact h ξ hξB m hm
    · exact ((hsn.pair_iff (hJO (hBJ hξB))).mp h1).symm ▸ h2

/-- Unboundedly many indices have the same traces in finitely many coordinates. -/
private theorem exists_same_trace {s : ℕ → ZFSet.{u}} (hSm : S ∈ N)
    (ht : HasTraces (aleph1In N) S) (hA : A ∈ N) (hAJ : A ⊆ J) (hJO : J ⊆ aleph1In N)
    (hAu : IsCofinalAleph1In N A) {e : ZFSet.{u}} (he : e ∈ aleph1In N) (L : Finset ℕ)
    (hs : ∀ l ∈ L, IsCoordinate N J (s l)) :
    ∃ B ∈ N, B ⊆ A ∧ IsCofinalAleph1In N B ∧ ∀ l ∈ L, ∀ ξ ∈ B, ∀ η ∈ B, ∀ a ∈ e,
      ZFSet.pair a (apply (s l) ξ) ∈ S → ZFSet.pair a (apply (s l) η) ∈ S := by
  classical
  induction L using Finset.induction_on with
  | empty => exact ⟨A, hA, fun _ h ↦ h, hAu, by simp⟩
  | insert l L _ ih =>
    obtain ⟨B, hB, hBA, hBu, h⟩ := ih fun l hl ↦ hs l (Finset.mem_insert_of_mem hl)
    have hsl := hs l (Finset.mem_insert_self _ _)
    have hsm := hsl.mem
    have hBO : B ⊆ aleph1In N := fun _ h ↦ hJO (hAJ (hBA h))
    have hO := aleph1In_mem (M := N)
    have heN := trans hO he
    obtain ⟨δ, hδ, hd⟩ := ht e he
    obtain ⟨y', hy', hu⟩ := hBu.exists_fibre hB hBO (trans hO hδ) (isCountableIn_of_mem_aleph1In hδ)
      (K := fun ξ y' ↦ ∃ y ∈ aleph1In N, ZFSet.pair ξ y ∈ s l ∧
        ∀ a ∈ e, ZFSet.pair a y ∈ S ↔ ZFSet.pair a y' ∈ S) (by zfdef) fun ξ hξ ↦
          let ⟨y', hy, h⟩ := hd _ (hsl.apply_mem (hBO hξ))
          ⟨y', hy, _, hsl.apply_mem (hBO hξ), (hsl.pair_iff (hBO hξ)).mpr rfl, h⟩
    have hyN := TransitiveModel.trans (TransitiveModel.trans hO hδ) hy'
    refine ⟨_, sep_mem_of_definable (by zfdef) hB, fun ξ hξ ↦ hBA (ZFSet.mem_sep.mp hξ).1, hu,
      fun m hm ξ hξ η hη a ha h1 ↦ ?_⟩
    obtain ⟨hξB, y, -, h2, h3⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨hηB, z, -, h4, h5⟩ := ZFSet.mem_sep.mp hη
    rcases Finset.mem_insert.mp hm with rfl | hm
    · rw [(hsl.pair_iff (hBO hξB)).mp h2] at h1
      rw [(hsl.pair_iff (hBO hηB)).mp h4]
      exact (h5 a ha).mpr ((h3 a ha).mp h1)
    · exact h m hm ξ hξB η hηB a ha h1

/-- Finitely many indices with pairwise incomparable nodes in finitely many coordinates. -/
private theorem exists_incomparable {s : ℕ → ZFSet.{u}} (hS : IsTreeOrder N S) (hSm : S ∈ N)
    (hA : A ∈ N) (hAJ : A ⊆ J) (hJO : J ⊆ aleph1In N) (hAu : IsCofinalAleph1In N A)
    (L : Finset ℕ) (hs : ∀ l ∈ L, IsCoordinate N J (s l))
    (hc : ∀ l ∈ L, NoChain N S (nodes (aleph1In N) (s l) A)) (n : ℕ) :
    ∃ x : ℕ → ZFSet.{u}, (∀ i < n, x i ∈ A) ∧ ∀ l ∈ L, ∀ i < n, ∀ j < n, i ≠ j →
      apply (s l) (x i) ≠ apply (s l) (x j) ∧
        ZFSet.pair (apply (s l) (x i)) (apply (s l) (x j)) ∉ S := by
  classical
  have hO := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have h0 : ∅ ∈ aleph1In N := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hAO : A ⊆ aleph1In N := fun _ h ↦ hJO (hAJ h)
  obtain ⟨U, hU, hAU⟩ := exists_isUniformUltrafilterIn hAu hA hAO
  have hUm := hU.mem
  -- the indices whose node is below almost all nodes
  let B (l : ℕ) := ZFSet.sep (fun ξ ↦ ∃ W ∈ U, ∀ η ∈ W, η ∈ A ∧ ∃ y ∈ aleph1In N,
    ∃ z ∈ aleph1In N, ZFSet.pair ξ y ∈ s l ∧ ZFSet.pair η z ∈ s l ∧ ZFSet.pair y z ∈ S) A
  have hBN (l) (hl : l ∈ L) : B l ∈ N := by
    have := (hs l hl).mem
    exact sep_mem_of_definable (by zfdef) hA
  have hBA (l) : B l ⊆ A := ZFSet.sep_subset
  have hB {l} (hl : l ∈ L) {ξ} (hξ : ξ ∈ B l) : ∃ W ∈ U, ∀ η ∈ W, η ∈ A ∧
      ZFSet.pair (apply (s l) ξ) (apply (s l) η) ∈ S := by
    obtain ⟨hξ, W, hW, h⟩ := ZFSet.mem_sep.mp hξ
    refine ⟨W, hW, fun η hη ↦ ?_⟩
    obtain ⟨h1, y, -, z, -, h2, h3, h4⟩ := h η hη
    rw [((hs l hl).pair_iff (hAO hξ)).mp h2, ((hs l hl).pair_iff (hAO h1)).mp h3]
    exact ⟨h1, h4⟩
  have hBU (l) (hl : l ∈ L) : aleph1In N \ B l ∈ U := by
    refine (hU.ultra _ (hBN l hl) fun _ h ↦ hAO (hBA l h)).resolve_left fun h ↦ ?_
    have hBJ : B l ⊆ J := fun _ h ↦ hAJ (hBA l h)
    refine hc l hl _ (nodes_mem (hs l hl).mem (hBN l hl)) (fun y hy ↦ ?_) (fun y hy z hz hyz ↦ ?_)
      ((hs l hl).isCofinal_nodes (hBN l hl) hBJ hJO (hU.unbounded _ h))
    · obtain ⟨hy, ξ, hξ, h⟩ := ZFSet.mem_sep.mp hy
      exact ZFSet.mem_sep.mpr ⟨hy, ξ, hBA l hξ, h⟩
    · obtain ⟨ξ, hξ, rfl⟩ := (mem_nodes (hs l hl).func fun _ h ↦ hJO (hBJ h)).mp hy
      obtain ⟨η, hη, rfl⟩ := (mem_nodes (hs l hl).func fun _ h ↦ hJO (hBJ h)).mp hz
      obtain ⟨W, hW, h1⟩ := hB hl hξ
      obtain ⟨W', hW', h2⟩ := hB hl hη
      obtain ⟨ζ, hζ, -⟩ := hU.unbounded _ (hU.inter _ hW _ hW') ∅ h0
      obtain ⟨h3, h4⟩ := ZFSet.mem_inter.mp hζ
      exact hS.pred _ _ _ (h1 ζ h3).2 (h2 ζ h4).2 hyz
  -- the indices whose node is large and not above a given node
  let E (l : ℕ) (y : ZFSet.{u}) := ZFSet.sep (fun η ↦ ∃ z ∈ aleph1In N, ZFSet.pair η z ∈ s l ∧
    y ∈ z ∧ ZFSet.pair y z ∉ S) A
  have hE {l ξ} (hl : l ∈ L) (hξ : ξ ∈ A) (hξB : ξ ∉ B l) : E l (apply (s l) ξ) ∈ U := by
    have hsl := hs l hl
    have hsm := hsl.mem
    have hy := hsl.apply_mem (hAO hξ)
    have hyN := trans hO hy
    have hEN : E l (apply (s l) ξ) ∈ N := sep_mem_of_definable (by zfdef) hA
    refine (hU.ultra _ hEN fun _ h ↦ hAO (ZFSet.mem_sep.mp h).1).resolve_right fun h ↦ ?_
    let W₀ := ZFSet.sep (fun η ↦ ∃ z ∈ aleph1In N, ZFSet.pair η z ∈ s l ∧ apply (s l) ξ ∈ z) A
    have hW₀ : W₀ ∈ N := sep_mem_of_definable (by zfdef) hA
    have hWU : W₀ ∈ U := by
      refine (hU.ultra _ hW₀ fun _ h ↦ hAO (ZFSet.mem_sep.mp h).1).resolve_right fun h ↦ ?_
      have h1 := hU.inter _ h _ hAU
      have h2 : (aleph1In N \ W₀) ∩ A ⊆ A := fun _ h ↦ (ZFSet.mem_inter.mp h).2
      obtain ⟨η, hη, -⟩ := hsl.isCofinal_large (trans hUm h1) (fun _ h ↦ hAJ (h2 h)) hJO
        (hU.unbounded _ h1) hy ∅ h0
      obtain ⟨hη, h3⟩ := ZFSet.mem_sep.mp hη
      obtain ⟨h4, h5⟩ := ZFSet.mem_inter.mp hη
      exact (ZFSet.mem_sdiff.mp h4).2 (ZFSet.mem_sep.mpr ⟨h5, h3⟩)
    refine hξB (ZFSet.mem_sep.mpr ⟨hξ, _, hU.inter _ h _ hWU, fun η hη ↦ ?_⟩)
    obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hη
    obtain ⟨h2, z, hz, h3, h4⟩ := ZFSet.mem_sep.mp h2
    refine ⟨h2, _, hy, z, hz, (hsl.pair_iff (hAO hξ)).mpr rfl, h3, ?_⟩
    by_contra h5
    exact (ZFSet.mem_sdiff.mp h1).2 (ZFSet.mem_sep.mpr ⟨h2, z, hz, h3, h4, h5⟩)
  have key : ∃ x : ℕ → ZFSet.{u}, (∀ i < n, x i ∈ A ∧ ∀ l ∈ L, x i ∉ B l) ∧
      ∀ l ∈ L, ∀ j < n, ∀ i < j, apply (s l) (x i) ∈ apply (s l) (x j) ∧
        ZFSet.pair (apply (s l) (x i)) (apply (s l) (x j)) ∉ S := by
    induction n with
    | zero => exact ⟨fun _ ↦ ∅, by simp, by simp⟩
    | succ n ih =>
      obtain ⟨x, h1, h2⟩ := ih
      obtain ⟨η, -, -, hη⟩ := hU.exists_common (insert A (L.image (fun l ↦ aleph1In N \ B l) ∪
        (Finset.range n ×ˢ L).image fun p ↦ E p.2 (apply (s p.2) (x p.1)))) id (fun W hW ↦ by
          simp only [Finset.mem_insert, Finset.mem_union, Finset.mem_image, Finset.mem_product,
            Finset.mem_range] at hW
          rcases hW with rfl | ⟨l, hl, rfl⟩ | ⟨p, ⟨hp, hl⟩, rfl⟩
          · exact hAU
          · exact hBU l hl
          · exact hE hl (h1 _ hp).1 ((h1 _ hp).2 _ hl)) h0
      have hηA : η ∈ A := hη A (by simp)
      have hηB (l) (hl : l ∈ L) : η ∉ B l := (ZFSet.mem_sdiff.mp (hη (aleph1In N \ B l)
        (Finset.mem_insert_of_mem (Finset.mem_union_left _ (Finset.mem_image_of_mem _ hl))))).2
      have hηE (l) (hl : l ∈ L) (i) (hi : i < n) : apply (s l) (x i) ∈ apply (s l) η ∧
          ZFSet.pair (apply (s l) (x i)) (apply (s l) η) ∉ S := by
        have h : η ∈ E l (apply (s l) (x i)) := hη _ (Finset.mem_insert_of_mem
          (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(i, l), Finset.mem_product.mpr
            ⟨Finset.mem_range.mpr hi, hl⟩, rfl⟩)))
        obtain ⟨-, z, -, h3, h4⟩ := ZFSet.mem_sep.mp h
        rwa [((hs l hl).pair_iff (hAO hηA)).mp h3]
      refine ⟨Function.update x n η, fun i hi ↦ ?_, fun l hl j hj i hi ↦ ?_⟩
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
        · rw [Function.update_of_ne hi.ne]
          exact h1 i hi
        · rw [Function.update_self]
          exact ⟨hηA, hηB⟩
      · rw [Function.update_of_ne (show i ≠ n by omega)]
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
        · rw [Function.update_of_ne hj.ne]
          exact h2 l hl j hj i hi
        · rw [Function.update_self]
          exact hηE l hl i hi
  obtain ⟨x, h1, h2⟩ := key
  refine ⟨x, fun i hi ↦ (h1 i hi).1, fun l hl i hi j hj hij ↦ ?_⟩
  rcases Nat.lt_or_gt_of_ne hij with h' | h'
  · obtain ⟨h3, h4⟩ := h2 l hl j hj i h'
    exact ⟨fun h ↦ ZFSet.mem_irrefl _ (h ▸ h3), h4⟩
  · have h3 := (h2 l hl i hi j h').1
    exact ⟨fun h ↦ ZFSet.mem_irrefl _ (h ▸ h3), fun h ↦ ZFSet.mem_asymm h3 (hS.lt _ _ h).1⟩

/-- The candidates `x n`, `n < n₀`, for the node `e` of the coordinate `i`. -/
structure IsCandidate (J S : ZFSet.{u}) (s : ℕ → ZFSet.{u}) (k i : ℕ) (L : Finset ℕ) (n₀ : ℕ)
    (x : ℕ → ZFSet.{u}) (e : ZFSet.{u}) : Prop where
  /-- The candidates are indices. -/
  mem : ∀ n < n₀, x n ∈ J
  /-- They are large. -/
  large : ∀ n < n₀, e ∈ x n
  /-- Their nodes of the coordinate `i` are above `e`. -/
  above : ∀ n < n₀, ZFSet.pair e (apply (s i) (x n)) ∈ S
  /-- All their nodes are large. -/
  node : ∀ n < n₀, ∀ m < k, e ∈ apply (s m) (x n)
  /-- They have the same traces below `e`. -/
  trace : ∀ l ∈ L, ∀ n < n₀, ∀ n' < n₀, ∀ a ∈ e, ZFSet.pair a (apply (s l) (x n)) ∈ S →
    ZFSet.pair a (apply (s l) (x n')) ∈ S
  /-- Their nodes are different and incomparable. -/
  free : ∀ l ∈ L, ∀ n < n₀, ∀ n' < n₀, n ≠ n' →
    apply (s l) (x n) ≠ apply (s l) (x n') ∧ ZFSet.pair (apply (s l) (x n)) (apply (s l) (x n')) ∉ S

/-- **Candidates.** There are finitely many candidates for each live node. -/
theorem exists_candidates {s : ℕ → ZFSet.{u}} {k i : ℕ} (hS : IsTreeOrder N S) (hSm : S ∈ N)
    (ht : HasTraces (aleph1In N) S) (hJ : J ∈ N) (hJO : J ⊆ aleph1In N)
    (hs : ∀ m < k, IsCoordinate N J (s m)) (hi : i < k) {L : Finset ℕ} (hL : ∀ l ∈ L, l < k)
    (hc : ∀ l ∈ L, NoChain N S (nodes (aleph1In N) (s l) J)) (n₀ : ℕ) {e : ZFSet.{u}}
    (he : e ∈ live (aleph1In N) S (nodes (aleph1In N) (s i) J)) :
    ∃ x, IsCandidate J S s k i L n₀ x e := by
  have hO := aleph1In_mem (M := N)
  have hsi := (hs i hi).mem
  obtain ⟨he, hl⟩ := ZFSet.mem_sep.mp he
  have heO := (ZFSet.mem_sep.mp he).1
  have heN := trans hO heO
  let A := ZFSet.sep (fun ξ ↦ ∃ y ∈ aleph1In N, ZFSet.pair ξ y ∈ s i ∧ ZFSet.pair e y ∈ S) J
  have hA : A ∈ N := sep_mem_of_definable (by zfdef) hJ
  have hAJ : A ⊆ J := ZFSet.sep_subset
  have hAu : IsCofinalAleph1In N A := by
    by_contra h
    -- otherwise the nodes above `e` would be bounded
    have hAc : IsCountableIn N A := by
      by_contra h'
      exact h (isCofinal_of_uncountable hA (fun _ h ↦ hJO (hAJ h)) h')
    have hnN := nodes_mem hsi hA
    refine not_isCountableIn_of_cofinal hnN ZFSet.sep_subset (fun γ hγ ↦ ?_)
      (SouslinPair.countable_of_relation hnN hA hAc (R := fun y ξ ↦ ZFSet.pair ξ y ∈ s i)
        (by zfdef) (fun y hy ↦ (ZFSet.mem_sep.mp hy).2) fun y _ z _ ξ hξ h1 h2 ↦ ?_)
    · obtain ⟨y, hy, h1, h2⟩ := hl γ hγ
      obtain ⟨hy, ξ, hξ, h3⟩ := ZFSet.mem_sep.mp hy
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, ξ, ZFSet.mem_sep.mpr ⟨hξ, y, hy, h3, h2⟩, h3⟩, h1⟩
    · have hξ := hJO (hAJ hξ)
      exact (((hs i hi).pair_iff hξ).mp h1).symm.trans (((hs i hi).pair_iff hξ).mp h2)
  have hAO : A ⊆ aleph1In N := fun _ h ↦ hJO (hAJ h)
  let A₁ := ZFSet.sep (fun ξ ↦ e ∈ ξ) A
  have hA₁ : A₁ ∈ N := sep_mem_of_definable (by zfdef) hA
  have hA₁A : A₁ ⊆ A := ZFSet.sep_subset
  obtain ⟨A₂, hA₂, hA₂A, hA₂u, h2⟩ := exists_large hs hA₁ (fun _ h ↦ hAJ (hA₁A h)) hJO
    (isCofinal_above hAO hAu heO) heO k le_rfl
  obtain ⟨A₃, hA₃, hA₃A, hA₃u, h3⟩ := exists_same_trace hSm ht hA₂
    (fun _ h ↦ hAJ (hA₁A (hA₂A h))) hJO hA₂u heO L fun l hl ↦ hs l (hL l hl)
  have hA₃J : A₃ ⊆ J := fun _ h ↦ hAJ (hA₁A (hA₂A (hA₃A h)))
  obtain ⟨x, h4, h5⟩ := exists_incomparable hS hSm hA₃ hA₃J hJO hA₃u L
    (fun l hl ↦ hs l (hL l hl)) (fun l hl C hC hCn ↦ hc l hl C hC fun y hy ↦ by
      obtain ⟨hy, ξ, hξ, h⟩ := ZFSet.mem_sep.mp (hCn hy)
      exact ZFSet.mem_sep.mpr ⟨hy, ξ, hA₃J hξ, h⟩) n₀
  refine ⟨x, fun n hn ↦ hA₃J (h4 n hn),
    fun n hn ↦ (ZFSet.mem_sep.mp (hA₂A (hA₃A (h4 n hn)))).2, fun n hn ↦ ?_,
    fun n hn ↦ h2 _ (hA₃A (h4 n hn)),
    fun l hl n hn n' hn' ↦ h3 l hl _ (h4 n hn) _ (h4 n' hn'), h5⟩
  obtain ⟨hx, y, -, h6, h7⟩ := ZFSet.mem_sep.mp (hA₁A (hA₂A (hA₃A (h4 n hn))))
  exact (((hs i hi).pair_iff (hJO hx)).mp h6).symm ▸ h7

/-- Finite conjunctions of definable relations are definable. -/
private theorem definable_finset {ι : Type*} (F : Finset ι)
    {P : ι → ZFSet.{u} → ZFSet.{u} → Prop} (h : ∀ i ∈ F, Definable2 N (P i)) :
    Definable2 N fun a b ↦ ∀ i ∈ F, P i a b := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    have h : Definable2 N fun a _ ↦ a = a := by zfdef
    exact h.of_iff fun _ _ ↦ by simp
  | insert i F _ ih =>
    have h1 := h i (Finset.mem_insert_self _ _)
    have h2 := ih fun i hi ↦ h i (Finset.mem_insert_of_mem hi)
    have h3 : Definable2 N fun a b ↦ P i a b ∧ ∀ i ∈ F, P i a b := by zfdef [h1, h2]
    exact h3.of_iff fun _ _ ↦ by simp

/-- **Candidates as functions.** The candidates can be chosen by functions in the model. -/
theorem exists_candidate_functions {s : ℕ → ZFSet.{u}} {k i : ℕ} (hS : IsTreeOrder N S)
    (hSm : S ∈ N) (ht : HasTraces (aleph1In N) S) (hJ : J ∈ N) (hJO : J ⊆ aleph1In N)
    (hs : ∀ m < k, IsCoordinate N J (s m)) (hi : i < k) {L : Finset ℕ} (hL : ∀ l ∈ L, l < k)
    (hc : ∀ l ∈ L, NoChain N S (nodes (aleph1In N) (s l) J)) (n₀ : ℕ) :
    ∃ x : ℕ → ZFSet.{u}, (∀ n < n₀, x n ∈ N ∧
        ZFSet.IsFunc (live (aleph1In N) S (nodes (aleph1In N) (s i) J)) J (x n)) ∧
      ∀ e ∈ live (aleph1In N) S (nodes (aleph1In N) (s i) J),
        IsCandidate J S s k i L n₀ (fun n ↦ apply (x n) e) e := by
  classical
  have hO := aleph1In_mem (M := N)
  have hsi := (hs i hi).mem
  set Z := live (aleph1In N) S (nodes (aleph1In N) (s i) J) with hZe
  have hZ : Z ∈ N := live_mem hSm (nodes_mem hsi hJ)
  have hB : finSeqs (aleph1In N) ∈ N := finSeqs_mem_of_mem hO
  have hnN (n : ℕ) : zfNat.{u} n ∈ N := trans omega_mem (zfNat_mem_omega n)
  -- the conditions on a finite sequence
  let P₁ (n : ℕ) (e t : ZFSet.{u}) : Prop := ∃ ξ ∈ J, ZFSet.pair (zfNat n) ξ ∈ t ∧ e ∈ ξ ∧
    ∃ y ∈ aleph1In N, ZFSet.pair ξ y ∈ s i ∧ ZFSet.pair e y ∈ S
  let P₂ (p : ℕ × ℕ) (e t : ZFSet.{u}) : Prop := ∃ ξ ∈ J, ZFSet.pair (zfNat p.1) ξ ∈ t ∧
    ∃ y ∈ aleph1In N, ZFSet.pair ξ y ∈ s p.2 ∧ e ∈ y
  let P₃ (p : (ℕ × ℕ) × ℕ) (e t : ZFSet.{u}) : Prop := ∃ ξ ∈ J, ∃ η ∈ J,
    ZFSet.pair (zfNat p.1.1) ξ ∈ t ∧ ZFSet.pair (zfNat p.1.2) η ∈ t ∧ ∃ y ∈ aleph1In N,
      ∃ z ∈ aleph1In N, ZFSet.pair ξ y ∈ s p.2 ∧ ZFSet.pair η z ∈ s p.2 ∧
        ∀ a ∈ e, ZFSet.pair a y ∈ S → ZFSet.pair a z ∈ S
  let P₄ (p : (ℕ × ℕ) × ℕ) (e t : ZFSet.{u}) : Prop := ∃ ξ ∈ J, ∃ η ∈ J,
    ZFSet.pair (zfNat p.1.1) ξ ∈ t ∧ ZFSet.pair (zfNat p.1.2) η ∈ t ∧ ∃ y ∈ aleph1In N,
      ∃ z ∈ aleph1In N, ZFSet.pair ξ y ∈ s p.2 ∧ ZFSet.pair η z ∈ s p.2 ∧ y ≠ z ∧
        ZFSet.pair y z ∉ S
  let F₃ := (Finset.range n₀ ×ˢ Finset.range n₀) ×ˢ L
  let F₄ := F₃.filter fun p ↦ p.1.1 ≠ p.1.2
  have hd₁ := definable_finset (N := N) (Finset.range n₀) (P := P₁) fun n _ ↦ by
    have := hnN n
    zfdef
  have hd₂ := definable_finset (N := N) (Finset.range n₀ ×ˢ Finset.range k) (P := P₂)
    fun p hp ↦ by
      have h1 := hnN p.1
      have h2 := (hs _ (Finset.mem_range.mp (Finset.mem_product.mp hp).2)).mem
      zfdef
  have hd₃ := definable_finset (N := N) F₃ (P := P₃) fun p hp ↦ by
    have h1 := hnN p.1.1
    have h2 := hnN p.1.2
    have h3 := (hs _ (hL _ (Finset.mem_product.mp hp).2)).mem
    zfdef
  have hd₄ := definable_finset (N := N) F₄ (P := P₄) fun p hp ↦ by
    have h1 := hnN p.1.1
    have h2 := hnN p.1.2
    have h3 := (hs _ (hL _ (Finset.mem_product.mp (Finset.mem_filter.mp hp).1).2)).mem
    zfdef
  obtain ⟨G, hG, hGf, hGs⟩ := exists_selector_of_definable hZ hB
    (P := fun e t ↦ ((∀ n ∈ Finset.range n₀, P₁ n e t) ∧
      ∀ p ∈ Finset.range n₀ ×ˢ Finset.range k, P₂ p e t) ∧
        (∀ p ∈ F₃, P₃ p e t) ∧ ∀ p ∈ F₄, P₄ p e t) (by zfdef [hd₁, hd₂, hd₃, hd₄]) fun e he ↦ by
      obtain ⟨x, hx⟩ := exists_candidates hS hSm ht hJ hJO hs hi hL hc n₀ he
      obtain ⟨t, htf, h⟩ := exists_finSeq_isFunc n₀ x fun n hn ↦ hJO (hx.mem n hn)
      have hv {n m} (hn : n < n₀) (hm : m < k) :
          apply (s m) (x n) ∈ aleph1In N ∧ ZFSet.pair (x n) (apply (s m) (x n)) ∈ s m :=
        ⟨(hs m hm).apply_mem (hJO (hx.mem n hn)),
          ((hs m hm).pair_iff (hJO (hx.mem n hn))).mpr rfl⟩
      refine ⟨t, mem_finSeqs.mpr ⟨_, zfNat_mem_omega n₀, htf⟩, ⟨fun n hn ↦ ?_, fun p hp ↦ ?_⟩,
        fun p hp ↦ ?_, fun p hp ↦ ?_⟩
      · have hn := Finset.mem_range.mp hn
        exact ⟨_, hx.mem n hn, h n hn, hx.large n hn, _, (hv hn hi).1, (hv hn hi).2,
          hx.above n hn⟩
      · obtain ⟨hn, hm⟩ := Finset.mem_product.mp hp
        have hn := Finset.mem_range.mp hn
        have hm := Finset.mem_range.mp hm
        exact ⟨_, hx.mem _ hn, h _ hn, _, (hv hn hm).1, (hv hn hm).2, hx.node _ hn _ hm⟩
      · obtain ⟨hn, hl⟩ := Finset.mem_product.mp hp
        obtain ⟨hn, hn'⟩ := Finset.mem_product.mp hn
        have hn := Finset.mem_range.mp hn
        have hn' := Finset.mem_range.mp hn'
        have hm := hL _ hl
        exact ⟨_, hx.mem _ hn, _, hx.mem _ hn', h _ hn, h _ hn', _, (hv hn hm).1, _,
          (hv hn' hm).1, (hv hn hm).2, (hv hn' hm).2, hx.trace _ hl _ hn _ hn'⟩
      · obtain ⟨hp, hne⟩ := Finset.mem_filter.mp hp
        obtain ⟨hn, hl⟩ := Finset.mem_product.mp hp
        obtain ⟨hn, hn'⟩ := Finset.mem_product.mp hn
        have hn := Finset.mem_range.mp hn
        have hn' := Finset.mem_range.mp hn'
        have hm := hL _ hl
        exact ⟨_, hx.mem _ hn, _, hx.mem _ hn', h _ hn, h _ hn', _, (hv hn hm).1, _,
          (hv hn' hm).1, (hv hn hm).2, (hv hn' hm).2, hx.free _ hl _ hn _ hn' hne⟩
  have hGi := isFunction_of_isFunc hGf
  have hGp {e} (he : e ∈ Z) : ZFSet.pair e (apply G e) ∈ G :=
    pair_apply_mem hGi ((dom_eq_of_isFunc hGf).symm ▸ he)
  let x (n : ℕ) := ZFSet.pairSep (fun e ξ ↦ ∃ t ∈ finSeqs (aleph1In N), ZFSet.pair e t ∈ G ∧
    ZFSet.pair (zfNat n) ξ ∈ t) Z J
  have hxm {n e ξ} : ZFSet.pair e ξ ∈ x n ↔ e ∈ Z ∧ ξ ∈ J ∧
      ZFSet.pair (zfNat n) ξ ∈ apply G e := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, ha, b, hb, he, t, _, h1, h2⟩ ↦ ?_,
      fun ⟨h1, h2, h3⟩ ↦ ⟨e, h1, ξ, h2, rfl, _, apply_mem_codomain hGf h1, hGp h1, h3⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, (apply_eq_of_mem hGi h1).symm ▸ h2⟩
  have hti {e} (he : e ∈ Z) : IsFunction (apply G e) := by
    obtain ⟨n, -, h⟩ := mem_finSeqs.mp (apply_mem_codomain hGf he)
    exact isFunction_of_isFunc h
  have hxf (n) (hn : n < n₀) : ZFSet.IsFunc Z J (x n) := by
    refine ⟨fun a ha ↦ ?_, fun e he ↦ ?_⟩
    · obtain ⟨e, he, ξ, hξ, rfl, -⟩ := ZFSet.mem_pairSep.mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨he, hξ⟩
    · obtain ⟨ξ, hξ, h1, -⟩ := (hGs e he).1.1 n (Finset.mem_range.mpr hn)
      refine ⟨ξ, hxm.mpr ⟨he, hξ, h1⟩, fun η hη ↦ ?_⟩
      exact (hti he).2 _ _ _ (hxm.mp hη).2.2 h1
  have hxe {n e ξ} (hn : n < n₀) (he : e ∈ Z) (hξ : ξ ∈ J)
      (h : ZFSet.pair (zfNat n) ξ ∈ apply G e) : apply (x n) e = ξ :=
    apply_eq_of_mem (isFunction_of_isFunc (hxf n hn)) (hxm.mpr ⟨he, hξ, h⟩)
  refine ⟨x, fun n hn ↦ ⟨pairSep_mem (by have := hnN n; zfdef) hZ hJ, hxf n hn⟩, fun e he ↦ ?_⟩
  obtain ⟨⟨h1, h2⟩, h3, h4⟩ := hGs e he
  refine ⟨fun n hn ↦ apply_mem_codomain (hxf n hn) he, fun n hn ↦ ?_, fun n hn ↦ ?_,
    fun n hn m hm ↦ ?_, fun l hl n hn n' hn' ↦ ?_, fun l hl n hn n' hn' hne ↦ ?_⟩
  · obtain ⟨ξ, hξ, h, h', -⟩ := h1 n (Finset.mem_range.mpr hn)
    exact (hxe hn he hξ h).symm ▸ h'
  · obtain ⟨ξ, hξ, h, -, y, -, h5, h6⟩ := h1 n (Finset.mem_range.mpr hn)
    simp only [hxe hn he hξ h, ((hs i hi).pair_iff (hJO hξ)).mp h5]
    exact h6
  · obtain ⟨ξ, hξ, h, y, -, h5, h6⟩ := h2 (n, m) (Finset.mem_product.mpr
      ⟨Finset.mem_range.mpr hn, Finset.mem_range.mpr hm⟩)
    simp only [hxe hn he hξ h, ((hs m hm).pair_iff (hJO hξ)).mp h5]
    exact h6
  · obtain ⟨ξ, hξ, η, hη, h, h', y, -, z, -, h5, h6, h7⟩ := h3 ((n, n'), l) (Finset.mem_product.mpr
      ⟨Finset.mem_product.mpr ⟨Finset.mem_range.mpr hn, Finset.mem_range.mpr hn'⟩, hl⟩)
    simp only [hxe hn he hξ h, hxe hn' he hη h', ((hs l (hL l hl)).pair_iff (hJO hξ)).mp h5,
      ((hs l (hL l hl)).pair_iff (hJO hη)).mp h6]
    exact h7
  · obtain ⟨ξ, hξ, η, hη, h, h', y, -, z, -, h5, h6, h7⟩ := h4 ((n, n'), l) (Finset.mem_filter.mpr
      ⟨Finset.mem_product.mpr ⟨Finset.mem_product.mpr ⟨Finset.mem_range.mpr hn,
        Finset.mem_range.mpr hn'⟩, hl⟩, hne⟩)
    simp only [hxe hn he hξ h, hxe hn' he hη h', ((hs l (hL l hl)).pair_iff (hJO hξ)).mp h5,
      ((hs l (hL l hl)).pair_iff (hJO hη)).mp h6]
    exact h7

assert_standard_axioms exists_candidate_functions

end TopologyByExample.Forcing.PnRows
