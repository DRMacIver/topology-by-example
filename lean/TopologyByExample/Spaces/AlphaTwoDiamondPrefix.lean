/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondState
public import TopologyByExample.Spaces.AlphaTwoDiamondSeries
import Mathlib.Data.Fintype.Pigeonhole

/-!
# Keeping old characters and cylinders valid

A finite prefix of new choices costs finitely many character values.
Two characters with agreeing values there can be added to obtain one
annihilating the prefix and detecting an arbitrarily late spike.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

variable {s : State} {E : Set R} {S : Set X} {n : ℕ}

/-- The prescribed character kills both the old block and the chosen
prefix. The coordinate restriction d suffices to keep it zero later. -/
def Detect (s : State) (E : Set R) (n k : ℕ) (S : Set X) (d : Finset J) : Prop :=
  ∃ l ≥ k, ∃ m : Mask, Supports m s.cols ∧ (∀ x ∈ block s.M E, m x = 0) ∧
    m (spike s.M n l) ≠ 0 ∧ (∀ x ∈ S, m x = 0) ∧ ∀ x, EqOn x 0 ↑d → m x = 0

theorem detect (h : Rich s.M s.cols E n) (k : ℕ) (hs : S.Finite) :
    ∃ d, Detect s E n k S d := by
  choose l hl m hm hk hx using h
  have : Finite S := hs.to_subtype
  let w (i : ℕ) : S → F := fun x ↦ m i x.val
  obtain ⟨v,hv⟩ := Finite.exists_infinite_fiber w
  have hv' := Set.infinite_coe_iff.mp hv
  obtain ⟨a,ha⟩ := hv'.nonempty
  have ht := ((m a).continuous.tendsto' _ _ (map_zero (m a))).comp (spike_tendsto s.M n)
  rw [nhds_discrete, tendsto_pure] at ht
  obtain ⟨N,hN⟩ := eventually_atTop.1 ht
  obtain ⟨b,hb,hb'⟩ := hv'.exists_gt (max k N)
  have he : w a = w b := (show w a = v from ha).trans (show w b = v from hb).symm
  obtain ⟨d,hd⟩ := mask_coords (m a + m b)
  refine ⟨d,l b,(le_max_left _ _).trans (hb'.le.trans (hl b)), m a + m b,
    (hm a).add (hm b),?_,?_,?_,hd⟩
  · intro x hx'
    change m a x + m b x = 0
    rw [hk a x hx', hk b x hx', zero_add]
  · have hz : m a (spike s.M n (l b)) = 0 :=
      hN (l b) ((le_max_right _ _).trans (hb'.le.trans (hl b)))
    change m a _ + m b _ ≠ 0
    rw [hz, zero_add]
    exact hx b
  · intro x hx'
    have he' : m a x = m b x := congrFun he ⟨x,hx'⟩
    change m a x + m b x = 0
    rw [he', self]

/-- A single cover member and a subgroup inside it, large enough to
accommodate both an old block and a finite prefix. -/
def Preserve (s : State) (o : ℕ → Cyl) (E : Set R) (S : Set X) (d : Finset J) : Prop :=
  ∃ i, d = (o i).1 ∧ ∃ K : AddSubgroup X, block s.M E ≤ K ∧ S ⊆ K ∧ ∀ x ∈ K, holds (o i) x

theorem preserve (g : Good s) {o : ℕ → Cyl} (ho : o ∈ s.req)
    {e : Finset R} (he : ↑e ⊆ s.rows) (hs : S.Finite) (hl : S ⊆ block s.M s.rows) :
    ∃ d, Preserve s o e S d := by
  classical
  obtain ⟨d,hd,hd'⟩ := finite_block hs hl
  have h : ↑(e ∪ d) ⊆ s.rows := by rw [Finset.coe_union]; exact union_subset he hd
  obtain ⟨i,hi⟩ := g.cover o ho (e ∪ d) h
  refine ⟨_,i,rfl,block s.M ↑(e ∪ d),block_mono _ ?_,hd'.trans (block_mono _ ?_),hi⟩
  · rw [Finset.coe_union]
    exact subset_union_left
  · rw [Finset.coe_union]
    exact subset_union_right

theorem Detect.sum {y : ℕ → X} {N k : ℕ} {d : Finset J}
    (hd : Detect s E n k (y '' Iio N) d) (h : Null y)
    (hz : ∀ i ≥ N, EqOn (y i) 0 ↑d) :
    ∃ l ≥ k, ∃ m : Mask, Supports m s.cols ∧ (∀ x ∈ block s.M E, m x = 0) ∧
      m (spike s.M n l) ≠ 0 ∧ ∀ p : P, m (fun j ↦ entry y h j p) = 0 := by
  obtain ⟨l,hl,m,hm,hk,hx,hs,hv⟩ := hd
  refine ⟨l,hl,m,hm,hk,hx,?_⟩
  intro p
  obtain ⟨z,hz',he⟩ := prefix_mem h N d hz p m.toAddMonoidHom.ker
    (fun i hi ↦ hs _ ⟨i,hi,rfl⟩)
  have ha := hv ((fun j ↦ entry y h j p) + z) (fun j hj ↦ by
    have e : entry y h j p = z j := he hj
    rw [Pi.add_apply, e, self, Pi.zero_apply])
  have ht : m z = 0 := hz'
  rwa [map_add, ht, add_zero] at ha

theorem Preserve.sum {o : ℕ → Cyl} {y : ℕ → X} {N : ℕ} {d : Finset J}
    (hd : Preserve s o E (y '' Iio N) d) (h : Null y)
    (hz : ∀ i ≥ N, EqOn (y i) 0 ↑d) :
    ∃ i, ∀ p : P, ∀ x ∈ block s.M E, holds (o i) ((fun j ↦ entry y h j p) + x) := by
  obtain ⟨i,rfl,K,hk,hs,hi⟩ := hd
  refine ⟨i,?_⟩
  intro p x hx
  obtain ⟨z,hz',he⟩ := prefix_mem h N _ hz p K (fun m hm ↦ hs ⟨m,hm,rfl⟩)
  exact (holds_congr (o := o i) (x := (fun j ↦ entry y h j p) + x) (y := z + x)
    (fun _ hj ↦ congrArg (· + _) (he hj))).mpr (hi _ (K.add_mem hz' (hk hx)))

end TopologyByExample.Alpha.DiamondGroup
