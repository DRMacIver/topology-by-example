/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.Covering.Basic
public import TopologyByExample.Spaces.IncidenceExamples

/-!
# Pairwise distinct homogeneous components of exponent six

The number of points that can be interchanged with a fixed point detects the
finite Boolean factor of each incidence group. More generally, a sum of
pairwise nonhomeomorphic hyperconnected incidence spaces inherits a common
period from the summands. Independent translations give uncountably many
homeomorphisms even when the space is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Multiplicative

namespace TopologyByExample.Spaces.Incidence.Periodic

/-- Finite Boolean factor. -/
abbrev B (n : ℕ) := Multiplicative (Fin n → ZMod 2)

/-- The group of translations of component number n. -/
abbrev A (n : ℕ) := V 3 × B n

variable (n : ℕ)

local instance multCountable {T : Type} [Countable T] : Countable (Multiplicative T) :=
  Multiplicative.toAdd.countable_iff.mpr inferInstance

local instance multInfinite {T : Type} [Infinite T] : Infinite (Multiplicative T) :=
  Multiplicative.toAdd.infinite_iff.mpr inferInstance

/-- A seed in the ternary factor gives asymmetric labels. -/
theorem seed : ∃ S : Set (A n), Labels S ∧ ∀ a : A n, ∃ x ∈ S, a * x⁻¹ ∉ S := by
  let p : A n := (ofAdd (Finsupp.single 0 1), 1)
  let q : A n := (ofAdd (Finsupp.single 1 1), 1)
  apply exists_asymmetric p q
  all_goals
    intro he
    have h₀ := congrArg (fun g : A n ↦ g.1.toAdd 0) he
    have h₁ := congrArg (fun g : A n ↦ g.1.toAdd 1) he
    simp [p, q, show (1 : ZMod 3) + 1 ≠ 0 by decide] at h₀ h₁

/-- Labels chosen to rule out inversion. -/
noncomputable def labels : Set (A n) := (seed n).choose

/-- The nth homogeneous space. -/
abbrev X := Point (labels n)

/-- The point stabilizer is trivial. -/
theorem free : Sharp (labels n) :=
  sharp_asymmetric (seed n).choose_spec.1 (seed n).choose_spec.2

/-- Any two nonempty open sets intersect. -/
theorem irreducible : PreirreducibleSpace (X n) :=
  hyperconnected (seed n).choose_spec.1 (fc_comm _)

private theorem two (x : B n) : x ^ 2 = 1 := by
  apply Multiplicative.toAdd.injective
  ext i
  simp only [toAdd_pow, toAdd_one, Pi.smul_apply, Pi.zero_apply]
  exact (by decide : ∀ a : ZMod 2, (2 : ℕ) • a = 0) _

private theorem three (x : V 3) : x ^ 3 = 1 := by
  apply Multiplicative.toAdd.injective
  apply Finsupp.ext
  intro i
  simp only [toAdd_pow, Finsupp.smul_apply, toAdd_one, Finsupp.zero_apply]
  exact (by decide : ∀ a : ZMod 3, (3 : ℕ) • a = 0) _

/-- Each homeomorphism acts by translation. -/
theorem acts (f : X n ≃ₜ X n) : ∃ a : A n, ∀ x, (f x).val = a * x.val := by
  let a := (f ⟨1⟩).val
  have h : left (labels n) a ⟨1⟩ = f ⟨1⟩ := Point.ext (mul_one a)
  have e := (unique (free n)).out (⟨1⟩ : X n) (f ⟨1⟩)
  exact ⟨a, fun x ↦ by rw [e.unique (rfl : f ⟨1⟩ = _) h]; rfl⟩

/-- A common bound for the orders, even as the components vary. -/
theorem sixth (f : X n ≃ₜ X n) (x : X n) : f^[6] x = x := by
  obtain ⟨a, ha⟩ := acts n f
  have he : a ^ 6 = 1 := by
    apply Prod.ext
    · change a.1 ^ 6 = 1
      rw [show 6 = 3 * 2 by decide, pow_mul, three, one_pow]
    · change a.2 ^ 6 = 1
      rw [show 6 = 2 * 3 by decide, pow_mul, two, one_pow]
  have hi (m : ℕ) : (f^[m] x).val = a ^ m * x.val := by
    induction m with
    | zero => simp
    | succ m ih => rw [Function.iterate_succ_apply', ha, ih, pow_succ', mul_assoc]
  exact Point.ext (by rw [hi, he, one_mul])

private theorem axis {m : ℕ} (e : X n ≃ₜ X m) (x : B n) :
    (e ⟨(1, x)⟩).val.1 = (e ⟨1⟩).val.1 := by
  let g := left (labels n) (1, x)
  let f := e.symm.trans (g.trans e)
  have h₁ : f (e ⟨1⟩) = e ⟨(1, x)⟩ := by
    simp [f, g, left]
  have h₂ : f (e ⟨(1, x)⟩) = e ⟨1⟩ := by
    have hx : x * x = 1 := by rw [← sq, two]
    simp [f, g, left, hx, Prod.mk_one_one]
  obtain ⟨a, ha⟩ := acts m f
  have he := ha (e ⟨1⟩)
  rw [h₁] at he
  have hd := ha (e ⟨(1, x)⟩)
  rw [h₂, he, ← mul_assoc] at hd
  have hsq : a * a = 1 := mul_right_cancel (hd.symm.trans (one_mul _).symm)
  have hfst : a.1 * a.1 = 1 := congrArg Prod.fst hsq
  have ht := three a.1
  rw [pow_succ, sq, hfst, one_mul] at ht
  rw [he, Prod.fst_mul, ht, one_mul]

private theorem bound {m : ℕ} (e : X n ≃ₜ X m) : 2 ^ n ≤ (2 : ℕ) ^ m := by
  let t : (Fin n → ZMod 2) → Fin m → ZMod 2 := fun x ↦ (e ⟨(1, ofAdd x)⟩).val.2.toAdd
  have hi : Function.Injective t := by
    intro x y h
    have he : e ⟨(1, ofAdd x)⟩ = e ⟨(1, ofAdd y)⟩ :=
      Point.ext (Prod.ext ((axis n e _).trans (axis n e _).symm) (toAdd.injective h))
    exact ofAdd.injective (congrArg (fun z : X n ↦ z.val.2) (e.injective he))
  simpa [Fintype.card_fun, ZMod.card] using Fintype.card_le_of_injective t hi

/-- The Boolean rank is a topological invariant. -/
theorem rank {m : ℕ} (e : X n ≃ₜ X m) : n = m :=
  (pow_right_strictMono₀ (by decide : (1 : ℕ) < 2)).injective
    (le_antisymm (bound n e) (bound m e.symm))

/-- An infinite family of pairwise nonhomeomorphic incidence spaces with
abelian translation groups and a common period of six. -/
structure System where
  /-- Component indices. -/
  I : Type
  /-- There are infinitely many components. -/
  [infinite : Infinite I]
  /-- Translation groups. -/
  G : I → Type
  /-- Translations in any component commute. -/
  [group : ∀ i, CommGroup (G i)]
  /-- All components are infinite. -/
  [largeGroup : ∀ i, Infinite (G i)]
  /-- The labels defining each topology. -/
  S : ∀ i, Set (G i)
  /-- Each component is hyperconnected. -/
  hyper : ∀ i, PreirreducibleSpace (Point (S i))
  /-- Each point stabilizer is trivial. -/
  sharp : ∀ i, Sharp (S i)
  /-- The sixth iterate is the identity. -/
  power : ∀ i, ∀ f : Point (S i) ≃ₜ Point (S i), ∀ x, f^[6] x = x
  /-- Distinct indices specify nonhomeomorphic spaces. -/
  distinct : ∀ i j, (Point (S i) ≃ₜ Point (S j)) → i = j

attribute [instance] System.infinite System.group System.largeGroup

namespace System

variable (F : System)

/-- The incidence space of a single component. -/
abbrev piece (i : F.I) := Point (F.S i)

/-- The topological sum of the components. -/
abbrev total := Σ i, F.piece i

/-- Each component contains the identity. -/
theorem inhabitedSum : Nonempty F.total := by
  obtain ⟨i⟩ := (inferInstance : Nonempty F.I)
  exact ⟨⟨i, ⟨1⟩⟩⟩

private abbrev part (i : F.I) : Set F.total := range (Sigma.mk (β := F.piece) i)

private theorem inside {i j : F.I} (f : F.total ≃ₜ F.total) {x : F.piece i} {y : F.piece j}
    (h : f ⟨i, x⟩ = ⟨j, y⟩) : f '' part F i ⊆ part F j := by
  let := F.hyper i
  have hc : IsPreconnected (part F i) := isPreconnected_range continuous_sigmaMk
  exact (hc.image f f.continuous.continuousOn).subset_isClopen isClopen_range_sigmaMk
    ⟨⟨j, y⟩, ⟨⟨i, x⟩, ⟨x, rfl⟩, h⟩, y, rfl⟩

private theorem invariant (n : F.I) (f : F.total ≃ₜ F.total) : f '' part F n = part F n := by
  obtain ⟨j, y, he⟩ : ∃ j, ∃ y : F.piece j, f ⟨n, ⟨1⟩⟩ = ⟨j, y⟩ := by
    exact ⟨_, _, (Sigma.eta _).symm⟩
  have eq : f '' part F n = part F j := by
    refine Subset.antisymm (inside F f he) fun z hz ↦ ?_
    exact ⟨f.symm z, inside F f.symm (f.symm_apply_eq.mpr he.symm) ⟨z, hz, rfl⟩,
      f.apply_symm_apply _⟩
  let a (i : F.I) : F.piece i ≃ₜ part F i := IsEmbedding.sigmaMk.toHomeomorph
  have hij := F.distinct n j ((a n).trans ((f.image (part F n)).trans
    ((Homeomorph.setCongr eq).trans (a j).symm)))
  rwa [← hij] at eq

private theorem restrict (n : F.I) (f : F.total ≃ₜ F.total) :
    ∃ g : F.piece n ≃ₜ F.piece n, ∀ x, f ⟨n, x⟩ = ⟨n, g x⟩ := by
  let a : F.piece n ≃ₜ part F n := IsEmbedding.sigmaMk.toHomeomorph
  let b := (f.image (part F n)).trans (Homeomorph.setCongr (invariant F n f))
  refine ⟨a.trans (b.trans a.symm), fun x ↦ ?_⟩
  exact congrArg Subtype.val (a.apply_symm_apply (b (a x))).symm

/-- Every homeomorphism of the sum has order dividing six. -/
theorem periodic : TorsionHomeomorphismGroup F.total where
  out f := by
    refine ⟨6, by decide, funext ?_⟩
    rintro ⟨i, x⟩
    obtain ⟨g, hg⟩ := restrict F i f
    have hi (k : ℕ) : f^[k] ⟨i, x⟩ = ⟨i, g^[k] x⟩ := by
      induction k with
      | zero => rfl
      | succ k ih => rw [Function.iterate_succ_apply', ih, hg, Function.iterate_succ_apply']
    rw [hi, F.power]; rfl

/-- Independent translations commute. -/
theorem commutative : AbelianHomeomorphismGroup F.total where
  out f g := by
    apply Homeomorph.ext
    rintro ⟨i, x⟩
    obtain ⟨a, ha⟩ := restrict F i f
    obtain ⟨b, hb⟩ := restrict F i g
    change g (f ⟨i, x⟩) = f (g ⟨i, x⟩)
    rw [ha, hb, hb, ha]
    exact congrArg (Sigma.mk i) (DFunLike.congr_fun ((abelian (F.sharp i)).out a b) x)

/-- There are infinitely many distinct orbits. -/
theorem many : ¬ FinitelyManyOrbitsSpace F.total := by
  intro h
  let := h.out
  let q (i : F.I) := Quotient.mk (homeoOrbitSetoid F.total) (⟨i, ⟨1⟩⟩ : F.total)
  have hi : Function.Injective q := by
    intro i j he
    obtain ⟨f, hf⟩ := Quotient.exact he
    obtain ⟨g, hg⟩ := restrict F i f
    exact congrArg Sigma.fst ((hg _).symm.trans hf)
  let := Finite.of_injective q hi
  exact _root_.not_finite F.I

/-- Independent translations on the components. -/
noncomputable def shift (a : ∀ i, F.G i) : F.total ≃ₜ F.total where
  toFun y := ⟨y.1, left (F.S y.1) (a y.1) y.2⟩
  invFun y := ⟨y.1, (left (F.S y.1) (a y.1)).symm y.2⟩
  left_inv := by rintro ⟨i, x⟩; simp
  right_inv := by rintro ⟨i, x⟩; simp
  continuous_toFun := continuous_sigma_iff.mpr fun i ↦
    continuous_sigmaMk.comp (left (F.S i) (a i)).continuous
  continuous_invFun := continuous_sigma_iff.mpr fun i ↦
    continuous_sigmaMk.comp (left (F.S i) (a i)).symm.continuous

/-- The orbits are exactly the open summands. -/
theorem orbits : OpenOrbitsSpace F.total where
  out := by
    rintro ⟨i, x⟩
    suffices {y : F.total | ∃ h : F.total ≃ₜ F.total, h ⟨i, x⟩ = y} = part F i by
      rw [this]
      exact isOpen_range_sigmaMk
    ext y
    constructor
    · rintro ⟨h, rfl⟩
      obtain ⟨g, hg⟩ := restrict F i h
      exact ⟨g x, (hg x).symm⟩
    · rintro ⟨z, rfl⟩
      classical
      let a : ∀ j, F.G j := Function.update (fun _ ↦ 1) i (z.val * x.val⁻¹)
      refine ⟨shift F a, congrArg (Sigma.mk i) (Point.ext ?_)⟩
      change a i * x.val = z.val
      simp [a, mul_assoc]

/-- There are uncountably many independent choices of translations. -/
theorem large : ¬ CountableHomeomorphismGroup F.total := by
  intro h
  let := h.out
  have hi : Function.Injective (shift F) := by
    intro a b he
    funext i
    have hx := congrArg (fun f : F.total ≃ₜ F.total ↦ f ⟨i, ⟨1⟩⟩) he
    have ha : a i * 1 = b i * 1 := congrArg (fun z : F.piece i ↦ z.val)
      (sigma_mk_injective (β := F.piece) (i := i) hx)
    simpa using ha
  have := hi.countable
  obtain ⟨e, he⟩ := exists_surjective_nat (∀ i, F.G i)
  let j := Infinite.natEmbedding F.I
  let r := Function.invFun j
  have hr : Function.LeftInverse r j := Function.leftInverse_invFun j.injective
  choose a ha using fun i ↦ exists_ne (1 : F.G i)
  obtain ⟨n, hn⟩ := he (fun i ↦ a i * e (r i) i)
  have hmul : e n (j n) = a (j n) * e n (j n) := by
    simpa only [hr n] using congrFun hn (j n)
  exact ha (j n) (mul_right_cancel (hmul.symm.trans (one_mul _).symm))

/-- Independent nonidentity translations give a fixed-point-free homeomorphism. -/
theorem moves : ¬ HomeomorphismFixedPointProperty F.total := by
  intro h
  choose a ha using fun i ↦ exists_ne (1 : F.G i)
  obtain ⟨⟨i, x⟩, hx⟩ := h.out (shift F a)
  have he : a i * x.val = x.val :=
    congrArg (fun z : F.piece i ↦ z.val) (sigma_mk_injective (β := F.piece) (i := i) hx)
  exact ha i (mul_right_cancel (he.trans (one_mul _).symm))

/-- Each point has a neighbourhood on which every subset is compact. -/
theorem localCompact : LocallyCompactSpace F.total where
  local_compact_nhds := by
    rintro ⟨i, x⟩ U hU
    let s : Set (F.piece i) := Sigma.mk i ⁻¹' U
    have hs : IsCompact s := noetherianSpace_iff_isCompact.mp noetherian _
    exact ⟨_, isOpenMap_sigmaMk.image_mem_nhds (continuous_sigmaMk.continuousAt hU),
      image_preimage_subset _ _, hs.image continuous_sigmaMk⟩

/-- Composition is continuous by local compactness and inversion is the fifth power. -/
theorem compactOpenGroup : CompactOpenHomeoGroup F.total := by
  let := localCompact F
  let : TopologicalSpace (F.total ≃ₜ F.total) := compactOpenHomeoTopology F.total
  have hc : Continuous (fun p : (F.total ≃ₜ F.total) × (F.total ≃ₜ F.total) ↦ p.1.trans p.2) := by
    have ht : Continuous
        (Homeomorph.toContinuousMap : (F.total ≃ₜ F.total) → C(F.total, F.total)) :=
      continuous_induced_dom
    exact continuous_induced_rng.mpr
      (ContinuousMap.continuous_comp'.comp
        ((ht.comp continuous_fst).prodMk (ht.comp continuous_snd)))
  refine ⟨hc, ?_⟩
  let t (f : F.total ≃ₜ F.total) := (((f.trans f).trans f).trans f).trans f
  have eq : Homeomorph.symm (X := F.total) (Y := F.total) = t := by
    funext f
    apply Homeomorph.ext
    rintro ⟨i, x⟩
    apply f.injective
    rw [f.apply_symm_apply]
    obtain ⟨g, hg⟩ := restrict F i f
    change _ = f (f (f (f (f (f ⟨i, x⟩)))))
    rw [hg, hg, hg, hg, hg, hg]
    exact congrArg (Sigma.mk i) (F.power i g x).symm
  rw [eq]
  exact hc.comp ((hc.comp ((hc.comp ((hc.comp
    (continuous_id.prodMk continuous_id)).prodMk continuous_id)).prodMk continuous_id)).prodMk
      continuous_id)

/-- A summand is an infinite hyperconnected subspace. -/
theorem notT2 : ¬ T2Space F.total := by
  intro h
  obtain ⟨i⟩ := (inferInstance : Nonempty F.I)
  let : T2Space (F.piece i) := IsEmbedding.sigmaMk.t2Space
  let := F.hyper i
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (F.piece i)
  exact hxy (isPreirreducible_iff_subsingleton.mp
    PreirreducibleSpace.isPreirreducible_univ
    (mem_univ x) (mem_univ y))

/-- A singleton cannot be dense and closed in an infinite summand. -/
theorem crowded : ¬ HasIsolatedPoint F.total := by
  intro h
  obtain ⟨⟨i, x⟩, hx⟩ := h.exists_isOpen_singleton
  let := F.hyper i
  have ho : IsOpen ({x} : Set (F.piece i)) := by
    simpa [Set.preimage] using hx.preimage (continuous_sigmaMk (σ := F.piece) (i := i))
  obtain ⟨y, hy⟩ := exists_ne x
  have hm := ho.dense (singleton_nonempty x) y
  rw [isClosed_singleton.closure_eq] at hm
  exact hy hm

/-- Points are closed in the topological sum. -/
theorem separated : T1Space F.total where
  t1 := by
    rintro ⟨i, x⟩
    simpa using isClosedMap_sigmaMk (σ := F.piece) (i := i) {x} isClosed_singleton

/-- A dense subset of the sum must meet every component. -/
theorem nonsep [Uncountable F.I] : ¬ SeparableSpace F.total := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense F.total
  refine not_countable_univ (α := F.I) ((hc.image Sigma.fst).mono ?_)
  intro i _
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hd.inter_open_nonempty (part F i) isOpen_range_sigmaMk
    ⟨_, ⟨1⟩, rfl⟩
  exact ⟨_, hx, rfl⟩

end System

/-- The sequence of components with increasing Boolean rank. -/
noncomputable def sequence : System where
  I := ℕ
  G := A
  S := labels
  hyper := irreducible
  sharp := free
  power := sixth
  distinct := fun n _ ↦ rank n

/-- The sum over all finite Boolean ranks. -/
abbrev Y := sequence.total

/-- Countably many countable components. -/
theorem small : Countable sequence.total := inferInstanceAs (Countable (Σ i, X i))

end TopologyByExample.Spaces.Incidence.Periodic
