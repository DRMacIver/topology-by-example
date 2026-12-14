/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWSpherePairing

/-!
# A degree-two obstruction to an H-space structure

For a path connected H-space with zero first rational homology, a nonzero
degree-two class has nonzero square. Applying this to the two-sphere
rules out even a multiplication whose two unit laws hold only up to homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open scoped unitInterval

namespace TopologyByExample.CWComplexes

open Cochain

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A cocycle has the same pairing against cycles transported by homotopic maps.
The three tetrahedra of a triangular prism supply the coboundary. -/
theorem pair_homotopy {f g : C(X, Y)} (H : f.Homotopy g) {c : Co Y 2} (hc : δ c = 0)
    (z : concreteZSucc ℚ X 1) : pair z (pull f c) = pair z (pull g c) := by
  let p : Simplex I 1 := pathToSimplex (⟨ContinuousMap.id _, rfl, rfl⟩ : Path (0 : I) 1)
  let d := pull H.toContinuousMap c
  have h₀ (s : Simplex X 2) : sh02 d (Cochain.sub p ![0]) s = pull f c s := by
    have hp : Cochain.sub p ![0] = constSimplex 0 (0 : I) := by
      ext t
      have ht : t = .single 0 := Subsingleton.elim _ _
      subst t
      simp [p, Cochain.sub, pathToSimplex, Convexity.StdSimplex.map_single, constSimplex]
    rw [hp]
    apply congrArg c
    ext x
    exact H.apply_zero (s x)
  have h₁ (s : Simplex X 2) : sh02 d (Cochain.sub p ![1]) s = pull g c s := by
    have hp : Cochain.sub p ![1] = constSimplex 0 (1 : I) := by
      ext t
      have ht : t = .single 0 := Subsingleton.elim _ _
      subst t
      simp [p, Cochain.sub, pathToSimplex, Convexity.StdSimplex.map_single, constSimplex]
    rw [hp]
    apply congrArg c
    ext x
    exact H.apply_one (s x)
  have he : δ (sh11 d p) = pull g c - pull f c := by
    funext s
    rw [vertical (pull_closed _ hc), h₁, h₀]
    rfl
  have h := pair_δ z (sh11 d p)
  rw [he, map_sub, sub_eq_zero] at h
  exact h.symm

/-- A two-cocycle detected on a cycle of a path connected H-space with
vanishing first rational homology has non-exact square. -/
theorem hSpace_square_not_exact [PathConnectedSpace X] [hh : AdmitsHSpaceStructure X]
    (h : Subsingleton (SingularHomology ℚ X 1)) {c : Co X 2} (hc : δ c = 0)
    (z : concreteZSucc ℚ X 1) (hz : pair z c ≠ 0) : ¬∃ b : Co X 3, δ b = square c := by
  rintro ⟨b, hb⟩
  obtain ⟨m⟩ := hh.out
  let e := constSimplex 0 m.e
  have hprod := product_zero e e h (pull_closed m.hmul hc)
    ⟨pull m.hmul b, by rw [← pull_δ, hb, pull_square]⟩ z z
  have hl : pair z (fun s ↦ sh20 (pull m.hmul c) s e) = pair z c :=
    pair_homotopy m.hmulE.toHomotopy hc z
  have hr : pair z (sh02 (pull m.hmul c) e) = pair z c :=
    pair_homotopy m.eHmul.toHomotopy hc z
  rw [hl, hr] at hprod
  exact mul_ne_zero hz hz hprod

/-- A path connected H-space with trivial rational first and fourth homology
has trivial rational second homology. -/
theorem hSpace_trivial_h2 [PathConnectedSpace X] [AdmitsHSpaceStructure X]
    (h₁ : Subsingleton (SingularHomology ℚ X 1))
    (h₄ : Subsingleton (SingularHomology ℚ X 4)) :
    Subsingleton (SingularHomology ℚ X 2) := by
  by_contra! hn
  obtain ⟨c, z, hc, hz⟩ := detect (n := 1) hn
  exact hSpace_square_not_exact h₁ hc z hz (primitive h₄ _ (square_closed hc))

/-- The two-sphere has no H-space structure. -/
theorem sphere_not_hSpace : ¬AdmitsHSpaceStructure (EuclSphere 2) := by
  intro h
  have := CWManifolds.sphere_simplyConnected
  have hs := singularHomologySphereEquiv ℚ
  have := hSpace_trivial_h2 hs.2.1 (hs.2.2.2 4 (by decide))
  exact not_subsingleton ℚ hs.2.2.1.symm.toEquiv.subsingleton

end TopologyByExample.CWComplexes
