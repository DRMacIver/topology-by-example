/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.StrongInterval.Tests
import TopologyByExample.OpenProblems.Resolved.StrongInterval.Blocks
import Mathlib.Tactic

/-!
# Strong domination of the interval function space under CH

The P-space property makes the disjointification of any family of ℵ₁
clopens a family of clopens. The compact families of countable selections
then put the indicators of all finite subunions into one compact set of
continuous functions. This makes the full union clopen too. Under CH this
suffices to rule out a nonisolated point by taking one neighbourhood
for each piece of the compact cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function Filter
open scoped unitInterval Cardinal

namespace TopologyByExample.OpenProblems.Resolved.StrongInterval

open QagtPartQ3

variable {X : Type} [TopologicalSpace X] {D : (ℕ → ℕ) → Set (X → I)}

private theorem countable_union [PSpace X] (U : OmegaOne → Set X)
    (hu : ∀ i, IsClopen (U i)) (A : Set OmegaOne) (ha : A.Countable) :
    IsClopen (⋃ i ∈ A, U i) := by
  have := ha.to_subtype
  rw [biUnion_eq_iUnion]
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_iUnion fun i ↦ (hu i).2⟩
  rw [compl_iUnion]
  exact PSpace.isOpen_iInter _ fun i ↦ (hu i).1.isOpen_compl

private theorem disjoint_union [PSpace X] (hd : Resolution D)
    (U : OmegaOne → Set X) (hu : ∀ i, IsClopen (U i))
    (hdj : ∀ x i j, x ∈ U i → x ∈ U j → i = j) :
    IsClosed (⋃ i, U i) := by
  classical
  let F (s : OmegaOne → Bool) := ⋃ i ∈ {j | s j = true}, U i
  let g (s : OmegaOne → Bool) := (F s).indicator (fun _ ↦ (1 : I))
  have hg : Continuous g := by
    refine continuous_pi fun x ↦ ?_
    by_cases hx : ∃ i, x ∈ U i
    · obtain ⟨i, hi⟩ := hx
      have iff (s : OmegaOne → Bool) : x ∈ F s ↔ s i = true := by
        refine ⟨fun h ↦ ?_, fun h ↦ mem_biUnion (show i ∈ {j | s j = true} from h) hi⟩
        obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp h
        rwa [hdj x i j hi h]
      convert (continuous_of_discreteTopology (f := fun c : Bool ↦ if c then (1 : I) else 0)).comp
        (continuous_apply (A := fun _ : OmegaOne ↦ Bool) i) using 1
      funext s
      simp [g, indicator, iff]
    have h (s : OmegaOne → Bool) : x ∉ F s := fun hs ↦ hx (by
      obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hs
      exact ⟨i, hi⟩)
    simp only [g, indicator_of_notMem (h _)]
    exact continuous_const
  obtain ⟨p, hp⟩ := finite_selections {f : X → I | Continuous f} D hd.1 hd.2.2.2 g hg
    (fun s hs ↦ (countable_union U hu _ hs).continuous_indicator continuous_const)
  let full := fun _ : OmegaOne ↦ true
  have hall : g full ∈ D p := by
    have hc : full ∈ closure (g ⁻¹' D p) := by
      refine mem_closure_iff.mpr fun V hv hvf ↦ ?_
      obtain ⟨B, w, hw, hs⟩ := isOpen_pi_iff.mp hv _ hvf
      let s (i : OmegaOne) := decide (i ∈ B)
      refine ⟨s, hs fun i hi ↦ ?_, hp s (by simp [s])⟩
      change i ∈ B at hi
      simpa [s, full, hi] using (hw i hi).2
    rwa [((hd.2.1 p).preimage hg).closure_eq] at hc
  have hg' := hd.2.2.1 p _ hall
  have he : ⋃ i, U i = g full ⁻¹' {1} := by
    ext x
    by_cases h : x ∈ ⋃ i, U i <;> simp [g, F, full, h]
  rw [he]
  exact isClosed_singleton.preimage hg'

private theorem union_closed [PSpace X] (hd : Resolution D) (V : OmegaOne → Set X)
    (hv : ∀ i, IsClopen (V i)) : IsClosed (⋃ i, V i) := by
  let U (i : OmegaOne) := V i \ ⋃ j < i, V j
  have hu (i : OmegaOne) : IsClopen (U i) :=
    (hv i).diff (countable_union V hv _ (OmegaOne.countable_Iio i))
  have hsub (x : X) (i j : OmegaOne) (hi : x ∈ U i) (hj : x ∈ U j) : i ≤ j :=
    le_of_not_gt fun h ↦ hi.2 (mem_iUnion₂.mpr ⟨j, h, hj.1⟩)
  have he : ⋃ i, V i = ⋃ i, U i := by
    ext x
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · let A := {i | x ∈ V i}
      have hn : A.Nonempty := mem_iUnion.mp h
      refine mem_iUnion.mpr ⟨_, wellFounded_lt.min_mem A hn, fun h ↦ ?_⟩
      obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp h
      exact hi.not_ge (WellFoundedLT.min_le (show i ∈ A from hx))
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact mem_iUnion.mpr ⟨i, hi.1⟩
  rw [he]
  exact disjoint_union hd U hu fun x i j hi hj ↦
    le_antisymm (hsub x i j hi hj) (hsub x j i hj hi)

private theorem avoid [T35Space X] [PSpace X] (hd : Resolution D) (x : X)
    (hx : ¬ IsOpen ({x} : Set X)) (p : ℕ → ℕ) :
    ∃ V : Set X, IsClopen V ∧ x ∉ V ∧
      ∀ U : Set X, V ⊆ U → x ∉ U → U.indicator (fun _ ↦ (1 : I)) ∉ D p := by
  classical
  let f := ({x} : Set X)ᶜ.indicator (fun _ ↦ (1 : I))
  have hf : f ∉ D p := by
    intro h
    have he : ({x} : Set X) = f ⁻¹' ({1} : Set I)ᶜ := by
      ext y
      by_cases hy : y = x <;> simp [f, hy]
    exact hx (he.symm ▸ (isClosed_singleton.isOpen_compl.preimage (hd.2.2.1 p _ h)))
  obtain ⟨B, w, hw, hs⟩ := isOpen_pi_iff.mp (hd.2.1 p).isOpen_compl f hf
  obtain ⟨V, hv, hxv, hl⟩ := PSpace.exists_isClopen_subset
    ((B.erase x).finite_toSet.isClosed.isOpen_compl.mem_nhds
      (show x ∉ ((B.erase x : Finset X) : Set X) by simp))
  refine ⟨Vᶜ, hv.compl, not_not.mpr hxv, fun U hu hxu ↦ hs fun i hi ↦ ?_⟩
  by_cases h : i = x
  · simpa [f, h, hxu] using (hw i hi).2
  have hiu : i ∈ U := hu (fun h' ↦ hl h' (Finset.mem_erase.mpr ⟨h, hi⟩))
  simpa [f, h, hiu] using (hw i hi).2

/-- TBE-OP-3152 holds under the continuum hypothesis. -/
public theorem op3152 (ch : Cardinal.continuum.{0} = ℵ₁) :
    TkachukCpIStronglyIrrationalsDominatedImpliesDiscrete := by
  intro X _ hX h
  obtain ⟨D, hd⟩ := resolution h
  have : PSpace X := pspace hd
  have he : #(ℕ → ℕ) = #OmegaOne := by
    change #(ℕ → ℕ) = #(Ordinal.omega 1 : Ordinal.{0}).ToType
    rw [← Cardinal.power_def, Cardinal.mk_nat, Cardinal.aleph0_power_aleph0,
      ch, Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by_contra fun hx ↦ ?_
  choose V hv h0 ha using fun i ↦ avoid hd x hx (e i)
  have hu : IsClopen (⋃ i, V i) := ⟨union_closed hd V hv, isOpen_iUnion fun i ↦ (hv i).2⟩
  let f := (⋃ i, V i).indicator (fun _ ↦ (1 : I))
  obtain ⟨p, hp⟩ := hd.2.2.2 {f} isCompact_singleton
    (forall_mem_singleton.mpr (hu.continuous_indicator continuous_const))
  obtain ⟨i, rfl⟩ := e.surjective p
  exact ha i _ (subset_iUnion V i) (fun h ↦ (mem_iUnion.mp h).elim fun j ↦ h0 j) (hp rfl)

end TopologyByExample.OpenProblems.Resolved.StrongInterval
