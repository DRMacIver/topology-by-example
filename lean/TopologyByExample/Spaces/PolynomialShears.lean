/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import Mathlib.Algebra.Polynomial.Roots

/-!
# Local homogeneity by polynomial shears

On eventually zero sequences, take polynomially open sets admitting
polynomial witnesses in arbitrarily high coordinates. Those coordinates
allow a homeomorphism to move one point of the open set to another
while fixing the complement pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.PolynomialShears

/-- Eventually zero real sequences. -/
@[ext] structure Space where
  /-- Coordinate values. -/
  coord : ℕ → ℝ
  /-- Finite support. -/
  bound : ∃ N : ℕ, ∀ i ≥ N, coord i = 0

/-- Polynomial functions in finitely many coordinates. -/
inductive Poly : (Space → ℝ) → Prop
  /-- Real constant. -/
  | const (r : ℝ) : Poly (fun _ ↦ r)
  /-- Coordinate projection. -/
  | coord (i : ℕ) : Poly (fun x ↦ x.coord i)
  /-- Sum. -/
  | add {f g} : Poly f → Poly g → Poly (fun x ↦ f x + g x)
  /-- Product. -/
  | mul {f g} : Poly f → Poly g → Poly (fun x ↦ f x * g x)

private theorem Poly.bound {f : Space → ℝ} (hf : Poly f) :
    ∃ N : ℕ, ∀ x y, (∀ i < N, x.coord i = y.coord i) → f x = f y := by
  induction hf with
  | const _ => exact ⟨0, fun _ _ _ ↦ rfl⟩
  | coord i => exact ⟨i + 1, fun _ _ h ↦ h i (by omega)⟩
  | add _ _ ih ig | mul _ _ ih ig =>
    obtain ⟨m, hm⟩ := ih
    obtain ⟨n, hn⟩ := ig
    refine ⟨max m n, fun x y h ↦ ?_⟩
    dsimp only
    rw [hm x y (fun i hi ↦ h i (by omega)), hn x y (fun i hi ↦ h i (by omega))]

private theorem Poly.comp {f : Space → ℝ} (hf : Poly f) {h : Space → Space}
    (hc : ∀ i, Poly fun x ↦ (h x).coord i) : Poly (fun x ↦ f (h x)) := by
  induction hf with
  | const r => exact .const r
  | coord i => exact hc i
  | add _ _ a b => exact a.add b
  | mul _ _ a b => exact a.mul b

/-- A polynomial supported in the given set. -/
def Supported (U : Set Space) (f : Space → ℝ) :=
  Poly f ∧ ∀ x, x ∉ U → f x = 0

/-- A high-coordinate polynomial supported in U and taking value one on a
finite block of ones. -/
def High (U : Set Space) (N : ℕ) : Prop :=
  ∃ f : Space → ℝ, Supported U f ∧
    (∀ x y, (∀ i ≥ N, x.coord i = y.coord i) → f x = f y) ∧
    ∃ M : ℕ, ∀ x, (∀ i ≥ N, i < M → x.coord i = 1) → f x = 1

private theorem Supported.mul {U V : Set Space} {f g : Space → ℝ}
    (hf : Supported U f) (hg : Supported V g) : Supported (U ∩ V) (fun x ↦ f x * g x) := by
  refine ⟨hf.1.mul hg.1, fun x hx ↦ ?_⟩
  dsimp only
  by_cases hu : x ∈ U
  · rw [hg.2 x (fun hv ↦ hx ⟨hu, hv⟩), mul_zero]
  rw [hf.2 _ hu, zero_mul]

private theorem Supported.mono {U V : Set Space} {f : Space → ℝ}
    (hf : Supported U f) (h : U ⊆ V) : Supported V f :=
  ⟨hf.1, fun x hx ↦ hf.2 x (fun hh ↦ hx (h hh))⟩

instance : TopologicalSpace Space where
  IsOpen U := (∀ x ∈ U, ∃ f, Supported U f ∧ f x = 1) ∧ (U.Nonempty → ∀ N, High U N)
  isOpen_univ := by
    have h : Supported univ (fun _ ↦ 1) := ⟨.const 1, fun _ hx ↦ (hx trivial).elim⟩
    exact ⟨fun _ _ ↦ ⟨_, h, rfl⟩, fun _ _ ↦ ⟨_, h, fun _ _ _ ↦ rfl, 0, fun _ _ ↦ rfl⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro x hx
      obtain ⟨f, hf, he⟩ := hu.1 x hx.1
      obtain ⟨g, hg, hg'⟩ := hv.1 x hx.2
      exact ⟨_, hf.mul hg, by simp [he, hg']⟩
    intro h N
    obtain ⟨f, hf, he, m, hm⟩ := hu.2 (h.mono inter_subset_left) N
    obtain ⟨g, hg, hg', n, hn⟩ := hv.2 (h.mono inter_subset_right) N
    refine ⟨_, hf.mul hg, fun x y h ↦ by rw [he x y h, hg' x y h], max m n, fun x h ↦ ?_⟩
    rw [hm x (fun i hi hi' ↦ h i hi (by omega)), hn x (fun i hi hi' ↦ h i hi (by omega)),
      one_mul]
  isOpen_sUnion S hs := by
    constructor
    · rintro x ⟨U, hu, hx⟩
      obtain ⟨f, hf, he⟩ := (hs U hu).1 x hx
      exact ⟨f, hf.mono (subset_sUnion_of_mem hu), he⟩
    rintro ⟨x, U, hu, hx⟩ N
    obtain ⟨f, hf, he⟩ := (hs U hu).2 ⟨x, hx⟩ N
    exact ⟨f, hf.mono (subset_sUnion_of_mem hu), he⟩

instance : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ⟨fun y hy ↦ ?_, fun _ N ↦ ?_⟩⟩
  · obtain ⟨i, hi⟩ := Function.ne_iff.mp (show y.coord ≠ x.coord from fun h ↦ hy (Space.ext h))
    let f (z : Space) := (z.coord i + -x.coord i) * (y.coord i - x.coord i)⁻¹
    have hf : Poly f := ((Poly.coord i).add (.const _)).mul (.const _)
    refine ⟨f, ⟨hf, fun z hz ↦ ?_⟩, ?_⟩
    · have he : z = x := not_not.mp hz
      simp [f, he]
    simpa [f, sub_eq_add_neg] using mul_inv_cancel₀ (sub_ne_zero.mpr hi)
  obtain ⟨n, hn⟩ := x.bound
  let i := max n N
  refine ⟨_, ⟨Poly.coord i, fun z hz ↦ ?_⟩, fun _ _ h ↦ h i (le_max_right _ _),
    i + 1, fun _ h ↦ h i (le_max_right _ _) (Nat.lt_succ_self _)⟩
  have he : z = x := not_not.mp hz
  exact he.symm ▸ hn i (le_max_left _ _)

private def shift (x v : Space) (t : ℝ) : Space where
  coord i := x.coord i + t * v.coord i
  bound := by
    obtain ⟨m, hm⟩ := x.bound
    obtain ⟨n, hn⟩ := v.bound
    refine ⟨max m n, fun i hi ↦ ?_⟩
    simp [hm i (by omega), hn i (by omega)]

private theorem continuous_shift {f : Space → ℝ} (hf : Poly f) (v : Space) (t : ℝ) :
    Continuous (fun x ↦ shift x v (t * f x)) := by
  let h := fun x ↦ shift x v (t * f x)
  have hp (i : ℕ) : Poly fun x ↦ (h x).coord i :=
    (Poly.coord i).add (((Poly.const t).mul hf).mul (.const _))
  apply continuous_def.mpr
  intro U hu
  constructor
  · intro x hx
    obtain ⟨g, hg, he⟩ := hu.1 (h x) hx
    exact ⟨_, ⟨hg.1.comp hp, fun y hy ↦ hg.2 (h y) hy⟩, he⟩
  rintro ⟨x, hx⟩ N
  obtain ⟨n, hn⟩ := v.bound
  obtain ⟨g, hg, he, M, hM⟩ := hu.2 ⟨h x, hx⟩ (max n N)
  have he' (y : Space) : g y = g (h y) := he y (h y) (fun i hi ↦ by
    simp [h, shift, hn i (by omega)])
  refine ⟨g, ⟨hg.1, fun y hy ↦ (he' y).trans (hg.2 (h y) hy)⟩,
    fun y z heq ↦ he y z (fun i hi ↦ heq i (by omega)), M, fun y hy ↦ ?_⟩
  exact hM y (fun i hi ↦ hy i (by omega))

private def shear {f : Space → ℝ} (hf : Poly f) (v : Space)
    (hinv : ∀ x t, f (shift x v t) = f x) : Space ≃ₜ Space where
  toFun x := shift x v (1 * f x)
  invFun x := shift x v (-1 * f x)
  left_inv x := by
    dsimp only
    rw [hinv]
    ext i
    simp only [shift]
    ring
  right_inv x := by
    dsimp only
    rw [hinv]
    ext i
    simp only [shift]
    ring
  continuous_toFun := continuous_shift hf v 1
  continuous_invFun := continuous_shift hf v (-1)


/-- The subgroup supported in any nonempty open set is transitive there. -/
theorem move {U : Set Space} (hu : IsOpen U) {a b : Space} (ha : a ∈ U) (hb : b ∈ U) :
    ∃ h : Space ≃ₜ Space, h a = b ∧ ∀ x, x ∉ U → h x = x := by
  obtain ⟨f, hf, hfa⟩ := hu.1 a ha
  obtain ⟨g, hg, hgb⟩ := hu.1 b hb
  obtain ⟨m, hm⟩ := hf.1.bound
  obtain ⟨n, hn⟩ := hg.1.bound
  obtain ⟨r, hr⟩ := a.bound
  obtain ⟨s, hs⟩ := b.bound
  let N := max (max m n) (max r s)
  obtain ⟨k, hk, hdep, M, hblock⟩ := hu.2 ⟨a, ha⟩ N
  let w : Space := ⟨fun i ↦ if N ≤ i ∧ i < M then 1 else 0, M, fun i hi ↦ by
    simp [not_lt.mpr hi]⟩
  let d : Space := ⟨fun i ↦ b.coord i - a.coord i, N, fun i hi ↦ by
    simp [hr i (by omega), hs i (by omega)]⟩
  have hi (x t) : f (shift x w t) = f x :=
    hm _ _ fun i hi ↦ by simp [shift, w, show ¬ N ≤ i by omega]
  have hj (x t) : g (shift x w t) = g x :=
    hn _ _ fun i hi ↦ by simp [shift, w, show ¬ N ≤ i by omega]
  have hl (x t) : k (shift x d t) = k x :=
    hdep _ _ fun i hi ↦ by simp [shift, d, hr i (by omega), hs i (by omega)]
  let F := shear hf.1 w hi
  let G := shear hg.1 w hj
  let K := shear hk.1 d hl
  have hka : k (F a) = 1 := by
    apply hblock
    intro i hin him
    change (shift a w (1 * f a)).coord i = 1
    simp [shift, w, hr i (by omega), hfa, hin, him]
  have he : K (F a) = G b := by
    change shift (F a) d (1 * k (F a)) = shift b w (1 * g b)
    rw [hka, hgb]
    change shift (shift a w (1 * f a)) d (1 * 1) = _
    ext i
    simp [shift, d, hfa]
    ring
  refine ⟨(F.trans K).trans G.symm, G.symm_apply_eq.mpr he, ?_⟩
  intro x hx
  have hF : F x = x := by
    change shift x w (1 * f x) = x
    ext i
    simp [shift, hf.2 x hx]
  have hG : G x = x := by
    change shift x w (1 * g x) = x
    ext i
    simp [shift, hg.2 x hx]
  have hK : K x = x := by
    change shift x d (1 * k x) = x
    ext i
    simp [shift, hk.2 x hx]
  exact G.symm_apply_eq.mpr (show K (F x) = G x by rw [hF, hG, hK])

/-- The open sets themselves give the required basis. -/
theorem slh : StronglyLocallyHomogeneousSpace Space :=
  ⟨fun _ U hu hx ↦ ⟨U, hu, hx, Subset.rfl, fun _ ha _ hb ↦ move hu ha hb⟩⟩

/-- The first coordinate axis. -/
def line (t : ℝ) : Space := ⟨fun i ↦ if i = 0 then t else 0, 1,
  fun i hi ↦ by simp [show i ≠ 0 by omega]⟩

/-- A sequence with a perturbation in each odd coordinate. -/
def seq (n : ℕ) : Space := ⟨fun i ↦ if i = 2 * n + 1 then 1 else (line n).coord i,
  2 * n + 2, fun i hi ↦ by
    simp [line, show i ≠ 2 * n + 1 by omega, show i ≠ 0 by omega]⟩

private theorem distinct : line 0 ≠ line 1 := by
  intro he
  have := congrArg (fun x ↦ x.coord 0) he
  simp [line] at this

instance : Nontrivial Space := ⟨_, _, distinct⟩

private theorem Poly.restrict {f : Space → ℝ} (hf : Poly f) :
    ∃ p : Polynomial ℝ, ∀ t, f (line t) = p.eval t := by
  induction hf with
  | const r => exact ⟨Polynomial.C r, fun _ ↦ by simp⟩
  | coord i =>
    by_cases h : i = 0
    · exact ⟨Polynomial.X, fun _ ↦ by simp [line, h]⟩
    exact ⟨0, fun _ ↦ by simp [line, h]⟩
  | add _ _ ih ig =>
    obtain ⟨p, hp⟩ := ih
    obtain ⟨q, hq⟩ := ig
    exact ⟨p + q, fun t ↦ by simp [hp, hq]⟩
  | mul _ _ ih ig =>
    obtain ⟨p, hp⟩ := ih
    obtain ⟨q, hq⟩ := ig
    exact ⟨p * q, fun t ↦ by simp [hp, hq]⟩

/-- All points of the line are limits of the sequence. -/
theorem tendsto_seq (t : ℝ) : Tendsto seq atTop (𝓝 (line t)) := by
  refine tendsto_def.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp hu
  obtain ⟨f, hf, he⟩ := ho.1 _ ht
  obtain ⟨p, hp⟩ := hf.1.restrict
  have hn : p ≠ 0 := by
    intro h
    rw [hp t, h] at he
    simp at he
  obtain ⟨N, hN⟩ := hf.1.bound
  have hs : {n : ℕ | p.IsRoot (n : ℝ)}.Finite :=
    (Polynomial.finite_setOfPred_isRoot hn).preimage Nat.cast_injective.injOn
  obtain ⟨m, hm⟩ := hs.bddAbove
  refine eventually_atTop.mpr ⟨max N (m + 1), fun n hn ↦ hv ?_⟩
  by_contra h
  have he' := hf.2 (seq n) h
  rw [hN (seq n) (line n) (fun i hi ↦ by simp [seq, show i ≠ 2 * n + 1 by omega]),
    hp] at he'
  exact (show m < n by omega).not_ge (hm (show n ∈ {n : ℕ | p.IsRoot (n : ℝ)} from he'))

private def indices (n : ℕ) := insert (2 * n + 1) (range fun k : ℕ ↦ 2 * k + 2)

private def patch (n : ℕ) := {x : Space | ∃ i ∈ indices n, x.coord i ≠ 0}

private theorem patch_open (n : ℕ) : IsOpen (patch n) := by
  have aux (i : ℕ) (hi : i ∈ indices n) : Supported (patch n) fun x ↦ x.coord i :=
    ⟨Poly.coord i, fun x hx ↦ by_contra fun h ↦ hx ⟨i, hi, h⟩⟩
  constructor
  · rintro x ⟨i, hi, hh⟩
    refine ⟨fun y ↦ y.coord i * (x.coord i)⁻¹,
      ⟨(Poly.coord i).mul (.const _), fun y hy ↦ ?_⟩, mul_inv_cancel₀ hh⟩
    exact mul_eq_zero_of_left ((aux i hi).2 _ hy) _
  intro _ N
  refine ⟨_, aux (2 * N + 2) (Or.inr (mem_range_self N)), fun _ _ h ↦ h _ (by omega),
    2 * N + 3, fun _ h ↦ h _ (by omega) (by omega)⟩

private theorem patch_iff (n m : ℕ) : seq m ∈ patch n ↔ n = m := by
  constructor
  · rintro ⟨i, hi, hh⟩
    rcases hi with rfl | ⟨k, rfl⟩
    · by_contra h
      exact hh (by simp [seq, line, h])
    exact (hh (by simp [seq, line, show 2 * k + 2 ≠ 2 * m + 1 by omega])).elim
  rintro rfl
  exact ⟨_, mem_insert _ _, by simp [seq]⟩

/-- The unused positive even coordinates permit isolation of each term in the range. -/
theorem discrete : IsDiscrete (range seq) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  refine ⟨_, patch_open n, ?_⟩
  ext x
  constructor
  · rintro ⟨h, ⟨m, rfl⟩⟩
    exact congrArg seq ((patch_iff n m).mp h).symm
  rintro (rfl : x = seq n)
  exact ⟨(patch_iff n n).mpr rfl, mem_range_self n⟩

open CoherentTotallyDisconnected in
/-- Two compact saturated sets with noncompact intersection. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro h
  have hc := h.isCompact_inter _ _ (tendsto_seq 0).isCompact_insert_range
    (isSaturated_of_t1 _) (tendsto_seq 1).isCompact_insert_range (isSaturated_of_t1 _)
  have he : insert (line 0) (range seq) ∩ insert (line 1) (range seq) = range seq := by
    ext y
    constructor
    · rintro ⟨rfl | h, hy | h'⟩
      · exact (distinct hy).elim
      · exact h'
      · exact h
      · exact h
    exact fun hy ↦ ⟨Or.inr hy, Or.inr hy⟩
  rw [he] at hc
  have hi : Function.Injective seq := fun n m he ↦ (patch_iff n m).mp
    (he ▸ (patch_iff n n).mpr rfl)
  exact infinite_range_of_injective hi (hc.finite discrete)

end TopologyByExample.PolynomialShears
