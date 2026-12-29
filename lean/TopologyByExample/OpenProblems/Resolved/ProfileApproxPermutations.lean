/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileClopenCut
import Mathlib.Tactic

/-!
# A zero-dimensional extension by approximate permutations

Approximate left translations by permutations of a discrete set. We
allow a finite loss of precision in each scale and disregard finitely
many samples. These two allowances give the subgroup property and
openness of the projection, respectively.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ZeroDimensionalCover

open TopologicalSpace
open scoped Pointwise

variable {G I D : Type} [Group G] [TopologicalSpace G]
variable (v : I → Scale G) (p : D → G)

private abbrev Row (I D : Type) := I → ℕ → Equiv.Perm D

private def accurate (h : G × Row I D) : Prop :=
  ∀ i, ∃ k : ℕ, ∀ᶠ n : ℕ in atTop, ∀ d,
    (h.1 * p d)⁻¹ * p (h.2 i n d) ∈ (v i).V (2 * n - k)

private lemma reverse (i : I) (n : ℕ) (g x y : G) (h : (g * x)⁻¹ * y ∈ (v i).V n) :
    (g⁻¹ * y)⁻¹ * x ∈ (v i).V n := by
  simpa [mul_inv_rev, mul_assoc] using (v i).symm _ _ h

private def extension : Subgroup (G × Row I D) where
  carrier := {h | accurate v p h}
  one_mem' := fun i ↦ ⟨0, Eventually.of_forall fun n d ↦ by
    simpa using (v i).center (2 * n - 0)⟩
  inv_mem' := by
    intro a ha i
    obtain ⟨k, hk⟩ := ha i
    refine ⟨k, ?_⟩
    filter_upwards [hk] with n hn d
    have h := hn ((a.2 i n).symm d)
    rw [(a.2 i n).apply_symm_apply] at h
    exact reverse v i _ _ _ _ h
  mul_mem' := by
    intro a b ha hb i
    obtain ⟨k, hk⟩ := ha i
    obtain ⟨l, hl⟩ := hb i
    let m := max k l
    refine ⟨m + 1, ?_⟩
    filter_upwards [hk, hl, eventually_ge_atTop (m + 1)] with n h₁ h₂ hn d
    have h₃ := (v i).decreasing (show 2*n-m ≤ 2*n-k by dsimp [m]; omega) (h₁ (b.2 i n d))
    have h₄ := (v i).decreasing (show 2*n-m ≤ 2*n-l by dsimp [m]; omega) (h₂ d)
    have hw := mul_mem_mul h₄ h₃
    rw [show 2*n-m = 2*n-(m+1)+1 by omega] at hw
    have h := (v i).pair _ hw
    change ((a.1 * b.1) * p d)⁻¹ * p (a.2 i n (b.2 i n d)) ∈ _
    simpa [mul_inv_rev, mul_assoc] using h

private abbrev Ext := ↥(extension v p)

private def project : Ext v p →* G :=
  (MonoidHom.fst _ _).comp (extension v p).subtype

private def codes (h : Ext v p) (j : I × ℕ × D) := h.val.2 j.1 j.2.1 j.2.2

private def embed (h : Ext v p) := (project v p h, codes v p h)

variable [TopologicalSpace D]

private instance extTopology : TopologicalSpace (Ext v p) := induced (embed v p) inferInstance

private lemma embedding : IsEmbedding (embed v p) := by
  refine ⟨⟨rfl⟩, fun x y h ↦ Subtype.ext (Prod.ext
    (congrArg (fun z : G × (I × ℕ × D → D) ↦ z.1) h) ?_)⟩
  exact funext fun i ↦ funext fun n ↦ Equiv.ext fun d ↦
    congrArg (fun z ↦ z.2 (i, n, d)) h

private lemma cont : Continuous (project v p) :=
  (embedding v p).continuous.fst

private lemma coordinates (j : I × ℕ × D) :
    Continuous (fun h ↦ codes v p h j) :=
  (continuous_apply j).comp (continuous_snd.comp (embedding v p).continuous)

variable [DiscreteTopology D]

private lemma locally {X : Type} [TopologicalSpace X] {t : X → Ext v p}
    (ht : Continuous t) (x : X) (j : I × ℕ × D) :
    ∀ᶠ y in 𝓝 x, codes v p (t y) j = codes v p (t x) j :=
  ((coordinates v p j).comp ht).continuousAt.preimage_mem_nhds
    ((isOpen_discrete _).mem_nhds (mem_singleton _))

variable [IsTopologicalGroup G]

private instance extGroup : IsTopologicalGroup (Ext v p) := by
  refine @IsTopologicalGroup.mk _ _ _ ?_ ?_
  · constructor
    apply (embedding v p).isInducing.continuous_iff.mpr
    apply Continuous.prodMk
    · change Continuous fun z : Ext v p × Ext v p ↦ project v p (z.1 * z.2)
      simp_rw [map_mul]
      exact ((cont v p).comp continuous_fst).mul ((cont v p).comp continuous_snd)
    refine continuous_pi fun ⟨i, n, d⟩ ↦ continuous_iff_continuousAt.mpr fun z ↦ ?_
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [locally v p continuous_snd z (i, n, d),
      locally v p continuous_fst z (i, n, codes v p z.2 (i, n, d))] with y hy he
    change y.2.val.2 i n d = z.2.val.2 i n d at hy
    change y.1.val.2 i n (y.2.val.2 i n d) = z.1.val.2 i n (z.2.val.2 i n d)
    rw [hy]
    exact he
  constructor
  apply (embedding v p).isInducing.continuous_iff.mpr
  apply Continuous.prodMk
  · change Continuous fun z : Ext v p ↦ project v p z⁻¹
    simp_rw [map_inv]
    exact (cont v p).inv
  refine continuous_pi fun ⟨i, n, d⟩ ↦ continuous_iff_continuousAt.mpr fun z ↦ ?_
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [locally v p continuous_id z (i, n, (z.val.2 i n).symm d)] with y hy
  change (y.val.2 i n).symm d = (z.val.2 i n).symm d
  apply (y.val.2 i n).injective
  rw [(y.val.2 i n).apply_symm_apply]
  exact ((z.val.2 i n).apply_symm_apply d).symm.trans hy.symm

omit [IsTopologicalGroup G] [DiscreteTopology D] [TopologicalSpace D] in
private lemma lift (ha : ∀ (g : G) (i : I) (n : ℕ), ∃ s : Equiv.Perm D,
    ∀ d, (g * p d)⁻¹ * p (s d) ∈ (v i).V (2 * n))
    (g : G) (N : ℕ) : ∃ z : Ext v p, project v p z = g ∧
      ∀ j : I × ℕ × D, j.2.1 ≤ N → codes v p z j = j.2.2 := by
  choose f hf using ha g
  let s : Row I D := fun i n ↦ if n ≤ N then 1 else f i n
  have hs : (g, s) ∈ extension v p := by
    intro i
    refine ⟨0, ?_⟩
    filter_upwards [eventually_gt_atTop N] with n hn d
    simpa [s, hn.not_ge] using hf i n d
  refine ⟨⟨(g, s), hs⟩, rfl, ?_⟩
  rintro ⟨i, n, d⟩ (h : n ≤ N)
  simp [codes, s, h]

omit [IsTopologicalGroup G] [DiscreteTopology D] in
private lemma basic {U : Set (Ext v p)} (hu : U ∈ 𝓝 1) :
    ∃ V ∈ 𝓝 (1 : G), ∃ F : Set (I × ℕ × D), F.Finite ∧ ∀ z,
      project v p z ∈ V → (∀ j ∈ F, codes v p z j = j.2.2) → z ∈ U := by
  rw [(embedding v p).isInducing.nhds_eq_comap] at hu
  obtain ⟨W, hw, hs⟩ := mem_comap.mp hu
  obtain ⟨V, hv, T, ht, ht'⟩ := mem_nhds_prod_iff.mp hw
  rw [nhds_pi] at ht
  obtain ⟨F, hf, Z, hz, hZ⟩ := Filter.mem_pi.mp ht
  refine ⟨V, hv, F, hf, fun z h₁ h₂ ↦ hs (ht' ⟨h₁, hZ ?_⟩)⟩
  intro j hj
  change codes v p z j ∈ Z j
  rw [h₂ j hj]
  exact mem_of_mem_nhds (hz j)

private lemma open_map (ha : ∀ (g : G) (i : I) (n : ℕ), ∃ s : Equiv.Perm D,
    ∀ d, (g * p d)⁻¹ * p (s d) ∈ (v i).V (2 * n)) :
    IsOpenMap (project v p) := by
  apply IsTopologicalGroup.isOpenMap_iff_nhds_one.mpr
  intro U hU
  obtain ⟨V, hv, F, hf, hs⟩ := basic v p (mem_map.mp hU)
  obtain ⟨N, hn⟩ := (hf.image (fun j ↦ j.2.1)).bddAbove
  refine mem_of_superset hv fun g hg ↦ ?_
  obtain ⟨z, rfl, hz⟩ := lift v p ha g N
  exact hs z hg fun j hj ↦ hz j (hn (mem_image_of_mem _ hj))

private lemma clopen_basis (h₀ : ∃ d₀, p d₀ = 1)
    (hv : ∀ U ∈ 𝓝 (1 : G), ∃ i, (v i).V 0 ^ 5 ⊆ U)
    {U : Set (Ext v p)} (hu : U ∈ 𝓝 1) : ∃ C, IsClopen C ∧ (1 : Ext v p) ∈ C ∧ C ⊆ U := by
  obtain ⟨d₀, hd⟩ := h₀
  obtain ⟨V, hV, F, hf, hs⟩ := basic v p hu
  obtain ⟨i, hi⟩ := hv V hV
  let sample (n : ℕ) (z : Ext v p) := p (codes v p z (i, n, d₀))
  have hl (n : ℕ) (x : Ext v p) : ∀ᶠ y in 𝓝 x, sample n y = sample n x :=
    (locally v p continuous_id x (i, n, d₀)).mono fun _ h ↦ congrArg p h
  have ha (x : Ext v p) : ∀ᶠ n in atTop,
      (project v p x)⁻¹ * sample n x ∈ (v i).V n := by
    obtain ⟨k, hk⟩ := x.property i
    filter_upwards [hk, eventually_ge_atTop k] with n hn hnk
    have h := (v i).decreasing (show n ≤ 2 * n - k by omega) (hn d₀)
    rw [hd, mul_one] at h
    exact h
  obtain ⟨C, hc, h₁, h₂⟩ := (v i).clopen_cut sample (cont v p) hl ha
  let K := ⋂ j ∈ F, (fun z ↦ codes v p z j) ⁻¹' {j.2.2}
  have hK : IsClopen K := hf.isClopen_biInter fun j _ ↦
    (isClopen_discrete _).preimage (coordinates v p j)
  refine ⟨C ∩ K, hc.inter hK, ⟨h₁ (map_one _), mem_iInter₂.mpr fun j _ ↦ rfl⟩, ?_⟩
  exact fun z hz ↦ hs z (hi (h₂ hz.1)) (mem_iInter₂.mp hz.2)

private lemma zd (h₀ : ∃ d₀, p d₀ = 1)
    (hv : ∀ U ∈ 𝓝 (1 : G), ∃ i, (v i).V 0 ^ 5 ⊆ U) : ZeroDimensionalSpace (Ext v p) := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hc ↦ IsClopen.isOpen hc) ?_
  intro x U hx hu
  obtain ⟨C, hc, h₁, h₂⟩ := clopen_basis v p h₀ hv
    ((hu.preimage (Homeomorph.mulLeft x).continuous).mem_nhds (by simpa using hx))
  exact ⟨(fun y ↦ x⁻¹ * y) ⁻¹' C, hc.preimage (continuous_const.mul continuous_id),
    by simpa using h₁, fun y hy ↦ by
      simpa using h₂ (show x⁻¹ * y ∈ C from hy)⟩

/-- A sufficiently rich family of permutation approximations yields
a zero-dimensional group with an open surjective homomorphism to G.
Only one discrete-valued coordinate per scale, precision and label
is required in addition to the projection. -/
public theorem extension_exists [T2Space G] (h₀ : ∃ d₀, p d₀ = 1)
    (hv : ∀ U ∈ 𝓝 (1 : G), ∃ i, (v i).V 0 ^ 5 ⊆ U)
    (ha : ∀ (g : G) (i : I) (n : ℕ), ∃ s : Equiv.Perm D,
      ∀ d, (g * p d)⁻¹ * p (s d) ∈ (v i).V (2 * n)) :
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (q : H →* G),
      IsTopologicalGroup H ∧ T2Space H ∧ ZeroDimensionalSpace H ∧
      Continuous q ∧ IsOpenMap q ∧ Surjective q ∧
      ∃ c : H → G × (I × ℕ × D → D), IsEmbedding c := by
  refine ⟨Ext v p, inferInstance, inferInstance, project v p, inferInstance,
    (embedding v p).t2Space, zd v p h₀ hv, cont v p, open_map v p ha,
    fun g ↦ ?_, embed v p, embedding v p⟩
  obtain ⟨z, hz, -⟩ := lift v p ha g 0
  exact ⟨z, hz⟩

end TopologyByExample.OpenProblems.Resolved.ZeroDimensionalCover
