/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Theorems.LeafBundle020

/-!
# The square of a free topological group is a retract of the group

Let `F(X)` be the free topological group of a nonempty Tychonoff space `X`, fix `a ∈ X`, and let
`D` be the clopen kernel of the degree homomorphism to the integers. A shift of the product
`H ^ ℤ` gives a semidirect product with `ℤ`, and the universal property of `F(X)` for it shows
that a sequence of continuous maps `f n : X → H` with `f n a = 1` corresponds to a unique
continuous homomorphism `D → H` with `a ^ n * x * a ^ (-n - 1) ↦ f n x`. Splitting the integers
into even and odd numbers one obtains a retraction of `D` onto a copy of `D × D`. Hence
`F(X) × F(X)` is homeomorphic to a closed subspace of `F(X)` that is a retract.

So sequentiality, countable tightness, countable cellularity, normality and paracompactness pass
from `F(X)` to its square. This proves TBE-OP-2806, TBE-OP-2370, TBE-OP-2369, TBE-OP-2371 and
TBE-OP-2372, which are the parts of Open Problem 7.1.9 of A. V. Arhangel'skii and M. G. Tkachenko,
*Topological Groups and Related Structures* (2008).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open scoped Cardinal
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.FreeSquare

/-! ### The shift extension -/

/-- The extension of `H ^ ℤ` by the shift. -/
private def Sh (H : Type) : Type := (ℤ → H) × ℤ

section Shift

variable {H : Type} [Group H]

private instance : Group (Sh H) where
  mul p q := (fun i ↦ p.1 i * q.1 (i + p.2), p.2 + q.2)
  one := (fun _ ↦ 1, 0)
  inv p := (fun i ↦ (p.1 (i - p.2))⁻¹, -p.2)
  mul_assoc p q r := Prod.ext (funext fun i ↦ by
    change p.1 i * q.1 (i + p.2) * r.1 (i + (p.2 + q.2))
      = p.1 i * (q.1 (i + p.2) * r.1 (i + p.2 + q.2))
    rw [mul_assoc, add_assoc]) (add_assoc _ _ _)
  one_mul p := Prod.ext (funext fun i ↦ by
    change 1 * p.1 (i + 0) = p.1 i
    rw [one_mul, add_zero]) (zero_add _)
  mul_one p := Prod.ext (funext fun i ↦ mul_one _) (add_zero _)
  inv_mul_cancel p := Prod.ext (funext fun i ↦ by
    change (p.1 (i - p.2))⁻¹ * p.1 (i + -p.2) = 1
    rw [← sub_eq_add_neg, inv_mul_cancel]) (neg_add_cancel _)

private theorem mul_fst (p q : Sh H) (i : ℤ) : (p * q).1 i = p.1 i * q.1 (i + p.2) := rfl

private theorem mul_snd (p q : Sh H) : (p * q).2 = p.2 + q.2 := rfl

/-- The projection to the integers. -/
private def toInt : Sh H →* Multiplicative ℤ where
  toFun p := Multiplicative.ofAdd p.2
  map_one' := rfl
  map_mul' _ _ := rfl

variable [TopologicalSpace H]

private instance : TopologicalSpace (Sh H) := inferInstanceAs (TopologicalSpace ((ℤ → H) × ℤ))

private instance [T2Space H] : T2Space (Sh H) := inferInstanceAs (T2Space ((ℤ → H) × ℤ))

private theorem continuous_toInt : Continuous (toInt : Sh H →* Multiplicative ℤ) :=
  (continuous_snd : Continuous (Prod.snd : (ℤ → H) × ℤ → ℤ))

omit [Group H] in
private theorem continuous_shift (i : ℤ) : Continuous fun p : (ℤ → H) × ℤ ↦ p.1 (i + p.2) :=
  continuous_prod_of_discrete_right.2 fun m ↦ continuous_apply (i + m)

private instance [IsTopologicalGroup H] : IsTopologicalGroup (Sh H) where
  continuous_mul := by
    have h : Continuous fun p : ((ℤ → H) × ℤ) × ((ℤ → H) × ℤ) ↦
        ((fun i ↦ p.1.1 i * p.2.1 (i + p.1.2), p.1.2 + p.2.2) : (ℤ → H) × ℤ) := by
      refine (continuous_pi fun i ↦ ?_).prodMk
        ((continuous_snd.comp continuous_fst).add (continuous_snd.comp continuous_snd))
      exact ((continuous_apply i).comp (continuous_fst.comp continuous_fst)).mul
        ((continuous_shift i).comp ((continuous_fst.comp continuous_snd).prodMk
          (continuous_snd.comp continuous_fst)))
    exact h
  continuous_inv := by
    have h : Continuous fun p : (ℤ → H) × ℤ ↦
        ((fun i ↦ (p.1 (i - p.2))⁻¹, -p.2) : (ℤ → H) × ℤ) := by
      refine (continuous_pi fun i ↦ ?_).prodMk continuous_snd.neg
      simp only [sub_eq_add_neg]
      exact ((continuous_shift i).comp (continuous_fst.prodMk continuous_snd.neg)).inv
    exact h

end Shift

/-! ### Homomorphisms on the kernel of the degree -/

section Free

variable {X G : Type} [TopologicalSpace X] [Group G] [TopologicalSpace G] {ι : X → G}

/-- The universal property without uniqueness. -/
private theorem exists_lift (hι : IsMarkovFreeTopGroup X G ι) {H : Type} [Group H]
    [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H] {f : X → H} (hf : Continuous f) :
    ∃ φ : G →* H, Continuous φ ∧ ∀ x, φ (ι x) = f x :=
  (hι.2.2.2 H inferInstance inferInstance f hf).exists

private theorem lift_unique (hι : IsMarkovFreeTopGroup X G ι) {H : Type} [Group H]
    [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H] {φ ψ : G →* H} (hφ : Continuous φ)
    (hψ : Continuous ψ) (h : ∀ x, φ (ι x) = ψ (ι x)) : φ = ψ :=
  (hι.2.2.2 H inferInstance inferInstance (fun x ↦ ψ (ι x))
    (hψ.comp hι.2.2.1.continuous)).unique ⟨hφ, h⟩ ⟨hψ, fun _ ↦ rfl⟩

/-- A degree homomorphism. -/
private def IsDegree (ι : X → G) (deg : G →* Multiplicative ℤ) : Prop :=
  Continuous deg ∧ ∀ x, deg (ι x) = Multiplicative.ofAdd 1

variable {deg : G →* Multiplicative ℤ}

omit [TopologicalSpace X] in
private theorem deg_pow (hd : IsDegree ι deg) (x : X) (n : ℤ) :
    deg (ι x ^ n) = Multiplicative.ofAdd n := by
  rw [map_zpow, hd.2, ← ofAdd_zsmul, smul_eq_mul, mul_one]

/-- The generators of the kernel. -/
private def el (hd : IsDegree ι deg) (a : X) (n : ℤ) (x : X) : deg.ker :=
  ⟨ι a ^ n * ι x * ι a ^ (-(n + 1)), by
    rw [MonoidHom.mem_ker, map_mul, map_mul, deg_pow hd, deg_pow hd, hd.2, ← ofAdd_add,
      ← ofAdd_add, add_neg_cancel]
    rfl⟩

omit [TopologicalSpace X] in
private theorem el_self (hd : IsDegree ι deg) (a : X) (n : ℤ) : el hd a n a = 1 := by
  refine Subtype.ext ?_
  change ι a ^ n * ι a * ι a ^ (-(n + 1)) = 1
  rw [← zpow_add_one, ← zpow_add, add_neg_cancel, zpow_zero]

private theorem continuous_el (hι : IsMarkovFreeTopGroup X G ι) (hd : IsDegree ι deg) (a : X)
    (n : ℤ) : Continuous (el hd a n) := by
  have := hι.1
  exact ((continuous_const.mul hι.2.2.1.continuous).mul continuous_const).subtype_mk _

/-- **Homomorphisms on the kernel.** -/
private theorem exists_hom (hι : IsMarkovFreeTopGroup X G ι) (hd : IsDegree ι deg) (a : X)
    {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]
    (f : ℤ → X → H) (hf : ∀ n, Continuous (f n)) (hfa : ∀ n, f n a = 1) :
    ∃ Φ : deg.ker →* H, Continuous Φ ∧ ∀ n x, Φ (el hd a n x) = f n x := by
  let b : X → Sh H := fun x ↦ ((fun n ↦ f n x, 1) : (ℤ → H) × ℤ)
  have hb : Continuous b := by
    have h : Continuous fun x ↦ ((fun n ↦ f n x, 1) : (ℤ → H) × ℤ) :=
      (continuous_pi hf).prodMk continuous_const
    exact h
  obtain ⟨B, hBc, hB⟩ := exists_lift hι hb
  have hsnd (g : G) : (B g).2 = (deg g).toAdd := by
    have : toInt.comp B = deg := lift_unique hι (continuous_toInt.comp hBc) hd.1 fun x ↦ by
      rw [hd.2, MonoidHom.comp_apply, hB]
      rfl
    exact congrArg Multiplicative.toAdd (DFunLike.congr_fun this g)
  have hker (g : deg.ker) : (B g.val).2 = 0 := by
    rw [hsnd, MonoidHom.mem_ker.1 g.property]
    rfl
  let sh : Multiplicative ℤ →* Sh H := {
    toFun := fun n ↦ ((fun _ ↦ 1, n.toAdd) : (ℤ → H) × ℤ)
    map_one' := rfl
    map_mul' := fun m n ↦ Prod.ext (funext fun _ ↦ (one_mul 1).symm) rfl }
  have hBa (n : ℤ) : B (ι a ^ n) = sh (Multiplicative.ofAdd n) := by
    have h1 : B (ι a) = sh (Multiplicative.ofAdd 1) := by
      rw [hB]
      exact Prod.ext (funext fun n ↦ hfa n) rfl
    rw [map_zpow, h1, ← map_zpow, ← ofAdd_zsmul, smul_eq_mul, mul_one]
  refine ⟨{ toFun := fun g ↦ (B g.val).1 0, map_one' := ?_, map_mul' := fun g h ↦ ?_ }, ?_,
    fun n x ↦ ?_⟩
  · rw [Subgroup.coe_one, map_one]
    rfl
  · rw [Subgroup.coe_mul, map_mul, mul_fst, hker, add_zero]
  · have h : Continuous fun p : (ℤ → H) × ℤ ↦ p.1 0 := (continuous_apply 0).comp continuous_fst
    exact h.comp (hBc.comp continuous_subtypeVal)
  · change (B (ι a ^ n * ι x * ι a ^ (-(n + 1)))).1 0 = f n x
    rw [map_mul, map_mul, hBa, hBa, hB, mul_fst, mul_fst]
    change 1 * f (0 + n) x * 1 = f n x
    rw [one_mul, mul_one, zero_add]

/-- **Uniqueness.** Continuous homomorphisms on the kernel are determined by the generators. -/
private theorem hom_ext (hι : IsMarkovFreeTopGroup X G ι) (hd : IsDegree ι deg) (a : X)
    {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]
    {Φ Ψ : deg.ker →* H} (hΦ : Continuous Φ) (hΨ : Continuous Ψ)
    (h : ∀ n x, Φ (el hd a n x) = Ψ (el hd a n x)) : Φ = Ψ := by
  have := hι.1
  have hmem (n : ℤ) (g : G) : ι a ^ n * g * ι a ^ (-(n + (deg g).toAdd)) ∈ deg.ker := by
    rw [MonoidHom.mem_ker, map_mul, map_mul, deg_pow hd, deg_pow hd]
    refine Multiplicative.toAdd.injective ?_
    change n + (deg g).toAdd + -(n + (deg g).toAdd) = 0
    exact add_neg_cancel _
  let q (n : ℤ) (g : G) : deg.ker := ⟨_, hmem n g⟩
  have hq (n : ℤ) : Continuous (q n) := by
    refine ((continuous_const.mul continuous_id).mul ?_).subtype_mk _
    exact (continuous_of_discreteTopology (f := fun m : Multiplicative ℤ ↦
      ι a ^ (-(n + m.toAdd)))).comp hd.1
  have hqm (n : ℤ) (g k : G) : q n (g * k) = q n g * q (n + (deg g).toAdd) k := by
    refine Subtype.ext ?_
    change ι a ^ n * (g * k) * ι a ^ (-(n + (deg (g * k)).toAdd)) =
      ι a ^ n * g * ι a ^ (-(n + (deg g).toAdd)) *
        (ι a ^ (n + (deg g).toAdd) * k * ι a ^ (-(n + (deg g).toAdd + (deg k).toAdd)))
    rw [map_mul, toAdd_mul, ← add_assoc]
    simp only [zpow_neg, mul_assoc, inv_mul_cancel_left]
  have hom (Θ : deg.ker →* H) (hΘ : Continuous Θ) : ∃ T : G →* Sh H, Continuous T ∧
      ∀ g, T g = ((fun n ↦ Θ (q n g), (deg g).toAdd) : (ℤ → H) × ℤ) := by
    refine ⟨MonoidHom.mk' (fun g ↦ ((fun n ↦ Θ (q n g), (deg g).toAdd) : (ℤ → H) × ℤ))
      fun g k ↦ ?_, ?_, fun _ ↦ rfl⟩
    · refine Prod.ext (funext fun n ↦ ?_) (congrArg Multiplicative.toAdd (map_mul deg g k))
      change Θ (q n (g * k)) = Θ (q n g) * Θ (q (n + (deg g).toAdd) k)
      rw [hqm, map_mul]
    · have h : Continuous fun g ↦ ((fun n ↦ Θ (q n g), (deg g).toAdd) : (ℤ → H) × ℤ) :=
        (continuous_pi fun n ↦ hΘ.comp (hq n)).prodMk hd.1
      exact h
  obtain ⟨T, hT, hTq⟩ := hom Φ hΦ
  obtain ⟨T', hT', hTq'⟩ := hom Ψ hΨ
  have hqel (n : ℤ) (x : X) : q n (ι x) = el hd a n x := by
    refine Subtype.ext ?_
    change ι a ^ n * ι x * ι a ^ (-(n + (deg (ι x)).toAdd)) = ι a ^ n * ι x * ι a ^ (-(n + 1))
    rw [hd.2]
    rfl
  have hTT : T = T' := lift_unique hι hT hT' fun x ↦ by
    rw [hTq, hTq']
    refine Prod.ext (funext fun n ↦ ?_) rfl
    change Φ (q n (ι x)) = Ψ (q n (ι x))
    rw [hqel, h]
  refine MonoidHom.ext fun g ↦ ?_
  have hg : q 0 g.val = g := Subtype.ext (by
    change ι a ^ (0 : ℤ) * g.val * ι a ^ (-(0 + (deg g.val).toAdd)) = g.val
    rw [MonoidHom.mem_ker.1 g.property, toAdd_one, add_zero, neg_zero, zpow_zero, one_mul,
      mul_one])
  have h1 := congrArg (fun p : (ℤ → H) × ℤ ↦ p.1 0)
    ((hTq g.val).symm.trans ((DFunLike.congr_fun hTT g.val).trans (hTq' g.val)))
  change Φ (q 0 g.val) = Ψ (q 0 g.val) at h1
  rwa [hg] at h1

/-- The kernel of the degree contains its square as a retract. -/
private theorem kernel_square (hι : IsMarkovFreeTopGroup X G ι) (hd : IsDegree ι deg) (a : X) :
    ∃ (J : deg.ker × deg.ker → deg.ker) (P : deg.ker → deg.ker × deg.ker), Continuous J ∧
      Continuous P ∧ LeftInverse P J := by
  have := hι.1
  have := hι.2.1
  have hψ (k : ℤ) := exists_hom hι hd a (fun n x ↦ el hd a (2 * n + k) x)
    (fun n ↦ continuous_el hι hd a _) fun n ↦ el_self hd a _
  have hP (k : ℤ) := exists_hom hι hd a (fun m x ↦ if m % 2 = k then el hd a (m / 2) x else 1)
    (fun m ↦ by
      split_ifs
      · exact continuous_el hι hd a _
      · exact continuous_const) fun m ↦ by
      split_ifs
      · exact el_self hd a _
      · rfl
  choose ψ hψc hψe using hψ
  choose P hPc hPe using hP
  have h1 (k : ℤ) (hk : k = 0 ∨ k = 1) (u : deg.ker) : P k (ψ k u) = u := by
    have : (P k).comp (ψ k) = MonoidHom.id _ :=
      hom_ext hι hd a ((hPc k).comp (hψc k)) continuous_id fun n x ↦ by
        rw [MonoidHom.comp_apply, hψe, hPe, ite_eq_left (by omega), MonoidHom.id_apply,
          show (2 * n + k) / 2 = n by omega]
    exact DFunLike.congr_fun this u
  have h2 (k l : ℤ) (hk : k = 0 ∧ l = 1 ∨ k = 1 ∧ l = 0) (u : deg.ker) : P k (ψ l u) = 1 := by
    have : (P k).comp (ψ l) = 1 :=
      hom_ext hι hd a ((hPc k).comp (hψc l)) continuous_const fun n x ↦ by
        rw [MonoidHom.comp_apply, hψe, hPe, ite_eq_right (by omega), MonoidHom.one_apply]
    exact DFunLike.congr_fun this u
  refine ⟨fun p ↦ ψ 0 p.1 * ψ 1 p.2, fun g ↦ (P 0 g, P 1 g),
    ((hψc 0).comp continuous_fst).mul ((hψc 1).comp continuous_snd),
    (hPc 0).prodMk (hPc 1), fun p ↦ Prod.ext ?_ ?_⟩
  · change P 0 (ψ 0 p.1 * ψ 1 p.2) = p.1
    rw [map_mul, h1 0 (Or.inl rfl), h2 0 1 (Or.inl ⟨rfl, rfl⟩), mul_one]
  · change P 1 (ψ 0 p.1 * ψ 1 p.2) = p.2
    rw [map_mul, h1 1 (Or.inr rfl), h2 1 0 (Or.inr ⟨rfl, rfl⟩), one_mul]

/-- **Theorem.** The square of a free topological group is a retract of the group. -/
private theorem square (hι : IsMarkovFreeTopGroup X G ι) :
    ∃ (J : G × G → G) (P : G → G × G), Continuous J ∧ Continuous P ∧ LeftInverse P J := by
  have := hι.1
  have := hι.2.1
  rcases isEmpty_or_nonempty X with hX | ⟨⟨a⟩⟩
  · have h1 : MonoidHom.id G = 1 :=
      lift_unique hι continuous_id continuous_const fun x ↦ isEmptyElim x
    have h2 (g : G) : g = 1 := DFunLike.congr_fun h1 g
    exact ⟨Prod.fst, fun g ↦ (g, g), continuous_fst, continuous_id.prodMk continuous_id,
      fun p ↦ Prod.ext rfl ((h2 p.1).trans (h2 p.2).symm)⟩
  obtain ⟨deg, hd⟩ : ∃ deg : G →* Multiplicative ℤ, IsDegree ι deg := by
    obtain ⟨deg, h1, h2⟩ := exists_lift hι
      (continuous_const : Continuous fun _ : X ↦ Multiplicative.ofAdd (1 : ℤ))
    exact ⟨deg, h1, h2⟩
  obtain ⟨J, P, hJ, hP, hPJ⟩ := kernel_square hι hd a
  have hmem (g : G) : g * ι a ^ (-(deg g).toAdd) ∈ deg.ker := by
    rw [MonoidHom.mem_ker, map_mul, deg_pow hd]
    exact Multiplicative.toAdd.injective (add_neg_cancel _)
  let κ : G → deg.ker := fun g ↦ ⟨_, hmem g⟩
  have hκ : Continuous κ := by
    refine (continuous_id.mul ?_).subtype_mk _
    exact (continuous_of_discreteTopology (f := fun m : Multiplicative ℤ ↦
      ι a ^ (-m.toAdd))).comp hd.1
  let mk : deg.ker × ℤ → G := fun p ↦ p.1.val * ι a ^ p.2
  have hmk : Continuous mk := (continuous_subtypeVal.comp continuous_fst).mul
    ((continuous_of_discreteTopology (f := fun m : ℤ ↦ ι a ^ m)).comp continuous_snd)
  have hdeg : Continuous fun g ↦ (deg g).toAdd := hd.1
  have h1 (p : deg.ker × ℤ) : (deg (mk p)).toAdd = p.2 := by
    change (deg (p.1.val * ι a ^ p.2)).toAdd = p.2
    rw [map_mul, deg_pow hd, MonoidHom.mem_ker.1 p.1.property, one_mul, toAdd_ofAdd]
  have h2 (p : deg.ker × ℤ) : κ (mk p) = p.1 := by
    refine Subtype.ext ?_
    change p.1.val * ι a ^ p.2 * ι a ^ (-(deg (mk p)).toAdd) = p.1.val
    rw [h1, mul_assoc, ← zpow_add, add_neg_cancel, zpow_zero, mul_one]
  have h3 (g : G) : mk (κ g, (deg g).toAdd) = g := by
    change g * ι a ^ (-(deg g).toAdd) * ι a ^ (deg g).toAdd = g
    rw [mul_assoc, ← zpow_add, neg_add_cancel, zpow_zero, mul_one]
  obtain ⟨e⟩ : Nonempty (ℤ × ℤ ≃ ℤ) := nonempty_equiv_of_countable
  have h4 {Z : Type} [TopologicalSpace Z] {u : Z → deg.ker} {n : Z → ℤ} (hu : Continuous u)
      (hn : Continuous n) : Continuous fun z ↦ mk (u z, n z) := hmk.comp (hu.prodMk hn)
  refine ⟨fun p ↦ mk (J (κ p.1, κ p.2), e ((deg p.1).toAdd, (deg p.2).toAdd)),
    fun g ↦ (mk ((P (κ g)).1, (e.symm (deg g).toAdd).1),
      mk ((P (κ g)).2, (e.symm (deg g).toAdd).2)),
    ?_, ?_, fun p ↦ ?_⟩
  · refine h4 (hJ.comp ((hκ.comp continuous_fst).prodMk (hκ.comp continuous_snd))) ?_
    exact (continuous_of_discreteTopology (f := e)).comp
      ((hdeg.comp continuous_fst).prodMk (hdeg.comp continuous_snd))
  · have h5 : Continuous fun g ↦ e.symm (deg g).toAdd :=
      (continuous_of_discreteTopology (f := e.symm)).comp hdeg
    exact (h4 (continuous_fst.comp (hP.comp hκ)) (continuous_fst.comp h5)).prodMk
      (h4 (continuous_snd.comp (hP.comp hκ)) (continuous_snd.comp h5))
  · simp only [h1, h2, hPJ (κ p.1, κ p.2), Equiv.symm_apply_apply, h3]

end Free

/-- Countable cellularity passes to continuous images. -/
private theorem cellularity_of_surjective {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (hf : Continuous f) (hs : Surjective f) (h : topCellularity Y ≤ ℵ₀) :
    topCellularity Z ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, ho, hd, rfl⟩
  have hinj : InjOn (preimage f) 𝒰 := fun U _ V _ h ↦ hs.preimage_injective h
  refine le_trans ?_ h
  rw [← Cardinal.mk_image_eq_of_injOn _ _ hinj]
  refine le_csSup ⟨2 ^ #Y, ?_⟩ ⟨preimage f '' 𝒰, ?_, ?_, rfl⟩
  · rintro _ ⟨𝒱, -, -, rfl⟩
    exact (Cardinal.mk_set_le 𝒱).trans Cardinal.mk_set.le
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨(ho U hU).1.preimage hf, (ho U hU).2.preimage hs⟩
  · rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ hne
    exact (hd hU hV fun h ↦ hne (congrArg _ h)).preimage f

/-- **TBE-OP-2369** is true: countable cellularity of a free topological group passes to its
square. -/
public theorem op2369 : FreeGroupCountableCellularitySquareCountableCellularity := by
  intro X G _ _ _ ι _ hι h
  obtain ⟨J, P, -, hP, hPJ⟩ := square hι
  exact cellularity_of_surjective hP hPJ.surjective h

/-- **TBE-OP-2370** is true: countable tightness of a free topological group passes to its
square. -/
public theorem op2370 : FreeGroupCountablyTightSquareCountablyTight := by
  intro X G _ _ _ ι _ hι h
  obtain ⟨J, P, hJ, hP, hPJ⟩ := square hι
  have := hι.2.1
  exact SatV3.countablyTightSpace_of_isEmbedding (hPJ.isClosedEmbedding hP hJ).isEmbedding

/-- **TBE-OP-2371** is true: normality of a free topological group passes to its square. -/
public theorem op2371 : FreeGroupNormalSquareNormal := by
  intro X G _ _ _ ι _ hι h
  obtain ⟨J, P, hJ, hP, hPJ⟩ := square hι
  have := hι.2.1
  exact (hPJ.isClosedEmbedding hP hJ).normalSpace

/-- **TBE-OP-2372** is true: paracompactness of a free topological group passes to its square. -/
public theorem op2372 : FreeGroupParacompactSquareParacompact := by
  intro X G _ _ _ ι _ hι h
  obtain ⟨J, P, hJ, hP, hPJ⟩ := square hι
  have := hι.2.1
  exact (hPJ.isClosedEmbedding hP hJ).paracompactSpace

/-- **TBE-OP-2806** is true: sequentiality of a free topological group passes to its square. -/
public theorem op2806 : FreeGroupSequentialSquareSequential := by
  intro X G _ _ _ ι _ hι h
  obtain ⟨J, P, hJ, hP, hPJ⟩ := square hι
  exact (IsQuotientMap.of_inverse hJ hP hPJ).sequentialSpace

end TopologyByExample.OpenProblems.Resolved.FreeSquare
