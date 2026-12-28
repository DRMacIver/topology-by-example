/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RetractionLayers
import Mathlib.Tactic.DeriveCountable
import Mathlib.Topology.ContinuousMap.StoneWeierstrass

/-!
# Dense unions of invariant compact sets in function spaces

Let `r ξ`, `ξ < ω₁`, be continuous maps of a space `T` into itself. If countably many compact
subsets of `C_p(T)`, each of them invariant under the induced maps, separate the points of `T`, then
the sums and products of these sets and of the sets of constant functions with values in `[-n, n]`
are countably many invariant compact sets with a dense union. In particular, if the union of
countably many invariant compact subsets of `T` is dense, then the evaluations at their points lead
to a family of the same kind in `C_p(C_p(T))`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Order

public section

namespace TopologyByExample.OpenProblems.Resolved.RetractionSystem

variable {T : Type} [TopologicalSpace T]

/-- Expressions formed from generators and natural numbers by two binary operations. -/
private inductive Expr (J : Type) : Type
  | gen (j : J) : Expr J
  | const (n : ℕ) : Expr J
  | add (e e' : Expr J) : Expr J
  | mul (e e' : Expr J) : Expr J
  deriving Countable

/-- The set of functions described by an expression. -/
private def Expr.toSet {J : Type} (Q : J → Set (CpSpace T)) : Expr J → Set (CpSpace T)
  | gen j => Q j
  | const n => (fun c : ℝ ↦ (⟨fun _ ↦ c, continuous_const⟩ : CpSpace T)) '' Icc (-n) n
  | add e e' => (fun q : CpSpace T × CpSpace T ↦
      (⟨fun t ↦ q.1.val t + q.2.val t, q.1.property.add q.2.property⟩ : CpSpace T)) ''
        (e.toSet Q ×ˢ e'.toSet Q)
  | mul e e' => (fun q : CpSpace T × CpSpace T ↦
      (⟨fun t ↦ q.1.val t * q.2.val t, q.1.property.mul q.2.property⟩ : CpSpace T)) ''
        (e.toSet Q ×ˢ e'.toSet Q)

private theorem Expr.isCompact {J : Type} {Q : J → Set (CpSpace T)} (hQ : ∀ j, IsCompact (Q j))
    (e : Expr J) : IsCompact (e.toSet Q) := by
  induction e with
  | gen j => exact hQ j
  | const n => exact isCompact_Icc.image (continuous_of_eval fun t ↦ continuous_id)
  | add e e' h h' =>
    exact (h.prod h').image (continuous_of_eval fun t ↦
      ((continuous_eval t).comp continuous_fst).add ((continuous_eval t).comp continuous_snd))
  | mul e e' h h' =>
    exact (h.prod h').image (continuous_of_eval fun t ↦
      ((continuous_eval t).comp continuous_fst).mul ((continuous_eval t).comp continuous_snd))

private theorem Expr.invariant {r : OmegaOne → T → T} (hr : ∀ ξ, Continuous (r ξ)) {J : Type}
    {Q : J → Set (CpSpace T)} (hQ : ∀ j ξ, MapsTo (dual r hr ξ) (Q j) (Q j)) (e : Expr J)
    (ξ : OmegaOne) : MapsTo (dual r hr ξ) (e.toSet Q) (e.toSet Q) := by
  induction e with
  | gen j => exact hQ j ξ
  | const n =>
    rintro _ ⟨c, hc, rfl⟩
    exact ⟨c, hc, rfl⟩
  | add e e' h h' =>
    rintro _ ⟨q, hq, rfl⟩
    exact ⟨(_, _), ⟨h hq.1, h' hq.2⟩, rfl⟩
  | mul e e' h h' =>
    rintro _ ⟨q, hq, rfl⟩
    exact ⟨(_, _), ⟨h hq.1, h' hq.2⟩, rfl⟩

/-- **Dense unions of compact sets.** Countably many invariant compact sets which separate points
generate countably many invariant compact sets with a dense union. -/
theorem exists_isDenseFamily {r : OmegaOne → T → T} (hr : ∀ ξ, Continuous (r ξ)) {J : Type}
    [Countable J] {Q : J → Set (CpSpace T)} (hQ : ∀ j, IsCompact (Q j))
    (hQr : ∀ j ξ, MapsTo (dual r hr ξ) (Q j) (Q j))
    (hsep : ∀ t t', t ≠ t' → ∃ j, ∃ q ∈ Q j, q.val t ≠ q.val t') :
    ∃ K : ℕ → Set (CpSpace T), IsDenseFamily (dual r hr) K := by
  have : Nonempty (Expr J) := ⟨.const 0⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Expr J)
  refine ⟨fun n ↦ (e n).toSet Q, fun n ↦ Expr.isCompact hQ _, fun n ↦ Expr.invariant hr hQr _, ?_⟩
  have hun (e' : Expr J) : e'.toSet Q ⊆ ⋃ n, (e n).toSet Q := by
    obtain ⟨n, rfl⟩ := he e'
    exact subset_iUnion (fun n ↦ (e n).toSet Q) n
  rw [dense_iff_inter_open]
  rintro U hU ⟨f, hf⟩
  obtain ⟨s, ε, hε, hs⟩ := exists_basic f hU hf
  have hconst (c : ℝ) : ∃ e' : Expr J,
      (⟨fun _ ↦ c, continuous_const⟩ : CpSpace T) ∈ e'.toSet Q := by
    obtain ⟨n, hn⟩ := exists_nat_ge |c|
    exact ⟨.const n, c, abs_le.mp hn, rfl⟩
  let A : Subalgebra ℝ C(s, ℝ) :=
    { carrier := {g | ∃ e' : Expr J, ∃ f ∈ e'.toSet Q, ∀ z : s, g z = f.val z}
      mul_mem' := by
        rintro g g' ⟨e₁, f₁, h₁, hg⟩ ⟨e₂, f₂, h₂, hg'⟩
        exact ⟨.mul e₁ e₂, _, ⟨(f₁, f₂), ⟨h₁, h₂⟩, rfl⟩, fun z ↦ by simp [hg z, hg' z]⟩
      add_mem' := by
        rintro g g' ⟨e₁, f₁, h₁, hg⟩ ⟨e₂, f₂, h₂, hg'⟩
        exact ⟨.add e₁ e₂, _, ⟨(f₁, f₂), ⟨h₁, h₂⟩, rfl⟩, fun z ↦ by simp [hg z, hg' z]⟩
      algebraMap_mem' := fun c ↦ by
        obtain ⟨e', he'⟩ := hconst c
        exact ⟨e', _, he', fun z ↦ rfl⟩ }
  have hA : A.SeparatesPoints := by
    intro z z' hz
    obtain ⟨j, q, hq, hqz⟩ := hsep z z' (Subtype.coe_injective.ne hz)
    exact ⟨_, ⟨⟨fun z ↦ q.val z, q.property.comp continuous_subtypeVal⟩,
      ⟨.gen j, q, hq, fun z ↦ rfl⟩, rfl⟩, hqz⟩
  obtain ⟨⟨g, e', f', hf', hg⟩, hgf⟩ :=
    ContinuousMap.exists_mem_subalgebra_near_continuousMap_of_separatesPoints A hA
      ⟨fun z ↦ f.val z, f.property.comp continuous_subtypeVal⟩ ε hε
  refine ⟨f', hs f' fun z hz ↦ ?_, hun e' hf'⟩
  have h1 := (ContinuousMap.norm_lt_iff _ hε).mp hgf ⟨z, hz⟩
  rw [← hg ⟨z, hz⟩]
  exact h1

/-- The evaluations at the points of a dense union of compact sets generate a dense union of compact
sets in the second function space. -/
theorem IsDenseFamily.dual_dual {r : OmegaOne → T → T} (hr : ∀ ξ, Continuous (r ξ)) {J : Type}
    [Countable J] {K : J → Set T} (hK : IsDenseFamily r K) :
    ∃ K' : ℕ → Set (CpSpace (CpSpace T)), IsDenseFamily
      (dual (dual r hr) fun ξ ↦ continuous_of_eval fun t ↦ continuous_eval (r ξ t)) K' := by
  let ev (t : T) : CpSpace (CpSpace T) := ⟨fun f ↦ f.val t, continuous_eval t⟩
  have hev : Continuous ev := continuous_of_eval fun f ↦ f.property
  refine exists_isDenseFamily _ (Q := fun j ↦ ev '' K j) (fun j ↦ (hK.isCompact j).image hev)
    (fun j ξ ↦ ?_) fun f f' hff ↦ ?_
  · rintro _ ⟨t, ht, rfl⟩
    exact ⟨r ξ t, hK.invariant j ξ ht, rfl⟩
  · by_contra! hn
    refine hff (Subtype.ext (f.property.ext_on hK.dense f'.property fun t ht ↦ ?_))
    obtain ⟨j, hj⟩ := mem_iUnion.mp ht
    exact hn j _ (mem_image_of_mem ev hj)

end TopologyByExample.OpenProblems.Resolved.RetractionSystem
