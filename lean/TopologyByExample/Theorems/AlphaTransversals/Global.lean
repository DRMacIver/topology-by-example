/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTransversals.Spectrum
public import TopologyByExample.Theorems.AlphaTiming.Local
public import TopologyByExample.Theorems.LocalProperties
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Joint spectra on arbitrary families of stable ideals

Take a sum of countable models, one for each excluded ideal. This
realizes all and only the lower sets in the given family, even if the
family is too large to enumerate by reals. Every witness can be taken
locally countable, Hausdorff and strongly Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TallIdeal
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Timing

open Choice CardinalCharacteristics

private theorem basic_sum {ι : Type} {Y : ι → Type} [∀ i, TopologicalSpace (Y i)]
    (y : ∀ i, Y i) (h : ∀ i, Model (y i)) (h₄ : ∀ i, Space .four (Y i)) :
    T2Space (Σ i, Y i) ∧ LocallyCountableSpace (Σ i, Y i) ∧
      FrechetUrysohnSpace (Σ i, Y i) ∧ Space .four (Σ i, Y i) := by
  have : ∀ i, T2Space (Y i) := fun i ↦ (h i).hausdorff
  refine ⟨inferInstance, ⟨?_⟩, ⟨?_⟩, ⟨fun z ↦ ?_⟩⟩
  · rintro ⟨i, z⟩
    have := (h i).countable
    have he : IsOpenEmbedding (Sigma.mk (β := Y) i) := .sigmaMk
    exact ⟨_, he.isOpen_range.mem_nhds (mem_range_self z), countable_range _⟩
  · rintro A ⟨i, z⟩ hz
    have := (h i).frechet
    let f := Sigma.mk (β := Y) i
    have he : IsOpenEmbedding f := .sigmaMk
    have hm : z ∈ closure (f ⁻¹' A) := he.isOpenMap.preimage_closure_subset_closure_preimage hz
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hm
    exact ⟨f ∘ u, hu, (he.continuous.tendsto z).comp ht⟩
  exact static_infinite.mp ((static_sum infinite_univ).mpr
    (fun i z ↦ static_infinite.mpr ((h₄ i).out z)) z)

/-- For any family B of stable tall ideals the possible spectra within
B are exactly the relative Katětov lower sets. -/
theorem relative_spectrum (h : pseudoIntersectionNumber = 𝔠) (B F : Set (Set (Set ℕ)))
    (hb : ∀ I ∈ B, Law I ∧ Tall I ∧ StableSelectors I) :
    (∀ I ∈ B, ∀ J ∈ B, Below I J → J ∈ F → I ∈ F) ↔
    ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ T2Space X ∧
      LocallyCountableSpace X ∧ FrechetUrysohnSpace X ∧ Space .four X ∧
      ∀ J ∈ B, (J ∈ F ↔ ∀ x : X, Static x (· ∉ J)) := by
  constructor
  · intro hl
    by_cases he : (B \ F).Nonempty
    · let ι := ↥(B \ F)
      have hp (i : ι) := hb i.val i.property.1
      choose Y t y hy h₄ _ hs using fun i : ι ↦
        stable_spectrum h (hp i).1 (hp i).2.1 (hp i).2.2
      let _ : ∀ i, TopologicalSpace (Y i) := t
      obtain ⟨ht, hc, hf, h₄'⟩ := basic_sum y hy h₄
      obtain ⟨i⟩ := he.to_subtype
      refine ⟨Σ j, Y j, inferInstance, ⟨⟨i, y i⟩⟩, ht, hc, hf, h₄', fun J hj ↦ ?_⟩
      rw [static_sum (hb J hj).1.proper]
      constructor
      · exact fun hJ i ↦ (hs i J (hb J hj).1).mpr fun h ↦
          i.property.2 (hl _ i.property.1 J hj h hJ)
      intro hJ
      by_contra hn
      let i : ι := ⟨J, hj, hn⟩
      exact (hs i J (hb J hj).1).mp (hJ i) (Below.refl J)
    have hw (x : Unit) : Selects .two x := by
      intro s hs
      exact ((hs 0).2.1 (Set.toFinite _)).elim
    exact ⟨Unit, inferInstance, inferInstance, inferInstance,
      ⟨fun _ ↦ ⟨univ, Filter.univ_mem, to_countable _⟩⟩, inferInstance,
      ⟨fun x ↦ (hw x).weaken (by decide)⟩, fun J hj ↦
        iff_of_true (by_contra fun hn ↦ he ⟨J, hj, hn⟩)
          (fun x ↦ static_of_two (hb J hj).1 (hw x))⟩
  rintro ⟨X, t, -, -, -, -, -, hs⟩ I hi J hj hIJ hJ
  exact (hs I hi).mpr fun x ↦ static_of_below (hb _ hi).1 (hb _ hj).1 hIJ ((hs J hj).mp hJ x)

end TopologyByExample.Alpha.Timing
