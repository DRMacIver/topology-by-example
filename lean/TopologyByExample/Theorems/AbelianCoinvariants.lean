/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin032
import all TopologyByExample.Theorems.CWTorus
public import Mathlib.GroupTheory.Finiteness

/-!
# Coinvariants along a free abelian basis

The relations for the coinvariants of a free action can be imposed one
generator at a time. On adjoining one independent generator, its
difference operator is injective modulo the preceding relations. The
one-step argument also works for a normal subgroup with infinite
cyclic quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.CWComplexes.CyclicChains

/-- Sum the coefficients of a finitely supported integral chain. -/
def augmentation (A : Type*) : (A →₀ ℤ) →ₗ[ℤ] ℤ := Finsupp.lsum ℤ fun _ ↦ LinearMap.id

section

variable {G A B : Type*} [Group G] [MulAction G A] {H K : Subgroup G} {g : G}

/-- Adjoin one independent generator to a subgroup. -/
structure BasisStep (H K : Subgroup G) (g : G) : Prop where
  /-- The old subgroup is retained. -/
  le : H ≤ K
  /-- The new subgroup contains the generator. -/
  mem : g ∈ K
  /-- Every element is an old element times an integral power. -/
  gen : ∀ t ∈ K, ∃ z : ℤ, ∃ u ∈ H, t = u * g ^ z
  /-- Different powers belong to different cosets. -/
  indep : ∀ i j : ℕ, ∀ u ∈ H, g ^ i = u * g ^ j → i = j

/-- The submodule of relations identifying translates by subgroup elements. -/
def rels (H : Subgroup G) (A : Type*) [MulAction G A] : Submodule ℤ (A →₀ ℤ) :=
  Submodule.span ℤ {y | ∃ h ∈ H, ∃ x, diff h x = y}

/-- A difference by a member of the subgroup is a relation. -/
theorem diff_mem_rels (hg : g ∈ H) (x : A →₀ ℤ) : diff g x ∈ rels H A :=
  Submodule.subset_span ⟨g, hg, x, rfl⟩

/-- A larger subgroup imposes all the previous relations. -/
theorem rels_mono (hle : H ≤ K) : rels H A ≤ rels K A := by
  apply Submodule.span_le.mpr
  rintro _ ⟨t, ht, x, rfl⟩
  exact diff_mem_rels (hle ht) x

/-- Equivariant linear maps preserve the relations. -/
theorem map_rels [MulAction G B] (f : (A →₀ ℤ) →ₗ[ℤ] (B →₀ ℤ))
    (he : ∀ g : G, ∀ z, f (translate g z) = translate g (f z))
    {x : A →₀ ℤ} (hx : x ∈ rels H A) : f x ∈ rels H B := by
  have hl : rels H A ≤ (rels H B).comap f := by
    apply Submodule.span_le.mpr
    rintro _ ⟨t, ht, y, rfl⟩
    change f (diff t y) ∈ rels H B
    rw [show f (diff t y) = diff t (f y) by
      simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, he]]
    exact diff_mem_rels ht _
  exact hl hx

/-- The trivial subgroup imposes no relations. -/
theorem rels_bot {x : A →₀ ℤ} (hx : x ∈ rels (⊥ : Subgroup G) A) : x = 0 := by
  have hl : rels (⊥ : Subgroup G) A ≤ ⊥ := by
    apply Submodule.span_le.mpr
    rintro _ ⟨t, ht, y, rfl⟩
    rw [Subgroup.mem_bot.mp ht]
    simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, translate_one, sub_self]
    exact Submodule.zero_mem _
  exact hl hx

/-- Each relation uses finitely many elements of the acting group. -/
theorem rels_fg {x : A →₀ ℤ} (hx : x ∈ rels (⊤ : Subgroup G) A) :
    ∃ H : Subgroup G, H.FG ∧ x ∈ rels H A := by
  unfold rels at hx
  induction hx using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨t, -, z, rfl⟩ := hy
    refine ⟨Subgroup.closure {t}, (Subgroup.fg_iff _).mpr ⟨_, rfl, finite_singleton _⟩, ?_⟩
    exact diff_mem_rels (Subgroup.subset_closure rfl) _
  | zero => exact ⟨⊥, Subgroup.FG.bot, zero_mem _⟩
  | add a b _ _ ha hb =>
    obtain ⟨H, hf, ha⟩ := ha
    obtain ⟨K, hk, hb⟩ := hb
    exact ⟨_, hf.sup hk, add_mem (rels_mono le_sup_left ha) (rels_mono le_sup_right hb)⟩
  | smul r y _ hy =>
    obtain ⟨H, hf, hy⟩ := hy
    exact ⟨H, hf, (rels H A).smul_mem r hy⟩

/-- Projecting to any set of orbit representatives kills precisely the
relations of the subgroup. -/
theorem project_eq_zero_iff (π : A → B) (hs : Function.Surjective π)
    (ho : ∀ a b, π a = π b ↔ ∃ h ∈ H, h • b = a) (x : A →₀ ℤ) :
    project π x = 0 ↔ x ∈ rels H A := by
  constructor
  · intro hx
    obtain ⟨s, h⟩ := hs.hasRightInverse
    suffices ∀ y, y - project s (project π y) ∈ rels H A by
      simpa only [hx, map_zero, sub_zero] using this x
    intro y
    induction y using Finsupp.induction_linear with
    | zero => simp only [map_zero, sub_self, zero_mem]
    | add a b ha hb =>
      rw [map_add, map_add, add_sub_add_comm]
      exact add_mem ha hb
    | single a c =>
      obtain ⟨t, ht, he⟩ := (ho a (s (π a))).mp (h (π a)).symm
      simpa [diff, translate, project, Finsupp.lmapDomain_apply, he] using
        diff_mem_rels ht (Finsupp.single (s (π a)) c)
  have hl : rels H A ≤ LinearMap.ker (project π) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨t, ht, y, rfl⟩
    have he : π ∘ (t • ·) = π := funext fun a ↦ (ho _ _).mpr ⟨t, ht, rfl⟩
    change project π (diff t y) = 0
    simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub,
      project, translate, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp, he, sub_self]
  exact fun hx ↦ hl hx

private theorem diff_zpow (z : ℤ) (x : A →₀ ℤ) :
    translate (g ^ z) x - x ∈ LinearMap.range (diff g) := by
  let S : Subgroup G :=
    { carrier := {t | ∀ y : A →₀ ℤ, translate t y - y ∈ LinearMap.range (diff g)}
      one_mem' := fun y ↦ by rw [translate_one, sub_self]; exact zero_mem _
      mul_mem' := by
        intro a b ha hb y
        rw [translate_mul, ← sub_add_sub_cancel _ (translate b y) y]
        exact add_mem (ha _) (hb _)
      inv_mem' := by
        intro a ha y
        have hh := neg_mem (ha (translate a⁻¹ y))
        rwa [← translate_mul, mul_inv_cancel, translate_one, neg_sub] at hh }
  have hm : g ∈ S := fun y ↦ ⟨y, rfl⟩
  exact (show g ^ z ∈ S from S.zpow_mem hm z) x

/-- A relation in the enlarged subgroup is a single generator difference
modulo relations from the preceding subgroup. -/
theorem BasisStep.decompose (step : BasisStep H K g) {x : A →₀ ℤ}
    (hx : x ∈ rels K A) : ∃ y, x - diff g y ∈ rels H A := by
  have he : rels K A ≤ LinearMap.range (diff g) ⊔ rels H A := by
    apply Submodule.span_le.mpr
    rintro _ ⟨t, ht, a, rfl⟩
    obtain ⟨z, u, hu, rfl⟩ := step.gen t ht
    apply Submodule.mem_sup.mpr
    refine ⟨_, diff_zpow (g := g) z a, _, diff_mem_rels hu (translate (g ^ z) a), ?_⟩
    simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, translate_mul]
    rw [add_comm, sub_add_sub_cancel]
  obtain ⟨_, ⟨y, rfl⟩, b, hb, rfl⟩ := Submodule.mem_sup.mp (he hx)
  exact ⟨y, by rwa [add_sub_cancel_left]⟩

/-- On a free action, translation by the new generator has no nonzero
finitely supported fixed vector on the old orbits. -/
theorem BasisStep.inject [hnormal : H.Normal] [IsCancelSMul G A] (step : BasisStep H K g)
    {x : A →₀ ℤ} (hx : diff g x ∈ rels H A) : x ∈ rels H A := by
  let Q := MulAction.orbitRel.Quotient H A
  let π : A → Q := Quotient.mk (MulAction.orbitRel H A)
  have hs : Function.Surjective π := Quotient.mk_surjective
  have ho (a b : A) : π a = π b ↔ ∃ h ∈ H, h • b = a := by
    rw [show π a = π b ↔ ∃ h : H, h • b = a from Quotient.eq]
    exact ⟨fun ⟨h, he⟩ ↦ ⟨h.val, h.property, he⟩, fun ⟨h, ht, he⟩ ↦ ⟨⟨h, ht⟩, he⟩⟩
  have hiff := project_eq_zero_iff π hs ho
  rw [← hiff] at hx ⊢
  obtain ⟨s, h⟩ := hs.hasRightInverse
  let φ := fun b : Q ↦ π (g • s b)
  have hφ (a : A) : φ (π a) = π (g • a) := by
    obtain ⟨t, ht, he⟩ := (ho _ _).mp (h (π a))
    exact (ho _ _).mpr ⟨_, hnormal.conj_mem t ht g, by rw [mul_smul, inv_smul_smul, mul_smul, he]⟩
  have hi : Function.Injective φ := by
    intro a b hab
    obtain ⟨t, ht, he⟩ := (ho (g • s a) (g • s b)).mp hab
    refine (h a).symm.trans (((ho _ _).mpr ⟨_, hnormal.conj_mem' t ht g, ?_⟩).trans (h b))
    rw [mul_smul, mul_smul, he, inv_smul_smul]
  have fixed : Finsupp.mapDomain φ (project π x) = project π x := by
    change project π (translate g x - x) = 0 at hx
    rw [map_sub, sub_eq_zero] at hx
    have he : φ ∘ π = π ∘ (g • ·) := funext hφ
    simpa only [project, translate, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp, he]
      using hx
  ext b
  obtain ⟨a, rfl⟩ := hs b
  change project π x (π a) = 0
  by_contra hn
  let q (n : ℕ) := π (g ^ n • a)
  have hn' (n : ℕ) : project π x (q n) ≠ 0 := by
    induction n with
    | zero => simpa only [q, pow_zero, one_smul] using hn
    | succ n ih =>
      have hh := Finsupp.mapDomain_apply_of_injective hi (project π x) (q n)
      rw [fixed] at hh
      rw [show q (n + 1) = φ (q n) by simp only [q, hφ, pow_succ', mul_smul], hh]
      exact ih
  have hq : Function.Injective q := by
    intro i j hij
    obtain ⟨t, ht, he⟩ := (ho (g ^ i • a) (g ^ j • a)).mp hij
    rw [← mul_smul] at he
    exact step.indep i j t ht (IsCancelSMul.right_cancel _ _ a he.symm)
  exact (infinite_range_of_injective hq) ((project π x).support.finite_toSet.subset
    (range_subset_iff.mpr fun n ↦ Finsupp.mem_support_iff.mpr (hn' n)))

end

variable {G A B : Type*} [CommGroup G] [MulAction G A] {H K : Subgroup G} {g : G}

private def coordinates {m : ℕ} (e : Additive H ≃+ (Fin m → ℤ)) (s : Finset (Fin m)) :
    Subgroup G where
  carrier := {g | ∃ t : H, t.val = g ∧ ∀ i ∉ s, e (.ofMul t) i = 0}
  one_mem' := ⟨1, rfl, fun i _ ↦ by simp⟩
  mul_mem' := by
    rintro _ _ ⟨t, rfl, ht⟩ ⟨u, rfl, hu⟩
    exact ⟨t * u, rfl, fun i hi ↦ by simp [ht i hi, hu i hi]⟩
  inv_mem' := by
    rintro _ ⟨t, rfl, ht⟩
    exact ⟨t⁻¹, rfl, fun i hi ↦ by simp [ht i hi]⟩

private theorem coordinates_step {m : ℕ} (e : Additive H ≃+ (Fin m → ℤ))
    {s : Finset (Fin m)} {i : Fin m} (hi : i ∉ s) :
    ∃ g : G, BasisStep (coordinates e s) (coordinates e (insert i s)) g := by
  let a := (e.symm (Pi.single i 1)).toMul
  have ha : e (.ofMul a) = Pi.single i 1 := e.apply_symm_apply _
  refine ⟨a.val, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨t, rfl, ht⟩
    exact ⟨t, rfl, fun j hj ↦ ht j (fun h ↦ hj (Finset.mem_insert_of_mem h))⟩
  · refine ⟨a, rfl, fun j hj ↦ ?_⟩
    rw [ha, Pi.single_eq_of_ne (show j ≠ i from fun he ↦ hj (Finset.mem_insert.mpr (.inl he)))]
  · rintro _ ⟨t, rfl, ht⟩
    let z := e (.ofMul t) i
    refine ⟨z, (t * (a ^ z)⁻¹).val, ⟨_, rfl, fun j hj ↦ ?_⟩, ?_⟩
    · by_cases he : j = i
      · subst j
        simp [ha, z]
      · simp [ha, Pi.single_eq_of_ne he, ht j (by simp [he, hj])]
    · simp
  · rintro k l _ ⟨t, rfl, ht⟩ he
    have hh : a ^ k = t * a ^ l := Subtype.ext (by simpa using he)
    have h := congrArg (fun b : H ↦ e (.ofMul b) i) hh
    simpa [ha, ht i hi] using h

/-- Induct on independent generators of a finitely generated subgroup of
a torsion-free abelian group. -/
theorem induction_fg (ht : ∀ g : G, ∀ n : ℕ, n ≠ 0 → g ^ n = 1 → g = 1)
    (P : Subgroup G → Prop) (h0 : P ⊥)
    (step : ∀ {H K : Subgroup G} {g}, BasisStep H K g → P H → P K) (hf : H.FG) : P H := by
  have : Module.Finite ℤ (Additive H) :=
    Module.Finite.iff_addGroup_fg.mpr (GroupFG.iff_add_fg.mp ((Group.fg_iff_subgroup_fg H).mpr hf))
  have hfree (a : Additive H) (n : ℕ) (hn : n ≠ 0) (h : n • a = 0) : a = 0 := by
    have hh : a.toMul ^ n = 1 := h
    exact congrArg Additive.ofMul (show a.toMul = 1 from Subtype.ext
      (ht a.toMul.val n hn (by simpa using congrArg Subtype.val hh)))
  obtain ⟨m, ⟨e⟩⟩ := free_abelian hfree
  have hall (s : Finset (Fin m)) : P (coordinates e s) := by
    induction s using Finset.induction_on with
    | empty =>
      have he : coordinates e ∅ = ⊥ := by
        apply eq_bot_iff.mpr
        rintro _ ⟨t, rfl, ht⟩
        have ht' : e (.ofMul t) = 0 := funext fun i ↦ ht i (Finset.notMem_empty _)
        have : t = 1 := congrArg Additive.toMul (e.injective (ht'.trans (map_zero e).symm))
        rw [this]
        exact one_mem _
      rwa [he]
    | @insert i s hi ih =>
      obtain ⟨g, hg⟩ := coordinates_step e hi
      exact step hg ih
  have htop : coordinates e Finset.univ = H := by
    apply le_antisymm
    · rintro _ ⟨t, rfl, -⟩
      exact t.property
    exact fun g hg ↦ ⟨⟨g, hg⟩, rfl, fun i hi ↦ (hi (Finset.mem_univ _)).elim⟩
  exact htop ▸ hall _

end TopologyByExample.CWComplexes.CyclicChains
