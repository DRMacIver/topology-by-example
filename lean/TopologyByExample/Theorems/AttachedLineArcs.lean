/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPointExamples
import all TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.EmbeddedArcs
import Mathlib.Tactic.TypeStar

/-!
# Arcs between attachment points

Over an infinite cofinite space, no arc can join distinct points of the zero
section. Its trace there would be finite and would equal its projection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AttachedLines

variable {X : Type*}

/-- A connected set meeting the zero section meets every line it visits at its root. -/
theorem root_mem [TopologicalSpace X] [T1Space X] {S : Set (AttachedLines X)}
    (h : IsPreconnected S) {a : X} (ha : zeroSection a ∈ S)
    {p : AttachedLines X} (hp : p ∈ S) : zeroSection p.base ∈ S := by
  by_contra hmiss
  let U := {q : AttachedLines X | q.base = p.base ∧ q.height ≠ 0}
  let V := base ⁻¹' {p.base}ᶜ
  have hu : IsOpen U := by
    refine open_iff.mpr ⟨?_, fun y ↦ ?_⟩
    · simp [U, preimage, zeroSection]
    · by_cases he : y = p.base
      · simpa [U, preimage, line, he, compl_def] using
          (isClosed_singleton (x := (0 : ℝ))).isOpen_compl
      · simp [U, preimage, line, he]
  have hv : IsOpen V := isClosed_singleton.isOpen_compl.preimage continuous_base
  have hc : S ⊆ U ∪ V := by
    rintro ⟨x,t⟩ hx
    by_cases he : x = p.base
    · subst x
      exact Or.inl ⟨rfl, fun ht ↦ hmiss (by change t = 0 at ht; subst t; exact hx)⟩
    exact Or.inr he
  have hpu : p ∈ U := (hc hp).resolve_right (fun hn ↦ hn rfl)
  have hav : zeroSection a ∈ V := (hc ha).resolve_left (fun hn ↦ hn.2 rfl)
  obtain ⟨q, -, hqu, hqv⟩ := h U V hu hv hc ⟨_, hp, hpu⟩ ⟨_, ha, hav⟩
  exact hqv hqu.1

/-- No embedded arc joins two points of the cofinite base. -/
theorem no_root_arc {a b : _root_.CofiniteTopology X}
    {f : unitInterval → AttachedLines (_root_.CofiniteTopology X)}
    (ha : f 0 = zeroSection a) (hb : f 1 = zeroSection b) (hf : IsEmbedding f) : a = b := by
  obtain ⟨U, V, hu, hv, h0, h1, hd⟩ := EmbeddedArcs.endpoint_opens hf
  have H := (_root_.CofiniteTopology.isOpen_iff.mp (hu.preimage continuous_zeroSection)
    ⟨a, show zeroSection a ∈ U from ha ▸ h0⟩).union
    (_root_.CofiniteTopology.isOpen_iff.mp (hv.preimage continuous_zeroSection)
      ⟨b, show zeroSection b ∈ V from hb ▸ h1⟩)
  have hc := isPreconnected_range hf.continuous
  have hfin : (range (base ∘ f)).Finite := by
    apply H.subset
    rintro _ ⟨t,rfl⟩
    obtain ⟨s,hs⟩ := root_mem hc ⟨0,ha⟩ (mem_range_self t)
    apply or_iff_not_imp_left.mpr
    intro ht ht'
    exact hd s (hs.symm ▸ not_not.mp ht) (hs.symm ▸ ht')
  apply (isPreconnected_range (continuous_base.comp hf.continuous)).isDiscrete_iff_subsingleton.mp
    hfin.isDiscrete
  · exact ⟨0, congrArg base ha⟩
  · exact ⟨1, congrArg base hb⟩

/-- Lines attached to an infinite cofinite space fail local arc connectedness. -/
theorem not_locallyArcConnected [Infinite X] :
    ¬ LocallyArcConnectedSpace (AttachedLines (_root_.CofiniteTopology X)) := by
  intro h
  let e := _root_.CofiniteTopology.of (X := X)
  have : Infinite (_root_.CofiniteTopology X) := Infinite.of_injective e e.injective
  obtain ⟨x⟩ := (inferInstance : Nonempty (_root_.CofiniteTopology X))
  obtain ⟨V,hv,hx,-,hc⟩ := h.exists_open (zeroSection x) _ isOpen_univ (mem_univ _)
  have hi : (zeroSection ⁻¹' V).Infinite := fun hf ↦ infinite_univ (by
    simpa using hf.union (_root_.CofiniteTopology.isOpen_iff.mp
      (hv.preimage continuous_zeroSection) ⟨x,hx⟩))
  obtain ⟨a,ha,b,hb,hab⟩ := hi.nontrivial
  obtain ⟨p,hp⟩ := hc.exists_arc ⟨zeroSection a, ha⟩ ⟨zeroSection b, hb⟩
    (fun he ↦ hab (congrArg (base ∘ Subtype.val) he))
  exact hab (no_root_arc (congrArg Subtype.val p.source) (congrArg Subtype.val p.target)
    (IsEmbedding.subtypeVal.comp hp))

end TopologyByExample.AttachedLines
