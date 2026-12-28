/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Spaces.RudinPart02
import TopologyByExample.Theorems.TinyBundle011
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# Transfinite covering dimension and the product with the Cantor set

Let `X` be the Dowker space of M. E. Rudin. It is normal, and countable intersections of open sets
are open, so disjoint closed sets are separated by a clopen set. So the transfinite covering
dimension of `X` is zero. As `X` is not countably paracompact, the product of `X` with the Cantor
set is not normal. So there are disjoint closed sets in the product which are not contained in
disjoint open sets. Every finite family of pairs which contains this pair is essential, and so the
product has no transfinite covering dimension.

The proof uses that the product is not normal. For a compact Hausdorff space the transfinite
covering dimension of the product is the same as that of the space; this is not proved here.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.DowkerCantor

open PearlTopologyProceedings1

/-- A normal space in which countable intersections of open sets are open has the transfinite
covering dimension zero. -/
theorem transfiniteCoveringDimLe_zero {X : Type} [TopologicalSpace X] [NormalSpace X] [PSpace X] :
    TransfiniteCoveringDimLe 0 X := by
  have h : ∀ p : {p : Set X × Set X // IsClosed p.1 ∧ IsClosed p.2 ∧ Disjoint p.1 p.2},
      ∃ W : Set X, IsClopen W ∧ p.val.1 ⊆ W ∧ p.val.2 ⊆ Wᶜ := fun p ↦ by
    obtain ⟨f, h0, h1, -⟩ :=
      exists_continuous_zero_one_of_isClosed p.property.1 p.property.2.1 p.property.2.2
    refine ⟨f ⁻¹' {0}, ⟨isClosed_singleton.preimage f.continuous,
      PSpace.isOpen_fiber f.continuous 0⟩, fun x hx ↦ h0 hx, fun x hx h ↦ ?_⟩
    exact one_ne_zero ((h1 hx).symm.trans h)
  choose W hW hA hB using h
  refine ⟨fun _ ↦ 0, le_rfl, fun σ a _ _ hess ↦ (hess.2 ⟨W, fun p ↦ (W p)ᶜ, fun p _ ↦
    ⟨(hW p).isOpen, (hW p).compl.isOpen, disjoint_compl_right, hA p, hB p⟩, ?_⟩).elim⟩
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  have := mem_iInter₂.1 hx a (mem_insert a σ)
  rw [union_compl_self, compl_univ] at this
  exact this

/-- An infinite space which is not normal has no transfinite covering dimension. -/
theorem not_transfiniteCoveringDimLe {X : Type} [TopologicalSpace X] [T1Space X] [Infinite X]
    (hX : ¬ NormalSpace X) (α : Ordinal.{0}) : ¬ TransfiniteCoveringDimLe α X := by
  rintro ⟨r, -, hr⟩
  obtain ⟨A, B, hA, hB, hAB, hs⟩ : ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      ¬ SeparatedNhds A B := by
    by_contra! hcon
    exact hX ⟨fun A B hA hB hAB ↦ hcon A B hA hB hAB⟩
  let Pair := {p : Set X × Set X // IsClosed p.1 ∧ IsClosed p.2 ∧ Disjoint p.1 p.2}
  let p : Pair := ⟨(A, B), hA, hB, hAB⟩
  let x := Infinite.natEmbedding X
  let a (n : ℕ) : Pair := ⟨({x n}, ∅), isClosed_singleton, isClosed_empty, disjoint_empty _⟩
  have ha : Injective a := fun m n h ↦ x.injective
    (singleton_injective (congrArg (fun q : Pair ↦ q.val.1) h))
  have hpa : ∀ n, a n ≠ p := fun n h ↦ hs ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _,
    (congrArg (fun q : Pair ↦ q.val.2) h).symm.subset, disjoint_empty _⟩
  let σ (n : ℕ) : Set Pair := insert p (a '' Iio n)
  have hfin : ∀ n, (σ n).Finite := fun n ↦ ((finite_Iio n).image a).insert p
  have hσ : ∀ n, σ (n + 1) = insert (a n) (σ n) := fun n ↦ by
    simp only [σ]
    rw [insert_comm, ← image_insert_eq, insert_Iio]
    congr 2
    ext i
    simp
  have hlt : ∀ n, r (σ (n + 1)) < r (σ n) := fun n ↦ by
    rw [hσ]
    refine hr (σ n) (a n) (hfin n) ?_ ⟨(hfin n).insert _, ?_⟩
    · rintro (h | ⟨i, hi, h⟩)
      · exact hpa n h
      · exact (ne_of_lt hi) (ha h)
    · rintro ⟨U, V, hUV, -⟩
      obtain ⟨h1, h2, h3, h4, h5⟩ := hUV p (mem_insert_of_mem _ (mem_insert _ _))
      exact hs ⟨U p, V p, h1, h2, h4, h5, h3⟩
  exact not_strictAnti_of_wellFoundedLT (fun n ↦ r (σ n)) (strictAnti_nat_of_succ_lt hlt)

/-- TBE-OP-4480: the transfinite covering dimension of the product of a normal space with the
Cantor set can be different from that of the space. -/
theorem op4480 : ¬ PearlR09TrdimProductCantorSetInvariant := by
  intro H
  have h : TransfiniteCoveringDimLe 0 (RudinDowker.Space × (ℕ → Bool)) :=
    (H RudinDowker.Space 0 inferInstance inferInstance).1 transfiniteCoveringDimLe_zero
  let y (n : ℕ) : ℕ → Bool := fun i ↦ decide (i = n)
  have hy : ∀ n, y n ≠ fun _ ↦ false := fun n h ↦ by simpa [y] using congrFun h n
  have hinj : Injective y := fun m n h ↦ by simpa [y] using congrFun h m
  have hlim : Tendsto y atTop (𝓝 fun _ ↦ false) := tendsto_pi_nhds.2 fun i ↦ by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    simp [y, hn.ne]
  have : Infinite (ℕ → Bool) := Infinite.of_injective y hinj
  refine not_transfiniteCoveringDimLe (fun hN ↦ ?_) 0 h
  exact RudinDowker.not_countablyParacompactSpace
    (countablyParacompactSpace_of_normalSpace_prod_of_tendsto hy hlim)

end TopologyByExample.OpenProblems.Resolved.DowkerCantor
