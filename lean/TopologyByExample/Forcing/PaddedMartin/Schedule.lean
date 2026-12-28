/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Regular
public import TopologyByExample.Forcing.PaddedMartin.Blocks
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bookkeeping with a small cofinal set of designated stages

Each name is visited once in every block. In particular a fixed name marks a
cofinal set of at most ℵ₂ stages, while every set of at most ℵ₁ stages is bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PaddedMartin.Blocks

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] (B : Blocks N)

private theorem get {α} (hα : α ∈ B.L) :
    ∃ i ∈ aleph2In N, ∃ j ∈ aleph3In N, ZFSet.pair α (ZFSet.pair i j) ∈ B.f := by
  obtain ⟨z, hz, -⟩ := B.func.2 α hα
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (B.func.1 hz)).2
  exact ⟨i, hi, j, hj, hz⟩

private theorem later {j β} (hj : j ∈ aleph3In N) (hβ : β ∈ B.L) :
    ∃ α ∈ B.L, β ∈ α ∧ ∃ i ∈ aleph2In N, ZFSet.pair α (ZFSet.pair i j) ∈ B.f := by
  obtain ⟨k, hk, l, -, h⟩ := B.get hβ
  have hi := isLimitOrdinal_aleph2In.2.2 k hk
  obtain ⟨α, hα, he⟩ := B.onto _ hi _ hj
  exact ⟨α, hα, B.mono β hβ α hα k l _ _ h he (ZFSet.mem_insert _ _), _, hi, he⟩

theorem limit : IsLimitOrdinal B.L := by
  have hj : ∅ ∈ aleph3In N := omega_subset_alephNatIn 3 ZFSet.omega_zero
  refine ⟨B.ord, ?_, fun β hβ ↦ ?_⟩
  · obtain ⟨α, hα, -⟩ := B.onto _ (omega_subset_alephNatIn 2 ZFSet.omega_zero) _ hj
    exact fun he ↦ ZFSet.notMem_empty _ (he ▸ hα)
  obtain ⟨α, hα, h, -⟩ := B.later hj hβ
  refine (ZFSet.isOrdinal_succ (B.ord.mem hβ)).mem_of_subset_of_mem B.ord ?_ hα
  intro ξ hξ
  rcases ZFSet.mem_insert_iff.mp hξ with rfl | hl
  · exact h
  · exact (B.ord.mem hα).isTransitive _ h hl

theorem bound (K : ZFSet.{u}) (hK : K ∈ N) (hi : HasInjectionIn N K (aleph1In N))
    (hs : K ⊆ B.L) : ∃ γ ∈ B.L, K ⊆ γ := by
  have hf := B.graph
  have h₂ := aleph2In_mem (M := N)
  have h₃ := aleph3In_mem (M := N)
  obtain ⟨g, hg, hgf, hgi⟩ := exists_selector_of_definable (P := fun α i ↦
    ∃ j ∈ aleph3In N, ZFSet.pair α (ZFSet.pair i j) ∈ B.f)
    hK h₂ (by zfdef) (fun _ h ↦ B.get (hs h))
  have hr : ran g ⊆ aleph2In N := by
    intro i hi
    obtain ⟨α, h⟩ := mem_ran.mp hi
    exact (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
  obtain ⟨hc, hw⟩ := isRegularCardinalIn_cardSuccIn (aleph1In_mem (M := N))
    isCardinalIn_aleph1In omega_subset_aleph1In
  obtain ⟨i, hii, h⟩ := exists_bound_lt_of_regular h₂ hc hw (ran_mem hg) hr
    ⟨_, aleph1In_mem_aleph2In,
      hasInjectionIn_trans (ran_mem hg) hK aleph1In_mem (hasInjectionIn_ran_of_func hK hg hgf) hi⟩
  obtain ⟨γ, hγ, he⟩ := B.onto _ hii _ (omega_subset_alephNatIn 3 ZFSet.omega_zero)
  refine ⟨γ, hγ, fun α hα ↦ ?_⟩
  obtain ⟨j, -, hj⟩ := hgi α hα
  exact B.mono α (hs hα) γ hγ _ _ _ _ hj he (h _ (mem_ran.mpr
    ⟨α, pair_apply_mem (isFunction_of_isFunc hgf) (dom_eq_of_isFunc hgf ▸ hα)⟩))

/-- Choose a cofinal enumeration with a small cofinal set of occurrences of a fixed entry. -/
theorem listing {X F₀ : ZFSet.{u}} (hX : X ∈ N) (h0 : F₀ ∈ X)
    (hi : HasInjectionIn N X (aleph3In N)) :
    ∃ raw ∈ N, ZFSet.IsFunc B.L X raw ∧
      (∀ F ∈ X, ∀ β ∈ B.L, ∃ α ∈ B.L, β ∈ α ∧ apply raw α = F) ∧
      ∃ D ∈ N, D ⊆ B.L ∧ HasInjectionIn N D (aleph2In N) ∧
        (∀ β ∈ B.L, ∃ α ∈ D, β ∈ α) ∧ ∀ α ∈ D, apply raw α = F₀ := by
  have hf := B.graph
  have h₂ := aleph2In_mem (M := N)
  have h₃ := aleph3In_mem (M := N)
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hX h₃ h0 hi
  obtain ⟨raw, hr, hrf, hrs⟩ := exists_selector_of_definable (P := fun α y ↦
    ∃ i ∈ aleph2In N, ∃ j ∈ aleph3In N, ZFSet.pair α (ZFSet.pair i j) ∈ B.f ∧ ZFSet.pair j y ∈ e)
    B.mem hX (by zfdef) fun α hα ↦ by
      obtain ⟨i, hi, j, hj, h⟩ := B.get hα
      obtain ⟨y, hy, -⟩ := hef.2 j hj
      exact ⟨y, (ZFSet.pair_mem_prod.mp (hef.1 hy)).2, i, hi, j, hj, h, hy⟩
  have eq (α) (hα : α ∈ B.L) (i j y) (h : ZFSet.pair α (ZFSet.pair i j) ∈ B.f)
      (hy : ZFSet.pair j y ∈ e) : apply raw α = y := by
    obtain ⟨k, -, l, -, hk, hl⟩ := hrs α hα
    obtain rfl := (ZFSet.pair_inj.mp ((isFunction_of_isFunc B.func).2 _ _ _ hk h)).2
    exact (isFunction_of_isFunc hef).2 _ _ _ hl hy
  refine ⟨raw, hr, hrf, fun F hF β hβ ↦ ?_, ?_⟩
  · obtain ⟨j, hj, hy⟩ := hes _ hF
    obtain ⟨α, hα, h, i, -, hh⟩ := B.later hj hβ
    exact ⟨α, hα, h, eq α hα i j F hh hy⟩
  obtain ⟨j, hj, hy⟩ := hes _ h0
  have hjN := trans h₃ hj
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable
    (P := fun i α ↦ ZFSet.pair α (ZFSet.pair i j) ∈ B.f)
    h₂ B.mem (by zfdef) (fun i hi ↦ B.onto i hi j hj)
  refine ⟨ran g, ran_mem hg, fun α hα ↦ ?_, hasInjectionIn_ran_of_func h₂ hg hgf,
    fun β hβ ↦ ?_, fun α hα ↦ ?_⟩
  · obtain ⟨i, h⟩ := mem_ran.mp hα
    exact (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
  · obtain ⟨k, hk, l, -, h⟩ := B.get hβ
    have hi := isLimitOrdinal_aleph2In.2.2 k hk
    refine ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hgf)
      (dom_eq_of_isFunc hgf ▸ hi)⟩, ?_⟩
    exact B.mono β hβ _ (apply_mem_codomain hgf hi) _ _ _ _ h (hgs _ hi) (ZFSet.mem_insert _ _)
  · obtain ⟨i, h⟩ := mem_ran.mp hα
    obtain ⟨hi, ha⟩ := ZFSet.pair_mem_prod.mp (hgf.1 h)
    exact eq α ha i j F₀ ((apply_eq_of_mem (isFunction_of_isFunc hgf) h) ▸ hgs i hi) hy

end TopologyByExample.Forcing.PaddedMartin.Blocks
