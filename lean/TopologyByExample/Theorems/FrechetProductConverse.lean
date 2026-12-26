/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FrechetAlpha
public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Theorems.FrechetGroupProduct
import all TopologyByExample.Theorems.FrechetGroupProduct
import Mathlib.Logic.Equiv.Nat
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Topology.Algebra.SeparationQuotient.Basic

/-!
# Strong Fréchet–Urysohn selection from products and group operations

A non-Alexandrov Fréchet–Urysohn space supplies a convergent sequence
outside the intersection of the limit's neighbourhoods. A Fréchet–Urysohn
product with such a factor forces strong selection on the other factor.
Group operations give another source of strong selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.StronglyFrechetUrysohn

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem avoids_kernel [FrechetUrysohnSpace Y] (h : ¬AlexandrovDiscrete Y) :
    ∃ (y : Y) (v : ℕ → Y), (∀ i, ¬v i ⤳ y) ∧ Tendsto v atTop (𝓝 y) := by
  by_contra he
  refine h (alexandrovDiscrete_iff_nhds.mpr fun y ↦ le_antisymm ?_ ?_)
  · apply le_principal_iff.mpr
    by_contra hn
    have hc : y ∈ closure (nhdsKer {y})ᶜ := by
      rw [closure_compl]
      exact fun hy ↦ hn (mem_interior_iff_mem_nhds.mp hy)
    obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp hc
    exact he ⟨y, v, fun i hi ↦ hv i (mem_nhdsKer_singleton.mpr hi), ht⟩
  rw [nhdsKer_singleton_eq_ker_nhds]
  exact giPrincipalKer.gc.l_u_le _

/-- When a Fréchet–Urysohn product has a non-Alexandrov second factor, the
first factor is strongly Fréchet–Urysohn. -/
theorem of_product_frechet (h : FrechetUrysohnSpace (X × Y)) :
    StronglyFrechetUrysohn X ∨ AlexandrovDiscrete Y := by
  refine or_iff_not_imp_right.mpr fun he A x hd hx ↦ ?_
  have := (isInducing_prodMkRight (Y := Y) x).frechetUrysohnSpace
  obtain ⟨y, v, hv, ht⟩ := avoids_kernel he
  let g (i : ℕ) (z : X) := (z, v i)
  let S := ⋃ i, g i '' A i
  have hc : (x, y) ∈ closure S := by
    have hm : Tendsto (fun i ↦ g i x) atTop (𝓝 (x, y)) :=
      tendsto_const_nhds.prodMk_nhds ht
    apply isClosed_closure.mem_of_tendsto hm
    refine Eventually.of_forall fun n ↦ closure_mono (subset_iUnion _ n) ?_
    exact image_closure_subset_closure_image (continuous_id.prodMk continuous_const)
      (mem_image_of_mem (g n) (hx n))
  obtain ⟨p, hp, hpt⟩ := mem_closure_iff_seq_limit.mp hc
  choose k hk using fun n ↦ mem_iUnion.mp (hp n)
  have heq (i) : (p i).1 ∈ A (k i) ∧ (p i).2 = v (k i) := by
    obtain ⟨z, hz, hm⟩ := hk i
    rw [← hm]
    exact ⟨hz, rfl⟩
  have hinf : Tendsto k atTop atTop := by
    refine tendsto_atTop.mpr fun n ↦ ?_
    have hne : ∀ᶠ i in atTop, ∀ j ∈ Iio n, (p i).2 ≠ v j := by
      refine (eventually_all_finite (finite_Iio n)).mpr fun j _ ↦ ?_
      obtain ⟨V, ho, hy, hn⟩ := not_specializes_iff_exists_open.mp (hv j)
      filter_upwards [hpt.snd_nhds.eventually (ho.mem_nhds hy)] with i hi hij
      exact hn (hij ▸ hi)
    exact hne.mono fun i hi ↦ not_lt.mp fun hlt ↦ hi _ hlt (heq i).2
  exact reindex hd hinf hpt.fst_nhds fun i ↦ (heq i).1

/-- A Fréchet–Urysohn square forces strong selection in the factor. -/
theorem of_square (h : FrechetUrysohnSpace (X × X)) : StronglyFrechetUrysohn X := by
  rcases of_product_frechet h with hs | ha
  · exact hs
  exact StrictlyFrechetUrysohn.of_firstCountable.strong

/-- A Fréchet–Urysohn countable power is strongly Fréchet–Urysohn. -/
theorem countable_power (h : FrechetUrysohnSpace (ℕ → X)) : StronglyFrechetUrysohn (ℕ → X) := by
  let e := (Homeomorph.sumPiEquivProdPi ℕ ℕ (fun _ ↦ X)).symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ ↦ X) Equiv.natSumNatEquivNat)
  exact of_square e.isInducing.frechetUrysohnSpace

private theorem of_addGroup (G : Type*) [TopologicalSpace G] [AddGroup G]
    [IsTopologicalAddGroup G] [T2Space G] [FrechetUrysohnSpace G] : StronglyFrechetUrysohn G := by
  by_cases h : DiscreteTopology G
  · exact StrictlyFrechetUrysohn.of_firstCountable.strong
  intro A x hd hx
  obtain ⟨k, u, hk, ht, hu⟩ := FrechetJoin.diagonal h hx
  exact reindex hd hk ht hu

/-- A compatible group operation upgrades Fréchet–Urysohn selection to strong
selection. The Kolmogorov quotient removes the need for Hausdorffness. -/
theorem of_group [FrechetUrysohnSpace X] [AdmitsTopologicalGroupStructure X] :
    StronglyFrechetUrysohn X := by
  apply quotient_iff.mp
  obtain ⟨s, hs⟩ := (SeparationQuotient.surjective_mk (X := X)).hasRightInverse
  have hi : IsInducing s := SeparationQuotient.isInducing_mk.of_comp_iff.mp
    (by rw [hs.comp_eq_id]; exact .id)
  obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  have : T2Space (Additive (SeparationQuotient X)) :=
    inferInstanceAs (T2Space (SeparationQuotient X))
  have : FrechetUrysohnSpace (Additive (SeparationQuotient X)) := hi.frechetUrysohnSpace
  exact of_addGroup (Additive (SeparationQuotient X))

end TopologyByExample.StronglyFrechetUrysohn
