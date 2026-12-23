/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.TinyBundle002
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.OmegaSelectionPowers

/-!
# Selection principles and countable deletions

Let `X` be second countable and allow countable sets to be deleted from its open sets. The new
topology is Rothberger if the old one is. If `X` is also T₁, then the same is true for the
ω-Menger and ω-Rothberger properties. For the latter, close a countable set `E` under the
deletions belonging to suitable countable subcovers. A finite set is then captured by treating its
trace on `E` in advance and the rest with the selection property of `X`.

If meagre subsets of `X` are countable and nonempty open subsets are not, then the new topology is
Baire.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open CoverGames SelectionPrinciples

variable {X : Type} [TopologicalSpace X] [SecondCountableTopology X]

/-- An open set of the refinement differs from an open set of the original topology by a countable
set. -/
theorem exists_open_diff {U : Set (CountableDeletion X)} (hU : IsOpen U) :
    ∃ V : Set X, IsOpen V ∧ U ⊆ out ⁻¹' V ∧ (out ⁻¹' V \ U).Countable := by
  let T : Set (Set X) := {V | IsOpen V ∧ (out ⁻¹' V \ U).Countable}
  obtain ⟨S, hS, hST, hSU⟩ := isOpen_sUnion_countable T fun V hV ↦ hV.1
  refine ⟨⋃₀ T, isOpen_sUnion fun V hV ↦ hV.1, fun x hx ↦ ?_,
    (hS.biUnion fun V hV ↦ (hST hV).2).mono fun x hx ↦ ?_⟩
  · obtain ⟨V, hV, hxV, C, hC, hVC⟩ := hU x hx
    exact ⟨V, ⟨hV, (hC.preimage (f := out) fun _ _ h ↦ h).mono fun y hy ↦
      by_contra fun hyC ↦ hy.2 (hVC y hy.1 hyC)⟩, hxV⟩
  · obtain ⟨V, hV, hxV⟩ := (hSU ▸ hx.1 : out x ∈ ⋃₀ S)
    exact mem_iUnion₂.mpr ⟨V, hV, hxV, hx.2⟩

/-- Countable deletions preserve the Rothberger property. -/
theorem rothberger (h : Wins .point .one .sequence X) :
    Wins .point .one .sequence (CountableDeletion X) := by
  classical
  rcases isEmpty_or_nonempty (CountableDeletion X) with he | he
  · refine of_choices fun U hU ↦ ?_
    choose u hu using fun n ↦ (hU n).1
    exact ⟨u, hu, fun x ↦ (he.false x).elim⟩
  refine of_choices fun U hU ↦ ?_
  choose! V hV hUV hC using fun (u : Set (CountableDeletion X)) (hu : IsOpen u) ↦
    exists_open_diff hu
  obtain ⟨F, -, hF⟩ := h.out
  obtain ⟨hs, hc⟩ := hF (fun n ↦ V '' U (2 * n)) fun n ↦
    ⟨(hU _).1.image V, by rintro _ ⟨u, hu, rfl⟩; exact hV u ((hU _).2.1 u hu),
      fun h ↦ (h rfl).elim, by
        rintro _ ⟨x, rfl⟩
        obtain ⟨u, hu, hx⟩ := (hU (2 * n)).2.2.2 {mk x} ⟨mk x, rfl⟩
        exact ⟨V u, mem_image_of_mem V hu, singleton_subset_iff.mpr
          (hUV u ((hU _).2.1 u hu) (singleton_subset_iff.mp hx))⟩⟩
  choose v hv using fun n ↦ (hs n).2
  have hvm (n : ℕ) : v n ∈ V '' U (2 * n) := (hs n).1 (hv n ▸ mem_singleton _)
  choose f hf hfv using hvm
  -- the points missed by the first selection
  let R : Set (CountableDeletion X) := ⋃ n, out ⁻¹' V (f n) \ f n
  have hR : R.Countable := countable_iUnion fun n ↦ hC _ ((hU _).2.1 _ (hf n))
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp hR
  choose e he hge using fun n ↦ (hU (2 * n + 1)).2.2.2 {g n} ⟨g n, rfl⟩
  refine ⟨fun n ↦ if n % 2 = 0 then f (n / 2) else e (n / 2), fun n ↦ ?_, fun x ↦ ?_⟩
  · dsimp only
    split_ifs with h
    · convert hf (n / 2) using 2; omega
    · convert he (n / 2) using 2; omega
  obtain ⟨w, hw, hx⟩ := hc {out x} ⟨out x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  rw [hv n, mem_singleton_iff] at hn
  have hxV : out x ∈ V (f n) := by
    rw [hfv n, ← hn]
    exact singleton_subset_iff.mp hx
  by_cases hxf : x ∈ f n
  · exact ⟨2 * n, by simpa using hxf⟩
  · obtain ⟨m, rfl⟩ := hg (mem_iUnion.mpr ⟨n, hxV, hxf⟩)
    refine ⟨2 * m + 1, ?_⟩
    dsimp only
    rw [ite_eq_right (by omega), show (2 * m + 1) / 2 = m by omega]
    exact singleton_subset_iff.mp (hge m)

/-- Countable deletions preserve ω-selection principles in T₁ spaces. -/
theorem omega_selection [T1Space X] {r : Size} (h : Wins .omega r .sequence X) :
    Wins .omega r .sequence (CountableDeletion X) := by
  classical
  refine of_responses fun U hU ↦ ?_
  -- enlarge each member to a proper open set of the original topology
  have hV (u : Set (CountableDeletion X)) (hu : IsOpen u ∧ u ≠ univ) :
      ∃ V : Set X, IsOpen V ∧ V ≠ univ ∧ u ⊆ out ⁻¹' V ∧ (out ⁻¹' V \ u).Countable := by
    obtain ⟨V, hV, hs, hc⟩ := exists_open_diff hu.1
    obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem u).mp hu.2
    refine ⟨V \ {out x}, hV.sdiff isClosed_singleton, fun he ↦ ?_, fun y hy ↦ ⟨hs hy, ?_⟩, ?_⟩
    · exact (he.symm ▸ mem_univ (out x) : out x ∈ V \ {out x}).2 rfl
    · rintro (rfl : y = x)
      exact hx hy
    · refine hc.mono ?_
      rintro y ⟨⟨hy, -⟩, hyu⟩
      exact ⟨hy, hyu⟩
  choose! V hVo hVu hUV hC using hV
  have hU' (n : ℕ) (u) (hu : u ∈ U n) : IsOpen u ∧ u ≠ univ :=
    ⟨(hU n).2.1 u hu, fun he ↦ (hU n).2.2.1 (by simp) (he ▸ hu)⟩
  -- a countable subcover for the members containing a given finite set
  have hW (n : ℕ) (A : Finset (CountableDeletion X)) :
      ∃ W : ℕ → Set (CountableDeletion X), (∀ j, W j ∈ U n ∧ ↑A ⊆ W j) ∧
        ∀ s : Finset X, ∃ j, ↑s ⊆ V (W j) := by
    have hl : Legal .omega (V '' {u ∈ U n | ↑A ⊆ u}) := by
      refine ⟨?_, ?_, fun _ ↦ ?_, fun s hs ↦ ?_⟩
      · obtain ⟨u, hu, hs⟩ := (hU n).2.2.2 A A.finite_toSet
        exact ⟨V u, u, ⟨hu, hs⟩, rfl⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact hVo u (hU' n u hu.1)
      · rintro ⟨u, hu, he⟩
        exact hVu u (hU' n u hu.1) he
      · obtain ⟨u, hu, hsu⟩ := (hU n).2.2.2 (out ⁻¹' s ∪ A)
          (((show s.Finite from hs).preimage (f := out) fun _ _ _ _ h ↦ h).union A.finite_toSet)
        exact ⟨V u, mem_image_of_mem V ⟨hu, subset_union_right.trans hsu⟩,
          fun x hx ↦ hUV u (hU' n u hu) (hsu (Or.inl (show out (mk x) ∈ s from hx)))⟩
    obtain ⟨T, hT, hTc⟩ := exists_omegaCover_enumeration (legal_omega hl).1 (legal_omega hl).2
    choose W hW hWT using hT
    exact ⟨W, hW, fun s ↦ (hTc s).imp fun j hj ↦ hj.trans (hWT j).symm.subset⟩
  choose W hWU hWc using hW
  have hW' (n : ℕ) (A : Finset (CountableDeletion X)) (j : ℕ) := hU' n _ (hWU n A j).1
  -- close under the deletions
  let step (E : Set (CountableDeletion X)) : Set (CountableDeletion X) :=
    E ∪ ⋃ A ∈ {A : Finset (CountableDeletion X) | ↑A ⊆ E}, ⋃ n, ⋃ j,
      out ⁻¹' V (W n A j) \ W n A j
  have hsub {E : Set (CountableDeletion X)} (hE : E.Countable) :
      {A : Finset (CountableDeletion X) | ↑A ⊆ E}.Countable := by
    refine ((countable_ofPred_finite_subset hE).preimage Finset.coe_injective).mono fun A hA ↦ ?_
    exact ⟨A.finite_toSet, hA⟩
  let E (m : ℕ) : Set (CountableDeletion X) := step^[m] ∅
  have hEs (m : ℕ) : E (m + 1) = step (E m) := Function.iterate_succ_apply' _ _ _
  have hE (m : ℕ) : (E m).Countable := by
    induction m with
    | zero => exact countable_empty
    | succ m ih =>
      rw [hEs]
      exact ih.union ((hsub ih).biUnion fun A _ ↦ countable_iUnion fun n ↦
        countable_iUnion fun j ↦ hC _ (hW' n A j))
  have hmono : Monotone E := monotone_nat_of_le_succ fun m ↦ hEs m ▸ subset_union_left
  let D := ⋃ m, E m
  have hD (A : Finset (CountableDeletion X)) (hA : ↑A ⊆ D) (n j : ℕ) :
      out ⁻¹' V (W n A j) \ W n A j ⊆ D := by
    obtain ⟨m, hm⟩ := hmono.directed_le.exists_mem_subset_of_finset_subset_biUnion hA
    refine Subset.trans ?_ (subset_iUnion E (m + 1))
    rw [hEs]
    exact subset_union_of_subset_right (subset_biUnion_of_mem
      (u := fun A ↦ ⋃ n, ⋃ j, out ⁻¹' V (W n A j) \ W n A j) hm |>.trans' <|
        (subset_iUnion (fun j ↦ out ⁻¹' V (W n A j) \ W n A j) j).trans
          (subset_iUnion (fun n ↦ ⋃ j, out ⁻¹' V (W n A j) \ W n A j) n)) _
  have : Countable {A : Finset (CountableDeletion X) | ↑A ⊆ D} :=
    (hsub (countable_iUnion hE)).to_subtype
  have : Nonempty {A : Finset (CountableDeletion X) | ↑A ⊆ D} := ⟨∅, by simp⟩
  obtain ⟨a, ha⟩ := exists_surjective_nat {A : Finset (CountableDeletion X) | ↑A ⊆ D}
  obtain ⟨F, -, hF⟩ := h.out
  have hsel (i : ℕ) := hF (fun m ↦ range fun j ↦ V (W (Nat.pair i m) (a i) j)) fun m ↦
    ⟨range_nonempty _, forall_mem_range.mpr fun j ↦ hVo _ (hW' _ _ j),
      fun _ ⟨j, hj⟩ ↦ hVu _ (hW' _ _ j) hj, fun s hs ↦ by
        obtain ⟨j, hj⟩ := hWc (Nat.pair i m) (a i) (show s.Finite from hs).toFinset
        exact ⟨_, mem_range_self j, by simpa using hj⟩⟩
  choose T hT hTr hTe using fun n : ℕ ↦ ((hsel n.unpair.1).1 n.unpair.2).2.relate
    (fun v u ↦ v = V u) (t := range fun j ↦ W n (a n.unpair.1) j) (fun v hv ↦ by
      obtain ⟨j, hj⟩ := ((hsel n.unpair.1).1 n.unpair.2).1 hv
      dsimp only at hj
      rw [Nat.pair_unpair] at hj
      exact ⟨_, mem_range_self j, hj.symm⟩)
  refine ⟨T, fun n ↦ ⟨(hT n).trans (range_subset_iff.mpr fun j ↦ (hWU _ _ j).1), hTr n⟩,
    fun s hs ↦ ?_⟩
  have hsf : s.Finite := hs
  obtain ⟨i, hi⟩ := ha ⟨(hsf.inter_of_left D).toFinset, by simp⟩
  obtain ⟨v, hv, hsv⟩ := (hsel i).2 (out '' s) (hsf.image out)
  obtain ⟨m, hm⟩ := mem_iUnion.mp hv
  obtain ⟨u, hu, rfl⟩ := hTe (Nat.pair i m) v (by simpa only [Nat.unpair_pair] using hm)
  refine ⟨u, mem_iUnion.mpr ⟨_, hu⟩, fun x hx ↦ ?_⟩
  obtain ⟨j, rfl⟩ := hT _ hu
  simp only [Nat.unpair_pair] at hsv ⊢
  by_contra hxu
  have hxD : x ∈ D := hD _ (a i).property _ j ⟨hsv (mem_image_of_mem out hx), hxu⟩
  refine hxu ((hWU _ _ j).2 ?_)
  rw [hi]
  simpa using ⟨hx, hxD⟩

/-- The refinement is Baire if exactly the small sets of the original space are countable. -/
theorem baireSpace (ho : ∀ V : Set X, IsOpen V → V.Nonempty → ¬V.Countable)
    (hm : ∀ M : Set X, IsMeagre M → M.Countable) : BaireSpace (CountableDeletion X) := by
  refine ⟨fun f hfo hfd ↦ dense_iff_inter_open.mpr fun O hO ⟨x, hx⟩ ↦ ?_⟩
  obtain ⟨V, hV, hOV, hVc⟩ := exists_open_diff hO
  choose G hGo hfG hGc using fun n ↦ exists_open_diff (hfo n)
  have hGd (n : ℕ) : Dense (G n) := dense_iff_inter_open.mpr fun W hW ⟨y, hy⟩ ↦ by
    obtain ⟨t, ht, htf⟩ :=
      (hfd n).inter_open_nonempty _ (hW.preimage continuousOut) ⟨mk y, hy⟩
    exact ⟨out t, ht, hfG n htf⟩
  have hc : (⋃ n, (G n)ᶜ).Countable := hm _ (isMeagre_iUnion fun n ↦
    (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hGo n, hGd n⟩).2.isMeagre)
  by_contra hne
  refine ho V hV ⟨out x, hOV hx⟩
    (((hVc.union (countable_iUnion hGc)).image out).union hc |>.mono fun y hy ↦ ?_)
  by_contra hz
  simp only [mem_union, not_or, mem_iUnion, mem_compl_iff, not_exists, not_not] at hz
  refine hne ⟨mk y, ?_, mem_iInter.mpr fun n ↦ ?_⟩
  · by_contra h
    exact hz.1 ⟨mk y, Or.inl ⟨hy, h⟩, rfl⟩
  · by_contra h
    exact hz.1 ⟨mk y, Or.inr (mem_iUnion.mpr ⟨n, hz.2 n, h⟩), rfl⟩

end TopologyByExample.CountableDeletion
