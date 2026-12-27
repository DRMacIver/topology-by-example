/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PiBases
import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Set.Finite.Powerset
import Mathlib.Order.Zorn
import Mathlib.Tactic.TypeStar

/-!
# Countable π-character and resolvability

In each crowded open subspace, find two disjoint nonempty sets lying in each
other's closures. Countable local π-bases allow the construction to be carried
out by recursion on the natural numbers. A maximal pair covers the whole space
by its closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace ResolvableSpace

private def compatible (A B : Set X) : Prop :=
  Disjoint A B ∧ A ⊆ closure B ∧ B ⊆ closure A

private theorem finite_case {V : Set X} (hv : V.Finite) (ho : IsOpen V) (hn : V.Nonempty)
    (hi : ∀ x ∈ V, ¬ IsOpen ({x} : Set X)) :
    ∃ A B : Set X, A.Nonempty ∧ A ⊆ V ∧ B ⊆ V ∧ compatible A B := by
  let S := {W : Set X | W ⊆ V ∧ IsOpen W ∧ W.Nonempty}
  have hs : S.Finite := hv.powerset.subset fun _ hw ↦ hw.1
  obtain ⟨W, ⟨hw, hwopen, x, hx⟩, hm⟩ := hs.exists_minimal ⟨V, Subset.rfl, ho, hn⟩
  have h : ∀ a ∈ W, ∀ b ∈ W, a ∈ closure ({b} : Set X) := by
    intro a ha b hb
    refine mem_closure_iff.mpr fun U hu hau ↦ ?_
    have hsub : W ⊆ U ∩ W := hm (y := U ∩ W) ⟨inter_subset_right.trans hw, hu.inter hwopen,
      a, hau, ha⟩ inter_subset_right
    exact ⟨b, (hsub hb).1, rfl⟩
  have he : ∃ y ∈ W, x ≠ y := by
    by_contra! hh
    have he : W = {x} := Subset.antisymm (fun y hy ↦ (hh y hy).symm)
      (singleton_subset_iff.mpr hx)
    exact hi x (hw hx) (he ▸ hwopen)
  obtain ⟨y, hy, hxy⟩ := he
  exact ⟨{x}, {y}, singleton_nonempty _, singleton_subset_iff.mpr (hw hx),
    singleton_subset_iff.mpr (hw hy), disjoint_singleton.mpr hxy,
    singleton_subset_iff.mpr (h x hx y hy), singleton_subset_iff.mpr (h y hy x hx)⟩

private theorem choose_bases [CountablePiCharacter X] {U : Set X} (ho : IsOpen U)
    (hn : U.Nonempty) (h : ∀ V ⊆ U, IsOpen V → V.Nonempty → V.Infinite) :
    ∃ B : X → ℕ → Set X, (∀ x j, B x j ⊆ U ∧ (B x j).Infinite) ∧
      ∀ x ∈ U, ∀ V : Set X, IsOpen V → x ∈ V → ∃ j, B x j ⊆ V := by
  suffices ∀ x : X, ∃ B : ℕ → Set X, (∀ j, B j ⊆ U ∧ (B j).Infinite) ∧
      (x ∈ U → ∀ V : Set X, IsOpen V → x ∈ V → ∃ j, B j ⊆ V) by
    choose B hB hR using this
    exact ⟨B, hB, hR⟩
  intro x
  by_cases hx : x ∈ U
  · obtain ⟨B, ⟨hB, hR⟩, hc⟩ := CountablePiCharacter.out x
    let C := {V ∈ B | V ⊆ U}
    have hcn : C.Nonempty := by
      obtain ⟨V, hv, hs⟩ := hR U ho hx
      exact ⟨V, hv, hs⟩
    obtain ⟨D, he⟩ := (hc.mono (show C ⊆ B from fun _ hs ↦ hs.1)).exists_eq_range hcn
    refine ⟨D, fun j ↦ ?_, fun _ V hv hxv ↦ ?_⟩
    · have hj : D j ∈ C := he.symm ▸ mem_range_self j
      exact ⟨hj.2, h _ hj.2 (hB _ hj.1).1 (hB _ hj.1).2⟩
    obtain ⟨W, hw, hs⟩ := hR _ (ho.inter hv) ⟨hx, hxv⟩
    have hw' : W ∈ C := ⟨hw, hs.trans inter_subset_left⟩
    obtain ⟨j, rfl⟩ := (show W ∈ range D from he ▸ hw')
    exact ⟨j, hs.trans inter_subset_right⟩
  exact ⟨fun _ ↦ U, fun _ ↦ ⟨Subset.rfl, h _ Subset.rfl ho hn⟩, fun h ↦ (hx h).elim⟩

omit [TopologicalSpace X] in
private theorem choose_sequence {U : Set X} (hu : U.Infinite) {B : X → ℕ → Set X}
    (hb : ∀ x j, B x j ⊆ U ∧ (B x j).Infinite) :
    ∃ f : ℕ → X, Function.Injective f ∧ (∀ n, f n ∈ U) ∧
      ∀ i j, f (2 * Nat.pair i j + 1) ∈ B (f i) j ∧
        f (2 * Nat.pair i j + 2) ∈ B (f i) j := by
  let p (n : ℕ) := Nat.unpair ((n - 1) / 2)
  let V (n : ℕ) (g : ∀ m < n, X) :=
    if h : (p n).1 < n then B (g _ h) (p n).2 else U
  have hv (n) (g : ∀ m < n, X) : V n g ⊆ U ∧ (V n g).Infinite := by
    unfold V
    split
    · exact hb _ _
    exact ⟨Subset.rfl, hu⟩
  have step (n) (g : ∀ m < n, X) : ∃ x ∈ V n g, ∀ m, ∀ h : m < n, x ≠ g m h := by
    obtain ⟨x, hx, hf⟩ := (hv n g).2.exists_notMem_finite
      (finite_range fun m : Fin n ↦ g m.val m.isLt)
    exact ⟨x, hx, fun m hm he ↦ hf ⟨⟨m, hm⟩, he.symm⟩⟩
  choose F hF hne using step
  let f := Nat.strongRec (motive := fun _ ↦ X) F
  have hf (n : ℕ) : f n = F n fun m _ ↦ f m := Nat.strongRec_eq ..
  have hlt (m n : ℕ) (hmn : m < n) : f n ≠ f m := by
    rw [hf n]
    exact hne n _ m hmn
  have hmem (n : ℕ) : f n ∈ V n (fun m _ ↦ f m) := by
    rw [hf n]
    exact hF n (fun m _ ↦ f m)
  refine ⟨f, fun m n he ↦ ?_, fun n ↦ (hv n (fun m _ ↦ f m)).1 (hmem n), fun i j ↦ ?_⟩
  · exact (lt_trichotomy m n).elim (fun h ↦ (hlt m n h he.symm).elim)
      fun h ↦ h.resolve_right fun h ↦ hlt n m h he
  have aux (n : ℕ) (h : (n - 1) / 2 = Nat.pair i j) (hi : i < n) : f n ∈ B (f i) j := by
    have he : p n = (i, j) := by simp only [p, h, Nat.unpair_pair]
    have hl : (p n).1 < n := he.symm ▸ hi
    have hm := hmem n
    unfold V at hm
    rw [dite_eq_left hl] at hm
    simpa only [he] using hm
  have := Nat.left_le_pair i j
  exact ⟨aux _ (by omega) (by omega), aux _ (by omega) (by omega)⟩

private theorem local_pair [CountablePiCharacter X] {U : Set X}
    (ho : IsOpen U) (hn : U.Nonempty) (hi : ∀ x ∈ U, ¬ IsOpen ({x} : Set X)) :
    ∃ A B : Set X, A.Nonempty ∧ A ⊆ U ∧ B ⊆ U ∧ compatible A B := by
  by_cases h : ∃ V ⊆ U, IsOpen V ∧ V.Nonempty ∧ V.Finite
  · obtain ⟨V, hv, hvo, hvn, hvf⟩ := h
    obtain ⟨A, B, ha, has, hbs, hab⟩ := finite_case hvf hvo hvn fun x hx ↦ hi x (hv hx)
    exact ⟨A, B, ha, has.trans hv, hbs.trans hv, hab⟩
  have hinf : ∀ V ⊆ U, IsOpen V → V.Nonempty → V.Infinite :=
    fun V hv hvo hvn hvf ↦ h ⟨V, hv, hvo, hvn, hvf⟩
  obtain ⟨B, hb, hr⟩ := choose_bases ho hn hinf
  obtain ⟨f, hf, hfu, hd⟩ := choose_sequence (hinf _ Subset.rfl ho hn) hb
  let A := range fun k : ℕ ↦ f (2 * k + 1)
  let C := range fun k : ℕ ↦ f (2 * k + 2)
  have hcl (i : ℕ) : f i ∈ closure A ∧ f i ∈ closure C := by
    refine ⟨mem_closure_iff.mpr fun V hv hx ↦ ?_, mem_closure_iff.mpr fun V hv hx ↦ ?_⟩
    · obtain ⟨j, hj⟩ := hr _ (hfu i) V hv hx
      exact ⟨_, hj (hd i j).1, Nat.pair i j, rfl⟩
    obtain ⟨j, hj⟩ := hr _ (hfu i) V hv hx
    exact ⟨_, hj (hd i j).2, Nat.pair i j, rfl⟩
  refine ⟨A, C, range_nonempty _, range_subset_iff.mpr fun _ ↦ hfu _,
    range_subset_iff.mpr fun _ ↦ hfu _, disjoint_left.mpr ?_,
    range_subset_iff.mpr fun _ ↦ (hcl _).2, range_subset_iff.mpr fun _ ↦ (hcl _).1⟩
  rintro _ ⟨k, rfl⟩ ⟨j, he⟩
  have : 2 * j + 2 = 2 * k + 1 := hf he
  omega

private theorem maximal_pair :
    ∃ p : Set X × Set X, Maximal (fun p ↦ compatible p.1 p.2) p := by
  let S := {p : Set X × Set X | compatible p.1 p.2}
  refine zorn_le₀ S fun c hc hchain ↦ ?_
  let A := ⋃ p ∈ c, p.1
  let B := ⋃ p ∈ c, p.2
  have ha {p : Set X × Set X} (hp : p ∈ c) : p.1 ⊆ A := subset_biUnion_of_mem hp
  have hb {p : Set X × Set X} (hp : p ∈ c) : p.2 ⊆ B := subset_biUnion_of_mem hp
  refine ⟨(A, B), ⟨disjoint_left.mpr ?_, ?_, ?_⟩, fun _ hp ↦ ⟨ha hp, hb hp⟩⟩
  · intro x hx hy
    obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp (show x ∈ A from hx)
    obtain ⟨q, hq, hxq⟩ := mem_iUnion₂.mp (show x ∈ B from hy)
    rcases hchain.total hp hq with h | h
    · exact disjoint_left.mp (hc hq).1 (h.1 hxp) hxq
    exact disjoint_left.mp (hc hp).1 hxp (h.2 hxq)
  · exact iUnion₂_subset fun _ hp ↦ (hc hp).2.1.trans (closure_mono (hb hp))
  exact iUnion₂_subset fun _ hp ↦ (hc hp).2.2.trans (closure_mono (ha hp))

/-- Every crowded space of countable π-character is resolvable. -/
theorem of_countablePiCharacter [CountablePiCharacter X] (hi : ¬ HasIsolatedPoint X) :
    ResolvableSpace X := by
  obtain ⟨⟨A, B⟩, ⟨hab, ha, hb⟩, hm⟩ := maximal_pair (X := X)
  change A ⊆ closure B at ha
  change B ⊆ closure A at hb
  have hd : Dense A := by
    intro x
    by_contra hx
    obtain ⟨C, D, ⟨z, hz⟩, hc, hd, hcd, hc', hd'⟩ := local_pair
      isClosed_closure.isOpen_compl ⟨x, hx⟩ fun y _ hy ↦ hi ⟨y, hy⟩
    have h : compatible (A ∪ C) (B ∪ D) := by
      refine ⟨disjoint_left.mpr ?_, union_subset (ha.trans (closure_mono subset_union_left))
        (hc'.trans (closure_mono subset_union_right)), union_subset
        (hb.trans (closure_mono subset_union_left)) (hd'.trans (closure_mono subset_union_right))⟩
      rintro y (hy | hy) (hy' | hy')
      · exact disjoint_left.mp hab hy hy'
      · exact hd hy' (subset_closure hy)
      · exact hc hy (hb hy')
      exact disjoint_left.mp hcd hy hy'
    have hle := hm (y := (A ∪ C, B ∪ D)) h ⟨subset_union_left, subset_union_left⟩
    exact hc hz (subset_closure (hle.1 (Or.inr hz)))
  exact ⟨A, B, hd, fun x ↦ closure_minimal ha isClosed_closure (hd x), hab⟩

end ResolvableSpace

/-- Countable π-character forces isolated points to be dense in a submaximal space. -/
theorem SubmaximalSpace.denseIsolated_of_countablePiCharacter [CountablePiCharacter X]
    (hs : SubmaximalSpace X) : DenseIsolatedPoints X := by
  refine DenseIsolatedPoints.iff.mpr fun U ho hn ↦ ?_
  by_contra! hi
  obtain ⟨A, B, ⟨x, hx⟩, _, _, hab, ha, hb⟩ := ResolvableSpace.local_pair ho hn hi
  obtain ⟨V, F, hv, hf, he⟩ := SubmaximalSpace.iff_locallyClosed.mp hs A
  have hsub : A ⊆ V ∩ F := he.le
  obtain ⟨y, hyv, hyb⟩ := mem_closure_iff.mp (ha hx) _ hv (hsub hx).1
  have hyf := closure_minimal (hsub.trans inter_subset_right) hf (hb hyb)
  exact disjoint_left.mp hab (he.ge ⟨hyv, hyf⟩) hyb

end TopologyByExample
