/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceCoordinates
public import TopologyByExample.OpenProblems.Resolved.CompleteDivergencePrefix

/-!
# Stem comparisons inside a generic filter

For A. Dow's *Compact C-closed spaces need not be sequential*, new points in a
second stem outside the first already pass all the first condition's tests,
by directedness. Equal bound decisions let us use the same encoding at the
merged coordinate.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote Promise

variable (W : Run.{u}) {p q a i j v β : ZFSet.{u}}

/-- The support is monotone under strengthening. -/
theorem supports (h : W.Q.Le p q) : dom q ⊆ dom p :=
  ((mem_fsIterLe_iff (W.B.index_subset W.B.index_top) aleph2In_mem).mp h).2.2.1

/-- The coordinate is a countable ordinal. -/
theorem code_mem (hp : p ∈ W.G) (h : β ∈ dom p) : apply p β ∈ W.O :=
  (Book.dom_apply W.B.index_top (W.generic.subset hp) h).1

/-- The two components of a promise code, using the specified enumeration. -/
def parts (e v : ZFSet.{u}) :=
  Classical.epsilon fun x : ZFSet.{u} × ZFSet.{u} ↦ At e v x.1 x.2

/-- Stem of a condition at the promise for a. -/
abbrev points (p a : ZFSet.{u}) := (parts (W.codes a) (apply p (W.last a))).1

/-- Protected heights of a condition at the promise for a. -/
abbrev levels (p a : ZFSet.{u}) := (parts (W.codes a) (apply p (W.last a))).2

/-- Decoding always succeeds. -/
theorem decode (a : ZFSet.{u}) (hv : v ∈ W.O) :
    At (W.codes a) v (parts (W.codes a) v).1 (parts (W.codes a) v).2 := by
  obtain ⟨s, -, H, -, h⟩ := (W.codes_spec a).decode hv
  exact Classical.epsilon_spec (p := fun x : ZFSet.{u} × ZFSet.{u} ↦ At (W.codes a) v x.1 x.2)
    ⟨(s, H), h⟩

/-- The two components are finite subsets of their domains. -/
theorem finite_parts (hp : p ∈ W.G) (h : W.last a ∈ dom p) :
    W.points p a ∈ b3FinSubsetsIn W.M.carrier (W.bound a) ∧
      W.levels p a ∈ b3FinSubsetsIn W.M.carrier W.O :=
  (W.codes_spec a).parts (W.decode _ (W.code_mem hp h))

/-- Stem points lie below the bound. -/
theorem points_sub (hp : p ∈ W.G) (h : W.last a ∈ dom p) :
    W.points p a ⊆ W.bound a :=
  ((mem_finSubsetsIn_iff (trans aleph1In_mem (W.bound_spec a).1)).mp
    (W.finite_parts hp h).1).1

/-- All protected levels are countable. -/
theorem levels_sub (hp : p ∈ W.G) (h : W.last a ∈ dom p) : W.levels p a ⊆ W.O :=
  ((mem_finSubsetsIn_iff aleph1In_mem).mp (W.finite_parts hp h).2).1

/-- A stronger member of the generic respects all earlier promises. -/
theorem strengthens (hp : p ∈ W.G) (hq : q ∈ W.G) (hle : W.Q.Le p q)
    (ha : a ∈ W.κ) (h : W.last a ∈ dom q) :
    Extends (W.R (W.r a)) (W.points p a) (W.levels p a) (W.points q a) (W.levels q a) :=
  (W.order ha (W.decode a (W.code_mem hp (W.supports hle h)))
    (W.decode a (W.code_mem hq h))).mp (W.compare hp hle (W.last_mem ha) h)

/-- The exits that the second stem adds to the first already pass the first tests. -/
theorem cross (hp : p ∈ W.G) (hq : q ∈ W.G) (ha : a ∈ W.κ)
    (h : W.last a ∈ dom p) (h' : W.last a ∈ dom q)
    (hi : i ∈ W.points q a) (hn : i ∉ W.points p a) (hj : j ∈ W.levels p a) :
    W.passes a i j := by
  obtain ⟨t, ht, htp, htq⟩ := W.generic.directed hp hq
  exact (W.strengthens ht hp htp ha h).2.2 i ((W.strengthens ht hq htq ha h').1 hi) hn j hj

/-- All levels from both conditions can be recorded with the second stem. -/
theorem combine (hp : p ∈ W.G) (hq : q ∈ W.G)
    (h : W.last a ∈ dom p) (h' : W.last a ∈ dom q) :
    ∃ v ∈ W.O, At (W.codes a) v (W.points q a) (W.levels p a ∪ W.levels q a) := by
  apply (W.codes_spec a).code (W.finite_parts hq h').1
  have ho := aleph1In_mem (M := W.M.carrier)
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff ho).mp (W.finite_parts hp h).2
  obtain ⟨ht, hg⟩ := (mem_finSubsetsIn_iff ho).mp (W.finite_parts hq h').2
  exact (mem_finSubsetsIn_iff ho).mpr
    ⟨fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (hs ·) (ht ·), finite_union hf hg⟩

/-- A changed generic with the same bound still uses the old enumeration. -/
theorem new_order (H : W.Alternative) (ha : a ∈ W.κ)
    (he : (W.change H).bound a = W.bound a) :
    Order (W.codes a) (W.B.rel (W.last_mem ha) (W.B.res H.val (W.last a)))
      ((W.change H).R ((W.change H).r a)) := by
  have hc : (W.change H).codes a = W.codes a := congrArg (apply W.D.E) he
  rw [← hc]
  exact (W.change H).order ha

end TopologyByExample.OpenProblems.Resolved.Dow.Run
