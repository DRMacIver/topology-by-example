/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.LimitMap
public import TopologyByExample.Forcing.Capture.Iteration.Pure.CoverCuts
public import TopologyByExample.Forcing.Boolean.Dense

/-!
# Order and compatibility at a limit

Order is detected at proper cuts. For compatibility we can cut beyond
the finitely many clashes of two guides. The glued map therefore preserves
the order and reflects compatibility before one invokes any pure decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
  {i j k δ f g p q x : ZFSet.{u}} {K : C.Iter f δ} {L : C.Iter g δ}

/-- Any sequence of cuts covering one support eventually passes all guide clashes. -/
theorem Cuts.agree_later (H : Cuts V i δ x) (hp : C.Valid δ p) (hq : C.Valid δ q)
    (hx : ∀ k ∈ dom q, ∃ n ∈ ZFSet.omega, k ∈ apply x n) :
    ∃ n ∈ ZFSet.omega, Agree (restrict (guide p C.indices) (δ \ apply x n))
      (restrict (guide q C.indices) (δ \ apply x n)) := by
  obtain ⟨n, hn, h⟩ := H.finite (C.sys.coherent hp.pattern hq.pattern) (by
    rintro k ⟨-, m, -, hq', -⟩
    exact hx _ (hq.dom_eq ▸ mem_dom.mpr ⟨m, hq'⟩))
  refine ⟨n, hn, fun k a b ha hb ↦ ?_⟩
  obtain ⟨ha, hk⟩ := pair_mem_restrict.mp ha
  exact Classical.byContradiction fun hne ↦ (ZFSet.mem_sdiff.mp hk).2
    (h k ⟨a, b, ha, (pair_mem_restrict.mp hb).1, hne⟩)

/-- Compatible prefixes and agreeing tails imply compatibility. -/
theorem Iter.compat_of_prefix (I : C.Iter f δ) (J : C.Iter f j) (h : j ⊆ δ)
    (hp : C.Valid δ p) (hq : C.Valid δ q)
    (hc : J.poset.Compat (restrict p j) (restrict q j))
    (ha : Agree (restrict (guide p C.indices) (δ \ j)) (restrict (guide q C.indices) (δ \ j))) :
    I.poset.Compat p q := by
  obtain ⟨_, -, hr, hr'⟩ := hc
  obtain ⟨s, hs, hs', -⟩ := I.meet_over J h hp hq hr hr' ha
  exact ⟨s, hs.mem_left, hs, hs'⟩

/-- To test the order, it suffices to compare prefixes covering every
coordinate of the weaker condition. -/
theorem Iter.le_of_cuts (I : C.Iter f δ) (hp : C.Valid δ p) (hq : C.Valid δ q)
    (h : ∀ k ∈ dom q, ∃ j, ∃ hj : j ∈ δ, k ∈ j ∧
      (I.stage j hj).poset.Le (restrict p j) (restrict q j)) : I.poset.Le p q := by
  have hh (k) (hk : k ∈ dom q) :
      k ∈ dom p ∧ Test f k (restrict p k) (apply p k) (apply q k) := by
    obtain ⟨j, hj, hkj, hl⟩ := h _ hk
    have he := ((I.stage j hj).le_iff.mp hl).2.2
    have hx : k ∈ dom (restrict q j) := by
      rw [dom_restrict]
      exact ZFSet.mem_inter.mpr ⟨hk, hkj⟩
    have hy := he.1 hx
    rw [dom_restrict] at hy
    have hkp := (ZFSet.mem_inter.mp hy).1
    have ht := he.2 k hx
    rw [restrict_twice ((I.ord.mem hj).isTransitive _ hkj), apply_restrict hp.fn hkp hkj,
      apply_restrict hq.fn hk hkj] at ht
    exact ⟨hkp, ht⟩
  exact (I.le_iff_extends hp hq).mpr ⟨fun k hk ↦ (hh k hk).1, fun k hk ↦ (hh k hk).2⟩

namespace LimitMap

variable (D : LimitMap K L i)

/-- Restriction commutes with the glued map. -/
theorem cut_image (hj : j ∈ δ) (hij : i ⊆ j) (hp : C.Valid δ p) :
    restrict (D.map p) j = apply (D.stage j hj hij).fn (restrict p j) := by
  rw [D.cut_map hj hij hp, part, D.graph j hj hij]

/-- On conditions already in the prefix the map is exactly the original embedding. -/
theorem map_stage (hj : j ∈ δ) (hij : i ⊆ j) (hp : p ∈ (K.stage j hj).poset.P) :
    D.map p = apply (D.stage j hj hij).fn p := by
  have hp' := (K.stage j hj).mem_iff.mp hp
  have hv := hp'.mono (K.ord.isTransitive _ hj)
  have hu := D.valid hv
  have h : C.Valid j (D.map p) := { hu with
    bound := by
      intro k hk
      by_contra hki
      obtain ⟨n, -, -, -, hn, -⟩ := hu.parts hk
      have h' := (D.map_letter hv (hu.bound hk) (fun h ↦ hki (hij h))).mp hn
      exact hki (hp'.bound (hp'.dom_eq ▸ mem_dom.mpr ⟨n, h'⟩)) }
  rw [← h.cut_eq (fun _ h ↦ h : j ⊆ j), D.cut_image hj hij hv, hp'.cut_eq (fun _ h ↦ h)]

theorem map_one : D.map K.poset.one = L.poset.one :=
  (D.map_stage D.first (fun _ h ↦ h) (K.stage _ D.first).poset.one_mem_P).trans
    (D.stage _ D.first (fun _ h ↦ h)).map_one

theorem mono (h : K.poset.Le p q) : L.poset.Le (D.map p) (D.map q) := by
  have hp := K.mem_iff.mp h.mem_left
  have hq := K.mem_iff.mp h.mem_right
  refine L.le_of_cuts (D.valid hp) (D.valid hq) fun k hk ↦ ?_
  obtain ⟨j, hj, hij, hkj⟩ := D.after ((D.valid hq).bound hk)
  have hl := K.cut_le (K.stage _ hj) h
  refine ⟨j, hj, hkj, ?_⟩
  rw [D.cut_image hj hij hp, D.cut_image hj hij hq]
  exact (D.stage j hj hij).mono _ hl.mem_left _ hl.mem_right hl

theorem compat (hp : p ∈ K.poset.P) (hq : q ∈ K.poset.P)
    (hc : L.poset.Compat (D.map p) (D.map q)) : K.poset.Compat p q := by
  have hp' := K.mem_iff.mp hp
  have hq' := K.mem_iff.mp hq
  obtain ⟨x, H, hx⟩ := exists_cuts K.mem K.ord D.limit D.first
    (dom_mem hq'.mem) hq'.bound hq'.countable
  obtain ⟨n, hn, ha⟩ := H.agree_later hp' hq' hx
  have hj := H.inside n hn
  have hij := H.lower hn
  let J := K.stage _ hj
  let J' := L.stage _ hj
  refine K.compat_of_prefix J (K.ord.isTransitive _ hj) hp' hq' ?_ ha
  refine (D.stage _ hj hij).compat_of_apply (J.mem_iff.mpr (hp'.cut J.mem))
    (J.mem_iff.mpr (hq'.cut J.mem)) ?_
  rw [← D.cut_image hj hij hp', ← D.cut_image hj hij hq']
  obtain ⟨r, -, hrp, hrq⟩ := hc
  have hl := L.cut_le J' hrp
  exact ⟨_, hl.mem_left, hl, L.cut_le J' hrq⟩

end LimitMap

end TopologyByExample.Forcing.CaptureIteration.Plan
