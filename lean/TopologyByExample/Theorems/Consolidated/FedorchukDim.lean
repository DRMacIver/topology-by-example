/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.ContinuousOn

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.FedorchukDim`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: FedorchukDim/Relational.lean
section _Consolidated_001

/-!
# Finite and ordinal-indexed relational dimension predicates

Fedorchuk's dimension functions (`L-Ind`, `tr-L-Ind`, `trInd`, ...) are recorded in
`TopologyByExample.OpenProblems.QagtPartQ1` in a relational form: a relation `R` between levels
and subsets of `X`, with `R` at the top level holding for the whole space, `R` at level `0` only
for the empty set, and a *step* condition passing from a level to lower levels.

This file abstracts the step condition as a predicate `Step : Set X → (Set X → Prop) → Prop`
and introduces the finite form `FinRel Step n` (levels in `ℕ`, top level `n + 1`) and the
ordinal form `OrdRel Step α` (levels in `Ordinal`, top level `1 + α`, passing to some strictly
lower level). The main result `finRel_iff_ordRel` says that, for a step condition which is
monotone in its second argument and which holds for the empty set whenever the target relation
holds of the empty set, the finite form at `n` agrees with the ordinal form at `n`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.FedorchukDim

universe u

variable {X : Type u}

/-- The finite relational dimension predicate with step condition `Step`: a relation `R` with
`R (n + 1)` holding of the whole space, `R 0` only of the empty set, and `Step S (R k)` whenever
`R (k + 1) S`. -/
def FinRel (Step : Set X → (Set X → Prop) → Prop) (n : ℕ) : Prop :=
  ∃ R : ℕ → Set X → Prop, R (n + 1) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (k : ℕ) (S : Set X), R (k + 1) S → Step S (R k)

/-- The ordinal relational dimension predicate with step condition `Step`: a relation `R` with
`R (1 + α)` holding of the whole space, `R 0` only of the empty set, and, for `0 < β` and
`R β S`, the step condition towards the sets in relation with some level `γ < β`. -/
def OrdRel (Step : Set X → (Set X → Prop) → Prop) (α : Ordinal.{0}) : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S → Step S (fun T => ∃ γ < β, R γ T)

/-- The top level of the ordinal form at a natural number. -/
theorem one_add_natCast (n : ℕ) : (1 : Ordinal.{0}) + n = ((n + 1 : ℕ) : Ordinal.{0}) := by
  rw [add_comm n 1, Nat.cast_add, Nat.cast_one]

/-- For a monotone step condition holding for the empty set, the finite relational predicate at
`n` agrees with the ordinal one at `n`. -/
theorem finRel_iff_ordRel (Step : Set X → (Set X → Prop) → Prop)
    (hmono : ∀ (S : Set X) (Q Q' : Set X → Prop), (∀ T, Q T → Q' T) → Step S Q → Step S Q')
    (hempty : ∀ Q : Set X → Prop, Q ∅ → Step ∅ Q) (n : ℕ) :
    FinRel Step n ↔ OrdRel Step (n : Ordinal.{0}) := by
  constructor
  · rintro ⟨R, hroot, hbase, hstep⟩
    refine ⟨fun β S => ∃ k : ℕ, β = k ∧ R k S, ⟨n + 1, one_add_natCast n, hroot⟩, ?_, ?_⟩
    · rintro S ⟨k, hk, hR⟩
      have : k = 0 := by exact_mod_cast hk.symm
      subst this
      exact hbase S hR
    · rintro β S hβ ⟨k, rfl, hR⟩
      obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 :=
        Nat.exists_eq_add_one_of_ne_zero (by rintro rfl; simp at hβ)
      refine hmono S _ _ ?_ (hstep j S hR)
      intro T hT
      exact ⟨j, by exact_mod_cast Nat.lt_succ_self j, j, rfl, hT⟩
  · rintro ⟨R, hroot, hbase, hstep⟩
    refine ⟨fun k S => S = ∅ ∨ ∃ γ ≤ (k : Ordinal.{0}), R γ S,
      Or.inr ⟨1 + n, (one_add_natCast n).le, hroot⟩, ?_, ?_⟩
    · rintro S (h | ⟨γ, hγ, hR⟩)
      · exact h
      · rw [Nat.cast_zero, nonpos_iff_eq_zero] at hγ
        subst hγ
        exact hbase S hR
    · rintro k S (h | ⟨γ, hγ, hR⟩)
      · subst h
        exact hempty _ (Or.inl rfl)
      · rcases eq_or_ne γ 0 with rfl | hγ0
        · rw [hbase S hR]
          exact hempty _ (Or.inl rfl)
        · refine hmono S _ _ ?_ (hstep γ S (pos_iff_ne_zero.2 hγ0) hR)
          rintro T ⟨δ, hδ, hRδ⟩
          refine Or.inr ⟨δ, ?_, hRδ⟩
          have : δ < (k : Ordinal.{0}) + 1 := by
            have := hδ.trans_le hγ
            rwa [Nat.cast_succ] at this
          exact Order.lt_add_one_iff.1 this

end TopologyByExample.OpenProblems.Solutions.FedorchukDim

end
end _Consolidated_001

-- Source: FedorchukDim/TwoColour.lean
section _Consolidated_002

/-!
# `tr-L-Ind` and `trInd` in relational form

The step conditions `LStep L` and `IndStep` of Fedorchuk's transfinite dimension `tr-L-Ind`
modulo a space `L` and of the classical transfinite large inductive dimension `trInd`, as they
appear in `TopologyByExample.OpenProblems.QagtPartQ1`, and the two comparisons between them:

* `ordRel_lStep_of_ordRel_indStep`: if every continuous map from a closed subset of `X` into a
  nonempty space `L` extends over an open neighbourhood, then `trInd X ≤ α` implies
  `tr-L-Ind X ≤ α`. The relation is restricted to closed sets, so the extension property can be
  applied to `S ∩ F`; the extension is used on the relatively open part `S ∩ V` of the new
  partition and a constant on the rest.
* `ordRel_indStep_of_ordRel_lStep`: if `L` has a proper nonempty clopen subset `L₀`, then
  `tr-L-Ind X ≤ α` implies `trInd X ≤ α`. A closed set and the complement of an open set are
  coloured by points inside and outside `L₀`, the coloured map is extended, and the preimage of
  `L₀` gives the separating open set. The new relation holds for closed subsets of sets in the old
  relation, which makes the residual frontier admissible without any monotonicity of `tr-L-Ind`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.FedorchukDim

variable {L : Type} [TopologicalSpace L] {X : Type} [TopologicalSpace X]

/-- The step condition of Fedorchuk's `L-Ind` and `tr-L-Ind`: every continuous map from `S ∩ F`
(with `F` closed) into `L` extends over `S ∩ U` for an open `U ⊇ S ∩ F`, with `Q (S \ U)`. -/
def LStep (L : Type) [TopologicalSpace L] (S : Set X) (Q : Set X → Prop) : Prop :=
  ∀ (F : Set X), IsClosed F → ∀ f : ↥(S ∩ F) → L, Continuous f →
    ∃ U : Set X, IsOpen U ∧ S ∩ F ⊆ U ∧
      (∃ g : ↥(S ∩ U) → L, Continuous g ∧
        ∀ (x : X) (hx : x ∈ S ∩ F) (hu : x ∈ S ∩ U), g ⟨x, hu⟩ = f ⟨x, hx⟩) ∧
      Q (S \ U)

/-- The step condition of the large inductive dimension: for `F` closed and `U` open with
`S ∩ F ⊆ U` there is an open `V` between them whose frontier in `S` satisfies `Q`. -/
def IndStep (S : Set X) (Q : Set X → Prop) : Prop :=
  ∀ F U : Set X, IsClosed F → IsOpen U → S ∩ F ⊆ U →
    ∃ V : Set X, IsOpen V ∧ S ∩ F ⊆ V ∧ V ⊆ U ∧ Q ((S ∩ closure (S ∩ V)) \ V)

/-- The neighbourhood extension property of maps from closed subsets of `X` into `L`. -/
def HasNhdsExtension (L : Type) [TopologicalSpace L] (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (A : Set X), IsClosed A → ∀ f : A → L, Continuous f →
    ∃ V : Set X, IsOpen V ∧ A ⊆ V ∧ ∃ h : V → L, Continuous h ∧
      ∀ (x : X) (hx : x ∈ A) (hv : x ∈ V), h ⟨x, hv⟩ = f ⟨x, hx⟩

/-- `LStep` is monotone in the target predicate. -/
theorem lStep_mono (S : Set X) (Q Q' : Set X → Prop) (hQ : ∀ T, Q T → Q' T)
    (h : LStep L S Q) : LStep L S Q' := by
  intro F hF f hf
  obtain ⟨U, hU, hFU, hg, hQU⟩ := h F hF f hf
  exact ⟨U, hU, hFU, hg, hQ _ hQU⟩

/-- `LStep` holds for the empty set whenever the target predicate holds of the empty set. -/
theorem lStep_empty (Q : Set X → Prop) (hQ : Q ∅) : LStep L (∅ : Set X) Q := by
  intro F _ f _
  refine ⟨∅, isOpen_empty, by simp,
    ⟨fun x => absurd x.property.1 (notMem_empty _), ?_, ?_⟩, by simpa⟩
  · exact continuous_of_const fun x => absurd x.property.1 (notMem_empty _)
  · intro x hx; exact absurd hx.1 (notMem_empty _)

/-- `IndStep` is monotone in the target predicate. -/
theorem indStep_mono (S : Set X) (Q Q' : Set X → Prop) (hQ : ∀ T, Q T → Q' T)
    (h : IndStep S Q) : IndStep S Q' := by
  intro F U hF hU hFU
  obtain ⟨V, hV, hFV, hVU, hQV⟩ := h F U hF hU hFU
  exact ⟨V, hV, hFV, hVU, hQ _ hQV⟩

/-- `IndStep` holds for the empty set whenever the target predicate holds of the empty set. -/
theorem indStep_empty (Q : Set X → Prop) (hQ : Q ∅) : IndStep (∅ : Set X) Q := by
  intro F U _ _ _
  exact ⟨∅, isOpen_empty, by simp, empty_subset _, by simpa⟩

/-- A function defined by cases along a clopen set is continuous when each branch is continuous
on its piece. -/
theorem continuous_ite_of_isClopen {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    {p : Y → Prop} [DecidablePred p] (hp : IsClopen {y | p y}) {f g : Y → Z}
    (hf : ContinuousOn f {y | p y}) (hg : ContinuousOn g {y | ¬ p y}) :
    Continuous fun y => if p y then f y else g y := by
  apply continuous_if
  · intro a ha
    rw [hp.frontier_eq] at ha
    exact absurd ha (notMem_empty a)
  · rwa [hp.isClosed.closure_eq]
  · have hc : IsClosed {y | ¬ p y} := hp.isOpen.isClosed_compl
    rwa [hc.closure_eq]

/-- A nonempty space which is not connected has a clopen set containing one point and missing
another. -/
theorem exists_isClopen_of_not_connectedSpace [Nonempty L] (h : ¬ ConnectedSpace L) :
    ∃ L₀ : Set L, IsClopen L₀ ∧ ∃ l₀ ∈ L₀, ∃ l₁, l₁ ∉ L₀ := by
  have hp : ¬ PreconnectedSpace L := fun hp => h (@ConnectedSpace.mk _ _ hp ‹_›)
  rw [preconnectedSpace_iff_clopen] at hp
  push Not at hp
  obtain ⟨s, hs, hne, hnu⟩ := hp
  obtain ⟨l₀, hl₀⟩ := hne
  obtain ⟨l₁, hl₁⟩ := (ne_univ_iff_exists_notMem s).1 hnu
  exact ⟨s, hs, l₀, hl₀, l₁, hl₁⟩

/-- `trInd X ≤ α` implies `tr-L-Ind X ≤ α` when `L` is nonempty and maps from closed subsets of
`X` into `L` extend over open neighbourhoods. -/
theorem ordRel_lStep_of_ordRel_indStep [Nonempty L] (hext : HasNhdsExtension L X)
    {α : Ordinal} (h : OrdRel (IndStep (X := X)) α) : OrdRel (LStep L (X := X)) α := by
  classical
  obtain ⟨R, hroot, hbase, hstep⟩ := h
  obtain ⟨l₀⟩ := ‹Nonempty L›
  refine ⟨fun β S => IsClosed S ∧ R β S, ⟨isClosed_univ, hroot⟩, fun S hS => hbase S hS.2, ?_⟩
  rintro β S hβ ⟨hSc, hRS⟩ F hF f hf
  obtain ⟨O, hO, hFO, h, hh, hhf⟩ := hext (S ∩ F) (hSc.inter hF) f hf
  obtain ⟨V, hV, hFV, hVO, γ, hγ, hRγ⟩ := hstep β S hβ hRS F O hF hO hFO
  set C := closure (S ∩ V) with hC
  let h' : X → L := fun y => if hy : y ∈ O then h ⟨y, hy⟩ else l₀
  have hh' : ContinuousOn h' O := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert hh using 1
    funext y
    simp [h', Set.domRestrict, y.property]
  refine ⟨V ∪ Cᶜ, hV.union isClosed_closure.isOpen_compl, fun x hx => Or.inl (hFV hx), ?_, ?_⟩
  · refine ⟨fun y => if y.val ∈ V then h' y.val else l₀, ?_, ?_⟩
    · apply continuous_ite_of_isClopen
      · refine ⟨?_, hV.preimage continuous_subtypeVal⟩
        have heq : {y : ↥(S ∩ (V ∪ Cᶜ)) | y.val ∈ V} = Subtype.val ⁻¹' C := by
          ext y
          refine ⟨fun hy => subset_closure ⟨y.property.1, hy⟩, fun hy => ?_⟩
          rcases y.property.2 with h2 | h2
          · exact h2
          · exact absurd hy h2
        rw [heq]
        exact isClosed_closure.preimage continuous_subtypeVal
      · exact (hh'.mono hVO).comp continuous_subtypeVal.continuousOn fun y hy => hy
      · exact continuousOn_const
    · intro x hx hu
      have hxV := hFV hx
      have hxO := hVO hxV
      simp only [h', hxV, hxO, ↓reduceIte, ↓reduceDIte]
      exact hhf x hx _
  · have hres : S \ (V ∪ Cᶜ) = (S ∩ C) \ V := by
      ext x
      simp only [mem_sdiff, mem_union, mem_compl_iff, mem_inter_iff, not_or, not_not]
      tauto
    rw [hres]
    exact ⟨γ, hγ, (hSc.inter isClosed_closure).sdiff hV, hRγ⟩

/-- `tr-L-Ind X ≤ α` implies `trInd X ≤ α` when `L` has a clopen set `L₀` containing a point
`l₀` and missing a point `l₁`. -/
theorem ordRel_indStep_of_ordRel_lStep {L₀ : Set L} (hL₀ : IsClopen L₀) {l₀ l₁ : L}
    (h₀ : l₀ ∈ L₀) (h₁ : l₁ ∉ L₀) {α : Ordinal} (h : OrdRel (LStep L (X := X)) α) :
    OrdRel (IndStep (X := X)) α := by
  classical
  obtain ⟨R, hroot, hbase, hstep⟩ := h
  refine ⟨fun β S => IsClosed S ∧ ∃ T, IsClosed T ∧ S ⊆ T ∧ R β T,
    ⟨isClosed_univ, univ, isClosed_univ, subset_rfl, hroot⟩, ?_, ?_⟩
  · rintro S ⟨-, T, -, hST, hRT⟩
    exact eq_empty_of_subset hST (hbase T hRT)
  rintro β S hβ ⟨hSc, T, hTc, hST, hRT⟩ F U hF hU hFU
  set F' := (S ∩ F) ∪ (S \ U) with hF'
  have hF'c : IsClosed F' := (hSc.inter hF).union (hSc.sdiff hU)
  let f : ↥(T ∩ F') → L := fun x => if x.val ∈ F then l₀ else l₁
  have hf : Continuous f := by
    apply continuous_ite_of_isClopen _ continuousOn_const continuousOn_const
    refine ⟨hF.preimage continuous_subtypeVal, ?_⟩
    have heq : {x : ↥(T ∩ F') | x.val ∈ F} = Subtype.val ⁻¹' U := by
      ext x
      constructor
      · intro hx
        have hxS : x.val ∈ S := by rcases x.property.2 with h2 | h2 <;> exact h2.1
        exact hFU ⟨hxS, hx⟩
      · intro hx
        rcases x.property.2 with h2 | h2
        · exact h2.2
        · exact absurd hx h2.2
    rw [heq]
    exact hU.preimage continuous_subtypeVal
  obtain ⟨UL, hUL, hF'UL, ⟨g, hg, hgf⟩, γ, hγ, hRγ⟩ := hstep β T hβ hRT F' hF'c f hf
  obtain ⟨V₀, hV₀, hV₀eq⟩ := isOpen_induced_iff.1 (hL₀.isOpen.preimage hg)
  obtain ⟨W₁, hW₁, hW₁eq⟩ := isOpen_induced_iff.1 (hL₀.isClosed.isOpen_compl.preimage hg)
  have hgf' : ∀ (x : X) (hxS : x ∈ S) (hxU : x ∈ UL) (hxF' : x ∈ F'),
      g ⟨x, hST hxS, hxU⟩ = f ⟨x, hST hxS, hxF'⟩ :=
    fun x hxS hxU hxF' => hgf x ⟨hST hxS, hxF'⟩ ⟨hST hxS, hxU⟩
  refine ⟨V₀ ∩ UL ∩ U, (hV₀.inter hUL).inter hU, ?_, inter_subset_right, ?_⟩
  · intro x hx
    have hxF' : x ∈ F' := Or.inl hx
    have hxUL : x ∈ UL := hF'UL ⟨hST hx.1, hxF'⟩
    refine ⟨⟨?_, hxUL⟩, hFU hx⟩
    have hmem : (⟨x, hST hx.1, hxUL⟩ : ↥(T ∩ UL)) ∈ g ⁻¹' L₀ := by
      rw [mem_preimage, hgf' x hx.1 hxUL hxF']
      simp [f, hx.2, h₀]
    rw [← hV₀eq] at hmem
    exact hmem
  · refine ⟨γ, hγ, (hSc.inter isClosed_closure).sdiff ((hV₀.inter hUL).inter hU), T \ UL,
      hTc.sdiff hUL, ?_, hRγ⟩
    rintro x ⟨⟨hxS, hxC⟩, hxV⟩
    refine ⟨hST hxS, fun hxUL => ?_⟩
    by_cases hgy : g ⟨x, hST hxS, hxUL⟩ ∈ L₀
    · have hxV₀ : x ∈ V₀ := by
        have hmem : (⟨x, hST hxS, hxUL⟩ : ↥(T ∩ UL)) ∈ g ⁻¹' L₀ := hgy
        rw [← hV₀eq] at hmem
        exact hmem
      have hxU : x ∈ U := by
        by_contra hxU
        have hxF' : x ∈ F' := Or.inr ⟨hxS, hxU⟩
        have hxF : x ∉ F := fun hxF => hxU (hFU ⟨hxS, hxF⟩)
        rw [hgf' x hxS hxUL hxF'] at hgy
        exact h₁ (by simpa [f, hxF] using hgy)
      exact hxV ⟨⟨hxV₀, hxUL⟩, hxU⟩
    · have hxW : x ∈ W₁ := by
        have hmem : (⟨x, hST hxS, hxUL⟩ : ↥(T ∩ UL)) ∈ g ⁻¹' L₀ᶜ := hgy
        rw [← hW₁eq] at hmem
        exact hmem
      obtain ⟨z, ⟨hzW, hzUL⟩, hzS, hzV⟩ :=
        mem_closure_iff.1 hxC (W₁ ∩ UL) (hW₁.inter hUL) ⟨hxW, hxUL⟩
      have h1 : (⟨z, hST hzS, hzUL⟩ : ↥(T ∩ UL)) ∈ Subtype.val ⁻¹' W₁ := hzW
      have h2 : (⟨z, hST hzS, hzUL⟩ : ↥(T ∩ UL)) ∈ Subtype.val ⁻¹' V₀ := hzV.1.1
      rw [hW₁eq] at h1
      rw [hV₀eq] at h2
      exact h1 h2

end TopologyByExample.OpenProblems.Solutions.FedorchukDim

end
end _Consolidated_002
