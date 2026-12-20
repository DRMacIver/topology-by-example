/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.FiniteComponentHomology
import TopologyByExample.Theorems.Connectedness
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Two contractible path components in a locally connected space

Give the real numbers with two extra points the cocountable topology,
with the further requirement that any open set containing the bottom point
contain all the reals. The other extra point is closed and sequentially
isolated. The complement contracts to the bottom point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TwoComponents

private inductive Point where
  | tip
  | bot
  | real (x : ℝ)

open Point

private instance : TopologicalSpace Point where
  IsOpen U := (U.Nonempty → Uᶜ.Countable) ∧ (bot ∈ U → {tip}ᶜ ⊆ U)
  isOpen_univ := ⟨fun _ ↦ by simp, fun _ ↦ subset_univ _⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun h ↦ ?_, fun h ↦ subset_inter (hu.2 h.1) (hv.2 h.2)⟩
    rw [compl_inter]
    exact (hu.1 (h.mono inter_subset_left)).union (hv.1 (h.mono inter_subset_right))
  isOpen_sUnion S h := by
    constructor
    · rintro ⟨x, hx⟩
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
      exact ((h U hu).1 ⟨x, hx⟩).mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu))
    · intro hb
      obtain ⟨U, hu, hb⟩ := mem_sUnion.mp hb
      exact ((h U hu).2 hb).trans (subset_sUnion_of_mem hu)

private theorem large : ¬(univ : Set Point).Countable := by
  intro h
  apply not_countable_univ (α := ℝ)
  exact (h.preimage (f := real) (fun _ _ e ↦ real.inj e)).mono (fun _ _ ↦ trivial)

private theorem irreducible : PreirreducibleSpace Point := by
  refine ⟨fun U V hu hv hU hV ↦ ?_⟩
  by_contra h
  apply large
  refine ((hu.1 (hU.mono inter_subset_right)).union (hv.1 (hV.mono inter_subset_right))).mono ?_
  intro x hx
  by_cases hxu : x ∈ U
  · exact Or.inr fun hxv ↦ h ⟨x, hx, hxu, hxv⟩
  · exact Or.inl hxu

private theorem tipAlone {y : Point} (h : Joined tip y) : y = tip := by
  obtain ⟨p⟩ := h
  have ho : IsOpen ({tip}ᶜ : Set Point) := ⟨fun _ ↦ by simp, fun _ ↦ Subset.rfl⟩
  have hc : IsClosed (p ⁻¹' ({tip}ᶜ : Set Point)) := by
    apply IsSeqClosed.isClosed
    intro u t hu ht
    change p t ≠ tip
    intro he
    let F := insert bot (range (p ∘ u))
    have hF : IsOpen Fᶜ := ⟨fun _ ↦ by
        rw [compl_compl]
        exact (countable_range _).insert _,
      fun h ↦ (h (mem_insert _ _)).elim⟩
    have hpt : p t ∈ Fᶜ := by
      rw [he]
      rintro (h | ⟨n, hn⟩)
      · cases h
      · exact hu n hn
    obtain ⟨n, hn⟩ := ((p.continuous.continuousAt.tendsto.comp ht).eventually
      (hF.mem_nhds hpt)).exists
    exact hn (Or.inr (mem_range_self n))
  have hcl : IsClopen (p ⁻¹' ({tip}ᶜ : Set Point)) := ⟨hc, ho.preimage p.continuous⟩
  by_contra hne
  have h1 : (1 : I) ∈ p ⁻¹' ({tip}ᶜ : Set Point) := by simpa using hne
  have h0 : (0 : I) ∈ p ⁻¹' ({tip}ᶜ : Set Point) :=
    (hcl.eq_univ ⟨1, h1⟩).symm ▸ mem_univ _
  exact h0 p.source

private theorem spec {x : Point} (h : x ≠ tip) : x ⤳ bot :=
  specializes_iff_forall_open.mpr fun _ ho hb ↦ ho.2 hb h

private theorem joined {x : Point} (h : x ≠ tip) : Joined x bot :=
  ((spec h).joinedIn (mem_univ _) (mem_univ _)).joined

private theorem fg : FinitelyGeneratedHomologySpace Point := by
  apply FiniteComponentRange.fg_of_components
  · let f : Bool → ZerothHomotopy Point := fun b ↦ ZerothHomotopy.mk (if b then bot else tip)
    apply Finite.of_surjective f
    intro z
    obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective z
    by_cases hx : x = tip
    · subst x
      exact ⟨false, rfl⟩
    exact ⟨true, ZerothHomotopy.sound (joined hx).symm.somePath⟩
  intro x
  by_cases h : x = tip
  · subst x
    have : Subsingleton (pathComponent tip) :=
      ⟨fun a b ↦ Subtype.ext ((tipAlone a.property).trans (tipAlone b.property).symm)⟩
    exact CWComplexes.subsingleton_finitelyGeneratedHomology
  have : ContractibleSpace (pathComponent x) := by
    apply SpecializationContractions.contractible_of_extremum ⟨bot, joined h⟩
    left
    intro y
    apply IsInducing.subtypeVal.specializes_iff.mp
    apply spec
    intro e
    have hj : Joined x y.val := y.property
    exact h (tipAlone (e ▸ hj.symm))
  have : AcyclicSpace (pathComponent x) := CWComplexes.contractible_acyclic
  exact CWComplexes.acyclic_finitelyGeneratedHomology

/-- TBE-OP-11425 has an affirmative answer. -/
public theorem op11425 : FrontierMined.RankedTriple0684 := by
  have := irreducible
  refine ⟨Point, inferInstance, fg, locallyConnectedSpace_of_preirreducibleSpace, fun h ↦ ?_⟩
  obtain ⟨U, hu, hp⟩ := h tip
  obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp hu
  apply large
  refine ((ho.1 ⟨tip, ht⟩).insert tip).mono fun x _ ↦ ?_
  by_cases hx : x ∈ V
  · exact Or.inl (tipAlone (hp.joinedIn _ (hv ht) _ (hv hx)).joined)
  exact Or.inr hx

end TopologyByExample.OpenProblems.Resolved.TwoComponents
