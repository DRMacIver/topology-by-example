/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Stars.Rows
public import TopologyByExample.Theorems.Transversal.Embedding
import TopologyByExample.Theorems.InfinitePairs
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Preserving convergence by testing antichains

Use the same tree with a coarser topology. Allow the root to omit
finitely many antichains with distinct parents. Each such antichain
meets a star or path in at most one point. Two applications of Ramsey's
theorem find an infinite such antichain in every set which fails to
converge in the original topology. Thus the change of topology preserves
the converging sets and the failure of the partial transversal dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Alpha.TransversalStars.Coarse

/-- An antichain of edges with distinct parents. -/
def Test (T : Set Point) : Prop :=
  ∀ x y : Point, x ∈ T → y ∈ T → x ≠ root ∧
    (x ≠ y → ¬(x <:+ y ∨ y <:+ x) ∧ List.tail x ≠ List.tail y)

variable {T G A : Set Point}

/-- The root is never an edge of a test. -/
theorem Test.notMem (h : Test T) : root ∉ T := fun hr ↦ (h _ _ hr hr).1 rfl

/-- Every edge on its own is a test. -/
theorem test_singleton {x : Point} (hx : x ≠ root) : Test {x} := by
  rintro _ _ rfl rfl
  exact ⟨hx, fun hn ↦ (hn rfl).elim⟩

/-- A test meets each generator in at most one point. -/
theorem Test.subsingleton_inter (h : Test T) (hg : Generator G) : (G ∩ T).Subsingleton := by
  intro x hx y hy
  by_contra hn
  obtain ⟨hc, ht⟩ := (h x y hx.2 hy.2).2 hn
  exact hg.elim (fun g ↦ hc (g x y hx.1 hy.1)) fun g ↦ ht (g x y hx.1 hy.1)

/-- A set outside the convergence ideal contains an infinite test. -/
theorem infinite_test (h : ¬Covered A) : ∃ S ⊆ A, S.Infinite ∧ Test S := by
  obtain ⟨T, ha, hi, hr, hf⟩ := escape h
  obtain ⟨U, hu, hiu, hc | hc⟩ := infinite_pairwise_or_pairwise_not
    (R := fun x y ↦ x <:+ y ∨ y <:+ x) hi fun _ _ h ↦ h.symm
  · have hg : Chain U := by
      intro x y hx hy
      rcases eq_or_ne x y with rfl | hn
      · exact .inl (List.suffix_refl _)
      exact hc hx hy hn
    exact (hiu ((hf U (.inl hg)).subset (subset_inter Subset.rfl hu))).elim
  obtain ⟨S, hs, his, ht | ht⟩ := infinite_pairwise_or_pairwise_not
    (R := fun x y ↦ List.tail x = List.tail y) hiu fun _ _ h ↦ h.symm
  · have hg : SameTail S := by
      intro x y hx hy
      rcases eq_or_ne x y with rfl | hn
      · rfl
      exact ht hx hy hn
    exact (his ((hf S (.inr hg)).subset (subset_inter Subset.rfl (hs.trans hu)))).elim
  refine ⟨S, hs.trans (hu.trans ha), his, fun x y hx hy ↦ ⟨?_, ?_⟩⟩
  · exact fun he ↦ hr (he ▸ hu (hs hx))
  exact fun hn ↦ ⟨hc (hs hx) (hs hy) hn, ht hx hy hn⟩

/-- The same countable set of words with the antichain topology. -/
def Loose := Point

/-- The distinguished point in the coarser topology. -/
def apex : Loose := root

/-- The identity on words from the original space to the coarser space. -/
def shift : Point ≃ Loose := Equiv.refl _

instance : Countable Loose := inferInstanceAs (Countable Point)
instance : Infinite Loose := inferInstanceAs (Infinite Point)

/-- Only a finite union of tests may be omitted at the apex. -/
instance : TopologicalSpace Loose where
  IsOpen U := apex ∈ U → FinitelyCovered Test (Uᶜ : Set Loose)
  isOpen_univ := by
    intro _
    rw [compl_univ]
    exact finitelyCovered_empty _
  isOpen_inter U V hu hv := by
    intro hr
    rw [compl_inter]
    exact (hu hr.1).union (hv hr.2)
  isOpen_sUnion S hs := by
    rintro ⟨U, hu, hr⟩
    exact (hs U hu hr).mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu))

/-- Removing a single test leaves an open neighbourhood of the apex. -/
theorem Test.open_compl (h : Test T) : IsOpen ((show Set Loose from T)ᶜ) := by
  intro _
  rw [compl_compl]
  exact finitelyCovered_self h

/-- The edge points remain isolated. -/
theorem isolated (y : Loose) (hy : y ≠ apex) : IsOpen ({y} : Set Loose) :=
  fun he ↦ (hy (Eq.symm he)).elim

instance : T2Space Loose := by
  have co (x : Loose) : IsOpen ({x}ᶜ : Set Loose) := by
    by_cases hx : x = apex
    · exact fun h ↦ (h hx.symm).elim
    exact (test_singleton hx).open_compl
  constructor
  intro x y h
  by_cases hx : x = apex
  · exact ⟨{y}ᶜ, {y}, co y, isolated y (fun he ↦ h (hx.trans he.symm)),
      h, rfl, disjoint_compl_left⟩
  exact ⟨{x}, {x}ᶜ, isolated x hx, co x, rfl, h.symm, disjoint_compl_right⟩

/-- Every open set is open in the original topology. -/
theorem open_original {U : Set Loose} (ho : IsOpen U) : IsOpen (show Set Point from U) := by
  intro hr G hg
  obtain ⟨F, hf, ht, hs⟩ := ho hr
  refine (hf.biUnion (t := fun T ↦ G ∩ T) fun T hT ↦
    ((ht T hT).subsingleton_inter hg).finite).subset ?_
  rintro x ⟨hx, hx'⟩
  obtain ⟨T, hT, hm⟩ := hs hx'
  exact mem_iUnion₂.mpr ⟨T, hT, hx, hm⟩

/-- The natural identification of the words is continuous in this direction. -/
theorem continuous_shift : Continuous shift :=
  continuous_def.mpr fun _ hu ↦ open_original hu

/-- The apex is still nonisolated. -/
theorem not_isOpen_apex : ¬IsOpen ({apex} : Set Loose) :=
  fun h ↦ not_isOpen_root (open_original h)

instance : AlmostDiscreteSpace Loose := ⟨apex, not_isOpen_apex, isolated⟩

/-- The new topology has exactly the original convergent sets at the apex. -/
theorem converges_iff (B : Set Loose) :
    Converges apex B ↔ Converges root (show Set Point from B) := by
  constructor
  · intro h
    apply (TransversalStars.converges_iff _).mpr
    by_contra hn
    obtain ⟨S, hs, hi, ht⟩ := infinite_test hn
    exact hi ((h _ (ht.open_compl.mem_nhds ht.notMem)).subset
      fun _ hx ↦ ⟨hs hx, fun hm ↦ hm hx⟩)
  intro h U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact (h _ ((open_original ho).mem_nhds hx)).subset (sdiff_subset_sdiff_right hv)

/-- The shift preserves and reflects convergence. -/
theorem converges_shift (A : Set Point) :
    Converges apex (shift '' A) ↔ Converges root A := by
  rw [converges_iff]
  exact (congrArg (Converges root) (show shift '' A = (show Set Loose from A) from
    image_id _)).to_iff

/-- The partial dichotomy still fails at the apex. -/
theorem not_partialAt : ¬PartialAt apex :=
  fun h ↦ TransversalStars.not_partialAt (h.restrict shift.injective converges_shift)

/-- The α₄ condition still fails at the apex. -/
theorem not_selects_four : ¬Selects .four apex :=
  fun h ↦ TransversalStars.not_selects_four (h.restrict shift.injective converges_shift)

/-- The coarser space fails the partial transversal dichotomy. -/
theorem not_partial : ¬PartialTransversalDichotomy Loose := fun h ↦ not_partialAt (h.out apex)

/-- The coarser space fails α₄. -/
theorem not_four : ¬Space .four Loose := fun h ↦ not_selects_four (h.out apex)

end TopologyByExample.Alpha.TransversalStars.Coarse
