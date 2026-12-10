/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import Mathlib.Topology.Algebra.Order.Archimedean

/-!
# Clopen copies near the endpoint of a bounded orbit

The finite endpoint of a strictly increasing bounded orbit lies outside the subgroup.
The successive intervals of this orbit contain shrinking copies of one clopen tile
for a translation of the subgroup.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

private theorem strictMono_pow {X : Type*} [TopologicalSpace X] [LinearOrder X]
    {h : X ≃ₜ X} (hm : StrictMono h) (n : ℕ) : StrictMono (h ^ n) := by
  induction n with
  | zero => rw [pow_zero]; exact strictMono_id
  | succ n ih =>
    rw [pow_succ]
    exact ih.comp hm

private theorem boundedOrbit_limit {G : AddSubgroup ℝ} (h : G ≃ₜ G)
    (hm : StrictMono h) (hf : ∀ x, h x ≠ x) (u : G) (hu : u < h u)
    (hbd : BddAbove (range (fun n : ℕ => (((h ^ n) u : G) : ℝ)))) :
    ∃ L ∉ G, Tendsto (fun n : ℕ => (((h ^ n) u : G) : ℝ)) atTop (𝓝 L) ∧
      (∀ n : ℕ, (((h ^ n) u : G) : ℝ) ≤ L) ∧ Dense (G : Set ℝ) := by
  let s (n : ℕ) : G := (h ^ n) u
  let r (n : ℕ) : ℝ := s n
  have hstep (n : ℕ) : s (n + 1) = h (s n) := by simp [s, pow_succ', Homeomorph.mul_apply]
  have hs : StrictMono r := strictMono_nat_of_lt_succ fun n => by
    have ht := strictMono_pow hm n hu
    simpa [r, s, pow_succ, Homeomorph.mul_apply] using ht
  let L := ⨆ n, r n
  have ht : Tendsto r atTop (𝓝 L) := tendsto_atTop_ciSup hs.monotone hbd
  have ht' : Tendsto (fun n => r (n + 1)) atTop (𝓝 L) := ht.comp (tendsto_add_atTop_nat 1)
  have hL : L ∉ G := by
    intro hLG
    let l : G := ⟨L, hLG⟩
    have htG : Tendsto s atTop (𝓝 l) := tendsto_subtype_rng.mpr ht
    have hshift : Tendsto (fun n => h (s n)) atTop (𝓝 l) := by
      simpa only [← hstep] using (tendsto_subtype_rng.mpr ht' :
        Tendsto (fun n => s (n + 1)) atTop (𝓝 l))
    exact hf l (tendsto_nhds_unique (h.continuous.continuousAt.tendsto.comp htG) hshift)
  refine ⟨L, hL, ht, le_ciSup hbd, G.dense_of_not_isolated_zero ?_⟩
  intro ε hε
  have hd : Tendsto (fun n => r (n + 1) - r n) atTop (𝓝 0) := by
    simpa using ht'.sub ht
  obtain ⟨n, hn⟩ := (hd.eventually_lt_const hε).exists
  exact ⟨r (n + 1) - r n, G.sub_mem (s _).property (s _).property,
    sub_pos.mpr (hs n.lt_succ_self), hn⟩

private theorem complement_dense_of_gap {G : AddSubgroup ℝ}
    (hd : Dense (G : Set ℝ)) {L : ℝ} (hL : L ∉ G) : Dense (G : Set ℝ)ᶜ := by
  apply dense_of_exists_between
  intro x y hxy
  obtain ⟨z, hz, hx, hy⟩ := hd.exists_between (sub_lt_sub_right hxy L)
  refine ⟨L + z, ?_, by linarith, by linarith⟩
  exact fun hmem => hL (by simpa using G.sub_mem hmem hz)

private theorem translation_tile (G : AddSubgroup ℝ) {p q : ℝ} (hpq : p < q)
    (hd : Dense (G : Set ℝ)) (hc : Dense (G : Set ℝ)ᶜ) :
    ∃ (a : G) (B : Set G), IsClopen B ∧
      Bijective (fun w : ℤ × B => w.2.val + w.1 • a) ∧
      ∀ x ∈ B, p < (x : ℝ) ∧ (x : ℝ) < q := by
  obtain ⟨c, hcG, hpc, hcq⟩ := hc.exists_between hpq
  obtain ⟨b, hbG, hb, hbc⟩ := hd.exists_between (sub_pos.mpr hcq)
  let a : G := ⟨b, hbG⟩
  let B : Set G := (Subtype.val : G → ℝ) ⁻¹' Ico c (c + b)
  have hleft (x : G) : (x : ℝ) ≠ c := fun he => hcG (he ▸ x.property)
  have hright (x : G) : (x : ℝ) ≠ c + b := by
    intro he
    have hx := G.sub_mem x.property hbG
    rw [he, add_sub_cancel_right] at hx
    exact hcG hx
  have eopen : B = Subtype.val ⁻¹' Ioo c (c + b) := by
    ext x
    exact and_congr_left fun _ => ⟨fun h => lt_of_le_of_ne h (hleft x).symm, le_of_lt⟩
  have eclosed : B = Subtype.val ⁻¹' Icc c (c + b) := by
    ext x
    exact and_congr_right fun _ => ⟨le_of_lt, fun h => lt_of_le_of_ne h (hright x)⟩
  refine ⟨a, B, ⟨eclosed ▸ isClosed_Icc.preimage continuous_subtypeVal,
    eopen ▸ isOpen_Ioo.preimage continuous_subtypeVal⟩, ⟨?_, ?_⟩, ?_⟩
  · rintro ⟨n, x⟩ ⟨m, y⟩ (he : x.val + n • a = y.val + m • a)
    let z : G := x.val + n • a
    have h₁ : (z : ℝ) - n • b ∈ Ico c (c + b) := by
      change ((x.val + n • a : G) : ℝ) - n • b ∈ _
      simp only [AddSubgroup.coe_add, AddSubgroup.coe_zsmul, a, add_sub_cancel_right]
      exact x.property
    have h₂ : (z : ℝ) - m • b ∈ Ico c (c + b) := by
      change ((x.val + n • a : G) : ℝ) - m • b ∈ _
      rw [he]
      simp only [AddSubgroup.coe_add, AddSubgroup.coe_zsmul, a, add_sub_cancel_right]
      exact y.property
    obtain rfl := (existsUnique_sub_zsmul_mem_Ico hb (z : ℝ) c).unique h₁ h₂
    exact Prod.ext rfl (Subtype.ext (add_right_cancel he))
  · intro z
    obtain ⟨n, hn⟩ := (existsUnique_sub_zsmul_mem_Ico hb (z : ℝ) c).exists
    have hz : z - n • a ∈ B := by simpa [B, a] using hn
    exact ⟨⟨n, ⟨z - n • a, hz⟩⟩, sub_add_cancel _ _⟩
  · intro x hx
    have hmem : (x : ℝ) ∈ Ico c (c + b) := hx
    exact ⟨hpc.trans_le hmem.1, hmem.2.trans (by linarith)⟩

private theorem locallyFinite_strips {G : AddSubgroup ℝ} {s : ℕ → G} {L : ℝ}
    (ht : Tendsto (fun n => (s n : ℝ)) atTop (𝓝 L))
    (hL : L ∉ G) (hb : ∀ n, (s n : ℝ) ≤ L) :
    LocallyFinite (fun n => Ioo (s n) (s (n + 1))) := by
  intro x
  have hx : (x : ℝ) ≠ L := fun he => hL (he ▸ x.property)
  rcases lt_or_gt_of_ne hx with hlt | hgt
  · obtain ⟨r, hxr, hr⟩ := exists_between hlt
    obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.eventually_const_lt hr)
    refine ⟨Subtype.val ⁻¹' Iio r, (isOpen_Iio.preimage continuous_subtypeVal).mem_nhds hxr,
      (finite_Iio N).subset ?_⟩
    rintro i ⟨z, hz, hzr⟩
    change i < N
    by_contra! hNi
    exact (hN i hNi).not_ge ((show (s i : ℝ) < z from hz.1).trans hzr).le
  · refine ⟨Subtype.val ⁻¹' Ioi L, (isOpen_Ioi.preimage continuous_subtypeVal).mem_nhds hgt,
      (finite_empty : (∅ : Set ℕ).Finite).subset ?_⟩
    rintro i ⟨z, hz, hLz⟩
    exact (show L < (z : ℝ) from hLz).not_ge
      ((show (z : ℝ) < s (i + 1) from hz.2).le.trans (hb _))

private theorem copies_in_open {G : AddSubgroup ℝ} (h : G ≃ₜ G)
    (hm : StrictMono h) (u : G) (hu : u < h u) {L : ℝ} (hL : L ∉ G)
    (ht : Tendsto (fun n : ℕ => (((h ^ n) u : G) : ℝ)) atTop (𝓝 L))
    (hb : ∀ n : ℕ, (((h ^ n) u : G) : ℝ) ≤ L)
    (B : Set G) (hB : IsClopen B) (hsub : B ⊆ Ioo u (h u))
    (V : Set G) (hV : IsOpen V) (hne : V.Nonempty) :
    ∃ g : ℕ × B → G, IsOpenEmbedding g ∧ IsClosed (range g) ∧ range g ⊆ V := by
  let s (n : ℕ) : G := (h ^ n) u
  have hs : StrictMono s := strictMono_nat_of_lt_succ fun n => by
    simpa [s, pow_succ, Homeomorph.mul_apply] using strictMono_pow hm n hu
  let C (n : ℕ) := (h ^ n) '' B
  have hC (n : ℕ) : C n ⊆ Ioo (s n) (s (n + 1)) := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨strictMono_pow hm n (hsub hx).1,
      by simpa [s, pow_succ, Homeomorph.mul_apply] using strictMono_pow hm n (hsub hx).2⟩
  have hloc : LocallyFinite C := (locallyFinite_strips ht hL hb).subset hC
  obtain ⟨v, hv⟩ := hne
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hV v hv
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.eventually_const_lt (sub_lt_self L hε))
  let g₀ (p : ℕ × B) : G := (h ^ (p.1 + N)) p.2.val
  have hin (n : ℕ) (x : B) : g₀ (n, x) ∈ C (n + N) := ⟨x, x.property, rfl⟩
  have hi : Injective g₀ := by
    rintro ⟨i, x⟩ ⟨j, y⟩ he
    have lims (i j : ℕ) (x y : B) (hij : i < j) : g₀ (i, x) < g₀ (j, y) :=
      ((hC _ (hin i x)).2.trans_le (hs.monotone (by omega))).trans (hC _ (hin j y)).1
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact (ne_of_lt (lims i j x y hij) he).elim
    · exact Prod.ext rfl (Subtype.ext ((h ^ (i + N)).injective he))
    · exact (ne_of_lt (lims j i y x hji) he.symm).elim
  have ho : IsOpenEmbedding g₀ := .of_continuous_injective_isOpenMap
    (continuous_prod_of_discrete_left.mpr fun i =>
      (h ^ (i + N)).continuous.comp continuous_subtypeVal) hi
    (isOpenMap_prod_of_discrete_left.mpr fun i =>
      (h ^ (i + N)).isOpenMap.comp hB.isOpen.isOpenMap_subtypeVal)
  have hc : IsClosed (range g₀) := by
    have he : range g₀ = ⋃ n : ℕ, C (n + N) := by
      ext y
      constructor
      · rintro ⟨⟨n, x⟩, rfl⟩
        exact mem_iUnion.mpr ⟨n, hin n x⟩
      · intro hy
        obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.mp hy
        exact ⟨(n, ⟨x, hx⟩), rfl⟩
    rw [he]
    have htail := hloc.comp_injective (g := fun n => n + N) (fun _ _ => Nat.add_right_cancel)
    exact htail.isClosed_iUnion fun n => (h ^ (n + N)).isClosedMap B hB.isClosed
  let e := Homeomorph.addRight (v - s N)
  refine ⟨e ∘ g₀, e.isOpenEmbedding.comp ho, ?_, ?_⟩
  · rw [range_comp]
    exact e.isClosedMap _ hc
  · rintro _ ⟨⟨n, x⟩, rfl⟩
    apply hball
    change dist ((g₀ (n, x) : ℝ) + ((v : ℝ) - (s N : ℝ))) (v : ℝ) < ε
    rw [Real.dist_eq, abs_lt]
    have h₁ : (s N : ℝ) ≤ g₀ (n, x) :=
      (hs.monotone (Nat.le_add_left N n)).trans (hC _ (hin n x)).1.le
    have h₂ : (g₀ (n, x) : ℝ) ≤ L :=
      (show (g₀ (n, x) : ℝ) ≤ s (n + N + 1) from (hC _ (hin n x)).2.le).trans (hb _)
    have h₃ : L - ε < (s N : ℝ) := hN N le_rfl
    constructor <;> linarith

/-- A bounded increasing orbit supplies a clopen translation tile with countably many disjoint
copies forming a closed subspace of each prescribed nonempty open set. -/
theorem shrinking_data (G : AddSubgroup ℝ) (h : G ≃ₜ G) (hm : StrictMono h)
    (hf : ∀ x, h x ≠ x) (u : G) (hu : u < h u)
    (hbd : BddAbove (range (fun n : ℕ => (((h ^ n) u : G) : ℝ)))) :
    Dense (G : Set ℝ)ᶜ ∧ ∃ (a : G) (B : Set G), IsClopen B ∧
      Bijective (fun p : ℤ × B => p.2.val + p.1 • a) ∧
      ∀ V : Set G, IsOpen V → V.Nonempty →
        ∃ g : ℕ × B → G, IsOpenEmbedding g ∧ IsClosed (range g) ∧ range g ⊆ V := by
  obtain ⟨L, hL, ht, hb, hd⟩ := boundedOrbit_limit h hm hf u hu hbd
  have hc := complement_dense_of_gap hd hL
  obtain ⟨a, B, hB, hbij, hsub⟩ := translation_tile G (show (u : ℝ) < h u from hu) hd hc
  exact ⟨hc, a, B, hB, hbij, copies_in_open h hm u hu hL ht hb B hB (fun _ hx => hsub _ hx)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2848
