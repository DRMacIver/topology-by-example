/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.BoolValued
public import Mathlib.Data.Set.Finite.Powerset

/-!
# Binary continuous functions on the first uncountable ordinal with endpoint

We verify the ordinal example suggested for TBE-OP-4395 in issue 46. A binary
continuous function is determined by its initial value and its finite set of jumps.
The functions preserving any fixed finite set of jumps form an open set. Requiring
all jumps of a chosen centre to be preserved therefore gives a point-finite refinement
on every subspace. Initial segment indicators still obstruct Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.BinaryOrdinalJumps

open TkachukCpOpenProblems CpOrdinal

private abbrev K := WithTop OmegaOne
private abbrev B := CpSpaceBool (OnePoint OmegaOne)

private noncomputable def eval (f : B) (i : K) : Bool :=
  f.val (OmegaOnePlusOne.homeomorphWithTop.symm i)

private theorem cont (f : B) : Continuous (eval f) :=
  f.property.comp OmegaOnePlusOne.homeomorphWithTop.symm.continuous

private def jumps (f : B) : Set K :=
  {i | eval f (Order.succ i) ≠ eval f i}

private theorem finite_jumps_bool (f : B) : (jumps f).Finite := by
  refine (finite_jumps (boolDigit ∘ eval f)
    (isClosedEmbedding_boolDigit.continuous.comp (cont f)) (1 / 2) (by norm_num)).subset ?_
  intro i hi
  change eval f (Order.succ i) ≠ eval f i at hi
  change (1 : ℝ) / 2 < |boolDigit (eval f (Order.succ i)) - boolDigit (eval f i)|
  revert hi
  cases eval f (Order.succ i) <;> cases eval f i <;> norm_num [boolDigit]

private theorem unique_code :
    Function.Injective (fun f : B ↦ (eval f ⊥, jumps f)) := by
  intro f g h
  obtain ⟨h0, hj⟩ := Prod.mk.inj h
  let p : Bool × Bool → ℝ := fun ab ↦ if ab.1 = ab.2 then 0 else 1
  let d : K → ℝ := fun i ↦ p (eval f i, eval g i)
  have hd : Continuous d := (continuous_of_discreteTopology : Continuous p).comp
    ((cont f).prodMk (cont g))
  apply Subtype.ext
  funext x
  obtain ⟨i, rfl⟩ := OmegaOnePlusOne.homeomorphWithTop.symm.surjective x
  change eval f i = eval g i
  by_contra hn
  have hi : ⊥ < i := bot_lt_iff_ne_bot.mpr fun he ↦ hn (he.symm ▸ h0)
  obtain ⟨j, _, _, hj'⟩ := exists_jump_between d hd hi (by simp [d, p, h0, hn])
  have hm : eval f (Order.succ j) ≠ eval f j ↔ eval g (Order.succ j) ≠ eval g j :=
    Set.ext_iff.mp hj j
  apply hj'
  unfold d
  revert hm
  cases eval f (Order.succ j) <;> cases eval g (Order.succ j) <;>
    cases eval f j <;> cases eval g j <;> simp [p]

private theorem hereditary (S : Set B) : MetacompactSpace S := by
  constructor
  intro U ho hu
  choose u hU hmem using fun f : S ↦ mem_sUnion.mp (hu.symm.subset (mem_univ f))
  let V (f : S) := u f ∩ ⋂ i ∈ jumps f.val, {g : S | i ∈ jumps g.val}
  refine ⟨range V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨f, rfl⟩
    refine (ho _ (hU f)).inter ((finite_jumps_bool f.val).isOpen_biInter fun i _ ↦ ?_)
    have hc (j : K) : Continuous (fun g : S ↦ eval g.val j) :=
      (continuous_apply _).comp (continuous_subtypeVal.comp continuous_subtypeVal)
    exact isOpen_ne_fun (hc (Order.succ i)) (hc i)
  · exact eq_univ_of_forall fun f ↦ mem_sUnion.mpr
      ⟨V f, mem_range_self _, hmem f, mem_iInter₂.mpr fun _ hi ↦ hi⟩
  · intro g
    have hi := unique_code.comp (Subtype.val_injective (p := fun f ↦ f ∈ S))
    have hf := ((finite_univ (α := Bool)).prod (finite_jumps_bool g.val).powerset).preimage
      hi.injOn
    refine (hf.image V).preimage
      (Subtype.val_injective (p := fun v ↦ v ∈ range V)).injOn |>.subset ?_
    rintro ⟨_, f, rfl⟩ hg
    exact ⟨f, ⟨mem_univ _, fun _ hi ↦ mem_iInter₂.mp hg.2 _ hi⟩, rfl⟩
  · rintro _ ⟨f, rfl⟩
    exact ⟨_, hU f, inter_subset_left⟩

/-- TBE-OP-4395. The binary function space is hereditarily metacompact but not Lindelöf. -/
public theorem disproved : ¬ CompactZdCpBoolHereditarilyMetacompactImpliesLindelof :=
  fun h ↦ not_lindelofSpace_cpBool
    (h (OnePoint OmegaOne) inferInstance inferInstance inferInstance inferInstance hereditary)

end TopologyByExample.OpenProblems.Resolved.BinaryOrdinalJumps
