/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.ReadingCodes

/-!
# Coding all bounded pieces of a computed graph

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch Expr CantorColouring Cardinal Order

variable {T L : Type} [LinearOrder T] [LinearOrder L] {R : Ground T}
    {s : Scale T L} {M : Frame T} {D : ℕ → Query} {a : L}
    {p : List T} {r : Reading T L} {e : Sketch}

theorem Recorded.graphCode (h : Recorded M s r) (g : System R M)
    (ha : Admissible R M D) (hk : s.keys ⊆ Iic R.bound)
    {d : L} (hd : s.start < d) (hl : d < s.top) {c : T} (hc : c ∈ M.carrier)
    (hb : R.bound ≤ c) (hp : Inside (Iic c) p) (he : e.width = r.arity) :
    GraphCode R s.keys e.arity (encoded M D p r e s d c) := by
  intro A x v hx _ hv
  let P (i : A) w := e.Run M D (Iic c) p (values v i) w ∧ r.graph w (s.decode d (x i))
  have ht : Coded R (x :: v) (fun i ↦ ∃ w, w.length = e.width ∧ Inside (Iic c) w ∧ P i w) := by
    apply coded_exs (g.sub hc) (P := P)
    intro B f w hw hi
    let z := w ++ (x :: v).map (· ∘ f)
    have hu : Ranges (Iic R.bound) (x :: v) :=
      fun i ↦ inside_cons.mpr ⟨hk (hx i), hv i⟩
    have hz : Ranges (Iic c) z := Ranges.append hi
      ((hu.comp f).mono (Iic_subset_Iic.mpr hb))
    have hs : w ⊆ z := List.subset_append_left _ _
    have h' : Extends (x :: v) f z := List.subset_append_right _ _
    have hy := h.read_code g hd hl hc hz (h'.mem List.mem_cons_self)
      (fun i ↦ hx (f i)) hs (hw.trans he)
    have hd' : Coded R z (fun i ↦ e.Run M D (Iic c) p (values v (f i)) (values w i)) := by
      apply Coded.params (p := p) (hp.mono fun _ h ↦ R.lower h (g.sub hc))
      have hm := hz.append (ranges_constants B hp)
      have hv' := h'.sub (w := v) (by simp)
      apply (code_run ha hc hm e (List.subset_append_right _ _)
        (fun _ hx ↦ List.mem_append_left _ (hv' hx))
        (fun _ hx ↦ List.mem_append_left _ (hs hx))).congr
      intro i
      rw [values_constants, values_map]
    exact hd'.and hy
  exact ht.congr fun _ ↦ ⟨fun ⟨w, _, hi, he⟩ ↦ ⟨w, hi, he⟩,
    fun ⟨w, hi, h, hy⟩ ↦ ⟨w, h.shape.2, hi, h, hy⟩⟩

end TopologyByExample.Approachability
