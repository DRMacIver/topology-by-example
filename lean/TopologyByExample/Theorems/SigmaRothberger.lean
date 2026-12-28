/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigma
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Data.Nat.Pairing

/-!
# A Rothberger strategy on Lindelöf Σ-spaces

Suppose countably many points and a family of open pieces suffice to
cover the space, and each piece has a designated point whose open
neighbourhoods miss at most countably many points of the piece. A
countable network modulo a compact cover lets the second player win
the Rothberger game by covering points, pieces and omissions in turn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LindelofSigma

open CoverGames

variable {X : Type*} [TopologicalSpace X] {P : X → Set X}

omit [TopologicalSpace X] in
private theorem select_pieces [Nonempty X] {M : Set (Set X)} (hm : M.Countable)
    (P : X → Set X) (U : Set X) :
    ∃ s : ℕ → X, ∀ V ∈ M, (∃ D : Finset X, V ⊆ U ∪ ⋃ x ∈ D, P x) →
      V ⊆ U ∪ ⋃ j, P (s j) := by
  let T := {V ∈ M | ∃ D : Finset X, V ⊆ U ∪ ⋃ x ∈ D, P x}
  have : Countable T := (hm.mono (show T ⊆ M from fun _ h ↦ h.1)).to_subtype
  choose D hd using fun V : T ↦ V.property.2
  obtain ⟨s, hs⟩ := countable_iff_exists_subset_range.mp
    (countable_iUnion fun V ↦ (D V).finite_toSet.countable)
  refine ⟨s, fun V hv he ↦ (hd ⟨V, hv, he⟩).trans (union_subset_union_right _ ?_)⟩
  refine iUnion₂_subset fun x hx ↦ ?_
  obtain ⟨j, rfl⟩ := hs (mem_iUnion.mpr ⟨⟨V, hv, he⟩, hx⟩)
  exact subset_iUnion (fun n ↦ P (s n)) j

private theorem cover_pieces [Nonempty X] (h : LindelofSigma X) (ho : ∀ x, IsOpen (P x))
    (hd : (⋃ x, P x)ᶜ.Countable) :
    ∃ (d : ℕ → X) (s : Set X → ℕ → X), ∀ U : ℕ → Set X,
      (∀ i, IsOpen (U i)) → (∀ i, d i ∈ U i) →
      ∀ x, (∃ i, x ∈ U i) ∨ ∃ i j, x ∈ P (s (⋃ k ≤ i, U k) j) := by
  obtain ⟨M, hm, hk⟩ := h
  obtain ⟨d, he⟩ := countable_iff_exists_subset_range.mp hd
  choose s hs using select_pieces hm P
  refine ⟨d, s, fun U hu hdu x ↦ ?_⟩
  obtain ⟨K, hx, hc, hn⟩ := hk x
  obtain ⟨F, hf⟩ := (hc.diff (isOpen_iUnion ho)).elim_finite_subcover U hu
    (fun y hy ↦ by
      obtain ⟨j, rfl⟩ := he hy.2
      exact mem_iUnion.mpr ⟨j, hdu j⟩)
  let i := F.sup id
  let W := ⋃ k ≤ i, U k
  have hw : IsOpen W := isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hu k
  have hm : K \ W ⊆ ⋃ y, P y := by
    intro y hy
    by_contra hny
    obtain ⟨k, hk, hky⟩ := mem_iUnion₂.mp (hf ⟨hy.1, hny⟩)
    exact hy.2 (mem_iUnion₂.mpr ⟨k, Finset.le_sup (f := id) hk, hky⟩)
  obtain ⟨D, hD⟩ := (hc.diff hw).elim_finite_subcover P ho hm
  have ht : K ⊆ W ∪ ⋃ y ∈ D, P y :=
    fun y hy ↦ or_iff_not_imp_left.mpr fun hny ↦ hD ⟨hy, hny⟩
  have hu' := hw.union (isOpen_biUnion (s := (D : Set X)) fun y _ ↦ ho y)
  obtain ⟨V, hv, hvk, hvw⟩ := hn _ (hu'.mem_nhdsSet.mpr ht)
  rcases hs W V hv ⟨D, hvw⟩ (hvk hx) with h | h
  · obtain ⟨k, -, h⟩ := mem_iUnion₂.mp h
    exact .inl ⟨k, h⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp h
  exact .inr ⟨i, j, hj⟩

private abbrev Play (X : Type*) := ℕ → Set (Set X)

private theorem plan [Nonempty X] (h : LindelofSigma X) (ho : ∀ x, IsOpen (P x))
    (hd : (⋃ x, P x)ᶜ.Countable)
    (hc : ∀ x V, IsOpen V → x ∈ V → (P x \ V).Countable) :
    Wins .point .one .history X := by
  classical
  choose! f hf hmem using CoverGames.pick (X := X)
  obtain ⟨d, s, hs⟩ := h.cover_pieces ho hd
  have he (x : X) (V : Set X) (hv : IsOpen V) (hx : x ∈ V) :
      ∃ a : ℕ → X, P x \ V ⊆ range a := countable_iff_exists_subset_range.mp (hc x V hv hx)
  choose! a ha using he
  let R (u : Play X) (k : ℕ) := f (d k) (u (3*k))
  let x (u : Play X) (n : ℕ) :=
    s (⋃ k ≤ n.unpair.1, R u k) n.unpair.2
  let V (u : Play X) (n : ℕ) := f (x u n) (u (3*n+1))
  let y (u : Play X) (n : ℕ) :=
    a (x u n.unpair.1) (V u n.unpair.1) n.unpair.2
  let z (u : Play X) (n : ℕ) :=
    if n % 3 = 0 then d (n/3) else if n % 3 = 1 then x u (n/3) else y u (n/3)
  refine ⟨fun u n ↦ {f (z u n) (u n)}, ?_, ?_⟩
  · intro u v n huv
    change ∀ i ≤ n, u i = v i at huv
    have hx (m : ℕ) (hm : 3*m ≤ n) : x u m = x v m := by
      have hm' := Nat.unpair_left_le m
      have he : (⋃ k ≤ m.unpair.1, R u k) = ⋃ k ≤ m.unpair.1, R v k := by
        refine iUnion_congr fun k ↦ iUnion_congr fun hk ↦ ?_
        exact congrArg (f (d k)) (huv (3*k) (by omega))
      exact congrArg (fun T ↦ s T m.unpair.2) he
    have hy (m : ℕ) (hm : 3*m+1 ≤ n) : y u m = y v m := by
      have hl := Nat.unpair_left_le m
      dsimp only [y, V]
      rw [hx _ (by omega), huv (3*m.unpair.1+1) (by omega)]
    have hz : z u n = z v n := by
      dsimp only [z]
      split_ifs
      · rfl
      · exact hx _ (by omega)
      exact hy _ (by omega)
    dsimp only
    rw [hz, huv n le_rfl]
  intro u hu
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf _ _ (hu n)), _, rfl⟩, ?_⟩
  rintro _ ⟨t, rfl⟩
  suffices ∃ n, t ∈ f (z u n) (u n) by
    obtain ⟨n, hn⟩ := this
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩
  have hz₀ (i : ℕ) : z u (3*i) = d i := by simp [z]
  have hz₁ (i : ℕ) : z u (3*i+1) = x u i := by
    simp [z, show (3*i+1)%3 = 1 by omega, show (3*i+1)/3 = i by omega]
  have hz₂ (i : ℕ) : z u (3*i+2) = y u i := by
    simp [z, show (3*i+2)%3 = 2 by omega, show (3*i+2)/3 = i by omega]
  rcases hs (R u) (fun k ↦ (hu _).2.1 _ (hf _ _ (hu _)))
      (fun k ↦ hmem _ _ (hu _)) t with ⟨i, hi⟩ | ⟨i, j, hij⟩
  · exact ⟨3*i, by rw [hz₀]; exact hi⟩
  let m := Nat.pair i j
  have ht : t ∈ P (x u m) := by simpa [x, m] using hij
  by_cases hv : t ∈ V u m
  · exact ⟨3*m+1, by rw [hz₁]; exact hv⟩
  obtain ⟨k, hk⟩ := ha (x u m) (V u m) ((hu _).2.1 _ (hf _ _ (hu _)))
    (hmem _ _ (hu _)) ⟨ht, hv⟩
  have he : y u (Nat.pair m k) = t := by simpa [y] using hk
  refine ⟨3 * Nat.pair m k + 2, ?_⟩
  rw [hz₂, he]
  exact hmem _ _ (hu _)

/-- Suppose open pieces indexed by points cover all but countably many
points of a Lindelöf Σ-space. If each open neighbourhood of an index
omits at most countably many points of its piece, the second player
wins the Rothberger game. -/
theorem strategic_of_pieces (h : LindelofSigma X) (ho : ∀ x, IsOpen (P x))
    (hd : (⋃ x, P x)ᶜ.Countable)
    (hc : ∀ x V, IsOpen V → x ∈ V → (P x \ V).Countable) :
    Wins .point .one .history X := by
  cases isEmpty_or_nonempty X
  · exact (markov_of_countable (X := X)).strategic
  exact h.plan ho hd hc

end TopologyByExample.LindelofSigma
