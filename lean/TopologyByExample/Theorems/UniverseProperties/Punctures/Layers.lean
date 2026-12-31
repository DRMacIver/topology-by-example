/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Patch
public import Mathlib.Topology.TietzeExtension

/-!
# Covering a closed layer of each puncture

A sequence of continuous functions on a relatively closed part of a
puncture can serve as tests after applying Tietze extension on the
puncture. Outside countably many protected open families, all the
functions are bounded by their individual cutoffs. If such a box is
covered by countably many compact sets, the whole layer is covered.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures.Frame

open Set Filter Cardinal Topology

variable {X I : Type} [TopologicalSpace X] (D : Frame I X)

/-- Superlevel sets of a continuous function on a puncture form a test. -/
def superlevel {t : X} {B : Set X} (hb : IsCompact B) (f : C(↥(B \ {t}), ℝ)) : Test t where
  sets n := {x | ∃ h : x ∈ (B \ {t}), n < f ⟨x, h⟩}
  mono _ _ h _ hx := by
    obtain ⟨hx, hl⟩ := hx
    exact ⟨hx, lt_of_le_of_lt (Nat.cast_le.mpr h) hl⟩
  away _ hx := by
    obtain ⟨hx, -⟩ := hx
    exact hx.2 rfl
  small U hU := by
    let K := B \ interior U
    have hk : IsCompact K := hb.diff isOpen_interior
    have hy : K ⊆ (B \ {t}) := by
      refine fun x hx ↦ ⟨hx.1, fun he ↦ hx.2 ?_⟩
      exact (show x = t from he).symm ▸ (mem_interior_iff_mem_nhds.mpr hU)
    have hk' : IsCompact ((↑) ⁻¹' K : Set (↥(B \ {t}))) := by
      rwa [Subtype.isCompact_iff, image_preimage_eq_of_subset (by rw [Subtype.range_coe]; exact hy)]
    obtain ⟨b, hb⟩ := (hk'.image f.continuous).bddAbove
    obtain ⟨n, hn⟩ := exists_nat_gt b
    refine ⟨n, fun x hx ↦ ?_⟩
    obtain ⟨hx, hl⟩ := hx
    by_contra h
    exact ((hn.trans hl).not_ge (hb (mem_image_of_mem f
      (show (⟨x, hx⟩ : ↥(B \ {t})) ∈ (↑) ⁻¹' K from ⟨hx.1, fun h' ↦ h (interior_subset h')⟩))))

/-- One closed part of each puncture, allowed to vary with the tip. -/
structure Layer (A : I → Set X) : Prop where
  sub : ∀ i, A i ⊆ D.Y i
  closed : ∀ i, IsClosed ((↑) ⁻¹' A i : Set (D.Y i))

/-- Bounded boxes on these coordinates have a countable compact cover within
the puncture. -/
def Graded (A : I → Set X) : Prop :=
  ∃ f : ∀ i, ℕ → C(A i, ℝ), ∀ (i : I) (g : ℕ → ℕ),
    ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (∀ n, D.tip i ∉ K n) ∧
      ∀ x : A i, (∀ n, f i n x ≤ (g n : ℝ)) → x.val ∈ ⋃ n, K n

variable {D} {A : I → Set X}

theorem Layer.covered [T2Space X] [NormalSpace X] (h : D.Layer A)
    (hN : ∀ i, NormalSpace (D.Y i)) (hF : FirstCountableCwh)
    (hg : D.Graded A) : D.Covered A := by
  obtain ⟨f, hf⟩ := hg
  have he (i : I) (n : ℕ) : ∃ F : C(D.Y i, ℝ), F ∘ Set.inclusion (h.sub i) = f i n := by
    let := hN i
    exact (f i n).exists_extension' (.inclusion (h.sub i) (h.closed i))
  choose F hF' using he
  choose p hp using fun n ↦ D.protected_of_tests hF fun i ↦ superlevel (D.compact i) (F i n)
  have ho (n : ℕ) (i : I) : ∃ G : Set X, IsOpen G ∧
      (↑) ⁻¹' G = {x : D.Y i | (p n i : ℝ) < F i n x} :=
    isOpen_induced_iff.mp (isOpen_lt continuous_const (F i n).continuous)
  choose G hG hGE using ho
  have hc : D.Covered (fun i ↦ ⋃ n, G n i) := by
    refine ⟨G, hG, fun n ↦ ⟨p n, fun _ ↦ univ, fun _ ↦ univ_mem, ?_⟩, fun _ ↦ Subset.rfl⟩
    intro i j hij x hx _ hxG
    have hl : (⟨x, hx⟩ : D.Y i) ∈ (↑) ⁻¹' G n i := hxG
    rw [hGE] at hl
    exact disjoint_left.mp (hp n i j hij) ⟨hx, hl⟩
  choose K hk ha hs using fun i ↦ hf i fun n ↦ p n i
  have hc' : D.Covered (fun i ↦ ⋃ n, K i n) :=
    covered_iUnion (A := fun n i ↦ K i n) fun n ↦
      covered_compact (fun i ↦ hk i n) (fun i ↦ ha i n)
  refine (hc.union hc').mono fun i x hx ↦ or_iff_not_imp_left.mpr fun hn ↦ hs i ⟨x, hx⟩ ?_
  intro n
  by_contra! hgt
  have hl : (⟨x, h.sub i hx⟩ : D.Y i) ∈ (↑) ⁻¹' G n i := by
    rw [hGE]
    change (p n i : ℝ) < (F i n ∘ Set.inclusion (h.sub i)) ⟨x, hx⟩
    rwa [hF']
  exact hn (mem_iUnion.mpr ⟨n, hl⟩)

end TopologyByExample.CoherentNormality.Punctures.Frame
