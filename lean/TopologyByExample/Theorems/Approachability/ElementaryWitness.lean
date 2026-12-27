/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Witnesses
public import TopologyByExample.Theorems.Approachability.InitialSegment

/-!
# Finding a witness for a definable property inside an elementary substructure

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {T : Type} [LinearOrder T] {M : Frame T} {H : Set T}

/-- The variable ranging over the full structure. -/
def variableOf (M : Frame T) : M.carrier → T := Subtype.val

theorem Elementary.witness (h : Elementary M H) (hs : H ⊆ M.carrier)
    {p : List T} (hp : Inside H p) {P : T → Prop}
    (he : Reads (fun _ ↦ M) (variableOf M :: constants M.carrier p)
      (fun i ↦ P i.val))
    {x} (hx : x ∈ M.carrier) (hh : P x) : ∃ y ∈ H, P y := by
  obtain ⟨q, hq⟩ := he
  have hr (y) (hy : y ∈ M.carrier) : q.eval M (y :: p) ↔ P y := by
    simpa only [values_cons, values_constants, variableOf] using hq ⟨y, hy⟩
  have hu : (Query.ex q).eval M p := ⟨x, hx, (hr _ hx).mpr hh⟩
  obtain ⟨y, hy, hg⟩ := (h _ _ hp).mp hu
  exact ⟨y, hy, (hr _ (hs hy)).mp ((h q _ (inside_cons.mpr ⟨hy, hp⟩)).mpr hg)⟩

theorem Elementary.unique (h : Elementary M H) (hs : H ⊆ M.carrier)
    {p : List T} (hp : Inside H p) {P : T → Prop}
    (he : Reads (fun _ ↦ M) (variableOf M :: constants M.carrier p)
      (fun i ↦ P i.val))
    {x y} (hx : x ∈ M.carrier) (hh : P x) (hy : y ∈ H)
    (hu : ∀ z ∈ H, P z → z = y) : x = y := by
  by_contra hn
  let v := variableOf M :: constants M.carrier (y :: p)
  have hg : Reads (fun _ ↦ M) v (fun i ↦ P i.val ∧ ¬ i.val = y) := by
    have he' := he.mono (v := v) (by simp [v, constants])
    have hy' : (fun _ : M.carrier ↦ y) ∈ v := by simp [v, constants]
    exact he'.and (read_eq (x := variableOf M) List.mem_cons_self hy').neg
  obtain ⟨z, hz, hpz, h'⟩ := h.witness hs (inside_cons.mpr ⟨hy, hp⟩)
    (P := fun z ↦ P z ∧ ¬ z = y) hg hx ⟨hh, hn⟩
  exact h' (hu z hz hpz)

end TopologyByExample.Approachability
