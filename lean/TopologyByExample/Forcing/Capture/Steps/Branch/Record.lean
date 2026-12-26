/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Interpreted

/-!
# Names for tree records and the tests for entries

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

/-- A name at a prefix which always supplies a tree and guides. -/
structure TreeName (P : ForcingPoset M.carrier) (U : ZFSet.{u}) : Prop extends Name P U where
  /-- The iteration has empty top. -/
  top : P.one = ∅
  /-- The prefix has the countable chain condition. -/
  ccc : HasCCC M.carrier P
  /-- Every prefix generic produces a valid system. -/
  data : ∀ G, ∀ hg : IsGeneric P G,
    Data (M.extend _ hg).carrier (aleph1In M.carrier) (val G U)

/-- Internal test for a name giving a marked condition everywhere. -/
def GoodAt (V : Set ZFSet.{u}) (A l U η a : ZFSet.{u}) :=
  validTest.Forced V A l ∅ a U (check ∅ η) U

/-- Internal test for the label interpretation. -/
def Uses (V : Set ZFSet.{u}) (A l U η c a : ZFSet.{u}) :=
  meansTest.Forced V A l ∅ a U (check ∅ η) c

/-- Definability of the validity test. -/
theorem good_def : Def5 V (GoodAt V) :=
  validTest.forced_term (.var 0) (.var 1) (.const (empty_mem _))
    (.var 4) (.var 2) (check_term (.var 3)) (.var 2)

namespace TreeName

variable (H : TreeName P U)
include H

/-- The tree in the prefix extension. -/
abbrev system (hg : IsGeneric P G) := (H.data _ hg).system

/-- The forcing in the prefix extension. -/
abbrev poset (hg : IsGeneric P G) := (H.data _ hg).poset

/-- The guide at a given index in the prefix extension. -/
abbrev guide (_ : TreeName P U) (_ : IsGeneric P G) (η : ZFSet.{u}) :=
  guideAt (aleph1In M.carrier) (val G U) η

/-- The empty condition belongs to every prefix generic. -/
theorem zero (hg : IsGeneric P G) : (∅ : ZFSet.{u}) ∈ G := H.top ▸ hg.one_mem

/-- Semantic form of the internal validity test. -/
theorem good_iff (hη : η ∈ aleph1In M.carrier) (ha : Name P a) :
    GoodAt M.carrier P.P P.le U η a ↔ ∀ G, ∀ hg : IsGeneric P G,
      Valid (M.extend _ hg).carrier (aleph1In M.carrier) (val G U) η (val G a) := by
  rw [GoodAt, validTest.forced_iff ha H.toName
    (check_name H.top (trans aleph1In_mem hη)) H.toName (H.top ▸ P.one_mem_P)]
  refine forall₂_congr fun G hg ↦ ?_
  change ((∅ : ZFSet.{u}) ∈ G → Valid (M.extend _ hg).carrier
    (aleph1In (M.extend _ hg).carrier) (val G U) (val G (check ∅ η)) (val G a)) ↔ _
  rw [← (H.system hg).height, val_check (H.zero hg), imp_iff_right (H.zero hg)]

/-- A specialized label works everywhere exactly when the name denotes
an admissible interpretation in every generic extension. -/
theorem uses_iff (hη : η ∈ aleph1In M.carrier) (hc : Name P c) (ha : Name P a) :
    Uses M.carrier P.P P.le U η c a ↔ ∀ G, ∀ hg : IsGeneric P G,
      Means (M.extend _ hg).carrier (aleph1In M.carrier) (val G U) η (val G c) (val G a) := by
  rw [Uses, meansTest.forced_iff ha H.toName
    (check_name H.top (trans aleph1In_mem hη)) hc (H.top ▸ P.one_mem_P)]
  refine forall₂_congr fun G hg ↦ ?_
  change ((∅ : ZFSet.{u}) ∈ G → Means (M.extend _ hg).carrier
    (aleph1In (M.extend _ hg).carrier) (val G U) (val G (check ∅ η)) (val G c) (val G a)) ↔ _
  rw [← (H.system hg).height, val_check (H.zero hg), imp_iff_right (H.zero hg)]

/-- Choose a name interpreting any label. -/
theorem interpret (hη : η ∈ aleph1In M.carrier) (hc : Name P c) :
    ∃ a ∈ pool M.carrier P.P, GoodAt M.carrier P.P P.le U η a ∧
      Uses M.carrier P.P P.le U η c a := by
  obtain ⟨a, ha, hh⟩ := meansTest.maximum H.toName
    (check_name H.top (trans aleph1In_mem hη)) hc (by
      intro G hg
      simp only [meansTest, val_check (H.zero hg), ← (H.system hg).height]
      exact (H.data _ hg).means hη _)
  have h (G) (hg : IsGeneric P G) :
      Means (M.extend _ hg).carrier (aleph1In M.carrier) (val G U) η (val G c) (val G a) := by
    simpa only [meansTest, val_check (H.zero hg), ← (H.system hg).height] using hh _ hg
  obtain ⟨b, hb, he⟩ := normalize H.top ha fun _ hg ↦
    ((mem_order (H.system hg).levels).mp (h _ hg).1.1).2.1
  have hn := pool_name H.top hb
  refine ⟨_, hb, (H.good_iff hη hn).mpr ?_, (H.uses_iff hη hc hn).mpr ?_⟩
  · intro G hg
    rw [he _ hg]
    exact (h _ hg).1
  intro G hg
  rw [he _ hg]
  exact h _ hg

/-- A globally valid marked name has a small label generating it. -/
theorem label (ha : Name P a) (h : ∀ G, ∀ hg : IsGeneric P G,
    Valid (M.extend _ hg).carrier (aleph1In M.carrier) (val G U) η (val G a)) :
    ∃ c ∈ labels M.carrier P.P, ∀ G, IsGeneric P G →
      Horizontal (aleph1In M.carrier) (apply (val G U) (aleph1In M.carrier))
        (val G a) (val G c) := by
  obtain ⟨c, hc, hh⟩ := sliceTest.maximum H.toName ha ha (by
    intro G hg
    simp only [sliceTest, ← (H.system hg).height]
    exact horizontal_exists (H.system hg).levels (h _ hg).1)
  have hs (G) (hg : IsGeneric P G) :
      Horizontal (aleph1In M.carrier) (apply (val G U) (aleph1In M.carrier)) (val G a) (val G c) :=
    by simpa only [sliceTest, ← (H.system hg).height] using hh _ hg
  obtain ⟨b, hb, he⟩ := normalize_small H.top H.ccc hc (fun _ hg ↦ (hs _ hg).sub)
    fun _ hg ↦ (hs _ hg).countable (H.system hg).levels.indices (ha.value hg)
  exact ⟨_, hb, fun _ hg ↦ by rw [he _ hg]; exact hs _ hg⟩

end TreeName


end TopologyByExample.Forcing.CaptureBranch
