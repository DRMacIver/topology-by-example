/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import Mathlib.SetTheory.Cardinal.Continuum
import all TopologyByExample.Theorems.CozeroLimits
import TopologyByExample.Theorems.TinyBundle031
import Mathlib.Order.OrderIsoNat

/-!
# Finite real images of subsets of small F-spaces

Suppose every open cover of the ambient space admits finitely many members
whose closures cover a given subset. Disjoint intervals hitting its real
image would allow one to realise every ultrafilter on the naturals by a
point of the space, with disjoint cozero sets distinguishing the points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.FSpace

universe u

variable {X : Type u} [TopologicalSpace X] {A : Set X}

private theorem point_of_ultrafilter
    (ha : ∀ U : Set (Set X), U.Nonempty → (∀ u ∈ U, IsOpen u) →
      (∀ x, ∃ u ∈ U, x ∈ u) → ∃ T ⊆ U, T.Finite ∧ A ⊆ closure (⋃₀ T))
    (V : Set ℕ → Set X) (hm : Monotone V) (ho : ∀ n, IsOpen (V {n}))
    (hh : ∀ n, (A ∩ V {n}).Nonempty) (p : Ultrafilter ℕ) :
    ∃ x, ∀ B ∈ p, x ∈ closure (V B) := by
  classical
  by_contra! hn
  let U := (fun B ↦ (closure (V B))ᶜ) '' {B | B ∈ p}
  have hne : U.Nonempty := ⟨_, univ, univ_mem, rfl⟩
  have hu : ∀ W ∈ U, IsOpen W := by
    rintro _ ⟨B, -, rfl⟩
    exact isClosed_closure.isOpen_compl
  have hc : ∀ x, ∃ W ∈ U, x ∈ W := by
    intro x
    obtain ⟨B, hb, hx⟩ := hn x
    exact ⟨_, ⟨B, hb, rfl⟩, hx⟩
  obtain ⟨T, ht, hfin, hcov⟩ := ha U hne hu hc
  have hex : ∀ W ∈ T, ∃ B ∈ p, (closure (V B))ᶜ = W := fun _ hw ↦ ht hw
  choose! B hb he using hex
  have hi : (⋂ W ∈ T, B W) ∈ (p : Filter ℕ) := (biInter_mem hfin).mpr hb
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hi
  obtain ⟨x, hx, hxn⟩ := hh n
  obtain ⟨y, hyn, hy⟩ := mem_closure_iff_nhds.mp (hcov hx) _ ((ho n).mem_nhds hxn)
  obtain ⟨W, hw, hyw⟩ := mem_sUnion.mp hy
  rw [← he W hw] at hyw
  exact hyw (subset_closure (hm (singleton_subset_iff.mpr (mem_iInter₂.mp hn W hw)) hyn))

private theorem increasing_values {f : X → ℝ} (hf : Continuous f) (hi : (f '' A).Infinite) :
    ∃ g : X → ℝ, Continuous g ∧ ∃ r : ℕ → ℝ, StrictMono r ∧ ∀ n, r n ∈ g '' A := by
  have := infinite_coe_iff.mpr hi
  obtain ⟨r, hr | hr⟩ := Infinite.exists_strictMono_or_strictAnti (f '' A)
  · exact ⟨f, hf, fun n ↦ (r n).val, fun _ _ h ↦ hr h, fun n ↦ (r n).property⟩
  refine ⟨fun x ↦ -f x, hf.neg, fun n ↦ -(r n).val, fun _ _ h ↦ neg_lt_neg (hr h), ?_⟩
  intro n
  obtain ⟨x, hx, he⟩ := (r n).property
  exact ⟨x, hx, congrArg Neg.neg he⟩

variable [FSpace X]

/-- In an F-space smaller than the set of ultrafilters on the naturals,
every continuous real function has finite image on each set covered by the closures
of finitely many members of every open cover of the space. -/
theorem finite_image_of_closure_cover (hs : #X < 2 ^ 𝔠)
    (ha : ∀ U : Set (Set X), U.Nonempty → (∀ u ∈ U, IsOpen u) →
      (∀ x, ∃ u ∈ U, x ∈ u) → ∃ T ⊆ U, T.Finite ∧ A ⊆ closure (⋃₀ T))
    {f : X → ℝ} (hf : Continuous f) : (f '' A).Finite := by
  by_contra hi
  obtain ⟨g, hg, r, hr, hmem⟩ := increasing_values hf hi
  let I (n : ℕ) := Ioo (r (2 * n)) (r (2 * n + 2))
  let W (B : Set ℕ) := ⋃ n ∈ B, I n
  let V (B : Set ℕ) := g ⁻¹' W B
  have ho (B) : IsOpen (W B) := isOpen_biUnion fun _ _ ↦ isOpen_Ioo
  have hm : Monotone V := by
    intro B C h
    exact preimage_mono (iUnion₂_mono' fun i hi ↦ ⟨i, h hi, Subset.rfl⟩)
  have hh (n : ℕ) : (A ∩ V {n}).Nonempty := by
    obtain ⟨x, hx, he⟩ := hmem (2 * n + 1)
    refine ⟨x, hx, mem_iUnion₂.mpr ⟨n, rfl, ?_⟩⟩
    rw [he]
    exact ⟨hr (by omega), hr (by omega)⟩
  have hd (B : Set ℕ) : Disjoint (closure (V B)) (closure (V Bᶜ)) := by
    refine disjoint_preimages hg (ho B) (ho Bᶜ) (disjoint_left.mpr fun y hy hy' ↦ ?_)
    obtain ⟨i, hi, hil, hir⟩ := mem_iUnion₂.mp hy
    obtain ⟨j, hj, hjl, hjr⟩ := mem_iUnion₂.mp hy'
    rcases lt_or_gt_of_ne (show i ≠ j from fun he ↦ hj (he ▸ hi)) with h | h
    · exact (hr.monotone (show 2 * i + 2 ≤ 2 * j by omega)).not_gt (hjl.trans hir)
    exact (hr.monotone (show 2 * j + 2 ≤ 2 * i by omega)).not_gt (hil.trans hjr)
  choose x hx using point_of_ultrafilter ha V hm (fun n ↦ (ho {n}).preimage hg) hh
  have hinj : Function.Injective x := by
    intro p q he
    ext B
    constructor
    · intro hb
      exact Ultrafilter.compl_notMem_iff.mp fun hc ↦
        disjoint_left.mp (hd B) (he ▸ hx p B hb) (hx q _ hc)
    intro hb
    exact Ultrafilter.compl_notMem_iff.mp fun hc ↦
      disjoint_left.mp (hd B) (he.symm ▸ hx q B hb) (hx p _ hc)
  have hle : lift.{u} #(Ultrafilter ℕ) ≤ lift.{0} #X :=
    lift_mk_le'.mpr ⟨⟨x, hinj⟩⟩
  rw [UltrafilterCardinalities.stoneCech, lift_power, lift_ofNat, lift_continuum,
    lift_uzero] at hle
  exact hle.not_gt hs

/-- On an F-space of size less than two to the continuum, a continuous
real function takes only finitely many values on each compact subset. -/
theorem finite_image_of_compact (hs : #X < 2 ^ 𝔠) (ha : IsCompact A)
    {f : X → ℝ} (hf : Continuous f) : (f '' A).Finite := by
  apply finite_image_of_closure_cover hs _ hf
  intro U _ ho hc
  have hcov : A ⊆ ⋃ u ∈ U, u := by
    intro x _
    obtain ⟨u, hu, hx⟩ := hc x
    exact mem_iUnion₂.mpr ⟨u, hu, hx⟩
  obtain ⟨T, ht, hfin, h⟩ := ha.elim_finite_subcover_image (c := id) ho hcov
  refine ⟨T, ht, hfin, Subset.trans ?_ subset_closure⟩
  simpa only [id_eq, sUnion_eq_biUnion] using h

end TopologyByExample.FSpace
