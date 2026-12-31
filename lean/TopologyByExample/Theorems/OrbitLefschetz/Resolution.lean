/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.Projection
public import TopologyByExample.Theorems.TriangleGroups.Dual.Coinvariants
public import TopologyByExample.Theorems.SectionFill

/-!
# Equivariant comparisons of augmented free resolutions

Package the exactness data, the action on generators and a model
of the quotient. Maps of resolutions may twist the group action by
an endomorphism. Descending their matrices gives rational chain maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OrbitLefschetz

open TriangleGroups.Dual

open CWComplexes.CyclicChains

/-- A based free resolution of the integers with a model of its orbits. -/
structure Resolution (G : Type) [Group G] where
  /-- Generators in each degree. -/
  B : ℕ → Type
  /-- Group action on generators. -/
  [act : ∀ n, MulAction G (B n)]
  /-- Freeness of the action. -/
  [free : ∀ n, IsCancelSMul G (B n)]
  /-- A degree-zero generator. -/
  base : B 0
  /-- Integral differential. -/
  d : ∀ n, Ch (B (n + 1)) →ₗ[ℤ] Ch (B n)
  /-- The differential squares to zero. -/
  dd : ∀ n z, d n (d (n + 1) z) = 0
  /-- The differential commutes with the group action. -/
  equiv : ∀ n (g : G) z, d n (translate g z) = translate g (d n z)
  /-- Exactness at degree zero. -/
  exact₀ : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (B 0) z = 0
  /-- Exactness in positive degrees. -/
  exactS : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1))
  /-- Generators on passing to orbits. -/
  C : ℕ → Type
  /-- Projection to the orbit basis. -/
  π : ∀ n, Projection G (B n) (C n)

attribute [instance] Resolution.act Resolution.free

variable {G : Type} [Group G] (R S : Resolution G) (φ : G →* G)

/-- The differential on projected chains. -/
def Resolution.δ (n : ℕ) : V (R.C (n + 1)) →ₗ[ℚ] V (R.C n) :=
  (R.π _).down (R.π _) (R.d n)

theorem Resolution.δ_put (n) (z) :
    R.δ n ((R.π _).put z) = (R.π _).put (R.d n z) := by
  apply Projection.down_put (φ := id)
  intro g w
  simpa only [translate_eq_push, id_eq] using R.equiv n g w

/-- An augmented chain map equivariant up to a prescribed twist. -/
structure Lift where
  /-- Integral map on chains. -/
  app : ∀ n, Ch (R.B n) →ₗ[ℤ] Ch (S.B n)
  /-- The map preserves the augmentation. -/
  aug : ∀ z, augmentation (S.B 0) (app 0 z) = augmentation (R.B 0) z
  /-- The map commutes with differentials. -/
  comm : ∀ n z, S.d n (app (n + 1) z) = app n (R.d n z)
  /-- Twisted equivariance on the covering complexes. -/
  equiv : ∀ n (g : G) z, app n (translate g z) = translate (φ g) (app n z)

namespace Lift

/-- The identity comparison. -/
def identity : Lift R R (MonoidHom.id _) where
  app _ := LinearMap.id
  aug _ := rfl
  comm _ _ := rfl
  equiv _ _ _ := rfl

/-- A choice of comparison between two resolutions. -/
theorem exists_map : Nonempty (Lift R S (MonoidHom.id _)) := by
  obtain ⟨f, a, e, c⟩ := Copies.resolution_map R.B R.d R.dd R.equiv R.exact₀
    S.B S.d S.equiv S.exact₀ S.exactS S.base
  exact ⟨⟨f, a, c, e⟩⟩

variable {R S φ} {T : Resolution G} {ψ : G →* G} (f : Lift R S φ)

/-- Composition of augmented maps with the induced twist. -/
def comp (g : Lift S T ψ) (f : Lift R S φ) : Lift R T (ψ.comp φ) where
  app n := (g.app n).comp (f.app n)
  aug z := (g.aug _).trans (f.aug z)
  comm n z := by simp only [LinearMap.comp_apply, g.comm, f.comm]
  equiv n a z := by simp only [LinearMap.comp_apply, f.equiv, g.equiv, MonoidHom.comp_apply]

/-- Map on rational chains of orbit sets. -/
def down (n : ℕ) : V (R.C n) →ₗ[ℚ] V (S.C n) :=
  (R.π n).down (S.π n) (f.app n)

theorem down_put (n) (z) : f.down n ((R.π n).put z) = (S.π n).put (f.app n z) := by
  apply Projection.down_put (φ := φ)
  intro g w
  simpa only [translate_eq_push] using f.equiv n g w

theorem chain (n : ℕ) (z) : S.δ n (f.down (n + 1) z) = f.down n (R.δ n z) := by
  suffices (S.δ n).comp (f.down (n + 1)) = (f.down n).comp (R.δ n) from
    DFunLike.congr_fun this z
  apply (R.π _).ext
  intro w
  simp only [LinearMap.comp_apply, down_put, Resolution.δ_put, f.comm]

theorem down_comp (g : Lift S T ψ) (f : Lift R S φ) (n : ℕ) :
    (g.comp f).down n = (g.down n).comp (f.down n) := by
  apply (R.π n).ext
  intro z
  simp only [LinearMap.comp_apply, down_put]
  rfl

theorem down_id (n : ℕ) : (identity R).down n = LinearMap.id := by
  apply (R.π n).ext
  intro z
  rw [down_put]
  rfl

end Lift

end TopologyByExample.OrbitLefschetz
