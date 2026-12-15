/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.RectangleIVT

/-!
# A pseudocompact group that is not countably compact (TBE-OP-9822)

Let `I = ℕ × ℝ` and `G = (ℤ/2)^I` with the product topology. For a finite set `S ⊆ ℕ` let `r_S`
be the indicator of the rows `S × ℝ`. The subgroup `H ⊆ G` of the vectors that differ from some
`r_S` in only countably many coordinates is a topological group, and:

* `H` is pseudocompact. If a continuous `f : H → ℝ` were unbounded, pick `hₙ ∈ H` with
  `|f hₙ| > n` and finite sets `Dₙ ⊆ I` such that `|f| > n` on the points of `H` agreeing with `hₙ`
  on `Dₙ`. On the countable set `C = ⋃ Dₙ`, a subsequence of the restrictions `hₙ|C` converges, to
  `y` say; extend `y` by zero to `h ∈ H`. Near `h` the function `f` is bounded, but every basic
  neighbourhood of `h` contains, for late `n` in the subsequence, a finitely supported point
  agreeing with `hₙ` on `Dₙ`.
* `H` is not countably compact: the indicators of the rows `0, …, n` lie in `H` and converge in
  `G` to the constant vector `1`, which is not in `H`.

This settles TBE-OP-9822 positively.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9822

/-- The index set of coordinates: rows `ℕ`, each a copy of `ℝ`. -/
abbrev I : Type := ℕ × ℝ

/-- The indicator of the rows in `S`. -/
def ind (S : Finset ℕ) (i : I) : Fin 2 := if i.1 ∈ S then 1 else 0

/-- Sums of row indicators are row indicators. -/
theorem ind_add_ind (S T : Finset ℕ) (i : I) : ind S i + ind T i = ind (symmDiff S T) i := by
  simp only [ind, Finset.mem_symmDiff]
  by_cases hS : i.1 ∈ S <;> by_cases hT : i.1 ∈ T <;> simp [hS, hT]

/-- In `ℤ/2` every element is its own negative. -/
theorem neg_fin2 (a : Fin 2) : -a = a := by fin_cases a <;> decide

/-- The vectors that differ from a finite union of rows in countably many coordinates. -/
def H : AddSubgroup (I → Fin 2) where
  carrier := {x | ∃ S : Finset ℕ, {i | x i ≠ ind S i}.Countable}
  zero_mem' := ⟨∅, by simp [ind]⟩
  add_mem' := by
    rintro x y ⟨S, hS⟩ ⟨T, hT⟩
    refine ⟨symmDiff S T, (hS.union hT).mono fun i hi ↦ ?_⟩
    by_contra hc
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hc
    exact hi (by simp only [Pi.add_apply, hc.1, hc.2, ind_add_ind])
  neg_mem' := by
    rintro x ⟨S, hS⟩
    exact ⟨S, by simpa [neg_fin2] using hS⟩

/-- Countably supported vectors lie in `H`. -/
theorem mem_H_of_countable {x : I → Fin 2} (hx : {i | x i ≠ 0}.Countable) : x ∈ H :=
  ⟨∅, by simpa [ind] using hx⟩

/-- Basic neighbourhoods in `H` are determined by finitely many coordinates. -/
theorem exists_finset_of_isOpen {U : Set H} (hU : IsOpen U) {h : H} (hh : h ∈ U) :
    ∃ D : Finset I, ∀ g : H, (∀ i ∈ D, g.val i = h.val i) → g ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨D, u, hu, hsub⟩ := isOpen_pi_iff.1 hV h.val hh
  refine ⟨D, fun g hg ↦ hsub fun i hi ↦ ?_⟩
  rw [hg i hi]
  exact (hu i hi).2

/-- Continuous real functions on `H` are bounded. -/
theorem exists_bound (f : C(H, ℝ)) : ∃ M : ℝ, ∀ h, |f h| ≤ M := by
  classical
  by_contra hcon
  push Not at hcon
  choose h hh using fun n : ℕ ↦ hcon n
  have hUn : ∀ n : ℕ, ∃ D : Finset I, ∀ g : H, (∀ i ∈ D, g.val i = (h n).val i) →
      (n : ℝ) < |f g| := fun n ↦
    exists_finset_of_isOpen (U := {g : H | (n : ℝ) < |f g|})
      (isOpen_lt continuous_const (continuous_abs.comp f.continuous)) (hh n)
  choose D hD using hUn
  set C : Set I := ⋃ n, (D n : Set I)
  have hC : C.Countable := countable_iUnion fun n ↦ (D n).countable_toSet
  have : Countable C := hC.to_subtype
  let y : ℕ → C → Fin 2 := fun n c ↦ (h n).val c
  obtain ⟨yl, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq y
  let hl : I → Fin 2 := fun i ↦ if hi : i ∈ C then yl ⟨i, hi⟩ else 0
  have hlH : hl ∈ H := mem_H_of_countable (hC.mono fun i hi ↦ by
    by_contra hiC
    exact hi (by simp [hl, hiC]))
  set h₀ : H := ⟨hl, hlH⟩
  obtain ⟨D₀, hD₀⟩ := exists_finset_of_isOpen (U := {g : H | |f g| < |f h₀| + 1})
    (isOpen_lt (continuous_abs.comp f.continuous) continuous_const)
    (show |f h₀| < |f h₀| + 1 by linarith)
  have hev1 : ∀ᶠ k in atTop, ∀ i ∈ D₀, ∀ hi : i ∈ C, y (φ k) ⟨i, hi⟩ = yl ⟨i, hi⟩ := by
    rw [eventually_all_finset]
    intro i _
    by_cases hi : i ∈ C
    · have := (tendsto_pi_nhds.1 hlim) ⟨i, hi⟩
      rw [nhds_discrete, tendsto_pure] at this
      exact this.mono fun k hk _ ↦ hk
    · exact Eventually.of_forall fun k hi' ↦ absurd hi' hi
  have hev2 : ∀ᶠ k : ℕ in atTop, |f h₀| + 1 < (k : ℝ) :=
    tendsto_natCast_atTop_atTop.eventually_gt_atTop _
  obtain ⟨k, hk1, hk2⟩ := (hev1.and hev2).exists
  set n := φ k
  have hkn : (k : ℝ) ≤ n := by exact_mod_cast hφ.id_le k
  let z : I → Fin 2 := fun i ↦ if i ∈ D₀ then hl i else if i ∈ D n then (h n).val i else 0
  have hzH : z ∈ H := mem_H_of_countable (((D₀ ∪ D n).countable_toSet).mono fun i hi ↦ by
    by_contra hiD
    simp only [Finset.coe_union, mem_union, Finset.mem_coe, not_or] at hiD
    exact hi (by simp [z, hiD.1, hiD.2]))
  have h1 : |f ⟨z, hzH⟩| < |f h₀| + 1 := hD₀ ⟨z, hzH⟩ fun i hi ↦ by simp [z, hi, h₀]
  have h2 : (n : ℝ) < |f ⟨z, hzH⟩| := hD n ⟨z, hzH⟩ fun i hi ↦ by
    by_cases hi0 : i ∈ D₀
    · have hiC : i ∈ C := mem_iUnion.2 ⟨n, hi⟩
      simp only [z, hi0, ite_true, hl, hiC, dite_true]
      exact (hk1 i hi0 hiC).symm
    · simp [z, hi0, hi]
  linarith

/-- `H` is pseudocompact. -/
theorem pseudocompactSpace : TopologyByExample.PseudocompactSpace H := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨M, hM⟩ := exists_bound f
  exact ⟨⟨M, by rintro _ ⟨h, rfl⟩; exact (le_abs_self _).trans (hM h)⟩,
    ⟨-M, by rintro _ ⟨h, rfl⟩; exact neg_le.1 ((neg_le_abs _).trans (hM h))⟩⟩

/-- The constant vector `1` is not in `H`. -/
theorem one_notMem : (fun _ ↦ (1 : Fin 2)) ∉ H := by
  rintro ⟨S, hS⟩
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset S
  apply Cardinal.not_countable_real
  refine (hS.preimage (f := fun t : ℝ ↦ ((n, t) : I)) fun a b h ↦ (Prod.ext_iff.1 h).2).mono ?_
  intro t _
  simp [ind, hn]

/-- `H` is not countably compact. -/
theorem not_countablyCompactSpace : ¬ CountablyCompactSpace H := by
  intro hcc
  let s : ℕ → H := fun n ↦ ⟨ind (Finset.range (n + 1)), ⟨Finset.range (n + 1), by simp⟩⟩
  obtain ⟨a, -, ha⟩ := hcc.isCountablyCompact_univ.seq_clusterPt s (Eventually.of_forall fun _ ↦
    mem_univ _)
  have hlim : Tendsto (fun n ↦ (s n).val) atTop (𝓝 fun _ ↦ (1 : Fin 2)) := by
    refine tendsto_pi_nhds.2 fun i ↦ ?_
    rw [nhds_discrete, tendsto_pure]
    refine (eventually_ge_atTop i.1).mono fun n hn ↦ ?_
    simp [s, ind, Nat.lt_succ_of_le hn]
  have hcl : MapClusterPt a.val atTop (fun n ↦ (s n).val) :=
    ha.continuousAt_comp continuous_subtypeVal.continuousAt
  have := eq_of_nhds_neBot (hcl.clusterPt.mono hlim)
  exact one_notMem (this ▸ a.property)

/-- TBE-OP-9822 holds: there is a pseudocompact topological group that is not countably
compact. -/
theorem curated100Frontier9822 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9822 :=
  ⟨Multiplicative H, inferInstance, ⟨inferInstance, inferInstance⟩, pseudocompactSpace,
    not_countablyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9822
