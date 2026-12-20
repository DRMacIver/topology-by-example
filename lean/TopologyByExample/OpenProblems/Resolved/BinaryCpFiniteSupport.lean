/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Finite.Powerset
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Theorems.CountableSpread

/-!
# Hereditary metacompactness of binary functions on a one-point compactification

We verify the first example suggested for TBE-OP-4151 in issue 46. Every continuous
binary function on the one-point compactification of a discrete space differs from
its value at infinity at only finitely many points. In any subspace, refine a cover
at each function by prescribing the value at infinity and all exceptional values.
Only subsets of a finite set can occur as exceptional sets at a fixed point of this
refinement. Singleton indicators nevertheless form a discrete subspace as large as
the original discrete space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.BinaryCpFiniteSupport

open TkachukCpOpenProblems

variable {D : Type} [TopologicalSpace D] [DiscreteTopology D]

private abbrev Bin (D : Type) [TopologicalSpace D] := CpSpaceBool (OnePoint D)

private def exceptions (f : Bin D) : Set D := {d | f.val d ≠ f.val ∞}

private theorem finite_exceptions (f : Bin D) : (exceptions f).Finite := by
  have ho : IsOpen (f.val ⁻¹' {f.val ∞}) := (isOpen_discrete _).preimage f.property
  obtain ⟨K, ⟨_, hk⟩, h⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp (ho.mem_nhds (show
    (∞ : OnePoint D) ∈ f.val ⁻¹' {f.val ∞} from rfl))
  exact hk.finite_of_discrete.subset fun d hd ↦ by
    by_contra he
    exact hd (h (Or.inl ⟨d, he, rfl⟩))

omit [DiscreteTopology D] in
private theorem code_injective :
    Function.Injective (fun f : Bin D ↦ (f.val ∞, exceptions f)) := by
  intro f g he
  obtain ⟨ha, hb⟩ := Prod.mk.inj he
  apply Subtype.ext
  funext x
  by_cases hx : x = ∞
  · exact hx ▸ ha
  obtain ⟨d, rfl⟩ := OnePoint.ne_infty_iff_exists.mp hx
  have h : f.val d ≠ f.val ∞ ↔ g.val d ≠ g.val ∞ := Set.ext_iff.mp hb d
  rw [ha] at h
  cases hf : f.val d <;> cases hg : g.val d <;> cases hi : g.val ∞ <;>
    simp_all only [ne_eq, Bool.false_eq_true, Bool.true_eq_false, not_true_eq_false,
      not_false_eq_true, iff_false, iff_true]

private theorem metacompact (S : Set (Bin D)) : MetacompactSpace S := by
  constructor
  intro U hu hc
  choose u hU hmem using fun x : S ↦ mem_sUnion.mp (hc.symm.subset (mem_univ x))
  let A (x : S) := insert (∞ : OnePoint D) ((↑) '' exceptions x.val)
  have ha (x : S) : (A x).Finite := ((finite_exceptions x.val).image _).insert _
  let V (x : S) := u x ∩ ⋂ d ∈ A x, {y : S | y.val.val d = x.val.val d}
  refine ⟨range V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    refine (hu _ (hU x)).inter ((ha x).isOpen_biInter fun d _ ↦ ?_)
    have he : Continuous (fun y : S ↦ y.val.val d) :=
      (continuous_apply d).comp (continuous_subtypeVal.comp continuous_subtypeVal)
    exact (isOpen_discrete {x.val.val d}).preimage he
  · apply eq_univ_of_forall
    intro x
    exact mem_sUnion.mpr ⟨V x, mem_range_self _, hmem x, mem_iInter₂.mpr fun _ _ ↦ rfl⟩
  · intro y
    let c : S → Bool × Set D := fun x ↦ (x.val.val ∞, exceptions x.val)
    have hi : Function.Injective c := code_injective.comp Subtype.val_injective
    have hf := ((finite_univ (α := Bool)).prod (finite_exceptions y.val).powerset).preimage hi.injOn
    apply Set.Finite.of_finite_image (f := (Subtype.val : range V → Set S)) _
      Subtype.val_injective.injOn
    apply (hf.image V).subset
    rintro _ ⟨⟨_, x, rfl⟩, hx, rfl⟩
    refine ⟨x, ⟨mem_univ _, ?_⟩, rfl⟩
    intro d hd
    have h0 : y.val.val ∞ = x.val.val ∞ := mem_iInter₂.mp hx.2 _ (Or.inl rfl)
    have h1 : y.val.val d = x.val.val d := mem_iInter₂.mp hx.2 _ (Or.inr ⟨d, hd, rfl⟩)
    exact fun he ↦ hd (h1.symm.trans (he.trans h0))
  · rintro _ ⟨x, rfl⟩
    exact ⟨u x, hU x, inter_subset_left⟩

private noncomputable def spike (d : D) : Bin D :=
  ⟨({(d : OnePoint D)} : Set _).boolIndicator, by
    apply (continuous_boolIndicator_iff_isClopen _).mpr
    refine ⟨isClosed_singleton, ?_⟩
    simpa using OnePoint.isOpenMap_coe _ (isOpen_discrete {d})⟩

private theorem not_hereditary (D : Type) [TopologicalSpace D] [DiscreteTopology D]
    [Uncountable D] : ¬ HereditarilyLindelofSpace (Bin D) := by
  intro h
  have eval (d e : D) : (spike d).val e = true ↔ e = d := by
    rw [spike, ← mem_iff_boolIndicator]
    exact OnePoint.coe_injective.eq_iff
  have hi : Function.Injective (spike : D → Bin D) := by
    intro d e he
    apply (eval e d).mp
    rw [← he]
    exact (eval d d).mpr rfl
  have hd : IsDiscrete (range (spike : D → Bin D)) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨d, rfl⟩
    have he : Continuous (fun f : Bin D ↦ f.val d) :=
      (continuous_apply (d : OnePoint D)).comp continuous_subtypeVal
    refine ⟨{f : Bin D | f.val d = true}, (isOpen_discrete {true}).preimage he, ?_⟩
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨(eval d d).mpr rfl, mem_range_self _⟩)
    rintro _ ⟨hx, e, rfl⟩
    exact congrArg spike ((eval e d).mp hx).symm
  have hc := (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete hd
  apply not_countable (α := D)
  exact countable_univ_iff.mp (by simpa using hc.preimage hi)

/-- TBE-OP-4151 fails for the one-point compactification of an uncountable discrete space. -/
theorem disproved : ¬ CompactZdCpBoolHereditarilyMetacompactImpliesHereditarilyLindelof := by
  intro h
  let D := WithTopology ℝ ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  have : Uncountable D := (WithTopology.equiv ℝ ⊥).uncountable_iff.mpr inferInstance
  exact not_hereditary D (h _ inferInstance inferInstance inferInstance inferInstance metacompact)

end TopologyByExample.OpenProblems.Resolved.BinaryCpFiniteSupport
