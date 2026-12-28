/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BandSelections
public import TopologyByExample.Theorems.CutPointBounds
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase

/-!
# Disjoint bands and locally finite levels of a π-base

A band between nested sides can be chosen to contain the closure of a
member of a π-base. In a star-compact space one level of a σ-locally
finite π-base works throughout the chain, supplying a closed set of marks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologyByExample.StarCover

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace NestedSides

variable (s : NestedSides X)

private theorem inner_band (F : Set X) (hf : F ∈ s.sides) :
    ∃ G ∈ s.sides, ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ interior F \ G := by
  obtain ⟨H, hh, hhf⟩ := s.smaller F hf
  obtain ⟨K, hk, hkh⟩ := s.smaller H hh
  obtain ⟨L, hl, hlk⟩ := s.smaller K hk
  obtain ⟨G, hg, hgl⟩ := s.smaller L hl
  obtain ⟨x, hxk, hxl⟩ := exists_of_ssubset hlk
  refine ⟨G, hg, interior H \ L, isOpen_interior.sdiff (s.closed _ hl).1,
    ⟨x, s.inside _ hk _ hh hkh hxk, hxl⟩, fun y hy ↦ ?_⟩
  have hm : interior H \ L ⊆ H := sdiff_subset.trans interior_subset
  have hn : interior H \ L ⊆ (interior L)ᶜ := fun _ h hi ↦ h.2 (interior_subset hi)
  exact ⟨s.inside _ hh _ hf hhf (closure_minimal hm (s.closed _ hh).1 hy),
    fun he ↦ closure_minimal hn isOpen_interior.isClosed_compl hy (s.inside _ hg _ hl hgl he)⟩

include s in
/-- A σ-locally finite π-base prevents a star-compact space from having
nested sides. -/
theorem not_starCompact_of_sigmaLocallyFinitePiBase (h : SigmaLocallyFinitePiBase X) :
    ¬ StarCompact X := by
  intro hs
  obtain ⟨B, hb, hl⟩ := h
  let P (n : ℕ) (U : Set X) : Prop := ∃ b : B n, closure b.val ⊆ U
  obtain ⟨n, hn⟩ : ∃ n, ∀ F ∈ s.sides, ∃ G ∈ s.sides, P n (interior F \ G) := by
    apply s.uniform hs fun n F ↦ ∃ G ∈ s.sides, P n (interior F \ G)
    · rintro n F F' hm ⟨G, hg, b, hsub⟩
      exact ⟨G, hg, b, hsub.trans fun _ hx ↦ ⟨interior_mono hm hx.1, hx.2⟩⟩
    intro F hf
    obtain ⟨G, hg, V, ho, hne, hsub⟩ := s.inner_band F hf
    obtain ⟨W, hw, hwv⟩ := hb.2 V ho hne
    obtain ⟨n, hwn⟩ := mem_iUnion.mp hw
    exact ⟨n, G, hg, ⟨W, hwn⟩, (closure_mono hwv).trans hsub⟩
  obtain ⟨M, hd, hm, hfar⟩ := s.bands (P n) hn
  let S := {b : B n | closure b.val ⊆ ⋃₀ M}
  let D := ⋃ b : S, closure b.val.val
  have hcl : IsClosed D :=
    ((hl n).closure.comp_injective (Subtype.val_injective (p := (· ∈ S)))).isClosed_iUnion
      (fun _ ↦ isClosed_closure)
  refine s.not_starCompact hd (fun _ hu ↦ ⟨(hm _ hu).1, (hm _ hu).2.1⟩)
    hcl (iUnion_subset fun i ↦ i.property) ?_ hs
  intro F hf
  obtain ⟨U, hu, hs⟩ := hfar F hf
  obtain ⟨b, hsub⟩ := (hm _ hu).2.2
  have hbS : b ∈ S := hsub.trans (subset_sUnion_of_mem hu)
  obtain ⟨x, hx⟩ := (hb.1 b.val (mem_iUnion.mpr ⟨n, b.property⟩)).2
  exact ⟨U, hu, hs, x, mem_iUnion.mpr ⟨⟨b, hbS⟩, subset_closure hx⟩, hsub (subset_closure hx)⟩

end NestedSides

/-- Star-compact spaces with a σ-locally finite π-base cannot consist
of cut points. -/
theorem CutPointSpace.not_of_sigmaLocallyFinitePiBase_starCompact
    (h : SigmaLocallyFinitePiBase X) (hs : StarCompact X) : ¬ CutPointSpace X := by
  intro hcut
  obtain ⟨s⟩ := nestedSides (X := X)
  exact s.not_starCompact_of_sigmaLocallyFinitePiBase h hs

end TopologyByExample
