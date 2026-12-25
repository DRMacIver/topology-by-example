/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Resolved.DualGroups
import TopologyByExample.Theorems.AlmostDisjointnessPrinciples
import Mathlib.Algebra.Module.CharacterModule
import Mathlib.Algebra.EuclideanDomain.Int
import Mathlib.Analysis.Real.Cardinality
import Mathlib.LinearAlgebra.FreeModule.PID
import Mathlib.RingTheory.Artinian.Module
import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.Topology.Covering.AddCircle
import Mathlib.Topology.Homotopy.Lifting

/-!
# A dyadic, locally connected space which is not locally path connected (TBE-OP-10843)

The space is the dual group of the discrete group `A = ℤ^ℕ` of all integer sequences. It is
connected and dyadic since `A` is torsion-free. It is locally connected since every finite subset of
`A` lies in a finitely generated subgroup with torsion-free quotient.

If the dual were locally path connected, it would be path connected. A path from the trivial
character to a character `χ` lifts, coordinate by coordinate, along the covering `ℝ → ℝ / ℤ`, and
the end point of the lift is a homomorphism `A → ℝ` which lifts `χ`. We show that some character
has no such lift. Take continuum many almost disjoint sets of integers `b x`. For every set `S` of
indices there is a rational linear functional on the rational sequences which vanishes on the
finitely supported ones and takes the value `1` or `0` at the sequence of factorials supported on
`b x`, according to whether `x ∈ S`. Compose it with a fixed character `η` of `ℚ`. Since there are
more sets `S` than real sequences, two of the lifts would agree at all unit vectors. Comparing them
gives a real number `r` with `η (1 / N) = r / N` modulo `1` for all `N`, and this fails for a
suitable `η`.

These are classical facts about the duals of discrete groups (Pontryagin, Dixmier).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology Cardinal
open scoped unitInterval Nat

namespace TopologyByExample.OpenProblems.Resolved.DualNotPathConnected

open DualGroups

/-! ### Lifting along paths -/

/-- In a path connected dual, every character comes from a real homomorphism. -/
theorem exists_lift {A : Type} [AddCommGroup A] [PathConnectedSpace (dual A)] (χ : dual A) :
    ∃ f : A →+ ℝ, ∀ a, ((f a : ℝ) : Circ) = χ.val a := by
  have cov : IsCoveringMap ((↑) : ℝ → Circ) := AddCircle.isCoveringMap_coe 1
  let γ : Path 0 χ := PathConnectedSpace.somePath 0 χ
  let p (a : A) : C(I, Circ) := ⟨fun t ↦ (γ t).val a, (continuous_eval a).comp γ.continuous⟩
  have hp (a : A) : p a 0 = ((0 : ℝ) : Circ) := by
    change (γ 0).val a = _
    rw [γ.source]
    rfl
  let l (a : A) : C(I, ℝ) := cov.liftPath (p a) 0 (hp a)
  have hl (a : A) (t : I) : ((l a t : ℝ) : Circ) = (γ t).val a :=
    congrFun (cov.liftPath_lifts (p a) 0 (hp a)) t
  have hl0 (a : A) : l a 0 = 0 := cov.liftPath_zero (p a) 0 (hp a)
  have hadd (a b : A) : l (a + b) = l a + l b := by
    refine ((cov.eq_liftPath_iff' (hp (a + b))).mpr ⟨funext fun t ↦ ?_, ?_⟩).symm
    · change ((l a t + l b t : ℝ) : Circ) = (γ t).val (a + b)
      rw [(γ t).property, ← hl, ← hl]
      exact QuotientAddGroup.mk_add _ _ _
    · change l a 0 + l b 0 = 0
      rw [hl0, hl0, add_zero]
  refine ⟨AddMonoidHom.mk' (fun a ↦ l a 1) fun a b ↦ by rw [hadd]; rfl, fun a ↦ ?_⟩
  change ((l a 1 : ℝ) : Circ) = χ.val a
  rw [hl, γ.target]

/-! ### The group of integer sequences -/

/-- The inclusion of the integer sequences in the rational sequences. -/
def cast : (ℕ → ℤ) →+ (ℕ → ℚ) where
  toFun a n := a n
  map_zero' := funext fun _ ↦ Int.cast_zero
  map_add' _ _ := funext fun _ ↦ Int.cast_add _ _

theorem cast_injective : Function.Injective cast :=
  fun _ _ h ↦ funext fun n ↦ Int.cast_injective (congrFun h n)

/-- On a finite-dimensional space of sequences, finitely many coordinates determine a sequence. -/
theorem exists_coordinates (V : Submodule ℚ (ℕ → ℚ)) [FiniteDimensional ℚ V] :
    ∃ m, ∀ v ∈ V, (∀ n < m, v n = 0) → v = 0 := by
  let K (m : ℕ) : Submodule ℚ V :=
    { carrier := {v | ∀ n < m, v.val n = 0}
      zero_mem' _ _ := rfl
      add_mem' {v w} hv hw n hn := by
        change v.val n + w.val n = 0
        rw [hv n hn, hw n hn, add_zero]
      smul_mem' c v hv n hn := by
        change c * v.val n = 0
        rw [hv n hn, mul_zero] }
  obtain ⟨m, hm⟩ := IsArtinian.monotone_stabilizes (R := ℚ) (M := V)
    ⟨fun m ↦ OrderDual.toDual (K m), fun m m' h v hv n hn ↦ hv n (hn.trans_le h)⟩
  refine ⟨m, fun v hv h ↦ funext fun n ↦ ?_⟩
  have h1 : K m = K (max m (n + 1)) := hm _ (le_max_left _ _)
  have h2 : (⟨v, hv⟩ : V) ∈ K m := h
  rw [h1] at h2
  exact h2 n (lt_max_of_lt_right n.lt_succ_self)

theorem exists_pure (F : Set (ℕ → ℤ)) (hF : F.Finite) : ∃ P : Submodule ℤ (ℕ → ℤ),
    F ⊆ P ∧ Module.Finite ℤ P ∧ Module.Free ℤ P ∧ Module.IsTorsionFree ℤ ((ℕ → ℤ) ⧸ P) := by
  let V : Submodule ℚ (ℕ → ℚ) := Submodule.span ℚ (cast '' F)
  have : FiniteDimensional ℚ V := FiniteDimensional.span_of_finite ℚ (hF.image _)
  let P : Submodule ℤ (ℕ → ℤ) := (V.restrictScalars ℤ).comap cast.toIntLinearMap
  have hP (a : ℕ → ℤ) : a ∈ P ↔ cast a ∈ V := Iff.rfl
  obtain ⟨m, hm⟩ := exists_coordinates V
  let ρ : P →ₗ[ℤ] (Fin m → ℤ) :=
    { toFun a i := a.val i
      map_add' _ _ := rfl
      map_smul' _ _ := rfl }
  have hρ : Function.Injective ρ := by
    refine (injective_iff_map_eq_zero ρ).mpr fun a ha ↦ Subtype.ext (cast_injective ?_)
    refine (hm _ a.property fun n hn ↦ ?_).trans cast.map_zero.symm
    have h1 : a.val n = 0 := congrFun ha ⟨n, hn⟩
    change ((a.val n : ℤ) : ℚ) = 0
    rw [h1, Int.cast_zero]
  have hfin : Module.Finite ℤ P := Module.Finite.of_injective ρ hρ
  refine ⟨P, fun a ha ↦ Submodule.subset_span (mem_image_of_mem _ ha), hfin, inferInstance, ?_⟩
  refine Module.isTorsionFree_iff_smul_eq_zero.mpr fun k q hq ↦ ?_
  obtain ⟨a, rfl⟩ := Submodule.Quotient.mk_surjective P q
  by_cases hk : k = 0
  · exact Or.inl hk
  refine Or.inr ((Submodule.Quotient.mk_eq_zero P).mpr ((hP a).mpr ?_))
  rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero, hP, map_zsmul,
    ← Int.cast_smul_eq_zsmul ℚ] at hq
  exact (V.smul_mem_iff (Int.cast_ne_zero.mpr hk)).mp hq

/-! ### A character without a lift -/

/-- A character of the rationals which is trivial at the powers of `1 / 3` but not at `1 / 2`. -/
theorem exists_character : ∃ η : ℚ →+ Circ, (∀ k : ℕ, η (1 / 3 ^ k) = 0) ∧ η (1 / 2) ≠ 0 := by
  let D : AddSubgroup ℚ :=
    { carrier := {q | ∃ (k : ℕ) (z : ℤ), 3 ^ k * q = z}
      zero_mem' := ⟨0, 0, by simp⟩
      add_mem' := by
        rintro a b ⟨k, z, h⟩ ⟨l, w, h'⟩
        refine ⟨k + l, 3 ^ l * z + 3 ^ k * w, ?_⟩
        push_cast
        rw [← h, ← h']
        ring
      neg_mem' := by
        rintro a ⟨k, z, h⟩
        refine ⟨k, -z, ?_⟩
        push_cast
        rw [← h]
        ring }
  have h2 : (QuotientAddGroup.mk (1 / 2 : ℚ) : ℚ ⧸ D) ≠ 0 := by
    rw [Ne, QuotientAddGroup.eq_zero_iff]
    rintro ⟨k, z, h⟩
    have h1 : (3 : ℤ) ^ k = 2 * z := by
      have : (3 : ℚ) ^ k = 2 * z := by rw [← h]; ring
      exact_mod_cast this
    have h3 : Odd ((3 : ℤ) ^ k) := Odd.pow (by decide)
    exact (Int.not_even_iff_odd.mpr h3) (h1 ▸ even_two_mul z)
  obtain ⟨c, hc⟩ := CharacterModule.exists_character_apply_ne_zero_of_ne_zero h2
  let j : AddCircle (1 : ℚ) →+ Circ := QuotientAddGroup.map _ _ (Rat.castHom ℝ).toAddMonoidHom (by
    rintro _ ⟨n, rfl⟩
    exact ⟨n, by simp⟩)
  have hj : ∀ u, j u = 0 → u = 0 := by
    intro u hu
    obtain ⟨q, rfl⟩ := QuotientAddGroup.mk_surjective u
    obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mp hu
    refine (AddCircle.coe_eq_zero_iff (1 : ℚ)).mpr ⟨n, ?_⟩
    have h1 : (n : ℝ) = (q : ℝ) := by simpa using hn
    have h3 : (n : ℚ) = q := by exact_mod_cast h1
    simpa using h3
  let c' : ℚ ⧸ D →+ AddCircle (1 : ℚ) := c
  refine ⟨j.comp (c'.comp (QuotientAddGroup.mk' D)), fun k ↦ ?_, fun h ↦ hc (hj _ h)⟩
  have h1 : QuotientAddGroup.mk' D (1 / 3 ^ k) = 0 :=
    (QuotientAddGroup.eq_zero_iff _).mpr ⟨k, 1, by field_simp; simp⟩
  rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, h1, map_zero, map_zero]

/-- Such a character is not given by a real number, even at the reciprocals of the factorials. -/
theorem not_real {η : ℚ →+ Circ} (h3 : ∀ k : ℕ, η (1 / 3 ^ k) = 0) (h2 : η (1 / 2) ≠ 0) (r : ℝ)
    (h : ∀ m : ℕ, η (1 / m !) = ((r / m ! : ℝ) : Circ)) : False := by
  have hN (N : ℕ) (h0 : N ≠ 0) : η (1 / N) = ((r / N : ℝ) : Circ) := by
    obtain ⟨c, hc⟩ := Nat.dvd_factorial (Nat.pos_of_ne_zero h0) le_rfl
    have hc0 : c ≠ 0 := by
      rintro rfl
      exact Nat.factorial_ne_zero N hc
    have h1 : (1 / N : ℚ) = c • (1 / N ! : ℚ) := by
      rw [hc, nsmul_eq_mul]
      push_cast
      field_simp
    have h4 : (r / N : ℝ) = c • (r / N ! : ℝ) := by
      rw [hc, nsmul_eq_mul]
      push_cast
      field_simp
    rw [h1, h4, map_nsmul, h]
    exact (QuotientAddGroup.mk_nsmul _ _ _).symm
  have hr : r = 0 := by
    obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt |r| (by norm_num : (1 : ℝ) < 3)
    have h1 := hN (3 ^ k) (by positivity)
    push_cast at h1
    rw [h3 k] at h1
    obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mp h1.symm
    have hn' : (n : ℝ) = r / 3 ^ k := by simpa using hn
    have h4 : |(n : ℝ)| < 1 := by
      rw [hn', abs_div, abs_of_pos (by positivity : (0 : ℝ) < 3 ^ k)]
      exact (div_lt_one (by positivity)).mpr hk
    have h5 : n = 0 := Int.abs_lt_one_iff.mp (by exact_mod_cast h4)
    rw [h5, Int.cast_zero] at hn'
    exact (div_eq_zero_iff.mp hn'.symm).resolve_right (by positivity)
  apply h2
  have h1 := hN 2 two_ne_zero
  rw [hr, zero_div] at h1
  exact_mod_cast h1

/-- The sequence of factorials supported on a set. -/
def fac (b : Set ℕ) (n : ℕ) : ℚ := by
  classical exact if n ∈ b then n ! else 0

theorem fac_of_mem {b : Set ℕ} {n : ℕ} (h : n ∈ b) : fac b n = n ! := ite_eq_left h
theorem fac_of_notMem {b : Set ℕ} {n : ℕ} (h : n ∉ b) : fac b n = 0 := ite_eq_right h

/-- The rational sequences with finite support. -/
def fin : Submodule ℚ (ℕ → ℚ) where
  carrier := {v | ∃ N, ∀ n, N ≤ n → v n = 0}
  zero_mem' := ⟨0, fun _ _ ↦ rfl⟩
  add_mem' := by
    rintro v w ⟨N, hN⟩ ⟨M, hM⟩
    refine ⟨max N M, fun n hn ↦ ?_⟩
    change v n + w n = 0
    rw [hN n (le_of_max_le_left hn), hM n (le_of_max_le_right hn), add_zero]
  smul_mem' := by
    rintro c v ⟨N, hN⟩
    refine ⟨N, fun n hn ↦ ?_⟩
    change c * v n = 0
    rw [hN n hn, mul_zero]

theorem linearIndependent_fac {ι : Type} {b : ι → Set ℕ} (hb : ∀ x, (b x).Infinite)
    (hd : ∀ x y, x ≠ y → (b x ∩ b y).Finite) :
    LinearIndependent ℚ fun x ↦ fin.mkQ (fac (b x)) := by
  classical
  refine linearIndependent_iff'.mpr fun s g hg i hi ↦ ?_
  have h1 : ∑ j ∈ s, g j • fac (b j) ∈ fin := by
    rw [← Submodule.Quotient.mk_eq_zero, ← Submodule.mkQ_apply, map_sum]
    simpa only [map_smul] using hg
  obtain ⟨N, hN⟩ := h1
  have hfin : ((⋃ j ∈ s.erase i, b i ∩ b j) ∪ Iio N).Finite :=
    ((s.erase i).finite_toSet.biUnion fun j hj ↦
      hd i j (Finset.ne_of_mem_erase hj).symm).union (finite_Iio N)
  obtain ⟨n, hn, hn'⟩ := (hb i).exists_notMem_finite hfin
  have h2 := hN n (not_lt.mp fun h ↦ hn' (Or.inr h))
  rw [Finset.sum_apply, Finset.sum_eq_single_of_mem i hi] at h2
  · rw [Pi.smul_apply, fac_of_mem hn, smul_eq_mul] at h2
    exact (mul_eq_zero.mp h2).resolve_right (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero n))
  · intro j hj hji
    have h3 : n ∉ b j := fun h ↦
      hn' (Or.inl (mem_biUnion (Finset.mem_erase.mpr ⟨hji, hj⟩) ⟨hn, h⟩))
    rw [Pi.smul_apply, fac_of_notMem h3, smul_zero]

theorem exists_functional {ι : Type} {b : ι → Set ℕ} (hb : ∀ x, (b x).Infinite)
    (hd : ∀ x y, x ≠ y → (b x ∩ b y).Finite) (S : Set ι) :
    ∃ θ : (ℕ → ℚ) →ₗ[ℚ] ℚ, (∀ v ∈ fin, θ v = 0) ∧ (∀ x ∈ S, θ (fac (b x)) = 1) ∧
      ∀ x ∉ S, θ (fac (b x)) = 0 := by
  classical
  have hli := linearIndependent_fac hb hd
  obtain ⟨ψ, hψ⟩ := LinearMap.exists_extend
    ((Finsupp.linearCombination ℚ fun x ↦ if x ∈ S then (1 : ℚ) else 0) ∘ₗ hli.repr)
  have h1 (x : ι) : ψ (fin.mkQ (fac (b x))) = if x ∈ S then 1 else 0 := by
    have h2 := LinearMap.congr_fun hψ
      ⟨fin.mkQ (fac (b x)), Submodule.subset_span (mem_range_self x)⟩
    refine h2.trans ?_
    rw [LinearMap.comp_apply, hli.repr_eq_single x _ rfl, Finsupp.linearCombination_single,
      one_smul]
  refine ⟨ψ ∘ₗ fin.mkQ, fun v hv ↦ ?_, fun x hx ↦ (h1 x).trans (ite_eq_left hx),
    fun x hx ↦ (h1 x).trans (ite_eq_right hx)⟩
  rw [LinearMap.comp_apply, Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero _).mpr hv, map_zero]

/-- The integer sequence of the quotients of the factorials by `m !`, from `m` on. -/
def tail (b : Set ℕ) (m n : ℕ) : ℤ := by
  classical exact if n ∈ b ∧ m ≤ n then ((n ! / m ! : ℕ) : ℤ) else 0

theorem tail_spec (b : Set ℕ) {m n : ℕ} (h : m ≤ n) : (m ! : ℚ) * tail b m n = fac b n := by
  classical
  by_cases hn : n ∈ b
  · have h1 : tail b m n = ((n ! / m ! : ℕ) : ℤ) := ite_eq_left ⟨hn, h⟩
    rw [h1, fac_of_mem hn]
    exact_mod_cast Nat.mul_div_cancel' (Nat.factorial_dvd_factorial h)
  · have h1 : tail b m n = 0 := ite_eq_right fun h ↦ hn h.1
    rw [h1, fac_of_notMem hn, Int.cast_zero, mul_zero]

/-- A real homomorphism which vanishes at the unit vectors vanishes at all finite sequences. -/
theorem eq_zero_of_fin {g : (ℕ → ℤ) →+ ℝ} (hg : ∀ n, g (Pi.single n 1) = 0) {a : ℕ → ℤ} {N : ℕ}
    (ha : ∀ n, N ≤ n → a n = 0) : g a = 0 := by
  have h : a = ∑ n ∈ Finset.range N, a n • (Pi.single n 1 : ℕ → ℤ) := by
    ext k
    rw [Finset.sum_apply]
    simp only [Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq, Finset.mem_range]
    split_ifs with hk
    · rfl
    · exact ha k (not_lt.mp hk)
  rw [h, map_sum]
  simp only [map_zsmul, hg, smul_zero, Finset.sum_const_zero]

/-- Two lifts of characters which differ at a sequence of factorials differ at a unit vector. -/
theorem lifts_differ {η : ℚ →+ Circ} (h3 : ∀ k : ℕ, η (1 / 3 ^ k) = 0) (h2 : η (1 / 2) ≠ 0)
    {b : Set ℕ} {θ θ' : (ℕ → ℚ) →ₗ[ℚ] ℚ} (hθ : ∀ v ∈ fin, θ v = 0) (hθ' : ∀ v ∈ fin, θ' v = 0)
    (h1 : θ (fac b) = 1) (h0 : θ' (fac b) = 0) {f f' : (ℕ → ℤ) →+ ℝ}
    (hf : ∀ a, ((f a : ℝ) : Circ) = η (θ (cast a)))
    (hf' : ∀ a, ((f' a : ℝ) : Circ) = η (θ' (cast a)))
    (he : ∀ n, f (Pi.single n 1) = f' (Pi.single n 1)) : False := by
  have hm (m : ℕ) : (m ! : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero m)
  have hm' (m : ℕ) : (m ! : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero m)
  have hval {ψ : (ℕ → ℚ) →ₗ[ℚ] ℚ} (hψ : ∀ v ∈ fin, ψ v = 0) (m : ℕ) :
      ψ (cast (tail b m)) = ψ (fac b) / m ! := by
    have h4 : ψ (fac b - (m ! : ℚ) • cast (tail b m)) = 0 :=
      hψ _ ⟨m, fun n hn ↦ sub_eq_zero.mpr (tail_spec b hn).symm⟩
    rw [map_sub, map_smul, sub_eq_zero, smul_eq_mul] at h4
    rw [h4, mul_div_cancel_left₀ _ (hm m)]
  let g : (ℕ → ℤ) →+ ℝ := f - f'
  have hg : ∀ n, g (Pi.single n 1) = 0 := fun n ↦ sub_eq_zero.mpr (he n)
  have hgt (m : ℕ) : g (tail b m) = g (tail b 0) / m ! := by
    have h4 : g (tail b 0 - (m !) • tail b m) = 0 := by
      refine eq_zero_of_fin (N := m) hg fun n hn ↦ ?_
      have h5 := (tail_spec b hn).trans (tail_spec b n.zero_le).symm
      rw [Nat.factorial_zero, Nat.cast_one, one_mul] at h5
      change tail b 0 n - (m !) • tail b m n = 0
      rw [nsmul_eq_mul, sub_eq_zero]
      exact_mod_cast h5.symm
    rw [map_sub, map_nsmul, sub_eq_zero, nsmul_eq_mul] at h4
    rw [h4, mul_div_cancel_left₀ _ (hm' m)]
  refine not_real h3 h2 (g (tail b 0)) fun m ↦ ?_
  rw [← hgt]
  change _ = ((f (tail b m) - f' (tail b m) : ℝ) : Circ)
  have h4 : ((f (tail b m) - f' (tail b m) : ℝ) : Circ) =
      ((f (tail b m) : ℝ) : Circ) - ((f' (tail b m) : ℝ) : Circ) := QuotientAddGroup.mk_sub _ _ _
  rw [h4, hf, hf', hval hθ, hval hθ', h1, h0, zero_div, map_zero, sub_zero]

/-- Some character of the group of integer sequences does not come from a real homomorphism. -/
theorem exists_no_lift : ∃ χ : dual (ℕ → ℤ), ¬∃ f : (ℕ → ℤ) →+ ℝ,
    ∀ a, ((f a : ℝ) : Circ) = χ.val a := by
  by_contra! h
  obtain ⟨b, hb, hd⟩ := AlmostDisjointnessPrinciples.exists_ad_family_continuum_subset
    (infinite_univ (α := ℕ))
  obtain ⟨η, h3, h2⟩ := exists_character
  choose θ hθ h1 h0 using exists_functional (fun x ↦ (hb x).2) hd
  choose f hf using fun S ↦ h (ofHom (η.comp ((θ S).toAddMonoidHom.comp cast)))
  have hinj : Function.Injective fun (S : Set (ℕ → Bool)) (n : ℕ) ↦ f S (Pi.single n 1) := by
    intro S T hST
    ext x
    by_contra hx
    rcases (by tauto : (x ∈ S ∧ x ∉ T) ∨ (x ∈ T ∧ x ∉ S)) with ⟨hS, hT⟩ | ⟨hT, hS⟩
    · exact lifts_differ h3 h2 (hθ S) (hθ T) (h1 S x hS) (h0 T x hT) (hf S) (hf T)
        (congrFun hST)
    · exact lifts_differ h3 h2 (hθ T) (hθ S) (h1 T x hT) (h0 S x hS) (hf T) (hf S)
        (congrFun hST.symm)
  have hle := mk_le_of_injective hinj
  have h4 : #(ℕ → ℝ) = 𝔠 := by simp [mk_real]
  have h5 : #(ℕ → Bool) = 𝔠 := by simp
  rw [mk_set, h4, h5] at hle
  exact (cantor 𝔠).not_ge hle

public theorem op10843 : FrontierMined.Curated100Frontier10843 := by
  refine ⟨dual (ℕ → ℤ), inferInstance, dyadicSpace_dual cast_injective,
    locallyConnectedSpace_dual exists_pure, fun hlpc ↦ ?_⟩
  have := connectedSpace_dual (A := ℕ → ℤ)
  have : PathConnectedSpace (dual (ℕ → ℤ)) :=
    pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  obtain ⟨χ, hχ⟩ := exists_no_lift
  exact hχ (exists_lift χ)

end TopologyByExample.OpenProblems.Resolved.DualNotPathConnected
