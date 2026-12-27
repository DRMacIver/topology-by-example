/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3236
import TopologyByExample.OpenProblems.Resolved.QagtPartQ2
import all TopologyByExample.OpenProblems.Resolved.DugundjiAction
import all TopologyByExample.Theorems.Consolidated.TbeOp3236
import TopologyByExample.OpenProblems.Resolved.OpenCoordinates

/-!
# Dugundji compacta and compact groups of translations

Let `H` be a compact group that acts on a compact space `K` by right translations in a group. If
the orbit space is a Dugundji compactum, then so is `K`. We apply this to the preimages of Dugundji
compacta under the quotient map `G → G ⧸ H` and to the compact `G_δ`-subsets of paratopological
groups. In the second case the orbit space for the stabilizer of the set is metrizable.

For each continuous real function on `H`, the elements that do not change it under two-sided
translations are a closed normal subgroup `N`. Countably many continuous functions on `K` separate
the orbits of `N` in each orbit of `H`. These functions are open coordinates over the orbit space.

This proves TBE-OP-2422 and TBE-OP-2847, Problem 5.1 in *Questions and Answers in General Topology*
35 (2017), and TBE-OP-1935, a part of Open Problem 10.3.4 of A. V. Arhangel'skii and
M. G. Tkachenko, *Topological Groups and Related Structures* (2008).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.TbeOp3236

namespace TopologyByExample.OpenProblems.Resolved.DugundjiCosets

open scoped Pointwise

section Coordinates

variable {G : Type} [Group G] [TopologicalSpace G] [ContinuousMul G] [T2Space G] {K : Set G}

/-- Countably many functions that separate the orbits of a test subgroup. -/
private theorem exists_coordinate (hK : IsCompact K) (H : Subgroup G) [IsTopologicalGroup H]
    (hc : IsCompact (H : Set G)) (hH : ∀ h ∈ H, ∀ k ∈ K, k * h ∈ K) (f : C(H, ℝ)) :
    ∃ q : K → ℕ → ℝ, Continuous q ∧ ∀ x y : K, (x : G)⁻¹ * y ∈ H →
      (q x = q y ↔ orbitMap (testSubgroup H f) x = orbitMap (testSubgroup H f) y) := by
  let N := testSubgroup H f
  have hNH : N ≤ H := by
    rintro _ ⟨g, -, rfl⟩
    exact g.property
  have hN : ∀ h ∈ N, ∀ k ∈ K, k * h ∈ K := fun h hh ↦ hH h (hNH hh)
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let _ : CompactSpace H := isCompact_iff_compactSpace.mp hc
  have hcomp : IsCompact (N : Set G) :=
    (isClosed_gaugeKernel f).isCompact.image continuous_subtypeVal
  let _ := orbitSpace_t2 hK N hcomp hN
  have hp := orbitMap_openQuotient N hN
  let act (u : K × H) : K := ⟨u.1.val * u.2.val, hH _ u.2.property _ u.1.property⟩
  have ha : Continuous act :=
    ((continuous_subtypeVal.comp continuous_fst).mul
      (continuous_subtypeVal.comp continuous_snd)).subtype_mk _
  have hdet (x : K) (h : H) : orbitMap N x = orbitMap N (act (x, h)) ↔ kernelGauge f h = 0 := by
    rw [orbitMap_eq_iff, kernelGauge_eq_zero, inv_mul_cancel_left]
    exact Subgroup.mem_map_iff_mem H.subtype_injective
  let s (n : ℕ) : Set (OrbitSpace K N × OrbitSpace K N) :=
    (fun u : K × H ↦ (orbitMap N u.1, orbitMap N (act u))) ''
      {u | 1 / (n + 1 : ℝ) ≤ kernelGauge f u.2}
  have hsc (n) : IsCompact (s n) :=
    (isClosed_le continuous_const
      ((continuous_kernelGauge f).comp continuous_snd)).isCompact.image
      ((hp.continuous.comp continuous_fst).prodMk (hp.continuous.comp ha))
  have hsep (n) : ∀ v ∈ s n, v.1 ≠ v.2 := by
    rintro _ ⟨⟨x, h⟩, hl, rfl⟩ he
    have h1 : (0 : ℝ) < 1 / (n + 1) := by positivity
    exact (h1.trans_le hl).ne' ((hdet x h).1 he)
  choose F hF using fun n ↦ separate_compact_pairs (s n) (hsc n) (hsep n)
  have hne : Nonempty (Σ n : ℕ, Option (F n)) := ⟨⟨0, none⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (Σ n : ℕ, Option (F n))
  let φ (i : Σ n : ℕ, Option (F n)) : C(OrbitSpace K N, ℝ) := i.2.elim 0 Subtype.val
  refine ⟨fun x n ↦ φ (e n) (orbitMap N x),
    continuous_pi fun n ↦ (φ (e n)).continuous.comp hp.continuous, fun x y hxy ↦ ⟨fun h ↦ ?_,
      fun h ↦ funext fun n ↦ congrArg (φ (e n)) h⟩⟩
  have hy : act (x, ⟨_, hxy⟩) = y := Subtype.ext (mul_inv_cancel_left _ _)
  by_contra hn
  have hpos : 0 < kernelGauge f ⟨_, hxy⟩ := by
    refine (kernelGauge_nonneg f _).lt_of_ne' fun h0 ↦ hn ?_
    rw [← hy]
    exact (hdet x _).2 h0
  obtain ⟨n, hn'⟩ := exists_nat_one_div_lt hpos
  obtain ⟨g, hg, hne⟩ := hF n _ ⟨(x, ⟨_, hxy⟩), hn'.le, rfl⟩
  obtain ⟨m, hm⟩ := he ⟨n, some ⟨g, hg⟩⟩
  refine hne ?_
  have h1 := congrFun h m
  simp only [hm, φ, Option.elim_some] at h1
  simp only [hy]
  exact h1

/-- Liftings along the orbit map of a compact group of translations. -/
private theorem exists_lift_orbit (hK : IsCompact K) (H : Subgroup G) [IsTopologicalGroup H]
    (hc : IsCompact (H : Set G)) (hH : ∀ h ∈ H, ∀ k ∈ K, k * h ∈ K) {F Z : Type}
    [TopologicalSpace F] [T2Space F] {p : K → F} (hp : Continuous p) (hps : Surjective p)
    (hpr : ∀ x y : K, p x = p y ↔ (x : G)⁻¹ * y ∈ H) [TopologicalSpace Z] [CompactSpace Z]
    [T2Space Z] [ZeroDimensionalSpace Z] {h : Z → F} (hh : Continuous h) {C : Set Z}
    (hC : IsClosed C) {f : C → K} (hf : Continuous f) (hfp : ∀ c, p (f c) = h c) :
    ∃ g : Z → K, Continuous g ∧ ∀ c : C, g c = f c := by
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let _ : CompactSpace H := isCompact_iff_compactSpace.mp hc
  choose q hq hqr using exists_coordinate hK H hc hH
  have hop (s : Set C(H, ℝ)) (U : Set K) (hU : IsOpen U) :
      IsOpen {x | ∃ y ∈ U, p x = p y ∧ ∀ i ∈ s, q i x = q i y} := by
    let N (i : Option C(H, ℝ)) : Subgroup G := i.elim H (testSubgroup H)
    have hN (i) (h) (hh : h ∈ N i) : ∀ k ∈ K, k * h ∈ K := by
      cases i with
      | none => exact hH h hh
      | some f => exact testSubgroup_invariant H hH f h hh
    convert orbitCoordinates_open N hN (insert none (some '' s)) U hU using 1
    ext x
    simp only [mem_ofPred_eq, forall_mem_insert, forall_mem_image]
    refine exists_congr fun y ↦ and_congr_right fun _ ↦ ?_
    rw [show orbitMap (N none) x = orbitMap (N none) y ↔ p x = p y from
      (orbitMap_eq_iff _ x y).trans (hpr x y).symm]
    exact and_congr_right fun hxy ↦ forall₂_congr fun i _ ↦ hqr i x y ((hpr x y).1 hxy)
  have hsep (x y : K) (hxy : p x = p y) (h : ∀ i, q i x = q i y) : x = y :=
    orbitCoordinates_separate H x y fun f ↦ (hqr f x y ((hpr x y).1 hxy)).1 (h f)
  obtain ⟨g, hg, -, hgf⟩ := OpenCoordinates.exists_lift hp hps hq hsep hop hh hC hf hfp
  exact ⟨g, hg, hgf⟩

end Coordinates

/-- Compact metrizable spaces are absolute extensors for zero-dimensional compact spaces. -/
private theorem exists_extension {M Z : Type} [TopologicalSpace M] [CompactSpace M]
    [MetrizableSpace M] [Nonempty M] [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    [ZeroDimensionalSpace Z] {C : Set Z} (hC : IsClosed C) {f : C → M} (hf : Continuous f) :
    ∃ g : Z → M, Continuous g ∧ ∀ c : C, g c = f c := by
  let _ := metrizableSpaceMetric M
  have hop (s : Set Unit) (U : Set M) (hU : IsOpen U) :
      IsOpen {x : M | ∃ y ∈ U, () = () ∧ ∀ i ∈ s, id x = id y} := by
    by_cases hs : () ∈ s
    · convert hU using 1
      ext x
      exact ⟨fun ⟨y, hy, _, h⟩ ↦ (show x = y from h () hs) ▸ hy, fun hx ↦ ⟨x, hx, rfl, fun _ _ ↦
        rfl⟩⟩
    · have : {x : M | ∃ y ∈ U, () = () ∧ ∀ i ∈ s, id x = id y} = {_x | U.Nonempty} := by
        ext x
        exact ⟨fun ⟨y, hy, _⟩ ↦ ⟨y, hy⟩, fun ⟨y, hy⟩ ↦ ⟨y, hy, rfl, fun i hi ↦ (hs hi).elim⟩⟩
      rw [this]
      exact isOpen_const
  obtain ⟨g, hg, -, hgf⟩ := OpenCoordinates.exists_lift (I := Unit) (F := Unit) (M := fun _ ↦ M)
    (p := fun _ ↦ ()) (q := fun _ ↦ id) (h := fun _ ↦ ()) continuous_const
    (fun _ ↦ ⟨Classical.arbitrary M, rfl⟩) (fun _ ↦ continuous_id) (fun x y _ h ↦ h ())
    hop continuous_const hC hf fun _ ↦ rfl
  exact ⟨g, hg, hgf⟩

private theorem zeroDimensionalSpace {Z : Type} [TopologicalSpace Z] [T2Space Z]
    (h : CoveringDimLe 0 Z) : ZeroDimensionalSpace Z := by
  refine zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ hU ↦ hU.isOpen) fun x U hx hU ↦ ?_)
  obtain ⟨O, hO, h1, h2⟩ := Solutions.TbeOp2421.exists_isClopen_of_coveringDimLe_zero h
    (isClosed_singleton (x := x)) hU.isClosed_compl (disjoint_singleton_left.2 fun h ↦ h hx)
  exact ⟨O, hO, h1 rfl, fun y hy ↦ by_contra fun h ↦ disjoint_left.1 h2 hy h⟩

/-- The preimage of a Dugundji compactum for the quotient by a compact subgroup is a Dugundji
compactum. -/
public theorem op2847 : QagtPartQ2.ArhangelskiiQuotientPreimageDugundjiGeneral := by
  intro G _ _ H Q _ q hG hT hH hq hqr F ⟨hF, hFT, hFe⟩
  let _ : CompactSpace H := isCompact_iff_compactSpace.mp hH
  have hfib (A : Set G) : q ⁻¹' (q '' A) = A * (H : Set G) := by
    ext x
    constructor
    · rintro ⟨a, ha, hax⟩
      exact ⟨a, ha, _, (hqr a x).1 hax, mul_inv_cancel_left a x⟩
    · rintro ⟨a, ha, h, hh, rfl⟩
      exact ⟨a, ha, (hqr _ _).2 (by simpa using hh)⟩
  have hqc : IsClosedMap q := fun A hA ↦ by
    rw [← hq.isClosed_preimage, hfib]
    exact hA.mul_right_of_isCompact hH
  have hprop : IsProperMap q := by
    refine isProperMap_iff_isClosedMap_and_compact_fibers.2 ⟨hq.continuous, hqc, fun y ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hq.surjective y
    rw [← image_singleton, hfib]
    exact isCompact_singleton.mul hH
  have hK : IsCompact (q ⁻¹' F) := hprop.isCompact_preimage (isCompact_iff_compactSpace.2 hF)
  refine ⟨isCompact_iff_compactSpace.1 hK, inferInstance, fun Z _ _ _ hZ C hC f hf ↦ ?_⟩
  have := zeroDimensionalSpace hZ
  let p : q ⁻¹' F → F := fun x ↦ ⟨q x, x.property⟩
  have hp : Continuous p := (hq.continuous.comp continuous_subtypeVal).subtype_mk _
  have hps : Surjective p := by
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hq.surjective y
    exact ⟨⟨x, hy⟩, rfl⟩
  obtain ⟨h, hh, hhf⟩ := hFe Z inferInstance inferInstance hZ C hC (p ∘ f) (hp.comp hf)
  refine exists_lift_orbit hK H hH (fun h hh k hk ↦ ?_) hp hps
    (fun x y ↦ Subtype.ext_iff.trans (hqr x y)) hh hC hf fun c ↦ (hhf c).symm
  have h1 : q (k * h) = q k := ((hqr _ _).2 (by simpa using hh)).symm
  rw [mem_preimage, h1]
  exact hk

/-- The case of a normal subgroup. -/
public theorem op2422 : QagtPartQ2.ArhangelskiiQuotientPreimageDugundjiNormal :=
  fun G _ _ H Q _ q h1 h2 h3 _ h4 h5 ↦ op2847 G H Q q h1 h2 h3 h4 h5

/-- Compact `G_δ`-subsets of Tychonoff paratopological groups are Dugundji compacta. -/
public theorem op1935 :
    ArhangelskiiTkachenkoGroups2.CompactGDeltaInTychonoffParatopologicalGroupDugundji := by
  intro G _ _ K hG hT hK hne hKG
  let _ : ContinuousMul G := ⟨hG⟩
  have hT2 : T2Space G := inferInstance
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  refine ⟨inferInstance, inferInstance, .inr fun Z _ _ _ hZ C hC f hf ↦ ?_⟩
  have := zeroDimensionalSpace (DugundjiAction.cozeroCoveringDimLe_iff.1 hZ)
  obtain ⟨H, hc, ht, hH⟩ := exists_compact_stabilizer K hK hne hG
  have := stabilizer_orbit_metrizable hK hKG H hc hH
  have hinv := fun h ↦ (hH h).mp
  have hp := orbitMap_openQuotient H hinv
  have := hne.to_subtype
  have : Nonempty (OrbitSpace K H) := .map (orbitMap H) inferInstance
  have : CompactSpace (OrbitSpace K H) := hp.surjective.compactSpace hp.continuous
  obtain ⟨h, hh, hhf⟩ := exists_extension hC (hp.continuous.comp hf)
  exact exists_lift_orbit hK H hc hinv hp.continuous hp.surjective (orbitMap_eq_iff H) hh hC hf
    fun c ↦ (hhf c).symm

end TopologyByExample.OpenProblems.Resolved.DugundjiCosets
