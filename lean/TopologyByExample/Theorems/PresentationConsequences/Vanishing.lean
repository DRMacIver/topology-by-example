/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationHomology.Homology

/-!
# Vanishing of higher homology for independent presentations

When the lifted boundary is injective, the first three terms of the Fox
resolution already give a full projective resolution. Applying any additive
functor preserves the zeros above degree two. In particular all group
homology above degree two vanishes with arbitrary coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.Limits Function
open ZeroObject

namespace TopologyByExample.PresentationHomology

namespace Resolution

section

variable {C : Type*} [Category C] [Abelian C] {X Y Z A : C}
    (f : X ⟶ Y) (g : Y ⟶ Z) (z : f ≫ g = 0)

/-- Place the given short complex in degrees two through zero and fill all
higher degrees with zero objects. -/
def lengthTwo : ChainComplex C ℕ :=
  ChainComplex.mk Z Y X g f z (fun _ ↦ ⟨0, 0, by simp⟩)

theorem lengthTwo_zero (n : ℕ) : (lengthTwo f g z).X (n + 3) = 0 := rfl

theorem lengthTwo_exact (h : (ShortComplex.mk f g z).Exact) [Mono f] (n : ℕ) :
    (lengthTwo f g z).ExactAt (n + 1) := by
  match n with
  | 0 =>
    rw [HomologicalComplex.exactAt_iff' _ 2 1 0 (by simp) (by simp)]
    simp only [HomologicalComplex.sc', HomologicalComplex.shortComplexFunctor', lengthTwo,
      ChainComplex.mk_d_2_1, ChainComplex.mk_d_1_0]
    exact h
  | 1 =>
    rw [HomologicalComplex.exactAt_iff' _ 3 2 1 (by simp) (by simp)]
    refine (ShortComplex.exact_iff_mono _ ?_).2 ?_
    · exact (isZero_zero C).eq_zero_of_src _
    · change Mono ((lengthTwo f g z).d 2 1)
      rw [lengthTwo, ChainComplex.mk_d_2_1]
      exact ‹Mono f›
  | m + 2 =>
    apply HomologicalComplex.ExactAt.of_isZero
    exact isZero_zero _

variable [Projective X] [Projective Y] [Projective Z]

theorem lengthTwo_projective (n : ℕ) : Projective ((lengthTwo f g z).X n) := by
  obtain (_ | _ | _ | n) := n
  · exact ‹Projective Z›
  · exact ‹Projective Y›
  · exact ‹Projective X›
  · exact inferInstanceAs (Projective (0 : C))

set_option backward.isDefEq.respectTransparency false in
/-- A projective resolution of length two from the three given projectives. -/
def short [Mono f] (h : (ShortComplex.mk f g z).Exact) (a : Z ⟶ A) (za : g ≫ a = 0)
    (ha : (ShortComplex.mk g a za).Exact) [Epi a] : ProjectiveResolution A where
  complex := lengthTwo f g z
  projective := lengthTwo_projective f g z
  π := (ChainComplex.toSingle₀Equiv _ _).symm ⟨a, by simp [lengthTwo, za]⟩
  quasiIso := ⟨fun n ↦ by
    cases n with
    | zero =>
      rw [ChainComplex.quasiIsoAt₀_iff, ShortComplex.quasiIso_iff_of_zeros']
      · dsimp
        refine (ShortComplex.exact_and_epi_g_iff_of_iso ?_).2 ⟨ha, inferInstance⟩
        exact ShortComplex.isoMk (Iso.refl _) (Iso.refl _) (Iso.refl _)
          (by simp [lengthTwo]) (by simp)
      all_goals rfl
    | succ n =>
      rw [quasiIsoAt_iff_exactAt' _ _ (ChainComplex.exactAt_succ_single_obj _ _)]
      exact lengthTwo_exact f g z h n⟩

end

end Resolution

open Resolution

variable {I J G : Type} [Group G] (k : Type) [CommRing k] {a : I → G} {r : J → FreeGroup I}

/-- A short resolution for an independent presentation. -/
def shortResolution (h : Presents a r) (hinj : Injective (boundary k a r)) :
    ProjectiveResolution (Rep.trivial k G k) :=
  let _ : Mono (d₂ k a r) := (Rep.mono_iff_injective _).2 hinj
  short _ _ (comp_edge k h) (exact_edge k h) _ (comp_aug k h) (exact_aug k h)

/-- All homology above degree two vanishes for a group with independent
lifted relators, with arbitrary coefficient representation. -/
theorem groupHomology_vanishes (h : Presents a r) (hinj : Injective (boundary k a r))
    (M : Rep k G) (n : ℕ) : IsZero (groupHomology M (n + 3)) := by
  let P := shortResolution k h hinj
  refine IsZero.of_iso ?_ (groupHomologyIso M (n + 3) P)
  rw [← HomologicalComplex.exactAt_iff_isZero_homology]
  apply HomologicalComplex.ExactAt.of_isZero
  exact ((Rep.coinvariantsTensor k G).obj M).map_isZero (isZero_zero _)

end TopologyByExample.PresentationHomology
