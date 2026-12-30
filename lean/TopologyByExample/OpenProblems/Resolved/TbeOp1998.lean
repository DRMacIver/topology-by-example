/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Precompact
import TopologyByExample.OpenProblems.Resolved.RowForms
import Mathlib.Topology.Instances.ZMod
import Mathlib.Algebra.Module.ZMod
import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Precompact sequential groups of every countable sequential order

Under the continuum hypothesis, for every ordinal `1 ≤ α < ω₁` we construct a sequentially
compact sequential Hausdorff group of exact sequential order `α`. Such a group is precompact
and pseudocompact, so both questions of Shakhmatov have a consistent positive answer.

Let `K` be a well-order of type `ω₁`. The group consists of the values of characters
`x θ e = e θ + μ θ e`, for `θ` in `K`, at the vectors `e : K → Bit` of bounded support. Each
coordinate has a level below `α`, and `μ θ` only reads earlier coordinates of lower level.
A recursion along `K` chooses, together with the character `μ i`, a point `w i` and a *promise*:
a linear map whose values are the infinite sums of a null sequence, which later characters at
the prescribed levels must respect. There are two kinds of steps.

* `tail_step` promises a subsequence of a sequence that is null at the lower levels and is not
  a bounded sum of points modulo earlier promises.
* `creation_step` adds a new point as the limit of a sequence of points whose levels are
  cofinal in its own level.

The invariant `noBad` says that infinitely many disjoint sums of boundedly many points are never
congruent modulo finitely many promises, unless they meet one of the prescribed sequences
infinitely often. It leaves room for the character needed at each creation step
(`functional`), and passing to a thin subsequence preserves it (`thin`).

By induction on the levels every sequence of the group has a convergent subsequence
(`Good.cauchy`, `Good.limit`). Countable supports bound the sequential order by `α`
(`sparse_bound`). For the lower bound, zero is in the closure of the points of level zero, while
a convergent sequence of points of levels below `β < α` converges to a point of level at most
`β` (`limit_point`).

The bound `sparse_bound`, with its lemma `descend` and the lemma `sequential`, is adapted from
an earlier attempt at this problem written by Codex (OpenAI's AI model) working under the
direction of Deklan Webster. The rest of this file was written by Claude Opus (Anthropic's AI
model) working under the direction of Deklan Webster.
-/

open Set Filter Topology Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1998

open RecentProgress2

private abbrev Bit := ZMod 2

section Linear

variable {E : Type} [AddCommGroup E] [Module Bit E] {I : Type}

private theorem bit_cases : ∀ a : Bit, a = 0 ∨ a = 1 := by decide

private theorem dbl (x : E) : x + x = 0 := ZModModule.add_self x

/-- Selections whose vanishing coordinates include an initial segment. -/
private def tail (N : ℕ) : Submodule Bit (ℕ → Bit) where
  carrier := {B | ∀ j < N, B j = 0}
  zero_mem' := fun _ _ ↦ rfl
  add_mem' := fun ha hb j hj ↦ by simp [ha j hj, hb j hj]
  smul_mem' := fun c _ ha j hj ↦ by simp [ha j hj]

private theorem mem_tail {N : ℕ} {B : ℕ → Bit} : B ∈ tail N ↔ ∀ j < N, B j = 0 := Iff.rfl

private theorem tail_anti {M N : ℕ} (h : M ≤ N) : tail N ≤ tail M :=
  fun _ hb j hj ↦ hb j (hj.trans_le h)

/-- Continuity of a functional on the Cantor group. -/
private def Small (g : (ℕ → Bit) →ₗ[Bit] Bit) : Prop := ∃ N, ∀ B ∈ tail N, g B = 0

private theorem Small.sum {g : (ℕ → Bit) →ₗ[Bit] Bit} (h : Small g) {M : ℕ}
    (hM : ∀ j ≥ M, g (Pi.single j 1) = 0) (B : ℕ → Bit) :
    g B = ∑ j ∈ Finset.range M, B j * g (Pi.single j 1) := by
  classical
  obtain ⟨N, hN⟩ := h
  have h1 (L : ℕ) (hL : N ≤ L) : g B = ∑ j ∈ Finset.range L, B j * g (Pi.single j 1) := by
    have hm : B - ∑ j ∈ Finset.range L, B j • Pi.single j (1 : Bit) ∈ tail L := by
      intro i hi
      simp only [Pi.sub_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
      rw [Finset.sum_eq_single i]
      · simp
      · intro j _ hj
        simp [hj.symm]
      · intro hn
        exact (hn (Finset.mem_range.mpr hi)).elim
    have h0 := hN _ (tail_anti hL hm)
    rw [map_sub, sub_eq_zero] at h0
    rw [h0, map_sum]
    exact Finset.sum_congr rfl fun j _ ↦ by rw [map_smul, smul_eq_mul]
  rw [h1 _ (le_max_left N M)]
  refine (Finset.sum_subset (Finset.range_mono (le_max_right N M)) fun j _ hj ↦ ?_).symm
  rw [hM j (not_lt.mp fun h' ↦ hj (Finset.mem_range.mpr h')), mul_zero]

private theorem Small.tail_zero {g : (ℕ → Bit) →ₗ[Bit] Bit} (h : Small g) {M : ℕ}
    (hM : ∀ j ≥ M, g (Pi.single j 1) = 0) : ∀ B ∈ tail M, g B = 0 := fun B hB ↦ by
  rw [h.sum hM]
  exact Finset.sum_eq_zero fun j hj ↦ by rw [hB j (Finset.mem_range.mp hj), zero_mul]

private theorem Small.add {f g : (ℕ → Bit) →ₗ[Bit] Bit} (hf : Small f) (hg : Small g) :
    Small (f + g) := by
  obtain ⟨N, hN⟩ := hf
  obtain ⟨M, hM⟩ := hg
  exact ⟨max N M, fun B hB ↦ by
    rw [LinearMap.add_apply, hN B (tail_anti (le_max_left _ _) hB),
      hM B (tail_anti (le_max_right _ _) hB), add_zero]⟩

private theorem Small.finsum {κ : Type} {J : Finset κ} {f : κ → (ℕ → Bit) →ₗ[Bit] Bit}
    (h : ∀ k ∈ J, Small (f k)) : Small (∑ k ∈ J, f k) :=
  Finset.sum_induction f Small (fun _ _ ↦ .add) ⟨0, fun _ _ ↦ rfl⟩ h

private theorem Small.comp {f : (ℕ → Bit) →ₗ[Bit] Bit} (hf : Small f)
    {U : (ℕ → Bit) →ₗ[Bit] (ℕ → Bit)} (hU : ∀ j, Small (LinearMap.proj j ∘ₗ U)) :
    Small (f ∘ₗ U) := by
  obtain ⟨M, hM⟩ := hf
  choose N hN using hU
  exact ⟨(Finset.range M).sup N, fun B hB ↦ hM _ fun j hj ↦
    hN j B (tail_anti (Finset.le_sup (f := N) (Finset.mem_range.mpr hj)) hB)⟩

/-- A continuous functional is small along any null sequence of selections. -/
private theorem Small.null {f : (ℕ → Bit) →ₗ[Bit] Bit} (hf : Small f) {u : ℕ → ℕ → Bit}
    (hu : ∀ j, ∀ᶠ n in atTop, u n j = 0) : ∀ᶠ n in atTop, f (u n) = 0 := by
  obtain ⟨M, hM⟩ := hf
  exact ((eventually_all_finite (finite_Iio M)).mpr fun j _ ↦ hu j).mono fun n hn ↦ hM _ hn

/-- Summation of a sequence that vanishes eventually. -/
private noncomputable def summ (y : ℕ → Bit) : (ℕ → Bit) →ₗ[Bit] Bit :=
  open scoped Classical in
  if h : ∃ M, ∀ j ≥ M, y j = 0 then
    ∑ j ∈ Finset.range h.choose, y j • LinearMap.proj j else 0

private theorem summ_eq {y : ℕ → Bit} {M : ℕ} (hM : ∀ j ≥ M, y j = 0) (B : ℕ → Bit) :
    summ y B = ∑ j ∈ Finset.range M, B j * y j := by
  have h : ∃ M, ∀ j ≥ M, y j = 0 := ⟨M, hM⟩
  have hc := h.choose_spec
  have h2 (L L' : ℕ) (hl : L ≤ L') (hL : ∀ j ≥ L, y j = 0) :
      ∑ j ∈ Finset.range L, B j * y j = ∑ j ∈ Finset.range L', B j * y j :=
    Finset.sum_subset (Finset.range_mono hl) fun j _ hj ↦ by
      rw [hL j (not_lt.mp fun h' ↦ hj (Finset.mem_range.mpr h')), mul_zero]
  rw [summ, dite_eq_left h, LinearMap.sum_apply]
  simp only [LinearMap.smul_apply, LinearMap.proj_apply, smul_eq_mul]
  rw [Finset.sum_congr rfl fun j _ ↦ mul_comm (y j) (B j), h2 _ _ (le_max_left _ M) hc,
    ← h2 _ _ (le_max_right _ M) hM]

private theorem summ_small {y : ℕ → Bit} {M : ℕ} (hM : ∀ j ≥ M, y j = 0) : Small (summ y) :=
  ⟨M, fun B hB ↦ by
    rw [summ_eq hM]
    exact Finset.sum_eq_zero fun j hj ↦ by rw [hB j (Finset.mem_range.mp hj), zero_mul]⟩

private theorem summ_single {y : ℕ → Bit} {M : ℕ} (hM : ∀ j ≥ M, y j = 0) (n : ℕ) :
    summ y (Pi.single n 1) = y n := by
  classical
  have h' : ∀ j ≥ max M (n+1), y j = 0 := fun j hj ↦ hM j ((le_max_left _ _).trans hj)
  rw [summ_eq h', Finset.sum_eq_single n]
  · simp
  · intro j _ hj
    simp [hj]
  · intro hn
    exact (hn (Finset.mem_range.mpr ((Nat.lt_succ_self n).trans_le (le_max_right _ _)))).elim

/-- A subspace that is closed for the topology of the given functionals. -/
private def Cl (x : I → E →ₗ[Bit] Bit) (R : Set I) (Z : Submodule Bit E) : Prop :=
  ∀ e ∉ Z, ∃ S : Finset I, (S : Set I) ⊆ R ∧ ∀ t, (∀ i ∈ S, x i t = 0) → e + t ∉ Z

private theorem Cl.mono {x : I → E →ₗ[Bit] Bit} {R R' : Set I} {Z : Submodule Bit E}
    (h : Cl x R Z) (hr : R ⊆ R') : Cl x R' Z := fun e he ↦
  (h e he).imp fun _ hs ↦ ⟨hs.1.trans hr, hs.2⟩

/-- Tails of continuous families approach zero, by closedness. -/
private theorem Cl.avoid {x : I → E →ₗ[Bit] Bit} {R : Set I} {Z : Submodule Bit E}
    (h : Cl x R Z) {A : (ℕ → Bit) →ₗ[Bit] E} (hA : ∀ i ∈ R, Small (x i ∘ₗ A))
    {e : E} (he : e ∉ Z) : ∃ N, e ∉ Z ⊔ (tail N).map A := by
  obtain ⟨S, hS, hs⟩ := h e he
  choose! f hf using hA
  refine ⟨S.sup f, fun hm ↦ ?_⟩
  obtain ⟨z, hz, _, ⟨B, hB, rfl⟩, rfl⟩ := Submodule.mem_sup.mp hm
  refine hs (A B) (fun i hi ↦ ?_) ?_
  · exact hf i (hS hi) B (tail_anti (Finset.le_sup hi) hB)
  rwa [add_assoc, dbl, add_zero]

/-- Adding a continuous image of a tail of the Cantor group preserves closedness. -/
private theorem Cl.sup {x : I → E →ₗ[Bit] Bit} {R : Set I} {Z : Submodule Bit E}
    (h : Cl x R Z) {A : (ℕ → Bit) →ₗ[Bit] E} (hA : ∀ i ∈ R, Small (x i ∘ₗ A)) (N : ℕ) :
    Cl x R (Z ⊔ (tail N).map A) := by
  classical
  intro e he
  have h1 (B : ℕ → Bit) (hB : B ∈ tail N) : e + A B ∉ Z := fun hm ↦ he
    (Submodule.mem_sup.mpr ⟨_, hm, _, ⟨B, hB, rfl⟩, by rw [add_assoc, dbl, add_zero]⟩)
  choose! S hS hs using fun B hB ↦ h _ (h1 B hB)
  choose! f hf using hA
  let U (B : ℕ → Bit) : Set (ℕ → Bit) := {B' | ∀ j < (S B).sup f, B' j = B j}
  have hc : IsCompact (tail N : Set (ℕ → Bit)) := by
    refine IsClosed.isCompact ?_
    have : (tail N : Set (ℕ → Bit)) = ⋂ j, ⋂ (_ : j < N), {B | B j = 0} := by
      ext B
      simp [mem_tail]
    rw [this]
    exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply j) continuous_const
  obtain ⟨t, ht, hU⟩ := hc.elim_nhds_subcover U fun B _ ↦ by
    have : U B = ⋂ j ∈ Finset.range ((S B).sup f), {B' | B' j = B j} := by
      ext B'
      simp only [U, mem_ofPred_eq, mem_iInter, Finset.mem_range]
    rw [this]
    refine (Finset.iInter_mem_sets _).mpr fun j _ ↦ ?_
    exact (continuous_apply j).continuousAt.preimage_mem_nhds
      ((isOpen_discrete {B j}).mem_nhds (mem_singleton _))
  refine ⟨t.biUnion S, ?_, fun u hu hm ↦ ?_⟩
  · intro i hi
    obtain ⟨B, hB, hi'⟩ := Finset.mem_biUnion.mp hi
    exact hS B (ht B hB) hi'
  obtain ⟨z, hz, _, ⟨B', hB', rfl⟩, heq⟩ := Submodule.mem_sup.mp hm
  obtain ⟨B, hB, hb⟩ := mem_iUnion₂.mp (hU hB')
  refine hs B (ht B hB) (u + A (B' + B)) (fun i hi ↦ ?_) ?_
  · rw [map_add, hu i (Finset.mem_biUnion.mpr ⟨B, hB, hi⟩), zero_add]
    refine hf i (hS B (ht B hB) hi) _ fun j hj ↦ ?_
    rw [Pi.add_apply, hb j (hj.trans_le (Finset.le_sup hi)), dbl]
  have : e + A B + (u + A (B' + B)) = z := by
    rw [map_add, show e + A B + (u + (A B' + A B)) = (e + u) + A B' + (A B + A B) by abel,
      ← heq, dbl, add_zero, add_assoc, dbl, add_zero]
  rwa [this]

private theorem Cl.finite {x : I → E →ₗ[Bit] Bit} {R : Set I} {V : Submodule Bit E}
    {κ : Type} {A : κ → (ℕ → Bit) →ₗ[Bit] E} (h : Cl x R V)
    (J : Finset κ) (hA : ∀ k ∈ J, ∀ i ∈ R, Small (x i ∘ₗ A k)) :
    Cl x R (V ⊔ ⨆ k ∈ J, LinearMap.range (A k)) := by
  classical
  induction J using Finset.induction_on with
  | empty => simpa using h
  | insert k J hk ih =>
    rw [Finset.iSup_insert, sup_left_comm, sup_comm]
    have ht : LinearMap.range (A k) = (tail 0).map (A k) := by
      rw [LinearMap.range_eq_map]
      congr 1
      exact (eq_top_iff.mpr fun B _ j hj ↦ (Nat.not_lt_zero j hj).elim).symm
    rw [ht]
    exact (ih fun k hk ↦ hA k (Finset.mem_insert_of_mem hk)).sup
      (hA k (Finset.mem_insert_self _ _)) 0

private theorem Cl.vector {x : I → E →ₗ[Bit] Bit} {R : Set I} {Z : Submodule Bit E}
    (h : Cl x R Z) (u : E) : Cl x R (Z ⊔ Submodule.span Bit {u}) := by
  let A : (ℕ → Bit) →ₗ[Bit] E := (LinearMap.proj 0).smulRight u
  have hA : ∀ i ∈ R, Small (x i ∘ₗ A) := fun i _ ↦ ⟨1, fun B hB ↦ by
    simp [A, hB 0 zero_lt_one]⟩
  have he : (tail 0).map A = Submodule.span Bit {u} := by
    ext e
    rw [Submodule.mem_span_singleton]
    constructor
    · rintro ⟨B, -, rfl⟩
      exact ⟨B 0, rfl⟩
    · rintro ⟨a, rfl⟩
      exact ⟨fun _ ↦ a, fun j hj ↦ (Nat.not_lt_zero j hj).elim, rfl⟩
  exact he ▸ h.sup hA 0

end Linear

section Selection

/-- Successive choices, each satisfying an eventual condition depending on the previous ones. -/
private theorem choose_subseq (P : ℕ → (ℕ → ℕ) → ℕ → Prop)
    (loc : ∀ j f g n, (∀ i < j, f i = g i) → P j f n → P j g n)
    (h : ∀ j f, ∀ᶠ n in atTop, P j f n) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ j, P j φ (φ j) := by
  classical
  let ex {j : ℕ} (s : Iio j → ℕ) (i : ℕ) : ℕ := if hi : i < j then s ⟨i, hi⟩ else 0
  obtain ⟨φ, hφ⟩ := RowForms.select (I := ℕ) (E := ℕ)
    (fun j s n ↦ (∀ i, s i < n) ∧ P j (ex s) n) fun j s ↦
      ((eventually_all.mpr fun i ↦ eventually_gt_atTop (s i)).and (h j (ex s))).exists
  refine ⟨φ, fun i j hij ↦ (hφ j).1 ⟨i, hij⟩, fun j ↦ loc j _ _ _ (fun i hi ↦ ?_) (hφ j).2⟩
  simp [ex, hi]

private theorem choose_states {S : Type} (P : ℕ → S → Prop) (R : ℕ → S → S → Prop) (s₀ : S)
    (h₀ : P 0 s₀) (h : ∀ j s, P j s → ∃ s', P (j + 1) s' ∧ R j s s') :
    ∃ σ : ℕ → S, σ 0 = s₀ ∧ ∀ j, P j (σ j) ∧ R j (σ j) (σ (j+1)) := by
  choose! f hf hr using h
  let σ : ℕ → S := fun j ↦ Nat.rec s₀ (fun j s ↦ f j s) j
  have hp (j : ℕ) : P j (σ j) := by
    induction j with
    | zero => exact h₀
    | succ j ih => exact hf j _ ih
  exact ⟨σ, rfl, fun j ↦ ⟨hp j, hr j _ (hp j)⟩⟩

end Selection

section Functionals

variable {E : Type} [AddCommGroup E] [Module Bit E] {I : Type}

private theorem mem_sup_vector {Z : Submodule Bit E} {u e : E}
    (h : e ∈ Z ⊔ Submodule.span Bit {u}) : e ∈ Z ∨ e + u ∈ Z := by
  obtain ⟨z, hz, w, hw, rfl⟩ := Submodule.mem_sup.mp h
  obtain ⟨a, rfl⟩ := Submodule.mem_span_singleton.mp hw
  rcases bit_cases a with rfl | rfl
  · exact .inl (by simpa using hz)
  · exact .inr (by rwa [one_smul, add_assoc, dbl, add_zero])

/-- There is a functional killing the prescribed subspace, a tail of each family and a vector,
with value one at infinitely many terms of a sequence that is not bounded modulo the families. -/
private theorem functional {κ : Type} [Countable κ] {x : I → E →ₗ[Bit] Bit} {R : Set I}
    {V : Submodule Bit E} (hV : Cl x R V) {A : κ → (ℕ → Bit) →ₗ[Bit] E}
    (hA : ∀ k, ∀ i ∈ R, Small (x i ∘ₗ A k)) (y : ℕ → E) (v : E)
    (h : ∀ (J : Finset κ) (C : Finset E), ∀ᶠ n in atTop,
      ∀ c ∈ C, y n + c ∉ V ⊔ ⨆ k ∈ J, LinearMap.range (A k)) :
    ∃ μ : E →ₗ[Bit] Bit, (∀ e ∈ V, μ e = 0) ∧ (∀ k, Small (μ ∘ₗ A k)) ∧ μ v = 0 ∧
      {n | μ (y n) = 1}.Infinite := by
  classical
  have h' (J : Finset κ) (W : Submodule Bit E) (hW : (W : Set E).Finite) :
      ∀ᶠ n in atTop, y n ∉ (V ⊔ ⨆ k ∈ J, LinearMap.range (A k)) ⊔ W := by
    filter_upwards [h J hW.toFinset] with n hn hm
    obtain ⟨z, hz, w, hw, he⟩ := Submodule.mem_sup.mp hm
    exact hn w (hW.mem_toFinset.mpr hw) (by rwa [← he, add_assoc, dbl, add_zero])
  have fin_span (W : Submodule Bit E) (hW : (W : Set E).Finite) (u : E) :
      ((W ⊔ Submodule.span Bit {u} : Submodule Bit E) : Set E).Finite := by
    refine (hW.union (hW.image (· + u))).subset fun e he ↦ ?_
    rcases mem_sup_vector he with h | h
    · exact .inl h
    · exact .inr ⟨_, h, by change e + u + u = e; rw [add_assoc, dbl, add_zero]⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat (Option κ)
  let B (n : ℕ) : (ℕ → Bit) →ₗ[Bit] E := (f n).elim 0 A
  have hB (n : ℕ) : ∀ i ∈ R, Small (x i ∘ₗ B n) := by
    intro i hi
    rcases h : f n with _ | k
    · exact ⟨0, fun _ _ ↦ by simp [B, h]⟩
    · simpa [B, h] using hA k i hi
  have hr (n : ℕ) (J : Finset κ) : ∃ J' : Finset κ,
      (⨆ k ∈ J, LinearMap.range (A k)) ⊔ LinearMap.range (B n) ≤
        ⨆ k ∈ J', LinearMap.range (A k) := by
    rcases h : f n with _ | k
    · exact ⟨J, by simp [B, h]⟩
    · exact ⟨insert k J, by rw [Finset.iSup_insert, sup_comm]; simp [B, h]⟩
  have hv : (Submodule.span Bit {v} : Set E).Finite := by
    simpa using fin_span ⊥ (by simp) v
  obtain ⟨n₀, hn₀⟩ := (h' ∅ _ hv).exists
  let P (_ : ℕ) (s : Submodule Bit E × ℕ) : Prop := y n₀ ∉ s.1 ∧ Cl x R s.1 ∧
    ∃ (J : Finset κ) (W : Submodule Bit E), (W : Set E).Finite ∧
      s.1 ≤ (V ⊔ ⨆ k ∈ J, LinearMap.range (A k)) ⊔ W
  let Q (j : ℕ) (s s' : Submodule Bit E × ℕ) : Prop := s.1 ≤ s'.1 ∧ s.2 < s'.2 ∧
    y s'.2 + y n₀ ∈ s'.1 ∧ ∃ N, (tail N).map (B j) ≤ s'.1
  have step (j : ℕ) (s : Submodule Bit E × ℕ) (hs : P j s) :
      ∃ s', P (j + 1) s' ∧ Q j s s' := by
    obtain ⟨hy, hc, J, W, hW, hle⟩ := hs
    obtain ⟨n, hn, hn'⟩ := ((h' J W hW).and (eventually_gt_atTop s.2)).exists
    have h1 : y n₀ ∉ s.1 ⊔ Submodule.span Bit {y n + y n₀} := fun hm ↦ by
      rcases mem_sup_vector hm with h | h
      · exact hy h
      rw [add_left_comm, dbl, add_zero] at h
      exact hn (hle h)
    have hc' := hc.vector (y n + y n₀)
    obtain ⟨N, hN⟩ := hc'.avoid (hB j) h1
    obtain ⟨J', hJ'⟩ := hr j J
    refine ⟨(_, n), ⟨hN, hc'.sup (hB j) N, J', _, fin_span W hW (y n + y n₀), ?_⟩,
      le_sup_left.trans le_sup_left, hn', ?_, N, le_sup_right⟩
    · refine sup_le (sup_le (hle.trans ?_) (le_sup_right.trans le_sup_right)) ?_
      · exact sup_le_sup (sup_le_sup_left (le_sup_left.trans hJ') _) le_sup_left
      · refine le_trans ?_ (le_sup_right.trans le_sup_left)
        exact LinearMap.map_le_range.trans (le_sup_right.trans hJ')
    · exact Submodule.mem_sup_left (Submodule.mem_sup_right (Submodule.mem_span_singleton_self _))
  obtain ⟨σ, h0, hσ⟩ := choose_states P Q (V ⊔ Submodule.span Bit {v}, 0)
    ⟨by simpa using hn₀, hV.vector v, ∅, _, hv, by simp⟩ step
  have hm : Monotone fun j ↦ (σ j).1 := monotone_nat_of_le_succ fun j ↦ (hσ j).2.1
  have hs : StrictMono fun j ↦ (σ j).2 := strictMono_nat_of_lt_succ fun j ↦ (hσ j).2.2.1
  have hd (e : E) : e ∈ ⨆ j, (σ j).1 ↔ ∃ j, e ∈ (σ j).1 :=
    Submodule.mem_iSup_of_directed _ hm.directed_le
  have hy : y n₀ ∉ ⨆ j, (σ j).1 := fun h ↦
    let ⟨j, hj⟩ := (hd _).mp h
    (hσ j).1.1 hj
  obtain ⟨μ, hμ, hk⟩ := Submodule.exists_le_ker_of_notMem hy
  have hz (e : E) (j : ℕ) (he : e ∈ (σ j).1) : μ e = 0 := hk ((hd e).mpr ⟨j, he⟩)
  have h1 : μ (y n₀) = 1 := (bit_cases _).resolve_left hμ
  refine ⟨μ, fun e he ↦ hz e 0 (by rw [h0]; exact Submodule.mem_sup_left he), fun k ↦ ?_,
    hz v 0 (by rw [h0]; exact Submodule.mem_sup_right (Submodule.mem_span_singleton_self v)), ?_⟩
  · obtain ⟨j, hj⟩ := hf (some k)
    obtain ⟨N, hN⟩ := (hσ j).2.2.2.2
    refine ⟨N, fun b hb ↦ hz _ (j + 1) (hN ⟨b, hb, by simp [B, hj]⟩)⟩
  · refine (infinite_range_of_injective (hs.comp (strictMono_id.add_const 1)).injective).mono ?_
    rintro _ ⟨j, rfl⟩
    have := hz _ (j + 1) (hσ j).2.2.2.1
    rw [map_add, h1] at this
    rcases bit_cases (μ (y (σ (j + 1)).2)) with h | h
    · rw [h, zero_add] at this
      exact (one_ne_zero this).elim
    · exact h

/-- Thin a sequence so that infinite sums of its terms stay away from countably many closed
subspaces, except for finitely many summands, up to test vectors of bounded size. -/
private theorem thin {Q : Type} {ι : Type*} [Countable Q] [Countable ι]
    {x : I → E →ₗ[Bit] Bit} {R : Set I}
    {a : ℕ → E} (ha : ∀ i ∈ R, ∀ᶠ n in atTop, x i (a n) = 0)
    {Z : ι → Submodule Bit E} (hZ : ∀ i, Cl x R (Z i)) (g : Q → E) (σ : Q → ℕ)
    (bad : ℕ → Q → Prop) (adm : ι → Q → Prop)
    (G : ∀ i m (C : Finset E), ∀ᶠ n in atTop, ∀ q, adm i q → σ q ≤ m → ¬bad n q →
      ∀ c ∈ C, g q + a n + c ∉ Z i) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ i m, ∃ N, ∀ q, adm i q → σ q ≤ m → (∀ j, ¬bad (φ j) q) →
      ∀ (B : ℕ → Bit) (e : E),
        (∀ θ ∈ R, ∀ M, (∀ j ≥ M, x θ (a (φ j)) = 0) →
          x θ e = ∑ j ∈ Finset.range M, B j * x θ (a (φ j))) →
        g q + e ∈ Z i → ∀ j ≥ N, B j = 0 := by
  classical
  obtain ⟨eI, heI⟩ := exists_injective_nat ι
  obtain ⟨eQ, heQ⟩ := exists_injective_nat Q
  choose! S hS hs using hZ
  let comb (f : ℕ → ℕ) (F : Finset ℕ) : E := ∑ l ∈ F, a (f l)
  let P (j : ℕ) (f : ℕ → ℕ) (n : ℕ) : Prop :=
    (∀ i ∈ eI ⁻¹' Iic j, ∀ q, adm i q → σ q ≤ j → ¬bad n q →
      ∀ c ∈ (Finset.range j).powerset.image (comb f), g q + a n + c ∉ Z i) ∧
    ∀ i ∈ eI ⁻¹' Iic j, ∀ q ∈ eQ ⁻¹' Iic j, ∀ F ∈ (Finset.range j).powerset,
      g q + comb f F ∉ Z i → ∀ θ ∈ S i (g q + comb f F), x θ (a n) = 0
  have hc (f g : ℕ → ℕ) (j : ℕ) (h : ∀ i < j, f i = g i) (F : Finset ℕ)
      (hF : F ∈ (Finset.range j).powerset) : comb f F = comb g F :=
    Finset.sum_congr rfl fun l hl ↦ by
      rw [h l (Finset.mem_range.mp (Finset.mem_powerset.mp hF hl))]
  have loc : ∀ j f f' n, (∀ i < j, f i = f' i) → P j f n → P j f' n := by
    rintro j f f' n h ⟨h1, h2⟩
    refine ⟨fun i hi q hq hm hb c hc' ↦ ?_, fun i hi q hq F hF hn ↦ ?_⟩
    · obtain ⟨F, hF, rfl⟩ := Finset.mem_image.mp hc'
      exact h1 i hi q hq hm hb _ (Finset.mem_image.mpr ⟨F, hF, hc f f' j h F hF⟩)
    · rw [← hc f f' j h F hF] at hn ⊢
      exact h2 i hi q hq F hF hn
  have hh : ∀ j f, ∀ᶠ n in atTop, P j f n := by
    intro j f
    have hi : (eI ⁻¹' Iic j).Finite := (finite_Iic j).preimage heI.injOn
    have hq : (eQ ⁻¹' Iic j).Finite := (finite_Iic j).preimage heQ.injOn
    refine ((eventually_all_finite hi).mpr fun i _ ↦ G i j _).and ?_
    refine (eventually_all_finite hi).mpr fun i _ ↦ (eventually_all_finite hq).mpr fun q _ ↦ ?_
    refine (Finset.eventually_all _).mpr fun F _ ↦ eventually_imp_distrib_left.mpr fun hn ↦ ?_
    exact (Finset.eventually_all _).mpr fun θ hθ ↦ ha θ (hS i _ hn hθ)
  obtain ⟨φ, hφ, hP⟩ := choose_subseq P loc hh
  refine ⟨φ, hφ, fun i m ↦ ⟨max (eI i) m, fun q hq hm hb B e he hz j₀ hj₀ ↦ ?_⟩⟩
  by_contra hB
  let J := max (j₀ + 1) (max (eQ q) (eI i))
  let F := (Finset.range J).filter fun l ↦ B l ≠ 0
  have hj : j₀ ∈ F := Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr ((Nat.lt_succ_self _).trans_le (le_max_left _ _)), hB⟩
  obtain ⟨l, hl, hmax⟩ := F.exists_max_image id ⟨j₀, hj⟩
  have hlj : max (eI i) m ≤ l := hj₀.trans (hmax _ hj)
  have h1 : g q + comb φ F ∉ Z i := by
    have := (hP l).1 i ((le_max_left _ _).trans hlj) q hq
      (hm.trans ((le_max_right _ _).trans hlj)) (hb l) (comb φ (F.erase l))
      (Finset.mem_image_of_mem _ (Finset.mem_powerset.mpr fun k hk ↦ Finset.mem_range.mpr
        (lt_of_le_of_ne (hmax k (Finset.mem_of_mem_erase hk)) (Finset.ne_of_mem_erase hk))))
    rwa [add_assoc, Finset.add_sum_erase F (fun l ↦ a (φ l)) hl] at this
  refine hs i _ h1 (e + comb φ F) (fun θ hθ ↦ ?_) ?_
  · have h2 (j : ℕ) (hj : J ≤ j) : x θ (a (φ j)) = 0 := by
      refine (hP j).2 i ?_ q ?_ F ?_ h1 θ hθ
      · exact ((le_max_right _ _).trans (le_max_right _ _)).trans hj
      · exact ((le_max_left _ _).trans (le_max_right _ _)).trans hj
      · exact Finset.mem_powerset.mpr ((Finset.filter_subset _ _).trans (Finset.range_mono hj))
    rw [map_add, he θ (hS i _ h1 hθ) J h2, map_sum, Finset.sum_filter, ← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun l _ ↦ ?_
    rcases bit_cases (B l) with h | h <;> simp [h, dbl]
  · rwa [add_comm e, add_assoc, ← add_assoc (comb φ F), dbl, zero_add]

end Functionals

section Frame

variable {K : Type} [LinearOrder K]

/-- The data attached to one coordinate: its level, the first level at which its promise is
binding, whether the coordinate is a prescribed limit, a functional, a point, the sequence
converging to the point, and the infinite sums of the promised null sequence. -/
private structure Dat (K : Type) where
  lev : Ordinal.{0}
  g : Ordinal.{0}
  cv : Prop
  μ : (K → Bit) →ₗ[Bit] Bit
  w : K → Bit
  s : ℕ → K
  A : (ℕ → Bit) →ₗ[Bit] (K → Bit)

/-- The character at a coordinate. -/
private def ch (d : K → Dat K) (θ : K) : (K → Bit) →ₗ[Bit] Bit := LinearMap.proj θ + (d θ).μ

omit [LinearOrder K] in
private theorem ch_apply (d : K → Dat K) (θ : K) (e : K → Bit) :
    ch d θ e = e θ + (d θ).μ e := rfl

/-- The levels at which a promise is binding. -/
private def Val (d : K → Dat K) (k : K) (γ : Ordinal.{0}) : Prop :=
  (d k).g = γ ∨ (d k).cv ∧ (d k).g < γ

/-- Vectors vanishing at the coordinates in a set of level less than `γ`. -/
private def low (d : K → Dat K) (D : Set K) (γ : Ordinal.{0}) : Submodule Bit (K → Bit) where
  carrier := {e | ∀ θ ∈ D, (d θ).lev < γ → e θ = 0}
  zero_mem' := fun _ _ _ ↦ rfl
  add_mem' := fun ha hb θ h h' ↦ by simp [ha θ h h', hb θ h h']
  smul_mem' := fun c _ ha θ h h' ↦ by simp [ha θ h h']

omit [LinearOrder K] in
private theorem mem_low {d : K → Dat K} {D : Set K} {γ : Ordinal.{0}} {e : K → Bit} :
    e ∈ low d D γ ↔ ∀ θ ∈ D, (d θ).lev < γ → e θ = 0 := Iff.rfl

omit [LinearOrder K] in
private theorem low_mono {d : K → Dat K} {D D' : Set K} {γ γ' : Ordinal.{0}} (h : D' ⊆ D)
    (h' : γ' ≤ γ) : low d D γ ≤ low d D' γ' :=
  fun _ he θ hθ hl ↦ he θ (h hθ) (hl.trans_le h')

/-- Everything vanishing below a level modulo finitely many promises. -/
private def Zs (d : K → Dat K) (J : Finset K) (γ : Ordinal.{0}) (D : Set K) :
    Submodule Bit (K → Bit) :=
  low d D γ ⊔ ⨆ k ∈ J, LinearMap.range (d k).A

omit [LinearOrder K] in
private theorem mem_Zs {d : K → Dat K} {J : Finset K} {γ : Ordinal.{0}} {D : Set K}
    {e : K → Bit} : e ∈ Zs d J γ D ↔
      ∃ u : K → ℕ → Bit, e + ∑ k ∈ J, (d k).A (u k) ∈ low d D γ := by
  classical
  constructor
  · intro h
    obtain ⟨l, hl, z, hz, rfl⟩ := Submodule.mem_sup.mp h
    obtain ⟨f, hf, rfl⟩ := (Submodule.mem_iSup_finset_iff_exists_sum _ _).mp hz
    choose u hu using fun k ↦ (f k).property
    refine ⟨u, ?_⟩
    rw [Finset.sum_congr rfl fun k _ ↦ hu k, add_assoc, dbl, add_zero]
    exact hl
  · rintro ⟨u, hu⟩
    refine Submodule.mem_sup.mpr ⟨_, hu, ∑ k ∈ J, (d k).A (u k), ?_, ?_⟩
    · exact Submodule.sum_mem _ fun k hk ↦
        Submodule.mem_iSup_of_mem k (Submodule.mem_iSup_of_mem hk ⟨_, rfl⟩)
    · rw [add_assoc, dbl, add_zero]

omit [LinearOrder K] in
private theorem Zs_mono {d : K → Dat K} {J J' : Finset K} {γ : Ordinal.{0}} {D D' : Set K}
    (h : J ⊆ J') (h' : D' ⊆ D) : Zs d J γ D ≤ Zs d J' γ D' :=
  sup_le_sup (low_mono h' le_rfl) (biSup_mono fun _ hk ↦ h hk)

omit [LinearOrder K] in
private theorem range_Zs {d : K → Dat K} {J : Finset K} {γ : Ordinal.{0}} {D : Set K} {k : K}
    (hk : k ∈ J) (B : ℕ → Bit) : (d k).A B ∈ Zs d J γ D :=
  Submodule.mem_sup_right (Submodule.mem_iSup_of_mem k (Submodule.mem_iSup_of_mem hk ⟨_, rfl⟩))

/-- The sum of a finite set of points. -/
private def wt (d : K → Dat K) (F : Finset K) : K → Bit := ∑ p ∈ F, (d p).w

omit [LinearOrder K] in
private theorem wt_erase [DecidableEq K] (d : K → Dat K) {F : Finset K} {p : K} (hp : p ∈ F) :
    wt d (F.erase p) = wt d F + (d p).w := by
  rw [wt, wt, ← Finset.sum_erase_add F _ hp, add_assoc, dbl, add_zero]

/-- The requirements on the functional, the point and the sequence at a coordinate. -/
private structure Base (α : Ordinal.{0}) (d : K → Dat K) (i : K) : Prop where
  lev_lt : (d i).lev < α
  lower : ∀ e ∈ low d (Iio i) (d i).lev, (d i).μ e = 0
  w_self : (d i).w i = 1
  w_above : ∀ θ, i < θ → (d i).w θ = 0
  g_eq : (d i).cv → (d i).g = (d i).lev
  pos : (d i).cv → 0 < (d i).lev
  inj : (d i).cv → Injective (d i).s
  s_lt : (d i).cv → ∀ n, (d i).s n < i
  s_lev : (d i).cv → ∀ n, (d ((d i).s n)).lev < (d i).lev
  cof : (d i).cv → ∀ δ < (d i).lev, ∀ᶠ n in atTop, δ ≤ (d ((d i).s n)).lev
  later : ∀ k < i, Val d k (d i).lev → Small ((d i).μ ∘ₗ (d k).A)

/-- The requirements on the promise at a coordinate. -/
private structure Pr (α : Ordinal.{0}) (d : K → Dat K) (i : K) (s : ℕ → K)
    (A : (ℕ → Bit) →ₗ[Bit] (K → Bit)) : Prop where
  sup : ∀ B θ, i < θ → A B θ = 0
  cont : ∀ θ ≤ i, (d i).cv ∨ (d θ).lev < (d i).g → Small (ch d θ ∘ₗ A)
  null : ∀ γ < (d i).g, ∀ μ : (K → Bit) →ₗ[Bit] Bit,
    (∀ e ∈ low d (Iic i) γ, (∀ θ, i < θ → e θ = 0) → μ e = 0) →
    (∀ k < i, Val d k γ → Small (μ ∘ₗ (d k).A)) → Small (μ ∘ₗ A)
  thin : ∀ γ < α, Val d i γ → ∀ J : Finset K, (∀ k ∈ J, k < i ∧ Val d k γ) → ∀ m, ∃ N,
    ∀ F : Finset K, (∀ p ∈ F, p < i ∧ (d p).lev < γ ∧ ((d i).cv → p ∉ range s)) →
      F.card ≤ m → ∀ B, wt d F + A B ∈ Zs d J γ (Iio i) → ∀ j ≥ N, B j = 0

/-- The requirements on the data at a coordinate in terms of the earlier data. -/
private structure OK (α : Ordinal.{0}) (d : K → Dat K) (i : K) : Prop extends
    Base α d i, Pr α d i (d i).s (d i).A where
  single : (d i).cv → ∀ n, (d i).A (Pi.single n 1) = (d ((d i).s n)).w + (d i).w

section Congruence

variable {d d' : K → Dat K} {α : Ordinal.{0}} {i : K}

omit [LinearOrder K] in
private theorem low_congr {D : Set K} (h : ∀ k ∈ D, (d' k).lev = (d k).lev) (γ : Ordinal.{0}) :
    low d' D γ = low d D γ := by
  ext e
  exact forall₂_congr fun k hk ↦ by rw [h k hk]

omit [LinearOrder K] in
private theorem Zs_congr {D : Set K} {J : Finset K} (h : ∀ k ∈ D, d' k = d k)
    (hJ : ∀ k ∈ J, k ∈ D) (γ : Ordinal.{0}) : Zs d' J γ D = Zs d J γ D := by
  rw [Zs, Zs, low_congr fun k hk ↦ by rw [h k hk]]
  congr 1
  exact iSup_congr fun k ↦ iSup_congr fun hk ↦ by rw [h k (hJ k hk)]

omit [LinearOrder K] in
private theorem wt_congr {F : Finset K} (h : ∀ k ∈ F, d' k = d k) : wt d' F = wt d F :=
  Finset.sum_congr rfl fun k hk ↦ by rw [h k hk]

omit [LinearOrder K] in
private theorem val_congr {k : K} (h : d' k = d k) {γ : Ordinal.{0}} :
    Val d' k γ ↔ Val d k γ := by
  unfold Val
  rw [h]

omit [LinearOrder K] in
private theorem ch_congr {k : K} (h : (d' k).μ = (d k).μ) : ch d' k = ch d k := by
  rw [ch, ch, h]

private theorem Base.congr (h : Base α d i) (hd : ∀ k < i, d' k = d k)
    (hl : (d' i).lev = (d i).lev) (hg : (d' i).g = (d i).g) (hc : (d' i).cv ↔ (d i).cv)
    (hm : (d' i).μ = (d i).μ) (hw : (d' i).w = (d i).w) {φ : ℕ → ℕ} (hφ : StrictMono φ)
    (hs : (d' i).s = (d i).s ∘ φ) : Base α d' i where
  lev_lt := hl ▸ h.lev_lt
  lower := by
    rw [hl, hm, low_congr fun k hk ↦ by rw [hd k hk]]
    exact h.lower
  w_self := hw ▸ h.w_self
  w_above := hw ▸ h.w_above
  g_eq := by
    rw [hg, hl, hc]
    exact h.g_eq
  pos := by
    rw [hl, hc]
    exact h.pos
  inj := by
    rw [hc, hs]
    exact fun h' ↦ (h.inj h').comp hφ.injective
  s_lt := by
    rw [hc, hs]
    exact fun h' n ↦ h.s_lt h' _
  s_lev := by
    rw [hc, hs, hl]
    intro h' n
    rw [comp_apply, hd _ (h.s_lt h' _)]
    exact h.s_lev h' _
  cof := by
    rw [hc, hs, hl]
    intro h' δ hδ
    refine (hφ.tendsto_atTop.eventually (h.cof h' δ hδ)).mono fun n hn ↦ ?_
    rwa [comp_apply, hd _ (h.s_lt h' _)]
  later := by
    intro k hk
    rw [hl, hm, val_congr (hd k hk), hd k hk]
    exact h.later k hk

private theorem Pr.congr {s : ℕ → K} {A : (ℕ → Bit) →ₗ[Bit] (K → Bit)} (h : Pr α d i s A)
    (hd : ∀ k < i, d' k = d k) (hl : (d' i).lev = (d i).lev) (hg : (d' i).g = (d i).g)
    (hc : (d' i).cv ↔ (d i).cv) (hm : (d' i).μ = (d i).μ) : Pr α d' i s A where
  sup := h.sup
  cont := by
    intro θ hθ
    rw [hc, hg]
    rcases hθ.eq_or_lt with rfl | hθ'
    · rw [ch_congr hm, hl]
      exact h.cont θ le_rfl
    · rw [ch_congr (by rw [hd θ hθ']), hd θ hθ']
      exact h.cont θ hθ
  null := by
    rw [hg]
    intro γ hγ μ h1 h2
    refine h.null γ hγ μ ?_ fun k hk hv ↦ ?_
    · rwa [low_congr fun k hk ↦ ?_] at h1
      rcases (mem_Iic.mp hk).eq_or_lt with rfl | hk
      · exact hl
      · rw [hd k hk]
    · rw [← hd k hk]
      exact h2 k hk ((val_congr (hd k hk)).mpr hv)
  thin := by
    intro γ hγ hv J hJ m
    have hv' : Val d i γ := by
      unfold Val at hv ⊢
      rwa [hg, hc] at hv
    obtain ⟨N, hN⟩ := h.thin γ hγ hv' J (fun k hk ↦ ⟨(hJ k hk).1,
      (val_congr (hd k (hJ k hk).1)).mp (hJ k hk).2⟩) m
    refine ⟨N, fun F hF hm B hB ↦ hN F (fun p hp ↦ ?_) hm B ?_⟩
    · have := hF p hp
      rwa [hd p this.1, hc] at this
    · rwa [Zs_congr (fun k hk ↦ hd k hk) fun k hk ↦ (hJ k hk).1,
        wt_congr fun k hk ↦ hd k (hF k hk).1] at hB

private theorem OK.congr (h : OK α d i) (hd : ∀ k ≤ i, d' k = d k) : OK α d' i := by
  have hi := hd i le_rfl
  have hd' : ∀ k < i, d' k = d k := fun k hk ↦ hd k hk.le
  refine { h.toBase.congr hd' (by rw [hi]) (by rw [hi]) (by rw [hi]) (by rw [hi]) (by rw [hi])
      strictMono_id (by rw [hi]; rfl), hi ▸ h.toPr.congr hd' (by rw [hi]) (by rw [hi])
      (by rw [hi]) (by rw [hi]) with single := ?_ }
  rw [hi]
  intro hc n
  rw [hd _ (h.s_lt hc n).le]
  exact h.single hc n

/-- Installing a promise and passing to the corresponding subsequence. -/
private theorem finish (h : Base α d i) {φ : ℕ → ℕ} (hφ : StrictMono φ)
    {A : (ℕ → Bit) →ₗ[Bit] (K → Bit)} (hA : Pr α d i ((d i).s ∘ φ) A)
    (hs : (d i).cv → ∀ n, A (Pi.single n 1) = (d ((d i).s (φ n))).w + (d i).w)
    (hd : ∀ k < i, d' k = d k) (hi : d' i = { d i with s := (d i).s ∘ φ, A := A }) :
    OK α d' i := by
  have h2 : Pr α d' i (d' i).s (d' i).A := by
    have := hA.congr (d' := d') hd (by rw [hi]) (by rw [hi]) (by rw [hi]) (by rw [hi])
    rwa [hi]
  refine { h.congr hd (by rw [hi]) (by rw [hi]) (by rw [hi]) (by rw [hi]) (by rw [hi]) hφ
      (by rw [hi]), h2 with single := ?_ }
  rw [hi]
  intro hc n
  change A _ = _
  rw [hs hc n]
  change _ = (d' ((d i).s (φ n))).w + _
  rw [hd _ (h.s_lt hc _)]

end Congruence

section Local

variable [WellFoundedLT K] {α : Ordinal.{0}} {d : K → Dat K} {D : Set K}

private theorem low_iff (hD : IsLowerSet D) {γ : Ordinal.{0}}
    (h : ∀ i ∈ D, (d i).lev < γ → ∀ e ∈ low d (Iio i) (d i).lev, (d i).μ e = 0) {e : K → Bit} :
    e ∈ low d D γ ↔ ∀ θ ∈ D, (d θ).lev < γ → ch d θ e = 0 := by
  have h0 (θ : K) (hθ : θ ∈ D) (hl : (d θ).lev < γ)
      (he : ∀ θ' < θ, (d θ').lev < γ → e θ' = 0) : ch d θ e = e θ := by
    rw [ch_apply, h θ hθ hl e fun θ' ht hl' ↦ he θ' ht (hl'.trans hl), add_zero]
  constructor
  · intro he θ hθ hl
    rw [h0 θ hθ hl fun θ' ht hl' ↦ he θ' (hD ht.le hθ) hl']
    exact he θ hθ hl
  · intro he θ
    induction θ using WellFoundedLT.induction with
    | ind θ ih =>
      intro hθ hl
      rw [← h0 θ hθ hl fun θ' ht hl' ↦ ih θ' ht (hD ht.le hθ) hl']
      exact he θ hθ hl

private theorem cl_low (hD : IsLowerSet D) (h : ∀ i ∈ D, OK α d i) (γ : Ordinal.{0}) :
    Cl (ch d) {θ | θ ∈ D ∧ (d θ).lev < γ} (low d D γ) := by
  intro e he
  have hl (e : K → Bit) := low_iff (e := e) hD (γ := γ) fun i hi _ ↦ (h i hi).lower
  rw [hl] at he
  push Not at he
  obtain ⟨θ, hθ, hl', hne⟩ := he
  refine ⟨{θ}, by simp [hθ, hl'], fun t ht hm ↦ hne ?_⟩
  have := (hl _).mp hm θ hθ hl'
  rwa [map_add, ht θ (Finset.mem_singleton_self _), add_zero] at this

omit [WellFoundedLT K] in
/-- Promises take care automatically of the coordinates of lower levels. -/
private theorem auto {k θ : K} (hk : OK α d k) (hθ : Base α d θ)
    (h : (d k).cv ∨ (d θ).lev < (d k).g ∨ k < θ ∧ (d k).g = (d θ).lev) :
    Small (ch d θ ∘ₗ (d k).A) := by
  rcases le_or_gt θ k with hle | hlt
  · refine hk.cont θ hle (h.imp_right fun h ↦ h.resolve_right fun h ↦ h.1.not_ge hle)
  have he : ch d θ ∘ₗ (d k).A = (d θ).μ ∘ₗ (d k).A := by
    refine LinearMap.ext fun B ↦ ?_
    change (d k).A B θ + _ = _
    rw [hk.sup B θ hlt, zero_add]
    rfl
  rw [he]
  by_cases hv : Val d k (d θ).lev
  · exact hθ.later k hlt hv
  have hg : (d θ).lev < (d k).g := by
    unfold Val at hv
    push Not at hv
    rcases h with h | h | h
    · exact lt_of_le_of_ne (hv.2 h) hv.1.symm
    · exact h
    · exact (hv.1 h.2).elim
  refine hk.null _ hg _ (fun e he h0 ↦ hθ.lower e fun θ' ht hl ↦ ?_) fun k' hk' hv' ↦
    hθ.later k' (hk'.trans hlt) hv'
  rcases le_or_gt θ' k with h' | h'
  · exact he θ' h' hl
  · exact h0 θ' h'

omit [WellFoundedLT K] in
private theorem auto_val {k θ : K} (hk : OK α d k) (hθ : Base α d θ) {γ : Ordinal.{0}}
    (hv : Val d k γ) (h : (d θ).lev < γ) : Small (ch d θ ∘ₗ (d k).A) := by
  refine auto hk hθ ?_
  rcases hv with rfl | hv
  · exact .inr (.inl h)
  · exact .inl hv.1

private theorem cl_Zs (hD : IsLowerSet D) (h : ∀ i ∈ D, OK α d i) {γ : Ordinal.{0}}
    {J : Finset K} (hJ : ∀ k ∈ J, k ∈ D ∧ Val d k γ) :
    Cl (ch d) {θ | θ ∈ D ∧ (d θ).lev < γ} (Zs d J γ D) :=
  (cl_low hD h γ).finite J fun k hk θ hθ ↦
    auto_val (h k (hJ k hk).1) (h θ hθ.1).toBase (hJ k hk).2 hθ.2

omit [WellFoundedLT K] in
/-- The last point of a sum is not later than the promises used to cancel it. -/
private theorem lead (h : ∀ i ∈ D, OK α d i) {γ : Ordinal.{0}} {J F : Finset K}
    (hJ : ∀ k ∈ J, k ∈ D) (hF : ∀ p ∈ F, p ∈ D ∧ (d p).lev < γ) (hm : wt d F ∈ Zs d J γ D)
    {p : K} (hp : p ∈ F) : ∃ k ∈ J, p ≤ k := by
  classical
  obtain ⟨q, hq, hmax⟩ := F.exists_max_image id ⟨p, hp⟩
  by_contra hn
  push Not at hn
  obtain ⟨u, hu⟩ := mem_Zs.mp hm
  have h0 := hu q (hF q hq).1 (hF q hq).2
  rw [Pi.add_apply, Finset.sum_apply, Finset.sum_eq_zero fun k hk ↦
    (h k (hJ k hk)).sup _ q ((hn k hk).trans_le (hmax p hp)), add_zero, wt, Finset.sum_apply,
    Finset.sum_eq_single q, (h q (hF q hq).1).w_self] at h0
  · exact one_ne_zero h0
  · exact fun r hr hrq ↦ (h r (hF r hr).1).w_above q (lt_of_le_of_ne (hmax r hr) hrq)
  · exact fun h ↦ (h hq).elim

private theorem subseq {S : Set ℕ} (h : S.Infinite) : ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, φ n ∈ S :=
  ⟨Nat.nth (· ∈ S), Nat.nth_strictMono h, Nat.nth_mem_of_infinite h⟩

omit [LinearOrder K] [WellFoundedLT K] in
private theorem wt_union [DecidableEq K] {F F' : Finset K} (h : Disjoint F F') :
    wt d (F ∪ F') = wt d F + wt d F' := Finset.sum_union h

omit [WellFoundedLT K] in
/-- Infinitely many disjoint sums of boundedly many points are not congruent modulo promises. -/
private theorem noBad {γ : Ordinal.{0}} (hγ : γ < α) (r : ℕ) : ∀ D : Set K, IsLowerSet D →
    (∀ i ∈ D, OK α d i) → ∀ J : Finset K, J.card = r → (∀ k ∈ J, k ∈ D ∧ Val d k γ) →
    ∀ (m : ℕ) (F : ℕ → Finset K), (∀ n, (F n).Nonempty) →
      (∀ n n', n ≠ n' → Disjoint (F n) (F n')) →
      (∀ n, ∀ p ∈ F n, p ∈ D ∧ (d p).lev < γ) → (∀ n, (F n).card ≤ m) →
      (∀ ζ ∈ D, (d ζ).cv → {n | ∃ i, (d ζ).s i ∈ F n}.Finite) →
      (∀ n n', n ≠ n' → wt d (F n) + wt d (F n') ∈ Zs d J γ D) → False := by
  classical
  induction r with
  | zero =>
    intro D _ h J hr hJ m F hne hd hF _ _ hZ
    obtain rfl := Finset.card_eq_zero.mp hr
    obtain ⟨p, hp⟩ := hne 0
    have := hZ 0 1 zero_ne_one
    rw [← wt_union (hd 0 1 zero_ne_one)] at this
    obtain ⟨k, hk, -⟩ := lead h (by simp) (fun p hp ↦ (Finset.mem_union.mp hp).elim
      (hF 0 p) (hF 1 p)) this (Finset.mem_union_left _ hp)
    exact Finset.notMem_empty _ hk
  | succ r ih =>
    intro D hD h J hr hJ m F hne hd hF hm hs hZ
    have hJn : J.Nonempty := Finset.card_pos.mp (by omega)
    set η := J.max' hJn with hη
    have hηJ : η ∈ J := J.max'_mem hJn
    have hηD := (hJ η hηJ).1
    have hok := h η hηD
    have hle (n : ℕ) (p : K) (hp : p ∈ F n) : p ≤ η := by
      have := hZ n (n + 1) (Nat.succ_ne_self n).symm
      rw [← wt_union (hd n (n + 1) (Nat.succ_ne_self n).symm)] at this
      obtain ⟨k, hk, hpk⟩ := lead h (fun k hk ↦ (hJ k hk).1)
        (fun p hp ↦ (Finset.mem_union.mp hp).elim (hF n p) (hF (n + 1) p)) this
        (Finset.mem_union_left _ hp)
      exact hpk.trans (J.le_max' k hk)
    have h1 : {n | η ∈ F n}.Finite := Set.Subsingleton.finite fun n hn n' hn' ↦ by
      by_contra hne
      exact Finset.disjoint_left.mp (hd n n' hne) hn hn'
    have h2 : {n | (d η).cv ∧ ∃ i, (d η).s i ∈ F n}.Finite := by
      by_cases hc : (d η).cv
      · exact (hs η hηD hc).subset fun n hn ↦ hn.2
      · simp [hc]
    obtain ⟨φ, hφ, hg⟩ := subseq (h1.union h2).infinite_compl
    have hlt (n : ℕ) (p : K) (hp : p ∈ F (φ n)) : p < η ∧ (d p).lev < γ ∧
        ((d η).cv → p ∉ range (d η).s) := by
      refine ⟨lt_of_le_of_ne (hle _ p hp) ?_, (hF _ p hp).2, ?_⟩
      · rintro rfl
        exact hg n (.inl hp)
      · rintro hc ⟨i, rfl⟩
        exact hg n (.inr ⟨hc, i, hp⟩)
    have hJ' : ∀ k ∈ J.erase η, k < η ∧ Val d k γ := fun k hk ↦
      ⟨lt_of_le_of_ne (J.le_max' k (Finset.mem_of_mem_erase hk)) (Finset.ne_of_mem_erase hk),
        (hJ k (Finset.mem_of_mem_erase hk)).2⟩
    obtain ⟨N, hN⟩ := hok.thin γ hγ (hJ η hηJ).2 (J.erase η) hJ' (m + m)
    have hB (n : ℕ) : ∃ B : ℕ → Bit, wt d (F (φ 0)) + wt d (F (φ (n + 1))) + (d η).A B ∈
        Zs d (J.erase η) γ (Iio η) := by
      obtain ⟨u, hu⟩ := mem_Zs.mp (hZ _ _ (hφ.injective.ne (Nat.succ_ne_zero n).symm))
      refine ⟨u η, mem_Zs.mpr ⟨u, ?_⟩⟩
      rw [add_assoc _ ((d η).A _), Finset.add_sum_erase J (fun k ↦ (d k).A (u k)) hηJ]
      exact low_mono (fun θ hθ ↦ hD (le_of_lt hθ) hηD) le_rfl hu
    choose B hB using hB
    have hz (n : ℕ) : ∀ j ≥ N, B n j = 0 := by
      have hd' := hd _ _ (hφ.injective.ne (Nat.succ_ne_zero n).symm)
      refine hN (F (φ 0) ∪ F (φ (n + 1))) (fun p hp ↦ (Finset.mem_union.mp hp).elim
        (hlt 0 p) (hlt (n + 1) p)) ((Finset.card_union_le _ _).trans
        (add_le_add (hm _) (hm _))) (B n) ?_
      rw [wt_union hd']
      exact hB n
    obtain ⟨b, hb⟩ := Finite.exists_infinite_fiber fun n (j : Fin N) ↦ B n j
    obtain ⟨ψ, hψ, hψ'⟩ := subseq (infinite_coe_iff.mp hb)
    have he (n n' : ℕ) : B (ψ n) = B (ψ n') := by
      funext j
      rcases lt_or_ge j N with hj | hj
      · have h1 : (fun j : Fin N ↦ B (ψ n) j) = b := hψ' n
        have h2 : (fun j : Fin N ↦ B (ψ n') j) = b := hψ' n'
        exact congrFun (h1.trans h2.symm) ⟨j, hj⟩
      · rw [hz _ j hj, hz _ j hj]
    have hi : StrictMono fun n ↦ φ (ψ n + 1) := hφ.comp (hψ.add_const 1)
    refine ih (Iio η) (IsLowerSet.Iio η) (fun i hi ↦ h i (hD (le_of_lt hi) hηD)) (J.erase η)
      (by rw [Finset.card_erase_of_mem hηJ, hr, Nat.add_sub_cancel]) hJ' m
      (fun n ↦ F (φ (ψ n + 1))) (fun n ↦ hne _) (fun n n' hn ↦ hd _ _ (hi.injective.ne hn))
      (fun n p hp ↦ ⟨(hlt _ p hp).1, (hlt _ p hp).2.1⟩) (fun n ↦ hm _)
      (fun ζ hζ hc ↦ (hs ζ (hD (le_of_lt hζ) hηD) hc).preimage hi.injective.injOn)
      fun n n' _ ↦ ?_
    have := Submodule.add_mem _ (hB (ψ n)) (hB (ψ n'))
    rw [he n n'] at this
    convert this using 1
    rw [show ∀ a b c e : K → Bit, a + b + e + (a + c + e) = (b + c) + (a + a) + (e + e) by
      intros; abel, dbl, dbl, add_zero, add_zero]

omit [WellFoundedLT K] in
private theorem hit_lev {ζ : K} (h : OK α d ζ) (hc : (d ζ).cv) {γ : Ordinal.{0}}
    (hi : {i | (d ((d ζ).s i)).lev < γ}.Infinite) : (d ζ).lev ≤ γ := by
  by_contra hn
  obtain ⟨i, hi, hi'⟩ := ((Nat.frequently_atTop_iff_infinite.mpr hi).and_eventually
    (h.cof hc γ (not_le.mp hn))).exists
  exact hi'.not_gt hi

omit [WellFoundedLT K] in
/-- A sequence of distinct points meeting each prescribed sequence finitely often is not
bounded modulo promises. -/
private theorem unhit (hD : IsLowerSet D) (h : ∀ i ∈ D, OK α d i) {γ : Ordinal.{0}}
    (hγ : γ < α) (r : ℕ) : ∀ (J : Finset K) (a : K → Bit) (G : ℕ → Finset K) (s : ℕ → K),
    (∀ k ∈ J, k ∈ D ∧ Val d k γ) → Injective s → (∀ n, s n ∈ G n) →
      (∀ n, ∀ p ∈ G n, p ∈ D ∧ (d p).lev < γ) → (∀ n, (G n).card ≤ r) →
      (∀ n, wt d (G n) + a ∈ Zs d J γ D) →
      (∀ ζ ∈ D, (d ζ).cv → {n | s n ∈ range (d ζ).s}.Finite) → False := by
  classical
  induction r with
  | zero =>
    intro J a G s _ _ hs _ hc
    have := hs 0
    rw [Finset.card_eq_zero.mp (Nat.le_zero.mp (hc 0))] at this
    exact (Finset.notMem_empty _ this).elim
  | succ r ih =>
    intro J a G s hJ hi hs hG hc hZ hh
    by_cases h1 : ∃ p, {n | p ∈ G n}.Infinite
    · obtain ⟨p, hp⟩ := h1
      have hf : {n | s n = p}.Finite := Set.Subsingleton.finite fun n hn n' hn' ↦
        hi (hn.trans hn'.symm)
      obtain ⟨φ, hφ, hφ'⟩ := subseq (hp.sdiff hf)
      refine ih J (a + (d p).w) (fun n ↦ (G (φ n)).erase p) (s ∘ φ) hJ (hi.comp hφ.injective)
        (fun n ↦ Finset.mem_erase.mpr ⟨(hφ' n).2, hs _⟩)
        (fun n q hq ↦ hG _ q (Finset.mem_of_mem_erase hq)) (fun n ↦ ?_) (fun n ↦ ?_)
        fun ζ hζ hc ↦ Finite.preimage (s := {n | s n ∈ range (d ζ).s}) hφ.injective.injOn
          (hh ζ hζ hc)
      · rw [Finset.card_erase_of_mem (hφ' n).1]
        exact Nat.sub_le_of_le_add (hc _)
      · rw [wt_erase d (hφ' n).1, add_add_add_comm, dbl, add_zero]
        exact hZ _
    push Not at h1
    by_cases h2 : ∃ ζ ∈ D, (d ζ).cv ∧ {n | ∃ i, (d ζ).s i ∈ G n}.Infinite
    · obtain ⟨ζ, hζ, hcv, hinf⟩ := h2
      have hl : (d ζ).lev ≤ γ := by
        refine hit_lev (h ζ hζ) hcv fun hf ↦ hinf ?_
        refine (hf.biUnion fun i _ ↦ h1 ((d ζ).s i)).subset ?_
        rintro n ⟨i, hi⟩
        exact mem_iUnion₂.mpr ⟨i, (hG n _ hi).2, hi⟩
      have hv : Val d ζ γ := by
        rcases hl.eq_or_lt with h' | h'
        · exact .inl (((h ζ hζ).g_eq hcv).trans h')
        · exact .inr ⟨hcv, ((h ζ hζ).g_eq hcv).trans_lt h'⟩
      obtain ⟨φ, hφ, hφ'⟩ := subseq (hinf.sdiff (hh ζ hζ hcv))
      choose i hi' using fun n ↦ (hφ' n).1
      refine ih (insert ζ J) (a + (d ζ).w) (fun n ↦ (G (φ n)).erase ((d ζ).s (i n))) (s ∘ φ)
        (fun k hk ↦ (Finset.mem_insert.mp hk).elim (fun h ↦ h ▸ ⟨hζ, hv⟩) (hJ k))
        (hi.comp hφ.injective) (fun n ↦ Finset.mem_erase.mpr ⟨fun he ↦ (hφ' n).2 ⟨_, he.symm⟩,
          hs _⟩) (fun n q hq ↦ hG _ q (Finset.mem_of_mem_erase hq)) (fun n ↦ ?_) (fun n ↦ ?_)
        fun ζ hζ hc ↦ Finite.preimage (s := {n | s n ∈ range (d ζ).s}) hφ.injective.injOn
          (hh ζ hζ hc)
      · rw [Finset.card_erase_of_mem (hi' n)]
        exact Nat.sub_le_of_le_add (hc _)
      · rw [wt_erase d (hi' n), add_add_add_comm, ← (h ζ hζ).single hcv]
        exact Submodule.add_mem _ (Zs_mono (Finset.subset_insert _ _) subset_rfl (hZ _))
          (range_Zs (Finset.mem_insert_self _ _) _)
    push Not at h2
    obtain ⟨φ, hφ, hd⟩ := choose_subseq (fun j f n ↦ ∀ i < j, Disjoint (G (f i)) (G n))
      (fun j f g n he hd i hi ↦ he i hi ▸ hd i hi) fun j f ↦ by
        refine (eventually_all_finite (finite_Iio j)).mpr fun i _ ↦ ?_
        have : ∀ᶠ n in atTop, ∀ p ∈ G (f i), p ∉ G n :=
          (Finset.eventually_all _).mpr fun p _ ↦ by
            rw [← Nat.cofinite_eq_atTop]
            simpa [Filter.eventually_cofinite] using h1 p
        exact this.mono fun n hn ↦ Finset.disjoint_left.mpr hn
    refine noBad hγ J.card D hD h J rfl hJ (r + 1) (G ∘ φ) (fun n ↦ ⟨_, hs _⟩) (fun n n' hn ↦ ?_)
      (fun n ↦ hG _) (fun n ↦ hc _)
      (fun ζ hζ hc ↦ (h2 ζ hζ hc).preimage hφ.injective.injOn) fun n n' _ ↦ ?_
    · rcases hn.lt_or_gt with h | h
      · exact hd n' n h
      · exact (hd n n' h).symm
    · have := Submodule.add_mem _ (hZ (φ n)) (hZ (φ n'))
      rwa [add_add_add_comm, dbl, add_zero] at this

/-- Triangular systems of linear equations can be solved linearly in the prescribed values. -/
private theorem solve {M : Type} [AddCommGroup M] [Module Bit M]
    (μ : K → (K → Bit) →ₗ[Bit] Bit) (R : Set K)
    (hl : ∀ θ ∈ R, ∀ e, (∀ θ' < θ, e θ' = 0) → μ θ e = 0) (a : K → M →ₗ[Bit] Bit) :
    ∃ A : M →ₗ[Bit] (K → Bit), (∀ θ ∈ R, ∀ B, A B θ + μ θ (A B) = a θ B) ∧
      ∀ θ ∉ R, ∀ B, A B θ = 0 := by
  classical
  let step (θ : K) (ih : ∀ θ' < θ, M →ₗ[Bit] Bit) : M →ₗ[Bit] Bit :=
    if θ ∈ R then a θ + μ θ ∘ₗ LinearMap.pi fun θ' ↦ if h : θ' < θ then ih θ' h else 0 else 0
  let L : K → M →ₗ[Bit] Bit := WellFounded.fix wellFounded_lt step
  have hL (θ : K) : L θ = step θ fun θ' _ ↦ L θ' := WellFounded.fix_eq _ _ _
  refine ⟨LinearMap.pi L, fun θ hθ B ↦ ?_, fun θ hθ B ↦ ?_⟩
  · set e : K → Bit := LinearMap.pi L B with he
    set e' : K → Bit := (LinearMap.pi fun θ' ↦ if _ : θ' < θ then L θ' else 0) B with he'
    have h1 : e θ = a θ B + μ θ e' := by
      change L θ B = _
      rw [hL]
      simp only [step, hθ, ite_true]
      rfl
    have h2 : μ θ (e + e') = 0 := hl θ hθ _ fun θ' hθ' ↦ by
      have : e' θ' = e θ' := by simp [he, he', hθ']
      rw [Pi.add_apply, this, dbl]
    rw [map_add] at h2
    rw [h1, add_assoc, add_comm (μ θ e'), h2, add_zero]
  · change L θ B = 0
    rw [hL]
    simp only [step, hθ, ite_false]
    rfl

private theorem null_of {i : K} (h : ∀ k < i, OK α d k)
    (hi : Base α d i) {γ : Ordinal.{0}}
    {A : (ℕ → Bit) →ₗ[Bit] (K → Bit)} {a : ℕ → K → Bit}
    (hA : ∀ θ ≤ i, (d θ).lev < γ → Small (ch d θ ∘ₗ A) ∧
      ∀ n, ch d θ (A (Pi.single n 1)) = ch d θ (a n))
    (hA0 : ∀ B θ, i < θ → A B θ = 0) {J : Finset K} (hJ : ∀ k ∈ J, k < i ∧ Val d k γ)
    {u : K → ℕ → ℕ → Bit} (hu : ∀ k ∈ J, ∀ j, ∀ᶠ n in atTop, u k n j = 0)
    (hn : ∀ᶠ n in atTop, a n + ∑ k ∈ J, (d k).A (u k n) ∈ low d (Iic i) γ)
    {μ : (K → Bit) →ₗ[Bit] Bit}
    (hμ : ∀ e ∈ low d (Iic i) γ, (∀ θ, i < θ → e θ = 0) → μ e = 0)
    (hμ' : ∀ k < i, Val d k γ → Small (μ ∘ₗ (d k).A)) : Small (μ ∘ₗ A) := by
  classical
  obtain ⟨N, hN⟩ := eventually_atTop.mp hn
  have hb (k : K) (hk : k ≤ i) : Base α d k :=
    hk.eq_or_lt.elim (fun he ↦ he ▸ hi) fun hk ↦ (h k hk).toBase
  let U (k : K) : (ℕ → Bit) →ₗ[Bit] (ℕ → Bit) := LinearMap.pi fun j ↦ summ fun n ↦ u k n j
  have hU (k : K) (hk : k ∈ J) (j : ℕ) : Small (LinearMap.proj j ∘ₗ U k) := by
    obtain ⟨M, hM⟩ := eventually_atTop.mp (hu k hk j)
    exact summ_small hM
  have hU' (k : K) (hk : k ∈ J) (n : ℕ) : U k (Pi.single n 1) = u k n := by
    funext j
    obtain ⟨M, hM⟩ := eventually_atTop.mp (hu k hk j)
    exact summ_single hM n
  let G : (ℕ → Bit) →ₗ[Bit] (K → Bit) := A + ∑ k ∈ J, (d k).A ∘ₗ U k
  have hG (B : ℕ → Bit) : G B = A B + ∑ k ∈ J, (d k).A (U k B) := by
    simp [G]
  have hlow (e : K → Bit) := low_iff (d := d) (e := e) (IsLowerSet.Iic i) (γ := γ)
    fun k hk _ ↦ (hb k hk).lower
  have hz (B : ℕ → Bit) (hB : B ∈ tail N) : G B ∈ low d (Iic i) γ := by
    refine (hlow _).mpr fun θ hθ hl ↦ ?_
    have hs : Small (ch d θ ∘ₗ G) := by
      have : ch d θ ∘ₗ G = ch d θ ∘ₗ A + ∑ k ∈ J, (ch d θ ∘ₗ (d k).A) ∘ₗ U k := by
        refine LinearMap.ext fun B ↦ ?_
        simp [hG, map_sum]
      rw [this]
      refine (hA θ hθ hl).1.add (Small.finsum fun k hk ↦ Small.comp ?_ (hU k hk))
      exact auto_val (h k (hJ k hk).1) (hb θ hθ) (hJ k hk).2 hl
    refine hs.tail_zero (fun n hn ↦ ?_) B hB
    rw [LinearMap.comp_apply, hG, map_add, (hA θ hθ hl).2, ← map_add,
      Finset.sum_congr rfl fun k hk ↦ by rw [hU' k hk]]
    exact (hlow _).mp (hN n hn) θ hθ hl
  have h0 (B : ℕ → Bit) (hB : B ∈ tail N) : μ (G B) = 0 := hμ _ (hz B hB) fun θ hθ ↦ by
    rw [hG, Pi.add_apply, hA0 B θ hθ, Finset.sum_apply, zero_add]
    exact Finset.sum_eq_zero fun k hk ↦ (h k (hJ k hk).1).sup _ θ ((hJ k hk).1.trans hθ)
  obtain ⟨M, hM⟩ := Small.finsum (J := J) (f := fun k ↦ (μ ∘ₗ (d k).A) ∘ₗ U k) fun k hk ↦
    (hμ' k (hJ k hk).1 (hJ k hk).2).comp (hU k hk)
  refine ⟨max N M, fun B hB ↦ ?_⟩
  have h1 := h0 B (tail_anti (le_max_left _ _) hB)
  have h2 := hM B (tail_anti (le_max_right _ _) hB)
  rw [hG, map_add, map_sum] at h1
  simp only [LinearMap.sum_apply, LinearMap.comp_apply] at h2
  rwa [h2, add_zero] at h1

omit [LinearOrder K] [WellFoundedLT K] in
private theorem cnt {S : Set K} (h : S.Countable) :
    Countable {F : Finset K // ∀ p ∈ F, p ∈ S} := by
  have := (Set.countable_ofPred_finite_subset h).to_subtype
  exact Injective.countable (β := {t : Set K | t.Finite ∧ t ⊆ S})
    (f := fun F ↦ ⟨F.val, F.val.finite_toSet, F.property⟩) fun F F' hF ↦
      Subtype.ext (Finset.coe_injective (congrArg Subtype.val hF))

/-- The infinite sums of a suitable subsequence of a null sequence can be promised. -/
private theorem promise {i : K} (hc : (Iio i).Countable) (hα : (Iio α).Countable)
    (h : ∀ k < i, OK α d k) (hi : Base α d i) (a : ℕ → K → Bit) {R : Set K} (hR : R ⊆ Iic i)
    (hR' : ∀ θ ≤ i, (d i).cv ∨ (d θ).lev < (d i).g → θ ∈ R)
    (ha : ∀ θ ∈ R, ∀ᶠ n in atTop, ch d θ (a n) = 0)
    (hn : ∀ γ < (d i).g, ∃ J : Finset K, (∀ k ∈ J, k < i ∧ Val d k γ) ∧
      ∃ u : K → ℕ → ℕ → Bit, (∀ k ∈ J, ∀ j, ∀ᶠ n in atTop, u k n j = 0) ∧
        ∀ᶠ n in atTop, a n + ∑ k ∈ J, (d k).A (u k n) ∈ low d (Iic i) γ)
    (hu : ∀ γ < α, Val d i γ → ∀ J : Finset K, (∀ k ∈ J, k < i ∧ Val d k γ) →
      ∀ (m : ℕ) (C : Finset (K → Bit)), ∀ᶠ n in atTop, ∀ F : Finset K,
        (∀ p ∈ F, p < i ∧ (d p).lev < γ) → F.card ≤ m → ¬((d i).cv ∧ (d i).s n ∈ F) →
          ∀ c ∈ C, wt d F + a n + c ∉ Zs d J γ (Iio i)) :
    ∃ (φ : ℕ → ℕ) (A : (ℕ → Bit) →ₗ[Bit] (K → Bit)), StrictMono φ ∧
      Pr α d i ((d i).s ∘ φ) A ∧
      (∀ n, ∀ θ ∈ R, ch d θ (A (Pi.single n 1)) = ch d θ (a (φ n))) ∧
      ∀ B, ∀ θ ∉ R, A B θ = 0 := by
  classical
  have := cnt hc
  have := hα.to_subtype
  have hb (k : K) (hk : k ≤ i) : Base α d k :=
    hk.eq_or_lt.elim (fun he ↦ he ▸ hi) fun hk ↦ (h k hk).toBase
  let ι := {q : Iio α × {F : Finset K // ∀ p ∈ F, p ∈ Iio i} //
    Val d i q.1 ∧ ∀ k ∈ q.2.val, Val d k q.1}
  have hJ (q : ι) : ∀ k ∈ q.val.2.val, k < i ∧ Val d k q.val.1 := fun k hk ↦
    ⟨q.val.2.property k hk, q.property.2 k hk⟩
  have hlev (θ : K) (hθ : θ < i) {γ : Ordinal.{0}} (hv : Val d i γ) (hl : (d θ).lev < γ) :
      θ ∈ R := hR' θ hθ.le (hv.elim (fun he ↦ .inr (he ▸ hl)) fun hv ↦ .inl hv.1)
  obtain ⟨φ, hφ, hN⟩ := thin (ι := ι) (x := ch d) (R := R) (a := a) ha
    (Z := fun q : ι ↦ Zs d q.val.2.val q.val.1 (Iio i))
    (fun q : ι ↦ (cl_Zs (IsLowerSet.Iio i) h (hJ q)).mono fun θ hθ ↦
      hlev θ hθ.1 q.property.1 hθ.2)
    (fun F : {F : Finset K // ∀ p ∈ F, p ∈ Iio i} ↦ wt d F.val) (fun F ↦ F.val.card)
    (fun n F ↦ (d i).cv ∧ (d i).s n ∈ F.val) (fun (q : ι) F ↦ ∀ p ∈ F.val, (d p).lev < q.val.1)
    fun (q : ι) m C ↦ (hu q.val.1 q.val.1.property q.property.1 q.val.2.val (hJ q) m C).mono
      fun n hn F hF hm hs ↦ hn F.val (fun p hp ↦ ⟨F.property p hp, hF p hp⟩) hm hs
  choose! M hM using fun θ hθ ↦ eventually_atTop.mp (hφ.tendsto_atTop.eventually (ha θ hθ))
  obtain ⟨A, hA, hA'⟩ := solve (fun θ ↦ (d θ).μ) R (fun θ hθ e he ↦
    (hb θ (hR hθ)).lower e fun θ' ht _ ↦ he θ' ht) fun θ ↦ summ fun n ↦ ch d θ (a (φ n))
  have hA1 (θ : K) (hθ : θ ∈ R) : ch d θ ∘ₗ A = summ fun n ↦ ch d θ (a (φ n)) :=
    LinearMap.ext fun B ↦ hA θ hθ B
  have hs (θ : K) (hθ : θ ∈ R) : Small (ch d θ ∘ₗ A) := hA1 θ hθ ▸ summ_small (hM θ hθ)
  have h1 (θ : K) (hθ : θ ∈ R) (n : ℕ) : ch d θ (A (Pi.single n 1)) = ch d θ (a (φ n)) :=
    (LinearMap.congr_fun (hA1 θ hθ) _).trans (summ_single (hM θ hθ) n)
  have hsup (B : ℕ → Bit) (θ : K) (hθ : i < θ) : A B θ = 0 := hA' θ (fun hm ↦ (hR hm).not_gt hθ) B
  refine ⟨φ, A, hφ, ⟨hsup, fun θ hθ hg ↦ hs θ (hR' θ hθ hg), fun γ hγ μ hμ hμ' ↦ ?_,
    fun γ hγ hv J hJ' m ↦ ?_⟩, fun n θ hθ ↦ h1 θ hθ n, fun B θ hθ ↦ hA' θ hθ B⟩
  · obtain ⟨J, hJ, u, hu, hl⟩ := hn γ hγ
    exact null_of h hi (a := a ∘ φ) (fun θ hθ hl ↦
      ⟨hs θ (hR' θ hθ (.inr (hl.trans hγ))), h1 θ (hR' θ hθ (.inr (hl.trans hγ)))⟩) hsup hJ
      (u := fun k n ↦ u k (φ n)) (fun k hk j ↦ hφ.tendsto_atTop.eventually (hu k hk j))
      (hφ.tendsto_atTop.eventually hl) hμ hμ'
  · obtain ⟨N, hN⟩ := hN ⟨(⟨γ, hγ⟩, ⟨J, fun k hk ↦ (hJ' k hk).1⟩), hv, fun k hk ↦ (hJ' k hk).2⟩ m
    refine ⟨N, fun F hF hm B hB ↦ hN ⟨F, fun p hp ↦ (hF p hp).1⟩ (fun p hp ↦ (hF p hp).2.1) hm
      (fun j hj ↦ (hF _ hj.2).2.2 hj.1 ⟨j, rfl⟩) B (A B) (fun θ hθ L hL ↦ ?_) hB⟩
    exact (LinearMap.congr_fun (hA1 θ hθ) B).trans (summ_eq hL B)

/-- A sequence is null below a level after correction by finitely many promises. -/
private def NS (d : K → Dat K) (D : Set K) (γ : Ordinal.{0}) (e : ℕ → K → Bit) : Prop :=
  ∃ J : Finset K, (∀ k ∈ J, k ∈ D ∧ Val d k γ) ∧ ∃ u : K → ℕ → ℕ → Bit,
    (∀ k ∈ J, ∀ j, ∀ᶠ n in atTop, u k n j = 0) ∧
      ∀ᶠ n in atTop, e n + ∑ k ∈ J, (d k).A (u k n) ∈ low d D γ

omit [LinearOrder K] [WellFoundedLT K] in
private theorem converge {S : Set K} (hS : S.Countable) (e : ℕ → K → Bit) :
    ∃ (φ : ℕ → ℕ) (l : K → Bit), StrictMono φ ∧
      ∀ θ ∈ S, ∀ᶠ n in atTop, ch d θ (e (φ n)) = l θ := by
  classical
  have := hS.to_subtype
  obtain ⟨l, φ, hφ, hl⟩ := SeqCompactSpace.tendsto_subseq fun n (θ : S) ↦ ch d θ (e n)
  refine ⟨φ, fun θ ↦ if h : θ ∈ S then l ⟨θ, h⟩ else 0, hφ, fun θ hθ ↦ ?_⟩
  have := (tendsto_pi_nhds.mp hl) ⟨θ, hθ⟩
  rw [nhds_discrete, tendsto_pure] at this
  exact this.mono fun n hn ↦ by simpa [hθ] using hn

omit [WellFoundedLT K] in
private theorem base_default {i : K} {x : Dat K} (hα : 0 < α) (hl : (d i).lev = 0)
    (hμ : (d i).μ = 0) (hc : ¬(d i).cv) (hw : (d i).w = x.w) (h1 : x.w i = 1)
    (h2 : ∀ θ, i < θ → x.w θ = 0) : Base α d i where
  lev_lt := hl ▸ hα
  lower := fun _ _ ↦ by rw [hμ]; rfl
  w_self := hw ▸ h1
  w_above := hw ▸ h2
  g_eq := fun h ↦ (hc h).elim
  pos := fun h ↦ (hc h).elim
  inj := fun h ↦ (hc h).elim
  s_lt := fun h ↦ (hc h).elim
  s_lev := fun h ↦ (hc h).elim
  cof := fun h ↦ (hc h).elim
  later := fun _ _ _ ↦ ⟨0, fun _ _ ↦ by rw [hμ]; rfl⟩

omit [LinearOrder K] [WellFoundedLT K] in
private theorem NS.congr {d' : K → Dat K} {γ : Ordinal.{0}} {e : ℕ → K → Bit}
    (h : NS d D γ e) (hd : ∀ k ∈ D, d' k = d k) : NS d' D γ e := by
  obtain ⟨J, hJ, u, hu, hl⟩ := h
  refine ⟨J, fun k hk ↦ ⟨(hJ k hk).1, (val_congr (hd k (hJ k hk).1)).mpr (hJ k hk).2⟩, u, hu, ?_⟩
  rw [low_congr fun k hk ↦ by rw [hd k hk]]
  refine hl.mono fun n hn ↦ ?_
  rwa [Finset.sum_congr rfl fun k hk ↦ by rw [hd k (hJ k hk).1]]

omit [WellFoundedLT K] in
/-- Extending the construction by a trivial coordinate. -/
private theorem default_step (d : K → Dat K) (i : K) (hα : 0 < α) :
    ∃ x : Dat K, ¬x.cv ∧ x.lev = 0 ∧ x.w = Pi.single i 1 ∧ OK α (update d i x) i := by
  classical
  let x : Dat K := ⟨0, α, False, 0, Pi.single i 1, fun _ ↦ i, 0⟩
  have hi : update d i x i = x := update_self _ _ _
  have hz (μ : (K → Bit) →ₗ[Bit] Bit) : Small (μ ∘ₗ (0 : (ℕ → Bit) →ₗ[Bit] (K → Bit))) :=
    ⟨0, fun _ _ ↦ by simp⟩
  refine ⟨x, id, rfl, rfl, { base_default (x := x) hα (by rw [hi]) (by rw [hi])
    (by rw [hi]; exact id) (by rw [hi]) (by simp [x]) (fun θ hθ ↦ by simp [x, hθ.ne']) with
    sup := ?_, cont := ?_, null := ?_, thin := ?_, single := ?_ }⟩
  · rw [hi]
    exact fun _ _ _ ↦ rfl
  · rw [hi]
    exact fun _ _ _ ↦ hz _
  · rw [hi]
    exact fun _ _ _ _ _ ↦ hz _
  · intro γ hγ hv
    unfold Val at hv
    rw [hi] at hv
    exact (hv.elim (fun h ↦ hγ.ne' h) fun h ↦ h.1).elim
  · rw [hi]
    exact False.elim

/-- Extending the construction by the infinite sums of an unbounded null sequence. -/
private theorem tail_step (d : K → Dat K) {i : K} (hc : (Iio i).Countable)
    (hα : (Iio α).Countable) (h : ∀ k < i, OK α d k) {γ : Ordinal.{0}} (hγ : γ < α)
    {e : ℕ → K → Bit} (he : ∀ n θ, i ≤ θ → e n θ = 0)
    (ha : ∀ θ < i, (d θ).lev < γ → ∀ᶠ n in atTop, ch d θ (e n) = 0)
    (hn : ∀ γ' < γ, NS d (Iio i) γ' e)
    (hu : ∀ J : Finset K, (∀ k ∈ J, k < i ∧ Val d k γ) → ∀ (m : ℕ) (C : Finset (K → Bit)),
      ∀ᶠ n in atTop, ∀ F : Finset K, (∀ p ∈ F, p < i ∧ (d p).lev < γ) → F.card ≤ m →
        ∀ c ∈ C, wt d F + e n + c ∉ Zs d J γ (Iio i)) :
    ∃ x : Dat K, OK α (update d i x) i ∧ x.g = γ ∧ (∀ B θ, i ≤ θ → x.A B θ = 0) ∧
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, x.A (Pi.single n 1) + e (φ n) ∈ low d (Iio i) γ := by
  classical
  let x : Dat K := ⟨0, γ, False, 0, Pi.single i 1, fun _ ↦ i, 0⟩
  let d₁ := update d i x
  have hi : d₁ i = x := update_self _ _ _
  have hd (k : K) (hk : k < i) : d₁ k = d k := update_of_ne hk.ne _ _
  have h₁ (k : K) (hk : k < i) : OK α d₁ k := (h k hk).congr fun j hj ↦ hd j (hj.trans_lt hk)
  have hb : Base α d₁ i := base_default (x := x) (hγ.bot_lt) (by rw [hi]) (by rw [hi])
    (by rw [hi]; exact id) (by rw [hi]) (by simp [x]) (fun θ hθ ↦ by simp [x, hθ.ne'])
  have hci (e : K → Bit) : ch d₁ i e = e i := by
    rw [ch_apply, hi]
    exact add_zero _
  have hl : low d₁ (Iio i) γ = low d (Iio i) γ := low_congr (fun k hk ↦ by rw [hd k hk]) γ
  refine Exists.elim (promise hc hα h₁ hb e (R := {θ | θ ≤ i ∧ (d₁ θ).lev < γ})
    (fun θ hθ ↦ hθ.1) (fun θ hθ hh ↦ ⟨hθ, by rw [hi] at hh; exact hh.resolve_left id⟩) ?_ ?_ ?_)
    fun φ ⟨A, hφ, hA, hs, h0⟩ ↦ ?_
  · rintro θ ⟨hθ, hl'⟩
    rcases hθ.eq_or_lt with rfl | hθ
    · exact .of_forall fun n ↦ by rw [hci, he n θ le_rfl]
    · rw [ch_congr (by rw [hd θ hθ])]
      exact ha θ hθ (by rwa [hd θ hθ] at hl')
  · rw [hi]
    intro γ' hγ'
    obtain ⟨J, hJ, u, hu, hl⟩ := (hn γ' hγ').congr fun k hk ↦ hd k hk
    refine ⟨J, hJ, u, hu, hl.mono fun n hn θ hθ hl ↦ ?_⟩
    rcases (mem_Iic.mp hθ).eq_or_lt with rfl | hθ
    · rw [Pi.add_apply, he n θ le_rfl, Finset.sum_apply, zero_add]
      exact Finset.sum_eq_zero fun k hk ↦ (h₁ k (hJ k hk).1).sup _ θ (hJ k hk).1
    · exact hn θ hθ hl
  · intro γ' _ hv J hJ m C
    obtain rfl : γ = γ' := by
      unfold Val at hv
      rw [hi] at hv
      exact hv.resolve_right fun h ↦ h.1
    refine (hu J (fun k hk ↦ ⟨(hJ k hk).1, (val_congr (hd k (hJ k hk).1)).mp (hJ k hk).2⟩) m C).mono
      fun n hn F hF hm _ c hc ↦ ?_
    rw [Zs_congr (fun k hk ↦ hd k hk) fun k hk ↦ (hJ k hk).1, wt_congr fun k hk ↦ hd k (hF k hk).1]
    exact hn F (fun p hp ↦ ⟨(hF p hp).1, by have := (hF p hp).2; rwa [hd p (hF p hp).1] at this⟩)
      hm c hc
  · refine ⟨{ x with s := x.s ∘ φ, A := A }, ?_, rfl, fun B θ hθ ↦ ?_, φ, hφ, fun n ↦ ?_⟩
    · have := finish hb hφ hA (d' := update d i { x with s := x.s ∘ φ, A := A })
        (by rw [hi]; exact False.elim)
        (fun k hk ↦ (update_of_ne hk.ne _ _).trans (hd k hk).symm) (by rw [hi, update_self])
      exact this
    · change A B θ = 0
      rcases hθ.eq_or_lt with rfl | hθ
      · by_cases hm : (0 : Ordinal.{0}) < γ
        · have h1 := hA.cont i le_rfl (.inr (by rw [hi]; exact hm))
          have := h1.tail_zero (M := 0) (fun n _ ↦ ?_) B fun j hj ↦ (Nat.not_lt_zero j hj).elim
          · rwa [LinearMap.comp_apply, hci] at this
          · rw [LinearMap.comp_apply, hs n i ⟨le_rfl, by rw [hi]; exact hm⟩, hci]
            exact he _ i le_rfl
        · exact h0 B i fun hh ↦ hm (by rw [mem_ofPred_eq, hi] at hh; exact hh.2)
      · exact hA.sup B θ hθ
    · rw [← hl, low_iff (IsLowerSet.Iio i) fun k hk _ ↦ (h₁ k hk).lower]
      intro θ hθ hl'
      change ch d₁ θ (A _ + _) = 0
      rw [map_add, hs n θ ⟨le_of_lt hθ, hl'⟩, dbl]

omit [WellFoundedLT K] in
/-- Distinct points meeting each prescribed sequence finitely often stay unbounded modulo
promises when boundedly many further points are added. -/
private theorem spread (hD : IsLowerSet D) (h : ∀ i ∈ D, OK α d i) {γ : Ordinal.{0}}
    (hγ : γ < α) {J : Finset K} (hJ : ∀ k ∈ J, k ∈ D ∧ Val d k γ) {s : ℕ → K}
    (hi : Injective s) (hs : ∀ n, s n ∈ D ∧ (d (s n)).lev < γ)
    (hh : ∀ ζ ∈ D, (d ζ).cv → {n | s n ∈ range (d ζ).s}.Finite) (m : ℕ) (b : K → Bit)
    (C : Finset (K → Bit)) :
    ∀ᶠ n in atTop, ∀ F : Finset K, (∀ p ∈ F, p ∈ D ∧ (d p).lev < γ) → F.card ≤ m → s n ∉ F →
      ∀ c ∈ C, wt d F + ((d (s n)).w + b) + c ∉ Zs d J γ D := by
  classical
  have : ∀ᶠ n in atTop, ∀ c ∈ C, ∀ F : Finset K, (∀ p ∈ F, p ∈ D ∧ (d p).lev < γ) →
      F.card ≤ m → s n ∉ F → wt d F + ((d (s n)).w + b) + c ∉ Zs d J γ D := by
    refine (Finset.eventually_all _).mpr fun c _ ↦ ?_
    by_contra hn
    obtain ⟨φ, hφ, hF⟩ := subseq (Nat.frequently_atTop_iff_infinite.mp (not_eventually.mp hn))
    simp only [mem_ofPred_eq] at hF
    push Not at hF
    choose F h1 h2 h3 h4 using hF
    refine unhit hD h hγ (m + 1) J (b + c) (fun n ↦ insert (s (φ n)) (F n)) (s ∘ φ) hJ
      (hi.comp hφ.injective) (fun n ↦ Finset.mem_insert_self _ _) (fun n p hp ↦ ?_)
      (fun n ↦ (Finset.card_insert_le _ _).trans (Nat.succ_le_succ (h2 n))) (fun n ↦ ?_)
      fun ζ hζ hc ↦ Finite.preimage (s := {n | s n ∈ range (d ζ).s}) hφ.injective.injOn
        (hh ζ hζ hc)
    · rcases Finset.mem_insert.mp hp with rfl | hp
      · exact hs _
      · exact h1 n p hp
    · rw [wt, Finset.sum_insert (h3 n)]
      convert h4 n using 1
      rw [wt]
      abel
  exact this.mono fun n hn F h1 h2 h3 c hc ↦ hn c hc F h1 h2 h3

/-- Extending the construction by a limit for a sequence of points. -/
private theorem creation_step (d : K → Dat K) {i : K} (hc : (Iio i).Countable)
    (hα : (Iio α).Countable) (h : ∀ k < i, OK α d k) {γ : Ordinal.{0}} (hγ : γ < α) (h0 : 0 < γ)
    {s : ℕ → K} (hs : Injective s) (hsi : ∀ n, s n < i) (hsl : ∀ n, (d (s n)).lev < γ)
    (hcof : ∀ δ < γ, ∀ᶠ n in atTop, δ ≤ (d (s n)).lev)
    (hh : ∀ ζ < i, (d ζ).cv → {n | s n ∈ range (d ζ).s}.Finite)
    {v : K → Bit} (hv : ∀ θ, i ≤ θ → v θ = 0)
    (ha : ∀ θ < i, (d θ).lev < γ → ∀ᶠ n in atTop, ch d θ ((d (s n)).w + v) = 0)
    (hn : ∀ γ' < γ, NS d (Iio i) γ' fun n ↦ (d (s n)).w + v) :
    ∃ x : Dat K, OK α (update d i x) i ∧ x.cv ∧
      ∃ φ : ℕ → ℕ, StrictMono φ ∧ x.s = s ∘ φ := by
  classical
  have hlo (γ : Ordinal.{0}) (e : K → Bit) := low_iff (d := d) (e := e) (γ := γ)
    (IsLowerSet.Iio i) fun k hk _ ↦ (h k hk).lower
  obtain ⟨φ, l, hφ, hl⟩ := converge (d := d) hc fun n ↦ (d (s n)).w
  obtain ⟨V, hV, hV'⟩ := solve (M := Bit) (fun θ ↦ (d θ).μ) (Iio i)
    (fun θ hθ e he ↦ (h θ hθ).lower e fun θ' ht _ ↦ he θ' ht) fun θ ↦ l θ • LinearMap.id
  let v' := V 1
  have hv1 (θ : K) (hθ : θ < i) : ch d θ v' = l θ := (hV θ hθ 1).trans (by simp)
  have hv2 (θ : K) (hθ : i ≤ θ) : v' θ = 0 := hV' θ (not_lt.mpr hθ) 1
  have hvv : v + v' ∈ low d (Iio i) γ := (hlo γ _).mpr fun θ hθ hl' ↦ by
    obtain ⟨n, h1, h2⟩ := ((hφ.tendsto_atTop.eventually (ha θ hθ hl')).and (hl θ hθ)).exists
    rw [map_add, h2] at h1
    rw [map_add, hv1 θ hθ, add_comm, h1]
  have hsh (φ : ℕ → ℕ) (hφ : StrictMono φ) (ζ : K) (hζ : ζ < i) (hc : (d ζ).cv) :
      {n | (s ∘ φ) n ∈ range (d ζ).s}.Finite :=
    Finite.preimage (s := {n | s n ∈ range (d ζ).s}) hφ.injective.injOn (hh ζ hζ hc)
  have := hc.to_subtype
  obtain ⟨μ, hμ1, hμ2, hμ3, hμ4⟩ := functional (κ := {k : Iio i // Val d k γ}) (x := ch d)
    (R := {θ | θ ∈ Iio i ∧ (d θ).lev < γ}) (cl_low (IsLowerSet.Iio i) h γ)
    (A := fun k ↦ (d k.val.val).A)
    (fun k θ hθ ↦ auto_val (h _ k.val.property) (h θ hθ.1).toBase k.property hθ.2)
    (fun n ↦ (d (s (φ n))).w) v' (fun J C ↦ by
      have := spread (IsLowerSet.Iio i) h hγ (J := J.image fun k ↦ k.val.val) (fun k hk ↦ by
        obtain ⟨k, -, rfl⟩ := Finset.mem_image.mp hk
        exact ⟨k.val.property, k.property⟩) (hs.comp hφ.injective)
        (fun n ↦ ⟨hsi _, hsl _⟩) (hsh φ hφ) 0 0 C
      refine this.mono fun n hn c hc hm ↦ hn ∅ (by simp) (by simp) (by simp) c hc ?_
      rw [Zs, Finset.iSup_finset_image, wt, Finset.sum_empty, zero_add, add_zero]
      exact hm)
  obtain ⟨ψ, hψ, hψ'⟩ := subseq hμ4
  have hφψ := hφ.comp hψ
  let x : Dat K := ⟨γ, γ, True, μ, v' + Pi.single i 1, s ∘ φ ∘ ψ, 0⟩
  let d₁ := update d i x
  have hi : d₁ i = x := update_self _ _ _
  have hd (k : K) (hk : k < i) : d₁ k = d k := update_of_ne hk.ne _ _
  have h₁ (k : K) (hk : k < i) : OK α d₁ k := (h k hk).congr fun j hj ↦ hd j (hj.trans_lt hk)
  have hlc (γ : Ordinal.{0}) : low d₁ (Iio i) γ = low d (Iio i) γ :=
    low_congr (fun k hk ↦ by rw [hd k hk]) γ
  have hb : Base α d₁ i := by
    constructor
    · rwa [hi]
    · rw [hi, hlc]
      exact hμ1
    · rw [hi]
      simp [x, hv2 i le_rfl]
    · rw [hi]
      intro θ hθ
      simp [x, hv2 θ hθ.le, hθ.ne']
    · rw [hi]
      exact fun _ ↦ rfl
    · rw [hi]
      exact fun _ ↦ h0
    · rw [hi]
      exact fun _ ↦ hs.comp hφψ.injective
    · rw [hi]
      exact fun _ n ↦ hsi _
    · rw [hi]
      intro _ n
      change (d₁ (s (φ (ψ n)))).lev < γ
      rw [hd _ (hsi _)]
      exact hsl _
    · rw [hi]
      intro _ δ hδ
      refine (hφψ.tendsto_atTop.eventually (hcof δ hδ)).mono fun n hn ↦ ?_
      change δ ≤ (d₁ (s (φ (ψ n)))).lev
      rwa [hd _ (hsi _)]
    · rw [hi]
      intro k hk hv
      rw [hd k hk]
      exact hμ2 ⟨⟨k, hk⟩, (val_congr (hd k hk)).mp hv⟩
  have hsing (θ : K) (hθ : θ < i) : ch d₁ θ (Pi.single i 1) = 0 := by
    rw [ch_apply, (h₁ θ hθ).lower _ fun θ' ht _ ↦ ?_]
    · simp [hθ.ne]
    · simp [(lt_trans ht hθ).ne]
  let a (n : ℕ) : K → Bit := (d (s (φ (ψ n)))).w + x.w
  refine Exists.elim (promise hc hα h₁ hb a (R := Iic i) subset_rfl (fun θ hθ _ ↦ hθ) ?_ ?_ ?_)
    fun χ ⟨A, hχ, hA, hsi', h0⟩ ↦ ?_
  · intro θ hθ
    rcases (mem_Iic.mp hθ).eq_or_lt with rfl | hθ
    · refine .of_forall fun n ↦ ?_
      have h1 : (d (s (φ (ψ n)))).w θ = 0 := (h _ (hsi _)).w_above θ (hsi _)
      have h2 : μ (d (s (φ (ψ n)))).w = 1 := hψ' n
      have h3 : μ (Pi.single θ 1) = 0 := hμ1 _ fun θ' ht _ ↦ by simp [(mem_Iio.mp ht).ne]
      rw [ch_apply, hi]
      change ((d (s (φ (ψ n)))).w + (v' + Pi.single θ 1) : K → Bit) θ +
        μ ((d (s (φ (ψ n)))).w + (v' + Pi.single θ 1)) = 0
      rw [map_add, map_add, h2, h3, hμ3, Pi.add_apply, Pi.add_apply, h1, hv2 θ le_rfl,
        Pi.single_eq_same]
      decide
    · refine (hψ.tendsto_atTop.eventually (hl θ hθ)).mono fun n hn ↦ ?_
      change ch d₁ θ ((d (s (φ (ψ n)))).w + (v' + Pi.single i 1)) = 0
      rw [map_add, map_add, hsing θ hθ, add_zero, ch_congr (by rw [hd θ hθ]), hv1 θ hθ, hn, dbl]
  · rw [hi]
    intro γ' hγ'
    obtain ⟨J, hJ, u, hu, hl⟩ := (hn γ' hγ').congr fun k hk ↦ hd k hk
    refine ⟨J, hJ, fun k n ↦ u k (φ (ψ n)), fun k hk j ↦
      hφψ.tendsto_atTop.eventually (hu k hk j), (hφψ.tendsto_atTop.eventually hl).mono
      fun n hn θ hθ hl ↦ ?_⟩
    rcases (mem_Iic.mp hθ).eq_or_lt with rfl | hθ
    · rw [hi] at hl
      exact (hl.not_gt hγ').elim
    · have h1 := hn θ hθ hl
      have h2 := hvv θ hθ (by rw [hd θ hθ] at hl; exact hl.trans hγ')
      have h3 (a b c e : Bit) (h : a + b + e = 0) (h' : b + c = 0) : a + (c + 0) + e = 0 := by
        revert a b c e
        decide
      refine h3 _ _ _ _ h1 h2 ▸ ?_
      simp only [a, x, Pi.add_apply, Pi.single_eq_of_ne hθ.ne, comp_apply]
  · intro γ' hγ'α hv J hJ m C
    have hle : γ ≤ γ' := by
      unfold Val at hv
      rw [hi] at hv
      exact hv.elim le_of_eq fun h ↦ h.2.le
    have := spread (IsLowerSet.Iio i) h₁ hγ'α hJ (hs.comp hφψ.injective)
      (fun n ↦ ⟨hsi _, by
        change (d₁ (s (φ (ψ n)))).lev < γ'
        rw [hd _ (hsi _)]
        exact (hsl _).trans_le hle⟩)
      (fun ζ hζ hc ↦ by
        rw [hd ζ hζ] at hc ⊢
        exact hsh _ hφψ ζ hζ hc) m x.w C
    refine this.mono fun n hn F hF hm hh c hc ↦ ?_
    have := hn F hF hm (fun hm ↦ hh (by rw [hi]; exact ⟨trivial, hm⟩)) c hc
    change wt d₁ F + ((d₁ (s (φ (ψ n)))).w + _) + c ∉ _ at this
    rwa [hd _ (hsi _)] at this
  · refine ⟨{ x with s := x.s ∘ χ, A := A }, ?_, trivial, (φ ∘ ψ) ∘ χ, hφψ.comp hχ, rfl⟩
    refine finish hb hχ hA (fun _ n ↦ ?_)
      (fun k hk ↦ (update_of_ne hk.ne _ _).trans (hd k hk).symm) (by rw [hi, update_self])
    have hb' (k : K) (hk : k ≤ i) : Base α d₁ k :=
      hk.eq_or_lt.elim (fun he ↦ he ▸ hb) fun hk ↦ (h₁ k hk).toBase
    have h1 : A (Pi.single n 1) + a (χ n) ∈ low d₁ (Iic i) α :=
      (low_iff (IsLowerSet.Iic i) fun k hk _ ↦ (hb' k hk).lower).mpr fun θ hθ _ ↦ by
        rw [map_add, hsi' n θ hθ, dbl]
    have h2 : A (Pi.single n 1) = a (χ n) := by
      funext θ
      rcases le_or_gt θ i with hθ | hθ
      · have := h1 θ hθ (hb' θ hθ).lev_lt
        rw [Pi.add_apply] at this
        rw [← add_zero (A _ θ), ← dbl (a (χ n) θ), ← add_assoc, this, zero_add]
      · rw [hA.sup _ θ hθ]
        change 0 = (d (s (φ (ψ (χ n))))).w θ + (v' + Pi.single i 1 : K → Bit) θ
        rw [(h _ (hsi _)).w_above θ ((hsi _).trans hθ)]
        simp [hv2 θ hθ.le, hθ.ne']
    rw [h2, hi]
    change _ = (d₁ (s (φ (ψ (χ n))))).w + _
    rw [hd _ (hsi _)]

/-- A task consists of a sequence of vectors, a sequence of points, a vector, the index of a
level and the kind of the task. -/
private abbrev Task (K : Type) := (ℕ → K → Bit) × (ℕ → K) × (K → Bit) × ℕ × ℕ

private def TailPre (α : Ordinal.{0}) (d : K → Dat K) (i : K) (γ : Ordinal.{0})
    (e : ℕ → K → Bit) : Prop :=
  γ < α ∧ (∀ n θ, i ≤ θ → e n θ = 0) ∧
    (∀ θ < i, (d θ).lev < γ → ∀ᶠ n in atTop, ch d θ (e n) = 0) ∧
    (∀ γ' < γ, NS d (Iio i) γ' e) ∧
    ∀ J : Finset K, (∀ k ∈ J, k < i ∧ Val d k γ) → ∀ (m : ℕ) (C : Finset (K → Bit)),
      ∀ᶠ n in atTop, ∀ F : Finset K, (∀ p ∈ F, p < i ∧ (d p).lev < γ) → F.card ≤ m →
        ∀ c ∈ C, wt d F + e n + c ∉ Zs d J γ (Iio i)

private def TailPost (d : K → Dat K) (i : K) (γ : Ordinal.{0}) (e : ℕ → K → Bit) : Prop :=
  (d i).g = γ ∧ (∀ B θ, i ≤ θ → (d i).A B θ = 0) ∧
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, (d i).A (Pi.single n 1) + e (φ n) ∈ low d (Iio i) γ

private def LimPre (α : Ordinal.{0}) (d : K → Dat K) (i : K) (γ : Ordinal.{0}) (s : ℕ → K)
    (v : K → Bit) : Prop :=
  γ < α ∧ 0 < γ ∧ Injective s ∧ (∀ n, s n < i) ∧ (∀ n, (d (s n)).lev < γ) ∧
    (∀ δ < γ, ∀ᶠ n in atTop, δ ≤ (d (s n)).lev) ∧
    (∀ ζ < i, (d ζ).cv → {n | s n ∈ range (d ζ).s}.Finite) ∧ (∀ θ, i ≤ θ → v θ = 0) ∧
    (∀ θ < i, (d θ).lev < γ → ∀ᶠ n in atTop, ch d θ ((d (s n)).w + v) = 0) ∧
    ∀ γ' < γ, NS d (Iio i) γ' fun n ↦ (d (s n)).w + v

private def LimPost (d : K → Dat K) (i : K) (s : ℕ → K) : Prop :=
  (d i).cv ∧ ∃ φ : ℕ → ℕ, StrictMono φ ∧ (d i).s = s ∘ φ

/-- The requirements at a coordinate together with the task assigned to it. -/
private def Stage (α : Ordinal.{0}) (en : ℕ → Ordinal.{0}) (τ : K → Task K) (i : K)
    (d : K → Dat K) : Prop :=
  OK α d i ∧
    ((τ i).2.2.2.2 = 0 → TailPre α d i (en (τ i).2.2.2.1) (τ i).1 →
      TailPost d i (en (τ i).2.2.2.1) (τ i).1) ∧
    ((τ i).2.2.2.2 = 1 → LimPre α d i (en (τ i).2.2.2.1) (τ i).2.1 (τ i).2.2.1 →
      LimPost d i (τ i).2.1) ∧
    ((τ i).2.2.2.2 = 2 → (d i).lev = 0 ∧ (d i).w = Pi.single i 1)

omit [WellFoundedLT K] in
private theorem TailPre.congr {d' : K → Dat K} {i : K} {γ : Ordinal.{0}} {e : ℕ → K → Bit}
    (h : TailPre α d i γ e) (hd : ∀ k < i, d' k = d k) : TailPre α d' i γ e := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  refine ⟨h1, h2, fun θ hθ ↦ ?_, fun γ' hγ' ↦ (h4 γ' hγ').congr hd, fun J hJ m C ↦ ?_⟩
  · rw [ch_congr (by rw [hd θ hθ]), hd θ hθ]
    exact h3 θ hθ
  · refine (h5 J (fun k hk ↦ ⟨(hJ k hk).1, (val_congr (hd k (hJ k hk).1)).mp (hJ k hk).2⟩) m
      C).mono fun n hn F hF hm c hc ↦ ?_
    rw [Zs_congr (fun k hk ↦ hd k hk) fun k hk ↦ (hJ k hk).1,
      wt_congr fun k hk ↦ hd k (hF k hk).1]
    exact hn F (fun p hp ↦ ⟨(hF p hp).1, by have := (hF p hp).2; rwa [hd p (hF p hp).1] at this⟩)
      hm c hc

omit [WellFoundedLT K] in
private theorem TailPost.congr {d' : K → Dat K} {i : K} {γ : Ordinal.{0}} {e : ℕ → K → Bit}
    (h : TailPost d i γ e) (hd : ∀ k ≤ i, d' k = d k) : TailPost d' i γ e := by
  rwa [TailPost, hd i le_rfl, low_congr fun k hk ↦ by rw [hd k (le_of_lt hk)]]

omit [WellFoundedLT K] in
private theorem LimPre.congr {d' : K → Dat K} {i : K} {γ : Ordinal.{0}} {s : ℕ → K} {v : K → Bit}
    (h : LimPre α d i γ s v) (hd : ∀ k < i, d' k = d k) : LimPre α d' i γ s v := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ := h
  have hs (n : ℕ) : d' (s n) = d (s n) := hd _ (h4 n)
  refine ⟨h1, h2, h3, h4, fun n ↦ by rw [hs]; exact h5 n, ?_, fun ζ hζ ↦ ?_, h8, fun θ hθ ↦ ?_,
    fun γ' hγ' ↦ ?_⟩
  · simpa only [hs] using h6
  · rw [hd ζ hζ]
    exact h7 ζ hζ
  · rw [ch_congr (by rw [hd θ hθ]), hd θ hθ]
    simpa only [hs] using h9 θ hθ
  · simpa only [hs] using (h10 γ' hγ').congr hd

omit [WellFoundedLT K] in
private theorem Stage.congr {en : ℕ → Ordinal.{0}} {τ : K → Task K} {i : K} {d' : K → Dat K}
    (h : Stage α en τ i d) (hd : ∀ k ≤ i, d' k = d k) : Stage α en τ i d' := by
  have hd' (k : K) (hk : k < i) := (hd k hk.le).symm
  refine ⟨h.1.congr hd, fun ht hp ↦ (h.2.1 ht (hp.congr hd')).congr hd, fun ht hp ↦ ?_, ?_⟩
  · have := h.2.2.1 ht (hp.congr hd')
    rwa [LimPost, hd i le_rfl]
  · rw [hd i le_rfl]
    exact h.2.2.2

private theorem stage_step (hK : ∀ i : K, (Iio i).Countable) (hα : (Iio α).Countable)
    (h0 : 0 < α) (en : ℕ → Ordinal.{0}) (τ : K → Task K) (i : K) (d : K → Dat K)
    (h : ∀ k < i, Stage α en τ k d) : ∃ x, Stage α en τ i (update d i x) := by
  have h' (k : K) (hk : k < i) := (h k hk).1
  have hd (x : Dat K) (k : K) (hk : k < i) : d k = update d i x k := (update_of_ne hk.ne _ _).symm
  obtain ⟨x, -, hx1, hx2, hx3⟩ := default_step (α := α) d i h0
  by_cases ht : (τ i).2.2.2.2 = 0 ∧ TailPre α d i (en (τ i).2.2.2.1) (τ i).1
  · obtain ⟨h1, h2, h3, h4, h5⟩ := ht.2
    obtain ⟨y, hy, hy1, hy2, φ, hφ, hy3⟩ := tail_step d (hK i) hα h' h1 h2 h3 h4 h5
    refine ⟨y, hy, fun _ _ ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
    · rw [TailPost, update_self, low_congr fun k hk ↦ by rw [← hd y k hk]]
      exact ⟨hy1, hy2, φ, hφ, hy3⟩
    · rw [ht.1] at h
      exact (zero_ne_one h).elim
    · rw [ht.1] at h
      exact (two_ne_zero h.symm).elim
  by_cases hl : (τ i).2.2.2.2 = 1 ∧ LimPre α d i (en (τ i).2.2.2.1) (τ i).2.1 (τ i).2.2.1
  · obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ := hl.2
    obtain ⟨y, hy, hy1, hy2⟩ := creation_step d (hK i) hα h' h1 h2 h3 h4 h5 h6 h7 h8 h9 h10
    refine ⟨y, hy, fun h ↦ ?_, fun _ _ ↦ ?_, fun h ↦ ?_⟩
    · rw [hl.1] at h
      exact (one_ne_zero h).elim
    · rw [LimPost, update_self]
      exact ⟨hy1, hy2⟩
    · rw [hl.1] at h
      exact (by decide : (1 : ℕ) ≠ 2) h |>.elim
  refine ⟨x, hx3, fun h hp ↦ (ht ⟨h, hp.congr (hd x)⟩).elim,
    fun h hp ↦ (hl ⟨h, hp.congr (hd x)⟩).elim, fun _ ↦ ?_⟩
  rw [update_self]
  exact ⟨hx1, hx2⟩

/-- Recursion with requirements that only involve the values up to the current index. -/
private theorem greedy {β : Type*} [Nonempty β] (Q : K → (K → β) → Prop)
    (loc : ∀ i d d', (∀ k ≤ i, d' k = d k) → Q i d → Q i d')
    (step : ∀ i d, (∀ k < i, Q k d) → ∃ x, Q i (update d i x)) : ∃ d, ∀ i, Q i d := by
  classical
  let ex (i : K) (ih : ∀ k < i, β) (k : K) : β :=
    if h : k < i then ih k h else Classical.arbitrary β
  let F (i : K) (ih : ∀ k < i, β) : β :=
    if h : ∃ x, Q i (update (ex i ih) i x) then h.choose else Classical.arbitrary β
  let d : K → β := WellFounded.fix wellFounded_lt F
  have hd (i : K) : d i = F i fun k _ ↦ d k := WellFounded.fix_eq _ _ _
  refine ⟨d, fun i ↦ ?_⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have he (k : K) (hk : k < i) : ex i (fun k _ ↦ d k) k = d k := dite_eq_left hk
    have hx : ∃ x, Q i (update (ex i fun k _ ↦ d k) i x) :=
      step i _ fun k hk ↦ loc k d _ (fun j hj ↦ he j (hj.trans_lt hk)) (ih k hk)
    have h1 : d i = hx.choose := (hd i).trans (dite_eq_left hx)
    refine loc i _ d (fun k hk ↦ ?_) hx.choose_spec
    rcases hk.eq_or_lt with rfl | hk
    · rw [update_self, h1]
    · rw [update_of_ne hk.ne, he k hk]

/-- Diagonal subsequences for countably many hereditary conditions. -/
private theorem diag {ι : Type*} [Countable ι] (P : ι → (ℕ → ℕ) → Prop)
    (h1 : ∀ i (φ : ℕ → ℕ), StrictMono φ → ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ P i (φ ∘ ψ))
    (h2 : ∀ i φ ψ ρ, Tendsto ρ atTop atTop → (∀ᶠ n in atTop, ψ n = φ (ρ n)) → P i φ → P i ψ) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ i, P i φ := by
  rcases isEmpty_or_nonempty ι with h | h
  · exact ⟨id, strictMono_id, fun i ↦ h.elim i⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat ι
  obtain ⟨σ, -, hσ⟩ := choose_states (fun _ (φ : ℕ → ℕ) ↦ StrictMono φ)
    (fun j φ φ' ↦ (∃ ψ, StrictMono ψ ∧ φ' = φ ∘ ψ) ∧ P (f j) φ') id strictMono_id
    fun j φ hφ ↦ by
      obtain ⟨ψ, hψ, hP⟩ := h1 (f j) φ hφ
      exact ⟨φ ∘ ψ, hφ.comp hψ, ⟨ψ, hψ, rfl⟩, hP⟩
  have hc (i j : ℕ) : ∃ ρ, StrictMono ρ ∧ σ (i + j) = σ i ∘ ρ := by
    induction j with
    | zero => exact ⟨id, strictMono_id, rfl⟩
    | succ j ih =>
      obtain ⟨ρ, hρ, he⟩ := ih
      obtain ⟨ψ, hψ, he'⟩ := (hσ (i + j)).2.1
      exact ⟨ρ ∘ ψ, hρ.comp hψ, by rw [← add_assoc, he', he]; rfl⟩
  refine ⟨fun n ↦ σ n n, strictMono_nat_of_lt_succ fun n ↦ ?_, fun i ↦ ?_⟩
  · obtain ⟨ψ, hψ, he⟩ := (hσ n).2.1
    rw [he]
    exact (hσ n).1 (n.lt_succ_self.trans_le (hψ.id_le _))
  · obtain ⟨j, rfl⟩ := hf i
    choose ρ hρ he using hc (j + 1)
    refine h2 _ _ _ (fun n : ℕ ↦ ρ (n - (j + 1)) n)
      (tendsto_atTop_mono (fun n ↦ (hρ (n - (j + 1))).id_le n) tendsto_id) ?_ (hσ j).2.2
    filter_upwards [eventually_ge_atTop (j + 1)] with n hn
    rw [← comp_apply (f := σ (j + 1)), ← he, Nat.add_sub_cancel' hn]

/-- Vectors vanishing beyond some coordinate. -/
private def Bd (e : K → Bit) : Prop := ∃ c, ∀ θ, c ≤ θ → e θ = 0

omit [WellFoundedLT K] in
private theorem Bd.add {v w : K → Bit} (hv : Bd v) (hw : Bd w) : Bd (v + w) := by
  obtain ⟨a, ha⟩ := hv
  obtain ⟨b, hb⟩ := hw
  exact ⟨max a b, fun θ hθ ↦ by
    rw [Pi.add_apply, ha θ ((le_max_left _ _).trans hθ), hb θ ((le_max_right _ _).trans hθ),
      add_zero]⟩

/-- A completed construction. -/
private structure Good (α : Ordinal.{0}) (d : K → Dat K) : Prop where
  ok : ∀ i, OK α d i
  bd : ∀ S : Set K, S.Countable → ∃ c, ∀ k ∈ S, k < c
  init : ∀ i : K, (Iio i).Countable
  lev : (Iio α).Countable
  tail : ∀ γ < α, ∀ e : ℕ → K → Bit, (∀ n, Bd (e n)) → ∀ c, ∃ i > c,
    TailPre α d i γ e → TailPost d i γ e
  lim : ∀ γ < α, ∀ s v, Bd v → ∀ c, ∃ i > c, LimPre α d i γ s v → LimPost d i s
  free : ∀ c, ∃ i > c, (d i).lev = 0 ∧ (d i).w = Pi.single i 1

namespace Good

section

variable (G : Good α d) {γ : Ordinal.{0}} {e : ℕ → K → Bit}

include G

omit [WellFoundedLT K] in
private theorem bd_nat (f : ℕ → K) : ∃ c, ∀ n, f n < c :=
  (G.bd _ (countable_range f)).imp fun _ hc n ↦ hc _ (mem_range_self n)

omit [WellFoundedLT K] in
private theorem bd_sum {κ : Type} {J : Finset κ} {f : κ → K → Bit} (h : ∀ k ∈ J, Bd (f k)) :
    Bd (∑ k ∈ J, f k) := by
  obtain ⟨c, -⟩ := G.bd ∅ countable_empty
  exact Finset.sum_induction f Bd (fun _ _ ↦ Bd.add) ⟨c, fun _ _ ↦ rfl⟩ h

omit [WellFoundedLT K] in
private theorem bd_w (i : K) : Bd (d i).w := by
  obtain ⟨c, hc⟩ := G.bd {i} (countable_singleton i)
  exact ⟨c, fun θ hθ ↦ (G.ok i).w_above θ ((hc i rfl).trans_le hθ)⟩

omit [WellFoundedLT K] in
private theorem bd_A (i : K) (B : ℕ → Bit) : Bd ((d i).A B) := by
  obtain ⟨c, hc⟩ := G.bd {i} (countable_singleton i)
  exact ⟨c, fun θ hθ ↦ (G.ok i).sup B θ ((hc i rfl).trans_le hθ)⟩

private theorem mem {v : K → Bit} :
    v ∈ low d univ γ ↔ ∀ θ, (d θ).lev < γ → ch d θ v = 0 := by
  rw [low_iff isLowerSet_univ fun i _ _ ↦ (G.ok i).lower]
  simp

private theorem ns_conv (h : NS d univ γ e) (θ : K) (hθ : (d θ).lev < γ) :
    ∀ᶠ n in atTop, ch d θ (e n) = 0 := by
  obtain ⟨J, hJ, u, hu, hl⟩ := h
  have h1 : ∀ᶠ n in atTop, ∀ k ∈ J, ch d θ ((d k).A (u k n)) = 0 :=
    (Finset.eventually_all _).mpr fun k hk ↦
      (auto_val (G.ok k) (G.ok θ).toBase (hJ k hk).2 hθ).null (hu k hk)
  filter_upwards [hl, h1] with n h2 h3
  have := G.mem.mp h2 θ hθ
  rwa [map_add, map_sum, Finset.sum_eq_zero h3, add_zero] at this

omit [LinearOrder K] [WellFoundedLT K] G in
private theorem ns_shift {e' : ℕ → K → Bit} (h : NS d univ γ e)
    (he : ∀ᶠ n in atTop, e n + e' n ∈ low d univ γ) : NS d univ γ e' := by
  obtain ⟨J, hJ, u, hu, hl⟩ := h
  refine ⟨J, hJ, u, hu, (hl.and he).mono fun n hn ↦ ?_⟩
  convert Submodule.add_mem _ hn.1 hn.2 using 1
  rw [show ∀ a b c : K → Bit, a + b + (a + c) = (a + a) + (c + b) by intros; abel, dbl, zero_add]

omit [LinearOrder K] [WellFoundedLT K] G in
private theorem ns_comp (h : NS d D γ e) {ρ : ℕ → ℕ} (hρ : Tendsto ρ atTop atTop) :
    NS d D γ (e ∘ ρ) := by
  obtain ⟨J, hJ, u, hu, hl⟩ := h
  exact ⟨J, hJ, fun k n ↦ u k (ρ n), fun k hk j ↦ hρ.eventually (hu k hk j), hρ.eventually hl⟩

omit [WellFoundedLT K] in
private theorem ns_bound (hγ : γ ≤ α) (h : ∀ γ' < γ, NS d univ γ' e) :
    ∃ c, ∀ i ≥ c, ∀ γ' < γ, NS d (Iio i) γ' e := by
  choose! J hJ u hu hl using h
  have hc : (Iio γ).Countable := G.lev.mono fun _ h ↦ lt_of_lt_of_le h hγ
  obtain ⟨c, hc⟩ := G.bd (⋃ γ' ∈ Iio γ, (J γ' : Set K)) (hc.biUnion fun _ _ ↦
    (J _).countable_toSet)
  refine ⟨c, fun i hi γ' hγ' ↦ ⟨J γ', fun k hk ↦ ⟨?_, (hJ γ' hγ' k hk).2⟩, u γ', hu γ' hγ',
    (hl γ' hγ').mono fun n hn ↦ low_mono (subset_univ _) le_rfl hn⟩⟩
  exact (hc k (mem_iUnion₂.mpr ⟨γ', hγ', hk⟩)).trans_le hi

/-- Correcting a sequence so that it converges at one more level. -/
private theorem correct (he : ∀ n, Bd (e n)) (h : NS d univ γ e) :
    ∃ (φ : ℕ → ℕ) (v : K → Bit), StrictMono φ ∧ Bd v ∧ v ∈ low d univ γ ∧
      ∀ θ, (d θ).lev ≤ γ → ∀ᶠ n in atTop, ch d θ (e (φ n) + v) = 0 := by
  classical
  have h' := h
  obtain ⟨J, hJ, u, hu, hl⟩ := h
  choose b hb using he
  obtain ⟨c, hc⟩ := G.bd (range b ∪ J) ((countable_range b).union J.countable_toSet)
  have hbc (n : ℕ) : b n < c := hc _ (.inl (mem_range_self n))
  obtain ⟨φ, l, hφ, hφl⟩ := converge (d := d) (G.init c) e
  let v (θ : K) : Bit := if (d θ).lev = γ ∧ θ < c then l θ else 0
  have hv : v ∈ low d univ γ := fun θ _ hθ ↦ ite_eq_right fun h ↦ hθ.ne h.1
  have hv' (θ : K) (hθ : (d θ).lev = γ) : ch d θ v = v θ := by
    rw [ch_apply, (G.ok θ).lower v (hθ ▸ low_mono (subset_univ _) le_rfl hv), add_zero]
  refine ⟨φ, v, hφ, ⟨c, fun θ hθ ↦ ite_eq_right fun h ↦ h.2.not_ge hθ⟩, hv, fun θ hθ ↦ ?_⟩
  rcases hθ.lt_or_eq with hθ | hθ
  · refine (hφ.tendsto_atTop.eventually (G.ns_conv h' θ hθ)).mono fun n hn ↦ ?_
    rw [map_add, hn, G.mem.mp hv θ hθ, add_zero]
  rcases lt_or_ge θ c with hlt | hge
  · refine (hφl θ hlt).mono fun n hn ↦ ?_
    rw [map_add, hn, hv' θ hθ]
    simp [v, hθ, hlt, dbl]
  have hk (k : K) (hk : k ∈ J) : k < θ := (hc k (.inr hk)).trans_le hge
  have h1 : ∀ᶠ n in atTop, ∀ k ∈ J, ch d θ ((d k).A (u k n)) = 0 := by
    refine (Finset.eventually_all _).mpr fun k hkJ ↦ Small.null (auto (G.ok k) (G.ok θ).toBase ?_)
      (hu k hkJ)
    exact (hJ k hkJ).2.elim (fun h ↦ .inr (.inr ⟨hk k hkJ, h.trans hθ.symm⟩)) fun h ↦ .inl h.1
  filter_upwards [hφ.tendsto_atTop.eventually hl, hφ.tendsto_atTop.eventually h1] with n h2 h3
  have h4 : ch d θ (e (φ n) + ∑ k ∈ J, (d k).A (u k (φ n))) = 0 := by
    rw [ch_apply, (G.ok θ).lower _ (hθ ▸ low_mono (subset_univ _) le_rfl h2), Pi.add_apply,
      hb _ θ ((hbc _).le.trans hge), Finset.sum_apply, Finset.sum_eq_zero fun k hkJ ↦
        (G.ok k).sup _ θ (hk k hkJ)]
    simp
  rw [map_add, map_sum, Finset.sum_eq_zero h3, add_zero] at h4
  rw [map_add, h4, hv' θ hθ, zero_add]
  exact ite_eq_right fun h ↦ h.2.not_ge hge

end

end Good

/-- Every sequence of bounded vectors converges, after passing to a subsequence and translating,
at the levels in a given set, and it is null there after correction by promises. -/
private def Cauchy (d : K → Dat K) (S : Set Ordinal.{0}) : Prop :=
  ∀ e : ℕ → K → Bit, (∀ n, Bd (e n)) → ∃ (φ : ℕ → ℕ) (v : K → Bit), StrictMono φ ∧ Bd v ∧
    (∀ γ ∈ S, NS d univ γ fun n ↦ e (φ n) + v) ∧
      ∀ θ, (d θ).lev ∈ S → ∀ᶠ n in atTop, ch d θ (e (φ n) + v) = 0

namespace Good

variable (G : Good α d) {γ : Ordinal.{0}}

include G

private theorem gather (hγ : γ ≤ α) (h : ∀ γ' < γ, Cauchy d (Iic γ')) : Cauchy d (Iio γ) := by
  classical
  intro e he
  have := (G.lev.mono fun _ h ↦ lt_of_lt_of_le h hγ : (Iio γ).Countable).to_subtype
  let P (γ' : Iio γ) (φ : ℕ → ℕ) : Prop := ∃ v, Bd v ∧
      (∀ δ ≤ γ'.val, NS d univ δ fun n ↦ e (φ n) + v) ∧
        ∀ θ, (d θ).lev ≤ γ'.val → ∀ᶠ n in atTop, ch d θ (e (φ n) + v) = 0
  have hher : ∀ γ' φ ψ ρ, Tendsto ρ atTop atTop → (∀ᶠ n in atTop, ψ n = φ (ρ n)) →
      P γ' φ → P γ' ψ := by
    refine fun γ' φ ψ ρ hρ hψ ⟨v, hv, h1, h2⟩ ↦ ⟨v, hv, fun δ hδ ↦ ?_, fun θ hθ ↦ ?_⟩
    · obtain ⟨J, hJ, u, hu, hl⟩ := ns_comp (h1 δ hδ) hρ
      exact ⟨J, hJ, u, hu, (hl.and hψ).mono fun n hn ↦ by simpa [hn.2] using hn.1⟩
    · exact ((hρ.eventually (h2 θ hθ)).and hψ).mono fun n hn ↦ by rw [hn.2]; exact hn.1
  obtain ⟨φ, hφ, hP⟩ := diag P
    (fun γ' φ hφ ↦ by
      obtain ⟨ψ, v, hψ, hv, h1, h2⟩ := h γ'.val γ'.property (e ∘ φ) fun n ↦ he _
      exact ⟨ψ, hψ, v, hv, h1, h2⟩)
    hher
  choose v hv h1 h2 using hP
  have hvv (θ θ' : K) (hl : (d θ).lev < γ) (γ' : Ordinal.{0}) (hγ' : γ' < γ)
      (hle : (d θ).lev ≤ γ') (hθ' : (d θ').lev ≤ (d θ).lev) :
      ch d θ' (v ⟨_, hl⟩ + v ⟨γ', hγ'⟩) = 0 := by
    obtain ⟨n, h3, h4⟩ := ((h2 ⟨_, hl⟩ θ' hθ').and (h2 ⟨γ', hγ'⟩ θ' (hθ'.trans hle))).exists
    rw [map_add] at h3 h4 ⊢
    have (a b c : Bit) (h : a + b = 0) (h' : a + c = 0) : b + c = 0 := by
      revert a b c
      decide
    exact this _ _ _ h3 h4
  let V (θ : K) : Bit := if hl : (d θ).lev < γ then v ⟨_, hl⟩ θ else 0
  have hV (γ' : Ordinal.{0}) (hγ' : γ' < γ) :
      v ⟨γ', hγ'⟩ + V ∈ low d univ (Order.succ γ') := by
    intro θ _ hθ
    have hle := Order.lt_succ_iff.mp hθ
    have hl := hle.trans_lt hγ'
    have h3 : v ⟨_, hl⟩ + v ⟨γ', hγ'⟩ ∈ low d univ (Order.succ (d θ).lev) :=
      G.mem.mpr fun θ' hθ' ↦ hvv θ θ' hl γ' hγ' hle (Order.lt_succ_iff.mp hθ')
    have := h3 θ trivial (Order.lt_succ _)
    rw [Pi.add_apply] at this ⊢
    rw [show V θ = v ⟨_, hl⟩ θ from dite_eq_left hl, add_comm]
    exact this
  refine ⟨φ, V, hφ, ?_, fun γ' hγ' ↦ ?_, fun θ hθ ↦ ?_⟩
  · choose b hb using hv
    obtain ⟨c, hc⟩ := G.bd (range b) (countable_range b)
    refine ⟨c, fun θ hθ ↦ ?_⟩
    by_cases hl : (d θ).lev < γ
    · exact (dite_eq_left hl).trans (hb _ θ ((hc _ (mem_range_self _)).le.trans hθ))
    · exact dite_eq_right hl
  · refine ns_shift (h1 ⟨γ', hγ'⟩ γ' le_rfl) (.of_forall fun n ↦ ?_)
    rw [add_add_add_comm, dbl, zero_add]
    exact low_mono subset_rfl (Order.le_succ _) (hV γ' hγ')
  · refine (h2 ⟨_, hθ⟩ θ le_rfl).mono fun n hn ↦ ?_
    have := G.mem.mp (hV _ hθ) θ (Order.lt_succ _)
    rw [← add_zero (e (φ n) + V), ← dbl (v ⟨_, hθ⟩),
      show ∀ a b c : K → Bit, a + b + (c + c) = a + c + (c + b) by intros; abel, map_add, hn,
      this, add_zero]

/-- Every sequence of distinct points of bounded level meets a prescribed sequence. -/
private theorem hits (hγ : γ < α) (h : ∀ γ' < γ, Cauchy d (Iic γ')) {s : ℕ → K}
    (hs : Injective s) (hl : ∀ n, (d (s n)).lev < γ) :
    ∃ ζ, (d ζ).cv ∧ {n | s n ∈ range (d ζ).s}.Infinite := by
  classical
  by_contra hno
  push Not at hno
  let T := {δ | {n | (d (s n)).lev < δ}.Infinite}
  have hT : γ ∈ T := by
    change Set.Infinite _
    rw [eq_univ_of_forall (s := {n | (d (s n)).lev < γ}) hl]
    exact infinite_univ
  let γ₀ := sInf T
  have h0 : γ₀ ∈ T := csInf_mem ⟨γ, hT⟩
  have hle : γ₀ ≤ γ := csInf_le' hT
  obtain ⟨φ, hφ, hφ'⟩ := subseq h0
  obtain ⟨ψ, v, hψ, hv, h1, h2⟩ := G.gather (hle.trans hγ.le)
    (fun γ' hγ' ↦ h γ' (hγ'.trans_le hle)) (fun n ↦ (d (s (φ n))).w) fun n ↦ G.bd_w _
  have hχ := hφ.comp hψ
  obtain ⟨a, ha⟩ := G.bd_nat s
  obtain ⟨b, hb⟩ := G.ns_bound (hle.trans hγ.le) h1
  have hv' := hv
  obtain ⟨c, hc⟩ := hv
  obtain ⟨i, hi, hpost⟩ := G.lim γ₀ (hle.trans_lt hγ) (s ∘ φ ∘ ψ) v hv' (max a (max b c))
  have hpre : LimPre α d i γ₀ (s ∘ φ ∘ ψ) v := by
    refine ⟨hle.trans_lt hγ, bot_le.trans_lt (hφ' 0), hs.comp hχ.injective,
      fun n ↦ (ha _).trans ((le_max_left _ _).trans_lt hi), fun n ↦ hφ' _, fun δ hδ ↦ ?_,
      fun ζ _ hζ ↦ Finite.preimage (s := {n | s n ∈ range (d ζ).s}) hχ.injective.injOn (hno ζ hζ),
      fun θ hθ ↦ hc θ (((le_max_right _ _).trans (le_max_right _ _)).trans (hi.le.trans hθ)),
      fun θ _ hθ ↦ h2 θ hθ,
      hb i (((le_max_left _ _).trans (le_max_right _ _)).trans hi.le)⟩
    have : {n | (d (s n)).lev < δ}.Finite := not_infinite.mp fun h ↦
      (csInf_le' (s := T) h).not_gt hδ
    have h3 := this.preimage (f := φ ∘ ψ) hχ.injective.injOn
    rw [← Nat.cofinite_eq_atTop]
    simpa [Filter.eventually_cofinite] using h3
  obtain ⟨hcv, χ, hχ', he⟩ := hpost hpre
  refine (infinite_range_of_injective (hχ.comp hχ').injective).mono ?_ (hno i hcv)
  rintro _ ⟨n, rfl⟩
  exact ⟨n, by rw [he]; rfl⟩

omit [WellFoundedLT K] G in
private theorem val_of_infinite {ζ : K} (hζ : OK α d ζ) (hc : (d ζ).cv)
    (h : (d ζ).lev ≤ γ) : Val d ζ γ :=
  h.eq_or_lt.elim (fun h ↦ .inl ((hζ.g_eq hc).trans h)) fun h ↦ .inr ⟨hc, (hζ.g_eq hc).trans_lt h⟩

/-- Points can be removed one by one from a bounded expression of a sequence. -/
private theorem reduce (hγ : γ < α) (h : ∀ γ' < γ, Cauchy d (Iic γ')) (m : ℕ) :
    ∀ (e : ℕ → K → Bit) (J : Finset K) (c : K → Bit) (F : ℕ → Finset K), Bd c →
      (∀ k ∈ J, Val d k γ) → (∀ n, ∀ p ∈ F n, (d p).lev < γ) → (∀ n, (F n).card ≤ m) →
      (∀ n, wt d (F n) + e n + c ∈ Zs d J γ univ) →
      ∃ (φ : ℕ → ℕ) (J' : Finset K) (c' : K → Bit), StrictMono φ ∧ Bd c' ∧
        (∀ k ∈ J', Val d k γ) ∧ ∀ n, e (φ n) + c' ∈ Zs d J' γ univ := by
  classical
  induction m with
  | zero =>
    intro e J c F hc hJ _ hm hZ
    refine ⟨id, J, c, strictMono_id, hc, hJ, fun n ↦ ?_⟩
    have := hZ n
    rwa [Finset.card_eq_zero.mp (Nat.le_zero.mp (hm n)), wt, Finset.sum_empty, zero_add] at this
  | succ m ih =>
    intro e J c F hc hJ hF hm hZ
    by_cases h1 : {n | (F n).card ≤ m}.Infinite
    · obtain ⟨φ, hφ, hφ'⟩ := subseq h1
      obtain ⟨ψ, J', c', hψ, h2⟩ := ih (e ∘ φ) J c (F ∘ φ) hc hJ (fun n ↦ hF _) hφ' fun n ↦ hZ _
      exact ⟨φ ∘ ψ, J', c', hφ.comp hψ, h2⟩
    by_cases h2 : ∃ p, {n | p ∈ F n}.Infinite
    · obtain ⟨p, hp⟩ := h2
      obtain ⟨φ, hφ, hφ'⟩ := subseq hp
      obtain ⟨ψ, J', c', hψ, h2⟩ := ih (e ∘ φ) J (c + (d p).w) (fun n ↦ (F (φ n)).erase p)
        (hc.add (G.bd_w p)) hJ (fun n q hq ↦ hF _ q (Finset.mem_of_mem_erase hq))
        (fun n ↦ by
          rw [Finset.card_erase_of_mem (hφ' n)]
          exact Nat.sub_le_of_le_add (hm _)) fun n ↦ by
          rw [wt_erase d (hφ' n), show ∀ a b c e : K → Bit, a + b + e + (c + b) =
            a + e + c + (b + b) by intros; abel, dbl, add_zero]
          exact hZ _
      exact ⟨φ ∘ ψ, J', c', hφ.comp hψ, h2⟩
    push Not at h2
    have h3 : {n | (F n).Nonempty}.Infinite := by
      refine (not_infinite.mp h1).infinite_compl.mono fun n hn ↦ ?_
      exact Finset.card_pos.mp ((Nat.zero_le m).trans_lt (not_le.mp hn))
    obtain ⟨φ, hφ, hφ'⟩ := subseq h3
    choose p hp using hφ'
    have hfin (q : K) : {n | p n = q}.Finite :=
      ((h2 q).preimage (f := φ) hφ.injective.injOn).subset fun n hn ↦ hn ▸ hp n
    obtain ⟨ψ, hψ, hinj⟩ := choose_subseq (fun j f n ↦ ∀ i < j, p n ≠ p (f i))
      (fun j f g n he hd i hi ↦ he i hi ▸ hd i hi) fun j f ↦ by
        refine (eventually_all_finite (finite_Iio j)).mpr fun i _ ↦ ?_
        rw [← Nat.cofinite_eq_atTop]
        simpa [Filter.eventually_cofinite] using hfin (p (f i))
    have hpi : Injective (p ∘ ψ) := by
      intro n n' hn
      by_contra hne
      rcases Ne.lt_or_gt hne with h | h
      · exact hinj n' n h hn.symm
      · exact hinj n n' h hn
    obtain ⟨ζ, hζ, hinf⟩ := G.hits hγ h hpi fun n ↦ hF _ _ (hp _)
    obtain ⟨χ, hχ, hχ'⟩ := subseq hinf
    choose i hi using hχ'
    have hv : Val d ζ γ := by
      refine val_of_infinite (G.ok ζ) hζ (hit_lev (G.ok ζ) hζ ?_)
      have hii : Injective i := fun n n' hn ↦ hχ.injective (hpi (by
        rw [← hi n, ← hi n', hn]))
      refine (infinite_range_of_injective hii).mono ?_
      rintro _ ⟨n, rfl⟩
      change (d _).lev < γ
      rw [hi n]
      exact hF _ _ (hp _)
    have hη : StrictMono (φ ∘ ψ ∘ χ) := hφ.comp (hψ.comp hχ)
    have hpF (n : ℕ) : (d ζ).s (i n) ∈ F (φ (ψ (χ n))) := by
      rw [hi n]
      exact hp _
    obtain ⟨ρ, J', c', hρ, h4⟩ := ih (e ∘ φ ∘ ψ ∘ χ) (insert ζ J) (c + (d ζ).w)
      (fun n ↦ (F (φ (ψ (χ n)))).erase ((d ζ).s (i n))) (hc.add (G.bd_w ζ))
      (fun k hk ↦ (Finset.mem_insert.mp hk).elim (fun h ↦ h ▸ hv) (hJ k))
      (fun n q hq ↦ hF _ q (Finset.mem_of_mem_erase hq))
      (fun n ↦ by
        rw [Finset.card_erase_of_mem (hpF n)]
        exact Nat.sub_le_of_le_add (hm _)) fun n ↦ by
        rw [wt_erase d (hpF n), show ∀ a b c e f : K → Bit, a + b + e + (c + f) =
          a + e + c + (b + f) by intros; abel, ← (G.ok ζ).single hζ]
        exact Submodule.add_mem _ (Zs_mono (Finset.subset_insert _ _) subset_rfl (hZ _))
          (range_Zs (Finset.mem_insert_self _ _) _)
    exact ⟨(φ ∘ ψ ∘ χ) ∘ ρ, J', c', hη.comp hρ, h4⟩

omit [WellFoundedLT K] in
/-- Coefficients of a bounded sequence converge along a subsequence. -/
private theorem compact {e : ℕ → K → Bit} {J : Finset K} {c : K → Bit} (hc : Bd c)
    (hJ : ∀ k ∈ J, Val d k γ) (h : ∀ n, e n + c ∈ Zs d J γ univ) :
    ∃ (φ : ℕ → ℕ) (v : K → Bit), StrictMono φ ∧ Bd v ∧ NS d univ γ fun n ↦ e (φ n) + v := by
  classical
  choose u hu using fun n ↦ mem_Zs.mp (h n)
  obtain ⟨U, φ, hφ, hU⟩ := SeqCompactSpace.tendsto_subseq fun n (k : J) ↦ u n k
  have hU' (k : K) (hk : k ∈ J) (j : ℕ) : ∀ᶠ n in atTop, u (φ n) k j = U ⟨k, hk⟩ j := by
    have := tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hU ⟨k, hk⟩) j
    rwa [nhds_discrete, tendsto_pure] at this
  let U' (k : K) : ℕ → Bit := if hk : k ∈ J then U ⟨k, hk⟩ else 0
  refine ⟨φ, c + ∑ k ∈ J, (d k).A (U' k), hφ, hc.add (G.bd_sum fun k _ ↦ G.bd_A k _), J,
    fun k hk ↦ ⟨trivial, hJ k hk⟩, fun k n ↦ u (φ n) k + U' k, fun k hk j ↦ ?_,
    .of_forall fun n ↦ ?_⟩
  · refine (hU' k hk j).mono fun n hn ↦ ?_
    change u (φ n) k j + U' k j = 0
    rw [hn]
    simp [U', hk, dbl]
  · convert hu (φ n) using 1
    simp only [map_add, Finset.sum_add_distrib]
    rw [show ∀ a b c e : K → Bit, a + (b + c) + (e + c) = a + b + e + (c + c) by
      intros; abel, dbl, add_zero]

/-- Convergence at all lower levels gives convergence at one more level. -/
private theorem cauchy_step (hγ : γ < α) (h : ∀ γ' < γ, Cauchy d (Iic γ')) :
    Cauchy d (Iic γ) := by
  classical
  intro e₀ he₀
  obtain ⟨φ, v, hφ, hv, h1, h2⟩ := G.gather hγ.le h e₀ he₀
  let e (n : ℕ) := e₀ (φ n) + v
  have he (n : ℕ) : Bd (e n) := (he₀ _).add hv
  have key : ∃ (ψ : ℕ → ℕ) (v' : K → Bit), StrictMono ψ ∧ Bd v' ∧
      NS d univ γ fun n ↦ e (ψ n) + v' := by
    obtain ⟨a, ha⟩ := G.ns_bound hγ.le h1
    choose b hb using id he
    obtain ⟨b', hb'⟩ := G.bd_nat b
    obtain ⟨i, hi, hpost⟩ := G.tail γ hγ e he (max a b')
    have hei (n : ℕ) (θ : K) (hθ : i ≤ θ) : e n θ = 0 :=
      hb n θ ((hb' n).le.trans ((le_max_right _ _).trans (hi.le.trans hθ)))
    by_cases hpre : TailPre α d i γ e
    · obtain ⟨hg, h0, ψ, hψ, hs⟩ := hpost hpre
      obtain ⟨c, hc⟩ := G.bd ∅ countable_empty
      refine ⟨ψ, 0, hψ, ⟨c, fun _ _ ↦ rfl⟩, {i}, fun k hk ↦ ⟨trivial, ?_⟩,
        fun _ n ↦ Pi.single n 1, fun _ _ j ↦ ?_, .of_forall fun n θ _ hl ↦ ?_⟩
      · rw [Finset.mem_singleton.mp hk]
        exact .inl hg
      · filter_upwards [eventually_gt_atTop j] with n hn
        simp [hn.ne]
      · rw [Finset.sum_singleton]
        change (e (ψ n) + 0 + (d i).A (Pi.single n 1)) θ = 0
        rw [add_zero, add_comm]
        rcases lt_or_ge θ i with hθ | hθ
        · exact hs n θ hθ hl
        · rw [Pi.add_apply, h0 _ θ hθ, hei _ θ hθ, add_zero]
    have hbad : ∃ J : Finset K, (∀ k ∈ J, k < i ∧ Val d k γ) ∧ ∃ (m : ℕ) (c : K → Bit),
        ∃ᶠ n in atTop, ∃ F : Finset K, (∀ p ∈ F, p < i ∧ (d p).lev < γ) ∧ F.card ≤ m ∧
          wt d F + e n + c ∈ Zs d J γ (Iio i) := by
      by_contra hno
      push Not at hno
      refine hpre ⟨hγ, hei, fun θ _ hθ ↦ h2 θ hθ, ha i ((le_max_left _ _).trans hi.le),
        fun J hJ m C ↦ ?_⟩
      have := (Finset.eventually_all C).mpr fun c _ ↦ hno J hJ m c
      refine this.mono fun n hn F hF hm c hc hZ ↦ hn c hc F hF hm hZ
    obtain ⟨J, hJ, m, c, hfr⟩ := hbad
    obtain ⟨χ, hχ, hχ'⟩ := subseq (Nat.frequently_atTop_iff_infinite.mp hfr)
    choose F hF hm hZ using hχ'
    let c' (θ : K) : Bit := if θ < i then c θ else 0
    obtain ⟨ψ, J', v', hψ, hv', hJ', hZ'⟩ := G.reduce hγ h m (e ∘ χ) J c' F
      ⟨i, fun θ hθ ↦ ite_eq_right hθ.not_gt⟩ (fun k hk ↦ (hJ k hk).2) (fun n p hp ↦ (hF n p hp).2)
      hm fun n ↦ by
        obtain ⟨u, hu⟩ := mem_Zs.mp (hZ n)
        refine mem_Zs.mpr ⟨u, fun θ _ hl ↦ ?_⟩
        rcases lt_or_ge θ i with hθ | hθ
        · have := hu θ hθ hl
          simp only [Pi.add_apply] at this ⊢
          rwa [show c' θ = c θ from ite_eq_left hθ]
        · simp only [Pi.add_apply, wt, Finset.sum_apply, comp_apply]
          rw [hei _ θ hθ, show c' θ = 0 from ite_eq_right hθ.not_gt,
            Finset.sum_eq_zero fun p hp ↦ (G.ok p).w_above θ ((hF n p hp).1.trans_le hθ),
            Finset.sum_eq_zero fun k hk ↦ (G.ok k).sup _ θ ((hJ k hk).1.trans_le hθ)]
          simp
    obtain ⟨ρ, w, hρ, hw, hns⟩ := G.compact hv' hJ' hZ'
    exact ⟨χ ∘ ψ ∘ ρ, w, hχ.comp (hψ.comp hρ), hw, hns⟩
  obtain ⟨ψ, v₁, hψ, hv₁, h3⟩ := key
  obtain ⟨ρ, v₂, hρ, hv₂, hl₂, h4⟩ := G.correct (fun n ↦ (he _).add hv₁) h3
  have hl₁ : v₁ ∈ low d univ γ := G.mem.mpr fun θ hθ ↦ by
    obtain ⟨n, h5, h6⟩ := ((G.ns_conv h3 θ hθ).and (hψ.tendsto_atTop.eventually (h2 θ hθ))).exists
    rwa [map_add, show ch d θ (e (ψ n)) = 0 from h6, zero_add] at h5
  refine ⟨φ ∘ ψ ∘ ρ, v + v₁ + v₂, hφ.comp (hψ.comp hρ), (hv.add hv₁).add hv₂, fun γ' hγ' ↦ ?_,
    fun θ hθ ↦ (h4 θ hθ).mono fun n hn ↦ ?_⟩
  · rcases (mem_Iic.mp hγ').eq_or_lt with rfl | hγ'
    · refine ns_shift (ns_comp h3 hρ.tendsto_atTop) (.of_forall fun n ↦ ?_)
      convert hl₂ using 1
      change e₀ (φ (ψ (ρ n))) + v + v₁ + (e₀ (φ (ψ (ρ n))) + (v + v₁ + v₂)) = _
      rw [show ∀ a b c e : K → Bit, a + b + c + (a + (b + c + e)) =
        (a + a) + (b + b) + (c + c) + e by intros; abel]
      simp only [dbl, zero_add]
    · refine ns_shift (ns_comp (h1 γ' hγ') (hψ.comp hρ).tendsto_atTop) (.of_forall fun n ↦ ?_)
      convert low_mono (d := d) subset_rfl hγ'.le (Submodule.add_mem _ hl₁ hl₂) using 1
      change e₀ (φ (ψ (ρ n))) + v + (e₀ (φ (ψ (ρ n))) + (v + v₁ + v₂)) = _
      rw [show ∀ a b c e : K → Bit, a + b + (a + (b + c + e)) =
        (a + a) + (b + b) + (c + e) by intros; abel, dbl, dbl, zero_add, zero_add]
  · convert hn using 2
    change e₀ (φ (ψ (ρ n))) + (v + v₁ + v₂) = e₀ (φ (ψ (ρ n))) + v + v₁ + v₂
    simp only [add_assoc]

private theorem cauchy (hγ : γ < α) : Cauchy d (Iic γ) := by
  induction γ using WellFoundedLT.induction with
  | ind γ ih => exact G.cauchy_step hγ fun γ' hγ' ↦ ih γ' hγ' (hγ'.trans hγ)

/-- Every sequence of bounded vectors has a convergent subsequence. -/
private theorem limit {e : ℕ → K → Bit} (he : ∀ n, Bd (e n)) :
    ∃ (φ : ℕ → ℕ) (v : K → Bit), StrictMono φ ∧ Bd v ∧
      ∀ θ, ∀ᶠ n in atTop, ch d θ (e (φ n)) = ch d θ v := by
  obtain ⟨φ, v, hφ, hv, -, h⟩ := G.gather le_rfl (fun _ h ↦ G.cauchy h) e he
  refine ⟨φ, v, hφ, hv, fun θ ↦ (h θ (G.ok θ).lev_lt).mono fun n hn ↦ ?_⟩
  rw [map_add] at hn
  exact add_eq_zero_iff_eq_neg.mp hn |>.trans (ZModModule.neg_eq_self _)

end Good

end Local

end Frame

/-- Two points agreeing below a level differ on at most countably many of
the coordinates at that level. -/
private def Sparse {X I F : Type} (r : I → Ordinal.{0}) (f : X → I → F) : Prop :=
  ∀ x y : X, ∀ γ : Ordinal.{0}, (∀ i, r i < γ → f y i = f x i) →
    {i | r i = γ ∧ f y i ≠ f x i}.Countable

section Bound

variable {X I F : Type} [TopologicalSpace X] [TopologicalSpace F] [DiscreteTopology F]
  {r : I → Ordinal.{0}} {f : X → I → F}

private theorem descend (hc : Continuous f) (hs : Sparse r f)
    {β : Ordinal.{0}} (hb : β < Ordinal.omega 1) (h0 : 0 < β)
    {x : X} {P : Ordinal.{0} → Set X}
    (h : ∀ γ < β, x ∈ closure {y | y ∈ P γ ∧ ∀ i, r i < γ → f y i = f x i}) :
    ∃ s : ℕ → X, (∀ n, ∃ γ < β, s n ∈ P γ) ∧
      ∀ i, r i < β → ∀ᶠ n in atTop, f (s n) i = f x i := by
  classical
  obtain ⟨g, hg⟩ := (Cardinal.countable_Iio_of_lt_omega_one hb).exists_eq_range ⟨0, h0⟩
  let d (n : ℕ) := (Finset.range (n+1)).sup g
  have hd (n) : d n < β := (Finset.sup_lt_iff h0).mpr fun j _ ↦
    hg.symm.subset (mem_range_self _)
  have he (γ) (hγ : γ < β) : ∀ᶠ n in atTop, γ ≤ d n := by
    obtain ⟨j, rfl⟩ := hg.subset hγ
    exact (eventually_ge_atTop j).mono fun n hn ↦
      Finset.le_sup (f := g) (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))
  let T (n : ℕ) (y : X) := {i | r i = d n ∧ f y i ≠ f x i}
  let Good (n : ℕ) (y : X) := y ∈ P (d n) ∧ ∀ i, r i < d n → f y i = f x i
  have hc' (n : ℕ) (y : X) : ∃ e : ℕ → Option I,
      Good n y → ∀ i ∈ T n y, ∃ j, e j = some i := by
    by_cases h' : Good n y
    · have ht : (T n y).Countable := hs x y _ h'.2
      obtain ⟨e, he⟩ := ((ht.image some).insert none).exists_eq_range (insert_nonempty _ _)
      exact ⟨e, fun _ i hi ↦ he.subset (.inr (mem_image_of_mem _ hi))⟩
    exact ⟨fun _ ↦ none, fun h ↦ (h' h).elim⟩
  choose e he' using hc'
  let R (n : ℕ) (t : Iio n → X) (y : X) := Good n y ∧
    ∀ j : Iio n, ∀ k < n, ∀ i, e j.val (t j) k = some i → f y i = f x i
  have step (n : ℕ) (t : Iio n → X) : ∃ y, R n t y := by
    let S := Finset.univ.biUnion fun j : Iio n ↦ (Finset.range n).image (e j.val (t j))
    let U := some ⁻¹' (S : Set (Option I))
    have hu : U.Finite := S.finite_toSet.preimage (Option.some_injective I).injOn
    have ho : IsOpen (⋂ i ∈ U, {y : X | f y i = f x i}) :=
      hu.isOpen_biInter fun i _ ↦ (isOpen_discrete ({f x i} : Set F)).preimage
        ((continuous_apply i).comp hc)
    obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp (h _ (hd n)) _ ho (mem_iInter₂.mpr fun _ _ ↦ rfl)
    refine ⟨y, hm, fun j k hk i hi ↦ mem_iInter₂.mp hy i ?_⟩
    exact Finset.mem_biUnion.mpr ⟨j, Finset.mem_univ _, Finset.mem_image.mpr
      ⟨k, Finset.mem_range.mpr hk, hi⟩⟩
  obtain ⟨s, ht⟩ := RowForms.select R step
  refine ⟨s, fun n ↦ ⟨d n, hd n, (ht n).1.1⟩, fun i hi ↦ ?_⟩
  by_cases hm : ∃ n, i ∈ T n (s n)
  · obtain ⟨j, hj⟩ := hm
    obtain ⟨k, hk⟩ := he' j (s j) (ht j).1 i hj
    filter_upwards [eventually_gt_atTop j, eventually_gt_atTop k] with n hn hkn
    exact (ht n).2 ⟨j, hn⟩ k hkn i hk
  filter_upwards [he (r i) hi] with n hn
  rcases hn.eq_or_lt with h' | h'
  · exact not_ne_iff.mp fun hh ↦ hm ⟨n, h', hh⟩
  exact (ht n).1.2 i h'

/-- A bound for sequentially compact spaces in terms of successive levels
of discrete coordinates. This includes limit ordinals. -/
private theorem sparse_bound [RegularSpace X] [SeqCompactSpace X]
    (hc : Continuous f) (hi : Injective f) (hs : Sparse r f)
    {α : Ordinal.{0}} (ha : α < Ordinal.omega 1) (hr : ∀ i, r i < α) :
    HasSeqOrderLe X α := by
  intro A x hx P h0 hstep _
  have aux (β : Ordinal.{0}) (hb : β ≤ α) :
      x ∈ closure {y | y ∈ P β ∧ ∀ i, r i < β → f y i = f x i} := by
    induction β using WellFoundedLT.induction with
    | ind β ih =>
      rcases (bot_le (a := β)).eq_or_lt with h | h
      · subst β
        refine closure_mono ?_ hx
        exact fun y hy ↦ ⟨h0 hy, fun _ hi ↦ (not_lt_bot hi).elim⟩
      refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
      obtain ⟨V, hv, hvc, hsub⟩ := exists_mem_nhds_isClosed_subset hu
      have hh (γ : Ordinal.{0}) (hg : γ < β) :
          x ∈ closure {y | y ∈ P γ ∩ V ∧ ∀ i, r i < γ → f y i = f x i} := by
        refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
        obtain ⟨y, ⟨hy, hy'⟩, hm, he⟩ := mem_closure_iff_nhds.mp
          (ih γ hg (hg.le.trans hb)) _ (inter_mem hw hv)
        exact ⟨y, hy, ⟨hm, hy'⟩, he⟩
      obtain ⟨s, hm, he⟩ := descend hc hs (hb.trans_lt ha) h (P := fun γ ↦ P γ ∩ V) hh
      obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq s
      have hv' : y ∈ V := hvc.mem_of_tendsto hy
        (Eventually.of_forall fun n ↦ (hm (φ n)).choose_spec.2.2)
      refine ⟨y, hsub hv', hstep β y ⟨s ∘ φ, fun n ↦ ?_, hy⟩, fun i hir ↦ ?_⟩
      · obtain ⟨γ, hγ, hγ'⟩ := hm (φ n)
        exact ⟨γ, hγ, hγ'.1⟩
      apply tendsto_nhds_unique (((continuous_apply i).comp hc).tendsto y |>.comp hy)
      exact tendsto_const_nhds.congr' ((hφ.tendsto_atTop.eventually (he i hir)).mono
        fun n hn ↦ hn.symm)
  have hv := aux α le_rfl
  have ht : {y | y ∈ P α ∧ ∀ i, r i < α → f y i = f x i} ⊆ {x} :=
    fun y hy ↦ hi (funext fun i ↦ hy.2 i (hr i))
  obtain ⟨y, -, hy, he⟩ := mem_closure_iff.mp hv _ isOpen_univ (mem_univ _)
  exact (show y = x from ht ⟨hy, he⟩) ▸ hy

end Bound

private theorem sequential {X : Type} [TopologicalSpace X] {α : Ordinal.{0}}
    (h : HasSeqOrderLe X α) : SequentialSpace X := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  refine h A x hx (fun _ ↦ A) Subset.rfl ?_ (fun _ _ _ ↦ Subset.rfl)
  rintro _ y ⟨s, hs, ht⟩
  exact ha (fun n ↦ (hs n).choose_spec.2) ht


section Realize

variable {K : Type} [LinearOrder K] [WellFoundedLT K] {α : Ordinal.{0}} {d : K → Dat K}

/-- The group of character values of bounded vectors. -/
private def grp (G : Good α d) : AddSubgroup (K → Bit) where
  carrier := {y | ∃ e, Bd e ∧ ∀ θ, y θ = ch d θ e}
  zero_mem' := by
    obtain ⟨c, -⟩ := G.bd ∅ countable_empty
    exact ⟨0, ⟨c, fun _ _ ↦ rfl⟩, fun θ ↦ (map_zero _).symm⟩
  add_mem' := by
    rintro x y ⟨e, he, hx⟩ ⟨f, hf, hy⟩
    exact ⟨e + f, he.add hf, fun θ ↦ by rw [Pi.add_apply, hx, hy, map_add]⟩
  neg_mem' := by
    rintro x ⟨e, he, hx⟩
    exact ⟨e, he, fun θ ↦ by rw [Pi.neg_apply, hx, ZModModule.neg_eq_self]⟩

/-- The element of the group given by a bounded vector. -/
private def pt (G : Good α d) (e : K → Bit) (he : Bd e) : grp G :=
  ⟨fun θ ↦ ch d θ e, e, he, fun _ ↦ rfl⟩

variable (G : Good α d)

omit [WellFoundedLT K] in
private theorem tendsto_grp {β : Type*} {F : Filter β} {f : β → grp G} {y : grp G}
    (h : ∀ θ, ∀ᶠ n in F, (f n).val θ = y.val θ) : Tendsto f F (𝓝 y) := by
  refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun θ ↦ ?_)
  rw [nhds_discrete, tendsto_pure]
  exact h θ

omit [WellFoundedLT K] in
private theorem eventually_grp {β : Type*} {F : Filter β} {f : β → grp G} {y : grp G}
    (h : Tendsto f F (𝓝 y)) (θ : K) : ∀ᶠ n in F, (f n).val θ = y.val θ := by
  have := tendsto_pi_nhds.mp (tendsto_subtype_rng.mp h) θ
  rwa [nhds_discrete, tendsto_pure] at this

private theorem seqCompact : SeqCompactSpace (grp G) := by
  refine ⟨fun y _ ↦ ?_⟩
  choose e he hy using fun n ↦ (y n).property
  obtain ⟨φ, v, hφ, hv, h⟩ := G.limit he
  refine ⟨pt G v hv, trivial, φ, hφ, tendsto_grp G fun θ ↦ (h θ).mono fun n hn ↦ ?_⟩
  exact (hy _ θ).trans hn

private theorem grp_sparse : Sparse (fun θ ↦ (d θ).lev) fun y : grp G ↦ y.val := by
  rintro x y γ h
  obtain ⟨e, he, hx⟩ := x.property
  obtain ⟨f, hf, hy⟩ := y.property
  obtain ⟨c, hc⟩ := he.add hf
  have hl : e + f ∈ low d univ γ := G.mem.mpr fun θ hθ ↦ by
    have h1 : y.val θ = x.val θ := h θ hθ
    rw [map_add, ← hx, ← hy, h1, dbl]
  refine (G.init c).mono ?_
  rintro θ ⟨hθ, hne⟩
  by_contra hn
  refine hne ?_
  have hθ' : (d θ).lev = γ := hθ
  have h1 : ch d θ (e + f) = 0 := by
    rw [ch_apply, hc θ (not_lt.mp hn),
      (G.ok θ).lower _ (hθ' ▸ low_mono (subset_univ _) le_rfl hl), add_zero]
  rw [map_add, ← hx, ← hy] at h1
  exact (add_eq_zero_iff_eq_neg.mp h1 |>.trans (ZModModule.neg_eq_self _)).symm

private theorem order_le (hα : α < Ordinal.omega 1) : HasSeqOrderLe (grp G) α := by
  have := seqCompact G
  exact sparse_bound continuous_subtypeVal Subtype.val_injective (grp_sparse G) hα
    fun θ ↦ (G.ok θ).lev_lt

/-- The points of the construction as elements of the group. -/
private def point (ζ : K) : grp G := pt G (d ζ).w (G.bd_w ζ)

private theorem point_ne (ζ : K) : point G ζ ≠ 0 := fun h ↦ by
  have h1 : (d ζ).w ∈ low d univ α := G.mem.mpr fun θ _ ↦ congrFun (congrArg Subtype.val h) θ
  have := h1 ζ trivial (G.ok ζ).lev_lt
  rw [(G.ok ζ).w_self] at this
  exact one_ne_zero this

omit [WellFoundedLT K] in
private theorem point_tendsto {ζ : K} (hc : (d ζ).cv) :
    Tendsto (fun n ↦ point G ((d ζ).s n)) atTop (𝓝 (point G ζ)) := by
  refine tendsto_grp G fun θ ↦ ?_
  have h := (auto (G.ok ζ) (G.ok θ).toBase (.inl hc)).null (u := fun n ↦ Pi.single n 1) fun j ↦ by
    filter_upwards [eventually_gt_atTop j] with n hn
    simp [hn.ne]
  refine h.mono fun n hn ↦ ?_
  rw [LinearMap.comp_apply, (G.ok ζ).single hc, map_add] at hn
  exact add_eq_zero_iff_eq_neg.mp hn |>.trans (ZModModule.neg_eq_self _)

/-- Limits of points of lower levels are points of the expected levels. -/
private theorem limit_point {β : Ordinal.{0}} (hβ : β < α) {p : ℕ → K}
    (hp : ∀ n, (d (p n)).lev < β) {y : grp G} (hy : Tendsto (fun n ↦ point G (p n)) atTop (𝓝 y)) :
    ∃ ζ, (d ζ).lev ≤ β ∧ y = point G ζ := by
  by_cases h : ∃ q, {n | p n = q}.Infinite
  · obtain ⟨q, hq⟩ := h
    obtain ⟨φ, hφ, hφ'⟩ := subseq hq
    refine ⟨q, (hφ' 0 ▸ (hp (φ 0)).le : (d q).lev ≤ β),
      tendsto_nhds_unique (hy.comp hφ.tendsto_atTop) ?_⟩
    exact tendsto_const_nhds.congr fun n ↦ (congrArg (point G) (hφ' n)).symm
  push Not at h
  obtain ⟨ψ, hψ, hinj⟩ := choose_subseq (fun j f n ↦ ∀ i < j, p n ≠ p (f i))
    (fun j f g n he hd i hi ↦ he i hi ▸ hd i hi) fun j f ↦ by
      refine (eventually_all_finite (finite_Iio j)).mpr fun i _ ↦ ?_
      rw [← Nat.cofinite_eq_atTop]
      simpa [Filter.eventually_cofinite] using h (p (f i))
  have hpi : Injective (p ∘ ψ) := by
    intro n n' hn
    by_contra hne
    rcases Ne.lt_or_gt hne with h | h
    · exact hinj n' n h hn.symm
    · exact hinj n n' h hn
  obtain ⟨ζ, hζ, hinf⟩ := G.hits hβ (fun γ' hγ' ↦ G.cauchy (hγ'.trans hβ)) hpi fun n ↦ hp _
  obtain ⟨χ, hχ, hχ'⟩ := subseq hinf
  choose i hi using hχ'
  have hii : Injective i := fun n n' hn ↦ hχ.injective (hpi (by rw [← hi n, ← hi n', hn]))
  refine ⟨ζ, hit_lev (G.ok ζ) hζ ((infinite_range_of_injective hii).mono ?_),
    tendsto_nhds_unique (hy.comp (hψ.comp hχ).tendsto_atTop) ?_⟩
  · rintro _ ⟨n, rfl⟩
    change (d _).lev < β
    rw [hi n]
    exact hp _
  · have h1 := (point_tendsto G hζ).comp (hii.nat_tendsto_atTop)
    exact h1.congr fun n ↦ congrArg (point G) (hi n)

private theorem order_ge {β : Ordinal.{0}} (hβ : β < α) : ¬HasSeqOrderLe (grp G) β := by
  classical
  intro h
  let A : Set (grp G) := {y | ∃ ζ, (d ζ).lev = 0 ∧ y = point G ζ}
  obtain ⟨c, -⟩ := G.bd ∅ countable_empty
  have : Nonempty K := ⟨c⟩
  have hfr (i : K) (hi : (d i).w = Pi.single i 1) (θ : K) (hθ : θ < i) : (point G i).val θ = 0 := by
    change ch d θ (d i).w = 0
    rw [hi, ch_apply, (G.ok θ).lower _ fun θ' ht _ ↦ ?_]
    · simp [hθ.ne]
    · simp [(lt_trans ht hθ).ne]
  have h0 : (0 : grp G) ∈ closure A := by
    have ht : Tendsto (fun i ↦ if (d i).w = Pi.single i 1 then point G i else 0) atTop
        (𝓝 (0 : grp G)) := by
      refine tendsto_grp G fun θ ↦ ?_
      obtain ⟨c, hc, -⟩ := G.free θ
      filter_upwards [eventually_ge_atTop c] with i hi
      split
      · next h => exact hfr i h θ (hc.trans_le hi)
      · rfl
    refine mem_closure_of_frequently_of_tendsto (frequently_atTop.mpr fun c ↦ ?_) ht
    obtain ⟨i, hi, h1, h2⟩ := G.free c
    exact ⟨i, hi.le, i, h1, ite_eq_left h2⟩
  have hm := h A 0 h0 (fun β ↦ if β < α then {y | ∃ ζ, (d ζ).lev ≤ β ∧ y = point G ζ} else univ)
    ?_ ?_ ?_
  · rw [ite_eq_left hβ] at hm
    obtain ⟨ζ, -, h1⟩ := hm
    exact point_ne G ζ h1.symm
  · rintro y ⟨ζ, hζ, rfl⟩
    split
    · exact ⟨ζ, hζ.le, rfl⟩
    · trivial
  · rintro δ y ⟨s, hs, hy⟩
    split
    · next hδ =>
      have (n : ℕ) : ∃ ζ, (d ζ).lev < δ ∧ s n = point G ζ := by
        obtain ⟨γ, hγ, h1⟩ := hs n
        rw [ite_eq_left (hγ.trans hδ)] at h1
        obtain ⟨ζ, hζ, h2⟩ := h1
        exact ⟨ζ, hζ.trans_lt hγ, h2⟩
      choose p hp hsp using this
      exact limit_point G hδ hp (hy.congr hsp)
    · trivial
  · intro δ δ' hle
    split
    · split
      · rintro _ ⟨ζ, hζ, rfl⟩
        exact ⟨ζ, hζ.trans hle, rfl⟩
      · exact subset_univ _
    · next h1 =>
      rw [ite_eq_right fun h2 ↦ h1 (hle.trans_lt h2)]

end Realize

section Existence

/-- Every task occurs at arbitrarily late coordinates. -/
private theorem enumerate {K T : Type} [LinearOrder K] (hK : ∀ i : K, (Iic i).Countable)
    (hu : ¬Countable K) (hT : #T ≤ #K) [Nonempty T] :
    ∃ τ : K → T, ∀ t c, ∃ i > c, τ i = t := by
  have : Infinite K := not_finite_iff_infinite.mp fun h ↦ hu inferInstance
  have hc : #(T × K) ≤ #K := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le (aleph0_le_mk K) hT le_rfl
  obtain ⟨g⟩ := hc
  have hs := invFun_surjective g.injective
  refine ⟨fun i ↦ (invFun g i).1, fun t c ↦ ?_⟩
  by_contra hn
  push Not at hn
  choose f hf using fun k : K ↦ hs (t, k)
  have hle (k : K) : f k ≤ c := not_lt.mp fun h ↦ hn _ h (by rw [hf])
  have := (hK c).to_subtype
  refine hu (Injective.countable (f := fun k ↦ (⟨f k, hle k⟩ : Iic c)) fun k k' h ↦ ?_)
  have h1 : f k = f k' := congrArg Subtype.val h
  have h2 := (hf k).symm.trans ((congrArg (invFun g) h1).trans (hf k'))
  exact congrArg Prod.snd h2

private theorem mk_bounded {K : Type} [LinearOrder K] (hK : ∀ i : K, (Iio i).Countable)
    (hc : #K ≤ 𝔠) : #{e : K → Bit // Bd e} ≤ 𝔠 := by
  classical
  choose f hf using fun i ↦ (countable_iff_exists_injOn.mp (hK i))
  have : Surjective fun q : K × (ℕ → Bit) ↦ (⟨fun θ ↦ if θ < q.1 then q.2 (f q.1 θ) else 0,
      q.1, fun θ hθ ↦ ite_eq_right hθ.not_gt⟩ : {e : K → Bit // Bd e}) := by
    rintro ⟨e, c, hc⟩
    refine ⟨(c, fun n ↦ if h : ∃ θ < c, f c θ = n then e h.choose else 0), Subtype.ext ?_⟩
    funext θ
    change (if θ < c then _ else _) = _
    split
    · next hθ =>
      have h : ∃ θ' < c, f c θ' = f c θ := ⟨θ, hθ, rfl⟩
      exact (dite_eq_left h).trans (congrArg e (hf c h.choose_spec.1 hθ h.choose_spec.2))
    · next hθ => exact (hc θ (not_lt.mp hθ)).symm
  refine (mk_le_of_surjective this).trans ?_
  have h2 : #(ℕ → Bit) = 𝔠 := by simp
  rw [mk_prod, lift_id, lift_id, h2]
  exact mul_le_of_le aleph0_le_continuum hc le_rfl

private theorem exists_good (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) {α : Ordinal.{0}}
    (hα : α < Ordinal.omega 1) (h0 : 0 < α) :
    ∃ (K : Type) (_ : LinearOrder K) (_ : WellFoundedLT K) (d : K → Dat K), Good α d := by
  classical
  let K := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hmk : #K = ℵ₁ := mk_ord_toType _
  have hio (i : K) : (Iio i).Countable := by
    have := mk_Iio_lt i (by rw [hmk, Ordinal.type_toType])
    rw [hmk] at this
    exact mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp this)
  have hic (i : K) : (Iic i).Countable := by
    rw [← insert_Iio]
    exact (hio i).insert i
  have hu : ¬Countable K := fun h ↦ by
    have := mk_le_aleph0_iff.mpr h
    rw [hmk] at this
    exact this.not_gt aleph0_lt_aleph_one
  have hbd (S : Set K) (hS : S.Countable) : ∃ c, ∀ k ∈ S, k < c := by
    by_contra hn
    push Not at hn
    refine hu (countable_univ_iff.mp ((hS.biUnion fun k _ ↦ hic k).mono fun c _ ↦ ?_))
    obtain ⟨k, hk, hck⟩ := hn c
    exact mem_iUnion₂.mpr ⟨k, hk, hck⟩
  obtain ⟨c₀, -⟩ := hbd ∅ countable_empty
  let B := {e : K → Bit // Bd e}
  let T := (ℕ → B) × (ℕ → K) × B × ℕ × ℕ
  have : Nonempty B := ⟨⟨0, c₀, fun _ _ ↦ rfl⟩⟩
  have : Nonempty K := ⟨c₀⟩
  have hB : #B ≤ 𝔠 := mk_bounded hio (hmk.trans hCH.symm).le
  have hseq (X : Type) (hX : #X ≤ 𝔠) : #(ℕ → X) ≤ 𝔠 := by
    rw [← power_def, mk_nat]
    exact (power_le_power_right hX).trans continuum_power_aleph0.le
  have hT : #T ≤ #K := by
    rw [hmk, ← hCH]
    have hN : #ℕ ≤ 𝔠 := mk_nat.trans_le aleph0_le_continuum
    have hp (X Y : Type) (hX : #X ≤ 𝔠) (hY : #Y ≤ 𝔠) : #(X × Y) ≤ 𝔠 := by
      rw [mk_prod, lift_id, lift_id]
      exact mul_le_of_le aleph0_le_continuum hX hY
    exact hp _ _ (hseq _ hB) (hp _ _ (hseq _ (hmk.trans hCH.symm).le) (hp _ _ hB (hp _ _ hN hN)))
  obtain ⟨τ, hτ⟩ := enumerate hic hu hT
  have hαc : (Iio α).Countable := countable_Iio_of_lt_omega_one hα
  obtain ⟨en, hen⟩ := hαc.exists_eq_range ⟨0, h0⟩
  let τ' (i : K) : Task K := ((fun n ↦ ((τ i).1 n).val), (τ i).2.1, (τ i).2.2.1.val, (τ i).2.2.2)
  have : Nonempty (Dat K) := ⟨⟨0, 0, False, 0, 0, fun _ ↦ c₀, 0⟩⟩
  obtain ⟨d, hd⟩ := greedy (Stage α en τ') (fun i d d' h h' ↦ h'.congr h)
    fun i d h ↦ stage_step hio hαc h0 en τ' i d h
  refine ⟨K, inferInstance, inferInstance, d, fun i ↦ (hd i).1, hbd, hio, hαc,
    fun γ hγ e he c ↦ ?_, fun γ hγ s v hv c ↦ ?_, fun c ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := hen.subset hγ
    obtain ⟨i, hi, ht⟩ := hτ (fun n ↦ ⟨e n, he n⟩, fun _ ↦ c₀, ⟨0, c₀, fun _ _ ↦ rfl⟩, n, 0) c
    have := (hd i).2.1
    simp only [τ', ht] at this
    exact ⟨i, hi, this trivial⟩
  · obtain ⟨n, rfl⟩ := hen.subset hγ
    obtain ⟨i, hi, ht⟩ := hτ (fun _ ↦ ⟨0, c₀, fun _ _ ↦ rfl⟩, s, ⟨v, hv⟩, n, 1) c
    have := (hd i).2.2.1
    simp only [τ', ht] at this
    exact ⟨i, hi, this trivial⟩
  · obtain ⟨i, hi, ht⟩ := hτ (fun _ ↦ ⟨0, c₀, fun _ _ ↦ rfl⟩, fun _ ↦ c₀,
      ⟨0, c₀, fun _ _ ↦ rfl⟩, 0, 2) c
    have := (hd i).2.2.2
    simp only [τ', ht] at this
    exact ⟨i, hi, this trivial⟩

end Existence

/-- Under the continuum hypothesis every positive countable ordinal is the exact sequential
order of a sequentially compact sequential Hausdorff group. -/
public theorem realized (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) (α : Ordinal.{0}) (h1 : 1 ≤ α)
    (hα : α < (aleph 1).ord) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G), IsTopologicalGroup G ∧ T2Space G ∧
      SeqCompactSpace G ∧ SequentialSpace G ∧ HasExactSeqOrder G α := by
  rw [ord_aleph] at hα
  obtain ⟨K, _, _, d, G⟩ := exists_good hCH hα (zero_lt_one.trans_le h1)
  have h2 : HasExactSeqOrder (grp G) α := ⟨order_le G hα, fun β hβ ↦ order_ge G hβ⟩
  exact ⟨Multiplicative (grp G), inferInstance, inferInstance, inferInstance,
    (inferInstance : T2Space (grp G)), seqCompact G, sequential h2.1, h2⟩

/-- Under the continuum hypothesis every positive countable ordinal is the exact sequential
order of a precompact sequential Hausdorff group. -/
public theorem proved (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ShakhmatovTotallyBoundedGroupEveryCountableSequentialOrder := by
  intro α h1 hα
  obtain ⟨G, _, _, ht, h2, hc, hs, he⟩ := realized hCH α h1 hα
  exact ⟨G, inferInstance, inferInstance, ht, h2, FrechetGroups.precompact_of_pseudocompact,
    hs, he⟩

/-- The same groups are pseudocompact. -/
public theorem pseudocompact (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ShakhmatovPseudocompactGroupEveryCountableSequentialOrder := by
  intro α h1 hα
  obtain ⟨G, _, _, ht, h2, hc, hs, he⟩ := realized hCH α h1 hα
  exact ⟨G, inferInstance, inferInstance, ht, h2, inferInstance, hs, he⟩

/-- A certificate for the consistency of the hypothesis of `proved`. -/
public noncomputable def consistent : Forcing.ConsistentWithZFC (𝔠 = (ℵ₁ : Cardinal.{0})) :=
  Forcing.chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Resolved.TbeOp1998
