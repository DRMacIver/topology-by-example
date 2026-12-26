/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.Cichon
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import all TopologyByExample.Theorems.CoverGames

/-!
# A Menger space with uncountable spread from a Luzin set

Let `L` be a Luzin set in the Baire space and `Q` a countable dense set. Take the subspace `Q ∪ L`
and make the points outside `Q` isolated. The diagonal remains a `G_δ`-set, and there is an
uncountable discrete subspace. Every open set that contains `Q` has a countable complement. So the
space is Rothberger, hence Menger: half of the covers are used for the points of `Q`, and the others
for the countably many remaining points.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.LuzinSpread

/-- The points of `Q ∪ L`. -/
private structure Pt {Y : Type} (Q L : Set Y) : Type where
  /-- The underlying point. -/
  val : Y
  /-- It belongs to one of the two sets. -/
  mem : val ∈ Q ∪ L

variable {Y : Type} {Q L : Set Y}

private theorem Pt.ext' {x y : Pt Q L} (h : x.val = y.val) : x = y := by
  cases x; cases y; congr

variable [TopologicalSpace Y]

/-- The points outside `Q` are isolated. -/
private instance : TopologicalSpace (Pt Q L) where
  IsOpen s := ∀ x ∈ s, x.val ∈ Q → ∃ U : Set Y, IsOpen U ∧ x.val ∈ U ∧ Pt.val ⁻¹' U ⊆ s
  isOpen_univ _ _ _ := ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  isOpen_inter s t hs ht x hx hb := by
    obtain ⟨U, hU, hxU, hUs⟩ := hs x hx.1 hb
    obtain ⟨V, hV, hxV, hVt⟩ := ht x hx.2 hb
    exact ⟨U ∩ V, hU.inter hV, ⟨hxU, hxV⟩, fun y hy ↦ ⟨hUs hy.1, hVt hy.2⟩⟩
  isOpen_sUnion S hS _ hx hb := by
    obtain ⟨s, hsS, hxs⟩ := mem_sUnion.1 hx
    obtain ⟨U, hU, hxU, hUs⟩ := hS s hsS _ hxs hb
    exact ⟨U, hU, hxU, hUs.trans (subset_sUnion_of_mem hsS)⟩

private theorem continuous_val : Continuous (Pt.val : Pt Q L → Y) :=
  ⟨fun U hU _ hx _ ↦ ⟨U, hU, hx, subset_rfl⟩⟩

private theorem isGδ_diagonal (h : IsGδ (diagonal Y)) : IsGδ (diagonal (Pt Q L)) := by
  convert h.preimage (continuous_val.prodMap continuous_val) using 1
  ext ⟨x, y⟩
  exact ⟨fun h ↦ congrArg Pt.val h, fun h ↦ Pt.ext' h⟩

private theorem not_countableSpread (hQ : Q.Countable) (hL : ¬ L.Countable) :
    ¬ CountableSpread (Pt Q L) := by
  intro h
  have hd : IsDiscrete (Pt.val ⁻¹' Qᶜ : Set (Pt Q L)) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ⟨{x}, fun y hy hn ↦ ?_, ?_⟩
    · rw [mem_singleton_iff.mp hy] at hn
      exact (hx hn).elim
    · exact inter_eq_left.mpr (singleton_subset_iff.mpr hx)
  have hi := ((h.out _ hd).image Pt.val).union hQ
  refine hL (hi.mono fun r hr ↦ ?_)
  by_cases hrQ : r ∈ Q
  · exact Or.inr hrQ
  · exact Or.inl (mem_image_of_mem Pt.val
      (show (⟨r, Or.inr hr⟩ : Pt Q L) ∈ Pt.val ⁻¹' Qᶜ from hrQ))

/-- An open set containing the dense countable part has countable complement. -/
private theorem countable_compl (hd : Dense Q) (hL : ∀ M : Set Y, IsMeagre M → (L ∩ M).Countable)
    {O : Set (Pt Q L)} (hO : IsOpen O) (hQO : ∀ x : Pt Q L, x.val ∈ Q → x ∈ O) :
    Oᶜ.Countable := by
  choose! V hV hxV hVO using fun (x : Pt Q L) (hx : x.val ∈ Q) ↦ hO x (hQO x hx) hx
  let W : Set Y := ⋃ x : {x : Pt Q L // x.val ∈ Q}, V x.val
  have hW : IsOpen W := isOpen_iUnion fun x ↦ hV _ x.property
  have hQW : Q ⊆ W := fun y hy ↦
    mem_iUnion.mpr ⟨⟨⟨y, Or.inl hy⟩, hy⟩, hxV ⟨y, Or.inl hy⟩ hy⟩
  have hn : IsNowhereDense Wᶜ := (hW.isClosed_compl.isNowhereDense_iff).mpr
    (interior_eq_empty_iff_dense_compl.mpr (by rw [compl_compl]; exact hd.mono hQW))
  refine ((hL _ hn.isMeagre).preimage (f := Pt.val) fun x y h ↦ Pt.ext' h).mono fun x hx ↦ ?_
  have hxQ : x.val ∉ Q := fun h ↦ hx (hQO x h)
  refine ⟨x.mem.resolve_left hxQ, fun h ↦ ?_⟩
  obtain ⟨z, hz⟩ := mem_iUnion.mp h
  exact hx (hVO z.val z.property hz)

private theorem wins (hQ : Q.Countable) (hd : Dense Q)
    (hL : ∀ M : Set Y, IsMeagre M → (L ∩ M).Countable) :
    CoverGames.Wins .point .one .sequence (Pt Q L) := by
  classical
  have key (U : ℕ → Set (Set (Pt Q L))) (hU : ∀ n, CoverGames.Legal .point (U n)) :
      ∃ s : ℕ → Set (Pt Q L), (∀ n, s n ∈ U n) ∧ ∀ x, ∃ n, x ∈ s n := by
    have hcov (n : ℕ) (x : Pt Q L) : ∃ u ∈ U n, x ∈ u :=
      let ⟨u, hu, h⟩ := (hU n).2.2.2 {x} ⟨x, rfl⟩
      ⟨u, hu, h rfl⟩
    -- a countable set of points can be covered by using one parity class of the covers
    have cover (R : Set (Pt Q L)) (hR : R.Countable) (i : ℕ) :
        ∃ s : ℕ → Set (Pt Q L), (∀ n, s n ∈ U (2 * n + i)) ∧ ∀ x ∈ R, ∃ n, x ∈ s n := by
      rcases R.eq_empty_or_nonempty with rfl | hne
      · exact ⟨fun n ↦ (hU (2 * n + i)).1.some, fun n ↦ (hU _).1.some_mem, fun _ h ↦ h.elim⟩
      · obtain ⟨r, rfl⟩ := hR.exists_eq_range hne
        choose s hs hrs using fun n ↦ hcov (2 * n + i) (r n)
        refine ⟨s, hs, ?_⟩
        rintro _ ⟨n, rfl⟩
        exact ⟨n, hrs n⟩
    obtain ⟨s, hs, hsQ⟩ := cover (Pt.val ⁻¹' Q) (hQ.preimage fun x y h ↦ Pt.ext' h) 0
    have hO : IsOpen (⋃ n, s n) := isOpen_iUnion fun n ↦ (hU _).2.1 _ (hs n)
    obtain ⟨t, ht, htR⟩ := cover _ (countable_compl hd hL hO fun x hx ↦
      mem_iUnion.mpr (hsQ x hx)) 1
    refine ⟨fun n ↦ if n % 2 = 0 then s (n / 2) else t (n / 2), fun n ↦ ?_, fun x ↦ ?_⟩
    · dsimp only
      split_ifs with h
      · have := hs (n / 2)
        rwa [show 2 * (n / 2) + 0 = n by omega] at this
      · have := ht (n / 2)
        rwa [show 2 * (n / 2) + 1 = n by omega] at this
    · by_cases hx : x ∈ ⋃ n, s n
      · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
        exact ⟨2 * n, by simpa using hn⟩
      · obtain ⟨n, hn⟩ := htR x hx
        refine ⟨2 * n + 1, ?_⟩
        dsimp only
        rw [ite_eq_right (by omega), show (2 * n + 1) / 2 = n by omega]
        exact hn
  refine ⟨fun U n ↦ if h : ∀ n, CoverGames.Legal .point (U n) then {(key U h).choose n} else ∅,
    fun U V n h ↦ ?_, fun U hU ↦ ⟨fun n ↦ ?_, ?_⟩⟩
  · rw [show U = V from funext fun i ↦ h i trivial]
  · dsimp only
    rw [dite_eq_left hU]
    exact ⟨singleton_subset_iff.mpr ((key U hU).choose_spec.1 n), _, rfl⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := (key U hU).choose_spec.2 x
    refine ⟨_, mem_iUnion.mpr ⟨n, ?_⟩, singleton_subset_iff.mpr hn⟩
    dsimp only
    rw [dite_eq_left hU]
    exact mem_singleton _

/-- The existence of a Luzin set is consistent. -/
def hypothesisConsistent : Forcing.ConsistentWithZFC SetTheory.ExistsLuzinSet :=
  Forcing.existsLuzinSetIndependentOfZFC.toConsistentWithZFC

/-- If there is a Luzin set, then TBE-OP-11355 holds. -/
theorem op11355 (h : SetTheory.ExistsLuzinSet) : FrontierMined.RankedTriple0469 := by
  obtain ⟨L, hL, hM⟩ := h
  obtain ⟨Q, hQ, hd⟩ := TopologicalSpace.exists_countable_dense (ℕ → ℕ)
  exact ⟨Pt Q L, inferInstance, not_countableSpread hQ hL,
    isGδ_diagonal isClosed_diagonal.isGδ, (wins hQ hd hM).finite⟩

end TopologyByExample.OpenProblems.Resolved.LuzinSpread
