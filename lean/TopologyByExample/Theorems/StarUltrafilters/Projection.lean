/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Windows
public import TopologyByExample.Theorems.StarUltrafilters.Bounds
public import TopologyByExample.Theorems.StarCovering

/-!
# Small sets lie in stars of finite families by compact projection

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints

open StarCover

variable {X K J : Type} [TopologicalSpace X] [TopologicalSpace K]
    {e : X → K × (J → Bool)} {κ : Cardinal.{0}}

/-- Every pattern on the compact factor and at most κ Boolean coordinates
is seen in the space. -/
def Full (e : X → K × (J → Bool)) (κ : Cardinal.{0}) : Prop :=
  ∀ (k : K) (F : Set J), #F ≤ κ → ∀ b : J → Bool,
    ∃ x, (e x).1 = k ∧ ∀ j ∈ F, (e x).2 j = b j

omit [TopologicalSpace X] in
theorem Full.hit (h : Full e κ) (hk : ℵ₀ ≤ κ)
    {O : Set (K × (J → Bool))} (ho : IsOpen O) (hn : O.Nonempty) :
    ∃ x, e x ∈ O := by
  obtain ⟨y, hy⟩ := hn
  obtain ⟨F, hf, hs⟩ := window ho hy
  obtain ⟨x, he, hx⟩ := h y.1 F ((le_aleph0_iff_set_countable.mpr hf.countable).trans hk) y.2
  exact ⟨x, hs _ he hx⟩

/-- Small projections onto the full factors make the projection on the
first coordinate open, even though the inducing map need not be onto. -/
theorem Full.open_fst (h : Full e κ) (hk : ℵ₀ ≤ κ) (hi : IsInducing e) :
    IsOpenMap (fun x ↦ (e x).1) := by
  intro S hs
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp
    (show IsOpen[induced e inferInstance] S by rw [← hi.eq_induced]; exact hs)
  have ep : (fun x ↦ (e x).1) '' S = Prod.fst '' V := by
    rw [← he]
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨x, hx, rfl⟩
      exact ⟨e x, hx, rfl⟩
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨F, hf, hl⟩ := window hv hx
    obtain ⟨y, hy, hy'⟩ := h x.1 F ((le_aleph0_iff_set_countable.mpr hf.countable).trans hk) x.2
    exact ⟨y, hl _ hy hy', hy⟩
  exact ep.symm ▸ isOpenMap_fst V hv

variable [CompactSpace K]

/-- At most κ points require at most κ finite lists of coordinates.
Saturate the cover outside their union and apply compactness. -/
theorem Full.small_star (h : Full e κ) (hk : ℵ₀ ≤ κ) (hi : IsInducing e)
    {U : Set (Set X)} (ho : ∀ V ∈ U, IsOpen V) (hc : ⋃₀ U = Set.univ)
    {Z : Set X} (hz : #Z ≤ κ) :
    ∃ W ⊆ U, W.Finite ∧ Z ⊆ star (⋃₀ W) U := by
  choose O hO he using fun i : U ↦ isOpen_induced_iff.mp
    (show IsOpen[induced e inferInstance] i.val by rw [← hi.eq_induced]; exact ho _ i.property)
  have member (x : X) : ∃ i : U, e x ∈ O i := by
    obtain ⟨V, hv, hx⟩ := covered hc x
    exact ⟨⟨V, hv⟩, show x ∈ e ⁻¹' O ⟨V, hv⟩ by rwa [he]⟩
  choose i hi' using fun z : Z ↦ member z.val
  choose F hf hh using fun z : Z ↦ window (hO (i z)) (hi' z)
  let G := ⋃ z, F z
  have hg : #G ≤ κ := small_union hk hz fun z ↦
    (le_aleph0_iff_set_countable.mpr (hf z).countable).trans hk
  have cover : Set.univ ⊆ ⋃ j : U, saturate G (O j) := by
    intro y _
    obtain ⟨x, hx, ha⟩ := h y.1 G hg y.2
    obtain ⟨j, hj⟩ := member x
    exact mem_iUnion.mpr ⟨j, e x, hj, hx, ha⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover _ (fun j ↦ open_saturate G (hO j)) cover
  refine ⟨Subtype.val '' (s : Set U), image_subset_iff.mpr (fun j _ ↦ j.property),
    s.finite_toSet.image _, fun x hx ↦ ?_⟩
  let z : Z := ⟨x, hx⟩
  obtain ⟨j, hj, y, hy, ha, hb⟩ := mem_iUnion₂.mp (hs (mem_univ (e x)))
  have hy' : y ∈ O (i z) := hh z _ ha fun a h ↦ hb a (subset_iUnion F z h)
  obtain ⟨t, ht, ht'⟩ := h.hit hk ((hO (i z)).inter (hO j)) ⟨y, hy', hy⟩
  refine mem_family_star.mpr ⟨_, (i z).property, ?_, j.val, ⟨j, hj, rfl⟩, t, ?_, ?_⟩
  · rw [← he]
    exact hi' z
  · rw [← he]
    exact ht
  rw [← he]
  exact ht'

end

end TopologyByExample.StarUltrafilters
