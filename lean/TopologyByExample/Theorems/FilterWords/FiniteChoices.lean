/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Stars
import all TopologyByExample.Theorems.CoverGames

/-!
# Finite selections on the first level

The filter criterion for countable fan tightness on a tree is
necessary as well as sufficient. A sequence of subsets of the
first level tests necessity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- The child map is injective. -/
theorem ext_injective (s : Tree F) : Injective (fun a ↦ ext a s) :=
  fun _ _ he ↦ (List.cons.inj he).1

/-- A node is approached by a set of its children exactly when
the corresponding set of labels is positive. -/
theorem closure_children (s : Tree F) (A : Set ι) :
    s ∈ closure ((fun a ↦ ext a s) '' A) ↔ ∃ᶠ a in F, a ∈ A := by
  have hn : s ∉ (fun a ↦ ext a s) '' A := by
    rintro ⟨a,-,he⟩
    exact Nat.succ_ne_self (List.length s) (congrArg (fun t : Tree F ↦ List.length t) he)
  rw [mem_closure_iff_frequently hn]
  constructor
  · intro h
    refine h.mono ?_
    rintro a ⟨_,⟨b,hb,rfl⟩,ha⟩
    exact eq_of_mem_cone_ext (self_mem_cone _) ha ▸ hb
  exact fun h ↦ h.mono fun a ha ↦ ⟨_,mem_image_of_mem _ ha,self_mem_cone _⟩

/-- Countable fan tightness on the tree is equivalent to finite
selections with positive union from any sequence of positive sets. -/
theorem fan_iff : FanTightness .fin (Tree F) ↔
    ∀ A : ℕ → Set ι, (∀ n, ∃ᶠ a in F, a ∈ A n) →
      ∃ B : ℕ → Set ι, (∀ n, B n ⊆ A n) ∧ (∀ n, (B n).Finite) ∧
        ∃ᶠ a in F, a ∈ ⋃ n, B n := by
  constructor
  · intro hf A ha
    let s : Tree F := []
    let f (a : ι) := ext a s
    obtain ⟨V,hv,hfin,hc⟩ := hf.out s (fun n ↦ f '' A n) fun n ↦
      (closure_children s (A n)).mpr (ha n)
    refine ⟨fun n ↦ f ⁻¹' V n,fun n _ h ↦ (ext_injective s).mem_set_image.mp (hv n h),
      fun n ↦ (show (V n).Finite from hfin n).preimage (ext_injective s).injOn,
      (closure_children s _).mp (closure_mono ?_ hc)⟩
    intro t ht
    obtain ⟨n,hn⟩ := mem_iUnion.mp ht
    obtain ⟨a,-,rfl⟩ := hv n hn
    exact ⟨a,mem_iUnion.mpr ⟨n,hn⟩,rfl⟩
  intro hf
  refine fanTightness fun A ha ↦ ?_
  obtain ⟨B,hb,hn,hc⟩ := hf A ha
  refine ⟨fun n ↦ (hn n).toFinset,fun n ↦ ?_,?_⟩
  · simpa using hb n
  simpa using hc

/-- The product ideal admits no such finite selections. The sets of
labels on rows numbered at least `n` are large but finite choices
from them leave every row finite. -/
theorem product_not_fan : ¬ FanTightness .fin ProductTree := by
  intro hf
  let A (n : ℕ) := {p : ℕ × ℕ | n ≤ p.1}
  have ha (n) : A n ∈ productFilter := mem_productFilter.mpr
    ((eventually_ge_atTop n).mono fun _ h ↦ Eventually.of_forall fun _ ↦ h)
  obtain ⟨B,hb,hn,hp⟩ := fan_iff.mp hf A fun n ↦ (show ∀ᶠ a in productFilter,
    a ∈ A n from ha n).frequently
  refine hp (mem_productFilter.mpr (Eventually.of_forall fun a ↦ ?_))
  obtain ⟨m,hm⟩ := (((finite_Iic a).biUnion fun n _ ↦ hn n).image Prod.snd).bddAbove
  filter_upwards [eventually_gt_atTop m] with b hb' h
  obtain ⟨n,hh⟩ := mem_iUnion.mp h
  exact hb'.not_ge (hm ⟨(a,b),mem_iUnion₂.mpr ⟨n,hb n hh,hh⟩,rfl⟩)

end TopologyByExample.FilterTree
