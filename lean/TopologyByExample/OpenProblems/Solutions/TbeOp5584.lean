/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.Theorems.CofiniteTopology

/-!
# The compact-open homeomorphism group of the countable power of the cofinite naturals

A coordinate hyperplane is the set of functions with a fixed value at a given coordinate.
On a hyperplane, the sequence whose free coordinates all have value `n` tends to every point
of the hyperplane. Its image under a homeomorphism tends to every point of the image. If no
coordinate is fixed on this image, every coordinate of the image sequence eventually avoids
each specified value. The sequence would then converge to every point of the product, which
is impossible since the image is closed and proper. Applying this to the inverse shows that
homeomorphisms permute the coordinate hyperplanes.

The complement of each hyperplane is compact as a product of compact subsets of the cofinite
naturals. A single compact-open test therefore forces agreement on the preimage of a given
hyperplane. Conversely, locally constant preimages of hyperplanes give continuous joint
evaluation, since open sets in the cofinite topology omit only finitely many values. These
criteria give continuity of composition and inversion.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5584

private abbrev A := _root_.CofiniteTopology ℕ
private abbrev P := ℕ → A
private abbrev plane (i : ℕ) (a : A) : Set P := {x | x i = a}
private abbrev IsPlane (s : Set P) := ∃ i a, s = plane i a

private theorem tendsto_of_avoids {I : Type} {l : Filter I} {f : I → A} {a : A}
    (hf : ∀ b ≠ a, ∀ᶠ i in l, f i ≠ b) : Tendsto f l (𝓝 a) := by
  intro U hU
  obtain ⟨ha, hfin⟩ := _root_.CofiniteTopology.mem_nhds_iff.1 hU
  have hev := hfin.eventually_all.2 (fun b hb ↦ hf b (fun e ↦ hb (e ▸ ha)))
  change ∀ᶠ i in l, f i ∈ U
  filter_upwards [hev] with i hi
  by_contra hm
  exact hi _ hm rfl

private theorem closed_plane (i : ℕ) (a : A) : IsClosed (plane i a) :=
  isClosed_singleton.preimage (continuous_apply i)

private theorem compact_off_plane (i : ℕ) (a : A) : IsCompact (plane i a)ᶜ := by
  let s : ℕ → Set A := fun j ↦ if j = i then {a}ᶜ else univ
  have eq : (plane i a)ᶜ = univ.pi s := by
    ext x
    simp [s, plane, Set.mem_pi]
  exact eq ▸ isCompact_univ_pi fun j ↦ CofiniteTopology.isCompact (s j)

private theorem same_of_le_planes {i j : ℕ} {a b : A} (h : plane i a ⊆ plane j b) :
    plane i a = plane j b := by
  have hab : a = b := h (a := fun _ ↦ a) rfl
  subst b
  have hij : i = j := by
    by_contra! ne
    obtain ⟨a', ha'⟩ := exists_ne a
    let x : P := fun k ↦ if k = j then a' else a
    have hi : x ∈ plane i a := by simp [x, plane, ne]
    have hj := h hi
    exact ha' (by simpa [x, plane] using hj)
  subst j
  rfl

private def diag (i : ℕ) (a : A) (n : ℕ) : P :=
  fun j ↦ if j = i then a else _root_.CofiniteTopology.of n

private theorem tends_diag {x : P} {i : ℕ} {a : A} (hx : x ∈ plane i a) :
    Tendsto (diag i a) atTop (𝓝 x) := by
  apply tendsto_pi_nhds.2
  intro j
  by_cases h : j = i
  · subst j
    simp [diag, show x i = a from hx]
  · apply tendsto_of_avoids
    intro b _
    have hfinite : {n : ℕ | _root_.CofiniteTopology.of n = b}.Finite :=
      (finite_singleton b).preimage _root_.CofiniteTopology.of.injective.injOn
    simpa [diag, h, ← Nat.cofinite_eq_atTop] using hfinite.compl_mem_cofinite

private theorem image_within_plane (h : P ≃ₜ P) (i : ℕ) (a : A) :
    ∃ j b, h '' plane i a ⊆ plane j b := by
  by_contra! no
  have ev (j : ℕ) (b : A) : ∀ᶠ n in atTop, h (diag i a n) j ≠ b := by
    obtain ⟨y, ⟨x, hx, rfl⟩, hy⟩ := not_subset.1 (no j b)
    have ht := ((continuous_apply j).comp h.continuous).continuousAt.tendsto.comp (tends_diag hx)
    exact ht (isOpen_compl_singleton.mem_nhds hy)
  obtain ⟨a', hne⟩ := exists_ne a
  let x' : P := fun _ ↦ a'
  have hlim : Tendsto (fun n ↦ h (diag i a n)) atTop (𝓝 (h x')) :=
    tendsto_pi_nhds.2 fun j ↦ tendsto_of_avoids fun b _ ↦ ev j b
  have hc := (h.isClosedMap _ (closed_plane i a)).mem_of_tendsto hlim
    (Eventually.of_forall fun n ↦ mem_image_of_mem _
      (show diag i a n ∈ plane i a by simp [diag, plane]))
  obtain ⟨y, hy, he⟩ := hc
  have e := h.injective he
  subst y
  exact hne hy

private theorem pre_plane (h : P ≃ₜ P) {s : Set P} (hs : IsPlane s) : IsPlane (h ⁻¹' s) := by
  obtain ⟨i, a, rfl⟩ := hs
  obtain ⟨j, b, hb⟩ := image_within_plane h.symm i a
  obtain ⟨k, c, hc⟩ := image_within_plane h j b
  have back : plane i a ⊆ plane k c := fun x hx ↦ by
    have := hc (mem_image_of_mem h (hb (mem_image_of_mem h.symm hx)))
    simpa using this
  have eq := same_of_le_planes back
  refine ⟨j, b, Subset.antisymm ?_ ?_⟩
  · intro x hx
    simpa using hb (mem_image_of_mem h.symm hx)
  · intro x hx
    exact eq ▸ hc (mem_image_of_mem h hx)

/-- Equip the homeomorphisms of the product with the compact-open topology. -/
local instance compactOpenTopology {Y : Type} [TopologicalSpace Y] : TopologicalSpace (Y ≃ₜ Y) :=
  compactOpenHomeoTopology Y

private theorem eventually_agree (h : P ≃ₜ P) {s : Set P} (hs : IsPlane s) :
    ∀ᶠ (g : P ≃ₜ P) in 𝓝 h, g ⁻¹' s = h ⁻¹' s := by
  obtain ⟨i, a, rfl⟩ := hs
  obtain ⟨j, b,hpre⟩ := pre_plane h ⟨i, a, rfl⟩
  have hind : IsInducing (Homeomorph.toContinuousMap : (P ≃ₜ P) → C(P, P)) := ⟨rfl⟩
  have ht := ContinuousMap.tendsto_nhds_compactOpen.1 (hind.tendsto_nhds_iff.1
    (tendsto_id (x := 𝓝 h))) (plane j b)ᶜ (compact_off_plane j b) (plane i a)ᶜ
    (closed_plane i a).isOpen_compl (by
      intro x hx hbad
      exact hx (hpre ▸ hbad))
  filter_upwards [ht] with g hg
  obtain ⟨k, c, hgpre⟩ := pre_plane g ⟨i, a, rfl⟩
  rw [hgpre, hpre]
  apply same_of_le_planes
  intro x hx
  by_contra hbad
  have hm : x ∈ g ⁻¹' plane i a := hgpre.symm ▸ hx
  exact hg hbad hm

private theorem continuous_of_pre {Y : Type} [TopologicalSpace Y] (f : Y → (P ≃ₜ P))
    (hf : ∀ y s, IsPlane s → ∀ᶠ z in 𝓝 y, f z ⁻¹' s = f y ⁻¹' s) : Continuous f := by
  apply continuous_induced_rng.2
  apply ContinuousMap.continuous_of_continuous_uncurry
  apply continuous_pi
  intro j
  apply continuous_iff_continuousAt.2
  rintro ⟨y, x⟩
  apply tendsto_of_avoids
  intro b hne
  have hp := (continuous_fst.continuousAt (x := (y, x))).tendsto.eventually
    (hf y (plane j b) ⟨j, b, rfl⟩)
  have hx : x ∉ f y ⁻¹' plane j b := fun he ↦ hne he.symm
  have hq := (continuous_snd.continuousAt (x := (y, x))).tendsto.eventually
    (((closed_plane j b).preimage (f y).continuous).isOpen_compl.mem_nhds hx)
  filter_upwards [hp, hq] with p hp hq
  intro he
  apply hq
  rw [← hp]
  exact he

/-- The countable power of the cofinite naturals has a compact-open topological homeomorphism
group. -/
theorem proved :
    FrontierMined.PartialMatchCountablePowerCofiniteNaturalsHasCompactOpenHomeoGroup := by
  constructor
  · apply continuous_of_pre
    rintro ⟨h, g⟩ s hs
    have hg := (continuous_snd.continuousAt (x := (h, g))).tendsto.eventually
      (eventually_agree g hs)
    have hh := (continuous_fst.continuousAt (x := (h, g))).tendsto.eventually
      (eventually_agree h (pre_plane g hs))
    filter_upwards [hh, hg] with p hp hq
    change p.1 ⁻¹' (p.2 ⁻¹' s) = h ⁻¹' (g ⁻¹' s)
    rwa [hq]
  · apply continuous_of_pre
    intro h s hs
    have ht := eventually_agree h (pre_plane h.symm hs)
    filter_upwards [ht] with g hg
    change g.symm ⁻¹' s = h.symm ⁻¹' s
    have hh : h ⁻¹' (h.symm ⁻¹' s) = s := by ext x; simp
    rw [hh] at hg
    calc
      g.symm ⁻¹' s = g.symm ⁻¹' (g ⁻¹' (h.symm ⁻¹' s)) := congrArg (g.symm ⁻¹' ·) hg.symm
      _ = h.symm ⁻¹' s := by ext x; simp

end TopologyByExample.OpenProblems.Solutions.TbeOp5584
