/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.SelectionAndReals
import Mathlib.Topology.MetricSpace.Perfect
import TopologyByExample.Theorems.UniversalSpaces
import TopologyByExample.OpenProblems.Resolved.ScheepersOmega.CantorRows

/-!
# Two formulations of the local selection problem for a closure target

For a set of reals containing an interval, a Cantor set obstructs both
selection principles. Every set of reals with empty interior embeds in
the irrationals, by coding a clopen basis and then embedding Cantor space
in the irrationals. Thus one may restrict attention to sets of irrationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace Topology Filter Cardinal
open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Resolved.ScheepersOmega

open CpTheoryAndFunctionSpaces SelectionAndReals

private abbrev Irr := {x : ℝ // ∀ q : ℚ, x ≠ (q : ℝ)}

private theorem cantor_to_irr : ∃ f : (ℕ → Bool) → Irr, IsEmbedding f := by
  let I : Set ℝ := {x | ∀ q : ℚ, x ≠ (q : ℝ)}
  have he : I = (range fun q : ℚ ↦ (q : ℝ))ᶜ := by
    ext x
    simp [I, eq_comm]
  have hg : IsGδ I := he.symm ▸ (countable_range _).isGδ_compl
  have hu : ¬I.Countable := by
    intro hi
    have hc := hi.union (countable_range fun q : ℚ ↦ (q : ℝ))
    rw [he, compl_union_self] at hc
    exact not_countable_univ hc
  have : PolishSpace I := hg.polishSpace
  have hn : ¬ (univ : Set I).Countable := fun h ↦ hu (countable_univ_iff.mp h)
  obtain ⟨f, -, hf, hfi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hn
  exact ⟨f, (hf.isClosedEmbedding hfi).isEmbedding⟩

private theorem to_irr {S : Set ℝ} (hd : Dense Sᶜ) : ∃ e : S → Irr, IsEmbedding e := by
  have : ZeroDimensionalSpace S := by
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine isTopologicalBasis_of_isOpen_of_nhds (fun U (hu : IsClopen U) ↦ hu.isOpen)
      fun x U hx ho ↦ ?_
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
    obtain ⟨a, b, h, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds hx)
    obtain ⟨l, hl, al, lx⟩ := hd.exists_between h.1
    obtain ⟨r, hr, xr, rb⟩ := hd.exists_between h.2
    let p : S → ℝ := Subtype.val
    refine ⟨p ⁻¹' Ioo l r, ⟨?_, isOpen_Ioo.preimage continuous_subtypeVal⟩,
      ⟨lx, xr⟩, preimage_mono ((Ioo_subset_Ioo al.le rb.le).trans hs)⟩
    have he : p ⁻¹' Ioo l r = p ⁻¹' Icc l r := by
      ext y
      exact ⟨fun hy ↦ ⟨hy.1.le, hy.2.le⟩, fun hy ↦
        ⟨lt_of_le_of_ne hy.1 fun h ↦ hl (h.symm ▸ y.property),
          lt_of_le_of_ne hy.2 fun h ↦ hr (h ▸ y.property)⟩⟩
    rw [he]
    exact isClosed_Icc.preimage continuous_subtypeVal
  obtain ⟨g, hg⟩ := UniversalSpaces.exists_isEmbedding_cantorSet (X := S)
  obtain ⟨f, hf⟩ := cantor_to_irr
  exact ⟨f ∘ g, hf.comp hg⟩

private theorem of_not_dense {S : Set ℝ} (hd : ¬Dense Sᶜ) :
    ∃ e : (ℕ → Bool) → S, IsEmbedding e := by
  rw [dense_iff_exists_between] at hd
  simp only [not_forall] at hd
  obtain ⟨a, b, hab, h⟩ := hd
  obtain ⟨x, ax, xb⟩ := exists_between hab
  obtain ⟨y, xy, yb⟩ := exists_between xb
  have hs : Icc x y ⊆ S := by
    intro z hz
    exact by_contra fun hn ↦ h ⟨z, hn, ax.trans_le hz.1, hz.2.trans_lt yb⟩
  have hu : ¬(Icc x y).Countable :=
    fun hc ↦ aleph0_lt_continuum.not_ge ((mk_Icc_real xy).ge.trans hc.le_aleph0)
  obtain ⟨f, hf, hfc, hfi⟩ := isClosed_Icc.exists_nat_bool_injection_of_not_countable hu
  exact ⟨_, (hfc.isClosedEmbedding hfi).isEmbedding.codRestrict S
    (fun b ↦ hs (hf (mem_range_self b)))⟩

private theorem equivalence_finite {X : Type} [TopologicalSpace X] [Finite X] :
    Diagonal (origin X) ↔ SelectionS1 (gammaCovers X) (omegaCovers X) := by
  constructor
  · intro _ A ha
    exact ((ha 0).2.infinite (Set.toFinite _)).elim
  intro _ f _ ht
  have hc : Countable X := inferInstance
  have hs : SecondCountableTopology (X → ℝ) := inferInstance
  have hi : IsInducing (fun g : CpSpace X ↦ g.val) := ⟨rfl⟩
  have hf : SecondCountableTopology (CpSpace X) := hi.secondCountableTopology
  obtain ⟨B, hb⟩ := (𝓝 (origin X)).exists_antitone_basis
  have h (n) : ∃ m, f n m ∈ B n :=
    (ht n |>.eventually (show ∀ᶠ y in 𝓝 (origin X), y ∈ B n from
      hb.toHasBasis.mem_of_mem trivial)).exists
  choose k hk using h
  exact ⟨k, (mem_closure_iff_nhds_basis hb.toHasBasis).mpr
    fun n _ ↦ ⟨_, mem_range_self n, hk n⟩⟩

private theorem transport {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : Diagonal (origin Y) ↔ SelectionS1 (gammaCovers Y) (omegaCovers Y)) :
    Diagonal (origin X) ↔ SelectionS1 (gammaCovers X) (omegaCovers X) :=
  ⟨fun hx ↦ selection_map e.symm (h.mp (diagonal_map e hx)),
    fun hx ↦ diagonal_map e.symm (h.mpr (selection_map e hx))⟩

private theorem families (X : Type) [TopologicalSpace X] :
    SelectFamilies (origin X) ↔ Diagonal (origin X) := by
  have : T1Space (CpSpace X) := by
    change T1Space {g : X → ℝ // Continuous g}
    infer_instance
  exact families_iff _

/-- The infinite irrational and unrestricted real versions of the local selection
question with a closure target are equivalent. -/
public theorem reals_iff_irrationals :
    S1Gamma0Omega0CpEquivS1GammaOmega ↔ CpSelectionS1GammaZeroOmegaZeroEquiv := by
  symm
  constructor
  · intro h S
    change SelectFamilies (origin S) ↔ SelectionS1 (gammaCovers S) (omegaCovers S)
    rw [families]
    rcases finite_or_infinite S with hfin | hinf
    · exact equivalence_finite
    by_cases hd : Dense Sᶜ
    · obtain ⟨e, he⟩ := to_irr hd
      exact transport he.toHomeomorph
        (h (range e) (Infinite.of_injective _ he.toHomeomorph.injective))
    obtain ⟨e, he⟩ := of_not_dense hd
    obtain ⟨hl, hr⟩ := cantor_obstruction he
    exact iff_of_false hl hr
  intro h X _
  let e : X → ℝ := fun x ↦ x.val.val
  have he : IsEmbedding e := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  exact transport he.toHomeomorph ((families _).symm.trans (h (range e)))

end TopologyByExample.OpenProblems.Resolved.ScheepersOmega
