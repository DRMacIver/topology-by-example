/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.CoherentBlocks
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.CoherentPaths

/-!
# Pointers along countable ladders

A unit vector carries the address of the next point and one bit of a real.
A trivialization would permit decoding from a row index, a ladder index,
one starting address and a natural number. Closure under all successful
decodings rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Order Filter

namespace TopologyByExample.OpenProblems.CondensedTopology.Ladders

private theorem small_prod {U V : Type} (h : #U ≤ ℵ₁) (k : #V ≤ ℵ₁) :
    #(U × V) ≤ ℵ₁ := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' h k).trans_eq (mul_eq_self aleph0_lt_aleph_one.le)

/-- No unique decoding scheme on at most ℵ₁ inputs per row can reach every tall
ordinal from a smaller row. -/
theorem no_decoder {W : Type} (hw : #W ≤ ℵ₁) (P : K → K → W → Prop)
    (total : ∀ a, Tall a → ∃ s < a, ∃ w, P a s w)
    (unique : ∀ a b s w, P a s w → P b s w → a = b) : False := by
  classical
  let D (s : K) (w : W) := Classical.epsilon fun a ↦ P a s w
  have hD (a s : K) (w : W) (h : P a s w) : a = D s w :=
    unique _ _ s w h (Classical.epsilon_spec (show ∃ b, P b s w from ⟨a, h⟩))
  choose F hF using fun u : K ↦ boundK (fun p : Iic u × W ↦ D p.1 p.2)
    (small_prod (smallK u) hw)
  obtain ⟨a, ha, _, hc⟩ := tall_closed F (Classical.arbitrary K)
  obtain ⟨s, hs, w, h⟩ := total a ha
  obtain ⟨u, hu, hfu⟩ := hc s hs
  exact hfu.not_ge ((hD a s w h).le.trans (hF u (⟨s, hu⟩, w)).le)

/-- One group of coordinates for each countable ordinal. An entry in a group
records the next address and one bit. -/
abbrev Coordinates := (T × T × Fin 2) ↪ T

private theorem coordinates : Nonempty Coordinates := by
  apply (le_def _ _).mp
  rw [InitialOrdinal.cardinality]
  exact small_prod InitialOrdinal.cardinality.le (small_prod InitialOrdinal.cardinality.le
    (mk_le_aleph0.trans aleph0_lt_aleph_one.le))

/-- Below a suitable limit none of the upper labels uses the group indexed by that limit. -/
theorem free_group (e : Coordinates) (v : T → Vec) :
    ∃ i, Lim i ∧ ∀ t < i, ∀ j b, v t (e (i, j, b)) = 0 := by
  let p (t : T) := (Function.invFun e t).1
  let A (u : T) := ⋃ t ∈ Iic u, (↑(v t).support : Set T)
  have hc (u : T) : Countable (A u) :=
    (smallT u).biUnion fun t _ ↦ (v t).support.finite_toSet.countable
  choose F hF using fun u : T ↦ boundT (fun x : A u ↦ p x)
  obtain ⟨i, hi, _, hcl⟩ := lim_closed F (Classical.arbitrary T)
  refine ⟨i, hi, fun t ht j b ↦ ?_⟩
  obtain ⟨u, hu, hfi⟩ := hcl t ht
  by_contra hn
  have hm : e (i, j, b) ∈ A u := mem_biUnion (show t ∈ Iic u from hu)
    (Finsupp.mem_support_iff.mpr hn)
  have h : p (e (i, j, b)) < i := (hF u ⟨_, hm⟩).trans hfi
  exact (lt_irrefl i) (by simpa only [p, Function.leftInverse_invFun e.injective _] using h)

open scoped Classical in
/-- Address of a point within its row. -/
def addr (s x : K) : T :=
  if hx : x < s then address s ⟨x, hx⟩ else Classical.arbitrary T

private theorem addr_inj {s x y : K} (hx : x < s) (hy : y < s)
    (h : addr s x = addr s y) : x = y := by
  simp only [addr, dite_eq_left hx, dite_eq_left hy] at h
  exact congrArg Subtype.val ((address s).injective h)

/-- The address of the next point and the current repeated bit. -/
def pointer (r : K ↪ Bits) (a : K) (i : T) (m : ℕ) : T × Fin 2 :=
  (addr (row a i) (point a i (m+1)), repeatBits (r a) m)

/-- A row has the prescribed unit vector in its group at every point past the cutoff. -/
def Success (e : Coordinates) (r : K ↪ Bits) (g : K → K → Vec) (a : K) (i : T)
    (N : ℕ) : Prop :=
  ∀ m ≥ N, ∀ z : T × Fin 2, g (row a i) (point a i m) (e (i, z)) =
    (Finsupp.single (e (i, pointer r a i m)) 1 : Vec) (e (i, z))

/-- A trivializer would allow at least one successful choice in each tall column. -/
theorem successful_rows (hv : Vanishes Vec) (e : Coordinates) (r : K ↪ Bits) :
    ∃ g : K → K → Vec, ∀ a, Tall a → ∃ i, Lim i ∧ ∃ N, Success e r g a i N := by
  let data (a : K) (i : T) (m : ℕ) : Vec := Finsupp.single (e (i, pointer r a i m)) 1
  obtain ⟨g, hg⟩ := uniformize hv data
  refine ⟨g, fun a ha ↦ ?_⟩
  obtain ⟨i, hi, hzero⟩ := free_group e (fun t ↦ g a (c a t))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg a ha i hi)
  refine ⟨i, hi, N, fun m hm z ↦ ?_⟩
  change _ = data a i m (e (i, z))
  rw [hN m hm, Finsupp.add_apply]
  have hz : g a (point a i m) (e (i, z)) = 0 := hzero _ ((seq hi).2.1 m) z.1 z.2
  rw [hz, add_zero]

private theorem point_inj {a b : K} {i : T} (ha : Tall a) (hb : Tall b)
    (hi : Lim i) (hr : row a i = row b i) (m : ℕ)
    (h : addr (row a i) (point a i m) = addr (row b i) (point b i m)) :
    point a i m = point b i m :=
  addr_inj ((points ha hi).2.1 m) (((points hb hi).2.1 m).trans_eq hr.symm)
    (h.trans (congrArg (fun y ↦ addr y (point b i m)) hr.symm))

/-- With a common row and initial address, the successive pointers force identical
sequences and hence identical upper ordinals. -/
theorem unique_success {e : Coordinates} {r : K ↪ Bits} {g : K → K → Vec}
    {a b : K} {i : T} {N : ℕ} (ha : Tall a) (hb : Tall b) (hi : Lim i)
    (hr : row a i = row b i)
    (hx : addr (row a i) (point a i N) = addr (row b i) (point b i N))
    (sa : Success e r g a i N) (sb : Success e r g b i N) : a = b := by
  have step (m : ℕ) (hm : N ≤ m) (hp : point a i m = point b i m) :
      pointer r a i m = pointer r b i m := by
    have he := sa m hm (pointer r a i m)
    rw [hr, hp, sb m hm, Finsupp.single_eq_same] at he
    have hn := Finsupp.single_apply_ne_zero.mp (he.trans_ne one_ne_zero)
    exact congrArg Prod.snd (e.injective hn.1)
  have same (m : ℕ) (hm : N ≤ m) : point a i m = point b i m := by
    induction m, hm using Nat.le_induction with
    | base => exact point_inj ha hb hi hr N hx
    | succ m hm ih =>
      exact point_inj ha hb hi hr (m+1) (congrArg Prod.fst (step m hm ih))
  apply r.injective
  apply decode
  exact eventually_atTop.mpr ⟨N, fun m hm ↦ congrArg Prod.snd (step m hm (same m hm))⟩

/-- An injection into the reals contradicts vanishing for the vector coefficients. -/
theorem pointer_contradiction (r : K ↪ Bits) (hv : Vanishes Vec) : False := by
  obtain ⟨e⟩ := coordinates
  obtain ⟨g, hg⟩ := successful_rows hv e r
  let P (a s : K) (w : T × T × ℕ) := Tall a ∧ Lim w.1 ∧
    row a w.1 = s ∧ addr (row a w.1) (point a w.1 w.2.2) = w.2.1 ∧
      Success e r g a w.1 w.2.2
  apply no_decoder (W := T × T × ℕ) _ P
  · intro a ha
    obtain ⟨i, hi, N, hs⟩ := hg a ha
    exact ⟨_, row_lt ha i, (i, addr (row a i) (point a i N), N), ha, hi, rfl, rfl, hs⟩
  · rintro a b s w ⟨ha, hi, hra, hxa, sa⟩ ⟨hb, _, hrb, hxb, sb⟩
    exact unique_success ha hb hi (hra.trans hrb.symm) (hxa.trans hxb.symm) sa sb
  · exact small_prod InitialOrdinal.cardinality.le (small_prod InitialOrdinal.cardinality.le
      (mk_le_aleph0.trans aleph0_lt_aleph_one.le))

end TopologyByExample.OpenProblems.CondensedTopology.Ladders

namespace TopologyByExample.OpenProblems.CondensedTopology

open Ladders

/-- TBE-OP-11796. A nontrivial binary two-coherent family exists on ω₂. -/
theorem nontrivialBinaryTwoCoherentOmegaTwo : NontrivialBinaryTwoCoherentOmegaTwo := by
  by_contra hn
  have hv := binary_vanishes hn
  obtain ⟨r⟩ := many_reals hv
  exact pointer_contradiction r (vector_vanishes hv)

end TopologyByExample.OpenProblems.CondensedTopology
