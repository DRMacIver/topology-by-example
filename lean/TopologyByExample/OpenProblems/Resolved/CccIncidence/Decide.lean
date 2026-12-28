/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.CohenSymmetry.Sequence
public import TopologyByExample.Forcing.OpenColouring.Statement
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Closed

/-!
# Deciding all countable closures under CH

At each ordinal decide the closure of a countable set and remove a
closed neighbourhood of the ordinal itself. Positivity is preserved
by first deciding the closure and then removing one basic set.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace BasicSpace

variable {D A B U W K S F H E a c f g x y w α β γ δ κ : ZFSet.{u}}

open SpaceData

/-- The requirements at one stage of the descending recursion. -/
def Requirement (V : Set ZFSet.{u}) [TransitiveModel V] (D E α g K : ZFSet.{u}) : Prop :=
  Positive V D K ∧
  (∀ β ∈ α, ∀ S ∈ sections V, ZFSet.pair β S ∈ g → K ⊆ S) ∧
  α ∉ K ∧ (∃ U ∈ D, α ∈ U ∧ ∀ y ∈ K, Miss D U y) ∧
  ∀ A ∈ cntSubsetsIn V (aleph1In V), ZFSet.pair α A ∈ E →
    (∀ x ∈ K, Miss D A x) ∨ ∀ x ∈ K, ¬ Miss D A x

/-- Definability of the recursion over the given model. -/
theorem def_requirement (hv : D ∈ V) (he : E ∈ V) : Definable3 V (Requirement V D E) := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hs : sections V ∈ V := sections_mem
  have ht := cntSubsetsIn_mem h1
  have hu := finSubsetsIn_mem hv
  unfold Requirement Positive Shut Big Miss
  zfdef

/-- At a stage with a positive base below it the requirements can be met. -/
theorem next_set (h : BasicSpace V D) (hv : D ∈ V)
    (he : ZFSet.IsFunc (aleph1In V) (cntSubsetsIn V (aleph1In V)) E)
    (ha : α ∈ aleph1In V) (hg : ZFSet.IsFunc α (sections V) g)
    (hp : Positive V D (meet (aleph1In V) α g)) :
    ∃ K ∈ sections V, Requirement V D E α g K := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  obtain ⟨S, hs, hm, hd⟩ := decide hv hp
    (trans (cntSubsetsIn_mem h1) (apply_mem_codomain he ha))
  obtain ⟨U, hu, hx, W, hw, hy⟩ := h.shrink _ ha
  have hw' : ({W} : ZFSet.{u}) ∈ finSubsetsIn V D :=
    (mem_finSubsetsIn_iff hv).mpr ⟨fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hw, by simp⟩
  obtain ⟨K, hk, hks, ht⟩ := remove hv hs hw'
  have hu' (x) (h : x ∈ K) : Miss D U x :=
    hy x (((mem_powersetIn h1).mp hk.1).2 h) (ht _ h W (ZFSet.mem_singleton.mpr rfl))
  refine ⟨K, hk.1, hk, ?_, ?_, ⟨U, hu, hx, hu'⟩, ?_⟩
  · intro β hb R _ hr x h
    rw [← apply_eq_of_mem (isFunction_of_isFunc hg) hr]
    exact ((mem_meet hg).mp (hm (hks h))).2 _ hb
  · intro h
    obtain ⟨B, _, hB, h'⟩ := hu' _ h
    exact h' _ hB hx
  intro A _ hA
  rw [← apply_eq_of_mem (isFunction_of_isFunc he) hA]
  exact hd.imp (fun h _ hx ↦ h _ (hks hx)) fun h _ hx ↦ h _ (hks hx)

/-- A decreasing list deciding the closures of all sets in an enumeration. -/
theorem descent (h : BasicSpace V D) (hv : D ∈ V) (he : E ∈ V)
    (hef : ZFSet.IsFunc (aleph1In V) (cntSubsetsIn V (aleph1In V)) E) :
    ∃ g ∈ V, ZFSet.IsFunc (aleph1In V) (sections V) g ∧ ∀ α ∈ aleph1In V,
      Requirement V D E α (restrict g α) (apply g α) := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hs : sections V ∈ V := sections_mem
  obtain ⟨g, hg, hf, hstep⟩ := exists_recursion_of_definable h1 isOrdinal_aleph1In hs
    ((mem_powersetIn h1).mpr ⟨h1, fun _ h ↦ h⟩) (def_requirement hv he)
  refine ⟨g, hg, hf, fun α ha ↦ ?_⟩
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    have has := isOrdinal_aleph1In.isTransitive _ ha
    have hr := CohenSymmetry.restrict_func hf has
    have hg' := restrict_mem hg (trans h1 ha)
    have heq {i} (hi : i ∈ α) : apply (restrict g α) i = apply g i :=
      apply_eq_of_mem (isFunction_of_isFunc hr) (pair_mem_restrict.mpr ⟨edge hf (has hi), hi⟩)
    have hp (i) (hi : i ∈ α) : Positive V D (apply (restrict g α) i) := by
      rw [heq hi]
      exact (ih _ hi (has hi)).1
    have hcl := fun i hi ↦ (hp i hi).2.1
    apply hstep _ ha
    refine h.next_set hv hef ha hr ⟨meet_mem (trans h1 ha) hg' hr, shut_meet hr hcl,
      h.big_meet hv ha hg' hr hcl (fun i hi ↦ (hp i hi).2.2) ?_⟩
    intro i hi j hj hij
    rw [heq hi, heq hj]
    exact (ih j hj (has hj)).2.1 i hij _ (apply_mem_codomain hf (has hi))
      (pair_mem_restrict.mpr ⟨edge hf (has hi), hij⟩)

/-- Under CH all countable sets appear in an internal list of length ω₁. -/
theorem enumeration (hc : CHIn V) :
    HasSurjectionIn V (aleph1In V) (cntSubsetsIn V (aleph1In V)) := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  exact hasSurjectionIn_of_hasInjectionIn (cntSubsetsIn_mem h1) h1
    ((mem_cntSubsetsIn h1).mpr ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩)
    (oca_ch_cntSubsets_aleph1_inj hc)

end BasicSpace

end TopologyByExample.Forcing.ENS
