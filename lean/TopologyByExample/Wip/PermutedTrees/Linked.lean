/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.PermutedTrees.Sorted
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Linked families of conditions

Let `p₀` be a condition of an order `P`, and let `Gd` be a relation between countable ordinals and
conditions. The relation is linked at `p₀` if each unbounded family of conditions `g v` such that
`Gd v (g v)` holds contains finitely many conditions with the following property: for almost all
`u`, each condition `q` such that `Gd u q` holds has a common extension with `p₀` and one of them.

There are two examples.

* `IsSorted.isLinked`: the conditions of one sort of a sorted order;
* `isLinked_of_hasSupports`: for finite supports, the conditions whose supports begin at `u`. Here
  one condition is sufficient.

The reflection to a model is carried out for all linked relations at once.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PermutedTrees

open TransitiveModel CccPrecaliber IndependentSplitting EfimovTree

variable {N N' T : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] [TransitiveModel T]
  {H : Set ZFSet.{u}} {P R C A p p₀ ξ σ : ZFSet.{u}}
  {Cl : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {Bd Gd : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The relation `Gd` is linked at the condition `p₀`. -/
structure IsLinked (N : Set ZFSet.{u}) [TransitiveModel N] (P R C p₀ : ZFSet.{u})
    (Gd : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  club_mem : C ∈ N
  club : IsClubIn N C
  definable : Definable2 N Gd
  link : ∀ I ∈ N, I ⊆ aleph1In N → (∀ α ∈ aleph1In N, ∃ v ∈ I, α ∈ v) → ∀ g ∈ N,
    ZFSet.IsFunc I P g → (∀ v ∈ I, Gd v (apply g v)) → ∀ β ∈ aleph1In N,
      ∃ m : ℕ, ∃ v : ℕ → ZFSet.{u}, ∃ γ ∈ aleph1In N, β ∈ γ ∧
        (∀ i < m, v i ∈ I ∧ β ∈ v i ∧ v i ∈ γ) ∧ ∀ u ∈ C, γ ∈ u → ∀ q ∈ P, Gd u q →
          ∃ i < m, ∃ r ∈ P, ZFSet.pair r (apply g (v i)) ∈ R ∧ ZFSet.pair r q ∈ R ∧
            ZFSet.pair r p₀ ∈ R

/-- A chain is bounded by one countable ordinal. -/
private theorem exists_chain_bound (h : IsSorted N P R C Cl Bd) {v p : ℕ → ZFSet.{u}}
    {m : ℕ} (hv : ∀ i < m, v i ∈ aleph1In N) (hp : ∀ i < m, p i ∈ P) {α : ZFSet.{u}}
    (hα : α ∈ aleph1In N) : ∃ β ∈ aleph1In N, α ∈ β ∧ ∀ i < m, v i ∈ β ∧ ∃ γ ∈ β, Bd (p i) γ := by
  induction m with
  | zero => exact ⟨_, succ_mem_aleph1 hα, ZFSet.mem_insert _ _, by simp⟩
  | succ m ih =>
    obtain ⟨β, hβ, hαβ, hb⟩ := ih (fun i hi ↦ hv i (by lia)) fun i hi ↦ hp i (by lia)
    obtain ⟨γ, hγ, hbd⟩ := h.exists_bound _ (hp m (by lia))
    obtain ⟨δ, hδ, hγδ, hvδ⟩ := PermutedTrees.exists_above hγ (hv m (by lia))
    obtain ⟨ε, hε, hβε, hδε⟩ := PermutedTrees.exists_above hβ hδ
    refine ⟨ε, hε, mem_trans_aleph1 hε hαβ hβε, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · obtain ⟨h₁, γ', h₂, h₃⟩ := hb i hi
      exact ⟨mem_trans_aleph1 hε h₁ hβε, γ', mem_trans_aleph1 hε h₂ hβε, h₃⟩
    · exact ⟨mem_trans_aleph1 hε hvδ hδε, γ, mem_trans_aleph1 hε hγδ hδε, hbd⟩

/-- The conditions of one sort below `p₀` are linked. -/
theorem IsSorted.isLinked (h : IsSorted N P R C Cl Bd) (hP : P ∈ N) (hR : R ∈ N)
    (hrefl : ∀ p ∈ P, ZFSet.pair p p ∈ R) (htrans : ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P,
      ZFSet.pair p q ∈ R → ZFSet.pair q r ∈ R → ZFSet.pair p r ∈ R) (hξ : ξ ∈ aleph1In N)
    (hp₀ : p₀ ∈ P) :
    IsLinked N P R C p₀ (fun u p ↦ ZFSet.pair p p₀ ∈ R ∧ Cl u p ξ) := by
  have hCl := h.definable_sort
  have hp₀N := trans hP hp₀
  have hξN := trans aleph1In_mem hξ
  refine ⟨h.club_mem, h.club, by tvdef [hCl], fun I hI hIs hIu g hg hgf hgs β hβ ↦ ?_⟩
  obtain ⟨m, hlink⟩ := h.link ξ hξ
  obtain ⟨v, hv, hvI⟩ := h.exists_chain hP hR hrefl hg m hI hIs hIu hgf (fun _ h ↦ h) hβ
  obtain ⟨γ, hγ, hβγ, hb⟩ := exists_chain_bound h (fun i hi ↦ hIs (hvI i hi).1) hv.mem hβ
  refine ⟨m, v, γ, hγ, hβγ, fun i hi ↦ ⟨(hvI i hi).1, (hvI i hi).2, (hb i hi).1⟩,
    fun u hu hγu q hq ⟨h₁, h₂⟩ ↦ ?_⟩
  have huO := h.club.1 hu
  obtain ⟨i, hi, r, hr, hrp, hrq⟩ := hlink v _ u q hv (fun i hi ↦
    let ⟨h₄, γ, h₅, h₆⟩ := hb i hi
    ⟨hIs (hvI i hi).1, (hgs _ (hvI i hi).1).2, mem_trans_aleph1 huO h₄ hγu, γ,
      mem_trans_aleph1 huO h₅ hγu, h₆⟩) hu hq h₂
  exact ⟨i, hi, r, hr, hrp, hrq, htrans r hr q hq p₀ hp₀ hrq h₁⟩

/-- The conditions whose supports begin at `u` are linked. -/
theorem isLinked_of_hasSupports (hs : HasSupports N P R σ) (htrans : ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P,
      ZFSet.pair p q ∈ R → ZFSet.pair q r ∈ R → ZFSet.pair p r ∈ R) (hp₀ : p₀ ∈ P) :
    ∃ C, IsLinked N P R C p₀ (fun u p ↦ ∀ η ∈ u, ZFSet.pair p η ∉ σ) := by
  have hσ := hs.mem
  obtain ⟨h₁, h₂⟩ := isClubIn_above (M := N) zero_mem_aleph1
  refine ⟨_, h₁, h₂, by tvdef, fun I _ hIs hIu g _ hgf hgs β hβ ↦ ?_⟩
  obtain ⟨δ₀, hδ₀, hb₀⟩ := hs.exists_bound hp₀
  obtain ⟨β', hβ', hββ', hδβ'⟩ := PermutedTrees.exists_above hβ hδ₀
  obtain ⟨v, hv, hβv⟩ := hIu β' hβ'
  have hvO := hIs hv
  have hgP : apply g v ∈ P := apply_mem_codomain hgf hv
  obtain ⟨δ, hδ, hb⟩ := hs.exists_bound hgP
  obtain ⟨γ, hγ, hvγ, hδγ⟩ := PermutedTrees.exists_above hvO hδ
  refine ⟨1, fun _ ↦ v, γ, hγ, mem_trans_aleph1 hγ (mem_trans_aleph1 hvO hββ' hβv) hvγ,
    fun _ _ ↦ ⟨hv, mem_trans_aleph1 hvO hββ' hβv, hvγ⟩, fun u hu hγu q hq hqs ↦ ⟨0, one_pos, ?_⟩⟩
  have huO := h₂.1 hu
  obtain ⟨r, hr, h₃, h₄, h₅⟩ := hs.amalg _ hgP q hq fun η h h' ↦
    hqs η (mem_trans_aleph1 huO (mem_trans_aleph1 hγ (hb η h) hδγ) hγu) h'
  obtain ⟨w, hw, h₆, h₇, -⟩ := hs.amalg p₀ hp₀ r hr fun η h h' ↦ by
    have hηv := mem_trans_aleph1 hvO (mem_trans_aleph1 hβ' (hb₀ η h) hδβ') hβv
    exact (h₅ η h').elim (hgs v hv η hηv)
      (hqs η (mem_trans_aleph1 huO (mem_trans_aleph1 hγ hηv hvγ) hγu))
  exact ⟨w, hw, htrans w hw r hr _ hgP h₇ h₃, htrans w hw r hr q hq h₇ h₄, h₆⟩

end TopologyByExample.Forcing.PermutedTrees
