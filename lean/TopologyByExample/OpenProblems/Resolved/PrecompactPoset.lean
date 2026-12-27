/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
import Mathlib.Order.Filter.Ultrafilter.Defs
import Mathlib.Topology.Compactness.Compact
import TopologyByExample.OpenProblems.Resolved.Characters

/-!
# The poset of precompact topologies does not determine an abelian group

We give two infinite abelian groups that are not isomorphic although their posets of precompact
Hausdorff group topologies are isomorphic. This answers a question of Dikranjan and Shakhmatov
(*Open Problems in Topology II*, Chapter 41, Question 59).

Both groups consist of pairs `(d, x)`, where `d` is a point of the circle whose order is a power of
`2`, and `x j` is a point of the circle with `x j ^ 2 ^ j = 1`. In the first group almost all `x j`
are equal to `1`, in the second group almost all `x j` are equal to `d ^ 2`. Only the first group
has a nontrivial divisible subgroup. The groups have the same elements of order two.

By the theorem of Comfort and Ross we have to compare the groups of characters that separate points,
and it suffices to consider the values at the elements of order two. For each `N` we change the
coordinates `x j` with `j > N`. This gives almost homomorphisms between the two groups. The limits
of the characters along an ultrafilter give homomorphisms between the character groups that preserve
the values at the elements of order two. These homomorphisms are bijective.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.PrecompactPoset

open Characters

section Limit

variable {A B : Type} [CommGroup A] [CommGroup B]

/-- Limits of characters along almost homomorphisms. -/
private theorem exists_limit (τ : ℕ → B → A)
    (hτ : ∀ b b', ∀ᶠ N in atTop, τ N (b * b') = τ N b * τ N b') :
    ∃ Φ : (A →* Circle) →* (B →* Circle), ∀ b a, (∀ᶠ N in atTop, τ N b = a) →
      ∀ χ, Φ χ b = χ a := by
  let U : Ultrafilter ℕ := hyperfilter ℕ
  have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  have hlim (f : ℕ → Circle) : ∃ z, Tendsto f U (𝓝 z) := by
    obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (U.map f) (by simp)
    exact ⟨z, hz⟩
  choose L hL using hlim
  have hmul (f g h : ℕ → Circle) (hh : ∀ᶠ N in atTop, h N = f N * g N) : L h = L f * L g :=
    tendsto_nhds_unique (hL h) (((hL f).mul (hL g)).congr' (hU (hh.mono fun _ h ↦ h.symm)))
  let Ψ (χ : A →* Circle) : B →* Circle := MonoidHom.mk' (fun b ↦ L fun N ↦ χ (τ N b)) fun b b' ↦
    hmul _ _ _ ((hτ b b').mono fun N hN ↦ by rw [hN, map_mul])
  refine ⟨MonoidHom.mk' Ψ fun χ ψ ↦ MonoidHom.ext fun b ↦
    hmul _ _ _ (.of_forall fun N ↦ rfl), fun b a hb χ ↦ ?_⟩
  exact tendsto_nhds_unique (hL _) (tendsto_const_nhds.congr' (hU (hb.mono fun N hN ↦
    (congrArg χ hN).symm)))

/-- The character is trivial on the elements whose order divides `2 ^ n`. -/
private def Triv (n : ℕ) (χ : A →* Circle) : Prop := ∀ a, a ^ 2 ^ n = 1 → χ a = 1

private theorem exists_root {n : ℕ} {χ : A →* Circle} (h : Triv n χ) : ∃ ψ, ψ ^ 2 ^ n = χ := by
  let f : A →* A := powMonoidHom (2 ^ n)
  obtain ⟨ψ, hψ⟩ := exists_extension (QuotientGroup.kerLift_injective f)
    (QuotientGroup.lift f.ker χ fun a ha ↦ h a ha)
  refine ⟨ψ, MonoidHom.ext fun a ↦ ?_⟩
  rw [MonoidHom.pow_apply, ← map_pow]
  exact hψ (a : A ⧸ f.ker)

private theorem Triv.map {n : ℕ} {χ : A →* Circle} (h : Triv n χ)
    (E : (A →* Circle) →* (B →* Circle)) : Triv n (E χ) := by
  obtain ⟨ψ, rfl⟩ := exists_root h
  intro b hb
  rw [map_pow, MonoidHom.pow_apply, ← map_pow, hb, map_one]

/-- An endomorphism of the character group of a `2`-group that preserves the values at the
elements of order two is bijective. -/
private theorem bijective (hA : ∀ a : A, ∃ k : ℕ, a ^ 2 ^ k = 1)
    (E : (A →* Circle) →* (A →* Circle)) (hE : ∀ χ a, a ^ 2 = 1 → E χ a = χ a) :
    Bijective E := by
  let D : (A →* Circle) →* (A →* Circle) := E / MonoidHom.id _
  have hD (χ) : D χ = E χ / χ := rfl
  have hD1 {n : ℕ} {χ : A →* Circle} (h : Triv n χ) : Triv (n + 1) (D χ) := by
    obtain ⟨ψ, rfl⟩ := exists_root h
    intro a ha
    rw [map_pow, MonoidHom.pow_apply, ← map_pow, hD, MonoidHom.div_apply, hE, div_self']
    rw [← pow_mul, ← pow_succ, ha]
  constructor
  · refine (injective_iff_map_eq_one E).2 fun χ hχ ↦ ?_
    have h1 (n : ℕ) : Triv n χ := by
      induction n with
      | zero =>
        intro a ha
        rw [pow_zero, pow_one] at ha
        rw [ha, map_one]
      | succ n ih =>
        intro a ha
        have h2 := hD1 ih a ha
        rw [hD, hχ, one_div, MonoidHom.inv_apply, inv_eq_one] at h2
        exact h2
    refine MonoidHom.ext fun a ↦ ?_
    obtain ⟨k, hk⟩ := hA a
    exact h1 k a hk
  · intro ω
    let u : ℕ → (A →* Circle) := fun n ↦ Nat.rec ω (fun _ χ ↦ (D χ)⁻¹) n
    have hu (n : ℕ) : Triv n (u n) := by
      induction n with
      | zero =>
        intro a ha
        rw [pow_zero, pow_one] at ha
        rw [ha, map_one]
      | succ n ih =>
        intro a ha
        change (D (u n))⁻¹ a = 1
        rw [MonoidHom.inv_apply, hD1 ih a ha, inv_one]
    let c : ℕ → (A →* Circle) := fun N ↦ ∏ n ∈ Finset.range N, u n
    have hc (N : ℕ) : E (c N) = ω / u N := by
      induction N with
      | zero =>
        change E (∏ n ∈ Finset.range 0, u n) = ω / ω
        rw [Finset.prod_range_zero, map_one, div_self']
      | succ N ih =>
        change E (∏ n ∈ Finset.range (N + 1), u n) = ω / (D (u N))⁻¹
        rw [Finset.prod_range_succ, map_mul, hD]
        change E (c N) * E (u N) = _
        rw [ih, inv_div, div_div_eq_mul_div, div_mul_eq_mul_div]
    have hstab {a : A} {M : ℕ} (ha : a ^ 2 ^ M = 1) {N : ℕ} (hN : M ≤ N) : c N a = c M a := by
      induction N, hN using Nat.le_induction with
      | base => rfl
      | succ N hN ih =>
        change (∏ n ∈ Finset.range (N + 1), u n) a = _
        rw [Finset.prod_range_succ, MonoidHom.mul_apply, hu N a, mul_one]
        · exact ih
        · obtain ⟨d, hd⟩ := pow_dvd_pow 2 hN
          rw [hd, pow_mul, ha, one_pow]
    choose k hk using hA
    let χ : A →* Circle := MonoidHom.mk' (fun a ↦ c (k a) a) fun a b ↦ by
      have h1 := hstab (hk a) (le_max_left (k a) (max (k b) (k (a * b))))
      have h2 := hstab (hk b) ((le_max_left (k b) (k (a * b))).trans (le_max_right (k a) _))
      have h3 := hstab (hk (a * b)) ((le_max_right (k b) (k (a * b))).trans (le_max_right (k a) _))
      rw [← h1, ← h2, ← h3, map_mul]
    refine ⟨χ, MonoidHom.ext fun a ↦ ?_⟩
    have h1 : Triv (k a) (χ / c (k a)) := fun b hb ↦ by
      rw [MonoidHom.div_apply, div_eq_one]
      change c (k b) b = _
      rcases le_total (k a) (k b) with h | h
      · exact hstab hb h
      · exact (hstab (hk b) h).symm
    have h2 := h1.map E a (hk a)
    rw [map_div, MonoidHom.div_apply, div_eq_one] at h2
    rw [h2, hc, MonoidHom.div_apply, hu _ a (hk a), div_one]

end Limit

section Poset

variable {A B : Type} [CommGroup A] [CommGroup B]

/-- The group of characters separates points. -/
private def Sep (Γ : Subgroup (A →* Circle)) : Prop := ∀ a, (∀ γ ∈ Γ, γ a = 1) → a = 1

/-- The precompact Hausdorff topologies. -/
private abbrev Top (A : Type) [CommGroup A] : Type :=
  {t : TopologicalSpace A // @IsPrecompactGroup A _ t ∧ @T2Space A t}

private theorem topology_le {Γ Γ' : Subgroup (A →* Circle)} (h : Γ ≤ Γ') :
    topology Γ' ≤ topology Γ := by
  refine continuous_iff_le_induced.1 (@continuous_pi A Γ (fun _ ↦ Circle) (_) _ _ fun γ ↦ ?_)
  exact continuous_of_mem Γ' (h γ.property)

private theorem chars_le {t t' : TopologicalSpace A} (h : t ≤ t') :
    @chars A _ t' ≤ @chars A _ t := fun _ hγ ↦ continuous_le_dom h hγ

/-- The correspondence of topologies and groups of characters. -/
private noncomputable def equivSep (A : Type) [CommGroup A] :
    Top A ≃ {Γ : Subgroup (A →* Circle) // Sep Γ} where
  toFun t := ⟨@chars A _ t.val, @eq_one_of_forall_chars A _ t.val t.property.2 t.property.1⟩
  invFun Γ := ⟨topology Γ.val, isPrecompactGroup_topology Γ.val, t2Space_topology Γ.property⟩
  left_inv t := Subtype.ext (@topology_chars A _ t.val t.property.2 t.property.1)
  right_inv Γ := Subtype.ext (chars_topology Γ.val)

private theorem equivSep_le (t t' : Top A) :
    t.val ≤ t'.val ↔ (equivSep A t').val ≤ (equivSep A t).val := by
  refine ⟨fun h ↦ chars_le h, fun h ↦ ?_⟩
  have h1 := topology_le h
  have h2 (s : Top A) : topology (equivSep A s).val = s.val :=
    congrArg Subtype.val ((equivSep A).left_inv s)
  rwa [h2, h2] at h1

variable {P : Type} [CommGroup P] {G H : Subgroup P}

private theorem sep_map (hH : ∀ a : H, ∃ k : ℕ, a ^ 2 ^ k = 1)
    (hGH : ∀ x : P, x ^ 2 = 1 → x ∈ H → x ∈ G) (Φ : (G →* Circle) →* (H →* Circle))
    (hΦ : ∀ χ x (hx : x ∈ G) (hx' : x ∈ H), x ^ 2 = 1 → Φ χ ⟨x, hx'⟩ = χ ⟨x, hx⟩)
    {Γ : Subgroup (G →* Circle)} (h : Sep Γ) : Sep (Γ.map Φ) := by
  intro a ha
  obtain ⟨k, hk⟩ := hH a
  induction k with
  | zero => rwa [pow_zero, pow_one] at hk
  | succ k ih =>
    refine ih ?_
    have h1 : (a.val ^ 2 ^ k) ^ 2 = 1 := by
      rw [← pow_mul, ← pow_succ]
      exact congrArg Subtype.val hk
    have h2 : a.val ^ 2 ^ k ∈ H := (a ^ 2 ^ k).property
    have h3 := h ⟨_, hGH _ h1 h2⟩ fun γ hγ ↦ by
      rw [← hΦ γ _ _ h2 h1]
      have h4 := ha _ (Subgroup.mem_map_of_mem Φ hγ)
      change Φ γ (a ^ 2 ^ k) = 1
      rw [map_pow, h4, one_pow]
    have h5 := congrArg Subtype.val h3
    exact Subtype.ext h5

/-- Two groups with the same elements of order two and with homomorphisms of the character groups
that preserve the values at these elements. -/
private theorem exists_equiv (hG : ∀ a : G, ∃ k : ℕ, a ^ 2 ^ k = 1)
    (hH : ∀ a : H, ∃ k : ℕ, a ^ 2 ^ k = 1) (hGH : ∀ x : P, x ^ 2 = 1 → (x ∈ G ↔ x ∈ H))
    (Φ : (G →* Circle) →* (H →* Circle)) (Ψ : (H →* Circle) →* (G →* Circle))
    (hΦ : ∀ χ x (hx : x ∈ G) (hx' : x ∈ H), x ^ 2 = 1 → Φ χ ⟨x, hx'⟩ = χ ⟨x, hx⟩)
    (hΨ : ∀ χ x (hx : x ∈ H) (hx' : x ∈ G), x ^ 2 = 1 → Ψ χ ⟨x, hx'⟩ = χ ⟨x, hx⟩) :
    ∃ e : Top G ≃ Top H, ∀ t t', t.val ≤ t'.val ↔ (e t).val ≤ (e t').val := by
  have h1 : Bijective (Ψ.comp Φ) := bijective hG _ fun χ a ha ↦ by
    have h2 := congrArg Subtype.val ha
    have h3 := (hGH a.val h2).1 a.property
    exact (hΨ _ _ h3 a.property h2).trans (hΦ _ _ a.property h3 h2)
  have h2 : Bijective (Φ.comp Ψ) := bijective hH _ fun χ a ha ↦ by
    have h2 := congrArg Subtype.val ha
    have h3 := (hGH a.val h2).2 a.property
    exact (hΦ _ _ h3 a.property h2).trans (hΨ _ _ a.property h3 h2)
  have hbij : Bijective Φ := ⟨fun x y h ↦ h1.1 (congrArg Ψ h), fun y ↦
    let ⟨x, hx⟩ := h2.2 y
    ⟨Ψ x, hx⟩⟩
  let φ : (G →* Circle) ≃* (H →* Circle) := MulEquiv.ofBijective Φ hbij
  have hφ (χ x) (hx : x ∈ H) (hx' : x ∈ G) (h : x ^ 2 = 1) :
      φ.symm.toMonoidHom χ ⟨x, hx'⟩ = χ ⟨x, hx⟩ := by
    have h4 := hΦ (φ.symm χ) x hx' hx h
    exact h4.symm.trans (DFunLike.congr_fun (φ.apply_symm_apply χ) _)
  let e₀ : {Γ : Subgroup (G →* Circle) // Sep Γ} ≃ {Γ : Subgroup (H →* Circle) // Sep Γ} :=
    { toFun := fun Γ ↦ ⟨Γ.val.map φ.toMonoidHom,
        sep_map hH (fun x h ↦ (hGH x h).2) φ.toMonoidHom hΦ Γ.property⟩
      invFun := fun Γ ↦ ⟨Γ.val.map φ.symm.toMonoidHom,
        sep_map hG (fun x h ↦ (hGH x h).1) φ.symm.toMonoidHom hφ Γ.property⟩
      left_inv := fun Γ ↦ Subtype.ext (by simp [Subgroup.map_map])
      right_inv := fun Γ ↦ Subtype.ext (by simp [Subgroup.map_map]) }
  have he₀ (Γ Γ') : Γ.val ≤ Γ'.val ↔ (e₀ Γ).val ≤ (e₀ Γ').val :=
    (Subgroup.map_le_map_iff_of_injective φ.injective).symm
  refine ⟨((equivSep G).trans e₀).trans (equivSep H).symm, fun t t' ↦ ?_⟩
  rw [equivSep_le, he₀, equivSep_le (A := H)]
  simp only [Equiv.trans_apply, Equiv.apply_symm_apply]

end Poset

section Groups

/-- The product that contains both groups. -/
private abbrev Pr : Type := Circle × (ℕ → Circle)

/-- The group of the pairs `(d, x)` such that the order of `d` is a power of `2`,
`x j ^ 2 ^ j = 1` for all `j`, and `x j = s d` for almost all `j`. -/
private def grp (s : Circle →* Circle) : Subgroup Pr where
  carrier := {p | (∃ k : ℕ, p.1 ^ 2 ^ k = 1) ∧ (∀ j, p.2 j ^ 2 ^ j = 1) ∧
    ∀ᶠ j in atTop, p.2 j = s p.1}
  one_mem' := ⟨⟨0, one_pow _⟩, fun _ ↦ one_pow _, .of_forall fun _ ↦ (map_one s).symm⟩
  mul_mem' := by
    rintro p q ⟨⟨k, hk⟩, h1, h2⟩ ⟨⟨l, hl⟩, h3, h4⟩
    refine ⟨⟨k + l, ?_⟩, fun j ↦ ?_, ?_⟩
    · rw [Prod.fst_mul, mul_pow, pow_add, pow_mul, hk, one_pow, mul_comm (2 ^ k), pow_mul, hl,
        one_pow, one_mul]
    · rw [Prod.snd_mul, Pi.mul_apply, mul_pow, h1, h3, one_mul]
    · filter_upwards [h2, h4] with j h5 h6
      rw [Prod.snd_mul, Pi.mul_apply, h5, h6, Prod.fst_mul, map_mul]
  inv_mem' := by
    rintro p ⟨⟨k, hk⟩, h1, h2⟩
    refine ⟨⟨k, ?_⟩, fun j ↦ ?_, ?_⟩
    · rw [Prod.fst_inv, inv_pow, hk, inv_one]
    · rw [Prod.snd_inv, Pi.inv_apply, inv_pow, h1, inv_one]
    · filter_upwards [h2] with j h5
      rw [Prod.snd_inv, Pi.inv_apply, h5, Prod.fst_inv, map_inv]

private theorem pow_eq_one_of_le {z : Circle} {k l : ℕ} (h : z ^ 2 ^ k = 1) (hkl : k ≤ l) :
    z ^ 2 ^ l = 1 := by
  obtain ⟨d, hd⟩ := pow_dvd_pow 2 hkl
  rw [hd, pow_mul, h, one_pow]

private theorem grp_torsion (s : Circle →* Circle) (a : grp s) : ∃ k : ℕ, a ^ 2 ^ k = 1 := by
  obtain ⟨p, ⟨k, hk⟩, h1, h2⟩ := a
  obtain ⟨J, hJ⟩ := eventually_atTop.1 h2
  refine ⟨max k J, Subtype.ext (Prod.ext (pow_eq_one_of_le hk (le_max_left _ _))
    (funext fun j ↦ ?_))⟩
  change p.2 j ^ 2 ^ max k J = 1
  rcases le_total J j with h | h
  · rw [hJ j h, ← map_pow, pow_eq_one_of_le hk (le_max_left _ _), map_one]
  · exact pow_eq_one_of_le (h1 j) (h.trans (le_max_right _ _))

private theorem grp_infinite (s : Circle →* Circle) : Infinite (grp s) := by
  have hne : (-1 : Circle) ≠ 1 := fun h ↦ by
    have h1 := congrArg (Subtype.val : Circle → ℂ) h
    norm_num at h1
  have hmem (n : ℕ) : ((1, Pi.mulSingle (n + 1) (-1)) : Pr) ∈ grp s := by
    refine ⟨⟨0, one_pow _⟩, fun j ↦ ?_, ?_⟩
    · change (Pi.mulSingle (n + 1) (-1) : ℕ → Circle) j ^ 2 ^ j = 1
      rcases eq_or_ne j (n + 1) with rfl | h
      · rw [Pi.mulSingle_eq_same, pow_succ', pow_mul, neg_one_sq, one_pow]
      · rw [Pi.mulSingle_eq_of_ne h, one_pow]
    · filter_upwards [eventually_gt_atTop (n + 1)] with j hj
      rw [Pi.mulSingle_eq_of_ne hj.ne', map_one]
  refine Infinite.of_injective (fun n : ℕ ↦ (⟨_, hmem n⟩ : grp s)) fun m n h ↦ ?_
  by_contra hmn
  have h1 := congrFun (congrArg (fun a : grp s ↦ a.val.2) h) (m + 1)
  change (Pi.mulSingle (m + 1) (-1) : ℕ → Circle) (m + 1) =
    (Pi.mulSingle (n + 1) (-1) : ℕ → Circle) (m + 1) at h1
  rw [Pi.mulSingle_eq_same, Pi.mulSingle_eq_of_ne (by omega)] at h1
  exact hne h1

open Classical in
/-- Multiply the coordinates `x j` with `j > N` by `t d`, if this is permitted. -/
private noncomputable def shift (t : Circle →* Circle) (N : ℕ) (p : Pr) : Pr :=
  (p.1, fun j ↦ if N < j ∧ t p.1 ^ 2 ^ j = 1 then p.2 j * t p.1 else p.2 j)

private theorem shift_mem {s s' t : Circle →* Circle} (hst : ∀ d, s d * t d = s' d) (N : ℕ)
    {p : Pr} (hp : p ∈ grp s) : shift t N p ∈ grp s' := by
  obtain ⟨⟨k, hk⟩, h1, h2⟩ := hp
  refine ⟨⟨k, hk⟩, fun j ↦ ?_, ?_⟩
  · dsimp only [shift]
    split_ifs with h
    · rw [mul_pow, h1, h.2, one_mul]
    · exact h1 j
  · filter_upwards [h2, eventually_gt_atTop N, eventually_ge_atTop k] with j h3 h4 h5
    dsimp only [shift]
    rw [ite_eq_left ⟨h4, by rw [← map_pow, pow_eq_one_of_le hk h5, map_one]⟩, h3, hst]

private theorem shift_mul (t : Circle →* Circle) {p q : Pr} (hp : ∃ k : ℕ, p.1 ^ 2 ^ k = 1)
    (hq : ∃ k : ℕ, q.1 ^ 2 ^ k = 1) :
    ∀ᶠ N in atTop, shift t N (p * q) = shift t N p * shift t N q := by
  obtain ⟨k, hk⟩ := hp
  obtain ⟨l, hl⟩ := hq
  filter_upwards [eventually_ge_atTop k, eventually_ge_atTop l] with N h1 h2
  refine Prod.ext rfl (funext fun j ↦ ?_)
  dsimp only [shift, Prod.snd_mul, Prod.fst_mul, Pi.mul_apply]
  by_cases h : N < j
  · have h3 : t p.1 ^ 2 ^ j = 1 := by rw [← map_pow, pow_eq_one_of_le hk (by omega), map_one]
    have h4 : t q.1 ^ 2 ^ j = 1 := by rw [← map_pow, pow_eq_one_of_le hl (by omega), map_one]
    have h5 : t (p.1 * q.1) ^ 2 ^ j = 1 := by rw [map_mul, mul_pow, h3, h4, one_mul]
    rw [ite_eq_left ⟨h, h5⟩, ite_eq_left ⟨h, h3⟩, ite_eq_left ⟨h, h4⟩, map_mul, mul_mul_mul_comm]
  · rw [ite_eq_right fun h' ↦ h h'.1, ite_eq_right fun h' ↦ h h'.1, ite_eq_right fun h' ↦ h h'.1]

private theorem shift_eq {t : Circle →* Circle} {p : Pr} (h : t p.1 = 1) (N : ℕ) :
    shift t N p = p := by
  refine Prod.ext rfl (funext fun j ↦ ?_)
  dsimp only [shift]
  rw [h, mul_one, ite_self]

private theorem exists_hom {s s' t : Circle →* Circle} (hst : ∀ d, s' d * t d = s d)
    (ht : ∀ d, d ^ 2 = 1 → t d = 1) :
    ∃ Φ : (grp s →* Circle) →* (grp s' →* Circle),
      ∀ χ x (hx : x ∈ grp s) (hx' : x ∈ grp s'), x ^ 2 = 1 → Φ χ ⟨x, hx'⟩ = χ ⟨x, hx⟩ := by
  obtain ⟨Φ, hΦ⟩ := exists_limit (fun N (b : grp s') ↦ (⟨_, shift_mem hst N b.property⟩ : grp s))
    fun b b' ↦ (shift_mul t b.property.1 b'.property.1).mono fun N hN ↦ Subtype.ext hN
  exact ⟨Φ, fun χ x hx hx' h ↦ hΦ _ _ (.of_forall fun N ↦ Subtype.ext
    (shift_eq (ht _ (congrArg Prod.fst h)) N)) χ⟩

private theorem mem_grp_of_sq {s s' : Circle →* Circle} (hs : ∀ d, d ^ 2 = 1 → s d = s' d)
    {x : Pr} (h : x ^ 2 = 1) (hx : x ∈ grp s) : x ∈ grp s' :=
  ⟨hx.1, hx.2.1, hx.2.2.mono fun _ hj ↦ hj.trans (hs _ (congrArg Prod.fst h))⟩

/-- An element of the second group with roots of all orders `2 ^ n` has order at most two. -/
private theorem sq_eq_one {a : grp (powMonoidHom 2)} (h : ∀ n : ℕ, ∃ b, b ^ 2 ^ n = a) :
    a ^ 2 = 1 := by
  have h1 (j : ℕ) : a.val.2 j = 1 := by
    obtain ⟨b, rfl⟩ := h j
    exact b.property.2.1 j
  obtain ⟨j, hj⟩ := a.property.2.2.exists
  refine Subtype.ext (Prod.ext (hj.symm.trans (h1 j)) (funext fun i ↦ ?_))
  change a.val.2 i ^ 2 = 1
  rw [h1, one_pow]

private theorem exists_root_circle (z : Circle) (n : ℕ) : ∃ w : Circle, w ^ 2 ^ n = z := by
  refine ⟨Circle.exp (Complex.arg z / 2 ^ n), ?_⟩
  rw [← Circle.exp_nsmul, nsmul_eq_mul]
  push_cast
  rw [mul_div_cancel₀ _ (by positivity), Circle.exp_arg]

private theorem not_mulEquiv : IsEmpty (grp 1 ≃* grp (powMonoidHom 2)) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨z, hz⟩ := exists_root_circle (-1) 1
  have hz4 : z ^ 2 ^ 2 = 1 := by
    rw [pow_succ 2 1, pow_mul, hz, neg_one_sq]
  have hmem {w : Circle} (hw : ∃ k : ℕ, w ^ 2 ^ k = 1) : ((w, 1) : Pr) ∈ grp 1 :=
    ⟨hw, fun _ ↦ one_pow _, .of_forall fun _ ↦ rfl⟩
  let a : grp 1 := ⟨(z, 1), hmem ⟨2, hz4⟩⟩
  have h1 : e a ^ 2 = 1 := sq_eq_one fun n ↦ by
    obtain ⟨w, hw⟩ := exists_root_circle z n
    refine ⟨e ⟨(w, 1), hmem ⟨n + 2, by rw [pow_add, pow_mul, hw, hz4]⟩⟩, ?_⟩
    rw [← map_pow]
    exact congrArg e (Subtype.ext (Prod.ext hw (one_pow _)))
  rw [← map_pow, map_eq_one_iff e e.injective] at h1
  have h2 : z ^ 2 = 1 := congrArg (fun b : grp 1 ↦ b.val.1) h1
  rw [pow_one, h2] at hz
  have h3 := congrArg (Subtype.val : Circle → ℂ) hz
  norm_num at h3

end Groups

/-- The poset of precompact Hausdorff group topologies does not determine an infinite abelian
group up to isomorphism. -/
public theorem op1970 :
    ¬ Opit2Ch38To55.DikranjanShakhmatovPosetPrecompactTopologiesDeterminesAbelian := by
  intro h
  obtain ⟨Φ, hΦ⟩ := exists_hom (s := 1) (s' := powMonoidHom 2) (t := (powMonoidHom 2)⁻¹)
    (fun d ↦ mul_inv_cancel _) fun d hd ↦ inv_eq_one.2 hd
  obtain ⟨Ψ, hΨ⟩ := exists_hom (s := powMonoidHom 2) (s' := 1) (t := powMonoidHom 2)
    (fun d ↦ one_mul _) fun d hd ↦ hd
  obtain ⟨e, he⟩ := exists_equiv (grp_torsion 1) (grp_torsion (powMonoidHom 2))
    (fun x hx ↦ ⟨mem_grp_of_sq (fun d hd ↦ hd.symm) hx, mem_grp_of_sq (fun d hd ↦ hd) hx⟩)
    Φ Ψ hΦ hΨ
  obtain ⟨f⟩ := h (grp 1) (grp (powMonoidHom 2)) (grp_infinite 1) (grp_infinite _) ⟨e, he⟩
  exact not_mulEquiv.false f

end TopologyByExample.OpenProblems.Resolved.PrecompactPoset
