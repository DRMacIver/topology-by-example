/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedMetricAmalgamMaps
public import TopologyByExample.Theorems.CompleteBiconnectedCarrierTransfer
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Data.Set.Finite.Basic

/-!
# Connected finite punctures of a metric amalgam

Robust detection of colors by the ports and infinitely repeated obstruction
pieces force every finite puncture of the amalgam to be connected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Function Metric Topology

namespace TopologyByExample.MetricAmalgam

variable {ι K : Type*} {E : ι → Type*}
variable [Nonempty K] [MetricSpace K] [∀ i, MetricSpace (E i)]
variable (e : ∀ i, K → E i) (he : ∀ i, Isometry (e i))

/-- Every color occurring after a finite deletion occurs at a surviving port. -/
def DetectsColors : Prop :=
  ∀ i (P : Set (E i)), P.Finite → ∀ f : ↥(Pᶜ) → Bool, Continuous f →
    ∀ x : ↥(Pᶜ), ∃ (k : K) (hk : e i k ∉ P), f ⟨e i k, hk⟩ = f x

/-- A surviving core point regarded as a point of a punctured piece. -/
def puncturedPort (i : ι) (P : Set K) (k : ↥(Pᶜ)) : ↥((e i '' P)ᶜ) :=
  ⟨e i k, by
    rintro ⟨l, hl, h⟩
    exact k.property ((he i).injective h ▸ hl)⟩

/-- A piece prohibits extending the specified core coloring after deleting its
specified core ports. -/
def ObstructsColor (i : ι) (P : Set K) (χ : K → Bool) : Prop :=
  ∀ f : ↥((e i '' P)ᶜ) → Bool, Continuous f →
    ¬∀ k : ↥(Pᶜ), f (puncturedPort e he i P k) = χ k

variable [Nonempty ι] [CompleteSpace K]

/-- Infinitely many pieces contain one whose bulk misses a prescribed finite set. -/
theorem exists_piece_bulk_disjoint_finite (F : Set (Space e he)) (hF : F.Finite)
    (I : Set ι) (hI : I.Infinite) :
    ∃ i ∈ I, ∀ x ∈ F, x ∉ range (core e he) → x ∉ range (ofPiece e he i) := by
  classical
  by_contra! h
  choose x hxF hxC hxi using fun i : I ↦ h i i.property
  have hinj : Injective x := by
    intro i j hij
    apply Subtype.ext
    by_contra hne
    obtain ⟨a, ha⟩ := hxi i
    obtain ⟨b, hb⟩ := hxi j
    have hab : ofPiece e he i a = ofPiece e he j b := ha.trans (hij.trans hb.symm)
    exact hxC i (ha ▸ ofPiece_eq_of_ne_mem_core e he hne hab)
  have : Infinite I := hI.to_subtype
  exact (infinite_range_of_injective hinj) (hF.subset (range_subset_iff.mpr hxF))

omit [CompleteSpace K] in
/-- A color occurring in a finite puncture of the amalgam occurs on its core. -/
theorem exists_core_same_color (hdet : DetectsColors e) (F : Set (Space e he))
    (hF : F.Finite) (f : ↥(Fᶜ) → Bool) (hf : Continuous f) (x : ↥(Fᶜ)) :
    ∃ (k : K) (hk : core e he k ∉ F), f ⟨core e he k, hk⟩ = f x := by
  obtain ⟨i, y, hy⟩ := exists_piece e he x.val
  let P : Set (E i) := ofPiece e he i ⁻¹' F
  have hP : P.Finite := hF.preimage (isometry_ofPiece e he i).injective.injOn
  let into : ↥(Pᶜ) → ↥(Fᶜ) := fun z ↦ ⟨ofPiece e he i z, z.property⟩
  have hi : Continuous into :=
    ((isometry_ofPiece e he i).continuous.comp continuous_subtypeVal).subtype_mk _
  have hyP : y ∉ P := by
    change ofPiece e he i y ∉ F
    rw [hy]
    exact x.property
  obtain ⟨k, hk, heq⟩ := hdet i P hP (f ∘ into) (hf.comp hi) ⟨y, hyP⟩
  have hk' : core e he k ∉ F := by simpa [P, ← core_eq_ofPiece e he i k] using hk
  refine ⟨k, hk', ?_⟩
  convert heq using 1
  · congr 1
    exact Subtype.ext (core_eq_ofPiece e he i k)
  · congr 1
    exact Subtype.ext hy.symm

/-- Infinite repetition of every coloring obstruction gives connected finite
punctures of the actual complete metric amalgam. -/
theorem preconnectedSpace_compl_finite (hdet : DetectsColors e)
    (hobs : ∀ (P : Set K), P.Finite → ∀ χ : K → Bool,
      (∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l) →
      ∃ I : Set ι, I.Infinite ∧ ∀ i ∈ I, ObstructsColor e he i P χ)
    (F : Set (Space e he)) (hF : F.Finite) : PreconnectedSpace ↥(Fᶜ) := by
  classical
  apply preconnectedSpace_of_forall_constant
  intro f hf x y
  by_contra hxy
  obtain ⟨k, hk, hkf⟩ := exists_core_same_color e he hdet F hF f hf x
  obtain ⟨l, hl, hlf⟩ := exists_core_same_color e he hdet F hF f hf y
  let P : Set K := core e he ⁻¹' F
  have hP : P.Finite := hF.preimage (isometry_core e he).injective.injOn
  let χ : K → Bool := fun k ↦ if hk : core e he k ∈ F then false else f ⟨core e he k, hk⟩
  have hχ : ∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l := by
    refine ⟨k, hk, l, hl, ?_⟩
    simpa only [χ, dite_eq_right hk, dite_eq_right hl, hkf, hlf] using hxy
  obtain ⟨I, hI, hIo⟩ := hobs P hP χ hχ
  obtain ⟨i, hiI, hi⟩ := exists_piece_bulk_disjoint_finite e he F hF I hI
  have hsafe : ∀ z : ↥((e i '' P)ᶜ), ofPiece e he i z ∉ F := by
    intro z hz
    have hc : ofPiece e he i z ∈ range (core e he) := by
      by_contra hn
      exact hi _ hz hn (mem_range_self z.val)
    obtain ⟨k, hki⟩ := hc
    have hki' : e i k = z :=
      (isometry_ofPiece e he i).injective ((core_eq_ofPiece e he i k).symm.trans hki)
    exact z.property ⟨k, (show k ∈ P by simpa [P, hki] using hz), hki'⟩
  let into : ↥((e i '' P)ᶜ) → ↥(Fᶜ) := fun z ↦ ⟨ofPiece e he i z, hsafe z⟩
  have hinto : Continuous into :=
    ((isometry_ofPiece e he i).continuous.comp continuous_subtypeVal).subtype_mk _
  apply hIo i hiI (f ∘ into) (hf.comp hinto)
  intro k
  have hk : core e he k ∉ F := k.property
  simp only [χ, dite_eq_right hk, comp_apply]
  congr 1
  exact Subtype.ext (core_eq_ofPiece e he i k).symm

omit [Nonempty K] [Nonempty ι] [CompleteSpace K] in
/-- Repeating each piece countably often supplies infinitely many copies of
every obstruction. -/
theorem repeated_obstructions
    (hobs : ∀ (P : Set K), P.Finite → ∀ χ : K → Bool,
      (∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l) → ∃ i, ObstructsColor e he i P χ)
    (P : Set K) (hP : P.Finite) (χ : K → Bool)
    (hχ : ∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l) :
    ∃ I : Set (ι × ℕ), I.Infinite ∧ ∀ q ∈ I,
      ObstructsColor (fun q : ι × ℕ ↦ e q.1) (fun q ↦ he q.1) q P χ := by
  obtain ⟨i, hi⟩ := hobs P hP χ hχ
  refine ⟨range (fun n : ℕ ↦ (i, n)), infinite_range_of_injective ?_, ?_⟩
  · intro n m h
    exact congrArg Prod.snd h
  · rintro _ ⟨n, rfl⟩
    exact hi

/-- The countably repeated family of a set of obstruction pieces has connected
finite punctures. -/
theorem preconnectedSpace_compl_finite_repeated (hdet : DetectsColors e)
    (hobs : ∀ (P : Set K), P.Finite → ∀ χ : K → Bool,
      (∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l) → ∃ i, ObstructsColor e he i P χ)
    (F : Set (Space (fun q : ι × ℕ ↦ e q.1) (fun q ↦ he q.1))) (hF : F.Finite) :
    PreconnectedSpace ↥(Fᶜ) :=
  preconnectedSpace_compl_finite _ _ (fun q ↦ hdet q.1)
    (repeated_obstructions e he hobs) F hF

variable [∀ i, CompleteSpace (E i)] [∀ i, TotallyDisconnectedSpace (E i)] [Infinite K]

/-- The complete metric amalgam is biconnected without a dispersion point when
its carrier has the core intersection property and its pieces detect and
obstruct the required colors. -/
theorem biconnected_no_dispersion
    (hdet : DetectsColors e)
    (hobs : ∀ (P : Set K), P.Finite → ∀ χ : K → Bool,
      (∃ k ∉ P, ∃ l ∉ P, χ k ≠ χ l) →
      ∃ I : Set ι, I.Infinite ∧ ∀ i ∈ I, ObstructsColor e he i P χ)
    {M : Type*} [MetricSpace M] (g : ∀ i, E i → M) (c : K → M)
    (hg : ∀ i, LipschitzWith 1 (g i)) (hc : ∀ i k, g i (e i k) = c k)
    (hcore : ∀ i x k, g i x = c k → x = e i k)
    (hinter : ∀ A B : Set M, IsPreconnected A → IsPreconnected B →
      ¬A.Subsingleton → ¬B.Subsingleton → (A ∩ B ∩ range c).Nonempty) :
    BiconnectedSpace (Space e he) ∧ ¬HasDispersionPoint (Space e he) := by
  have hpunct (F : Set (Space e he)) (hF : F.Finite) : IsPreconnected Fᶜ :=
    isPreconnected_iff_preconnectedSpace.mpr
      (preconnectedSpace_compl_finite e he hdet hobs F hF)
  let : PreconnectedSpace (Space e he) :=
    ⟨by simpa only [compl_empty] using hpunct ∅ finite_empty⟩
  have : Infinite (Space e he) := Infinite.of_injective (core e he) (isometry_core e he).injective
  refine ⟨biconnectedSpace_of_core_intersection (lipschitz_map e he g c hg hc).continuous
    (isTotallyDisconnected_fiber e he g c hg hc hcore) (range c) ?_ hinter,
    not_hasDispersionPoint_of_preconnected_punctures (fun x ↦ hpunct {x} (finite_singleton x))⟩
  rintro _ ⟨k, rfl⟩ x hx y hy
  exact ((map_eq_core_iff e he g c hg hc hcore x k).mp hx).trans
    ((map_eq_core_iff e he g c hg hc hcore y k).mp hy).symm

end TopologyByExample.MetricAmalgam
