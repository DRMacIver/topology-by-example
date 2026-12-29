/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAvoidance.Compression
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separating compact families of parallel segments

A compact family of verticals over a nowhere dense compactum can be
compressed into any neighbourhood of finitely many chart axes. Separate
those axes first, then stop the compression just short of its limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.ArcAvoidance
local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] {e : V → X} {K : Set ℝ} {A B : Set X}

private theorem on_line (he : IsOpenEmbedding e) {s : ℝ} {C : Set V}
    (hc : ∀ x ∈ C, x.1 = s ∧ x.2.1 = 0) : OnAxis (e '' C) := by
  let P := (Homeomorph.prodCongr (Homeomorph.refl ℝ) Complex.equivRealProdCLM.toHomeomorph).trans
    (Homeomorph.prodComm ℝ (ℝ × ℝ))
  let Q := (P.trans (Homeomorph.prodAssoc ℝ ℝ ℝ)).trans (Homeomorph.addLeft (s, 0, 0))
  refine ⟨e ∘ Q, he.comp Q.isOpenEmbedding, ?_⟩
  rintro _ ⟨⟨t, u, z⟩, hx, rfl⟩
  obtain ⟨ht, hu⟩ := hc _ hx
  change t = s at ht
  change u = 0 at hu
  refine ⟨z, congrArg e ?_⟩
  change (s, (0 : ℝ), (0 : ℝ)) + ((0 : ℂ).re, (0 : ℂ).im, z) = _
  simp [ht, hu]

private theorem finite_lines (he : IsOpenEmbedding e) (hk : K.Finite) (ha : IsCompact A)
    (hs : ∀ x ∈ A, ∃ s ∈ K, ∃ z : ℝ, x = e (s, 0, z))
    (hb : IsCompact B) (h : ∀ D, IsCompact D → OnAxis D → SeparablePair D B) :
    SeparablePair A B := by
  have hr : A ⊆ range e := by
    intro x hx
    obtain ⟨_, _, _, heq⟩ := hs x hx
    exact ⟨_, heq.symm⟩
  have hc := he.isEmbedding.isInducing.isCompact_preimage' ha hr
  let C (s : ℝ) := e ⁻¹' A ∩ {x : V | x.1 = s ∧ x.2.1 = 0}
  have hC (s) : IsCompact (C s) := hc.inter_right
    ((isClosed_eq continuous_fst continuous_const).inter
      (isClosed_eq continuous_snd.fst continuous_const))
  have heq : A = ⋃ s ∈ K, e '' C s := by
    ext x
    constructor
    · intro hx
      obtain ⟨s, hsk, z, rfl⟩ := hs x hx
      exact mem_iUnion₂.mpr ⟨s, hsk, (s, 0, z), ⟨hx, rfl, rfl⟩, rfl⟩
    intro hx
    obtain ⟨s, -, y, hy, rfl⟩ := mem_iUnion₂.mp hx
    exact hy.1
  rw [heq]
  exact SeparablePair.biUnion hk hb (fun i _ ↦ (hC i).image he.continuous)
    (fun i _ ↦ h _ ((hC i).image he.continuous) (on_line he (s := i) (fun _ hx ↦ hx.2)))

theorem verticals_left (he : IsOpenEmbedding e) (hk : IsCompact K) (hK : interior K = ∅)
    (ha : IsCompact A) (hs : ∀ x ∈ A, ∃ s ∈ K, ∃ z : ℝ, x = e (s, 0, z))
    (hb : IsCompact B) (h : ∀ D, IsCompact D → OnAxis D → SeparablePair D B) :
    SeparablePair A B := by
  intro g f O ho hs' ε hε
  let a := g ∘ e
  let C := e ⁻¹' A
  have he' : IsOpenEmbedding a := g.isOpenEmbedding.comp he
  have hr : A ⊆ range e := by
    intro x hx
    obtain ⟨_, _, _, heq⟩ := hs x hx
    exact ⟨_, heq.symm⟩
  have hc : IsCompact C := he.isEmbedding.isInducing.isCompact_preimage' ha hr
  have heq : g '' A = a '' C := by
    rw [show a = g ∘ e from rfl, image_comp, show e '' C = A from image_preimage_eq_of_subset hr]
  rw [heq] at hs' ⊢
  obtain ⟨Q, r, hq, hO, h₀, hnear⟩ := contact_patch he'.continuous
    (hb.image f.continuous) hc ho (by rwa [inter_comm])
  obtain ⟨δ, hδ, hd⟩ := exists_between (half_pos (lt_min h₀ hε))
  have hd' : δ + δ < min r ε := by rwa [← two_mul, mul_comm, ← lt_div_iff₀ (by norm_num)]
  have hv (x : V) (hx : x ∈ C ∩ Q) : x.1 ∈ K ∧ x.2.1 = 0 := by
    obtain ⟨s, hsk, z, hz⟩ := hs (e x) hx.1
    rw [he.injective hz]
    exact ⟨hsk, rfl⟩
  obtain ⟨L, S, hl, hL, hS, hls, hmove⟩ :=
    compress he' ho hq hO (hc.inter hq) inter_subset_right hk hK hv hδ
  obtain ⟨J, hj, hjd, hj'⟩ := finite_lines he' hS hl hls hb h (.refl X) f ho
    (fun _ hx ↦ hL (by simpa using hx.1)) hδ
  have hsub : L ⊆ J.map 1 ⁻¹' (f '' B)ᶜ := fun x hx ↦
    disjoint_left.mp hj' ⟨x, by simpa using hx, rfl⟩
  obtain ⟨H, hH, hHd, hH'⟩ := hmove _
    ((hb.image f.continuous).isClosed.isOpen_compl.preimage (J.map 1).continuous) hsub
  have hsm (t x) : dist ((H.trans J).map t x) x < min r ε :=
    (dist_triangle _ (H.map t x) x).trans_lt
      ((add_lt_add (hjd _ _) (hHd _ _)).trans hd')
  refine ⟨H.trans J, Isotopy.trans_mem_supportedIn hH hj,
    fun t x ↦ (lt_min_iff.mp (hsm t x)).2, disjoint_left.mpr ?_⟩
  rintro _ ⟨_, ⟨p, hp, rfl⟩, rfl⟩ hy
  have hp' := hnear _ hy p hp ((dist_comm ..).trans_lt (lt_min_iff.mp (hsm 1 (a p))).1)
  exact hH' (mem_image_of_mem a (show p ∈ C ∩ Q from ⟨hp, interior_subset hp'⟩)) hy

/-- The two compact families may belong to different charts. -/
theorem separable_families {g : V → X} {L : Set ℝ} (he : IsOpenEmbedding e)
    (hk : IsCompact K) (hK : interior K = ∅)
    (ha : IsCompact A) (hs : ∀ x ∈ A, ∃ s ∈ K, ∃ z : ℝ, x = e (s, 0, z))
    (hg : IsOpenEmbedding g) (hl : IsCompact L) (hL : interior L = ∅)
    (hb : IsCompact B) (ht : ∀ x ∈ B, ∃ s ∈ L, ∃ z : ℝ, x = g (s, 0, z)) :
    SeparablePair A B := by
  apply verticals_left he hk hK ha hs hb
  intro D hd hD
  exact (verticals_left hg hl hL hb ht hd fun _ hB hB' ↦ hB'.separablePair hB hd hD).symm

/-- Compact families of vertical segments indexed by a nowhere dense
compact set can be separated in any two ambient coordinates. -/
theorem separable_verticals (he : IsOpenEmbedding e) (hk : IsCompact K) (hemp : interior K = ∅)
    (ha : IsCompact A) (hs : ∀ x ∈ A, ∃ s ∈ K, ∃ z : ℝ, x = e (s, 0, z)) :
    SeparablePair A A :=
  separable_families he hk hemp ha hs he hk hemp ha hs

assert_standard_axioms separable_families
assert_standard_axioms separable_verticals

end TopologyByExample.FixedPointIndex.ArcAvoidance
