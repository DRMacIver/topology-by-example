/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Obstruction

/-!
# A Tychonoff space whose off-diagonal square is Sokolov is cosmic

Tkachuk asked whether a Tychonoff space `X` must have a countable network when the
off-diagonal square `(X × X) \ Δ` is a Sokolov space. This file answers yes
(`TopologyByExample.OpenProblems.Solutions.TbeOp3516.proved`).

The argument has two applications of the Sokolov property to `Y = (X × X) \ Δ`, for `X` with
at least two points.

* With the closed sets `F n = {p | (p 0).1 = (p n).2}` one gets a continuous `f : Y → Y`
  whose image has a countable network and which maps pairs `u, v` with `u.1 = v.2` to pairs
  with the same property. Hence `f (x, y) = (g x, g y)` for an injective `g`, so `f` is
  injective (`injective_of_sokolov_offDiag`).
* A continuous injection of a regular `T₁` space into a regular space, with image having a
  countable network, yields a countable family of closed sets separating ordered pairs of
  points (`exists_separating_closed_of_injective`). Feeding such a family to the Sokolov
  property gives a map which fixes every point, so the space itself has a countable network
  (`hasCountableNetwork_of_sokolov_of_separating`).

Finally `X` is the image of `Y` under the first projection.

## References

* V. V. Tkachuk, *Sixteen years of `C_p`-theory*, Questions and Answers in General Topology
  35 (2017), Problem 28, p. 20 (statement read).

No published source recording the answer was found. The argument was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by Lean. The shortcut through the
injectivity of `f` (instead of a separate continuity argument for `g`) is the agents' own. Not
claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3516

universe u

variable {Y : Type u} [TopologicalSpace Y]

/-- A Sokolov space with a sequence of closed sets separating ordered pairs of points (for
`u ≠ v` some member contains `u` but not `v`) has a countable network. -/
theorem hasCountableNetwork_of_sokolov_of_separating (hS : IsSokolovSpace Y)
    (D : ℕ → Set Y) (hD : ∀ n, IsClosed (D n))
    (hsep : ∀ u v : Y, u ≠ v → ∃ n, u ∈ D n ∧ v ∉ D n) : HasCountableNetwork Y := by
  obtain ⟨h, -, hnet, hF⟩ := hS.2 (fun n => {p | p 0 ∈ D n})
    (fun n => (hD n).preimage (continuous_apply 0))
  have hid : ∀ y, h y = y := by
    intro y
    by_contra hne
    obtain ⟨n, hyn, hhn⟩ := hsep y (h y) (Ne.symm hne)
    exact hhn (hF n (fun _ => y) hyn)
  refine FreeBoolean.hasCountableNetwork_of_surjective hnet continuous_subtypeVal ?_
  intro y
  exact ⟨⟨y, y, hid y⟩, rfl⟩

/-- A continuous injection `f` of a `T₁` space into a regular space whose image has a countable
network gives a sequence of closed sets separating ordered pairs of points. -/
theorem exists_separating_closed_of_injective {W : Type*} [TopologicalSpace W] [RegularSpace W]
    [T1Space W] {f : Y → W} (hf : Continuous f) (hinj : Injective f)
    (hnet : HasCountableNetwork (range f)) :
    ∃ D : ℕ → Set Y, (∀ n, IsClosed (D n)) ∧ ∀ u v : Y, u ≠ v → ∃ n, u ∈ D n ∧ v ∉ D n := by
  obtain ⟨N, hN, hNnet⟩ := hnet
  obtain ⟨e, he⟩ := (hN.insert univ).exists_eq_range (insert_nonempty _ _)
  set f' : Y → range f := rangeFactorization f
  have hf' : Continuous f' := hf.subtype_mk _
  refine ⟨fun n => f' ⁻¹' closure (e n), fun n => isClosed_closure.preimage hf', ?_⟩
  intro u v huv
  have hne : f' v ≠ f' u := fun h => huv (hinj (congrArg Subtype.val h)).symm
  obtain ⟨C, hC, hCc, hCs⟩ := exists_mem_nhds_isClosed_subset
    (isOpen_compl_singleton.mem_nhds hne.symm)
  obtain ⟨M, hM, huM, hMC⟩ :=
    hNnet (interior C) isOpen_interior (f' u) (mem_interior_iff_mem_nhds.mpr hC)
  have hMe : M ∈ range e := he ▸ mem_insert_of_mem _ hM
  obtain ⟨n, rfl⟩ := hMe
  refine ⟨n, subset_closure huM, fun hv => ?_⟩
  have : f' v ∈ C := closure_minimal (hMC.trans interior_subset) hCc hv
  exact hCs this rfl

/-- The off-diagonal square of a space. -/
abbrev OffDiag (X : Type u) : Set (X × X) := {p : X × X | p.1 ≠ p.2}

/-- If the off-diagonal square `Y` of a Hausdorff space with at least two points is Sokolov,
some continuous injection `Y → Y` has image with a countable network. -/
theorem injective_of_sokolov_offDiag {X : Type u} [TopologicalSpace X] [T2Space X]
    [Nontrivial X] (hS : IsSokolovSpace (OffDiag X)) :
    ∃ f : OffDiag X → OffDiag X, Continuous f ∧ Injective f ∧ HasCountableNetwork (range f) := by
  obtain ⟨f, hfc, hnet, hF⟩ := hS.2
    (fun n => {p : Fin (n + 1) → OffDiag X | (p 0).val.1 = (p (Fin.last n)).val.2})
    (fun n => isClosed_eq (by fun_prop) (by fun_prop))
  have H : ∀ u v : OffDiag X, u.val.1 = v.val.2 → (f u).val.1 = (f v).val.2 := fun u v huv =>
    hF 1 ![u, v] huv
  choose o ho using fun x : X => exists_ne x
  let a : X → OffDiag X := fun x => ⟨(x, o x), (ho x).symm⟩
  let b : X → OffDiag X := fun x => ⟨(o x, x), ho x⟩
  let g : X → X := fun x => (f (a x)).val.1
  have hfst : ∀ u : OffDiag X, (f u).val.1 = g u.val.1 := fun u =>
    (H u (b u.val.1) rfl).trans (H (a u.val.1) (b u.val.1) rfl).symm
  have hsnd : ∀ v : OffDiag X, (f v).val.2 = g v.val.2 := fun v =>
    (H (a v.val.2) v rfl).symm.trans (hfst (a v.val.2))
  have hg : Injective g := by
    intro x y hxy
    by_contra hne
    let w : OffDiag X := ⟨(x, y), hne⟩
    exact (f w).property ((hfst w).trans (hxy.trans (hsnd w).symm))
  refine ⟨f, hfc, fun u v huv => ?_, hnet⟩
  refine Subtype.ext (Prod.ext (hg ?_) (hg ?_))
  · rw [← hfst, ← hfst, huv]
  · rw [← hsnd, ← hsnd, huv]

/-- A Tychonoff space whose off-diagonal square is a Sokolov space has a countable network. -/
theorem proved : TkachukOffDiagonalSokolovIsCosmic := by
  intro X _ _ hS
  rcases subsingleton_or_nontrivial X with hX | hX
  · refine ⟨{univ}, countable_singleton _, fun U _ x hx => ⟨univ, rfl, mem_univ x, ?_⟩⟩
    exact fun y _ => Subsingleton.elim x y ▸ hx
  obtain ⟨f, hfc, hinj, hnet⟩ := injective_of_sokolov_offDiag (X := X) hS
  obtain ⟨D, hD, hsep⟩ := exists_separating_closed_of_injective hfc hinj hnet
  have hY := hasCountableNetwork_of_sokolov_of_separating hS D hD hsep
  refine FreeBoolean.hasCountableNetwork_of_surjective hY
    (continuous_fst.comp continuous_subtypeVal) fun x => ?_
  obtain ⟨y, hy⟩ := exists_ne x
  exact ⟨⟨(x, y), hy.symm⟩, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3516
