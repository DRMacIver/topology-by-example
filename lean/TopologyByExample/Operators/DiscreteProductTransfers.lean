/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.InfinitePermutation
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.Operators.CofinitePointHomeoTransfers

/-!
# Homeomorphisms of `D × X` for discrete `D` and connected `X`

Let `D` be a discrete space and `X` a preconnected nonempty space. The slices `{d} × X` are
preconnected and open, so every homeomorphism `h` of `D × X` permutes them: there is a
permutation `perm h` of `D` and, for every `d`, a homeomorphism `slice h d` of `X` with
`h (d, x) = (perm h d, slice h d x)`. Conversely a permutation of `D` and a family of
homeomorphisms of `X` act on `D × X`.

From this description we read off how the homeomorphism group of `D × X` depends on `D` and `X`:

* for finite `D` it is finite, countable or torsion when that of `X` is; for infinite `D` it is
  neither countable nor torsion;
* it is abelian exactly when `D` has at most two points and `X` is rigid (for nontrivial `D`);
* homogeneity, bihomogeneity, finitely many orbits, open orbits and strong local homogeneity pass
  from `D × X` to `X`;
* for nontrivial `D` and `X`, `D × X` is neither strongly 2-homogeneous nor uniquely homogeneous;
* if the homeomorphism group of `X` is a topological group in the compact-open topology, so is
  that of `D × X`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.HomeoGroups.Copies

open Function Cardinal

universe u v

variable {D : Type u} {X : Type v} [TopologicalSpace D] [DiscreteTopology D] [TopologicalSpace X]

/-- A family of homeomorphisms of `X`, indexed by the points of the discrete space `D`, acting on
`D × X` slice by slice. -/
def sliceHomeo (f : D → X ≃ₜ X) : D × X ≃ₜ D × X where
  toFun p := (p.1, f p.1 p.2)
  invFun p := (p.1, (f p.1).symm p.2)
  left_inv p := by simp
  right_inv p := by simp
  continuous_toFun := continuous_prod_of_discrete_left.2 fun d ↦
    continuous_const.prodMk (f d).continuous
  continuous_invFun := continuous_prod_of_discrete_left.2 fun d ↦
    continuous_const.prodMk (f d).symm.continuous

@[simp]
theorem sliceHomeo_apply (f : D → X ≃ₜ X) (p : D × X) : sliceHomeo f p = (p.1, f p.1 p.2) := rfl

/-- A permutation of the discrete space `D`, acting on the first factor of `D × X`. -/
def permHomeo (σ : Equiv.Perm D) : D × X ≃ₜ D × X :=
  σ.toHomeomorphOfDiscrete.prodCongr (Homeomorph.refl X)

@[simp]
theorem permHomeo_apply (σ : Equiv.Perm D) (p : D × X) :
    permHomeo (X := X) σ p = (σ p.1, p.2) := rfl

theorem permHomeo_injective [Nonempty X] : Injective (permHomeo (D := D) (X := X)) := by
  intro σ τ h
  ext d
  have := congrArg Prod.fst (DFunLike.congr_fun h (d, Classical.arbitrary X))
  simpa using this

theorem iterate_permHomeo (σ : Equiv.Perm D) (n : ℕ) (p : D × X) :
    (permHomeo (X := X) σ)^[n] p = ((σ : D → D)^[n] p.1, p.2) := by
  induction n generalizing p with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply, ih, iterate_succ_apply]; rfl

/-- The permutations of an infinite type form an uncountable set. -/
theorem not_countable_perm (D : Type u) [Infinite D] : ¬Countable (Equiv.Perm D) := by
  intro hc
  have h1 := Cardinal.mk_le_aleph0 (α := Equiv.Perm D)
  rw [Cardinal.mk_perm_eq_two_power] at h1
  exact (Cardinal.cantor ℵ₀).not_ge
    ((Cardinal.power_le_power_left two_ne_zero (Cardinal.aleph0_le_mk D)).trans h1)

/-- For infinite `D` and nonempty `X`, the homeomorphism group of `D × X` is uncountable. -/
theorem not_countableHomeomorphismGroup [Infinite D] [Nonempty X] :
    ¬CountableHomeomorphismGroup (D × X) := by
  rintro ⟨hc⟩
  exact not_countable_perm D (permHomeo_injective (D := D) (X := X)).countable

/-- For infinite `D` and nonempty `X`, the homeomorphism group of `D × X` is not torsion. -/
theorem not_torsionHomeomorphismGroup [Infinite D] [Nonempty X] :
    ¬TorsionHomeomorphismGroup (D × X) := by
  rintro ⟨ht⟩
  obtain ⟨σ, hσ⟩ := exists_perm_iterate_ne_id D
  obtain ⟨n, hn, hid⟩ := ht (permHomeo σ)
  refine hσ n hn (funext fun d ↦ ?_)
  have := congrArg Prod.fst (congrFun hid (d, Classical.arbitrary X))
  simpa [iterate_permHomeo] using this

omit [DiscreteTopology D] in
theorem coe_pow (h : D × X ≃ₜ D × X) (n : ℕ) : ⇑(h ^ n) = (h : D × X → D × X)^[n] := by
  induction n with
  | zero => rfl
  | succ n ih => funext p; rw [pow_succ, Homeomorph.mul_apply, ih, iterate_succ_apply]

/-- The homeomorphism of `D × X` acting by `g` on the slice of `d₀` and trivially elsewhere. -/
noncomputable def single (d₀ : D) (g : X ≃ₜ X) : D × X ≃ₜ D × X :=
  open Classical in sliceHomeo fun d ↦ if d = d₀ then g else Homeomorph.refl X

theorem single_apply_self (d₀ : D) (g : X ≃ₜ X) (x : X) : single d₀ g (d₀, x) = (d₀, g x) := by
  simp [single]

theorem single_apply_of_ne {d₀ d : D} (hd : d ≠ d₀) (g : X ≃ₜ X) (x : X) :
    single d₀ g (d, x) = (d, x) := by
  simp [single, hd]

section Preconnected

variable [PreconnectedSpace X]

/-- A homeomorphism of `D × X` maps each slice `{d} × X` into a single slice. -/
theorem fst_apply_eq (h : D × X ≃ₜ D × X) (d : D) (x y : X) : (h (d, x)).1 = (h (d, y)).1 :=
  Continuous.isConst_of_preconnectedSpace
    (continuous_fst.comp (h.continuous.comp (continuous_const.prodMk continuous_id))) x y

variable [Nonempty X]

/-- The permutation of the slices of `D × X` induced by a homeomorphism. -/
noncomputable def perm (h : D × X ≃ₜ D × X) : Equiv.Perm D where
  toFun d := (h (d, Classical.arbitrary X)).1
  invFun d := (h.symm (d, Classical.arbitrary X)).1
  left_inv d := by
    simp only
    rw [fst_apply_eq h.symm _ _ (h (d, Classical.arbitrary X)).2]
    simp
  right_inv d := by
    simp only
    rw [fst_apply_eq h _ _ (h.symm (d, Classical.arbitrary X)).2]
    simp

theorem fst_apply (h : D × X ≃ₜ D × X) (p : D × X) : (h p).1 = perm h p.1 :=
  fst_apply_eq h p.1 p.2 _

theorem perm_symm_apply (h : D × X ≃ₜ D × X) (d : D) : perm h.symm d = (perm h).symm d := rfl

/-- The homeomorphism of `X` by which a homeomorphism of `D × X` maps the slice of `d` onto the
slice of `perm h d`. -/
noncomputable def slice (h : D × X ≃ₜ D × X) (d : D) : X ≃ₜ X where
  toFun x := (h (d, x)).2
  invFun x := (h.symm (perm h d, x)).2
  left_inv x := by
    simp only
    rw [show perm h d = (h (d, x)).1 from (fst_apply h (d, x)).symm]
    simp
  right_inv x := by
    have hq : (h.symm (perm h d, x)).1 = d := by
      rw [fst_apply, perm_symm_apply]
      exact (perm h).symm_apply_apply d
    simp only
    rw [show (d, (h.symm (perm h d, x)).2) = h.symm (perm h d, x) from Prod.ext hq.symm rfl]
    simp
  continuous_toFun :=
    continuous_snd.comp (h.continuous.comp (continuous_const.prodMk continuous_id))
  continuous_invFun :=
    continuous_snd.comp (h.symm.continuous.comp (continuous_const.prodMk continuous_id))

theorem slice_apply (h : D × X ≃ₜ D × X) (d : D) (x : X) : slice h d x = (h (d, x)).2 := rfl

theorem apply_eq (h : D × X ≃ₜ D × X) (p : D × X) : h p = (perm h p.1, slice h p.1 p.2) :=
  Prod.ext (fst_apply h p) rfl

/-- A homeomorphism of `D × X` is determined by its permutation and its slices. -/
theorem toPair_injective :
    Injective fun h : D × X ≃ₜ D × X ↦ (perm h, fun d ↦ slice h d) := by
  intro h g hhg
  simp only [Prod.mk.injEq] at hhg
  ext1 p
  rw [apply_eq h, apply_eq g, hhg.1, congrFun hhg.2]

/-- If the homeomorphism group of `X` is finite and `D` is finite, so is that of `D × X`. -/
theorem finiteHomeomorphismGroup [Finite D] [hX : FiniteHomeomorphismGroup X] :
    FiniteHomeomorphismGroup (D × X) := by
  have := hX.out
  exact ⟨Finite.of_injective _ toPair_injective⟩

/-- If the homeomorphism group of `X` is countable and `D` is finite, so is that of `D × X`. -/
theorem countableHomeomorphismGroup [Finite D] [hX : CountableHomeomorphismGroup X] :
    CountableHomeomorphismGroup (D × X) := by
  have := hX.out
  exact ⟨toPair_injective.countable⟩

theorem fst_iterate (h : D × X ≃ₜ D × X) (n : ℕ) (p : D × X) :
    ((h : D × X → D × X)^[n] p).1 = (perm h : D → D)^[n] p.1 := by
  induction n generalizing p with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply, ih, fst_apply, iterate_succ_apply]

/-- If a homeomorphism of `D × X` fixes every slice, its iterates act slice by slice. -/
theorem iterate_of_fst (g : D × X ≃ₜ D × X) (hg : ∀ p, (g p).1 = p.1) (n : ℕ) (d : D) (x : X) :
    (g : D × X → D × X)^[n] (d, x) = (d, (slice g d : X → X)^[n] x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply, show g (d, x) = (d, slice g d x) from Prod.ext (hg _) rfl, ih,
      iterate_succ_apply]

/-- If the homeomorphism group of `X` is torsion and `D` is finite, so is that of `D × X`. -/
theorem torsionHomeomorphismGroup [Finite D] [hX : TorsionHomeomorphismGroup X] :
    TorsionHomeomorphismGroup (D × X) := by
  classical
  have := Fintype.ofFinite D
  refine ⟨fun h ↦ ?_⟩
  set k := orderOf (perm h)
  have hk : 0 < k := orderOf_pos (perm h)
  set g := h ^ k
  have hg : ∀ p, (g p).1 = p.1 := by
    intro p
    rw [coe_pow, fst_iterate, Equiv.Perm.iterate_eq_pow, pow_orderOf_eq_one]
    rfl
  choose n hn hid using fun d ↦ hX.out (slice g d)
  refine ⟨k * ∏ d, n d, Nat.mul_pos hk (Finset.prod_pos fun d _ ↦ hn d), ?_⟩
  rw [iterate_mul, ← coe_pow]
  funext p
  obtain ⟨d, x⟩ := p
  rw [iterate_of_fst g hg]
  obtain ⟨c, hc⟩ := Finset.dvd_prod_of_mem n (Finset.mem_univ d)
  rw [hc, iterate_mul, hid d, iterate_id]
  rfl

/-- Homogeneity passes from `D × X` to `X`. -/
theorem homogeneousSpace_of_prod [Nonempty D] [hZ : HomogeneousSpace (D × X)] :
    HomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨h, hh⟩ := hZ.out (Classical.arbitrary D, x) (Classical.arbitrary D, y)
  exact ⟨slice h _, congrArg Prod.snd hh⟩

/-- Bihomogeneity passes from `D × X` to `X`. -/
theorem bihomogeneousSpace_of_prod [Nonempty D] [hZ : BihomogeneousSpace (D × X)] :
    BihomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨h, h1, h2⟩ := hZ.out (Classical.arbitrary D, x) (Classical.arbitrary D, y)
  exact ⟨slice h _, congrArg Prod.snd h1, congrArg Prod.snd h2⟩

/-- Finitely many orbits pass from `D × X` to `X`. -/
theorem finitelyManyOrbitsSpace_of_prod [hZ : FinitelyManyOrbitsSpace (D × X)] [Nonempty D] :
    FinitelyManyOrbitsSpace X := by
  obtain ⟨S, hS, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.1 hZ
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.2 ⟨Prod.snd '' S, hS.image _, fun x ↦ ?_⟩
  obtain ⟨s, hs, h, hh⟩ := hcov (Classical.arbitrary D, x)
  exact ⟨s.2, ⟨s, hs, rfl⟩, slice h s.1, congrArg Prod.snd hh⟩

/-- The orbit of `x` in `X` is the trace on a slice of the orbit of a point of that slice. -/
theorem orbit_eq (d : D) (x : X) :
    {y : X | ∃ g : X ≃ₜ X, g x = y} =
      (fun y : X ↦ (d, y)) ⁻¹' {q : D × X | ∃ h : D × X ≃ₜ D × X, h (d, x) = q} := by
  ext y
  constructor
  · rintro ⟨g, rfl⟩
    exact ⟨sliceHomeo fun _ ↦ g, rfl⟩
  · rintro ⟨h, hh⟩
    exact ⟨slice h d, congrArg Prod.snd hh⟩

/-- Open orbits pass from `D × X` to `X`. -/
theorem openOrbitsSpace_of_prod [Nonempty D] [hZ : OpenOrbitsSpace (D × X)] :
    OpenOrbitsSpace X := by
  refine ⟨fun x ↦ ?_⟩
  rw [orbit_eq (Classical.arbitrary D)]
  exact (hZ.out _).preimage (continuous_const.prodMk continuous_id)

/-- Strong local homogeneity passes from `D × X` to `X`. -/
theorem stronglyLocallyHomogeneousSpace_of_prod [Nonempty D]
    [hZ : StronglyLocallyHomogeneousSpace (D × X)] : StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hW hxW ↦ ?_⟩
  set d := Classical.arbitrary D
  have hW' : IsOpen ({d} ×ˢ W) := (isOpen_discrete _).prod hW
  obtain ⟨U, hU, hxU, hUW, htr⟩ := hZ.out (d, x) _ hW' ⟨rfl, hxW⟩
  refine ⟨(fun y : X ↦ (d, y)) ⁻¹' U, hU.preimage (continuous_const.prodMk continuous_id), hxU,
    fun y hy ↦ (hUW hy).2, fun a ha b hb ↦ ?_⟩
  obtain ⟨h, hab, hfix⟩ := htr _ ha _ hb
  exact ⟨slice h d, congrArg Prod.snd hab, fun z hz ↦ congrArg Prod.snd (hfix _ hz)⟩

/-- For nontrivial `D` and `X`, `D × X` is not strongly 2-homogeneous: two points of one slice
cannot be sent to points of two different slices. -/
theorem not_stronglyTwoHomogeneousSpace [Nontrivial D] [Nontrivial X] :
    ¬StronglyTwoHomogeneousSpace (D × X) := by
  rintro ⟨h2⟩
  obtain ⟨d₀, d₁, hd⟩ := exists_pair_ne D
  obtain ⟨x₁, x₂, hx⟩ := exists_pair_ne X
  obtain ⟨h, h1, h2⟩ := h2 (d₀, x₁) (d₀, x₂) (d₀, x₁) (d₁, x₁)
    (fun e ↦ hx (congrArg Prod.snd e)) (fun e ↦ hd (congrArg Prod.fst e))
  have e1 := congrArg Prod.fst h1
  have e2 := congrArg Prod.fst h2
  rw [fst_apply] at e1 e2
  exact hd (e1.symm.trans e2)

/-- For nontrivial `D` and `X`, `D × X` is not uniquely homogeneous. -/
theorem not_uniquelyHomogeneousSpace [Nontrivial D] [Nontrivial X] :
    ¬UniquelyHomogeneousSpace (D × X) := by
  intro hU
  have : HomogeneousSpace (D × X) :=
    ⟨fun p q ↦ (hU.out p q).exists⟩
  have hX : HomogeneousSpace X := homogeneousSpace_of_prod (D := D)
  obtain ⟨d₀, d₁, hd⟩ := exists_pair_ne D
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨g, hg⟩ := hX.out x y
  have h1 : single d₀ g (d₁, x) = (d₁, x) := single_apply_of_ne hd.symm g x
  have hne : single d₀ g ≠ Homeomorph.refl _ := fun e ↦ by
    have := congrArg Prod.snd (DFunLike.congr_fun e (d₀, x))
    rw [single_apply_self] at this
    exact hxy (hg.symm.trans this).symm
  exact hne ((hU.out (d₁, x) (d₁, x)).unique h1 rfl)

omit [PreconnectedSpace X] [Nonempty X] in
/-- If the homeomorphism group of `D × X` is abelian and `D` is nontrivial, `X` is rigid. -/
theorem rigidSpace_of_abelian [Nontrivial D] [hZ : AbelianHomeomorphismGroup (D × X)] :
    RigidSpace X := by
  classical
  refine ⟨fun g ↦ ?_⟩
  obtain ⟨d₀, d₁, hd⟩ := exists_pair_ne D
  ext x
  have := congrArg Prod.snd (DFunLike.congr_fun
    (hZ.out (single d₀ g) (permHomeo (Equiv.swap d₀ d₁))) (d₀, x))
  simp only [Homeomorph.trans_apply, single_apply_self, permHomeo_apply,
    Equiv.swap_apply_left] at this
  rw [single_apply_of_ne hd.symm] at this
  exact this

omit [PreconnectedSpace X] in
/-- If the homeomorphism group of `D × X` is abelian, `D` has at most two points. -/
theorem not_three_le_of_abelian [hZ : AbelianHomeomorphismGroup (D × X)] :
    ¬3 ≤ Cardinal.mk D := by
  classical
  intro h3
  have h3' : Cardinal.lift.{u} #(Fin 3) ≤ Cardinal.lift.{0} #D := by simpa using h3
  obtain ⟨e⟩ := Cardinal.lift_mk_le'.1 h3'
  have h01 : e 0 ≠ e 1 := e.injective.ne (by decide)
  have h02 : e 0 ≠ e 2 := e.injective.ne (by decide)
  have h12 : e 1 ≠ e 2 := e.injective.ne (by decide)
  have := congrArg Prod.fst (DFunLike.congr_fun
    (hZ.out (permHomeo (X := X) (Equiv.swap (e 0) (e 1)))
      (permHomeo (X := X) (Equiv.swap (e 1) (e 2)))) (e 0, Classical.arbitrary X))
  simp only [Homeomorph.trans_apply, permHomeo_apply, Equiv.swap_apply_left] at this
  rw [Equiv.swap_apply_of_ne_of_ne h01 h02, Equiv.swap_apply_left] at this
  exact h12 this.symm

omit [TopologicalSpace D] [DiscreteTopology D] in
/-- Two permutations of a type with at most two elements commute. -/
theorem perm_comm_of_not_three_le (hD : ¬3 ≤ Cardinal.mk D) (σ τ : Equiv.Perm D) (d : D) :
    σ (τ d) = τ (σ d) := by
  have hfin : Finite D := Cardinal.lt_aleph0_iff_finite.1
    ((not_le.1 hD).trans Cardinal.ofNat_lt_aleph0)
  have := Fintype.ofFinite D
  rw [Cardinal.mk_fintype] at hD
  have hc : Fintype.card D ≤ 2 := by
    by_contra hc
    exact hD (by exact_mod_cast (show 3 ≤ Fintype.card D by omega))
  rcases Nat.lt_or_eq_of_le hc with hc | hc
  · have : Subsingleton D := Fintype.card_le_one_iff_subsingleton.1 (by omega)
    exact Subsingleton.elim _ _
  · let e := Fintype.equivFinOfCardEq hc
    have key : ∀ (σ' τ' : Equiv.Perm (Fin 2)) (i : Fin 2), σ' (τ' i) = τ' (σ' i) := by decide
    apply e.injective
    have := key (e.symm.trans (σ.trans e)) (e.symm.trans (τ.trans e)) (e d)
    simpa using this

/-- If `X` is rigid and `D` has at most two points, the homeomorphism group of `D × X` is
abelian. -/
theorem abelianHomeomorphismGroup [hX : RigidSpace X] (hD : ¬3 ≤ Cardinal.mk D) :
    AbelianHomeomorphismGroup (D × X) := by
  have hs : ∀ (h : D × X ≃ₜ D × X) (p : D × X), h p = (perm h p.1, p.2) := fun h p ↦ by
    rw [apply_eq h p, hX.out (slice h p.1)]
    rfl
  refine ⟨fun f g ↦ ?_⟩
  ext1 p
  simp only [Homeomorph.trans_apply]
  rw [hs f, hs g, hs g p, hs f, perm_comm_of_not_three_le hD]

theorem trans_apply_mk (f g : D × X ≃ₜ D × X) (d : D) (x : X) :
    f.trans g (d, x) = (perm g (perm f d), slice g (perm f d) (slice f d x)) := by
  rw [Homeomorph.trans_apply, apply_eq f]
  exact apply_eq g _

theorem symm_apply_mk (f : D × X ≃ₜ D × X) (d : D) (x : X) :
    f.symm (d, x) = ((perm f).symm d, (slice f ((perm f).symm d)).symm x) := by
  apply f.injective
  rw [Homeomorph.apply_symm_apply, apply_eq f]
  simp

omit [PreconnectedSpace X] [Nonempty X] in
/-- The trace of a compact subset of `D × X` on a slice is compact. -/
theorem isCompact_preimage_mk {K : Set (D × X)} (hK : IsCompact K) (d : D) :
    IsCompact ((fun x : X ↦ (d, x)) ⁻¹' K) := by
  convert (hK.inter_right ((isClosed_discrete {d}).prod isClosed_univ)).image continuous_snd
    using 1
  ext x
  constructor
  · intro hx
    exact ⟨(d, x), ⟨hx, rfl, Set.mem_univ _⟩, rfl⟩
  · rintro ⟨⟨d', x'⟩, ⟨hK', hd', -⟩, rfl⟩
    rw [Set.mem_singleton_iff] at hd'
    subst hd'
    exact hK'

section CompactOpen

attribute [local instance] compactOpenHomeoTopology

open Set

theorem isOpen_setOf_perm_eq (d e : D) : IsOpen {h : D × X ≃ₜ D × X | perm h d = e} := by
  convert CofinitePoint.isOpen_setOf_mapsTo (K := {(d, Classical.arbitrary X)})
    (U := ({e} : Set D) ×ˢ (univ : Set X)) isCompact_singleton
    ((isOpen_discrete _).prod isOpen_univ) using 1
  ext h
  rw [mem_ofPred_eq, mem_ofPred_eq, mapsTo_singleton, mem_prod]
  simp only [mem_singleton_iff, mem_univ, and_true]
  rfl

theorem continuous_slice (d : D) : Continuous fun h : D × X ≃ₜ D × X ↦ slice h d := by
  rw [continuous_induced_rng]
  refine ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_
  have heq : {h : D × X ≃ₜ D × X |
      MapsTo ((Homeomorph.toContinuousMap ∘ fun h ↦ slice h d) h) K U} =
      {h : D × X ≃ₜ D × X | MapsTo h (({d} : Set D) ×ˢ K) ((univ : Set D) ×ˢ U)} := by
    ext h
    change MapsTo (slice h d) K U ↔ _
    constructor
    · rintro hm ⟨d', x⟩ ⟨hd', hx⟩
      rw [mem_singleton_iff] at hd'
      subst hd'
      exact ⟨mem_univ _, hm hx⟩
    · intro hm x hx
      exact (hm (mk_mem_prod rfl hx)).2
  rw [heq]
  exact CofinitePoint.isOpen_setOf_mapsTo (isCompact_singleton.prod hK) (isOpen_univ.prod hU)

/-- If the homeomorphism group of a preconnected nonempty space `X` is a topological group in the
compact-open topology, so is that of `D × X` for every discrete space `D`. -/
theorem compactOpenHomeoGroup [hC : CompactOpenHomeoGroup X] :
    CompactOpenHomeoGroup (D × X) := by
  have hcomp : Continuous fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2 := hC.continuous_comp
  have hsymm : Continuous fun f : X ≃ₜ X ↦ f.symm := hC.continuous_symm
  refine ⟨?_, ?_⟩
  · rw [continuous_induced_rng]
    refine ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_
    have hF := (hK.image continuous_fst).finite_of_discrete
    rw [isOpen_iff_forall_mem_open]
    intro p₀ hp₀
    change MapsTo (p₀.1.trans p₀.2) K U at hp₀
    refine ⟨⋂ d ∈ Prod.fst '' K, ({p : (D × X ≃ₜ D × X) × (D × X ≃ₜ D × X) |
        perm p.1 d = perm p₀.1 d} ∩ {p | perm p.2 (perm p₀.1 d) = perm p₀.2 (perm p₀.1 d)} ∩
        {p | MapsTo ((slice p.1 d).trans (slice p.2 (perm p₀.1 d))) ((fun x ↦ (d, x)) ⁻¹' K)
          ((fun x ↦ (perm p₀.2 (perm p₀.1 d), x)) ⁻¹' U)}), ?_, ?_, ?_⟩
    · intro p hp z hz
      obtain ⟨d, x⟩ := z
      obtain ⟨⟨h1, h2⟩, h3⟩ := mem_iInter₂.1 hp d ⟨(d, x), hz, rfl⟩
      have h1 : perm p.1 d = perm p₀.1 d := h1
      have h2 : perm p.2 (perm p₀.1 d) = perm p₀.2 (perm p₀.1 d) := h2
      change (p.1.trans p.2) (d, x) ∈ U
      rw [trans_apply_mk, h1, h2]
      exact h3 hz
    · refine hF.isOpen_biInter fun d _ ↦ (((isOpen_setOf_perm_eq _ _).preimage continuous_fst).inter
        ((isOpen_setOf_perm_eq _ _).preimage continuous_snd)).inter ?_
      exact ((CofinitePoint.isOpen_setOf_mapsTo (isCompact_preimage_mk hK d)
        (hU.preimage (continuous_const.prodMk continuous_id))).preimage hcomp).preimage
        (((continuous_slice d).comp continuous_fst).prodMk
          ((continuous_slice _).comp continuous_snd))
    · refine mem_iInter₂.2 fun d _ ↦ ⟨⟨rfl, rfl⟩, fun x hx ↦ ?_⟩
      have := hp₀ hx
      rw [trans_apply_mk] at this
      exact this
  · rw [continuous_induced_rng]
    refine ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_
    have hF := (hK.image continuous_fst).finite_of_discrete
    rw [isOpen_iff_forall_mem_open]
    intro f₀ hf₀
    change MapsTo f₀.symm K U at hf₀
    refine ⟨⋂ d ∈ Prod.fst '' K, ({f : D × X ≃ₜ D × X | perm f ((perm f₀).symm d) = d} ∩
        {f | MapsTo (slice f ((perm f₀).symm d)).symm ((fun x ↦ (d, x)) ⁻¹' K)
          ((fun x ↦ ((perm f₀).symm d, x)) ⁻¹' U)}), ?_, ?_, ?_⟩
    · intro f hf z hz
      obtain ⟨d, x⟩ := z
      obtain ⟨h1, h2⟩ := mem_iInter₂.1 hf d ⟨(d, x), hz, rfl⟩
      have h1 : perm f ((perm f₀).symm d) = d := h1
      have h1' : (perm f).symm d = (perm f₀).symm d := by
        rw [Equiv.symm_apply_eq]
        exact h1.symm
      change f.symm (d, x) ∈ U
      rw [symm_apply_mk, h1']
      exact h2 hz
    · exact hF.isOpen_biInter fun d _ ↦ (isOpen_setOf_perm_eq _ _).inter
        (((CofinitePoint.isOpen_setOf_mapsTo (isCompact_preimage_mk hK d)
          (hU.preimage (continuous_const.prodMk continuous_id))).preimage hsymm).preimage
          (continuous_slice _))
    · refine mem_iInter₂.2 fun d _ ↦ ⟨(perm f₀).apply_symm_apply d, fun x hx ↦ ?_⟩
      have := hf₀ hx
      rw [symm_apply_mk] at this
      exact this

end CompactOpen

end Preconnected

end TopologyByExample.HomeoGroups.Copies
