/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Solutions.Wallace.FullTopologyMain

/-!
# Transporting a group topology between free abelian groups of the same rank

A free abelian group `G` on a family `ι : ℝ → G` (in the sense of the universal property) is
isomorphic to `Multiplicative (J →₀ ℤ)` whenever `J` has the cardinality of `ℝ`. Pulling back a
Hausdorff countably compact group topology along such an isomorphism gives one on `G`. This
reduces the two catalogue statements on countably compact free abelian groups in ZFC
(Tkachenko's question in Comfort's chapter of *Open Problems in Topology*, Question 3C.1, and
Tomita's question in Pearl's list, S22) to a single topology on `J →₀ ℤ`. That topology is the
one Fraga and Rodrigues construct in ZFC on `ContinuumIndex →₀ ℤ` (arXiv:2608.17317, preprint),
`ContinuumIndex` being the initial ordinal of `𝔠` viewed as a well-ordered type.

## Main results

* `tkachenko_of_topology`: a Hausdorff countably compact group topology on `J →₀ ℤ`, with
  `#J = #ℝ`, gives `TkachenkoFreeAbelianContinuumCountablyCompactZfc`.
* `pearlS22_of_topology`: the same data on any nonempty `J` gives
  `PearlS22FreeAbelianGroupCountablyCompactZfc`.
* `continuumFreeGroup_topology`: the Fraga–Rodrigues topology is a Hausdorff countably compact
  group topology on `ContinuumIndex →₀ ℤ`; `mk_continuumIndex_eq_mk_real`: `#ContinuumIndex = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function Topology Cardinal

namespace TopologyByExample.Wallace

variable {J : Type}

/-- The canonical generator `ofAdd (single j 1)` of `Multiplicative (J →₀ ℤ)`. -/
noncomputable def freeGen (j : J) : Multiplicative (J →₀ ℤ) :=
  Multiplicative.ofAdd (Finsupp.single j 1)

/-- The homomorphism out of `Multiplicative (J →₀ ℤ)` sending each generator `freeGen j` to
`f j`. -/
noncomputable def freeLift {G : Type} [CommGroup G] (f : J → G) :
    Multiplicative (J →₀ ℤ) →* G :=
  AddMonoidHom.toMultiplicativeLeft
    (Finsupp.liftAddHom fun j => zmultiplesHom (Additive G) (Additive.ofMul (f j)))

@[simp]
theorem freeLift_freeGen {G : Type} [CommGroup G] (f : J → G) (j : J) :
    freeLift f (freeGen j) = f j := by
  simp [freeLift, freeGen, AddMonoidHom.toMultiplicativeLeft]

/-- Two homomorphisms out of `Multiplicative (J →₀ ℤ)` agreeing on the generators agree. -/
theorem freeHom_ext {H : Type} [Group H] {φ ψ : Multiplicative (J →₀ ℤ) →* H}
    (h : ∀ j, φ (freeGen j) = ψ (freeGen j)) : φ = ψ := by
  refine MonoidHom.ext fun x => ?_
  obtain ⟨x, rfl⟩ := Multiplicative.ofAdd.surjective x
  induction x using Finsupp.induction_linear with
  | zero => simp only [ofAdd_zero, map_one]
  | add a b ha hb => simp only [ofAdd_add, map_mul, ha, hb]
  | single j n =>
    have hs : Multiplicative.ofAdd (Finsupp.single j n) = freeGen j ^ n := by
      rw [freeGen, ← ofAdd_zsmul, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [hs, map_zpow, map_zpow, h]

/-- A group free on `ι : I → G` is isomorphic to `Multiplicative (J →₀ ℤ)` when `I ≃ J`. -/
noncomputable def freeMulEquiv {I G : Type} [CommGroup G] (ι : I → G)
    (hfree : ∀ (H : Type) [CommGroup H] (f : I → H), ∃! φ : G →* H, ∀ i, φ (ι i) = f i)
    (e : I ≃ J) : G ≃* Multiplicative (J →₀ ℤ) :=
  let φ : G →* Multiplicative (J →₀ ℤ) :=
    Classical.choose (hfree (Multiplicative (J →₀ ℤ)) fun i => freeGen (e i))
  have hφ : ∀ i, φ (ι i) = freeGen (e i) :=
    (Classical.choose_spec (hfree (Multiplicative (J →₀ ℤ)) fun i => freeGen (e i))).1
  let ψ : Multiplicative (J →₀ ℤ) →* G := freeLift fun j => ι (e.symm j)
  MonoidHom.toMulEquiv φ ψ
    (by
      obtain ⟨_, _, huniq⟩ := hfree G ι
      exact (huniq (ψ.comp φ) fun i => by simp [ψ, hφ]).trans
        (huniq (MonoidHom.id G) fun _ => rfl).symm)
    (freeHom_ext fun j => by simp [ψ, hφ])

/-- Pulling back a Hausdorff countably compact group topology on `Multiplicative (J →₀ ℤ)` along
a group isomorphism `f : G ≃* Multiplicative (J →₀ ℤ)`. -/
theorem exists_topology_of_mulEquiv {G : Type} [CommGroup G]
    (t : TopologicalSpace (J →₀ ℤ)) (htg : @IsTopologicalAddGroup (J →₀ ℤ) t _)
    (ht2 : @T2Space (J →₀ ℤ) t) (hcc : @CountablyCompactSpace (J →₀ ℤ) t)
    (f : G ≃* Multiplicative (J →₀ ℤ)) :
    ∃ tG : TopologicalSpace G,
      @IsTopologicalGroup G tG _ ∧ @T2Space G tG ∧ @CountablyCompactSpace G tG := by
  let _ : TopologicalSpace (J →₀ ℤ) := t
  let tG : TopologicalSpace G := TopologicalSpace.induced f inferInstance
  have hind : IsInducing f := ⟨rfl⟩
  have _ : T2Space (Multiplicative (J →₀ ℤ)) := ht2
  have hcont_symm : Continuous f.symm := by
    rw [hind.continuous_iff]
    simpa using continuous_id
  refine ⟨tG, isTopologicalGroup_induced (f : G →* Multiplicative (J →₀ ℤ)),
    (IsEmbedding.mk hind f.injective).t2Space, ?_⟩
  refine ⟨?_⟩
  have hH : IsCountablyCompact (Set.univ : Set (Multiplicative (J →₀ ℤ))) :=
    isCountablyCompact_univ_iff.mpr (inferInstanceAs (CountablyCompactSpace (J →₀ ℤ)))
  simpa using hH.image hcont_symm

/-- A Hausdorff countably compact group topology on `J →₀ ℤ` with `#J = #ℝ` answers
Tkachenko's question (Comfort, Question 3C.1) as formalized in the catalogue. -/
theorem tkachenko_of_topology (hJ : #J = #ℝ)
    (t : TopologicalSpace (J →₀ ℤ)) (htg : @IsTopologicalAddGroup (J →₀ ℤ) t _)
    (ht2 : @T2Space (J →₀ ℤ) t) (hcc : @CountablyCompactSpace (J →₀ ℤ) t) :
    OpenProblems.Opit1GeneralContinuaAlgCp.TkachenkoFreeAbelianContinuumCountablyCompactZfc := by
  intro G _ ι hfree
  have e : ℝ ≃ J := (Cardinal.eq.mp hJ.symm).some
  exact exists_topology_of_mulEquiv t htg ht2 hcc (freeMulEquiv ι hfree e)

/-- A Hausdorff countably compact group topology on `J →₀ ℤ`, `J` nonempty, answers Tomita's
question (Pearl, S22) as formalized in the catalogue. -/
theorem pearlS22_of_topology [Nonempty J]
    (t : TopologicalSpace (J →₀ ℤ)) (htg : @IsTopologicalAddGroup (J →₀ ℤ) t _)
    (ht2 : @T2Space (J →₀ ℤ) t) (hcc : @CountablyCompactSpace (J →₀ ℤ) t) :
    OpenProblems.PearlTopologyProceedings1.PearlS22FreeAbelianGroupCountablyCompactZfc := by
  let _ : TopologicalSpace (J →₀ ℤ) := t
  refine ⟨J, Multiplicative (J →₀ ℤ), inferInstance, inferInstance, freeGen, inferInstance,
    ?_, inferInstance, inferInstanceAs (T2Space (J →₀ ℤ)),
    inferInstanceAs (CountablyCompactSpace (J →₀ ℤ))⟩
  intro H _ f
  refine ⟨freeLift f, freeLift_freeGen f, fun φ hφ => freeHom_ext fun j => ?_⟩
  rw [hφ, freeLift_freeGen]

section Continuum

open TriangularPreprocess

/-- A Hausdorff countably compact group topology on `ContinuumIndex →₀ ℤ` exists
(Fraga–Rodrigues). -/
theorem continuumFreeGroup_topology :
    ∃ t : TopologicalSpace (ContinuumIndex →₀ ℤ),
      @IsTopologicalAddGroup (ContinuumIndex →₀ ℤ) t _ ∧ @T2Space (ContinuumIndex →₀ ℤ) t ∧
        @CountablyCompactSpace (ContinuumIndex →₀ ℤ) t :=
  ⟨continuumFullSeparationPackage.initialTopology,
    continuumFullSeparationPackage.initial_isTopologicalAddGroup,
    continuumFullSeparationPackage.initial_t2Space,
    continuumFullSeparationPackage.initial_countablyCompactSpace⟩

/-- The index type `ContinuumIndex` has the cardinality of `ℝ`. -/
theorem mk_continuumIndex_eq_mk_real : #ContinuumIndex = #ℝ := by
  rw [mk_continuumIndex, Cardinal.mk_real]

instance : Nonempty ContinuumIndex :=
  haveI := continuumIndex_infinite
  inferInstance

end Continuum

end TopologyByExample.Wallace
