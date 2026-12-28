/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.OldCpCosmic
import Mathlib.Topology.NatEmbedding
import Mathlib.Tactic

/-!
# Lower bounds for the projective class of iterated function spaces

We say that a space `E` reaches the class `Sig n` if every set of this class in a compact metrizable
space `K` is the projection of a closed subset of `E × K`. If `Y` is an infinite Tychonoff cosmic
space, then `C_p(Y)` reaches the analytic sets. If a Tychonoff cosmic space `E` reaches `Sig n`,
then `C_p(E)` reaches `Sig (n + 1)`, and `C_p(E)` is not a continuous image of a set in `Sig n`.

The second statement is proved as follows. A closed subset `F` of `E × K` is the zero set of a
continuous function `ψ`, and a point `t` of `K` is outside the projection of `F` if and only if some
continuous function `f` on `E` satisfies `f(z) ψ(z, t) = 1` for all `z`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpProjectiveClass

/-- Every set of level `n` in a compact metrizable space `K` is the projection of a closed subset of
the product of the space with `K`. -/
def Reach (n : ℕ) (E : Type) [TopologicalSpace E] : Prop :=
  ∀ (K : Type) [TopologicalSpace K] [CompactSpace K] [PolishSpace K] (R : Set K), Sig n K R →
    ∃ F : Set (E × K), IsClosed F ∧ R = Prod.snd '' F

/-- Continuous images of sets of level `n` in Polish spaces. -/
def Img (n : ℕ) (E : Type) [TopologicalSpace E] : Prop :=
  ∃ (P : Type) (_ : TopologicalSpace P) (S : Set P) (f : S → E),
    PolishSpace P ∧ Sig n P S ∧ Continuous f ∧ Surjective f

variable {E Y : Type} [TopologicalSpace E] [TopologicalSpace Y] {n : ℕ}

private theorem separating (hE : Cosmic E) [T35Space E] {K : Type} [TopologicalSpace K]
    [PolishSpace K] {F : Set (E × K)} (hF : IsClosed F) :
    ∃ ψ : E × K → ℝ, Continuous ψ ∧
      ∀ t, t ∉ Prod.snd '' F ↔ ∃ f : CpSpace E, ∀ z, f.val z * ψ (z, t) = 1 := by
  obtain ⟨ψ, hψ, hψF⟩ := (hE.prod (A := K)).exists_zero hF
  refine ⟨ψ, hψ, fun t ↦ ⟨fun ht ↦ ?_, fun ⟨f, hf⟩ ⟨⟨z, t'⟩, hz, h⟩ ↦ ?_⟩⟩
  · have h0 : ∀ z, ψ (z, t) ≠ 0 := fun z hz ↦ ht ⟨(z, t), (hψF _).1 hz, rfl⟩
    exact ⟨⟨fun z ↦ (ψ (z, t))⁻¹, (hψ.comp (by fun_prop)).inv₀ h0⟩, fun z ↦
      inv_mul_cancel₀ (h0 z)⟩
  · obtain rfl : t' = t := h
    have h1 := hf z
    rw [(hψF _).2 hz, mul_zero] at h1
    exact zero_ne_one h1

/-- The operation `C_p` raises the reached class by one. -/
theorem Reach.cp (hE : Cosmic E) [T35Space E] (h : Reach n E) : Reach (n + 1) (CpSpace E) := by
  intro K _ _ _ R hR
  obtain ⟨B, hB, rfl⟩ := hR
  borelize K
  have : SeparableSpace (ℕ → ℕ → Bool) := SecondCountableTopology.to_separableSpace
  have : SeparableSpace (K × (ℕ → ℕ → Bool)) := SecondCountableTopology.to_separableSpace
  obtain ⟨g, hg, hgc⟩ := exists_decode
  let T : Set (K × (ℕ → ℕ → Bool)) := {p | (p.1, g p.2) ∈ B ∧ code (g p.2) = p.2}
  have hT : Sig n _ Tᶜ := by
    have h1 : Sig n (K × (ℕ → ℕ → Bool)) ((fun p ↦ (p.1, g p.2)) ⁻¹' Bᶜ) :=
      hB.preimage (measurable_fst.prodMk (hg.comp measurable_snd))
    have h2 : MeasurableSet {p : K × (ℕ → ℕ → Bool) | code (g p.2) = p.2} :=
      measurableSet_eq_fun (continuous_code.measurable.comp (hg.comp measurable_snd)) measurable_snd
    convert h1.union (Sig.of_measurable h2.compl)
    ext p
    simp only [T, mem_compl_iff, mem_ofPred_eq, not_and_or, mem_union, mem_preimage]
  obtain ⟨F, hF, hTF⟩ := h _ _ hT
  obtain ⟨ψ, hψ, hψF⟩ := separating hE hF
  let G : Set ((CpSpace E × K) × (ℕ → ℕ → Bool)) :=
    {p | ∀ z, p.1.1.val z * ψ (z, (p.1.2, p.2)) = 1}
  have hG : IsClosed G := by
    simp only [G, ofPred_forall]
    refine isClosed_iInter fun z ↦ isClosed_eq (((continuous_cp_eval z).comp
      (continuous_fst.comp continuous_fst)).mul (hψ.comp (by fun_prop))) continuous_const
  refine ⟨Prod.fst '' G, isClosedMap_fst_of_compactSpace _ hG, ?_⟩
  ext k
  constructor
  · rintro ⟨⟨k, w⟩, hw, rfl⟩
    have h1 : (k, code w) ∈ T := by
      change (k, g (code w)) ∈ B ∧ code (g (code w)) = code w
      rw [hgc]
      exact ⟨hw, rfl⟩
    have h2 : (k, code w) ∉ Prod.snd '' F := hTF ▸ not_not_intro h1
    obtain ⟨f, hf⟩ := (hψF _).1 h2
    exact ⟨(f, k), ⟨((f, k), code w), hf, rfl⟩, rfl⟩
  · rintro ⟨_, ⟨⟨⟨f, k⟩, c⟩, hf, rfl⟩, rfl⟩
    have h2 : (k, c) ∉ Prod.snd '' F := (hψF _).2 ⟨f, hf⟩
    rw [← hTF] at h2
    exact ⟨(k, g c), (not_not.1 h2).1, rfl⟩

/-- If a cosmic space reaches a class of positive level, then its function space is not a continuous
image of a set of this class. -/
theorem Reach.not_img (hE : Cosmic E) [T35Space E] (h : Reach (n + 1) E) :
    ¬ Img (n + 1) (CpSpace E) := by
  rintro ⟨P, _, S, f, _, hS, hf, hfs⟩
  have : SeparableSpace (ℕ → ℕ → Bool) := SecondCountableTopology.to_separableSpace
  borelize P
  obtain ⟨R, hR, hRc⟩ := exists_not_compl n
  obtain ⟨F, hF, rfl⟩ := h _ R hR
  obtain ⟨ψ, hψ, hψF⟩ := separating hE hF
  let G : Set ((ℕ → ℕ → Bool) × S) := {p | ∀ z, (f p.2).val z * ψ (z, p.1) = 1}
  have hG : IsClosed G := by
    simp only [G, ofPred_forall]
    refine isClosed_iInter fun z ↦ isClosed_eq (((continuous_cp_eval z).comp
      (hf.comp continuous_snd)).mul (hψ.comp (by fun_prop))) continuous_const
  have hi : IsInducing (Prod.map id Subtype.val : (ℕ → ℕ → Bool) × S → (ℕ → ℕ → Bool) × P) :=
    IsInducing.id.prodMap IsInducing.subtypeVal
  obtain ⟨C, hC, hCG⟩ := hi.isClosed_iff.1 hG
  have h1 : Sig (n + 1) ((ℕ → ℕ → Bool) × P) (Prod.snd ⁻¹' S ∩ C) :=
    (hS.preimage measurable_snd).inter hC.measurableSet
  refine hRc ?_
  convert h1.proj
  ext t
  rw [mem_compl_iff, hψF t]
  constructor
  · rintro ⟨u, hu⟩
    obtain ⟨s, rfl⟩ := hfs u
    have h2 : (t, s) ∈ G := hu
    rw [← hCG] at h2
    exact ⟨(t, s), ⟨s.property, h2⟩, rfl⟩
  · rintro ⟨⟨t, s⟩, ⟨hs, hts⟩, rfl⟩
    have h2 : (t, (⟨s, hs⟩ : S)) ∈ G := by
      rw [← hCG]
      exact hts
    exact ⟨_, h2⟩

/-- A space with a closed subset that maps onto the Baire space reaches the analytic sets. -/
theorem reach_one {B : Set E} (hB : IsClosed B) {ξ : E → ℕ → ℕ} (hξ : ContinuousOn ξ B)
    (hs : ∀ w, ∃ g ∈ B, ξ g = w) : Reach 1 E := by
  intro K _ _ _ R hR
  borelize K
  obtain ⟨C, hC, rfl⟩ := hR.exists_closed
  refine ⟨Prod.fst ⁻¹' B ∩ (fun p ↦ (p.2, ξ p.1)) ⁻¹' C, ?_, ?_⟩
  · refine ContinuousOn.preimage_isClosed_of_isClosed ?_ (hB.preimage continuous_fst) hC
    exact continuousOn_snd.prodMk (hξ.comp continuousOn_fst fun p hp ↦ hp)
  · ext k
    constructor
    · rintro ⟨⟨k, w⟩, hw, rfl⟩
      obtain ⟨g, hg, rfl⟩ := hs w
      exact ⟨(g, k), ⟨hg, hw⟩, rfl⟩
    · rintro ⟨⟨g, k⟩, ⟨hg, hw⟩, rfl⟩
      exact ⟨_, hw, rfl⟩

/-- Continuity of maps to the Baire space whose coordinates are locally constant. -/
theorem continuousOn_nat {B : Set E} {ξ : E → ℕ → ℕ}
    (h : ∀ g ∈ B, ∀ n, ∀ᶠ g' in 𝓝[B] g, ξ g' n = ξ g n) : ContinuousOn ξ B :=
  continuousOn_pi.2 fun n g hg ↦ by
    change Tendsto _ _ _
    rw [nhds_discrete]
    exact tendsto_pure.2 (h g hg n)

/-- The case of a closed discrete sequence. -/
theorem reach_discrete [NormalSpace Y] {y : ℕ → Y} (hy : IsClosedEmbedding y) :
    Reach 1 (CpSpace Y) := by
  refine reach_one (B := {g | ∀ i, g.val (y i) ∈ range ((↑) : ℕ → ℝ)})
    (ξ := fun g i ↦ ⌊g.val (y i)⌋₊) ?_ (continuousOn_nat fun g hg n ↦ ?_) fun w ↦ ?_
  · simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦
      Nat.isClosedEmbedding_coe_real.isClosed_range.preimage (continuous_cp_eval _)
  · obtain ⟨k, hk⟩ := hg n
    have ho : ∀ᶠ g' in 𝓝[{g : CpSpace Y | ∀ i, g.val (y i) ∈ range ((↑) : ℕ → ℝ)}] g,
        g'.val (y n) ∈ Ioo (k - 1 / 2 : ℝ) (k + 1 / 2) :=
      ((continuous_cp_eval (y n)).tendsto g).mono_left nhdsWithin_le_nhds
        (Ioo_mem_nhds (by rw [← hk]; norm_num) (by rw [← hk]; norm_num))
    filter_upwards [ho, self_mem_nhdsWithin] with g' h1 h2
    obtain ⟨j, hj⟩ := h2 n
    rw [← hj] at h1
    have h3 : (j : ℝ) < (k + 1 : ℕ) := by push_cast; linarith [h1.2]
    have h4 : (k : ℝ) < (j + 1 : ℕ) := by push_cast; linarith [h1.1]
    rw [← hj, ← hk, Nat.floor_natCast, Nat.floor_natCast]
    exact le_antisymm (Nat.lt_succ_iff.1 (Nat.cast_lt.1 h3)) (Nat.lt_succ_iff.1 (Nat.cast_lt.1 h4))
  · obtain ⟨g, hg⟩ := ContinuousMap.exists_extension' hy
      ⟨fun i ↦ (w i : ℝ), continuous_of_discreteTopology⟩
    refine ⟨⟨g, g.continuous⟩, fun i ↦ ⟨w i, ?_⟩, funext fun i ↦ ?_⟩
    · exact (congrFun hg i).symm
    · change ⌊g (y i)⌋₊ = w i
      rw [show g (y i) = w i from congrFun hg i, Nat.floor_natCast]

end TopologyByExample.OpenProblems.Resolved.CpProjectiveClass
