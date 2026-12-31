/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.SparseTwin003
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Convergent sequences at the limit ordinals

Above each nonisolated countable ordinal take a convergent sequence.
A cozero complement to the union of all the sequences with their
limits removed would pick out precisely the isolated ordinals on the
base. Such a set cannot be cozero on the countably compact base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter OnePoint

namespace TopologyByExample.OrdinalSequenceFringe

/-- Isolated points of the ordinal space. -/
def isolated : Set OmegaOne := {a | IsOpen ({a} : Set OmegaOne)}

/-- Keep the entire base at infinity and all fibres over nonisolated ordinals. -/
def fringe : Set (OmegaOne × OnePoint ℕ) :=
  {p | p.1 ∉ isolated ∨ p.2 = ∞}

/-- The subspace with its relative topology. -/
abbrev Space := fringe

/-- The copy of the ordinals at the limit level. -/
def base (a : OmegaOne) : Space := ⟨(a, ∞), Or.inr rfl⟩

private theorem continuous_base : Continuous base :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The base already has more than one point. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne OmegaOne
  exact ⟨base a, base b, fun h ↦ hab (congrArg (fun x : Space ↦ x.val.1) h)⟩

/-- Hausdorffness is inherited from the product. -/
theorem t2 : T2Space Space := inferInstance

/-- A countable initial segment suffices around each point. -/
theorem locallyCountable : LocallyCountableSpace Space := by
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  constructor
  intro x
  let a := x.val.1
  have ho := ((OmegaOne.isOpen_Iic a).prod (isOpen_univ (X := OnePoint ℕ))).preimage
    (continuous_subtypeVal (p := fun p ↦ p ∈ fringe))
  exact ⟨_, ho.mem_nhds (show x ∈ _ from ⟨mem_Iic.mpr le_rfl, mem_univ _⟩),
    ((OmegaOne.countable_Iic a).prod (countable_univ (α := OnePoint ℕ))).preimage
      Subtype.val_injective⟩

private theorem closed_fringe : IsClosed fringe := by
  have hi : IsOpen isolated := isOpen_iff_forall_mem_open.mpr fun a ha ↦
    ⟨{a}, singleton_subset_iff.mpr ha, ha, rfl⟩
  exact (hi.isClosed_compl.preimage continuous_fst).union
    (isClosed_singleton.preimage continuous_snd)

/-- A countable set stays inside a compact initial rectangle. The space
is closed in this countably compact product. -/
theorem countablyCompact : CountablyCompactSpace Space := by
  have h : CountablyCompactSpace (OmegaOne × OnePoint ℕ) := by
    apply countablyCompactSpace_of_omegaBounded
    intro S hs
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hs.image Prod.fst)
    have hc := (OmegaOne.isCompact_Iic b).prod (isCompact_univ (X := OnePoint ℕ))
    exact hc.of_isClosed_subset isClosed_closure
      (closure_minimal (fun p hp ↦ ⟨hb ⟨p, hp, rfl⟩, mem_univ _⟩) hc.isClosed)
  exact isCountablyCompact_iff_countablyCompactSpace.mp closed_fringe.isCountablyCompact

private theorem isolated_uncountable : ¬isolated.Countable := by
  have hs (a : OmegaOne) : Order.succ a ∈ isolated := by
    have he : ({Order.succ a} : Set OmegaOne) = Ioi a ∩ Iic (Order.succ a) := by
      ext b
      simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic, ← Order.succ_le_iff]
      exact ⟨fun h ↦ ⟨h.ge, h.le⟩, fun h ↦ le_antisymm h.2 h.1⟩
    change IsOpen ({Order.succ a} : Set OmegaOne)
    rw [he]
    exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)
  intro hc
  exact not_countable_univ ((hc.preimage (Order.succ_injective (α := OmegaOne))).mono
    (fun a _ ↦ hs a))

private theorem isolated_not_cozero : ¬IsCozero isolated := by
  rintro ⟨f, hf, he⟩
  have hg : IsGδ isolatedᶜ := he ▸ isClosed_singleton.isGδ.preimage hf
  obtain ⟨T, ho, hc, ht⟩ := hg
  have heq : ⋃₀ (compl '' T) = isolated := by rw [← compl_sInter, ← ht, compl_compl]
  apply isolated_uncountable
  rw [← heq]
  refine (hc.image _).sUnion ?_
  rintro _ ⟨t, h, rfl⟩
  have hsub : tᶜ ⊆ isolated := heq ▸ subset_sUnion_of_mem (mem_image_of_mem _ h)
  apply Set.Finite.countable
  by_contra hn
  obtain ⟨a, ha, hp⟩ :=
    (ho t h).isClosed_compl.isCountablyCompact.exists_accPt_of_infinite Subset.rfl hn
  have hs : IsOpen ({a} : Set OmegaOne) := hsub ha
  obtain ⟨b, hb, hne⟩ := accPt_iff_nhds.mp hp {a} (hs.mem_nhds rfl)
  exact hne hb.1

/-- The union of the levels indexed by natural numbers. -/
private def levels : Set Space := {x | x.val.2 ∈ range (OnePoint.some : ℕ → OnePoint ℕ)}

private theorem levels_cozero : IsCozero levels := by
  have hs : IsCozero (range (OnePoint.some : ℕ → OnePoint ℕ)) := by
    let L (n : ℕ) := ({(n : OnePoint ℕ)} : Set (OnePoint ℕ))
    have he : range (OnePoint.some : ℕ → OnePoint ℕ) = ⋃₀ range L := by
      ext x
      simp [L, eq_comm]
    rw [he]
    apply isCozero_sUnion (countable_range L)
    rintro _ ⟨n, rfl⟩
    have ho : IsOpen (L n) := by
      simpa [L] using OnePoint.isOpen_image_coe.mpr (isOpen_discrete ({n} : Set ℕ))
    exact clopen_zero (show IsClopen (L n) from ⟨isClosed_singleton, ho⟩).compl
  exact hs.preimage (continuous_snd.comp continuous_subtypeVal)

private theorem base_open {a : OmegaOne} (ha : a ∈ isolated) :
    IsOpen ({base a} : Set Space) := by
  have he : {base a} = (fun x : Space ↦ x.val.1) ⁻¹' {a} := by
    ext x
    constructor
    · rintro rfl
      exact rfl
    intro h
    have hx : x.val.1 = a := h
    have hy : x.val.2 = ∞ := x.property.resolve_left (fun hn ↦ hn (hx.symm ▸ ha))
    exact Subtype.ext (Prod.ext hx hy)
  rw [he]
  exact (show IsOpen ({a} : Set OmegaOne) from ha).preimage
    (continuous_fst.comp continuous_subtypeVal)

private theorem base_in_closure {a : OmegaOne} (ha : a ∉ isolated) :
    base a ∈ closure levels := by
  let g (n : OnePoint ℕ) : Space := ⟨(a, n), Or.inl ha⟩
  have hg : Continuous g := (continuous_const.prodMk continuous_id).subtype_mk _
  have hsub : g '' range (OnePoint.some : ℕ → OnePoint ℕ) ⊆ levels := by
    rintro _ ⟨n, hn, rfl⟩
    exact hn
  exact closure_mono hsub
    (image_closure_subset_closure_image hg ⟨∞, OnePoint.denseRange_coe _, rfl⟩)

/-- A cozero partner to the finite levels would make exactly the isolated
ordinals cozero on the base. -/
theorem not_cozeroComplemented : ¬CozeroComplementedSpace Space := by
  intro h
  obtain ⟨V, hv, hd, hu⟩ := h.out _ levels_cozero
  have he : base ⁻¹' V = isolated := by
    ext a
    constructor
    · intro hx
      by_contra ha
      obtain ⟨x, hxv, hxl⟩ := mem_closure_iff.mp (base_in_closure ha) _ hv.isOpen hx
      exact disjoint_left.mp hd hxl hxv
    intro ha
    obtain ⟨x, rfl, hx⟩ := dense_iff_inter_open.mp hu _ (base_open ha) (singleton_nonempty _)
    exact hx.resolve_left (by simp [levels, base])
  exact isolated_not_cozero (he ▸ hv.preimage continuous_base)

end TopologyByExample.OrdinalSequenceFringe
