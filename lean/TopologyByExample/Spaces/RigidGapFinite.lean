/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidGapArms

/-!
# A bouquet with just one repeated height

At each of a family of distinct nonzero heights take a single copy of the
punctured rigid square. At height zero allow finitely many copies. In a
bouquet with a fixed centre the homeomorphisms permute just these last copies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval Equiv

namespace TopologyByExample.ThinBouquet

open PuncturedRigidSquareSum (puncture Fiber connected_fiber puncture_injective)

/-- All available heights other than zero. -/
abbrev Height := {t : I // t ≠ 0}

instance : Uncountable Height := by
  have : Uncountable I := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_Icc_real zero_lt_one]
    exact Cardinal.aleph0_lt_continuum
  by_contra h
  have : Countable Height := not_uncountable_iff.mp h
  have hs : ({(0 : I)}ᶜ : Set I).Countable := this
  exact not_countable (α := I) (countable_univ_iff.mp (by
    simpa using hs.union (countable_singleton (0 : I))))

variable {J : Type} (p : J ↪ Height) (n : ℕ)

/-- Only height zero may have more than one copy. -/
abbrev height : J ⊕ Fin n → I := Sum.elim (fun i ↦ (p i).val) (fun _ ↦ 0)

/-- The punctured arms of the bouquet. -/
abbrev Arms := Σ j : J ⊕ Fin n, Fiber (height p n j)

variable {n}

/-- Permute the repeated copies. -/
def move (s : Perm (Fin n)) : Arms p n → Arms p n
  | ⟨.inl i, x⟩ => ⟨.inl i, x⟩
  | ⟨.inr j, x⟩ => ⟨.inr (s j), x⟩

private theorem preserves (h : Arms p n ≃ₜ Arms p n) (j : J ⊕ Fin n) :
    ∃ k, height p n j = height p n k ∧
      ∀ x, ∃ y, h ⟨j, x⟩ = ⟨k, y⟩ ∧ y.val = x.val := by
  let := RigidSquare.t2Space
  let := RigidSquare.compactSpace
  let := RigidSquare.rigidSpace
  let := connected_fiber
  obtain ⟨k, f, hf, ef⟩ :=
    (h.continuous.comp (continuous_sigmaMk (i := j))).exists_lift_sigma
  obtain ⟨u, g, hg, eg⟩ :=
    (h.symm.continuous.comp (continuous_sigmaMk (i := k))).exists_lift_sigma
  have a (x) : h ⟨j, x⟩ = ⟨k, f x⟩ := congrFun ef x
  have b (y) : h.symm ⟨k, y⟩ = ⟨u, g y⟩ := congrFun eg y
  have c (x) : (⟨u, g (f x)⟩ : Arms p n) = ⟨j, x⟩ := by
    rw [← b, ← a, h.symm_apply_apply]
  obtain ⟨x⟩ := (connected_fiber (height p n j)).toNonempty
  have hu : u = j := congrArg Sigma.fst (c x)
  subst u
  have inj (v) : Injective (Sigma.mk (β := fun s ↦ Fiber (height p n s)) v) :=
    sigma_mk_injective
  let e : Fiber (height p n j) ≃ₜ Fiber (height p n k) :=
    { toFun := f
      invFun := g
      left_inv := fun z ↦ inj _ (c z)
      right_inv := fun z ↦ inj k (by rw [← a, ← b, h.apply_symm_apply])
      continuous_toFun := hf
      continuous_invFun := hg }
  obtain ⟨he, hfix⟩ := RigidSpace.puncture_homeomorph e
  exact ⟨k, puncture_injective he, fun z ↦ ⟨_, a z, hfix z⟩⟩

/-- The homeomorphisms of the punctured sum are precisely the permutations at zero. -/
theorem classification (h : Arms p n ≃ₜ Arms p n) : ∃ s, ∀ x, h x = move p s x := by
  have hr (j : Fin n) : ∃ k : Fin n, ∀ x, h ⟨.inr j, x⟩ = ⟨.inr k, x⟩ := by
    obtain ⟨i | k, he, hf⟩ := preserves p h (.inr j)
    · exact ((p i).property he.symm).elim
    refine ⟨k, fun x ↦ ?_⟩
    obtain ⟨y, hy, hz⟩ := hf x
    obtain rfl : y = x := Subtype.ext hz
    exact hy
  choose f hf using hr
  have hinj : Injective f := by
    intro j k hjk
    obtain ⟨x⟩ := (connected_fiber 0).toNonempty
    have a : h ⟨.inr j, x⟩ = h ⟨.inr k, x⟩ := (hf j x).trans
      ((congrArg (fun u : Fin n ↦ (⟨.inr u, x⟩ : Arms p n)) hjk).trans (hf k x).symm)
    exact Sum.inr_injective (congrArg Sigma.fst (h.injective a))
  refine ⟨Equiv.ofBijective f (Finite.injective_iff_bijective.mp hinj), ?_⟩
  rintro ⟨i | j, x⟩
  · obtain ⟨k | k, he, hf'⟩ := preserves p h (.inl i)
    · obtain rfl : i = k := p.injective (Subtype.ext he)
      obtain ⟨y, hy, hz⟩ := hf' x
      obtain rfl : y = x := Subtype.ext hz
      exact hy
    · exact ((p i).property he).elim
  exact hf j x

/-- A bouquet with a fixed centre and all permutations of the repeated arms. -/
structure Chart (n : ℕ) (Y : Type) [TopologicalSpace Y] where
  /-- Common point of the copies. -/
  centre : Y
  /-- The punctured sum. -/
  incl : Arms p n → Y
  /-- It embeds as an open subspace. -/
  emb : IsOpenEmbedding incl
  /-- The union of the punctured copies omits just the centre. -/
  cover : range incl = {centre}ᶜ
  /-- The centre is distinguished topologically. -/
  fixes : ∀ h : Y ≃ₜ Y, h centre = centre
  /-- Permutations within the repeated label extend to the bouquet. -/
  extend : ∀ s, ∃ h : Y ≃ₜ Y, ∀ x, h (incl x) = incl (move p s x)

namespace Chart

variable {p} {Y : Type} [TopologicalSpace Y] (c : Chart p n Y)
include c

private theorem acts (h : Y ≃ₜ Y) :
    ∃ s, ∀ x, h (c.incl x) = c.incl (move p s x) := by
  have hi : h '' range c.incl = range c.incl := by
    rw [c.cover, h.image_compl, image_singleton, c.fixes]
  let a := c.emb.toIsEmbedding.toHomeomorph
  let b := (h.image (range c.incl)).trans (Homeomorph.setCongr hi)
  obtain ⟨s, hs⟩ := classification p (a.trans (b.trans a.symm))
  refine ⟨s, fun x ↦ ?_⟩
  have ht : a.symm (b (a x)) = move p s x := hs x
  exact congrArg Subtype.val (a.symm_apply_eq.mp ht)

private theorem cases (y : Y) : y = c.centre ∨ ∃ x, c.incl x = y := by
  by_cases h : y = c.centre
  · exact Or.inl h
  exact Or.inr (show y ∈ range c.incl by rw [c.cover]; exact h)

/-- Every homeomorphism fixes the centre. -/
theorem hfpp : HomeomorphismFixedPointProperty Y := ⟨fun h ↦ ⟨_, c.fixes h⟩⟩

/-- Only the finitely many copies attached at zero can move. -/
theorem finiteHomeo : FiniteHomeomorphismGroup Y := by
  choose f hf using c.extend
  constructor
  apply Finite.of_surjective f
  intro h
  obtain ⟨s, hs⟩ := c.acts h
  refine ⟨s, Homeomorph.ext fun y ↦ ?_⟩
  rcases c.cases y with rfl | ⟨x, rfl⟩
  · exact (c.fixes _).trans (c.fixes _).symm
  exact (hf _ _).trans (hs _).symm

/-- A transposition of the first two identical arms is nontrivial. -/
theorem not_rigid (hn : 2 ≤ n) : ¬RigidSpace Y := by
  intro hr
  let a : Fin n := ⟨0, by omega⟩
  let b : Fin n := ⟨1, by omega⟩
  obtain ⟨f, hf⟩ := c.extend (swap a b)
  obtain ⟨x⟩ := (connected_fiber 0).toNonempty
  have h := hf ⟨.inr a, x⟩
  rw [hr.out f] at h
  have he : a = swap a b a := Sum.inr_injective (congrArg Sigma.fst (c.emb.injective h))
  simp [a, b] at he

omit c in
/-- When two copies occur at zero their permutations commute. -/
theorem abelian (b : Chart p 2 Y) : AbelianHomeomorphismGroup Y := by
  constructor
  intro f g
  obtain ⟨s, hs⟩ := b.acts f
  obtain ⟨t, ht⟩ := b.acts g
  have hc : ∀ (a d : Perm (Fin 2)) j, a (d j) = d (a j) := by decide
  apply Homeomorph.ext
  intro y
  rcases b.cases y with rfl | ⟨⟨i | j, x⟩, rfl⟩
  · exact (b.fixes _).trans (b.fixes _).symm
  · simp only [Homeomorph.trans_apply, hs, ht, move]
  simp only [Homeomorph.trans_apply, hs, ht, move]
  exact congrArg (fun k ↦ b.incl ⟨.inr k, x⟩) (hc t s j)

omit c in
/-- Three copies permit two noncommuting transpositions. -/
theorem nonabelian (b : Chart p 3 Y) : ¬AbelianHomeomorphismGroup Y := by
  intro h
  obtain ⟨f, hf⟩ := b.extend (swap 0 1)
  obtain ⟨g, hg⟩ := b.extend (swap 1 2)
  obtain ⟨x⟩ := (connected_fiber 0).toNonempty
  have a := DFunLike.congr_fun (h.out f g) (b.incl ⟨.inr 0, x⟩)
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, hf, hg, hg, hf] at a
  have eq := Sum.inr_injective (congrArg Sigma.fst (b.emb.injective a))
  exact (by decide : swap (1 : Fin 3) 2 (swap 0 1 0) ≠ swap 0 1 (swap 1 2 0)) eq

/-- Uncountably many distinct heights give uncountably many disjoint open sets. -/
theorem not_separable [Uncountable J] : ¬SeparableSpace Y := by
  intro h
  have := c.emb.separableSpace
  let U (t : J) := range (@Sigma.mk _ (fun j ↦ Fiber (height p n j)) (.inl t))
  have hd : Pairwise (Disjoint on U) := by
    intro i j hij
    apply disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, he⟩
    exact hij (Sum.inl_injective (congrArg Sigma.fst he.symm))
  exact not_countable (α := J) (hd.countable_of_isOpen_disjoint
    (fun _ ↦ isOpen_range_sigmaMk)
    (fun i ↦ ⟨_, (connected_fiber (p i).val).toNonempty.some, rfl⟩))

end Chart

end TopologyByExample.ThinBouquet
