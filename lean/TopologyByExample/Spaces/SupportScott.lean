/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SupportScottTopology
public import TopologyByExample.Spaces.SupportScottProfiles

/-!
# Coherent Scott dcpos which fail well-filteredness

Each directed set without a greatest element is cofinal with a chain of batch
labels. The root is an upper bound and lies in the closure, so it is the supremum.
Conversely, a failure of openness at a point would give a sequence outside the
set and hence a batch converging to that point. The resulting chain witnesses
failure of Scott openness.

The theorem `eight` gives all eight combinations of compactness, the Baire property
and second countability in this part of the domain theory study.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.SupportScott

open TopologyByExample.SupportScott.Tree Set Filter

private theorem order_iff {x y : Point} : SpecLE x y ↔ y.val ∈ supp x.val :=
  specLE_iff_specializes.trans spec_iff

private theorem root_mem (p : Tree) (z : ℕ → Tree) (n : ℕ) : p ∈ supp (batch p z n) := by
  rw [supp]
  exact .inl (.inl (mem_supp _))

private theorem root_closure {D : Set Point} (p : Point) (z : ℕ → Tree)
    (hz : ∀ n, ∀ᶠ j in atTop, Below n (z j) p.val)
    (hD : ∀ n, ∃ j ≥ n, batch p.val z j ∈ Subtype.val '' D) : p ∈ closure D := by
  rw [mem_closure_iff]
  intro U hU hp
  obtain ⟨k, hk⟩ := (isOpen_iff U).1 hU p hp
  obtain ⟨n, hn⟩ := eventually_atTop.1 (batch_limit hz (k + 1))
  obtain ⟨j, hj, d, hd, e⟩ := hD n
  exact ⟨d, hk d (by rw [e]; exact below_of_eq (hn _ hj)), hd⟩

private theorem lub_of_closure {D : Set Point} {p : Point} (hp : p ∈ closure D)
    (hub : ∀ d ∈ D, SpecLE d p) : IsSpecLUB D p :=
  ⟨hub, fun _ h => closure_minimal (fun d hd => h d hd) isClosed_closure hp⟩

instance : DSpace Point where
  t0 := inferInstance
  exists_lub_and_mem_closure D hne hd := by
    have hdir : ∀ x ∈ Subtype.val '' D, ∀ y ∈ Subtype.val '' D,
        ∃ w ∈ Subtype.val '' D, w ∈ supp x ∧ w ∈ supp y := by
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      obtain ⟨w, hw, hwx, hwy⟩ := hd x hx y hy
      exact ⟨_, mem_image_of_mem _ hw, order_iff.1 hwx, order_iff.1 hwy⟩
    rcases dichotomy _ (hne.image Subtype.val) hdir with ⟨_, ⟨w, hw, rfl⟩, hg⟩ | ⟨p, z, hg⟩
    · refine ⟨w, lub_of_closure (subset_closure hw) ?_, subset_closure hw⟩
      exact fun x hx => order_iff.2 (hg _ (mem_image_of_mem _ hx))
    obtain ⟨a, ha⟩ := hne
    have cofinal (n : ℕ) : ∃ j ≥ n, batch p z j ∈ Subtype.val '' D := by
      obtain ⟨j, hj, h, _⟩ := hg _ (mem_image_of_mem _ ha) n
      exact ⟨j, hj, h⟩
    obtain ⟨j, _, d, _, e⟩ := cofinal 0
    have good := d.property.1
    rw [e, Good] at good
    let q : Point := ⟨p, good.1⟩
    have hq : q ∈ closure D := root_closure q z good.2.2 cofinal
    refine ⟨q, lub_of_closure hq ?_, hq⟩
    intro x hx
    obtain ⟨i, _, _, hi⟩ := hg _ (mem_image_of_mem _ hx) 0
    exact order_iff.2 (supp_sub hi (root_mem p z i))

private theorem open_of_scott {U : Set Point} (h : IsScottOpenSpec U) : IsOpen U := by
  refine (isOpen_iff U).2 ?_
  intro p hp
  by_contra hn
  push Not at hn
  choose y hy using hn
  let z (j : ℕ) := (y j).val
  have hz (n : ℕ) : ∀ᶠ j in atTop, Below n (z j) p.val :=
    (eventually_ge_atTop n).mono fun j hj => below_mono hj (hy j).1
  let g (i : ℕ) : Point := ⟨batch p.val z i,
    by rw [Good]; exact ⟨p.property, fun j => (y j).property, hz⟩, by simp⟩
  have hd : DirectedOn SpecLE (range g) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact ⟨_, mem_range_self (f := g) (max i j),
      order_iff.2 (supp_tail _ _ (le_max_left _ _) (mem_supp _)),
      order_iff.2 (supp_tail _ _ (le_max_right _ _) (mem_supp _))⟩
  have hc : p ∈ closure (range g) :=
    root_closure p z hz fun n => ⟨n, le_rfl, g n, mem_range_self n, rfl⟩
  have hl : IsSpecLUB (range g) p := by
    apply lub_of_closure hc
    rintro _ ⟨i, rfl⟩
    exact order_iff.2 (root_mem _ _ _)
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := h.2 _ (range_nonempty g) hd p hl hp
  apply (hy i).2
  apply isSaturated_iff_forall_specLE.1 h.1 _ hi
  apply order_iff.2
  change z i ∈ supp (batch p.val z i)
  rw [supp]
  exact .inl (.inr (mem_iUnion₂.mpr ⟨i, le_rfl, mem_supp _⟩))

instance : ScottTopologySpace Point where
  isOpen_iff_isScottOpenSpec U := by
    refine ⟨fun h => ⟨IsOpen.isSaturated h, ?_⟩, open_of_scott⟩
    intro D hne hd p hl hp
    obtain ⟨q, hq, hc⟩ := DSpace.exists_lub_and_mem_closure D hne hd
    obtain rfl := hl.eq hq
    exact inter_comm U D ▸ mem_closure_iff.1 hc U h hp

/-- All eight coherent, first-countable, non-core-compact profiles with the Scott
topology of a dcpo and failure of well-filteredness are realised. -/
theorem eight (compact baire secondCountable : Prop) :
    ExampleWith compact baire secondCountable :=
  profiles not_wellFiltered not_baire _ _ _

end TopologyByExample.SupportScott
