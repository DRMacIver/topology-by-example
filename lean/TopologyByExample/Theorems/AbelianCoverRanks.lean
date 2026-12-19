/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianCoverHomology
import all TopologyByExample.Theorems.AbelianCoverHomology
import Mathlib.Tactic.Abel

/-!
# Independent cycles in abelian coinvariants

Track a family of independent cycles spanning up to a common multiplier.
Adjoining one independent generator gives Pascal's recursion for their
numbers in successive degrees and squares the multiplier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CWComplexes.CyclicChains

universe u

variable {G : Type u} [CommGroup G]
  (A : ℕ → Type u) [∀ n, MulAction G (A n)] [∀ n, IsCancelSMul G (A n)]
  (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
  (dd : ∀ n z, d n (d (n + 1) z) = 0)
  (de : ∀ n (g : G) z, d n (translate g z) = translate g (d n z))
  (zero : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
  (acyc : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1)))

private def Model (H : Subgroup G) (m n r : ℕ) : Prop :=
  ∃ (S : Type) (_ : Fintype S), Fintype.card S = r ∧
    ∃ L : (S → ℤ) →ₗ[ℤ] (A n →₀ ℤ), (∀ a, Cycle A d H n (L a)) ∧
      (∀ a b, L a - d n b ∈ rels H (A n) → a = 0) ∧
      ∀ z, Cycle A d H n z → ∃ a b, m • z - L a - d n b ∈ rels H (A n)

variable {A d} {H K : Subgroup G} {g : G}

private theorem augmentation_rels {S : Type u} [MulAction G S] {z : S →₀ ℤ}
    (hz : z ∈ rels H S) : augmentation S z = 0 := by
  apply LinearMap.mem_ker.mp
  apply Submodule.span_le.mpr _ hz
  rintro _ ⟨t, -, w, rfl⟩
  apply LinearMap.mem_ker.mpr
  induction w using Finsupp.induction_linear with
  | zero => simp
  | add _ _ hu hv => rw [map_add, map_add, hu, hv, add_zero]
  | single a n =>
    simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, translate,
      Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, augmentation, Finsupp.lsum_single,
      LinearMap.id_apply, sub_self]

omit [∀ n, IsCancelSMul G (A n)] in
include zero in
private theorem model_zero (p : A 0) (m : ℕ) : Model A d H m 0 1 := by
  let L : (Unit → ℤ) →ₗ[ℤ] (A 0 →₀ ℤ) := (Finsupp.lsingle p).comp (LinearMap.proj ())
  have hL (a) : augmentation (A 0) (L a) = a () := by
    simp only [L, LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.proj_apply,
      augmentation, Finsupp.lsum_single, LinearMap.id_apply]
  refine ⟨Unit, inferInstance, Fintype.card_unit, L, fun _ ↦ trivial, ?_, ?_⟩
  · intro a b hb
    have he := augmentation_rels hb
    rw [map_sub, hL, (zero _).mp ⟨b, rfl⟩, sub_zero] at he
    exact funext fun _ ↦ he
  intro z _
  let a := fun _ : Unit ↦ augmentation (A 0) (m • z)
  have h : m • z - L a ∈ LinearMap.range (d 0) :=
    (zero _).mpr (by rw [map_sub, hL]; exact sub_self _)
  obtain ⟨b, hb⟩ := h
  exact ⟨a, b, by rw [hb, sub_self]; exact zero_mem _⟩

private theorem sum_translate {S : Type u} [MulAction G S] (H : Subgroup G)
    [Fintype H] (z : S →₀ ℤ) :
    Fintype.card H • z - norm H z ∈ rels H S := by
  rw [norm, LinearMap.sum_apply, ← Finset.card_univ, ← Finset.sum_const,
    ← Finset.sum_sub_distrib]
  apply Submodule.sum_mem
  intro h _
  rw [← neg_sub, neg_mem_iff]
  exact diff_mem_rels h.property z

private theorem norm_rels {S : Type u} [MulAction G S] {z : S →₀ ℤ}
    [Fintype H] (hz : z ∈ rels H S) : norm H z = 0 := by
  apply LinearMap.mem_ker.mp
  apply Submodule.span_le.mpr _ hz
  rintro _ ⟨t, ht, w, rfl⟩
  exact norm_diff (⟨t, ht⟩ : H) w

omit [∀ n, IsCancelSMul G (A n)] in
include de zero acyc in
private theorem model_finite [Finite H] (p : A 0) (n : ℕ) :
    Model A d H (Nat.card H) n (Nat.choose 0 n) := by
  cases n with
  | zero => exact model_zero zero p _
  | succ n =>
    let : Fintype H := Fintype.ofFinite H
    rw [Nat.choose_eq_zero_of_lt (Nat.zero_lt_succ n), Nat.card_eq_fintype_card]
    refine ⟨Empty, inferInstance, Fintype.card_empty, 0, ?_, ?_, ?_⟩
    · intro a
      change d n 0 ∈ rels H (A n)
      rw [map_zero]
      exact zero_mem _
    · exact fun _ _ _ ↦ Subsingleton.elim _ _
    intro z hz
    have hc : d n (norm H z) = 0 := by
      have he : d n (norm H z) = norm H (d n z) := by
        simp only [norm, LinearMap.sum_apply, map_sum]
        exact Finset.sum_congr rfl fun t _ ↦ de n t.val _
      rw [he]
      exact norm_rels (show d n z ∈ rels H (A n) from hz)
    obtain ⟨b, hb⟩ := acyc _ _ hc
    exact ⟨0, b, by rw [map_zero, sub_zero, hb]; exact sum_translate H z⟩

include dd de zero acyc in
private theorem model_step {m n r s : ℕ} (step : BasisStep H K g)
    (hs : Model A d H m n s) (hr : Model A d H m (n + 1) r) :
    Model A d K (m * m) (n + 1) (s + r) := by
  obtain ⟨S, _, hS, P, hP, hiP, htP⟩ := hs
  obtain ⟨R, _, hR, L, hL, hiL, htL⟩ := hr
  obtain ⟨F, -, hF⟩ := homotopy A d dd de zero acyc g n
  let T : (S ⊕ R → ℤ) →ₗ[ℤ] (A (n + 1) →₀ ℤ) :=
    { toFun := fun a ↦ L (a ∘ Sum.inr) + F (P (a ∘ Sum.inl))
      map_add' := by
        intro a b
        change L (a ∘ Sum.inr + b ∘ Sum.inr) + F (P (a ∘ Sum.inl + b ∘ Sum.inl)) = _
        rw [map_add, map_add, map_add]
        abel
      map_smul' := by
        intro k a
        change L (k • (a ∘ Sum.inr)) + F (P (k • (a ∘ Sum.inl))) = k • _
        rw [map_smul, map_smul, map_smul, smul_add] }
  have dT (a : S ⊕ R → ℤ) :
      d n (T a) - diff g (P (a ∘ Sum.inl)) ∈ rels H (A n) := by
    have he := hF H _ (hP (a ∘ Sum.inl))
    have hc : d n (L (a ∘ Sum.inr)) ∈ rels H (A n) := hL _
    have hh := sub_mem hc he
    change d n (L (a ∘ Sum.inr) + F (P (a ∘ Sum.inl))) - _ ∈ _
    rw [map_add]
    convert hh using 1
    abel
  refine ⟨S ⊕ R, inferInstance, by rw [Fintype.card_sum, hS, hR], T, ?_, ?_, ?_⟩
  · intro a
    have hh := add_mem (rels_mono step.le (dT a)) (diff_mem_rels step.mem (P (a ∘ Sum.inl)))
    rwa [sub_add_cancel] at hh
  · intro a b hb
    obtain ⟨w, hw⟩ := step.decompose hb
    have hd := map_rels (d n) (de n) hw
    rw [map_sub, map_sub, dd, sub_zero, d_diff' A d de] at hd
    have hh := sub_mem hd (dT a)
    rw [sub_sub_sub_cancel_left, ← map_sub] at hh
    have hPw := step.inject hh
    have hleft := hiP _ _ hPw
    rw [hleft, map_zero, zero_sub, neg_mem_iff] at hPw
    obtain ⟨F', -, hF'⟩ := homotopy A d dd de zero acyc g (n + 1)
    have hFw := hF' H w hPw
    have hright : a ∘ Sum.inr = 0 := by
      apply hiL _ (b + F' w)
      change L _ + F (P (a ∘ Sum.inl)) - _ - _ ∈ _ at hw
      rw [hleft, map_zero, map_zero, add_zero] at hw
      have hsum := add_mem hw hFw
      rwa [sub_add_sub_cancel, sub_sub, ← map_add] at hsum
    funext j
    cases j with
    | inl t => exact congrFun hleft t
    | inr t => exact congrFun hright t
  intro z hz
  obtain ⟨y, hy⟩ := step.decompose (show d n z ∈ rels K (A n) from hz)
  have cy : Cycle A d H n y := by
    cases n with
    | zero => trivial
    | succ n =>
      have hh := map_rels (d n) (de n) hy
      rw [map_sub, dd, d_diff' A d de, zero_sub, neg_mem_iff] at hh
      exact step.inject hh
  obtain ⟨v, c, hc⟩ := htP _ cy
  have hcycle : Cycle A d H (n + 1) (m • z - F (P v) - diff g c) := by
    change d n _ ∈ rels H (A n)
    rw [map_sub, map_sub, map_nsmul, d_diff' A d de]
    have he := map_rels (diff g) (comm_diff g) hc
    rw [map_sub, map_sub, map_nsmul] at he
    have hh := add_mem (add_mem (nsmul_mem hy m) he) (hF H _ (hP v))
    rw [smul_sub] at hh
    convert hh using 1
    abel
  obtain ⟨u, b, hb⟩ := htL _ hcycle
  refine ⟨Sum.elim (m • v) u, b, ?_⟩
  have hh := add_mem (rels_mono step.le hb) (nsmul_mem (diff_mem_rels step.mem c) m)
  change (m * m) • z - (L u + F (P (m • v))) - d _ b ∈ rels K _
  rw [map_nsmul, map_nsmul, mul_smul]
  rw [smul_sub, smul_sub] at hh
  convert hh using 1
  abel

variable {X : Type u} [TopologicalSpace X]

/-- Independent integral cycles of degree `n + 1` with classes spanning
all multiples by `m` in homology. -/
@[expose] def MultipleBasis (X : Type u) [TopologicalSpace X] (n r m : ℕ) : Prop :=
  ∃ (S : Type) (_ : Fintype S), Fintype.card S = r ∧
    ∃ L : (S → ℤ) →ₗ[ℤ] ConcreteChain ℤ X (n + 1), (∀ a, concreteBoundary ℤ X n (L a) = 0) ∧
      (∀ a, L a ∈ LinearMap.range (concreteBoundary ℤ X (n + 1)) → a = 0) ∧
      ∀ z, concreteBoundary ℤ X n z = 0 →
        ∃ a, m • z - L a ∈ LinearMap.range (concreteBoundary ℤ X (n + 1))

variable (A d)

include dd de zero acyc in
/-- The independent cycles in the quotient by a finite group followed by
`r` independent generators have the binomial ranks of an `r`-torus.
The multiplier can be taken to be one if the finite group is trivial. -/
theorem basis_of_steps [Nonempty X]
    (π : ∀ n, A n → SheetCover.Simplex X n) (onto : ∀ n, Function.Surjective (π n))
    (orb : ∀ n a b, π n a = π n b ↔ ∃ t : G, t • b = a)
    (proj : ∀ n z, concreteBoundary ℤ X n (project (π (n + 1)) z) = project (π n) (d n z))
    {ι : Type} [Fintype ι] [DecidableEq ι] (H : Finset ι → Subgroup G) [Finite (H ∅)]
    (hs : ∀ s i, i ∉ s → ∃ g, BasisStep (H s) (H (insert i s)) g) (ht : H Finset.univ = ⊤) :
    ∃ m : ℕ, m ≠ 0 ∧ (Nat.card (H ∅) = 1 → m = 1) ∧
      ∀ n, MultipleBasis X n ((Fintype.card ι).choose (n + 1)) m := by
  obtain ⟨p, -⟩ := onto 0 (ContinuousMap.const _ (Classical.arbitrary X))
  have h (s : Finset ι) : ∃ m : ℕ, m ≠ 0 ∧ (Nat.card (H ∅) = 1 → m = 1) ∧
      ∀ n, Model A d (H s) m n (s.card.choose n) := by
    induction s using Finset.induction_on with
    | empty =>
      exact ⟨Nat.card (H ∅), Nat.card_pos.ne', id, fun n ↦ model_finite de zero acyc p n⟩
    | @insert i s hi ih =>
      obtain ⟨m, hm, h1, h⟩ := ih
      obtain ⟨g, hg⟩ := hs s i hi
      refine ⟨m * m, mul_ne_zero hm hm, fun he ↦ by rw [h1 he, one_mul], ?_⟩
      rintro (_ | n)
      · rw [Nat.choose_zero_right]
        exact model_zero zero p _
      rw [Finset.card_insert_of_notMem hi, Nat.choose_succ_succ']
      exact model_step dd de zero acyc hg (h n) (h (n + 1))
  obtain ⟨m, hm, h1, hall⟩ := h Finset.univ
  rw [ht, Finset.card_univ] at hall
  have hker (n) (z : A n →₀ ℤ) : project (π n) z = 0 ↔ z ∈ rels (⊤ : Subgroup G) (A n) :=
    project_eq_zero_iff (π n) (onto n) (fun a b ↦ by simpa using orb n a b) z
  refine ⟨m, hm, h1, fun n ↦ ?_⟩
  obtain ⟨S, _, hS, L, hL, hi, hs⟩ := hall (n + 1)
  refine ⟨S, inferInstance, hS, (project (π (n + 1))).comp L, ?_, ?_, ?_⟩
  · intro a
    rw [LinearMap.comp_apply, proj]
    exact (hker n _).mpr (hL a)
  · rintro a ⟨w, hw⟩
    obtain ⟨b, rfl⟩ := project_surjective _ (onto _) w
    rw [LinearMap.comp_apply, proj] at hw
    apply hi a b
    exact (hker _ _).mp (by rw [map_sub, hw, sub_self])
  intro z hz
  obtain ⟨y, rfl⟩ := project_surjective _ (onto _) z
  rw [proj] at hz
  obtain ⟨a, b, hb⟩ := hs y ((hker _ _).mp hz)
  have he := (hker _ _).mpr hb
  rw [map_sub, map_sub, map_nsmul, sub_eq_zero] at he
  exact ⟨a, project (π (n + 2)) b, by rw [proj, LinearMap.comp_apply, he]⟩

end TopologyByExample.CWComplexes.CyclicChains
