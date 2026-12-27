/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Sacks.Poset

/-!
# Bookkeeping for the forest

CH bounds both the reservoir of all perfect trees and the possible localization
problems by the first uncountable cardinal. Schedule each request unboundedly
often. Independently guess antichains by diamond.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel
open CohenSymmetry (Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B x y α : ZFSet.{u}}

private theorem prod_small (ha : A ∈ V) (hb : B ∈ V) (h : Small V A) (h' : Small V B) :
    Small V (ZFSet.prod A B) := by
  have h1 := aleph1In_mem (M := V)
  exact hasInjectionIn_trans (prod_mem ha hb) (prod_mem h1 h1) h1
    (hasInjectionIn_prod_map ha hb h1 h1 h h')
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)

private theorem sacks_small (h : CHIn V) : Small V (sacksP V) := by
  have hf := finSeqs_mem_of_mem (omega_mem (M := V))
  have hw := omega_mem (M := V)
  refine hasInjectionIn_trans sacksP_mem (powersetIn_mem hf) aleph1In_mem
    (hasInjectionIn_of_subset sacksP_mem ?_)
    (hasInjectionIn_trans (powersetIn_mem hf) (powersetIn_mem hw) aleph1In_mem
      (hasInjectionIn_powersetIn_of_hasInjectionIn hf hw isCountableIn_finSeqs_omega) h)
  intro T ht
  have hT := mem_sacksP.mp ht
  exact (mem_powersetIn hf).mpr ⟨hT.1, hT.subset_finSeqs⟩

private theorem tuples_small (h : CHIn V) : Small V (finSeqs (sacksP V)) := by
  have h1 := aleph1In_mem (M := V)
  have hf := finSeqs_mem_of_mem h1
  exact hasInjectionIn_trans (finSeqs_mem_of_mem sacksP_mem) hf h1
    (hasInjectionIn_finSeqs_map sacksP_mem h1 (sacks_small h))
    (hasInjectionIn_finSeqs_card h1 isCardinalIn_aleph1In omega_subset_aleph1In hf)

/-- Arity, starting tuple, width and sequence of countable families. -/
def jobs (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod ZFSet.omega (finSeqs (sacksP V)))
    (ZFSet.prod (funsIn V ZFSet.omega ZFSet.omega)
      (funsIn V ZFSet.omega (cntSubsetsIn V (finSeqs (sacksP V)))))

/-- The set of possible requests belongs to the model. -/
theorem jobs_mem : jobs V ∈ V :=
  prod_mem (prod_mem omega_mem (finSeqs_mem_of_mem sacksP_mem))
    (prod_mem (funsIn_mem omega_mem omega_mem)
      (funsIn_mem omega_mem (cntSubsetsIn_mem (finSeqs_mem_of_mem sacksP_mem))))

private theorem jobs_small (h : CHIn V) : Small V (jobs V) := by
  have hw := omega_mem (M := V)
  have hf := finSeqs_mem_of_mem (sacksP_mem (M := V))
  have hc := cntSubsetsIn_mem hf
  have hs := CohenSymmetry.small_of_countable hw isCountableIn_omega
  have ht := tuples_small h
  exact prod_small (prod_mem hw hf) (prod_mem (funsIn_mem hw hw) (funsIn_mem hw hc))
    (prod_small hw hf hs ht)
    (prod_small (funsIn_mem hw hw) (funsIn_mem hw hc) (hs.sequences hw h)
      ((ht.countable_subsets hf h).sequences hc h))

/-- An injection assigning distinct stages to all requests with repetition indices. -/
structure Schedule (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) where
  /-- Injection assigning a distinct stage to each request-repetition pair. -/
  index : ZFSet.{u}
  mem : index ∈ V
  inj : IsInjection (ZFSet.prod A (aleph1In V)) (aleph1In V) index

namespace Schedule

/-- Repetition of each element of a set of size at most the first uncountable cardinal. -/
theorem exists_schedule (ha : A ∈ V) (h : Small V A) : Nonempty (Schedule V A) := by
  obtain ⟨f, hf, h⟩ := prod_small ha aleph1In_mem h (hasInjectionIn_refl aleph1In_mem)
  exact ⟨⟨f, hf, h⟩⟩

variable (s : Schedule V A)

/-- A request occurs at a stage. -/
def At (α x : ZFSet.{u}) : Prop :=
  x ∈ A ∧ ∃ ξ ∈ aleph1In V, apply s.index (ZFSet.pair x ξ) = α

/-- Occurrence is definable from the schedule. -/
theorem definable_at (ha : A ∈ V) : Definable2 V s.At := by
  have h1 := aleph1In_mem (M := V)
  have h := s.mem
  unfold At
  zfdef [def_app, app_mem]

/-- At most one request occurs at any stage. -/
theorem unique (hx : s.At α x) (hy : s.At α y) : x = y := by
  obtain ⟨hx, ξ, hξ, rfl⟩ := hx
  obtain ⟨hy, η, hη, he⟩ := hy
  exact (ZFSet.pair_inj.mp (s.inj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hx, hξ⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hy, hη⟩) he.symm)).1

/-- Every request occurs after any prescribed stage. -/
theorem late (ha : A ∈ V) (hx : x ∈ A) (hα : α ∈ aleph1In V) :
    ∃ β ∈ aleph1In V, α ∈ β ∧ s.At β x := by
  by_contra! h
  have h1 := aleph1In_mem (M := V)
  have hα' := isLimitOrdinal_aleph1In.2.2 _ hα
  have hv := trans h1 hα'
  have hi := s.mem
  have hxv := trans ha hx
  have hd : Definable2 V fun ξ y ↦ y = apply s.index (ZFSet.pair x ξ) := by
    zfdef [def_app, app_mem]
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable h1 hv hd fun ξ hξ ↦ by
    refine ⟨_, ?_, rfl⟩
    have hy := apply_mem_codomain s.inj.1 (ZFSet.pair_mem_prod.mpr ⟨hx, hξ⟩)
    rcases (isOrdinal_aleph1In.mem hy).mem_trichotomous (isOrdinal_aleph1In.mem hα)
        with h' | h' | h'
    · exact ZFSet.mem_insert_of_mem _ h'
    · exact ZFSet.mem_insert_iff.mpr (.inl h')
    exact (h _ hy h' ⟨hx, ξ, hξ, rfl⟩).elim
  refine not_isCountableIn_aleph1In (M := V) (hasInjectionIn_trans h1 hv omega_mem
    ⟨f, hf, isInjection_of_apply_inj hff ?_⟩ (isCountableIn_of_mem_aleph1In hα'))
  intro ξ hξ η hη heq
  rw [he _ hξ, he _ hη] at heq
  exact (ZFSet.pair_inj.mp (s.inj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hx, hξ⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hx, hη⟩) heq)).2

end Schedule

/-- Independent schedules for vertices and localization, together with a diamond
sequence guessing sets of finite tuples. -/
structure Plan (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- Schedule of perfect trees for vertex construction. -/
  target : Schedule V (sacksP V)
  /-- Schedule of localization requests. -/
  job : Schedule V (jobs V)
  /-- Injection coding finite tuples of perfect trees into `ω₁`. -/
  code : ZFSet.{u}
  code_mem : code ∈ V
  inj : IsInjection (finSeqs (sacksP V)) (aleph1In V) code
  /-- Diamond sequence guessing subsets of `ω₁`. -/
  guess : ZFSet.{u}
  guess_mem : guess ∈ V
  correct : ∀ A ∈ powersetIn V (aleph1In V),
    IsStationaryIn V (ZFSet.sep (fun α ↦ apply guess α = A ∩ α) (aleph1In V))

/-- Diamond supplies the entire bookkeeping plan. -/
theorem exists_plan (h : DiamondIn V) : Nonempty (Plan V) := by
  have hc := diamondIn_implies_chIn h
  obtain ⟨s⟩ := Schedule.exists_schedule sacksP_mem (sacks_small hc)
  obtain ⟨t⟩ := Schedule.exists_schedule jobs_mem (jobs_small hc)
  obtain ⟨f, hf, hf'⟩ := tuples_small hc
  obtain ⟨g, hg, -, -, h⟩ := h
  exact ⟨⟨s, t, f, hf, hf', g, hg, h⟩⟩

end TopologyByExample.Forcing.CaptureVertices
