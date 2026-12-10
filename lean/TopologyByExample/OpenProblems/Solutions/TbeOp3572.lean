/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3572.StepGroup
public import TopologyByExample.OpenProblems.Solutions.TbeOp3572.Words

/-!
# The free topological group of a `σ`-discrete Tychonoff space is `σ`-discrete

We prove that if `X` is a Tychonoff space which is a countable union of discrete subspaces, then
its Markov free topological group `F(X)` is also a countable union of discrete subspaces.

Source question: A. V. Arhangel'skii and M. Tkachenko, *Topological Groups and Related
Structures* (2008), Open Problem 7.6.16 (the book was not read; the statement used is the one
recorded in our catalogue). The question is reported to have been answered positively by
P. Li, L.-H. Xie and C. Xue, Topology Appl. 230 (2017) 154–160 (not read). Here `σ`-discrete
means a countable union of discrete subspaces, not necessarily closed, as in the catalogue
wording; whether this is the book's notion was not checked.

The argument: write `X = ⋃ₙ Dₙ` with each `Dₙ` discrete and give each point `x` a colour `c x`
with `x ∈ D (c x)`. Every element of `F(X)` is the image of a reduced word, and we sort reduced
words by their pattern of signs and colours; there are countably many patterns. To see that the
elements coming from words with one pattern form a discrete set, fix a reduced word `L` and let
`A` be its set of letters. Choose pairwise disjoint open sets `O a ∋ a` (`a ∈ A`) with
`O a ∩ D (c a) = {a}`, and bump functions `u a` equal to `1` at `a` and vanishing off `O a`. In
the metric group of right-continuous step functions `ℝ → F(A)` supported in `[0, 1)`, the map
`x ↦ ∏_{a ∈ A} pulse (a, u a x)` is continuous, so it extends to a continuous homomorphism `Φ`
on `F(X)`. If a word `L'` with the same pattern gives an element whose image under `Φ` lies
within distance `1` of that of `L`, the two images agree at some time `t ∈ [0, 1)`; evaluating
there and comparing reduced words forces every letter of `L'` to lie in the corresponding set
`O a`, and in `D (c a)`, so `L' = L`. The argument was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean.
Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set FreeGroup TopologyByExample.OpenProblems.Solutions.TbeOp3572.StepGroup
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3572

variable {X : Type}

/-- The product of the pulses `pulse (of a) (u a x)` over the letters `a` of a list `l`. -/
def pulseMap (l : List X) (u : X → X → ℝ) (x : X) : Step (FreeGroup X) :=
  (l.map fun a => pulse (FreeGroup X) (of a) (u a x)).prod

/-- The product of pulses is continuous in the point when the bump functions are. -/
theorem continuous_pulseMap [TopologicalSpace X] (l : List X) (u : X → X → ℝ)
    (hu : ∀ a, Continuous (u a)) : Continuous (pulseMap l u) :=
  continuous_list_prod _ fun a _ => (continuous_pulse (of a)).comp (hu a)

/-- The value of the product of pulses at time `t`. -/
theorem evalHom_pulseMap (l : List X) (u : X → X → ℝ) (x : X) (t : ℝ) :
    evalHom _ t (pulseMap l u x) =
      (l.map fun a => if 0 ≤ t ∧ t < max 0 (min (u a x) 1) then of a else 1).prod := by
  rw [pulseMap, map_list_prod, List.map_map]
  rfl

/-- The word of nontrivial factors of a word of letters is that word. -/
theorem factorWord_map_some (W : List (X × Bool)) :
    factorWord (W.map fun p => (some p.1, p.2)) = W := by
  induction W with
  | nil => rfl
  | cons p W ih =>
    simp only [factorWord, List.map_cons, List.filterMap_cons, Option.map_some] at ih ⊢
    rw [ih]

/-- The signed version of a factor with positive sign is the factor with that sign. -/
theorem cond_factor (o : Option X) (b : Bool) :
    cond b (factor (o, true)) (factor (o, true))⁻¹ = factor (o, b) := by
  rcases o with _ | a
  · cases b <;> simp [factor_none]
  · cases b <;> simp [factor_some]

section Pulses

variable (A : Finset X) (O : X → Set X) (u : X → X → ℝ)
  (hdisj : (A : Set X).PairwiseDisjoint O)
  (hpos : ∀ a x, 0 < u a x → x ∈ O a)
include hdisj hpos

omit hdisj in
/-- A pulse factor that is nontrivial at some time lies in the corresponding open set. -/
theorem mem_of_ite_ne_one {a x : X} {t : ℝ}
    (h : (if 0 ≤ t ∧ t < max 0 (min (u a x) 1) then of a else 1) ≠ (1 : FreeGroup X)) :
    x ∈ O a := by
  refine hpos a x ?_
  by_contra hle
  rw [not_lt] at hle
  rw [max_eq_left (min_le_of_left_le hle)] at h
  split_ifs at h with h'
  · linarith [h'.1, h'.2]
  · exact h rfl

/-- At each time, the product of pulses is trivial or a single letter `a` with `x ∈ O a`. -/
theorem exists_evalHom_pulseMap (x : X) (t : ℝ) :
    ∃ o : Option X, evalHom _ t (pulseMap A.toList u x) = factor (o, true) ∧
      ∀ a, o = some a → x ∈ O a := by
  classical
  rw [evalHom_pulseMap]
  have huniq : ∀ a ∈ A.toList, ∀ b ∈ A.toList,
      (if 0 ≤ t ∧ t < max 0 (min (u a x) 1) then of a else (1 : FreeGroup X)) ≠ 1 →
      (if 0 ≤ t ∧ t < max 0 (min (u b x) 1) then of b else (1 : FreeGroup X)) ≠ 1 → a = b := by
    intro a ha b hb hga hgb
    by_contra hab
    exact Set.disjoint_left.1 (hdisj (Finset.mem_coe.2 (Finset.mem_toList.1 ha))
      (Finset.mem_coe.2 (Finset.mem_toList.1 hb)) hab) (mem_of_ite_ne_one O u hpos hga)
      (mem_of_ite_ne_one O u hpos hgb)
  rcases list_prod_map_eq_of_unique
      (fun a => if 0 ≤ t ∧ t < max 0 (min (u a x) 1) then of a else (1 : FreeGroup X))
      A.toList A.nodup_toList huniq with h | ⟨a, -, hga, h⟩
  · exact ⟨none, by rw [h, factor_none], by simp⟩
  · refine ⟨some a, ?_, ?_⟩
    · rw [h, factor_some, Bool.cond_true]
      split_ifs at hga ⊢
      · rfl
      · exact absurd rfl hga
    · rintro b ⟨⟩
      exact mem_of_ite_ne_one O u hpos hga

/-- At a time in `[0, 1)`, the product of pulses at a letter `a ∈ A` is `of a`. -/
theorem evalHom_pulseMap_self (haO : ∀ a ∈ A, a ∈ O a) (hua : ∀ a ∈ A, u a a = 1) {a : X}
    (ha : a ∈ A) {t : ℝ} (ht : t ∈ Ico (0 : ℝ) 1) :
    evalHom _ t (pulseMap A.toList u a) = of a := by
  classical
  rw [evalHom_pulseMap, list_prod_map_eq_of_forall_ne _ a _ A.nodup_toList
    (Finset.mem_toList.2 ha) fun b hb hba => ?_]
  · simp [hua a ha, ht.1, ht.2]
  · by_contra hgb
    exact Set.disjoint_left.1 (hdisj (Finset.mem_coe.2 ha)
      (Finset.mem_coe.2 (Finset.mem_toList.1 hb)) (Ne.symm hba)) (haO a ha)
      (mem_of_ite_ne_one O u hpos hgb)

end Pulses

/-- **Arhangel'skii–Tkachenko, Open Problem 7.6.16.** The Markov free topological group of a
`σ`-discrete Tychonoff space is `σ`-discrete. -/
theorem proved : SigmaDiscreteSpaceFreeGroupSigmaDiscrete := by
  intro X G _ _ _ ι hX hσ hF
  classical
  obtain ⟨D, hDcov, hD⟩ := hσ
  have hc : ∀ x, ∃ n, x ∈ D n := fun x => mem_iUnion.1 (hDcov ▸ mem_univ x)
  choose c hc using hc
  have hsurj := lift_surjective hF
  obtain ⟨-, -, -, hU⟩ := hF
  let E : List (Bool × ℕ) → Set G := fun s =>
    {g | ∃ L : List (X × Bool), reduce L = L ∧ L.map (fun p => (p.2, c p.1)) = s ∧
      lift ι (mk L) = g}
  refine isSigmaDiscreteSpace_of_cover E (fun g => ?_) (fun s => ?_)
  · obtain ⟨z, rfl⟩ := hsurj g
    exact ⟨_, z.toWord, reduce_toWord z, rfl, by rw [mk_toWord]⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
  rintro g ⟨L, hLred, rfl, rfl⟩
  set A : Finset X := (L.map Prod.fst).toFinset
  obtain ⟨O, u, -, hdisj, haO, hOD, hu, -, hua, hpos⟩ := exists_isolating D hD c hc A
  set f := pulseMap A.toList u
  obtain ⟨Φ, ⟨hΦc, hΦ⟩, -⟩ :=
    hU (Step (FreeGroup X)) inferInstance inferInstance f (continuous_pulseMap _ _ hu)
  -- Evaluating `Φ` at time `t` on the image of a word.
  have heval : ∀ (t : ℝ) (w : List (X × Bool)), evalHom _ t (Φ (lift ι (mk w))) =
      (w.map fun p => cond p.2 (evalHom _ t (f p.1)) (evalHom _ t (f p.1))⁻¹).prod := by
    intro t w
    have hcomp : (evalHom _ t).comp (Φ.comp (lift ι)) = lift fun x => evalHom _ t (f x) :=
      FreeGroup.ext_hom _ _ fun x => by simp [hΦ]
    rw [← lift_mk (f := fun x => evalHom _ t (f x)), ← hcomp]
    rfl
  -- The value at `L` itself.
  have hL : ∀ t ∈ Ico (0 : ℝ) 1, evalHom _ t (Φ (lift ι (mk L))) = mk L := by
    intro t ht
    rw [heval]
    have : (L.map fun p => cond p.2 (evalHom _ t (f p.1)) (evalHom _ t (f p.1))⁻¹) =
        (L.map fun p => (some p.1, p.2)).map factor := by
      rw [List.map_map]
      refine List.map_congr_left fun p hp => ?_
      have hpA : p.1 ∈ A := List.mem_toFinset.2 (List.mem_map_of_mem hp)
      simp only [Function.comp_apply, factor_some]
      rw [evalHom_pulseMap_self A O u hdisj hpos haO hua hpA ht]
    rw [this, prod_map_factor, factorWord_map_some]
  refine ⟨Φ ⁻¹' Metric.ball (Φ (lift ι (mk L))) 1, Metric.isOpen_ball.preimage hΦc, ?_⟩
  ext g'
  constructor
  · rintro ⟨hball, L', hL'red, hpat, rfl⟩
    obtain ⟨t, ht, heq⟩ := exists_eq_of_dist_lt_one (Metric.mem_ball.1 hball)
    have heq' : evalHom _ t (Φ (lift ι (mk L'))) = evalHom _ t (Φ (lift ι (mk L))) := heq
    choose o ho hoO using fun x => exists_evalHom_pulseMap A O u hdisj hpos x t
    rw [hL t ht, heval] at heq'
    have hprod : (L'.map fun p => cond p.2 (evalHom _ t (f p.1)) (evalHom _ t (f p.1))⁻¹) =
        (L'.map fun p => (o p.1, p.2)).map factor := by
      rw [List.map_map]
      refine List.map_congr_left fun p _ => ?_
      rw [Function.comp_apply, show evalHom _ t (f p.1) = factor (o p.1, true) from ho p.1,
        cond_factor]
    rw [hprod, prod_map_factor] at heq'
    have hlen : L'.length = L.length := by
      simpa using congrArg List.length hpat
    have hword := eq_map_of_mk_factorWord hLred heq' (by simpa using hlen)
    have hLL : L' = L := by
      refine List.ext_getElem hlen fun i h1 h2 => ?_
      have e1 := congrArg (fun l => l[i]?) hword
      have e2 := congrArg (fun l => l[i]?) hpat
      simp only [List.getElem?_map, List.getElem?_eq_getElem h1, List.getElem?_eq_getElem h2,
        Option.map_some, Option.some.injEq, Prod.mk.injEq] at e1 e2
      have hxA : L[i].1 ∈ A := List.mem_toFinset.2 (List.mem_map_of_mem (List.getElem_mem h2))
      have hx' : L'[i].1 ∈ O L[i].1 ∩ D (c L[i].1) :=
        ⟨hoO _ _ e1.1, e2.2 ▸ hc _⟩
      exact Prod.ext (hOD _ hxA hx') e1.2
    subst hLL
    rfl
  · rintro rfl
    exact ⟨Metric.mem_ball_self one_pos, L, hLred, rfl, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3572
