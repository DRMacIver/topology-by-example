/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpBranchColors
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems

/-!
# A tree with one marked limit per branch

There is one binary tree in each natural-numbered layer. The nodes along
a branch converge to its marker in just the layer selected by the colour.
At the common tip we require small oscillation outside finitely many branches,
which can belong to arbitrary layers and need not be marked there. We take
the initial topology for the real functions satisfying these requirements.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpBranches

/-- Nodes, markers and the common tip. -/
inductive X (c : Branch → ℕ)
  | tip
  | mark (a : Branch)
  | node (j n : ℕ) (s : Fin n → Bool)

open X

variable {c : Branch → ℕ}

/-- Initial segment of a branch. -/
def pref (a : Branch) (n : ℕ) : Fin n → Bool := fun i ↦ a i.val

/-- Eventually, two prefixes agree exactly if the branches agree. -/
theorem eventually_pref (a b : Branch) :
    ∀ᶠ n in atTop, pref a n = pref b n ↔ a = b := by
  by_cases h : a = b
  · simp [h]
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  filter_upwards [eventually_gt_atTop i] with n hn
  exact ⟨fun e ↦ (hi (congrFun e ⟨i, hn⟩)).elim, fun h' ↦ (h h').elim⟩

/-- The support of a single branch in a single layer, including the
marker precisely when the layer is the colour of the branch. -/
def On (j : ℕ) (a : Branch) : X c → Prop
  | tip => False
  | mark b => c b = j ∧ b = a
  | node k n s => k = j ∧ s = pref a n

/-- Allowed functions converge along marked branches and are uniformly near
their value at the tip away from a finite union of branches. -/
def Allowed (f : X c → ℝ) : Prop :=
  (∀ a, Tendsto (fun n ↦ f (node (c a) n (pref a n))) atTop (𝓝 (f (mark a)))) ∧
  ∀ ε : ℝ, 0 < ε → ∃ H : Set (ℕ × Branch), H.Finite ∧
    ∀ x, (∀ b ∈ H, ¬ On b.1 b.2 x) → |f x - f tip| < ε

/-- Evaluation against all allowed real functions. -/
def ev (x : X c) (f : {f : X c → ℝ // Allowed f}) := f.val x

instance : TopologicalSpace (X c) := TopologicalSpace.induced ev inferInstance

private theorem inducing : IsInducing (ev (c := c)) := ⟨rfl⟩

/-- Restricting a continuous function to a marked branch gives its expected
limit at the marker. -/
theorem branch_tendsto (a : Branch) :
    Tendsto (fun n ↦ (node (c a) n (pref a n) : X c)) atTop (𝓝 (mark a)) := by
  apply inducing.tendsto_nhds_iff.mpr
  exact tendsto_pi_nhds.mpr fun f ↦ f.property.1 a

/-- The two convergence tests characterize all continuous functions. -/
theorem continuous_iff {f : X c → ℝ} : Continuous f ↔ Allowed f := by
  refine ⟨fun hf ↦ ⟨fun a ↦ (hf.tendsto _).comp (branch_tendsto a), fun ε hε ↦ ?_⟩,
    fun h ↦ (continuous_apply (⟨f, h⟩ : {g : X c → ℝ // Allowed g})).comp inducing.continuous⟩
  obtain ⟨U, ho, he⟩ := inducing.isOpen_iff.mp ((isOpen_lt
    ((hf.sub continuous_const).abs) continuous_const) :
      IsOpen {x : X c | |f x - f tip| < ε})
  have ht : ev (tip : X c) ∈ U := (Set.ext_iff.mp he _).mpr (by simp [hε])
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp ho _ ht
  have step (g : {g : X c → ℝ // Allowed g}) (hg : g ∈ F) :
      ∃ H : Set (ℕ × Branch), H.Finite ∧
        ∀ x : X c, (∀ b ∈ H, ¬ On b.1 b.2 x) → g.val x ∈ V g := by
    obtain ⟨δ, hδ, hδ'⟩ := Metric.isOpen_iff.mp (hv g hg).1 _ (hv g hg).2
    obtain ⟨H, hH, h⟩ := g.property.2 δ hδ
    exact ⟨H, hH, fun x hx ↦ hδ' (Metric.mem_ball.mpr (by rw [Real.dist_eq]; exact h x hx))⟩
  choose H hH hh using fun g : F ↦ step g.val g.property
  refine ⟨⋃ g : F, H g, finite_iUnion hH, fun x hx ↦ ?_⟩
  refine (Set.ext_iff.mp he x).mp (hs fun g hg ↦ hh ⟨g, hg⟩ x fun b hb ↦ ?_)
  exact hx b (mem_iUnion.mpr ⟨⟨g, hg⟩, hb⟩)

/-- A spike follows the same branch at every level, with heights tending to
zero as the layer index increases. -/
def spike (a : Branch) : X c → ℝ := by
  classical
  exact fun x ↦ match x with
    | tip => 0
    | mark b => if b = a then 1 / (c b + 1 : ℝ) else 0
    | node j n s => if s = pref a n then 1 / (j + 1 : ℝ) else 0

/-- Each spike is continuous. -/
theorem continuous_spike (a : Branch) : Continuous (spike (c := c) a) := by
  classical
  apply continuous_iff.mpr
  constructor
  · intro b
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_pref b a] with n hn
    simp only [spike, hn]
  · intro ε hε
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hε)
    refine ⟨(fun j ↦ (j, a)) '' Iio N, (finite_Iio _).image _, ?_⟩
    have bound (j : ℕ) : N ≤ j → |1 / (j + 1 : ℝ)| < ε :=
      fun hj ↦ by rw [abs_of_pos Nat.one_div_pos_of_nat]; exact hN j hj
    intro x hx
    cases x with
    | tip => simpa [spike] using hε
    | mark b =>
      by_cases he : b = a
      · subst b
        have hj : N ≤ c a := le_of_not_gt fun h ↦ hx (c a, a)
          (mem_image_of_mem (fun j ↦ (j, a)) h) ⟨rfl, rfl⟩
        simpa [spike] using bound _ hj
      · simpa [spike, he] using hε
    | node j n s =>
      by_cases he : s = pref a n
      · have hj : N ≤ j := le_of_not_gt fun h ↦ hx (j, a)
          (mem_image_of_mem (fun k ↦ (k, a)) h) ⟨rfl, he⟩
        simpa [spike, he] using bound _ hj
      · simpa [spike, he] using hε

private theorem sep_node (j n : ℕ) (s : Fin n → Bool) :
    ∃ f : X c → ℝ, Allowed f ∧ ∀ x, f x ≠ 0 ↔ x = node j n s := by
  classical
  let f := fun x : X c ↦ if x = node j n s then (1 : ℝ) else 0
  refine ⟨f, ⟨fun a ↦ ?_, fun ε hε ↦ ?_⟩, fun x ↦ by simp [f]⟩
  · apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop n] with m hm
    have hn : (node (c a) m (pref a m) : X c) ≠ node j n s := by
      intro h
      cases h
      exact hm.false
    simp [f, hn]
  · let a : Branch := fun i ↦ if h : i < n then s ⟨i, h⟩ else false
    have ha : s = pref a n := by ext i; simp [pref, a, i.isLt]
    refine ⟨{(j, a)}, finite_singleton _, fun x hx ↦ ?_⟩
    have hn : x ≠ node j n s := fun h ↦ hx _ (mem_singleton (j, a)) (h.symm ▸ ⟨rfl, ha⟩)
    simpa [f, hn] using hε

instance : T35Space (X c) := by
  classical
  apply IsEmbedding.t35Space (f := ev)
  refine ⟨inducing, fun x y h ↦ ?_⟩
  have hh (f : X c → ℝ) (hf : Allowed f) : f x = f y := congrFun h ⟨f, hf⟩
  have ht (j n : ℕ) (s : Fin n → Bool) : x = node j n s ↔ y = node j n s := by
    obtain ⟨f, hf, he⟩ := sep_node (c := c) j n s
    rw [← he, ← he, hh f hf]
  have hsp (a : Branch) := hh _ (continuous_iff.mp (continuous_spike a))
  cases x with
  | node j n s => exact ((ht j n s).mp rfl).symm
  | tip =>
    cases y with
    | node j n s => exact (ht j n s).mpr rfl
    | tip => rfl
    | mark a =>
      have h' := hsp a
      simp [spike] at h'
      linarith [(Nat.cast_nonneg (α := ℝ) (c a))]
  | mark a =>
    cases y with
    | node j n s => exact (ht j n s).mpr rfl
    | tip =>
      have h' := hsp a
      simp [spike] at h'
      linarith [(Nat.cast_nonneg (α := ℝ) (c a))]
    | mark b =>
      by_cases he : b = a
      · rw [he]
      · have h' := hsp a
        simp [spike, he] at h'
        linarith [(Nat.cast_nonneg (α := ℝ) (c a))]

/-- The domain has at most continuum many points. -/
theorem card (c : Branch → ℕ) : #(X c) ≤ 𝔠 := by
  let T := ℕ × (Σ n : ℕ, Fin n → Bool)
  let f : Option (Branch ⊕ T) → X c
    | none => tip
    | some (.inl a) => mark a
    | some (.inr (j, ⟨n, s⟩)) => node j n s
  have hf : Function.Surjective f := by
    intro x
    cases x with
    | tip => exact ⟨none, rfl⟩
    | mark a => exact ⟨some (.inl a), rfl⟩
    | node j n s => exact ⟨some (.inr (j, ⟨n, s⟩)), rfl⟩
  refine (mk_le_of_surjective hf).trans ?_
  have : Countable T := inferInstanceAs (Countable (ℕ × (Σ n : ℕ, Fin n → Bool)))
  rw [mk_option, mk_sum, lift_id, lift_id, show #Branch = 𝔠 by simp [Branch]]
  exact (add_le_add (add_le_add le_rfl (mk_le_aleph0.trans aleph0_le_continuum))
    (one_le_aleph0.trans aleph0_le_continuum)).trans
      (by rw [continuum_add_self, continuum_add_self])

end TopologyByExample.OpenProblems.Resolved.CpBranches
