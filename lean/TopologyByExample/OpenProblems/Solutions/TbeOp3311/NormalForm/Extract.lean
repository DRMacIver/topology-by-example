/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.NormalForm.Induction
public import TopologyByExample.OpenProblems.Solutions.TbeOp3311.NormalForm.Lemma37
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Normal forms along an infinite set

From the condition form of Kunen's normal form theorem we extract an infinite set, enumerated by
a strictly increasing `a`, and re-index sequences along `a`: every `n`-ary sequence `X` over a
finite field agrees at the tuples `a ∘ α` with a linear combination of simple derived sequences
of a finite system whose whole family is linearly independent (`exists_normalForm_seq`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter

namespace TopologyByExample.Bohr.NormalForm

variable {K : Type*} [Field K] {E : Type*} [AddCommGroup E] [Module K E]

/-- Re-indexing a sequence along `a : ℕ → ℕ`. -/
def reindex (a : ℕ → ℕ) (w : Seq E) : Seq E := ⟨w.1, fun β => w.2 (a ∘ β)⟩

/-- A system independent on a condition is independent over every set all of whose finite
subsets are good. -/
theorem linearIndependent_fam_of_good {u : Ultrafilter ℕ} {C : Cond u} {W : Set (Seq E)}
    (hC : C.IndepOn K W) {S : Set ℕ} (hS : ∀ σ : Finset ℕ, (σ : Set ℕ) ⊆ S → C.Good σ) :
    LinearIndependent K (fam W S) := by
  classical
  rw [linearIndependent_iff_linearIndepOn_finset]
  intro s
  let σ : Finset ℕ := s.biUnion fun p => Finset.univ.image p.val.2
  have hσS : (σ : Set ℕ) ⊆ S := by
    intro x hx
    obtain ⟨p, -, hp⟩ := Finset.mem_biUnion.1 (Finset.mem_coe.1 hx)
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hp
    exact p.property.2.2 j
  let g : s → FamIdx W (σ : Set ℕ) := fun p =>
    ⟨p.val.val, p.val.property.1, p.val.property.2.1, fun j =>
      Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨p.val, p.property,
        Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩)⟩
  have hg : Function.Injective g := fun p q h =>
    Subtype.ext (Subtype.ext (congrArg (fun x : FamIdx W (σ : Set ℕ) => x.val) h))
  exact (hC σ (hS σ hσS)).comp g hg

variable [Finite K]

/-- **Normal forms along an infinite set.** -/
theorem exists_normalForm_seq {n : ℕ} (X : (Fin n → ℕ) → E) :
    ∃ (a : ℕ → ℕ) (W : Set (Seq E)), StrictMono a ∧ W.Finite ∧
      LinearIndependent K (fam W Set.univ) ∧
      ∃ Y ∈ Submodule.span K (simpleDerived W n), ∀ α, StrictMono α → X (a ∘ α) = Y α := by
  classical
  let u : Ultrafilter ℕ := hyperfilter ℕ
  have hu : (u : Filter ℕ) ≤ cofinite := hyperfilter_le_cofinite
  obtain ⟨C, W, hW, hC, Y, hY, hXY⟩ := exists_normalForm (K := K) hu X
  obtain ⟨a, ha, hgood⟩ := C.exists_strictMono_good hu
  have hLI := linearIndependent_fam_of_good hC hgood
  refine ⟨a, reindex a '' W, ha, hW.image _, ?_, fun α => Y (a ∘ α), ?_, fun α hα => ?_⟩
  · let Φ : FamIdx W Set.univ → FamIdx (reindex a '' W) Set.univ := fun q =>
      ⟨⟨reindex a q.val.1, q.val.2⟩, ⟨q.val.1, q.property.1, rfl⟩, q.property.2.1,
        fun _ => trivial⟩
    have hΦ : Function.Surjective Φ := by
      intro q
      obtain ⟨⟨⟨m, v⟩, β⟩, hq⟩ := q
      obtain ⟨⟨m', w⟩, hw, hwv⟩ := hq.1
      simp only [reindex, Sigma.mk.inj_iff] at hwv
      obtain ⟨rfl, hwv⟩ := hwv
      cases eq_of_heq hwv
      exact ⟨⟨⟨⟨m', w⟩, β⟩, hw, hq.2.1, fun _ => trivial⟩, rfl⟩
    let ψ : FamIdx W Set.univ → FamIdx W (Set.range a) := fun q =>
      ⟨⟨q.val.1, a ∘ q.val.2⟩, q.property.1, ha.comp q.property.2.1, fun j => ⟨_, rfl⟩⟩
    have hψ : Function.Injective ψ := by
      rintro ⟨⟨w, β⟩, hq⟩ ⟨⟨w', β'⟩, hq'⟩ h
      have h1 := congrArg Subtype.val h
      simp only [ψ, Sigma.mk.inj_iff] at h1
      obtain ⟨rfl, h2⟩ := h1
      have h3 : a ∘ β = a ∘ β' := eq_of_heq h2
      have : β = β' := funext fun j => ha.injective (congrFun h3 j)
      subst this
      rfl
    refine linearIndependent_of_comp_surjective Φ hΦ ?_
    have : fam (reindex a '' W) Set.univ ∘ Φ = fam W (Set.range a) ∘ ψ := rfl
    rw [this]
    exact hLI.comp ψ hψ
  · let R : ((Fin n → ℕ) → E) →ₗ[K] ((Fin n → ℕ) → E) :=
      { toFun := fun Z α => Z (a ∘ α), map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl }
    have : Submodule.map R (Submodule.span K (simpleDerived W n)) ≤
        Submodule.span K (simpleDerived (reindex a '' W) n) := by
      rw [Submodule.map_span, Submodule.span_le]
      rintro Z ⟨Z', ⟨w, hw, ι, hι, rfl⟩, rfl⟩
      exact Submodule.subset_span ⟨reindex a w, ⟨w, hw, rfl⟩, ι, hι, rfl⟩
    exact this (Submodule.mem_map_of_mem hY)
  · refine hXY _ ⟨ha.comp hα, hgood _ fun x hx => ?_⟩
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hx)
    exact ⟨α j, rfl⟩

end TopologyByExample.Bohr.NormalForm
