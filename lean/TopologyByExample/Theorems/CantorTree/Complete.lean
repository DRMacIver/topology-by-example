/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.Plan
public import TopologyByExample.Theorems.CompleteBiconnectedPart07

/-!
# A complete metric biconnected space without a dispersion point from a carrier

The space is the complete metric amalgam of the explicitly constructed thin
seeds parametrized over the Cantor witnesses in the given carrier. Each piece
is repeated over the real numbers. The resulting space is nonseparable,
biconnected, and remains connected after every finite deletion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.MetricZFC.Complete

open Conj5ThinSeed MetricAmalgam Conj5Carrier Filter

variable (p : Plan)

/-- Every carrier coloring admits a parametrized seed whose prescribed port colors do not extend. -/
theorem exists_obstructing_parametrization
    (d : StripData) (htrace : TraceLaws d) (c : Coloring p.D.points) :
    ∃ P : Parametrization d p.D.points p.points,
      Disjoint P.piece.points c.deleted ∧
      ¬∃ f : d.Space → Bool, Continuous f ∧
        ∀ k, f (d.boundaryPort k) = coreColor c (P.map (d.boundaryPort k)).val := by
  classical
  obtain ⟨C, hCM, hCP, r, a, b, hrC, haC, hbC, ha, hb⟩ := p.witness c
  let a' (n : ℕ) : C.points := ⟨a n, (haC n).2⟩
  let b' (n : ℕ) : C.points := ⟨b n, (hbC n).2⟩
  let r' : C.points := ⟨r, hrC⟩
  let color (y : C.points) : Bool := coreColor c y.val
  have ha' : Tendsto a' atTop (𝓝 r') := tendsto_subtype_rng.mpr ha
  have hb' : Tendsto b' atTop (𝓝 r') := tendsto_subtype_rng.mpr hb
  obtain ⟨e, he, hbad⟩ := exists_obstructing_homeomorph
    d.dense_boundaryCoordinates d.countable_boundaryCoordinates
    (show d.coordinate (0, 0) ∈ d.boundaryCoordinates from ⟨0, rfl⟩)
    (d.left_accumulation (0, 0)) C.dense_coreTrace (C.countable_coreTrace p.D.countable)
    color (fun n ↦ (c.red_subset (haC n).1).1) (fun n ↦ (hbC n).1.1)
    (fun n ↦ by simp [color, coreColor, a', (haC n).1])
    (fun n ↦ by
      have hn : b n ∉ c.red := fun h ↦ (hbC n).1.2 (Or.inr h)
      simp [color, coreColor, b', hn]) ha' hb'
  let P : Parametrization d p.D.points p.points := ⟨C, hCM, e, he⟩
  refine ⟨P, hCP, ?_⟩
  rintro ⟨f, hf, hfc⟩
  apply hbad
  refine ⟨d.portTrace f, d.traceRegular_portTrace htrace hf, ?_⟩
  rintro x ⟨k, rfl⟩
  exact (d.portTrace_coordinate f k).trans (hfc k)

/-- Each carrier coloring has an actual parametrized thin seed detecting it. -/
theorem exists_obstructing_seed
    (d : StripData) (c : Coloring p.D.points) :
    ∃ P : Parametrization d p.D.points p.points,
      Disjoint P.piece.points c.deleted ∧
      ¬∃ f : d.Space → Bool, Continuous f ∧
        ∀ k, f (d.boundaryPort k) = coreColor c (P.map (d.boundaryPort k)).val :=
  exists_obstructing_parametrization p d d.traceLaws c

/-- All parametrized Cantor pieces in the given carrier. -/
abbrev Index (d : StripData) :=
  Parametrization d p.D.points p.points

/-- Every nonconstant coloring has an actual obstructing padded complete piece. -/
theorem exists_obstructing_piece (d : StripData)
    (Q : Set (Conj5CompletePieces.Core p.D.points)) (hQ : Q.Finite)
    (χ : Conj5CompletePieces.Core p.D.points → Bool)
    (hχ : ∃ k ∉ Q, ∃ l ∉ Q, χ k ≠ χ l) :
    ∃ P : Index p d,
      ObstructsColor (fun P : Index p d ↦ Conj5CompletePieces.port P)
        (fun P ↦ Conj5CompletePieces.isometry_port P) P Q χ := by
  classical
  let Q₀ : Set p.D.points := DiscreteCore.mk ⁻¹' Q
  have hQ₀ : Q₀.Finite := hQ.preimage (by
    intro x _ y _ he
    exact congrArg DiscreteCore.val he)
  have hχ₀ : ∃ k ∉ Q₀, ∃ l ∉ Q₀, χ ⟨k⟩ ≠ χ ⟨l⟩ := by
    obtain ⟨k, hk, l, hl, hkl⟩ := hχ
    exact ⟨k.val, hk, l.val, hl, hkl⟩
  obtain ⟨c, hcQ, hcχ⟩ := exists_coloring_of_bool Q₀ hQ₀ (fun k ↦ χ ⟨k⟩) hχ₀
  obtain ⟨P, hPQ, hobs⟩ := exists_obstructing_seed p d c
  have hQL : ∀ k ∈ Q, k.val ∉ P.labels := by
    intro k hk hkL
    apply hPQ.notMem_of_mem_left hkL
    rw [hcQ]
    exact ⟨k.val, hk, rfl⟩
  have hinc (x : d.Space) : Conj5CompletePieces.inclusion P x ∉
      Conj5CompletePieces.port P '' Q := by
    rintro ⟨⟨k⟩, hk, he⟩
    have hnot := hQL ⟨k⟩ hk
    change Padding.port P.labels (Conj5CompletePieces.normalizedPort P) ⟨k⟩ =
      UnitSum.inl ((Conj5CompletePieces.normalizedHomeomorph P).symm x) at he
    rw [Padding.port_notMem _ _ _ hnot] at he
    cases congrArg (fun z : Conj5CompletePieces.Space P ↦ z.val) he
  refine ⟨P, ?_⟩
  intro f hf hext
  let into : d.Space → ↥((Conj5CompletePieces.port P '' Q)ᶜ) :=
    fun x ↦ ⟨Conj5CompletePieces.inclusion P x, hinc x⟩
  have hinto : Continuous into := (Conj5CompletePieces.continuous_inclusion P).subtype_mk _
  apply hobs
  refine ⟨f ∘ into, hf.comp hinto, ?_⟩
  intro n
  obtain ⟨k, hk⟩ : d.boundaryPort n ∈ range P.port :=
    P.range_port.symm ▸ mem_range_self n
  have hkQ : (DiscreteCore.mk k.val) ∉ Q := fun h ↦ hQL ⟨k.val⟩ h k.property
  have hport : Conj5CompletePieces.port P ⟨k.val⟩ =
      Conj5CompletePieces.inclusion P (d.boundaryPort n) :=
    (Conj5CompletePieces.port_eq_inclusion P k).trans
      (congrArg (Conj5CompletePieces.inclusion P) hk)
  have hfport : f (into (d.boundaryPort n)) = χ ⟨k.val⟩ := by
    have he := hext ⟨⟨k.val⟩, hkQ⟩
    convert he using 1
    congr 1
    exact Subtype.ext hport.symm
  have hmap : (P.map (d.boundaryPort n)).val = k.val.val := by
    rw [← hk]
    exact P.map_port k
  change f (into (d.boundaryPort n)) = coreColor c (P.map (d.boundaryPort n)).val
  rw [hfport, hmap]
  exact (hcχ k.val hkQ).symm

/-- There is at least one parametrized piece in the actual family. -/
theorem nonempty_index (d : StripData) :
    Nonempty (Index p d) := by
  let c := Classical.choice (nonempty_coloring p.D)
  obtain ⟨P, _, _⟩ := exists_obstructing_seed p d c
  exact ⟨P⟩

local instance : Infinite p.D.points := by
  have := infinite_ambient_carrier
  exact Set.infinite_coe_iff.mpr p.D.dense.infinite

/-- The actual index family, with uncountably many copies of each parametrization. -/
abbrev Copies := Index p actualStripData × ℝ

instance : Nonempty (Copies p) := by
  have := nonempty_index p actualStripData
  infer_instance

/-- The full countable core with its unit-discrete complete metric. -/
abbrev Core := Conj5CompletePieces.Core p.D.points

instance : Infinite (Core p) := Infinite.of_injective DiscreteCore.equiv.symm
  DiscreteCore.equiv.symm.injective

/-- The complete piece at a repeated index. -/
abbrev Piece (i : Copies p) := Conj5CompletePieces.Space i.1

instance (i : Copies p) : TotallyDisconnectedSpace (Piece p i) :=
  Conj5CompletePieces.totallyDisconnectedSpace i.1

/-- The isometric core inclusion in each piece. -/
def port (i : Copies p) : Core p → Piece p i := Conj5CompletePieces.port i.1

/-- Each piece contains the same core isometrically. -/
theorem isometry_port (i : Copies p) : Isometry (port p i) :=
  Conj5CompletePieces.isometry_port i.1

/-- The actual complete metric counterexample. -/
abbrev Space := MetricAmalgam.Space (port p) (isometry_port p)

instance : CompleteSpace (Space p) := inferInstance

instance : Infinite (Space p) := Infinite.of_injective
  (MetricAmalgam.core (port p) (isometry_port p))
  (MetricAmalgam.isometry_core (port p) (isometry_port p)).injective

/-- Every color in a finitely punctured piece is detected on its surviving core. -/
theorem detects_colors : DetectsColors (port p) :=
  fun i ↦ Conj5CompletePieces.detects_ports i.1

/-- Every nonconstant finite-puncture coloring has infinitely many actual obstructing pieces. -/
theorem infinitely_many_obstructions (P : Set (Core p)) (hP : P.Finite) (χ : Core p → Bool)
    (hχ : ∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l) :
    ∃ I : Set (Copies p), I.Infinite ∧
      ∀ i ∈ I, ObstructsColor (port p) (isometry_port p) i P χ := by
  obtain ⟨Q, hQ⟩ := exists_obstructing_piece p actualStripData P hP χ hχ
  refine ⟨range (fun r : ℝ ↦ (Q, r)), ?_, ?_⟩
  · exact Set.infinite_range_of_injective (fun _ _ he ↦ congrArg Prod.snd he)
  · rintro _ ⟨r, rfl⟩
    exact hQ

/-- Every finite puncture of the constructed complete metric space is connected. -/
theorem preconnectedSpace_compl_finite (F : Set (Space p)) (hF : F.Finite) :
    PreconnectedSpace ↥(Fᶜ) :=
  MetricAmalgam.preconnectedSpace_compl_finite (port p) (isometry_port p)
    (detects_colors p) (infinitely_many_obstructions p) F hF

/-- Every finite puncture is nonempty and connected. -/
theorem isConnected_compl_finite (F : Set (Space p)) (hF : F.Finite) :
    IsConnected Fᶜ :=
  ⟨hF.infinite_compl.nonempty,
    isPreconnected_iff_preconnectedSpace.mpr (preconnectedSpace_compl_finite p F hF)⟩

/-- The bounded carrier coordinate. -/
abbrev Carrier := Conj5CompletePieces.Carrier p.points

/-- The core inclusion in the bounded carrier. -/
def coreMap (k : Core p) : Carrier p :=
  Conj5CompletePieces.coreMap p.sub k.val

/-- The bounded carrier retains the common-core intersection property. -/
theorem carrier_core_intersection (A B : Set (Carrier p))
    (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hAn : ¬A.Subsingleton) (hBn : ¬B.Subsingleton) :
    (A ∩ B ∩ range (coreMap p)).Nonempty := by
  let e : Carrier p ≃ₜ p.points := BoundedMetric.homeomorph
  have hnA : ¬(e '' A).Subsingleton := by
    intro hs
    exact hAn fun x hx y hy ↦ e.injective (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  have hnB : ¬(e '' B).Subsingleton := by
    intro hs
    exact hBn fun x hx y hy ↦ e.injective (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  obtain ⟨z, ⟨⟨x, hx, hxz⟩, ⟨y, hy, hyz⟩⟩, hzD⟩ :=
    p.meet (e '' A) (e '' B)
      (hA.image e e.continuous.continuousOn) (hB.image e e.continuous.continuousOn) hnA hnB
  have hxy : x = y := e.injective (hxz.trans hyz.symm)
  refine ⟨x, ⟨hx, hxy ▸ hy⟩, ⟨⟨z.val, hzD⟩⟩, ?_⟩
  apply e.injective
  rw [hxz]
  exact Subtype.ext rfl

/-- The complete metric counterexample is biconnected and has no dispersion point. -/
theorem biconnected_no_dispersion :
    BiconnectedSpace (Space p) ∧ ¬HasDispersionPoint (Space p) := by
  let hDM := p.sub
  exact @MetricAmalgam.biconnected_no_dispersion (Copies p) (Core p) (Piece p)
    inferInstance inferInstance (fun _ ↦ inferInstance) (port p) (isometry_port p)
    inferInstance inferInstance (fun _ ↦ inferInstance)
    (fun i ↦ Conj5CompletePieces.totallyDisconnectedSpace i.1) inferInstance
    (detects_colors p) (infinitely_many_obstructions p)
    (Carrier p) inferInstance
    (fun i ↦ Conj5CompletePieces.map i.1 hDM) (coreMap p)
    (fun i ↦ Conj5CompletePieces.lipschitz_map i.1 hDM)
    (fun i k ↦ Conj5CompletePieces.map_port i.1 hDM k)
    (fun i x k ↦ Conj5CompletePieces.eq_port_of_map_eq i.1 hDM x k)
    (carrier_core_intersection p)

/-- The constructed complete metric space is nonseparable. -/
theorem not_separableSpace : ¬SeparableSpace (Space p) := by
  apply MetricAmalgam.not_separableSpace (port p) (isometry_port p)
  · intro hc
    have : Countable (Copies p) := hc
    have := nonempty_index p actualStripData
    let Q : Index p actualStripData := Classical.choice this
    have hR : Countable ℝ :=
      (show Function.Injective (fun r : ℝ ↦ (Q, r)) from
        fun _ _ he ↦ congrArg Prod.snd he).countable
    exact not_countable hR
  · intro i
    obtain ⟨x, hx⟩ := actualStripData.exists_nonport
    exact ⟨Conj5CompletePieces.inclusion i.1 x,
      Conj5CompletePieces.inclusion_notMem_range_port i.1 hx⟩

end TopologyByExample.MetricZFC.Complete
