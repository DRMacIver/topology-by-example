/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.Trace
public import TopologyByExample.Theorems.Consolidated.LefschetzPart02

/-!
# Retracting singular chains in a finite comparison

Project the singular chains onto homology between the two comparison
maps. The resulting map on the finite model is chain homotopic to
the original composite. In the opposite order the composite on
homology is precisely the induced map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OrbitLefschetz

open TriangleGroups.Dual

open Lefschetz

variable {X : Type} [TopologicalSpace X] {A : ℕ → Type}
  {d : ∀ n, V (A (n + 1)) →ₗ[ℚ] V (A n)}
  (i : ∀ n, V (A n) →ₗ[ℚ] ConcreteChain ℚ X n)
  (p : ∀ n, ConcreteChain ℚ X n →ₗ[ℚ] V (A n))
  (ic : ∀ n z, bd X n (i (n + 1) z) = i n (d n z))
  (pc : ∀ n z, d n (p (n + 1) z) = p n (bd X n z))
  (ip : Related (A := Simplex X) (bd X) (fun n ↦ (i n).comp (p n)) (fun _ ↦ .id))
  (r : Retraction X) (f : C(X, X))

/-- The first half of the factorisation through homology. -/
def toHomology (n : ℕ) : V (A n) →ₗ[ℚ] SingularHomology ℚ X n :=
  (r.proj n).comp ((concreteMapChain ℚ f n).comp (i n))

/-- Return to the finite model by choosing cycle representatives. -/
def fromHomology (n : ℕ) : SingularHomology ℚ X n →ₗ[ℚ] V (A n) :=
  (p n).comp (r.rep n)

include ip in
theorem factor_homology (n : ℕ) :
    (toHomology i r f n).comp (fromHomology p r n) = (singularHomologyMap ℚ f n).hom := by
  obtain ⟨h, hz, hs⟩ := ip
  apply LinearMap.ext
  intro z
  have eq : i n (p n (r.rep n z)) = bd X n (h n (r.rep n z)) + r.rep n z := by
    apply (eq_sub_iff_add_eq.mp ?_).symm
    cases n with
    | zero => exact hz _
    | succ n =>
      have hc : bd X n (r.rep (n + 1) z) = 0 := r.closed_rep (n + 1) z
      have ht := hs n (r.rep (n + 1) z)
      rw [hc, map_zero, add_zero] at ht
      exact ht
  have he c : concreteMapChain ℚ f n (bd X n c) =
      bd X n (concreteMapChain ℚ f (n + 1) c) :=
    DFunLike.congr_fun (concreteBoundary_comp_mapChain ℚ f n).symm c
  change r.proj n (concreteMapChain ℚ f n (i n (p n (r.rep n z)))) = _
  rw [eq, map_add, he, map_add, r.proj_bd, zero_add,
    r.naturality f n _ (r.closed_rep n z), r.proj_rep]

include ic pc in
theorem factor_chains :
    Related d (fun n ↦ (p n).comp ((concreteMapChain ℚ f n).comp (i n)))
      (fun n ↦ (fromHomology p r n).comp (toHomology i r f n)) := by
  let u (n) := (concreteMapChain ℚ f n).comp (i n)
  have hu (n) z : u n (d n z) = bd X n (u (n + 1) z) := by
    rw [LinearMap.comp_apply, ← ic]
    exact DFunLike.congr_fun (concreteBoundary_comp_mapChain ℚ f n).symm _
  refine ⟨fun n ↦ (p (n + 1)).comp ((r.hom n).comp (u n)), ?_, ?_⟩
  · intro z
    change d 0 (p 1 (r.hom 0 (u 0 z))) = p 0 (u 0 z) - p 0 (r.rep 0 (r.proj 0 (u 0 z)))
    rw [pc, ← map_sub, eq_sub_of_add_eq (r.zero _)]
  · intro n z
    change d (n + 1) (p _ (r.hom _ (u _ z))) + p _ (r.hom _ (u n (d n z))) =
      p _ (u _ z) - p _ (r.rep _ (r.proj _ (u _ z)))
    rw [pc, hu, ← map_add, ← map_sub, eq_sub_of_add_eq (r.succ _ _)]

end TopologyByExample.OrbitLefschetz
