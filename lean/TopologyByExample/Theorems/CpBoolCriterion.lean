/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpBoolCompact
public import TopologyByExample.Theorems.CpBoolRestriction
public import TopologyByExample.Theorems.CpBoolScattered
public import TopologyByExample.Theorems.CpCompact
import Mathlib.MeasureTheory.Measure.Regular

/-!
# Compact generation of pointwise convergence on σ-compact domains

Two-value interpolation makes every non-scattered compact subspace an
obstruction to compact generation. This includes the case of Boolean
functions on a totally separated space and of real functions on a
Tychonoff space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A sequentially closed support bound on a compact subspace obstructs compact
generation whenever two distinct values can be prescribed on disjoint finite
and compact sets. -/
theorem scattered_compact_of_interpolation [T2Space X] [MetrizableSpace Y]
    {a b : Y} (hab : a ≠ b)
    (hint : ∀ F B : Set X, F.Finite → IsCompact B → Disjoint F B →
      ∃ g : PointwiseFunctionSpace X Y, (∀ x ∈ F, g.toFun x = a) ∧ ∀ x ∈ B, g.toFun x = b)
    (h : CompactlyGeneratedSpace (PointwiseFunctionSpace X Y))
    {K : Set X} (hk : IsCompact K) : ScatteredSpace K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  by_contra hn
  obtain ⟨q, hq, hsur⟩ := exists_surjective_unitInterval_of_not_scattered hn
  let z : K → ℝ := Subtype.val ∘ q
  have hz : Continuous z := continuous_subtypeVal.comp hq
  have hm : 0 < volume (range z) := by
    rw [show z = Subtype.val ∘ q from rfl, range_comp, hsur.range_eq, image_univ,
      Subtype.range_coe, Real.volume_Icc]
    simp
  obtain ⟨r, hr, hr'⟩ := exists_between hm
  let A := {g : PointwiseFunctionSpace K Y | volume (z '' {x | g.toFun x ≠ b}) ≤ r}
  let i : C(K, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hc : IsClosed (precomp i ⁻¹' A) :=
    isClosed_preimage_of_isSeqClosed (continuous_precomp i)
      (isSeqClosed_measure_support volume z b r)
  let f : PointwiseFunctionSpace X Y := ⟨ContinuousMap.const X a⟩
  have hf : f ∈ closure (precomp i ⁻¹' A) := by
    refine mem_closure_iff.mpr fun N hN ha ↦ ?_
    obtain ⟨F, V, hv, hF⟩ := exists_finset_nhds (hN.mem_nhds ha)
    let D := (Subtype.val : K → X) ⁻¹' (F : Set X)
    have hd : D.Finite := F.finite_toSet.preimage Subtype.val_injective.injOn
    have hsmall : volume (z '' D) < r := by rwa [(hd.image z).measure_zero volume]
    obtain ⟨U, hu, ho, hmU⟩ := exists_isOpen_lt_of_lt _ r hsmall
    let B := Subtype.val '' (z ⁻¹' Uᶜ)
    have hb : IsCompact B := (ho.isClosed_compl.preimage hz).isCompact.image continuous_subtypeVal
    have hfb : Disjoint (F : Set X) B := by
      rw [disjoint_left]
      rintro _ hx ⟨x, hxu, rfl⟩
      exact hxu (hu (mem_image_of_mem z (show x ∈ D from hx)))
    obtain ⟨g, hg, he⟩ := hint _ _ F.finite_toSet hb hfb
    refine ⟨g, hF g (fun x hx ↦ ?_), le_trans (measure_mono ?_) hmU.le⟩
    · rw [hg x hx]
      exact mem_of_mem_nhds (hv x)
    rintro _ ⟨x, hx, rfl⟩
    exact by_contra fun hxu ↦ hx (he x.val ⟨x, hxu, rfl⟩)
  rw [hc.closure_eq] at hf
  change volume (z '' {x | (precomp i f).toFun x ≠ b}) ≤ r at hf
  have eq : {x | (precomp i f).toFun x ≠ b} = univ := eq_univ_of_forall fun _ ↦ hab
  rw [eq, image_univ] at hf
  exact hr'.not_ge hf

/-- For a totally separated domain and a nontrivial metrizable target,
compact generation forces every compact subspace of the domain to be scattered. -/
theorem scattered_compact_of_totallySeparated [TotallySeparatedSpace X]
    [MetrizableSpace Y] [Nontrivial Y]
    (h : CompactlyGeneratedSpace (PointwiseFunctionSpace X Y))
    {K : Set X} (hk : IsCompact K) : ScatteredSpace K := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  exact scattered_compact_of_interpolation hab
    (fun _ _ hf hb hd ↦ exists_clopen_interpolant hf.isCompact hb hd a b) h hk

/-- A nonconstant path in the target yields the same compact obstruction
on a Tychonoff domain. -/
theorem scattered_compact_of_path [T35Space X] [MetrizableSpace Y]
    (hp : ¬TotallyPathDisconnectedSpace Y)
    (h : CompactlyGeneratedSpace (PointwiseFunctionSpace X Y))
    {K : Set X} (hk : IsCompact K) : ScatteredSpace K := by
  rw [totallyPathDisconnectedSpace_iff] at hp
  push Not at hp
  obtain ⟨a, b, ⟨p⟩, hab⟩ := hp
  refine scattered_compact_of_interpolation hab ?_ h hk
  intro F B hf hb hd
  obtain ⟨g, hg, he⟩ := exists_path_interpolant p hf hb.isClosed.isOpen_compl
    (disjoint_left.mp hd)
  exact ⟨g, hg, fun x hx ↦ he x (notMem_compl_iff.mpr hx)⟩

/-- On σ-compact domains with all compact subsets scattered, pointwise
convergence into a metrizable space is Fréchet–Urysohn. -/
theorem frechet_of_scattered_compacts [SigmaCompactSpace X] [MetrizableSpace Y]
    (h : ∀ K : Set X, IsCompact K → ScatteredSpace K) :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Y) :=
  frechet_of_scattered_cover (isCompact_compactCovering X)
    (fun n ↦ h _ (isCompact_compactCovering X n)) (iUnion_compactCovering X)

/-- For totally separated σ-compact domains and metrizable targets,
compact generation of the pointwise topology implies the Fréchet–Urysohn property. -/
theorem frechet_of_totallySeparated_sigmaCompact (ht : TotallySeparatedSpace X)
    (hs : SigmaCompactSpace X) (hy : MetrizableSpace Y)
    (hk : CompactlyGeneratedSpace (PointwiseFunctionSpace X Y)) :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Y) := by
  rcases subsingleton_or_nontrivial Y with h | h
  · have : Subsingleton (PointwiseFunctionSpace X Y) :=
      ⟨fun _ _ ↦ isEmbedding_toFun.injective (Subsingleton.elim _ _)⟩
    infer_instance
  exact frechet_of_scattered_compacts fun _ ↦ scattered_compact_of_totallySeparated hk

/-- For σ-compact Tychonoff domains and metrizable targets containing a
nonconstant path, compact generation implies the Fréchet–Urysohn property. -/
theorem pathDisconnected_or_frechet_of_sigmaCompact
    (ht : CompletelyRegularSpace X ∧ T2Space X) (hs : SigmaCompactSpace X)
    (hy : MetrizableSpace Y) (hk : CompactlyGeneratedSpace (PointwiseFunctionSpace X Y)) :
    TotallyPathDisconnectedSpace Y ∨ FrechetUrysohnSpace (PointwiseFunctionSpace X Y) := by
  let := ht.1
  let := ht.2
  have : T35Space X := {}
  exact or_iff_not_imp_left.mpr fun hp ↦
    frechet_of_scattered_compacts fun _ ↦ scattered_compact_of_path hp hk

end TopologyByExample.PointwiseFunctionSpace
