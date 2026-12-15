/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.OmegaOneOmegaTwoPSpace
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.PSpacesCompactness
import TopologyByExample.Theorems.PSpacesPermanence
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# Adjoining generic points to obtain arc-connected spaces

Adjoin to B a set G of points belonging to every nonempty open set.
The old space is closed. When G is a singleton and B is totally disconnected
we get a dispersion point. When G has size continuum every nonempty open
set is arc-connected. Indeed, inject the interior of an interval into G,
avoiding the two prescribed endpoints. A proper closed set can only meet
the resulting arc at the endpoints.

This construction preserves the P-space property. The closed copy of B
supplies obstructions to radiality, countable tightness and local compactness.
A large discrete B supplies obstructions to small weight and limit point
compactness.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.GenericPoints

open FrontierMined

private inductive X (B G : Type)
  | base (b : B)
  | generic (g : G)

open X

variable {B G : Type} [TopologicalSpace B]

private instance : TopologicalSpace (X B G) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (U.Nonempty → ∀ g, generic g ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ trivial⟩
  isOpen_inter U V h k :=
    ⟨h.1.inter k.1, fun ⟨x, hx, hy⟩ g ↦ ⟨h.2 ⟨x, hx⟩ g, k.2 ⟨x, hy⟩ g⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro ⟨x, U, hu, hx⟩ g
      exact mem_sUnion.mpr ⟨_, hu, (hs U hu).2 ⟨x, hx⟩ g⟩

private def extend (G : Type) (U : Set B) : Set (X B G) :=
  {x | match x with
    | base b => b ∈ U
    | generic _ => True}

private theorem extend_open (G : Type) {U : Set B} (h : IsOpen U) : IsOpen (extend G U) :=
  ⟨h, fun _ _ ↦ trivial⟩

private theorem closed_base : IsClosedEmbedding (base : B → X B G) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · exact continuous_def.mpr fun _ h ↦ h.1
  · exact fun _ _ e ↦ base.inj e
  · intro U h
    have he : (base '' U : Set (X B G))ᶜ = extend G Uᶜ := by
      ext x
      cases x <;> simp [extend]
    rw [← isOpen_compl_iff, he]
    exact extend_open _ h.isOpen_compl

private instance [PSpace B] : PSpace (X B G) where
  isOpen_of_isGδ U h := by
    refine ⟨isOpen_of_isGδ (h.preimage closed_base.continuous), ?_⟩
    obtain ⟨u, hu, rfl⟩ := h.eq_iInter_nat
    rintro ⟨x, hx⟩ g
    exact mem_iInter.mpr fun i ↦ (hu i).2 ⟨x, mem_iInter.mp hx i⟩ g

private instance [DiscreteTopology B] : AlexandrovDiscrete (X B G) where
  isOpen_sInter S hs := by
    refine ⟨isOpen_discrete _, ?_⟩
    rintro ⟨x, hx⟩ g
    exact mem_sInter.mpr fun U hu ↦ (hs _ hu).2 ⟨x, mem_sInter.mp hx U hu⟩ g

private instance [Nonempty G] : PreirreducibleSpace (X B G) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨g⟩ := ‹Nonempty G›
    exact ⟨generic g, trivial, hu.2 ⟨x, hx⟩ g, hv.2 ⟨y, hy⟩ g⟩

private instance [TotallyDisconnectedSpace B] : HasDispersionPoint (X B Unit) where
  exists_point := by
    have he : ({generic ()}ᶜ : Set (X B Unit)) = range base := by
      ext x
      cases x <;> simp
    exact ⟨_, he.symm ▸ closed_base.isEmbedding.isTotallyDisconnected_range.mpr inferInstance⟩

private theorem generic_arcs {Y : Type} [TopologicalSpace Y] (f : ℝ → Y)
    (hi : Function.Injective f) (hg : ∀ U : Set Y, IsOpen U → U.Nonempty → ∀ r, f r ∈ U) :
    InjectivelyPathConnectedSpace Y where
  exists_injective_path x y hxy := by
    classical
    have bound (z : Y) : ∃ b : ℝ, ∀ t > b, f t ≠ z := by
      by_cases hz : z ∈ range f
      · obtain ⟨r, rfl⟩ := hz
        exact ⟨r, fun t ht ↦ hi.ne ht.ne'⟩
      exact ⟨0, fun t _ e ↦ hz ⟨t, e⟩⟩
    obtain ⟨a, ha⟩ := bound x
    obtain ⟨b, hb⟩ := bound y
    let r (t : I) := (max a b + 1) + t.val
    have h₁ (t : I) : f (r t) ≠ x := ha _ (by dsimp [r]; linarith [le_max_left a b, t.property.1])
    have h₂ (t : I) : f (r t) ≠ y := hb _ (by dsimp [r]; linarith [le_max_right a b, t.property.1])
    let p (t : I) := if t = 0 then x else if t = 1 then y else f (r t)
    have hp : Continuous p := by
      refine continuous_def.mpr fun U ho ↦ ?_
      rcases U.eq_empty_or_nonempty with rfl | hu
      · simp
      rw [← isClosed_compl_iff]
      have hs : (p ⁻¹' U)ᶜ ⊆ {0, 1} := by
        intro t ht
        by_contra hn
        simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
        exact ht (show p t ∈ U by simpa [p, hn.1, hn.2] using hg U ho hu (r t))
      exact ((finite_singleton (1 : I)).insert 0 |>.subset hs).isClosed
    refine ⟨⟨⟨p, hp⟩, by simp [p], by simp [p]⟩, ?_⟩
    intro t u e
    change p t = p u at e
    unfold p at e
    split at e <;> split at e
    all_goals grind only

private instance : InjectivelyPathConnectedSpace (X B ℝ) :=
  generic_arcs generic (fun _ _ e ↦ generic.inj e) (fun _ ho ↦ ho.2)

private instance : LocallyInjectivelyPathConnectedSpace (X B ℝ) where
  exists_open x U ho hx := by
    let f (r : ℝ) : U := ⟨generic r, ho.2 ⟨x, hx⟩ r⟩
    refine ⟨U, ho, hx, Subset.rfl, generic_arcs f ?_ ?_⟩
    · exact fun _ _ e ↦ generic.inj (congrArg Subtype.val e)
    · rintro V hv ⟨z, hz⟩ r
      obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
      exact hw.2 ⟨z.val, hz⟩ r

private theorem core_base [h : CoreCompactSpace (X B G)] : CoreCompactSpace B where
  exists_wayBelowOpen U hu x hx := by
    obtain ⟨V, hv, hxv, hvu⟩ := h.exists_wayBelowOpen _ (extend_open G hu) (base x) hx
    refine ⟨base ⁻¹' V, hv.1, hxv, fun _ hy ↦ hvu.1 hy, ?_⟩
    intro S ho hs
    have hc : extend G U ⊆ ⋃₀ (extend G '' S) := by
      rintro (y | g) hy
      · obtain ⟨W, hw, hwy⟩ := mem_sUnion.mp (hs hy)
        exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hw, hwy⟩
      · obtain ⟨W, hw, _⟩ := mem_sUnion.mp (hs hx)
        exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hw, trivial⟩
    have hopen : ∀ W ∈ extend G '' S, IsOpen W := by
      rintro _ ⟨W, hw, rfl⟩
      exact extend_open _ (ho _ hw)
    obtain ⟨F, hf, hfin, hcov⟩ := hvu.2 _ hopen hc
    let g (W : Set (X B G)) := base ⁻¹' W
    refine ⟨g '' F, ?_, hfin.image _, ?_⟩
    · rintro _ ⟨W, hw, rfl⟩
      obtain ⟨Z, hz, rfl⟩ := hf hw
      exact hz
    · intro y hy
      obtain ⟨W, hw, hyw⟩ := mem_sUnion.mp (hcov hy)
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hw, hyw⟩

private abbrev P := OmegaOneOmegaTwoPSpace
private abbrev A := X P ℝ
private abbrev D := X P Unit
private abbrev Beta := X (Ultrafilter ℕ) ℝ

private instance : PSpace P := OmegaOneOmegaTwoPSpace.pSpace
private instance : TotallyDisconnectedSpace P := OmegaOneOmegaTwoPSpace.totallyDisconnectedSpace

private theorem not_radial : ¬RadialSpace (X P G) := by
  intro h
  exact OmegaOneOmegaTwoPSpace.not_radialSpace
    (CompactHausdorff.radialSpace_of_embedding (closed_base (G := G)).isEmbedding)

private theorem not_discrete : ¬DiscreteTopology P := by
  intro h
  exact OmegaOneOmegaTwoPSpace.not_radialSpace CompactHausdorff.frechetUrysohn_radial

private theorem not_tight : ¬CountablyTightSpace A := by
  intro h
  have ht : CountablyTightSpace P :=
    CompactHausdorff.countablyTightSpace_of_embedding (closed_base (G := ℝ)).isEmbedding
  apply not_discrete
  refine discreteTopology_iff_forall_isClosed.mpr fun S ↦ isClosed_of_closure_subset ?_
  intro x hx
  obtain ⟨C, hc, hcount, hxc⟩ := ht.out S x hx
  rw [(PSpace.isClosed_of_countable hcount).closure_eq] at hxc
  exact hc hxc

private theorem not_seq : ¬SequentialSpace A :=
  fun _ ↦ not_tight CompactHausdorff.sequential_countablyTight

private theorem not_frechet : ¬FrechetUrysohnSpace A := fun _ ↦ not_seq inferInstance

private theorem not_weak : ¬WeaklyLocallyCompactSpace A := by
  intro h
  have : WeaklyLocallyCompactSpace P := (closed_base (G := ℝ)).weaklyLocallyCompactSpace
  exact not_discrete PSpace.discreteTopology_of_weaklyLocallyCompactSpace

private theorem not_core : ¬CoreCompactSpace A := by
  intro h
  have : CoreCompactSpace P := core_base (G := ℝ)
  exact not_discrete PSpace.discreteTopology_of_coreCompactSpace

private instance : ContainsBetaNat Beta := ⟨⟨_, closed_base.isEmbedding⟩⟩

private structure Large where
  val : Set ℝ

private instance : TopologicalSpace Large := ⊥
private instance : DiscreteTopology Large := ⟨rfl⟩

private abbrev Big := X Large ℝ

private theorem not_weight : ¬WeightAtMostContinuum Big := by
  intro h
  obtain ⟨S, hs, hcard⟩ := h.out
  have aux (b : Large) : ∃ U : S, base b ∈ U.val ∧ U.val ⊆ extend ℝ {b} := by
    obtain ⟨U, hu, hb, he⟩ := hs.exists_subset_of_mem_open
      (show base b ∈ extend ℝ {b} from rfl) (extend_open ℝ (isOpen_discrete _))
    exact ⟨⟨U, hu⟩, hb, he⟩
  choose f hf using aux
  have hi : Function.Injective f := by
    intro a b e
    exact (hf b).2 (show base a ∈ (f b).val by rw [← e]; exact (hf a).1)
  have hl := Cardinal.mk_le_of_injective (hi.comp
    (show Function.Injective Large.mk from fun _ _ e ↦ congrArg Large.val e))
  rw [mk_set, mk_real] at hl
  exact (cantor _).not_ge (hl.trans hcard)

private theorem not_limit : ¬∀ s : Set Big, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro h
  have hi : Function.Injective (base : Large → Big) := fun _ _ e ↦ base.inj e
  have : Infinite Large := Infinite.of_injective (fun r : ℝ ↦ Large.mk {r})
    (fun _ _ e ↦ singleton_injective (congrArg Large.val e))
  obtain ⟨x, hx⟩ := h _ (infinite_range_of_injective hi)
  cases x with
  | base b =>
    obtain ⟨_, ⟨hm, a, rfl⟩, hn⟩ := accPt_iff_nhds.mp hx _
      ((extend_open ℝ (isOpen_discrete ({b} : Set Large))).mem_nhds rfl)
    exact hn (congrArg base (show a = b from hm))
  | generic g =>
    obtain ⟨_, ⟨hm, a, rfl⟩, _⟩ := accPt_iff_nhds.mp hx _
      ((extend_open ℝ (isOpen_discrete (∅ : Set Large))).mem_nhds trivial)
    exact hm

public section

/-- TBE-OP-8839. Arc-connected, contains $βℕ$, extremally disconnected. -/
theorem op8839 : Curated100Frontier8839 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9204. Contains $βℕ$, hyperconnected, locally arc-connected. -/
theorem op9204 : Curated100Frontier9204 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9524. Countable dispersion set, $P$-space, not radial. -/
theorem op9524 : Curated100Frontier9524 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9649. Dispersion point, $P$-space, not radial. -/
theorem op9649 : Curated100Frontier9649 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9833. Arc-connected, extremally disconnected, not weight at most $𝔠$. -/
theorem op9833 : Curated100Frontier9833 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_weight⟩

/-- TBE-OP-9969. Biconnected, $P$-space, not radial. -/
theorem op9969 : Curated100Frontier9969 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10100. Hyperconnected, locally arc-connected, not weight at most $𝔠$. -/
theorem op10100 : Curated100Frontier10100 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_weight⟩

/-- TBE-OP-10553. Arc-connected, $P$-space, not Fréchet–Urysohn. -/
theorem op10553 : Curated100Frontier10553 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_frechet⟩

/-- TBE-OP-10637. Locally arc-connected, $P$-space, not Fréchet–Urysohn. -/
theorem op10637 : Curated100Frontier10637 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_frechet⟩

/-- TBE-OP-10724. Arc-connected, $P$-space, not countably tight. -/
theorem op10724 : Curated100Frontier10724 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10761. Locally arc-connected, $P$-space, not locally compact. -/
theorem op10761 : Curated100Frontier10761 :=
  ⟨A, inferInstance, inferInstance, inferInstance, (fun _ ↦ not_weak inferInstance)⟩

/-- TBE-OP-10791. Locally arc-connected, $P$-space, not countably tight. -/
theorem op10791 : Curated100Frontier10791 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10820. Arc-connected, $P$-space, not sequential. -/
theorem op10820 : Curated100Frontier10820 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-10861. Locally arc-connected, $P$-space, not sequential. -/
theorem op10861 : Curated100Frontier10861 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-10916. Alexandrov, arc-connected, not limit point compact. -/
theorem op10916 : Curated100Frontier10916 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_limit⟩

/-- TBE-OP-10918. Alexandrov, arc-connected, not weight at most $𝔠$. -/
theorem op10918 : Curated100Frontier10918 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_weight⟩

/-- TBE-OP-10932. Arc-connected, $P$-space, not radial. -/
theorem op10932 : Curated100Frontier10932 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10933. Arc-connected, $P$-space, not weakly locally compact. -/
theorem op10933 : Curated100Frontier10933 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-10934. Arc-connected, $P$-space, not weight at most $𝔠$. -/
theorem op10934 : Curated100Frontier10934 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_weight⟩

/-- TBE-OP-10937. Arc-connected, $P$-space, not limit point compact. -/
theorem op10937 : Curated100Frontier10937 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_limit⟩

/-- TBE-OP-10962. Contains $βℕ$, extremally disconnected, locally arc-connected. -/
theorem op10962 : Curated100Frontier10962 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-11004. Locally arc-connected, $P$-space, not radial. -/
theorem op11004 : Curated100Frontier11004 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-11005. Locally arc-connected, $P$-space, not weakly locally compact. -/
theorem op11005 : Curated100Frontier11005 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-11042. Locally arc-connected, $P$-space, not core compact. -/
theorem op11042 : Curated100Frontier11042 :=
  ⟨A, inferInstance, inferInstance, inferInstance, not_core⟩

end

end TopologyByExample.OpenProblems.Solutions.GenericPoints
