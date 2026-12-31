/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.Requests
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# The refined graph and its puncture

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

/-- Keep the end and one point of the strip for each realised requirement. -/
inductive Space where
  /-- The end of the strip. -/
  | apex
  /-- The point chosen for a requirement. -/
  | node (i : Index)

open Space

/-- The natural condensation onto a subspace of the compactified strip. -/
def j : Space → Ambient
  | apex => endPoint
  | node i => e (entry i).point

/-- The designated pair of sequences at each point. -/
def seq : Space → Bool → ℕ → Ambient
  | apex => fun _ ↦ topSeq
  | node i => (entry i).seq

theorem j_injective : Injective j := by
  rintro (_ | i) (_ | k) h
  · rfl
  · exact (e_ne _ h).elim
  · exact (e_ne _ h.symm).elim
  exact congrArg node (unique_label (congrArg Prod.fst (e_open.injective h)))

theorem seq_mark (x : Space) (b : Bool) (n : ℕ) : seq x b n ∈ marks := by
  cases x with
  | apex => exact topSeq_mark _
  | node i => exact (entry i).marked _ _

theorem j_unmarked (x : Space) : j x ∉ marks := by
  cases x with
  | apex => exact marks_no_end
  | node i => exact (entry i).unmarked

instance : TopologicalSpace Space := topology j seq

instance : Nonempty Space := ⟨apex⟩

theorem trace : Trace j seq where
  injective := j_injective
  away x b n := by
    rintro ⟨y, hy⟩
    exact j_unmarked y (hy.symm ▸ seq_mark x b n)
  tend x b := by
    cases x with
    | apex => exact topSeq_tend
    | node i => exact (entry i).tends b
  opens _ := Iff.rfl

instance : T2Space Space := T2Space.of_injective_continuous j_injective trace.continuous

/-- The label map is a continuous injection on the punctured space. -/
theorem separated : IsTotallySeparated ({apex}ᶜ : Set Space) := by
  rintro (_ | i) hi (_ | k) hk hne
  · exact (hi rfl).elim
  · exact (hi rfl).elim
  · exact (hk rfl).elim
  have hn : label i ≠ label k := unique_label.ne fun h ↦ hne (congrArg node h)
  obtain ⟨n, hd⟩ := not_forall.mp fun h ↦ hn (funext h)
  let f (x : Strip) := x.1 n
  have hc : Continuous f := (continuous_apply n).comp continuous_fst
  let U := f ⁻¹' {label i n}
  have hu : IsOpen U := (isOpen_discrete _).preimage hc
  have hv : IsOpen Uᶜ := (isClosed_singleton.preimage hc).isOpen_compl
  refine ⟨_, _, (e_open.isOpenMap U hu).preimage trace.continuous,
    (e_open.isOpenMap Uᶜ hv).preimage trace.continuous,
    mem_image_of_mem e (show (entry i).point ∈ U from rfl),
    mem_image_of_mem e (show (entry k).point ∈ Uᶜ from Ne.symm hd), ?_, ?_⟩
  · rintro (_ | t) ht
    · exact (ht rfl).elim
    by_cases hm : (entry t).point ∈ U
    · exact Or.inl (mem_image_of_mem e hm)
    exact Or.inr (mem_image_of_mem e (show (entry t).point ∈ Uᶜ from hm))
  apply disjoint_left.mpr
  rintro x ⟨p, hp, he⟩ ⟨q, hq, he'⟩
  exact hq (e_open.injective (he.trans he'.symm) ▸ hp)

end TopologyByExample.SequenceApex
