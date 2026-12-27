/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Action
public import TopologyByExample.Forcing.Capture.Frame.Traces.Sections
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Substitutions preserving the last coordinate

Extend a pattern by a new final variable. A witness for a section of the
inverse image maps to a witness for the original section. When the shorter
prefix is obtained by deleting an entry, a diagonal witness stays diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X H m n t u v w A D σ f : ZFSet.{u}}

/-- Equal inputs at the slots read by a pattern give equal outputs there. -/
theorem fills_same (hn : n ∈ V) (hσ : σ ∈ patterns m n H)
    (ht : Fills V m σ t u) (hv : Fills V m σ v w) (he : Same n t v) : Same m u w := by
  intro i hi
  have h := ht i hi
  have h' := hv i hi
  rcases mem_symbols.mp (apply_mem_codomain (ZFSet.mem_funs.mp hσ) hi)
      with ⟨j, hj, e⟩ | ⟨x, -, e⟩
  · rw [e, reads_slot (trans hn hj)] at h h'
    exact h.trans ((he _ hj).trans h'.symm)
  rw [e, reads_literal] at h h'
  exact h.trans h'.symm

/-- A pattern map on the prefix, passing through the final slot unchanged. -/
def Pass (V : Set ZFSet.{u}) [TransitiveModel V] (X m n σ f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (tuples V X (more n)) (tuples V X (more m)) f ∧
    ∀ t ∈ tuples V X (more n), Fills V m σ t (apply f t) ∧
      apply (apply f t) m = apply t n

/-- The relation between prefix patterns and their extended maps is definable. -/
theorem def_pass (hx : X ∈ V) (hm : m ∈ V) (hn : n ∈ V) :
    Definable2 V (Pass V X m n) := by
  have hu := tuples_mem _ hx _ (insert_mem hm hm)
  have ht := tuples_mem _ hx _ (insert_mem hn hn)
  unfold Pass more
  zfdef [def_fills hm]

/-- Every pattern on a prefix can be extended across the last slot. -/
theorem pass_exists (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hh : H ∈ V) (hs : H ⊆ X) (hσ : σ ∈ patterns m n H) :
    ∃ f ∈ V, Pass V X m n σ f ∧ Readable V X (more m) (more n) f := by
  have h' := isFunc_mono_right (ZFSet.mem_funs.mp hσ)
    (symbols_mono (old_index n) (show H ⊆ H from fun _ h ↦ h))
  have hi : slot n ∈ symbols (more n) H := slot_mem (ZFSet.mem_insert _ _)
  have ha := ZFSet.mem_funs.mpr (append_func h' hi)
  obtain ⟨f, hf, h⟩ := acts_exists hx (ZFSet.omega_succ hm) (ZFSet.omega_succ hn) hh hs ha
  have hnv := trans (omega_mem (M := V)) (ZFSet.omega_succ hn)
  refine ⟨_, hf, ⟨h.1, fun t ht ↦ ⟨fun i hii ↦ ?_, ?_⟩⟩, h.readable hx hnv ha⟩
  · have hr := h.2 _ ht _ (old_index _ hii)
    rwa [old_append h' hi hii] at hr
  have hr := h.2 _ ht _ (ZFSet.mem_insert _ _)
  rwa [last_append h' hi, reads_slot (trans omega_mem hn)] at hr

/-- Compression of the prefix reconstructs the whole tuple under the extended map. -/
theorem Pass.recover (h : Pass V X m n σ f) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (hσ : σ ∈ patterns m n H)
    (ht : t ∈ tuples V X (more m)) (hu : u ∈ tuples V X n)
    (he : Fills V m σ u (restrict t m)) :
    ∃ v ∈ tuples V X (more n), apply f v = t ∧ Same n v u := by
  have htf := (mem_tuples hx (ZFSet.omega_succ hm)).mp ht
  have huf := (mem_tuples hx hn).mp hu
  have hx' := apply_mem_codomain htf (ZFSet.mem_insert _ _)
  let v := append n u (apply t m)
  have hv : v ∈ tuples V X (more n) :=
    (mem_tuples hx (ZFSet.omega_succ hn)).mpr (append_func huf hx')
  have hvu : Same n v u := fun _ hi ↦ old_append huf hx' hi
  have hh := h.2 v hv
  refine ⟨v, hv, eq_of_apply_eq ((mem_tuples hx (ZFSet.omega_succ hm)).mp
    (apply_mem_codomain h.1 hv)) htf ?_, hvu⟩
  intro i hi
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  · exact hh.2.trans (last_append huf hx')
  exact (fills_same (trans omega_mem hn) hσ hh.1 he hvu _ hi).trans
    (read_restrict htf (old_index _) hi)

/-- A witness for a section of the inverse image supplies a witness after compression. -/
theorem Pass.found (h : Pass V X m n σ f) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (hσ : σ ∈ patterns m n H)
    (ht : t ∈ tuples V X (more m)) (ha : t ∈ A) (hu : u ∈ tuples V X n)
    (he : Fills V m σ u (restrict t m))
    (hr : ∀ j ∈ n, ∃ i ∈ m, apply u j = apply (restrict t m) i)
    (hh : Hits n (pre (tuples V X (more n)) f A) D) : Found m A D t := by
  obtain ⟨v, hv, hvt, hvu⟩ := h.recover hx hm hn hσ ht hu he
  obtain ⟨w, hw, hwv, hd⟩ := hh v (ZFSet.mem_sep.mpr ⟨hv, hvt.symm ▸ ha⟩)
  obtain ⟨hw, ha'⟩ := ZFSet.mem_sep.mp hw
  obtain ⟨hf, hlast⟩ := h.2 _ hw
  refine ⟨_, ha', ?_, ?_⟩
  · rw [← hvt]
    exact fills_same (trans omega_mem hn) hσ (h.2 _ hv).1 hf hwv
  rw [hlast]
  rcases hd with hd | ⟨j, hj, hd⟩
  · exact .inl hd
  obtain ⟨i, hi, he⟩ := hr _ hj
  have htf := (mem_tuples hx (ZFSet.omega_succ hm)).mp ht
  exact .inr ⟨i, hi, hd.trans ((hvu _ hj).trans (he.trans (read_restrict htf (old_index _) hi)))⟩

end TopologyByExample.Forcing.CaptureTraces
