/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpIntervalPseudocompact.Defs
public import TopologyByExample.Theorems.GridProperties

/-!
# `ω`-fullness makes `C_p(X, [0, 1])` pseudocompact

If every function from a countable subset of `X` to `[0, 1]` extends to a continuous function
`X → [0, 1]` (`OmegaFull X`), then `C_p(X, [0, 1])` is pseudocompact.

The argument: if `Φ : C_p(X, [0, 1]) → ℝ` is continuous and unbounded above, pick `fₙ` with
`Φ fₙ > n` and a basic neighbourhood `Uₙ` of `fₙ` on which `Φ > n`, supported on a finite set
`Fₙ ⊆ X`. The restrictions of the `fₙ` to the countable set `A = ⋃ Fₙ` have a cluster point in the
compact space `[0, 1]^A`, which extends to some `g ∈ C(X, [0, 1])`. Near `g`, `Φ` is below
`Φ g + 1`, but by `ω`-fullness on finite sets every neighbourhood of `g` meets `Uₙ` for
arbitrarily large `n`.

This is a standard argument of `C_p`-theory (in A. V. Osipov, arXiv:2610.04487v1, preprint, the
implication from `b`-discreteness to pseudocompactness is cited from V. V. Tkachuk, Topology
Appl. 22 (1986), Lemma 3.4, which was not read). The proof here is the agents' own and is not
claimed as new.

## Main results

* `exists_basic_of_mem_nhds`: basic neighbourhoods in `C_p(X, [0, 1])`.
* `pseudocompactSpace_of_omegaFull`: the main result.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.CpIntervalPseudocompact

open OpenProblems.QagtPartQ3 (CpUnitInterval)

variable {X : Type} [TopologicalSpace X]

/-- Every neighbourhood of `f` in `C_p(X, [0, 1])` contains a basic neighbourhood: one given by
neighbourhoods of the values of `f` at finitely many points. -/
theorem exists_basic_of_mem_nhds {f : CpUnitInterval X} {U : Set (CpUnitInterval X)}
    (hU : U ∈ 𝓝 f) : ∃ F : Set X, F.Finite ∧ ∃ t : X → Set (Icc (0 : ℝ) 1),
      (∀ i, t i ∈ 𝓝 (f.val i)) ∧ ∀ h : CpUnitInterval X, (∀ i ∈ F, h.val i ∈ t i) → h ∈ U := by
  rw [nhds_induced, Filter.mem_comap] at hU
  obtain ⟨s, hs, hsU⟩ := hU
  rw [nhds_pi, Filter.mem_pi] at hs
  obtain ⟨F, hF, t, ht, hFt⟩ := hs
  exact ⟨F, hF, t, ht, fun h hh ↦ hsU (hFt fun i hi ↦ hh i hi)⟩

/-- Under `ω`-fullness, every continuous real function on `C_p(X, [0, 1])` is bounded above. -/
theorem bddAbove_range_of_omegaFull (hX : OmegaFull X) {Φ : CpUnitInterval X → ℝ}
    (hΦ : Continuous Φ) : BddAbove (range Φ) := by
  by_contra hb
  rw [not_bddAbove_iff] at hb
  have hb' : ∀ n : ℕ, ∃ x, (n : ℝ) < Φ x := fun n ↦ by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hb n
    exact ⟨x, hx⟩
  choose f hf using hb'
  -- basic neighbourhoods of `f n` on which `Φ > n`
  have hU : ∀ n : ℕ, Φ ⁻¹' Ioi (n : ℝ) ∈ 𝓝 (f n) := fun n ↦
    hΦ.continuousAt.preimage_mem_nhds (Ioi_mem_nhds (hf n))
  choose F hF t ht htU using fun n ↦ exists_basic_of_mem_nhds (hU n)
  set A : Set X := ⋃ n, F n with hA_def
  have hA : A.Countable := countable_iUnion fun n ↦ (hF n).countable
  -- a cluster point of the restrictions to `A`
  obtain ⟨σ, -, hσ⟩ := (isCompact_univ (X := A → Icc (0 : ℝ) 1)).exists_mapClusterPt
    (f := atTop) (u := fun n (a : A) ↦ (f n).val a) (by simp)
  classical
  obtain ⟨g, hg⟩ := hX A hA (fun x ↦ if hx : x ∈ A then σ ⟨x, hx⟩ else 0)
  have hgσ : ∀ a : A, g.val a = σ a := fun a ↦ by simp [hg a a.property]
  -- a basic neighbourhood of `g` on which `Φ < Φ g + 1`
  have hV : Φ ⁻¹' Iio (Φ g + 1) ∈ 𝓝 g :=
    hΦ.continuousAt.preimage_mem_nhds (Iio_mem_nhds (lt_add_one _))
  obtain ⟨G, hG, s, hs, hsV⟩ := exists_basic_of_mem_nhds hV
  -- the restrictions come back to the corresponding neighbourhood of `σ` infinitely often
  have hN : {τ : A → Icc (0 : ℝ) 1 | ∀ a : A, (a : X) ∈ G → τ a ∈ s a} ∈ 𝓝 σ := by
    have hfin : {a : A | (a : X) ∈ G}.Finite :=
      hG.preimage (Subtype.val_injective.injOn)
    have : {a : A | (a : X) ∈ G}.pi (fun a ↦ s a) ∈ 𝓝 σ :=
      (set_pi_mem_nhds_iff hfin σ).2 fun a _ ↦ by rw [← hgσ a]; exact hs a
    filter_upwards [this] with τ hτ a ha using hτ a ha
  obtain ⟨n, hnN, hn⟩ := ((hσ.frequently hN).and_eventually
    (eventually_ge_atTop ⌈Φ g + 1⌉₊)).exists
  -- glue `f n` on `F n` with `g` on `G`
  obtain ⟨h, hh⟩ := hX (F n ∪ G) ((hF n).union hG).countable
    (fun x ↦ if x ∈ F n then (f n).val x else g.val x)
  have h1 : n < Φ h := by
    have : h ∈ Φ ⁻¹' Ioi (n : ℝ) := htU n h fun i hi ↦ by
      rw [hh i (Or.inl hi), ite_eq_left_iff.mpr (fun h ↦ absurd hi h)]
      exact mem_of_mem_nhds (ht n i)
    exact this
  have h2 : Φ h < Φ g + 1 := by
    have : h ∈ Φ ⁻¹' Iio (Φ g + 1) := hsV h fun i hi ↦ by
      rw [hh i (Or.inr hi)]
      split_ifs with hiF
      · have hiA : i ∈ A := mem_iUnion.2 ⟨n, hiF⟩
        exact hnN ⟨i, hiA⟩ hi
      · exact mem_of_mem_nhds (hs i)
    exact this
  have h3 : Φ g + 1 ≤ n := (Nat.le_ceil _).trans (by exact_mod_cast hn)
  linarith

/-- If `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`, then `C_p(X, [0, 1])` is pseudocompact. -/
theorem pseudocompactSpace_of_omegaFull (hX : OmegaFull X) :
    PseudocompactSpace (CpUnitInterval X) where
  bddAbove_and_bddBelow_range Φ := by
    refine ⟨bddAbove_range_of_omegaFull hX Φ.continuous, ?_⟩
    have := bddAbove_range_of_omegaFull hX (Φ := fun x ↦ -Φ x) Φ.continuous.neg
    obtain ⟨M, hM⟩ := this
    refine ⟨-M, ?_⟩
    rintro _ ⟨x, rfl⟩
    have := hM ⟨x, rfl⟩
    simp only at this
    linarith

end TopologyByExample.CpIntervalPseudocompact
