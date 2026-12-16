/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Logic.Equiv.Fin.Rotate
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle04

/-!
# `TopologyByExample.Theorems.OrderAndOrdinal.Bundle04`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BinaryClosedTree
section _Consolidated_001

/-!
# Transfinite binary splitting histories and their branches

Splitting histories record global closed G-delta cuts. A node is the
intersection of the cuts selected by its prefix. Finite subsets of a branch
have a last index; the splitting property at that index and compactness give
all branch intersections. Well-founded induction proves branch separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.CardinalFunctions.BinaryClosedTree

universe u
variable {I X : Type u} [LinearOrder I] [TopologicalSpace X]

/-- The binary choices strictly before a stage. -/
abbrev Prefix (a : I) := Iio a → Bool

/-- Restrict a prefix to an earlier stage. -/
def restrict {a : I} (s : Prefix a) (b : Iio a) : Prefix b.val :=
  fun c => s ⟨c.val, c.property.trans b.property⟩

/-- The cuts prescribed for all nodes before the current stage. -/
abbrev History (X : Type u) [TopologicalSpace X] (a : I) :=
  ∀ b : Iio a, Prefix b.val → GdeltaSplitting.Cuts X

/-- Restrict a history to an earlier stage. -/
def before {a : I} (old : History X a) (b : Iio a) : History X b.val :=
  fun c => old ⟨c.val, c.property.trans b.property⟩

/-- The closed set determined by all choices in a prefix. -/
def piece {a : I} (old : History X a) (s : Prefix a) : Set X :=
  ⋂ b : Iio a, (old b (restrict s b)).carrier (s b)

/-- Every earlier cut meets the node to which it belongs on both sides. -/
def Good {a : I} (old : History X a) : Prop :=
  ∀ b : Iio a, ∀ s : Prefix b.val, ∀ v : Bool,
    (piece (before old b) s ∩ (old b s).carrier v).Nonempty

/-- Every node is closed because all its defining cuts are closed. -/
theorem isClosed_piece {a : I} (old : History X a) (s : Prefix a) :
    IsClosed (piece old s) :=
  isClosed_iInter fun b => (old b (restrict s b)).isClosed (s b)

variable [CompactSpace X] [Nonempty X]

/-- A valid history gives a nonempty node at every prefix, including limit stages. -/
theorem piece_nonempty {a : I} (old : History X a) (hg : Good old) (s : Prefix a) :
    (piece old s).Nonempty := by
  classical
  apply CompactSpace.iInter_nonempty
  · intro b
    exact (old b (restrict s b)).isClosed (s b)
  · intro E
    by_cases he : E.Nonempty
    · let b : Iio a := E.max' he
      obtain ⟨x, hx, hxb⟩ := hg b (restrict s b) (s b)
      refine ⟨x, mem_iInter₂.mpr fun c hc => ?_⟩
      have hcb : c ≤ b := Finset.le_max' E c hc
      rcases lt_or_eq_of_le hcb with hlt | rfl
      · exact mem_iInter.mp hx ⟨c.val, hlt⟩
      · exact hxb
    · have heq : E = ∅ := Finset.not_nonempty_iff_eq_empty.mp he
      simpa only [heq, Finset.notMem_empty, iInter_of_empty, iInter_univ] using
        (univ_nonempty : (Set.univ : Set X).Nonempty)

/-- A full binary cut system on the given well-order. -/
abbrev Tree (I X : Type u) [LinearOrder I] [TopologicalSpace X] :=
  ∀ a : I, Prefix a → GdeltaSplitting.Cuts X

/-- The full tree restricted to all predecessors of one stage. -/
def history (T : Tree I X) (a : I) : History X a := fun b => T b.val

/-- At every node each successor side meets that node. -/
def Valid (T : Tree I X) : Prop :=
  ∀ a : I, ∀ s : Prefix a, ∀ v : Bool,
    (piece (history T a) s ∩ (T a s).carrier v).Nonempty

omit [CompactSpace X] [Nonempty X] in
/-- A valid full tree has a good history at every stage. -/
theorem Valid.good_history {T : Tree I X} (hT : Valid T) (a : I) : Good (history T a) :=
  fun b s v => hT b.val s v

/-- The intersection selected by a complete binary branch. -/
def branch (T : Tree I X) (s : I → Bool) : Set X :=
  ⋂ a, (T a (fun b => s b.val)).carrier (s a)

/-- Every complete branch of a valid tree has a nonempty compact intersection. -/
theorem branch_nonempty {T : Tree I X} (hT : Valid T) (s : I → Bool) :
    (branch T s).Nonempty := by
  classical
  apply CompactSpace.iInter_nonempty
  · intro a
    exact (T a (fun b => s b.val)).isClosed (s a)
  · intro E
    by_cases he : E.Nonempty
    · let a : I := E.max' he
      obtain ⟨x, hx, hxa⟩ := hT a (fun b => s b.val) (s a)
      refine ⟨x, mem_iInter₂.mpr fun b hb => ?_⟩
      have hba : b ≤ a := Finset.le_max' E b hb
      rcases lt_or_eq_of_le hba with hlt | rfl
      · exact mem_iInter.mp hx ⟨b, hlt⟩
      · exact hxa
    · have heq : E = ∅ := Finset.not_nonempty_iff_eq_empty.mp he
      simpa only [heq, Finset.notMem_empty, iInter_of_empty, iInter_univ] using
        (univ_nonempty : (Set.univ : Set X).Nonempty)

/-- Select a point from each full branch intersection. -/
def point {T : Tree I X} (hT : Valid T) (s : I → Bool) : X :=
  (branch_nonempty hT s).choose

/-- The selected branch point belongs to every one of its cuts. -/
theorem point_mem {T : Tree I X} (hT : Valid T) (s : I → Bool) (a : I) :
    point hT s ∈ (T a (fun b => s b.val)).carrier (s a) :=
  mem_iInter.mp (branch_nonempty hT s).choose_spec a

omit [CompactSpace X] [Nonempty X] in
/-- A point cannot belong to two different sides of one cut. -/
theorem eq_of_mem_cuts (C : GdeltaSplitting.Cuts X) {b c : Bool} {x : X}
    (hb : x ∈ C.carrier b) (hc : x ∈ C.carrier c) : b = c := by
  cases b <;> cases c
  · rfl
  · exact (Set.disjoint_left.mp C.disjoint hb hc).elim
  · exact (Set.disjoint_left.mp C.disjoint hc hb).elim
  · rfl

/-- Distinct binary branches give distinct points in a well-ordered valid tree. -/
theorem point_injective [WellFoundedLT I] {T : Tree I X} (hT : Valid T) :
    Injective (point hT) := by
  intro s t hst
  funext a
  induction a using (wellFounded_lt : WellFounded ((· < ·) : I → I → Prop)).induction with
  | h a ih =>
    have hp : (fun b : Iio a => s b.val) = (fun b : Iio a => t b.val) :=
      funext fun b => ih b.val b.property
    apply eq_of_mem_cuts (T a (fun b => s b.val)) (point_mem hT s a)
    rw [hp, hst]
    exact point_mem hT t a

end TopologyByExample.CardinalFunctions.BinaryClosedTree

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CpLinear
section _Consolidated_002

/-!
# Linear homeomorphisms of function spaces

Let `h : C_p(X) ≃ₜ C_p(Y)` be an additive and homogeneous homeomorphism (so `X` and `Y` are
`l`-equivalent). We prove two facts.

* `IsLinearCp.isPointwiseUniformContinuous`: `h` and its inverse are uniformly continuous for
  the uniformity of pointwise convergence (so `X` and `Y` are `u`-equivalent). The inverse of
  `h` is again linear, and a continuous linear map is uniformly continuous: a basic
  neighbourhood of `0` is pulled back to a set containing a basic neighbourhood of `0`, and
  `h f - h g = h (f - g)`.
* `pseudocompactSpace_of_lEquivalent`: if `X` is pseudocompact, so is `Y`. This is the
  classical fact that `l`-equivalence preserves pseudocompactness (the original sources were not
  consulted). The proof given here is a standard Baire-category argument written by the agents
  and not claimed to be new: from an unbounded continuous `g` on `Y` we build tents
  `t ↦ max 0 (1 - |t|)` centred at values `a n` of `g` spaced more than `3` apart, which give a
  continuous linear map `Φ : (ℕ → ℝ) → C_p(Y)`. Pseudocompactness of `X` writes `ℕ → ℝ` as a
  countable union of the closed sets `{c | ∀ x, |h⁻¹ (Φ c) x| ≤ M}`; by the Baire category theorem
  one of them contains a cylinder, which forces `h⁻¹ (Φ eₙ) = 0` for some unit vector `eₙ`,
  although `Φ eₙ ≠ 0`. Krupski (arXiv:2211.13266, read) cites at this point Uspenskii's theorem
  that uniform homeomorphisms of function spaces preserve pseudocompactness (not read); only the
  linear case is needed here.

Here `C_p(X)` is presented as the subtype `{f : X → ℝ // Continuous f}` of `X → ℝ`, as in
`TopologyByExample.LEquivalent`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CpLinear

section Linear

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The pointwise sum of two continuous functions, as an element of `C_p(X)`. -/
def linAdd (f g : {f : X → ℝ // Continuous f}) : {f : X → ℝ // Continuous f} :=
  ⟨fun t => f.val t + g.val t, f.property.add g.property⟩

/-- The pointwise multiple of a continuous function, as an element of `C_p(X)`. -/
def linSmul (c : ℝ) (f : {f : X → ℝ // Continuous f}) : {f : X → ℝ // Continuous f} :=
  ⟨fun t => c * f.val t, (continuous_const : Continuous fun _ : X => c).mul f.property⟩

/-- The pointwise difference of two continuous functions, as an element of `C_p(X)`. -/
def linSub (f g : {f : X → ℝ // Continuous f}) : {f : X → ℝ // Continuous f} :=
  ⟨fun t => f.val t - g.val t, f.property.sub g.property⟩

/-- The zero function, as an element of `C_p(X)`. -/
def linZero : {f : X → ℝ // Continuous f} := ⟨fun _ => 0, continuous_const⟩

/-- Extensionality for `C_p(X)`. -/
theorem cp_ext {f g : {f : X → ℝ // Continuous f}} (h : ∀ x, f.val x = g.val x) : f = g :=
  Subtype.ext (funext h)

/-- A map `C_p(X) → C_p(Y)` is *linear* if it is additive and homogeneous. -/
def IsLinearCp (φ : {f : X → ℝ // Continuous f} → {f : Y → ℝ // Continuous f}) : Prop :=
  (∀ f g : {f : X → ℝ // Continuous f}, ∀ y, (φ (linAdd f g)).val y = (φ f).val y + (φ g).val y) ∧
    ∀ (c : ℝ) (f : {f : X → ℝ // Continuous f}) (y : Y), (φ (linSmul c f)).val y = c * (φ f).val y

/-- A linear map sends `0` to `0`. -/
theorem IsLinearCp.map_zero {φ : {f : X → ℝ // Continuous f} → {f : Y → ℝ // Continuous f}}
    (hφ : IsLinearCp φ) :
    φ linZero = linZero := by
  have : (linSmul 0 linZero : {f : X → ℝ // Continuous f}) = linZero :=
    cp_ext fun x => by simp [linSmul, linZero]
  refine cp_ext fun y => ?_
  rw [← this, hφ.2]
  simp [linZero]

/-- A linear map preserves differences. -/
theorem IsLinearCp.map_sub {φ : {f : X → ℝ // Continuous f} → {f : Y → ℝ // Continuous f}}
    (hφ : IsLinearCp φ) (f g : {f : X → ℝ // Continuous f})
    (y : Y) : (φ (linSub f g)).val y = (φ f).val y - (φ g).val y := by
  have : linAdd (linSub f g) g = f := cp_ext fun x => by simp [linAdd, linSub]
  have h2 := hφ.1 (linSub f g) g y
  rw [this] at h2
  linarith

/-- The inverse of a linear bijection of function spaces is linear. -/
theorem IsLinearCp.symm {e : {f : X → ℝ // Continuous f} ≃ {f : Y → ℝ // Continuous f}}
    (he : IsLinearCp e) : IsLinearCp e.symm := by
  constructor
  · intro f g x
    have : e (linAdd (e.symm f) (e.symm g)) = linAdd f g :=
      cp_ext fun y => by rw [he.1]; simp [linAdd]
    rw [← this, Equiv.symm_apply_apply]
    rfl
  · intro c f x
    have : e (linSmul c (e.symm f)) = linSmul c f :=
      cp_ext fun y => by rw [he.2]; simp [linSmul]
    rw [← this, Equiv.symm_apply_apply]
    rfl

/-- Finitely many positive reals have a positive lower bound. -/
theorem exists_pos_le_finset {ι : Type*} (I : Finset ι) {r : ι → ℝ} (hr : ∀ i, 0 < r i) :
    ∃ δ > 0, ∀ i ∈ I, δ ≤ r i := by
  classical
  induction I using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert a s _ ih =>
    obtain ⟨δ, hδ, h⟩ := ih
    refine ⟨min δ (r a), lt_min hδ (hr a), fun i hi => ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (h i hi)

/-- A continuous linear map of function spaces is uniformly continuous for the uniformity of
pointwise convergence. -/
theorem IsLinearCp.isPointwiseUniformContinuous
    {φ : {f : X → ℝ // Continuous f} → {f : Y → ℝ // Continuous f}} (hφ : IsLinearCp φ)
    (hc : Continuous φ) (F : Finset Y) (ε : ℝ) (hε : 0 < ε) :
    ∃ (K : Finset X) (δ : ℝ), 0 < δ ∧ ∀ f g : {f : X → ℝ // Continuous f},
      (∀ x ∈ K, |f.val x - g.val x| < δ) → ∀ y ∈ F, |(φ f).val y - (φ g).val y| < ε := by
  let W : Set ({f : Y → ℝ // Continuous f}) := {k | ∀ y ∈ F, |k.val y| < ε}
  have hW : IsOpen W := by
    have : W = ⋂ y ∈ F, {k : {f : Y → ℝ // Continuous f} | |k.val y| < ε} := by ext; simp [W]
    rw [this]
    refine isOpen_biInter_finset fun y _ => isOpen_lt ?_ continuous_const
    exact continuous_abs.comp ((continuous_apply y).comp continuous_subtypeVal)
  have h0 : φ ⁻¹' W ∈ 𝓝 (linZero : {f : X → ℝ // Continuous f}) := by
    refine hc.continuousAt.preimage_mem_nhds (hW.mem_nhds ?_)
    intro y _
    rw [hφ.map_zero]
    simpa [linZero] using hε
  obtain ⟨t, ht, hts⟩ : ∃ t ∈ 𝓝 (fun _ : X => (0 : ℝ)),
      (Subtype.val : {f : X → ℝ // Continuous f} → X → ℝ) ⁻¹' t ⊆ φ ⁻¹' W :=
    (nhds_induced (Subtype.val : {f : X → ℝ // Continuous f} → X → ℝ) linZero ▸ h0 :)
  rw [nhds_pi, Filter.mem_pi'] at ht
  obtain ⟨I, u, hu, hIu⟩ := ht
  have hu' : ∀ i, ∃ δ > 0, Metric.ball (0 : ℝ) δ ⊆ u i := fun i =>
    Metric.mem_nhds_iff.1 (by simpa [linZero] using hu i)
  choose r hr hru using hu'
  obtain ⟨δ, hδ, hδle⟩ := exists_pos_le_finset I hr
  refine ⟨I, δ, hδ, fun f g hfg y hy => ?_⟩
  have hmem : linSub f g ∈ φ ⁻¹' W := by
    apply hts
    apply hIu
    intro i hi
    apply hru i
    simpa [linSub, Real.dist_eq] using (hfg i hi).trans_le (hδle i hi)
  have := hmem y hy
  rwa [hφ.map_sub] at this

end Linear

section Pseudocompact

variable {Y : Type*} [TopologicalSpace Y]

/-- The tent function `t ↦ max 0 (1 - |t|)`, supported in `[-1, 1]` with value `1` at `0`. -/
noncomputable def tent (t : ℝ) : ℝ := max 0 (1 - |t|)

/-- The tent function is continuous. -/
theorem continuous_tent : Continuous tent :=
  continuous_const.max (continuous_const.sub continuous_abs)

/-- The tent function takes the value `1` at `0`. -/
theorem tent_zero : tent 0 = 1 := by simp [tent]

/-- The tent function vanishes outside `(-1, 1)`. -/
theorem abs_lt_one_of_tent_ne_zero {t : ℝ} (h : tent t ≠ 0) : |t| < 1 := by
  by_contra h'
  exact h (max_eq_left (by linarith))

omit [TopologicalSpace Y] in
/-- An unbounded-above function takes values spaced more than `3` apart. -/
theorem exists_spaced (g : Y → ℝ) (hunb : ∀ M, ∃ y, M < g y) :
    ∃ p : ℕ → Y, ∀ m n, m ≠ n → 3 < |g (p m) - g (p n)| := by
  choose q hq using hunb
  let p : ℕ → Y := fun n => Nat.rec (q 0) (fun _ y => q (g y + 3)) n
  have hstep : ∀ n, g (p n) + 3 < g (p (n + 1)) := fun n => hq _
  have hmono : ∀ m n, m < n → g (p m) + 3 < g (p n) := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact hstep m
    | succ n _ ih => linarith [hstep n]
  refine ⟨p, fun m n hmn => ?_⟩
  rcases lt_or_gt_of_ne hmn with h | h
  · have := hmono m n h
    rw [abs_sub_comm, abs_of_pos (by linarith)]
    linarith
  · have := hmono n m h
    rw [abs_of_pos (by linarith)]
    linarith

/-- If the points `a n` are spaced more than `3` apart, at most one tent `tent (s - a n)` is
nonzero at a given `s`. -/
theorem exists_single_index {a : ℕ → ℝ} (ha : ∀ m n, m ≠ n → 3 < |a m - a n|) (s : ℝ) :
    ∃ n₀, ∀ n ≠ n₀, tent (s - a n) = 0 := by
  by_cases h : ∃ n, |s - a n| < 1
  · obtain ⟨n₀, hn₀⟩ := h
    refine ⟨n₀, fun n hn => ?_⟩
    by_contra hne
    obtain ⟨h1, h2⟩ := abs_lt.1 (abs_lt_one_of_tent_ne_zero hne)
    obtain ⟨h3, h4⟩ := abs_lt.1 hn₀
    rcases lt_abs.1 (ha n n₀ hn) with h5 | h5 <;> linarith
  · push Not at h
    exact ⟨0, fun n _ => by_contra fun hne => (h n).not_gt (abs_lt_one_of_tent_ne_zero hne)⟩

/-- The sum `∑ₙ cₙ · tent (g y - a n)` of tents centred at the points `a n`. -/
noncomputable def tentSum (g : Y → ℝ) (a : ℕ → ℝ) (c : ℕ → ℝ) (y : Y) : ℝ :=
  ∑ᶠ n, c n * tent (g y - a n)

omit [TopologicalSpace Y] in
/-- At each point the sum of tents reduces to a single term. -/
theorem tentSum_eq (g : Y → ℝ) {a : ℕ → ℝ} (ha : ∀ m n, m ≠ n → 3 < |a m - a n|) (y : Y) :
    ∃ n₀, ∀ c, tentSum g a c y = c n₀ * tent (g y - a n₀) := by
  obtain ⟨n₀, hn₀⟩ := exists_single_index ha (g y)
  exact ⟨n₀, fun c => finsum_eq_single _ n₀ fun n hn => by simp [hn₀ n hn]⟩

/-- A sum of tents composed with a continuous function is continuous. -/
theorem continuous_tentSum {g : Y → ℝ} (hg : Continuous g) {a : ℕ → ℝ}
    (ha : ∀ m n, m ≠ n → 3 < |a m - a n|) (c : ℕ → ℝ) : Continuous (tentSum g a c) := by
  refine continuous_finsum (fun n => continuous_const.mul
    (continuous_tent.comp (hg.sub continuous_const))) fun y₀ => ?_
  refine ⟨g ⁻¹' Metric.ball (g y₀) (1 / 2),
    hg.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num)), ?_⟩
  refine Set.Subsingleton.finite fun m hm n hn => ?_
  obtain ⟨y₁, hy₁s, hy₁⟩ := hm
  obtain ⟨y₂, hy₂s, hy₂⟩ := hn
  by_contra hmn
  rw [Function.mem_support] at hy₁s hy₂s
  obtain ⟨h1, h2⟩ := abs_lt.1 (abs_lt_one_of_tent_ne_zero (right_ne_zero_of_mul hy₁s))
  obtain ⟨h3, h4⟩ := abs_lt.1 (abs_lt_one_of_tent_ne_zero (right_ne_zero_of_mul hy₂s))
  rw [mem_preimage, Metric.mem_ball, Real.dist_eq] at hy₁ hy₂
  obtain ⟨h5, h6⟩ := abs_lt.1 hy₁
  obtain ⟨h7, h8⟩ := abs_lt.1 hy₂
  rcases lt_abs.1 (ha m n hmn) with h9 | h9 <;> linarith

omit [TopologicalSpace Y] in
/-- Each value of a sum of tents depends continuously on the coefficients. -/
theorem continuous_tentSum_apply (g : Y → ℝ) {a : ℕ → ℝ} (ha : ∀ m n, m ≠ n → 3 < |a m - a n|)
    (y : Y) : Continuous fun c => tentSum g a c y := by
  obtain ⟨n₀, hn₀⟩ := tentSum_eq g ha y
  simp_rw [hn₀]
  exact (continuous_apply n₀).mul continuous_const

/-- Pseudocompactness is preserved by linear homeomorphisms of function spaces: if `X` is
pseudocompact and `l`-equivalent to `Y`, then `Y` is pseudocompact. -/
theorem pseudocompactSpace_of_lEquivalent {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [PseudocompactSpace X] (h : LEquivalent X Y) :
    PseudocompactSpace Y := by
  obtain ⟨h, hl⟩ := h
  have hlin : IsLinearCp h.toEquiv := hl
  have hlin' : IsLinearCp h.toEquiv.symm := hlin.symm
  have key : ∀ g : Y → ℝ, Continuous g → ∃ M, ∀ y, g y ≤ M := by
    intro g hg
    by_contra hcon
    push Not at hcon
    obtain ⟨p, hp⟩ := exists_spaced g hcon
    set a : ℕ → ℝ := fun n => g (p n) with ha_def
    have ha : ∀ m n, m ≠ n → 3 < |a m - a n| := hp
    let Φ : (ℕ → ℝ) → {f : Y → ℝ // Continuous f} := fun c =>
      ⟨tentSum g a c, continuous_tentSum hg ha c⟩
    have hΦc : Continuous Φ :=
      (continuous_pi fun y => continuous_tentSum_apply g ha y).subtype_mk _
    let Ψ : (ℕ → ℝ) → {f : X → ℝ // Continuous f} := fun c => h.toEquiv.symm (Φ c)
    have hΨx : ∀ x, Continuous fun c => (Ψ c).val x := fun x =>
      (continuous_apply x).comp (continuous_subtypeVal.comp (h.symm.continuous.comp hΦc))
    have hbdd : ∀ c, ∃ M : ℕ, ∀ x, |(Ψ c).val x| ≤ M := by
      intro c
      obtain ⟨⟨A, hA⟩, ⟨B, hB⟩⟩ :=
        PseudocompactSpace.bddAbove_and_bddBelow_range (X := X) ⟨(Ψ c).val, (Ψ c).property⟩
      obtain ⟨M, hM⟩ := exists_nat_ge (max A (-B))
      refine ⟨M, fun x => abs_le.2 ⟨?_, ?_⟩⟩
      · have := hB ⟨x, rfl⟩
        simp only [ContinuousMap.coe_mk] at this
        linarith [le_max_right A (-B)]
      · have := hA ⟨x, rfl⟩
        simp only [ContinuousMap.coe_mk] at this
        linarith [le_max_left A (-B)]
    let Fm : ℕ → Set (ℕ → ℝ) := fun M => {c | ∀ x, |(Ψ c).val x| ≤ M}
    have hFc : ∀ M, IsClosed (Fm M) := fun M => by
      have : Fm M = ⋂ x, {c | |(Ψ c).val x| ≤ M} := by ext; simp [Fm]
      rw [this]
      exact isClosed_iInter fun x => isClosed_le (continuous_abs.comp (hΨx x)) continuous_const
    have hU : ⋃ M, Fm M = univ := eq_univ_of_forall fun c => mem_iUnion.2 (hbdd c)
    obtain ⟨M, c₀, hc₀⟩ := nonempty_interior_of_iUnion_of_closed hFc hU
    have hnhds : interior (Fm M) ∈ 𝓝 c₀ := isOpen_interior.mem_nhds hc₀
    rw [nhds_pi, Filter.mem_pi'] at hnhds
    obtain ⟨I, t, ht, hIt⟩ := hnhds
    obtain ⟨N, hN⟩ := Infinite.exists_notMem_finset I
    have hin : ∀ s : ℝ, Function.update c₀ N s ∈ Fm M := fun s =>
      interior_subset (hIt fun i hi => by
        rw [Function.update_of_ne (fun hiN : i = N => hN (hiN ▸ hi))]
        exact mem_of_mem_nhds (ht i))
    let e : ℕ → ℝ := Pi.single N 1
    have hlinΦ : ∀ s, Φ (Function.update c₀ N s) = linAdd (Φ c₀) (linSmul (s - c₀ N) (Φ e)) := by
      intro s
      refine cp_ext fun y => ?_
      obtain ⟨n₀, hn₀⟩ := tentSum_eq g ha y
      change tentSum g a _ y = tentSum g a c₀ y + (s - c₀ N) * tentSum g a e y
      rw [hn₀, hn₀, hn₀]
      by_cases hn : n₀ = N
      · subst hn
        simp [e]
        ring
      · simp [e, hn]
    have hΨe : ∀ x, (Ψ e).val x = 0 := by
      intro x
      by_contra hv
      set v := (Ψ e).val x
      have hupd := hin (c₀ N + (2 * M + 1) / v) x
      have hc := interior_subset hc₀ x
      have hsplit : (Ψ (Function.update c₀ N (c₀ N + (2 * M + 1) / v))).val x =
          (Ψ c₀).val x + (2 * M + 1) := by
        change (h.toEquiv.symm (Φ _)).val x = _
        rw [hlinΦ, hlin'.1, hlin'.2]
        congr 1
        field_simp
        ring
      rw [hsplit] at hupd
      obtain ⟨h1, h2⟩ := abs_le.1 hupd
      obtain ⟨h3, h4⟩ := abs_le.1 hc
      linarith
    have hΦe : Φ e = linZero := by
      have h0 : h.toEquiv.symm (Φ e) = linZero := cp_ext hΨe
      rw [← hlin.map_zero, ← h0, Equiv.apply_symm_apply]
    have h1 : (Φ e).val (p N) = 1 := by
      change ∑ᶠ n, e n * tent (g (p N) - a n) = 1
      rw [finsum_eq_single _ N fun n hn => by simp [e, hn]]
      simp [e, a, tent_zero]
    rw [hΦe] at h1
    simp [linZero] at h1
  refine ⟨fun f => ⟨?_, ?_⟩⟩
  · obtain ⟨M, hM⟩ := key f f.continuous
    exact ⟨M, by rintro _ ⟨y, rfl⟩; exact hM y⟩
  · obtain ⟨M, hM⟩ := key (fun y => -f y) f.continuous.neg
    refine ⟨-M, ?_⟩
    rintro _ ⟨y, rfl⟩
    have := hM y
    linarith

end Pseudocompact

end TopologyByExample.CpLinear

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.LongCycles
section _Consolidated_003

/-!
# Long cycles on second countable totally separated spaces

Consider an uncountable homogeneous space with a countable base. Choose maps hᵧ
carrying a fixed point x to each y. For a basic neighbourhood B of y, record basic
open sets D and E with y ∈ D ⊆ hᵧ(E) ⊆ B. There is a point p for which every
neighbourhood contains infinitely many points sharing any finite part of its record.

Total separation gives a descending sequence of clopen neighbourhoods meeting
only at p. We choose them so that each successive difference contains many
points with matching records. Inside a difference, permute disjoint clopen
copies of one neighbourhood of x by the maps h_z ∘ hᵧ⁻¹. The matching records
ensure continuity at p in both directions. Using longer and longer cycles
gives a homeomorphism of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

namespace LongCycles

variable {X : Type*} [TopologicalSpace X]

private theorem matching [Uncountable X] (B : ℕ → Set X)
    (hb : IsTopologicalBasis (range B)) (code : ℕ → X → ℕ × ℕ) :
    ∃ p : X, ∀ n : ℕ, ∀ U ∈ 𝓝 p,
      {y | y ∈ U ∧ ∀ i ≤ n, code i y = code i p}.Infinite := by
  let cell (n j : ℕ) (c : Fin (n + 1) → ℕ × ℕ) :=
    {y | y ∈ B j ∧ ∀ i : Fin (n + 1), code i y = c i}
  let small (s : Set X) := {y | y ∈ s ∧ s.Finite}
  have sm (s : Set X) : (small s).Countable := by
    by_cases h : s.Finite
    · exact h.countable.mono fun _ hy ↦ hy.1
    · simp [small, h]
  have hc : (⋃ n, ⋃ j, ⋃ c, small (cell n j c)).Countable :=
    countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ sm _
  obtain ⟨p, _, hp⟩ := not_subset.mp (fun h ↦ not_countable_univ (hc.mono h))
  refine ⟨p, fun n U hU hn ↦ hp ?_⟩
  obtain ⟨_, ⟨j, rfl⟩, hj, hsub⟩ := hb.mem_nhds_iff.mp hU
  refine mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨j, mem_iUnion.mpr
    ⟨fun i ↦ code i p, ⟨hj, fun _ ↦ rfl⟩, hn.subset ?_⟩⟩⟩
  exact fun _ hy ↦ ⟨hsub hy.1, fun i hi ↦ hy.2 ⟨i, Nat.lt_succ_of_le hi⟩⟩

private theorem controls [Uncountable X] (B : ℕ → Set X)
    (hb : IsTopologicalBasis (range B)) (x : X) (h : X → X ≃ₜ X) (hx : ∀ y, h y x = y) :
    ∃ (p : X) (S : ℕ → Set X) (D : ℕ → Set X),
      (∀ n, ∀ U ∈ 𝓝 p, (U ∩ S n).Infinite) ∧
      (∀ i, p ∈ B i → D i ∈ 𝓝 p) ∧
      ∀ n i, i ≤ n → p ∈ B i → ∀ y ∈ S n, ∀ z ∈ S n,
        ∀ w ∈ D i, h z ((h y).symm w) ∈ B i := by
  have pick (i : ℕ) (y : X) : ∃ c : ℕ × ℕ, y ∈ B i →
      y ∈ B c.1 ∧ MapsTo (h y).symm (B c.1) (B c.2) ∧ MapsTo (h y) (B c.2) (B i) := by
    by_cases hy : y ∈ B i
    · have hv := (hb.isOpen (mem_range_self i)).mem_nhds hy
      obtain ⟨_, ⟨k, rfl⟩, hk, hk'⟩ := hb.mem_nhds_iff.mp
        ((h y).continuous.continuousAt (x := x) (by rwa [hx]))
      obtain ⟨_, ⟨j, rfl⟩, hj, hj'⟩ := hb.mem_nhds_iff.mp
        ((h y).symm.continuous.continuousAt (x := y)
          (by rw [(h y).symm_apply_eq.mpr (hx y).symm]
              exact (hb.isOpen (mem_range_self k)).mem_nhds hk))
      exact ⟨(j, k), fun _ ↦ ⟨hj, hj', hk'⟩⟩
    exact ⟨(0, 0), fun h ↦ (hy h).elim⟩
  choose c hc using pick
  obtain ⟨p, hp⟩ := matching B hb c
  let T (n : ℕ) := {y | ∀ i ≤ n, c i y = c i p ∧ (p ∈ B i → y ∈ B i)}
  refine ⟨p, T, fun i ↦ B (c i p).1, ?_, ?_, ?_⟩
  · intro n U hU
    have H : ∀ᶠ y in 𝓝 p, ∀ i ∈ Iic n, p ∈ B i → y ∈ B i := by
      apply (eventually_all_finite (finite_Iic n)).mpr
      intro i _
      by_cases hpi : p ∈ B i
      · filter_upwards [(hb.isOpen (mem_range_self i)).mem_nhds hpi] with _ hy _
        exact hy
      exact Eventually.of_forall fun _ hh ↦ (hpi hh).elim
    refine Set.Infinite.mono ?_ (hp n (U ∩ {y | ∀ i ∈ Iic n, p ∈ B i → y ∈ B i}) (inter_mem hU H))
    exact fun _ hy ↦ ⟨hy.1.1, fun i hi ↦ ⟨hy.2 i hi, hy.1.2 i hi⟩⟩
  · intro i hi
    exact (hb.isOpen (mem_range_self _)).mem_nhds (hc i p hi).1
  intro n i hi hpi y hy z hz w hw
  have hy' := hc i y ((hy i hi).2 hpi)
  have hz' := hc i z ((hz i hi).2 hpi)
  rw [(hy i hi).1] at hy'
  rw [(hz i hi).1] at hz'
  exact hz'.2.2 (hy'.2.1 hw)

section Permute

variable {ι : Type*} (f : ι → X ≃ₜ X) (A : Set X)

private def act (σ : Equiv.Perm ι) (y : X) : X :=
  open Classical in
  if h : ∃ i, (f i).symm y ∈ A then f (σ h.choose) ((f h.choose).symm y) else y

variable {f A}

private theorem act_apply (hd : Pairwise (Disjoint on fun i ↦ (f i).symm ⁻¹' A))
    (σ : Equiv.Perm ι) (i : ι) {y : X} (hy : (f i).symm y ∈ A) :
    act f A σ y = f (σ i) ((f i).symm y) := by
  have he : ∃ j, (f j).symm y ∈ A := ⟨i, hy⟩
  have eq : he.choose = i := by
    by_contra h
    exact disjoint_left.mp (hd h) (show y ∈ (f he.choose).symm ⁻¹' A from he.choose_spec) hy
  rw [act, dite_eq_left he, eq]

private theorem act_inverse (hd : Pairwise (Disjoint on fun i ↦ (f i).symm ⁻¹' A))
    (σ : Equiv.Perm ι) : LeftInverse (act f A σ.symm) (act f A σ) := by
  intro y
  by_cases he : ∃ j, (f j).symm y ∈ A
  · obtain ⟨i, hi⟩ := he
    rw [act_apply hd σ i hi, act_apply hd σ.symm (σ i) (by simpa using hi)]
    simp
  simp [act, he]

variable [Finite ι]

private theorem act_cont {A : Set X} (ha : IsClopen A)
    (hd : Pairwise (Disjoint on fun i ↦ (f i).symm ⁻¹' A))
    (σ : Equiv.Perm ι) : Continuous (act f A σ) := by
  have ho (i : ι) := ha.preimage (f i).symm.continuous
  refine continuous_iff_continuousAt.mpr fun y ↦ ?_
  by_cases he : ∃ j, (f j).symm y ∈ A
  · obtain ⟨i, hi⟩ := he
    apply ((f (σ i)).continuous.comp (f i).symm.continuous).continuousAt.congr
    filter_upwards [(ho i).isOpen.mem_nhds (x := y) hi] with z hz
    exact (act_apply hd σ i hz).symm
  apply continuous_id.continuousAt.congr
  filter_upwards [(isClopen_iUnion_of_finite ho).compl.isOpen.mem_nhds (x := y)
    (fun h ↦ he (mem_iUnion.mp h))] with z hz
  have hn : ¬ ∃ i, (f i).symm z ∈ A := fun h ↦ hz (mem_iUnion.mpr h)
  simp [act, hn]

private def permute (ha : IsClopen A)
    (hd : Pairwise (Disjoint on fun i ↦ (f i).symm ⁻¹' A))
    (σ : Equiv.Perm ι) : X ≃ₜ X where
  toFun := act f A σ
  invFun := act f A σ.symm
  left_inv := act_inverse hd σ
  right_inv := act_inverse hd σ.symm
  continuous_toFun := act_cont ha hd σ
  continuous_invFun := act_cont ha hd σ.symm

end Permute

private theorem separate [TotallySeparatedSpace X] {ι : Type} [Finite ι]
    (f : ι → X ≃ₜ X) (x : X) (hinj : Injective fun i ↦ f i x) (U : Set X)
    (hu : IsClopen U) (hx : ∀ i, f i x ∈ U) :
    ∃ A, IsClopen A ∧ x ∈ A ∧ Pairwise (Disjoint on fun i ↦ (f i).symm ⁻¹' A) ∧
      ∀ i, (f i).symm ⁻¹' A ⊆ U := by
  have cut (i j : ι) : ∃ C, IsClopen C ∧ x ∈ C ∧
      (i ≠ j → ∀ y ∈ C, ∀ z ∈ C, f i y ≠ f j z) := by
    by_cases h : i = j
    · exact ⟨univ, isClopen_univ, mem_univ _, fun hn ↦ (hn h).elim⟩
    obtain ⟨D, hd, hi, hj⟩ := exists_isClopen_of_totally_separated (hinj.ne h)
    refine ⟨f i ⁻¹' D ∩ f j ⁻¹' Dᶜ,
      (hd.preimage (f i).continuous).inter (hd.compl.preimage (f j).continuous),
      ⟨hi, hj⟩, fun _ y hy z hz he ↦ hz.2 ?_⟩
    exact he ▸ (show f i y ∈ D from hy.1)
  choose C hc hxC hsep using cut
  let A := (⋂ i, f i ⁻¹' U) ∩ ⋂ i, ⋂ j, C i j
  have ha : IsClopen A :=
    (isClopen_iInter_of_finite fun i ↦ hu.preimage (f i).continuous).inter
      (isClopen_iInter_of_finite fun i ↦ isClopen_iInter_of_finite (hc i))
  refine ⟨A, ha, ⟨mem_iInter.mpr hx, mem_iInter₂.mpr hxC⟩, ?_, ?_⟩
  · intro i j hij
    refine disjoint_left.mpr fun y hi hj ↦ ?_
    exact hsep i j hij _ (mem_iInter₂.mp hi.2 i j) _ (mem_iInter₂.mp hj.2 i j)
      (by simp)
  · intro i y hy
    have hm : f i ((f i).symm y) ∈ U := mem_iInter.mp hy.1 i
    rwa [Homeomorph.apply_symm_apply] at hm

private theorem cycle [TotallySeparatedSpace X] (p x : X) (n : ℕ) (U S : Set X)
    (hu : IsClopen U) (hs : (U ∩ S).Infinite)
    (h : X → X ≃ₜ X) (hx : ∀ y, h y x = y) :
    ∃ (V : Set X) (e : X ≃ₜ X), IsClopen V ∧ p ∉ V ∧ V ⊆ U ∧
      (∀ y ∉ V, e y = y) ∧ (∃ y ∈ V, 0 < n → e^[n] y ≠ y) ∧
      ∀ y ∈ V, ∃ a ∈ S, ∃ b ∈ S, ∃ w, y = h a w ∧ e y = h b w := by
  let v := (hs.sdiff (finite_singleton p)).natEmbedding _
  let a (i : Fin (n + 1)) := (v i).val
  let f (i : Fin (n + 1)) := h (a i)
  have hmem (i : Fin (n + 1)) : a i ∈ (U ∩ S) \ {p} := (v i).property
  have hfx (i : Fin (n + 1)) : f i x = a i := hx _
  have hinj : Injective fun i ↦ f i x := by
    intro i j hij
    change f i x = f j x at hij
    rw [hfx i, hfx j] at hij
    exact Fin.ext (v.injective (Subtype.ext hij))
  have avoid (i : Fin (n + 1)) : ∃ C, IsClopen C ∧ a i ∈ C ∧ p ∉ C :=
    exists_isClopen_of_totally_separated (show a i ≠ p from (hmem i).2)
  choose C hc hac hpc using avoid
  let R := U ∩ ⋃ i, C i
  have hr : IsClopen R := hu.inter (isClopen_iUnion_of_finite hc)
  obtain ⟨A, ha, hxa, hd, hsub⟩ := separate f x hinj R hr fun i ↦ by
    rw [hfx]
    exact ⟨(hmem i).1.1, mem_iUnion.mpr ⟨i, hac i⟩⟩
  let V := ⋃ i, (f i).symm ⁻¹' A
  have hv : IsClopen V := isClopen_iUnion_of_finite fun i ↦ ha.preimage (f i).symm.continuous
  have hvr : V ⊆ R := iUnion_subset hsub
  let σ := finRotate (n + 1)
  let e := permute ha hd σ
  have he (i : Fin (n + 1)) {y : X} (hy : (f i).symm y ∈ A) :
      e y = f (σ i) ((f i).symm y) := act_apply hd σ i hy
  refine ⟨V, e, hv, ?_, hvr.trans inter_subset_left, ?_, ?_, ?_⟩
  · intro hp
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hvr hp).2
    exact hpc i hi
  · intro y hy
    have hn : ¬ ∃ i, (f i).symm y ∈ A := fun h ↦ hy (mem_iUnion.mpr h)
    change act f A σ y = y
    simp [act, hn]
  · refine ⟨f 0 x, mem_iUnion.mpr ⟨0, by simpa using hxa⟩, fun hn ↦ ?_⟩
    have step (k : ℕ) (hk : k ≤ n) : e^[k] (f 0 x) = f ⟨k, by omega⟩ x := by
      induction k with
      | zero => rfl
      | succ k ih =>
        rw [iterate_succ_apply', ih (by omega), he ⟨k, by omega⟩ (by simpa using hxa),
          Homeomorph.symm_apply_apply, show σ ⟨k, by omega⟩ = ⟨k+1, by omega⟩ from
            finRotate_of_lt hk]
    rw [step n le_rfl]
    exact hinj.ne (by intro h; have := congrArg Fin.val h; simp at this; omega)
  · intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact ⟨a i, (hmem i).1.2, a (σ i), (hmem (σ i)).1.2, (f i).symm y,
      ((f i).apply_symm_apply y).symm, he i hi⟩

section Glue

variable {V : ℕ → Set X} {e : ℕ → X ≃ₜ X}

private def glue (V : ℕ → Set X) (e : ℕ → X ≃ₜ X) (x : X) : X :=
  open Classical in
  if h : ∃ n, x ∈ V n then e h.choose x else x

private theorem glue_apply (hd : Pairwise (Disjoint on V)) (e : ℕ → X ≃ₜ X)
    {n : ℕ} {x : X} (hx : x ∈ V n) : glue V e x = e n x := by
  have h : ∃ n, x ∈ V n := ⟨n, hx⟩
  have eq : h.choose = n := by
    by_contra hn
    exact disjoint_left.mp (hd hn) h.choose_spec hx
  rw [glue, dite_eq_left h, eq]

private theorem preserves (hs : ∀ n x, x ∉ V n → e n x = x)
    (n : ℕ) : MapsTo (e n) (V n) (V n) := by
  intro x hx
  by_contra hn
  exact hn (((e n).injective (hs n _ hn)).symm ▸ hx)

private theorem glue_inverse (hd : Pairwise (Disjoint on V))
    (hs : ∀ n x, x ∉ V n → e n x = x) :
    LeftInverse (glue V fun n ↦ (e n).symm) (glue V e) := by
  intro x
  by_cases h : ∃ n, x ∈ V n
  · obtain ⟨n, hx⟩ := h
    rw [glue_apply hd e hx, glue_apply hd _ (preserves hs n hx)]
    exact (e n).symm_apply_apply x
  simp [glue, h]

private theorem glue_cont (hd : Pairwise (Disjoint on V)) (hv : ∀ n, IsClopen (V n))
    (hc : ∀ q : X, ∀ U ∈ 𝓝 q, ∃ D ∈ 𝓝 q, ∀ᶠ n in atTop, MapsTo (e n) D U) :
    Continuous (glue V e) := by
  refine continuous_iff_continuousAt.mpr fun q ↦ ?_
  by_cases h : ∃ n, q ∈ V n
  · obtain ⟨n, hq⟩ := h
    apply (e n).continuous.continuousAt.congr
    filter_upwards [(hv n).isOpen.mem_nhds hq] with y hy
    exact (glue_apply hd e hy).symm
  rw [ContinuousAt, show glue V e q = q by simp [glue, h]]
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨D, hD, htail⟩ := hc q U hu
  obtain ⟨N, hN⟩ := eventually_atTop.mp htail
  have head : ∀ᶠ y in 𝓝 q, ∀ n ∈ Iio N, y ∉ V n :=
    (eventually_all_finite (finite_Iio N)).mpr fun n _ ↦
      (hv n).compl.isOpen.mem_nhds (fun hx ↦ h ⟨n, hx⟩)
  filter_upwards [head, hD, hu] with y hy hyd hyu
  change glue V e y ∈ U
  by_cases he : ∃ n, y ∈ V n
  · obtain ⟨n, hn⟩ := he
    rw [glue_apply hd e hn]
    exact hN n (le_of_not_gt fun hlt ↦ hy n hlt hn) hyd
  simpa [glue, he] using hyu

private theorem contradiction [TorsionHomeomorphismGroup X]
    (hd : Pairwise (Disjoint on V)) (hv : ∀ n, IsClopen (V n))
    (hs : ∀ n x, x ∉ V n → e n x = x)
    (hl : ∀ n, ∃ y ∈ V n, 0 < n → (e n)^[n] y ≠ y)
    (hc : ∀ q : X, ∀ U ∈ 𝓝 q, ∃ D ∈ 𝓝 q, ∀ᶠ n in atTop,
      MapsTo (e n) D U ∧ MapsTo (e n).symm D U) : False := by
  have hs' : ∀ n x, x ∉ V n → (e n).symm x = x :=
    fun n x hx ↦ (e n).symm_apply_eq.mpr (hs n x hx).symm
  choose D hD hmap using hc
  let F : X ≃ₜ X :=
    { toFun := glue V e
      invFun := glue V fun n ↦ (e n).symm
      left_inv := glue_inverse hd hs
      right_inv := glue_inverse hd (e := fun n ↦ (e n).symm) hs'
      continuous_toFun := glue_cont hd hv fun q U h ↦
        ⟨D q U h, hD q U h, (hmap q U h).mono fun _ hn ↦ hn.1⟩
      continuous_invFun := glue_cont hd hv fun q U h ↦
        ⟨D q U h, hD q U h, (hmap q U h).mono fun _ hn ↦ hn.2⟩ }
  obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out F
  obtain ⟨y, hy, hy'⟩ := hl n
  have same (i : ℕ) : F^[i] y = (e n)^[i] y := by
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [iterate_succ_apply', ih, iterate_succ_apply']
      exact glue_apply hd e ((preserves hs n).iterate i hy)
  exact hy' hn ((same n).symm.trans (congrFun he y))

end Glue

/-- Second countability and total separation force a homogeneous space with
a torsion homeomorphism group to be countable. -/
theorem countable_of_torsion [SecondCountableTopology X] [HomogeneousSpace X]
    [TotallySeparatedSpace X] [TorsionHomeomorphismGroup X] : Countable X := by
  classical
  by_contra hn
  have : Uncountable X := ⟨hn⟩
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨b, hc, _, hb⟩ := exists_countable_basis X
  obtain ⟨U, hu, _⟩ := hb.mem_nhds_iff.mp (univ_mem (f := 𝓝 x))
  obtain ⟨B, rfl⟩ := hc.exists_eq_range ⟨U, hu⟩
  choose h hx using HomogeneousSpace.out x
  obtain ⟨p, S, D, hs, hD, ctrl⟩ := controls B hb x h hx
  -- Countably many clopen cuts suffice to separate p from all other points.
  let C := {U : Set X // IsClopen U ∧ p ∈ U}
  have pick (i : ℕ) : ∃ W : C, (∃ V : C, Disjoint (B i) V.val) → Disjoint (B i) W.val := by
    by_cases h : ∃ V : C, Disjoint (B i) V.val
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    exact ⟨⟨univ, isClopen_univ, mem_univ _⟩, fun he ↦ (h he).elim⟩
  choose W hW using pick
  have avoid (q : X) (hq : q ≠ p) : ∃ i, q ∉ (W i).val := by
    obtain ⟨A, ha, hqA, hpA⟩ := exists_isClopen_of_totally_separated hq
    obtain ⟨_, ⟨i, rfl⟩, hi, hiA⟩ := hb.mem_nhds_iff.mp (ha.isOpen.mem_nhds hqA)
    have hd := hW i ⟨⟨Aᶜ, ha.compl, hpA⟩, disjoint_left.mpr fun _ hy hz ↦ hz (hiA hy)⟩
    exact ⟨i, fun hm ↦ disjoint_left.mp hd hi hm⟩
  -- At step n cut out the support of the new cycle and enforce the nth clopen cut.
  choose V e hv hpv hsub hfix hlong hact using fun n (R : C) ↦
    cycle p x n R.val (S n) R.property.1
      (hs n R.val (R.property.1.isOpen.mem_nhds R.property.2)) h hx
  let step (n : ℕ) (R : C) : C :=
    ⟨R.val ∩ (W n).val ∩ (V n R)ᶜ,
      (R.property.1.inter (W n).property.1).inter (hv n R).compl,
      ⟨R.property.2, (W n).property.2⟩, hpv n R⟩
  let R : ℕ → C := Nat.rec ⟨univ, isClopen_univ, mem_univ _⟩ step
  have ha : Antitone fun n ↦ (R n).val := antitone_nat_of_succ_le fun _ _ hy ↦ hy.1.1
  have sep {i j : ℕ} (hij : i < j) : Disjoint (V i (R i)) (V j (R j)) := by
    refine disjoint_left.mpr fun y hi hj ↦ ?_
    have hy : y ∈ (R (i + 1)).val := ha hij (hsub j (R j) hj)
    exact hy.2 hi
  have hd : Pairwise (Disjoint on fun n ↦ V n (R n)) :=
    fun _ _ hij ↦ (lt_or_gt_of_ne hij).elim sep (fun h ↦ (sep h).symm)
  refine contradiction hd (fun n ↦ hv n (R n))
    (e := fun n ↦ e n (R n)) (fun n ↦ hfix n (R n)) (fun n ↦ hlong n (R n)) ?_
  intro q U hu
  by_cases hq : q = p
  · subst q
    obtain ⟨_, ⟨i, rfl⟩, hi, hiU⟩ := hb.mem_nhds_iff.mp hu
    refine ⟨D i ∩ U, inter_mem (hD i hi) hu, ?_⟩
    filter_upwards [eventually_ge_atTop i] with n hn
    have both (y : X) : (y ∈ D i ∩ U → e n (R n) y ∈ U) ∧
        (e n (R n) y ∈ D i ∩ U → y ∈ U) := by
      by_cases hy : y ∈ V n (R n)
      · obtain ⟨a, ha, b, hb, w, rfl, he⟩ := hact n (R n) y hy
        rw [he]
        exact ⟨fun h' ↦ hiU (by simpa using ctrl n i hn hi a ha b hb _ h'.1),
          fun h' ↦ hiU (by simpa using ctrl n i hn hi b hb a ha _ h'.1)⟩
      rw [hfix n (R n) y hy]
      exact ⟨And.right, And.right⟩
    exact ⟨fun {y} hy ↦ (both y).1 hy, fun {y} hy ↦
      (both ((e n (R n)).symm y)).2 (by simpa using hy)⟩
  obtain ⟨i, hi⟩ := avoid q hq
  refine ⟨U ∩ (W i).valᶜ, inter_mem hu ((W i).property.1.compl.isOpen.mem_nhds hi), ?_⟩
  filter_upwards [eventually_ge_atTop (i + 1)] with n hn
  have fix (y : X) (hy : y ∈ U ∩ (W i).valᶜ) : e n (R n) y = y := by
    apply hfix
    intro he
    have hm : y ∈ (R (i + 1)).val := ha hn (hsub n (R n) he)
    exact hy.2 hm.1.2
  exact ⟨fun {y} hy ↦ (fix y hy).symm ▸ hy.1, fun {y} hy ↦
    ((e n (R n)).symm_apply_eq.mpr (fix y hy).symm).symm ▸ hy.1⟩

end LongCycles

variable {X : Type*} [TopologicalSpace X]

/-- A separable metrizable homogeneous totally separated space with torsion
homeomorphism group is countable, hence strongly locally homogeneous. -/
theorem slh_of_separable_metrizable_totallySeparated_torsion [MetrizableSpace X]
    [SeparableSpace X] [TotallySeparatedSpace X] [HomogeneousSpace X]
    [TorsionHomeomorphismGroup X] : StronglyLocallyHomogeneousSpace X := by
  let := metrizableSpaceMetric X
  have : Countable X := LongCycles.countable_of_torsion
  exact
    OpenProblems.Solutions.ClopenTranslationSwap.stronglyLocallyHomogeneousSpace_of_zeroDimensional
      HomogeneousSpace.out

/-- A disconnected separable metrizable strongly 2-homogeneous space with torsion homeomorphism
group is strongly locally homogeneous. -/
theorem slh_of_stronglyTwoHomogeneous_separable_metrizable_torsion_not_connected
    [MetrizableSpace X] [SeparableSpace X] [StronglyTwoHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] (hd : ¬ PreconnectedSpace X) :
    StronglyLocallyHomogeneousSpace X := by
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  exact slh_of_separable_metrizable_totallySeparated_torsion

end TopologyByExample.HomeoGroups

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.OmegaEnumeration
section _Consolidated_004

/-!
# Countable subfamilies of omega covers

In a second-countable space, finite unions of members of a fixed countable
basis give countably many finite-set neighbourhoods. Choosing one cover
member above each eligible finite union produces a countable omega subcover.
This bridges arbitrary cover families to enumerated open-cover constructions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u} [TopologicalSpace X] [SecondCountableTopology X]

/-- An open omega cover has a countable enumerated omega subcover. -/
theorem exists_omegaCover_enumeration {𝒰 : Set (Set X)} (ho : IsOpenCover 𝒰)
    (hω : IsOmegaCover 𝒰) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ ∀ F : Finset X, ∃ n, (↑F : Set X) ⊆ U n := by
  classical
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis X
  let : Countable B := hBc.to_subtype
  let unionBasis : Finset B → Set X := fun F ↦ ⋃ b ∈ F, (b : Set X)
  let I := {F : Finset B // ∃ U ∈ 𝒰, unionBasis F ⊆ U}
  have he (i : I) : ∃ U ∈ 𝒰, unionBasis i.val ⊆ U := i.property
  choose U hU hiU using he
  have hfinite : ∀ F : Finset X, ∃ i : I, (↑F : Set X) ⊆ U i := by
    intro F
    obtain ⟨V, hV, hFV⟩ := hω.finite_subset F
    have hx : ∀ x : F, ∃ b ∈ B, x.val ∈ b ∧ b ⊆ V :=
      fun x ↦ hB.exists_subset_of_mem_open (hFV x.property) (ho.isOpen V hV)
    choose b hb hxb hbV using hx
    let G : Finset B := Finset.univ.image (fun x : F ↦ (⟨b x, hb x⟩ : B))
    have hG : unionBasis G ⊆ V := by
      intro y hy
      obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp hy
      obtain ⟨x, _, hxz⟩ := Finset.mem_image.mp hz
      subst z
      exact hbV x hyz
    let i : I := ⟨G, V, hV, hG⟩
    refine ⟨i, ?_⟩
    intro x hxF
    apply hiU i
    exact mem_iUnion₂.mpr ⟨⟨b ⟨x, hxF⟩, hb ⟨x, hxF⟩⟩,
      Finset.mem_image.mpr ⟨⟨x, hxF⟩, Finset.mem_univ _, rfl⟩, hxb ⟨x, hxF⟩⟩
  let : Nonempty I := ⟨(hfinite ∅).choose⟩
  obtain ⟨e, he⟩ := exists_surjective_nat I
  refine ⟨U ∘ e, fun n ↦ hU (e n), ?_⟩
  intro F
  obtain ⟨i, hi⟩ := hfinite F
  obtain ⟨n, hn⟩ := he i
  exact ⟨n, by simpa only [Function.comp_apply, hn] using hi⟩

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.OmegaIncidenceFactor
section _Consolidated_005

/-!
# A nonseparable compact factor with Boolean homeomorphism group

The distinct spectra of the axes force sharp transitivity. This supplies
a compact uncountable factor for which every proper closed set is countable,
so homeomorphisms split off the factor in products with countable
hyperconnected T₁ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.Spaces.Incidence.OmegaFactor

open Axes.Omega HomeoGroups

/-- The nonseparable compact incidence space on the restricted product of Boolean groups. -/
abbrev X := AxisChain.Point chain

instance sharp : UniquelyHomogeneousSpace X := AxisChain.sharpY chain

instance comm : AbelianHomeomorphismGroup X where
  out f g := by
    obtain ⟨a, ha⟩ := AxisChain.shiftY chain f
    obtain ⟨b, hb⟩ := AxisChain.shiftY chain g
    apply Homeomorph.ext
    intro x
    change g (f x) = f (g x)
    rw [hb, ha, ha, hb]
    change b * (a * AxisChain.val chain x) = a * (b * AxisChain.val chain x)
    rw [← mul_assoc, ← mul_assoc, Axes.Omega.comm b a]

instance bi : BihomogeneousSpace X where
  out x y := by
    let a := AxisChain.val chain y * (AxisChain.val chain x)⁻¹
    have h : AxisChain.val chain y = a * AxisChain.val chain x :=
      (inv_mul_cancel_right _ _).symm
    refine ⟨AxisChain.leftY chain a, h.symm, ?_⟩
    change a * AxisChain.val chain y = AxisChain.val chain x
    rw [h, ← mul_assoc, ← sq, show a ^ 2 = 1 by
      simpa only [sq, Axes.Omega.inv a] using inv_mul_cancel a, one_mul]

instance torsionX : TorsionHomeomorphismGroup X := bihomogeneous_abelian_torsion

/-- All proper closed subsets of the first factor are countable. -/
theorem split (Y : Type) [TopologicalSpace Y] [T1Space Y] [Countable Y]
    [PreirreducibleSpace Y] [Nonempty Y] : SplitsProduct X Y :=
  splits_of_countable_closed fun _ ↦ AxisChain.closed_countable chain

end TopologyByExample.Spaces.Incidence.OmegaFactor

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.OrdinalBlocks
section _Consolidated_006

/-!
# Countable blocks in the first uncountable ordinal

Every countable ordinal has a unique expression `ω * α + p` with `p` finite.
This identifies the block coordinates of the Nyikos recursion with its original
ordinal-strip carrier, rather than replacing that carrier by an unrelated model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal Ordinal

namespace TopologyByExample.OrdinalCombinatorics

/-- The ordinal at finite position `p` in block `a`. -/
def blockCoordinate (a : OmegaOne) (p : ℕ) : OmegaOne :=
  Ordinal.ToType.mk ⟨Ordinal.omega0 * a.toOrd.val + p, by
    have ha : a.toOrd.val < Ordinal.omega 1 := by
      simpa only [Nat.cast_zero, zero_add, mem_Iio] using a.toOrd.property
    simpa only [Nat.cast_zero, zero_add, mem_Iio] using
      Ordinal.isPrincipal_add_omega 1
        (Ordinal.isPrincipal_mul_omega 1 Ordinal.omega0_lt_omega_one ha)
        ((Ordinal.natCast_lt_omega0 p).trans Ordinal.omega0_lt_omega_one)⟩

/-- The ordinal represented by the block coordinate. -/
@[simp]
theorem toOrd_blockCoordinate (a : OmegaOne) (p : ℕ) :
    (blockCoordinate a p).toOrd.val = Ordinal.omega0 * a.toOrd.val + p := by
  simp [blockCoordinate, Ordinal.ToType.toOrd]

/-- Block coordinates have unique indices and finite positions. -/
theorem injective_blockCoordinate :
    Function.Injective (fun x : OmegaOne × ℕ ↦ blockCoordinate x.1 x.2) := by
  rintro ⟨a, p⟩ ⟨b, q⟩ h
  have he := congrArg (fun x : OmegaOne ↦ x.toOrd.val) h
  simp only [toOrd_blockCoordinate] at he
  have hp : p = q := by
    have hm := congrArg (fun o : Ordinal ↦ o % Ordinal.omega0) he
    simpa only [Ordinal.mul_add_mod_self, Ordinal.natCast_mod_omega0, Nat.cast_inj] using hm
  subst q
  have hab : a.toOrd.val = b.toOrd.val := by
    have hd := congrArg (fun o : Ordinal ↦ o / Ordinal.omega0) he
    simpa only [Ordinal.mul_add_div _ Ordinal.omega0_ne_zero,
      Ordinal.div_eq_zero_of_lt (Ordinal.natCast_lt_omega0 p), add_zero] using hd
  have hab' : a = b := Ordinal.ToType.mk.symm.injective (Subtype.ext hab)
  subst b
  rfl

/-- Every countable ordinal lies in a unique countable block. -/
theorem surjective_blockCoordinate :
    Function.Surjective (fun x : OmegaOne × ℕ ↦ blockCoordinate x.1 x.2) := by
  intro x
  let a : Ordinal := x.toOrd.val / Ordinal.omega0
  have ha : a ∈ Iio (Ordinal.omega ((0 : ℕ) + 1)) :=
    ((Ordinal.le_mul_right a Ordinal.omega0_pos).trans
      (Ordinal.mul_div_le _ _)).trans_lt x.toOrd.property
  obtain ⟨p, hp⟩ := Ordinal.lt_omega0.1 (Ordinal.mod_lt x.toOrd.val Ordinal.omega0_ne_zero)
  refine ⟨(Ordinal.ToType.mk ⟨a, ha⟩, p), ?_⟩
  apply Ordinal.ToType.mk.symm.injective
  apply Subtype.ext
  rw [toOrd_blockCoordinate]
  simp only [Ordinal.ToType.toOrd, OrderIso.symm_apply_apply]
  rw [← hp]
  exact Ordinal.div_add_mod _ _

/-- The ordinal representatives have exactly the same strict order. -/
theorem toOrd_lt_iff (a b : OmegaOne) : a.toOrd.val < b.toOrd.val ↔ a < b :=
  Ordinal.ToType.mk.symm.lt_iff_lt

/-- A block point lies before the beginning of another block exactly when its index does. -/
theorem blockCoordinate_lt_start_iff (a b : OmegaOne) (p : ℕ) :
    blockCoordinate a p < blockCoordinate b 0 ↔ a < b := by
  rw [← toOrd_lt_iff, toOrd_blockCoordinate, toOrd_blockCoordinate]
  simp only [Nat.cast_zero, add_zero]
  rw [Ordinal.lt_mul_iff_div_lt Ordinal.omega0_ne_zero,
    Ordinal.mul_add_div _ Ordinal.omega0_ne_zero,
    Ordinal.div_eq_zero_of_lt (Ordinal.natCast_lt_omega0 p), add_zero, toOrd_lt_iff]

/-- The beginning of a block precedes all its positions. -/
theorem start_le_blockCoordinate (a : OmegaOne) (p : ℕ) :
    blockCoordinate a 0 ≤ blockCoordinate a p := by
  apply Ordinal.ToType.mk.symm.le_iff_le.1
  change (blockCoordinate a 0).toOrd.val ≤ (blockCoordinate a p).toOrd.val
  simp only [toOrd_blockCoordinate, Nat.cast_zero, add_zero]
  exact le_self_add

/-- A nonzero countable ordinal that is an ordinal limit is a limit in the small index type. -/
theorem isSuccLimit_of_toOrd {a : OmegaOne} (ha : IsSuccLimit a.toOrd.val) :
    IsSuccLimit a := by
  have hs : IsSuccLimit a.toOrd := by
    constructor
    · rw [not_isMin_iff]
      exact ⟨⟨0, (ha.pos.trans a.toOrd.property)⟩, ha.pos⟩
    · rw [isSuccPrelimit_iff_forall_lt_nonempty_Ioo]
      intro b hb
      obtain ⟨c, hbc, hca⟩ := ha.lt_iff_nonempty_Ioo.1 hb
      exact ⟨⟨c, hca.trans a.toOrd.property⟩, hbc, hca⟩
  simpa only [Ordinal.ToType.toOrd, OrderIso.apply_symm_apply] using
    Ordinal.ToType.mk.isNormal.map_isSuccLimit hs

/-- Every block after the initial one starts at a nonzero limit ordinal. -/
theorem isSuccLimit_blockStart (a : OmegaOne) (ha : 0 < a.toOrd.val) :
    IsSuccLimit (blockCoordinate a 0) := by
  apply isSuccLimit_of_toOrd
  rw [toOrd_blockCoordinate]
  simpa only [Nat.cast_zero, add_zero] using
    Ordinal.isSuccLimit_mul_left Ordinal.isSuccLimit_omega0 ha

/-- The exact bijection between block positions and original countable ordinals. -/
def blockEquiv : OmegaOne × ℕ ≃ OmegaOne :=
  Equiv.ofBijective (fun x ↦ blockCoordinate x.1 x.2)
    ⟨injective_blockCoordinate, surjective_blockCoordinate⟩

/-- The block representation of the original countable-height strip. -/
def blockStripEquiv : (OmegaOne × ℕ) × ℕ ≃ OrdinalStrip :=
  blockEquiv.prodCongr (Equiv.refl ℕ)

/-- The physical first coordinate of a block point is exactly `ω * α + p`. -/
@[simp]
theorem blockStripEquiv_apply (a : OmegaOne) (p q : ℕ) :
    blockStripEquiv ((a, p), q) = (blockCoordinate a p, q) := rfl

/-- A limit in the small ordinal index is an ordinal limit in its original representation. -/
theorem isSuccLimit_toOrd {a : OmegaOne} (ha : IsSuccLimit a) :
    IsSuccLimit a.toOrd.val := by
  have h := Ordinal.ToType.mk.symm.isNormal.map_isSuccLimit ha
  exact h.subtypeVal (IsLowerSet.Iio _)

/-- Every nonzero countable limit ordinal is the beginning of exactly one block. -/
theorem exists_blockStart (a : LimitStage) :
    ∃ b : OmegaOne, ∃ hb : 0 < b.toOrd.val,
      (⟨blockCoordinate b 0, isSuccLimit_blockStart b hb⟩ : LimitStage) = a := by
  obtain ⟨⟨b, p⟩, hp⟩ := surjective_blockCoordinate a.val
  have hlimit := isSuccLimit_toOrd a.property
  rw [← hp, toOrd_blockCoordinate, Ordinal.isSuccLimit_add_iff] at hlimit
  rcases hlimit with hnat | ⟨hzero, hblock⟩
  · exact ((lt_irrefl (p : Ordinal)) (Ordinal.natCast_lt_of_isSuccLimit hnat p)).elim
  · have hpzero : p = 0 := by exact_mod_cast hzero
    subst p
    have hb : 0 < b.toOrd.val := by
      by_contra hn
      have hz : b.toOrd.val = 0 := le_antisymm (le_of_not_gt hn) zero_le
      have hpos := hblock.pos
      rw [hz, mul_zero] at hpos
      exact (lt_irrefl 0) hpos
    exact ⟨b, hb, Subtype.ext hp⟩

end TopologyByExample.OrdinalCombinatorics

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.OrdinalLadderDiscrete
section _Consolidated_007

/-!
# Closed discrete ladder strips at a countable stage

If initial rectangles are open in an ordinal strip, a ladder approaching the
stage boundary, crossed with the natural numbers, is closed discrete. This is
the discrete family expanded into compact clopen pieces at the next Nyikos block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OrdinalCombinatorics

/-- The actual ordinal strip strictly before a given first-coordinate bound. -/
abbrev InitialStrip (a : OmegaOne) := {x : OrdinalStrip // x.1 < a}

/-- Every proper initial strip is countable. -/
instance (a : OmegaOne) : Countable (InitialStrip a) := by
  let f : InitialStrip a → Iio a × ℕ := fun x ↦ (⟨x.val.1, x.property⟩, x.val.2)
  apply Function.Injective.countable (f := f)
  intro x y h
  apply Subtype.ext
  exact Prod.ext (congrArg (fun z : Iio a × ℕ ↦ z.1.val) h)
    (congrArg (fun z : Iio a × ℕ ↦ z.2) h)

namespace Ladder

/-- A point of the ladder strip, viewed in the actual earlier carrier. -/
def ladderPoint {a : OmegaOne} (L : Ladder a) (i : ℕ × ℕ) : InitialStrip a :=
  ⟨(L.point i.1, i.2), L.below i.1⟩

/-- Distinct ladder positions and heights give distinct points. -/
theorem injective_ladderPoint {a : OmegaOne} (L : Ladder a) : Function.Injective L.ladderPoint := by
  intro x y h
  exact Prod.ext (L.strictMono.injective (congrArg (fun z : InitialStrip a ↦ z.val.1) h))
    (congrArg (fun z : InitialStrip a ↦ z.val.2) h)

/-- The ladder-point family is locally finite whenever all initial rectangles are open. -/
theorem locallyFinite_ladderPoints {a : OmegaOne} (L : Ladder a)
    [TopologicalSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k}) :
    LocallyFinite (fun i ↦ ({L.ladderPoint i} : Set (InitialStrip a))) := by
  intro x
  obtain ⟨N, hN⟩ := L.cofinal x.val.1 x.property
  let U : Set (InitialStrip a) := {y | y.val.1 < L.point N ∧ y.val.2 < x.val.2 + 1}
  refine ⟨U, (hrect (L.point N) (x.val.2 + 1)).mem_nhds ⟨hN, Nat.lt_succ_self _⟩,
    ((finite_Iio N).prod (finite_Iio (x.val.2 + 1))).subset ?_⟩
  rintro ⟨n, i⟩ ⟨y, hy, hyU⟩
  have he : y = L.ladderPoint (n, i) := hy
  subst y
  exact ⟨L.strictMono.lt_iff_lt.1 hyU.1, hyU.2⟩

/-- The ladder strip is a discrete family of singleton sets. -/
theorem discrete_ladderPoints {a : OmegaOne} (L : Ladder a)
    [TopologicalSpace (InitialStrip a)] [T1Space (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k}) :
    IsDiscreteFamily (fun i ↦ ({L.ladderPoint i} : Set (InitialStrip a))) := by
  apply isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
  · intro i j hij
    exact disjoint_singleton.2 (fun h ↦ hij (L.injective_ladderPoint h))
  · intro J
    have hlf := (L.locallyFinite_ladderPoints hrect).comp_injective
      (g := fun i : J ↦ i.val) Subtype.val_injective
    simpa only [iUnion_subtype, Function.comp_def] using
      hlf.isClosed_iUnion (fun _ ↦ isClosed_singleton)

/-- The union of the ladder points is closed in the earlier stage. -/
theorem isClosed_ladderStrip {a : OmegaOne} (L : Ladder a)
    [TopologicalSpace (InitialStrip a)] [T1Space (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k}) :
    IsClosed (range L.ladderPoint) := by
  convert (L.locallyFinite_ladderPoints hrect).isClosed_iUnion
    (fun _ ↦ isClosed_singleton) using 1
  ext x
  simp

end Ladder

end TopologyByExample.OrdinalCombinatorics

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.RightOrderOmegaOneTail
section _Consolidated_008

/-!
# The `ω₁` right-order tail extension functor

Given any topological space `X`, `TopologyByExample.RightOrderOmegaOneTail X` is the disjoint union
`X ⊕ OmegaOne` where a set `U` is open if and only if:
1. `inl ⁻¹' U` is open in `X`;
2. `inr ⁻¹' U` is downward closed in `OmegaOne` (i.e. `β ≤ α → inr α ∈ U → inr β ∈ U`); and
3. if `U` meets `range inr`, then `range inl ⊆ U`.

The resulting space is always ultraconnected (hence normal, strongly connected, and path connected),
countably compact (hence countably metacompact), not Lindelöf (hence neither compact nor
paracompact), not biconnected, not T₁, and not regular. It preserves and reflects `T₀`, complete
normality, scatteredness, local connectedness, and local path connectedness; it is arc connected
whenever `X` is arc connected and nontrivial, locally arc connected whenever `X` is locally arc
connected, arc connected, and nontrivial, and fails arc connectedness whenever `X` has an isolated
point, is nonempty of cardinality strictly below continuum, or is nonempty and totally path
disconnected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Extending a topological space `X` at the top by `ω₁` with downward-closed open sets. -/
def RightOrderOmegaOneTail (X : Type*) : Type _ := X ⊕ OmegaOne

namespace RightOrderOmegaOneTail

variable {X : Type*}

/-- Inclusion of `X` into `RightOrderOmegaOneTail X`. -/
def inl (x : X) : RightOrderOmegaOneTail X := Sum.inl x

/-- Inclusion of `ω₁` into `RightOrderOmegaOneTail X`. -/
def inr (α : OmegaOne) : RightOrderOmegaOneTail X := Sum.inr α

/-- `inl` is injective. -/
theorem inl_injective : Function.Injective (inl : X → RightOrderOmegaOneTail X) :=
  Sum.inl_injective

/-- `inr` is injective. -/
theorem inr_injective : Function.Injective (inr : OmegaOne → RightOrderOmegaOneTail X) :=
  Sum.inr_injective

/-- Images of `inl` and `inr` are disjoint. -/
theorem inl_ne_inr (x : X) (α : OmegaOne) : inl x ≠ inr α := Sum.inl_ne_inr

/-- Four strictly increasing points in `ω₁`. -/
private def pt0 : OmegaOne := ⊥

private def pt1 : OmegaOne := (exists_gt pt0).choose

private def pt2 : OmegaOne := (exists_gt pt1).choose

private def pt3 : OmegaOne := (exists_gt pt2).choose

private theorem pt0_lt_pt1 : pt0 < pt1 := (exists_gt pt0).choose_spec

private theorem pt1_lt_pt2 : pt1 < pt2 := (exists_gt pt1).choose_spec

private theorem pt2_lt_pt3 : pt2 < pt3 := (exists_gt pt2).choose_spec

instance nonempty : Nonempty (RightOrderOmegaOneTail X) := ⟨inr pt0⟩

instance nontrivial : Nontrivial (RightOrderOmegaOneTail X) :=
  ⟨⟨inr pt0, inr pt1, fun h ↦ pt0_lt_pt1.ne (inr_injective h)⟩⟩

variable [TopologicalSpace X]

/-- Open-set predicate defining the topology on `RightOrderOmegaOneTail X`. -/
def IsOpenSet (U : Set (RightOrderOmegaOneTail X)) : Prop :=
  IsOpen (inl ⁻¹' U) ∧
  (∀ α β : OmegaOne, β ≤ α → inr α ∈ U → inr β ∈ U) ∧
  ((∃ α : OmegaOne, inr α ∈ U) → ∀ x : X, inl x ∈ U)

instance instTopologicalSpace : TopologicalSpace (RightOrderOmegaOneTail X) where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ ↦ trivial, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV :=
    ⟨hU.1.inter hV.1,
      fun α β hβα ⟨hαU, hαV⟩ ↦ ⟨hU.2.1 α β hβα hαU, hV.2.1 α β hβα hαV⟩,
      fun ⟨α, hαU, hαV⟩ x ↦ ⟨hU.2.2 ⟨α, hαU⟩ x, hV.2.2 ⟨α, hαV⟩ x⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun α β hβα hα ↦ ?_, fun ⟨α, hα⟩ x ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hU, hαU⟩ := mem_sUnion.1 hα
      exact mem_sUnion.2 ⟨U, hU, (hS U hU).2.1 α β hβα hαU⟩
    · obtain ⟨U, hU, hαU⟩ := mem_sUnion.1 hα
      exact mem_sUnion.2 ⟨U, hU, (hS U hU).2.2 ⟨α, hαU⟩ x⟩

/-- Characterisation of open sets in `RightOrderOmegaOneTail X`. -/
theorem isOpen_iff {U : Set (RightOrderOmegaOneTail X)} : IsOpen U ↔ IsOpenSet U := Iff.rfl

/-- Canonical basic open set `X ⊔ {β | β ≤ α}` in `RightOrderOmegaOneTail X`. -/
def upTo (α : OmegaOne) : Set (RightOrderOmegaOneTail X) :=
  { z | match z with
    | Sum.inl _ => True
    | Sum.inr β => β ≤ α }

/-- Each `upTo α` is open. -/
theorem isOpen_upTo (α : OmegaOne) : IsOpen (upTo (X := X) α) :=
  ⟨isOpen_univ, fun _ _ hγβ hβα ↦ hγβ.trans hβα, fun _ _ ↦ trivial⟩

/-- `inl : X → RightOrderOmegaOneTail X` is continuous. -/
theorem continuous_inl : Continuous (inl : X → RightOrderOmegaOneTail X) :=
  continuous_def.2 fun _ hU ↦ hU.1

/-- `X` embeds as an open subspace of `RightOrderOmegaOneTail X`. -/
theorem isOpenEmbedding_inl : IsOpenEmbedding (inl : X → RightOrderOmegaOneTail X) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_inl inl_injective
    fun U hU ↦ ?_
  refine ⟨?_, fun α _ _ hα ↦ ?_, fun ⟨α, hα⟩ ↦ ?_⟩
  · rwa [preimage_image_eq U inl_injective]
  · rcases hα with ⟨x, _, hx⟩
    exact (inl_ne_inr x α hx).elim
  · rcases hα with ⟨x, _, hx⟩
    exact (inl_ne_inr x α hx).elim

/-- Every point of `X` specializes to every tail point `inr α`. -/
theorem specializes_inl_inr (x : X) (α : OmegaOne) : inl x ⤳ inr α := by
  rw [specializes_iff_forall_open]
  intro U hU hα
  exact hU.2.2 ⟨α, hα⟩ x

/-- Specialization along the `ω₁` tail follows the ordinal order. -/
theorem specializes_inr_inr {β α : OmegaOne} (hβα : β ≤ α) :
    (inr β : RightOrderOmegaOneTail X) ⤳ inr α := by
  rw [specializes_iff_forall_open]
  intro U hU hα
  exact hU.2.1 α β hβα hα

/-- `RightOrderOmegaOneTail X` is ultraconnected. -/
instance ultraconnectedSpace : UltraconnectedSpace (RightOrderOmegaOneTail X) := by
  rw [ultraconnectedSpace_iff_exists_specializes]
  intro z₁ z₂
  rcases z₁ with x₁ | α₁ <;> rcases z₂ with x₂ | α₂
  · exact ⟨inr pt0, specializes_inl_inr x₁ pt0, specializes_inl_inr x₂ pt0⟩
  · exact ⟨inr α₂, specializes_inl_inr x₁ α₂, specializes_rfl⟩
  · exact ⟨inr α₁, specializes_rfl, specializes_inl_inr x₂ α₁⟩
  · exact ⟨inr (max α₁ α₂), specializes_inr_inr (le_max_left _ _),
      specializes_inr_inr (le_max_right _ _)⟩

/-- `RightOrderOmegaOneTail X` is connected. -/
instance connectedSpace : ConnectedSpace (RightOrderOmegaOneTail X) where
  isPreconnected_univ :=
    (inferInstance : PreconnectedSpace (RightOrderOmegaOneTail X)).isPreconnected_univ
  toNonempty := inferInstance

/-- `RightOrderOmegaOneTail X` is path connected. -/
instance pathConnectedSpace : PathConnectedSpace (RightOrderOmegaOneTail X) :=
  PathPreconnectedSpace.pathConnectedSpace

/-- `RightOrderOmegaOneTail X` is T₀ if and only if `X` is T₀. -/
theorem t0Space_iff : T0Space (RightOrderOmegaOneTail X) ↔ T0Space X := by
  refine ⟨fun _ ↦ isOpenEmbedding_inl.isEmbedding.t0Space, fun _ ↦ ⟨fun z₁ z₂ hin ↦ ?_⟩⟩
  rcases z₁ with x₁ | α₁ <;> rcases z₂ with x₂ | α₂
  · have hx : Inseparable x₁ x₂ := by
      rw [inseparable_iff_forall_isOpen]
      intro U hU
      have h := inseparable_iff_forall_isOpen.1 hin (inl '' U) (isOpenEmbedding_inl.isOpenMap U hU)
      change inl x₁ ∈ inl '' U ↔ inl x₂ ∈ inl '' U at h
      simpa [inl_injective.mem_set_image] using h
    exact congrArg inl hx.eq
  · have h2 : inr α₂ ∈ inl '' univ :=
      (inseparable_iff_forall_isOpen.1 hin (inl '' univ)
        (isOpenEmbedding_inl.isOpenMap univ isOpen_univ)).1 ⟨x₁, trivial, rfl⟩
    rcases h2 with ⟨y, _, hy⟩
    exact (inl_ne_inr y α₂ hy).elim
  · have h1 : inr α₁ ∈ inl '' univ :=
      (inseparable_iff_forall_isOpen.1 hin (inl '' univ)
        (isOpenEmbedding_inl.isOpenMap univ isOpen_univ)).2 ⟨x₂, trivial, rfl⟩
    rcases h1 with ⟨y, _, hy⟩
    exact (inl_ne_inr y α₁ hy).elim
  · have h1 : α₂ ≤ α₁ :=
      (inseparable_iff_forall_isOpen.1 hin (upTo α₁) (isOpen_upTo α₁)).1 (le_rfl : α₁ ≤ α₁)
    have h2 : α₁ ≤ α₂ :=
      (inseparable_iff_forall_isOpen.1 hin (upTo α₂) (isOpen_upTo α₂)).2 (le_rfl : α₂ ≤ α₂)
    exact congrArg inr (le_antisymm h2 h1)

/-- `RightOrderOmegaOneTail X` is T₀ whenever `X` is T₀. -/
instance t0Space [T0Space X] : T0Space (RightOrderOmegaOneTail X) :=
  t0Space_iff.2 ‹_›

/-- `RightOrderOmegaOneTail X` is never T₁. -/
theorem not_t1Space : ¬T1Space (RightOrderOmegaOneTail X) := fun _ ↦
  pt0_lt_pt1.ne (inr_injective (specializes_inr_inr (X := X) pt0_lt_pt1.le).eq)

/-- `RightOrderOmegaOneTail X` is never regular. -/
theorem not_regularSpace : ¬RegularSpace (RightOrderOmegaOneTail X) := fun _ ↦ by
  have h1 : (inr pt0 : RightOrderOmegaOneTail X) ⤳ inr pt1 := specializes_inr_inr pt0_lt_pt1.le
  have h2 : (inr pt1 : RightOrderOmegaOneTail X) ⤳ inr pt0 := h1.symm
  have hle : pt1 ≤ pt0 := h2.mem_open (isOpen_upTo pt0) (le_rfl : pt0 ≤ pt0)
  exact pt0_lt_pt1.not_ge hle

/-- `RightOrderOmegaOneTail X` is completely normal if and only if `X` is completely normal. -/
theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (RightOrderOmegaOneTail X) ↔ CompletelyNormalSpace X := by
  refine ⟨fun _ ↦ isOpenEmbedding_inl.isInducing.completelyNormalSpace,
    fun _ ↦ ⟨fun A B hAB hBA ↦ separatedNhds_iff_disjoint.1 ?_⟩⟩
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, haA⟩
  · exact ⟨∅, univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ _, empty_disjoint univ⟩
  rcases B.eq_empty_or_nonempty with rfl | ⟨b, hbB⟩
  · exact ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, Subset.rfl, disjoint_empty univ⟩
  have hno_inr : ∀ {S T : Set (RightOrderOmegaOneTail X)}, Disjoint (closure S) T →
      Disjoint S (closure T) → S.Nonempty → ∀ α : OmegaOne, inr α ∉ T := by
    intro S T hST hTS ⟨s, hsS⟩ α hαT
    rcases s with x | β
    · exact disjoint_left.1 hST
        (closure_mono (singleton_subset_iff.2 hsS) (specializes_inl_inr x α).mem_closure) hαT
    · rcases le_total β α with hβα | hαβ
      · exact disjoint_left.1 hST
          (closure_mono (singleton_subset_iff.2 hsS) (specializes_inr_inr hβα).mem_closure) hαT
      · exact disjoint_left.1 hTS hsS
          (closure_mono (singleton_subset_iff.2 hαT) (specializes_inr_inr hαβ).mem_closure)
  have hA_sub : A ⊆ range inl := fun z hz ↦ by
    rcases z with x | α
    · exact ⟨x, rfl⟩
    · exact (hno_inr hBA.symm hAB.symm ⟨b, hbB⟩ α hz).elim
  have hB_sub : B ⊆ range inl := fun z hz ↦ by
    rcases z with x | α
    · exact ⟨x, rfl⟩
    · exact (hno_inr hAB hBA ⟨a, haA⟩ α hz).elim
  have h1 : Disjoint (closure (inl ⁻¹' A)) (inl ⁻¹' B) :=
    (hAB.preimage inl).mono_left (continuous_inl.closure_preimage_subset A)
  have h2 : Disjoint (inl ⁻¹' A) (closure (inl ⁻¹' B)) :=
    (hBA.preimage inl).mono_right (continuous_inl.closure_preimage_subset B)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
  refine ⟨inl '' U, inl '' V,
    isOpenEmbedding_inl.isOpenMap U hU, isOpenEmbedding_inl.isOpenMap V hV,
    fun z hz ↦ ?_, fun z hz ↦ ?_, disjoint_image_of_injective inl_injective hUV⟩
  · obtain ⟨x, rfl⟩ := hA_sub hz
    exact ⟨x, hAU hz, rfl⟩
  · obtain ⟨x, rfl⟩ := hB_sub hz
    exact ⟨x, hBV hz, rfl⟩

/-- `RightOrderOmegaOneTail X` is completely normal whenever `X` is completely normal. -/
instance completelyNormalSpace [CompletelyNormalSpace X] :
    CompletelyNormalSpace (RightOrderOmegaOneTail X) :=
  completelyNormalSpace_iff.2 ‹_›

/-- Every countable open cover of `RightOrderOmegaOneTail X` contains the whole space. -/
theorem univ_mem_of_countable_cover {U : Set (Set (RightOrderOmegaOneTail X))}
    (hUc : U.Countable) (hUo : ∀ u ∈ U, IsOpen u) (hU : ⋃₀ U = univ) :
    univ ∈ U := by
  classical
  by_contra huniv
  have hmiss : ∀ u : U, ∃ γ : OmegaOne, inr γ ∉ (u : Set (RightOrderOmegaOneTail X)) := by
    intro u
    by_contra hall
    push Not at hall
    have hu_eq : (u : Set (RightOrderOmegaOneTail X)) = univ := by
      refine eq_univ_of_forall fun z ↦ ?_
      rcases z with x | α
      · exact (hUo u u.property).2.2 ⟨pt0, hall pt0⟩ x
      · exact hall α
    exact huniv (hu_eq ▸ u.property)
  choose γ hγ using hmiss
  have hct : (range γ).Countable := by
    have : Countable U := hUc.to_subtype
    exact countable_range γ
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hct
  obtain ⟨u, huU, hβu⟩ := mem_sUnion.1 (hU ▸ mem_univ (inr β) : inr β ∈ ⋃₀ U)
  have hle : γ ⟨u, huU⟩ ≤ β := hβ ⟨⟨u, huU⟩, rfl⟩
  exact hγ ⟨u, huU⟩ ((hUo u huU).2.1 β (γ ⟨u, huU⟩) hle hβu)

/-- `RightOrderOmegaOneTail X` is countably compact. -/
instance countablyCompactSpace : CountablyCompactSpace (RightOrderOmegaOneTail X) := by
  refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUo hU ↦ ?_⟩
  have huniv : univ ∈ range U :=
    univ_mem_of_countable_cover (countable_range U) (forall_mem_range.2 hUo)
      (by rw [sUnion_range]; exact eq_univ_of_forall fun z ↦ hU (mem_univ z))
  obtain ⟨n, hn⟩ := huniv
  exact ⟨{n}, Set.finite_singleton n, fun z _ ↦
    mem_iUnion₂.2 ⟨n, mem_singleton n, hn.symm ▸ mem_univ z⟩⟩

/-- `RightOrderOmegaOneTail X` is countably metacompact. -/
instance countablyMetacompactSpace : CountablyMetacompactSpace (RightOrderOmegaOneTail X) :=
  ⟨fun U hUc hUo hU ↦ by
    have huniv : univ ∈ U := univ_mem_of_countable_cover hUc hUo hU
    refine ⟨{univ}, fun _ h ↦ h ▸ isOpen_univ, by simp,
      fun _ ↦ Set.toFinite _, fun _ h ↦ ⟨univ, huniv, h ▸ Subset.rfl⟩⟩⟩

/-- `RightOrderOmegaOneTail X` is never Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace (RightOrderOmegaOneTail X) := by
  intro hL
  obtain ⟨s, hsc, hscov⟩ := isLindelof_univ_iff.2 hL |>.elim_countable_subcover
    (upTo (X := X)) isOpen_upTo (fun z _ ↦ mem_iUnion.2 (by
      rcases z with x | α
      · exact ⟨pt0, trivial⟩
      · exact ⟨α, (le_rfl : α ≤ α)⟩))
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hsc
  obtain ⟨γ, hγ⟩ := exists_gt β
  obtain ⟨α, hαs, hγα⟩ := mem_iUnion₂.1 (hscov (mem_univ (inr γ)))
  exact hγ.not_ge ((show γ ≤ α from hγα).trans (hβ hαs))

/-- `RightOrderOmegaOneTail X` is never compact. -/
theorem not_compactSpace : ¬CompactSpace (RightOrderOmegaOneTail X) := fun _ ↦
  not_lindelofSpace (X := X) inferInstance

/-- `RightOrderOmegaOneTail X` is never paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace (RightOrderOmegaOneTail X) := fun _ ↦
  not_compactSpace (X := X)
    (compactSpace_of_ultraconnectedSpace_of_metacompactSpace (X := RightOrderOmegaOneTail X))

/-- `RightOrderOmegaOneTail X` is never biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace (RightOrderOmegaOneTail X) := fun _ ↦ by
  let S₁ : Set (RightOrderOmegaOneTail X) := {inr pt0, inr pt1}
  let S₂ : Set (RightOrderOmegaOneTail X) := {inr pt2, inr pt3}
  have hpc₁ : IsPathConnected S₁ :=
    isPathConnected_iff.2 ⟨⟨inr pt0, Or.inl rfl⟩, fun a ha b hb ↦ by
      have h0 : ∀ z ∈ S₁, JoinedIn S₁ (inr pt0) z := fun z hz ↦ by
        rcases hz with rfl | rfl
        · exact JoinedIn.refl (Or.inl rfl)
        · exact (specializes_inr_inr pt0_lt_pt1.le).joinedIn (Or.inl rfl) (Or.inr rfl)
      exact (h0 a ha).symm.trans (h0 b hb)⟩
  have hpc₂ : IsPathConnected S₂ :=
    isPathConnected_iff.2 ⟨⟨inr pt2, Or.inl rfl⟩, fun a ha b hb ↦ by
      have h2 : ∀ z ∈ S₂, JoinedIn S₂ (inr pt2) z := fun z hz ↦ by
        rcases hz with rfl | rfl
        · exact JoinedIn.refl (Or.inl rfl)
        · exact (specializes_inr_inr pt2_lt_pt3.le).joinedIn (Or.inl rfl) (Or.inr rfl)
      exact (h2 a ha).symm.trans (h2 b hb)⟩
  have hdisj : Disjoint S₁ S₂ := by
    rw [disjoint_left]
    rintro _ (rfl | rfl) (h | h)
    · exact (pt0_lt_pt1.trans pt1_lt_pt2).ne (inr_injective h)
    · exact ((pt0_lt_pt1.trans pt1_lt_pt2).trans pt2_lt_pt3).ne (inr_injective h)
    · exact pt1_lt_pt2.ne (inr_injective h)
    · exact (pt1_lt_pt2.trans pt2_lt_pt3).ne (inr_injective h)
  have hnt₁ : S₁.Nontrivial :=
    ⟨inr pt0, Or.inl rfl, inr pt1, Or.inr rfl, fun h ↦ pt0_lt_pt1.ne (inr_injective h)⟩
  have hnt₂ : S₂.Nontrivial :=
    ⟨inr pt2, Or.inl rfl, inr pt3, Or.inr rfl, fun h ↦ pt2_lt_pt3.ne (inr_injective h)⟩
  rcases BiconnectedSpace.subsingleton_or_subsingleton
      hpc₁.isConnected.isPreconnected hpc₂.isConnected.isPreconnected hdisj with hs | hs
  · exact hnt₁.not_subsingleton hs
  · exact hnt₂.not_subsingleton hs

/-- `RightOrderOmegaOneTail X` is scattered if and only if `X` is scattered. -/
theorem scatteredSpace_iff :
    ScatteredSpace (RightOrderOmegaOneTail X) ↔ ScatteredSpace X := by
  classical
  refine ⟨fun _ ↦ ScatteredSpace.of_injective inl_injective continuous_inl,
    fun hS ↦ ⟨fun S hpp ↦ ?_⟩⟩
  by_contra hne
  obtain ⟨z, hz⟩ := Set.ne_empty_iff_nonempty.1 hne
  by_cases hX : (inl ⁻¹' S).Nonempty
  · obtain ⟨x, hxS, U, hU, hUiso⟩ := ScatteredSpace.exists_isolated hX
    obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
    obtain ⟨w, ⟨hwV, hwS⟩, hwx⟩ := (accPt_iff_nhds.1 (hpp (inl x) hxS)) (inl '' V)
      ((isOpenEmbedding_inl.isOpenMap V hV).mem_nhds ⟨x, hxV, rfl⟩)
    obtain ⟨y, hyV, rfl⟩ := hwV
    exact hwx (congrArg inl (hUiso ⟨hVU hyV, hwS⟩))
  · have hord : (inr ⁻¹' S).Nonempty := by
      rcases z with x | α
      · exact (hX ⟨x, hz⟩).elim
      · exact ⟨α, hz⟩
    obtain ⟨α, hαS, hαmin⟩ := wellFounded_lt.has_min (inr ⁻¹' S) hord
    obtain ⟨w, ⟨hwU, hwS⟩, hwα⟩ := (accPt_iff_nhds.1 (hpp (inr α) hαS)) (upTo α)
      ((isOpen_upTo α).mem_nhds (le_rfl : α ≤ α))
    rcases w with x | β
    · exact hX ⟨x, hwS⟩
    · have hβα : β ≤ α := hwU
      have hαβ : α ≤ β := not_lt.1 fun hlt ↦ hαmin β hwS hlt
      exact hwα (congrArg inr (le_antisymm hβα hαβ))

/-- `RightOrderOmegaOneTail X` is scattered whenever `X` is scattered. -/
instance scatteredSpace [ScatteredSpace X] : ScatteredSpace (RightOrderOmegaOneTail X) :=
  scatteredSpace_iff.2 ‹_›

/-- Every basic open set `upTo α` is path connected. -/
theorem isPathConnected_upTo (α : OmegaOne) : IsPathConnected (upTo (X := X) α) := by
  refine ⟨inr α, (le_rfl : α ≤ α), fun z hz ↦ ?_⟩
  rcases z with x | β
  · exact ((specializes_inl_inr x α).joinedIn (F := upTo α) trivial (le_rfl : α ≤ α)).symm
  · exact ((specializes_inr_inr hz).joinedIn (F := upTo α) hz (le_rfl : α ≤ α)).symm

/-- `RightOrderOmegaOneTail X` is locally connected if and only if `X` is locally connected. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (RightOrderOmegaOneTail X) ↔ LocallyConnectedSpace X := by
  refine ⟨fun _ ↦ isOpenEmbedding_inl.locallyConnectedSpace, fun _ ↦ ?_⟩
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro z S hS
  obtain ⟨W, hWS, hW, hzW⟩ := mem_nhds_iff.1 hS
  rcases z with x | α
  · obtain ⟨V, hVnhds, hVconn, hVW⟩ :=
      locallyConnectedSpace_iff_connected_subsets.1 ‹_› x (inl ⁻¹' W) (hW.1.mem_nhds hzW)
    refine ⟨inl '' V, ?_, hVconn.image inl continuous_inl.continuousOn, ?_⟩
    · change inl '' V ∈ 𝓝 (inl x)
      rw [← isOpenEmbedding_inl.map_nhds_eq x]
      exact Filter.image_mem_map hVnhds
    · rintro _ ⟨u, hu, rfl⟩
      exact hWS (hVW hu)
  · refine ⟨upTo α, (isOpen_upTo α).mem_nhds (le_rfl : α ≤ α),
      (isPathConnected_upTo α).isConnected.isPreconnected, ?_⟩
    intro w hw
    rcases w with x | β
    · exact hWS (hW.2.2 ⟨α, hzW⟩ x)
    · exact hWS (hW.2.1 α β hw hzW)

/-- `RightOrderOmegaOneTail X` is locally path connected if and only if `X` is locally path
connected. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (RightOrderOmegaOneTail X) ↔ LocallyPathConnectedSpace X := by
  refine ⟨fun _ ↦ isOpenEmbedding_inl.locallyPathConnectedSpace, fun _ ↦ ?_⟩
  constructor
  intro z
  rw [hasBasis_self]
  intro S hS
  obtain ⟨W, hWS, hW, hzW⟩ := mem_nhds_iff.1 hS
  rcases z with x | α
  · obtain ⟨V, hVnhds, hVpc, hVW⟩ :=
      (hasBasis_self.1 (LocallyPathConnectedSpace.path_connected_basis x)) (inl ⁻¹' W)
        (hW.1.mem_nhds hzW)
    refine ⟨inl '' V, ?_, hVpc.image continuous_inl, ?_⟩
    · change inl '' V ∈ 𝓝 (inl x)
      rw [← isOpenEmbedding_inl.map_nhds_eq x]
      exact Filter.image_mem_map hVnhds
    · rintro _ ⟨u, hu, rfl⟩
      exact hWS (hVW hu)
  · refine ⟨upTo α, (isOpen_upTo α).mem_nhds (le_rfl : α ≤ α), isPathConnected_upTo α, ?_⟩
    intro w hw
    rcases w with x | β
    · exact hWS (hW.2.2 ⟨α, hzW⟩ x)
    · exact hWS (hW.2.1 α β hw hzW)

/-! ### Arc connectedness and local arc connectedness -/

/-- An injective path from `inl x` to `inr α` whose points all lie in `range inl ∪ {inr α}`. -/
private theorem exists_injective_path_inl_inr [InjectivelyPathConnectedSpace X] [Nontrivial X]
    (x : X) (α : OmegaOne) :
    ∃ p : Path (inl x) (inr α), Function.Injective p ∧
      ∀ t : unitInterval, (∃ y, p t = inl y) ∨ p t = inr α := by
  classical
  obtain ⟨x', hxx'⟩ := exists_ne x
  obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path x x' hxx'.symm
  let g : unitInterval → RightOrderOmegaOneTail X := fun t ↦
    if t = 1 then inr α else inl (q t)
  have hg_cont : Continuous g := by
    rw [continuous_def]
    intro W hW
    by_cases hmeet : ∃ β : OmegaOne, inr β ∈ W
    · by_cases hαW : inr α ∈ W
      · have heq : g ⁻¹' W = univ := by
          refine eq_univ_of_forall fun t ↦ ?_
          change g t ∈ W
          dsimp only [g]
          split_ifs
          · exact hαW
          · exact hW.2.2 hmeet _
        rw [heq]
        exact isOpen_univ
      · have heq : g ⁻¹' W = ({1} : Set unitInterval)ᶜ := by
          ext t
          simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, g]
          split_ifs with ht
          · simp [ht, hαW]
          · simp [ht, hW.2.2 hmeet]
        rw [heq]
        exact isClosed_singleton.isOpen_compl
    · push Not at hmeet
      have heq : g ⁻¹' W = ({1} : Set unitInterval)ᶜ ∩ q ⁻¹' (inl ⁻¹' W) := by
        ext t
        simp only [mem_preimage, mem_inter_iff, mem_compl_iff, mem_singleton_iff, g]
        split_ifs with ht
        · simp [ht, hmeet α]
        · simp [ht]
      rw [heq]
      exact isClosed_singleton.isOpen_compl.inter (hW.1.preimage q.continuous)
  have hg_inj : Function.Injective g := by
    intro t₁ t₂ heq
    dsimp only [g] at heq
    split_ifs at heq with h1 h2 h2
    · exact h1.trans h2.symm
    · exact (inl_ne_inr _ _ heq.symm).elim
    · exact (inl_ne_inr _ _ heq).elim
    · exact hq (inl_injective heq)
  refine ⟨{ toFun := g
            continuous_toFun := hg_cont
            source' := by simp [g]
            target' := by simp [g] }, hg_inj, fun t ↦ ?_⟩
  change (∃ y, g t = inl y) ∨ g t = inr α
  dsimp only [g]
  split_ifs
  · exact Or.inr rfl
  · exact Or.inl ⟨q t, rfl⟩

/-- An injective path from `inr α₁` to `inr α₂` (`α₁ ≠ α₂`) whose interior lies in `range inl`. -/
private theorem exists_injective_path_inr_inr [InjectivelyPathConnectedSpace X] [Nontrivial X]
    {α₁ α₂ : OmegaOne} (hne : α₁ ≠ α₂) :
    ∃ p : Path (inr α₁ : RightOrderOmegaOneTail X) (inr α₂), Function.Injective p ∧
      ∀ t : unitInterval, (∃ y, p t = inl y) ∨ p t = inr α₁ ∨ p t = inr α₂ := by
  classical
  obtain ⟨x₁, x₂, hxne⟩ := exists_pair_ne X
  obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₁ x₂ hxne
  let g : unitInterval → RightOrderOmegaOneTail X := fun t ↦
    if t = 0 then inr α₁ else if t = 1 then inr α₂ else inl (q t)
  have hg_cont : Continuous g := by
    rw [continuous_def]
    intro W hW
    by_cases hmeet : ∃ β : OmegaOne, inr β ∈ W
    · have hsub : ∀ t : unitInterval, t ≠ 0 → t ≠ 1 → g t ∈ W := fun t h0 h1 ↦ by
        simp only [g, h0, h1, ↓reduceIte]
        exact hW.2.2 hmeet _
      have hopen : IsOpen ((g ⁻¹' W)ᶜᶜ) := by
        have hfin : (g ⁻¹' W)ᶜ ⊆ ({0, 1} : Set unitInterval) := by
          intro t ht
          by_contra hnot
          simp only [mem_insert_iff, mem_singleton_iff, not_or] at hnot
          exact ht (hsub t hnot.1 hnot.2)
        have hcl : IsClosed (g ⁻¹' W)ᶜ :=
          ((Set.finite_singleton (1 : unitInterval)).insert 0 |>.subset hfin).isClosed
        exact hcl.isOpen_compl
      rwa [compl_compl] at hopen
    · push Not at hmeet
      have heq : g ⁻¹' W = ({0, 1} : Set unitInterval)ᶜ ∩ q ⁻¹' (inl ⁻¹' W) := by
        ext t
        simp only [mem_preimage, mem_inter_iff, mem_compl_iff, mem_insert_iff,
          mem_singleton_iff, not_or, g]
        by_cases h0 : t = 0
        · simp [h0, hmeet α₁]
        · by_cases h1 : t = 1
          · simp [h1, hmeet α₂]
          · simp [h0, h1]
      rw [heq]
      exact (((Set.finite_singleton (1 : unitInterval)).insert 0).isClosed.isOpen_compl).inter
        (hW.1.preimage q.continuous)
  have hg_inj : Function.Injective g := by
    intro t₁ t₂ heq
    dsimp only [g] at heq
    by_cases h10 : t₁ = 0 <;> by_cases h20 : t₂ = 0
    · exact h10.trans h20.symm
    · simp only [h10, h20, ↓reduceIte] at heq
      split_ifs at heq with h21
      · exact (hne (inr_injective heq)).elim
      · exact (inl_ne_inr _ _ heq.symm).elim
    · simp only [h10, h20, ↓reduceIte] at heq
      split_ifs at heq with h11
      · exact (hne (inr_injective heq.symm)).elim
      · exact (inl_ne_inr _ _ heq).elim
    · simp only [h10, h20, ↓reduceIte] at heq
      by_cases h11 : t₁ = 1 <;> by_cases h21 : t₂ = 1
      · exact h11.trans h21.symm
      · simp only [h11, h21, ↓reduceIte] at heq
        exact (inl_ne_inr _ _ heq.symm).elim
      · simp only [h11, h21, ↓reduceIte] at heq
        exact (inl_ne_inr _ _ heq).elim
      · simp only [h11, h21, ↓reduceIte] at heq
        exact hq (inl_injective heq)
  refine ⟨{ toFun := g
            continuous_toFun := hg_cont
            source' := by simp [g]
            target' := by simp [g] }, hg_inj, fun t ↦ ?_⟩
  change (∃ y, g t = inl y) ∨ g t = inr α₁ ∨ g t = inr α₂
  dsimp only [g]
  split_ifs
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr rfl)
  · exact Or.inl ⟨q t, rfl⟩

/-- Every basic open set `upTo α` is arc connected when `X` is arc connected and nontrivial. -/
theorem injectivelyPathConnectedSpace_upTo [InjectivelyPathConnectedSpace X] [Nontrivial X]
    (α : OmegaOne) :
    InjectivelyPathConnectedSpace (upTo (X := X) α) := by
  refine ⟨fun z₁ z₂ hne ↦ ?_⟩
  have lift : ∀ {u v : upTo (X := X) α} (p : Path u.val v.val), Function.Injective p →
      (∀ t, p t ∈ upTo α) → ∃ q : Path u v, Function.Injective q := fun p hp hmem ↦
    ⟨{ toFun := fun t ↦ ⟨p t, hmem t⟩
       continuous_toFun := p.continuous.subtype_mk _
       source' := Subtype.ext p.source
       target' := Subtype.ext p.target },
     fun _ _ h ↦ hp (congrArg Subtype.val h)⟩
  rcases z₁ with ⟨x₁ | β₁, h₁⟩ <;> rcases z₂ with ⟨x₂ | β₂, h₂⟩
  · have hx : x₁ ≠ x₂ := fun h ↦ hne (Subtype.ext (congrArg inl h))
    obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₁ x₂ hx
    exact lift (q.map continuous_inl) (inl_injective.comp hq) fun _ ↦ trivial
  · obtain ⟨p, hp, hmem⟩ := exists_injective_path_inl_inr x₁ β₂
    refine lift (u := ⟨inl x₁, h₁⟩) (v := ⟨inr β₂, h₂⟩) p hp fun t ↦ ?_
    rcases hmem t with ⟨y, hy⟩ | hy
    · rw [hy]; trivial
    · rw [hy]; exact h₂
  · obtain ⟨p, hp, hmem⟩ := exists_injective_path_inl_inr x₂ β₁
    refine lift (u := ⟨inr β₁, h₁⟩) (v := ⟨inl x₂, h₂⟩) p.symm
      (hp.comp unitInterval.symm_bijective.injective) fun t ↦ ?_
    rcases hmem (unitInterval.symm t) with ⟨y, hy⟩ | hy
    · change p (unitInterval.symm t) ∈ upTo α
      rw [hy]; trivial
    · change p (unitInterval.symm t) ∈ upTo α
      rw [hy]; exact h₁
  · have hβ : β₁ ≠ β₂ := fun h ↦ hne (Subtype.ext (congrArg inr h))
    obtain ⟨p, hp, hmem⟩ := exists_injective_path_inr_inr (X := X) hβ
    refine lift (u := ⟨inr β₁, h₁⟩) (v := ⟨inr β₂, h₂⟩) p hp fun t ↦ ?_
    rcases hmem t with ⟨y, hy⟩ | hy | hy
    · rw [hy]; trivial
    · rw [hy]; exact h₁
    · rw [hy]; exact h₂

/-- `RightOrderOmegaOneTail X` is arc connected whenever `X` is arc connected and nontrivial. -/
instance injectivelyPathConnectedSpace [InjectivelyPathConnectedSpace X] [Nontrivial X] :
    InjectivelyPathConnectedSpace (RightOrderOmegaOneTail X) := by
  refine ⟨fun z₁ z₂ hne ↦ ?_⟩
  rcases z₁ with x₁ | α₁ <;> rcases z₂ with x₂ | α₂
  · have hx : x₁ ≠ x₂ := fun h ↦ hne (congrArg inl h)
    obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path x₁ x₂ hx
    exact ⟨q.map continuous_inl, inl_injective.comp hq⟩
  · obtain ⟨p, hp, _⟩ := exists_injective_path_inl_inr x₁ α₂
    exact ⟨p, hp⟩
  · obtain ⟨p, hp, _⟩ := exists_injective_path_inl_inr x₂ α₁
    exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective⟩
  · have hα : α₁ ≠ α₂ := fun h ↦ hne (congrArg inr h)
    obtain ⟨p, hp, _⟩ := exists_injective_path_inr_inr (X := X) hα
    exact ⟨p, hp⟩

/-- `RightOrderOmegaOneTail X` is locally arc connected whenever `X` is locally arc connected,
arc connected, and nontrivial. -/
instance locallyInjectivelyPathConnectedSpace [LocallyInjectivelyPathConnectedSpace X]
    [InjectivelyPathConnectedSpace X]
    [Nontrivial X] : LocallyInjectivelyPathConnectedSpace (RightOrderOmegaOneTail X) := by
  refine ⟨fun z U hU hz ↦ ?_⟩
  rcases z with x | α
  · obtain ⟨V, hV, hxV, hVU, hVarc⟩ :=
      LocallyInjectivelyPathConnectedSpace.exists_open x (inl ⁻¹' U) hU.1 hz
    refine ⟨inl '' V, isOpenEmbedding_inl.isOpenMap V hV, ⟨x, hxV, rfl⟩,
      image_subset_iff.2 hVU, ?_⟩
    refine ⟨fun a b hab ↦ ?_⟩
    obtain ⟨xa, hxaV, hxa⟩ := a.property
    obtain ⟨xb, hxbV, hxb⟩ := b.property
    have hxne : (⟨xa, hxaV⟩ : V) ≠ ⟨xb, hxbV⟩ := fun h ↦
      hab (Subtype.ext (hxa.symm.trans ((congrArg (fun v : V ↦ inl v.val) h).trans hxb)))
    obtain ⟨q, hq⟩ := hVarc.exists_injective_path ⟨xa, hxaV⟩ ⟨xb, hxbV⟩ hxne
    refine ⟨{ toFun := fun t ↦ ⟨inl (q t).val, ⟨(q t).val, (q t).property, rfl⟩⟩
              continuous_toFun :=
                (continuous_inl.comp (continuous_subtypeVal.comp q.continuous)).subtype_mk _
              source' := Subtype.ext (by simpa [q.source] using hxa)
              target' := Subtype.ext (by simpa [q.target] using hxb) },
      fun _ _ h ↦ hq (Subtype.ext (inl_injective (congrArg Subtype.val h)))⟩
  · refine ⟨upTo α, isOpen_upTo α, (le_rfl : α ≤ α), fun w hw ↦ ?_,
      injectivelyPathConnectedSpace_upTo α⟩
    rcases w with x | β
    · exact hU.2.2 ⟨α, hz⟩ x
    · exact hU.2.1 α β hw hz

/-- Local arc connectedness reflects to the open subspace `X`. -/
theorem not_locallyInjectivelyPathConnectedSpace_of_not
    (h : ¬LocallyInjectivelyPathConnectedSpace X) :
    ¬LocallyInjectivelyPathConnectedSpace (RightOrderOmegaOneTail X) := fun hLA ↦ by
  refine h ⟨fun x U hUo hxU ↦ ?_⟩
  obtain ⟨W, hWo, hxW, hWU, hWarc⟩ :=
    hLA.exists_open (inl x) (inl '' U) (isOpenEmbedding_inl.isOpenMap U hUo) ⟨x, hxU, rfl⟩
  refine ⟨inl ⁻¹' W, hWo.preimage continuous_inl, hxW, fun y hy ↦ ?_, ?_⟩
  · obtain ⟨u, huU, hueq⟩ := hWU hy
    exact inl_injective hueq ▸ huU
  · let e : (inl ⁻¹' W : Set X) ≃ₜ W :=
      { toFun := fun y ↦ ⟨inl y.val, y.property⟩
        invFun := fun z ↦ ⟨(hWU z.property).choose, by
          have hspec := (hWU z.property).choose_spec
          change inl (hWU z.property).choose ∈ W
          rw [hspec.2]
          exact z.property⟩
        left_inv := fun y ↦ Subtype.ext (inl_injective (hWU y.property).choose_spec.2)
        right_inv := fun z ↦ Subtype.ext (hWU z.property).choose_spec.2
        continuous_toFun := (continuous_inl.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := by
          rw [continuous_induced_rng, isOpenEmbedding_inl.isInducing.continuous_iff]
          convert continuous_subtypeVal using 1
          ext z
          exact (hWU z.property).choose_spec.2 }
    exact (Homeomorph.injectivelyPathConnectedSpace_iff e).2 hWarc

/-- Any injective path in `RightOrderOmegaOneTail X` starting at `inl x` yields an injective
continuous map `unitInterval → X` starting at `x`. -/
private theorem exists_injective_continuous_unitInterval_of_injectivelyPathConnectedSpace
    [InjectivelyPathConnectedSpace (RightOrderOmegaOneTail X)] (x : X) :
    ∃ f : unitInterval → X, Continuous f ∧ Function.Injective f ∧ f 0 = x := by
  classical
  obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path (inl x) (inr pt0)
      (inl_ne_inr x pt0)
  have hopen : IsOpen (γ ⁻¹' range inl) :=
    isOpenEmbedding_inl.isOpen_range.preimage γ.continuous
  have h0 : (0 : unitInterval) ∈ γ ⁻¹' range inl := ⟨x, γ.source.symm⟩
  obtain ⟨δ, hδpos, hδsub⟩ := Metric.isOpen_iff.1 hopen 0 h0
  let ε : ℝ := min (δ / 2) 1
  have hεpos : 0 < ε := lt_min (half_pos hδpos) zero_lt_one
  have hεle1 : ε ≤ 1 := min_le_right _ _
  have hεltδ : ε < δ := (min_le_left _ _).trans_lt (half_lt_self hδpos)
  let scale : unitInterval → unitInterval := fun t ↦
    ⟨t.val * ε, mul_nonneg t.property.1 hεpos.le,
      (mul_le_mul_of_nonneg_right t.property.2 hεpos.le).trans (by simpa using hεle1)⟩
  have hscale_cont : Continuous scale :=
    (continuous_subtypeVal.mul continuous_const).subtype_mk _
  have hscale_inj : Function.Injective scale := fun t₁ t₂ h ↦ by
    have hv : t₁.val * ε = t₂.val * ε := congrArg Subtype.val h
    exact Subtype.ext (mul_right_cancel₀ hεpos.ne' hv)
  have hscale_mem : ∀ t : unitInterval, scale t ∈ Metric.ball (0 : unitInterval) δ := fun t ↦ by
    change |t.val * ε - 0| < δ
    rw [sub_zero, abs_of_nonneg (mul_nonneg t.property.1 hεpos.le)]
    exact ((mul_le_mul_of_nonneg_right t.property.2 hεpos.le).trans (by simp)).trans_lt hεltδ
  have hlift : ∀ t : unitInterval, ∃ y : X, inl y = γ (scale t) :=
    fun t ↦ hδsub (hscale_mem t)
  choose f hf using hlift
  have hf_cont : Continuous f := by
    rw [isOpenEmbedding_inl.isInducing.continuous_iff]
    have hcomp : (inl ∘ f) = γ ∘ scale := funext hf
    rw [hcomp]
    exact γ.continuous.comp hscale_cont
  have hf_inj : Function.Injective f := fun t₁ t₂ h ↦
    hscale_inj (hγ ((hf t₁).symm.trans ((congrArg inl h).trans (hf t₂))))
  have hf0 : f 0 = x := by
    apply inl_injective
    have hs0 : scale 0 = 0 := Subtype.ext (by simp [scale])
    rw [hf 0, hs0, γ.source]
  exact ⟨f, hf_cont, hf_inj, hf0⟩

/-- If `X` has an isolated point, `RightOrderOmegaOneTail X` is not arc connected. -/
theorem not_injectivelyPathConnectedSpace_of_hasIsolatedPoint (h : HasIsolatedPoint X) :
    ¬InjectivelyPathConnectedSpace (RightOrderOmegaOneTail X) := fun _ ↦ by
  obtain ⟨x, hx⟩ := h
  obtain ⟨f, hfc, hfinj, hf0⟩ :=
    exists_injective_continuous_unitInterval_of_injectivelyPathConnectedSpace (X := X) x
  have hpre : f ⁻¹' {x} = {0} := by
    ext t
    simp only [mem_preimage, mem_singleton_iff]
    exact ⟨fun ht ↦ hfinj (ht.trans hf0.symm), fun ht ↦ ht ▸ hf0⟩
  have ho : IsOpen ({0} : Set unitInterval) := hpre ▸ hx.preimage hfc
  have hall : ({0} : Set unitInterval) = univ :=
    IsClopen.eq_univ ⟨isClosed_singleton, ho⟩ (singleton_nonempty 0)
  have h1 : (1 : unitInterval) ∈ ({0} : Set unitInterval) := hall ▸ mem_univ 1
  exact one_ne_zero h1

/-- If `X` is nonempty of cardinality strictly below continuum, `RightOrderOmegaOneTail X` is not
arc connected. -/
theorem not_injectivelyPathConnectedSpace_of_cardinalityLessThanContinuum [Nonempty X]
    (h : CardinalityLessThanContinuum X) :
    ¬InjectivelyPathConnectedSpace (RightOrderOmegaOneTail X) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨f, -, hfinj, -⟩ :=
    exists_injective_continuous_unitInterval_of_injectivelyPathConnectedSpace (X := X) x
  let g : ULift unitInterval → X := fun t ↦ f t.down
  have hginj : Function.Injective g := fun t₁ t₂ heq ↦ ULift.ext (hfinj heq)
  have hcard : Cardinal.mk (ULift unitInterval) ≤ Cardinal.mk X :=
    Cardinal.mk_le_of_injective hginj
  have hcont : Cardinal.continuum = Cardinal.mk (ULift unitInterval) := by
    rw [Cardinal.mk_uLift, show Cardinal.mk unitInterval = Cardinal.continuum from
      Cardinal.mk_Icc_real zero_lt_one, Cardinal.lift_continuum]
  exact not_lt_of_ge (hcont.le.trans hcard) h

/-- If `X` is nonempty and totally path disconnected, `RightOrderOmegaOneTail X` is not arc
connected. -/
theorem not_injectivelyPathConnectedSpace_of_totallyPathDisconnectedSpace [Nonempty X]
    [TotallyPathDisconnectedSpace X] :
    ¬InjectivelyPathConnectedSpace (RightOrderOmegaOneTail X) := fun _ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨f, hfc, hfinj, -⟩ :=
    exists_injective_continuous_unitInterval_of_injectivelyPathConnectedSpace (X := X) x
  have heq : f 0 = f 1 := TotallyPathDisconnectedSpace.eq_of_joined _ _
    ⟨{ toFun := f, continuous_toFun := hfc, source' := rfl, target' := rfl }⟩
  exact zero_ne_one (hfinj heq)

end RightOrderOmegaOneTail

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.RightOrderOmegaOneTailBounded
section _Consolidated_009

/-!
# Failure of ω-boundedness in right-order tails

The closure of the least tail point contains every point in the tail. No member of the
increasing open cover by bounded initial segments contains all these points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.RightOrderOmegaOneTail

/-- The right-order tail extension is never ω-bounded, even when the base is empty. -/
theorem not_omegaBounded {X : Type*} [TopologicalSpace X] :
    ¬∀ s : Set (RightOrderOmegaOneTail X), s.Countable → IsCompact (closure s) := by
  intro h
  have hc := h {inr ⊥} (countable_singleton _)
  have hm : Monotone (upTo (X := X)) := by
    intro α β hab z hz
    rcases z with x | γ
    · trivial
    · exact (show γ ≤ α from hz).trans hab
  obtain ⟨α, hα⟩ := hc.elim_directed_cover upTo isOpen_upTo (by
    intro z _
    rcases z with x | β
    · exact mem_iUnion.mpr ⟨⊥, trivial⟩
    · exact mem_iUnion.mpr ⟨β, (le_rfl : β ≤ β)⟩) hm.directed_le
  obtain ⟨β, hβ⟩ := exists_gt α
  exact hβ.not_ge (hα ((specializes_inr_inr (bot_le : ⊥ ≤ β)).mem_closure))

end TopologyByExample.RightOrderOmegaOneTail

end

end _Consolidated_009
