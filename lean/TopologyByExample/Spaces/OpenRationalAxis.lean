/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.Resolvability
import Mathlib.Topology.Instances.Rat

/-!
# Opening a dense part of the rational axis

Declare a dense codense subset of the horizontal axis in the rational
plane open. The space is countable, second countable and submetrizable,
but the complement of the axis has no cozero complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenRationalAxis

/-- The rationals admit a partition into two dense pieces. -/
theorem split : ∃ D : Set ℚ, Dense D ∧ Dense Dᶜ := by
  have : CountablePiCharacter ℚ := CountablePiCharacter.of_first
  have hi : ¬ HasIsolatedPoint ℚ := by
    rintro ⟨x, hx⟩
    obtain ⟨y, hy, hn⟩ := (dense_compl_singleton x).inter_open_nonempty _ hx (singleton_nonempty _)
    exact hn hy
  obtain ⟨A, B, ha, hb, hd⟩ := ResolvableSpace.of_countablePiCharacter hi
  exact ⟨A, ha, hb.mono fun _ h h' ↦ disjoint_left.mp hd h' h⟩

/-- A dense and codense set of rational numbers. -/
def marked : Set ℚ := split.choose

/-- Retain the coordinates of a point of the rational plane. -/
structure Space where
  /-- Coordinates in the usual rational plane. -/
  coord : ℚ × ℚ

/-- The marked part of the horizontal axis. -/
def axis : Set Space := {p | p.coord.1 ∈ marked ∧ p.coord.2 = 0}

/-- Record membership in the marked part as a Sierpiński coordinate. -/
def graph (p : Space) := (p.coord, p ∈ axis)

instance : TopologicalSpace Space := induced graph inferInstance

instance : Nonempty Space := ⟨⟨0, 0⟩⟩

instance : Nontrivial Space := ⟨⟨0, 0⟩, ⟨1, 0⟩, by simp⟩

private theorem inj : Injective Space.coord := by
  rintro ⟨x⟩ ⟨y⟩ e
  exact congrArg Space.mk e

instance : Countable Space := inj.countable

instance : SecondCountableTopology Space := by
  have : SecondCountableTopology Prop := Finite.toSecondCountableTopology
  exact (IsEmbedding.induced (show Injective graph from
    fun _ _ e ↦ inj (congrArg Prod.fst e))).secondCountableTopology

private theorem cont : Continuous Space.coord :=
  continuous_fst.comp (show Continuous graph from continuous_induced_dom)

instance : SubmetrizableSpace Space := by
  refine ⟨_, continuous_iff_le_induced.mp cont, ?_⟩
  let : TopologicalSpace Space := induced Space.coord inferInstance
  exact (IsEmbedding.induced inj).metrizableSpace

private theorem open_axis : IsOpen axis :=
  isOpen_iff_continuous_mem.mpr
    (continuous_snd.comp (show Continuous graph from continuous_induced_dom))

private theorem axis_nonempty : axis.Nonempty := by
  obtain ⟨r, hr⟩ := (show Dense marked from split.choose_spec.1).nonempty
  exact ⟨⟨r, 0⟩, hr, rfl⟩

private theorem neighbourhood {W : Set Space} (ho : IsOpen W) {p : Space} (hp : p ∈ W) :
    ∃ U : Set (ℚ × ℚ), IsOpen U ∧ p.coord ∈ U ∧
      ∀ q : Space, q.coord ∈ U → (p ∈ axis → q ∈ axis) → q ∈ W := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨U, T, hu, ht, hpu, hpt, hs⟩ := isOpen_prod_iff.mp hv _ _ hp
  refine ⟨U, hu, hpu, fun q hq hi ↦ hs (show graph q ∈ U ×ˢ T from ⟨hq, ?_⟩)⟩
  change (p ∈ axis) ∈ T at hpt
  change (q ∈ axis) ∈ T
  by_cases hm : p ∈ axis
  · exact (propext ⟨hi, fun _ ↦ hm⟩) ▸ hpt
  have hn := ht.mem_nhds hpt
  rw [propext (iff_false_intro hm), nhds_false] at hn
  exact (Filter.mem_top.mp hn).symm ▸ mem_univ _

private theorem closure_leaves {W : Set Space} (ho : IsOpen W) (hn : W.Nonempty)
    (hs : W ⊆ axis) : ¬ closure W ⊆ axis := by
  intro h
  obtain ⟨p, hp⟩ := hn
  obtain ⟨U, hu, hpu, he⟩ := neighbourhood ho hp
  let s (r : ℚ) := (r, (0 : ℚ))
  have hc : Continuous s := continuous_id.prodMk continuous_const
  have hp' : p.coord.1 ∈ s ⁻¹' U := by
    have hzero : p.coord.2 = 0 := (hs hp).2
    simpa [s, ← hzero] using hpu
  obtain ⟨t, ht, ht'⟩ := (show Dense markedᶜ from split.choose_spec.2).inter_open_nonempty _
    (hu.preimage hc) ⟨_, hp'⟩
  let q : Space := ⟨t, 0⟩
  have hnq : q ∉ axis := fun hq ↦ ht' hq.1
  refine hnq (h (mem_closure_iff.mpr ?_))
  intro V hv hq
  obtain ⟨T, ht0, htq, hs'⟩ := neighbourhood hv hq
  obtain ⟨r, hr, hr'⟩ := (show Dense marked from split.choose_spec.1).inter_open_nonempty _
    ((hu.inter ht0).preimage hc) ⟨t, ht, htq⟩
  exact ⟨⟨r, 0⟩, hs' _ hr.2 (fun _ ↦ ⟨hr', rfl⟩), he _ hr.1 (fun _ ↦ ⟨hr', rfl⟩)⟩

/-- Every nonempty open subset of the marked part accumulates outside it. -/
theorem not_quasiRegular : ¬ QuasiRegularSpace Space := by
  intro h
  obtain ⟨W, ho, hn, hs⟩ := h axis open_axis axis_nonempty
  exact closure_leaves ho hn (subset_closure.trans hs) hs

private def off : Set Space := {p | p.coord.2 ≠ 0}

private theorem off_cozero : IsCozero off := by
  refine ⟨fun p ↦ (p.coord.2 : ℝ), Rat.continuous_coe_real.comp (continuous_snd.comp cont), ?_⟩
  ext p
  simp [off]

private theorem exterior {V : Set Space} (hv : IsOpen V) (hd : Disjoint off V) :
    V ⊆ axis := by
  intro p hp
  by_contra hn
  obtain ⟨U, hu, hpu, he⟩ := neighbourhood hv hp
  have hD : Dense ((univ : Set ℚ) ×ˢ ({0}ᶜ : Set ℚ)) :=
    dense_univ.prod (dense_compl_singleton _)
  obtain ⟨q, hq, hq'⟩ := hD.inter_open_nonempty _ hu ⟨_, hpu⟩
  exact disjoint_left.mp hd (show (⟨q⟩ : Space) ∈ off from hq'.2)
    (he _ hq (fun h ↦ (hn h).elim))

/-- The complement of the horizontal axis admits no cozero complement. -/
theorem not_cozeroComplemented : ¬ CozeroComplementedSpace Space := by
  intro h
  obtain ⟨V, hv, hd, he⟩ := h.out off off_cozero
  have hs := exterior hv.isOpen hd
  obtain ⟨p, hp, hp' | hp'⟩ := he.inter_open_nonempty _ open_axis axis_nonempty
  · exact hp' hp.2
  obtain ⟨f, hf, hzero⟩ := hv
  have hpne : f p ∈ ({0}ᶜ : Set ℝ) := by
    intro hn
    exact (hzero.subset (show p ∈ f ⁻¹' {0} from hn)) hp'
  obtain ⟨C, hc, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset
    (isClosed_singleton.isOpen_compl.mem_nhds hpne)
  let W := f ⁻¹' interior C
  have hW : IsOpen W := isOpen_interior.preimage hf
  have hn : W.Nonempty := ⟨p, mem_interior_iff_mem_nhds.mpr hc⟩
  have hsub' : closure W ⊆ axis := by
    refine (closure_minimal (preimage_mono interior_subset) (hcl.preimage hf)).trans ?_
    intro x hx
    refine hs (not_not.mp fun hnx ↦ hsub hx ?_)
    exact (hzero.symm.subset (show x ∈ Vᶜ from hnx) : x ∈ f ⁻¹' {0})
  exact closure_leaves hW hn (subset_closure.trans hsub') hsub'

end TopologyByExample.OpenRationalAxis
