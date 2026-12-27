/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Remainder
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Products with a finite factor and copies of βℕ

Inside the free remainder, shrink a relatively open set to decide the
finitely many open tests of the finite factor. A copy of βℕ in that set
projects homeomorphically to the first factor. No separation assumption
on the factors is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.CubeBeta

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem decide_opens (g : Ultrafilter ℕ → Y) (hg : Continuous g)
    {T : Set (Set Y)} (ht : T.Finite) (ho : ∀ U ∈ T, IsOpen U) :
    ∃ V : Set (Ultrafilter ℕ), IsOpen V ∧ (∃ p ∈ V, p.toFilter ≤ cofinite) ∧
      ∀ U ∈ T, ∀ p ∈ V, p.toFilter ≤ cofinite → ∀ q ∈ V, q.toFilter ≤ cofinite →
        (g p ∈ U ↔ g q ∈ U) := by
  induction T, ht using Set.Finite.induction_on with
  | empty =>
    exact ⟨univ, isOpen_univ, ⟨hyperfilter ℕ, trivial, hyperfilter_le_cofinite⟩,
      fun _ h ↦ (notMem_empty _ h).elim⟩
  | @insert U T _ _ ih =>
    obtain ⟨V, hv, hn, h⟩ := ih fun W hw ↦ ho W (Or.inr hw)
    by_cases he : ∃ p ∈ V, p.toFilter ≤ cofinite ∧ g p ∈ U
    · obtain ⟨p, hp, hf, hu⟩ := he
      refine ⟨V ∩ g ⁻¹' U, hv.inter ((ho U (Or.inl rfl)).preimage hg), ⟨p, ⟨hp, hu⟩, hf⟩, ?_⟩
      rintro W (rfl | hw) x hx hx' y hy hy'
      · exact iff_of_true hx.2 hy.2
      exact h W hw x hx.1 hx' y hy.1 hy'
    refine ⟨V, hv, hn, ?_⟩
    rintro W (rfl | hw) x hx hx' y hy hy'
    · exact iff_of_false (fun hu ↦ he ⟨x, hx, hx', hu⟩) (fun hu ↦ he ⟨y, hy, hy', hu⟩)
    exact h W hw x hx hx' y hy hy'

theorem uniform_finite [Finite Y] (g : Ultrafilter ℕ → Y) (hg : Continuous g) :
    ∃ e : Ultrafilter ℕ → Ultrafilter ℕ, IsEmbedding e ∧
      ∀ p q, Inseparable (g (e p)) (g (e q)) := by
  obtain ⟨V, hv, ⟨u, hu, hu'⟩, h⟩ :=
    decide_opens g hg (toFinite {U | IsOpen U}) fun _ h ↦ h
  obtain ⟨e, he, hp⟩ := embed_in_remainder_open hv hu' hu
  exact ⟨e, he, fun p q ↦ inseparable_iff_forall_isOpen.mpr fun U ho ↦
    h U ho _ (hp p).2 (hp p).1 _ (hp q).2 (hp q).1⟩

theorem project_embedding {Z : Type*} [TopologicalSpace Z] [T0Space Z] {f : Z → X × Y}
    (hf : IsEmbedding f) (h : ∀ p q, Inseparable (f p).2 (f q).2) :
    IsEmbedding (fun p ↦ (f p).1) := by
  apply IsInducing.isEmbedding
  apply isInducing_iff_nhds.mpr
  intro p
  refine le_antisymm (tendsto_iff_comap.mp (continuous_fst.comp hf.continuous).continuousAt) ?_
  intro U hu
  rw [hf.isInducing.nhds_eq_comap] at hu
  obtain ⟨V, hv, hs⟩ := mem_comap.mp hu
  obtain ⟨A, ha, B, hb, hw⟩ := mem_nhds_prod_iff.mp hv
  refine mem_comap.mpr ⟨A, ha, fun q hq ↦ hs (hw ⟨hq, ?_⟩)⟩
  exact mem_of_mem_nhds ((h q p).specializes.nhds_le_nhds hb)

theorem beta_of_prod_finite [Finite Y] (h : ContainsBetaNat (X × Y)) : ContainsBetaNat X := by
  obtain ⟨f, hf⟩ := h.out
  obtain ⟨e, he, h⟩ := uniform_finite (fun p ↦ (f p).2) (continuous_snd.comp hf.continuous)
  exact ⟨_, project_embedding (hf.comp he) h⟩

end TopologyByExample.CubeBeta
