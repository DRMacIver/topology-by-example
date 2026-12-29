/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.StrongCube

/-!
# Deleting zero from a triangular family of finite sums

Prescribe the lower triangle of the generic matrix. The rows so obtained give
all patterns on finite sets of columns, whereas only countably many sums can
be distinguished on any countable set of columns. Removing zero preserves every
finite pattern and the hereditary separability of each finite power.

The generic family and the hereditary separability of the finite powers of its group
are Deklan Webster's, from `GenericCube` and `StrongCube`. Only the prescribed lower
triangle and the removal of zero are specific to this file.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PuncturedGroup

open TopologicalSpace

open FinallyDense GenericCube StrongCube

/-- Realize any prescribed finite pattern in the cube. -/
def Full (X : Set Cube) : Prop :=
  ∀ (s : Finset OmegaOne) (u : Cube), ∃ x : X, ∀ ν ∈ s, x.val ν = u ν

/-- Restriction of a point of the subspace to the coordinates below β. -/
def proj {X : Set Cube} (β : OmegaOne) (x : X) (ν : Iio β) := x.val ν.val

/-- Four properties of the punctured group used in the function-space argument. -/
structure Properties (X : Set Cube) : Prop where
  /-- Finite patterns persist. -/
  full : Full X
  /-- The smaller initial projections are countable. -/
  small : ∀ β, (range (proj (X := X) β)).Countable
  /-- Zero is missing but every initial trace of it occurs. -/
  missing : (0 : Cube) ∉ X ∧ ∀ β, ∃ y ∈ X, ∀ ν < β, y ν = 0
  /-- Hereditary separability of all finite powers. -/
  powers : ∀ n : ℕ, HereditarilySeparableSpace (Fin n → X)

private abbrev Rows := OmegaOne → OmegaOne → Unit → ZMod 2

private def triangular (x : Rows) : Prop :=
  ∀ ξ ν, ν ≤ ξ → x ξ ν = fun _ ↦ if ν = ξ then 1 else 0

private def gen (x : Rows) (ξ : OmegaOne) : Cube := fun ν ↦ x ξ ν ()

private def points (x : Rows) : Set Cube := {p | p ∈ (totalHom x).range ∧ p ≠ 0}

private theorem dichotomy (u : ZMod 2) : u = 0 ∨ u = 1 := by
  revert u
  decide

private theorem gen_mem (x : Rows) (ξ : OmegaOne) : gen x ξ ∈ (totalHom x).range :=
  ⟨Finsupp.single ξ (Pi.single () 1), funext (total_single x ξ ())⟩

private theorem at_self {x : Rows} (h : triangular x) (ξ : OmegaOne) : gen x ξ ξ = 1 := by
  simp [gen, h ξ ξ le_rfl]

private theorem below {x : Rows} (h : triangular x) {ξ ν : OmegaOne} (hν : ν < ξ) :
    gen x ξ ν = 0 := by
  simp [gen, h ξ ν hν.le, hν.ne]

private theorem prescribe {x : Rows} (h : triangular x) (s : Finset OmegaOne) (u : Cube) :
    ∃ y ∈ (totalHom x).range, ∀ ν ∈ s, y ν = u ν := by
  induction s using Finset.induction_on_max with
  | empty => exact ⟨0, (totalHom x).range.zero_mem, by simp⟩
  | insert ξ s hξ ih =>
    obtain ⟨y, hy, hu⟩ := ih
    by_cases he : y ξ = u ξ
    · exact ⟨y, hy, (Finset.forall_mem_insert _ _ _).mpr ⟨he, hu⟩⟩
    refine ⟨y + gen x ξ, (totalHom x).range.add_mem hy (gen_mem x ξ),
      (Finset.forall_mem_insert _ _ _).mpr ⟨?_, fun ν hν ↦ ?_⟩⟩
    · rw [Pi.add_apply, at_self h]
      have e₁ := dichotomy (y ξ)
      have e₂ := dichotomy (u ξ)
      rcases e₁ with h₁ | h₁ <;> rcases e₂ with h₂ | h₂ <;> rw [h₁, h₂] at he ⊢
      all_goals first | contradiction | decide
    rw [Pi.add_apply, below h (hξ ν hν), add_zero, hu ν hν]

private theorem full {x : Rows} (h : triangular x) : Full (points x) := by
  intro s u
  obtain ⟨β, hb⟩ := s.finite_toSet.bddAbove
  obtain ⟨γ, hγ⟩ := exists_gt β
  obtain ⟨y, hy, hu⟩ := prescribe h (insert γ s) (update u γ 1)
  obtain ⟨h₁, h₂⟩ := (Finset.forall_mem_insert _ _ _).mp hu
  have hn : y ≠ 0 := by
    intro he
    simp [he] at h₁
  refine ⟨⟨y, hy, hn⟩, fun ν hν ↦ ?_⟩
  exact (h₂ ν hν).trans (update_of_ne ((hb hν).trans_lt hγ).ne _ _)

private theorem small {x : Rows} (h : triangular x) (β : OmegaOne) :
    (range (proj (X := points x) β)).Countable := by
  classical
  let build (s : Finset OmegaOne) (ν : Iio β) := ∑ ξ ∈ s, gen x ξ ν.val
  apply ((countable_below β).image build).mono
  rintro _ ⟨⟨y, ⟨c, rfl⟩, _⟩, rfl⟩
  let s := c.support.filter fun ξ ↦ ξ < β ∧ c ξ () = 1
  refine ⟨s, fun ξ hξ ↦ (Finset.mem_filter.mp hξ).2.1, funext fun ν ↦ ?_⟩
  change ∑ ξ ∈ s, gen x ξ ν.val = ∑ ξ ∈ c.support, ∑ j : Unit, c ξ j * x ξ ν.val j
  simp only [Fintype.sum_unique]
  refine (Finset.sum_congr rfl (g := fun ξ ↦ c ξ () * x ξ ν.val ()) ?_).trans
    (Finset.sum_subset (Finset.filter_subset _ _) ?_)
  · intro ξ hξ
    rw [(Finset.mem_filter.mp hξ).2.2, one_mul]
    rfl
  · intro ξ hξ hn
    by_cases he : c ξ () = 0
    · rw [he, zero_mul]
    have hβ : β ≤ ξ := le_of_not_gt fun hlt ↦
      hn (Finset.mem_filter.mpr ⟨hξ, hlt, (dichotomy _).resolve_left he⟩)
    have hg : x ξ ν.val () = 0 := below h (ν.property.trans_le hβ)
    rw [hg, mul_zero]

private theorem powers {x : Rows} (h : Generic x) (n : ℕ) :
    HereditarilySeparableSpace (Fin n → points x) := by
  let ι (p : points x) : (totalHom x).range := ⟨p.val, p.property.1⟩
  have he : IsEmbedding ι := IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _)
    continuous_subtypeVal IsEmbedding.subtypeVal
  have hp : IsEmbedding (fun f : Fin n → points x ↦ fun j ↦ ι (f j)) :=
    IsEmbedding.piMap fun _ ↦ he
  constructor
  intro S
  have hs := hp.comp (IsEmbedding.subtypeVal (p := (· ∈ S)))
  have := (h.hereditarilySeparable n).out (range ((fun f : Fin n → points x ↦
    fun j ↦ ι (f j)) ∘ (Subtype.val : S → _)))
  exact hs.toHomeomorph.symm.surjective.denseRange.separableSpace hs.toHomeomorph.symm.continuous

/-- Under CH the punctured group realizes all four requirements. -/
theorem exists_space (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : ∃ X, Properties X := by
  obtain ⟨x, hx, -, hH⟩ := exists_generic ch (splits_indep (J := Unit))
    (fun ξ ν _ ↦ if ν = ξ then 1 else 0)
  refine ⟨points x, full hx, small hx, ⟨fun h ↦ h.2 rfl, fun β ↦ ?_⟩, powers hH⟩
  exact ⟨gen x β, ⟨gen_mem x β, fun he ↦ by simpa [he] using at_self hx β⟩,
    fun ν hν ↦ below hx hν⟩

end TopologyByExample.OpenProblems.Resolved.PuncturedGroup
