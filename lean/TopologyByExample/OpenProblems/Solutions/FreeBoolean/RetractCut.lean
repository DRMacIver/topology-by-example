/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Linear
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Retractions of free Boolean groups onto spaces given by cuts

Let `X` be a space with an injective map `v : X → α` into a linear order and a sequence of *cuts*
`d : ℕ → α` avoiding the values of `v`, such that the sets `{y | v y < d i}` and
`{y | d i < v y}` are open, any two values of `v` are separated by a cut, and the *cells*
`cutCell v d n x = {y | ∀ i < n, (v y < d i ↔ v x < d i)}` form a neighbourhood base at each point
`x ∉ T`, while at a point `x ∈ T` the sets `cutCell v d n x ∩ {y | v y ≤ v x}` do, the left ray
`{y | v y ≤ v x}` being open (`FreeBoolean.IsCutSystem`). The cells form a tree of clopen sets,
and the left rays are closed in the topology they generate, so such a space is
co-non-archimedean in Reznichenko's sense. Examples are the subsets of the line with dense
complement, with some of their left rays made open (see `RetractRays.lean`).

For such a space we construct a continuous retraction `r : B(X) → X` of the free Boolean
topological group onto `X` (`FreeBoolean.exists_retraction_of_isCutSystem`); it is also continuous
for the linear topology `FreeBoolean.linTopology X`
(`FreeBoolean.continuous_cutRetraction_linTopology`).

## The construction

For `g ∈ B(X)` and `A ⊆ X`, `FreeBoolean.parIn A g` is the parity of the number of points of the
support of `g` in `A`. If `g` is odd, a binary search along the cuts picks a point of its support:
start from `X`, and at step `k` keep the part of the current set to the left of `d k` if it meets
the support of `g` in an odd number of points, and the part to the right otherwise
(`FreeBoolean.cutChain`). The current set stays odd, so the search converges to a point of the
support (`FreeBoolean.cutRetraction`); even elements go to a fixed base point.

The first `n` steps only depend on the parities of `g` on the cells of level `n`, which gives
continuity at points of `X ∖ T`. At a point `x = r g ∈ T` one also fixes the parities on the left
ray `cutCell v d n x ∩ {y | v y ≤ v x}` and on the "rings" to the right of `x` (the sets of points
first separated from `x` by the `k`-th cut, `k ≥ n`): then the search for a nearby `g'` either
follows `x` forever or turns left of `x` at some step, so `r g'` is close to `x` and not to its
right.

## References

* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129, Theorem 7 (version 2).
* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878,
  Lemmas 5–6.

The retraction used here differs from the published one. Gartside, Reznichenko and Sipacheva
send an odd element to the least point of its support that lies in no basic cell meeting the
support in an even number of points; here the point is found by the binary search described
above. The continuity proof uses the same kind of partition as theirs (a clopen neighbourhood
together with the cells disjoint from it). Theorem 7 (version 2) of their paper and Lemmas 5–6 of
Sipacheva's paper were read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample

universe u v w

namespace FreeBoolean

variable {X : Type u}

/-! ### Parity on a set -/

theorem zmodTwo_mul_self (a : Multiplicative (ZMod 2)) : a * a = 1 := by
  change Multiplicative.ofAdd (a.toAdd + a.toAdd) = Multiplicative.ofAdd 0
  generalize a.toAdd = b
  fin_cases b <;> rfl

open scoped Classical in
/-- The parity of the number of points of the support of `g` that lie in `A`, as a homomorphism to
the group of order two. -/
def parIn (A : Set X) : FreeBoolean X →* Multiplicative (ZMod 2) :=
  lift zmodTwo_mul_self fun x => if x ∈ A then Multiplicative.ofAdd 1 else 1

theorem parIn_ι_of_mem {A : Set X} {x : X} (hx : x ∈ A) :
    parIn A (ι x) = Multiplicative.ofAdd 1 := by
  classical
  simp [parIn, hx]

theorem parIn_ι_of_notMem {A : Set X} {x : X} (hx : x ∉ A) : parIn A (ι x) = 1 := by
  classical
  simp [parIn, hx]

theorem zmodTwo_ofAdd_one_ne_one : Multiplicative.ofAdd (1 : ZMod 2) ≠ 1 := by decide

/-- If no point of the support of `g` lies in `A`, then `g` is even on `A`. -/
theorem parIn_eq_one_of_forall {A : Set X} {g : FreeBoolean X} (h : ∀ x ∈ support g, x ∉ A) :
    parIn A g = 1 := by
  classical
  rw [parIn, lift_eq_prod]
  exact Finset.prod_eq_one fun x hx => ite_eq_right (h x hx)

theorem exists_mem_of_parIn_ne_one {A : Set X} {g : FreeBoolean X} (h : parIn A g ≠ 1) :
    ∃ x ∈ support g, x ∈ A := by
  by_contra! h'
  exact h (parIn_eq_one_of_forall h')

/-- The parity on `A` is the product of the parities on `A ∩ B` and on `A \ B`. -/
theorem parIn_inter_mul_parIn_diff (A B : Set X) (g : FreeBoolean X) :
    parIn (A ∩ B) g * parIn (A \ B) g = parIn A g := by
  have : parIn (A ∩ B) * parIn (A \ B) = parIn A := by
    refine hom_ext fun x => ?_
    rw [MonoidHom.mul_apply]
    by_cases hA : x ∈ A <;> by_cases hB : x ∈ B
    · rw [parIn_ι_of_mem (show x ∈ A ∩ B from ⟨hA, hB⟩),
        parIn_ι_of_notMem (show x ∉ A \ B from fun h => h.2 hB), parIn_ι_of_mem hA, mul_one]
    · rw [parIn_ι_of_notMem (show x ∉ A ∩ B from fun h => hB h.2),
        parIn_ι_of_mem (show x ∈ A \ B from ⟨hA, hB⟩), parIn_ι_of_mem hA, one_mul]
    · rw [parIn_ι_of_notMem (show x ∉ A ∩ B from fun h => hA h.1),
        parIn_ι_of_notMem (show x ∉ A \ B from fun h => hA h.1), parIn_ι_of_notMem hA, one_mul]
    · rw [parIn_ι_of_notMem (show x ∉ A ∩ B from fun h => hA h.1),
        parIn_ι_of_notMem (show x ∉ A \ B from fun h => hA h.1), parIn_ι_of_notMem hA, one_mul]
  rw [← this, MonoidHom.mul_apply]

theorem parIn_inter_ne_one_of_parIn_diff_eq_one {A B : Set X} {g : FreeBoolean X}
    (hA : parIn A g ≠ 1) (hAB : parIn (A \ B) g = 1) : parIn (A ∩ B) g ≠ 1 := by
  rwa [← parIn_inter_mul_parIn_diff A B, hAB, mul_one] at hA

theorem parIn_diff_ne_one_of_parIn_inter_eq_one {A B : Set X} {g : FreeBoolean X}
    (hA : parIn A g ≠ 1) (hAB : parIn (A ∩ B) g = 1) : parIn (A \ B) g ≠ 1 := by
  rwa [← parIn_inter_mul_parIn_diff A B, hAB, one_mul] at hA

theorem parIn_preimage {Y : Type v} (f : X → Y) (B : Set Y) :
    parIn (f ⁻¹' B) = (parIn B).comp (map f) := by
  refine hom_ext fun x => ?_
  rw [MonoidHom.comp_apply, map_ι]
  by_cases hx : f x ∈ B
  · rw [parIn_ι_of_mem hx, parIn_ι_of_mem (show x ∈ f ⁻¹' B from hx)]
  · rw [parIn_ι_of_notMem hx, parIn_ι_of_notMem (show x ∉ f ⁻¹' B from hx)]

/-- The parity on a set saturated for `f` only depends on the image of `g` under `map f`. -/
theorem parIn_eq_of_map_eq {Y : Type v} {f : X → Y} {E : Set X}
    (hE : ∀ y z, f y = f z → y ∈ E → z ∈ E) {g g' : FreeBoolean X} (h : map f g' = map f g) :
    parIn E g' = parIn E g := by
  have hE' : E = f ⁻¹' (f '' E) := by
    ext y
    exact ⟨fun hy => ⟨y, hy, rfl⟩, fun ⟨z, hz, hzy⟩ => hE z y hzy hz⟩
  rw [hE', parIn_preimage, MonoidHom.comp_apply, MonoidHom.comp_apply, h]

/-- The parity on a set saturated for `F` is constant on the cosets of the partition subgroup of
the fibres of `F`. -/
theorem parIn_eq_of_map_ker_eq {ι' : Type w} {F : X → ι'} {E : Set X}
    (hE : ∀ y z, F y = F z → y ∈ E → z ∈ E) {g g' : FreeBoolean X}
    (h : map (Quotient.mk (Setoid.ker F)) g' = map (Quotient.mk (Setoid.ker F)) g) :
    parIn E g' = parIn E g :=
  parIn_eq_of_map_eq (fun y z hyz => hE y z (Quotient.exact hyz)) h

theorem isOpenSetoid_ker [TopologicalSpace X] {ι' : Type w} {F : X → ι'}
    (hF : IsLocallyConstant F) : IsOpenSetoid (Setoid.ker F) :=
  fun x => hF.isOpen_fiber (F x)

/-! ### Cells -/

variable {α : Type v} [LinearOrder α]

/-- The cell of level `n` of `x`: the points on the same side as `x` of each of the first `n`
cuts. -/
def cutCell (v : X → α) (d : ℕ → α) (n : ℕ) (x : X) : Set X :=
  {y | ∀ i < n, (v y < d i ↔ v x < d i)}

/-- The points to the left of the `k`-th cut. -/
def cutSet (v : X → α) (d : ℕ → α) (k : ℕ) : Set X := {y | v y < d k}

section Cells

variable {v : X → α} {d : ℕ → α}

theorem mem_cutCell_self (n : ℕ) (x : X) : x ∈ cutCell v d n x := fun _ _ => Iff.rfl

theorem mem_cutCell_comm {n : ℕ} {x y : X} : y ∈ cutCell v d n x ↔ x ∈ cutCell v d n y :=
  ⟨fun h i hi => (h i hi).symm, fun h i hi => (h i hi).symm⟩

theorem cutCell_mono {m n : ℕ} (hmn : m ≤ n) (x : X) : cutCell v d n x ⊆ cutCell v d m x :=
  fun _ hy i hi => hy i (lt_of_lt_of_le hi hmn)

theorem cutCell_succ (n : ℕ) (x : X) :
    cutCell v d (n + 1) x = cutCell v d n x ∩ {y | v y < d n ↔ v x < d n} := by
  ext y
  simp only [cutCell, mem_inter_iff, mem_ofPred_eq, Nat.lt_succ_iff_lt_or_eq]
  exact ⟨fun h => ⟨fun i hi => h i (Or.inl hi), h n (Or.inr rfl)⟩,
    fun h i hi => hi.elim (h.1 i) fun hin => hin ▸ h.2⟩

theorem cutCell_succ_of_lt {n : ℕ} {x : X} (hx : v x < d n) :
    cutCell v d (n + 1) x = cutCell v d n x ∩ cutSet v d n := by
  rw [cutCell_succ]
  congr 1
  ext y
  simp [cutSet, hx]

theorem cutCell_succ_of_not_lt {n : ℕ} {x : X} (hx : ¬ v x < d n) :
    cutCell v d (n + 1) x = cutCell v d n x \ cutSet v d n := by
  rw [cutCell_succ, sdiff_eq]
  congr 1
  ext y
  simp [cutSet, hx]

end Cells

/-- A *cut system* on a space `X`: an injective map `v : X → α` into a linear order, cuts
`d : ℕ → α` avoiding its values, with open sides, separating any two values of `v`, whose cells
form a neighbourhood base at the points outside `T` and, together with the open left rays
`{y | v y ≤ v x}`, at the points `x ∈ T`. -/
structure IsCutSystem [TopologicalSpace X] (v : X → α) (d : ℕ → α) (T : Set X) : Prop where
  /-- The map `v` is injective. -/
  injective : Injective v
  /-- The cuts avoid the values of `v`. -/
  ne : ∀ i y, v y ≠ d i
  /-- The left side of each cut is open. -/
  isOpen_lt : ∀ i, IsOpen {y | v y < d i}
  /-- The right side of each cut is open. -/
  isOpen_gt : ∀ i, IsOpen {y | d i < v y}
  /-- Any two values of `v` are separated by a cut. -/
  sep : ∀ y z, v y < v z → ∃ i, v y < d i ∧ d i < v z
  /-- The left rays at the points of `T` are open. -/
  isOpen_le : ∀ x ∈ T, IsOpen {y | v y ≤ v x}
  /-- The cells (intersected with the left ray at the points of `T`) are small. -/
  nhds : ∀ x, ∀ U ∈ 𝓝 x, ∃ n, ∀ y ∈ cutCell v d n x, (x ∈ T → v y ≤ v x) → y ∈ U

namespace IsCutSystem

variable [TopologicalSpace X] {v : X → α} {d : ℕ → α} {T : Set X}

theorem isOpen_cutCell (hc : IsCutSystem v d T) (n : ℕ) (x : X) : IsOpen (cutCell v d n x) := by
  have : cutCell v d n x = ⋂ i ∈ Iio n, {y | v y < d i ↔ v x < d i} := by
    ext y
    simp [cutCell]
  rw [this]
  refine (finite_Iio n).isOpen_biInter fun i _ => ?_
  by_cases hx : v x < d i
  · simpa [hx] using hc.isOpen_lt i
  · have : {y | v y < d i ↔ v x < d i} = {y | d i < v y} := by
      ext y
      simp only [hx, iff_false, not_lt, mem_ofPred_eq]
      exact ⟨fun h => lt_of_le_of_ne h (hc.ne i y).symm, le_of_lt⟩
    rw [this]
    exact hc.isOpen_gt i

theorem eventually_notMem_cutCell (hc : IsCutSystem v d T) {x y : X} (hxy : y ≠ x) :
    ∀ᶠ n in atTop, y ∉ cutCell v d n x := by
  have hne : v y ≠ v x := fun h => hxy (hc.injective h)
  obtain ⟨i, hi⟩ : ∃ i, ¬ (v y < d i ↔ v x < d i) := by
    rcases lt_or_gt_of_ne hne with h | h
    · obtain ⟨i, h1, h2⟩ := hc.sep y x h
      exact ⟨i, fun hiff => (lt_asymm h2) (hiff.1 h1)⟩
    · obtain ⟨i, h1, h2⟩ := hc.sep x y h
      exact ⟨i, fun hiff => (lt_asymm h2) (hiff.2 h1)⟩
  exact eventually_atTop.2 ⟨i + 1, fun n hn hy => hi (hy i (by omega))⟩

theorem eq_of_forall_mem_cutCell (hc : IsCutSystem v d T) {x y : X}
    (h : ∀ n, y ∈ cutCell v d n x) : y = x := by
  by_contra hxy
  obtain ⟨n, hn⟩ := (hc.eventually_notMem_cutCell hxy).exists
  exact hn (h n)

end IsCutSystem

/-! ### The binary search -/

section Chain

variable (v : X → α) (d : ℕ → α)

/-- The binary search along the cuts: the `k`-th set of the search for `g`. -/
def cutChain (g : FreeBoolean X) : ℕ → Set X
  | 0 => univ
  | k + 1 =>
    if parIn (cutChain g k ∩ cutSet v d k) g ≠ 1 then cutChain g k ∩ cutSet v d k
    else cutChain g k \ cutSet v d k

variable {v d}

@[simp] theorem cutChain_zero (g : FreeBoolean X) : cutChain v d g 0 = univ := rfl

theorem cutChain_succ_of_ne {g : FreeBoolean X} {k : ℕ}
    (h : parIn (cutChain v d g k ∩ cutSet v d k) g ≠ 1) :
    cutChain v d g (k + 1) = cutChain v d g k ∩ cutSet v d k := by
  rw [cutChain, ite_eq_left h]

theorem cutChain_succ_of_eq {g : FreeBoolean X} {k : ℕ}
    (h : parIn (cutChain v d g k ∩ cutSet v d k) g = 1) :
    cutChain v d g (k + 1) = cutChain v d g k \ cutSet v d k := by
  rw [cutChain, ite_eq_right (not_not.2 h)]

theorem cutChain_succ_subset (g : FreeBoolean X) (k : ℕ) :
    cutChain v d g (k + 1) ⊆ cutChain v d g k := by
  by_cases h : parIn (cutChain v d g k ∩ cutSet v d k) g ≠ 1
  · rw [cutChain_succ_of_ne h]; exact inter_subset_left
  · rw [cutChain_succ_of_eq (not_not.1 h)]; exact sdiff_subset

theorem cutChain_antitone (g : FreeBoolean X) : Antitone (cutChain v d g) :=
  antitone_nat_of_succ_le (cutChain_succ_subset g)

/-- Each set of the search is a union of cells of the same level. -/
theorem cutChain_saturated (g : FreeBoolean X) :
    ∀ k {y z : X}, z ∈ cutCell v d k y → y ∈ cutChain v d g k → z ∈ cutChain v d g k
  | 0, _, _, _, _ => trivial
  | k + 1, y, z, hz, hy => by
    rw [cutCell_succ] at hz
    have hk := cutChain_saturated g k hz.1
    by_cases h : parIn (cutChain v d g k ∩ cutSet v d k) g ≠ 1
    · rw [cutChain_succ_of_ne h] at hy ⊢
      exact ⟨hk hy.1, hz.2.2 hy.2⟩
    · rw [cutChain_succ_of_eq (not_not.1 h)] at hy ⊢
      exact ⟨hk hy.1, fun h' => hy.2 (hz.2.1 h')⟩

/-- Each set of the search lies in a single cell of the same level. -/
theorem mem_cutCell_of_mem_cutChain (g : FreeBoolean X) :
    ∀ k {y z : X}, y ∈ cutChain v d g k → z ∈ cutChain v d g k → z ∈ cutCell v d k y
  | 0, _, _, _, _ => fun _ h => absurd h (Nat.not_lt_zero _)
  | k + 1, y, z, hy, hz => by
    rw [cutCell_succ]
    refine ⟨mem_cutCell_of_mem_cutChain g k (cutChain_succ_subset g k hy)
      (cutChain_succ_subset g k hz), ?_⟩
    by_cases h : parIn (cutChain v d g k ∩ cutSet v d k) g ≠ 1
    · rw [cutChain_succ_of_ne h] at hy hz
      exact iff_of_true hz.2 hy.2
    · rw [cutChain_succ_of_eq (not_not.1 h)] at hy hz
      exact iff_of_false hz.2 hy.2

theorem cutChain_eq_cutCell {g : FreeBoolean X} {k : ℕ} {x : X} (hx : x ∈ cutChain v d g k) :
    cutChain v d g k = cutCell v d k x :=
  Subset.antisymm (fun _ hz => mem_cutCell_of_mem_cutChain g k hx hz)
    fun _ hz => cutChain_saturated g k hz hx

/-- For an odd `g`, every set of the search is odd. -/
theorem parIn_cutChain_ne_one {g : FreeBoolean X} (hg : parIn univ g ≠ 1) :
    ∀ k, parIn (cutChain v d g k) g ≠ 1
  | 0 => hg
  | k + 1 => by
    by_cases h : parIn (cutChain v d g k ∩ cutSet v d k) g ≠ 1
    · rwa [cutChain_succ_of_ne h]
    · rw [cutChain_succ_of_eq (not_not.1 h)]
      exact parIn_diff_ne_one_of_parIn_inter_eq_one (parIn_cutChain_ne_one hg k) (not_not.1 h)

/-- The first `n` steps of the search only depend on the parities of `g` on the sets met in the
first `n` steps. -/
theorem cutChain_congr {g g' : FreeBoolean X} {n : ℕ}
    (h : ∀ k < n, parIn (cutChain v d g k ∩ cutSet v d k) g' =
      parIn (cutChain v d g k ∩ cutSet v d k) g) :
    ∀ k ≤ n, cutChain v d g' k = cutChain v d g k
  | 0, _ => rfl
  | k + 1, hk => by
    have ih := cutChain_congr h k (by omega)
    have hk' := h k (by omega)
    by_cases hp : parIn (cutChain v d g k ∩ cutSet v d k) g ≠ 1
    · rw [cutChain_succ_of_ne hp, cutChain_succ_of_ne (by rwa [ih, hk']), ih]
    · have hp' := not_not.1 hp
      rw [cutChain_succ_of_eq hp', cutChain_succ_of_eq (by rw [ih, hk']; exact hp'), ih]

/-- For an odd `g`, some point of the support lies in every set of the search. -/
theorem exists_mem_cutChain {g : FreeBoolean X} (hg : parIn univ g ≠ 1) :
    ∃ x ∈ support g, ∀ k, x ∈ cutChain v d g k := by
  by_contra! h
  have : ∀ x ∈ support g, ∀ᶠ k in atTop, x ∉ cutChain v d g k := fun x hx => by
    obtain ⟨k, hk⟩ := h x hx
    exact eventually_atTop.2 ⟨k, fun m hm hxm => hk (cutChain_antitone g hm hxm)⟩
  obtain ⟨k, hk⟩ := ((eventually_all_finset _).2 this).exists
  exact parIn_cutChain_ne_one (v := v) (d := d) hg k (parIn_eq_one_of_forall hk)

end Chain

/-! ### The retraction -/

section Retraction

variable (v : X → α) (d : ℕ → α)

/-- The retraction `B(X) → X` given by the cuts: an odd element goes to the point of its support
found by the binary search, an even one to the base point `x₀`. -/
def cutRetraction (x₀ : X) (g : FreeBoolean X) : X :=
  if h : parIn univ g ≠ 1 then (exists_mem_cutChain (v := v) (d := d) h).choose else x₀

variable {v d}

theorem cutRetraction_spec {x₀ : X} {g : FreeBoolean X} (hg : parIn univ g ≠ 1) :
    cutRetraction v d x₀ g ∈ support g ∧ ∀ k, cutRetraction v d x₀ g ∈ cutChain v d g k := by
  rw [cutRetraction, dite_eq_left hg]
  exact (exists_mem_cutChain hg).choose_spec

theorem cutRetraction_of_eq_one {x₀ : X} {g : FreeBoolean X} (hg : parIn univ g = 1) :
    cutRetraction v d x₀ g = x₀ := by
  rw [cutRetraction, dite_eq_right (not_not.2 hg)]

@[simp] theorem cutRetraction_ι (x₀ x : X) : cutRetraction v d x₀ (ι x) = x := by
  have hx : parIn univ (ι x) ≠ 1 := by
    rw [parIn_ι_of_mem (mem_univ x)]; exact zmodTwo_ofAdd_one_ne_one
  have := (cutRetraction_spec (v := v) (d := d) (x₀ := x₀) hx).1
  rwa [support_ι, Finset.mem_singleton] at this

theorem leftInverse_cutRetraction (x₀ : X) : LeftInverse (cutRetraction v d x₀) ι :=
  cutRetraction_ι x₀

end Retraction

/-! ### Continuity -/

section Continuity

variable [TopologicalSpace X] {v : X → α} {d : ℕ → α} {T : Set X}

/-- The signs of a point with respect to the first `n` cuts. -/
def cutSigns (v : X → α) (d : ℕ → α) (n : ℕ) (y : X) : Fin n → Prop := fun i => v y < d i

omit [TopologicalSpace X] in
theorem cutSigns_eq_iff {n : ℕ} {y z : X} : cutSigns v d n y = cutSigns v d n z ↔
    z ∈ cutCell v d n y := by
  simp only [cutSigns, funext_iff, eq_iff_iff, cutCell, mem_ofPred_eq, Fin.forall_iff]
  exact ⟨fun h i hi => (h i hi).symm, fun h i hi => (h i hi).symm⟩

theorem isLocallyConstant_cutSigns (hc : IsCutSystem v d T) (n : ℕ) :
    IsLocallyConstant (cutSigns v d n) := by
  refine (IsLocallyConstant.iff_eventually_eq _).2 fun y => ?_
  filter_upwards [(hc.isOpen_cutCell n y).mem_nhds (mem_cutCell_self n y)] with z hz
  exact (cutSigns_eq_iff.2 hz).symm

omit [TopologicalSpace X] in
/-- Sets met in the first `n` steps of the search are unions of cells of level `n`. -/
theorem cutChain_inter_saturated {g : FreeBoolean X} {k n : ℕ} (hk : k < n) {y z : X}
    (hyz : cutSigns v d n y = cutSigns v d n z)
    (hy : y ∈ cutChain v d g k ∩ cutSet v d k) : z ∈ cutChain v d g k ∩ cutSet v d k := by
  have hz : z ∈ cutCell v d (k + 1) y :=
    cutCell_mono (Nat.succ_le_of_lt hk) y (cutSigns_eq_iff.1 hyz)
  rw [cutCell_succ] at hz
  exact ⟨cutChain_saturated g k hz.1 hy.1, hz.2.2 hy.2⟩

omit [TopologicalSpace X] in
/-- The first `n` steps of the search agree for `g` and for every `g'` with the same parities on
the cells of level `n`. -/
theorem cutChain_eq_of_map_eq {ι' : Type w} {F : X → ι'} {n : ℕ}
    (hF : ∀ y z, F y = F z → cutSigns v d n y = cutSigns v d n z) {g g' : FreeBoolean X}
    (h : map (Quotient.mk (Setoid.ker F)) g' = map (Quotient.mk (Setoid.ker F)) g) :
    ∀ k ≤ n, cutChain v d g' k = cutChain v d g k :=
  cutChain_congr fun _ hk => parIn_eq_of_map_ker_eq
    (fun _ _ hyz hy => cutChain_inter_saturated hk (hF _ _ hyz) hy) h

open Classical in
/-- The ring index of `y` relative to `x`: `none` if `y` is not to the right of `x`, and
otherwise the first cut separating `x` from `y`. -/
def ringIndex (hc : IsCutSystem v d T) (x y : X) : Option ℕ :=
  if h : v x < v y then some (Nat.find (hc.sep x y h)) else none

theorem ringIndex_of_not_lt (hc : IsCutSystem v d T) {x y : X} (h : ¬ v x < v y) :
    ringIndex hc x y = none := by
  rw [ringIndex, dite_eq_right h]

theorem ringIndex_eq_some_iff (hc : IsCutSystem v d T) {x y : X} {k : ℕ} :
    ringIndex hc x y = some k ↔ v x < v y ∧ (v x < d k ∧ d k < v y) ∧
      ∀ j < k, ¬ (v x < d j ∧ d j < v y) := by
  classical
  unfold ringIndex
  by_cases h : v x < v y
  · rw [dite_eq_left h, Option.some_inj, Nat.find_eq_iff]
    exact ⟨fun h' => ⟨h, h'⟩, fun h' => h'.2⟩
  · rw [dite_eq_right h]
    simp [h]

/-- The ring of index `k` (for a cut `d k` to the right of `x`) is the right half of the cell of
level `k` of `x`. -/
theorem ringIndex_eq_some_iff_mem (hc : IsCutSystem v d T) {x y : X} {k : ℕ} (hk : v x < d k) :
    ringIndex hc x y = some k ↔ y ∈ cutCell v d k x \ cutSet v d k := by
  rw [ringIndex_eq_some_iff]
  constructor
  · rintro ⟨hxy, ⟨-, hky⟩, hj⟩
    refine ⟨fun j hj' => ?_, fun h => lt_asymm h hky⟩
    by_cases hxj : v x < d j
    · refine iff_of_true ?_ hxj
      rcases lt_or_gt_of_ne (hc.ne j y) with h | h
      · exact h
      · exact absurd ⟨hxj, h⟩ (hj j hj')
    · exact iff_of_false (fun h => hxj (hxy.trans h)) hxj
  · rintro ⟨hy, hky⟩
    have hky' : d k < v y := lt_of_le_of_ne (not_lt.1 hky) (hc.ne k y).symm
    refine ⟨hk.trans hky', ⟨hk, hky'⟩, fun j hj ⟨hxj, hjy⟩ => ?_⟩
    exact lt_asymm hjy ((hy j hj).2 hxj)

/-- Near any point, the ring index relative to a point `x ∈ T` is constant. -/
theorem ringIndex_eventually_eq (hc : IsCutSystem v d T) {x : X} (hxT : x ∈ T) (y : X) :
    ∀ᶠ z in 𝓝 y, ringIndex hc x z = ringIndex hc x y := by
  by_cases hxy : v x < v y
  · obtain ⟨m, hm⟩ : ∃ m, ringIndex hc x y = some m := ⟨_, by rw [ringIndex, dite_eq_left hxy]⟩
    obtain ⟨-, ⟨hxm, hmy⟩, hj⟩ := (ringIndex_eq_some_iff hc).1 hm
    filter_upwards [(hc.isOpen_cutCell (m + 1) y).mem_nhds (mem_cutCell_self _ y)] with z hz
    rw [hm, ringIndex_eq_some_iff]
    have hmz : d m < v z := by
      have h := hz m (Nat.lt_succ_self m)
      refine lt_of_le_of_ne (not_lt.1 fun h' => ?_) (hc.ne m z).symm
      exact lt_asymm hmy (h.1 h')
    refine ⟨hxm.trans hmz, ⟨hxm, hmz⟩, fun j hjm ⟨hxj, hjz⟩ => hj j hjm ⟨hxj, ?_⟩⟩
    have h := hz j (Nat.lt_succ_of_lt hjm)
    refine lt_of_le_of_ne (not_lt.1 fun h' => ?_) (hc.ne j y).symm
    exact lt_asymm hjz (h.2 h')
  · filter_upwards [(hc.isOpen_le x hxT).mem_nhds (not_lt.1 hxy)] with z hz
    rw [ringIndex_of_not_lt hc hxy, ringIndex_of_not_lt hc (not_lt.2 hz)]

/-- **Local continuity of the retraction.** Every neighbourhood of `r g` contains the image under
`r` of the coset of `g` modulo the partition subgroup of some open partition of `X`. -/
theorem exists_isOpenSetoid_cutRetraction_mem (hc : IsCutSystem v d T) (x₀ : X)
    (g : FreeBoolean X) {U : Set X} (hU : U ∈ 𝓝 (cutRetraction v d x₀ g)) :
    ∃ s : Setoid X, IsOpenSetoid s ∧ ∀ g', map (Quotient.mk s) g' = map (Quotient.mk s) g →
      cutRetraction v d x₀ g' ∈ U := by
  by_cases hg : parIn univ g ≠ 1
  swap
  · refine ⟨Setoid.ker fun _ : X => (), isOpenSetoid_ker (IsLocallyConstant.const ()),
      fun g' hg' => ?_⟩
    have h' : parIn univ g' = parIn univ g :=
      parIn_eq_of_map_ker_eq (fun _ _ _ _ => mem_univ _) hg'
    rw [cutRetraction_of_eq_one (not_not.1 hg)] at hU
    rw [cutRetraction_of_eq_one (h'.trans (not_not.1 hg))]
    exact mem_of_mem_nhds hU
  set x := cutRetraction v d x₀ g with hxdef
  have hxc := (cutRetraction_spec (v := v) (d := d) (x₀ := x₀) hg).2
  obtain ⟨n₀, hn₀⟩ := hc.nhds x U hU
  have hev : ∀ᶠ n in atTop, n₀ ≤ n ∧ ∀ y ∈ support g, y ∈ cutCell v d n x → y = x := by
    refine (eventually_ge_atTop n₀).and ((eventually_all_finset _).2 fun y _ => ?_)
    by_cases hyx : y = x
    · exact Eventually.of_forall fun _ _ => hyx
    · exact (hc.eventually_notMem_cutCell hyx).mono fun _ hn hy => absurd hy hn
  obtain ⟨n, hnn₀, hsupp⟩ := hev.exists
  have hnU : ∀ y ∈ cutCell v d n x, (x ∈ T → v y ≤ v x) → y ∈ U :=
    fun y hy => hn₀ y (cutCell_mono hnn₀ x hy)
  have hchain : cutChain v d g n = cutCell v d n x := cutChain_eq_cutCell (hxc n)
  by_cases hxT : x ∈ T
  · let F : X → (Fin n → Prop) × Option ℕ := fun y => (cutSigns v d n y, ringIndex hc x y)
    have hF : IsLocallyConstant F := by
      refine (IsLocallyConstant.iff_eventually_eq _).2 fun y => ?_
      filter_upwards [(IsLocallyConstant.iff_eventually_eq _).1 (isLocallyConstant_cutSigns hc n) y,
        ringIndex_eventually_eq hc hxT y] with z hz1 hz2
      exact Prod.ext hz1 hz2
    refine ⟨Setoid.ker F, isOpenSetoid_ker hF, fun g' hg' => ?_⟩
    have hodd : parIn univ g' ≠ 1 := by
      rwa [parIn_eq_of_map_ker_eq (fun _ _ _ _ => mem_univ _) hg']
    have heq := cutChain_eq_of_map_eq (fun y z h => congrArg Prod.fst h) hg' n le_rfl
    have hring : ∀ k, n ≤ k → v x < d k → parIn (cutCell v d k x \ cutSet v d k) g' = 1 := by
      intro k hk hxk
      rw [parIn_eq_of_map_ker_eq (F := F) (fun y z hyz hy => ?_) hg']
      · refine parIn_eq_one_of_forall fun y hy hyE => ?_
        have hyx := hsupp y hy (cutCell_mono hk x hyE.1)
        rw [hyx] at hyE
        exact hyE.2 hxk
      · rw [← ringIndex_eq_some_iff_mem hc hxk] at hy ⊢
        rw [← hy]
        exact (congrArg Prod.snd hyz).symm
    have key : ∀ k, n ≤ k → cutChain v d g' k = cutCell v d k x ∨
        cutChain v d g' k ⊆ cutCell v d n x ∩ {y | v y < v x} := by
      intro k hk
      induction k, hk using Nat.le_induction with
      | base => exact Or.inl (heq.trans hchain)
      | succ k hk ih =>
        rcases ih with ih | ih
        · have hodd' : parIn (cutCell v d k x) g' ≠ 1 := ih ▸ parIn_cutChain_ne_one hodd k
          rcases lt_or_ge (v x) (d k) with hxk | hxk
          · have h1 := parIn_inter_ne_one_of_parIn_diff_eq_one hodd' (hring k hk hxk)
            left
            rw [cutChain_succ_of_ne (by rwa [ih]), ih, cutCell_succ_of_lt hxk]
          · by_cases h : parIn (cutChain v d g' k ∩ cutSet v d k) g' ≠ 1
            · right
              rw [cutChain_succ_of_ne h, ih]
              exact fun y hy => ⟨cutCell_mono hk x hy.1, lt_of_lt_of_le hy.2 hxk⟩
            · left
              rw [cutChain_succ_of_eq (not_not.1 h), ih, cutCell_succ_of_not_lt (not_lt.2 hxk)]
        · exact Or.inr ((cutChain_succ_subset g' k).trans ih)
    have hz := (cutRetraction_spec (v := v) (d := d) (x₀ := x₀) hodd).2
    by_cases hex : ∃ k, n ≤ k ∧ cutChain v d g' k ⊆ cutCell v d n x ∩ {y | v y < v x}
    · obtain ⟨k, -, hk⟩ := hex
      have h := hk (hz k)
      exact hnU _ h.1 fun _ => le_of_lt h.2
    · push Not at hex
      have hge : ∀ k, n ≤ k → cutRetraction v d x₀ g' ∈ cutCell v d k x := fun k hk =>
        (key k hk).elim (fun h => h ▸ hz k) fun h => absurd h (hex k hk)
      have hall : ∀ k, cutRetraction v d x₀ g' ∈ cutCell v d k x := fun k =>
        (le_total n k).elim (hge k) fun hk => cutCell_mono hk x (hge n le_rfl)
      rw [hc.eq_of_forall_mem_cutCell hall]
      exact mem_of_mem_nhds hU
  · refine ⟨Setoid.ker (cutSigns v d n), isOpenSetoid_ker (isLocallyConstant_cutSigns hc n),
      fun g' hg' => ?_⟩
    have hodd : parIn univ g' ≠ 1 := by
      rwa [parIn_eq_of_map_ker_eq (fun _ _ _ _ => mem_univ _) hg']
    have heq := cutChain_eq_of_map_eq (F := cutSigns v d n) (fun y z h => h) hg' n le_rfl
    have hz := (cutRetraction_spec (v := v) (d := d) (x₀ := x₀) hodd).2 n
    rw [heq, hchain] at hz
    exact hnU _ hz fun h => absurd h hxT

/-- The retraction is continuous for every topology on `FreeBoolean X` in which the cosets of the
partition subgroups of open partitions are open. -/
theorem continuous_cutRetraction_of (hc : IsCutSystem v d T) (x₀ : X)
    {t : TopologicalSpace (FreeBoolean X)}
    (ht : ∀ s : Setoid X, IsOpenSetoid s → ∀ g : FreeBoolean X,
      IsOpen[t] {h | map (Quotient.mk s) h = map (Quotient.mk s) g}) :
    Continuous[t, _] (cutRetraction v d x₀) := by
  rw [continuous_iff_continuousAt]
  intro g U hU
  obtain ⟨s, hs, hsub⟩ := exists_isOpenSetoid_cutRetraction_mem hc x₀ g hU
  exact Filter.mem_map.2 (mem_of_superset (@IsOpen.mem_nhds _ t _ _ (ht s hs g) rfl)
    fun h hh => hsub h hh)

/-- **The retraction is continuous on the free Boolean topological group.** -/
theorem continuous_cutRetraction (hc : IsCutSystem v d T) (x₀ : X) :
    Continuous (cutRetraction v d x₀) :=
  continuous_cutRetraction_of hc x₀ fun _ hs g =>
    TopologicalSpace.le_def.1 instTopologicalSpace_le_linTopology _ (isOpen_linTopology_coset hs g)

/-- The retraction is continuous for the linear topology. -/
theorem continuous_cutRetraction_linTopology (hc : IsCutSystem v d T) (x₀ : X) :
    Continuous[linTopology X, _] (cutRetraction v d x₀) :=
  continuous_cutRetraction_of hc x₀ fun _ hs g => isOpen_linTopology_coset hs g

/-- **A space with a cut system is a retract of its free Boolean topological group.** -/
theorem exists_retraction_of_isCutSystem [Nonempty X] (hc : IsCutSystem v d T) :
    ∃ r : FreeBoolean X → X, Continuous r ∧ LeftInverse r ι :=
  ⟨_, continuous_cutRetraction hc (Classical.arbitrary X),
    leftInverse_cutRetraction (Classical.arbitrary X)⟩

/-- A space with a cut system is a retract of its free Boolean group with the linear topology. -/
theorem exists_retraction_linTopology_of_isCutSystem [Nonempty X] (hc : IsCutSystem v d T) :
    ∃ r : FreeBoolean X → X, Continuous[linTopology X, _] r ∧ LeftInverse r ι :=
  ⟨_, continuous_cutRetraction_linTopology hc (Classical.arbitrary X),
    leftInverse_cutRetraction (Classical.arbitrary X)⟩

end Continuity

end FreeBoolean

end TopologyByExample
