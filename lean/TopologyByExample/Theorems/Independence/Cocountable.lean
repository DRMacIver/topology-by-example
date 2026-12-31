/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.TwoSizes
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.DeltaSetSpace
public import Mathlib.Order.Filter.Cocardinal

/-!
# Cocountable filters on spaces with two possible closed set sizes

In the separable case the cocountable filter is Cauchy for every
compatible uniformity. In all cases the closed sets obstruct the
open expansions required of a Δ-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open UniformSpace

variable {X : Type*} [TopologicalSpace X]

private theorem large_member [Uncountable X] (h : ClosedSizes X)
    {D : Set X} (hd : D.Countable) (U : X → Set X) (ho : ∀ x, IsOpen (U x))
    (hc : ∀ y, ∃ x ∈ D, y ∈ U x) : ∃ x ∈ D, (U x)ᶜ.Countable := by
  by_contra! hn
  have hs : ∀ x ∈ D, (U x).Countable :=
    fun x hx ↦ (h.opens _ (ho x)).resolve_right (hn x hx)
  refine not_countable_univ ((hd.biUnion hs).mono ?_)
  intro x _
  obtain ⟨y, hy, hxy⟩ := hc x
  exact mem_iUnion₂.mpr ⟨y, hy, hxy⟩

/-- The cocountable filter is Cauchy in every compatible uniformity on an
uncountable separable space with the closed-set dichotomy. -/
theorem ClosedSizes.cauchy {Y : Type*} [UniformSpace Y] [Uncountable Y] [SeparableSpace Y]
    (h : ClosedSizes Y) : Cauchy (cocountable : Filter Y) := by
  refine cauchy_iff.mpr ⟨?_, ?_⟩
  · exact ⟨fun he ↦ not_countable_univ (α := Y) (by
      have h := mem_cocountable.mp (show (∅ : Set Y) ∈ cocountable by rw [he]; trivial)
      simpa using h)⟩
  intro V hv
  obtain ⟨W, hw, hs, hc⟩ := comp_symm_of_uniformity hv
  obtain ⟨D, hd, hD⟩ := exists_countable_dense Y
  let U (x : Y) := {y | (x, y) ∈ interior W}
  have ho (x : Y) : IsOpen (U x) :=
    isOpen_interior.preimage (continuous_const.prodMk continuous_id)
  have cover (y : Y) : ∃ x ∈ D, y ∈ U x := by
    obtain ⟨x, hx, he⟩ := hD.inter_nhds_nonempty
      (SetRel.ball_mem_nhds y (interior_mem_uniformity hw))
    exact ⟨x, hx, he⟩
  obtain ⟨x, -, hx⟩ := large_member h hd U ho cover
  refine ⟨U x, mem_cocountable.mpr hx, ?_⟩
  rintro ⟨y, z⟩ ⟨hy, hz⟩
  exact hc ⟨x, hs (interior_subset hy), interior_subset hz⟩

/-- Local countability prevents convergence of the Cauchy filter. -/
theorem ClosedSizes.not_dieudonneComplete [Uncountable X] [SeparableSpace X]
    [LocallyCountableSpace X] (h : ClosedSizes X) : ¬ DieudonneCompleteSpace X := by
  rintro ⟨u, he, hc⟩
  subst he
  let x := (cocountable : Filter X).lim
  obtain ⟨A, ha, hs⟩ := LocallyCountableSpace.out x
  have ht := mem_cocountable.mp (h.cauchy.le_nhds_lim ha)
  exact not_countable_univ ((union_compl_self A) ▸ hs.union ht)

/-- Countably many disjoint uncountable pieces give decreasing sets with
empty intersection that have no open expansions with empty intersection. -/
theorem ClosedSizes.not_delta [Uncountable X] (h : ClosedSizes X) : ¬ DeltaSetSpace X := by
  obtain ⟨e⟩ : Nonempty (X ≃ ℕ × X) := Cardinal.eq.mp (by
    rw [mk_prod, mk_nat, lift_aleph0, lift_uzero, aleph0_mul_eq (aleph0_le_mk X)])
  let A (n : ℕ) := {x | n ≤ (e x).1}
  have hA : Antitone A := fun _ _ h _ hx ↦ le_trans h hx
  have he : (⋂ n, A n) = ∅ :=
    eq_empty_of_forall_notMem fun x hx ↦ (Nat.lt_succ_self (e x).1).not_ge
      (mem_iInter.mp hx _)
  intro hδ
  obtain ⟨U, hu, ht⟩ := hδ A hA he
  have small (n : ℕ) : (U n)ᶜ.Countable := by
    refine (h.opens _ (hu n).1).resolve_left fun hc ↦ ?_
    let f (x : X) := e.symm (n, x)
    have hf : Injective f := fun _ _ h ↦ congrArg Prod.snd (e.symm.injective h)
    refine not_countable_univ ((hc.preimage hf).mono ?_)
    intro x _
    change f x ∈ U n
    apply (hu n).2
    simp [A, f]
  have hc := countable_iUnion small
  rw [← compl_iInter, ht, compl_empty] at hc
  exact not_countable_univ hc

end TopologyByExample.Independence
