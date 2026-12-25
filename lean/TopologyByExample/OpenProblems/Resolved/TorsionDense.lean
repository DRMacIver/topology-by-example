/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
import Mathlib.Algebra.Module.ZMod
import Mathlib.Analysis.Complex.Cardinality
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import TopologyByExample.OpenProblems.Resolved.Characters
import Mathlib.SetTheory.Cardinal.Finsupp

/-!
# Precompact torsion groups without proper dense subgroups

Let `κ` be the successor of the cardinality of the continuum. A precompact abelian torsion group
of cardinality `κ` and weight `κ` has a proper dense subgroup. This refutes the version of a
question of Comfort in which every infinite cardinal is asked to be the cardinality and the weight
of a precompact abelian torsion group without proper dense subgroups.

If there is no proper dense subgroup, then for every nontrivial character `χ` the group `Γ` of the
continuous characters has a nontrivial element whose kernel contains the kernel of `χ`. We consider
the characters that are trivial on the elements of order prime to `p`. The elements of `Γ` and
countably many further data determine such a character up to a character of finite order, so there
are at most `κ` of them. On the other hand, there is a prime `p` for which `κ` many elements have
order `p`, and then there are `2 ^ κ` such characters.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Cardinal
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.TorsionDense

open Characters

section Roots

private theorem exists_pow_eq {w z : Circle} {n : ℕ} (hn : n ≠ 0) (hw : orderOf w = n)
    (hz : z ^ n = 1) : ∃ i : ℕ, w ^ i = z := by
  have h1 : IsPrimitiveRoot (Circle.coeHom w) n :=
    (hw ▸ IsPrimitiveRoot.orderOf w).map_of_injective Circle.coe_injective
  have : NeZero n := ⟨hn⟩
  obtain ⟨i, -, hi⟩ := h1.eq_pow_of_pow_eq_one (ξ := (z : ℂ)) (by
    rw [← Circle.coe_pow, hz, Circle.coe_one])
  exact ⟨i, Circle.ext (by rw [Circle.coe_pow]; exact hi)⟩

/-- The points of the circle whose order is a power of `p`. -/
private def roots (p : ℕ) : Set Circle := {z | ∃ k : ℕ, z ^ p ^ k = 1}

private theorem countable_roots {p : ℕ} (hp : p.Prime) : (roots p).Countable := by
  have h : roots p = ⋃ k : ℕ, {z | z ^ p ^ k = 1} := by
    ext z
    simp [roots]
  rw [h]
  refine countable_iUnion fun k ↦ Set.Finite.countable ?_
  refine Set.Finite.of_finite_image (f := ((↑) : Circle → ℂ)) ?_ Circle.coe_injective.injOn
  refine ((Polynomial.nthRoots (p ^ k) (1 : ℂ)).toFinset.finite_toSet).subset ?_
  rintro _ ⟨z, hz, rfl⟩
  rw [Finset.mem_coe, Multiset.mem_toFinset, Polynomial.mem_nthRoots (pow_pos hp.pos k),
    ← Circle.coe_pow, show z ^ p ^ k = 1 from hz, Circle.coe_one]

private theorem exists_pow_eq_of_ne {p : ℕ} (hp : p.Prime) {w z : Circle} {k : ℕ}
    (hw : w ∈ roots p) (hwk : w ^ p ^ k ≠ 1) (hz : z ^ p ^ k = 1) : ∃ i : ℕ, w ^ i = z := by
  obtain ⟨m, hm⟩ := hw
  obtain ⟨j, -, hj⟩ := (Nat.dvd_prime_pow hp).1 (orderOf_dvd_of_pow_eq_one hm)
  have hkj : k ≤ j := by
    by_contra! h
    exact hwk (orderOf_dvd_iff_pow_eq_one.1 (hj ▸ pow_dvd_pow p h.le))
  refine exists_pow_eq (pow_ne_zero _ hp.ne_zero) hj ?_
  obtain ⟨c, hc⟩ := pow_dvd_pow p hkj
  rw [hc, pow_mul, hz, one_pow]

end Roots

section Count

variable {G : Type} [CommGroup G]

/-- The characters that are trivial on the elements of order prime to `p`. -/
private def primary (G : Type) [CommGroup G] (p : ℕ) : Subgroup (G →* Circle) where
  carrier := {χ | ∀ g, (orderOf g).Coprime p → χ g = 1}
  one_mem' _ _ := rfl
  mul_mem' hχ hψ g hg := by rw [MonoidHom.mul_apply, hχ g hg, hψ g hg, one_mul]
  inv_mem' hχ g hg := by rw [MonoidHom.inv_apply, hχ g hg, inv_one]

private theorem mem_roots {p : ℕ} (hp : p.Prime) (hG : ∀ g : G, orderOf g ≠ 0) {χ : G →* Circle}
    (hχ : χ ∈ primary G p) (g : G) : χ g ∈ roots p := by
  obtain ⟨a, m, hm, ha⟩ := Nat.exists_eq_pow_mul_and_not_dvd (hG g) p hp.ne_one
  refine ⟨a, ?_⟩
  rw [← map_pow]
  refine hχ _ ?_
  rw [orderOf_pow_of_dvd (pow_ne_zero _ hp.ne_zero) (ha ▸ dvd_mul_right _ _), ha,
    Nat.mul_div_cancel_left _ (pow_pos hp.pos a)]
  exact ((Nat.Prime.coprime_iff_not_dvd hp).2 hm).symm

private theorem mk_le_of_quotient {A B : Type} [CommGroup A] {S : Set A} {U : Set A} (f : S → B)
    {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hB : #B ≤ κ) (hU : #U ≤ κ)
    (h : ∀ x y : S, f x = f y → x.val / y.val ∈ U) : #S ≤ κ := by
  refine (mk_le_mk_mul_of_mk_preimage_le (c := κ) f fun b ↦ ?_).trans
    ((mul_le_mul_left hB κ).trans (mul_eq_self hκ).le)
  rcases (f ⁻¹' {b}).eq_empty_or_nonempty with h0 | ⟨y, hy⟩
  · rw [h0, mk_eq_zero]
    exact zero_le
  · refine (mk_le_of_injective (f := fun x : f ⁻¹' {b} ↦
      (⟨x.val.val / y.val, h _ _ (x.property.trans hy.symm)⟩ : U)) fun x x' hxx ↦ ?_).trans hU
    exact Subtype.ext (Subtype.ext (div_left_injective (congrArg Subtype.val hxx)))

variable {Γ : Subgroup (G →* Circle)}

private theorem exists_eq_pow (hD : ∀ χ : G →* Circle, χ ≠ 1 → ∃ γ ∈ Γ, γ ≠ 1 ∧
    ∀ g, χ g = 1 → γ g = 1) {p : ℕ} (hp : p.Prime) {χ : G →* Circle} (hχ : χ ^ p = 1) :
    ∃ γ ∈ Γ, ∃ m : ℕ, χ = γ ^ m := by
  by_cases h1 : χ = 1
  · exact ⟨1, Γ.one_mem, 0, by rw [h1, pow_zero]⟩
  obtain ⟨γ, hγ, hγ1, hker⟩ := hD χ h1
  obtain ⟨g₀, hg₀⟩ : ∃ g, γ g ≠ 1 := by
    by_contra! h
    exact hγ1 (MonoidHom.ext h)
  have hχp (g : G) : χ g ^ p = 1 := DFunLike.congr_fun hχ g
  have hp' : Fact p.Prime := ⟨hp⟩
  have hu : orderOf (χ g₀) = p := orderOf_eq_prime (hχp g₀) (mt (hker g₀) hg₀)
  have hv : orderOf (γ g₀) = p := orderOf_eq_prime (by
    rw [← map_pow]
    exact hker _ (by rw [map_pow, hχp])) hg₀
  obtain ⟨m, hm⟩ := exists_pow_eq hp.ne_zero hv (hχp g₀)
  refine ⟨γ, hγ, m, MonoidHom.ext fun g ↦ ?_⟩
  obtain ⟨j, hj⟩ := exists_pow_eq hp.ne_zero hu (hχp g)
  have h2 : γ (g / g₀ ^ j) = 1 := hker _ (by rw [map_div, map_pow, hj, div_self'])
  rw [map_div, map_pow, div_eq_one] at h2
  rw [MonoidHom.pow_apply, h2, ← pow_mul, mul_comm, pow_mul, hm, hj]

variable {κ : Cardinal.{0}}

private theorem mk_pow_eq_one_le (hκ : ℵ₀ ≤ κ) (hΓ : #Γ ≤ κ)
    (hD : ∀ χ : G →* Circle, χ ≠ 1 → ∃ γ ∈ Γ, γ ≠ 1 ∧ ∀ g, χ g = 1 → γ g = 1) {p : ℕ}
    (hp : p.Prime) (k : ℕ) : #{χ : G →* Circle | χ ^ p ^ k = 1} ≤ κ := by
  induction k with
  | zero =>
    refine le_trans ?_ (one_le_aleph0.trans hκ)
    refine le_one_iff_subsingleton.2 ⟨fun x y ↦ Subtype.ext ?_⟩
    have h1 (z : {χ : G →* Circle | χ ^ p ^ 0 = 1}) : z.val = 1 := by simpa using z.property
    rw [h1, h1]
  | succ k ih =>
    have h1 : #{χ : G →* Circle | χ ^ p = 1} ≤ κ := by
      choose γ hγ m hm using fun χ : {χ : G →* Circle | χ ^ p = 1} ↦ exists_eq_pow hD hp χ.property
      refine (mk_le_of_injective (f := fun χ ↦ ((⟨γ χ, hγ χ⟩ : Γ), m χ)) fun χ ψ h ↦ ?_).trans ?_
      · obtain ⟨h2, h3⟩ := Prod.mk.inj h
        exact Subtype.ext (by rw [hm χ, hm ψ, show γ χ = γ ψ from congrArg Subtype.val h2, h3])
      · rw [mk_prod, lift_id, lift_id, mk_nat]
        exact (mul_le_mul_left hΓ _).trans (mul_aleph0_eq hκ).le
    refine mk_le_of_quotient (S := {χ : G →* Circle | χ ^ p ^ (k + 1) = 1})
      (fun χ ↦ (⟨χ.val ^ p, by
        have h2 : χ.val ^ p ^ (k + 1) = 1 := χ.property
        rw [mem_ofPred_eq, ← pow_mul, ← pow_succ', h2]⟩ : {χ : G →* Circle | χ ^ p ^ k = 1}))
          hκ ih h1 fun x y hxy ↦ ?_
    rw [mem_ofPred_eq, div_pow, div_eq_one]
    exact congrArg Subtype.val hxy

private theorem mk_primary_le (hκ : 𝔠 ≤ κ) (hG : ∀ g : G, orderOf g ≠ 0) (hΓ : #Γ ≤ κ)
    (hD : ∀ χ : G →* Circle, χ ≠ 1 → ∃ γ ∈ Γ, γ ≠ 1 ∧ ∀ g, χ g = 1 → γ g = 1) {p : ℕ}
    (hp : p.Prime) : #(primary G p) ≤ κ := by
  have hκ0 : ℵ₀ ≤ κ := aleph0_le_continuum.trans hκ
  let U : Set (G →* Circle) := {χ | ∃ k : ℕ, χ ^ p ^ k = 1}
  have hU : #U ≤ κ := by
    have h : U = ⋃ k : ℕ, {χ | χ ^ p ^ k = 1} := by
      ext χ
      simp [U]
    rw [h]
    refine (mk_iUnion_le _).trans ?_
    rw [mk_nat]
    exact (mul_le_mul_right (ciSup_le' fun k ↦ mk_pow_eq_one_le hκ0 hΓ hD hp k) _).trans
      (aleph0_mul_eq hκ0).le
  let N : Set (G →* Circle) := (primary G p : Set (G →* Circle)) \ U
  have hdata (χ : N) : ∃ x : Γ × (roots p → Circle), x.1.val ≠ 1 ∧
      ∀ g, x.2 ⟨χ.val g, mem_roots hp hG χ.property.1 g⟩ = x.1.val g := by
    have hχ1 : χ.val ≠ 1 := fun h ↦ χ.property.2 ⟨0, by rw [h, one_pow]⟩
    obtain ⟨γ, hγ, hγ1, hker⟩ := hD χ.val hχ1
    classical
    refine ⟨(⟨γ, hγ⟩, fun z ↦ if h : ∃ g, χ.val g = z.val then γ h.choose else 1), hγ1,
      fun g ↦ ?_⟩
    have h : ∃ g', χ.val g' = χ.val g := ⟨g, rfl⟩
    dsimp only
    rw [dite_eq_left h, ← div_eq_one, ← map_div]
    exact hker _ (by rw [map_div, h.choose_spec, div_self'])
  choose x hx1 hx using hdata
  have hsurj (χ : N) (z : Circle) (hz : z ∈ roots p) : ∃ g, χ.val g = z := by
    obtain ⟨k, hk⟩ := hz
    have h1 : χ.val ^ p ^ k ≠ 1 := fun h ↦ χ.property.2 ⟨k, h⟩
    obtain ⟨g, hg⟩ : ∃ g, χ.val g ^ p ^ k ≠ 1 := by
      by_contra! h
      exact h1 (MonoidHom.ext h)
    obtain ⟨i, hi⟩ := exists_pow_eq_of_ne hp (mem_roots hp hG χ.property.1 g) hg hk
    exact ⟨g ^ i, by rw [map_pow, hi]⟩
  have hN : #N ≤ κ := by
    refine mk_le_of_quotient x hκ0 ?_ hU fun χ χ₀ hχ ↦ ?_
    · rw [mk_prod, lift_id, lift_id]
      refine (mul_le_mul' hΓ ?_).trans (mul_eq_self hκ0).le
      have h1 : #Circle ≤ 𝔠 := (mk_le_of_injective Circle.coe_injective).trans mk_complex.le
      have h2 : #(roots p) ≤ ℵ₀ := (countable_roots hp).le_aleph0
      calc #(roots p → Circle) = #Circle ^ #(roots p) := by simp
        _ ≤ 𝔠 ^ #(roots p) := power_le_power_right h1
        _ ≤ 𝔠 ^ ℵ₀ := power_le_power_left continuum_ne_zero h2
        _ = 𝔠 := continuum_power_aleph0
        _ ≤ κ := hκ
    · obtain ⟨g₀, hg₀⟩ : ∃ g, (x χ₀).1.val g ≠ 1 := by
        by_contra! h
        exact hx1 χ₀ (MonoidHom.ext h)
      obtain ⟨k, hk⟩ := mem_roots hp hG χ₀.property.1 g₀
      refine ⟨k, MonoidHom.ext fun g ↦ ?_⟩
      by_contra hne
      have hw : (χ.val / χ₀.val) g ∈ roots p :=
        mem_roots hp hG ((primary G p).div_mem χ.property.1 χ₀.property.1) g
      obtain ⟨i, hi⟩ := exists_pow_eq_of_ne hp hw hne hk
      obtain ⟨h, hh⟩ := hsurj χ₀ (χ.val g) (mem_roots hp hG χ.property.1 g)
      have h1 : (x χ₀).1.val h = (x χ₀).1.val g := by
        have h2 := hx χ g
        rw [hχ] at h2
        rw [← h2, ← hx χ₀ h]
        exact congrArg (x χ₀).2 (Subtype.ext hh)
      have h3 : χ₀.val ((h / g) ^ i) = χ₀.val g₀ := by
        rw [map_pow, map_div, hh, ← hi]
        rfl
      refine hg₀ ?_
      have h4 : (x χ₀).1.val ((h / g) ^ i) = (x χ₀).1.val g₀ := by
        rw [← hx χ₀, ← hx χ₀]
        exact congrArg (x χ₀).2 (Subtype.ext h3)
      rw [← h4, map_pow, map_div, h1, div_self', one_pow]
  have hsub : (primary G p : Set (G →* Circle)) ⊆ U ∪ N := fun χ hχ ↦ by
    by_cases h : χ ∈ U
    · exact .inl h
    · exact .inr ⟨hχ, h⟩
  exact (mk_le_mk_of_subset hsub).trans ((mk_union_le _ _).trans
    ((add_le_add hU hN).trans (add_eq_self hκ0).le))

/-- Some prime order occurs often in a large torsion group. -/
private theorem exists_prime (hG : ∀ g : G, orderOf g ≠ 0) (h : 𝔠 < #G) :
    ∃ p : ℕ, p.Prime ∧ 𝔠 < #{g : G | g ^ p = 1} := by
  by_contra! hc
  have key (n : ℕ) : n ≠ 0 → #{g : G | g ^ n = 1} ≤ 𝔠 := by
    induction n using Nat.recOnMul with
    | zero => exact fun h ↦ (h rfl).elim
    | one =>
      refine fun _ ↦ le_trans ?_ (nat_lt_continuum 1).le
      rw [Nat.cast_one]
      refine le_one_iff_subsingleton.2 ⟨fun x y ↦ Subtype.ext ?_⟩
      have h1 (z : {g : G | g ^ 1 = 1}) : z.val = 1 := by simpa using z.property
      rw [h1, h1]
    | prime p hp => exact fun _ ↦ hc p hp
    | mul a b ha hb =>
      intro hab
      refine mk_le_of_quotient (S := {g : G | g ^ (a * b) = 1})
        (fun g ↦ (⟨g.val ^ a, by
          have h2 : g.val ^ (a * b) = 1 := g.property
          rwa [pow_mul] at h2⟩ : {g : G | g ^ b = 1})) aleph0_le_continuum
        (hb (right_ne_zero_of_mul hab)) (ha (left_ne_zero_of_mul hab)) fun x y hxy ↦ ?_
      rw [mem_ofPred_eq, div_pow, div_eq_one]
      exact congrArg Subtype.val hxy
  have h1 : (univ : Set G) = ⋃ n : ℕ, {g | g ^ (n + 1) = 1} := by
    refine (eq_univ_of_forall fun g ↦ mem_iUnion.2 ⟨orderOf g - 1, ?_⟩).symm
    rw [mem_ofPred_eq, Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.2 (hG g)), pow_orderOf_eq_one]
  refine h.not_ge ?_
  rw [← mk_univ, h1]
  refine (mk_iUnion_le _).trans ?_
  rw [mk_nat]
  exact (mul_le_mul_right (ciSup_le' fun k ↦ key _ k.succ_ne_zero) _).trans
    (aleph0_mul_eq aleph0_le_continuum).le

/-- A vector space has many linear functionals. -/
private theorem exists_functionals {W : Type} [AddCommGroup W] {p : ℕ} [Fact p.Prime]
    [Module (ZMod p) W] (h0 : ℵ₀ < #W) :
    ∃ (ι : Type) (f : Set ι → W →ₗ[ZMod p] ZMod p), #W ≤ #ι ∧ Injective f := by
  classical
  let b := Module.Basis.ofVectorSpace (ZMod p) W
  refine ⟨_, fun s ↦ b.constr ℕ fun i ↦ if i ∈ s then 1 else 0, ?_, fun s t hst ↦ ?_⟩
  · rw [b.repr.toEquiv.cardinal_eq] at h0 ⊢
    rcases finite_or_infinite (Module.Basis.ofVectorSpaceIndex (ZMod p) W) with h | h
    · exact (h0.not_ge mk_le_aleph0).elim
    · rw [mk_finsupp_of_infinite]
      exact max_le le_rfl (mk_le_aleph0.trans (aleph0_le_mk _))
  · ext i
    have h1 := LinearMap.congr_fun hst (b i)
    simp only [Module.Basis.constr_basis] at h1
    by_cases hs : i ∈ s <;> by_cases ht : i ∈ t <;> simp [hs, ht] at h1 ⊢

/-- An elementary abelian group has many characters. -/
private theorem exists_family {V : Type} [CommGroup V] {p : ℕ} (hp : p.Prime)
    (hV : ∀ v : V, v ^ p = 1) (h0 : ℵ₀ < #V) :
    ∃ (ι : Type) (θ : Set ι → V →* Circle), #V ≤ #ι ∧ Injective θ := by
  have hp' : Fact p.Prime := ⟨hp⟩
  let _ : Module (ZMod p) (Additive V) := AddCommGroup.zmodModule fun v ↦ hV v.toMul
  obtain ⟨ι, f, hι, hf⟩ := exists_functionals (W := Additive V) (p := p) h0
  refine ⟨ι, fun s ↦ (ZMod.toCircle.toMonoidHom).comp
    (AddMonoidHom.toMultiplicative (f s).toAddMonoidHom), hι, fun s t hst ↦ hf ?_⟩
  exact LinearMap.ext fun v ↦ ZMod.injective_toCircle (DFunLike.congr_fun hst v.toMul)

private theorem lt_mk_primary {p : ℕ} (hp : p.Prime) (h0 : ℵ₀ < #{g : G | g ^ p = 1}) :
    #{g : G | g ^ p = 1} < #(primary G p) := by
  let V : Subgroup G := (powMonoidHom p).ker
  let N : Subgroup G :=
    { carrier := {g | (orderOf g).Coprime p}
      one_mem' := by simp
      mul_mem' := fun {a b} ha hb ↦ Nat.Coprime.of_dvd_left
        ((Commute.all a b).orderOf_mul_dvd_mul_orderOf) (Nat.Coprime.mul_left ha hb)
      inv_mem' := fun {a} ha ↦ by
        rw [mem_ofPred_eq, orderOf_inv]
        exact ha }
  have hV : (V : Set G) = {g : G | g ^ p = 1} := by
    ext g
    rfl
  obtain ⟨ι, θ, hι, hθ⟩ := exists_family (V := V) hp (fun v ↦ Subtype.ext v.property)
    (by rw [← hV] at h0; exact h0)
  let j : V →* G ⧸ N := (QuotientGroup.mk' N).comp V.subtype
  have hj : Injective j := by
    refine (injective_iff_map_eq_one j).2 fun v hv ↦ Subtype.ext ?_
    have h1 : (orderOf v.val).Coprime p := (QuotientGroup.eq_one_iff v.val).1 hv
    have h2 : orderOf v.val ∣ p := orderOf_dvd_of_pow_eq_one v.property
    exact orderOf_eq_one_iff.1 (Nat.Coprime.eq_one_of_dvd h1 h2)
  choose χ hχ using fun s ↦ exists_extension hj (θ s)
  have hinj : Injective fun s ↦ (⟨(χ s).comp (QuotientGroup.mk' N), fun g hg ↦ by
      rw [MonoidHom.comp_apply, QuotientGroup.mk'_apply, (QuotientGroup.eq_one_iff g).2 hg,
        map_one]⟩ : primary G p) := by
    intro s t hst
    refine hθ (MonoidHom.ext fun v ↦ ?_)
    rw [← hχ, ← hχ]
    exact DFunLike.congr_fun (congrArg Subtype.val hst) v.val
  calc #{g : G | g ^ p = 1} = #V := by rw [← hV]; rfl
    _ ≤ #ι := hι
    _ < 2 ^ #ι := cantor _
    _ = #(Set ι) := mk_set.symm
    _ ≤ _ := mk_le_of_injective hinj

end Count

/-- If each infinite cardinal is the cardinality and the weight of a precompact abelian torsion
group without proper dense subgroups, then this holds for the successor of the continuum. -/
public theorem op3594 : ¬ TopologicalGroups.ComfortPrecompactAbelianTorsionNoProperDenseSubgroup
    := by
  intro h
  obtain ⟨G, _, _, _, _, hcard, hpre, htor, hw, hdense⟩ :=
    h (Order.succ 𝔠) (aleph0_le_continuum.trans (Order.le_succ _))
  have hG (g : G) : orderOf g ≠ 0 := by
    obtain ⟨n, hn, hg⟩ := htor g
    exact (orderOf_pos_iff.2 (isOfFinOrder_iff_pow_eq_one.2 ⟨n, hn, hg⟩)).ne'
  have hκ : 𝔠 ≤ #G := hcard ▸ Order.le_succ _
  have hΓ : #(chars G) ≤ #G := by
    refine (mk_chars_le hpre).trans ?_
    rw [hw]
    exact (mul_aleph0_eq (aleph0_le_continuum.trans hκ)).le
  have hD (χ : G →* Circle) (hχ : χ ≠ 1) : ∃ γ ∈ chars G, γ ≠ 1 ∧ ∀ g, χ g = 1 → γ g = 1 := by
    have h1 : ¬ Dense (χ.ker : Set G) := fun h ↦ by
      refine hχ (MonoidHom.ext fun g ↦ ?_)
      have h2 : g ∈ (χ.ker : Set G) := hdense _ h ▸ Set.mem_univ g
      exact h2
    obtain ⟨γ, hγ, hγs, hγ1⟩ := exists_char_of_not_dense hpre h1
    exact ⟨γ, hγ, hγ1, hγs⟩
  obtain ⟨p, hp, hpc⟩ := exists_prime hG (hcard ▸ Order.lt_succ _)
  have h1 := lt_mk_primary hp (aleph0_le_continuum.trans_lt hpc)
  have h2 := Order.succ_le_of_lt hpc
  rw [← hcard] at h2
  exact (h2.trans_lt h1).not_ge (mk_primary_le hκ hG hΓ hD hp)

end TopologyByExample.OpenProblems.Resolved.TorsionDense
