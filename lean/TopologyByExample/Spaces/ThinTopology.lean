/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.Hausdorff
import Mathlib.Topology.DiscreteSubset

/-!
# Refining a topology while preserving selected ultrafilter limits

Make every set belonging to all the selected ultrafilters open. If some selected
ultrafilter contains each nonempty open set, then intersecting an old open with
such a set leaves its closure unchanged. On the other hand, for a countable
family of free ultrafilters every infinite set contains an infinite subset missed
by all of them. This subset is closed and discrete in the refinement.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Spaces.ThinTopology

variable {X : Type*} (F : Set (Ultrafilter X))

/-- Every selected ultrafilter contains this set. -/
def Large (S : Set X) : Prop := ∀ p ∈ F, S ∈ p

/-- All the selected ultrafilters contain the cofinite filter. -/
def Free : Prop := ∀ p ∈ F, (p : Filter X) ≤ cofinite

theorem large_univ : Large F univ := fun _ _ ↦ univ_mem

private theorem split (p : Ultrafilter X) (S : {s : Set X // s.Infinite}) :
    ∃ T : {s : Set X // s.Infinite},
      T.val ⊆ S.val ∧ T.valᶜ ∈ p ∧ (S.val \ T.val).Nonempty := by
  let e := S.property.natEmbedding _
  let f (n : ℕ) := (e n).val
  have hf : Function.Injective f := fun _ _ h ↦ e.injective (Subtype.ext h)
  let E := range fun n ↦ f (2 * n)
  let O := range fun n ↦ f (2 * n + 1)
  have hE : E.Infinite :=
    infinite_range_of_injective fun i j h ↦ by have := hf h; omega
  have hO : O.Infinite :=
    infinite_range_of_injective fun i j h ↦ by have := hf h; omega
  have he : E ⊆ S.val := range_subset_iff.mpr fun _ ↦ (e _).property
  have ho : O ⊆ S.val := range_subset_iff.mpr fun _ ↦ (e _).property
  have hd : Disjoint E O := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨i, rfl⟩ ⟨j, h⟩
    have := hf h
    omega
  rcases p.mem_or_compl_mem E with h | h
  · obtain ⟨x, hx⟩ := hE.nonempty
    exact ⟨⟨O, hO⟩, ho, mem_of_superset h (Set.disjoint_left.mp hd),
      x, he hx, Set.disjoint_left.mp hd hx⟩
  obtain ⟨x, hx⟩ := hO.nonempty
  exact ⟨⟨E, hE⟩, he, h, x, ho hx, Set.disjoint_left.mp hd.symm hx⟩

/-- Thin an infinite set by taking a diagonal through a decreasing sequence of
infinite subsets, each missed by the next ultrafilter. -/
theorem thin (hc : F.Countable) (hf : Free F) {K : Set X} (hi : K.Infinite) :
    ∃ A ⊆ K, A.Infinite ∧ Large F Aᶜ := by
  rcases F.eq_empty_or_nonempty with h | h
  · exact ⟨K, Subset.rfl, hi, fun p hp ↦ (notMem_empty p (h ▸ hp)).elim⟩
  obtain ⟨p, hp⟩ := hc.exists_eq_range h
  choose step hs using split (X := X)
  let S : ℕ → {s : Set X // s.Infinite} :=
    Nat.rec ⟨K, hi⟩ fun n s ↦ step (p n) s
  have hm : Antitone fun n ↦ (S n).val :=
    antitone_nat_of_succ_le fun n ↦ (hs (p n) (S n)).1
  have hd (n : ℕ) : ((S n).val \ (S (n+1)).val).Nonempty := (hs (p n) (S n)).2.2
  choose f hmem using hd
  have hne {i j : ℕ} (hij : i < j) : f i ≠ f j := by
    intro he
    exact (hmem i).2 (he.symm ▸ hm hij (hmem j).1)
  have hinj : Function.Injective f := by
    intro i j hij
    exact le_antisymm (le_of_not_gt fun h ↦ hne h hij.symm) (le_of_not_gt fun h ↦ hne h hij)
  refine ⟨range f, range_subset_iff.mpr fun n ↦ hm (Nat.zero_le n) (hmem n).1,
    infinite_range_of_injective hinj, ?_⟩
  intro u hu
  rw [hp] at hu
  obtain ⟨n, rfl⟩ := hu
  have hu : p n ∈ F := hp.symm ▸ mem_range_self n
  have ht : (S (n+1)).valᶜ ∈ p n := (hs (p n) (S n)).2.1
  have hfin := ((Finset.range (n+1)).finite_toSet.image f).compl_mem_cofinite
  refine mem_of_superset (inter_mem ht (hf _ hu hfin)) ?_
  rintro _ ⟨hx, hy⟩ ⟨i, rfl⟩
  rcases le_or_gt (n+1) i with hle | hlt
  · exact hx (hm hle (hmem i).1)
  exact hy ⟨i, Finset.mem_range.mpr hlt, rfl⟩

variable [TopologicalSpace X]

/-- Every nonempty open belongs to some selected ultrafilter. -/
def Hits : Prop := ∀ U : Set X, IsOpen U → U.Nonempty → ∃ p ∈ F, U ∈ p

/-- In a countable nontrivial connected Hausdorff space take one free ultrafilter
converging to each point. -/
theorem exists_hits (X : Type*) [TopologicalSpace X] [T2Space X] [PreconnectedSpace X]
    [Nontrivial X] [Countable X] :
    ∃ F : Set (Ultrafilter X), F.Countable ∧ Free F ∧ Hits F := by
  let : ConnectedSpace X := connectedSpace_iff_univ.mpr ⟨univ_nonempty, isPreconnected_univ⟩
  let f (x : X) := Ultrafilter.of (𝓝[≠] x)
  refine ⟨range f, countable_range _, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (Ultrafilter.of_le _).trans (nhdsNE_le_cofinite x)
  rintro U hu ⟨x, hx⟩
  exact ⟨f x, mem_range_self x,
    Ultrafilter.of_le _ (mem_nhdsWithin_of_mem_nhds (hu.mem_nhds hx))⟩

/-- A basic open set is an old open set intersected with a large set. -/
@[instance_reducible] def topology : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ V S : Set X,
    IsOpen V ∧ x ∈ V ∧ Large F S ∧ x ∈ S ∧ V ∩ S ⊆ U
  isOpen_univ x hx := ⟨univ, univ, isOpen_univ, hx, large_univ F, hx, subset_univ _⟩
  isOpen_inter _ _ hU hW x hx := by
    obtain ⟨V, S, hv, hxv, hs, hxs, hi⟩ := hU x hx.1
    obtain ⟨V', S', hv', hxv', hs', hxs', hi'⟩ := hW x hx.2
    exact ⟨V ∩ V', S ∩ S', hv.inter hv', ⟨hxv, hxv'⟩,
      fun p hp ↦ inter_mem (hs p hp) (hs' p hp), ⟨hxs, hxs'⟩,
      fun _ h ↦ ⟨hi ⟨h.1.1, h.2.1⟩, hi' ⟨h.1.2, h.2.2⟩⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨V, S, hv, hxv, hs, hxs, hi⟩ := h U hu x hxu
    exact ⟨V, S, hv, hxv, hs, hxs, hi.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_iff {U : Set X} :
    @IsOpen X (topology F) U ↔ ∀ x ∈ U, ∃ V S : Set X,
      IsOpen V ∧ x ∈ V ∧ Large F S ∧ x ∈ S ∧ V ∩ S ⊆ U :=
  Iff.rfl

theorem isOpen {U : Set X} (hu : IsOpen U) : @IsOpen X (topology F) U :=
  (isOpen_iff F).mpr fun x hx ↦ ⟨U, univ, hu, hx, large_univ F, mem_univ x, inter_subset_left⟩

theorem t2 [T2Space X] : @T2Space X (topology F) := by
  refine @T2Space.mk X (topology F) ?_
  intro x y h
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
  exact ⟨U, V, isOpen F hu, isOpen F hv, hx, hy, hd⟩

/-- A map preserving the family of ultrafilters stays continuous in the refinement. -/
theorem continuous {f : X → X} (hc : Continuous f) (hm : ∀ p ∈ F, p.map f ∈ F) :
    @Continuous X X (topology F) (topology F) f := by
  rw [continuous_def]
  intro U hu
  refine (isOpen_iff F).mpr fun x hx ↦ ?_
  obtain ⟨V, S, hv, hxv, hs, hxs, hi⟩ := (isOpen_iff F).mp hu (f x) hx
  exact ⟨f ⁻¹' V, f ⁻¹' S, hv.preimage hc, hxv,
    fun p hp ↦ Ultrafilter.mem_map.mp (hs _ (hm p hp)), hxs, fun _ h ↦ hi h⟩

/-- The selected ultrafilters retain their limits. -/
theorem le_nhds {p : Ultrafilter X} (hp : p ∈ F) {x : X} (hl : (p : Filter X) ≤ 𝓝 x) :
    (p : Filter X) ≤ @nhds X (topology F) x := by
  rw [@le_nhds_iff X (topology F)]
  intro U hx hu
  obtain ⟨V, S, hv, hxv, hs, _, hi⟩ := (isOpen_iff F).mp hu x hx
  exact mem_of_superset (inter_mem (hl (hv.mem_nhds hxv)) (hs p hp)) hi

/-- A refined basic open has exactly the old closure of its open factor. -/
theorem closure_eq (hh : Hits F) {V S : Set X} (hv : IsOpen V) (hs : Large F S) :
    @closure X (topology F) (V ∩ S) = closure V := by
  ext x
  rw [@mem_closure_iff X (topology F), mem_closure_iff]
  constructor
  · intro h U hu hx
    obtain ⟨y, hy, hyv, _⟩ := h U (isOpen F hu) hx
    exact ⟨y, hy, hyv⟩
  intro h U hu hx
  obtain ⟨W, T, hw, hxw, ht, _, hi⟩ := (isOpen_iff F).mp hu x hx
  obtain ⟨p, hp, hpw⟩ := hh _ (hw.inter hv) (h W hw hxw)
  obtain ⟨y, ⟨hyw, hyv⟩, hyt, hys⟩ :=
    Ultrafilter.nonempty_of_mem (inter_mem hpw (inter_mem (ht p hp) (hs p hp)))
  exact ⟨y, hi ⟨hyw, hyt⟩, hyv, hys⟩

/-- Two points have intersecting closures of every pair of neighbourhoods in
the original topology if and only if they do in the refinement. -/
theorem touch_iff (hh : Hits F) (x y : X) :
    (∀ U V : Set X, IsOpen U → IsOpen V → x ∈ U → y ∈ V →
      (closure U ∩ closure V).Nonempty) ↔
    (letI := topology F
     ∀ U V : Set X, IsOpen U → IsOpen V → x ∈ U → y ∈ V →
       (closure U ∩ closure V).Nonempty) := by
  have preserve {U : Set X} (hu : IsOpen U) :
      @closure X (topology F) U = closure U := by
    simpa only [inter_univ] using closure_eq F hh hu (large_univ F)
  constructor
  · intro h U V hu hv hx hy
    obtain ⟨A, S, ha, hxa, hs, _, hi⟩ := (isOpen_iff F).mp hu x hx
    obtain ⟨B, T, hb, hyb, ht, _, hj⟩ := (isOpen_iff F).mp hv y hy
    have hmeet := h A B ha hb hxa hyb
    rw [← closure_eq F hh ha hs, ← closure_eq F hh hb ht] at hmeet
    let := topology F
    exact hmeet.mono (inter_subset_inter (closure_mono hi) (closure_mono hj))
  intro h U V hu hv hx hy
  rw [← preserve hu, ← preserve hv]
  exact h U V (isOpen F hu) (isOpen F hv) hx hy

/-- A countable family of free ultrafilters ensures all compact subsets are finite. -/
theorem finite (hc : F.Countable) (hf : Free F) {K : Set X} (hk : @IsCompact X (topology F) K) :
    K.Finite := by
  by_contra hi
  obtain ⟨A, ha, hinf, ht⟩ := thin F hc hf hi
  have ho {U : Set X} (hu : U ⊆ A) : @IsOpen X (topology F) Uᶜ :=
    (isOpen_iff F).mpr fun x hx ↦ ⟨univ, Uᶜ, isOpen_univ, mem_univ x,
      fun p hp ↦ mem_of_superset (ht p hp) (compl_subset_compl.mpr hu), hx, inter_subset_right⟩
  let := topology F
  have hclosed : IsClosed A := isOpen_compl_iff.mp (ho Subset.rfl)
  have hd : IsDiscrete A := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    refine ⟨(A \ {x})ᶜ, ho sdiff_subset, ?_⟩
    ext y
    exact ⟨fun hy ↦ by_contra fun hn ↦ hy.1 ⟨hy.2, hn⟩, by
      rintro rfl
      exact ⟨fun h ↦ h.2 rfl, hx⟩⟩
  exact hinf ((show IsCompact A from (inter_eq_self_of_subset_right ha) ▸
    hk.inter_right hclosed).finite hd)

end TopologyByExample.Spaces.ThinTopology
