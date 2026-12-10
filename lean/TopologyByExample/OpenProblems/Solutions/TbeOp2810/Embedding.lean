/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.LinearAlgebra.LinearPMap
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.Zorn

/-!
# Embedding an abelian group into a direct sum of countable circle subgroups

Let `D₀` be the image of `ℚ + √2 ℚ` in the additive circle `ℝ/ℤ`. It is a countable divisible
subgroup containing elements of every additive order (finite or infinite). Every abelian group `G`
admits an injective homomorphism into the direct sum of `G` copies of `D₀`, that is, into the
finitely supported functions `G →₀ D₀`. This is a standard algebraic fact; it is proved here by a
Zorn argument over partial injective homomorphisms whose supports lie inside their domains, each
of which extends to one more element because `D₀` is divisible and has elements of every order.
Transporting along the injective homomorphism from the additive circle to the unit circle gives
`exists_embedding`: an injective homomorphism `h : G →* (G → Circle)` such that each `h x` has
finite support and all values of `h` lie in a fixed countable subset of the circle.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) for Open
Problem 9.9.4 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008),
and checked by the agents and by Lean. An alternative route through divisible hulls appears in
M. Tkachenko, *Report on solutions to open problems from the book "Topological Groups and Related
Structures"*, Questions Answers Gen. Topology 37 (2019), proof of Theorem 3.6, which was read.
A related statement, that every abelian group embeds in a direct sum of countable abelian groups,
is `TbeOp1944.CountableDecomposition.exists_injective_directSum`; here every summand is the same
countable subgroup `D₀` of the circle, which gives the characters needed directly.
Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2810.Embedding

/-- The homomorphism `(a, b) ↦ a + √2 b` from `ℚ × ℚ` to the additive circle `ℝ/ℤ`. -/
noncomputable def ratSqrtTwoHom : ℚ × ℚ →+ AddCircle (1 : ℝ) where
  toFun p := ((p.1 + √2 * p.2 : ℝ) : AddCircle (1 : ℝ))
  map_zero' := by simp
  map_add' p q := by
    rw [← AddCircle.coe_add]
    congr 1
    simp only [Prod.fst_add, Prod.snd_add]
    push_cast
    ring

/-- The countable divisible subgroup `D₀` of `ℝ/ℤ`: the image of `ℚ + √2 ℚ`. -/
noncomputable def circleSub : AddSubgroup (AddCircle (1 : ℝ)) := ratSqrtTwoHom.range

/-- `D₀` is countable. -/
theorem circleSub_countable : (circleSub : Set (AddCircle (1 : ℝ))).Countable := by
  have : (circleSub : Set (AddCircle (1 : ℝ))) = Set.range ratSqrtTwoHom := by
    ext x
    simp [circleSub]
  rw [this]
  exact Set.countable_range _

/-- `D₀` is divisible. -/
theorem exists_nsmul_eq_of_mem {d : AddCircle (1 : ℝ)} (hd : d ∈ circleSub) {n : ℕ}
    (hn : n ≠ 0) : ∃ y ∈ circleSub, n • y = d := by
  obtain ⟨p, rfl⟩ := hd
  refine ⟨ratSqrtTwoHom ((n : ℚ)⁻¹ • p), ⟨_, rfl⟩, ?_⟩
  rw [← map_nsmul, ← Nat.cast_smul_eq_nsmul ℚ, smul_smul,
    mul_inv_cancel₀ (by exact_mod_cast hn), one_smul]

/-- `D₀` has elements of every additive order `n`, where order `0` means infinite order. -/
theorem exists_mem_addOrderOf_eq (n : ℕ) : ∃ c ∈ circleSub, addOrderOf c = n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · refine ⟨ratSqrtTwoHom (0, 1), ⟨_, rfl⟩, ?_⟩
    rw [addOrderOf_eq_zero_iff']
    intro k hk hzero
    change k • ((((0 : ℚ) : ℝ) + √2 * ((1 : ℚ) : ℝ) : ℝ) : AddCircle (1 : ℝ)) = 0 at hzero
    rw [← AddCircle.coe_nsmul, AddCircle.coe_eq_zero_iff] at hzero
    obtain ⟨m, hm⟩ := hzero
    apply irrational_sqrt_two
    refine ⟨(m : ℚ) / k, ?_⟩
    have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
    simp only [zsmul_eq_mul, nsmul_eq_mul, mul_one, Rat.cast_zero, Rat.cast_one, zero_add] at hm
    push_cast
    rw [hm]
    field_simp
  · refine ⟨ratSqrtTwoHom ((n : ℚ)⁻¹, 0), ⟨_, rfl⟩, ?_⟩
    have : ratSqrtTwoHom ((n : ℚ)⁻¹, 0) = (((1 : ℝ) / n : ℝ) : AddCircle (1 : ℝ)) := by
      change ((((n : ℚ)⁻¹ : ℚ) + √2 * ((0 : ℚ) : ℝ) : ℝ) : AddCircle (1 : ℝ)) = _
      push_cast
      simp
    rw [this, AddCircle.addOrderOf_period_div hn]

/-- Coordinatewise division in `D₀` with support control. -/
theorem exists_root_finsupp {ι : Type*} (d : ι →₀ AddCircle (1 : ℝ)) (hd : ∀ i, d i ∈ circleSub)
    {n : ℕ} (hn : n ≠ 0) :
    ∃ y : ι →₀ AddCircle (1 : ℝ), (∀ i, y i ∈ circleSub) ∧ (∀ i, y i ≠ 0 → d i ≠ 0) ∧
      n • y = d := by
  classical
  let r : AddCircle (1 : ℝ) → AddCircle (1 : ℝ) := fun x =>
    if h : x ∈ circleSub ∧ x ≠ 0 then (exists_nsmul_eq_of_mem h.1 hn).choose else 0
  have r0 : r 0 = 0 := by simp [r]
  refine ⟨d.mapRange r r0, fun i => ?_, fun i => ?_, ?_⟩
  · rw [Finsupp.mapRange_apply]
    by_cases h : d i ∈ circleSub ∧ d i ≠ 0
    · dsimp only [r]
      rw [dite_eq_left_of_eq_true (eq_true h)]
      exact (exists_nsmul_eq_of_mem h.1 hn).choose_spec.1
    · dsimp only [r]
      rw [dite_eq_right_of_eq_false (eq_false h)]
      exact zero_mem _
  · rw [Finsupp.mapRange_apply]
    intro hne hzero
    exact hne (by rw [hzero, r0])
  · ext i
    rw [Finsupp.smul_apply, Finsupp.mapRange_apply]
    by_cases h : d i = 0
    · rw [h, r0, smul_zero]
    · have h' : d i ∈ circleSub ∧ d i ≠ 0 := ⟨hd i, h⟩
      dsimp only [r]
      rw [dite_eq_left_of_eq_true (eq_true h')]
      exact (exists_nsmul_eq_of_mem h'.1 hn).choose_spec.2

variable {M : Type*} [AddCommGroup M]

/-- A partial homomorphism `f` into `M →₀ ℝ/ℤ` is *good* if it is injective, the support of each
value lies inside the domain of `f`, and all coordinates lie in `D₀`. -/
def IsGood (f : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ))) : Prop :=
  (∀ x : f.domain, f x = 0 → (x : M) = 0) ∧ (∀ (x : f.domain) (i : M), f x i ≠ 0 → i ∈ f.domain) ∧
    ∀ (x : f.domain) (i : M), f x i ∈ circleSub

/-- The empty partial homomorphism is good. -/
theorem isGood_bot : IsGood (⊥ : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ))) := by
  have h0 : ∀ x : (⊥ : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ))).domain, x = 0 := fun x =>
    Subtype.ext ((Submodule.mem_bot ℤ).1 x.property)
  refine ⟨fun x _ => by rw [h0 x]; rfl, fun x i hi => ?_, fun x i => ?_⟩
  · rw [h0 x, LinearPMap.map_zero] at hi
    exact absurd rfl hi
  · rw [h0 x, LinearPMap.map_zero]
    exact zero_mem _

/-- One-step extension of a good partial homomorphism to a new element `g`. -/
theorem exists_good_extension {f : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ))} (hf : IsGood f) {g : M}
    (hg : g ∉ f.domain) : ∃ F, IsGood F ∧ f ≤ F ∧ g ∈ F.domain := by
  classical
  obtain ⟨hf1, hf2, hf3⟩ := hf
  set n := addOrderOf (QuotientAddGroup.mk g : M ⧸ f.domain.toAddSubgroup) with hn_def
  have hk : ∀ k : ℤ, k • g ∈ f.domain ↔ (n : ℤ) ∣ k := by
    intro k
    rw [hn_def, addOrderOf_dvd_iff_zsmul_eq_zero, ← QuotientAddGroup.mk_zsmul,
      QuotientAddGroup.eq_zero_iff]
    rfl
  obtain ⟨c, hcD, hc⟩ := exists_mem_addOrderOf_eq n
  have hcz : ∀ k : ℤ, k • c = 0 ↔ (n : ℤ) ∣ k := fun k => by
    rw [← hc]
    exact addOrderOf_dvd_iff_zsmul_eq_zero.symm
  have hng : (n : ℤ) • g ∈ f.domain := (hk n).2 dvd_rfl
  obtain ⟨y, hyD, hysupp, hy⟩ : ∃ y : M →₀ AddCircle (1 : ℝ), (∀ i, y i ∈ circleSub) ∧
      (∀ i, y i ≠ 0 → i ∈ f.domain) ∧ (n : ℤ) • y = f ⟨_, hng⟩ := by
    by_cases hn0 : n = 0
    · refine ⟨0, fun _ => zero_mem _, fun i hi => absurd rfl hi, ?_⟩
      have : (⟨(n : ℤ) • g, hng⟩ : f.domain) = 0 := Subtype.ext (by simp [hn0])
      rw [this, LinearPMap.map_zero, smul_zero]
    · obtain ⟨y, hyD, hys, hy⟩ := exists_root_finsupp (f ⟨_, hng⟩) (hf3 _) hn0
      exact ⟨y, hyD, fun i hi => hf2 _ i (hys i hi), by rw [natCast_zsmul, hy]⟩
  set z := y + Finsupp.single g c with hz
  have H : ∀ (k : ℤ) (h : k • g ∈ f.domain), f ⟨k • g, h⟩ = k • z := by
    intro k h
    obtain ⟨m, rfl⟩ := (hk k).1 h
    have : (⟨((n : ℤ) * m) • g, h⟩ : f.domain) = m • ⟨_, hng⟩ :=
      Subtype.ext (by simp [mul_comm, mul_smul])
    rw [this, LinearPMap.map_smul, ← hy, hz, smul_add, Finsupp.smul_single,
      (hcz _).2 (dvd_mul_right _ _), Finsupp.single_zero, add_zero, smul_smul, mul_comm]
  have H0 : ∀ k : ℤ, k • g = 0 → (RingHom.id ℤ) k • z = 0 := by
    intro k hk0
    rw [RingHom.id_apply, ← H k (by rw [hk0]; exact zero_mem _)]
    have : (⟨k • g, by rw [hk0]; exact zero_mem _⟩ : f.domain) = 0 := Subtype.ext hk0
    rw [this, LinearPMap.map_zero]
  set G' := LinearPMap.mkSpanSingleton' g z H0
  have hG' : ∀ (k : ℤ) (h), G' ⟨k • g, h⟩ = k • z := fun k h =>
    LinearPMap.mkSpanSingleton'_apply g z H0 k h
  have compat : ∀ (x : f.domain) (w : G'.domain), (x : M) = w → f x = G' w := by
    rintro ⟨x, hx⟩ ⟨w, hw⟩ hxw
    obtain ⟨k, rfl⟩ := Submodule.mem_span_singleton.1 hw
    simp only at hxw
    subst hxw
    rw [H, hG']
  set F := f.sup G' compat
  have hF : ∀ x : F.domain, ∃ (a : f.domain) (k : ℤ), (a : M) + k • g = x ∧
      F x = f a + k • z := by
    intro x
    obtain ⟨a, ha, b, hb, hab⟩ := Submodule.mem_sup.1 x.property
    obtain ⟨k, rfl⟩ := Submodule.mem_span_singleton.1 hb
    refine ⟨⟨a, ha⟩, k, hab, ?_⟩
    rw [LinearPMap.sup_apply compat ⟨a, ha⟩ ⟨k • g, hb⟩ x hab, hG']
  have hfg : ∀ a : f.domain, f a g = 0 := fun a => by
    by_contra h
    exact hg (hf2 a g h)
  have hle : f ≤ F := LinearPMap.left_le_sup f G' compat
  refine ⟨F, ⟨fun x hx => ?_, fun x i hi => ?_, fun x i => ?_⟩, hle,
    Submodule.mem_sup_right (Submodule.mem_span_singleton_self g)⟩
  · obtain ⟨a, k, hax, hFx⟩ := hF x
    have hcoord : k • c = 0 := by
      have := congrArg (fun v => v g) (hFx.symm.trans hx)
      have hyg : y g = 0 := by
        by_contra h
        exact hg (hysupp g h)
      simpa [hz, hfg a, hyg] using this
    have hkg := (hk k).2 ((hcz k).1 hcoord)
    have hsum : (⟨(a : M) + k • g, add_mem a.property hkg⟩ : f.domain) = a + ⟨k • g, hkg⟩ :=
      rfl
    rw [← hax]
    exact hf1 ⟨_, add_mem a.property hkg⟩ (by rw [hsum, LinearPMap.map_add, H, ← hFx, hx])
  · obtain ⟨a, k, -, hFx⟩ := hF x
    by_contra hiF
    have hif : i ∉ f.domain := fun h => hiF (hle.1 h)
    have hfa : f a i = 0 := by
      by_contra h
      exact hif (hf2 a i h)
    have hyi : y i = 0 := by
      by_contra h
      exact hif (hysupp i h)
    have hgi : g ≠ i := by
      rintro rfl
      exact hiF (Submodule.mem_sup_right (Submodule.mem_span_singleton_self g))
    apply hi
    simp [hFx, hz, hfa, hyi, hgi]
  · obtain ⟨a, k, -, hFx⟩ := hF x
    rw [hFx, Finsupp.add_apply, Finsupp.smul_apply, hz, Finsupp.add_apply, Finsupp.single_apply]
    refine add_mem (hf3 a i) (zsmul_mem (add_mem (hyD i) ?_) k)
    split_ifs
    · exact hcD
    · exact zero_mem _

/-- A good partial homomorphism defined on all of `M`. -/
theorem exists_good_top :
    ∃ f : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ)), IsGood f ∧ f.domain = ⊤ := by
  obtain ⟨m, -, hm⟩ := zorn_le_nonempty₀ {f : M →ₗ.[ℤ] (M →₀ AddCircle (1 : ℝ)) | IsGood f}
    (fun c hcs hc y hy => by
      have hdir := hc.directedOn
      set S := LinearPMap.sSup c hdir
      have hS : ∀ x : S.domain, ∃ f ∈ c, ∃ hx : (x : M) ∈ f.domain, S x = f ⟨x, hx⟩ := by
        intro x
        obtain ⟨f, hfc, hx⟩ := (LinearPMap.mem_domain_sSup_iff ⟨y, hy⟩ hdir).1 x.property
        exact ⟨f, hfc, hx, LinearPMap.sSup_apply hdir hfc ⟨x, hx⟩⟩
      refine ⟨S, ⟨fun x hx => ?_, fun x i hi => ?_, fun x i => ?_⟩,
        fun f hf => LinearPMap.le_sSup hdir hf⟩
      · obtain ⟨f, hfc, hxf, he⟩ := hS x
        exact (hcs hfc).1 ⟨x, hxf⟩ (he ▸ hx)
      · obtain ⟨f, hfc, hxf, he⟩ := hS x
        exact (LinearPMap.le_sSup hdir hfc).1 ((hcs hfc).2.1 ⟨x, hxf⟩ i (he ▸ hi))
      · obtain ⟨f, hfc, hxf, he⟩ := hS x
        rw [he]
        exact (hcs hfc).2.2 ⟨x, hxf⟩ i)
    ⊥ isGood_bot
  refine ⟨m, hm.1, eq_top_iff.2 fun g _ => ?_⟩
  by_contra hg
  obtain ⟨F, hF, hle, hgF⟩ := exists_good_extension hm.1 hg
  exact hg ((hm.2 hF hle).1 hgF)

/-- Every abelian group embeds into the finitely supported functions `M →₀ D₀`. -/
theorem exists_addEmbedding (M : Type*) [AddCommGroup M] :
    ∃ h : M →+ (M →₀ AddCircle (1 : ℝ)), Injective h ∧ ∀ x i, h x i ∈ circleSub := by
  obtain ⟨f, ⟨hf1, -, hf3⟩, htop⟩ := exists_good_top (M := M)
  have hmem : ∀ x : M, x ∈ f.domain := fun x => htop ▸ Submodule.mem_top
  let h : M →+ (M →₀ AddCircle (1 : ℝ)) :=
    { toFun x := f ⟨x, hmem x⟩
      map_zero' := f.map_zero
      map_add' x y := f.map_add ⟨x, hmem x⟩ ⟨y, hmem y⟩ }
  refine ⟨h, (injective_iff_map_eq_zero h).2 fun x hx => hf1 ⟨x, hmem x⟩ hx,
    fun x i => hf3 _ i⟩

/-- Every abelian group `G` admits an injective homomorphism `h : G →* (G → Circle)` such that
each `h x` differs from `1` at only finitely many coordinates and all values of `h` lie in a fixed
countable subset `D` of the circle. -/
theorem exists_embedding (G : Type*) [CommGroup G] :
    ∃ (h : G →* (G → Circle)) (D : Set Circle), D.Countable ∧ Function.Injective h ∧
      (∀ x, {i | h x i ≠ 1}.Finite) ∧ ∀ x i, h x i ∈ D := by
  obtain ⟨hA, hinj, hD⟩ := exists_addEmbedding (Additive G)
  let h : G →* (G → Circle) :=
    { toFun x := fun i => AddCircle.toCircle (hA (Additive.ofMul x) (Additive.ofMul i))
      map_one' := by
        funext i
        simp
      map_mul' x y := by
        funext i
        simp [AddCircle.toCircle_add] }
  refine ⟨h, AddCircle.toCircle '' (circleSub : Set (AddCircle (1 : ℝ))),
    circleSub_countable.image _, fun x y hxy => ?_, fun x => ?_, fun x i => ⟨_, hD _ _, rfl⟩⟩
  · have : hA (Additive.ofMul x) = hA (Additive.ofMul y) := by
      ext j
      exact AddCircle.injective_toCircle one_ne_zero (congrFun hxy (Additive.toMul j))
    exact Additive.ofMul.injective (hinj this)
  · refine ((hA (Additive.ofMul x)).support.finite_toSet.preimage
      Additive.ofMul.injective.injOn).subset fun i hi => ?_
    simp only [Set.mem_preimage, Finset.mem_coe, Finsupp.mem_support_iff]
    intro h0
    apply hi
    change AddCircle.toCircle (hA (Additive.ofMul x) (Additive.ofMul i)) = 1
    rw [h0, AddCircle.toCircle_zero]

end TopologyByExample.OpenProblems.Solutions.TbeOp2810.Embedding
