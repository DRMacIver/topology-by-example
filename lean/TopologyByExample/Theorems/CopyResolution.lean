/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianCoinvariants

/-!
# Chain maps on a free resolution

The underlying complex is kept fixed as the group action varies. In particular
one can restrict along an embedding and still use the same boundary operators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Copies

open CWComplexes.CyclicChains

universe u

variable (A : ℕ → Type u) (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))

/-- An augmented chain endomorphism, with equivariance left as a separate condition. -/
structure ChainMap where
  /-- The map in each degree. -/
  app : ∀ n, (A n →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)
  /-- Compatibility with the augmentation. -/
  aug : ∀ z, augmentation (A 0) (app 0 z) = augmentation (A 0) z
  /-- Compatibility with the differential. -/
  comm : ∀ n z, d n (app (n + 1) z) = app n (d n z)

/-- The identity chain map. -/
def identity : ChainMap A d where
  app _ := LinearMap.id
  aug _ := rfl
  comm _ _ := rfl

variable {A d}

/-- Composition of chain maps. -/
def ChainMap.comp (f g : ChainMap A d) : ChainMap A d where
  app n := (f.app n).comp (g.app n)
  aug z := (f.aug _).trans (g.aug z)
  comm n z := by simp only [LinearMap.comp_apply, f.comm, g.comm]

variable {G : Type*} [Group G] [∀ n, MulAction G (A n)]

theorem augmentation_translate {S : Type*} [MulAction G S] (g : G) (z : S →₀ ℤ) :
    augmentation S (translate g z) = augmentation S z := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add _ _ ha hb => rw [map_add, map_add, map_add, ha, hb]
  | single a n =>
    simp only [translate, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, augmentation,
      Finsupp.lsum_single]

/-- Postcompose by a translation commuting with the differential. -/
def ChainMap.shift (f : ChainMap A d) (u : G)
    (de : ∀ n (g : G) z, d n (translate g z) = translate g (d n z)) : ChainMap A d where
  app n := (translate u).comp (f.app n)
  aug z := (augmentation_translate u _).trans (f.aug z)
  comm n z := by simp only [LinearMap.comp_apply, de, f.comm]

variable (A d)

/-- Every cycle in degree `n+1` bounds after identifying translates by `K`. -/
def Fills (K : Subgroup G) (n : ℕ) : Prop :=
  ∀ z, d n z ∈ rels K (A n) → ∃ w, z - d (n + 1) w ∈ rels K (A (n + 1))

/-- A group in which any finitely generated subgroup has a commuting copy
inside a copy of the entire group, conjugate to its diagonal embedding. -/
def HasCopies (G : Type*) [Group G] : Prop :=
  ∀ H : Subgroup G, H.FG → ∃ (φ : G →* G) (u : G), Function.Injective φ ∧
    (∀ h ∈ H, ∀ g : G, Commute h (φ g)) ∧ Disjoint H φ.range ∧
    (∀ h ∈ H, u * φ h = h * φ h * u)

theorem map_relations {S T : Type*} [MulAction G S] [MulAction G T]
    (H K : Subgroup G) (t : H →* G) (ht : ∀ h, t h ∈ K) (p : (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ))
    (he : ∀ h : H, ∀ z, p (translate (h : G) z) = translate (t h) (p z))
    {x : S →₀ ℤ} (hx : x ∈ rels H S) : p x ∈ rels K T := by
  suffices rels H S ≤ (rels K T).comap p from this hx
  apply Submodule.span_le.mpr
  rintro _ ⟨h, hh, y, rfl⟩
  change p (diff h y) ∈ rels K T
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, he ⟨h, hh⟩]
  exact diff_mem_rels (ht ⟨h, hh⟩) _

theorem rels_range {S : Type*} [MulAction G S] (φ : G →* G) :
    (letI : MulAction G S := MulAction.compHom _ φ
     rels (⊤ : Subgroup G) S) = rels φ.range S := by
  apply le_antisymm <;> apply Submodule.span_le.mpr
  · rintro _ ⟨g, -, z, rfl⟩
    exact diff_mem_rels (show φ g ∈ φ.range from ⟨g, rfl⟩) z
  · rintro _ ⟨_, ⟨g, rfl⟩, z, rfl⟩
    let : MulAction G S := MulAction.compHom _ φ
    exact diff_mem_rels (show g ∈ (⊤ : Subgroup G) from trivial) z

end TopologyByExample.Copies
