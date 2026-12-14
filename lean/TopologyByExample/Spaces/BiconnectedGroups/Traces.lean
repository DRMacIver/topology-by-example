/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Cuts
public import TopologyByExample.Theorems.BernsteinRecursion
public import TopologyByExample.Theorems.DispersionPoint
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Order.IntermediateValue

/-!
# A trace obstruction to splitting a connected group

Coordinates specify a colouring of a sequence and four independent sign requests.
Every large connected subset supplies points belonging to arbitrarily late stages.
In a connected partition one can therefore select a single coordinate where both
pieces have to cross a level set whose trace has just one colour.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

/-- Stages are indexed by the initial ordinal of size continuum. -/
abbrev Stage := BernsteinRecursion.Index

/-- A request asks for a prescribed sign of one element at a given stage. -/
abbrev Request := Stage × ℝ × Bool

/-- A coordinate records a colouring, four requests and an arbitrary repetition index. -/
abbrev Coordinate := Set ℕ × Request × Request × Request × Request × ℝ

/-- At a stage only the first applicable request is binding. -/
def wish (i : Coordinate) (a : Stage) : Option (ℝ × Bool) :=
  if a = i.2.1.1 then some i.2.1.2
  else if a = i.2.2.1.1 then some i.2.2.1.2
  else if a = i.2.2.2.1.1 then some i.2.2.2.1.2
  else if a = i.2.2.2.2.1.1 then some i.2.2.2.2.1.2
  else none

/-- The prescribed strict inequality. -/
def Sign (b : Bool) (z : ℝ) : Prop := if b then 0 < z else z < 0

variable {X : Type} [TopologicalSpace X]

/-- A point honours all requests for its code except on countably many coordinates. -/
def Honours (f : X → ℝ) (x : Coordinate → X) (a : Stage) (r : ℝ) : Prop :=
  ∃ E : Set Coordinate, E.Countable ∧
    ∀ i ∉ E, ∀ b, wish i a = some (r, b) → Sign b (f (x i))

/-- Outside a small initial segment all points honour a request at a later stage. -/
def Rich (f : X → ℝ) (G : Set (Coordinate → X)) : Prop :=
  ∀ a : Stage, ∃ Y : Set (Coordinate → X), #Y < 𝔠 ∧
    ∀ x ∈ G, x ∉ Y → ∃ b : Stage, a < b ∧ ∃ r, Honours f x b r

/-- All points on a coordinate separator come from a single colour of the seed. -/
def Trace (f : X → ℝ) (d : ℕ → Coordinate → X) (G : Set (Coordinate → X)) : Prop :=
  ∀ i : Coordinate, ∃ c : Prop,
    ∀ x ∈ G, f (x i) = 0 → ∃ n, d n = x ∧ (n ∈ i.1 ↔ c)

/-- There are continuum many coordinates. -/
theorem cardinal_coordinate : #Coordinate = 𝔠 := by
  have h : #Stage = 𝔠 := BernsteinRecursion.cardinal_index
  have h' : #Request = 𝔠 := by
    rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id, h, mk_real,
      mk_bool, mul_two, continuum_add_self, continuum_mul_self]
  simp only [Coordinate, mk_prod, lift_id, mk_set, mk_nat, two_power_aleph0, mk_real,
    h', continuum_mul_self]

/-- There is a starting stage. -/
theorem exists_stage : Nonempty Stage := by
  rw [← mk_ne_zero_iff, BernsteinRecursion.cardinal_index]
  exact continuum_pos.ne'

omit [TopologicalSpace X] in
private theorem Rich.point {f : X → ℝ} {G A : Set (Coordinate → X)} (h : Rich f G)
    (a : Stage) (hA : A ⊆ G) (hc : 𝔠 ≤ #A) :
    ∃ x ∈ A, ∃ b : Stage, a < b ∧ ∃ r, Honours f x b r := by
  obtain ⟨Y, hY, hlate⟩ := h a
  have hns : ¬A ⊆ Y := fun hsub ↦ hY.not_ge (hc.trans (mk_le_mk_of_subset hsub))
  obtain ⟨x, hx, hx'⟩ := not_subset.mp hns
  exact ⟨x, hx, hlate x (hA hx) hx'⟩

/-- A nondegenerate connected subset has at least continuum cardinality. -/
theorem continuum_le_of_connected
    (hsep : ∀ x y : X, x ≠ y → ∃ f : X → ℝ, Continuous f ∧ f x ≠ f y)
    {S : Set (Coordinate → X)} (hs : IsPreconnected S) (hn : ¬S.Subsingleton) :
    𝔠 ≤ #S := by
  obtain ⟨x, hx, y, hy, hxy⟩ := Set.not_subsingleton_iff.mp hn
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hxy
  obtain ⟨f, hf, hne⟩ := hsep _ _ hi
  let g : (Coordinate → X) → ℝ := fun z ↦ f (z i)
  have hc : IsPreconnected (g '' S) :=
    hs.image _ (hf.comp (continuous_apply _)).continuousOn
  have bound (a b : Coordinate → X) (ha : a ∈ S) (hb : b ∈ S) (hab : g a < g b) :
      𝔠 ≤ #S := by
    rw [← mk_Icc_real hab]
    exact (mk_le_mk_of_subset (hc.Icc_subset (mem_image_of_mem g ha)
      (mem_image_of_mem g hb))).trans mk_image_le
  exact (lt_or_gt_of_ne hne).elim (bound x y hx hy) (bound y x hy hx)

private theorem crosses {f : X → ℝ} (hf : Continuous f)
    {S : Set (Coordinate → X)} (hs : IsPreconnected S)
    {x y : Coordinate → X} (hx : x ∈ S) (hy : y ∈ S) (i : Coordinate)
    (h₀ : Sign false (f (x i))) (h₁ : Sign true (f (y i))) :
    ∃ z ∈ S, f (z i) = 0 := by
  let g : (Coordinate → X) → ℝ := fun z ↦ f (z i)
  have hc : IsPreconnected (g '' S) :=
    hs.image _ (hf.comp (continuous_apply _)).continuousOn
  exact hc.Icc_subset (mem_image_of_mem g hx) (mem_image_of_mem g hy)
    ⟨le_of_lt (show g x < 0 from h₀), le_of_lt (show 0 < g y from h₁)⟩

/-- Two nondegenerate connected subsets meet at a seed point, provided that the
coordinate traces and sign requests have been realised. -/
theorem seed_intersection {f : X → ℝ} (hf : Continuous f)
    (hsep : ∀ x y : X, x ≠ y → ∃ g : X → ℝ, Continuous g ∧ g x ≠ g y)
    {G A B : Set (Coordinate → X)} {d : ℕ → Coordinate → X} (ht : Trace f d G)
    (hr : Rich f G) (ha : A ⊆ G) (hb : B ⊆ G)
    (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hnA : ¬A.Subsingleton) (hnB : ¬B.Subsingleton) :
    ∃ n, d n ∈ A ∧ d n ∈ B := by
  have ca := continuum_le_of_connected hsep hA hnA
  have cb := continuum_le_of_connected hsep hB hnB
  obtain ⟨a₀⟩ := exists_stage
  obtain ⟨x, hx, a, -, r, E, hE, he⟩ := hr.point a₀ ha ca
  obtain ⟨y, hy, b, hab, s, F, hF, hh⟩ := hr.point a ha ca
  obtain ⟨z, hz, c, hbc, t, K, hK, hk⟩ := hr.point b hb cb
  obtain ⟨w, hw, e, hce, u, L, hL, hl⟩ := hr.point c hb cb
  let idx (p : ℝ) : Coordinate :=
    (d ⁻¹' A, (a, r, false), (b, s, true), (c, t, false), (e, u, true), p)
  have hi : Injective idx := fun _ _ h ↦ congrArg (fun i : Coordinate ↦ i.2.2.2.2.2) h
  have hc := (((hE.union hF).union hK).union hL).preimage hi
  obtain ⟨p, hp⟩ := not_subset.mp (show ¬(univ : Set ℝ) ⊆ idx ⁻¹' (E ∪ F ∪ K ∪ L)
    from fun h ↦ not_countable_univ (hc.mono h))
  have hn : idx p ∉ E ∪ F ∪ K ∪ L := hp.2
  simp only [mem_union, not_or] at hn
  obtain ⟨v, hv, hv'⟩ := crosses hf hA hx hy (idx p)
    (he _ hn.1.1.1 false (by simp [wish, idx]))
    (hh _ hn.1.1.2 true (by simp [wish, idx, hab.ne']))
  obtain ⟨v', hvb, hvb'⟩ := crosses hf hB hz hw (idx p)
    (hk _ hn.1.2 false (by simp [wish, idx, (hab.trans hbc).ne', hbc.ne']))
    (hl _ hn.2 true (by
      simp [wish, idx, ((hab.trans hbc).trans hce).ne', (hbc.trans hce).ne', hce.ne']))
  obtain ⟨P, hP⟩ := ht (idx p)
  obtain ⟨m, hm, hm'⟩ := hP _ (ha hv) hv'
  obtain ⟨n, hn, hn'⟩ := hP _ (hb hvb) hvb'
  exact ⟨n, hn'.mpr (hm'.mp (show d m ∈ A from hm.symm ▸ hv)), hn.symm ▸ hvb⟩

/-- The sign and trace hypotheses make the connected subspace biconnected. -/
theorem biconnected_of_trace {f : X → ℝ} (hf : Continuous f)
    (hsep : ∀ x y : X, x ≠ y → ∃ g : X → ℝ, Continuous g ∧ g x ≠ g y)
    {G : Set (Coordinate → X)} {d : ℕ → Coordinate → X}
    (ht : Trace f d G) (hr : Rich f G) (hc : IsPreconnected G) :
    BiconnectedSpace G where
  toPreconnectedSpace := isPreconnected_iff_preconnectedSpace.mp hc
  partition_subsingleton A B hA hB hd _ := by
    by_contra! hn
    obtain ⟨n, ⟨x, hx, hxn⟩, ⟨y, hy, hyn⟩⟩ :=
      seed_intersection hf hsep ht hr
        (A := Subtype.val '' A) (B := Subtype.val '' B)
        (image_subset_iff.mpr fun z _ ↦ z.prop) (image_subset_iff.mpr fun z _ ↦ z.prop)
        (hA.image _ continuous_subtypeVal.continuousOn)
        (hB.image _ continuous_subtypeVal.continuousOn)
        (fun h ↦ hn.1.not_subsingleton fun _ ha _ hb ↦ Subtype.val_injective
          (h (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)))
        (fun h ↦ hn.2.not_subsingleton fun _ ha _ hb ↦ Subtype.val_injective
          (h (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)))
    exact disjoint_left.mp hd hx ((Subtype.ext (hyn.trans hxn.symm)) ▸ hy)

end TopologyByExample.BiconnectedGroups
