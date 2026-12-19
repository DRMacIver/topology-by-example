/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CyclicDiskCosets
public import TopologyByExample.Theorems.AbelianCoinvariants
import all TopologyByExample.Theorems.CyclicDiskPeriodic
import all TopologyByExample.Theorems.CyclicDisk

/-!
# Comparing a free acyclic resolution with a product of disks

Lift a comparison equivariantly from orbit representatives. In parallel,
choose periodic chains mapping to witnesses in the product of disks. In the
distinguished degree the counting cocycle cannot vanish modulo the order
of the cyclic subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.CWComplexes.CyclicChains.Disk.FixedData

universe u

variable {G I H : Type u} [Group G] [MulAction G I] [CommGroup H]
  [Fintype I] [LinearOrder I] [Fintype H] (T : FixedData G I H)

omit [Fintype H] in
private theorem extend {A : Type u} [MulAction G A] [IsCancelSMul G A]
    (P : A → Vec (I → Cell H) → Prop) (ha : ∀ a, ∃ z, P a z)
    (hm : ∀ (g : G) a z, P a z → P (g • a) (T.rot.action g z)) :
    ∃ F : Vec A →ₗ[ℤ] Vec (I → Cell H),
      (∀ (g : G) z, F (translate g z) = T.rot.action g (F z)) ∧
      ∀ a, P a (F (η a)) := by
  classical
  let q : A → MulAction.orbitRel.Quotient G A := Quotient.mk _
  let s (a : A) := (q a).out
  have hs (a : A) : ∃ g : G, g • s a = a := Quotient.eq.mp (Quotient.out_eq (q a)).symm
  choose c hc using hs
  have hs' (g : G) (a : A) : s (g • a) = s a :=
    congrArg Quotient.out (show q (g • a) = q a from Quotient.eq.mpr ⟨g, rfl⟩)
  have hc' (g : G) (a : A) : c (g • a) = g * c a := by
    apply IsCancelSMul.right_cancel _ _ (s a)
    rw [mul_smul, hc, ← hs' g a, hc]
  choose f hf using ha
  refine ⟨lin (fun a ↦ T.rot.action (c a) (f (s a))), ?_, ?_⟩
  · intro g z
    induction z using vec_induction with
    | zero => simp
    | add _ _ hx hy => simp only [map_add, hx, hy]
    | smul _ _ hx => simp only [map_smul, hx]
    | single a =>
      have he : translate g (η a) = η (g • a) := project_η _ _
      rw [he, lin_η, lin_η, hc', hs', T.rot.action_mul]
  intro a
  rw [lin_η]
  simpa only [hc] using hm (c a) (s a) _ (hf _)

omit [Fintype H] [LinearOrder I] in
private theorem of_basis {A : Type u} {j : ℕ}
    {F : Vec A →ₗ[ℤ] Vec (I → Cell H)} (h : ∀ a : A, F (η a) ∈ T.full j)
    (z) : F z ∈ T.full j := by
  induction z using vec_induction with
  | zero => simp
  | add _ _ hx hy => rw [map_add]; exact Submodule.add_mem _ hx hy
  | smul c _ hx => rw [map_smul]; exact Submodule.smul_mem _ c hx
  | single a => exact h a

variable (A : ℕ → Type u) [∀ j, MulAction G (A j)] [∀ j, IsCancelSMul G (A j)]
  (d : ∀ j, Vec (A (j + 1)) →ₗ[ℤ] Vec (A j))

private def Comparison (j : ℕ) (F : Vec (A j) →ₗ[ℤ] Vec (I → Cell H)) : Prop :=
  (∀ (g : G) z, F (translate g z) = T.rot.action g (F z)) ∧
  (∀ z, F z ∈ T.full j) ∧
  ∀ w, boundary T.gen (F (d j w)) = 0 ∧ count 0 (F (d j w)) = 0

private theorem first_comparison
    (h0 : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0) :
    ∃ F, T.Comparison A d 0 F ∧ ∀ a : A 0, count 0 (F (η a)) = 1 := by
  obtain ⟨F, he, hF⟩ := T.extend
    (fun (_ : A 0) z ↦ z ∈ T.full 0 ∧ count 0 z = 1)
    (fun _ ↦ ⟨_, vertex_mem _ _, count_vertex _⟩)
    (fun g _ _ h ↦ ⟨T.rot.action_mem g h.1, (T.rot.count_action 0 g _).trans h.2⟩)
  have hm := T.of_basis (F := F) (j := 0) fun a ↦ (hF a).1
  have hc (z) : count 0 (F z) = augmentation (A 0) z := by
    induction z using vec_induction with
    | zero => simp
    | add _ _ hx hy => simp only [map_add, hx, hy]
    | smul _ _ hx => simp only [map_smul, hx]
    | single a => rw [(hF a).2]; simp [augmentation, η]
  exact ⟨F, ⟨he, hm, fun w ↦ ⟨boundary_zero _ (hm _), (hc _).trans
    ((h0 _).mp ⟨w, rfl⟩)⟩⟩, fun a ↦ (hF a).2⟩

private theorem next_comparison
    (dd : ∀ j z, d j (d (j + 1) z) = 0)
    (de : ∀ j (g : G) z, d j (translate g z) = translate g (d j z))
    {j : ℕ} {F} (h : T.Comparison A d j F) :
    ∃ F', T.Comparison A d (j + 1) F' ∧ ∀ z, boundary T.gen (F' z) = F (d j z) := by
  obtain ⟨F', he, hF⟩ := T.extend
    (fun (a : A (j + 1)) z ↦ z ∈ T.full (j + 1) ∧ boundary T.gen z = F (d j (η a)))
    (fun a ↦ fill_cycle T.powers (h.2.1 _) (h.2.2 (η a)).1 (h.2.2 (η a)).2)
    (fun g a z hz ↦ ⟨T.rot.action_mem g hz.1, by
      have he : translate g (η a) = η (g • a) := project_η _ _
      rw [← he, de, h.1, ← T.rot.action_boundary, hz.2]⟩)
  have hm := T.of_basis (F := F') (j := j + 1) fun a ↦ (hF a).1
  have hc (z) : boundary T.gen (F' z) = F (d j z) := by
    induction z using vec_induction with
    | zero => simp
    | add _ _ hx hy => simp only [map_add, hx, hy]
    | smul _ _ hx => simp only [map_smul, hx]
    | single a => exact (hF a).2
  exact ⟨F', ⟨he, hm, fun w ↦ ⟨by rw [hc, dd, map_zero], count_zero (hm _)⟩⟩, hc⟩

omit [∀ j, IsCancelSMul G (A j)] in
private theorem descends {B : Type u} {j : ℕ} {F} (h : T.Comparison A d j F)
    (π : A j → B) (hs : Surjective π)
    (ho : ∀ a b, π a = π b ↔ ∃ g : G, g • b = a) (k : ℕ) :
    ∃ f : Vec B →ₗ[ℤ] ℤ, ∀ z, f (project π z) = count k (F z) := by
  obtain ⟨s, hs'⟩ := hs.hasRightInverse
  refine ⟨lin (fun b ↦ count k (F (η (s b)))), fun z ↦ ?_⟩
  induction z using vec_induction with
  | zero => simp
  | add _ _ hx hy => simp only [map_add, hx, hy]
  | smul _ _ hx => simp only [map_smul, hx]
  | single a =>
    obtain ⟨g, hg⟩ := (ho _ _).mp (hs' (π a))
    have he : translate g (η a) = η (g • a) := project_η _ _
    rw [project_η, lin_η, ← hg, ← he, h.1, T.rot.count_action]

omit [Fintype I] in
/-- In the distinguished degree, detect a chain bounding a multiple
after passage to orbits by an integral cocycle whose value is not divisible
by that multiple. -/
theorem detect [Finite I] [Nontrivial H]
    (dd : ∀ j z, d j (d (j + 1) z) = 0)
    (de : ∀ j (g : G) z, d j (translate g z) = translate g (d j z))
    (h0 : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
    (acyc : ∀ j z, d j z = 0 → z ∈ LinearMap.range (d (j + 1)))
    (a : A 0) {j : ℕ} (hj : j + 1 = T.top)
    {B D : Type u} (π : A (j + 1) → B) (q : A j → D) (hs : Surjective π)
    (ho : ∀ a b, π a = π b ↔ ∃ g : G, g • b = a)
    (hq : ∀ a b, q a = q b ↔ ∃ g : G, g • b = a) :
    ∃ (f : Vec B →ₗ[ℤ] ℤ) (y : Vec (A (j + 1))) (z : Vec (A j)),
      project q (d j y) = Fintype.card H • project q z ∧
      (∀ b, f (project π (d (j + 1) b)) = 0) ∧
      ¬ (Fintype.card H : ℤ) ∣ f (project π y) := by
  let := Fintype.ofFinite I
  let : ∀ i, MulAction H (A i) := fun _ ↦ MulAction.compHom _ T.inc
  let Det (i : ℕ) (F : Vec (A i) →ₗ[ℤ] Vec (I → Cell H)) (z : Vec (A i)) :=
    T.Comparison A d i F ∧ T.Witness i (F z) ∧ alt T.gen i z ∈ LinearMap.range (d i)
  have start : ∃ F z, Det 0 F z := by
    obtain ⟨F, hc, hF⟩ := T.first_comparison A d h0
    refine ⟨F, η a, hc, T.witness_zero (hc.2.1 _) (hF a), ?_⟩
    rw [h0, alt, ite_eq_left (by decide), diff, LinearMap.sub_apply, map_sub]
    simp [translate, Finsupp.lmapDomain_apply, augmentation, η]
  have step (i : ℕ) (hi : i < T.top) (F z) (h : Det i F z) :
      ∃ F' y, Det (i + 1) F' y ∧ d i y = alt T.gen i z := by
    obtain ⟨hc, hw, y, hy⟩ := h
    obtain ⟨F', hc', hd⟩ := T.next_comparison A d dd de hc
    refine ⟨F', y, ⟨hc', T.witness_succ hi hw (hc'.2.1 y) ?_, ?_⟩, hy⟩
    · have he (h : H) (x : Vec (A i)) : F (translate h x) = T.rot.action (T.inc h) (F x) :=
        hc.1 (T.inc h) x
      rw [hd, hy]
      unfold alt delta
      split <;> simp only [diff, norm, LinearMap.sub_apply, LinearMap.id_apply,
        LinearMap.sum_apply, map_sub, map_sum, he]
    apply acyc
    have he (h : H) (x : Vec (A (i + 1))) : d i (translate h x) = translate h (d i x) :=
      de i (T.inc h) x
    have hh : d i (alt T.gen (i + 1) y) = alt T.gen (i + 1) (d i y) := by
      unfold alt
      split <;> simp only [diff, norm, LinearMap.sub_apply, LinearMap.id_apply,
        LinearMap.sum_apply, map_sub, map_sum, he]
    rw [hh, hy]
    simpa only [alt, Nat.even_add_one, not_not] using alt_alt T.gen (i + 1) z
  have all (i : ℕ) (hi : i ≤ j) : ∃ F z, Det i F z := by
    induction i with
    | zero => exact start
    | succ i ih =>
      obtain ⟨F, z, hz⟩ := ih (by omega)
      obtain ⟨F', y, hy, -⟩ := step i (by omega) F z hz
      exact ⟨F', y, hy⟩
  obtain ⟨F, z, hz⟩ := all _ le_rfl
  obtain ⟨F', y, ⟨hc, hw, -⟩, hy⟩ := step j (by omega) F z hz
  obtain ⟨f, hf⟩ := T.descends A d hc π hs ho T.top
  refine ⟨f, y, z, ?_, ?_, ?_⟩
  · have he : ¬Even j := Nat.even_add_one.mp (by rw [hj]; simp [top])
    rw [hy, alt, ite_eq_right he, norm, LinearMap.sum_apply, map_sum]
    have ht (h : H) : project q (translate h z) = project q z :=
      project_translate q hq (T.inc h) z
    simp only [ht, Finset.sum_const, Finset.card_univ]
  · intro b
    obtain ⟨_, _, hd⟩ := T.next_comparison A d dd de hc
    rw [hf, ← hd, count_boundary]
  rw [hf]
  exact T.witness_not_dvd (hj ▸ hw)

end TopologyByExample.CWComplexes.CyclicChains.Disk.FixedData
