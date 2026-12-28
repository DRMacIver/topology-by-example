/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GenericCube
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic.Ring

/-!
# Generic families of functions with hereditarily separable finite powers

We use the generic families of functions on `ω₁` for sequences of independent tuples. A sequence of
`n`-tuples of finite sums is independent if every nontrivial combination of the members of the
tuples takes different values at different places of the sequence. If a finite set of coordinates is
given, all but finitely many tuples are linearly independent outside the set. So their values can
be prescribed.

For a generic family with this property all finite powers of the set `X` of finite sums are
hereditarily separable. Suppose that the power with exponent `n + 1` has a sequence of length `ω₁`
whose members do not belong to the closure of the set of the earlier ones. If a nontrivial
combination of the members of the tuples had a constant value at uncountably many places, one
coordinate would depend continuously on the others at these places, and this would contradict the
result for the exponent `n`. So every uncountable set of places contains an independent sequence,
and a closing-off argument shows that some member belongs to the closure of the set of the earlier
ones.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.StrongCube

open FinallyDense GenericCube

variable {J : Type} [Fintype J]

theorem eq_zero_or_one (u : ZMod 2) : u = 0 ∨ u = 1 := by
  revert u
  decide

theorem value_smul (h : OmegaOne → J → ZMod 2) (u : ZMod 2) (c : Word J) :
    value h (u • c) = u * value h c := by
  rcases eq_zero_or_one u with rfl | rfl
  · simp [value]
  · simp

theorem value_sum {ι : Type*} (h : OmegaOne → J → ZMod 2) (s : Finset ι) (c : ι → ZMod 2)
    (w : ι → Word J) : value h (∑ i ∈ s, c i • w i) = ∑ i ∈ s, c i * value h (w i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [value]
  | insert i s hi ih => rw [Finset.sum_insert hi, Finset.sum_insert hi, value_add, value_smul, ih]

theorem value_add_left (h k : OmegaOne → J → ZMod 2) (c : Word J) :
    value (h + k) c = value h c + value k c := by
  simp [value, Finsupp.sum, mul_add, Finset.sum_add_distrib]

theorem value_smul_left (h : OmegaOne → J → ZMod 2) (u : ZMod 2) (c : Word J) :
    value (u • h) c = u * value h c := by
  simp [value, Finsupp.sum, Finset.mul_sum, mul_left_comm]

theorem total_sum {ι : Type*} (x : OmegaOne → OmegaOne → J → ZMod 2) (s : Finset ι)
    (c : ι → ZMod 2) (w : ι → Word J) :
    total x (∑ i ∈ s, c i • w i) = ∑ i ∈ s, c i • total x (w i) := by
  funext ν
  rw [Finset.sum_apply]
  exact value_sum _ s c w

/-- Nontrivial combinations of the members of the tuples are different at different places. -/
@[expose] public def Indep (n : ℕ) (w : ℕ → ℕ → Word J) : Prop :=
  ∀ c : ℕ → ZMod 2, (∃ j < n, c j ≠ 0) →
    Function.Injective fun k ↦ ∑ j ∈ Finset.range n, c j • w k j

omit [Fintype J] in
public theorem indep_one {w : ℕ → ℕ → Word J} (h : Function.Injective fun k ↦ w k 0) :
    Indep 1 w := by
  rintro c ⟨j, hj, hc⟩
  obtain rfl : j = 0 := by omega
  have h1 := (eq_zero_or_one (c 0)).resolve_left hc
  simpa [h1] using h

/-- The members of a tuple can be given prescribed values if no nontrivial combination of them has
all its generators in a given finite set. -/
theorem exists_values {n : ℕ} {w : ℕ → Word J} {a : Finset OmegaOne}
    (hw : ∀ c : ℕ → ZMod 2, (∃ j < n, c j ≠ 0) → ¬ (∑ j ∈ Finset.range n, c j • w j).support ⊆ a)
    (h : OmegaOne → J → ZMod 2) (e : ℕ → ZMod 2) :
    ∃ h' : OmegaOne → J → ZMod 2, (∀ ξ ∈ a, h' ξ = h ξ) ∧ ∀ j < n, value h' (w j) = e j := by
  classical
  let r (g : OmegaOne → J → ZMod 2) (ξ : OmegaOne) : J → ZMod 2 := if ξ ∈ a then 0 else g ξ
  have hradd (g k) : r (g + k) = r g + r k := by
    funext ξ
    by_cases hξ : ξ ∈ a <;> simp [r, hξ]
  have hrsmul (u : ZMod 2) (g) : r (u • g) = u • r g := by
    funext ξ
    by_cases hξ : ξ ∈ a <;> simp [r, hξ]
  let L : (OmegaOne → J → ZMod 2) →ₗ[ZMod 2] (Fin n → ZMod 2) :=
    { toFun := fun g j ↦ value (r g) (w j)
      map_add' := fun g k ↦ funext fun j ↦ by rw [hradd, value_add_left]; rfl
      map_smul' := fun u g ↦ funext fun j ↦ by rw [hrsmul, value_smul_left]; rfl }
  have hL : LinearMap.range L = ⊤ := by
    by_contra hne
    have hlt : LinearMap.range L < ⊤ := lt_top_iff_ne_top.2 hne
    obtain ⟨f, hf0, hf⟩ := Submodule.exists_le_ker_of_lt_top (K := ZMod 2) _ hlt
    let c (j : ℕ) : ZMod 2 := if hj : j < n then f fun i ↦ if ⟨j, hj⟩ = i then 1 else 0 else 0
    have hc (j : Fin n) : c j = f fun i ↦ if j = i then 1 else 0 := dite_eq_left j.isLt
    have hfc (v : Fin n → ZMod 2) : f v = ∑ j : Fin n, c j * v j := by
      rw [LinearMap.pi_apply_eq_sum_univ f v]
      exact Finset.sum_congr rfl fun j _ ↦ by rw [hc, smul_eq_mul, mul_comm]
    have hc0 : ∃ j < n, c j ≠ 0 := by
      by_contra! h0
      refine hf0 (LinearMap.ext fun v ↦ ?_)
      rw [hfc]
      exact Finset.sum_eq_zero fun j _ ↦ by rw [h0 j j.isLt, zero_mul]
    obtain ⟨ξ, hξ, hξa⟩ := Finset.not_subset.1 (hw c hc0)
    generalize hW : ∑ j ∈ Finset.range n, c j • w j = W at hξ
    obtain ⟨i, hi⟩ := Function.ne_iff.1 (Finsupp.mem_support_iff.1 hξ)
    let g : OmegaOne → J → ZMod 2 := Pi.single ξ (Pi.single i 1)
    have hg : r g = g := by
      funext ζ
      by_cases hζ : ζ ∈ a
      · have h1 : ζ ≠ ξ := ne_of_mem_of_not_mem hζ hξa
        simp [r, g, hζ, h1]
      · simp [r, hζ]
    have h1 : f (L g) = 0 := hf ⟨g, rfl⟩
    have h2 : f (L g) = value g W := by
      rw [hfc, ← hW, value_sum, Finset.sum_range]
      exact Finset.sum_congr rfl fun j _ ↦ by
        change c j * value (r g) (w j) = _
        rw [hg]
    have h3 : value g W = W ξ i := by
      change ∑ ζ ∈ W.support, ∑ j, W ζ j * g ζ j = _
      rw [Finset.sum_eq_single ξ]
      · simp [g, Pi.single_apply]
      · intro ζ _ hζ
        simp [g, hζ]
      · exact fun h4 ↦ (h4 hξ).elim
    exact hi (h3.symm.trans (h2.symm.trans h1))
  let h₀ (ξ : OmegaOne) : J → ZMod 2 := if ξ ∈ a then h ξ else 0
  obtain ⟨g, hg⟩ := LinearMap.range_eq_top.1 hL fun j ↦ e j - value h₀ (w j)
  refine ⟨h₀ + r g, fun ξ hξ ↦ by simp [h₀, r, hξ], fun j hj ↦ ?_⟩
  rw [value_add_left, show value (r g) (w j) = _ from congrFun hg ⟨j, hj⟩]
  exact add_sub_cancel _ _

/-- All independent sequences of tuples are admissible if there is no restriction on the values. -/
public theorem splits_indep : Splits (univ : Set (J → ZMod 2)) Indep := by
  classical
  refine splits_of univ_nonempty fun n w hw T hT a h _ e ↦ ?_
  let c (t : Finset ℕ) (j : ℕ) : ZMod 2 := if j ∈ t then 1 else 0
  have hbad : (⋃ t ∈ {t : Finset ℕ | t ⊆ Finset.range n ∧ t.Nonempty},
      (fun k ↦ ∑ j ∈ Finset.range n, c t j • w k j) ⁻¹' {c : Word J | c.support ⊆ a}).Finite := by
    refine Finite.biUnion ?_ fun t ht ↦ (finite_support_subset a).preimage (hw _ ?_).injOn
    · exact (Finset.finite_toSet (Finset.range n).powerset).subset fun t ht ↦
        Finset.mem_coe.2 (Finset.mem_powerset.2 ht.1)
    · obtain ⟨j, hj⟩ := ht.2
      exact ⟨j, Finset.mem_range.1 (ht.1 hj), by simp [c, hj]⟩
  obtain ⟨k, hkT, hk⟩ := (hT.sdiff hbad).nonempty
  obtain ⟨h', ha, he⟩ := exists_values (n := n) (w := w k) (a := a) (fun c' ⟨i, hi, hci⟩ hsub ↦ by
    refine hk (mem_iUnion₂.2 ⟨(Finset.range n).filter (c' · = 1), ⟨Finset.filter_subset _ _,
      ⟨i, Finset.mem_filter.2 ⟨Finset.mem_range.2 hi, (eq_zero_or_one _).resolve_left hci⟩⟩⟩, ?_⟩)
    have h1 : ∑ j ∈ Finset.range n, c ((Finset.range n).filter (c' · = 1)) j • w k j =
        ∑ j ∈ Finset.range n, c' j • w k j := by
      refine Finset.sum_congr rfl fun j hj ↦ ?_
      rcases eq_zero_or_one (c' j) with h | h <;> simp [c, h, Finset.mem_range.1 hj]
    change (∑ j ∈ Finset.range n, c _ j • w k j).support ⊆ a
    rwa [h1]) h e
  exact ⟨k, hkT, h', fun _ ↦ mem_univ _, ha, he⟩

/-- A set without a countable dense subset contains a sequence of length `ω₁` whose members do not
belong to the closure of the set of the earlier ones. -/
theorem exists_left_separated {X : Type*} [TopologicalSpace X] {Y : Set X}
    (h : ¬ ∃ D ⊆ Y, D.Countable ∧ Y ⊆ closure D) :
    ∃ y : OmegaOne → X, ∀ α, y α ∈ Y ∧ y α ∉ closure (y '' Iio α) := by
  have step (C : Set X) (hC : C ⊆ Y) (hc : C.Countable) : ∃ y ∈ Y, y ∉ closure C := by
    by_contra! h1
    exact h ⟨C, hC, hc, h1⟩
  have : Nonempty X := by
    obtain ⟨y, -, -⟩ := step ∅ (empty_subset _) countable_empty
    exact ⟨y⟩
  choose! f hf hfc using step
  let y : OmegaOne → X := wellFounded_lt.fix fun α ih ↦
    f (range fun β : Iio α ↦ ih β.val β.property)
  have hy (α : OmegaOne) : y α = f (y '' Iio α) := by
    rw [image_eq_range]
    exact wellFounded_lt.fix_eq _ α
  have hY (α : OmegaOne) : y α ∈ Y := by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hy]
      exact hf _ (image_subset_iff.2 ih) ((OmegaOne.countable_Iio α).image y)
  refine ⟨y, fun α ↦ ⟨hY α, ?_⟩⟩
  rw [hy α]
  exact hfc _ (image_subset_iff.2 fun β _ ↦ hY β) ((OmegaOne.countable_Iio α).image y)

theorem exists_cyl_pi {n : ℕ} {z : Fin n → Cube} {U : Set (Fin n → Cube)} (hU : U ∈ 𝓝 z) :
    ∃ a : Finset OmegaOne, ∀ y : Fin n → Cube, (∀ i, y i ∈ cyl a (z i)) → y ∈ U := by
  classical
  rw [nhds_pi, Filter.mem_pi] at hU
  obtain ⟨I, -, V, hV, hVU⟩ := hU
  choose a ha using fun i ↦ exists_cyl (hV i)
  exact ⟨Finset.univ.biUnion a, fun y hy ↦ hVU fun i _ ↦ ha i fun ν hν ↦
    hy i ν (Finset.mem_biUnion.2 ⟨i, Finset.mem_univ _, hν⟩)⟩

/-- If a nontrivial combination of the coordinates is constant on a set, one coordinate depends on
the others. So the set inherits separability properties from a smaller power. -/
theorem countable_fibre {n : ℕ} {X : Set Cube}
    (ih : ∀ Y : Set (Fin n → Cube), (∀ z ∈ Y, ∀ i, z i ∈ X) → ∃ D ⊆ Y, D.Countable ∧ Y ⊆ closure D)
    {y : OmegaOne → Fin (n + 1) → Cube} (hyX : ∀ α i, y α i ∈ X)
    (hy : ∀ α, y α ∉ closure (y '' Iio α)) {c : Fin (n + 1) → ZMod 2} (hc : c ≠ 0) (g : Cube) :
    {α | ∑ i, c i • y α i = g}.Countable := by
  by_contra hA
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hc
  have hi1 : c i = 1 := (eq_zero_or_one _).resolve_left hi
  set A := {α | ∑ i, c i • y α i = g} with hAdef
  let r (z : Fin (n + 1) → Cube) : Fin n → Cube := fun j ↦ z (i.succAbove j)
  let s (u : Fin n → Cube) : Fin (n + 1) → Cube :=
    i.insertNth (α := fun _ ↦ Cube) (g - ∑ j, c (i.succAbove j) • u j) u
  have hsc : Continuous s := by
    refine Continuous.finInsertNth i (continuous_pi fun ν ↦ ?_) continuous_id
    have h1 (j : Fin n) : Continuous fun u : Fin n → Cube ↦ u j ν :=
      (continuous_apply ν).comp (continuous_apply j)
    have h2 : Continuous fun (u : Fin n → Cube) (j : Fin n) ↦ u j ν := continuous_pi h1
    have h3 := (continuous_of_discreteTopology
      (f := fun v : Fin n → ZMod 2 ↦ g ν - ∑ j, c (i.succAbove j) * v j)).comp h2
    refine h3.congr fun u ↦ ?_
    simp [Finset.sum_apply]
  have hsr (α) (hα : α ∈ A) : s (r (y α)) = y α := by
    have h1 : ∑ i, c i • y α i = g := hα
    rw [Fin.sum_univ_succAbove _ i, hi1, one_smul] at h1
    exact Fin.insertNth_eq_iff.2 ⟨sub_eq_iff_eq_add.2 h1.symm, rfl⟩
  obtain ⟨D, hD, hDc, hcl⟩ := ih ((fun α ↦ r (y α)) '' A) (by
    rintro _ ⟨α, -, rfl⟩ j
    exact hyX α _)
  obtain ⟨B₀, hB₀, rfl⟩ := subset_image_iff.1 hD
  obtain ⟨B, hB, hBi⟩ := exists_subset_bijOn B₀ fun α ↦ r (y α)
  have hBc : B.Countable := countable_of_injective_of_countable_image hBi.injOn
    (hBi.image_eq ▸ hDc)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hBc
  obtain ⟨γ, hγ⟩ := exists_gt β
  obtain ⟨α, hαA, hα⟩ : ∃ α ∈ A, γ ≤ α := by
    by_contra! h
    exact hA ((OmegaOne.countable_Iio γ).mono fun α hα ↦ h α hα)
  refine hy α ?_
  have h2 := image_closure_subset_closure_image hsc ⟨_, hcl ⟨α, hαA, rfl⟩, rfl⟩
  change s (r (y α)) ∈ _ at h2
  rw [hsr α hαA, ← hBi.image_eq] at h2
  refine closure_mono ?_ h2
  rintro _ ⟨_, ⟨δ, hδ, rfl⟩, rfl⟩
  exact ⟨δ, (hβ hδ).trans_lt (hγ.trans_le hα), (hsr δ (hB₀ (hB hδ))).symm⟩

/-- The property of a generic family for independent sequences of tuples. -/
@[expose] public def Generic (x : OmegaOne → OmegaOne → J → ZMod 2) : Prop :=
  ∀ n w, Indep n w → ∃ β, ∀ b : Finset OmegaOne, (∀ ν ∈ b, β ≤ ν) →
    ∀ e : OmegaOne → ℕ → ZMod 2, {k | ∀ μ ∈ b, ∀ j < n, total x (w k j) μ = e μ j}.Infinite

/-- Subsets of finite powers of the set of finite sums of a generic family are separable. -/
theorem Generic.exists_dense {x : OmegaOne → OmegaOne → J → ZMod 2} (hx : Generic x) (n : ℕ) :
    ∀ Y : Set (Fin n → Cube), (∀ z ∈ Y, ∀ i, z i ∈ range (total x)) →
      ∃ D ⊆ Y, D.Countable ∧ Y ⊆ closure D := by
  classical
  induction n with
  | zero => exact fun Y _ ↦ ⟨Y, subset_rfl, (toFinite Y).countable, subset_closure⟩
  | succ n ih =>
  intro Y hY
  by_contra hne
  obtain ⟨y, hy⟩ := exists_left_separated hne
  choose w hw using fun α i ↦ hY (y α) (hy α).1 i
  let W (α : OmegaOne) (j : ℕ) : Word J := if h : j < n + 1 then w α ⟨j, h⟩ else 0
  have hW (α) (i : Fin (n + 1)) : W α i = w α i := dite_eq_left i.isLt
  -- independent sequences in uncountable sets
  have hseq (A : Set OmegaOne) (hA : ¬ A.Countable) :
      ∃ f : ℕ → OmegaOne, (∀ k, f k ∈ A) ∧ Indep (n + 1) fun k ↦ W (f k) := by
    obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists (· ∈ A)
      (fun α α' ↦ ∀ c : Fin (n + 1) → ZMod 2, c ≠ 0 → ∑ i, c i • w α i ≠ ∑ i, c i • w α' i)
      fun s _ ↦ by
        have hc : (⋃ α ∈ (s : Set OmegaOne), ⋃ c ∈ {c : Fin (n + 1) → ZMod 2 | c ≠ 0},
            {α' | ∑ i, c i • y α' i = ∑ i, c i • y α i}).Countable :=
          s.countable_toSet.biUnion fun α _ ↦ (to_countable _).biUnion fun c hc ↦
            countable_fibre ih (fun α i ↦ hY _ (hy α).1 i) (fun α ↦ (hy α).2) hc _
        obtain ⟨α', hα', hn⟩ := not_subset.1 fun h ↦ hA (hc.mono h)
        refine ⟨α', hα', fun α hα c hc0 h ↦ hn (mem_iUnion₂.2 ⟨α, hα, mem_iUnion₂.2 ⟨c, hc0, ?_⟩⟩)⟩
        have h1 := congrArg (total x) h
        simp only [total_sum, hw] at h1
        exact h1.symm
    refine ⟨f, hf, fun c ⟨j, hj, hcj⟩ k l hkl ↦ ?_⟩
    have hc0 : (fun i : Fin (n + 1) ↦ c i) ≠ 0 := fun h ↦ hcj (congrFun h ⟨j, hj⟩)
    have hkl' : ∑ i : Fin (n + 1), c i • w (f k) i = ∑ i : Fin (n + 1), c i • w (f l) i := by
      simpa only [Finset.sum_range, hW] using hkl
    rcases lt_trichotomy k l with h | h | h
    · exact (hr k l h _ hc0 hkl').elim
    · exact h
    · exact (hr l k h _ hc0 hkl'.symm).elim
  -- closing off
  let c (t : Finset (OmegaOne × ℕ)) (μ : OmegaOne) (j : ℕ) : ZMod 2 := if (μ, j) ∈ t then 1 else 0
  let A (a : Finset OmegaOne) (t : Finset (OmegaOne × ℕ)) : Set OmegaOne :=
    {α | ∀ μ ∈ a, ∀ j : Fin (n + 1), y α j μ = c t μ j}
  have hγ (a : Finset OmegaOne) (t : Finset (OmegaOne × ℕ)) : ∃ γ, A a t ⊆ Iio γ ∨
      ∃ f : ℕ → OmegaOne, (∀ k, f k ∈ A a t ∧ f k < γ) ∧
        ∀ b : Finset OmegaOne, (∀ ν ∈ b, γ ≤ ν) → ∀ e : OmegaOne → ℕ → ZMod 2,
          ∃ k, ∀ μ ∈ b, ∀ j : Fin (n + 1), y (f k) j μ = e μ j := by
    by_cases hA : (A a t).Countable
    · obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hA
      obtain ⟨γ, hγ⟩ := exists_gt β
      exact ⟨γ, .inl fun α hα ↦ (hβ hα).trans_lt hγ⟩
    · obtain ⟨f, hf, hi⟩ := hseq _ hA
      obtain ⟨β, hβ⟩ := hx _ _ hi
      obtain ⟨β', hβ'⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
      obtain ⟨γ, hγ⟩ := exists_gt (max β β')
      refine ⟨γ, .inr ⟨f, fun k ↦ ⟨hf k, (hβ' (mem_range_self k)).trans_lt
        ((le_max_right _ _).trans_lt hγ)⟩, fun b hb e ↦ ?_⟩⟩
      obtain ⟨k, hk⟩ :=
        (hβ b (fun ν hν ↦ ((le_max_left _ _).trans hγ.le).trans (hb ν hν)) e).nonempty
      refine ⟨k, fun μ hμ j ↦ ?_⟩
      rw [← hw, ← hW]
      exact hk μ hμ j j.isLt
  choose γ hγ using hγ
  have hδ (a : Finset OmegaOne) : ∃ δ, ∀ t ⊆ a ×ˢ Finset.range (n + 1), γ a t ≤ δ := by
    obtain ⟨δ, hδ⟩ := (((a ×ˢ Finset.range (n + 1)).powerset.finite_toSet).image (γ a)).bddAbove
    exact ⟨δ, fun t ht ↦ hδ ⟨t, Finset.mem_coe.2 (Finset.mem_powerset.2 ht), rfl⟩⟩
  choose δ hδ using hδ
  obtain ⟨β, -, hβ⟩ := exists_closed (fun a _ ↦ δ a) ⊥
  refine (hy β).2 (mem_closure_iff_nhds.2 fun U hU ↦ ?_)
  obtain ⟨a, ha⟩ := exists_cyl_pi hU
  let a₀ := a.filter (· < β)
  let v (j : ℕ) (μ : OmegaOne) : ZMod 2 := if h : j < n + 1 then y β ⟨j, h⟩ μ else 0
  have hv (j : Fin (n + 1)) (μ) : v j μ = y β j μ := dite_eq_left j.isLt
  let t := (a₀ ×ˢ Finset.range (n + 1)).filter fun r ↦ v r.2 r.1 = 1
  have ht (μ) (hμ : μ ∈ a₀) (j : Fin (n + 1)) : c t μ j = y β j μ := by
    have h1 : (μ, (j : ℕ)) ∈ t ↔ y β j μ = 1 := by
      rw [Finset.mem_filter, hv, and_iff_right]
      exact Finset.mem_product.2 ⟨hμ, Finset.mem_range.2 j.isLt⟩
    rcases eq_zero_or_one (y β j μ) with h | h <;> simp [c, h1, h]
  have hβA : β ∈ A a₀ t := fun μ hμ j ↦ (ht μ hμ j).symm
  have hle : γ a₀ t ≤ β := (hδ a₀ t (Finset.filter_subset _ _)).trans
    (hβ a₀ ∅ (fun ν hν ↦ (Finset.mem_filter.1 hν).2) (by simp))
  rcases hγ a₀ t with h | ⟨f, hf, hb⟩
  · exact absurd (h hβA) (not_lt.2 hle)
  · obtain ⟨k, hk⟩ := hb (a.filter (β ≤ ·)) (fun ν hν ↦ hle.trans (Finset.mem_filter.1 hν).2)
      fun μ j ↦ v j μ
    refine ⟨y (f k), ha _ fun j μ hμ ↦ ?_, mem_image_of_mem _ ((hf k).2.trans_le hle)⟩
    rcases lt_or_ge μ β with h | h
    · have hμ' : μ ∈ a₀ := Finset.mem_filter.2 ⟨hμ, h⟩
      exact ((hf k).1 μ hμ' j).trans (ht μ hμ' j)
    · exact (hk μ (Finset.mem_filter.2 ⟨hμ, h⟩) j).trans (hv j μ)

/-- All finite powers of the group of finite sums of a generic family are hereditarily separable. -/
public theorem Generic.hereditarilySeparable {x : OmegaOne → OmegaOne → J → ZMod 2}
    (hx : Generic x) (n : ℕ) : HereditarilySeparableSpace (Fin n → (totalHom x).range) := by
  refine ⟨fun S ↦ ?_⟩
  have hφ : IsEmbedding fun (z : Fin n → (totalHom x).range) (i : Fin n) ↦ (z i : Cube) :=
    IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
  have hψ : IsEmbedding fun s : S ↦ fun i ↦ (s.val i : Cube) :=
    hφ.comp IsEmbedding.subtypeVal
  obtain ⟨D, hD, hc, hd⟩ := hx.exists_dense n (range fun s : S ↦ fun i ↦ (s.val i : Cube)) (by
    rintro _ ⟨s, rfl⟩ i
    exact (s.val i).property)
  refine ⟨⟨_, hc.preimage hψ.injective, fun s ↦ ?_⟩⟩
  rw [hψ.closure_eq_preimage_closure_image, mem_preimage, image_preimage_eq_of_subset hD]
  exact hd ⟨s, rfl⟩

end TopologyByExample.OpenProblems.Resolved.StrongCube
