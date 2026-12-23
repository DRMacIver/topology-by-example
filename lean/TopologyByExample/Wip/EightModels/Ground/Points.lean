/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.Power
public import TopologyByExample.Wip.EightModels.Ground.Tests
import TopologyByExample.Forcing.BoundedQSet.Ground
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Wip.EightModels.Ground.DiamondRecursion

/-!
# The set of points as a set of the ground model

The points given by a sequence of stages form a set of the ground model. We consider tuples of
different points of stages after a given one, and boxes, that is, tuples of trees of a given stage.
The relations between codes of tuples, boxes and stages which we need are definable over the ground
model.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionForcing PartitionTight Encodable RandomGuess IndependentSplitting
  CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r α β γ : ZFSet.{u}} {G U : ZFSet.{u} → Set ℕ}
  {m n : ℕ} {S S' : Set ℕ}

/-- The point of the stage `α`, as a set of natural numbers. -/
def pset (U : ZFSet.{u} → Set ℕ) (α : ZFSet.{u}) : Set ℕ := {n | pt U α n = true}

/-- The set of all points. -/
noncomputable def points (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) :
    ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ α ∈ aleph1In V, x = natSet (pset U α)) (powersetIn V ZFSet.omega)

/-- The set `x` is a branch of `T`. -/
def Meets (T : Set Str) (x : Set ℕ) : Prop :=
  ∀ t : Str, (∀ j b, t[j]? = some b → (b = true ↔ j ∈ x)) → t ∈ T

theorem meets_pset {T : Set Str} : Meets T (pset U α) ↔ InBody T (pt U α) := by
  have hs (k : ℕ) : ∀ j b, (seg (pt U α) k)[j]? = some b → (b = true ↔ j ∈ pset U α) := by
    intro j b h
    obtain ⟨hj, h⟩ := List.getElem?_eq_some_iff.mp h
    simp only [seg, List.getElem_map, List.getElem_range] at h
    rw [← h]
    rfl
  refine ⟨fun h k ↦ h _ (hs k), fun h t ht ↦ ?_⟩
  convert h t.length using 1
  refine List.ext_getElem (by simp) fun i hi hi' ↦ ?_
  have := ht i _ (List.getElem?_eq_getElem hi)
  simp only [seg, List.getElem_map, List.getElem_range]
  rw [Bool.eq_iff_iff, this]
  rfl

theorem Meets.mono {T T' : Set Str} {x : Set ℕ} (h : Meets T x) (hT : T ⊆ T') : Meets T' x :=
  fun t ht ↦ hT (h t ht)

/-- The tuple of points `x` belongs to the box `S`. -/
def Within (S : Set ℕ) (x : List (Pt (points V U))) : Prop :=
  ∀ i y, x[i]? = some y → Meets (tupleOf S i) y.val

/-- The point `y` belongs to a stage after `β`. -/
def After (β : ZFSet.{u}) (y : Pt (points V U)) : Prop :=
  ∃ α ∈ aleph1In V, β ∈ α ∧ y.val = pset U α

/-- The tuple `x` consists of `m` different points of stages after `β`. -/
structure Spot (m : ℕ) (β : ZFSet.{u}) (x : List (Pt (points V U))) : Prop where
  length : x.length = m
  nodup : x.Nodup
  after : ∀ y ∈ x, After β y

/-- The set `S` codes a tuple of trees of the stage `β`, and its entries with index at least `m` are
the full tree. -/
structure IsBox (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) (m : ℕ)
    (β : ZFSet.{u}) (S : Set ℕ) : Prop where
  cond : IsCond V U m S
  tree : ∀ i, tupleOf S i ∈ Trees U β

theorem After.mono {y : Pt (points V U)} (hγβ : γ ∈ β) (h : After β y) :
    After γ y :=
  let ⟨α, hα, hβα, h⟩ := h
  ⟨α, hα, mem_trans_aleph1 hα hγβ hβα, h⟩

theorem Spot.mono {x : List (Pt (points V U))} (hγβ : γ ∈ β)
    (h : Spot m β x) : Spot m γ x :=
  ⟨h.length, h.nodup, fun y hy ↦ (h.after y hy).mono hγβ⟩

theorem Within.mono {x : List (Pt (points V U))} (h : Within S x) (hS : S ⊆ S') : Within S' x :=
  fun i y hi ↦ (h i y hi).mono fun _ ht ↦ hS ht

/-- Entries of a tuple which are full do not matter. -/
theorem within_append {x c : List (Pt (points V U))} (hx : x.length = m)
    (hS : ∀ i, m ≤ i → tupleOf S i = Set.univ) : Within S (x ++ c) ↔ Within S x := by
  refine ⟨fun h i y hi ↦ h i y ?_, fun h i y hi ↦ ?_⟩
  · rw [List.getElem?_append_left (List.getElem?_eq_some_iff.mp hi).1, hi]
  · rcases Nat.lt_or_ge i m with hm | hm
    · exact h i y (by rwa [List.getElem?_append_left (hx ▸ hm)] at hi)
    · exact fun t _ ↦ hS i hm ▸ Set.mem_univ t

/-- Two countable ordinals lie below a third one. -/
theorem exists_max (hβ : β ∈ aleph1In V) (hγ : γ ∈ aleph1In V) :
    ∃ δ ∈ aleph1In V, β ∈ δ ∧ γ ∈ δ :=
  ⟨_, union_mem_aleph1In (succ_mem_aleph1 hβ) (succ_mem_aleph1 hγ),
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)),
    ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _))⟩

theorem exists_real {x : ZFSet.{u}} (hx : x ∈ powersetIn V ZFSet.omega) :
    ∃ S ∈ reals V, natSet S = x := by
  obtain ⟨hxV, hx⟩ := (mem_powersetIn omega_mem).mp hx
  obtain ⟨S, rfl⟩ := exists_natSet hx
  exact ⟨S, hxV, rfl⟩

theorem natSet_mem_powerset (hS : S ∈ reals V) : natSet.{u} S ∈ powersetIn V ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨hS, natSet_subset S⟩

namespace IsSystem

variable (H : IsSystem V ι r G U)

include H

theorem mem_func_iff (hα : α ∈ aleph1In V) : ZFSet.pair α (natSet S) ∈ r ↔ S = U α := by
  have hn := isFunction_of_isFunc H.func
  have hp : ZFSet.pair α (apply r α) ∈ r :=
    pair_apply_mem hn ((dom_eq_of_isFunc H.func).symm ▸ hα)
  rw [(H.stage α hα).2.2.1] at hp
  exact ⟨fun h ↦ natSet_inj (hn.2 _ _ _ h hp), fun h ↦ h ▸ hp⟩

theorem mem_pset (hα : α ∈ aleph1In V) : n ∈ pset U α ↔
    ∃ s : Str, encode ((2 : ℕ), s) ∈ U α ∧ s[n]? = some true := by
  constructor
  · intro h
    refine ⟨seg (pt U α) (n + 1), (H.mem_pointOf hα).mpr ⟨_, rfl⟩, ?_⟩
    rw [List.getElem?_eq_getElem (by simp)]
    simpa [seg, pset] using h
  · rintro ⟨s, hs, h⟩
    obtain ⟨k, rfl⟩ := (H.mem_pointOf hα).mp hs
    obtain ⟨hk, h⟩ := List.getElem?_eq_some_iff.mp h
    simpa [seg, pset] using h

theorem pset_real (hα : α ∈ aleph1In V) : pset U α ∈ reals V := by
  have h := ar_mem (H.real hα)
  have h𝒩 := arithClosed_reals (V := V)
  refine mem_of_ar ?_
  simp only [H.mem_pset hα]
  arith h𝒩 [h]

theorem pset_injective (hα : α ∈ aleph1In V) (hβ : β ∈ aleph1In V) (h : pset U α = pset U β) :
    α = β :=
  H.pt_injective hα hβ (funext fun n ↦ Bool.eq_iff_iff.mpr (Set.ext_iff.mp h n))

theorem pset_mem (hα : α ∈ aleph1In V) : natSet (pset U α) ∈ points V U :=
  ZFSet.mem_sep.mpr ⟨natSet_mem_powerset (H.pset_real hα), α, hα, rfl⟩

omit H in
/-- Every point belongs to a stage. -/
theorem exists_stage_of_pt (y : Pt (points V U)) : ∃ α ∈ aleph1In V, y.val = pset U α :=
  let ⟨α, hα, h⟩ := (ZFSet.mem_sep.mp y.prop).2
  ⟨α, hα, natSet_inj h⟩

/-- The relation between stages and points is definable. -/
theorem exists_pointRel : ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V P ∧
    ∀ α ∈ aleph1In V, ∀ x ∈ reals V, P α (natSet x) ↔ x = pset U α := by
  obtain ⟨Q, hQ, hQ'⟩ := UAr.definable (V := V) (R := fun g x ↦ ∀ n, n ∈ x ↔
    ∃ s : Str, encode ((2 : ℕ), s) ∈ g ∧ s[n]? = some true) (by uarith)
  have hr := H.memr
  have hP := powersetIn_mem (omega_mem (M := V))
  refine ⟨fun α x ↦ ∃ g ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair α g ∈ r ∧ Q g x,
    by zfdef [hQ], fun α hα x hx ↦ ?_⟩
  constructor
  · rintro ⟨g, hg, hαg, h⟩
    obtain ⟨g, kg, rfl⟩ := exists_real hg
    obtain rfl := (H.mem_func_iff hα).mp hαg
    exact Set.ext fun n ↦ ((hQ' _ _ kg hx).mp h n).trans (H.mem_pset hα).symm
  · rintro rfl
    exact ⟨_, natSet_mem_powerset (H.real hα), (H.mem_func_iff hα).mpr rfl,
      (hQ' _ _ (H.real hα) hx).mpr fun n ↦ H.mem_pset hα⟩

/-- **The points form a set of the model.** -/
theorem isSpace_points : IsSpace V (points V U) := by
  obtain ⟨P, hP, hP'⟩ := H.exists_pointRel
  have hω := powersetIn_mem (omega_mem (M := V))
  have ho := aleph1In_mem (M := V)
  refine ⟨?_, ZFSet.sep_subset⟩
  convert sep_mem_of_definable (P := fun x ↦ ∃ α ∈ aleph1In V, P α x) (by zfdef [hP]) hω using 1
  ext x
  simp only [points, ZFSet.mem_sep]
  refine and_congr_right fun hx ↦ exists_congr fun α ↦ and_congr_right fun hα ↦ ?_
  obtain ⟨x, kx, rfl⟩ := exists_real hx
  rw [hP' α hα x kx]
  exact ⟨fun h ↦ natSet_inj h, fun h ↦ h ▸ rfl⟩

/-- **The relation between tuples of late points and their codes.** The first argument codes a tuple
`c` of fixed points, a length `m` and a number `n`. -/
theorem exists_spotRel : ∃ Z : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V Z ∧
    ∀ (c : List (Pt (points V U))) (m n : ℕ), ∀ β ∈ aleph1In V, ∀ z,
      Z (natSet (code c (Nat.pair m n))) β z ↔ ∃ x, Spot m β x ∧ z = natSet (code (x ++ c) n) := by
  obtain ⟨P, hP, hP'⟩ := H.exists_pointRel
  have hU := H.isSpace_points
  have hT := hU.tspace.mem
  have ho := aleph1In_mem (M := V)
  have hPω := powersetIn_mem (omega_mem (M := V))
  obtain ⟨E, hE, hE'⟩ := UAr.definable (V := V) (R := fun C z ↦ ∃ a : ℕ × ℕ × ℕ,
    Nat.pair 0 (Nat.pair a.1 (Nat.pair a.2.1 a.2.2)) ∈ C ∧
      Nat.pair 0 (Nat.pair (a.2.1 + a.1) a.2.2) ∈ z ∧
      (∀ i j, Nat.pair (i + a.2.1 + 1) j ∈ z ↔ Nat.pair (i + 1) j ∈ C) ∧
      ∀ i j, i < a.2.1 → j < a.2.1 → (∀ k, Nat.pair (i + 1) k ∈ z ↔ Nat.pair (j + 1) k ∈ z) →
        i = j) (by uarith [Primrec₂.natPair])
  obtain ⟨L, hL, hL'⟩ := exists_definable3 (N := V) (R := fun C _ i ↦ ∃ a : ℕ × ℕ × ℕ,
    Nat.pair 0 (Nat.pair a.1 (Nat.pair a.2.1 a.2.2)) ∈ C ∧ i < a.2.1) (by
    uarith [Primrec₂.natPair])
  obtain ⟨W, hW, hW'⟩ := exists_definable3 (N := V) (R := fun z y i ↦ ∀ k, k ∈ y ↔
    Nat.pair (i + 1) k ∈ z) (by uarith [Primrec₂.natPair])
  refine ⟨fun C β z ↦ z ∈ tspace (points V U) ∧ E C z ∧ ∀ i ∈ ZFSet.omega.{u}, L C C i →
    ∃ α ∈ aleph1In V, β ∈ α ∧ ∃ y ∈ powersetIn V ZFSet.omega.{u}, P α y ∧ W z y i,
    by zfdef [hE, hL, hW, hP], fun c m n β hβ z ↦ ?_⟩
  have hcode (l : List (Pt (points V U))) (n : ℕ) : code l n ∈ reals V := hU.code_real l n
  have hrow {l : List (Pt (points V U))} {n i : ℕ} (hi : i < l.length) {y : Set ℕ} :
      (∀ k, k ∈ y ↔ Nat.pair (i + 1) k ∈ code l n) ↔ y = l[i].val := by
    simp [hi, Set.ext_iff]
  have ha {a : ℕ × ℕ × ℕ} (h : Nat.pair 0 (Nat.pair a.1 (Nat.pair a.2.1 a.2.2)) ∈
      code c (Nat.pair m n)) : a = (c.length, m, n) := by
    simp only [pair_zero_mem_code, Nat.pair_eq_pair] at h
    exact Prod.ext h.1 (Prod.ext h.2.1 h.2.2)
  constructor
  · rintro ⟨hz, h₁, h₂⟩
    obtain ⟨-, l, n', rfl⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨a, k₁, k₂, k₃, k₄⟩ := (hE' _ _ (hcode _ _) (hcode _ _)).mp h₁
    obtain rfl := ha k₁
    simp only [pair_zero_mem_code, Nat.pair_eq_pair] at k₂
    obtain ⟨hl, rfl⟩ := k₂
    have hd : l.drop m = c := by
      refine List.ext_getElem (by simp; omega) fun i hi hi' ↦ Pt.ext ?_
      have hi₂ : i + m < l.length := by omega
      have := (hrow hi' (n := Nat.pair m n) (y := l[i + m].val)).mp fun k ↦ by
        rw [← k₃]
        simp [hi₂]
      simpa [add_comm m i] using this
    have hlen : (l.take m).length = m := by simp; omega
    refine ⟨l.take m, ⟨hlen, ?_, ?_⟩, by rw [← hd, List.take_append_drop]⟩
    · refine List.nodup_iff_injective_get.mpr fun i j h ↦ Fin.ext (k₄ i j
        (by simpa [hlen] using i.isLt) (by simpa [hlen] using j.isLt) fun k ↦ ?_)
      have hi : (i : ℕ) < l.length := by have := i.isLt; simp at this; omega
      have hj : (j : ℕ) < l.length := by have := j.isLt; simp at this; omega
      have h : l[(i : ℕ)] = l[(j : ℕ)] := by simpa using h
      simp [hi, hj, h]
    · intro y hy
      obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hy
      have him : i < m := by omega
      have hil : i < l.length := by omega
      obtain ⟨α, hα, hβα, y, hy, h, h'⟩ := h₂ _ (zfNat_mem_omega i) ((hL' _ (hcode _ _) _
        (hcode _ _) i).mpr ⟨_, k₁, him⟩)
      obtain ⟨y, ky, rfl⟩ := exists_real hy
      refine ⟨α, hα, hβα, ?_⟩
      rw [← (hP' α hα y ky).mp h, (hrow hil).mp ((hW' _ (hcode _ _) _ ky i).mp h'),
        List.getElem_take]
  · rintro ⟨x, hx, rfl⟩
    have hxi {i : ℕ} (hi : i < m) : i < (x ++ c).length := by simp [hx.length]; omega
    refine ⟨code_mem_tspace _ _, (hE' _ _ (hcode _ _) (hcode _ _)).mpr ⟨(c.length, m, n), by simp,
      by simp [hx.length], fun i j ↦ ?_, fun i j hi hj h ↦ ?_⟩, fun i hi h ↦ ?_⟩
    · simp only [pair_succ_mem_code]
      rw [List.getElem?_append_right (by have := hx.length; omega), hx.length, Nat.add_sub_cancel]
    · have hi' : i < x.length := hx.length ▸ hi
      have hj' : j < x.length := hx.length ▸ hj
      have := (hrow (hxi hj) (y := ((x ++ c)[i]'(hxi hi)).val)).mp fun k ↦ by
        rw [← h k, pair_succ_mem_code, List.getElem?_eq_getElem (hxi hi)]
        simp
      rw [List.getElem_append_left hi', List.getElem_append_left hj'] at this
      exact (List.Nodup.getElem_inj_iff hx.nodup).mp (Pt.ext this)
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨a, h, hi⟩ := (hL' _ (hcode _ _) _ (hcode _ _) i).mp h
      obtain rfl := ha h
      have hi : i < m := hi
      have hi' : i < x.length := hx.length ▸ hi
      obtain ⟨α, hα, hβα, h⟩ := hx.after _ (List.getElem_mem hi')
      refine ⟨α, hα, hβα, _, natSet_mem_powerset (hU.real x[i]), (hP' α hα _ (hU.real _)).mpr h,
        (hW' _ (hcode _ _) _ (hU.real _) i).mpr ((hrow (hxi hi)).mpr ?_)⟩
      rw [List.getElem_append_left hi']

/-- The relation between boxes and codes of tuples in the box is definable. -/
theorem exists_withinRel : ∃ W : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V W ∧
    ∀ S ∈ reals V, ∀ (l : List (Pt (points V U))) (n : ℕ),
      W (natSet S) (natSet (code l n)) ↔ Within S l := by
  obtain ⟨W, hW, hW'⟩ := UAr.definable (V := V) (R := fun S z ↦ ∀ (q : ℕ × ℕ) (i : ℕ),
    Nat.pair 0 (Nat.pair q.1 q.2) ∈ z → i < q.1 → ∀ t : Str,
      (∀ (j : ℕ) (b : Bool), t[j]? = some b → (b = true ↔ Nat.pair (i + 1) j ∈ z)) →
        encode (i, t) ∈ S) (by uarith [Primrec₂.natPair])
  refine ⟨W, hW, fun S hS l n ↦ (hW' S _ hS (H.isSpace_points.code_real l n)).trans ?_⟩
  constructor
  · intro h i y hy t ht
    obtain ⟨hi, rfl⟩ := List.getElem?_eq_some_iff.mp hy
    exact h (l.length, n) i (by simp) hi t fun j b hj ↦ (ht j b hj).trans (by simp [hi])
  · intro h q i hq hi t ht
    simp only [pair_zero_mem_code, Nat.pair_eq_pair] at hq
    have hi : i < l.length := hq.1 ▸ hi
    exact h i _ (List.getElem?_eq_getElem hi) t fun j b hj ↦ (ht j b hj).trans (by simp [hi])

/-- The relation between stages and boxes is definable. The first argument codes the length. -/
theorem exists_boxRel : ∃ B : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V B ∧
    ∀ (c : List (Pt (points V U))) (m n : ℕ), ∀ β ∈ aleph1In V, ∀ S ∈ reals V,
      B (natSet (code c (Nat.pair m n))) β (natSet S) ↔ IsBox V U m β S := by
  have hPω := powersetIn_mem (omega_mem (M := V))
  have hr := H.memr
  obtain ⟨F, hF, hF'⟩ := UAr.definable (V := V) (R := fun C S ↦ ∀ (a : ℕ × ℕ × ℕ) (i : ℕ) (t : Str),
    Nat.pair 0 (Nat.pair a.1 (Nat.pair a.2.1 a.2.2)) ∈ C → a.2.1 ≤ i → encode (i, t) ∈ S) (by
    uarith [Primrec₂.natPair])
  obtain ⟨Q, hQ, hQ'⟩ := UAr.definable (V := V) (R := fun g S ↦ ∃ q : List ℕ,
    (∀ a, a ∈ S → ∃ (i : ℕ) (t : Str), a = encode (i, t)) ∧ ∀ (i : ℕ) (t : Str),
      encode (i, t) ∈ S ↔ ∀ r', q[i]? = some r' → encode ((0 : ℕ), r', t) ∈ g) (by uarith)
  refine ⟨fun C β S ↦ F C S ∧ ∃ g ∈ powersetIn V ZFSet.omega.{u}, ZFSet.pair β g ∈ r ∧ Q g S,
    by zfdef [hF, hQ], fun c m n β hβ S hS ↦ ?_⟩
  beta_reduce
  rw [hF' _ _ (H.isSpace_points.code_real _ _) hS]
  have hf : (∀ (a : ℕ × ℕ × ℕ) (i : ℕ) (t : Str), Nat.pair 0 (Nat.pair a.1 (Nat.pair a.2.1 a.2.2)) ∈
      code c (Nat.pair m n) → a.2.1 ≤ i → encode (i, t) ∈ S) ↔
        ∀ i, m ≤ i → tupleOf S i = Set.univ := by
    constructor
    · exact fun h i hi ↦ Set.eq_univ_of_forall fun t ↦ h (c.length, m, n) i t (by simp) hi
    · intro h a i t ha hi
      simp only [pair_zero_mem_code, Nat.pair_eq_pair] at ha
      exact Set.ext_iff.mp (h i (ha.2.1 ▸ hi)) t |>.mpr trivial
  rw [hf]
  constructor
  · rintro ⟨hf, g, hg, hβg, h⟩
    obtain ⟨g, kg, rfl⟩ := exists_real hg
    obtain rfl := (H.mem_func_iff hβ).mp hβg
    obtain ⟨q, h₁, h₂⟩ := (hQ' _ _ kg hS).mp h
    have he (i : ℕ) : tupleOf S i = entry (treeOf (U β)) q i := Set.ext (h₂ i)
    have ht (i : ℕ) : tupleOf S i ∈ Trees U β := he i ▸ entry_mem (H.admissible hβ) q i
    refine ⟨⟨hS, fun i ↦ ⟨β, hβ, ht i⟩, hf, Set.ext fun a ↦ ⟨fun ha ↦ ?_, ?_⟩⟩, ht⟩
    · obtain ⟨i, t, rfl⟩ := h₁ a ha
      exact ⟨i, t, rfl, ha⟩
    · rintro ⟨i, t, rfl, h⟩
      exact h
  · intro h
    refine ⟨h.cond.full, _, natSet_mem_powerset (H.real hβ), (H.mem_func_iff hβ).mpr rfl,
      (hQ' _ _ (H.real hβ) hS).mpr ?_⟩
    obtain ⟨q, hq⟩ := exists_entry h.tree h.cond.finitary
    refine ⟨q, fun a ha ↦ ?_, fun i t ↦ Set.ext_iff.mp (hq i).symm t⟩
    rw [h.cond.code] at ha
    obtain ⟨i, t, rfl, -⟩ := ha
    exact ⟨i, t, rfl⟩

/-- Boxes of a stage are boxes of every later stage. -/
theorem isBox_mono (hβ : β ∈ aleph1In V) (hγβ : γ ∈ β) (h : IsBox V U m γ S) : IsBox V U m β S :=
  ⟨h.cond, fun i ↦ H.trees_mono hβ hγβ (h.tree i)⟩

/-- Every condition is a box of some stage. -/
theorem exists_isBox (h : IsCond V U m S) : ∃ β ∈ aleph1In V, IsBox V U m β S :=
  let ⟨β, hβ, _, h'⟩ := H.exists_stage h.tree h.finitary zero_mem_aleph1
  ⟨β, hβ, h, h'⟩

/-- The conditions of a countable set are boxes of one stage. -/
theorem exists_isBox_all {D : ZFSet.{u}} (hD : D ∈ V) (hDP : D ⊆ (H.power m).P)
    (hc : IsCountableIn V D) :
    ∃ β ∈ aleph1In V, ∀ S, natSet S ∈ D → IsBox V U m β S := by
  obtain ⟨B, hB, hB'⟩ := H.exists_boxRel
  have hC : natSet (code ([] : List (Pt (points V U))) (Nat.pair m 0)) ∈ V :=
    H.isSpace_points.code_real _ _
  obtain ⟨β, hβ, h⟩ := exists_countable_bound hD hc
    (R := fun s β ↦ B (natSet (code ([] : List (Pt (points V U))) (Nat.pair m 0))) β s)
    (by zfdef [hB]) fun s hs ↦ by
      obtain ⟨S, hS, rfl⟩ := H.exists_isCond (hDP hs)
      obtain ⟨β, hβ, h⟩ := H.exists_isBox hS
      exact ⟨β, hβ, (hB' _ _ _ β hβ S hS.real).mpr h⟩
  refine ⟨β, hβ, fun S hS ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := h _ hS
  have hγ1 := mem_aleph1_trans hγ hβ
  exact H.isBox_mono hβ hγ ((hB' _ _ _ γ hγ1 S (H.mem_power.mp (hDP hS)).real).mp h)

/-- After some stage, two trees of the stage `β` with a common point are compatible. -/
theorem exists_apart (hβ : β ∈ aleph1In V) : ∃ γ ∈ aleph1In V, ∀ T ∈ Trees U β, ∀ T' ∈ Trees U β,
    ∀ y : Pt (points V U), After γ y → Meets T y.val → Meets T' y.val →
      Compat (AllTrees V U) T T' := by
  obtain ⟨P, hP, hP'⟩ := H.exists_pointRel
  obtain ⟨Q, hQ, hQ'⟩ := exists_definable3 (N := V) (R := fun g y k ↦ ∀ t : Str,
    (∀ (j : ℕ) (b : Bool), t[j]? = some b → (b = true ↔ j ∈ y)) →
      encode ((0 : ℕ), k.unpair.1, t) ∈ g ∧ encode ((0 : ℕ), k.unpair.2, t) ∈ g) (by
    uarith [Primrec.unpair])
  have hg : natSet.{u} (U β) ∈ V := H.real hβ
  have hω := omega_mem (M := V)
  have hPω := powersetIn_mem hω
  have ho := aleph1In_mem (M := V)
  let R (k γ : ZFSet.{u}) : Prop := ∀ α ∈ aleph1In V, γ ∈ α → ∀ y ∈ powersetIn V ZFSet.omega.{u},
    P α y → ¬ Q (natSet (U β)) y k
  have hR : Definable2 V R := by zfdef [hP, hQ]
  have hRi {a b : ℕ} {γ : ZFSet.{u}} : R (zfNat (Nat.pair a b)) γ ↔ ∀ α ∈ aleph1In V, γ ∈ α →
      ¬ (Meets (treeOf (U β) a) (pset U α) ∧ Meets (treeOf (U β) b) (pset U α)) := by
    refine forall₂_congr fun α hα ↦ forall_congr' fun _ ↦ ⟨fun h h' ↦ ?_, fun h y hy hαy hQy ↦ ?_⟩
    · refine h _ (natSet_mem_powerset (H.pset_real hα)) ((hP' α hα _ (H.pset_real hα)).mpr rfl)
        ((hQ' _ (H.real hβ) _ (H.pset_real hα) _).mpr fun t ht ↦ ?_)
      simpa only [Nat.unpair_pair] using ⟨h'.1 t ht, h'.2 t ht⟩
    · obtain ⟨y, ky, rfl⟩ := exists_real hy
      obtain rfl := (hP' α hα y ky).mp hαy
      have := (hQ' _ (H.real hβ) _ ky _).mp hQy
      simp only [Nat.unpair_pair] at this
      exact h ⟨fun t ht ↦ (this t ht).1, fun t ht ↦ (this t ht).2⟩
  have hI : ZFSet.sep (fun k ↦ ∃ γ ∈ aleph1In V, R k γ) ZFSet.omega ∈ V :=
    sep_mem_of_definable (by zfdef [hR]) hω
  obtain ⟨γ, hγ, h⟩ := exists_countable_bound hI (isCountableIn_of_subset hI hω
    ZFSet.sep_subset (isCountableIn_omega)) hR fun k hk ↦ (ZFSet.mem_sep.mp hk).2
  refine ⟨γ, hγ, ?_⟩
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ y ⟨α, hα, hγα, hy⟩ ha hb
  by_contra hc
  obtain ⟨δ, hδ, h'⟩ := H.exists_bound_of_not_compat ⟨β, hβ, a, rfl⟩ ⟨β, hβ, b, rfl⟩ hc
  obtain ⟨ε, hε, h⟩ := h (zfNat (Nat.pair a b)) (ZFSet.mem_sep.mpr ⟨zfNat_mem_omega _, δ, hδ,
    hRi.mpr fun α hα hδα h ↦ h' α hα hδα ⟨meets_pset.mp h.1, meets_pset.mp h.2⟩⟩)
  exact hRi.mp h α hα (mem_trans_aleph1 hα hε hγα) ⟨hy ▸ ha, hy ▸ hb⟩

/-- Tuples of late points belong to a member of each sealed set. -/
theorem exists_sealed_box {D : ZFSet.{u}} (hD : D ∈ V) (hDP : D ⊆ (H.power m).P)
    (h : ∀ p ∈ (H.power m).P, ∃ d ∈ D, (H.power m).Compat p d) :
    ∃ β ∈ aleph1In V, ∀ x : List (Pt (points V U)), Spot m β x →
      ∃ S, natSet S ∈ D ∧ IsBox V U m β S ∧ Within S x := by
  obtain ⟨D', hD', hsub, hc, -, α, hα, h⟩ := H.exists_sealed_power hD hDP h
  obtain ⟨γ, hγ, hbox⟩ := H.exists_isBox_all hD' (hsub.trans hDP) hc
  obtain ⟨β, hβ, hαβ, hγβ⟩ := exists_max hα hγ
  refine ⟨β, hβ, fun x hx ↦ ?_⟩
  have hν (i : ℕ) : ∃ ν : ZFSet.{u}, ∀ hi : i < x.length, ν ∈ aleph1In V ∧ β ∈ ν ∧
      x[i].val = pset U ν := by
    by_cases hi : i < x.length
    · obtain ⟨ν, h⟩ := hx.after _ (List.getElem_mem hi)
      exact ⟨ν, fun _ ↦ h⟩
    · exact ⟨∅, fun h ↦ (hi h).elim⟩
  choose ν hν using hν
  have hν (i : ℕ) (hi : i < m) := hν i (hx.length.symm ▸ hi)
  obtain ⟨S, hS, hSx⟩ := h ν (fun i hi ↦ ⟨(hν i hi).1, mem_trans_aleph1 (hν i hi).1 hαβ
    (hν i hi).2.1⟩) fun i hi j hj he ↦ (List.Nodup.getElem_inj_iff hx.nodup
      (hi := hx.length.symm ▸ hi) (hj := hx.length.symm ▸ hj)).mp (Pt.ext (by
        rw [(hν i hi).2.2, (hν j hj).2.2, he]))
  refine ⟨S, hsub hS, H.isBox_mono hβ hγβ (hbox S hS), fun i y hi ↦ ?_⟩
  obtain ⟨hil, rfl⟩ := List.getElem?_eq_some_iff.mp hi
  have him : i < m := hx.length ▸ hil
  rw [(hν i him).2.2]
  exact meets_pset.mpr (hSx i him)

end IsSystem

end TopologyByExample.Forcing.EightModels
