/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.ContinuousMap.Compact

/-!
# Compact spaces with function spaces in `σ`-compact spaces

Let `X` be a compact Hausdorff space and let `C_p(X)` be a subspace of a `σ`-compact regular space
`Y` such that every point of `Y` is in the closure of a countable set of functions. We show that `X`
is metrizable.

By the Baire category theorem, one of the compact subsets of `Y` contains a ball of the Banach space
`C(X)`. Given at most continuum many pairs of distinct points of `X`, the separability of cubes with
at most continuum many factors divides the pairs into countably many classes, such that for each
class there is a point of `Y` near which all functions split all pairs of the class. So countably
many continuous functions split all the pairs.

It follows that the closure `F` of a countable set is metrizable: `F` has at most continuum many
countable families of continuous functions, so if none of them splits the points of `F`, then there
are continuum many pairs which are not split by countably many functions. If `X` is not separable,
choose points `x α`, `α < ω₁`, which are not in the closure of the previous points. The union of the
closures of the initial segments has at most continuum many points, so a continuous map to `ℝ^ω` is
injective on it. This contradicts the hereditary separability of `ℝ^ω`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SplitPairs

variable {X : Type} [TopologicalSpace X]

/-- A continuous function as a point of the function space. -/
private def toCp (f : C(X, ℝ)) : CpSpace X := ⟨f, f.continuous⟩

private theorem continuous_eval (x : X) : Continuous fun g : CpSpace X ↦ g.val x :=
  (continuous_apply x).comp continuous_subtypeVal

section Split

variable [CompactSpace X] [T2Space X]

/-- A continuous function with given values in the unit interval on a finite set. -/
private theorem interpolate {S : Set X} (hS : S.Finite) (v : S → ℝ)
    (hv : ∀ s, v s ∈ Icc (0 : ℝ) 1) : ∃ g : C(X, ℝ), ∀ s : S, g s.val = v s := by
  have := hS.to_subtype
  obtain ⟨g, -, hg⟩ := ContinuousMap.exists_restrict_eq_forall_mem_of_closed
    (⟨v, continuous_of_discreteTopology⟩ : C(S, ℝ)) (t := Icc (0 : ℝ) 1) hv ⟨0, by simp⟩ hS.isClosed
  exact ⟨g, fun s ↦ congrArg (fun h : C(S, ℝ) ↦ h s) hg⟩

omit [T2Space X] in
/-- A compact subset of the ambient space contains a ball of continuous functions. -/
private theorem exists_ball {Y : Type} [TopologicalSpace Y] [T2Space Y] [SigmaCompactSpace Y]
    {e : CpSpace X → Y} (he : Continuous e) : ∃ K : Set Y, IsCompact K ∧ ∃ f₀ : C(X, ℝ),
      ∃ δ : ℝ, 0 < δ ∧ ∀ g : C(X, ℝ), (∀ x, g x ∈ Icc (0 : ℝ) 1) → e (toCp (f₀ + δ • g)) ∈ K := by
  have hc : Continuous fun f : C(X, ℝ) ↦ e (toCp f) :=
    he.comp (continuous_induced_rng.mpr (continuous_pi fun x ↦ continuous_eval_const x))
  obtain ⟨n, f₀, hf₀⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun n ↦ (fun f : C(X, ℝ) ↦ e (toCp f)) ⁻¹' compactCovering Y n)
    (fun n ↦ (isCompact_compactCovering Y n).isClosed.preimage hc)
    (by rw [← preimage_iUnion, iUnion_compactCovering, preimage_univ])
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp isOpen_interior f₀ hf₀
  refine ⟨_, isCompact_compactCovering Y n, f₀, ε / 2, half_pos hε, fun g hg ↦ ?_⟩
  refine interior_subset (s := (fun f : C(X, ℝ) ↦ e (toCp f)) ⁻¹' compactCovering Y n) (hb ?_)
  rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left]
  refine lt_of_le_of_lt ((ContinuousMap.norm_le _ (half_pos hε).le).mpr fun x ↦ ?_)
    (half_lt_self hε)
  rw [ContinuousMap.smul_apply, smul_eq_mul, Real.norm_eq_abs, abs_mul, abs_of_pos (half_pos hε),
    abs_of_nonneg (hg x).1]
  exact mul_le_of_le_one_right (half_pos hε).le (hg x).2

/-- At most continuum many pairs of distinct points are split by countably many functions. -/
private theorem split {Y : Type} [TopologicalSpace Y] [T35Space Y] [SigmaCompactSpace Y]
    {e : CpSpace X → Y} (he : IsEmbedding e) (ho : QagtPartQ2.IsOmegaEmbedded (range e))
    {ι : Type} (hι : #ι ≤ 𝔠) (x z : ι → X) (hxz : ∀ i, x i ≠ z i) :
    ∃ s : ℕ → C(X, ℝ), ∀ i, ∃ n, s n (x i) ≠ s n (z i) := by
  classical
  obtain ⟨K, hK, f₀, δ, hδ, hball⟩ := exists_ball he.continuous
  -- a function that splits a given pair, with a neighbourhood
  have h1 (i : ι) : ∃ O O' : Set Y, IsOpen O ∧ closure O' ⊆ O ∧
      (∀ f : C(X, ℝ), e (toCp f) ∈ O → (f - f₀) (x i) ≠ (f - f₀) (z i)) ∧
      ∃ S : Set X, ∃ u : X → Set ℝ, ∃ v : X → Icc (0 : ℝ) 1, S.Finite ∧ (∀ t, IsOpen (u t)) ∧
        (∀ t, (v t : ℝ) ∈ u t) ∧
        ∀ g : C(X, ℝ), (∀ t ∈ S, g t ∈ u t) → e (toCp (f₀ + δ • g)) ∈ O' := by
    obtain ⟨h, h0, h1, h01⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := z i)) (isClosed_singleton (x := x i))
      (disjoint_singleton.mpr (hxz i).symm)
    have h0 : h (z i) = 0 := h0 rfl
    have h1 : h (x i) = 1 := h1 rfl
    let V : Set (CpSpace X) := {g | g.val (x i) - f₀ (x i) ≠ g.val (z i) - f₀ (z i)}
    have hV : IsOpen V := isOpen_ne_fun ((continuous_eval _).sub continuous_const)
      ((continuous_eval _).sub continuous_const)
    obtain ⟨O, hO, hOV⟩ := he.isInducing.isOpen_iff.mp hV
    have hmem : e (toCp (f₀ + δ • h)) ∈ O := by
      change toCp (f₀ + δ • h) ∈ e ⁻¹' O
      rw [hOV]
      change (f₀ (x i) + δ * h (x i)) - f₀ (x i) ≠ (f₀ (z i) + δ * h (z i)) - f₀ (z i)
      rw [h0, h1]
      simp [hδ.ne']
    obtain ⟨O', ⟨h3, h4⟩, h5⟩ :=
      ((nhds_basis_opens (e (toCp (f₀ + δ • h)))).nhds_closure.mem_iff).mp (hO.mem_nhds hmem)
    refine ⟨O, O', hO, h5, fun f hf ↦ ?_, ?_⟩
    · have : toCp f ∈ e ⁻¹' O := hf
      rw [hOV] at this
      exact this
    obtain ⟨U, hU, hUO⟩ := isOpen_induced_iff.mp (h4.preimage he.continuous)
    have hUO (f : CpSpace X) : f.val ∈ U ↔ e f ∈ O' := Set.ext_iff.mp hUO f
    have h6 : (toCp (f₀ + δ • h)).val ∈ U := (hUO _).mpr h3
    obtain ⟨I, u, hu, hs⟩ := isOpen_pi_iff.mp hU _ h6
    refine ⟨I, fun t ↦ if t ∈ I then {r | f₀ t + δ * r ∈ u t} else univ, fun t ↦ ⟨h t, h01 t⟩,
      I.finite_toSet, fun t ↦ ?_, fun t ↦ ?_, fun g hg ↦ ?_⟩
    · dsimp only
      split_ifs with ht
      · exact (hu t ht).1.preimage (by fun_prop)
      · exact isOpen_univ
    · dsimp only
      split_ifs with ht
      · exact (hu t ht).2
      · trivial
    · refine (hUO _).mp (hs fun t ht ↦ ?_)
      have := hg t ht
      simp only [Finset.mem_coe.mp ht, ite_true] at this
      exact this
  choose O O' hO hO' hsplit S u v hS hu hv hin using h1
  -- the coordinates that matter
  let T : Set X := ⋃ i, S i
  have hT : #T ≤ 𝔠 := by
    refine (mk_iUnion_le _).trans (mul_le_of_le aleph0_le_continuum hι (ciSup_le' fun i ↦ ?_))
    exact (hS i).countable.le_aleph0.trans aleph0_le_continuum
  obtain ⟨j⟩ : Nonempty (T ↪ (ℕ → Bool)) := by
    refine (le_def _ _).mp (hT.trans_eq ?_)
    simp
  have : Nonempty (Icc (0 : ℝ) 1) := ⟨⟨0, by simp⟩⟩
  have : SeparableSpace (T → Icc (0 : ℝ) 1) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective j j.injective
  obtain ⟨D, hD, hDd⟩ := exists_countable_dense (T → Icc (0 : ℝ) 1)
  have h2 (i : ι) : ∃ d ∈ D, ∀ t : T, t.val ∈ S i → (d t : ℝ) ∈ u i t.val := by
    have hfin : {t : T | t.val ∈ S i}.Finite := (hS i).preimage Subtype.val_injective.injOn
    have hop : IsOpen {d : T → Icc (0 : ℝ) 1 | ∀ t : T, t.val ∈ S i → (d t : ℝ) ∈ u i t.val} := by
      have : {d : T → Icc (0 : ℝ) 1 | ∀ t : T, t.val ∈ S i → (d t : ℝ) ∈ u i t.val} =
          ⋂ t ∈ {t : T | t.val ∈ S i}, {d | (d t : ℝ) ∈ u i t.val} := by
        ext d
        simp
      rw [this]
      exact hfin.isOpen_biInter fun t _ ↦
        (hu i t.val).preimage (continuous_subtypeVal.comp (continuous_apply t))
    obtain ⟨d, h, hd⟩ := hDd.inter_open_nonempty _ hop ⟨fun t ↦ v i t.val, fun t _ ↦ hv i t.val⟩
    exact ⟨d, hd, h⟩
  choose d hdD hd using h2
  -- one point for each class
  have h3 (c : T → Icc (0 : ℝ) 1) : ∃ A : Set Y, A ⊆ range e ∧ A.Countable ∧
      ∀ i, d i = c → ∃ y ∈ A, y ∈ O i := by
    obtain ⟨y, -, hy⟩ := hK.inter_iInter_nonempty (fun i : {i // d i = c} ↦ closure (O' i.val))
      (fun i ↦ isClosed_closure) fun F ↦ by
        have hfin : {t : X | ∃ i ∈ F, t ∈ S i.val}.Finite := by
          have : {t : X | ∃ i ∈ F, t ∈ S i.val} = ⋃ i ∈ F, S i.val := by ext; simp
          rw [this]
          exact F.finite_toSet.biUnion fun i _ ↦ hS i.val
        have hT' {t : X} (ht : ∃ i ∈ F, t ∈ S i.val) : t ∈ T := by
          obtain ⟨i, -, ht⟩ := ht
          exact mem_iUnion.mpr ⟨_, ht⟩
        obtain ⟨g₀, hg₀⟩ := interpolate hfin (fun t ↦ (c ⟨t.val, hT' t.property⟩ : ℝ))
          fun t ↦ (c _).property
        let g : C(X, ℝ) := ⟨fun t ↦ max 0 (min (g₀ t) 1), by fun_prop⟩
        have hg (t : X) (ht : ∃ i ∈ F, t ∈ S i.val) : g t = c ⟨t, hT' ht⟩ := by
          change max 0 (min (g₀ t) 1) = _
          rw [hg₀ ⟨t, ht⟩, min_eq_left (c _).property.2, max_eq_right (c _).property.1]
        refine ⟨_, hball g fun t ↦ ⟨le_max_left _ _, max_le zero_le_one (min_le_right _ _)⟩, ?_⟩
        refine mem_iInter₂.mpr fun i hi ↦ subset_closure (hin i.val g fun t ht ↦ ?_)
        rw [hg t ⟨i, hi, ht⟩]
        have := hd i.val ⟨t, hT' ⟨i, hi, ht⟩⟩ ht
        rwa [i.property] at this
    obtain ⟨A, hA, hAc, hyA⟩ := ho y
    refine ⟨A, hA, hAc, fun i hi ↦ ?_⟩
    obtain ⟨w, hw, hwA⟩ := mem_closure_iff.mp hyA _ (hO i) (hO' i (mem_iInter.mp hy ⟨i, hi⟩))
    exact ⟨w, hwA, hw⟩
  choose A hA hAc hAO using h3
  let B : Set C(X, ℝ) := insert 0 ((fun f ↦ f - f₀) '' {f | ∃ c ∈ D, e (toCp f) ∈ A c})
  have hinj : Function.Injective fun f : C(X, ℝ) ↦ e (toCp f) := fun f g h ↦
    DFunLike.coe_injective (congrArg Subtype.val (he.injective h))
  have hB : B.Countable := by
    refine (Countable.image ?_ _).insert 0
    exact ((hD.biUnion fun c _ ↦ hAc c).preimage hinj).mono fun f ⟨c, hc, h⟩ ↦
      show e (toCp f) ∈ ⋃ c ∈ D, A c from mem_biUnion hc h
  obtain ⟨s, hs⟩ := hB.exists_eq_range ⟨0, mem_insert _ _⟩
  refine ⟨s, fun i ↦ ?_⟩
  obtain ⟨y, hyA, hyO⟩ := hAO (d i) i rfl
  obtain ⟨f, rfl⟩ := hA _ hyA
  have hf : (⟨f.val, f.property⟩ : C(X, ℝ)) - f₀ ∈ B :=
    Or.inr ⟨⟨f.val, f.property⟩, ⟨d i, hdD i, hyA⟩, rfl⟩
  rw [hs] at hf
  obtain ⟨n, hn⟩ := hf
  exact ⟨n, by rw [hn]; exact hsplit i ⟨f.val, f.property⟩ hyO⟩

end Split

/-- Any family of at most continuum many pairs is split by a sequence of functions. -/
private def Splits (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type), #ι ≤ 𝔠 → ∀ x z : ι → X, (∀ i, x i ≠ z i) →
    ∃ s : ℕ → C(X, ℝ), ∀ i, ∃ n, s n (x i) ≠ s n (z i)

private theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private theorem mk_seq : #(ℕ → ℝ) = 𝔠 := by
  rw [← power_def, mk_real, mk_nat, continuum_power_aleph0]

/-- The closure of a countable set has a sequence of functions separating its points. -/
private theorem closure_injective (h : Splits X) {D : Set X} (hD : D.Countable) :
    ∃ s : ℕ → C(closure D, ℝ), Function.Injective fun x n ↦ s n x := by
  by_contra! hn
  have h1 (s : ℕ → C(closure D, ℝ)) : ∃ x z : closure D, x ≠ z ∧ ∀ n, s n x = s n z := by
    have := hn s
    simp only [Function.Injective, not_forall] at this
    obtain ⟨x, z, h1, h2⟩ := this
    exact ⟨x, z, h2, fun n ↦ congrFun h1 n⟩
  choose x z hxz hs using h1
  have hC : #C(closure D, ℝ) ≤ 𝔠 := by
    have := hD.to_subtype
    have hi : Function.Injective fun (f : C(closure D, ℝ)) (d : D) ↦
        f ⟨d.val, subset_closure d.property⟩ := by
      intro f g hfg
      have hd : Dense (range fun d : D ↦ (⟨d.val, subset_closure d.property⟩ : closure D)) := by
        intro y
        rw [closure_subtype, ← range_comp]
        convert y.property
        exact Subtype.range_coe
      refine DFunLike.coe_injective (Continuous.ext_on hd f.continuous g.continuous ?_)
      rintro _ ⟨d, rfl⟩
      exact congrFun hfg d
    refine (mk_le_of_injective hi).trans ?_
    rw [← power_def, mk_real]
    exact (power_le_power_left continuum_ne_zero (mk_le_aleph0 (α := D))).trans_eq
      continuum_power_aleph0
  obtain ⟨s, hs'⟩ := h (ℕ → C(closure D, ℝ)) (by
    rw [← power_def, mk_nat]
    exact (power_le_power_right hC).trans_eq continuum_power_aleph0)
    (fun s ↦ (x s).val) (fun s ↦ (z s).val) fun s ↦ Subtype.val_injective.ne (hxz s)
  obtain ⟨n, hn⟩ := hs' fun n ↦ (s n).restrict (closure D)
  exact hn (hs (fun n ↦ (s n).restrict (closure D)) n)

private theorem separable [CompactSpace X] (h : Splits X) : SeparableSpace X := by
  by_contra hns
  obtain ⟨x, hx⟩ := Szentmiklossy.exists_leftSeparated hns
  let G : Set X := ⋃ α, closure (x '' Iio α)
  have hG : #G ≤ 𝔠 := by
    refine (mk_iUnion_le _).trans (mul_le_of_le aleph0_le_continuum ?_ (ciSup_le' fun α ↦ ?_))
    · rw [mk_omegaOne]
      exact aleph_one_le_continuum
    · obtain ⟨s, hs⟩ := closure_injective h ((OmegaOne.countable_Iio α).image x)
      exact (mk_le_of_injective hs).trans_eq mk_seq
  obtain ⟨s, hs⟩ := h {p : G × G // p.1 ≠ p.2} ((mk_subtype_le _).trans (by
    simp only [mk_prod, lift_id]
    exact mul_le_of_le aleph0_le_continuum hG hG)) (fun p ↦ p.val.1.val) (fun p ↦ p.val.2.val)
    fun p ↦ Subtype.val_injective.ne p.property
  let φ : X → ℕ → ℝ := fun y n ↦ s n y
  have hφ : Continuous φ := continuous_pi fun n ↦ (s n).continuous
  have hinj {y y' : X} (hy : y ∈ G) (hy' : y' ∈ G) (he : φ y = φ y') : y = y' := by
    by_contra hne
    obtain ⟨n, hn⟩ := hs ⟨(⟨y, hy⟩, ⟨y', hy'⟩), fun h ↦ hne (congrArg Subtype.val h)⟩
    exact hn (congrFun he n)
  obtain ⟨t, ht, htr, hd⟩ := exists_countable_dense_subset (range (φ ∘ x))
  choose! a ha using fun y (hy : y ∈ t) ↦ htr hy
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (ht.image a)
  have hsub : t ⊆ φ '' closure (x '' Iio (Order.succ β)) := fun y hy ↦
    ⟨x (a y), subset_closure ⟨_, Order.lt_succ_iff.mpr (hβ (mem_image_of_mem a hy)), rfl⟩, ha y hy⟩
  have hcl : IsClosed (φ '' closure (x '' Iio (Order.succ β))) :=
    (isClosed_closure.isCompact.image hφ).isClosed
  obtain ⟨w, hw, he⟩ := closure_minimal hsub hcl (hd (mem_range_self (Order.succ β)))
  have hxG : x (Order.succ β) ∈ G := mem_iUnion.mpr
    ⟨Order.succ (Order.succ β), subset_closure ⟨_, mem_Iio.mpr (Order.lt_succ _), rfl⟩⟩
  exact hx _ (hinj (mem_iUnion.mpr ⟨_, hw⟩) hxG he ▸ hw)

private theorem metrizable [CompactSpace X] (h : Splits X) : MetrizableSpace X := by
  have := separable h
  obtain ⟨D, hD, hDd⟩ := exists_countable_dense X
  obtain ⟨s, hs⟩ := closure_injective h hD
  have hmem (x : X) : x ∈ closure D := hDd x
  let φ : X → ℕ → ℝ := fun x n ↦ s n ⟨x, hmem x⟩
  have hφ : Continuous φ :=
    continuous_pi fun n ↦ (s n).continuous.comp (continuous_id.subtype_mk hmem)
  have hi : Function.Injective φ := fun x y h ↦ congrArg Subtype.val (hs h)
  exact (hφ.isClosedEmbedding hi).isEmbedding.metrizableSpace

/-- TBE-OP-2731: a compact Hausdorff space whose function space is `ω`-embedded in a `σ`-compact
Tychonoff space is metrizable. -/
public theorem op2731 : QagtPartQ2.TkachukCompactCpOmegaEmbeddedInSigmaCompactMetrizable := by
  intro X _ _ _ ⟨Y, _, e, _, _, he, ho⟩
  exact metrizable fun ι hι x z hxz ↦ split he ho hι x z hxz

/-- TBE-OP-2288: a compact Hausdorff space whose function space is `ω`-embedded in a compact
Hausdorff space is metrizable. -/
public theorem op2288 : QagtPartQ2.TkachukCompactCpOmegaEmbeddedInCompactMetrizable := by
  intro X _ _ _ ⟨Y, _, e, _, _, he, ho⟩
  exact metrizable fun ι hι x z hxz ↦ split he ho hι x z hxz

end TopologyByExample.OpenProblems.Resolved.SplitPairs
