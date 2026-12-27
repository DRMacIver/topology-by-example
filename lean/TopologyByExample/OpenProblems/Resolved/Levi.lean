/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LeviModule
public import Mathlib.Algebra.Lie.EngelSubalgebra
public import Mathlib.Algebra.Lie.Solvable
import Mathlib.Algebra.Lie.Nilpotent
import Mathlib.Algebra.Lie.Quotient
import Mathlib.Algebra.Lie.Engel
import Mathlib.RingTheory.Artinian.Module
import Mathlib.Tactic.Module

/-!
# Lifting `sl₂`-triples

Let `φ` be a homomorphism from a finite-dimensional real Lie algebra. Every triple of elements of
the target with the relations of `sl₂` whose members have preimages has a triple of preimages with
the same relations. This is Levi's theorem for `sl₂`. A minimal subalgebra whose image contains the
triple is generated modulo the kernel by every Engel subalgebra of an element of the kernel; hence
the kernel is nilpotent, and the vanishing of the second cohomology of `sl₂` shows that it is zero.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Module LieModule

namespace TopologyByExample.OpenProblems.Resolved.Levi

variable {𝔤 𝔥 : Type} [LieRing 𝔤] [LieAlgebra ℝ 𝔤] [LieRing 𝔥] [LieAlgebra ℝ 𝔥]

/-- The relations of `sl₂` in a Lie algebra. -/
structure Triple (h e f : 𝔤) : Prop where
  /-- The bracket of `h` and `e`. -/
  he : ⁅h, e⁆ = (2 : ℝ) • e
  /-- The bracket of `h` and `f`. -/
  hf : ⁅h, f⁆ = -((2 : ℝ) • f)
  /-- The bracket of `e` and `f`. -/
  ef : ⁅e, f⁆ = h

theorem Triple.eq_zero {h e f : 𝔤} (T : Triple h e f) (hh : h ≠ 0) {α β γ : ℝ}
    (hs : α • e + β • f + γ • h = 0) : α = 0 ∧ β = 0 ∧ γ = 0 := by
  have he0 : e ≠ 0 := fun h0 ↦ hh (by rw [← T.ef, h0, zero_lie])
  have hf0 : f ≠ 0 := fun h0 ↦ hh (by rw [← T.ef, h0, lie_zero])
  have h1 := congrArg (fun x ↦ ⁅h, x⁆) hs
  simp only [lie_add, lie_smul, T.he, T.hf, lie_self, lie_zero, smul_zero, add_zero] at h1
  have h2 := congrArg (fun x ↦ ⁅h, x⁆) h1
  simp only [lie_add, lie_smul, lie_neg, T.he, T.hf, lie_zero] at h2
  have h3 : α • e = 0 := by
    have : (8 : ℝ) • α • e = 0 := by
      refine Eq.trans ?_ ((congrArg₂ (fun x y : 𝔤 ↦ (2 : ℝ) • x + y) h1 h2).trans (by simp))
      module
    simpa using this
  have h4 : β • f = 0 := by
    have : (8 : ℝ) • β • f = 0 := by
      refine Eq.trans ?_ ((congrArg₂ (fun x y : 𝔤 ↦ (-2 : ℝ) • x + y) h1 h2).trans (by simp))
      module
    simpa using this
  rw [h3, h4, zero_add, zero_add] at hs
  exact ⟨(smul_eq_zero.1 h3).resolve_right he0, (smul_eq_zero.1 h4).resolve_right hf0,
    (smul_eq_zero.1 hs).resolve_right hh⟩

variable [FiniteDimensional ℝ 𝔤] (φ : 𝔤 →ₗ⁅ℝ⁆ 𝔥)

/-- The part of an element in the Engel subalgebra of an element of the kernel. -/
theorem exists_engel {k : 𝔤} (hk : φ k = 0) (y : 𝔤) :
    ∃ x ∈ LieSubalgebra.engel ℝ k, φ x = φ y := by
  obtain ⟨n, hn, hc⟩ := ((Filter.eventually_ge_atTop 1).and
    (LieAlgebra.ad ℝ 𝔤 k).eventually_isCompl_ker_pow_range_pow).exists
  obtain ⟨x, hx, z, hz, rfl⟩ := Submodule.mem_sup.1
    (hc.sup_eq_top ▸ Submodule.mem_top : y ∈ _)
  refine ⟨x, (LieSubalgebra.mem_engel_iff ℝ k x).2 ⟨n, hx⟩, ?_⟩
  obtain ⟨w, rfl⟩ := hz
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.one_le_iff_ne_zero.1 hn)
  have h1 : φ (((LieAlgebra.ad ℝ 𝔤 k) ^ (m + 1)) w) = 0 := by
    rw [pow_succ', mul_apply_eq_comp, LieAlgebra.ad_apply, LieHom.map_lie, hk, zero_lie]
  rw [map_add, h1, add_zero]

/-- If no proper subalgebra has the triple in its image, then the kernel is nilpotent, and if it is
contained in its derived ideal, it is zero. -/
theorem ker_eq_bot {e f : 𝔥} (he : ∃ E, φ E = e) (hf : ∃ F, φ F = f)
    (hmin : ∀ 𝔱 : LieSubalgebra ℝ 𝔤, (∃ E ∈ 𝔱, φ E = e) → (∃ F ∈ 𝔱, φ F = f) → 𝔱 = ⊤)
    (hK : φ.ker ≤ ⁅φ.ker, φ.ker⁆) : φ.ker = ⊥ := by
  have h1 (k : 𝔤) (hk : k ∈ φ.ker) : LieSubalgebra.engel ℝ k = ⊤ := by
    obtain ⟨E, rfl⟩ := he
    obtain ⟨F, rfl⟩ := hf
    exact hmin _ (exists_engel φ (φ.mem_ker.1 hk) E) (exists_engel φ (φ.mem_ker.1 hk) F)
  have h2 : LieRing.IsNilpotent (LieIdeal.toLieSubalgebra ℝ 𝔤 φ.ker) :=
    LieSubalgebra.isNilpotent_of_forall_le_engel _ fun x hx ↦ by
      rw [h1 x hx]
      exact le_top
  have h3 : LieAlgebra.IsSolvable φ.ker := by
    have : LieAlgebra.IsSolvable (LieIdeal.toLieSubalgebra ℝ 𝔤 φ.ker) := inferInstance
    exact this
  obtain ⟨n, hn⟩ := (LieAlgebra.isSolvable_iff ℝ φ.ker).1 h3
  rw [LieIdeal.derivedSeries_eq_bot_iff] at hn
  have h4 (n : ℕ) : φ.ker ≤ LieAlgebra.derivedSeriesOfIdeal ℝ 𝔤 n φ.ker := by
    induction n with
    | zero => exact le_rfl
    | succ n ih =>
      rw [LieAlgebra.derivedSeriesOfIdeal_succ]
      exact hK.trans (LieSubmodule.mono_lie ih ih)
  exact le_bot_iff.1 (hn ▸ h4 n)

/-- If no proper subalgebra has the triple in its image, then the kernel is contained in its derived
ideal. -/
theorem ker_le_derived {h e f : 𝔥} (T : Triple h e f) (hh : h ≠ 0) (he : ∃ E, φ E = e)
    (hf : ∃ F, φ F = f)
    (hmin : ∀ 𝔱 : LieSubalgebra ℝ 𝔤, (∃ E ∈ 𝔱, φ E = e) → (∃ F ∈ 𝔱, φ F = f) → 𝔱 = ⊤) :
    φ.ker ≤ ⁅φ.ker, φ.ker⁆ := by
  obtain ⟨E, rfl⟩ := he
  obtain ⟨F, rfl⟩ := hf
  set K : LieIdeal ℝ 𝔤 := φ.ker with hKdef
  set N : LieIdeal ℝ 𝔤 := ⁅K, K⁆ with hN
  let H := ⁅E, F⁆
  have hH : φ H = h := by rw [LieHom.map_lie, T.ef]
  have hKmem (x : 𝔤) (hx : φ x = 0) : x ∈ K := φ.mem_ker.2 hx
  let N' : LieSubmodule ℝ 𝔤 K := LieSubmodule.comap (LieSubmodule.incl K) N
  let V := K ⧸ N'
  let a : K := ⟨⁅H, E⁆ - (2 : ℝ) • E, hKmem _ (by
    rw [map_sub, map_smul, LieHom.map_lie, hH, T.he, sub_self])⟩
  let b : K := ⟨⁅H, F⁆ + (2 : ℝ) • F, hKmem _ (by
    rw [map_add, map_smul, LieHom.map_lie, hH, T.hf, neg_add_cancel])⟩
  let A (x : 𝔤) : End ℝ V := toEnd ℝ 𝔤 V x
  have hA (x : 𝔤) (k : K) : A x (LieSubmodule.Quotient.mk k) =
      LieSubmodule.Quotient.mk (N := N') ⁅x, k⁆ := rfl
  have hAK (x : 𝔤) (hx : x ∈ K) : A x = 0 := by
    ext v
    obtain ⟨k, rfl⟩ := LieSubmodule.Quotient.surjective_mk' N' v
    change LieSubmodule.Quotient.mk (N := N') ⁅x, k⁆ = 0
    exact (LieSubmodule.Quotient.mk_eq_zero N').2 (LieSubmodule.lie_mem_lie hx k.property)
  have hAlie (x y : 𝔤) : A x * A y - A y * A x = A ⁅x, y⁆ := by
    ext v
    change ⁅x, ⁅y, v⁆⁆ - ⁅y, ⁅x, v⁆⁆ = ⁅⁅x, y⁆, v⁆
    rw [lie_lie]
  have S : Sl2 (A H) (A E) (A F) := by
    refine ⟨?_, ?_, ?_⟩
    · rw [hAlie]
      have h1 := hAK _ a.property
      change toEnd ℝ 𝔤 V (⁅H, E⁆ - (2 : ℝ) • E) = 0 at h1
      rw [map_sub, map_smul] at h1
      exact sub_eq_zero.1 h1
    · rw [hAlie]
      have h1 := hAK _ b.property
      change toEnd ℝ 𝔤 V (⁅H, F⁆ + (2 : ℝ) • F) = 0 at h1
      rw [map_add, map_smul] at h1
      exact eq_neg_of_add_eq_zero_left h1
    · exact hAlie E F
  have hz : A H (0 : V) = A E (LieSubmodule.Quotient.mk b) - A F (LieSubmodule.Quotient.mk a) := by
    have h1 : ⁅E, b⁆ - ⁅F, a⁆ = 0 := by
      refine Subtype.ext ?_
      change ⁅E, ⁅H, F⁆ + (2 : ℝ) • F⁆ - ⁅F, ⁅H, E⁆ - (2 : ℝ) • E⁆ = 0
      have h2 : ⁅H, ⁅E, F⁆⁆ = 0 := lie_self _
      rw [leibniz_lie] at h2
      rw [lie_add, lie_sub, lie_smul, lie_smul, ← lie_skew F ⁅H, E⁆, ← lie_skew F E]
      refine Eq.trans ?_ h2
      module
    rw [map_zero, hA, hA, ← LieSubmodule.Quotient.mk'_apply, ← LieSubmodule.Quotient.mk'_apply,
      ← map_sub, h1, map_zero]
  obtain ⟨u, v, w, h1, h2, h3⟩ := S.solve hz
  obtain ⟨u, rfl⟩ := LieSubmodule.Quotient.surjective_mk' N' u
  obtain ⟨v, rfl⟩ := LieSubmodule.Quotient.surjective_mk' N' v
  obtain ⟨w, rfl⟩ := LieSubmodule.Quotient.surjective_mk' N' w
  have g1 : ⁅H, E⁆ - (2 : ℝ) • E + ⁅H, u.val⁆ - ⁅E, w.val⁆ - (2 : ℝ) • u.val ∈ N :=
    (LieSubmodule.Quotient.mk_eq_zero N').1 h1
  have g2 : ⁅H, F⁆ + (2 : ℝ) • F + ⁅H, v.val⁆ - ⁅F, w.val⁆ + (2 : ℝ) • v.val ∈ N :=
    (LieSubmodule.Quotient.mk_eq_zero N').1 h2
  have g3 : 0 + ⁅E, v.val⁆ - ⁅F, u.val⁆ - w.val ∈ N :=
    (LieSubmodule.Quotient.mk_eq_zero N').1 h3
  let E' := E + u.val
  let F' := F + v.val
  let H' := H + w.val
  have hKK (x y : K) : ⁅x.val, y.val⁆ ∈ N := LieSubmodule.lie_mem_lie x.property y.property
  have r1 : ⁅H', E'⁆ - (2 : ℝ) • E' ∈ N := by
    refine (congrArg (· ∈ N) ?_).mpr (N.add_mem g1 (hKK w u))
    simp only [H', E', add_lie, lie_add, smul_add, ← lie_skew w.val E]
    module
  have r2 : ⁅H', F'⁆ + (2 : ℝ) • F' ∈ N := by
    refine (congrArg (· ∈ N) ?_).mpr (N.add_mem g2 (hKK w v))
    simp only [H', F', add_lie, lie_add, smul_add, ← lie_skew w.val F]
    module
  have r3 : ⁅E', F'⁆ - H' ∈ N := by
    refine (congrArg (· ∈ N) ?_).mpr (N.add_mem g3 (hKK u v))
    simp only [H', E', F', add_lie, lie_add, ← lie_skew u.val F]
    module
  -- the subalgebra
  let W : Submodule ℝ 𝔤 := Submodule.span ℝ {E', F', H'} ⊔ N.toSubmodule
  have mE : E' ∈ W := Submodule.mem_sup_left (Submodule.subset_span (by simp))
  have mF : F' ∈ W := Submodule.mem_sup_left (Submodule.subset_span (by simp))
  have mH : H' ∈ W := Submodule.mem_sup_left (Submodule.subset_span (by simp))
  have mN {x : 𝔤} (hx : x ∈ N) : x ∈ W := Submodule.mem_sup_right hx
  have mHE : ⁅H', E'⁆ ∈ W := by
    have := W.add_mem (mN r1) (W.smul_mem 2 mE)
    rwa [sub_add_cancel] at this
  have mHF : ⁅H', F'⁆ ∈ W := by
    have := W.sub_mem (mN r2) (W.smul_mem 2 mF)
    rwa [add_sub_cancel_right] at this
  have mEF : ⁅E', F'⁆ ∈ W := by
    have := W.add_mem (mN r3) mH
    rwa [sub_add_cancel] at this
  have skew {x y : 𝔤} (hx : ⁅x, y⁆ ∈ W) : ⁅y, x⁆ ∈ W := by
    rw [← lie_skew]
    exact W.neg_mem hx
  have hgen (x : 𝔤) (hx : x ∈ ({E', F', H'} : Set 𝔤)) (y : 𝔤) (hy : y ∈ ({E', F', H'} : Set 𝔤)) :
      ⁅x, y⁆ ∈ W := by
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx hy
    rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl
    · rw [lie_self]; exact W.zero_mem
    · exact mEF
    · exact skew mHE
    · exact skew mEF
    · rw [lie_self]; exact W.zero_mem
    · exact skew mHF
    · exact mHE
    · exact mHF
    · rw [lie_self]; exact W.zero_mem
  have hspan (x : 𝔤) (hx : x ∈ Submodule.span ℝ ({E', F', H'} : Set 𝔤)) (y : 𝔤)
      (hy : y ∈ Submodule.span ℝ ({E', F', H'} : Set 𝔤)) : ⁅x, y⁆ ∈ W := by
    induction hx using Submodule.span_induction with
    | mem x hx =>
      induction hy using Submodule.span_induction with
      | mem y hy => exact hgen x hx y hy
      | zero => rw [lie_zero]; exact W.zero_mem
      | add y z _ _ hy hz => rw [lie_add]; exact W.add_mem hy hz
      | smul c y _ hy => rw [lie_smul]; exact W.smul_mem c hy
    | zero => rw [zero_lie]; exact W.zero_mem
    | add x z _ _ hx hz => rw [add_lie]; exact W.add_mem hx hz
    | smul c x _ hx => rw [smul_lie]; exact W.smul_mem c hx
  let 𝔱 : LieSubalgebra ℝ 𝔤 := { W with
    lie_mem' := by
      intro x y hx hy
      obtain ⟨x₁, hx₁, x₂, hx₂, rfl⟩ := Submodule.mem_sup.1 hx
      obtain ⟨y₁, hy₁, y₂, hy₂, rfl⟩ := Submodule.mem_sup.1 hy
      change ⁅x₁ + x₂, y₁ + y₂⁆ ∈ W
      rw [add_lie, lie_add]
      refine W.add_mem (W.add_mem (hspan _ hx₁ _ hy₁) (mN (N.lie_mem hy₂))) (mN ?_)
      rw [← lie_skew]
      exact N.neg_mem (N.lie_mem hx₂) }
  have ht : 𝔱 = ⊤ := hmin 𝔱 ⟨E', mE, by rw [map_add, φ.mem_ker.1 u.property, add_zero]⟩
    ⟨F', mF, by rw [map_add, φ.mem_ker.1 v.property, add_zero]⟩
  intro k hk
  have hkW : k ∈ 𝔱 := ht ▸ LieSubalgebra.mem_top k
  obtain ⟨x, hx, y, hy, rfl⟩ := Submodule.mem_sup.1 (show k ∈ W from hkW)
  obtain ⟨α, β, γ, rfl⟩ := Submodule.mem_span_triple.1 hx
  have hyK : φ y = 0 := φ.mem_ker.1 (LieSubmodule.lie_le_left K K hy)
  have h4 : α • φ E + β • φ F + γ • h = 0 := by
    have h5 : φ (α • E' + β • F' + γ • H' + y) = 0 := φ.mem_ker.1 hk
    simp only [E', F', H', map_add, map_smul, hyK, φ.mem_ker.1 u.property, φ.mem_ker.1 v.property,
      φ.mem_ker.1 w.property, hH, add_zero] at h5
    exact h5
  obtain ⟨rfl, rfl, rfl⟩ := T.eq_zero hh h4
  simpa using hy

/-- **Levi's theorem for `sl₂`**: triples with the relations of `sl₂` lift. -/
theorem exists_triple {h e f : 𝔥} (T : Triple h e f) (he : ∃ E, φ E = e) (hf : ∃ F, φ F = f) :
    ∃ H E F : 𝔤, Triple H E F ∧ φ H = h ∧ φ E = e ∧ φ F = f := by
  by_cases hh : h = 0
  · subst hh
    have he0 : e = 0 := by simpa using T.he.symm
    have hf0 : f = 0 := by simpa using T.hf.symm
    exact ⟨0, 0, 0, ⟨by simp, by simp, by simp⟩, by simp, by simp [he0], by simp [hf0]⟩
  let P (𝔱 : LieSubalgebra ℝ 𝔤) : Prop := (∃ E ∈ 𝔱, φ E = e) ∧ ∃ F ∈ 𝔱, φ F = f
  have hP : ∃ n, ∃ 𝔱, P 𝔱 ∧ finrank ℝ 𝔱 = n := by
    obtain ⟨E, hE⟩ := he
    obtain ⟨F, hF⟩ := hf
    exact ⟨_, ⊤, ⟨⟨E, LieSubalgebra.mem_top E, hE⟩, F, LieSubalgebra.mem_top F, hF⟩, rfl⟩
  classical
  obtain ⟨𝔰, ⟨⟨E, hE, hEe⟩, F, hF, hFf⟩, hrank⟩ := Nat.find_spec hP
  let ψ : 𝔰 →ₗ⁅ℝ⁆ 𝔥 := φ.comp 𝔰.incl
  have hmin (𝔱 : LieSubalgebra ℝ 𝔰) (h1 : ∃ E ∈ 𝔱, ψ E = e) (h2 : ∃ F ∈ 𝔱, ψ F = f) : 𝔱 = ⊤ := by
    obtain ⟨E₁, hE₁, hE₂⟩ := h1
    obtain ⟨F₁, hF₁, hF₂⟩ := h2
    have h3 : P (𝔱.map 𝔰.incl) :=
      ⟨⟨E₁.val, ⟨E₁, hE₁, rfl⟩, hE₂⟩, F₁.val, ⟨F₁, hF₁, rfl⟩, hF₂⟩
    have h4 := Nat.find_min' hP ⟨_, h3, rfl⟩
    rw [← hrank] at h4
    have h5 : finrank ℝ (𝔱.map 𝔰.incl) = finrank ℝ 𝔱 :=
      (Submodule.equivMapOfInjective (𝔰.incl : 𝔰 →ₗ[ℝ] 𝔤) Subtype.val_injective
        𝔱.toSubmodule).finrank_eq.symm
    rw [h5] at h4
    exact LieSubalgebra.toSubmodule_injective (Submodule.eq_top_of_finrank_eq
      (le_antisymm (Submodule.finrank_le _) h4))
  have h1 : ∃ E, ψ E = e := ⟨⟨E, hE⟩, hEe⟩
  have h2 : ∃ F, ψ F = f := ⟨⟨F, hF⟩, hFf⟩
  have hbot := ker_eq_bot ψ h1 h2 hmin (ker_le_derived ψ T hh h1 h2 hmin)
  have hinj (x : 𝔰) (hx : ψ x = 0) : x = 0 := by
    have : x ∈ ψ.ker := ψ.mem_ker.2 hx
    rwa [hbot, LieSubmodule.mem_bot] at this
  obtain ⟨E, hE⟩ := h1
  obtain ⟨F, hF⟩ := h2
  have hH : ψ ⁅E, F⁆ = h := by rw [LieHom.map_lie, hE, hF, T.ef]
  refine ⟨(⁅E, F⁆ : 𝔰), E, F, ⟨?_, ?_, rfl⟩, hH, hE, hF⟩
  · refine congrArg Subtype.val (sub_eq_zero.1 (hinj (⁅⁅E, F⁆, E⁆ - (2 : ℝ) • E) ?_))
    rw [map_sub, map_smul, LieHom.map_lie, hH, hE, T.he, sub_self]
  · refine congrArg Subtype.val (eq_neg_of_add_eq_zero_left
      (hinj (⁅⁅E, F⁆, F⁆ + (2 : ℝ) • F) ?_))
    rw [map_add, map_smul, LieHom.map_lie, hH, hF, T.hf, neg_add_cancel]

end TopologyByExample.OpenProblems.Resolved.Levi
