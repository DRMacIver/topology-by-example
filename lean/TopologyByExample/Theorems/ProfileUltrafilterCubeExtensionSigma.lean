/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProfileUltrafilterCubeExtensionPoints
public import TopologyByExample.Theorems.RadialMore
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Countable closed partitions of the ultrafilter extension of a Cantor cube

A nonempty open set of the cube accumulates at every added point outside finitely many small
sets, hence at a large set of added points. Two disjoint closed pieces with interior would
therefore share an added point. By the Baire category theorem for the cube, a countable
partition into closed sets has exactly one piece with interior and no other piece.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterCubeExtension

open UniformUltrafilterOmegaOne Space

/-- Near any point of the cube, any neighbourhood of an added point, whose face does not use
the finitely many coordinates `F`, contains a point agreeing with the given point on `F`. -/
theorem exists_near (x : Cube) (F : Finset Coord) (p : Label) (hp : ∀ i ∈ F, p ∉ i.1.val)
    {V : Set Space} (hv : IsOpen V) (hv' : hub p ∈ V) :
    ∃ y : Cube, base y ∈ V ∧ ∀ i ∈ F, y i = x i := by
  classical
  let z : Cube := fun i ↦ if p ∈ i.1.val then vertex p i else x i
  have hz : z ∈ face p := fun i hi ↦ by simp [z, hi]
  obtain ⟨G, hg⟩ := exists_finset_of_isOpen (hv.2 p hv') (Or.inl hz)
  have hu : (Prod.snd '' (↑(F ∪ G) : Set Coord))ᶜ ∈ ultra :=
    ultra.compl_mem_iff_notMem.mpr (notMem_ultra_of_countable
      (((F ∪ G).finite_toSet.image Prod.snd).countable))
  obtain ⟨q, hq'⟩ := Filter.nonempty_of_mem hu
  let j : Coord := (⟨{p}, notMem_ultra_of_countable (countable_singleton p)⟩, q)
  have hj : p ∈ j.1.val := mem_singleton p
  have hj' : j ∉ F ∪ G := fun h ↦ hq' ⟨j, h, rfl⟩
  let y := Function.update z j (!z j)
  have hne : y ∉ face p := by
    intro h
    have e := (h j hj).trans (hz j hj).symm
    simp [y] at e
  refine ⟨y, (hg y ?_).resolve_left hne, ?_⟩
  · intro i hi
    exact Function.update_of_ne (show i ≠ j from fun e ↦ hj' (e ▸ Finset.mem_union_right _ hi)) _ _
  · intro i hi
    have hij : i ≠ j := fun e ↦ hp i hi (e ▸ hj)
    simp [y, Function.update_of_ne hij, z, hp i hi]

/-- A nonempty open set of the cube accumulates at a large set of added points. -/
theorem eventually_hub_mem_closure {O : Set Cube} (ho : IsOpen O) (hne : O.Nonempty) :
    ∀ᶠ p in (ultra : Filter Label), hub p ∈ closure (base '' O) := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨F, hF⟩ := exists_finset_of_isOpen ho hx
  have hev : ∀ᶠ p in (ultra : Filter Label), ∀ i ∈ (↑F : Set Coord), p ∉ i.1.val :=
    (eventually_all_finite F.finite_toSet).mpr fun i _ ↦ ultra.compl_mem_iff_notMem.mpr i.1.property
  filter_upwards [hev] with p hp
  rw [mem_closure_iff]
  intro V hv hv'
  obtain ⟨y, hy, h⟩ := exists_near x F p hp hv hv'
  exact ⟨base y, hy, mem_image_of_mem _ (hF y h)⟩

private theorem exists_base_mem {U : Set Space} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ y : Cube, base y ∈ U := by
  obtain ⟨x, hx⟩ := hne
  cases x with
  | base y => exact ⟨y, hx⟩
  | hub p =>
    obtain ⟨y, hy, -⟩ := exists_near zero ∅ p (by simp) hU hx
    exact ⟨y, hy⟩

theorem continuous_base : Continuous (base : Cube → Space) :=
  continuous_def.mpr fun _ h ↦ h.1

/-- A countable partition of the extension into closed sets has at most one part. -/
theorem sigmaConnected : RadialMore.SigmaConnected Space := by
  refine ⟨fun f hf x y ↦ ?_⟩
  classical
  let C : ℕ → Set Cube := fun n ↦ base ⁻¹' {x | f x = n}
  have hC : ∀ n, IsClosed (C n) := fun n ↦ (hf n).preimage continuous_base
  obtain ⟨n₀, hn₀⟩ : ∃ n, (interior (C n)).Nonempty := by
    by_contra hcon
    push Not at hcon
    have hd : ∀ n, Dense (C n)ᶜ := fun n ↦
      interior_eq_empty_iff_dense_compl.mp (hcon n)
    obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen_nat (fun n ↦ (hC n).isOpen_compl) hd).nonempty
    exact (mem_iInter.mp hy (f (base y))) rfl
  have key : ∀ n m, (interior (C n)).Nonempty → (interior (C m)).Nonempty → n = m := by
    intro n m hn hm
    have hsub : ∀ k, base '' interior (C k) ⊆ {x | f x = k} := by
      rintro k _ ⟨z, hz, rfl⟩
      have : z ∈ C k := interior_subset hz
      exact this
    obtain ⟨p, hp1, hp2⟩ := ((eventually_hub_mem_closure isOpen_interior hn).and
      (eventually_hub_mem_closure isOpen_interior hm)).exists
    have a1 : f (hub p) = n := (hf n).closure_subset_iff.mpr (hsub n) hp1
    have a2 : f (hub p) = m := (hf m).closure_subset_iff.mpr (hsub m) hp2
    exact a1.symm.trans a2
  have hall : ∀ z, f z = n₀ := by
    by_contra hcon
    push Not at hcon
    obtain ⟨z, hz⟩ := hcon
    have hU : IsOpen {w | f w = n₀}ᶜ := (hf n₀).isOpen_compl
    obtain ⟨y₀, hy₀⟩ := exists_base_mem hU ⟨z, hz⟩
    let O : ℕ → Set Cube := fun m ↦ if m = n₀ then univ else (C m)ᶜ
    have hO : ∀ m, IsOpen (O m) := fun m ↦ by
      by_cases h : m = n₀ <;> simp [O, h, (hC m).isOpen_compl]
    have hd : ∀ m, Dense (O m) := fun m ↦ by
      by_cases h : m = n₀
      · simp [O, h]
      · simp only [O, h, ite_false]
        refine interior_eq_empty_iff_dense_compl.mp ?_
        by_contra hne
        exact h (key _ _ (ne_empty_iff_nonempty.mp hne) hn₀)
    have hV : IsOpen (C n₀)ᶜ := (hC n₀).isOpen_compl
    obtain ⟨y, hyV, hyO⟩ := ((dense_iInter_of_isOpen_nat hO hd).inter_open_nonempty _ hV ⟨y₀, hy₀⟩)
    by_cases h : f (base y) = n₀
    · exact hyV h
    · have := mem_iInter.mp hyO (f (base y))
      simp only [O, h, ite_false] at this
      exact this rfl
  rw [hall x, hall y]

end TopologyByExample.UltrafilterCubeExtension
