/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.MooreConjugation
public import TopologyByExample.Theorems.MaltsevCompact.K.Test

/-!
# The relative K groups for the Moore space

Multiplication by seven sends a class to its pullback from the
basepoint. In particular the Moore space supplies seven-torsion
coefficients for testing the sphere towers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

namespace Moore

variable {G : Type} [Group G] {X : Base G} {V : Rep G}

theorem initial_iso (E : Bundle (X.prod (base G)))
    (Q : Projector (X.prod (base G)) (E.V.copies J))
    (hQ : ∀ x r z, Q.p (x, point r z) = symmetrize E 0 x r z) :
    (transfer E).bundle.Iso Q.bundle := by
  refine Bundle.iso_conj (basis E.V 0 1) ?_ (fun g v ↦ basis_map 0 1 (E.V.act g) v)
  rintro ⟨x,y⟩ v
  obtain ⟨r,z,rfl⟩ := cases y
  change basis E.V 0 1 ((transfer E).p (x, point r z) v) =
    Q.p (x, point r z) (basis E.V 0 1 v)
  rw [hQ,basis_zero 1 z,symmetrize_basis]

theorem from_base (E : Bundle (X.prod (base G))) :
    pull (X.fst (base G)) (pull (start X) (7 • k E)) = 7 • k E := by
  obtain ⟨Q,hQ⟩ := descend_turning E
  let f := fun t ↦ (X.atTime t).across (base G)
  have hf : Continuous fun p : I × (X.prod (base G)) ↦ f p.1 p.2 :=
    (continuous_fst.prodMk continuous_snd.fst).prodMk continuous_snd.snd
  let P := Projector.ofBundle (Q.bundle.pull (f 1))
  have he : k (transfer E).bundle = k P.bundle :=
    (initial_iso E (Projector.ofBundle (Q.bundle.pull (f 0))) (hQ 0)).eq.trans
      (Q.bundle.family_iso f hf 0 1).eq
  rw [← transfer_k,he]
  apply radial
  exact fun x r d z ↦ (hQ 1 x r _).trans
    ((symmetrize_eq E x r d z).trans (hQ 1 x r z).symm)

theorem seven (a : K₀ (X.prod (base G))) (ha : pull (start X) a = 0) :
    7 • a = 0 := by
  have h : pull (X.fst (base G)) (pull (start X) (7 • a)) = 7 • a := by
    obtain ⟨E,F,rfl⟩ := represent a
    rw [smul_sub, map_sub, map_sub, from_base, from_base]
  exact h.symm.trans (by rw [map_nsmul,ha,smul_zero,map_zero])

/-- The Moore space as a test with trivial action by an arbitrary group. -/
def test (G : Type) [Group G] : Test G where
  Z := base G
  z := bottom
  fixed _ := rfl
  killed _ _ := seven _

end Moore

end TopologyByExample.MaltsevCompact.K
