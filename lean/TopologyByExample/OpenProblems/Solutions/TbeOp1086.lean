/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# TBE-OP-1086: no Fréchet–Urysohn `C_p(X)` is discretely `g`-selective

We disprove `QagtPartQ3.TkachukFrechetCpDiscretelyGSelective`: there is no nonempty Tychonoff
space `X` such that `C_p(X)` is Fréchet–Urysohn and the point-picking player has a winning
strategy in the discrete selection game `CD(C_p(X))` (in each round the other player names a
nonempty open set and the picker chooses a point of it; the picker wins if the chosen points form
a closed discrete set). The question is V. V. Tkachuk's, recorded in his survey *`C_p`-theory in
2022*, Questions and Answers in General Topology 41 (2023), Problem 47.

*Sources.* The QAGT survey was read after this file was first written: its Problem 47 and its
definition of the game `CD(X)` agree with the formalized reading. That reading (the picker, with
perfect information, wins
`CD(C_p(X))`; the other player may name any nonempty open set; the picked set must be closed and
discrete) agrees with the description of the game `CD(X)` by S. Clontz and J. Holshouser,
*Limited information strategies and discrete selectivity*, Topology Appl. (2019) (read in the
preprint arXiv:1806.06001), and with a quotation of Tkachuk's question in the abstract of a
conference talk by L. Chiozini (seen only as a search-engine excerpt). Chiozini's paper
*On the connection between games on a space and on its `C_p`-space*, Acta Math. Hungar. 177
(2025) 326–338, addresses the question; it was not read.

The negative answer can also be obtained by combining published results, although no source
that was read states it: if `C_p(X)` is Fréchet–Urysohn then `X` is a `γ`-space, and `γ`-spaces
satisfy the selection principle `S₁(Ω, Γ)`, hence `S₁(Ω, Ω)` (J. Gerlits and Zs. Nagy, Topology
Appl. 14 (1982); not read), while by Clontz–Holshouser (preprint, Theorem 23, read) the picker
has a winning strategy in `CD(C_p(X))` exactly when `X` fails `S₁(Ω, Ω)`. The proof below does
not follow that route: it is a direct argument by the agents, using only the Fréchet–Urysohn
property of `C_p(X)` at the zero function. It has not been checked by a human and is not claimed
as new.

*Proof sketch.* Let `σ` be a strategy for the picker. The other player always plays a punctured
open neighbourhood `V \ {0}` of the zero function, so the picks are never `0`.
1. For every finite history the responses to all such moves have `0` in their closure, so the
   Fréchet–Urysohn property gives countably many moves whose responses tend to `0`.
2. This gives a countably branching tree of plays, indexed by lists of naturals. A diagonal
   lemma (`exists_diag`, again from the Fréchet–Urysohn property, applied to the functions
   `∑_{i ≤ j} |h i k| + 1 / (j + 1)`) chooses one child at every node so that the chosen
   responses tend to `0` along the cofinite filter of nodes.
3. Following these choices from the root gives a play whose picks tend to `0` and are never `0`,
   so their set is not closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1086

open TopologyByExample.OpenProblems

variable {X : Type} [TopologicalSpace X]

/-- The zero function as a point of `C_p(X)`. -/
def zeroCp : CpSpace X := ⟨fun _ => 0, continuous_const⟩

/-- The constant function with value `c`, as a point of `C_p(X)`. -/
def constCp (c : ℝ) : CpSpace X := ⟨fun _ => c, continuous_const⟩

/-- Convergence in `C_p(X)` is pointwise convergence. -/
theorem tendsto_cp_iff {α : Type*} {l : Filter α} {u : α → CpSpace X} {f : CpSpace X} :
    Tendsto u l (𝓝 f) ↔ ∀ x, Tendsto (fun a => (u a).val x) l (𝓝 (f.val x)) := by
  have hi : IsInducing (Subtype.val : {g : X → ℝ // Continuous g} → X → ℝ) :=
    IsEmbedding.subtypeVal.isInducing
  exact (hi.tendsto_nhds_iff (f := u) (y := f)).trans tendsto_pi_nhds

instance instT2SpaceCpSpace : T2Space (CpSpace X) :=
  inferInstanceAs (T2Space {f : X → ℝ // Continuous f})

/-- Small nonzero constants tend to the zero function. -/
theorem tendsto_constCp :
    Tendsto (fun n : ℕ => constCp (X := X) (1 / ((n : ℝ) + 1))) atTop (𝓝 zeroCp) :=
  tendsto_cp_iff.2 fun _ => tendsto_one_div_add_atTop_nhds_zero_nat

/-- On a nonempty space, the constant `1 / (n + 1)` is not the zero function. -/
theorem constCp_ne_zeroCp [Nonempty X] (n : ℕ) :
    constCp (X := X) (1 / ((n : ℝ) + 1)) ≠ zeroCp := by
  intro h
  have := congrArg (fun f : CpSpace X => f.val (Classical.arbitrary X)) h
  simp only [constCp, zeroCp] at this
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  linarith

/-- **Diagonal lemma.** If `C_p(X)` is Fréchet–Urysohn and each sequence `h j` tends to the zero
function, then one term `h j (κ j)` can be chosen from each so that the chosen terms tend to
zero. -/
theorem exists_diag [Nonempty X] [FrechetUrysohnSpace (CpSpace X)]
    (h : ℕ → ℕ → CpSpace X) (hh : ∀ j, Tendsto (h j) atTop (𝓝 zeroCp)) :
    ∃ κ : ℕ → ℕ, Tendsto (fun j => h j (κ j)) atTop (𝓝 zeroCp) := by
  classical
  have hh' : ∀ j x, Tendsto (fun k => (h j k).val x) atTop (𝓝 0) := fun j x =>
    tendsto_cp_iff.1 (hh j) x
  let c : ℕ → ℕ → CpSpace X := fun j k =>
    ⟨fun x => (∑ i ∈ Finset.range (j + 1), |(h i k).val x|) + 1 / ((j : ℝ) + 1),
      (continuous_finsetSum _ fun i _ => (h i k).property.abs).add continuous_const⟩
  let C : Set (CpSpace X) := {g | ∃ j k, c j k = g}
  have hcl : ∀ j : ℕ, constCp (1 / ((j : ℝ) + 1)) ∈ closure C := by
    intro j
    refine mem_closure_of_tendsto (f := c j) (b := atTop) ?_
      (Eventually.of_forall fun k => ⟨j, k, rfl⟩)
    refine tendsto_cp_iff.2 fun x => ?_
    have hs : Tendsto (fun k => ∑ i ∈ Finset.range (j + 1), |(h i k).val x|) atTop (𝓝 0) := by
      have := tendsto_finsetSum (Finset.range (j + 1))
        (fun i _ => (hh' i x).abs)
      simpa using this
    simpa [c, constCp] using hs.add_const (1 / ((j : ℝ) + 1))
  have h0 : zeroCp ∈ closure C := by
    have := mem_closure_of_tendsto (tendsto_constCp (X := X))
      (Eventually.of_forall fun j => hcl j)
    rwa [closure_closure] at this
  obtain ⟨u, huC, hu⟩ := mem_closure_iff_seq_limit.1 h0
  choose jj kk hjk using huC
  have hux : ∀ x, Tendsto (fun n => (u n).val x) atTop (𝓝 0) := fun x => tendsto_cp_iff.1 hu x
  -- the lower bound `1 / (jj n + 1)` forces `jj n → ∞`
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hle : ∀ n, 1 / ((jj n : ℝ) + 1) ≤ (u n).val x₀ := by
    intro n
    rw [← hjk n]
    simp only [c]
    have : 0 ≤ ∑ i ∈ Finset.range (jj n + 1), |(h i (kk n)).val x₀| :=
      Finset.sum_nonneg fun i _ => abs_nonneg _
    linarith
  have hj : Tendsto (fun n => 1 / ((jj n : ℝ) + 1)) atTop (𝓝 0) :=
    squeeze_zero (fun n => by positivity) hle (hux x₀)
  have hjev : ∀ i : ℕ, ∃ n, i ≤ n ∧ i ≤ jj n := by
    intro i
    have hpos : (0 : ℝ) < 1 / ((i : ℝ) + 1) := by positivity
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hj.eventually (gt_mem_nhds hpos))
    refine ⟨max N i, le_max_right _ _, ?_⟩
    have := hN (max N i) (le_max_left _ _)
    by_contra hlt
    have hlt' : ((jj (max N i) : ℕ) : ℝ) ≤ (i : ℝ) := by exact_mod_cast (not_le.1 hlt).le
    have : (jj (max N i) : ℝ) + 1 ≤ (i : ℝ) + 1 := by linarith
    have h1 : 1 / ((i : ℝ) + 1) ≤ 1 / ((jj (max N i) : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) this
    linarith
  choose nn hnn using hjev
  refine ⟨fun i => kk (nn i), tendsto_cp_iff.2 fun x => ?_⟩
  have hnn' : Tendsto nn atTop atTop := tendsto_atTop_mono (fun i => (hnn i).1) tendsto_id
  have hbound : ∀ i, ‖(h i (kk (nn i))).val x‖ ≤ (u (nn i)).val x := by
    intro i
    rw [← hjk (nn i), Real.norm_eq_abs]
    simp only [c]
    have hmem : i ∈ Finset.range (jj (nn i) + 1) := Finset.mem_range.2 (by have := (hnn i).2; omega)
    have := Finset.single_le_sum (f := fun i' => |(h i' (kk (nn i))).val x|)
      (fun i' _ => abs_nonneg _) hmem
    have : (0 : ℝ) ≤ 1 / ((jj (nn i) : ℝ) + 1) := by positivity
    linarith
  exact squeeze_zero_norm hbound ((hux x).comp hnn')

/-- The diagonal lemma over the countable index type `List ℕ`, along the cofinite filter. -/
theorem exists_diag_list [Nonempty X] [FrechetUrysohnSpace (CpSpace X)]
    (h : List ℕ → ℕ → CpSpace X) (hh : ∀ t, Tendsto (h t) atTop (𝓝 zeroCp)) :
    ∃ κ : List ℕ → ℕ, Tendsto (fun t => h t (κ t)) cofinite (𝓝 zeroCp) := by
  let e : List ℕ ≃ ℕ := Denumerable.eqv (List ℕ)
  obtain ⟨κ, hκ⟩ := exists_diag (fun j k => h (e.symm j) k) fun j => hh _
  refine ⟨fun t => κ (e t), ?_⟩
  have he : Tendsto e cofinite atTop := by
    rw [← Nat.cofinite_eq_atTop]; exact e.injective.tendsto_cofinite
  have := hκ.comp he
  refine this.congr fun t => ?_
  simp

/-- The moves of a tree of plays: `movesOf Ch d t` is the sequence of moves along the node `t`
(the most recent choice is the head of `t`); after the first `t.length` entries it is junk. -/
def movesOf {α : Type*} (Ch : ℕ → (ℕ → α) → ℕ → α) (d : α) : List ℕ → ℕ → α
  | [] => fun _ => d
  | k :: t => fun j => if j < t.length then movesOf Ch d t j else Ch t.length (movesOf Ch d t) k

/-- The branch chosen by `κ`, as a sequence of nodes. -/
def path (κ : List ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => κ (path κ n) :: path κ n

/-- The `n`-th node of the branch has length `n`. -/
theorem length_path (κ : List ℕ → ℕ) (n : ℕ) : (path κ n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [path, ih]

/-- Along the branch, the `j`-th move at any later node is the one made at node `j + 1`. -/
theorem movesOf_path {α : Type*} (Ch : ℕ → (ℕ → α) → ℕ → α) (d : α) (κ : List ℕ → ℕ) :
    ∀ N j, j < N → movesOf Ch d (path κ N) j = movesOf Ch d (path κ (j + 1)) j := by
  intro N
  induction N with
  | zero => intro j hj; omega
  | succ N ih =>
    intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
    · rw [← ih j hj]
      simp [path, movesOf, length_path, hj]
    · rfl

/-- The open sets played: punctured open neighbourhoods of the zero function. -/
abbrev NbhdZero (X : Type) [TopologicalSpace X] :=
  {V : Set (CpSpace X) // IsOpen V ∧ zeroCp ∈ V}

/-- The punctured neighbourhood `V \ {0}`, a nonempty open set when `X` is nonempty. -/
def punct [Nonempty X] (V : NbhdZero X) : {U : Set (CpSpace X) // IsOpen U ∧ U.Nonempty} :=
  ⟨V.val \ {zeroCp}, V.property.1.sdiff isClosed_singleton, by
    obtain ⟨n, hn⟩ :=
      ((tendsto_constCp (X := X)).eventually (V.property.1.mem_nhds V.property.2)).exists
    exact ⟨_, hn, constCp_ne_zeroCp n⟩⟩

/-- **Main theorem.** If `X` is nonempty and `C_p(X)` is Fréchet–Urysohn, then `C_p(X)` is not
discretely `g`-selective. -/
theorem not_isDiscretelyGSelective [Nonempty X] [FrechetUrysohnSpace (CpSpace X)] :
    ¬ QagtPartQ3.IsDiscretelyGSelective (CpSpace X) := by
  classical
  rintro ⟨σ, hσ, hwin⟩
  -- the response to the history `F 0, …, F n`
  have congrσ : ∀ (F : ℕ → {U : Set (CpSpace X) // IsOpen U ∧ U.Nonempty}) {m n : ℕ},
      m = n → σ m (fun j => F j) = σ n (fun j => F j) := by
    intro F m n h; subst h; rfl
  -- step 1: at each node, moves whose responses tend to zero
  have hnode : ∀ (n : ℕ) (ms : ℕ → NbhdZero X), ∃ Vs : ℕ → NbhdZero X,
      Tendsto (fun k => σ n (fun j => punct (if (j : ℕ) < n then ms j else Vs k))) atTop
        (𝓝 zeroCp) := by
    intro n ms
    let r : NbhdZero X → CpSpace X :=
      fun V => σ n (fun j => punct (if (j : ℕ) < n then ms j else V))
    have hr : zeroCp ∈ closure (range r) := by
      rw [mem_closure_iff]
      intro o ho hz
      refine ⟨r ⟨o, ho, hz⟩, ?_, mem_range_self _⟩
      have := hσ n (fun j => punct (if (j : ℕ) < n then ms j else ⟨o, ho, hz⟩))
      simp only [Fin.val_last, lt_irrefl, ↓reduceIte, punct] at this
      exact this.1
    obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 hr
    choose Vs hVs using hu
    have hu' : u = fun k => r (Vs k) := funext fun k => (hVs k).symm
    exact ⟨Vs, hu' ▸ hlim⟩
  choose Ch hCh using hnode
  let d : NbhdZero X := ⟨univ, isOpen_univ, mem_univ _⟩
  let M := movesOf Ch d
  -- the response at node `t` to its `k`-th child
  let g : List ℕ → ℕ → CpSpace X := fun t k => σ t.length (fun j => punct (M (k :: t) j))
  have hg : ∀ t, Tendsto (g t) atTop (𝓝 zeroCp) := fun t => hCh t.length (M t)
  have hg0 : ∀ t k, g t k ≠ zeroCp := by
    intro t k hk
    have := hσ t.length (fun j => punct (M (k :: t) j))
    simp only [punct] at this
    exact this.2 hk
  -- step 2: the diagonal choice
  obtain ⟨κ, hκ⟩ := exists_diag_list g hg
  -- step 3: the branch
  let U : ℕ → {U : Set (CpSpace X) // IsOpen U ∧ U.Nonempty} :=
    fun j => punct (M (path κ (j + 1)) j)
  have hpick : ∀ n, σ n (fun i => U i.val) = g (path κ n) (κ (path κ n)) := by
    intro n
    have h1 : (fun i : Fin (n + 1) => U i.val) =
        fun i : Fin (n + 1) => punct (M (path κ (n + 1)) i) := by
      funext i
      exact congrArg punct (movesOf_path Ch d κ (n + 1) i i.isLt).symm
    rw [h1]
    exact congrσ (fun j => punct (M (path κ (n + 1)) j)) (length_path κ n).symm
  have hinj : Injective (path κ) := by
    intro a b hab
    simpa [length_path] using congrArg List.length hab
  have hlim : Tendsto (fun n => σ n (fun i => U i.val)) atTop (𝓝 zeroCp) := by
    simp only [hpick]
    have := hκ.comp (hinj.tendsto_cofinite)
    rwa [Nat.cofinite_eq_atTop] at this
  obtain ⟨hclosed, -⟩ := hwin U
  have hmem : zeroCp ∈ range (fun n => σ n (fun i => U i.val)) :=
    hclosed.closure_subset
      (mem_closure_of_tendsto hlim (Eventually.of_forall fun n => mem_range_self n))
  obtain ⟨n, hn⟩ := hmem
  exact hg0 _ _ ((hpick n).symm.trans hn)

/-- **TBE-OP-1086** (negative answer): there is no nonempty Tychonoff space `X` such that `C_p(X)`
is Fréchet–Urysohn and discretely `g`-selective. -/
theorem disproved : ¬ QagtPartQ3.TkachukFrechetCpDiscretelyGSelective := by
  rintro ⟨X, _, hne, -, hFU, hsel⟩
  exact @not_isDiscretelyGSelective X _ hne hFU hsel

end TopologyByExample.OpenProblems.Solutions.TbeOp1086
