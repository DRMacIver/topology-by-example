/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.LeafBundle006

/-!
# A countable F-space that is not basically disconnected

Take the natural numbers as isolated points, another isolated point `s`, and a point `z` whose
neighbourhoods contain `s` and a member of a free ultrafilter. Real functions agree at `z` and
`s`. Of two disjoint cozero sets one is clopen, so the space is an F-space. The natural numbers
form a cozero set whose closure contains `z` and not `s`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UltrafilterPoint

private def Space : Type := ℕ ⊕ Bool

private def z : Space := .inr true
private def s : Space := .inr false
private def pt (n : ℕ) : Space := .inl n

private instance : Countable Space := inferInstanceAs (Countable (ℕ ⊕ Bool))

private instance : TopologicalSpace Space where
  IsOpen U := z ∈ U → s ∈ U ∧ pt ⁻¹' U ∈ hyperfilter ℕ
  isOpen_univ := fun _ ↦ ⟨trivial, univ_mem⟩
  isOpen_inter _ _ hU hV := fun h ↦
    ⟨⟨(hU h.1).1, (hV h.2).1⟩, inter_mem (hU h.1).2 (hV h.2).2⟩
  isOpen_sUnion _ hS := fun ⟨U, hU, h⟩ ↦ ⟨⟨U, hU, (hS U hU h).1⟩,
    mem_of_superset (hS U hU h).2 fun _ hn ↦ ⟨U, hU, hn⟩⟩

private theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ (z ∈ U → s ∈ U ∧ pt ⁻¹' U ∈ hyperfilter ℕ) := Iff.rfl

private theorem isOpen_of_not_mem {U : Set Space} (h : z ∉ U) : IsOpen U :=
  isOpen_iff.mpr fun h' ↦ (h h').elim

private theorem apply_eq {f : Space → ℝ} (hf : Continuous f) : f z = f s := by
  by_contra h
  have := (isOpen_iff.mp (isOpen_compl_singleton.preimage hf : IsOpen (f ⁻¹' {f s}ᶜ)) h).1
  exact this rfl

/-- An open set containing neither `z` nor `s`, whose trace is small, is clopen. -/
private theorem isClopen_of_small {U : Set Space} (hz : z ∉ U) (hs : s ∉ U)
    (hU : pt ⁻¹' U ∉ hyperfilter ℕ) : IsClopen U :=
  ⟨⟨isOpen_iff.mpr fun _ ↦ ⟨hs, Ultrafilter.compl_mem_iff_notMem.mpr hU⟩⟩,
    isOpen_of_not_mem hz⟩

/-- Of two disjoint cozero sets one is clopen. -/
private theorem clopen_or {f g : Space → ℝ} (hf : Continuous f) (hg : Continuous g)
    (hd : Disjoint {x | f x ≠ 0} {x | g x ≠ 0}) :
    IsClopen {x | f x ≠ 0} ∨ IsClopen {x | g x ≠ 0} := by
  have hof : IsOpen {x | f x ≠ 0} := isOpen_compl_singleton.preimage hf
  have hog : IsOpen {x | g x ≠ 0} := isOpen_compl_singleton.preimage hg
  have key : ∀ {f g : Space → ℝ}, Continuous g → IsOpen {x | f x ≠ 0} →
      Disjoint {x | f x ≠ 0} {x | g x ≠ 0} → f z ≠ 0 → IsClopen {x | g x ≠ 0} := by
    intro f g hg hof hd hz
    have hgz : z ∉ {x | g x ≠ 0} := disjoint_left.mp hd hz
    refine isClopen_of_small hgz (fun h ↦ hgz ((apply_eq hg).trans_ne h)) fun h ↦ ?_
    obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem (inter_mem (isOpen_iff.mp hof hz).2 h)
    exact disjoint_left.mp hd hn hn'
  by_cases hfz : f z = 0
  · by_cases hgz : g z = 0
    · by_cases hF : pt ⁻¹' {x | f x ≠ 0} ∈ hyperfilter ℕ
      · refine Or.inr (isClopen_of_small (fun h ↦ h hgz)
          (fun h ↦ h ((apply_eq hg).symm.trans hgz)) fun h ↦ ?_)
        obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem (inter_mem hF h)
        exact disjoint_left.mp hd hn hn'
      · exact Or.inl (isClopen_of_small (fun h ↦ h hfz)
          (fun h ↦ h ((apply_eq hf).symm.trans hfz)) hF)
    · exact Or.inl (key hf hog hd.symm hgz)
  · exact Or.inr (key hg hof hd hfz)

private theorem fSpace : FSpace Space := by
  refine ⟨fun f g hd ↦ ?_⟩
  have hof : IsOpen {x | f x ≠ 0} := isOpen_compl_singleton.preimage f.continuous
  have hog : IsOpen {x | g x ≠ 0} := isOpen_compl_singleton.preimage g.continuous
  obtain h | h := clopen_or f.continuous g.continuous hd
  · rw [h.isClosed.closure_eq]
    exact hd.closure_right hof
  · rw [h.isClosed.closure_eq]
    exact hd.closure_left hog

private theorem isZeroSet_of_isClopen {U : Set Space} (hU : IsClopen U) :
    ZeroSets.IsZeroSet U := by
  classical
  refine ⟨Uᶜ.indicator 1, ?_, ?_⟩
  · exact (IsClopen.continuous_indicator hU.compl continuous_one)
  · ext x
    by_cases h : x ∈ U <;> simp [h]

private theorem zeroSetFSpace : ZeroSetFSpace Space := by
  refine ⟨?_⟩
  rintro U V ⟨f, hf, hU⟩ ⟨g, hg, hV⟩ hd
  have hU' : U = {x | f x ≠ 0} := by
    rw [← compl_compl U, ← hU]; rfl
  have hV' : V = {x | g x ≠ 0} := by
    rw [← compl_compl V, ← hV]; rfl
  subst hU' hV'
  obtain h | h := clopen_or hf hg hd
  · exact ⟨_, _, isZeroSet_of_isClopen h, isZeroSet_of_isClopen h.compl, subset_rfl,
      hd.subset_compl_left, disjoint_compl_right⟩
  · exact ⟨_, _, isZeroSet_of_isClopen h.compl, isZeroSet_of_isClopen h,
      hd.subset_compl_right, subset_rfl, disjoint_compl_left⟩

private theorem not_basicallyDisconnected : ¬ BasicallyDisconnectedSpace Space := by
  intro h
  let f : Space → ℝ := Sum.elim (fun n ↦ 1 / ((n : ℝ) + 1)) fun _ ↦ 0
  have hf : Continuous f := by
    refine continuous_def.mpr fun O hO ↦ isOpen_iff.mpr fun hz ↦ ⟨hz, ?_⟩
    have : ∀ᶠ n : ℕ in atTop, 1 / ((n : ℝ) + 1) ∈ O :=
      tendsto_one_div_add_atTop_nhds_zero_nat.eventually_mem (hO.mem_nhds hz)
    exact Nat.hyperfilter_le_atTop this
  have hc := h.out (range pt) ⟨f, hf, by
    ext x
    obtain n | b := x
    · exact ⟨fun h ↦ ((Nat.one_div_pos_of_nat (α := ℝ) (n := n)).ne' h).elim,
        fun h ↦ (h ⟨n, rfl⟩).elim⟩
    · exact ⟨fun _ ⟨n, h⟩ ↦ Sum.inl_ne_inr h, fun _ ↦ rfl⟩⟩
  have hz : z ∈ closure (range pt) := by
    refine mem_closure_iff.mpr fun O hO hzO ↦ ?_
    obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem (isOpen_iff.mp hO hzO).2
    exact ⟨_, hn, n, rfl⟩
  obtain ⟨x, hx, n, rfl⟩ := mem_closure_iff.mp (isOpen_iff.mp hc hz).1 {s}
    (isOpen_of_not_mem fun h ↦ Bool.noConfusion (Sum.inr_injective h)) rfl
  exact Sum.inl_ne_inr hx

open FrontierMined in
/-- An F-space with countable spread need not be basically disconnected. -/
theorem op11420 : RankedTriple0674 :=
  ⟨Space, inferInstance, not_basicallyDisconnected, ⟨fun s _ ↦ s.to_countable⟩, fSpace⟩

open FrontierMined in
/-- A ccc space in which disjoint cozero sets lie in disjoint zero sets need not be basically
disconnected. -/
theorem op11473 : RankedTriple0877 := by
  refine ⟨Space, inferInstance, not_basicallyDisconnected, fun S hS hd ↦ ?_, zeroSetFSpace⟩
  exact hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) fun s hs ↦ (hS s hs).2

open FrontierMined in
/-- A Rothberger F-space need not be basically disconnected. -/
theorem op11499 : RankedTriple0997 :=
  ⟨Space, inferInstance, not_basicallyDisconnected, fSpace, SatX3.wins_of_countable⟩

end TopologyByExample.OpenProblems.Resolved.UltrafilterPoint
