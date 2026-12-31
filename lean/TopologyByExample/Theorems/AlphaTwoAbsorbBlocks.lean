/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaGroupSelection
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Topology.Sequences

/-!
# Cutting down the rows for ordered products

Within a sequentially open set about the identity, the products already
chosen form a sequentially compact set. This lets us multiply them all
on the right by any sufficiently late entry of the next row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.Absorber

universe u

variable {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

omit [IsTopologicalGroup G] in
private theorem row_compact {R : Set G} (h : Converges 1 R) :
    IsSeqCompact (insert 1 R) := by
  intro x hx
  by_cases ht : ∃ a, ∃ᶠ n in atTop, x n = a
  · obtain ⟨a, ha⟩ := ht
    obtain ⟨f, hf, he⟩ := extraction_of_frequently_atTop ha
    exact ⟨a, he 0 ▸ hx (f 0), f, hf, tendsto_const_nhds.congr fun n ↦ (he n).symm⟩
  refine ⟨1, mem_insert _ _, id, strictMono_id, ?_⟩
  intro V hv
  have he : ∀ᶠ n in atTop, ∀ a ∈ R \ V, x n ≠ a :=
    (eventually_all_finite (h V hv)).mpr fun a _ ↦
      not_frequently.mp fun ha ↦ ht ⟨a, ha⟩
  change ∀ᶠ n in atTop, x n ∈ V
  filter_upwards [he] with n hn
  rcases hx n with h | h
  · exact (show x n ∈ V from h.symm ▸ mem_of_mem_nhds hv)
  exact (show x n ∈ V from by_contra fun hv' ↦ hn _ ⟨h, hv'⟩ rfl)

private theorem compact_products {P R : Set G} (hp : IsSeqCompact P) (hr : Converges 1 R) :
    IsSeqCompact (image2 (· * ·) P (insert 1 R)) := by
  intro x hx
  choose p hm r hn he using hx
  obtain ⟨a, ha, f, hf, ht⟩ := hp hm
  obtain ⟨b, hb, g, hg, hu⟩ := row_compact hr (fun i ↦ hn (f i))
  exact ⟨a * b, ⟨a, ha, b, hb, rfl⟩, f ∘ g, hf.comp hg,
    ((ht.comp hg.tendsto_atTop).mul hu).congr fun i ↦ he (f (g i))⟩

private theorem step {U P R : Set G} (hu : IsSeqClosed Uᶜ)
    (hp : IsSeqCompact P) (hs : P ⊆ U) (hr : Converges 1 R) :
    ∃ T ⊆ R, (R \ T).Finite ∧ image2 (· * ·) P (insert 1 T) ⊆ U := by
  let T := {y ∈ R | ∀ x ∈ P, x * y ∈ U}
  refine ⟨T, sep_subset _ _, ?_, ?_⟩
  · by_contra hi
    let e := (show (R \ T).Infinite from hi).natEmbedding
    let y (n : ℕ) := (e n).val
    have hy : Injective y := Subtype.val_injective.comp e.injective
    have ht : Tendsto y atTop (𝓝 1) := by
      rw [← Nat.cofinite_eq_atTop]
      exact fun V hv ↦ mem_cofinite.mpr <|
        ((hr _ hv).preimage hy.injOn).subset fun n hn ↦ ⟨(e n).property.1, hn⟩
    have hb (n : ℕ) : ∃ x ∈ P, x * y n ∉ U := by
      by_contra! h
      exact (e n).property.2 ⟨(e n).property.1, h⟩
    choose x hx he using hb
    obtain ⟨a, ha, f, hf, h⟩ := hp hx
    have hm : Tendsto (fun n ↦ x (f n) * y (f n)) atTop (𝓝 a) := by
      simpa [comp_def] using h.mul (ht.comp hf.tendsto_atTop)
    exact hu (fun n ↦ he (f n)) hm (hs ha)
  rintro _ ⟨x, hx, y, rfl | hy, rfl⟩
  · exact (show x * 1 ∈ U from (mul_one x).symm ▸ hs hx)
  exact hy.2 _ hx

/-- The sets P at successive stages contain the possible partial products. -/
theorem blocks {U : Set G} (h1 : 1 ∈ U) (hu : IsSeqClosed Uᶜ)
    (S : ℕ → Set G) (hs : ∀ n, Converges 1 (S n)) :
    ∃ R P : ℕ → Set G, (∀ n, R n ⊆ S n) ∧ (∀ n, (S n \ R n).Finite) ∧
      (∀ n, 1 ∈ P n) ∧ (∀ n, P n ⊆ U) ∧ Monotone P ∧
      ∀ n, ∀ x ∈ P n, ∀ y ∈ R n, x * y ∈ P (n + 1) := by
  let State := {P : Set G // IsSeqCompact P ∧ P ⊆ U}
  have hnext (n) (p : State) :
      ∃ (T : Set G) (q : State), T ⊆ S n ∧ (S n \ T).Finite ∧
        p.val ⊆ q.val ∧ ∀ x ∈ p.val, ∀ y ∈ T, x * y ∈ q.val := by
    obtain ⟨T, ht, hf, hq⟩ := step hu p.property.1 p.property.2 (hs n)
    have hT : Converges 1 T :=
      fun V hv ↦ (hs n V hv).subset (sdiff_subset_sdiff_left ht)
    refine ⟨T, ⟨_, compact_products p.property.1 hT, hq⟩, ht, hf, ?_, ?_⟩
    · exact fun x hx ↦ ⟨x, hx, 1, mem_insert _ _, mul_one x⟩
    exact fun x hx y hy ↦ ⟨x, hx, y, .inr hy, rfl⟩
  choose row next h using hnext
  have he : IsSeqCompact ({1} : Set G) := by
    simpa using (row_compact (R := ∅) (G := G) (fun _ _ ↦ finite_empty.subset sdiff_subset))
  let p : ℕ → State := Nat.rec ⟨_, he, singleton_subset_iff.mpr h1⟩ next
  have hm : Monotone (fun n ↦ (p n).val) := monotone_nat_of_le_succ fun n ↦ (h n (p n)).2.2.1
  exact ⟨fun n ↦ row n (p n), _, fun n ↦ (h n (p n)).1, fun n ↦ (h n (p n)).2.1,
    fun n ↦ hm (Nat.zero_le n) (mem_singleton 1), fun n ↦ (p n).property.2, hm,
    fun n ↦ (h n (p n)).2.2.2⟩

end TopologyByExample.Alpha.Absorber
