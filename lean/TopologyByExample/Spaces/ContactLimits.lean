/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.GroupTheory.Subgroup.Center
import Mathlib.Order.Filter.AtTopBot.Finset
public import TopologyByExample.Spaces.ContactAction
import TopologyByExample.Spaces.SparseTwin011

/-!
# Discontinuous composition on a connected translation space

Two translates reproduce the colours on successively larger finite windows,
but their product always changes one colour. Protect their pointwise limits
under a common ultrafilter while refining the topology to make every compact
set finite. The contact graph survives the refinement, so the homeomorphisms
are still precisely the translations. Composition now fails to preserve these
two compact-open limits.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Spaces.ContactGraph

open Incidence (Model)
open V

variable {M : Model} {A : Type}

/-- Protect a prescribed countable set of limits and their translates.
Principal ultrafilters already converge in any refinement at their own points. -/
private theorem protect (P : Paint M A) [Subsingleton A]
    (D : Set (Ultrafilter (V M A))) (hd : D.Countable) :
    ∃ _t : TopologicalSpace (V M A), Realized M A ∧ (∀ K : Set (V M A), IsCompact K → K.Finite) ∧
      (∀ U, @IsOpen _ P.topology U → IsOpen U) ∧
      ∀ p ∈ D, ∀ x, (p : Filter (V M A)) ≤ @nhds _ P.topology x → (p : Filter (V M A)) ≤ 𝓝 x := by
  let := P.topology
  have := (realize P).haus
  have := (realize P).conn
  have : Nontrivial (V M A) := ⟨pt 1, leaf 1, by simp⟩
  have : Countable (V M A) := vertices_countable
  obtain ⟨B, hc, hf, hh⟩ := ThinTopology.exists_hits (V M A)
  let S := B ∪ {p ∈ D | (p : Filter (V M A)) ≤ cofinite}
  have hs : S.Countable := hc.union (hd.mono (fun _ h ↦ h.1))
  let F := ⋃ g : M.G, (fun p : Ultrafilter (V M A) ↦ p.map (shift g)) '' S
  have sub : S ⊆ F := by
    intro p hp
    refine mem_iUnion.mpr ⟨1, p, hp, ?_⟩
    rw [show (shift (M := M) (A := A) 1) = id from funext shift_one]
    exact Ultrafilter.map_id _
  have count : F.Countable := countable_iUnion fun _ ↦ hs.image _
  have free : ThinTopology.Free F := by
    intro p hp
    obtain ⟨g, u, hu, rfl⟩ := mem_iUnion.mp hp
    have h : (u : Filter (V M A)) ≤ cofinite := hu.elim (hf _) And.right
    exact (P.shiftHomeomorph g).injective.tendsto_cofinite.mono_left h
  have hits : ThinTopology.Hits F := by
    intro U hU hne
    obtain ⟨p, hp, h⟩ := hh U hU hne
    exact ⟨p, sub (Or.inl hp), h⟩
  have hshift (g : M.G) : @Continuous _ _ (ThinTopology.topology F) (ThinTopology.topology F)
      (shift g : V M A → V M A) := by
    apply ThinTopology.continuous F (P.continuous_shift g)
    intro p hp
    obtain ⟨b, u, hu, rfl⟩ := mem_iUnion.mp hp
    refine mem_iUnion.mpr ⟨g * b, u, hu, ?_⟩
    rw [Ultrafilter.map_map]
    exact congrArg (fun f ↦ u.map f) (funext (shift_mul g b))
  have ht : @Detects M A (ThinTopology.topology F) :=
    fun x y ↦ (P.touch_iff x y).trans (ThinTopology.touch_iff F hits x y)
  have h2 := ThinTopology.t2 F
  refine ⟨ThinTopology.topology F, ?_,
    fun _ ↦ ThinTopology.finite F count free, fun _ ↦ ThinTopology.isOpen F, ?_⟩
  · let := ThinTopology.topology F
    refine ⟨h2, ht.connected, ?_, ht.translations⟩
    intro g
    refine ⟨{ toFun := shift g
              invFun := shift g⁻¹
              left_inv := fun x ↦ by rw [← shift_mul, inv_mul_cancel, shift_one]
              right_inv := fun x ↦ by rw [← shift_mul, mul_inv_cancel, shift_one]
              continuous_toFun := hshift g
              continuous_invFun := hshift g⁻¹ }, fun _ ↦ rfl⟩
  intro p hp x hl
  rcases p.le_cofinite_or_eq_pure with h | ⟨y, rfl⟩
  · exact ThinTopology.le_nhds F (sub (Or.inr ⟨hp, h⟩)) hl
  rw [Ultrafilter.coe_pure] at hl ⊢
  obtain rfl := pure_le_nhds_iff.mp hl
  exact @pure_le_nhds _ (ThinTopology.topology F) _

private theorem pointwise (P : Paint M A) (a : Finset (V M A) → M.G)
    (ha : ∀ D, ∀ g, a D * g = g * a D)
    (hc : ∀ D, ∀ x ∈ D, P.c (shift (a D) x) = P.c x) (x : V M A) :
    Tendsto (fun D ↦ shift (a D) x) atTop (@nhds _ P.topology x) := by
  let := P.topology
  apply tendsto_nhds.mpr
  intro U hU hx
  obtain ⟨T, hT, h⟩ := P.isOpen_iff.mp hU x hx
  have he : ∀ᶠ D : Finset (V M A) in atTop, ∀ t ∈ T, shift t x ∈ D := by
    apply (eventually_all_finite hT).mpr
    intro t _
    exact eventually_ge_atTop {shift t x} |>.mono fun _ hD ↦ hD (Finset.mem_singleton_self _)
  filter_upwards [he] with D hD
  apply h
  intro t ht
  rw [← shift_mul, ← ha, shift_mul, hc _ _ (hD t ht)]

/-- Finite compact sets turn pointwise convergence into compact-open convergence. -/
private theorem compact_limit {X ι : Type} [TopologicalSpace X]
    (fin : ∀ K : Set X, IsCompact K → K.Finite)
    (l : Filter ι) (e : ι → X ≃ₜ X) (h : ∀ x, Tendsto (fun i ↦ e i x) l (𝓝 x)) :
    letI := compactOpenHomeoTopology X
    Tendsto e l (𝓝 (Homeomorph.refl X)) := by
  rw [nhds_induced, tendsto_comap_iff]
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hu hmap
  change ∀ᶠ i in l, ∀ x ∈ K, e i x ∈ U
  apply (eventually_all_finite (fin K hK)).mpr
  exact fun x hx ↦ (h x).eventually (hu.eventually_mem (hmap hx))

private theorem not_cog {ι : Type} [TopologicalSpace (V M A)] (r : Realized M A)
    (fin : ∀ K : Set (V M A), IsCompact K → K.Finite) (l : Filter ι) [l.NeBot]
    (a b : ι → M.G)
    (ha : ∀ x : V M A, Tendsto (fun i ↦ shift (a i) x) l (𝓝 x))
    (hb : ∀ x : V M A, Tendsto (fun i ↦ shift (b i) x) l (𝓝 x))
    (U : Set (V M A)) (hu : IsOpen U) (hx : pt 1 ∈ U)
    (bad : ∀ i, shift (a i * b i) (pt 1) ∉ U) : ¬CompactOpenHomeoGroup (V M A) := by
  intro h
  let := compactOpenHomeoTopology (V M A)
  choose e he using r.move
  have h₁ := compact_limit fin l (fun i ↦ e (a i)) (by simpa only [he] using ha)
  have h₂ := compact_limit fin l (fun i ↦ e (b i)) (by simpa only [he] using hb)
  have ht := (h.continuous_comp.tendsto _).comp (h₂.prodMk_nhds h₁)
  rw [nhds_induced, tendsto_comap_iff] at ht
  have hm := ContinuousMap.tendsto_nhds_compactOpen.mp ht {pt 1} isCompact_singleton U hu
    (fun _ hy ↦ by obtain rfl := mem_singleton_iff.mp hy; exact hx)
  obtain ⟨i, hi⟩ := hm.exists
  have hmem : e (a i) (e (b i) (pt 1)) ∈ U := hi (mem_singleton _)
  rw [he, he, ← shift_mul] at hmem
  exact bad i hmem

/-- A countable translation action with discontinuous compact-open composition. -/
public theorem realize_limits (M : Model) (A : Type) [Subsingleton A]
    [Infinite (Subgroup.center M.G)] :
    ∃ _t : TopologicalSpace (V M A), Realized M A ∧ ¬CompactOpenHomeoGroup (V M A) := by
  classical
  obtain ⟨P, hP⟩ := recurrent_exists M A
  choose a b ha hb _ _ hc hprod using fun D : Finset (V M A) ↦
    hP.2 D D.finite_toSet ∅ finite_empty
  let l := Ultrafilter.of (atTop : Filter (Finset (V M A)))
  let trace (f : Finset (V M A) → M.G) (x : V M A) := l.map fun D ↦ shift (f D) x
  have : Countable (V M A) := vertices_countable
  obtain ⟨t, r, fin, hop, keep⟩ := protect P (range (trace a) ∪ range (trace b))
    ((countable_range _).union (countable_range _))
  have hl : (l : Filter (Finset (V M A))) ≤ atTop := Ultrafilter.of_le _
  refine ⟨t, r, not_cog r fin (l : Filter (Finset (V M A))) a b ?_ ?_ _
    (hop _ P.isOpen_marker) ?_ ?_⟩
  · intro x
    exact keep _ (Or.inl (mem_range_self x)) x
      ((pointwise P a ha (fun D y hy ↦ (hc D y hy).1) x).mono_left hl)
  · intro x
    exact keep _ (Or.inr (mem_range_self x)) x
      ((pointwise P b hb (fun D y hy ↦ (hc D y hy).2) x).mono_left hl)
  · exact hP.1.subset
  · intro D
    simp [hprod D]

/-- The centre of an abelian incidence group is infinite when the group is. -/
public theorem infinite_center_of_comm (M : Model) (comm : ∀ x y : M.G, x * y = y * x) :
    Infinite (Subgroup.center M.G) :=
  Infinite.of_injective
    (fun y : M.G ↦ (⟨y, Subgroup.mem_center_iff.mpr fun x ↦ comm x y⟩ : Subgroup.center M.G))
    (fun _ _ h ↦ congrArg Subtype.val h)

/-- The centre of a product of a group with an infinite abelian group is infinite. -/
public theorem infinite_center_prod (H K : Type) [Group H] [CommGroup K] [Infinite K] :
    Infinite (Subgroup.center (H × K)) := by
  have central (x : K) : ((1 : H), x) ∈ Subgroup.center (H × K) := by
    apply Subgroup.mem_center_iff.mpr
    rintro ⟨a, b⟩
    exact Prod.ext ((mul_one a).trans (one_mul a).symm) (mul_comm b x)
  exact Infinite.of_injective
    (fun x : K ↦ (⟨(1, x), central x⟩ : Subgroup.center (H × K)))
    (fun _ _ h ↦ congrArg Prod.snd (congrArg Subtype.val h))

/-- The centre of the group of the cyclic incidence model is infinite. -/
public instance : Infinite (Subgroup.center Incidence.cyclic.G) :=
  infinite_center_of_comm Incidence.cyclic Incidence.cyclic_comm

/-- The centre of the group of the ternary incidence model is infinite. -/
public instance : Infinite (Subgroup.center Incidence.ternary.G) :=
  infinite_center_of_comm Incidence.ternary Incidence.ternary_comm

/-- The centre of the group of the mixed incidence model is infinite. -/
public instance : Infinite (Subgroup.center Incidence.mixed.G) := by
  have : Infinite (Multiplicative ℤ) := Incidence.cyclic.infinite
  exact infinite_center_prod Incidence.D (Multiplicative ℤ)

/-- The centre of the group of the periodic incidence model is infinite. -/
public instance : Infinite (Subgroup.center Incidence.periodic.G) := by
  have : Infinite (Incidence.V 2) := Incidence.boolean.infinite
  exact infinite_center_prod Incidence.D (Incidence.V 2)

end TopologyByExample.Spaces.ContactGraph
