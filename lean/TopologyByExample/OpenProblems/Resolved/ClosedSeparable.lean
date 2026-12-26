/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.Instances.CantorSet
import Mathlib.Data.Nat.Pairing
import Mathlib.Topology.Maps.Proper.CompactlyGenerated

/-!
# Function spaces whose closed subspaces are separable

Suppose that every closed subspace of `C_p(X)` is separable. Then every open subset of `X` is a
countable union of cozero sets, so `X` is normal, and `C_p(Y)` is a continuous image of `C_p(X)`
for closed `Y ⊆ X` by Tietze's theorem. So the closed subspaces of `C_p(Y)` are separable too.

If moreover `X` is zero-dimensional, then two sets which are separated by a continuous function are
separated by a clopen set. So every continuous function on `X` factors through a fixed continuous
map of the product of a countable discrete space and the Cantor set to the line, and a pair of
functions factors through this product in the same way. As the product is a closed subspace of
the line, the square of `C_p(X)` is a continuous image of a closed subspace of `C_p(X)`, and hence
its closed subspaces are separable.

These are positive answers to two questions of Tkachuk.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ClosedSeparable

open TkachukCpOpenProblems

/-- Every closed subspace is separable. -/
private def CS (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∀ F : Set Z, IsClosed F → SeparableSpace F

/-- Continuous images of closed subspaces inherit the property. -/
private theorem CS.image {Z Z' : Type*} [TopologicalSpace Z] [TopologicalSpace Z'] (h : CS Z)
    {F : Set Z} (hF : IsClosed F) {φ : F → Z'} (hφ : Continuous φ) (hs : Function.Surjective φ) :
    CS Z' := by
  intro G hG
  have hH : IsClosed (Subtype.val '' (φ ⁻¹' G)) :=
    hF.isClosedEmbedding_subtypeVal.isClosedMap _ (hG.preimage hφ)
  have := h _ hH
  have hmem (z : Subtype.val '' (φ ⁻¹' G)) : ∃ hz : z.val ∈ F, φ ⟨z, hz⟩ ∈ G := by
    obtain ⟨_, a, ha, rfl⟩ := z
    exact ⟨a.property, ha⟩
  let ψ : Subtype.val '' (φ ⁻¹' G) → G := fun z ↦ ⟨φ ⟨z, (hmem z).choose⟩, (hmem z).choose_spec⟩
  have hψ : Continuous ψ := (hφ.comp (continuous_subtypeVal.subtype_mk _)).subtype_mk _
  have hψs : Function.Surjective ψ := by
    rintro ⟨y, hy⟩
    obtain ⟨a, rfl⟩ := hs y
    exact ⟨⟨a, a, hy, rfl⟩, rfl⟩
  exact hψs.denseRange.separableSpace hψ

variable {X : Type} [TopologicalSpace X]

private theorem continuous_eval (x : X) : Continuous fun f : CpSpace X ↦ f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- A sequence in a closed set which approximates all of its members at each point. -/
private theorem CS.exists_seq (h : CS (CpSpace X)) {F : Set (CpSpace X)} (hF : IsClosed F)
    (hne : F.Nonempty) : ∃ d : ℕ → CpSpace X, (∀ n, d n ∈ F) ∧
      ∀ f ∈ F, ∀ x, ∀ O : Set ℝ, IsOpen O → f.val x ∈ O → ∃ n, (d n).val x ∈ O := by
  have := h F hF
  have := hne.to_subtype
  obtain ⟨u, hu⟩ := exists_dense_seq F
  refine ⟨fun n ↦ (u n).val, fun n ↦ (u n).property, fun f hf x O hO hfO ↦ ?_⟩
  obtain ⟨n, hn⟩ := hu.exists_mem_open (hO.preimage ((continuous_eval x).comp
    continuous_subtypeVal)) ⟨⟨f, hf⟩, hfO⟩
  exact ⟨n, hn⟩

/-! ### Closed subspaces of `X` -/

private theorem CS.separatingCover [T35Space X] (h : CS (CpSpace X)) {A B : Set X}
    (hB : IsClosed B) (hAB : Disjoint A B) : HasSeparatingCover A B := by
  let F : Set (CpSpace X) := {f | ∀ x ∈ B, f.val x = 0}
  have hF : IsClosed F := by
    simp only [F, ofPred_forall]
    exact isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_eval x) continuous_const
  obtain ⟨d, hdF, hd⟩ := h.exists_seq hF ⟨⟨fun _ ↦ 0, continuous_const⟩, fun _ _ ↦ rfl⟩
  refine ⟨fun n ↦ {x | 1 / 2 < (d n).val x}, fun x hx ↦ ?_, fun n ↦
    ⟨isOpen_lt continuous_const (d n).property, ?_⟩⟩
  · obtain ⟨f, hf, hfx, hfB⟩ := CompletelyRegularSpace.completely_regular x B hB
      (disjoint_left.1 hAB hx)
    let g : CpSpace X := ⟨fun x ↦ 1 - (f x : ℝ),
      continuous_const.sub (continuous_subtypeVal.comp hf)⟩
    have hg : g ∈ F := fun y hy ↦ by
      change 1 - (f y : ℝ) = 0
      rw [hfB hy]
      simp
    refine mem_iUnion.2 (hd g hg x (Ioi (1 / 2)) isOpen_Ioi ?_)
    change 1 / 2 < 1 - (f x : ℝ)
    rw [hfx]
    norm_num
  · have h1 : closure {x | 1 / 2 < (d n).val x} ⊆ {x | 1 / 2 ≤ (d n).val x} :=
      closure_minimal (fun x hx ↦ le_of_lt (mem_ofPred_eq.mp hx))
        (isClosed_le continuous_const (d n).property)
    refine disjoint_left.2 fun x hx hxB ↦ ?_
    have h2 : 1 / 2 ≤ (d n).val x := h1 hx
    rw [hdF n x hxB] at h2
    norm_num at h2

private theorem CS.normalSpace [T35Space X] (h : CS (CpSpace X)) : NormalSpace X :=
  ⟨fun _ _ hA hB hAB ↦ hasSeparatingCovers_iff_separatedNhds.1
    ⟨h.separatingCover hB hAB, h.separatingCover hA hAB.symm⟩⟩

/-- **TBE-OP-2751**, positive answer. -/
theorem op2751 : CpClosedSeparableHereditaryToClosedSubspaces := by
  intro X _ Y _ hY h
  have h : CS (CpSpace X) := h
  have := h.normalSpace
  let r (f : (univ : Set (CpSpace X))) : CpSpace Y :=
    ⟨fun y ↦ f.val.val y.val, f.val.property.comp continuous_subtypeVal⟩
  refine h.image isClosed_univ (φ := r) ?_ fun g ↦ ?_
  · exact (continuous_pi fun y : Y ↦
      (continuous_eval y.val).comp continuous_subtypeVal).subtype_mk _
  · obtain ⟨f, hf⟩ := ContinuousMap.exists_restrict_eq hY (⟨g.val, g.property⟩ : C(Y, ℝ))
    exact ⟨⟨⟨f, f.continuous⟩, trivial⟩, Subtype.ext (funext fun y ↦ ContinuousMap.congr_fun hf y)⟩

/-! ### Zero-dimensional spaces -/

open Classical in
private noncomputable def char (V : Set X) (hV : IsClopen V) : CpSpace X :=
  ⟨fun x ↦ if x ∈ V then 1 else 0, continuous_const.if (fun x hx ↦ by
    have hx : x ∈ frontier V := hx
    rw [hV.frontier_eq] at hx
    exact hx.elim) continuous_const⟩

/-- Open sets are countable unions of clopen sets. -/
private theorem CS.exists_clopen_cover [ZeroDimensionalSpace X] (h : CS (CpSpace X)) {O : Set X}
    (hO : IsOpen O) : ∃ V : ℕ → Set X, (∀ n, IsClopen (V n)) ∧ (∀ n, V n ⊆ O) ∧
      ∀ x ∈ O, ∃ n, x ∈ V n := by
  let F : Set (CpSpace X) := {f | (∀ x, f.val x ∈ ({0, 1} : Set ℝ)) ∧ ∀ x ∉ O, f.val x = 0}
  have hF : IsClosed F := by
    have h1 : F = (⋂ x, {f : CpSpace X | f.val x ∈ ({0, 1} : Set ℝ)}) ∩
        ⋂ x, ⋂ (_ : x ∉ O), {f : CpSpace X | f.val x = 0} := by
      ext f
      simp [F]
    rw [h1]
    exact (isClosed_iInter fun x ↦ (toFinite _).isClosed.preimage (continuous_eval x)).inter
      (isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦
        isClosed_eq (continuous_eval x) continuous_const)
  obtain ⟨d, hdF, hd⟩ := h.exists_seq hF
    ⟨⟨fun _ ↦ 0, continuous_const⟩, fun _ ↦ .inl rfl, fun _ _ ↦ rfl⟩
  have hval (n : ℕ) (x : X) : (d n).val x = 1 ↔ 1 / 2 < (d n).val x := by
    rcases (hdF n).1 x with h | h
    · rw [h]
      norm_num
    · rw [show (d n).val x = 1 from h]
      norm_num
  refine ⟨fun n ↦ {x | (d n).val x = 1}, fun n ↦
    ⟨isClosed_eq (d n).property continuous_const, ?_⟩, fun n x hx ↦ ?_, fun x hx ↦ ?_⟩
  · simp only [hval]
    exact isOpen_lt continuous_const (d n).property
  · by_contra hxO
    have h1 : (d n).val x = 1 := hx
    rw [(hdF n).2 x hxO] at h1
    exact zero_ne_one h1
  · obtain ⟨V, hV, hxV, hVO⟩ := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1
      inferInstance).exists_subset_of_mem_open hx hO
    have hg : char V hV ∈ F := by
      refine ⟨fun y ↦ ?_, fun y hy ↦ ite_eq_right fun h ↦ hy (hVO h)⟩
      by_cases hy : y ∈ V
      · exact .inr (ite_eq_left hy)
      · exact .inl (ite_eq_right hy)
    have h1 : (char V hV).val x = 1 := ite_eq_left hxV
    obtain ⟨n, hn⟩ := hd _ hg x (Ioi (1 / 2)) isOpen_Ioi (by rw [h1, mem_Ioi]; norm_num)
    exact ⟨n, (hval n x).2 hn⟩

/-- The first index of a set of a cover by clopen sets is a continuous function. -/
private theorem exists_index {C : ℕ → Set X} (hC : ∀ n, IsClopen (C n)) (hcov : ∀ x, ∃ n, x ∈ C n) :
    ∃ m : X → ℕ, Continuous m ∧ ∀ x, x ∈ C (m x) := by
  classical
  refine ⟨fun x ↦ Nat.find (hcov x), continuous_discrete_rng.2 fun n ↦ ?_, fun x ↦
    Nat.find_spec (hcov x)⟩
  have h : (fun x ↦ Nat.find (hcov x)) ⁻¹' {n} = C n ∩ ⋂ j ∈ {j | j < n}, (C j)ᶜ := by
    ext x
    simp only [mem_preimage, mem_singleton_iff, Nat.find_eq_iff, mem_inter_iff, mem_iInter,
      mem_compl_iff, mem_ofPred_eq]
  rw [h]
  exact (hC n).isOpen.inter ((finite_lt_nat n).isOpen_biInter fun j _ ↦ (hC j).compl.isOpen)

/-- Two open sets which cover the space can be shrunk to a set and its complement. -/
private theorem CS.exists_clopen [ZeroDimensionalSpace X] (h : CS (CpSpace X)) {O O' : Set X}
    (hO : IsOpen O) (hO' : IsOpen O') (hc : ∀ x, x ∈ O ∨ x ∈ O') :
    ∃ P : Set X, IsClopen P ∧ P ⊆ O ∧ Pᶜ ⊆ O' := by
  obtain ⟨V, hV, hVO, hVc⟩ := h.exists_clopen_cover hO
  obtain ⟨W, hW, hWO, hWc⟩ := h.exists_clopen_cover hO'
  obtain ⟨m, hm, hmem⟩ := exists_index (C := fun n ↦ V n ∪ W n) (fun n ↦ (hV n).union (hW n))
    fun x ↦ (hc x).elim (fun h ↦ (hVc x h).imp fun _ ↦ .inl) fun h ↦ (hWc x h).imp fun _ ↦ .inr
  have ho {S : ℕ → Set X} (hS : ∀ n, IsOpen (S n)) : IsOpen {x | x ∈ S (m x)} := by
    have h1 : {x | x ∈ S (m x)} = ⋃ n, m ⁻¹' {n} ∩ S n := by
      ext x
      simp
    rw [h1]
    exact isOpen_iUnion fun n ↦ ((isOpen_discrete _).preimage hm).inter (hS n)
  refine ⟨{x | x ∈ V (m x)}, ⟨⟨?_⟩, ho fun n ↦ (hV n).isOpen⟩, fun x hx ↦ hVO _ hx, fun x hx ↦
    hWO _ ((hmem x).resolve_left hx)⟩
  exact ho (S := fun n ↦ (V n)ᶜ) fun n ↦ (hV n).compl.isOpen

/-! ### Expansions -/

private def sign (b : Bool) : ℝ := if b then 1 else -1

private theorem abs_sign (b : Bool) : |sign b| = 1 := by cases b <;> simp [sign]

private noncomputable def term (i : ℕ) (b : Bool) : ℝ := 1 / 3 * (2 / 3) ^ i * sign b

private theorem abs_term (i : ℕ) (b : Bool) : ‖term i b‖ ≤ 1 / 3 * (2 / 3) ^ i := by
  rw [term, Real.norm_eq_abs, abs_mul, abs_sign, mul_one, abs_of_nonneg (by positivity)]

private theorem summable_bound : Summable fun i : ℕ ↦ 1 / 3 * (2 / 3 : ℝ) ^ i :=
  (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _

/-- The value of an expansion with digits `±1`. -/
private noncomputable def value (b : ℕ → Bool) : ℝ := ∑' i, term i (b i)

private theorem continuous_value : Continuous value :=
  continuous_tsum (fun i ↦ (continuous_of_discreteTopology (f := term i)).comp (continuous_apply i))
    summable_bound fun i b ↦ abs_term i (b i)

private theorem CS.exists_digits [ZeroDimensionalSpace X] (h : CS (CpSpace X)) {f : X → ℝ}
    (hf : Continuous f) (hf1 : ∀ x, |f x| ≤ 1) :
    ∃ c : X → ℕ → Bool, Continuous c ∧ ∀ x, value (c x) = f x := by
  classical
  let S := {f : X → ℝ // Continuous f ∧ ∀ x, |f x| ≤ 1}
  have hP (f : S) : ∃ P : Set X, IsClopen P ∧ P ⊆ {x | -(1 / 3) < f.val x} ∧
      Pᶜ ⊆ {x | f.val x < 1 / 3} :=
    h.exists_clopen (isOpen_lt continuous_const f.property.1)
      (isOpen_lt f.property.1 continuous_const) fun x ↦ by
        rcases lt_or_ge (f.val x) (1 / 3) with h | h
        · exact .inr h
        · exact .inl (show -(1 / 3) < f.val x by linarith)
  choose P hP hP1 hP2 using hP
  let digit (f : S) (x : X) : Bool := decide (x ∈ P f)
  have hdigit (f : S) : Continuous (digit f) := by
    rw [continuous_bool_rng true]
    convert hP f using 1
    ext x
    simp [digit]
  let next (f : S) : S := ⟨fun x ↦ 3 / 2 * (f.val x - 1 / 3 * sign (digit f x)),
    continuous_const.mul (f.property.1.sub (continuous_const.mul
      ((continuous_of_discreteTopology (f := sign)).comp (hdigit f)))), fun x ↦ by
      have h1 := abs_le.1 (f.property.2 x)
      by_cases hx : x ∈ P f
      · have h2 : -(1 / 3) < f.val x := hP1 f hx
        have h3 : digit f x = true := decide_eq_true hx
        simp only [h3, sign, ite_true]
        exact abs_le.2 ⟨by linarith, by linarith⟩
      · have h2 : f.val x < 1 / 3 := hP2 f hx
        have h3 : digit f x = false := decide_eq_false hx
        simp only [h3, sign, Bool.false_eq_true, ite_false]
        exact abs_le.2 ⟨by linarith, by linarith⟩⟩
  let H : ℕ → S := fun n ↦ Nat.rec ⟨f, hf, hf1⟩ (fun _ g ↦ next g) n
  refine ⟨fun x n ↦ digit (H n) x, continuous_pi fun n ↦ hdigit (H n), fun x ↦ ?_⟩
  have hsum (n : ℕ) : ∑ i ∈ Finset.range n, term i (digit (H i) x) =
      f x - (2 / 3) ^ n * (H n).val x := by
    induction n with
    | zero =>
      change _ = f x - (2 / 3) ^ 0 * f x
      simp
    | succ n ih =>
      have h1 : (H (n + 1)).val x = 3 / 2 * ((H n).val x - 1 / 3 * sign (digit (H n) x)) := rfl
      rw [Finset.sum_range_succ, ih, h1, term, pow_succ]
      ring
  have h1 : Tendsto (fun n ↦ f x - (2 / 3) ^ n * (H n).val x) atTop (𝓝 (f x - 0)) := by
    refine tendsto_const_nhds.sub (squeeze_zero_norm (a := fun n ↦ (2 / 3 : ℝ) ^ n) (fun n ↦ ?_)
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)))
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (by positivity)]
    exact mul_le_of_le_one_right (by positivity) ((H n).property.2 x)
  rw [sub_zero] at h1
  have h2 : Summable fun i ↦ term i (digit (H i) x) :=
    summable_bound.of_norm_bounded fun i ↦ abs_term i _
  refine tendsto_nhds_unique (h2.hasSum.tendsto_sum_nat.congr hsum) h1

/-- Every continuous function factors through the product of the natural numbers and the Cantor
set. -/
private theorem CS.exists_factor [ZeroDimensionalSpace X] (h : CS (CpSpace X)) (f : CpSpace X) :
    ∃ (m : X → ℕ) (c : X → ℕ → Bool), Continuous m ∧ Continuous c ∧
      ∀ x, ((m x : ℝ) + 1) * value (c x) = f.val x := by
  have hP (n : ℕ) : ∃ P : Set X, IsClopen P ∧ P ⊆ {x | |f.val x| < n + 1} ∧
      Pᶜ ⊆ {x | (n : ℝ) < |f.val x|} :=
    h.exists_clopen (isOpen_lt f.property.abs continuous_const)
      (isOpen_lt continuous_const f.property.abs) fun x ↦ by
        rcases lt_or_ge (|f.val x|) (n + 1) with h | h
        · exact .inl h
        · exact .inr (show (n : ℝ) < |f.val x| by linarith)
  choose P hP hP1 hP2 using hP
  obtain ⟨m, hm, hmem⟩ := exists_index hP fun x ↦ by
    obtain ⟨n, hn⟩ := exists_nat_ge |f.val x|
    refine ⟨n, ?_⟩
    by_contra hx
    exact (show (n : ℝ) < |f.val x| from hP2 n hx).not_ge hn
  have hpos (x : X) : (0 : ℝ) < m x + 1 := by positivity
  obtain ⟨c, hc, hcf⟩ := h.exists_digits (f := fun x ↦ f.val x / (m x + 1))
    (f.property.div (((continuous_of_discreteTopology (f := fun n : ℕ ↦ (n : ℝ))).comp hm).add
      continuous_const) fun x ↦ (hpos x).ne') fun x ↦ by
        rw [abs_div, abs_of_pos (hpos x), div_le_one (hpos x)]
        exact le_of_lt (hP1 _ (hmem x))
  exact ⟨m, c, hm, hc, fun x ↦ by rw [hcf, mul_div_cancel₀ _ (hpos x).ne']⟩

/-! ### The product of the natural numbers and the Cantor set -/

private noncomputable def cantor (b : ℕ → Bool) : ℝ := (cantorSetHomeomorphNatToBool.symm b).val

private theorem continuous_cantor : Continuous cantor :=
  continuous_subtypeVal.comp cantorSetHomeomorphNatToBool.symm.continuous

private theorem cantor_mem (b : ℕ → Bool) : cantor b ∈ Icc (0 : ℝ) 1 :=
  cantorSet_subset_unitInterval (cantorSetHomeomorphNatToBool.symm b).property

private noncomputable def code (z : ℕ × (ℕ → Bool)) : ℝ := 2 * z.1 + cantor z.2

private theorem isClosedEmbedding_code : IsClosedEmbedding code := by
  have hc : Continuous code := (continuous_const.mul
    ((continuous_of_discreteTopology (f := fun n : ℕ ↦ (n : ℝ))).comp continuous_fst)).add
      (continuous_cantor.comp continuous_snd)
  refine .of_continuous_injective_isClosedMap hc ?_ (IsProperMap.isClosedMap ?_)
  · rintro ⟨n, b⟩ ⟨n', b'⟩ h
    have h : 2 * (n : ℝ) + cantor b = 2 * n' + cantor b' := h
    have h1 := cantor_mem b
    have h2 := cantor_mem b'
    have h3 : (n : ℤ) = n' := by
      have h4 : (2 * n : ℝ) < 2 * n' + 2 := by linarith [h1.1, h2.2]
      have h5 : (2 * n' : ℝ) < 2 * n + 2 := by linarith [h1.2, h2.1]
      have h4 : 2 * n < 2 * n' + 2 := by exact_mod_cast h4
      have h5 : 2 * n' < 2 * n + 2 := by exact_mod_cast h5
      omega
    have h3 : n = n' := by exact_mod_cast h3
    subst h3
    have h6 : cantor b = cantor b' := add_left_cancel h
    exact Prod.ext rfl (cantorSetHomeomorphNatToBool.symm.injective (Subtype.ext h6))
  · refine isProperMap_iff_isCompact_preimage.2 ⟨hc, fun K hK ↦ ?_⟩
    obtain ⟨B, hB⟩ := hK.isBounded.subset_closedBall 0
    obtain ⟨N, hN⟩ := exists_nat_ge B
    refine (((finite_le_nat N).isCompact.prod isCompact_univ)).of_isClosed_subset
      (hK.isClosed.preimage hc) fun z hz ↦ ⟨?_, trivial⟩
    have h1 := hB hz
    rw [mem_closedBall_zero_iff, Real.norm_eq_abs] at h1
    have h2 : 2 * (z.1 : ℝ) + cantor z.2 ≤ B := (le_abs_self _).trans h1
    have h3 := (cantor_mem z.2).1
    have h4 : (0 : ℝ) ≤ z.1 := Nat.cast_nonneg _
    have h5 : (z.1 : ℝ) ≤ N := by linarith
    exact_mod_cast h5

/-- The two functions coded by a point. -/
private noncomputable def decode (k : ℕ → ℕ) (r : ℕ) (z : ℕ × (ℕ → Bool)) : ℝ :=
  ((k z.1 : ℝ) + 1) * value fun i ↦ z.2 (2 * i + r)

private theorem continuous_decode (k : ℕ → ℕ) (r : ℕ) : Continuous (decode k r) :=
  ((continuous_of_discreteTopology (f := fun n : ℕ ↦ (k n : ℝ) + 1)).comp continuous_fst).mul
    (continuous_value.comp (continuous_pi fun _ ↦ (continuous_apply _).comp continuous_snd))

/-- **TBE-OP-3214**, positive answer. -/
theorem op3214 : ZeroDimCpClosedSubspacesSeparableSquare := by
  intro X _ _ _ h
  have h : CS (CpSpace X) := h
  let E := isClosedEmbedding_code.isEmbedding.toHomeomorph
  let F : Set (CpSpace X) := {f | ∀ x, f.val x ∈ range code}
  have hF : IsClosed F := by
    simp only [F, ofPred_forall]
    exact isClosed_iInter fun x ↦ isClosedEmbedding_code.isClosed_range.preimage (continuous_eval x)
  let point (f : F) (x : X) : ℕ × (ℕ → Bool) := E.symm ⟨f.val.val x, f.property x⟩
  have hpoint (f : F) : Continuous (point f) :=
    E.symm.continuous.comp (f.val.property.subtype_mk _)
  have hpoint' (x : X) : Continuous fun f ↦ point f x :=
    E.symm.continuous.comp (((continuous_eval x).comp continuous_subtypeVal).subtype_mk _)
  let part (k : ℕ → ℕ) (r : ℕ) (f : F) : CpSpace X :=
    ⟨fun x ↦ decode k r (point f x), (continuous_decode k r).comp (hpoint f)⟩
  have hpart (k : ℕ → ℕ) (r : ℕ) : Continuous (part k r) :=
    (continuous_pi fun x ↦ (continuous_decode k r).comp (hpoint' x)).subtype_mk _
  refine h.image hF (φ := fun f ↦ (part (fun n ↦ n.unpair.1) 0 f, part (fun n ↦ n.unpair.2) 1 f))
    ((hpart _ _).prodMk (hpart _ _)) ?_
  rintro ⟨f, f'⟩
  obtain ⟨m, c, hm, hc, hf⟩ := h.exists_factor f
  obtain ⟨m', c', hm', hc', hf'⟩ := h.exists_factor f'
  let g : X → ℕ × (ℕ → Bool) := fun x ↦
    (Nat.pair (m x) (m' x), fun i ↦ if i % 2 = 0 then c x (i / 2) else c' x (i / 2))
  have hg : Continuous g := by
    refine .prodMk ((continuous_of_discreteTopology (f := fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2)).comp
      (hm.prodMk hm')) (continuous_pi fun i ↦ ?_)
    by_cases hi : i % 2 = 0
    · simp only [hi, ite_true]
      exact (continuous_apply _).comp hc
    · simp only [hi, ite_false]
      exact (continuous_apply _).comp hc'
  let u : F := ⟨⟨code ∘ g, isClosedEmbedding_code.continuous.comp hg⟩, fun x ↦ ⟨g x, rfl⟩⟩
  have hu (x : X) : point u x = g x := E.symm_apply_apply (g x)
  refine ⟨u, Prod.ext (Subtype.ext (funext fun x ↦ ?_)) (Subtype.ext (funext fun x ↦ ?_))⟩
  · change decode (fun n ↦ n.unpair.1) 0 (point u x) = f.val x
    rw [hu, ← hf x, decode]
    have h1 : (fun i ↦ (g x).2 (2 * i + 0)) = c x := funext fun i ↦ by
      change (if (2 * i + 0) % 2 = 0 then c x ((2 * i + 0) / 2) else c' x ((2 * i + 0) / 2)) = _
      rw [ite_eq_left (by omega), show (2 * i + 0) / 2 = i by omega]
    rw [h1, Nat.unpair_pair]
  · change decode (fun n ↦ n.unpair.2) 1 (point u x) = f'.val x
    rw [hu, ← hf' x, decode]
    have h1 : (fun i ↦ (g x).2 (2 * i + 1)) = c' x := funext fun i ↦ by
      change (if (2 * i + 1) % 2 = 0 then c x ((2 * i + 1) / 2) else c' x ((2 * i + 1) / 2)) = _
      rw [ite_eq_right (by omega), show (2 * i + 1) / 2 = i by omega]
    rw [h1, Nat.unpair_pair]

end TopologyByExample.OpenProblems.Resolved.ClosedSeparable

end
