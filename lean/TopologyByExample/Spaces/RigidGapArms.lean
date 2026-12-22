/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PuncturedRigidSquareSum
public import TopologyByExample.Theorems.RigidGapOrbit

/-!
# Finite multiplicities in a bouquet of rigid squares

Repeat each selected puncture on the left edge of the rigid square a fixed number of
times. Homeomorphisms of the resulting sum permute only the copies with the
same puncture. We study spaces formed by joining all the punctures at a
single point fixed by every homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval Equiv

namespace TopologyByExample.RepeatedBouquet

open PuncturedRigidSquareSum (puncture Fiber connected_fiber puncture_injective)

/-- The disjoint union left after deletion of the centre. -/
abbrev Arms {J : Type} (p : J ↪ I) (n : ℕ) := Σ j : J × Fin n, Fiber (p j.1)

variable {J : Type} {p : J ↪ I} {n : ℕ}

/-- The action of the independent permutations of the copies of each puncture. -/
def permute (p : J ↪ I) (π : J → Perm (Fin n)) : Arms p n ≃ₜ Arms p n where
  toFun a := ⟨⟨a.1.1, π a.1.1 a.1.2⟩, a.2⟩
  invFun a := ⟨⟨a.1.1, (π a.1.1).symm a.1.2⟩, a.2⟩
  left_inv := by rintro ⟨⟨i, j⟩, x⟩; simp
  right_inv := by rintro ⟨⟨i, j⟩, x⟩; simp
  continuous_toFun := continuous_sigma fun j ↦
    continuous_sigmaMk («σ» := fun v : J × Fin n ↦ Fiber (p v.1)) (i := (j.1, π j.1 j.2))
  continuous_invFun := continuous_sigma fun j ↦
    continuous_sigmaMk («σ» := fun v : J × Fin n ↦ Fiber (p v.1)) (i := (j.1, (π j.1).symm j.2))

private theorem preserves (h : Arms p n ≃ₜ Arms p n) (i : J) (j : Fin n) :
    ∃ k : Fin n, ∀ x : Fiber (p i), h ⟨(i, j), x⟩ = ⟨(i, k), x⟩ := by
  let := RigidSquare.t2Space
  let := RigidSquare.compactSpace
  let := RigidSquare.rigidSpace
  let := connected_fiber
  obtain ⟨⟨t, k⟩, f, hf, ef⟩ :=
    (h.continuous.comp (continuous_sigmaMk (i := (i, j)))).exists_lift_sigma
  obtain ⟨u, g, hg, eg⟩ :=
    (h.symm.continuous.comp (continuous_sigmaMk (i := (t, k)))).exists_lift_sigma
  have a (x) : h ⟨(i, j), x⟩ = ⟨(t, k), f x⟩ := congrFun ef x
  have b (y) : h.symm ⟨(t, k), y⟩ = ⟨u, g y⟩ := congrFun eg y
  have c (x) : (⟨u, g (f x)⟩ : Arms p n) = ⟨(i, j), x⟩ := by
    rw [← b, ← a, h.symm_apply_apply]
  obtain ⟨x⟩ := (connected_fiber (p i)).toNonempty
  obtain rfl : u = (i, j) := congrArg Sigma.fst (c x)
  have inj (v) : Injective (Sigma.mk (β := fun s : J × Fin n ↦ Fiber (p s.1)) v) :=
    sigma_mk_injective
  let e : Fiber (p i) ≃ₜ Fiber (p t) :=
    { toFun := f
      invFun := g
      left_inv := fun z ↦ inj _ (c z)
      right_inv := fun z ↦ inj (t, k) (by rw [← a, ← b, h.apply_symm_apply])
      continuous_toFun := hf
      continuous_invFun := hg }
  obtain ⟨he, hfix⟩ := RigidSpace.puncture_homeomorph e
  obtain rfl := p.injective (puncture_injective he)
  exact ⟨k, fun z ↦ (a z).trans (congrArg (Sigma.mk (i, k)) (Subtype.ext (hfix z)))⟩

/-- Each puncture type is preserved, and only the label of the copy may change. -/
theorem classification (h : Arms p n ≃ₜ Arms p n) : ∃ π, h = permute p π := by
  choose f hf using preserves h
  have hinj (i : J) : Injective (f i) := by
    intro j k hjk
    obtain ⟨x⟩ := (connected_fiber (p i)).toNonempty
    have a : h ⟨(i, j), x⟩ = h ⟨(i, k), x⟩ := by rw [hf, hf, hjk]
    exact congrArg (fun z : Arms p n ↦ z.1.2) (h.injective a)
  refine ⟨fun i ↦ Equiv.ofBijective (f i) (Finite.injective_iff_bijective.mp (hinj i)), ?_⟩
  exact Homeomorph.ext fun ⟨⟨i, j⟩, x⟩ ↦ hf i j x

/-- A bouquet admitting all permutations of equal arms, with an invariant centre. -/
structure Chart (p : J ↪ I) (n : ℕ) (Y : Type) [TopologicalSpace Y] where
  /-- Common point of the arms. -/
  centre : Y
  /-- The punctured arms. -/
  incl : Arms p n → Y
  /-- Punctured arms have the disjoint sum topology. -/
  emb : IsOpenEmbedding incl
  /-- Only the centre lies outside the punctured arms. -/
  cover : range incl = {centre}ᶜ
  /-- Every homeomorphism fixes the centre. -/
  fixes : ∀ h : Y ≃ₜ Y, h centre = centre
  /-- Every permutation of equal copies extends across the centre. -/
  extend : ∀ π, ∃ h : Y ≃ₜ Y, ∀ x, h (incl x) = incl (permute p π x)

namespace Chart

variable {Y : Type} [TopologicalSpace Y] (c : Chart p n Y)

include c

private theorem acts (h : Y ≃ₜ Y) :
    ∃ π, ∀ x, h (c.incl x) = c.incl (permute p π x) := by
  have hi : h '' range c.incl = range c.incl := by
    rw [c.cover, h.image_compl, image_singleton, c.fixes]
  let a := c.emb.toIsEmbedding.toHomeomorph
  let b := (h.image (range c.incl)).trans (Homeomorph.setCongr hi)
  obtain ⟨π, hπ⟩ := classification (a.trans (b.trans a.symm))
  refine ⟨π, fun x ↦ ?_⟩
  have ht : a.symm (b (a x)) = permute p π x := DFunLike.congr_fun hπ x
  exact congrArg Subtype.val (a.symm_apply_eq.mp ht)

private theorem cases (y : Y) : y = c.centre ∨ ∃ x, c.incl x = y := by
  by_cases h : y = c.centre
  · exact Or.inl h
  exact Or.inr (show y ∈ range c.incl by rw [c.cover]; exact h)

/-- The centre is a common fixed point. -/
theorem hfpp : HomeomorphismFixedPointProperty Y := ⟨fun h ↦ ⟨_, c.fixes h⟩⟩

/-- All elements of the homeomorphism group have order dividing the factorial of
the common multiplicity. -/
theorem torsion : TorsionHomeomorphismGroup Y := by
  constructor
  intro h
  obtain ⟨π, hp⟩ := c.acts h
  refine ⟨n.factorial, n.factorial_pos, funext fun y ↦ ?_⟩
  rcases c.cases y with rfl | ⟨⟨⟨i, j⟩, x⟩, rfl⟩
  · exact iterate_fixed (c.fixes h) _
  have iter (k : ℕ) : h^[k] (c.incl ⟨(i, j), x⟩) =
      c.incl ⟨(i, (π i ^ k) j), x⟩ := by
    induction k with
    | zero => rfl
    | succ k ih => rw [iterate_succ_apply', ih, hp, pow_succ']; rfl
  have hpow : π i ^ Fintype.card (Perm (Fin n)) = 1 := pow_card_eq_one
  rw [Fintype.card_perm, Fintype.card_fin] at hpow
  rw [iter, hpow]
  rfl

/-- A finite family of uniform permutations enumerates each orbit. -/
theorem orbit_cover : ∃ p : Perm (Fin n) → Y ≃ₜ Y,
    ∀ (h : Y ≃ₜ Y) y, ∃ i, h y = p i y := by
  choose p hp using fun (s : Perm (Fin n)) ↦ c.extend (fun _ ↦ s)
  refine ⟨p, fun h y ↦ ?_⟩
  obtain ⟨π, hπ⟩ := c.acts h
  rcases c.cases y with rfl | ⟨⟨⟨i, j⟩, x⟩, rfl⟩
  · exact ⟨1, (c.fixes _).trans (c.fixes _).symm⟩
  exact ⟨π i, (hπ _).trans (hp (π i) ⟨(i, j), x⟩).symm⟩

/-- The compact-open group property follows from a finite family enumerating every orbit. -/
theorem compactOpen [T3Space Y] : CompactOpenHomeoGroup Y := by
  obtain ⟨p, hp⟩ := c.orbit_cover
  exact HomeoGroups.compactOpenHomeoGroup_of_finite_orbit_cover p hp

/-- Finitely many finite orbits cannot cover an infinite bouquet. -/
theorem infinitelyManyOrbits [Infinite Y] : ¬FinitelyManyOrbitsSpace Y := by
  obtain ⟨p, hp⟩ := c.orbit_cover
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  rintro ⟨S, hs, h⟩
  apply infinite_univ (α := Y)
  refine (hs.biUnion (fun s _ ↦ finite_range fun i ↦ p i s)).subset fun y _ ↦ ?_
  obtain ⟨s, hs', g, rfl⟩ := h y
  obtain ⟨i, hi⟩ := hp g s
  exact mem_iUnion₂.mpr ⟨s, hs', i, hi.symm⟩

omit c in
/-- Two copies of each puncture give an abelian group. -/
theorem abelian (b : Chart p 2 Y) : AbelianHomeomorphismGroup Y := by
  constructor
  intro f g
  obtain ⟨π, hp⟩ := b.acts f
  obtain ⟨τ, ht⟩ := b.acts g
  have hc : ∀ (s ρ : Perm (Fin 2)) j, s (ρ j) = ρ (s j) := by decide
  apply Homeomorph.ext
  intro y
  rcases b.cases y with rfl | ⟨⟨⟨i, j⟩, x⟩, rfl⟩
  · exact (b.fixes _).trans (b.fixes _).symm
  simp only [Homeomorph.trans_apply, hp, ht, permute, Homeomorph.homeomorph_mk_coe,
    Equiv.coe_fn_mk]
  exact congrArg (fun k ↦ b.incl ⟨(i, k), x⟩) (hc (τ i) (π i) j)

omit c in
/-- Three copies permit two transpositions which do not commute. -/
theorem nonabelian [Nonempty J] (b : Chart p 3 Y) : ¬AbelianHomeomorphismGroup Y := by
  intro h
  obtain ⟨f, hf⟩ := b.extend (fun _ ↦ swap 0 1)
  obtain ⟨g, hg⟩ := b.extend (fun _ ↦ swap 1 2)
  obtain ⟨i⟩ := (inferInstance : Nonempty J)
  obtain ⟨x⟩ := (connected_fiber (p i)).toNonempty
  have a := DFunLike.congr_fun (h.out f g) (b.incl ⟨(i, 0), x⟩)
  rw [Homeomorph.trans_apply, Homeomorph.trans_apply, hf, hg, hg, hf] at a
  have eq := congrArg (fun z : Arms p 3 ↦ z.1.2) (b.emb.injective a)
  exact (by decide : swap (1 : Fin 3) 2 (swap 0 1 0) ≠ swap 0 1 (swap 1 2 0)) eq

/-- Independently swapping the first two copies on any subset of the heights
gives uncountably many homeomorphisms even for a countable family of heights. -/
theorem uncountableHomeo [Infinite J] (hn : 2 ≤ n) : ¬ CountableHomeomorphismGroup Y := by
  classical
  intro h
  let a : Fin n := ⟨0, by omega⟩
  let b : Fin n := ⟨1, by omega⟩
  have hab : b ≠ a := by simp [a, b]
  let π (s : Set J) (i : J) : Perm (Fin n) := if i ∈ s then swap a b else 1
  choose f hf using fun s ↦ c.extend (π s)
  have hinj : Injective f := by
    intro s t he
    ext i
    obtain ⟨x⟩ := (connected_fiber (p i)).toNonempty
    have h1 := hf s ⟨(i, a), x⟩
    rw [he, hf] at h1
    have h2 : π t i a = π s i a :=
      congrArg (fun z : Arms p n ↦ z.1.2) (c.emb.injective h1)
    have test (v : Set J) : π v i a = b ↔ i ∈ v := by
      by_cases hv : i ∈ v <;> simp [π, hv, Ne.symm hab]
    rw [← test s, ← test t, h2]
  have := h.out
  have : Uncountable (Set J) := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set]
    exact (Cardinal.aleph0_le_mk J).trans_lt (Cardinal.cantor _)
  exact not_countable (α := Set J) hinj.countable

end Chart

end TopologyByExample.RepeatedBouquet
