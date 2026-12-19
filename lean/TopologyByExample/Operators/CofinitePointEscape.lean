/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePointHomeoTransfers
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Tactic.TypeStar

/-!
# Failure of composition on cofinite-point extensions

Tests at the extra point can be met by fixing a finite set. An infinite compact
set still has points available for small motions, followed by motions outside
all the compact sets tested in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.CofinitePoint

open OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] [T2Space X]

private theorem control {K U : Set (CofinitePoint X)}
    (hk : IsCompact K) (hu : IsOpen U) (h : K ⊆ U) :
    ∃ C F : Set X, IsCompact C ∧ F.Finite ∧ F ⊆ C ∧
      ∀ x ∉ F, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
        ∀ f : X ≃ₜ X, (∀ z ∈ C, f z = z ∨ z ∈ V ∧ f z ∈ V) →
          MapsTo (extendHomeo f) K U := by
  by_cases hp : point ∈ K
  · let F := base ⁻¹' Uᶜ
    have hf : F.Finite := ((isOpen_iff'.mp hu).2 (h hp)).preimage base_injective.injOn
    refine ⟨F, F, hf.isCompact, hf, subset_rfl, fun x hx ↦
      ⟨Fᶜ, hf.isClosed.isOpen_compl, hx, fun f he ↦ ?_⟩⟩
    rw [mapsTo_iff_of_point_mem _ (extendHomeo_point f) (h hp)]
    intro z hz
    have hz' : z ∈ F := hz
    refine ⟨z, fun hzK ↦ hz (h hzK), ?_⟩
    rw [extendHomeo_base, (he z hz').resolve_right (fun ht ↦ ht.1 hz')]
  have hc := isCompact_preimage_base hk hp
  refine ⟨base ⁻¹' K, ∅, hc, finite_empty, empty_subset _, fun x _ ↦ ?_⟩
  by_cases hx : base x ∈ K
  · refine ⟨base ⁻¹' U, (isOpen_iff'.mp hu).1, h hx, fun f he ↦ ?_⟩
    rw [mapsTo_extendHomeo_iff_of_point_notMem f hp]
    intro z hz
    rcases he z hz with e | e
    · rw [e]
      exact h hz
    · exact e.2
  · refine ⟨(base ⁻¹' K)ᶜ, hc.isClosed.isOpen_compl, hx, fun f he ↦ ?_⟩
    rw [mapsTo_extendHomeo_iff_of_point_notMem f hp]
    intro z hz
    rw [(he z hz).resolve_right (fun ht ↦ ht.1 hz)]
    exact h hz

attribute [local instance] compactOpenHomeoTopology

private theorem controls {A : Set (CofinitePoint X ≃ₜ CofinitePoint X)}
    (ha : IsOpen A) (hi : Homeomorph.refl _ ∈ A) {L : Set X} (hl : L.Infinite) :
    ∃ (C V : Set X) (x : X), IsCompact C ∧ IsOpen V ∧ x ∈ L ∧ x ∈ V ∧
      ∀ f : X ≃ₜ X, (∀ z ∈ C, f z = z ∨ z ∈ V ∧ f z ∈ V) → extendHomeo f ∈ A := by
  classical
  rw [isOpen_induced_iff] at ha
  obtain ⟨D, hd, rfl⟩ := ha
  rw [ContinuousMap.compactOpen_eq] at hd
  have hb := isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K U : Set (CofinitePoint X)) ↦
      {f : C(CofinitePoint X, CofinitePoint X) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hs, hsub⟩, rfl⟩, hiS, hD⟩ := hb.isOpen_iff.1 hd _ hi
  have : Finite S := hs.to_subtype
  have test (s : S) : ∃ K U : Set (CofinitePoint X), IsCompact K ∧ IsOpen U ∧
      K ⊆ U ∧ s.val = {f : C(CofinitePoint X, CofinitePoint X) | MapsTo f K U} := by
    obtain ⟨K, hk, U, hu, e⟩ := hsub s.property
    refine ⟨K, U, hk, hu, ?_, e.symm⟩
    have h := hiS s.val s.property
    rw [← e] at h
    exact h
  choose K U hk hu hku he using test
  choose C F hc hf _hv chooseV using fun s ↦ control (hk s) (hu s) (hku s)
  obtain ⟨x, hxl, hxf⟩ := hl.exists_notMem_finite (finite_iUnion hf)
  choose V hv hx htest using fun s ↦ chooseV s x (fun h ↦ hxf (mem_iUnion.mpr ⟨s, h⟩))
  refine ⟨⋃ s, C s, ⋂ s, V s, x, isCompact_iUnion hc, isOpen_iInter_of_finite hv,
    hxl, mem_iInter.mpr hx, fun f h ↦ hD ?_⟩
  intro t ht
  let s : S := ⟨t, ht⟩
  change (extendHomeo f).toContinuousMap ∈ s.val
  rw [he s]
  exact htest s f fun z hz ↦ (h z (mem_iUnion.mpr ⟨s, hz⟩)).imp_right fun a ↦
    ⟨mem_iInter.mp a.1 s, mem_iInter.mp a.2 s⟩

variable [HomogeneousSpace X] [ZeroDimensionalSpace X]

private theorem move {V : Set X} (hv : IsOpen V) {x y : X} (hx : x ∈ V) (hy : y ∈ V) :
    ∃ f : X ≃ₜ X, f x = y ∧ ∀ z ∉ V, f z = z := by
  by_cases e : x = y
  · exact ⟨Homeomorph.refl X, e, fun _ _ ↦ rfl⟩
  obtain ⟨g, hg⟩ := HomogeneousSpace.out x y
  obtain ⟨B, hb, hxb, hby⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_compl_singleton (x := y)) (show x ∈ ({y} : Set X)ᶜ from e)
  have h : x ∈ V ∩ B ∩ g ⁻¹' (V ∩ Bᶜ) :=
    ⟨⟨hx, hxb⟩, by rw [mem_preimage, hg]; exact ⟨hy, fun h ↦ hby h rfl⟩⟩
  obtain ⟨D, hd, hxd, hdv⟩ := exists_isClopen_mem_of_isOpen
    ((hv.inter hb.isOpen).inter ((hv.inter hb.compl.isOpen).preimage g.continuous)) h
  have sep : ∀ z ∈ D, g z ∉ D := fun _ a b ↦ (hdv a).2.2 (hdv b).1.2
  refine ⟨clopenSwap g D hd sep, (clopenSwap_apply_of_mem g D hd sep hxd).trans hg, ?_⟩
  intro z hz
  exact clopenSwap_apply_of_not_mem _ _ _ _ (fun a ↦ hz (hdv a).1.1)
    (fun b ↦ hz (by simpa using (hdv b).2.1))

omit [ZeroDimensionalSpace X] [T2Space X] in
private theorem escape (hw : ¬WeaklyLocallyCompactSpace X) {C V : Set X} (hc : IsCompact C)
    (hv : IsOpen V) {x : X} (hx : x ∈ V) : ∃ y ∈ V, y ∉ C := by
  by_contra! h
  apply hw
  refine ⟨fun z ↦ ?_⟩
  obtain ⟨g, hg⟩ := HomogeneousSpace.out x z
  exact ⟨g '' C, hc.image g.continuous, Filter.mem_of_superset
    ((g.isOpenMap _ hv).mem_nhds ⟨x, hx, hg⟩) (image_mono h)⟩

/-- On the cofinite-point extension, finite tests at the extra point cannot prevent
a pair of small homeomorphisms carrying a point of an infinite compact set outside
a prescribed open neighbourhood. -/
theorem not_compactOpenHomeoGroup (hw : ¬WeaklyLocallyCompactSpace X)
    (ha : ¬AnticompactSpace X) : ¬CompactOpenHomeoGroup (CofinitePoint X) := by
  intro h
  rw [anticompactSpace_iff] at ha
  push Not at ha
  obtain ⟨L, hl, hli⟩ := ha
  obtain ⟨a, hal⟩ := Set.Infinite.nonempty hli
  obtain ⟨b, _, hb⟩ := escape hw hl isOpen_univ (mem_univ a)
  obtain ⟨B, hB, hbB, hBl⟩ := exists_isClopen_mem_of_isOpen hl.isClosed.isOpen_compl hb
  have test := isOpen_setOf_mapsTo (hl.image openEmbedding.continuous)
    (openEmbedding.isOpenMap _ hB.compl.isOpen)
  have ho := test.preimage h.continuous_comp
  have hid : MapsTo ((Homeomorph.refl _).trans (Homeomorph.refl _)) (base '' L) (base '' Bᶜ) :=
    image_mono (fun _ hl' hB' ↦ hBl hB' hl')
  obtain ⟨P, Q, hp, hq, hip, hiq, hpq⟩ := isOpen_prod_iff.mp ho _ _ hid
  obtain ⟨C, V, x, hc, hv, hxl, hx, ok⟩ := controls (hp.inter hq) ⟨hip, hiq⟩ hli
  obtain ⟨y, hy, hyc⟩ := escape hw hc hv hx
  obtain ⟨z, hz, hzc⟩ := escape hw hc hB.isOpen hbB
  obtain ⟨f, hf, hfv⟩ := move hv hx hy
  obtain ⟨g, hg, hgc⟩ := move hc.isClosed.isOpen_compl hyc hzc
  have fp := (ok f fun t _ ↦ by
    by_cases ht : t ∈ V
    · exact .inr ⟨ht, by_contra fun hn ↦ hn ((f.injective (hfv _ hn)).symm ▸ ht)⟩
    · exact .inl (hfv _ ht)).1
  have gq := (ok g fun t ht ↦ .inl (hgc _ (fun hn ↦ hn ht))).2
  have hout : MapsTo ((extendHomeo f).trans (extendHomeo g)) (base '' L) (base '' Bᶜ) :=
    @hpq (extendHomeo f, extendHomeo g) ⟨fp, gq⟩
  obtain ⟨w, hw', ew⟩ := hout (mem_image_of_mem base hxl)
  change base w = base (g (f x)) at ew
  rw [hf, hg] at ew
  exact hw' ((base_injective ew).symm ▸ hz)

/-- A necessary condition for the compact-open group property of the extension. -/
theorem compactOpen_alternatives (h : CompactOpenHomeoGroup (CofinitePoint X)) :
    WeaklyLocallyCompactSpace X ∨ AnticompactSpace X :=
  or_iff_not_imp_left.mpr fun hw ↦ by_contra fun ha ↦ not_compactOpenHomeoGroup hw ha h

end TopologyByExample.CofinitePoint
