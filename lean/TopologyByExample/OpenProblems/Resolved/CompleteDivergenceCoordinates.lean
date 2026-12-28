/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceInvariant
public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceMerge

/-!
# Coordinates and actual comparisons

For the block iteration following A. Dow's *Compact C-closed spaces need not be
sequential*, express comparisons in the prefix generic by the full model's
pass relation. This lets the same recursion be used for all generics in a merge.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote

variable (W : Run.{u}) {a d i j v γ p q : ZFSet.{u}}

/-- Length of the book. -/
abbrev κ := aleph2In W.M.carrier

/-- Full iteration order. -/
abbrev Q := W.B.poset W.B.index_top

/-- A second generic for the same forcing. -/
abbrev Alternative := {H : Set ZFSet.{u} // IsGeneric W.Q H}

/-- The same data with the given new generic. -/
def change (H : W.Alternative) : Run.{u} := { W with G := H.val, generic := H.property }

/-- Branch of the block. -/
abbrev r (a : ZFSet.{u}) := W.D.S.branch W.B W.G a

/-- First matching slot for this level of the block's branch. -/
abbrev L (a j : ZFSet.{u}) := W.label (W.r a) j

/-- Branch bit in the current model. -/
abbrev T (a j : ZFSet.{u}) := bit (W.r a) j

/-- Test at this branch. -/
abbrev passes (a i j : ZFSet.{u}) := ZFSet.pair i j ∈ W.R (W.r a)

/-- Promise coordinate of a block. -/
abbrev last (a : ZFSet.{u}) := slot W.O a W.O

/-- A promise coordinate is below the end of the iteration. -/
theorem last_mem (ha : a ∈ W.κ) : W.last a ∈ W.κ := slot_mem ha (ZFSet.mem_insert _ _)

/-- The bound of the block as read in the final generic. -/
def bound (a : ZFSet.{u}) :=
  Classical.epsilon fun d ↦ d ∈ W.O ∧ Limit W.O W.D.S.f W.g a d

/-- The actual bound satisfies the schedule in the full model. -/
theorem bound_spec (a : ZFSet.{u}) :
    W.bound a ∈ W.O ∧ Limit W.O W.D.S.f W.g a (W.bound a) :=
  Classical.epsilon_spec (exists_limit (omega_subset_aleph1In ZFSet.omega_zero))

/-- Restricting to any sufficiently long initial segment preserves the bound. -/
theorem limit_res (ha : a ∈ W.κ) (hγ : γ ∈ W.κ) (hs : a ⊆ γ) :
    Limit W.O W.D.S.f (genericSet (W.B.poset (W.B.index_lt hγ)) (W.B.res W.G γ)) a d ↔
      Limit W.O W.D.S.f W.g a d := by
  have hk := Book.res_generic W.B.index_top (W.B.index_lt hγ)
    (W.B.index_subset (W.B.index_lt hγ)) W.generic
  have he (x : ZFSet.{u}) : Chosen W.O W.D.S.f
      (genericSet (W.B.poset (W.B.index_lt hγ)) (W.B.res W.G γ)) a x ↔
      Chosen W.O W.D.S.f W.g a x := by
    refine and_congr_right fun _ ↦ forall_congr' fun y ↦ imp_congr_right fun hy ↦ ?_
    rw [W.D.S.column_iff (W.B.index_lt hγ) hk ha hy 1,
      W.D.S.column_iff W.B.index_top W.generic ha hy 1, Schedule.entry, Schedule.entry,
      Book.res_res (W.B.index_lt hγ) (W.B.index_lt ha) hs]
  exact or_congr (he d) (and_congr_right fun _ ↦ not_congr (exists_congr fun x ↦
    and_congr_right fun _ ↦ he x))

/-- The table used at this promise. -/
abbrev codes (a : ZFSet.{u}) := apply W.D.E (W.bound a)

/-- Its enumeration is onto the appropriate pairs. -/
theorem codes_spec (a : ZFSet.{u}) :
    Promise.Codes W.M.carrier W.O (W.bound a) (W.codes a) :=
  W.D.promise _ (W.bound_spec a).1

/-- The stage order tests exactly the full-model pass relation. -/
theorem order (ha : a ∈ W.κ) :
    Promise.Order (W.codes a) (W.B.rel (W.last_mem ha) (W.B.res W.G (W.last a))) (W.R (W.r a)) := by
  have hγ := W.last_mem ha
  have hk := Book.res_generic W.B.index_top (W.B.index_lt hγ)
    (W.B.index_subset (W.B.index_lt hγ)) W.generic
  have hs := W.B.subset_of_mem (W.B.index_lt hγ) (after ha isOrdinal_aleph1In)
  have hl := (W.limit_res ha hγ hs).mpr (W.bound_spec a).2
  have h := W.runs.order uniform ha hγ rfl hk (W.bound_spec a).1 hl
  intro p s H q t J hp hq
  have hd := trans (aleph1In_mem (M := W.M.carrier)) (W.bound_spec a).1
  have h1 := ((mem_finSubsetsIn_iff hd).mp ((W.codes_spec a).parts hp).1).1
  have h2 := ((mem_finSubsetsIn_iff aleph1In_mem).mp ((W.codes_spec a).parts hq).2).1
  refine (h hp hq).trans (and_congr_right fun _ ↦ and_congr_right fun _ ↦
    forall_congr' fun i ↦ imp_congr_right fun hi ↦ imp_congr_right fun _ ↦
      forall_congr' fun j ↦ imp_congr_right fun hj ↦ ?_)
  have hi' := isOrdinal_aleph1In.isTransitive _ (W.bound_spec a).1 (h1 hi)
  exact (tests_iff hi' (h2 hj)).trans (agrees W.D W.generic a ha rfl _ hγ rfl hk
    i hi' j (h2 hj))

/-- A comparison in the iteration holds at each coordinate in its actual prefix. -/
theorem compare (hp : p ∈ W.G) (hle : W.Q.Le p q) (hγ : γ ∈ W.κ) (h : γ ∈ dom q) :
    ZFSet.pair (apply p γ) (apply q γ) ∈ W.B.rel hγ (W.B.res W.G γ) := by
  have H := W.B.index_lt hγ
  have hs := W.B.index_subset H
  have hk := Book.res_generic W.B.index_top H hs W.generic
  have hr := Book.restrict_mem_res W.B.index_top H hs W.generic hp
  obtain ⟨hp', hq, hsub, hh⟩ := (mem_fsIterLe_iff (W.B.index_subset W.B.index_top)
    (W.B.index_mem W.B.index_top)).mp hle
  have hv := (Book.dom_apply W.B.index_top hp' (hsub h)).1
  have hw := (Book.dom_apply W.B.index_top hq h).1
  exact (fsNameMem_iff_forall_generic W.M W.B.mem W.B.func H (W.B.name_mem hγ)
    (hk.subset hr) hv hw).mp (hh _ h (W.runs.good uniform hγ)) _ hk hr

end TopologyByExample.OpenProblems.Resolved.Dow.Run
