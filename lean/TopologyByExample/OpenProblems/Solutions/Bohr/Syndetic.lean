/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# From a finite colouring of the integers to a syndetic set

This is the reduction in Corollary 2 of *A Bohr recurrent set of integers with
a finitely colorable distance graph*, Hexagon 2612.01885v1 (Ryan Alweiss,
submitting contributor). We give a direct proof by induction on the palette.
If a colour class is not syndetic, translate the colouring to avoid this colour
on any prescribed finite window. An ultrafilter limit of such translates drops
the colour and preserves every forbidden distance. Eventually a colour class
must be syndetic.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr

open Opit2Ch38To55 Filter

private theorem reduce_palette {C : Type} [Finite C] (P : Finset C) (c : ℤ → C)
    (hc : ∀ x, c x ∈ P)
    (h : ∀ U ∈ @nhds ℤ (addBohrTopology ℤ) 0, ∃ s ∈ U, ∀ x, c (x + s) ≠ c x) :
    ¬ PestovSyndeticDifferenceSetBohrNeighborhood := by
  classical
  induction P using Finset.strongInductionOn generalizing c with
  | _ P ih =>
    intro hall
    let A := {x : ℤ | c x = c 0}
    have hn : ¬ ∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, n - f ∈ A := by
      intro ha
      obtain ⟨_, ⟨a,ha',b,hb,rfl⟩, hs⟩ := h _ (hall A ha)
      apply hs b
      rw [add_comm, sub_add_cancel]
      exact (show c a = c 0 from ha').trans (show c b = c 0 from hb).symm
    push Not at hn
    choose t ht using hn
    let p : Ultrafilter (Finset ℤ) := Ultrafilter.of atTop
    have he (x : ℤ) : ∃ i, ∀ᶠ F in p, c (t F + x) = i :=
      Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ ↦ ⟨_, rfl⟩)
    choose d hd using he
    apply ih (P.erase (c 0)) (Finset.erase_ssubset (hc 0)) d _ _ hall
    · intro x
      have hx : ∀ᶠ F : Finset ℤ in p, -x ∈ F :=
        (eventually_ge_atTop ({-x} : Finset ℤ)).filter_mono (Ultrafilter.of_le atTop)
          |>.mono fun _ hF ↦ hF (Finset.mem_singleton_self _)
      obtain ⟨F,hF,hx'⟩ := ((hd x).and hx).exists
      rw [← hF, Finset.mem_erase]
      refine ⟨?_, hc _⟩
      simpa [A] using ht F (-x) hx'
    · intro U hu
      obtain ⟨s,hs,hs'⟩ := h U hu
      refine ⟨s,hs,fun x hx ↦ ?_⟩
      obtain ⟨F,hF,hx'⟩ := ((hd (x+s)).and (hd x)).exists
      apply hs' (t F + x)
      rw [add_assoc, hF, hx, hx']

/-- The finite-colouring criterion for disproving the syndetic difference-set assertion. -/
public theorem not_syndetic_of_coloring {C : Type} [Finite C] (c : ℤ → C)
    (h : ∀ U ∈ @nhds ℤ (addBohrTopology ℤ) 0, ∃ s ∈ U, ∀ x, c (x + s) ≠ c x) :
    ¬ PestovSyndeticDifferenceSetBohrNeighborhood := by
  let _ := Fintype.ofFinite C
  exact reduce_palette Finset.univ c (fun x ↦ Finset.mem_univ _) h

end TopologyByExample.OpenProblems.Solutions.Bohr
