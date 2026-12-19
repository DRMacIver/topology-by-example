/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroLimits
public import TopologyByExample.Theorems.CozeroComponents
import all TopologyByExample.Theorems.CozeroLimits
import all TopologyByExample.Theorems.CozeroComplements
import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Tactic.TypeStar

/-!
# Compact tests and ultrafilter limits in F-spaces

A nonclosed cozero set detected on a compact test gives a compact subset
mapping onto the Stone–Čech compactification of the naturals. A compact
Hausdorff test gives a continuous section of this map, even if the space
itself has no separation properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.FSpace

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K]

private theorem separated_sequence [FSpace X] {g : K → X} (hg : Continuous g)
    {U : Set X} (hu : IsCozero U) (hn : ¬ IsClosed (g ⁻¹' U)) :
    ∃ u : ℕ → K, ∀ A : Set ℕ,
      Disjoint (closure ((g ∘ u) '' A)) (closure ((g ∘ u) '' Aᶜ)) := by
  obtain ⟨f, rfl⟩ := cozero_repr hu
  obtain ⟨x, hx, hzero⟩ := not_subset.mp (mt isClosed_of_closure_subset hn)
  let F (y : X) := |f y|
  have hf : Continuous F := f.continuous.abs
  have h0 : F (g x) = 0 := abs_eq_zero.mpr (not_not.mp hzero)
  have step (r : ℝ) (hr : 0 < r) : ∃ y : K, 0 < F (g y) ∧ F (g y) < r := by
    obtain ⟨y, hy, hfy⟩ := mem_closure_iff_nhds.mp hx _
      ((hf.comp hg).continuousAt.preimage_mem_nhds (Iio_mem_nhds (h0.trans_lt hr)))
    exact ⟨y, abs_pos.mpr hfy, hy⟩
  let S := {y : K // 0 < F (g y)}
  have smaller (y : S) : ∃ z : S, F (g z) < F (g y) := by
    obtain ⟨z, hz, h⟩ := step _ y.property
    exact ⟨⟨z, hz⟩, h⟩
  choose next hnext using smaller
  obtain ⟨z, hz, -⟩ := step 1 one_pos
  let a : ℕ → S := Nat.rec ⟨z, hz⟩ fun _ ↦ next
  let r (n : ℕ) := F (g (a n).val)
  have hr : StrictAnti r := strictAnti_nat_of_succ_lt fun n ↦ hnext (a n)
  let V (n : ℕ) := Ioo (r (2 * n + 2)) (r (2 * n))
  let W (A : Set ℕ) := ⋃ n ∈ A, V n
  have ho (A) : IsOpen (W A) := isOpen_biUnion fun _ _ ↦ isOpen_Ioo
  let u (n : ℕ) := (a (2 * n + 1)).val
  have hsub (A) : (g ∘ u) '' A ⊆ F ⁻¹' W A := by
    rintro _ ⟨n, hn, rfl⟩
    exact mem_iUnion₂.mpr ⟨n, hn, hr (show 2 * n + 1 < 2 * n + 2 by omega),
      hr (show 2 * n < 2 * n + 1 by omega)⟩
  refine ⟨u, fun A ↦ Disjoint.mono (closure_mono (hsub A)) (closure_mono (hsub Aᶜ))
    (disjoint_preimages hf (ho A) (ho Aᶜ) ?_)⟩
  refine disjoint_left.mpr fun y h h' ↦ ?_
  obtain ⟨i, hi, hil, hir⟩ := mem_iUnion₂.mp h
  obtain ⟨j, hj, hjl, hjr⟩ := mem_iUnion₂.mp h'
  rcases lt_or_gt_of_ne (show i ≠ j from fun he ↦ hj (he ▸ hi)) with h | h
  · exact (hr.antitone (show 2 * i + 2 ≤ 2 * j by omega)).not_gt (hil.trans hjr)
  exact (hr.antitone (show 2 * j + 2 ≤ 2 * i by omega)).not_gt (hjl.trans hir)

/-- An ultrafilter along which a sequence converges to a given point of
its closure can be read continuously from that point when complementary
sets of terms have disjoint closures. -/
theorem ultrafilter_of_separated {u : ℕ → X}
    (hs : ∀ A : Set ℕ, Disjoint (closure (u '' A)) (closure (u '' Aᶜ))) :
    ∃ q : closure (range u) → Ultrafilter ℕ, Continuous q ∧
      ∀ y (p : Ultrafilter ℕ), Tendsto u p (𝓝 y.val) → q y = p := by
  have hex (y : closure (range u)) : ∃ p : Ultrafilter ℕ, Tendsto u p (𝓝 y.val) := by
    obtain ⟨v, hv, h⟩ := mem_closure_iff_ultrafilter.mp y.property
    have : NeBot (comap u (v : Filter X)) := v.neBot'.comap_of_range_mem hv
    exact ⟨Ultrafilter.of (comap u v),
      (map_mono (Ultrafilter.of_le _)).trans (map_comap_le.trans h)⟩
  choose q hq using hex
  have hcl (y : X) (p : Ultrafilter ℕ) (ht : Tendsto u p (𝓝 y))
      (A : Set ℕ) (ha : A ∈ p) : y ∈ closure (u '' A) :=
    mem_closure_of_tendsto ht (mem_of_superset ha fun n hn ↦ mem_image_of_mem u hn)
  have he (y : closure (range u)) (A : Set ℕ) :
      A ∈ q y ↔ y.val ∉ closure (u '' Aᶜ) := by
    refine ⟨fun ha ↦ disjoint_left.mp (hs A) (hcl _ _ (hq y) A ha), fun hn ↦ ?_⟩
    exact Ultrafilter.compl_notMem_iff.mp fun h ↦ hn (hcl _ _ (hq y) _ h)
  refine ⟨q, ultrafilterBasis_is_basis.continuous_iff.mpr ?_, ?_⟩
  · rintro _ ⟨A, rfl⟩
    have eq : q ⁻¹' {p : Ultrafilter ℕ | A ∈ p} =
        Subtype.val ⁻¹' (closure (u '' Aᶜ))ᶜ := Set.ext fun y ↦ he y A
    rw [eq]
    exact isClosed_closure.isOpen_compl.preimage continuous_subtypeVal
  intro y p hp
  ext A
  exact ⟨fun h ↦ Ultrafilter.compl_notMem_iff.mp fun hc ↦
    (he y A).mp h (hcl _ p hp _ hc), fun h ↦
    (he y A).mpr (disjoint_left.mp (hs A) (hcl _ p hp _ h))⟩

variable [FSpace X]

/-- A nonclosed cozero set detected on a compact test gives a compact
subset mapping onto the Stone–Čech compactification of the naturals. -/
theorem surjection_of_test [CompactSpace K] {g : K → X} (hg : Continuous g)
    {U : Set X} (hu : IsCozero U) (hn : ¬ IsClosed (g ⁻¹' U)) :
    ∃ S : Set X, IsCompact S ∧ ∃ q : S → Ultrafilter ℕ, Continuous q ∧ Function.Surjective q := by
  obtain ⟨u, hs⟩ := separated_sequence hg hu hn
  obtain ⟨q, hq, he⟩ := ultrafilter_of_separated hs
  let S := range g ∩ closure (range (g ∘ u))
  let j : S → closure (range (g ∘ u)) := Set.inclusion inter_subset_right
  refine ⟨S, (isCompact_range hg).inter_right isClosed_closure, q ∘ j,
    hq.comp (IsEmbedding.inclusion inter_subset_right).continuous, fun p ↦ ?_⟩
  obtain ⟨y, -, hy⟩ := isCompact_univ.ultrafilter_le_nhds (p.map u)
    (by rw [le_principal_iff]; exact univ_mem)
  have ht : Tendsto (g ∘ u) p (𝓝 (g y)) := (hg.tendsto y).comp (show Tendsto u p _ from hy)
  have hmem : g y ∈ S := ⟨mem_range_self y, mem_closure_of_tendsto ht
    (Eventually.of_forall mem_range_self)⟩
  exact ⟨⟨g y, hmem⟩, he (j ⟨g y, hmem⟩) p ht⟩

/-- A compact Hausdorff test allows a continuous choice of ultrafilter
limits and therefore gives an embedded copy of the Stone–Čech compactification. -/
theorem containsBetaNat_of_test [CompactSpace K] [T2Space K] {g : K → X} (hg : Continuous g)
    {U : Set X} (hu : IsCozero U) (hn : ¬ IsClosed (g ⁻¹' U)) : ContainsBetaNat X := by
  obtain ⟨u, hs⟩ := separated_sequence hg hu hn
  obtain ⟨q, hq, he⟩ := ultrafilter_of_separated hs
  let b := g ∘ Ultrafilter.extend u
  have ht (p : Ultrafilter ℕ) : Tendsto (g ∘ u) p (𝓝 (b p)) :=
    (hg.tendsto _).comp (show Tendsto u p _ from ultrafilter_extend_eq_iff.mp rfl)
  let e : Ultrafilter ℕ → closure (range (g ∘ u)) :=
    fun p ↦ ⟨b p, mem_closure_of_tendsto (ht p) (Eventually.of_forall mem_range_self)⟩
  have hc : Continuous e := (hg.comp (continuous_ultrafilter_extend u)).subtype_mk _
  have eq : q ∘ e = id := funext fun p ↦ he _ p (ht p)
  have hem : IsEmbedding e := IsEmbedding.of_comp hc hq (eq.symm ▸ IsEmbedding.id)
  exact ⟨⟨_, IsEmbedding.subtypeVal.comp hem⟩⟩

/-- A nonclosed cozero set in a compactly coherent F-space yields
a continuous surjection from a compact subset onto βℕ. -/
theorem surjection_of_not_closed [CompactlyCoherentSpace X] {U : Set X}
    (hu : IsCozero U) (hn : ¬ IsClosed U) :
    ∃ S : Set X, IsCompact S ∧ ∃ q : S → Ultrafilter ℕ, Continuous q ∧ Function.Surjective q := by
  rw [CompactlyCoherentSpace.isClosed_iff] at hn
  push Not at hn
  obtain ⟨S, hs, h⟩ := hn
  have := isCompact_iff_compactSpace.mp hs
  exact surjection_of_test continuous_subtypeVal hu h

variable [CompactlyGeneratedSpace X]

/-- Without a copy of the Stone–Čech compactification of the naturals,
cozero sets in a compactly generated F-space are closed. -/
theorem closed_of_kTwo (hb : ¬ ContainsBetaNat X) {U : Set X} (hu : IsCozero U) :
    IsClosed U := by
  refine CompactlyGeneratedSpace.isClosed' fun _ _ _ _ _ hg ↦ ?_
  exact Classical.byContradiction fun hn ↦ hb (containsBetaNat_of_test hg hu hn)

/-- A compactly generated F-space containing no copy of βℕ is basically disconnected. -/
theorem basicallyDisconnected_of_kTwo (hb : ¬ ContainsBetaNat X) :
    BasicallyDisconnectedSpace X := by
  constructor
  intro U hu
  rw [(closed_of_kTwo hb hu).closure_eq]
  exact hu.isOpen

/-- A compactly generated F-space containing no copy of βℕ has open components. -/
theorem openComponents_of_kTwo (hb : ¬ ContainsBetaNat X) :
    LocalHomotopy.OpenComponents X :=
  openComponents_of_closed_cozero fun _ ↦ closed_of_kTwo hb

end TopologyByExample.FSpace
