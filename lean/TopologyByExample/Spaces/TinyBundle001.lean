/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Data.List.Infix
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Basic
public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Topology.Perfect
public import TopologyByExample.Spaces.SparseTwin013
public import TopologyByExample.Spaces.SparseTwin014
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin013

/-!
# `TopologyByExample.Spaces.TinyBundle001`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.KannanPorts
section _Consolidated_001

/-!
# The two attachment maps for the Kannan–Rajagopalan space

Nodes are finite words in reverse chronological order. Each non-root node of an
even layer is assigned a row of children of an odd-layer node on either side.
Each generation in the even layer advances two generations in the odd layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.Kannan

/-- The descendants of a node are obtained by prepending letters. -/
abbrev Node := List D

/-- The tail of a letter after the row and tag. -/
abbrev Aux := (Finset ℕ × Finset (Finset ℕ)) × ℕ

/-- Each row has one child per branch. -/
abbrev Branch := Fin 3 × Aux

/-- A countably infinite set may be reindexed by any other such set. -/
def reindex (A B : Type) [Countable A] [Infinite A] [Countable B] [Infinite B] : A ≃ B :=
  Classical.choice (Cardinal.eq.mp ((mk_eq_aleph0 A).trans (mk_eq_aleph0 B).symm))

/-- Different directions have different tags on almost all first letters. -/
def tag (s : Bool) : Fin 3 := if s then 2 else 1

/-- A first-generation node on one side points to level one, on the other to level two. -/
def start (s : Bool) (d : D) : Node × ℕ :=
  let t := Equiv.swap 0 (tag s) d.2.1
  if s then
    let a := reindex Aux (Aux × D × ℕ) d.2.2
    ([a.2.1, (d.1, t, a.1)], a.2.2)
  else
    let a := reindex Aux (Aux × ℕ) d.2.2
    ([(d.1, t, a.1)], a.2)

/-- The child's row specifies a branch of the parent's assigned row. -/
def step (p : Node × ℕ) (d : D) : Node × ℕ :=
  let a := reindex Branch (D × ℕ) d.2
  (a.1 :: (p.2, reindex ℕ Branch d.1) :: p.1, a.2)

/-- A non-root node points to a row in a neighbouring layer. -/
def port (s : Bool) : Node → Node × ℕ
  | [] => ([], 0)
  | [d] => start s d
  | d :: a :: x => step (port s (a :: x)) d

theorem port_cons {s : Bool} {x : Node} (hx : x ≠ []) (d : D) :
    port s (d :: x) = step (port s x) d := by
  cases x with
  | nil => contradiction
  | cons => rfl

theorem port_length (s : Bool) (x : Node) (hx : x ≠ []) :
    (port s x).1.length + (if s then 0 else 1) = 2 * x.length := by
  induction x with
  | nil => contradiction
  | cons d x ih =>
    by_cases he : x = []
    · subst x
      cases s <;> rfl
    rw [port_cons he]
    have := ih he
    simp only [step, List.length_cons]
    omega

private theorem start_inj (s : Bool) : Function.Injective (start s) := by
  rintro ⟨i, t, a⟩ ⟨j, u, b⟩
  cases s <;> simp only [start, Bool.false_eq_true, ↓reduceIte, Prod.mk.injEq,
    List.cons.injEq, and_true, Equiv.apply_eq_iff_eq] <;> intro h
  · have hab : reindex Aux (Aux × ℕ) a = reindex Aux (Aux × ℕ) b :=
      Prod.ext h.1.2.2 h.2
    exact ⟨h.1.1, h.1.2.1, (reindex _ _).injective hab⟩
  · have hab : reindex Aux (Aux × D × ℕ) a = reindex Aux (Aux × D × ℕ) b :=
      Prod.ext h.1.2.2.2 (Prod.ext h.1.1 h.2)
    exact ⟨h.1.2.1, h.1.2.2.1, (reindex _ _).injective hab⟩

private theorem step_inj {p q : Node × ℕ} {d e : D} (h : step p d = step q e) :
    p = q ∧ d = e := by
  simp only [step, Prod.mk.injEq, List.cons.injEq, Equiv.apply_eq_iff_eq] at h
  exact ⟨Prod.ext h.1.2.2 h.1.2.1.1,
    Prod.ext h.1.2.1.2 ((reindex _ _).injective (Prod.ext h.1.1 h.2))⟩

/-- Each row has at most one owner on its side. -/
theorem port_injective (s : Bool) : Function.Injective (port s) := by
  intro x
  induction x with
  | nil =>
    rintro (_ | ⟨d, y⟩) h
    · rfl
    have := port_length s (d :: y) (by simp)
    rw [← h] at this
    simp only [port, List.length_cons, List.length_nil] at this
    split at this <;> omega
  | cons d x ih =>
    intro y h
    have hx := port_length s (d :: x) (by simp)
    rw [h] at hx
    cases y with
    | nil =>
      simp only [port, List.length_cons, List.length_nil] at hx
      split at hx <;> omega
    | cons e y =>
      have hy := port_length s (e :: y) (by simp)
      have he : x.length = y.length := by simp only [List.length_cons] at hx hy; omega
      by_cases ha : x = []
      · subst x
        have : y = [] := List.length_eq_zero_iff.mp he.symm
        subst y
        exact congrArg (fun a ↦ [a]) (start_inj s h)
      have hb : y ≠ [] := fun h ↦ ha (List.length_eq_zero_iff.mp (by rw [he, h]; rfl))
      rw [port_cons ha, port_cons hb] at h
      exact congrArg₂ List.cons (step_inj h).2 (ih (step_inj h).1)

/-- Odd and positive even levels belong to opposite sides. -/
theorem port_parity (s : Bool) {x : Node} (hx : x ≠ []) :
    (port s x).1.length % 2 = if s then 0 else 1 := by
  have := port_length s x hx
  cases s <;> simp at * <;> omega

theorem port_ne_nil (s : Bool) {x : Node} (hx : x ≠ []) : (port s x).1 ≠ [] := by
  have hh := port_length s x hx
  intro he
  rw [he, List.length_nil] at hh
  have : 0 < x.length := List.length_pos_iff.mpr hx
  split at hh <;> omega

private theorem reach_one (d : D) (r : ℕ) : ∃ a, start false a = ([d], r) := by
  refine ⟨(d.1, Equiv.swap 0 (tag false) d.2.1, (reindex Aux (Aux × ℕ)).symm (d.2.2, r)), ?_⟩
  simp [start]

private theorem reach_two (d e : D) (r : ℕ) : ∃ a, start true a = ([d, e], r) := by
  refine ⟨(e.1, Equiv.swap 0 (tag true) e.2.1,
    (reindex Aux (Aux × D × ℕ)).symm (e.2.2, d, r)), ?_⟩
  simp [start]

/-- Every row at the appropriate positive level is assigned. -/
theorem reach (s : Bool) (y : Node) (r : ℕ) (hy : y ≠ [])
    (hp : y.length % 2 = if s then 0 else 1) :
    ∃ x : Node, x ≠ [] ∧ port s x = (y, r) := by
  match y with
  | [] => contradiction
  | [d] =>
    cases s with
    | true => simp at hp
    | false =>
      obtain ⟨a, ha⟩ := reach_one d r
      exact ⟨[a], by simp, ha⟩
  | [d, e] =>
    cases s with
    | false => simp at hp
    | true =>
      obtain ⟨a, ha⟩ := reach_two d e r
      exact ⟨[a], by simp, ha⟩
  | d :: (n, b) :: a :: y =>
    obtain ⟨x, hx, he⟩ := reach s (a :: y) n (by simp) (by
      simp only [List.length_cons] at hp ⊢
      omega)
    refine ⟨((reindex ℕ Branch).symm b, (reindex Branch (D × ℕ)).symm (d, r)) :: x,
      by simp, ?_⟩
    rw [port_cons hx, he]
    simp [step]

end TopologyByExample.Kannan
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.SeparableLevelsMatrix
section _Consolidated_002

/-!
# Independent binary matrices with no two disjoint dense sets of rows

Starting with a binary matrix realizing all finite column patterns, extend its columns to a
maximal independent family. If two disjoint sets of rows each realize all finite patterns,
the indicator of one of them could be added as another column. A reserve of continuum
many columns allows us to keep the original index set and all columns outside the reserve.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Function TopologicalSpace

namespace TopologyByExample.SeparableLevels

/-- A binary column, with one entry per natural number. -/
abbrev Column := ℕ → Bool

/-- On the columns indexed by `A`, the rows in `s` realize all finite patterns. -/
def Fills {I : Type} (f : I → Column) (A : Set I) (s : Set ℕ) : Prop :=
  ∀ F : Set I, F.Finite → F ⊆ A → ∀ p : I → Bool, ∃ n ∈ s, ∀ i ∈ F, f i n = p i

variable {I : Type} {A : Set I} {f : I → Column}

private theorem fills_image [Nonempty I] {s : Set ℕ} (h : Fills f A s) :
    Fills id (f '' A) s := by
  intro F hF hFA p
  obtain ⟨n, hn, he⟩ := h _ (hF.image (invFunOn f A))
    (image_subset_iff.mpr fun i hi ↦ by
      obtain ⟨a, ha, rfl⟩ := hFA hi
      exact invFunOn_apply_mem ha) (p ∘ f)
  refine ⟨n, hn, fun i hi ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := hFA hi
  have hh := he _ (mem_image_of_mem _ hi)
  change f (invFunOn f A (f a)) n = p (f (invFunOn f A (f a))) at hh
  rw [invFunOn_apply_eq (f := f) ha] at hh
  exact hh

private theorem fills_injOn (h : Fills f A univ) : InjOn f A := by
  classical
  intro i hi j hj he
  obtain ⟨n, -, hn⟩ := h _ ((finite_singleton j).insert i)
    (insert_subset hi (singleton_subset_iff.mpr hj)) fun k ↦ decide (k = i)
  have h₁ := hn i (by simp)
  have h₂ := hn j (by simp)
  by_contra hh
  simp [he] at h₁
  simp [Ne.symm hh, h₁] at h₂

private theorem extend_columns {S : Set Column} (hS : Fills id S univ) :
    ∃ M, S ⊆ M ∧ Maximal (fun T ↦ Fills id T univ) M := by
  refine zorn_subset_nonempty {T | Fills id T univ} ?_ _ hS
  intro c hc hch hne
  refine ⟨⋃₀ c, ?_, fun _ ht ↦ subset_sUnion_of_mem ht⟩
  intro F hF hFA p
  obtain ⟨t, ht, hFt⟩ := hch.directedOn.exists_mem_subset_of_finite_of_subset_sUnion
    hne hF hFA
  exact hc ht F hF hFt p

private theorem common_row {M : Set Column} (hm : Maximal (fun T ↦ Fills id T univ) M)
    {s t : Set ℕ} (hs : Fills id M s) (ht : Fills id M t) : (s ∩ t).Nonempty := by
  classical
  by_contra he
  let c : Column := fun n ↦ decide (n ∈ s)
  have hc : Fills id (insert c M) univ := by
    intro F hF hFM p
    have hsub : F \ {c} ⊆ M := fun i hi ↦
      (mem_insert_iff.mp (hFM hi.1)).resolve_left hi.2
    cases hp : p c
    · obtain ⟨n, hn, h⟩ := ht _ hF.sdiff hsub p
      refine ⟨n, trivial, fun i hi ↦ ?_⟩
      by_cases heq : i = c
      · subst i
        simp [hp, c, show n ∉ s from fun hns ↦ he ⟨n, hns, hn⟩]
      exact h i ⟨hi, heq⟩
    · obtain ⟨n, hn, h⟩ := hs _ hF.sdiff hsub p
      refine ⟨n, trivial, fun i hi ↦ ?_⟩
      by_cases heq : i = c
      · subst i
        simp [hp, c, hn]
      exact h i ⟨hi, heq⟩
  have hcm : c ∈ M := hm.2 hc (subset_insert _ _) (mem_insert _ _)
  obtain ⟨n, hn, h⟩ := hs _ (finite_singleton c) (singleton_subset_iff.mpr hcm) fun _ ↦ false
  simpa [c, hn] using h c (mem_singleton c)

/-- Reassign only the reserved columns, preventing a split into two disjoint dense sets. -/
theorem reassign [Nonempty I] (hf : Fills f A univ) {B : Set I} (hBA : B ⊆ A)
    (hB : 𝔠 ≤ #B) : ∃ g : I → Column, Fills g A univ ∧
      (∀ i ∈ A \ B, g i = f i) ∧
      ∀ s t : Set ℕ, Fills g A s → Fills g A t → (s ∩ t).Nonempty := by
  classical
  obtain ⟨M, hM, hm⟩ := extend_columns (fills_image hf)
  let R := M \ f '' (A \ B)
  have hv : MapsTo f B R := by
    intro i hi
    refine ⟨hM (mem_image_of_mem _ (hBA hi)), ?_⟩
    rintro ⟨j, hj, he⟩
    exact hj.2 ((fills_injOn hf hj.1 (hBA hi) he).symm ▸ hi)
  have hl : #B ≤ #R :=
    Cardinal.mk_le_of_injective (f := fun i : B ↦ (⟨f i, hv i.property⟩ : R))
      fun i j h ↦ Subtype.ext (fills_injOn hf (hBA i.property) (hBA j.property)
        (congrArg Subtype.val h))
  have hu : #R ≤ 𝔠 := by
    refine (mk_set_le R).trans ?_
    rw [← power_def, mk_bool, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp (le_antisymm hl (hu.trans hB))
  let g (i : I) := if h : i ∈ B then (e ⟨i, h⟩).val else f i
  have hgb {i} (hi : i ∈ B) : g i ∈ R := by
    simpa only [g, dite_eq_left hi] using (e ⟨i, hi⟩).property
  have hga {i} (hi : i ∈ A) (h : i ∉ B) : g i ∈ f '' (A \ B) :=
    ⟨i, ⟨hi, h⟩, by simp [g, h]⟩
  have hgi : InjOn g A := by
    intro i hi j hj hij
    by_cases hi' : i ∈ B
    · by_cases hj' : j ∈ B
      · simp only [g, dite_eq_left hi', dite_eq_left hj'] at hij
        exact congrArg Subtype.val (e.injective (Subtype.ext hij))
      exact ((hgb hi').2 (hij.symm ▸ hga hj hj')).elim
    by_cases hj' : j ∈ B
    · exact ((hgb hj').2 (hij ▸ hga hi hi')).elim
    simp only [g, dite_eq_right hi', dite_eq_right hj'] at hij
    exact fills_injOn hf hi hj hij
  have hgm : g '' A = M := by
    ext x
    constructor
    · rintro ⟨i, hi, rfl⟩
      by_cases h : i ∈ B
      · exact (hgb h).1
      exact hM (image_mono sdiff_subset (hga hi h))
    intro hx
    by_cases hh : x ∈ f '' (A \ B)
    · obtain ⟨i, hi, rfl⟩ := hh
      exact ⟨i, hi.1, by simp [g, hi.2]⟩
    obtain ⟨i, hi⟩ := e.surjective ⟨x, hx, hh⟩
    exact ⟨i, hBA i.property, by simpa [g] using congrArg Subtype.val hi⟩
  refine ⟨g, ?_, fun _ h ↦ by simp [g, h.2], ?_⟩
  · intro F hF hFA p
    have hmF : g '' F ⊆ M := by rw [← hgm]; exact image_mono hFA
    obtain ⟨n, hn, he⟩ := hm.1 _ (hF.image g) hmF (p ∘ invFunOn g A)
    refine ⟨n, hn, fun i hi ↦ ?_⟩
    simpa only [id_eq, comp_apply, hgi.leftInvOn_invFunOn (hFA hi)] using
      he _ (mem_image_of_mem _ hi)
  · intro s t hs ht
    apply common_row hm
    · rw [← hgm]
      exact fills_image hs
    rw [← hgm]
    exact fills_image ht

end TopologyByExample.SeparableLevels
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SparseTwin030
section _Consolidated_003

/-!
# `TopologyByExample.Spaces.SparseTwin030`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ErdosMonotone
section _Consolidated_001

/-!
# Monotone convergence in the real Hilbert sequence space

This supplies the convergence step in the boundary argument for Erdős space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- Squared norms of real ℓ² sequences are sums of coordinate squares. -/
theorem norm_sq_eq_tsum (x : Ambient) : ‖x‖ ^ 2 = ∑' i, ‖x i‖ ^ 2 := by
  simpa using lp.norm_rpow_eq_tsum (by norm_num : 0 < (2 : ℝ≥0∞).toReal) x

/-- Pointwise convergence dominated by a nonnegative ℓ² limit is norm convergence. -/
theorem tendsto_of_nonneg_le_limit (u : ℕ → Ambient) (x : Ambient)
    (h₀ : ∀ n i, 0 ≤ u n i) (hle : ∀ n i, u n i ≤ x i)
    (hlim : ∀ i, Tendsto (fun n ↦ u n i) atTop (𝓝 (x i))) :
    Tendsto u atTop (𝓝 x) := by
  have hsum : Summable (fun i ↦ ‖x i‖ ^ 2) := by
    simpa using (lp.memℓp x).summable (by norm_num : 0 < (2 : ℝ≥0∞).toReal)
  have hs : Tendsto (fun n ↦ ∑' i, ‖u n i - x i‖ ^ 2) atTop (𝓝 0) := by
    simpa using tendsto_tsum_of_dominated_convergence hsum
      (g := fun _ ↦ (0 : ℝ))
      (fun i ↦ by simpa using ((hlim i).sub_const (x i)).norm.pow 2)
      (.of_forall fun n i ↦ by
        have hx : 0 ≤ x i := (h₀ n i).trans (hle n i)
        simp only [Real.norm_eq_abs, abs_pow, sq_abs]
        nlinarith [h₀ n i, hle n i])
  have hn : Tendsto (fun n ↦ ‖u n - x‖ ^ 2) atTop (𝓝 0) := by
    simpa only [norm_sq_eq_tsum, lp.coeFn_sub, Pi.sub_apply] using hs
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  simpa only [Real.sqrt_sq_eq_abs, abs_norm, Real.sqrt_zero] using hn.sqrt

/-- Nonnegative, coordinatewise increasing, norm-bounded sequences converge in ℓ². -/
theorem exists_limit_of_monotone_bounded (u : ℕ → Ambient)
    (h₀ : ∀ n i, 0 ≤ u n i) (hmono : ∀ i, Monotone (fun n ↦ u n i))
    (C : ℝ) (hC : ∀ n, ‖u n‖ ≤ C) :
    ∃ x : Ambient, Tendsto u atTop (𝓝 x) ∧ ‖x‖ ≤ C ∧
      (∀ i, 0 ≤ x i) ∧ (∀ n i, u n i ≤ x i) := by
  have hb : ∀ i, BddAbove (range (fun n ↦ u n i)) := by
    intro i
    refine ⟨C, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact (le_abs_self _).trans ((lp.norm_apply_le_norm (by norm_num) (u n) i).trans (hC n))
  let f : ℕ → ℝ := fun i ↦ ⨆ n, u n i
  have hf : ∀ i, Tendsto (fun n ↦ u n i) atTop (𝓝 (f i)) :=
    fun i ↦ tendsto_atTop_ciSup (hmono i) (hb i)
  have hb' : Bornology.IsBounded (range u) :=
    isBounded_iff_forall_norm_le.mpr ⟨C, by rintro _ ⟨n, rfl⟩; exact hC n⟩
  let x : Ambient := ⟨f, lp.memℓp_of_tendsto hb' (tendsto_pi_nhds.mpr hf)⟩
  have hle : ∀ n i, u n i ≤ x i := fun n i ↦ (hmono i).ge_of_tendsto (hf i) n
  refine ⟨x, tendsto_of_nonneg_le_limit u x h₀ hle hf, ?_, ?_, hle⟩
  · exact lp.norm_le_of_tendsto (.of_forall hC) (tendsto_pi_nhds.mpr hf)
  · intro i
    exact (h₀ 0 i).trans (hle 0 i)

/-- Coordinates of an ℓ² sequence tend to zero. -/
theorem tendsto_coordinate_zero (x : Ambient) : Tendsto x atTop (𝓝 0) := by
  have hs : Summable (fun i ↦ ‖x i‖ ^ 2) := by
    simpa using (lp.memℓp x).summable (by norm_num : 0 < (2 : ℝ≥0∞).toReal)
  have h := hs.tendsto_atTop_zero.sqrt
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  simpa only [Real.sqrt_sq_eq_abs, abs_norm, Real.sqrt_zero] using h

/-- Changing one coordinate by an amount tending to zero is a vanishing norm perturbation. -/
theorem tendsto_single_zero (a : ℕ → ℝ) (ha : Tendsto a atTop (𝓝 0)) :
    Tendsto (fun n ↦ lp.single (E := fun _ : ℕ ↦ ℝ) 2 n (a n)) atTop (𝓝 (0 : Ambient)) := by
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  simpa only [lp.norm_single (by norm_num : (0 : ℝ≥0∞) < 2), norm_zero] using ha.norm

end TopologyByExample.CompleteErdos

end
end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ErdosBoundaryStep
section _Consolidated_002

/-!
# The coordinate step in the Erdős boundary construction

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- Replace a zero coordinate with a positive reciprocal. -/
def insertReciprocal (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0)
    (n : ℕ) : CompleteErdos :=
  ⟨x.val + lp.single 2 i (1 / ((n : ℝ) + 1)), by
    intro j
    by_cases hj : i = j
    · subst j
      simpa only [lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_same, hi, zero_add]
        using (show (1 / ((n : ℝ) + 1)) ∈ coordinates from Or.inr ⟨n, rfl⟩)
    · simpa only [lp.coeFn_add, Pi.add_apply, lp.single_apply, Pi.single_eq_of_ne (Ne.symm hj),
        add_zero] using x.property j⟩

/-- The inserted coordinate has its prescribed value. -/
theorem insertReciprocal_at (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0) (n : ℕ) :
    (insertReciprocal x i hi n).val i = 1 / ((n : ℝ) + 1) := by
  simp [insertReciprocal, hi]

/-- All other coordinates are unchanged. -/
theorem insertReciprocal_away (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0)
    (n j : ℕ) (hj : j ≠ i) : (insertReciprocal x i hi n).val j = x.val j := by
  simp [insertReciprocal, lp.single_apply, Ne.symm hj]

/-- Small reciprocal insertions converge to the original point in norm. -/
theorem tendsto_insertReciprocal (x : CompleteErdos) (i : ℕ) (hi : x.val i = 0) :
    Tendsto (insertReciprocal x i hi) atTop (𝓝 x) := by
  apply tendsto_subtype_rng.mpr
  have h := (lp.isometry_single (E := fun _ : ℕ ↦ ℝ) (p := 2) i).continuous
    |>.continuousAt.tendsto.comp (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  simpa [insertReciprocal] using tendsto_const_nhds.add h

/-- An open neighbourhood admits some reciprocal insertion at a zero coordinate. -/
theorem exists_insertReciprocal_mem {U : Set CompleteErdos} (hU : IsOpen U)
    (x : CompleteErdos) (hx : x ∈ U) (i : ℕ) (hi : x.val i = 0) :
    ∃ n, insertReciprocal x i hi n ∈ U :=
  ((tendsto_insertReciprocal x i hi).eventually (hU.mem_nhds hx)).exists

/-- Inside the unit ball, the least successful denominator is not the denominator one. -/
theorem exists_boundary_step {U : Set CompleteErdos} (hU : IsOpen U)
    (hbound : ∀ y ∈ U, ‖y.val‖ < 1) (x : CompleteErdos) (hx : x ∈ U)
    (i : ℕ) (hi : x.val i = 0) :
    ∃ n : ℕ, 0 < n ∧ insertReciprocal x i hi n ∈ U ∧
      insertReciprocal x i hi (n - 1) ∉ U := by
  classical
  have hex := exists_insertReciprocal_mem hU x hx i hi
  let n := Nat.find hex
  have hn : insertReciprocal x i hi n ∈ U := Nat.find_spec hex
  have hpos : 0 < n := by
    by_contra h
    have hn0 : n = 0 := Nat.eq_zero_of_not_pos h
    have hnorm := lp.norm_apply_le_norm (by norm_num : (2 : ℝ≥0∞) ≠ 0)
      (insertReciprocal x i hi n).val i
    rw [insertReciprocal_at, hn0] at hnorm
    norm_num at hnorm
    exact (not_lt_of_ge hnorm) (hbound _ (hn0 ▸ hn))
  exact ⟨n, hpos, hn, Nat.find_min hex (Nat.sub_lt hpos (by decide))⟩

end TopologyByExample.CompleteErdos

end
end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.ErdosClosure
section _Consolidated_003

/-!
# The original closure definition of complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- The positive reciprocal-coordinate subspace in the original construction. -/
def positiveCarrier : Set Ambient :=
  {x | ∀ i, ∃ n : ℕ, x i = 1 / ((n : ℝ) + 1)}

/-- Positive reciprocal sequences satisfy the closed coordinate restriction. -/
theorem positiveCarrier_subset : positiveCarrier ⊆ carrier := by
  intro x hx i
  obtain ⟨n, hn⟩ := hx i
  exact Or.inr ⟨n, hn.symm⟩

/-- A fixed square-summable sequence of positive reciprocals. -/
def geometric : Ambient := ⟨fun i ↦ (1 / 2 : ℝ) ^ i, by
  have h : Memℓp (fun i : ℕ ↦ (1 / 2 : ℝ) ^ i) 1 := by
    apply memℓp_gen
    simpa using summable_geometric_of_norm_lt_one (by norm_num : ‖(1 / 2 : ℝ)‖ < 1)
  exact h.of_exponent_ge (by norm_num)⟩

/-- Dividing the geometric sequence by a positive integer preserves positive reciprocals. -/
theorem scaled_geometric_mem (k : ℕ) :
    (1 / ((k : ℝ) + 1)) • geometric ∈ positiveCarrier := by
  intro i
  let m : ℕ := (k + 1) * 2 ^ i
  have hm : 0 < m := by dsimp [m]; positivity
  refine ⟨m - 1, ?_⟩
  have he : ((m - 1 : ℕ) : ℝ) + 1 = (k + 1 : ℝ) * 2 ^ i := by
    simp [Nat.cast_sub hm, m]
  simp [geometric, lp.coeFn_smul, he, one_div, inv_pow, mul_comm]

/-- Fill only the zero coordinates with a small positive geometric sequence. -/
def positiveApproximation (x : CompleteErdos) (k : ℕ) : Ambient :=
  x.val + ⟨fun i ↦ if x.val i = 0 then ((1 / ((k : ℝ) + 1)) • geometric) i else 0,
    (lp.memℓp ((1 / ((k : ℝ) + 1)) • geometric)).mono' fun i ↦ by
      split_ifs
      · exact le_rfl
      · exact by simpa only [norm_zero] using norm_nonneg _⟩

/-- Every approximation has strictly positive reciprocal coordinates. -/
theorem positiveApproximation_mem (x : CompleteErdos) (k : ℕ) :
    positiveApproximation x k ∈ positiveCarrier := by
  intro i
  change ∃ n : ℕ, x.val i + (if x.val i = 0 then
    ((1 / ((k : ℝ) + 1)) • geometric) i else 0) = 1 / ((n : ℝ) + 1)
  by_cases hi : x.val i = 0
  · simpa only [hi, ite_true, zero_add] using scaled_geometric_mem k i
  · obtain h | ⟨n, hn⟩ := x.property i
    · exact (hi h).elim
    · exact ⟨n, by simpa only [ite_eq_right hi, add_zero] using hn.symm⟩

/-- The modification has norm bounded by that of the scaled geometric sequence. -/
theorem norm_positiveApproximation_sub_le (x : CompleteErdos) (k : ℕ) :
    ‖positiveApproximation x k - x.val‖ ≤ ‖(1 / ((k : ℝ) + 1)) • geometric‖ := by
  apply lp.norm_mono (by norm_num)
  intro i
  by_cases hi : x.val i = 0
  · simp [positiveApproximation, hi]
  · simp only [positiveApproximation, lp.coeFn_add, lp.coeFn_sub, Pi.add_apply,
      Pi.sub_apply, ite_eq_right hi, add_zero, sub_self, norm_zero]
    exact norm_nonneg _

/-- The strictly positive approximations converge to the original point in norm. -/
theorem tendsto_positiveApproximation (x : CompleteErdos) :
    Tendsto (positiveApproximation x) atTop (𝓝 x.val) := by
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  apply squeeze_zero (fun k ↦ norm_nonneg _) (norm_positiveApproximation_sub_le x)
  have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).smul_const geometric
  simpa using h.norm

/-- The coordinate-restricted model is exactly the closure in Erdős's definition. -/
theorem closure_positiveCarrier : closure positiveCarrier = carrier := by
  apply Subset.antisymm
  · exact closure_minimal positiveCarrier_subset isClosed_carrier
  · intro x hx
    exact mem_closure_of_tendsto (tendsto_positiveApproximation ⟨x, hx⟩)
      (.of_forall fun k ↦ positiveApproximation_mem ⟨x, hx⟩ k)

/-- Positive reciprocal sequences are dense also in the relative topology. -/
theorem dense_positiveCarrier : Dense {x : CompleteErdos | x.val ∈ positiveCarrier} := by
  intro x
  let u : ℕ → CompleteErdos := fun k ↦
    ⟨positiveApproximation x k, positiveCarrier_subset (positiveApproximation_mem x k)⟩
  have hu : Tendsto u atTop (𝓝 x) := tendsto_subtype_rng.mpr (tendsto_positiveApproximation x)
  exact mem_closure_of_tendsto hu (.of_forall fun k ↦ positiveApproximation_mem x k)

/-- No singleton is open: an isolated point would be both finitely supported and positive. -/
theorem not_isOpen_singleton (x : CompleteErdos) : ¬IsOpen ({x} : Set CompleteErdos) := by
  intro hx
  have hp := dense_positiveCarrier.mem_of_isOpen_singleton hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp (dense_finiteStages.mem_of_isOpen_singleton hx)
  obtain ⟨m, hm⟩ := hp n
  have hz := hn n le_rfl
  have hpos : 0 < 1 / ((m : ℝ) + 1) := by positivity
  rw [hz] at hm
  exact (ne_of_gt hpos) hm.symm

instance : PerfectSpace CompleteErdos := by
  rw [perfectSpace_iff_forall_not_isolated]
  intro x
  exact ⟨fun h ↦ not_isOpen_singleton x ((isOpen_singleton_iff_punctured_nhds x).mpr h)⟩

end TopologyByExample.CompleteErdos

end
end
end _Consolidated_003

end _Consolidated_003

-- Source: TopologyByExample.Spaces.ErdosNormTopology
section _Consolidated_004

/-!
# Recovering norm convergence from coordinates and norms in ℓ²

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- In real ℓ², coordinate convergence and convergence of norms imply norm convergence. -/
theorem tendsto_of_coordinates_and_norm {ι : Type*} {l : Filter ι}
    (u : ι → Ambient) (x : Ambient)
    (h : ∀ i, Tendsto (fun n ↦ u n i) l (𝓝 (x i)))
    (hn : Tendsto (fun n ↦ ‖u n‖) l (𝓝 ‖x‖)) : Tendsto u l (𝓝 x) :=
  HilbertNormGraph.tendsto_of_coordinates_norm h hn

end TopologyByExample.CompleteErdos
end
end

end _Consolidated_004
