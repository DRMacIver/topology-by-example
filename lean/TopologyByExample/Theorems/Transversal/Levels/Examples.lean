/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Levels.Profiles
public import TopologyByExample.Theorems.TinyBundle051
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Separation of the two transversal dichotomies

Use the characteristic function of the range as an injective Cantor
label for each increasing function. In both examples α₃ holds and α₂
fails. The countable space has just one nonisolated point, and the
compact space has just one point in its second derivative.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha.TransversalLevels

open CardinalCharacteristics PsiPartitions Orthogonal ScaleSets

variable {S : Set (ℕ → ℕ)} (hm : ∀ f ∈ S, StrictMono f)
    (hu : ∀ g : ℕ → ℕ, ∃ f ∈ S, ¬ (∀ᶠ n in atTop, f n ≤ g n))
    (hd : ∀ M : ℕ → Set ℕ, (∀ n, (M n).Infinite) →
      ∃ m : ℕ → ℕ, (∀ n, m n ∈ M n) ∧ ∀ f ∈ S, ∀ᶠ n in atTop, m n ≠ f n)

/-- The characteristic function of the range labels each function uniquely. -/
def labels (hm : ∀ f ∈ S, StrictMono f) : S ↪ (univ : Set Bits) where
  toFun i := ⟨rangeCode i.val, mem_univ _⟩
  inj' i j h := Subtype.ext (rangeCode_injective_on_strictMono (hm _ i.property)
    (hm _ j.property) (congrArg Subtype.val h))

include hu in
/-- The evaluation family inherits unboundedness. -/
theorem unbounded : IsUnbounded (range (Subtype.val : S → ℕ → ℕ)) := by
  rintro ⟨g, hg⟩
  obtain ⟨f, hf, h⟩ := hu g
  exact h (hg f (mem_range_self (⟨f, hf⟩ : S)))

include hd in
/-- The evaluation family inherits eventually different selections. -/
theorem selections : DifferentSelections (Subtype.val : S → ℕ → ℕ) := by
  intro M hi
  obtain ⟨m, h, he⟩ := hd M hi
  exact ⟨m, h, fun i ↦ he _ i.property⟩

/-- A single nonisolated point leaves the second derivative empty. -/
private theorem second_empty {X : Type*} [TopologicalSpace X] [AlmostDiscreteSpace X] :
    cbDerivedSetIter 2 (univ : Set X) = ∅ := by
  obtain ⟨p, -, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  have hd : cbDerivedSet (univ : Set X) ⊆ {p} := by
    intro x hx
    by_contra hn
    obtain ⟨_, he, hm⟩ := mem_closure_iff.mp hx.2 _ (hp x hn) rfl
    exact hm.2 he
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  have he : x = p := hd hx.1
  have hh : cbDerivedSet (univ : Set X) \ {x} = ∅ := sdiff_eq_empty.mpr (he.symm ▸ hd)
  have hm : x ∈ closure (cbDerivedSet (univ : Set X) \ {x}) := hx.2
  rw [hh, closure_empty] at hm
  exact hm

include hm hu hd

/-- Separation on a countably infinite Hausdorff space with a single
nonisolated point. The full dichotomy and α₂ fail at that same point. -/
theorem exists_countable :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Infinite X ∧ T2Space X ∧
      AlmostDiscreteSpace X ∧ FiniteCantorBendixsonRankSpace X ∧
      StronglyFrechetUrysohn X ∧ FanTightness .one X ∧ Space .three X ∧ ¬Space .two X ∧
      PartialTransversalDichotomy X ∧ ¬FullTransversalDichotomy X ∧
      ∃ x : X, ¬FullAt x ∧ ¬Selects .two x ∧ ∀ y ≠ x, IsOpen ({y} : Set X) := by
  let e := labels hm
  let f := (Subtype.val : S → ℕ → ℕ)
  let t := topology (range (paths e f).trace)
  let _ := t
  obtain ⟨hT, ha, hs, h₃⟩ := countable_profile e f
  obtain ⟨hx, hn⟩ := countable_obstructions e (fun i ↦ hm _ i.property)
    (unbounded hu) (selections hd)
  have := hs.frechet
  exact ⟨ℕ, t, inferInstance, inferInstance, hT, ha, ⟨2, second_empty⟩, hs,
    FanTightness.of_frechet_alphaFour (three_four h₃), h₃, fun h ↦ hn (h.out 0),
    partial_of_three h₃, fun h ↦ hx (h.out 0), 0, hx, hn, fun y hy h ↦ (hy (Eq.symm h)).elim⟩

omit hm hu hd in
/-- The compact example has exactly three nonempty Cantor–Bendixson
layers and witnesses both failures at the unique point of the last layer. -/
def CompactWitness (κ : Cardinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧ HereditarilyRealcompactSpace X ∧
  #X = κ ∧ #(cbDerivedSet (univ : Set X)) = κ ∧ cbDerivedSetIter 3 (univ : Set X) = ∅ ∧
  StronglyFrechetUrysohn X ∧ FanTightness .one X ∧ Space .three X ∧ ¬Space .two X ∧
  PartialTransversalDichotomy X ∧ ¬FullTransversalDichotomy X ∧
  ∃ x : X, cbDerivedSetIter 2 (univ : Set X) = {x} ∧ ¬FullAt x ∧ ¬Selects .two x

/-- Any choice of distinct Cantor labels gives the compact example. -/
theorem compact_of_labels {T : Set Bits} (e : S ↪ T) :
    CompactWitness #S (paths e Subtype.val).compactum := by
  obtain ⟨hc, ht, hs, hr, he, hf, h₃⟩ := compact_profile e Subtype.val
  obtain ⟨hx, hn⟩ := compact_obstructions e (fun i ↦ hm _ i.property)
    (unbounded hu) (selections hd)
  obtain ⟨hX, hD, h₂⟩ := compact_size e (unbounded hu)
  have := hf.frechet
  exact ⟨hc, ht, hs, hr, hX, hD, he, hf, FanTightness.of_frechet_alphaFour (three_four h₃),
    h₃, fun h ↦ hn (h.out ∞), partial_of_three h₃, fun h ↦ hx (h.out ∞), ∞, h₂, hx, hn⟩

/-- The size of the separable compact example is that of the given family. -/
theorem exists_compact :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactWitness #S X :=
  ⟨_, _, compact_of_labels hm hu hd (labels hm)⟩

end TopologyByExample.Alpha.TransversalLevels
