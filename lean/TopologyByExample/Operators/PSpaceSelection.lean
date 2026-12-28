/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczPowers
public import TopologyByExample.Theorems.DeltaSelection
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.OmegaLindelofPowers
import TopologyByExample.Theorems.SparseTwin058

/-!
# Selection in products with Lindelöf P-spaces

Countably many rectangles around one fibre give a single open strip on which
the selections work uniformly. For ω-covers we use finitely many fibres at a
time and select a sequence of strips eventually containing each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set TopologicalSpace Topology

namespace TopologyByExample.SelectionPrinciples

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem select_strip [PSpace Y] (h : Hurewicz X) {U : ℕ → Set (Set (X × Y))}
    (hu : ∀ n, IsOpenCover (U n)) (y : Y) : ∃ (W : Set Y) (F : ∀ n, Finset (U n)),
      IsOpen W ∧ y ∈ W ∧ ∀ x, ∀ᶠ n in atTop, ∀ z ∈ W, ∃ i ∈ F n, (x, z) ∈ i.val := by
  classical
  have hbox (n : ℕ) (x : X) : ∃ (i : U n) (V : Set X) (W : Set Y),
      IsOpen V ∧ IsOpen W ∧ x ∈ V ∧ y ∈ W ∧ V ×ˢ W ⊆ i.val := by
    obtain ⟨A, ha, hx⟩ := (hu n).covers (x, y)
    obtain ⟨V, W, hv, hw, hxv, hyw, hs⟩ :=
      generalized_tube_lemma (isCompact_singleton (x := x)) (isCompact_singleton (x := y))
        ((hu n).isOpen _ ha) (fun (a, b) h ↦ by
          obtain rfl : a = x := h.1
          obtain rfl : b = y := h.2
          exact hx)
    exact ⟨⟨A, ha⟩, V, W, hv, hw, hxv rfl, hyw rfl, hs⟩
  choose i V W hv hw hx hy hs using hbox
  obtain ⟨F, hF⟩ := h.select V hv (fun n x ↦ ⟨x, hx n x⟩)
  let T (n : ℕ) := ⋂ a ∈ F n, W n a
  refine ⟨⋂ n, T n, fun n ↦ (F n).image (i n),
    PSpace.isOpen_iInter T (fun n ↦ isOpen_biInter_finset fun _ _ ↦ hw n _),
    mem_iInter.mpr (fun _ ↦ mem_iInter₂.mpr fun _ _ ↦ hy _ _), fun x ↦ ?_⟩
  filter_upwards [hF x] with n ⟨a, ha, hx⟩ z hz
  exact ⟨_, Finset.mem_image_of_mem _ ha,
    hs n a ⟨hx, mem_iInter₂.mp (mem_iInter.mp hz n) a ha⟩⟩

/-- Lindelöf P-spaces multiply the Hurewicz property. -/
theorem Hurewicz.prod_pSpace (h : Hurewicz X) [PSpace Y] [LindelofSpace Y] :
    Hurewicz (X × Y) := by
  classical
  apply Hurewicz.of_select
  intro U hu
  choose W F hw hy hs using select_strip h hu
  obtain ⟨D, hd, hc⟩ := LindelofSpace.elim_nhds_subcover W fun y ↦ (hw y).mem_nhds (hy y)
  have : Countable D := hd.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  let I (n : ℕ) := (Finset.range n).preimage e he.injOn
  refine ⟨fun n ↦ (I n).biUnion fun y ↦ F y.val n, fun ⟨x, y⟩ ↦ ?_⟩
  obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp (hc.symm ▸ mem_univ y)
  filter_upwards [hs z x, eventually_gt_atTop (e ⟨z, hz⟩)] with n hn hi
  obtain ⟨j, hj, hj'⟩ := hn y hy
  have hz' : (⟨z, hz⟩ : D) ∈ I n := Finset.mem_preimage.mpr (Finset.mem_range.mpr hi)
  exact ⟨j, Finset.mem_biUnion.mpr ⟨_, hz', hj⟩, hj'⟩

/-- The product result applies in every finite power. -/
theorem OmegaHurewicz.prod_pSpace (h : OmegaHurewicz X) [PSpace Y] [LindelofSpace Y] :
    OmegaHurewicz (X × Y) := by
  intro n
  have : LindelofSpace (Fin n → Y) := PSpace.lindelofSpace_pi (Z := fun _ ↦ Y)
  exact ((h n).prod_pSpace (Y := Fin n → Y)).image (f := fun p i ↦ (p.1 i, p.2 i))
    (continuous_pi fun i ↦ ((continuous_apply i).comp continuous_fst).prodMk
      ((continuous_apply i).comp continuous_snd))
    fun g ↦ ⟨(fun i ↦ (g i).1, fun i ↦ (g i).2), rfl⟩

private theorem strip (h : CountableSubcover .omega X) [PSpace Y]
    {U : Set (Set (X × Y))} (hu : U ∈ omegaCovers (X × Y)) (G : Finset Y) :
    ∃ W : Set Y, IsOpen W ∧ (G : Set Y) ⊆ W ∧
      ∀ F : Finset X, ∃ (V : Set X) (A : U), IsOpen V ∧ (F : Set X) ⊆ V ∧ V ×ˢ W ⊆ A.val := by
  classical
  have hbox (F : Finset X) : ∃ (V : Set X) (W : Set Y) (A : U),
      IsOpen V ∧ IsOpen W ∧ (F : Set X) ⊆ V ∧ (G : Set Y) ⊆ W ∧ V ×ˢ W ⊆ A.val := by
    have hp := F.finite_toSet.prod G.finite_toSet
    obtain ⟨A, ha, hA⟩ := hu.2.finite_subset hp.toFinset
    rw [Finite.coe_toFinset] at hA
    obtain ⟨V, W, hh⟩ := generalized_tube_lemma F.finite_toSet.isCompact G.finite_toSet.isCompact
      (hu.1.isOpen _ ha) hA
    exact ⟨V, W, ⟨A, ha⟩, hh⟩
  choose V W A hv hw hfv hgw hs using hbox
  obtain ⟨D, hd, hc⟩ := h.thin_omega V hv (fun s hs ↦
    ⟨hs.toFinset, by simpa only [Finite.coe_toFinset] using hfv hs.toFinset⟩)
  have : Countable D := hd.to_subtype
  refine ⟨⋂ d : D, W d.val, PSpace.isOpen_iInter _ (fun _ ↦ hw _),
    subset_iInter fun _ ↦ hgw _, fun F ↦ ?_⟩
  obtain ⟨d, hd, hF⟩ := hc F F.finite_toSet
  exact ⟨V d, A d, hv d, hF, fun p hp ↦ hs d ⟨hp.1, mem_iInter.mp hp.2 ⟨d, hd⟩⟩⟩

/-- Multiplication by a P-space with the γ property preserves the γ property. -/
theorem OmegaGamma.prod_pSpace (h : OmegaGamma X) [PSpace Y] (hy : OmegaGamma Y) :
    OmegaGamma (X × Y) := by
  intro U hu
  choose W hw hgw V A hv hfv hs using strip h.omegaRothberger.finite.countable hu
  obtain ⟨g, hg⟩ := hy.eventually_mem W hw fun G ↦ ⟨G, hgw G⟩
  choose f hf using fun n ↦ h.eventually_mem (V (g n)) (hv (g n)) fun F ↦ ⟨F, hfv _ _⟩
  obtain ⟨k, hk⟩ := isEventualSelectionSet_univ_of_omegaGamma h
    (fun n m ↦ V (g n) (f n m)) (fun _ _ ↦ hv _ _) (fun x _ n ↦ hf n x)
  let B (n : ℕ) := A (g n) (f n (k n))
  refine ⟨range fun n ↦ (B n).val, range_subset_iff.mpr fun _ ↦ (B _).property,
    range_mem_gammaCovers_of_eventually _ (fun _ ↦ hu.1.isOpen _ (B _).property)
      (fun n he ↦ hu.1.not_univ (he ▸ (B n).property)) fun ⟨x, y⟩ ↦ ?_⟩
  filter_upwards [hk x (mem_univ x), hg y] with n hx hy
  exact hs _ _ ⟨hx, hy⟩

/-- Multiplication by a P-space with the γ property preserves the δ property. -/
theorem GerlitsNagyDelta.prod_pSpace (h : GerlitsNagyDelta X) [PSpace Y] (hy : OmegaGamma Y) :
    GerlitsNagyDelta (X × Y) := by
  intro U hu L hl hlim
  choose W hw hgw V A hv hfv hs using strip h.omegaLindelof hu
  obtain ⟨g, hg⟩ := hy.eventually_mem W hw fun G ↦ ⟨G, hgw G⟩
  have hex (G : Finset Y) : ∃ B ∈ L, (univ : Set X) ×ˢ W G ⊆ B := by
    by_cases ht : univ ∈ range (V G)
    · obtain ⟨F, he⟩ := ht
      exact ⟨_, hl (A G F).property, he ▸ hs G F⟩
    have ho : range (V G) ∈ omegaCovers X :=
      mem_omegaCovers_of_forall_finset_subset (forall_mem_range.mpr (hv G)) ht
        fun F ↦ ⟨_, mem_range_self F, hfv G F⟩
    refine h _ ho {D | ∃ B ∈ L, D ×ˢ W G ⊆ B} ?_ ?_
    · rintro _ ⟨F, rfl⟩
      exact ⟨_, hl (A G F).property, hs G F⟩
    intro D hd
    choose B hb hB using hd
    refine ⟨_, hlim B hb, fun p hp ↦ ?_⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hp.1
    exact mem_iUnion.mpr ⟨m, mem_iInter.mpr fun i ↦ hB i.val ⟨mem_iInter.mp hm i, hp.2⟩⟩
  choose B hb hB using hex
  have he : (⋃ n : ℕ, ⋂ k : {m : ℕ // n ≤ m}, B (g k.val)) = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hg p.2)
    exact mem_iUnion.mpr ⟨n, mem_iInter.mpr fun k ↦ hB (g k.val) ⟨trivial, hn _ k.property⟩⟩
  exact he ▸ hlim _ (fun n ↦ hb (g n))

end TopologyByExample.SelectionPrinciples
