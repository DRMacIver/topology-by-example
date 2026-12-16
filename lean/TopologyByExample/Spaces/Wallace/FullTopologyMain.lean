/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Nat.Nth
public import TopologyByExample.Spaces.SparseTwin011
public import TopologyByExample.Spaces.Wallace.ConcreteClosure
public import TopologyByExample.Spaces.Wallace.LocalFusion

/-!
# `TopologyByExample.Spaces.Wallace.FullTopologyMain`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.Wallace.NontrivialSequences
section _Consolidated_001

/-!
# Excluding nontrivial convergent sequences

The separating package constructed for the Wallace semigroup has a stronger consequence than
point separation.  Every injective sequence has a genuine subsequence which converges, along a
free ultrafilter, to a nonzero basis vector.  In a Hausdorff topological group this rules out
convergence of the original injective sequence: after translation by its alleged limit, the
same subsequence would converge to zero along the free ultrafilter.

This observation avoids any separate oscillating-marker construction.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/NontrivialSequences.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
proofs repaired for Mathlib API changes (`Set.Finite.sdiff`, `simp`
normal forms, `letI` replaced by `let`) and the projection `.1` written `.val`; no statement
changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

universe u

namespace TopologyByExample.Wallace

noncomputable section

/-- Every injective sequence has a strictly reindexed subsequence with a nonzero limit along a
free ultrafilter. -/
def HasNonzeroLimitProperty
    (G : Type u) [TopologicalSpace G] [Zero G] : Prop :=
  ∀ s : ℕ → G, Function.Injective s →
    ∃ (φ : ℕ → ℕ) (x : G) (p : Ultrafilter ℕ),
      StrictMono φ ∧ x ≠ 0 ∧ (p : Filter ℕ) ≤ cofinite ∧
        Tendsto (s ∘ φ) p (nhds x)

/-- A separation package has the nonzero ultrafilter-limit property: its prescribed limit is
the fresh basis vector attached to the code of the sequence. -/
theorem SeparationPackage.hasNonzeroLimitProperty
    {I : Type u} (C : SeparationPackage I) :
    @HasNonzeroLimitProperty (I →₀ ℤ) C.initialTopology _ := by
  intro s hs
  let encoded : InjectiveSequence' (I →₀ ℤ) := ⟨s, hs⟩
  let c : C.Code := C.codeEquiv.symm encoded
  have hcoded : (C.codeEquiv c).val = s := by
    exact congrArg Subtype.val (C.codeEquiv.apply_symm_apply encoded)
  refine ⟨C.subsequence c, Finsupp.single (C.codeIndex c) 1, C.ultrafilter c,
    C.subsequence_strictMono c, ?_, C.ultrafilter_free c, ?_⟩
  · exact Finsupp.single_ne_zero.mpr one_ne_zero
  · rw [← hcoded]
    exact C.prepared_tendsto_basis c

/-- In a Hausdorff topological group, the nonzero ultrafilter-limit property prevents every
injective sequence from converging. -/
theorem no_injective_sequence_converges_of_nonzeroLimitProperty
    {G : Type u} [TopologicalSpace G] [AddGroup G]
    [IsTopologicalAddGroup G] [T2Space G]
    (hlimits : HasNonzeroLimitProperty G) :
    ∀ s : ℕ → G, Function.Injective s →
      ¬ ∃ x : G, Tendsto s atTop (nhds x) := by
  intro s hs
  rintro ⟨x, hsx⟩
  let t : ℕ → G := fun n ↦ s n - x
  have htinj : Function.Injective t := by
    intro m n hmn
    have h := congrArg (fun z : G ↦ z + x) hmn
    apply hs
    simpa [t] using h
  obtain ⟨φ, y, p, hφ, hy, hfree, hpy⟩ := hlimits t htinj
  have ht0 : Tendsto t atTop (nhds 0) := by
    simpa [t] using hsx.sub
      (tendsto_const_nhds : Tendsto (fun _ : ℕ ↦ x) atTop (nhds x))
  have hsub0 : Tendsto (t ∘ φ) atTop (nhds 0) :=
    ht0.comp hφ.tendsto_atTop
  have hfree' : (p : Filter ℕ) ≤ atTop := by
    simpa only [Nat.cofinite_eq_atTop] using hfree
  have hp0 : Tendsto (t ∘ φ) p (nhds 0) := hsub0.mono_left hfree'
  exact hy (tendsto_nhds_unique hpy hp0)

/-- The nonzero limits supplied by a separation package rule out convergence of every injective
sequence in its initial topology. -/
theorem SeparationPackage.no_injective_sequence_converges
    {I : Type u} (C : SeparationPackage I) :
    ∀ s : ℕ → (I →₀ ℤ), Function.Injective s →
      ¬ ∃ x : I →₀ ℤ,
        Tendsto s atTop (@nhds (I →₀ ℤ) C.initialTopology x) := by
  let : TopologicalSpace (I →₀ ℤ) := C.initialTopology
  let : IsTopologicalAddGroup (I →₀ ℤ) := C.initial_isTopologicalAddGroup
  let : T2Space (I →₀ ℤ) := C.initial_t2Space
  exact no_injective_sequence_converges_of_nonzeroLimitProperty
    C.hasNonzeroLimitProperty

/-- Any sequence with infinite range has a strictly reindexed injective subsequence. -/
theorem exists_injective_subsequence_of_infinite_range
    {X : Type u} {s : ℕ → X} (hinf : (Set.range s).Infinite) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Function.Injective (s ∘ φ) := by
  let e : ℕ ↪ Set.range s := hinf.natEmbedding
  let pick : ℕ → ℕ := fun n ↦ Classical.choose (e n).property
  have hpick : ∀ n, s (pick n) = e n := fun n ↦ Classical.choose_spec (e n).property
  have hpickinj : Function.Injective pick := by
    intro m n hmn
    apply e.injective
    apply Subtype.val_injective
    rw [← hpick m, ← hpick n, hmn]
  have hrange : (Set.range pick).Infinite := Set.infinite_range_of_injective hpickinj
  let φ : ℕ → ℕ := Nat.nth (fun k ↦ k ∈ Set.range pick)
  have hφ : StrictMono φ := Nat.nth_strictMono hrange
  refine ⟨φ, hφ, ?_⟩
  intro m n hmn
  have hm : φ m ∈ Set.range pick := Nat.nth_mem_of_infinite hrange m
  have hn : φ n ∈ Set.range pick := Nat.nth_mem_of_infinite hrange n
  obtain ⟨i, hi⟩ := hm
  obtain ⟨j, hj⟩ := hn
  have heij : e i = e j := by
    apply Subtype.val_injective
    rw [← hpick i, ← hpick j, hi, hj]
    exact hmn
  have hij : i = j := e.injective heij
  apply hφ.injective
  rw [← hi, ← hj, hij]

/-- In a T1 space where no injective sequence converges, every convergent sequence is eventually
equal to its limit. -/
theorem eventually_eq_limit_of_no_injective_sequence_converges
    {X : Type u} [TopologicalSpace X] [T1Space X]
    (hno : ∀ s : ℕ → X, Function.Injective s →
      ¬ ∃ x : X, Tendsto s atTop (nhds x))
    {s : ℕ → X} {x : X} (hs : Tendsto s atTop (nhds x)) :
    ∀ᶠ n in atTop, s n = x := by
  by_cases hfinite : (Set.range s).Finite
  · let A : Set X := Set.range s \ {x}
    have hA : A.Finite := hfinite.sdiff
    have hAc : IsClosed A := hA.isClosed
    have hxA : x ∈ Aᶜ := by simp [A]
    have hnhds : Aᶜ ∈ nhds x := hAc.isOpen_compl.mem_nhds hxA
    filter_upwards [hs.eventually hnhds] with n hn
    have hrange : s n ∈ Set.range s := Set.mem_range_self n
    by_contra hne
    exact hn ⟨hrange, by simpa using hne⟩
  · have hinf : (Set.range s).Infinite := hfinite
    obtain ⟨φ, hφ, hinj⟩ := exists_injective_subsequence_of_infinite_range hinf
    exact ((hno (s ∘ φ) hinj) ⟨x, hs.comp hφ.tendsto_atTop⟩).elim

/-- Consequently every convergent sequence in the initial topology of a separation package is
eventually constant at its limit. -/
theorem SeparationPackage.every_convergent_sequence_eventually_constant
    {I : Type u} (C : SeparationPackage I)
    {s : ℕ → (I →₀ ℤ)} {x : I →₀ ℤ}
    (hs : Tendsto s atTop (@nhds (I →₀ ℤ) C.initialTopology x)) :
    ∀ᶠ n in atTop, s n = x := by
  let : TopologicalSpace (I →₀ ℤ) := C.initialTopology
  let : IsTopologicalAddGroup (I →₀ ℤ) := C.initial_isTopologicalAddGroup
  let : T2Space (I →₀ ℤ) := C.initial_t2Space
  exact eventually_eq_limit_of_no_injective_sequence_converges
    C.no_injective_sequence_converges hs

end

end TopologyByExample.Wallace

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.Wallace.LocalEnumeration
section _Consolidated_002

/-!
# Enumeration of a countable local free group

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/LocalEnumeration.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `have` for propositional instances in proofs; an import of
`Mathlib.Data.Finsupp.Encodable` added (upstream had it through `import Mathlib`); no statement
changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace
namespace ConcreteClosure

noncomputable section

open TriangularPreprocess

variable (N : ℕ → ℕ) (hN : ∀ l, 0 < N l) (M : ℕ → ℕ)

/-- The free Abelian group on a countable coordinate closure is countable. -/
theorem localFreeGroup_countable (x : ContinuumFreeGroup) :
    Countable (closure N hN M x →₀ ℤ) := by
  have : Countable (closure N hN M x) := (closure_countable N hN M x).to_subtype
  infer_instance

/-- A fixed surjective enumeration of every local free group. -/
def groupEnumeration (x : ContinuumFreeGroup) :
    ℕ → (closure N hN M x →₀ ℤ) := by
  letI : Countable (closure N hN M x) := (closure_countable N hN M x).to_subtype
  exact Classical.choose (exists_surjective_nat (closure N hN M x →₀ ℤ))

theorem groupEnumeration_surjective (x : ContinuumFreeGroup) :
    Function.Surjective (groupEnumeration N hN M x) := by
  have : Countable (closure N hN M x) := (closure_countable N hN M x).to_subtype
  exact Classical.choose_spec (exists_surjective_nat (closure N hN M x →₀ ℤ))

end

end ConcreteClosure
end TopologyByExample.Wallace

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.Wallace.FullTopology
section _Consolidated_003

/-!
# Full topological consequences of the character construction

This file isolates the exact output needed to obtain the group theorem, rather than only its
nonnegative-cone consequence.  A `FullCharacterPackage` codes every injective sequence, assigns
it a genuine subsequence and a free ultrafilter, and supplies a point-separating family of
circle-valued characters for which that subsequence has a prescribed nonzero limit.

The initial topology of such a package is Hausdorff, is a group topology, is countably compact,
and has no non-eventually-constant convergent sequences.  Its canonical induced uniformity is
totally bounded, which is the uniform formulation of precompactness used here.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FullTopology.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and Mathlib
and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`; proofs repaired
for Mathlib API changes (`isTopologicalAddGroup_induced`, `simp` normal forms, `letI` replaced by
`let`) and the projection `.1` written `.val` (also in the structure field `character_limit`, which
is the same term); no statement changed. For this repository's linters, docstrings were added to the
fields of `FullCharacterPackage` and to `SeparationPackage.initialUniformSpace`.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

universe u v

namespace TopologyByExample.Wallace

noncomputable section

/-! ## Countable compactness from the nonzero-limit property -/

/-- The nonzero ultrafilter-limit property gives an accumulation point for every infinite set. -/
theorem infiniteSet_accumulation_of_nonzero_ultrafilter_limits
    {X : Type u} [TopologicalSpace X] [Zero X]
    (hlimits : HasNonzeroLimitProperty X) :
    HasInfiniteSetAccumulationProperty X := by
  intro B hBinf
  let e : ℕ ↪ B := hBinf.natEmbedding
  let s : ℕ → X := fun n ↦ e n
  have sinj : Function.Injective s := Subtype.val_injective.comp e.injective
  obtain ⟨φ, x, p, hφ, _hx, hfree, htendsto⟩ := hlimits s sinj
  have uinj : Function.Injective (s ∘ φ) := sinj.comp hφ.injective
  have hacc : AccPt x (Filter.principal (Set.range (s ∘ φ))) :=
    accPt_range_of_free_ultrafilter_limit uinj hfree htendsto
  refine ⟨x, hacc.mono <| Filter.principal_mono.2 ?_⟩
  intro y hy
  obtain ⟨n, rfl⟩ := hy
  exact (e (φ n)).property

/-- In a `T₁` space, the package's ultrafilter limits imply countable compactness. -/
theorem countablyCompact_of_nonzero_ultrafilter_limits
    {X : Type u} [TopologicalSpace X] [Zero X] [T1Space X]
    (hlimits : HasNonzeroLimitProperty X) :
    CountablyCompactSpace X :=
  countablyCompact_of_infiniteSet_accumulation
    (infiniteSet_accumulation_of_nonzero_ultrafilter_limits hlimits)

/-! ## A group-independent character package -/

/-- The exact character data from which all conclusions of the group theorem follow.  This
interface applies without change to free Abelian groups and rational vector groups. -/
structure FullCharacterPackage (G : Type u) [AddCommGroup G] where
  /-- The type of codes. -/
  Code : Type v
  /-- The codes enumerate the injective sequences in `G`. -/
  codeEquiv : Code ≃ InjectiveSequence' G
  /-- The subsequence selected for each code. -/
  subsequence : Code → ℕ → ℕ
  subsequence_strictMono : ∀ c, StrictMono (subsequence c)
  /-- The ultrafilter attached to each code. -/
  ultrafilter : Code → Ultrafilter ℕ
  ultrafilter_free : ∀ c, (ultrafilter c : Filter ℕ) ≤ cofinite
  /-- The ultrafilter limit attached to each code. -/
  limitPoint : Code → G
  limitPoint_ne_zero : ∀ c, limitPoint c ≠ 0
  /-- The index type of the character family. -/
  CharacterIndex : Type v
  /-- The character family. -/
  character : CharacterIndex → G →+ UnitAddCircle
  character_detects : ∀ x : G, x ≠ 0 → ∃ j, character j x ≠ 0
  character_limit :
    ∀ (c : Code) (j : CharacterIndex),
      Tendsto
        (fun n ↦ character j ((codeEquiv c).val (subsequence c n)))
        (ultrafilter c)
        (𝓝 (character j (limitPoint c)))

namespace FullCharacterPackage

variable {G : Type u} [AddCommGroup G]

/-- Simultaneous evaluation by all characters in the package. -/
def evaluation (C : FullCharacterPackage G) :
    G →+ (C.CharacterIndex → UnitAddCircle) where
  toFun x j := C.character j x
  map_zero' := by ext j; simp
  map_add' x y := by ext j; simp

/-- The initial topology generated by the package's characters. -/
@[reducible] def initialTopology (C : FullCharacterPackage G) : TopologicalSpace G :=
  TopologicalSpace.induced C.evaluation inferInstance

/-- The uniformity pulled back from the compact power of the circle. -/
@[reducible] def initialUniformSpace (C : FullCharacterPackage G) : UniformSpace G :=
  UniformSpace.comap C.evaluation inferInstance

theorem initialUniformSpace_toTopology (C : FullCharacterPackage G) :
    C.initialUniformSpace.toTopologicalSpace = C.initialTopology := rfl

/-- The pulled-back uniformity is the canonical uniform group structure induced by the diagonal
homomorphism. -/
theorem initial_isUniformAddGroup (C : FullCharacterPackage G) :
    @IsUniformAddGroup G C.initialUniformSpace _ :=
  IsUniformAddGroup.comap C.evaluation

theorem evaluation_injective (C : FullCharacterPackage G) :
    Function.Injective C.evaluation := by
  intro x y hxy
  apply sub_eq_zero.mp
  by_contra hsub
  obtain ⟨j, hj⟩ := C.character_detects (x - y) hsub
  apply hj
  rw [map_sub]
  have hcoord : C.character j x = C.character j y := congrFun hxy j
  rw [hcoord, sub_self]

theorem initial_isTopologicalAddGroup (C : FullCharacterPackage G) :
    @IsTopologicalAddGroup G C.initialTopology _ :=
  isTopologicalAddGroup_induced C.evaluation

theorem initial_t2Space (C : FullCharacterPackage G) :
    @T2Space G C.initialTopology := by
  let : TopologicalSpace G := C.initialTopology
  exact C.evaluation_injective.isEmbedding_induced.t2Space

/-- The selected subsequence converges to its prescribed point in the initial topology. -/
theorem prepared_tendsto_limitPoint (C : FullCharacterPackage G) (c : C.Code) :
    Tendsto
      (fun n ↦ (C.codeEquiv c).val (C.subsequence c n))
      (C.ultrafilter c)
      (@nhds G C.initialTopology (C.limitPoint c)) := by
  let : TopologicalSpace G := C.initialTopology
  have hinducing : IsInducing C.evaluation := ⟨rfl⟩
  refine hinducing.tendsto_nhds_iff.mpr ?_
  refine tendsto_pi_nhds.2 fun j ↦ ?_
  simpa [evaluation, Function.comp_def] using C.character_limit c j

theorem hasNonzeroLimitProperty (C : FullCharacterPackage G) :
    @HasNonzeroLimitProperty G C.initialTopology _ := by
  intro s hs
  let encoded : InjectiveSequence' G := ⟨s, hs⟩
  let c : C.Code := C.codeEquiv.symm encoded
  have hcoded : (C.codeEquiv c).val = s :=
    congrArg Subtype.val (C.codeEquiv.apply_symm_apply encoded)
  refine ⟨C.subsequence c, C.limitPoint c, C.ultrafilter c,
    C.subsequence_strictMono c, C.limitPoint_ne_zero c,
    C.ultrafilter_free c, ?_⟩
  rw [← hcoded]
  exact C.prepared_tendsto_limitPoint c

theorem initial_countablyCompactSpace (C : FullCharacterPackage G) :
    @CountablyCompactSpace G C.initialTopology := by
  let : TopologicalSpace G := C.initialTopology
  let : T2Space G := C.initial_t2Space
  exact countablyCompact_of_nonzero_ultrafilter_limits
    C.hasNonzeroLimitProperty

theorem initial_noInjectiveConvergentSequences (C : FullCharacterPackage G) :
    ∀ s : ℕ → G, Function.Injective s →
      ¬ ∃ x : G, Tendsto s atTop (@nhds G C.initialTopology x) := by
  let : TopologicalSpace G := C.initialTopology
  let : IsTopologicalAddGroup G := C.initial_isTopologicalAddGroup
  let : T2Space G := C.initial_t2Space
  exact no_injective_sequence_converges_of_nonzeroLimitProperty
    C.hasNonzeroLimitProperty

theorem initial_onlyEventuallyConstantConvergentSequences
    (C : FullCharacterPackage G) :
    ∀ (s : ℕ → G) (x : G),
      Tendsto s atTop (@nhds G C.initialTopology x) →
        ∀ᶠ n in atTop, s n = x := by
  let : TopologicalSpace G := C.initialTopology
  let : T2Space G := C.initial_t2Space
  intro s x hs
  exact eventually_eq_limit_of_no_injective_sequence_converges
    C.initial_noInjectiveConvergentSequences hs

/-- The induced uniformity is totally bounded because the target is a compact power of the
circle. -/
theorem initial_totallyBounded (C : FullCharacterPackage G) :
    @TotallyBounded G C.initialUniformSpace Set.univ := by
  let : UniformSpace G := C.initialUniformSpace
  have hinducing : IsUniformInducing C.evaluation := ⟨rfl⟩
  have htarget : TotallyBounded
      (Set.univ : Set (C.CharacterIndex → UnitAddCircle)) :=
    isCompact_univ.totallyBounded
  simpa using totallyBounded_preimage hinducing htarget

end FullCharacterPackage

/-! ## The package already constructed for the free Abelian group -/

namespace SeparationPackage

variable {I : Type u}

/-- Regard the existing free-Abelian separation package as a full character package. -/
def toFullCharacterPackage (C : SeparationPackage I) :
    FullCharacterPackage (I →₀ ℤ) where
  Code := C.Code
  codeEquiv := C.codeEquiv
  subsequence := C.subsequence
  subsequence_strictMono := C.subsequence_strictMono
  ultrafilter := C.ultrafilter
  ultrafilter_free := C.ultrafilter_free
  limitPoint c := Finsupp.single (C.codeIndex c) 1
  limitPoint_ne_zero _ := Finsupp.single_ne_zero.mpr one_ne_zero
  CharacterIndex := {x : I →₀ ℤ // x ≠ 0}
  character := C.character
  character_detects x hx := ⟨⟨x, hx⟩, C.character_self_ne_zero ⟨x, hx⟩⟩
  character_limit := C.character_limit

theorem full_initialTopology_eq (C : SeparationPackage I) :
    C.toFullCharacterPackage.initialTopology = C.initialTopology := rfl

theorem initial_countablyCompactSpace (C : SeparationPackage I) :
    @CountablyCompactSpace (I →₀ ℤ) C.initialTopology := by
  rw [← C.full_initialTopology_eq]
  exact C.toFullCharacterPackage.initial_countablyCompactSpace

theorem initial_noInjectiveConvergentSequences (C : SeparationPackage I) :
    ∀ s : ℕ → (I →₀ ℤ), Function.Injective s →
      ¬ ∃ x : I →₀ ℤ,
        Tendsto s atTop (@nhds (I →₀ ℤ) C.initialTopology x) := by
  rw [← C.full_initialTopology_eq]
  exact C.toFullCharacterPackage.initial_noInjectiveConvergentSequences

theorem initial_onlyEventuallyConstantConvergentSequences
    (C : SeparationPackage I) :
    ∀ (s : ℕ → (I →₀ ℤ)) (x : I →₀ ℤ),
      Tendsto s atTop (@nhds (I →₀ ℤ) C.initialTopology x) →
        ∀ᶠ n in atTop, s n = x := by
  rw [← C.full_initialTopology_eq]
  exact C.toFullCharacterPackage.initial_onlyEventuallyConstantConvergentSequences

/-- The uniform structure induced by the characters of the package. -/
@[reducible] def initialUniformSpace (C : SeparationPackage I) :
    UniformSpace (I →₀ ℤ) :=
  C.toFullCharacterPackage.initialUniformSpace

theorem initialUniformSpace_toTopology (C : SeparationPackage I) :
    C.initialUniformSpace.toTopologicalSpace = C.initialTopology := by
  exact C.toFullCharacterPackage.initialUniformSpace_toTopology

theorem initial_isUniformAddGroup (C : SeparationPackage I) :
    @IsUniformAddGroup (I →₀ ℤ) C.initialUniformSpace _ :=
  C.toFullCharacterPackage.initial_isUniformAddGroup

theorem initial_totallyBounded (C : SeparationPackage I) :
    @TotallyBounded (I →₀ ℤ) C.initialUniformSpace Set.univ :=
  C.toFullCharacterPackage.initial_totallyBounded

end SeparationPackage

/-! ## Publication-level theorem interfaces -/

/-- The exact topological conclusion shared by the free-Abelian and rational-vector-group
results.  Total boundedness is stated for a compatible uniformity inducing the displayed
topology. -/
def HasMainGroupTopology (G : Type u) [AddCommGroup G] : Prop :=
  ∃ (topology : TopologicalSpace G) (uniformity : UniformSpace G),
    uniformity.toTopologicalSpace = topology ∧
    @IsUniformAddGroup G uniformity _ ∧
    @IsTopologicalAddGroup G topology _ ∧
    @T2Space G topology ∧
    @CountablyCompactSpace G topology ∧
    @TotallyBounded G uniformity Set.univ ∧
    (∀ (s : ℕ → G) (x : G),
      Tendsto s atTop (@nhds G topology x) → ∀ᶠ n in atTop, s n = x)

/-- A full character package proves the complete group-topology conclusion. -/
theorem FullCharacterPackage.hasMainGroupTopology
    {G : Type u} [AddCommGroup G] (C : FullCharacterPackage G) :
    HasMainGroupTopology G := by
  refine ⟨C.initialTopology, C.initialUniformSpace,
    C.initialUniformSpace_toTopology, C.initial_isUniformAddGroup,
    C.initial_isTopologicalAddGroup,
    C.initial_t2Space, C.initial_countablyCompactSpace,
    C.initial_totallyBounded,
    C.initial_onlyEventuallyConstantConvergentSequences⟩

/-- Exact statement of the free-Abelian group theorem for an arbitrary index type. -/
abbrev FreeAbelianGroupConclusion (I : Type u) : Prop :=
  HasMainGroupTopology (I →₀ ℤ)

/-- Exact statement of the rational-vector-group proposition for an arbitrary index type. -/
abbrev RationalVectorGroupConclusion (I : Type u) : Prop :=
  HasMainGroupTopology (I →₀ ℚ)

theorem SeparationPackage.freeAbelianGroupConclusion
    {I : Type u} (C : SeparationPackage I) :
    FreeAbelianGroupConclusion I :=
  C.toFullCharacterPackage.hasMainGroupTopology

/-- Once the construction is instantiated on the rational direct sum, the rational proposition
follows through exactly the same topology argument. -/
theorem FullCharacterPackage.rationalVectorGroupConclusion
    {I : Type u} (C : FullCharacterPackage (I →₀ ℚ)) :
    RationalVectorGroupConclusion I :=
  C.hasMainGroupTopology

end

end TopologyByExample.Wallace

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.Wallace.ConcreteFusionRun
section _Consolidated_004

/-!
# The unconditional concrete local fusion

For each nonzero vector this module instantiates the generic scheduling recursion with the
prepared local blocks.  It then converts the bounded deletion at every stage into a
block-density certificate for every relevant code.  No marker sequence is used.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/ConcreteFusionRun.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
since a `Set` is no longer coerced to a predicate, `Finsupp.subtypeDomain` is
applied to `(· ∈ localCarrier x)` in `distinguished`; numeric subtype projections replaced
by `.val`/`.property`; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.Wallace
namespace ConcreteFusionRun

noncomputable section

open TriangularPreprocess
open ConcreteData
open ConcreteClosure
open ConcreteLocalSetup
open FiniteCombinatorics
open LocalFusion

/-! ## Specialization of the numerical schedule -/

/-- The block sizes of the numerical fusion schedule. -/
abbrev blockSize : ℕ → ℕ := FusionSchedule.blockSize

theorem blockSize_pos (l : ℕ) : 0 < blockSize l :=
  FusionSchedule.blockSize_pos l

/-- The bounded-independence parameters of the numerical fusion schedule. -/
abbrev independenceBound : ℕ → ℕ := FusionSchedule.stageIndependenceBound

/-- The countable coordinate closure of `x` for the concrete schedule. -/
abbrev localCarrier (x : ContinuumFreeGroup) : Set ContinuumIndex :=
  closure blockSize blockSize_pos independenceBound x

/-- The free Abelian group on the local coordinate closure of `x`. -/
abbrev LocalGroup (x : ContinuumFreeGroup) := localCarrier x →₀ ℤ

/-- The fresh finite set presented at each stage of the local fusion around `x`. -/
abbrev fresh (x : ContinuumFreeGroup) : ℕ → Finset (LocalGroup x) :=
  localActiveBlock blockSize blockSize_pos independenceBound x

/-- The fixed surjective enumeration of the local group of `x`. -/
abbrev enumeration (x : ContinuumFreeGroup) : ℕ → LocalGroup x :=
  groupEnumeration blockSize blockSize_pos independenceBound x

/-- The restriction of `x` to its local coordinate closure. -/
def distinguished (x : ContinuumFreeGroup) : LocalGroup x := by
  classical
  exact Finsupp.subtypeDomain (· ∈ localCarrier x) x

theorem distinguished_ne_zero {x : ContinuumFreeGroup} (hx : x ≠ 0) :
    distinguished x ≠ 0 := by
  classical
  intro hzero
  apply hx
  exact (Finsupp.subtypeDomain_eq_zero_iff
    (support_subset_closure blockSize blockSize_pos independenceBound x)).mp hzero

/-! ## The scheduled run -/

/-- The generic recursion, instantiated with the concrete local blocks. -/
def scheduledCertificate (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    ScheduledRunCertificate (fresh x.val) (distinguished x.val) :=
  Classical.choice <| exists_scheduledRunCertificate
    (fresh x.val) (enumeration x.val) (distinguished x.val)
    (distinguished_ne_zero x.property)
    (localActiveBlock_card_le blockSize blockSize_pos independenceBound x.val)
    (localActiveBlock_boundedIndependent blockSize blockSize_pos independenceBound x.val)
    (groupEnumeration_surjective blockSize blockSize_pos independenceBound x.val)

/-- The certified fusion run for a nonzero vector. -/
abbrev run (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    FusionRun (LocalGroup x.val) :=
  (scheduledCertificate x).run

/-! ## Deleted positions and their density estimate -/

/-- Positions discarded from the block of a relevant code.  Away from that code's refined
label this definition is harmless; only labelled stages enter its density certificate. -/
def deletedPositions (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : RelevantCode blockSize blockSize_pos independenceBound x.val) (l : ℕ) :
    Finset ℕ :=
  (blockPositions blockSize blockSize_pos l).filter fun n ↦
    localDifference blockSize blockSize_pos independenceBound x.val a n ∉
      (run x).retained l

theorem deletedPositions_subset_block (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : RelevantCode blockSize blockSize_pos independenceBound x.val) (l : ℕ) :
    deletedPositions x a l ⊆ blockPositions blockSize blockSize_pos l := by
  intro n hn
  exact (Finset.mem_filter.mp hn).1

private theorem image_deletedPositions (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : RelevantCode blockSize blockSize_pos independenceBound x.val) (l : ℕ) :
    (deletedPositions x a l).image
        (localDifference blockSize blockSize_pos independenceBound x.val a) =
      localDifferenceBlock blockSize blockSize_pos independenceBound x.val a l \
        (run x).retained l := by
  classical
  ext g
  constructor
  · intro hg
    obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hg
    have hn' := Finset.mem_filter.mp hn
    exact Finset.mem_sdiff.mpr
      ⟨Finset.mem_image_of_mem _ hn'.1, hn'.2⟩
  · intro hg
    have hg' := Finset.mem_sdiff.mp hg
    obtain ⟨n, hn, hng⟩ := Finset.mem_image.mp hg'.1
    subst g
    exact Finset.mem_image.mpr
      ⟨n, Finset.mem_filter.mpr ⟨hn, hg'.2⟩, rfl⟩

theorem deletedPositions_card_le (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : RelevantCode blockSize blockSize_pos independenceBound x.val)
    (l : ℕ)
    (hl : l ∈ refinedLabel blockSize blockSize_pos independenceBound x.val a) :
    (deletedPositions x a l).card ≤ FusionSchedule.protectedBound l := by
  classical
  let f := localDifference blockSize blockSize_pos independenceBound x.val a
  have hinj : Function.Injective f :=
    localDifference_injective blockSize blockSize_pos independenceBound x.val a
  calc
    (deletedPositions x a l).card =
        ((deletedPositions x a l).image f).card := by
          exact (Finset.card_image_of_injective _ hinj).symm
    _ = (localDifferenceBlock blockSize blockSize_pos independenceBound x.val a l \
          (run x).retained l).card := by
          rw [image_deletedPositions]
    _ = (fresh x.val l \ (run x).retained l).card := by
          change (localDifferenceBlock blockSize blockSize_pos independenceBound x.val a l \
              (run x).retained l).card =
            (localActiveBlock blockSize blockSize_pos independenceBound x.val l \
              (run x).retained l).card
          rw [localActiveBlock_eq_of_mem blockSize blockSize_pos independenceBound x.val l a hl]
    _ ≤ ((run x).guardSet l).card :=
      (scheduledCertificate x).deleted_card_le l
    _ ≤ FusionSchedule.protectedBound l :=
      (scheduledCertificate x).guard_card_le l

theorem retainedPositions_mem_ultrafilter
    (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : RelevantCode blockSize blockSize_pos independenceBound x.val) :
    (BlockSystem.ofBlockPositions blockSize blockSize_pos).retainedBlocks
        (refinedLabel blockSize blockSize_pos independenceBound x.val a)
        (deletedPositions x a) ∈
      ultrafilter blockSize blockSize_pos a.val := by
  apply ultrafilter_le_density blockSize blockSize_pos a.val
  apply BlockSystem.retainedBlocks_mem_densityFilter_ofBlockPositions
      blockSize blockSize_pos (deletedPositions x a)
      FusionSchedule.protectedBound
  · exact label_diff_refinedLabel_finite
      blockSize blockSize_pos independenceBound x.val a
  · exact deletedPositions_subset_block x a
  · exact deletedPositions_card_le x a
  · exact FusionSchedule.tendsto_protectedBound_div_blockSize

/-! ## Concrete block certificates and the local output -/

/-- The concrete retained-block certificate for one relevant code. -/
def codeBlocks (x : {x : ContinuumFreeGroup // x ≠ 0})
    (a : RelevantCode blockSize blockSize_pos independenceBound x.val) :
    ConcreteCodeBlocks blockSize blockSize_pos independenceBound x.val (run x) a where
  blocks := {
    p := ultrafilter blockSize blockSize_pos a.val
    block := blockPositions blockSize blockSize_pos
    labels := refinedLabel blockSize blockSize_pos independenceBound x.val a
    deletions := deletedPositions x a
    difference := localDifference blockSize blockSize_pos independenceBound x.val a
    retained_mem := by
      simpa only [BlockSystem.retainedBlocks,
        BlockSystem.ofBlockPositions_block] using
        retainedPositions_mem_ultrafilter x a
    retained_in_stage := by
      intro l n hl hn
      have hnparts := Finset.mem_sdiff.mp hn
      by_contra hnot
      exact hnparts.2 (Finset.mem_filter.mpr ⟨hnparts.1, hnot⟩)
  }
  p_eq := rfl
  block_eq := fun _ ↦ rfl
  difference_eq := fun _ ↦ rfl

/-- A complete local fusion certificate for a fixed nonzero vector. -/
def localRunCertificate (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    LocalRunCertificate blockSize blockSize_pos independenceBound x where
  run := run x
  self_ne_zero := by
    apply (run x).limitCharacter_ne_zero_of_initial_half
    · exact (scheduledCertificate x).initial_half
    · exact (scheduledCertificate x).distinguished_protected
  codeBlocks := codeBlocks x

theorem exists_localRunCertificate
    (x : {x : ContinuumFreeGroup // x ≠ 0}) :
    Nonempty (LocalRunCertificate blockSize blockSize_pos independenceBound x) :=
  ⟨localRunCertificate x⟩

/-- The local character required by the transfinite extension exists for every nonzero vector. -/
theorem hasLocalSeparatingCharacters :
    GlobalAssembly.HasLocalSeparatingCharacters
      blockSize blockSize_pos independenceBound :=
  hasLocalSeparatingCharacters_of_certificates
    blockSize blockSize_pos independenceBound exists_localRunCertificate

end

end ConcreteFusionRun
end TopologyByExample.Wallace

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.Wallace.FullTopologyMain
section _Consolidated_005

/-!
# The full free-Abelian group theorem

This module applies the unconditional fusion construction to the generic topological results in
`Wallace.FullTopology`.  The resulting theorem has no hypotheses.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/FullTopologyMain.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
no further changes were needed; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Wallace

noncomputable section

open TriangularPreprocess
open Filter Topology

/-- The fully constructed character package on the canonical free Abelian group of rank
continuum. -/
def continuumFullSeparationPackage : SeparationPackage ContinuumIndex :=
  GlobalAssembly.separationPackage
    ConcreteFusionRun.blockSize ConcreteFusionRun.blockSize_pos
    ConcreteFusionRun.independenceBound
    ConcreteFusionRun.hasLocalSeparatingCharacters

/-- **Free-Abelian specialization of the main theorem.**  The free Abelian group of rank
continuum admits a Hausdorff
precompact countably compact group topology in which every convergent sequence is eventually
constant.  Precompactness is certified by a compatible totally bounded uniform group
structure. -/
theorem continuumFreeAbelianGroup_mainTheorem :
    FreeAbelianGroupConclusion ContinuumIndex :=
  continuumFullSeparationPackage.freeAbelianGroupConclusion

/-- The witness-level form of the free-Abelian specialization, kept as a convenient public API. -/
theorem continuumFreeAbelianGroup_mainTheorem_explicit :
    ∃ (topology : TopologicalSpace ContinuumFreeGroup)
      (uniformity : UniformSpace ContinuumFreeGroup),
      uniformity.toTopologicalSpace = topology ∧
      @IsUniformAddGroup ContinuumFreeGroup uniformity _ ∧
      @IsTopologicalAddGroup ContinuumFreeGroup topology _ ∧
      @T2Space ContinuumFreeGroup topology ∧
      @CountablyCompactSpace ContinuumFreeGroup topology ∧
      @TotallyBounded ContinuumFreeGroup uniformity Set.univ ∧
      (∀ (s : ℕ → ContinuumFreeGroup) (x : ContinuumFreeGroup),
        Tendsto s Filter.atTop (@nhds ContinuumFreeGroup topology x) →
          ∀ᶠ n in Filter.atTop, s n = x) :=
  continuumFreeAbelianGroup_mainTheorem

end

end TopologyByExample.Wallace

end
end _Consolidated_005
