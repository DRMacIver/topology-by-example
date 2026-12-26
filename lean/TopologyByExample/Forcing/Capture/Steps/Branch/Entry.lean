/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Table
public import TopologyByExample.Forcing.Capture.Iteration.Basic.MixGuide

/-!
# Reading and comparing entries in a tree stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

open CaptureIteration CapturePatterns CaptureVertices
open TreePoset (ctbl ctbl_mem mem_ctbl)
open RandomGuess (checks checks_mem mem_checks)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {Ω π α β γ η ξ k l a b n B C D E F X Y U R S T p q r x y z f m t L J c i j A : ZFSet.{u}}

open CaptureFormula

/-- Keep a marked region where valid, and use an arbitrary valid entry
elsewhere. -/
def preserveTest : Requirement.{u} where
  test := fun V _ R U η p ↦ Valid V (aleph1In V) U η R ∧
    (Valid V (aleph1In V) U η p → R = p)
  uniform := by
    unfold Valid
    uform [Formula.conditions, Formula.marked, Formula.guide, Term.value]

namespace Table

variable (H : Table P U X)
include H

/-- A marked region in any prefix extension may be read with its
specified guide index. -/
theorem tag (hg : IsGeneric P G) (hη : η ∈ aleph1In M.carrier)
    (hp : p ∈ (H.tree.poset hg).P) (hm : Marks (aleph1In M.carrier) (H.tree.guide hg η) p) :
    ∃ ξ ∈ aleph1In M.carrier, val G (apply X (ZFSet.pair η ξ)) = p := by
  obtain ⟨a, ha, han, rfl⟩ := trans (H.tree.poset hg).P_mem hp
  have ha' : Name P a := ⟨ha, han⟩
  obtain ⟨b, hb, hh⟩ := preserveTest.maximum H.tree.toName
    (check_name H.tree.top (trans aleph1In_mem hη)) ha' (by
      intro K hk
      simp only [preserveTest, val_check (H.tree.zero hk), ← (H.tree.system hk).height]
      by_cases h : Valid (M.extend _ hk).carrier (aleph1In M.carrier) (val K U) η (val K a)
      · exact ⟨_, ha'.value hk, h, fun _ ↦ rfl⟩
      exact ⟨_, (H.tree.poset hk).one_mem, (H.tree.data _ hk).top hη, fun h' ↦ (h h').elim⟩)
  have hv (K) (hk : IsGeneric P K) :
      Valid (M.extend _ hk).carrier (aleph1In M.carrier) (val K U) η (val K b) ∧
      (Valid (M.extend _ hk).carrier (aleph1In M.carrier) (val K U) η (val K a) →
        val K b = val K a) := by
    simpa only [preserveTest, val_check (H.tree.zero hk), ← (H.tree.system hk).height] using hh _ hk
  obtain ⟨ξ, hξ, he⟩ := H.global hη hb fun _ hk ↦ (hv _ hk).1
  exact ⟨_, hξ, (he _ hg).trans ((hv _ hg).2 ⟨hp, hm⟩)⟩

/-- Every region in the extension has a tag. -/
theorem entry (hg : IsGeneric P G) (hp : p ∈ (H.tree.poset hg).P) :
    ∃ a ∈ entries M.carrier true, val G (apply X a) = p := by
  obtain ⟨η, hη, hh⟩ := (H.tree.data _ hg).entry hp
  obtain ⟨ξ, hξ, he⟩ := H.tag hg hη hp hh.2
  exact ⟨_, mem_entries.mpr ⟨hη, hξ⟩, he⟩

/-- Comparisons in the row are interpreted as inclusion in every extension. -/
theorem row_iff (hp : p ∈ P.P) (ha : a ∈ entries M.carrier true)
    (hb : b ∈ entries M.carrier true) :
    ZFSet.pair p (ZFSet.pair a b) ∈ row M.carrier P.P P.le X true ↔
      ∀ G, IsGeneric P G → p ∈ G → val G (apply X a) ⊆ val G (apply X b) :=
  (pair_mem_row hp ha hb).trans (sub_iff (H.name ha) (H.name hb) hp)

/-- A true comparison is witnessed in the prefix generic filter. -/
theorem row_truth (hg : IsGeneric P G) (ha : a ∈ entries M.carrier true)
    (hb : b ∈ entries M.carrier true) :
    val G (apply X a) ⊆ val G (apply X b) ↔
      ∃ p ∈ G, ZFSet.pair p (ZFSet.pair a b) ∈ row M.carrier P.P P.le X true :=
  (sub_truth (H.name ha) (H.name hb) hg).trans (exists_congr fun _ ↦ and_congr_right fun hp ↦
    (pair_mem_row (hg.subset hp) ha hb).symm)

/-- Intersection at a fixed index is represented by one tag. -/
theorem meet (hn : n ∈ aleph1In M.carrier) (hξ : ξ ∈ aleph1In M.carrier)
    (hη : η ∈ aleph1In M.carrier) : ∃ ζ ∈ aleph1In M.carrier,
      ∀ G, IsGeneric P G → val G (apply X (ZFSet.pair n ζ)) =
        val G (apply X (ZFSet.pair n ξ)) ∩ val G (apply X (ZFSet.pair n η)) := by
  obtain ⟨a, ha, he⟩ := name_intersection
    (H.name (mem_entries.mpr ⟨hn, hξ⟩)) (H.name (mem_entries.mpr ⟨hn, hη⟩))
  obtain ⟨ζ, hζ, hh⟩ := H.global hn ha (by
    intro G hg
    rw [he _ hg]
    exact (H.tree.data _ hg).inter hn (H.valid hg hn hξ) (H.valid hg hn hη))
  exact ⟨_, hζ, fun _ hg ↦ (hh _ hg).trans (he _ hg)⟩

omit H in
/-- The row induced by a valid table satisfies all iteration laws. -/
theorem law {C : Plan M.carrier true} (I : C.Iter f j) (H : Table I.poset U X)
    (he : apply f j = row M.carrier I.poset.P I.poset.le X true) : C.Law f j :=
  I.law_of_table he (fun _ ha ↦ H.name ha) (fun _ _ _ hn hξ hη ↦ H.meet hn hξ hη)

end Table


end TopologyByExample.Forcing.CaptureBranch
