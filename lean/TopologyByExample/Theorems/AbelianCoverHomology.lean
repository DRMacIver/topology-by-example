/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianCoinvariants
public import TopologyByExample.Theorems.DimensionSheets
import TopologyByExample.Theorems.CWCompactTheorems
import Mathlib.Tactic.Abel

/-!
# Torsion-free homology via acyclic free chains

Each translate acts trivially on homology modulo any subgroup relations.
Adjoining one independent generator preserves torsion-freeness, by lifting
cycles through its difference operator. Any relation in the full group
uses only finitely many generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CWComplexes.CyclicChains

universe u

variable {X G : Type u} [TopologicalSpace X] [CommGroup G]

private theorem equivariant_lift {S T B : Type u} [MulAction G S] [MulAction G T]
    [MulAction G B] [IsCancelSMul G S]
    (d : (T →₀ ℤ) →ₗ[ℤ] (B →₀ ℤ)) (f : (S →₀ ℤ) →ₗ[ℤ] (B →₀ ℤ))
    (de : ∀ g : G, ∀ z, d (translate g z) = translate g (d z))
    (fe : ∀ g : G, ∀ z, f (translate g z) = translate g (f z))
    (hf : ∀ z, f z ∈ LinearMap.range d) :
    ∃ F : (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ), (∀ g : G, ∀ z, F (translate g z) = translate g (F z)) ∧
      ∀ z, d (F z) = f z := by
  classical
  let q : S → MulAction.orbitRel.Quotient G S := Quotient.mk _
  let s (a : S) := (q a).out
  have hs (a : S) : ∃ g : G, g • s a = a := Quotient.eq.mp (Quotient.out_eq (q a)).symm
  choose c hc using hs
  have hs' (g : G) (a : S) : s (g • a) = s a :=
    congrArg Quotient.out (show q (g • a) = q a from Quotient.eq.mpr ⟨g, rfl⟩)
  have hc' (g : G) (a : S) : c (g • a) = g * c a := by
    apply IsCancelSMul.right_cancel _ _ (s a)
    rw [mul_smul, hc, ← hs' g a, hc]
  choose v hv using fun a : S ↦ hf (Finsupp.single a 1)
  let F := Finsupp.lsum ℤ (fun a : S ↦
    LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ)) (translate (c a) (v (s a))))
  refine ⟨F, fun g z ↦ ?_, fun z ↦ ?_⟩
  · induction z using Finsupp.induction_linear with
    | zero => simp
    | add _ _ ha hb => rw [map_add, map_add, map_add, map_add, ha, hb]
    | single a n =>
      rw [show translate g (Finsupp.single a n) = Finsupp.single (g • a) n by
        simp only [translate, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]]
      simp only [F, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply, hs',
        hc', translate_mul, map_smul]
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add _ _ ha hb => rw [map_add, map_add, map_add, ha, hb]
  | single a n =>
    simp only [F, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply]
    rw [map_smul, de, hv, ← fe, ← map_smul]
    simp only [translate, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
      hc, Finsupp.smul_single, smul_eq_mul, mul_one]

variable (A : ℕ → Type u) [∀ n, MulAction G (A n)] [∀ n, IsCancelSMul G (A n)]
  (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
  (dd : ∀ n z, d n (d (n + 1) z) = 0)
  (de : ∀ n (g : G) z, d n (translate g z) = translate g (d n z))
  (zero : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
  (acyc : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1)))

private def Cycle (H : Subgroup G) : ∀ n, (A n →₀ ℤ) → Prop
  | 0, _ => True
  | n + 1, z => d n z ∈ rels H (A n)

omit [∀ n, IsCancelSMul G (A n)] in
include de in
private theorem d_diff' (n : ℕ) (g : G) (z : A (n + 1) →₀ ℤ) :
    d n (diff g z) = diff g (d n z) := by
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, de]

private theorem comm_diff {S : Type u} [MulAction G S] (g h : G) (z : S →₀ ℤ) :
    diff g (translate h z) = translate h (diff g z) := by
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, ← translate_mul, mul_comm g h]

include dd de zero acyc in
private theorem homotopy (g : G) (n : ℕ) :
    ∃ F : (A n →₀ ℤ) →ₗ[ℤ] (A (n + 1) →₀ ℤ),
      (∀ h : G, ∀ z, F (translate h z) = translate h (F z)) ∧
      ∀ (H : Subgroup G) z, Cycle A d H n z → diff g z - d n (F z) ∈ rels H (A n) := by
  induction n with
  | zero =>
    have h (z : A 0 →₀ ℤ) : diff g z ∈ LinearMap.range (d 0) := by
      rw [zero]
      induction z using Finsupp.induction_linear with
      | zero => simp
      | add _ _ ha hb => rw [map_add, map_add, ha, hb, add_zero]
      | single a n =>
        simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, translate,
          Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, augmentation, Finsupp.lsum_single,
          LinearMap.id_apply, sub_self]
    obtain ⟨F, he, hF⟩ := equivariant_lift _ _ (de 0) (comm_diff g) h
    exact ⟨F, he, fun H z _ ↦ by rw [hF, sub_self]; exact zero_mem _⟩
  | succ n ih =>
    obtain ⟨P, he, hP⟩ := ih
    let f := diff g - P.comp (d n)
    have hf (z) : f z ∈ LinearMap.range (d (n + 1)) := by
      apply acyc
      rw [show f z = _ from LinearMap.sub_apply _ _ _, LinearMap.comp_apply, map_sub,
        d_diff' A d de]
      apply rels_bot (G := G)
      apply hP
      cases n with
      | zero => trivial
      | succ n => change d n (d (n + 1) z) ∈ _; rw [dd]; exact zero_mem _
    have he' (h : G) (z) : f (translate h z) = translate h (f z) := by
      simp only [f, LinearMap.sub_apply, LinearMap.comp_apply, comm_diff, de, he, map_sub]
    obtain ⟨F, heF, hF⟩ := equivariant_lift _ _ (de (n + 1)) he' hf
    refine ⟨F, heF, fun H z hz ↦ ?_⟩
    rw [hF, show f z = _ from LinearMap.sub_apply _ _ _, LinearMap.comp_apply, sub_sub_cancel]
    exact map_rels P he (show d n z ∈ rels H (A n) from hz)

private def Good (H : Subgroup G) : Prop :=
  ∀ (n : ℕ) (z : A n →₀ ℤ), Cycle A d H n z → ∀ k : ℕ, k ≠ 0 →
    ∀ a, k • z - d n a ∈ rels H (A n) → ∃ b, z - d n b ∈ rels H (A n)

variable {A d} {H K : Subgroup G} {g : G}

omit [∀ n, IsCancelSMul G (A n)] in
include zero acyc in
private theorem good_bot : Good A d (⊥ : Subgroup G) := by
  intro n z hz k hk a ha
  suffices z ∈ LinearMap.range (d n) by
    obtain ⟨b, rfl⟩ := this
    exact ⟨b, by rw [sub_self]; exact zero_mem _⟩
  cases n with
  | zero =>
    have he := sub_eq_zero.mp (rels_bot ha)
    have hh := (zero _).mp (show k • z ∈ LinearMap.range (d 0) from ⟨a, he.symm⟩)
    rw [map_nsmul] at hh
    exact (zero _).mpr (nsmul_right_injective hk (hh.trans (smul_zero k).symm))
  | succ n => exact acyc _ _ (rels_bot (show d n z ∈ rels (⊥ : Subgroup G) (A n) from hz))

include dd de zero acyc in
private theorem good_step (step : BasisStep H K g) (ih : Good A d H) : Good A d K := by
  intro n z hz k hk a ha
  obtain ⟨p, hp⟩ := step.decompose ha
  have lift : ∃ b : A n →₀ ℤ, Cycle A d H n (z - diff g b) ∧
      Cycle A d H n (p - k • b) := by
    cases n with
    | zero => exact ⟨0, trivial, trivial⟩
    | succ n =>
      obtain ⟨y, hy⟩ := step.decompose (show d n z ∈ rels K (A n) from hz)
      have cy : Cycle A d H n y := by
        cases n with
        | zero => trivial
        | succ n =>
          have hh := map_rels (d n) (de n) hy
          rw [map_sub, dd, d_diff' A d de, zero_sub, neg_mem_iff] at hh
          exact step.inject hh
      have hky : k • y - d n p ∈ rels H (A n) := by
        apply step.inject
        have hh := map_rels (d n) (de n) hp
        rw [map_sub, map_sub, map_nsmul, dd, sub_zero, d_diff' A d de] at hh
        have he := sub_mem hh (nsmul_mem hy k)
        rwa [smul_sub, sub_sub_sub_cancel_left, ← map_nsmul, ← map_sub] at he
      obtain ⟨b, hb⟩ := ih n y cy k hk p hky
      refine ⟨b, ?_, ?_⟩
      · change d n (z - diff g b) ∈ rels H (A n)
        have hh := add_mem hy (map_rels (diff g) (comm_diff g) hb)
        rwa [map_sub, sub_add_sub_cancel, ← d_diff' A d de, ← map_sub] at hh
      · change d n (p - k • b) ∈ rels H (A n)
        have hh := sub_mem (nsmul_mem hb k) hky
        rwa [smul_sub, sub_sub_sub_cancel_left, ← map_nsmul, ← map_sub] at hh
  obtain ⟨b, hb, hp'⟩ := lift
  obtain ⟨F, -, hF⟩ := homotopy A d dd de zero acyc g n
  have hq := hF H _ hp'
  have hbound : k • (z - diff g b) - d n (a + F (p - k • b)) ∈ rels H (A n) := by
    have he := add_mem hp hq
    rw [smul_sub, map_add]
    rw [map_sub (diff g), map_nsmul] at he
    convert he using 1
    abel
  obtain ⟨c, hc⟩ := ih n _ hb k hk _ hbound
  refine ⟨c, ?_⟩
  have he := add_mem (rels_mono step.le hc) (diff_mem_rels step.mem b)
  rwa [sub_right_comm, sub_add_cancel] at he

include dd de zero acyc in
private theorem good_top (ht : ∀ g : G, ∀ n : ℕ, n ≠ 0 → g ^ n = 1 → g = 1) :
    Good A d (⊤ : Subgroup G) := by
  intro n z hz k hk a ha
  obtain ⟨K, hkf, hka⟩ := rels_fg ha
  have hex : ∃ H : Subgroup G, H.FG ∧ Cycle A d H n z := by
    cases n with
    | zero => exact ⟨⊥, Subgroup.FG.bot, trivial⟩
    | succ n => exact rels_fg (show d n z ∈ rels (⊤ : Subgroup G) (A n) from hz)
  obtain ⟨H, hf, hz'⟩ := hex
  have hbig : Cycle A d (H ⊔ K) n z := by
    cases n with
    | zero => trivial
    | succ n => exact rels_mono le_sup_left (show d n z ∈ rels H (A n) from hz')
  have hgood := induction_fg ht (Good A d) (good_bot zero acyc)
    (fun step ↦ good_step dd de zero acyc step) (hf.sup hkf)
  obtain ⟨b, hb⟩ := hgood n z hbig k hk a (rels_mono le_sup_right hka)
  exact ⟨b, rels_mono le_top hb⟩

variable (A d)

include dd de zero acyc in
/-- If the singular chain complex is the orbit complex of acyclic free chains
for a torsion-free abelian group, its homology is torsion-free. -/
theorem chains_torsionFree
    (ht : ∀ g : G, ∀ n : ℕ, n ≠ 0 → g ^ n = 1 → g = 1)
    (π : ∀ n, A n → SheetCover.Simplex X n) (onto : ∀ n, Function.Surjective (π n))
    (orb : ∀ n a b, π n a = π n b ↔ ∃ g : G, g • b = a)
    (proj : ∀ n z, concreteBoundary ℤ X n (project (π (n + 1)) z) = project (π n) (d n z)) :
    TorsionFreeHomologySpace X := by
  have hker (n) (z : A n →₀ ℤ) : project (π n) z = 0 ↔ z ∈ rels (⊤ : Subgroup G) (A n) :=
    project_eq_zero_iff (π n) (onto n) (fun a b ↦ by simpa using orb n a b) z
  refine ⟨fun n x k hk hkx ↦ ?_⟩
  cases n with
  | zero => exact singularHomology_zero_torsionFree x k hk hkx
  | succ n =>
    let e := singularHomologySuccEquivConcrete ℤ X n
    apply e.injective
    rw [map_zero]
    have he : k • e x = 0 := by rw [← map_nsmul, hkx, map_zero]
    generalize e x = y at he ⊢
    obtain ⟨w, rfl⟩ := (concreteBSucc ℤ X n).mkQ_surjective y
    rw [← map_nsmul, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] at he
    rw [Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
    obtain ⟨a, ha⟩ := he
    have hw : concreteBoundary ℤ X n w.val = 0 := w.property
    have ha' : concreteBoundary ℤ X (n + 1) a = k • w.val := congrArg Subtype.val ha
    obtain ⟨z, hz⟩ := project_surjective _ (onto (n + 1)) w.val
    obtain ⟨l, hl⟩ := project_surjective _ (onto (n + 2)) a
    have hc : Cycle A d (⊤ : Subgroup G) (n + 1) z := (hker n _).mp (by rw [← proj, hz, hw])
    have hbound : k • z - d (n + 1) l ∈ rels (⊤ : Subgroup G) (A (n + 1)) := by
      apply (hker _ _).mp
      rw [map_sub, map_nsmul, hz, ← proj, hl, ha', sub_self]
    obtain ⟨b, hb⟩ := good_top dd de zero acyc ht (n + 1) z hc k hk l hbound
    have hh := (hker _ _).mpr hb
    rw [map_sub, hz, ← proj, sub_eq_zero] at hh
    exact ⟨project (π (n + 2)) b, Subtype.ext hh.symm⟩

end TopologyByExample.CWComplexes.CyclicChains
