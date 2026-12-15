/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.OrderCountablyMetacompact

/-!
# Countable metacompactness from monotone normality

We adapt the iterated-neighbourhood argument of M. E. Rudin, *Dowker spaces*,
Handbook of Set-Theoretic Topology, chapter 17, Theorem 2.3. The sequences here
need only have rank greater than their index. No mutual incidence requirements
are imposed on their terms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.MonotonicallyNormalSpace

variable {X : Type*}

private theorem bounded (r : X → ℕ) (V : X → ℕ → Set X) (hv : ∀ x, Antitone (V x))
    [LinearOrder (ℕ → X)] [WellFoundedLT (ℕ → X)]
    (A : X → Set (ℕ → X)) (ha : ∀ x q, q ∈ A x ↔
      (∀ j, j < r (q j)) ∧ ∀ j, r x < r (q j) → x ∈ V (q j) (r (q j) - r x))
    (W : X → Set X) (hw : ∀ x, W x ⊆ V x (r x))
    (avoid : ∀ x q, q ∈ A x → (∀ p ∈ A x, q ≤ p) →
      ∀ j, j < r x → r (q j) < r x → Disjoint (W x) (V (q j) 1))
    (step : ∀ x y z n, r y < r z → x ∈ W y → x ∈ V z (n + 1) → y ∈ V z n)
    (C : Set X) (hc : ∀ x ∈ C, ∀ y ∈ C, r x < r y → x ∈ W y) :
    ∃ n, ∀ x ∈ C, r x ≤ n := by
  by_contra! hn
  choose q hq hr using hn
  let P := {p : ℕ → X | ∃ x ∈ C, p ∈ A x}
  have hp : P.Nonempty := by
    refine ⟨q, q 0, hq 0, (ha _ _).mpr ⟨hr, fun j h ↦ ?_⟩⟩
    exact hv _ (Nat.sub_le _ _) (hw _ (hc _ (hq 0) _ (hq j) h))
  let p := wellFounded_lt.min P hp
  obtain ⟨x, hx, hpx⟩ := (show ∃ x ∈ C, p ∈ A x from wellFounded_lt.min_mem P hp)
  obtain ⟨hp', below⟩ := (ha x p).mp hpx
  let j := r x
  let y := q (r (p j))
  have hy : y ∈ C := hq _
  have hxy : r x < r y := (hp' j).trans (hr _)
  have hpy : p ∈ A y := by
    refine (ha _ _).mpr ⟨hp', fun i hi ↦ ?_⟩
    have e : r (p i) - r x = (r (p i) - r x - 1) + 1 := by omega
    have hx' := below i (hxy.trans hi)
    rw [e] at hx'
    exact hv _ (by omega) (step x y _ _ hi (hc _ hx _ hy hxy) hx')
  have hmin (t) (ht : t ∈ A y) : p ≤ t :=
    le_of_not_gt (wellFounded_lt.not_lt_min P ⟨y, hy, ht⟩)
  have h := avoid y p hpy hmin j hxy (hr _)
  have hj : r x < r (p j) := hp' j
  exact disjoint_left.mp h (hc x hx y hy hxy) (hv _ (by omega) (below j hj))

variable [TopologicalSpace X]

/-- Every increasing sequence of open sets covering a monotonically normal space
admits a closed shrinking. -/
theorem closed_shrinking [MonotonicallyNormalSpace X]
    (G : ℕ → Set X) (hg : Monotone G) (ho : ∀ n, IsOpen (G n)) (hc : ⋃ n, G n = univ) :
    ∃ C : ℕ → Set X, (∀ n, IsClosed (C n)) ∧ (∀ n, C n ⊆ G n) ∧ ⋃ n, C n = univ := by
  classical
  obtain ⟨H, hH, cross⟩ := operator (X := X)
  have shrink (x U) (hu : IsOpen U) (hx : x ∈ U) : closure (H x U) ⊆ U := by
    intro y hy
    by_contra hn
    have hne : y ∈ ({x} : Set X)ᶜ := fun e ↦ hn (e.symm ▸ hx)
    have hv := hH y _ isClosed_singleton.isOpen_compl hne
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy _ hv.1 hv.2
    exact (cross x _ hu hx y _ isClosed_singleton.isOpen_compl hne
      ⟨z, hz', hz⟩).elim (fun h ↦ h rfl) hn
  have all (x : X) : ∃ n, x ∈ G n := mem_iUnion.mp (hc.symm ▸ mem_univ x)
  let r (x) := Nat.find (all x)
  have hr (x) : x ∈ G (r x) := Nat.find_spec (all x)
  have low (x y) (h : r x < r y) : y ∉ G (r x) := fun he ↦ h.not_ge (Nat.find_min' (all y) he)
  let V (x : X) (n : ℕ) := (H x)^[n] (G (r x))
  have next (x n) : V x (n + 1) = H x (V x n) := Function.iterate_succ_apply' _ _ _
  have hv (x n) : IsOpen (V x n) ∧ x ∈ V x n := by
    induction n with
    | zero => exact ⟨ho _, hr _⟩
    | succ n ih =>
      rw [next]
      exact hH x _ ih.1 ih.2
  have dec (x) : Antitone (V x) := by
    apply antitone_nat_of_succ_le
    intro n
    rw [next]
    exact subset_closure.trans (shrink x _ (hv x n).1 (hv x n).2)
  let : LinearOrder (ℕ → X) := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT (ℕ → X) := IsWellOrder.wf (r := WellOrderingRel)
  let A (x : X) := {p : ℕ → X | (∀ j, j < r (p j)) ∧
    ∀ j, r x < r (p j) → x ∈ V (p j) (r (p j) - r x)}
  have remove (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ V x (r x) ∧
      ∀ q ∈ A x, (∀ p ∈ A x, q ≤ p) →
        ∀ j, j < r x → r (q j) < r x → Disjoint U (V (q j) 1) := by
    by_cases h : (A x).Nonempty
    · let p := wellFounded_lt.min (A x) h
      let J := {j ∈ Iio (r x) | r (p j) < r x}
      let B := ⋃ j ∈ J, closure (V (p j) 1)
      have hb : IsClosed B := ((finite_Iio (r x)).subset
        (show J ⊆ Iio (r x) from fun _ hj ↦ hj.1)).isClosed_biUnion fun _ _ ↦ isClosed_closure
      refine ⟨V x (r x) \ B, (hv _ _).1.sdiff hb, ⟨(hv _ _).2, ?_⟩, sdiff_subset, ?_⟩
      · intro hx
        obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp hx
        exact low _ _ hj.2 (shrink (p j) _ (ho _) (hr _) hx)
      intro q hq hm j hj hrj
      have e : q = p := le_antisymm (hm _ (wellFounded_lt.min_mem _ h))
        (le_of_not_gt (wellFounded_lt.not_lt_min _ hq))
      subst q
      exact disjoint_left.mpr fun _ hz hz' ↦
        hz.2 (mem_iUnion₂.mpr ⟨j, ⟨hj, hrj⟩, subset_closure hz'⟩)
    exact ⟨_, (hv x (r x)).1, (hv x (r x)).2, subset_rfl, fun q hq ↦ (h ⟨q, hq⟩).elim⟩
  choose U huo hum hus sep using remove
  let W (x) := H x (U x)
  have hw (x) : IsOpen (W x) ∧ x ∈ W x := hH _ _ (huo _) (hum _)
  have sub (x) : W x ⊆ U x := subset_closure.trans (shrink x _ (huo _) (hum _))
  have below (x) : U x ⊆ G (r x) := (hus x).trans (dec x (Nat.zero_le _))
  let O (x) := H x (W x)
  have hop (x) : IsOpen (O x) ∧ x ∈ O x := hH _ _ (hw _).1 (hw _).2
  have bound (z : X) : ∃ n, ∀ x : X, z ∈ O x → r x ≤ n := by
    refine bounded r V dec A (fun _ _ ↦ Iff.rfl) W (fun x ↦ (sub x).trans (hus x))
      (fun x q hq hm j hj hrj ↦ (sep x q hq hm j hj hrj).mono_left (sub x)) ?_
      {x | z ∈ O x} ?_
    · intro x y w n h hy hw'
      rw [next] at hw'
      exact (cross y _ (huo _) (hum _) w _ (hv w n).1 (hv w n).2 ⟨x, hy, hw'⟩).resolve_right
        fun he ↦ low y w h (below _ he)
    intro x hx y hy h
    exact (cross x _ (hw x).1 (hw x).2 y _ (hw y).1 (hw y).2 ⟨z, hx, hy⟩).resolve_right
      fun he ↦ low x y h (below _ (sub _ he))
  let C (n : ℕ) := (⋃ x, ⋃ (_ : n < r x), O x)ᶜ
  refine ⟨C, fun n ↦ (isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ (hop x).1).isClosed_compl,
    fun n x hx ↦ ?_, eq_univ_of_forall fun z ↦ ?_⟩
  · exact hg (le_of_not_gt fun h ↦ hx (mem_iUnion₂.mpr ⟨x, h, (hop x).2⟩)) (hr x)
  obtain ⟨n, hn⟩ := bound z
  refine mem_iUnion.mpr ⟨n, fun h ↦ ?_⟩
  obtain ⟨x, hx, hz⟩ := mem_iUnion₂.mp h
  exact hx.not_ge (hn x hz)

/-- Every monotonically normal space is countably metacompact. -/
theorem countablyMetacompact [MonotonicallyNormalSpace X] : CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_exists_closed_shrinking closed_shrinking

end TopologyByExample.MonotonicallyNormalSpace
