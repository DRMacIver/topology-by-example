/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters

/-!
# Finite posets in the Rudin–Keisler order from antichains of weak P-points

We show that if, for every `n`, there are `n` pairwise Rudin–Keisler incomparable weak P-points
(in a combinatorial form: a free ultrafilter `u` such that every countable family of free
ultrafilters different from `u` misses some member of `u`), then every finite partial order
embeds into the Rudin–Keisler order on the free ultrafilters on `ℕ`.

The tool is the Fubini product `v ⊗ w` of ultrafilters on `ℕ`, coded on `ℕ` by the pairing
function. Its two factors lie Rudin–Keisler below it, and it is monotone in both arguments. The
key fact is that a weak P-point lying Rudin–Keisler below `v ⊗ w` already lies below `v` or
below `w`. Given an antichain `u₀, …, u_{n-1}` of weak P-points, a finite poset `P` with
`n` elements is embedded by sending `x` to the product of the `uᵢ` with `i` ranging over the
elements below `x`.

Reference: N. L. Poliakov, D. I. Saveliev, *On embedding of partially ordered sets in
(βω, ≤RK)*, arXiv:2511.19354 (preprint), Theorems 1–3 and Lemma 4; the proofs follow those
arguments, restricted to what is needed here (one consequence of their characterisation of weak
P-points in Theorem 1, and the Rudin–Keisler order only, not the Comfort order).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

open TopologyByExample.OpenProblems TopologyByExample.SetTheory Filter

/-- A combinatorial weak P-point: a free ultrafilter `u` such that for every countable family of
free ultrafilters different from `u` some member of `u` belongs to none of them. -/
def IsWeakPUltra (u : Ultrafilter ℕ) : Prop :=
  IsFreeUltrafilter u ∧ ∀ h : ℕ → Ultrafilter ℕ, (∀ k, IsFreeUltrafilter (h k) ∧ h k ≠ u) →
    ∃ S ∈ u, ∀ k, S ∉ h k

/-! ### Basic facts -/

/-- Membership in a bind of ultrafilters on `ℕ`. -/
theorem mem_bind_iff {v : Ultrafilter ℕ} {m : ℕ → Ultrafilter ℕ} {s : Set ℕ} :
    s ∈ v.bind m ↔ {a | s ∈ m a} ∈ v :=
  Iff.rfl

/-- The whole of `ℕ` belongs to every ultrafilter. -/
theorem univ_mem' (w : Ultrafilter ℕ) : Set.univ ∈ w := Filter.univ_mem

/-- A free ultrafilter is not principal. -/
theorem ne_pure_of_free {u : Ultrafilter ℕ} (hu : IsFreeUltrafilter u) (k : ℕ) :
    u ≠ pure k := by
  rintro rfl
  have : ({k}ᶜ : Set ℕ) ∈ (pure k : Ultrafilter ℕ) :=
    hu (Filter.mem_cofinite.2 (by simp))
  simp at this

/-- Every ultrafilter on `ℕ` is free or principal. -/
theorem free_or_pure (u : Ultrafilter ℕ) : IsFreeUltrafilter u ∨ ∃ k, u = pure k :=
  u.le_cofinite_or_eq_pure

/-- The Rudin–Keisler preorder is reflexive. -/
theorem rk_refl (u : Ultrafilter ℕ) : IsRudinKeislerBelow u u := ⟨id, u.map_id⟩

/-- The Rudin–Keisler preorder is transitive. -/
theorem rk_trans {u v w : Ultrafilter ℕ} (huv : IsRudinKeislerBelow u v)
    (hvw : IsRudinKeislerBelow v w) : IsRudinKeislerBelow u w := by
  obtain ⟨f, rfl⟩ := huv
  obtain ⟨g, rfl⟩ := hvw
  exact ⟨f ∘ g, (Ultrafilter.map_map _ _ _).symm⟩

/-- Anything Rudin–Keisler above a free ultrafilter is free. -/
theorem free_of_rk {u v : Ultrafilter ℕ} (hu : IsFreeUltrafilter u)
    (huv : IsRudinKeislerBelow u v) : IsFreeUltrafilter v := by
  rcases free_or_pure v with hv | ⟨k, rfl⟩
  · exact hv
  · obtain ⟨f, rfl⟩ := huv
    exact absurd (Ultrafilter.map_pure f k) (ne_pure_of_free hu _)

/-- A principal ultrafilter is Rudin–Keisler below every ultrafilter. -/
theorem pure_rk (k : ℕ) (w : Ultrafilter ℕ) : IsRudinKeislerBelow (pure k) w := by
  refine ⟨fun _ ↦ k, Ultrafilter.ext fun s ↦ ?_⟩
  by_cases hk : k ∈ s
  · simp [Ultrafilter.mem_map, hk, univ_mem']
  · simp only [Ultrafilter.mem_map, Ultrafilter.mem_pure, hk, iff_false]
    simp [Set.preimage, hk]

/-! ### The Fubini product -/

/-- The Fubini product of two ultrafilters on `ℕ`, coded on `ℕ` by the pairing function. -/
def tensor (v w : Ultrafilter ℕ) : Ultrafilter ℕ := v.bind fun a ↦ w.map (Nat.pair a)

/-- Membership in the Fubini product. -/
theorem mem_tensor {v w : Ultrafilter ℕ} {s : Set ℕ} :
    s ∈ tensor v w ↔ {a | {b | Nat.pair a b ∈ s} ∈ w} ∈ v :=
  Iff.rfl

/-- Pushing forward a bind pushes forward each fibre. -/
theorem map_bind (v : Ultrafilter ℕ) (m : ℕ → Ultrafilter ℕ) (f : ℕ → ℕ) :
    (v.bind m).map f = v.bind fun a ↦ (m a).map f :=
  Ultrafilter.ext fun _ ↦ Iff.rfl

/-- Two binds agree when their kernels agree on a large set. -/
theorem bind_congr {v : Ultrafilter ℕ} {m m' : ℕ → Ultrafilter ℕ}
    (h : {a | m a = m' a} ∈ v) : v.bind m = v.bind m' := by
  refine Ultrafilter.ext fun s ↦ ?_
  simp only [mem_bind_iff]
  constructor <;> intro hs <;> refine Filter.mem_of_superset (Filter.inter_mem hs h) ?_ <;>
    rintro a ⟨ha, he⟩ <;> simp_all [Set.mem_ofPred_eq]

/-- The first factor is Rudin–Keisler below the product. -/
theorem rk_tensor_left (v w : Ultrafilter ℕ) : IsRudinKeislerBelow v (tensor v w) := by
  refine ⟨fun z ↦ (Nat.unpair z).1, Ultrafilter.ext fun s ↦ ?_⟩
  rw [Ultrafilter.mem_map, mem_tensor]
  congr! 1
  ext a
  by_cases ha : a ∈ s
  · simp [ha, univ_mem']
  · simp [ha]

/-- The second factor is Rudin–Keisler below the product. -/
theorem rk_tensor_right (v w : Ultrafilter ℕ) : IsRudinKeislerBelow w (tensor v w) := by
  refine ⟨fun z ↦ (Nat.unpair z).2, Ultrafilter.ext fun s ↦ ?_⟩
  rw [Ultrafilter.mem_map, mem_tensor]
  simp only [Set.mem_preimage, Nat.unpair_pair, Set.ofPred_mem_eq]
  by_cases hs : s ∈ w
  · simp [hs, univ_mem']
  · simp [hs]

/-- The product is monotone in both factors. -/
theorem tensor_rk_mono {v v' w w' : Ultrafilter ℕ} (hv : IsRudinKeislerBelow v v')
    (hw : IsRudinKeislerBelow w w') : IsRudinKeislerBelow (tensor v w) (tensor v' w') := by
  obtain ⟨f, rfl⟩ := hv
  obtain ⟨g, rfl⟩ := hw
  refine ⟨fun z ↦ Nat.pair (f (Nat.unpair z).1) (g (Nat.unpair z).2),
    Ultrafilter.ext fun s ↦ ?_⟩
  simp only [Ultrafilter.mem_map, mem_tensor, Set.mem_preimage, Nat.unpair_pair]
  rfl

/-! ### Weak P-points below a product -/

/-- If a weak P-point `u` equals `v.bind h`, then on a `v`-large set either `h a = u` or `h a`
is principal. -/
theorem weakP_bind_cases {u v : Ultrafilter ℕ} {h : ℕ → Ultrafilter ℕ} (hu : IsWeakPUltra u)
    (he : u = v.bind h) : {a | h a = u} ∈ v ∨ {a | ∃ k, h a = pure k} ∈ v := by
  classical
  by_contra hc
  push Not at hc
  set T := {a | h a ≠ u ∧ ∀ k, h a ≠ pure k}
  have hT : T ∈ v := by
    have := Filter.inter_mem (Ultrafilter.compl_mem_iff_notMem.2 hc.1)
      (Ultrafilter.compl_mem_iff_notMem.2 hc.2)
    refine Filter.mem_of_superset this ?_
    rintro a ⟨h1, h2⟩
    exact ⟨h1, fun k hk ↦ h2 ⟨k, hk⟩⟩
  have hTfree : ∀ a ∈ T, IsFreeUltrafilter (h a) ∧ h a ≠ u := fun a ha ↦
    ⟨(free_or_pure (h a)).resolve_right fun ⟨k, hk⟩ ↦ ha.2 k hk, ha.1⟩
  obtain ⟨a₀, ha₀⟩ := Ultrafilter.nonempty_of_mem hT
  obtain ⟨S, hSu, hS⟩ := hu.2 (fun k ↦ if k ∈ T then h k else h a₀) fun k ↦ by
    split_ifs with hk
    · exact hTfree k hk
    · exact hTfree a₀ ha₀
  rw [he, mem_bind_iff] at hSu
  obtain ⟨a, haS, haT⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hSu hT)
  have := hS a
  simp only [haT, ite_true] at this
  exact this haS

/-- A weak P-point Rudin–Keisler below a product is below one of the factors. -/
theorem weakP_rk_tensor {u v w : Ultrafilter ℕ} (hu : IsWeakPUltra u)
    (h : IsRudinKeislerBelow u (tensor v w)) :
    IsRudinKeislerBelow u v ∨ IsRudinKeislerBelow u w := by
  classical
  obtain ⟨f, hf⟩ := h
  have he : u = v.bind fun a ↦ w.map (f ∘ Nat.pair a) := by
    rw [← hf, tensor, map_bind]
    simp only [Ultrafilter.map_map]
  rcases weakP_bind_cases hu he with h1 | h2
  · obtain ⟨a, ha⟩ := Ultrafilter.nonempty_of_mem h1
    exact Or.inr ⟨f ∘ Nat.pair a, ha⟩
  · left
    let k : ℕ → ℕ := fun a ↦ if hk : ∃ k, w.map (f ∘ Nat.pair a) = pure k then hk.choose else 0
    refine ⟨k, ?_⟩
    rw [he]
    have : v.map k = v.bind fun a ↦ pure (k a) := Ultrafilter.ext fun _ ↦ Iff.rfl
    rw [this]
    refine bind_congr (Filter.mem_of_superset h2 fun a ha ↦ ?_)
    have ha' : ∃ k, w.map (f ∘ Nat.pair a) = pure k := ha
    simp only [Set.mem_ofPred_eq, k, ha', dite_true]
    exact ha'.choose_spec.symm

/-! ### Products over finite index sets -/

variable {n : ℕ}

/-- The `m`-th factor of the product indexed by `S`: `u m` if `m ∈ S`, else principal. -/
def factor (u : Fin n → Ultrafilter ℕ) (S : Finset (Fin n)) (m : ℕ) : Ultrafilter ℕ :=
  if h : m < n then (if (⟨m, h⟩ : Fin n) ∈ S then u ⟨m, h⟩ else pure 0) else pure 0

/-- The product of the first `m` factors indexed by `S`. -/
def prodUpTo (u : Fin n → Ultrafilter ℕ) (S : Finset (Fin n)) : ℕ → Ultrafilter ℕ
  | 0 => pure 0
  | m + 1 => tensor (prodUpTo u S m) (factor u S m)

/-- The product of the ultrafilters `u i`, `i ∈ S`. -/
def finProd (u : Fin n → Ultrafilter ℕ) (S : Finset (Fin n)) : Ultrafilter ℕ :=
  prodUpTo u S n

/-- The product is monotone in the index set. -/
theorem finProd_mono (u : Fin n → Ultrafilter ℕ) {S S' : Finset (Fin n)} (hS : S ⊆ S') :
    IsRudinKeislerBelow (finProd u S) (finProd u S') := by
  suffices ∀ m, IsRudinKeislerBelow (prodUpTo u S m) (prodUpTo u S' m) from this n
  intro m
  induction m with
  | zero => exact rk_refl _
  | succ m ih =>
    refine tensor_rk_mono ih ?_
    unfold factor
    split_ifs with h1 h2 h3 h3
    · exact rk_refl _
    · exact absurd (hS h2) h3
    · exact pure_rk _ _
    · exact pure_rk _ _
    · exact pure_rk _ _

/-- Each factor `u i` with `i ∈ S` is Rudin–Keisler below the product. -/
theorem rk_finProd (u : Fin n → Ultrafilter ℕ) {S : Finset (Fin n)} {i : Fin n} (hi : i ∈ S) :
    IsRudinKeislerBelow (u i) (finProd u S) := by
  suffices ∀ m, i.val < m → IsRudinKeislerBelow (u i) (prodUpTo u S m) from this n i.isLt
  intro m
  induction m with
  | zero => intro h; omega
  | succ m ih =>
    intro hm
    rcases Nat.lt_succ_iff_lt_or_eq.1 hm with h | h
    · exact rk_trans (ih h) (rk_tensor_left _ _)
    · refine rk_trans ?_ (rk_tensor_right _ _)
      subst h
      simp [factor, hi, rk_refl]

/-- For an antichain of weak P-points, `u i` lies below the product indexed by `S` only if
`i ∈ S`. -/
theorem mem_of_rk_finProd {u : Fin n → Ultrafilter ℕ} (hP : ∀ i, IsWeakPUltra (u i))
    (hA : ∀ i j, IsRudinKeislerBelow (u i) (u j) → i = j) {S : Finset (Fin n)} {i : Fin n}
    (h : IsRudinKeislerBelow (u i) (finProd u S)) : i ∈ S := by
  have hpure : ∀ k, ¬ IsRudinKeislerBelow (u i) (pure k) := fun k hk ↦
    ne_pure_of_free (free_of_rk (hP i).1 hk) k rfl
  suffices ∀ m, IsRudinKeislerBelow (u i) (prodUpTo u S m) → i ∈ S from this n h
  intro m
  induction m with
  | zero => exact fun hk ↦ absurd hk (hpure 0)
  | succ m ih =>
    intro hm
    rcases weakP_rk_tensor (hP i) hm with h1 | h2
    · exact ih h1
    · unfold factor at h2
      split_ifs at h2 with h3 h4
      · rw [hA i _ h2]; exact h4
      · exact absurd h2 (hpure 0)
      · exact absurd h2 (hpure 0)

/-- For weak P-points, the product over a nonempty index set is free. -/
theorem finProd_free {u : Fin n → Ultrafilter ℕ} (hP : ∀ i, IsWeakPUltra (u i))
    {S : Finset (Fin n)} (hS : S.Nonempty) : IsFreeUltrafilter (finProd u S) := by
  obtain ⟨_, hi⟩ := hS
  exact free_of_rk (hP _).1 (rk_finProd u hi)

/-! ### Embedding finite posets -/

/-- If there are arbitrarily large finite Rudin–Keisler antichains of weak P-points, then every
finite partial order embeds into the Rudin–Keisler order on `ℕ*`. -/
theorem everyFinitePosetEmbeds_of_antichains
    (h : ∀ n : ℕ, ∃ u : Fin n → Ultrafilter ℕ, (∀ i, IsWeakPUltra (u i)) ∧
      ∀ i j, IsRudinKeislerBelow (u i) (u j) → i = j) :
    BetaNatAndUltrafilters.EveryFinitePosetEmbedsInRkOrder := by
  classical
  intro P _ _
  obtain ⟨n, ⟨σ⟩⟩ := Finite.exists_equiv_fin P
  obtain ⟨u, hP, hA⟩ := h n
  let down : P → Finset (Fin n) := fun x ↦ Finset.univ.filter fun i ↦ σ.symm i ≤ x
  have hself : ∀ x, σ x ∈ down x := fun x ↦ by simp [down]
  refine ⟨fun x ↦ ⟨finProd u (down x), finProd_free hP ⟨_, hself x⟩⟩, fun x y ↦ ⟨fun hxy ↦ ?_,
    fun hxy ↦ ?_⟩⟩
  · refine finProd_mono u fun i hi ↦ ?_
    simp only [down, Finset.mem_filter, Finset.mem_univ, true_and] at hi ⊢
    exact hi.trans hxy
  · have := mem_of_rk_finProd hP hA (rk_trans (rk_finProd u (hself x)) hxy)
    simpa [down] using this

end TopologyByExample.OpenProblems.Solutions.TbeOp0276
