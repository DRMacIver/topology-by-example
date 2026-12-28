/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Corner
public import TopologyByExample.Theorems.CellLike.PowerMaps

/-!
# Parametric extension with a prescribed projection

Combining two parameters by their pushout product gives
a relative version for maps into a function space. The
restriction to a subspace of the function variable can
be prescribed throughout the extension.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {A B X Y K L Z : SSet.{0}} {e : A ⟶ B} {j : X ⟶ Y} {d : K ⟶ L}

namespace Good

theorem lift (h : Good Z e) [Mono d] (u : A ⟶ Maps L Z) (v : B ⟶ Maps K Z)
    (he : u ≫ restrictMap d Z = e ≫ v) :
    ∃ w : B ⟶ Maps L Z, e ≫ w = u ∧ w ≫ restrictMap d Z = v := by
  have hp := extendPair_iff_lifting.mp (h d).symm
  let sq : CommSq u e (restrictMap d Z) v := ⟨he⟩
  exact ⟨sq.lift, sq.fac_left, sq.fac_right⟩

theorem relative (h : Good Z e) [Mono d] [Mono j]
    (u : B ⊗ X ⟶ Maps L Z) (v : A ⊗ Y ⟶ Maps L Z) (w : B ⊗ Y ⟶ Maps K Z)
    (h₀ : e ▷ X ≫ u = A ◁ j ≫ v)
    (h₁ : u ≫ restrictMap d Z = B ◁ j ≫ w)
    (h₂ : v ≫ restrictMap d Z = e ▷ Y ≫ w) :
    ∃ t : B ⊗ Y ⟶ Maps L Z, B ◁ j ≫ t = u ∧ e ▷ Y ≫ t = v ∧ t ≫ restrictMap d Z = w := by
  have ha := congrArg expandMap h₀
  have hb := congrArg expandMap h₁
  have hc := congrArg expandMap h₂
  rw [expand_left, expand_middle] at ha
  rw [expand_right, expand_middle] at hb
  rw [expand_right, expand_left] at hc
  obtain ⟨s, hs, hs'⟩ := Corner.glue _ _ hb.symm
  have he : e ▷ _ ≫ s = A ◁ (Corner.shape j d).ι ≫ expandMap v := by
    apply Corner.ext
    · change e ▷ (Y ⊗ K) ≫ B ◁ Corner.left j d ≫ s =
        A ◁ (Corner.left j d ≫ (Corner.shape j d).ι) ≫ expandMap v
      rw [hs, Corner.left_ι, hc]
    · change e ▷ (X ⊗ L) ≫ B ◁ Corner.right j d ≫ s =
        A ◁ (Corner.right j d ≫ (Corner.shape j d).ι) ≫ expandMap v
      rw [hs', Corner.right_ι, ha]
  obtain ⟨t, ht, ht'⟩ := h (Corner.shape j d).ι s (expandMap v) he
  refine ⟨collectMap t, expand_injective ?_, expand_injective ?_, expand_injective ?_⟩
  · rw [expand_middle, expand_collect, ← Corner.right_ι j d, whiskerLeft_comp,
      Category.assoc, ht, hs']
  · rw [expand_left, expand_collect, ht']
  · rw [expand_right, expand_collect, ← Corner.left_ι j d, whiskerLeft_comp,
      Category.assoc, ht, hs]

end Good

end TopologyByExample.CellLike
