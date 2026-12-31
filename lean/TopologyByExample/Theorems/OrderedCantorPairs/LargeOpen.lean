/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Layer
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PiBases
import all TopologyByExample.Theorems.Sapirovskii.Basic

/-!
# Every neighbourhood contains whole factor directions

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

universe u v

namespace Layer

variable {I : Type u} {K : Type v} [TopologicalSpace K] {d : K} {P : Set K}

open scoped Classical in
/-- A coordinate line in the subspace. -/
def line (x : layer I d P) (i : I) (a : K) : layer I d P :=
  ⟨_, changes I d P _ x.property i a⟩

omit [TopologicalSpace K] in
theorem line_apply (x : layer I d P) (i : I) (a : K) : (line x i a).val i = a := by
  classical
  exact update_self _ _ _

theorem line_continuous (x : layer I d P) (i : I) : Continuous (line x i) := by
  classical
  exact ((continuous_const : Continuous (fun _ : K ↦ x.val)).update i continuous_id).subtype_mk _

/-- Apart from finitely many exceptional coordinates, a neighbourhood
contains the entire coordinate line through its centre. -/
theorem directions {x : layer I d P} {V : Set (layer I d P)} (hv : V ∈ 𝓝 x) :
    ∃ F : Finset I, ∀ i ∉ F, ∀ a : K, line x i a ∈ V := by
  classical
  rw [nhds_subtype] at hv
  obtain ⟨U, hu, hs⟩ := mem_comap.mp hv
  obtain ⟨F, hf⟩ := cylinder hu
  refine ⟨F, fun i hi a ↦ hs (show (line x i a).val ∈ U from hf _ ?_)⟩
  exact fun j hj ↦ update_of_ne (fun he : j = i ↦ hi (he ▸ hj)) _ _

/-- In an infinite power, every neighbourhood contains a copy of the
factor admitting a continuous retraction from the entire layer. -/
theorem retract [Infinite I] {x : layer I d P} {V : Set (layer I d P)} (hv : V ∈ 𝓝 x) :
    ∃ f : K → layer I d P, ∃ g : layer I d P → K,
      Continuous f ∧ Continuous g ∧ LeftInverse g f ∧ range f ⊆ V := by
  obtain ⟨F, hf⟩ := directions hv
  obtain ⟨i, hi⟩ := F.finite_toSet.exists_notMem
  refine ⟨line x i, fun a ↦ a.val i, line_continuous x i,
    (continuous_apply i).comp continuous_subtypeVal, line_apply x i, ?_⟩
  rintro _ ⟨a, rfl⟩
  exact hf i hi a

theorem nowhere [Infinite I] (hn : ¬CompactSpace K) :
    NowhereLocallyCompactSpace (layer I d P) := by
  refine ⟨fun A ha ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ hn ?_⟩
  obtain ⟨f, g, -, hg, he, hs⟩ := retract (mem_interior_iff_mem_nhds.mp hx)
  have heq : g '' A = univ :=
    eq_univ_of_forall fun a ↦ ⟨f a, hs (mem_range_self a), he a⟩
  exact ⟨heq ▸ ha.image hg⟩

theorem not_locally_hausdorff [Uncountable I] (d : K) (hp : P.Nonempty)
    (hn : ¬T2Space K) : ¬LocallyHausdorffSpace (layer I d P) := by
  intro h
  obtain ⟨x, hx⟩ := nonempty (I := I) d hp
  obtain ⟨V, hv, ht⟩ := h.out ⟨x, hx⟩
  obtain ⟨f, g, hf, -, he, hs⟩ := retract hv
  let j : K → V := fun a ↦ ⟨_, hs (mem_range_self a)⟩
  have hj : Continuous j := hf.subtype_mk _
  have hi : Injective j := fun _ _ heq ↦ he.injective (congrArg Subtype.val heq)
  exact hn (T2Space.of_injective_continuous hi hj)

theorem fresh [Uncountable I] {A : Set I} (hc : A.Countable) : ∃ i, i ∉ A := by
  by_contra! hn
  rw [eq_univ_of_forall hn, countable_univ_iff] at hc
  exact not_countable hc

theorem not_pi [Uncountable I] [T1Space K] [Nontrivial K] (d : K) (hp : P.Nonempty) :
    ¬CountablePiCharacter (layer I d P) := by
  intro h
  obtain ⟨z, hz⟩ := nonempty (I := I) d hp
  let x : layer I d P := ⟨z, hz⟩
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := h.out x
  choose y hy using fun U : B ↦ (hb _ U.property).2
  choose F hf using fun U : B ↦ directions ((hb _ U.property).1.mem_nhds (hy U))
  have := hc.to_subtype
  obtain ⟨i, hi⟩ := fresh (countable_iUnion fun U ↦ (F U).finite_toSet.countable)
  obtain ⟨a, ha⟩ := exists_ne (x.val i)
  have ht : Continuous (fun w : layer I d P ↦ w.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  obtain ⟨U, hu, hs⟩ := hr _ ((isClosed_singleton (x := a)).isOpen_compl.preimage ht)
    (show x.val i ≠ a from ha.symm)
  let b : B := ⟨U, hu⟩
  exact hs (hf b i (fun he ↦ hi (mem_iUnion.mpr ⟨b, he⟩)) a) (line_apply _ _ _)

end Layer

end TopologyByExample.OrderedCantorPairs
