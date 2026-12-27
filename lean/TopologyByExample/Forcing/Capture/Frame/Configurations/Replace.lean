/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Fresh
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Occurs
public import TopologyByExample.Forcing.Capture.Frame.Configurations.SwapCode

/-!
# Replacement by fresh constants

For a distinguished vertex, list the rest of the support and put that
vertex last. The common section witnesses replace the last entry while
preserving any given test. Applying this to a pair gives the required
section property on configurations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

open Capture.Trace (Unary Binary Constants unpack unpack_pair)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S A n t u y d a : ZFSet.{u}}

/-- Changing just the fresh last variable acts by a transposition. -/
theorem moves_last (ht : Fresh n t) (hu : Fresh n u) (he : Same n t u)
    (hy : apply t n = y) : Moves (more n) y (apply u n) t u := by
  subst y
  intro i hi
  rw [exchanged_iff]
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  · simp only [exchange, ite_true]
  have h₁ := (ht _ hi).symm
  have h₂ : apply t i ≠ apply u n := fun h ↦ hu _ hi (h.symm.trans (he _ hi))
  simp only [exchange, ite_eq_right h₁, ite_eq_right h₂, he _ hi]

namespace Base

variable (h : Base V X S)
include h

/-- A presentation with a prescribed last vertex and no repeated occurrence
of that vertex in the prefix. -/
theorem last_cover (ha : a ∈ S) (hy : y ∈ X) :
    ∃ n ∈ ZFSet.omega.{u}, ∃ f ∈ charts V X S (more n), ∃ t ∈ tuples V X (more n),
      Fresh n t ∧ apply t n = y ∧ apply f t = a ∧
        ∀ x ∈ supp X a, x = y ∨ ∃ i ∈ n, apply t i = x := by
  obtain ⟨k, g, -, he⟩ := enumerate (show (supp X a \ {y}).Finite from (h.finite ha).sdiff)
  have hg (i) : g i ∈ supp X a ∧ g i ≠ y :=
    show g i ∈ supp X a \ {y} from he ▸ Set.mem_range_self i
  have hp := tuple_func fun i ↦ h.atom ha (hg i).1
  have hn := zfNat_mem_omega.{u} k
  let t := append (zfNat k) (zfFinSeq k g) y
  have ht : t ∈ tuples V X (more (zfNat k)) :=
    (mem_tuples h.mem_X (ZFSet.omega_succ hn)).mpr (append_func hp hy)
  have hlast : apply t (zfNat k) = y := last_append hp hy
  have hold (i : Fin k) : apply t (zfNat i.val) = g i :=
    (old_append hp hy (index_mem i)).trans (tuple_apply _ _)
  have hs : ∀ x ∈ supp X a, x = y ∨ ∃ i ∈ zfNat.{u} k, apply t i = x := by
    intro x hx
    refine or_iff_not_imp_left.mpr fun hxy ↦ ?_
    have hh : x ∈ Set.range g := by rw [he]; exact ⟨hx, hxy⟩
    obtain ⟨i, rfl⟩ := hh
    exact ⟨_, index_mem i, hold i⟩
  obtain ⟨f, hf, hv⟩ := h.chart_at (ZFSet.omega_succ hn) ht ha fun x hx ↦ by
    rcases hs _ hx with rfl | ⟨i, hi, h⟩
    · exact ⟨_, ZFSet.mem_insert _ _, hlast⟩
    exact ⟨_, old_index _ hi, h⟩
  refine ⟨_, hn, _, hf, _, ht, fun i hi ↦ ?_, hlast, hv, hs⟩
  obtain ⟨i, rfl⟩ := index_cases hi
  rw [hlast, hold]
  exact (hg i).2.symm

/-- Substitute a fresh member of the enlarged collection of constants. -/
theorem substitute (hsec : Sections V X) (D : ZFSet.{u})
    (hd : Constants V X (tests V X S) D) (R : ZFSet.{u} → Prop)
    (hr : Unary S (tests V X S) R) :
    ∃ E, Constants V X (tests V X S) E ∧ D ⊆ E ∧
      ∀ a ∈ S, ∀ y ∈ X, y ∉ E → R a → ∃ d ∈ E, d ∉ supp X a ∧ R (swap X y d a) := by
  obtain ⟨C, hc, hs, hcnt, hw⟩ := h.all_witnesses hsec hr.test
  have hv := h.test_mem hd.test
  have he : Constants V X (tests V X S) (D ∪ C) :=
    h.constants (union_mem hv hc)
      (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hd.sub h) (fun h ↦ hs h))
      (isCountableIn_union hv hc hd.count hcnt)
  refine ⟨_, he, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun a ha y hy hn hr ↦ ?_⟩
  obtain ⟨n, hn', f, hf, t, ht, ht', hty, hfa, hsup⟩ := h.last_cover ha hy
  obtain ⟨u, hu, htu, hd, hu', he⟩ := hw _ hn' _ hf _ ht ht'
    (hfa.symm ▸ (show a ∈ ZFSet.sep R S from ZFSet.mem_sep.mpr ⟨ha, hr⟩))
  have hdc := ZFSet.mem_union.mpr (show apply u n ∈ D ∨ apply u n ∈ C from .inr hd)
  have hne : apply u n ≠ y := fun e ↦ hn (e ▸ hdc)
  refine ⟨_, hdc, fun hx ↦ ?_, ?_⟩
  · obtain ⟨i, hi, h⟩ := (hsup _ hx).resolve_left hne
    exact hu' i hi (h.symm.trans (htu _ hi))
  have hmove := h.move_chart (ZFSet.omega_succ hn') hf ht hu (moves_last ht' hu' htu hty)
  rw [hfa] at hmove
  rw [swap_eq hy (hs hd), hmove]
  exact (ZFSet.mem_sep.mp he).2

/-- A supply of constants meeting every fresh section of a binary test. -/
theorem sections (hsec : Sections V X) (D : ZFSet.{u}) (hd : Constants V X (tests V X S) D)
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (hr : Binary S (tests V X S) R) :
    ∃ E, Constants V X (tests V X S) E ∧ D ⊆ E ∧
      ∀ a ∈ S, ∀ y ∈ X, y ∉ supp X a → R a y → ∃ d ∈ E, d ∉ supp X a ∧ R a d := by
  obtain ⟨E, he, hs, h'⟩ := h.substitute hsec D hd _ (hr.test.unary (h.algebra hsec))
  refine ⟨_, he, hs, fun a ha y hy hn hR ↦ ?_⟩
  by_cases hye : y ∈ E
  · exact ⟨_, hye, hn, hR⟩
  have hyv := h.vertex hy
  obtain ⟨d, hd, hf, hr⟩ := h' _ (h.domain.pair ha hyv) _ hy hye (by
    simp only [unpack_pair]; exact hR)
  have hd' : d ∉ supp X a := fun h₁ ↦ hf (by rw [h.pair ha hyv]; exact .inl h₁)
  refine ⟨_, hd, hd', ?_⟩
  rw [swap_eq hy (he.sub hd), h.move_pair y d ha hyv, h.fixed ha hn hd', move_atom hy,
    unpack_pair] at hr
  simpa only [exchange, ite_true] using hr

end Base

end TopologyByExample.Forcing.CaptureFrame
