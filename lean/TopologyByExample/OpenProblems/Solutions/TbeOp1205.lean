/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1205.Continuum

/-!
# A chainable continuum whose diagonal has no small connected neighbourhoods

We disprove `Opit2Ch18To37.BellamyChainableDiagonalBaseConnectedOpen`, the statement that for
every chainable metric continuum `X` the diagonal of `X × X` has a neighbourhood base of
connected open sets (`disproved`). The same example also refutes the variant in which the
connected neighbourhoods need not be open (`disproved_nhdsSet`), so the question fails under
either reading. The wording of the question is taken from the catalogue entry; the printed
conjecture in the source chapter was not consulted.

The witness is the double `sin (1/x)` continuum `X = doubleSine` of
`TopologyByExample.OpenProblems.Solutions.TbeOp1205.Continuum`, shown there to be chainable.
Let `U = {(a, b) | |height a - height b| < 1/2}`, an open neighbourhood of the diagonal.
Suppose `V ⊆ U` is a connected neighbourhood of the diagonal, open or not. For `n ≥ 1` let
`P_n` be the set of pairs in `V` whose first point lies on the left branch over
`x ∈ [-1/n, -1/(n+1)]` and whose second point lies on the right branch over
`x ∈ [1/(n+1), 1/n]`. At the endpoints of these intervals the two branches have heights `-1`
and `1`, while the partner point has height of the opposite sign, so such pairs are not in `U`;
hence `P_n` is also the intersection of `V` with an open box, and is clopen in `V`. It misses
the diagonal point at the origin, and it is nonempty for large `n`, because the pairs
`((-s_n, 0), (s_n, 0))` with `s_n = 1 / (n + 1/2)` converge to that point, which lies in the
interior of `V`. So `V` is not connected.

The example and argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. Illanes, *Small connected
neighborhoods containing the diagonal of a product*, Topology Appl. 230 (2017), 506–516,
refutes Bellamy's Conjecture 8 and characterizes which chainable continua have arbitrarily small
connected neighbourhoods of the diagonal (Corollary 3.2). The argument uses the double sine curve
described above. It has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1205

/-- Pairs of points of `doubleSine` whose heights differ by less than `1 / 2`. -/
def nearDiag : Set (doubleSine × doubleSine) := {q | |q.1.val.2 - q.2.val.2| < 1 / 2}

theorem isOpen_nearDiag : IsOpen nearDiag :=
  isOpen_lt (by fun_prop) continuous_const

theorem diag_subset_nearDiag :
    {p : doubleSine × doubleSine | p.1 = p.2} ⊆ nearDiag := by
  rintro ⟨a, b⟩ (rfl : a = b)
  simp [nearDiag]

/-- Pairs whose first point lies over `[-1/n, -1/(n+1)]` and second over `[1/(n+1), 1/n]`. -/
def box (n : ℕ) : Set (doubleSine × doubleSine) :=
  {q | -q.1.val.1 ∈ Icc (1 / ((n : ℝ) + 1)) (1 / n) ∧ q.2.val.1 ∈ Icc (1 / ((n : ℝ) + 1)) (1 / n)}

/-- The interior version of `box`. -/
def openBox (n : ℕ) : Set (doubleSine × doubleSine) :=
  {q | -q.1.val.1 ∈ Ioo (1 / ((n : ℝ) + 1)) (1 / n) ∧ q.2.val.1 ∈ Ioo (1 / ((n : ℝ) + 1)) (1 / n)}

theorem isOpen_openBox (n : ℕ) : IsOpen (openBox n) :=
  (isOpen_Ioo.preimage (by fun_prop)).inter (isOpen_Ioo.preimage (by fun_prop))

theorem isClosed_box (n : ℕ) : IsClosed (box n) :=
  (isClosed_Icc.preimage (by fun_prop)).inter (isClosed_Icc.preimage (by fun_prop))

theorem openBox_subset_box (n : ℕ) : openBox n ⊆ box n :=
  fun _ h => ⟨Ioo_subset_Icc_self h.1, Ioo_subset_Icc_self h.2⟩

/-- Near the diagonal, the closed box agrees with the open box. -/
theorem nearDiag_inter_box_subset (n : ℕ) : nearDiag ∩ box n ⊆ openBox n := by
  rintro ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ ⟨hU, ⟨ha1, ha2⟩, ⟨hb1, hb2⟩⟩
  simp only [nearDiag, mem_ofPred_eq] at hU ha1 ha2 hb1 hb2
  have hn : 0 < 1 / ((n : ℝ) + 1) := by positivity
  have hya : a.2 = -u (-a.1) := ha.2.2.2 (by linarith)
  have hyb : b.2 = u b.1 := hb.2.2.1 (by linarith)
  rw [hya, hyb, abs_lt] at hU
  have hsum : u (-a.1) + u b.1 < 1 / 2 := by linarith
  have k1 : u (1 / ((n : ℝ) + 1)) = 1 := by
    have := u_one_div_nat (n + 1); push_cast at this; exact this
  have k2 : u (1 / (n : ℝ)) = 1 := u_one_div_nat n
  have ua := u_nonneg (-a.1)
  have ub := u_nonneg b.1
  refine ⟨⟨lt_of_le_of_ne ha1 ?_, lt_of_le_of_ne ha2 ?_⟩, lt_of_le_of_ne hb1 ?_,
    lt_of_le_of_ne hb2 ?_⟩ <;> intro heq
  · rw [← heq, k1] at hsum; linarith
  · rw [heq, k2] at hsum; linarith
  · rw [← heq, k1] at hsum; linarith
  · rw [heq, k2] at hsum; linarith

/-- No connected neighbourhood `V` of the diagonal (open or not) satisfies `V ⊆ nearDiag`. -/
theorem not_exists_connected_nhdsSet :
    ¬ ∃ V : Set (doubleSine × doubleSine), IsConnected V ∧
      V ∈ 𝓝ˢ {p : doubleSine × doubleSine | p.1 = p.2} ∧ V ⊆ nearDiag := by
  rintro ⟨V, hVc, hVn, hVU⟩
  set o : doubleSine := ⟨(0, 0), zero_mem_doubleSine⟩
  have hVo : V ∈ 𝓝 (o, o) := mem_nhdsSet_iff_forall.1 hVn _ rfl
  have hoV : (o, o) ∈ V := mem_of_mem_nhds hVo
  let s : ℕ → ℝ := fun n => 1 / ((n : ℝ) + 1 + 1 / 2)
  have hs0 : ∀ n, 0 < s n := fun n => by positivity
  have hs1 : ∀ n, s n ≤ 1 := fun n => by
    rw [div_le_one (by positivity)]; linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]
  have hsu : ∀ n, u (s n) = 0 := fun n => by
    have := u_one_div_half (n + 1); push_cast at this; exact this
  have hmemL : ∀ n, (-s n, (0 : ℝ)) ∈ doubleSine := fun n =>
    ⟨⟨by linarith [hs1 n], by linarith [hs0 n]⟩, ⟨by norm_num, by norm_num⟩,
      fun h => absurd h (by simp only; linarith [hs0 n]), fun _ => by simp [hsu n]⟩
  have hmemR : ∀ n, (s n, (0 : ℝ)) ∈ doubleSine := fun n =>
    ⟨⟨by linarith [hs0 n], hs1 n⟩, ⟨by norm_num, by norm_num⟩, fun _ => by simp [hsu n],
      fun h => absurd h (by simp only; linarith [hs0 n])⟩
  have hs : Tendsto s atTop (𝓝 0) := by
    simp only [s, one_div]
    exact tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_right atTop (2⁻¹ : ℝ)
      (tendsto_atTop_add_const_right atTop (1 : ℝ) tendsto_natCast_atTop_atTop))
  have hT : Tendsto (fun n => ((⟨_, hmemL n⟩ : doubleSine), (⟨_, hmemR n⟩ : doubleSine)))
      atTop (𝓝 (o, o)) := by
    refine Tendsto.prodMk_nhds (tendsto_subtype_rng.2 ?_) (tendsto_subtype_rng.2 ?_)
    · simpa using hs.neg.prodMk_nhds tendsto_const_nhds
    · exact hs.prodMk_nhds tendsto_const_nhds
  obtain ⟨n, hn⟩ := (hT.eventually hVo).exists
  have hsn : s n ∈ Ioo (1 / (((n + 1 : ℕ) : ℝ) + 1)) (1 / ((n + 1 : ℕ) : ℝ)) := by
    push_cast
    constructor <;> apply one_div_lt_one_div_of_lt (by positivity) <;> linarith
  have hpre := hVc.2 (openBox (n + 1)) (box (n + 1))ᶜ (isOpen_openBox _)
    (isClosed_box _).isOpen_compl
    (fun q hq => by
      by_cases hb : q ∈ box (n + 1)
      · exact Or.inl (nearDiag_inter_box_subset _ ⟨hVU hq, hb⟩)
      · exact Or.inr hb)
    ⟨_, hn, by simpa using hsn, hsn⟩
    ⟨(o, o), hoV, fun h => by
      have h1 := h.2.1
      simp only [o] at h1
      have : (0 : ℝ) < 1 / (((n + 1 : ℕ) : ℝ) + 1) := by positivity
      linarith⟩
  obtain ⟨q, -, hq1, hq2⟩ := hpre
  exact hq2 (openBox_subset_box _ hq1)

/-- No open connected set `V` with `Δ ⊆ V ⊆ nearDiag` exists. -/
theorem not_exists_connected_nbhd :
    ¬ ∃ V : Set (doubleSine × doubleSine), IsOpen V ∧ IsConnected V ∧
      {p : doubleSine × doubleSine | p.1 = p.2} ⊆ V ∧ V ⊆ nearDiag := by
  rintro ⟨V, hVo, hVc, hΔ, hVU⟩
  exact not_exists_connected_nhdsSet ⟨V, hVc, hVo.mem_nhdsSet.2 hΔ, hVU⟩

/-- Bellamy's question has a negative answer as stated: the double `sin (1/x)` continuum is a
chainable metric continuum whose diagonal has no neighbourhood base of connected open sets. -/
theorem disproved : ¬ Opit2Ch18To37.BellamyChainableDiagonalBaseConnectedOpen := fun h =>
  not_exists_connected_nbhd
    (h doubleSine isChainableContinuum nearDiag isOpen_nearDiag diag_subset_nearDiag)

/-- The variant of Bellamy's question with connected neighbourhoods that need not be open also
has a negative answer: the same continuum is a counterexample. -/
theorem disproved_nhdsSet :
    ¬ ∀ (X : Type) [MetricSpace X], IsChainableContinuum X →
      ∀ U : Set (X × X), IsOpen U → {p : X × X | p.1 = p.2} ⊆ U →
        ∃ V : Set (X × X), IsConnected V ∧ V ∈ 𝓝ˢ {p : X × X | p.1 = p.2} ∧ V ⊆ U :=
  fun h => not_exists_connected_nhdsSet
    (h doubleSine isChainableContinuum nearDiag isOpen_nearDiag diag_subset_nearDiag)

end TopologyByExample.OpenProblems.Solutions.TbeOp1205
