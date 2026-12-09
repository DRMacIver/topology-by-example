/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# A sequentially quotient `s`-map on a metric space that is not pseudo-sequence-covering

Problem TBE-OP-4136 (Lin and Zhang, Question 4.1, taken from Lin's monograph on point-countable
covers, Question 3.5.21) asks whether every sequentially quotient `s`-map on a metric space is
pseudo-sequence-covering. The answer is no, already for a countable metric domain and a
metrizable (in particular Hausdorff) range.

## The example

Write `h(k, j) = 1 / (⟨k, j⟩ + 1)`, where `⟨k, j⟩` is the Cantor pairing of `ℕ × ℕ` with `ℕ`.
The domain `X` is the following countable subset of the plane:

* `a(k, j) = (1 / (k + 1), h(k, j))` and `b(k, j) = (-1 - 1 / (k + 1), h(k, j))` for `k, j : ℕ`;
* `c(k) = (1 / (k + 1), 0)` for `k : ℕ`, and `d = (-1, 0)`.

The map `f` is the second coordinate, onto its range `Y = {0} ∪ {1 / (n + 1)}` (a convergent
sequence, with the topology of the real line). Every fiber is countable, so `f` is an `s`-map.

* `f` is sequentially quotient: if `yₙ → y₀` and `yₙ = y₀` frequently, a constant sequence lifts
  a subsequence. Otherwise `y₀ = 0` and eventually `yₙ = h(kₙ, jₙ)`. If some `k` occurs
  frequently among the `kₙ`, the points `a(k, jₙ)` along those `n` converge to `c(k)`; if not,
  `kₙ → ∞` and `b(kₙ, jₙ) → d`.
* `f` is not pseudo-sequence-covering, for the sequence `1 / (n + 1) → 0`: a compact `K ⊆ X` with
  `f(K) = Y` meets every fiber `{a(k, j), b(k, j)}`. If for some `k` it contained no `a(k, j)`,
  it would contain every `b(k, j)` and hence their limit `(-1 - 1 / (k + 1), 0)`, which is not in
  `X`; so it contains some `a(k, jₖ)` for every `k`, and hence their limit `(0, 0)`, which is not
  in `X` either.

## Main result

* `disproved`: the negation of the problem's statement.

## Provenance

The question was read in Lin and Zhang, *Some new questions on covers and mappings*
(arXiv:1512.08686, v2), §4, where all spaces are assumed Hausdorff and maps continuous and onto;
their 2024 survey in *Axioms* (13, 728, Question 24) still lists it without an answer. Lin's
monograph, where the question first appears, was not read. No published source recording this
answer was found. The example and its proof are the agents' own argument (an earlier OpenAI
Codex literature search asserted, without an argument or a reference, that a countable metrizable
domain gives a counterexample); it is not claimed as new, may well be known, and has not been
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4136

/-- The height `1 / (⟨k, j⟩ + 1)` of the points `a(k, j)` and `b(k, j)`. -/
noncomputable def ht (k j : ℕ) : ℝ := 1 / ((Nat.pair k j : ℝ) + 1)

/-- The point `a(k, j) = (1 / (k + 1), h(k, j))`. -/
noncomputable def ptA (k j : ℕ) : ℝ × ℝ := (1 / ((k : ℝ) + 1), ht k j)

/-- The point `b(k, j) = (-1 - 1 / (k + 1), h(k, j))`. -/
noncomputable def ptB (k j : ℕ) : ℝ × ℝ := (-1 - 1 / ((k : ℝ) + 1), ht k j)

/-- The point `c(k) = (1 / (k + 1), 0)`. -/
noncomputable def ptC (k : ℕ) : ℝ × ℝ := (1 / ((k : ℝ) + 1), 0)

/-- The point `d = (-1, 0)`. -/
def ptD : ℝ × ℝ := (-1, 0)

/-- The domain, a countable subset of the plane. -/
noncomputable def carrier : Set (ℝ × ℝ) :=
  range (uncurry ptA) ∪ range (uncurry ptB) ∪ range ptC ∪ {ptD}

/-- The domain as a metric space. -/
abbrev Dom : Type := ↥carrier

/-- The range of the second coordinate on the domain. -/
abbrev Cod : Type := ↥(range fun p : Dom => (p : ℝ × ℝ).2)

/-- The map: the second coordinate, onto its range. -/
noncomputable def proj : Dom → Cod := rangeFactorization fun p : Dom => (p : ℝ × ℝ).2

lemma ht_pos (k j : ℕ) : 0 < ht k j := by unfold ht; positivity

lemma ht_injective {k j k' j' : ℕ} (h : ht k j = ht k' j') : k = k' ∧ j = j' := by
  unfold ht at h
  have h1 : (Nat.pair k j : ℝ) + 1 = Nat.pair k' j' + 1 := by
    have := congrArg (fun t : ℝ => t⁻¹) h
    simpa [one_div] using this
  have h2 : Nat.pair k j = Nat.pair k' j' := by exact_mod_cast add_right_cancel h1
  have := congrArg Nat.unpair h2
  simp only [Nat.unpair_pair, Prod.mk.injEq] at this
  exact this

lemma ht_le_left (k j : ℕ) : ht k j ≤ 1 / ((k : ℝ) + 1) := by
  unfold ht
  gcongr
  exact_mod_cast Nat.left_le_pair k j

lemma ht_le_right (k j : ℕ) : ht k j ≤ 1 / ((j : ℝ) + 1) := by
  unfold ht
  gcongr
  exact_mod_cast Nat.right_le_pair k j

lemma ptA_mem (k j : ℕ) : ptA k j ∈ carrier := Or.inl <| Or.inl <| Or.inl ⟨(k, j), rfl⟩

lemma ptB_mem (k j : ℕ) : ptB k j ∈ carrier := Or.inl <| Or.inl <| Or.inr ⟨(k, j), rfl⟩

lemma ptC_mem (k : ℕ) : ptC k ∈ carrier := Or.inl <| Or.inr ⟨k, rfl⟩

lemma ptD_mem : ptD ∈ carrier := Or.inr rfl

lemma mem_carrier {p : ℝ × ℝ} (hp : p ∈ carrier) :
    (∃ k j, p = ptA k j) ∨ (∃ k j, p = ptB k j) ∨ (∃ k, p = ptC k) ∨ p = ptD := by
  rcases hp with ((⟨⟨k, j⟩, rfl⟩ | ⟨⟨k, j⟩, rfl⟩) | ⟨k, rfl⟩) | hp
  · exact Or.inl ⟨k, j, rfl⟩
  · exact Or.inr <| Or.inl ⟨k, j, rfl⟩
  · exact Or.inr <| Or.inr <| Or.inl ⟨k, rfl⟩
  · exact Or.inr <| Or.inr <| Or.inr hp

/-- A point of the domain at height `h(k, j)` is `a(k, j)` or `b(k, j)`. -/
lemma eq_of_snd_eq_ht {p : ℝ × ℝ} (hp : p ∈ carrier) {k j : ℕ} (h : p.2 = ht k j) :
    p = ptA k j ∨ p = ptB k j := by
  rcases mem_carrier hp with ⟨k', j', rfl⟩ | ⟨k', j', rfl⟩ | ⟨k', rfl⟩ | rfl
  · obtain ⟨rfl, rfl⟩ := ht_injective h
    exact Or.inl rfl
  · obtain ⟨rfl, rfl⟩ := ht_injective h
    exact Or.inr rfl
  · exact absurd h (ht_pos k j).ne
  · exact absurd h (ht_pos k j).ne

/-- A point of the domain at height `0` has first coordinate `1 / (k + 1)` or `-1`. -/
lemma fst_of_snd_eq_zero {p : ℝ × ℝ} (hp : p ∈ carrier) (h : p.2 = 0) :
    (∃ k : ℕ, p.1 = 1 / ((k : ℝ) + 1)) ∨ p.1 = -1 := by
  rcases mem_carrier hp with ⟨k', j', rfl⟩ | ⟨k', j', rfl⟩ | ⟨k', rfl⟩ | rfl
  · exact absurd h (ht_pos k' j').ne'
  · exact absurd h (ht_pos k' j').ne'
  · exact Or.inl ⟨k', rfl⟩
  · exact Or.inr rfl

lemma carrier_countable : carrier.Countable := by
  refine ((((countable_range _).union (countable_range _)).union (countable_range _)).union
    (countable_singleton _))

instance : Countable Dom := carrier_countable.to_subtype

lemma continuous_proj : Continuous proj :=
  (continuous_subtypeVal.snd).subtype_mk _

lemma surjective_proj : Surjective proj := rangeFactorization_surjective

lemma separable_fibers (y : Cod) : SeparableSpace (proj ⁻¹' {y} : Set Dom) := inferInstance

/-- Every value of the map is `0` or some `h(k, j)`. -/
lemma cod_cases (c : Cod) : (c : ℝ) = 0 ∨ ∃ k j, (c : ℝ) = ht k j := by
  obtain ⟨p, hp⟩ := c.property
  rcases mem_carrier p.property with ⟨k, j, h⟩ | ⟨k, j, h⟩ | ⟨k, h⟩ | h
  · exact Or.inr ⟨k, j, by rw [← hp]; simp only [h]; rfl⟩
  · exact Or.inr ⟨k, j, by rw [← hp]; simp only [h]; rfl⟩
  · exact Or.inl (by rw [← hp]; simp only [h]; rfl)
  · exact Or.inl (by rw [← hp]; simp only [h]; rfl)

/-- A sequence of naturals converging in `ℝ` to a natural is eventually equal to it. -/
lemma eventually_eq_of_tendsto_nat {m : ℕ → ℕ} {N : ℕ}
    (h : Tendsto (fun n => (m n : ℝ)) atTop (𝓝 (N : ℝ))) : ∀ᶠ n in atTop, m n = N := by
  have := (Metric.tendsto_nhds.1 h) (1 / 2) (by norm_num)
  filter_upwards [this] with n hn
  rw [Real.dist_eq] at hn
  have h1 : ((m n : ℤ) : ℝ) - (N : ℤ) < 1 := by push_cast; linarith [abs_lt.1 hn]
  have h2 : -1 < ((m n : ℤ) : ℝ) - (N : ℤ) := by push_cast; linarith [abs_lt.1 hn]
  have h1' : (m n : ℤ) - N < 1 := by exact_mod_cast h1
  have h2' : -1 < (m n : ℤ) - N := by exact_mod_cast h2
  omega

lemma isSequentiallyQuotientMap_proj : IsSequentiallyQuotientMap proj := by
  refine ⟨continuous_proj, surjective_proj, fun y y₀ hy => ?_⟩
  have hv : Tendsto (fun n => (y n : ℝ)) atTop (𝓝 (y₀ : ℝ)) :=
    (continuous_subtypeVal.tendsto _).comp hy
  by_cases hfr : ∃ᶠ n in atTop, y n = y₀
  · obtain ⟨φ, hφ, hφy⟩ := extraction_of_frequently_atTop hfr
    obtain ⟨x₀, hx₀⟩ := surjective_proj y₀
    exact ⟨φ, fun _ => x₀, x₀, hφ, tendsto_const_nhds, hx₀, fun n => by rw [hφy n, hx₀]⟩
  rw [not_frequently] at hfr
  -- decode every value `≠ 0` as some `h(k, j)`
  have hdec : ∀ n, ∃ k j : ℕ, (y n : ℝ) ≠ 0 → (y n : ℝ) = ht k j := by
    intro n
    rcases cod_cases (y n) with h | ⟨k, j, h⟩
    · exact ⟨0, 0, fun h' => absurd h h'⟩
    · exact ⟨k, j, fun _ => h⟩
  choose kk jj hkj using hdec
  -- the limit is `0`
  have hy₀ : (y₀ : ℝ) = 0 := by
    by_contra hne
    obtain ⟨K, J, hKJ⟩ := (cod_cases y₀).resolve_left hne
    have hne' : ∀ᶠ n in atTop, (y n : ℝ) ≠ 0 := hv.eventually_ne hne
    have hinv : Tendsto (fun n => ((y n : ℝ))⁻¹ - 1) atTop (𝓝 ((y₀ : ℝ)⁻¹ - 1)) :=
      (hv.inv₀ hne).sub_const 1
    have hlim : (y₀ : ℝ)⁻¹ - 1 = (Nat.pair K J : ℝ) := by rw [hKJ, ht]; simp
    rw [hlim] at hinv
    have hinv' : Tendsto (fun n => (Nat.pair (kk n) (jj n) : ℝ)) atTop
        (𝓝 (Nat.pair K J : ℝ)) := by
      refine hinv.congr' ?_
      filter_upwards [hne'] with n hn
      rw [hkj n hn, ht]; simp
    have hev := eventually_eq_of_tendsto_nat hinv'
    obtain ⟨n, hn1, hn2, hn3⟩ := (hev.and (hne'.and hfr)).exists
    apply hn3
    apply Subtype.ext
    rw [hkj n hn2, hKJ, ht, ht, hn1]
  have hne : ∀ᶠ n in atTop, (y n : ℝ) ≠ 0 := by
    filter_upwards [hfr] with n hn h0
    exact hn (Subtype.ext (h0.trans hy₀.symm))
  have hv0 : Tendsto (fun n => (y n : ℝ)) atTop (𝓝 0) := hy₀ ▸ hv
  by_cases hk : ∃ K, ∃ᶠ n in atTop, kk n = K
  · obtain ⟨K, hK⟩ := hk
    obtain ⟨φ, hφ, hφP⟩ := extraction_of_frequently_atTop (hK.and_eventually hne)
    refine ⟨φ, fun i => ⟨ptA K (jj (φ i)), ptA_mem _ _⟩, ⟨ptC K, ptC_mem K⟩, hφ, ?_, ?_, ?_⟩
    · rw [tendsto_subtype_rng]
      simp only [ptA, ptC]
      refine (tendsto_const_nhds).prodMk_nhds ?_
      refine (hv0.comp hφ.tendsto_atTop).congr fun i => ?_
      simp only [comp_apply]
      rw [hkj _ (hφP i).2, (hφP i).1]
    · exact Subtype.ext (hy₀.symm)
    · intro i
      apply Subtype.ext
      change ht K (jj (φ i)) = (y (φ i) : ℝ)
      rw [hkj _ (hφP i).2, (hφP i).1]
  · push Not at hk
    have hkt : Tendsto kk atTop atTop := by
      refine tendsto_atTop.2 fun K => ?_
      have : ∀ᶠ n in atTop, ∀ i ∈ Finset.range K, kk n ≠ i :=
        (eventually_all_finset _).2 fun i _ => hk i
      filter_upwards [this] with n hn
      by_contra hlt
      exact hn (kk n) (Finset.mem_range.2 (by omega)) rfl
    obtain ⟨N, hN⟩ := eventually_atTop.1 hne
    refine ⟨fun i => i + N, fun i => ⟨ptB (kk (i + N)) (jj (i + N)), ptB_mem _ _⟩,
      ⟨ptD, ptD_mem⟩, fun a b h => by simpa using h, ?_, ?_, ?_⟩
    · have hshift : Tendsto (fun i => i + N) atTop atTop := tendsto_add_atTop_nat N
      rw [tendsto_subtype_rng]
      simp only [ptB, ptD]
      refine Tendsto.prodMk_nhds ?_ ?_
      · have h1 : Tendsto (fun i => 1 / ((kk (i + N) : ℝ) + 1)) atTop (𝓝 0) :=
          (tendsto_one_div_add_atTop_nhds_zero_nat).comp (hkt.comp hshift)
        simpa using (tendsto_const_nhds (x := (-1 : ℝ))).sub h1
      · refine (hv0.comp hshift).congr fun i => ?_
        simp only [comp_apply]
        rw [hkj _ (hN _ (Nat.le_add_left N i))]
    · exact Subtype.ext (hy₀.symm)
    · intro i
      apply Subtype.ext
      change ht (kk (i + N)) (jj (i + N)) = (y (i + N) : ℝ)
      rw [hkj _ (hN _ (Nat.le_add_left N i))]

/-- The sequence `1 / (n + 1)` in the range, as images of the points `a(unpair n)`. -/
noncomputable def seqY (n : ℕ) : Cod := proj ⟨ptA n.unpair.1 n.unpair.2, ptA_mem _ _⟩

lemma seqY_val (n : ℕ) : (seqY n : ℝ) = 1 / ((n : ℝ) + 1) := by
  change ht n.unpair.1 n.unpair.2 = _
  rw [ht, Nat.pair_unpair]

lemma not_isPseudoSequenceCoveringMap_proj : ¬ IsPseudoSequenceCoveringMap proj := by
  rintro ⟨-, -, hpsc⟩
  have hconv : Tendsto seqY atTop (𝓝 (proj ⟨ptD, ptD_mem⟩)) := by
    rw [tendsto_subtype_rng]
    change Tendsto (fun n => (seqY n : ℝ)) atTop (𝓝 0)
    simp only [seqY_val]
    exact tendsto_one_div_add_atTop_nhds_zero_nat
  obtain ⟨K, hK, hKim⟩ := hpsc seqY _ hconv
  set K' : Set (ℝ × ℝ) := (↑) '' K with hK'def
  have hK'c : IsClosed K' := (hK.image continuous_subtypeVal).isClosed
  have hK'sub : K' ⊆ carrier := by
    rintro _ ⟨p, -, rfl⟩
    exact p.property
  -- every fiber `{a(k, j), b(k, j)}` meets `K'`
  have hfib : ∀ k j, ptA k j ∈ K' ∨ ptB k j ∈ K' := by
    intro k j
    have hmem : seqY (Nat.pair k j) ∈ proj '' K := by
      rw [hKim]
      exact Or.inl ⟨_, rfl⟩
    obtain ⟨p, hpK, hp⟩ := hmem
    have h2 : (p : ℝ × ℝ).2 = ht k j := by
      have := congrArg Subtype.val hp
      change (p : ℝ × ℝ).2 = (seqY (Nat.pair k j) : ℝ) at this
      rw [this, seqY_val, ht]
    rcases eq_of_snd_eq_ht p.property h2 with h | h
    · exact Or.inl ⟨p, hpK, h⟩
    · exact Or.inr ⟨p, hpK, h⟩
  -- for every `k`, some `a(k, j)` lies in `K'`
  have hA : ∀ k, ∃ j, ptA k j ∈ K' := by
    intro k
    by_contra hno
    push Not at hno
    have hB : ∀ j, ptB k j ∈ K' := fun j => (hfib k j).resolve_left (hno j)
    have hlim : Tendsto (fun j => ptB k j) atTop (𝓝 (-1 - 1 / ((k : ℝ) + 1), 0)) := by
      refine tendsto_const_nhds.prodMk_nhds ?_
      refine squeeze_zero (fun j => (ht_pos k j).le) (fun j => ht_le_right k j)
        tendsto_one_div_add_atTop_nhds_zero_nat
    have hmem := hK'sub (hK'c.mem_of_tendsto hlim (Eventually.of_forall hB))
    rcases fst_of_snd_eq_zero hmem rfl with ⟨m, hm⟩ | hm
    · have h1 : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      have h2 : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
      simp only at hm
      linarith
    · have h2 : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
      simp only at hm
      linarith
  choose jk hjk using hA
  have hlim : Tendsto (fun k => ptA k (jk k)) atTop (𝓝 (0, 0)) := by
    refine Tendsto.prodMk_nhds tendsto_one_div_add_atTop_nhds_zero_nat ?_
    exact squeeze_zero (fun k => (ht_pos k _).le) (fun k => ht_le_left k _)
      tendsto_one_div_add_atTop_nhds_zero_nat
  have hmem := hK'sub (hK'c.mem_of_tendsto hlim (Eventually.of_forall hjk))
  rcases fst_of_snd_eq_zero hmem rfl with ⟨m, hm⟩ | hm
  · have h1 : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
    simp only at hm
    linarith
  · simp only at hm
    linarith

/-- **TBE-OP-4136** fails: the second-coordinate map on the countable planar set `carrier` is a
sequentially quotient `s`-map from a metric space onto a convergent sequence that is not
pseudo-sequence-covering. -/
theorem disproved : ¬ LinZhangSeqQuotientSMapOnMetricIsPseudoSeqCovering := fun h =>
  not_isPseudoSequenceCoveringMap_proj
    (h Dom Cod proj isSequentiallyQuotientMap_proj separable_fibers)

end TopologyByExample.OpenProblems.Solutions.TbeOp4136
