/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoSparseScale
public import TopologyByExample.Spaces.MichaelTowerGamma
import all TopologyByExample.Spaces.MichaelTowerGamma
import TopologyByExample.Theorems.PseudoIntersectionCompactness

/-!
# Simultaneous requests on small initial segments

A countable family of candidates allows fewer than 𝔭 many finitely
satisfiable requirements to be met eventually. Apply this on an
initial segment of the tower. At step n we also ask that the chosen
open set contain all the supports missing some interval starting at n.
An application of sparsity then controls a whole tail of the tower.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Cardinal

namespace TopologyByExample.Alpha.SparseScale

open CardinalCharacteristics SparseTower SelectionPrinciples GammaPair MichaelTower

/-- Given a countable family of sets and fewer than 𝔭 points, impose
one increasing requirement at each step while eventually covering every
point. The requirement at stage k implies each earlier requirement. -/
theorem requests {X : Type} {S : Set X} (hs : #S < pseudoIntersectionNumber)
    {U : Set (Set X)} (hc : U.Countable) (P : ℕ → Set X → Prop)
    (hm : ∀ j k, j ≤ k → ∀ V, P k V → P j V)
    (he : ∀ k (F : Set X), F.Finite → F ⊆ S → ∃ V ∈ U, F ⊆ V ∧ P k V) :
    ∃ V : ℕ → Set X, (∀ k, V k ∈ U) ∧ (∀ k, P k (V k)) ∧
      ∀ x ∈ S, ∀ᶠ k in atTop, x ∈ V k := by
  classical
  have : Countable U := hc.to_subtype
  have hω : ℵ₀ < pseudoIntersectionNumber :=
    aleph0_lt_aleph_one.trans_le aleph_one_le_pseudoIntersectionNumber
  have hI : #(S ⊕ ℕ) < pseudoIntersectionNumber := by
    rw [mk_sum, lift_id, lift_id, mk_nat]
    exact add_lt_of_lt hω.le hs hω
  let R (i : S ⊕ ℕ) (V : U) := Sum.elim (fun x : S ↦ x.val ∈ V.val)
    (fun k ↦ P k V.val) i
  have hf (J : Finset (S ⊕ ℕ)) : ∃ V : U, ∀ i ∈ J, R i V := by
    have hF := J.finite_toSet.preimage (Sum.inl_injective (β := ℕ) (α := S)).injOn
    have hN := J.finite_toSet.preimage (Sum.inr_injective (α := S) (β := ℕ)).injOn
    obtain ⟨k, hk⟩ := hN.bddAbove
    obtain ⟨V, hv, hsub, hp⟩ := he k _ (hF.image Subtype.val)
      (by rintro _ ⟨x, -, rfl⟩; exact x.property)
    refine ⟨⟨V, hv⟩, fun i hi ↦ ?_⟩
    cases i with
    | inl x => exact hsub ⟨x, hi, rfl⟩
    | inr n => exact hm n k (hk hi) V hp
  obtain ⟨v, hv⟩ := exists_eventually_of_lt_pseudoIntersectionNumber hI R hf
  choose f hP hle using fun n ↦ ((hv (.inr n)).and (eventually_ge_atTop n)).exists
  exact ⟨fun k ↦ (v (f k)).val, fun k ↦ (v _).property, hP,
    fun x hx ↦ (tendsto_atTop_mono hle tendsto_id).eventually (hv (.inl ⟨x, hx⟩))⟩

variable {x : BoundingIndex → Set ℕ} {U : Set (Set (Tower x))}

/-- The finite supports and each proper initial segment together
have size strictly below 𝔭 when 𝔭 = 𝔟. -/
theorem segment_small (h : pseudoIntersectionNumber = boundingNumber) (a : BoundingIndex) :
    #(segment x a) < pseudoIntersectionNumber := by
  have : Countable core := (variants_countable (fun _ ↦ false)).to_subtype
  rw [h]
  exact (mk_union_le (range (retained x)) (spike x '' Iio a)).trans_lt
    (add_lt_of_lt aleph0_lt_boundingNumber.le
    ((countable_range _).le_aleph0.trans_lt aleph0_lt_boundingNumber)
    ((mk_image_le).trans_lt (cardinal_initial_boundingIndex a)))

/-- A later tower member can be used to cover whole tails while
simultaneously covering arbitrarily prescribed finite subsets of the
initial segment. -/
theorem later (h : pseudoIntersectionNumber = boundingNumber) (hx : IsSparseTower x)
    (hu : U ∈ omegaCovers (Tower x)) (hc : U.Countable) (a : BoundingIndex) :
    ∃ b > a, ∀ k (F : Set (Tower x)), F.Finite → F ⊆ segment x a →
      ∃ V ∈ U, F ⊆ V ∧
        ∀ i, (∀ t ≥ k, t ∈ x i → t ∈ x b) → spike x i ∈ V := by
  let P (n : ℕ) (V : Set (Tower x)) :=
    ∃ r > n, ∀ i, MissesInterval (x i) n r → spike x i ∈ V
  have hm (j k : ℕ) (hjk : j ≤ k) (V) (hv : P k V) : P j V := by
    obtain ⟨r, hr, hi⟩ := hv
    exact ⟨r, hjk.trans_lt hr, fun i he ↦ hi i fun t ht h ↦
      he t ht ⟨hjk.trans_lt h.1, h.2⟩⟩
  obtain ⟨V, hv, hp, he⟩ := requests (segment_small (x := x) h a) hc P hm
    (fun k _ hf _ ↦ MichaelTower.interval hu hf k)
  choose r hr hi using hp
  let m (n : ℕ) := r^[n] 0
  have hs (n : ℕ) : m (n + 1) = r (m n) := iterate_succ_apply' _ _ _
  have hmono : StrictMono m := strictMono_nat_of_lt_succ fun n ↦ hs n ▸ hr _
  obtain ⟨b, hab, hb⟩ := hx.exists_sparse a m hmono
  refine ⟨b, hab, fun k F hF hsub ↦ ?_⟩
  have ht : ∀ᶠ n in atTop, k ≤ m n ∧ F ⊆ V (m n) :=
    hmono.tendsto_atTop.eventually ((eventually_ge_atTop k).and
      ((eventually_all_finite hF).mpr fun y hy ↦ he _ (hsub hy)))
  obtain ⟨N, hN⟩ := eventually_atTop.mp ht
  obtain ⟨n, hn, hlt⟩ := hb.exists_gt N
  obtain ⟨hk, hF'⟩ := hN n hlt.le
  refine ⟨_, hv (m n), hF', fun i h' ↦ hi (m n) i ?_⟩
  rw [← hs]
  exact fun t hti ht ↦ hn t (h' t (hk.trans ht.1.le) hti) ht

end TopologyByExample.Alpha.SparseScale
