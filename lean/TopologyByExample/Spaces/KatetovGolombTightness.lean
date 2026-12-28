/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KatetovGolomb
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Spaces.KatetovGolomb
import all TopologyByExample.Spaces.GolombSheets

/-!
# Uncountable tightness in the Katětov extension of the joined Golomb sheets

One added point sees the odd parts outside every countable set of sheets,
so no countable subset of those parts retains the point in its closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.GolombSheets

open GolombSpace Space KatetovExtension

/-- The set of odd points has a closure point in the extension which is outside
the closure of every countable subset of that set. -/
theorem extension_not_countablyTight : ¬ CountablyTightSpace (KatetovExtension Space) := by
  intro h
  obtain ⟨U, hl, hu⟩ := sequence
  let O (C : Set Index) := ⋃ i ∉ C, part i
  have op (C) : IsOpen (O C) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ isOpen_part i
  let T (n : ℕ) (C : Set Index) := base '' (O C ∩ num ⁻¹' (⋃ k ≥ n, U k))
  have top (n C) : IsOpen (T n C) := embedding.isOpenMap _
    ((op C).inter ((isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ (hu k).1).preimage continuous_num))
  have common : ∃ y, ∀ n C, Set.Countable C → y ∈ closure (T n C) := by
    by_contra! hn
    choose n C hc he using hn
    obtain ⟨A, ha, hm⟩ := ClosureCover.elim (b := .finite) quasiHClosed
      (fun y ↦ (closure (T (n y) (C y)))ᶜ) (fun _ ↦ isClosed_closure.isOpen_compl)
      (fun y ↦ ⟨y, he y⟩)
    have hf : A.Finite := ha
    obtain ⟨k, hk⟩ := (hf.image n).bddAbove
    obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ y ∈ A, C y := by
      by_contra! hbad
      exact uncountable_index ((hf.countable.biUnion fun y _ ↦ hc y).mono fun i _ ↦ hbad i)
    obtain ⟨x, hx, hx'⟩ := odds_dense.inter_open_nonempty _ (hu k).1 (hu k).2
    obtain ⟨y, hy, hcl⟩ := hm (base (incl i x))
    have ht : base (incl i x) ∈ T (n y) (C y) := by
      refine mem_image_of_mem _ ⟨mem_iUnion₂.mpr ⟨i, ?_, hx', sheet_incl hx' i⟩, ?_⟩
      · exact fun hci ↦ hi (mem_iUnion₂.mpr ⟨y, hy, hci⟩)
      exact mem_iUnion₂.mpr ⟨k, hk (mem_image_of_mem n hy), hx⟩
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hcl _ (top _ _) ht
    exact hz' (subset_closure hz)
  obtain ⟨x | p, hy⟩ := common
  · obtain ⟨V, hv, hf⟩ := hl x.num
    obtain ⟨b, hb⟩ := hf.bddAbove
    have hr := embedding.isOpenMap.image_mem_nhds (continuous_num.continuousAt hv)
    obtain ⟨_, hx, z, hz, rfl⟩ := mem_closure_iff_nhds.mp (hy (b + 1) ∅ countable_empty) _ hr
    obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp hz.2
    exact (not_lt_of_ge (hb (show (U k ∩ V).Nonempty from
      ⟨z.num, hm, (embedding.injective.mem_set_image.mp hx : z ∈ num ⁻¹' V)⟩))) hk
  have tr (C : Set Index) (hc : C.Countable) : O C ∈ p.sets := by
    by_contra hn
    obtain ⟨_, hz, z, hm, rfl⟩ := mem_closure_iff.mp (hy 0 C hc) _
      (open_insert (p.exterior (op C) hn)) (mem_insert _ _)
    exact (show z ∉ closure (O C) by simpa using hz) (subset_closure hm.1)
  obtain ⟨B, hb, hc, hm⟩ := h.out _ _ (hy 0 ∅ countable_empty)
  let C := sheet '' (base ⁻¹' B)
  have hc' : C.Countable := (hc.preimage embedding.injective).image _
  obtain ⟨y, hy, hby⟩ := mem_closure_iff.mp hm _ (open_insert (tr C hc')) (mem_insert _ _)
  obtain ⟨z, _, rfl⟩ := hb hby
  have hzo : z ∈ O C := by simpa using hy
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hzo
  exact hi ⟨z, hby, hzi.2⟩

end TopologyByExample.GolombSheets
