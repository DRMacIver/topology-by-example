/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Zero
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Model.Naturals

/-!
# Synchronized Cohen conditions

The sides agree on rows indexed below a cutoff ordinal. On one designated row
of the second family, beyond a finite initial segment, the bits record a common
bit up to the colour of the side. High rows of the first family remain independent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u v w

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

/-- Agreement of partial functions on the designated rows, allowing opposite colours. -/
structure Sync (_ : CTM.{u}) (e δ ξ m : ZFSet.{u}) {ι : Type v} (c : ι → Bool)
    (p : ι → ZFSet.{u}) : Prop where
  /-- Each low bit has the same value on all sides which specify it. -/
  low : ∀ i j {b η n l r}, η ∈ δ →
    ZFSet.pair (ZFSet.pair (ZFSet.pair b η) n) l ∈ apply e (p i) →
    ZFSet.pair (ZFSet.pair (ZFSet.pair b η) n) r ∈ apply e (p j) → l = r
  /-- A high bit of the designated row has the same value exactly for equal colours. -/
  colour : ∀ i j {n l r}, n ∉ m →
    ZFSet.pair (ZFSet.pair (ZFSet.pair (zfNat 1) ξ) n) l ∈ apply e (p i) →
    ZFSet.pair (ZFSet.pair (ZFSet.pair (zfNat 1) ξ) n) r ∈ apply e (p j) →
    (l = r ↔ c i = c j)

variable {M : CTM.{u}} {R e δ ξ m a : ZFSet.{u}} {ι : Type v} {c : ι → Bool} {p : ι → ZFSet.{u}}

/-- Any subfamily, including one obtained by duplicating sides, is synchronized. -/
theorem Sync.reindex (ha : Sync M e δ ξ m c p) {κ : Type w} (f : κ → ι) :
    Sync M e δ ξ m (c ∘ f) (p ∘ f) :=
  ⟨fun i j ↦ ha.low (f i) (f j), fun i j ↦ ha.colour (f i) (f j)⟩

/-- The constant tuple works for any colours after a suitable cutoff. -/
theorem CohenCopy.exists_cutoff (h : CohenCopy M R e) (δ ξ : ZFSet.{u})
    (ha : a ∈ aleph1In M.carrier) :
    ∃ m ∈ ZFSet.omega, ∀ {ι : Type v} (c : ι → Bool), Sync M e δ ξ m c (fun _ ↦ a) := by
  obtain ⟨-, hs, hf, hd⟩ := (mem_cohenPoset_P _).mp (apply_mem_codomain h.func ha)
  let s := {n | ZFSet.pair (ZFSet.pair (zfNat 1) ξ) n ∈ dom (apply e a)}
  have hfin : s.Finite := hd.finite.preimage fun _ _ _ _ he ↦ (ZFSet.pair_inj.mp he).2
  obtain ⟨m, hm, hb⟩ := exists_omega_bound_finite hfin fun n hn ↦ by
    obtain ⟨l, hl⟩ := mem_dom.mp hn
    exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hs hl)).1).2
  refine ⟨m, hm, fun _ ↦ ⟨fun _ _ _ _ _ _ _ _ h₁ h₂ ↦ hf.2 _ _ _ h₁ h₂, ?_⟩⟩
  intro i j n l r hn h₁ _
  exact (hn (hb n (mem_dom.mpr ⟨l, h₁⟩))).elim

/-- At a high row of the first family, two sides can specify different bits. -/
theorem Sync.split (ha : Sync M e δ ξ m c p) (h : CohenCopy M R e)
    (hp : ∀ i, p i ∈ aleph1In M.carrier) {i j : ι} (hij : i ≠ j) {η : ZFSet.{u}}
    (hη : η ∈ aleph1In M.carrier) (hη' : η ∉ δ) :
    ∃ q, (∀ i, ZFSet.pair (q i) (p i) ∈ R) ∧ Sync M e δ ξ m c q ∧
      ∃ n ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair (ZFSet.pair ∅ η) n) ∅ ∈ apply e (q i) ∧
        ZFSet.pair (ZFSet.pair (ZFSet.pair ∅ η) n) (zfNat 1) ∈ apply e (q j) := by
  classical
  have hw : zeroRows M ∈ M.carrier := prod_mem zfNat_two_mem aleph1In_mem
  have hP k := apply_mem_codomain h.func (hp k)
  obtain ⟨hi, -, -, hdi⟩ := (mem_cohenPoset_P hw).mp (hP i)
  obtain ⟨hj, -, -, hdj⟩ := (mem_cohenPoset_P hw).mp (hP j)
  let row := ZFSet.pair ∅ η
  obtain ⟨n, hn, -⟩ := exists_nat_notMem_pair_dom
    (isFiniteIn_union (dom_mem hi) (dom_mem hj) hdi hdj) row row
  let x := ZFSet.pair row (zfNat n)
  have hx : x ∈ ZFSet.prod (zeroRows M) ZFSet.omega := ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_zero_mem_two, hη⟩, zfNat_mem_omega n⟩
  let Q (k : ι) := if k = i then insert (ZFSet.pair x ∅) (apply e (p k))
    else if k = j then insert (ZFSet.pair x (zfNat 1)) (apply e (p k)) else apply e (p k)
  have hQ (k) : Q k ∈ (zeroPoset M).P := by
    unfold Q
    split_ifs with he he
    · subst k
      exact insert_mem_cohenPoset hw (hP i) hx
        (fun h ↦ hn (ZFSet.mem_union.mpr (.inl h))) zfNat_zero_mem_two
    · subst k
      exact insert_mem_cohenPoset hw (hP j) hx
        (fun h ↦ hn (ZFSet.mem_union.mpr (.inr h))) zfNat_one_mem_two
    exact hP k
  choose q hq he using fun k ↦ h.onto _ (hQ k)
  have old {k y l} (hy : y ≠ x) (hm : ZFSet.pair y l ∈ apply e (q k)) :
      ZFSet.pair y l ∈ apply e (p k) := by
    rw [he] at hm
    unfold Q at hm
    split_ifs at hm <;> first
      | exact hm
      | exact (ZFSet.mem_insert_iff.mp hm).resolve_left fun hf ↦ hy (ZFSet.pair_inj.mp hf).1
  refine ⟨q, fun k ↦ (h.le _ (hq k) _ (hp k)).mpr ?_, ⟨?_, ?_⟩, _, zfNat_mem_omega n, ?_, ?_⟩
  · rw [he]
    unfold Q
    split_ifs <;> first | exact fun _ h ↦ ZFSet.mem_insert_of_mem _ h | exact fun _ h ↦ h
  · intro k t b ν d l r hν h₁ h₂
    have hd : ZFSet.pair (ZFSet.pair b ν) d ≠ x :=
      fun he ↦ hη' ((ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).1).2 ▸ hν)
    exact ha.low k t hν (old hd h₁) (old hd h₂)
  · intro k t d l r hd h₁ h₂
    have hne : ZFSet.pair (ZFSet.pair (zfNat 1) ξ) d ≠ x :=
      fun he ↦ Nat.one_ne_zero (zfNat_injective (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).1).1)
    exact ha.colour k t hd (old hne h₁) (old hne h₂)
  · rw [he]
    unfold Q
    rw [ite_eq_left rfl]
    exact ZFSet.mem_insert _ _
  · rw [he]
    unfold Q
    rw [ite_eq_right hij.symm, ite_eq_left rfl]
    exact ZFSet.mem_insert _ _

end TopologyByExample.Forcing.FreeQSet
