/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3160.Banakh

/-!
# TBE-OP-3160: `C_p(X)` has the Banakh property for first-countable pseudocompact non-scattered `X`

We prove `QagtPartQ3.TkachukFirstCountablePseudocompactNonScatteredCpBanakh`, Tkachuk's question
whether `C_p(X)` has the Banakh property (a sequence of closed nowhere dense sets swallowing every
compact set) whenever `X` is a first-countable pseudocompact non-scattered Tychonoff space. The
positive answer is Corollary 3.5 of M. Krupski, K. Kucharski and W. Marciszewski,
*Characterizing function spaces which have the property (B) of Banakh*, Rev. R. Acad. Cienc.
Exactas Fís. Nat. Ser. A Mat. RACSAM 119 (2025), Art. 75 (read in the arXiv preprint version,
arXiv:2407.18618v1, whose numbering we use). Here `C_p(X)` is the space of continuous real
functions on `X` with the topology of pointwise convergence.

Let `P` be a nonempty preperfect set and let `S 0, S 1, …` be the finite sets `block` of the
imported `Banakh` module (built inside `P`).
Following the proof of their Proposition 3.1, the sets `U k = { f | ∃ n, k < f on S n }` are open
and dense in `C_p(X)`, so their complements are closed and nowhere dense. If a compact set `K`
met every `U k`, pick `f k ∈ K ∩ U k`. Evaluations are bounded on `K`; this forces the witnesses
`n k` to be unbounded, and then first countability lets us choose open sets `V i`, each meeting
the sequence, with the closure of `V (i + 1)` inside `V i` and inside `{ f (k i) > k i }` for an
increasing sequence `k i`. Pseudocompactness gives a point in all these closures, at which the
evaluations on `K` are unbounded. The published proof instead combines Proposition 3.1 with
V. V. Tkachuk, Bull. Belg. Math. Soc. Simon Stevin 28 (2021), Theorem 3.19 (cited there for the
fact that a first-countable pseudocompact space with property `(κ)` is scattered), which we have
not read; this last part of the argument is our own reconstruction, not a published argument.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3160

open TopologyByExample.OpenProblems

variable {X : Type} [TopologicalSpace X]

/-- A first-countable pseudocompact Tychonoff space that is not scattered has `C_p(X)` with the
Banakh property. -/
theorem hasBanakhProp_cpSpace [T35Space X] [FirstCountableTopology X] [PseudocompactSpace X]
    (hX : ¬ ScatteredSpace X) : QagtPartQ3.HasBanakhProp (CpSpace X) := by
  classical
  obtain ⟨P, hP, x₀, hx₀⟩ : ∃ P : Set X, Preperfect P ∧ P.Nonempty := by
    by_contra h
    push Not at h
    exact hX ⟨h⟩
  choose B hB using fun x : X => (𝓝 x).exists_antitone_basis
  have hBm : ∀ x n, B x n ∈ 𝓝 x := fun x n => (hB x).toHasBasis.mem_of_mem trivial
  set p := pt P x₀ B with hp
  set S := block P x₀ B with hS
  let U : ℕ → Set (CpSpace X) := fun k => {f | ∃ n, ∀ y ∈ S n, (k : ℝ) < f.val y}
  have hUo : ∀ k, IsOpen (U k) := by
    intro k
    have : U k = ⋃ n, ⋂ y ∈ S n, {f : CpSpace X | (k : ℝ) < f.val y} := by
      ext f; simp [U]
    rw [this]
    exact isOpen_iUnion fun n => isOpen_biInter_finset fun y _ =>
      isOpen_lt continuous_const (continuous_eval y)
  have hUd : ∀ k, Dense (U k) := by
    intro k
    rw [dense_iff_inter_open]
    rintro O hO ⟨f, hf⟩
    obtain ⟨I, hI, t, ht, hIt⟩ := exists_finite_of_mem_nhds (hO.mem_nhds hf)
    obtain ⟨n, hn⟩ := exists_block_disjoint hP hx₀ hBm hI
    obtain ⟨ψ, hψc, hψ0, hψI, hψS⟩ := exists_bump hI (S n) hn
    set c : ℝ := k + ∑ y ∈ S n, |f.val y| + 1 with hc
    have hc0 : 0 ≤ c := by
      have := Finset.sum_nonneg fun y (_ : y ∈ S n) => abs_nonneg (f.val y)
      positivity
    let g : CpSpace X := ⟨fun x => f.val x + c * ψ x, f.property.add (continuous_const.mul hψc)⟩
    refine ⟨g, hIt g fun y hy => ?_, n, fun y hy => ?_⟩
    · simpa [g, hψI y hy] using mem_of_mem_nhds (ht y)
    · have h1 : -|f.val y| ≤ f.val y := neg_abs_le _
      have h2 : |f.val y| ≤ ∑ z ∈ S n, |f.val z| :=
        Finset.single_le_sum (f := fun z => |f.val z|) (fun z _ => abs_nonneg _) hy
      have h3 : c ≤ c * ψ y := le_mul_of_one_le_right hc0 (hψS y hy)
      change (k : ℝ) < f.val y + c * ψ y
      linarith
  refine ⟨fun k => (U k)ᶜ, fun k => isClosed_compl_and_isNowhereDense_compl.mpr
    ⟨hUo k, hUd k⟩, fun K hK => ?_⟩
  by_contra hcon
  have hmeet : ∀ k, ∃ f ∈ K, f ∈ U k := by
    intro k
    by_contra h
    push Not at h
    exact hcon ⟨k, fun f hf hfU => h f hf hfU⟩
  choose f hfK n hn using hmeet
  -- Evaluations are bounded above on `K`.
  have hbdd : ∀ x, ∃ c : ℝ, ∀ g ∈ K, g.val x ≤ c := fun x => by
    obtain ⟨c, hc⟩ := hK.bddAbove_image (continuous_eval x).continuousOn
    exact ⟨c, fun g hg => hc ⟨g, hg, rfl⟩⟩
  choose c hc using hbdd
  -- The witnesses `n k` are unbounded.
  have hunb : ∀ N k₀ : ℕ, ∃ k, k₀ < k ∧ N ≤ n k := by
    intro N k₀
    have hev : ∀ᶠ k : ℕ in atTop, k₀ < k ∧ ∀ m ∈ Finset.range N, c (p (Nat.pair 0 m)) < k := by
      refine (eventually_gt_atTop k₀).and ?_
      rw [eventually_all_finset]
      exact fun m _ => tendsto_natCast_atTop_atTop.eventually_gt_atTop _
    obtain ⟨k, hk₀, hk⟩ := hev.exists
    refine ⟨k, hk₀, ?_⟩
    by_contra hlt
    push Not at hlt
    have hmem : p (Nat.pair 0 (n k)) ∈ S (n k) :=
      Finset.mem_image.mpr ⟨0, by simp, rfl⟩
    have h1 := hn k _ hmem
    have h2 := hc (p (Nat.pair 0 (n k))) _ (hfK k)
    have h3 := hk (n k) (Finset.mem_range.mpr hlt)
    linarith
  -- One step of the nested construction.
  have hstep : ∀ (k : ℕ) (V : Set X), IsOpen V → (∃ j, p j ∈ V) → ∃ k' : ℕ, ∃ V' : Set X,
      k < k' ∧ IsOpen V' ∧ (∃ j, p j ∈ V') ∧ closure V' ⊆ V ∧
        closure V' ⊆ {x | (k' : ℝ) < (f k').val x} := by
    rintro k V hV ⟨j, hj⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_block_meets hP hx₀ hB j (hV.mem_nhds hj))
    obtain ⟨k', hkk, hNk⟩ := hunb N k
    obtain ⟨y, hyS, hyV⟩ := hN _ hNk
    have hyW : y ∈ {x | (k' : ℝ) < (f k').val x} := hn k' y hyS
    have hWo : IsOpen {x | (k' : ℝ) < (f k').val x} :=
      isOpen_lt continuous_const (f k').property
    obtain ⟨t, htn, htc, hts⟩ := exists_mem_nhds_isClosed_subset
      ((hV.inter hWo).mem_nhds ⟨hyV, hyW⟩)
    obtain ⟨j', -, rfl⟩ := Finset.mem_image.mp hyS
    have hcl : closure (interior t) ⊆ V ∩ {x | (k' : ℝ) < (f k').val x} :=
      (closure_minimal interior_subset htc).trans hts
    exact ⟨k', interior t, hkk, isOpen_interior, ⟨_, mem_interior_iff_mem_nhds.mpr htn⟩,
      hcl.trans inter_subset_left, hcl.trans inter_subset_right⟩
  choose! K' V' hK' using hstep
  let st : ℕ → ℕ × Set X := fun i =>
    Nat.rec (0, univ) (fun _ q => (K' q.1 q.2, V' q.1 q.2)) i
  have hst : ∀ i, st (i + 1) = (K' (st i).1 (st i).2, V' (st i).1 (st i).2) := fun _ => rfl
  have hinv : ∀ i, IsOpen (st i).2 ∧ ∃ j, p j ∈ (st i).2 := by
    intro i
    induction i with
    | zero => exact ⟨isOpen_univ, 0, mem_univ _⟩
    | succ i ih =>
      obtain ⟨-, ho, hj, -⟩ := hK' _ _ ih.1 ih.2
      rw [hst]
      exact ⟨ho, hj⟩
  have hprop : ∀ i, (st i).1 < (st (i + 1)).1 ∧ closure (st (i + 1)).2 ⊆ (st i).2 ∧
      closure (st (i + 1)).2 ⊆ {x | ((st (i + 1)).1 : ℝ) < (f (st (i + 1)).1).val x} := by
    intro i
    obtain ⟨hlt, -, -, h1, h2⟩ := hK' _ _ (hinv i).1 (hinv i).2
    rw [hst]
    exact ⟨hlt, h1, h2⟩
  have hge : ∀ i, i ≤ (st i).1 := by
    intro i
    induction i with
    | zero => exact Nat.zero_le _
    | succ i ih => exact Nat.succ_le_of_lt (ih.trans_lt (hprop i).1)
  obtain ⟨x, hx⟩ := exists_mem_forall_closure (fun i => (st i).2) (fun i => (hinv i).1)
    (fun i => by obtain ⟨j, hj⟩ := (hinv i).2; exact ⟨_, hj⟩) (fun i => (hprop i).2.1)
  obtain ⟨i, hi⟩ := exists_nat_gt (c x)
  have h1 : ((st (i + 1)).1 : ℝ) < (f (st (i + 1)).1).val x := (hprop i).2.2 (hx (i + 1))
  have h2 := hc x _ (hfK (st (i + 1)).1)
  have h3 : ((i + 1 : ℕ) : ℝ) ≤ ((st (i + 1)).1 : ℝ) := Nat.cast_le.mpr (hge (i + 1))
  push_cast at h3
  linarith

/-- **TBE-OP-3160** holds: every first-countable pseudocompact non-scattered Tychonoff space `X`
has `C_p(X)` with the Banakh property (Krupski–Kucharski–Marciszewski, Corollary 3.5; the last
step of the proof here is our own reconstruction, see the module docstring). -/
theorem proved : QagtPartQ3.TkachukFirstCountablePseudocompactNonScatteredCpBanakh := by
  intro X _ hT hF hP hS
  exact hasBanakhProp_cpSpace hS

end TopologyByExample.OpenProblems.Solutions.TbeOp3160
