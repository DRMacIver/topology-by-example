/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LeafBundle027
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.TinyBundle030
public import TopologyByExample.Cardinals.Inequalities

/-!
# Orbit size from simultaneous neighbourhood intersections

The orbit coding argument adapts David R. MacIver's small_orbit from
TopologyByExample/Theorems/OrbitCoverBounds.lean in PR #1017 (f890d577d).
The dimension argument adapts his limits_of_dimension in LeafBundle002.
Instead of constructing a sequence converging to each coded point, we ask only
for common intersections of finitely many prescribed neighbourhoods.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OrbitIntersections

open CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X]

/-- Every tuple of m distinct points has open neighbourhoods with empty intersection. -/
public def SeparatesTuples (X : Type*) [TopologicalSpace X] (m : ℕ) : Prop :=
  ∀ p : Fin m → X, Function.Injective p →
    ∃ V : Fin m → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, p i ∈ V i) ∧
      ¬ ∃ z, ∀ i, z ∈ V i

/-- Hausdorffness separates pairs. -/
public theorem pairs [T2Space X] : SeparatesTuples X 2 := by
  intro p hp
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation (hp.ne (by decide : (0 : Fin 2) ≠ 1))
  refine ⟨![U, V], ?_, ?_, ?_⟩
  · intro i
    fin_cases i
    · exact hu
    · exact hv
  · intro i
    fin_cases i
    · exact hx
    · exact hy
  · rintro ⟨z, hz⟩
    exact disjoint_left.mp hd (hz 0) (hz 1)

/-- A finite open shrinking separates every tuple of n + 2 distinct points. -/
public theorem dimension [T1Space X] {n : ℕ} (h : CoveringDimLe X n) :
    SeparatesTuples X (n + 2) := by
  intro p hi
  let U : Fin (n + 2) → Set X := fun i ↦ (p '' {i}ᶜ)ᶜ
  have ho (i) : IsOpen (U i) := ((toFinite _).image p).isClosed.isOpen_compl
  have hu (i j) : p i ∈ U j ↔ i = j := by
    simp only [mem_compl_iff, hi.mem_set_image, mem_singleton_iff, Decidable.not_not, U]
  have hc : ⋃ i, U i = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases he : x ∈ range p
    · obtain ⟨i, rfl⟩ := he
      exact mem_iUnion.mpr ⟨i, (hu _ _).mpr rfl⟩
    exact mem_iUnion.mpr ⟨0, fun hm ↦ he (image_subset_range _ _ hm)⟩
  obtain ⟨V, hv, hs, he, hord⟩ := h _ U ho hc
  refine ⟨V, hv, ?_, ?_⟩
  · intro i
    obtain ⟨j, hj⟩ := mem_iUnion.mp (he.symm ▸ mem_univ (p i))
    exact (hu i j).mp (hs j hj) |>.symm ▸ hj
  · rintro ⟨z, hz⟩
    have hu' : {i | z ∈ V i} = univ := eq_univ_of_forall hz
    simpa [hu'] using hord z

/-- A single local π-base, transported by homeomorphisms, assigns each orbit
point a sequence from the dense set. For any finite tuple with equal sequences,
every choice of open neighbourhoods has a common point. -/
public theorem orbit_codes [CountablePiCharacter X] {D : Set X} (hd : Dense D) (x : X) :
    ∃ f : orbit x → ℕ → D, ∀ (m : ℕ) (p : Fin m → orbit x) (u : ℕ → D),
      (∀ i, f (p i) = u) → ∀ V : Fin m → Set X, (∀ i, IsOpen (V i)) →
      (∀ i, (p i).val ∈ V i) → ∃ z, ∀ i, z ∈ V i := by
  obtain ⟨B, ho, hb⟩ := PiBounds.local_family x
  choose e he using fun y : orbit x ↦ (show ∃ h : X ≃ₜ X, h x = y.val from y.property)
  have pick (y : orbit x) (k : ℕ) : ∃ d : D, d.val ∈ e y '' B k := by
    obtain ⟨hopen, hne⟩ := ho _ (mem_range_self k)
    obtain ⟨d, h, hd'⟩ := hd.inter_open_nonempty _ ((e y).isOpenMap _ hopen) (hne.image (e y))
    exact ⟨⟨d, hd'⟩, h⟩
  choose f hf using pick
  refine ⟨f, ?_⟩
  intro m p u hc V hv hm
  have hopen := isOpen_iInter_of_finite fun i ↦ (hv i).preimage (e (p i)).continuous
  have hx : x ∈ ⋂ i, e (p i) ⁻¹' V i := mem_iInter.mpr fun i ↦ by simpa [he] using hm i
  obtain ⟨_, ⟨k, rfl⟩, hsub⟩ := hb _ hopen hx
  refine ⟨(u k).val, fun i ↦ ?_⟩
  rw [← hc i]
  exact image_subset_iff.mpr (hsub.trans (iInter_subset _ i)) (hf (p i) k)

/-- A finite obstruction to simultaneous neighbourhood intersections bounds
each orbit by the continuum. -/
public theorem orbit_bound [CountablePiCharacter X] {m : ℕ} (hs : SeparatesTuples X m)
    (hd : Cardinals.density X ≤ 𝔠) (x : X) : #(orbit x) ≤ 𝔠 := by
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density X
  obtain ⟨f, hf⟩ := orbit_codes hD x
  refine le_trans (b := #(ℕ → D) * 𝔠) ?_
    ((mul_le_mul' (PiBounds.seq_size (hc.trans hd)) le_rfl).trans_eq continuum_mul_self)
  apply mk_le_mk_mul_of_mk_preimage_le f
  intro u
  have hfin : (f ⁻¹' {u}).Finite := by
    by_contra hn
    have : Infinite (f ⁻¹' {u}) := Set.infinite_coe_iff.mpr hn
    let e : Fin m ↪ (f ⁻¹' {u}) := Fin.valEmbedding.trans (Infinite.natEmbedding _)
    let p (i : Fin m) : orbit x := (e i).val
    have hi : Function.Injective p := Subtype.val_injective.comp e.injective
    obtain ⟨V, hv, hm, hem⟩ := hs _ (Subtype.val_injective.comp hi)
    exact hem (hf m p u (fun i ↦ (e i).property) V hv hm)
  exact (le_aleph0_iff_set_countable.mpr hfin.countable).trans aleph0_le_continuum

/-- At most continuum many orbits suffice. -/
public theorem total [CountablePiCharacter X] {m : ℕ} (hs : SeparatesTuples X m)
    (hd : Cardinals.density X ≤ 𝔠) (hq : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠) : #X ≤ 𝔠 := by
  let q := Quotient.mk (homeoOrbitSetoid X)
  refine le_trans (b := #(Quotient (homeoOrbitSetoid X)) * 𝔠) ?_
    ((mul_le_mul' hq le_rfl).trans_eq continuum_mul_self)
  apply mk_le_mk_mul_of_mk_preimage_le q
  intro a
  have hsub : q ⁻¹' {a} ⊆ orbit a.out := by
    intro y hy
    have he : q a.out = q y := (Quotient.out_eq a).trans (show q y = a from hy).symm
    exact Quotient.exact he
  exact (mk_le_mk_of_subset hsub).trans (orbit_bound hs hd a.out)

private theorem open_count [OpenOrbitsSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠 := by
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density X
  let q (d : D) := Quotient.mk (homeoOrbitSetoid X) d.val
  refine (mk_le_of_surjective (f := q) ?_).trans (hc.trans hd)
  intro a
  induction a using Quotient.inductionOn with
  | _ x =>
    obtain ⟨d, hm, hd'⟩ := hD.inter_open_nonempty _ (OpenOrbitsSpace.out x)
      ⟨x, mem_orbit_self x⟩
    exact ⟨⟨d, hd'⟩, (Quotient.sound hm).symm⟩

private theorem finite_count [FinitelyManyOrbitsSpace X] :
    #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠 := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  exact mk_le_aleph0.trans aleph0_le_continuum

variable [CountablePiCharacter X]

/-- The Hausdorff open-orbit bound with small density. -/
public theorem hausdorff_open [T2Space X] [OpenOrbitsSpace X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 :=
  total pairs hd (open_count hd)

/-- The Hausdorff finite-orbit bound with small density. -/
public theorem hausdorff_finite [T2Space X] [FinitelyManyOrbitsSpace X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 :=
  total pairs hd finite_count

/-- Finite covering dimension suffices instead of Hausdorffness for open orbits. -/
public theorem dimension_open [T1Space X] [FiniteDimensionalSpace X] [OpenOrbitsSpace X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 := by
  obtain ⟨_, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact total (dimension hn) hd (open_count hd)

/-- Finite covering dimension suffices instead of Hausdorffness for finitely many orbits. -/
public theorem dimension_finite [T1Space X] [FiniteDimensionalSpace X]
    [FinitelyManyOrbitsSpace X] (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 := by
  obtain ⟨_, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact total (dimension hn) hd finite_count

end TopologyByExample.OrbitIntersections
