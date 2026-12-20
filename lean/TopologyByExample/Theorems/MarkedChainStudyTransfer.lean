/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CyclicDiskComparison
import all TopologyByExample.Theorems.CyclicDiskComparison
import all TopologyByExample.Theorems.CyclicDisk
import all TopologyByExample.Theorems.CyclicDiskBounds

/-!
# Detecting an odd torsion class by averaging on the target

Use a cyclic subgroup and a product of polygons. An equivariant comparison
takes cycles modulo the group to chains which can be summed over a finite
quotient. This sum bounds in the product. Consequently the integral count
vanishes already on cycles modulo the group, even for infinite groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Function

namespace TopologyByExample.CWComplexes.CyclicChains.Disk.FixedData

universe u v

private theorem zero_of_orbits {A B M : Type*} [AddCommGroup M] (π : A → B)
    (hp : Surjective π) (F : Vec A →ₗ[ℤ] M)
    (he : ∀ a b, π a = π b → F (η a) = F (η b))
    {z : Vec A} (hz : project π z = 0) : F z = 0 := by
  obtain ⟨s, hs'⟩ := hp.hasRightInverse
  have eq (w : Vec A) : F w = F (project s (project π w)) := by
    induction w using vec_induction with
    | zero => rw [map_zero, map_zero, map_zero, map_zero]
    | add _ _ h k => rw [map_add, map_add, map_add, map_add, h, k]
    | smul _ _ h => rw [map_smul, map_smul, map_smul, map_smul, h]
    | single a => rw [project_η, project_η]; exact he _ _ (hs' _).symm
  rw [eq z, hz, map_zero, map_zero]

variable {G I H : Type u} [Group G] [MulAction G I] [CommGroup H]
  [Fintype I] [LinearOrder I] [Fintype H] (T : FixedData G I H)
  {Q : Type v} [Group Q] [Finite Q] (φ : G →* Q)
  (hs : Surjective φ)
  (hf : ∀ g h, φ g = φ h → T.rot.action g = T.rot.action h)

include hs hf in
private theorem count_eq_zero_of_project {A B : Type u} [MulAction G A] {j : ℕ}
    (π : A → B) (hp : Surjective π) (ho : ∀ a b, π a = π b ↔ ∃ g : G, g • b = a)
    (F : Vec A →ₗ[ℤ] Vec (I → Cell H))
    (he : ∀ (g : G) a, F (translate g a) = T.rot.action g (F a))
    {x : Vec (I → Cell H)} (hx : x ∈ T.full (j + 1))
    {z : Vec A} (hz : project π z = 0) (hd : boundary T.gen x = F z) :
    count T.top x = 0 := by
  let := Fintype.ofFinite Q
  obtain ⟨s, hr⟩ := hs.hasRightInverse
  let S := ∑ q : Q, T.rot.action (s q)
  have hc : boundary T.gen (S x) = 0 := by
    have eq : boundary T.gen (S x) = (S.comp F) z := by
      simp only [S, LinearMap.comp_apply, LinearMap.sum_apply, map_sum,
        ← T.rot.action_boundary, hd]
    rw [eq]
    refine zero_of_orbits π hp _ ?_ hz
    intro a b hab
    obtain ⟨g, rfl⟩ := (ho a b).mp hab
    have ht : translate g (η b) = η (g • b) := project_η _ _
    rw [← ht, LinearMap.comp_apply, he, LinearMap.comp_apply]
    simp only [S, LinearMap.sum_apply, ← T.rot.action_mul]
    refine (Finset.sum_congr rfl (fun q _ ↦ ?_)).trans
      (Equiv.sum_comp (Equiv.mulRight (φ g)) fun q ↦ T.rot.action (s q) (F (η b)))
    rw [hf (s q * g) (s (q * φ g)) (by rw [map_mul, hr q, hr _])]
    rfl
  have hm : S x ∈ T.full (j + 1) := by
    unfold S
    rw [LinearMap.sum_apply]
    exact Submodule.sum_mem _ fun _ _ ↦ T.rot.action_mem _ hx
  obtain ⟨w, -, hw⟩ := fill_cycle T.powers hm hc (count_zero hm)
  have h : count T.top (S x) = 0 := by rw [← hw, count_boundary]
  simp only [S, LinearMap.sum_apply, map_sum, T.rot.count_action, Finset.sum_const,
    Finset.card_univ] at h
  exact nsmul_right_injective (Fintype.card_ne_zero (α := Q))
    (h.trans (smul_zero (Fintype.card Q)).symm)

variable (A : ℕ → Type u) [∀ j, MulAction G (A j)] [∀ j, IsCancelSMul G (A j)]
  (d : ∀ j, Vec (A (j + 1)) →ₗ[ℤ] Vec (A j))

include hs hf in
/-- A finite image on the product of polygons suffices to detect in the
orbit complex a nonboundary whose multiple by the cyclic order bounds. -/
theorem odd_torsion [Nontrivial H]
    (dd : ∀ j z, d j (d (j + 1) z) = 0)
    (de : ∀ j (g : G) z, d j (translate g z) = translate g (d j z))
    (h0 : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
    (acyc : ∀ j z, d j z = 0 → z ∈ LinearMap.range (d (j + 1)))
    (a : A 0) {j : ℕ} (hj : j + 1 = T.top)
    {B : Type u} (π : A j → B) (hp : Surjective π)
    (ho : ∀ a b, π a = π b ↔ ∃ g : G, g • b = a) :
    ∃ (z : Vec B) (y : Vec (A (j + 1))), project π (d j y) = Fintype.card H • z ∧
      ∀ v, project π (d j v) ≠ z := by
  let : ∀ i, MulAction H (A i) := fun _ ↦ MulAction.compHom _ T.inc
  have compare {n : ℕ} {F} (hc : T.Comparison A d n F) {z : Vec (A n)}
      (hw : T.Witness n (F z)) (hn : n < T.top) {y} (hy : d n y = alt T.gen n z) :
      ∃ F', T.Comparison A d (n + 1) F' ∧ T.Witness (n + 1) (F' y) ∧
        ∀ w, boundary T.gen (F' w) = F (d n w) := by
    obtain ⟨F', hc', hd⟩ := T.next_comparison A d dd de hc
    refine ⟨F', hc', T.witness_succ hn hw (hc'.2.1 y) ?_, hd⟩
    have he (h : H) (x : Vec (A n)) : F (translate h x) = T.rot.action (T.inc h) (F x) :=
      hc.1 (T.inc h) x
    rw [hd, hy]
    unfold alt delta
    split <;> simp only [diff, norm, LinearMap.sub_apply, LinearMap.id_apply,
      LinearMap.sum_apply, map_sub, map_sum, he]
  have periodic (n : ℕ) (hn : n < T.top) :
      ∃ F z, T.Comparison A d n F ∧ T.Witness n (F z) ∧ alt T.gen n z ∈ LinearMap.range (d n) := by
    induction n with
    | zero =>
      obtain ⟨F, hc, hF⟩ := T.first_comparison A d h0
      refine ⟨F, η a, hc, T.witness_zero (hc.2.1 _) (hF a), ?_⟩
      rw [h0, alt, ite_eq_left (by decide), diff, LinearMap.sub_apply, map_sub]
      have ht : translate T.gen (η a) = η (T.gen • a) := project_η _ _
      rw [ht, LinearMap.id_apply]
      simp only [augmentation, η, Finsupp.lsum_single, LinearMap.id_apply, sub_self]
    | succ n ih =>
      have hnt := Nat.lt_of_succ_lt hn
      obtain ⟨F, z, hc, hw, y, hy⟩ := ih hnt
      obtain ⟨F', hc', hw', -⟩ := compare hc hw hnt hy
      refine ⟨F', y, hc', hw', acyc _ _ ?_⟩
      have he (h : H) (x : Vec (A (n + 1))) : d n (translate h x) = translate h (d n x) :=
        de n (T.inc h) x
      have hh : d n (alt T.gen (n + 1) y) = alt T.gen (n + 1) (d n y) := by
        unfold alt
        split <;> simp only [diff, norm, LinearMap.sub_apply, LinearMap.id_apply,
          LinearMap.sum_apply, map_sub, map_sum, he]
      rw [hh, hy]
      simpa only [alt, Nat.even_add_one, not_not] using alt_alt T.gen (n + 1) z
  have hlt : j < T.top := hj ▸ Nat.lt_succ_self j
  obtain ⟨F, z, hc, hw, y, hy⟩ := periodic j hlt
  obtain ⟨F', hc', hw', hd⟩ := compare hc hw hlt hy
  have hb : project π (d j y) = Fintype.card H • project π z := by
    have he : ¬ Even j := Nat.even_add_one.mp (by rw [hj]; exact Even.mul_left even_two _)
    rw [hy, alt, ite_eq_right he, norm, LinearMap.sum_apply, map_sum]
    have ht (h : H) : project π (translate h z) = project π z :=
      project_translate π ho (T.inc h) z
    simp only [ht, Finset.sum_const, Finset.card_univ]
  refine ⟨_, y, hb, fun v hv ↦ ?_⟩
  have hz : project π (d j (y - Fintype.card H • v)) = 0 := by
    rw [map_sub, map_nsmul, map_sub, map_nsmul, hv, hb, sub_self]
  have hz' := T.count_eq_zero_of_project φ hs hf π hp ho F hc.1 (hc'.2.1 _) hz (hd _)
  rw [map_sub, map_nsmul, map_sub, map_nsmul, sub_eq_zero] at hz'
  exact T.witness_not_dvd (hj ▸ hw') ⟨_, hz'.trans (nsmul_eq_mul _ _)⟩

end TopologyByExample.CWComplexes.CyclicChains.Disk.FixedData
