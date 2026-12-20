/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AsphericalBettiNumbers
import all TopologyByExample.Theorems.AsphericalBettiNumbers
import all TopologyByExample.Theorems.AsphericalBinomialCycles
import all TopologyByExample.Theorems.MarkedSingularChains
import all TopologyByExample.Theorems.AveragedCones

/-!
# Marked resolutions and prescribed binomial ranks

Retain the contraction together with the resolution and orbit maps. For
abelian fundamental groups one can specify a free quotient with finite
kernel to compute the ranks, including the integral basis for a trivial kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.AveragedCones

open CWComplexes CWComplexes.CyclicChains

universe u

variable {X : Type u} [TopologicalSpace X] [AsphericalSpace X] [PathConnectedSpace X]

/-- Singular chains of a path-connected aspherical space are the orbit chains of
a free resolution with an underlying integral contraction. The augmentation is
the coefficient sum. The contraction need not commute with the group action. -/
theorem marked_resolution (x : X) :
    ∃ (A : ℕ → Type u) (_ : ∀ n, MulAction (FundamentalGroup X x) (A n))
      (_ : ∀ n, IsCancelSMul (FundamentalGroup X x) (A n))
      (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
      (s : ∀ n, (A n →₀ ℤ) →ₗ[ℤ] (A (n + 1) →₀ ℤ)) (o : A 0)
      (π : ∀ n, A n → SheetCover.Simplex X n),
      (∀ n z, d n (d (n + 1) z) = 0) ∧
      (∀ n (g : FundamentalGroup X x) z, d n (translate g z) = translate g (d n z)) ∧
      (∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0) ∧
      (∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1))) ∧
      (∀ n z, d (n + 1) (s (n + 1) z) + s n (d n z) = z) ∧
      (∀ z, d 0 (s 0 z) + Finsupp.single o (augmentation (A 0) z) = z) ∧
      (∀ n, Surjective (π n)) ∧
      (∀ n a b, π n a = π n b ↔ ∃ g : FundamentalGroup X x, g • b = a) ∧
      ∀ n z, concreteBoundary ℤ X n (project (π (n + 1)) z) = project (π n) (d n z) := by
  refine ⟨Marked x, action x, free x, boundary x, contract x, origin x, fun _ ↦ Sigma.fst,
    square_zero, equivariant, exact_zero, exact_positive, contraction, ?_, ?_, fibres, projects⟩
  · intro z
    change boundary x 0 (contract x 0 z) + Finsupp.lsingle (R := ℤ) (origin x)
      (augmentation (Marked x 0) z) = z
    rw [← z.sum_single]
    simp only [Finsupp.sum, map_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun a _ ↦ ?_
    simp only [contract, project, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
      boundary_edge, liftCone_tip, liftCone_base, augmentation, Finsupp.lsum_single,
      LinearMap.id_apply, Finsupp.lsingle_apply, sub_add_cancel]
  intro n t
  exact ⟨⟨t, (atPoint t (.single 0)).symm
    (Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath x _))⟩, rfl⟩

/-- A specified free quotient of an abelian fundamental group with finite
kernel gives binomial rational dimensions and a common integral multiplier.
If the kernel vanishes the cycles are an integral basis. -/
theorem binomial_of_quotient (x : X)
    (hc : ∀ a b : FundamentalGroup X x, a * b = b * a) {ι : Type} [Fintype ι]
    (f : Additive (FundamentalGroup X x) →+ (ι → ℤ)) (hs : Surjective f)
    (hk : Finite f.ker) :
    ∃ m : ℕ, m ≠ 0 ∧ (Injective f → m = 1) ∧ ∀ n,
      MultipleBasis X n ((Fintype.card ι).choose (n + 1)) m ∧
      Module.Finite ℚ (SingularHomology ℚ X (n + 1)) ∧
      Module.finrank ℚ (SingularHomology ℚ X (n + 1)) = (Fintype.card ι).choose (n + 1) ∧
      (Injective f → ∃ (S : Type) (_ : Fintype S), Fintype.card S =
        (Fintype.card ι).choose (n + 1) ∧
        Nonempty ((S → ℤ) ≃ₗ[ℤ] SingularHomology ℤ X (n + 1))) := by
  classical
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hc }
  have ht : groupSteps f Finset.univ = ⊤ :=
    eq_top_iff.mpr fun _ _ i hi ↦ (hi (Finset.mem_univ i)).elim
  have hz (g : groupSteps f ∅) : f (.ofMul g.val) = 0 :=
    funext fun i ↦ g.property i (Finset.notMem_empty i)
  have : Finite (groupSteps f ∅) := Finite.of_injective
    (fun g : groupSteps f ∅ ↦ (⟨.ofMul g.val, hz g⟩ : f.ker))
    (fun _ _ e ↦ Subtype.ext (congrArg (fun t : f.ker ↦ t.val.toMul) e))
  apply of_marked_chains x (MulEquiv.refl _)
  intro A _ _ d dd de h0 hp π onto orb proj
  obtain ⟨m, hm, h1, hb⟩ := basis_of_steps A d dd de h0 hp π onto orb proj
    (groupSteps f) (step_insert f hs) ht
  have hu (hi : Injective f) : m = 1 := by
    apply h1
    refine Nat.card_eq_one_iff_unique.mpr ⟨⟨fun g h ↦ Subtype.ext ?_⟩, inferInstance⟩
    exact congrArg Additive.toMul (hi ((hz g).trans (hz h).symm))
  refine ⟨m, hm, hu, fun n ↦ ?_⟩
  obtain ⟨hfin, hr⟩ := positive_rank hm (hb n)
  refine ⟨hb n, hfin, hr, fun hi ↦ integral_basis ?_⟩
  simpa only [hu hi] using hb n

end TopologyByExample.AveragedCones
