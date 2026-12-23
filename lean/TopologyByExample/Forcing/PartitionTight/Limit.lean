/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Plan
import all TopologyByExample.Forcing.LaverHitting.LimitFusion
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.PPoint.LimitCompare
import TopologyByExample.Forcing.PPoint.LimitFollow
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Limit stages for lines

The extension property of master conditions for lines passes to limit stages by a labelled fusion.
Every table in the submodel is joined at some step, and the tables of the labels are refined from
step to step, so the union of the prefixes forces that all their trees meet the line.

The argument adapts the proof for the hitting sets of the Laver model written by Codex (OpenAI's
AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit PPointLimit.Setup CreatureQSet Encodable PartitionForcing
open ProperIteration (prod_mem_submodel)

variable {M : CTM.{u}} {κ β k p q₀ r s v a b x T C Ω B X n t e W : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {θ N : ZFSet.{u}} {ℓ : Line.{u}} {w w' w₀ : Node}
  {G : Set ZFSet.{u}} {q F H : ℕ → ZFSet.{u}}

/-! ### The first state -/

/-- The table of all pairs. -/
noncomputable def allTable (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) : ZFSet.{u} :=
  ZFSet.prod (P S hβ).P ZFSet.omega

/-- The table of all pairs is positive. -/
theorem posTable_allTable :
    PosTable C Ω (P S hβ).P (P S hβ).le (allTable S hβ) s w :=
  posTable_full (P S hβ).le_refl fun _ h ↦ h

/-- The table of all pairs belongs to the submodel. -/
theorem allTable_mem (E : Ctx S hβ C Ω θ N) : allTable S hβ ∈ N :=
  prod_mem_submodel E.arith.model E.carrier E.arith.omega

/-- The table of all pairs is one of the full tables in the submodel. -/
theorem allTable_tabs (E : Ctx S hβ C Ω θ N) : allTable S hβ ∈ tabs S hβ C Ω N :=
  ZFSet.mem_sep.mpr ⟨allTable_mem E, posTable_allTable, fun r hr ↦
    ⟨r, (P S hβ).le_refl r hr, ZFSet.pair_mem_prod.mpr ⟨hr, nd_mem_omega _⟩⟩⟩

/-- The tree of all nodes meets the line above some node. -/
theorem exists_meets_univ (E : Ctx S hk C Ω θ N)
    (hq : IsNGenericIn M.carrier (P S hk) N q₀)
    (hF : ∀ K, IsGeneric (P S hk) K → q₀ ∈ K →
      Fast C Ω ℓ (reals (genericSubmodel (P S hk) N K))) : ∃ w, Meets C ℓ Set.univ w := by
  obtain ⟨K, hK, hqK⟩ := exists_generic M (P S hk) hq.1
  have hA := (E.extend hK hq hqK).arithClosed
  obtain ⟨w, -, h⟩ := hF K hK hqK Set.univ
    (ar_iff.mp ((show Ar _ (fun w : Node ↦ w = w) by arith hA).of_iff fun _ ↦ by simp))
    ⟨trivial, fun _ _ _ _ ↦ trivial, fun _ _ _ b _ m ↦ by
      obtain ⟨x, hx⟩ := exists_good C b m
      exact ⟨x, hx, trivial⟩⟩
  exact ⟨w, h⟩

/-- The labels at the first stage. The given table is used below the conditions which force that its
tree meets the line. -/
theorem start_labels (E : Ctx S hβ C Ω θ N) (hO : lineRel C ℓ ∈ M.carrier)
    (hk : k ∈ insert κ κ) (hkb : k ⊆ β) (hkN : k ∈ N) (hq : IsNGenericIn M.carrier (P S hk) N q₀)
    (hF : ∀ K, IsGeneric (P S hk) K → q₀ ∈ K →
      Fast C Ω ℓ (reals (genericSubmodel (P S hk) N K)))
    (hp : p ∈ N) (hpP : p ∈ (P S hβ).P) (hT : T ∈ N)
    (hpos : PosTable C Ω (P S hβ).P (P S hβ).le T p w₀) :
    ∃ F ∈ Pool S hβ, ∃ H ∈ LabPool S hβ (labs S hβ C Ω N),
      Valid (P S hβ) ∅ ∅ N ∅ k ∅ q₀ F ∧
      (∀ t, (P S hβ).Le t (restrict p k) → ZFSet.pair t p ∈ F) ∧
      Marked S hβ (lineRel C ℓ) (labs S hβ C Ω N) k q₀ F H ∧
      ∀ a, (P S hk).Le a (restrict p k) → MeetP S hβ (lineRel C ℓ) k T p (nd w₀) a →
        ZFSet.pair a (lab p T w₀) ∈ H := by
  obtain ⟨F, hFp, hv, hfirst⟩ := LaverHitting.start E.arith.model hkb hq.1 hpP hp
  obtain ⟨w₁, hw₁⟩ := exists_meets_univ (E.stage hk hkb hkN) hq hF
  have hP := (P S hβ).P_mem
  have hL := E.labs_mem
  have hle := definable_le (P S hβ)
  have hkM := csIter_mem_M S hk
  have hTM := E.trans hT
  have hpM := E.trans hp
  have hw₀ : nd w₀ ∈ M.carrier := nat_mem _
  have hw₁' : nd w₁ ∈ M.carrier := nat_mem _
  have hlong : longRel ∈ M.carrier := longRel_mem
  have hFM : F ∈ M.carrier := ((mem_powersetIn (prod_mem hP hP)).mp hFp).1
  have hallM : allTable S hβ ∈ M.carrier := prod_mem hP omega_mem
  let O := lineRel C ℓ
  let Y (b : ZFSet.{u}) := (P S hβ).Le b (restrict p k) ∧ MeetP S hβ O k T p (nd w₀) b
  let R (a x : ZFSet.{u}) := a = restrict a k ∧
    ((x = ZFSet.pair p (ZFSet.pair T (nd w₀)) ∧ Y a) ∨
      ∃ s ∈ (P S hβ).P, x = ZFSet.pair s (ZFSet.pair (allTable S hβ) (nd w₁)) ∧
        ZFSet.pair a s ∈ F ∧ ∀ b ∈ (P S hβ).P, b = restrict b k → (P S hβ).Le b a → ¬ Y b)
  have hR : Definable2 M.carrier R := by
    unfold R Y MeetP Wit O
    zfdef [hle]
  let H := ZFSet.pairSep R (P S hβ).P (labs S hβ C Ω N)
  have hH : H ∈ M.carrier := pairSep_mem hR hP hL
  have hx₀ : lab p T w₀ ∈ labs S hβ C Ω N := E.mem_labs.mpr ⟨hpP, hp, hT, hpos⟩
  have hmem {a x} (h : ZFSet.pair a x ∈ H) : a ∈ (P S hβ).P ∧ R a x := by
    obtain ⟨_, h1, _, -, he, h2⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2⟩
  have hnew (a) (ha : (P S hk).Le a (restrict p k)) (hm : MeetP S hβ O k T p (nd w₀) a) :
      ZFSet.pair a (lab p T w₀) ∈ H :=
    ZFSet.mem_pairSep.mpr ⟨a, (lift_le hβ hkb ha).mem_left, _, hx₀, rfl,
      (res_self ha.mem_left).symm, .inl ⟨rfl, lift_le hβ hkb ha, hm⟩⟩
  refine ⟨F, hFp, H, (mem_powersetIn (prod_mem hP hL)).mpr ⟨hH, fun z hz ↦ ?_⟩, hv, hfirst,
    ⟨?_, ?_, ?_⟩, hnew⟩
  · obtain ⟨a, ha, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hx⟩
  · refine (dense_iff hk hkb hq.1).mpr fun v hvq ↦ ?_
    obtain ⟨a, hav, s, hs, has⟩ := (dense_iff hk hkb hq.1).mp hv.dense v hvq
    by_cases h : ∃ b ∈ (P S hβ).P, b = restrict b k ∧ (P S hβ).Le b a ∧ Y b
    · obtain ⟨b, hb, hbk, hba, h1, h2⟩ := h
      have hb' := (prefix_iff (S := S) (hβ := hβ) hk hkb).mpr ⟨hb, hbk⟩
      exact ⟨b, ((csIter_le_iff_of_mem S hk hβ hkb hb' hav.mem_left).mp hba).trans hav, _, hx₀,
        hnew b ((csIter_le_iff_of_mem S hk hβ hkb hb' (res_mem hk hpP)).mp h1) h2⟩
    · push Not at h
      have ha := (lift_le hβ hkb hav).mem_left
      have hsN := (hv.labels a ha s hs has).2.1
      have hx : lab s (allTable S hβ) w₁ ∈ labs S hβ C Ω N :=
        E.mem_labs.mpr ⟨hs, hsN, allTable_mem E, posTable_allTable⟩
      exact ⟨a, hav, _, hx, ZFSet.mem_pairSep.mpr ⟨a, ha, _, hx, rfl,
        (res_self hav.mem_left).symm, .inr ⟨s, hs, rfl, has, h⟩⟩⟩
  · intro t _ s hs T' _ w hw h
    obtain ⟨ht, htk, ⟨he, h1, h2⟩ | ⟨s', -, he, h1, -⟩⟩ := hmem h
    · obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨hfirst t h1, h2⟩
    · obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      refine ⟨h1, ?_⟩
      have ht' := (prefix_iff (S := S) (hβ := hβ) hk hkb).mpr ⟨ht, htk⟩
      have hts := (csIter_le_iff_of_mem S hk hβ hkb ht' (res_mem hk hs)).mp
        (hv.labels t ht s hs h1).1
      refine meetP_of_forall hkb ht' fun K hK htK l ↦ ?_
      obtain ⟨w, -, h⟩ := hw₁ l
      exact ⟨w, ⟨s, mem_quot.mpr ⟨hs, hK.upward htK hts.mem_right hts⟩, (P S hβ).le_refl s hs,
        ZFSet.pair_mem_prod.mpr ⟨hs, nd_mem_omega w⟩⟩, h⟩
  · intro t _ x _ h t' _ x' _ h' ⟨u, hu, hut, hut'⟩
    obtain ⟨ht, htk, h1⟩ := hmem h
    obtain ⟨ht', htk', h1'⟩ := hmem h'
    -- A common extension at the stage `k`.
    have hcross {a a' : ZFSet.{u}} (ha : a ∈ (P S hβ).P) (hak : a = restrict a k)
        (ha' : a' ∈ (P S hβ).P) (hak' : a' = restrict a' k) (h1 : (P S hβ).Le u a)
        (h2 : (P S hβ).Le u a') (hY : Y a)
        (hno : ∀ b ∈ (P S hβ).P, b = restrict b k → (P S hβ).Le b a' → ¬ Y b) : False := by
      have h3 := proj_le hk h1 ((prefix_iff (S := S) (hβ := hβ) hk hkb).mpr ⟨ha, hak⟩)
      have h4 := proj_le hk h2 ((prefix_iff (S := S) (hβ := hβ) hk hkb).mpr ⟨ha', hak'⟩)
      have h5 := lift_le hβ hkb h3
      exact hno _ h5.mem_left (res_self h3.mem_left).symm (lift_le hβ hkb h4)
        ⟨h5.trans hY.1, hY.2.mono h5⟩
    rcases h1 with ⟨rfl, hY⟩ | ⟨s, hs, rfl, hs1, hno⟩ <;>
      rcases h1' with ⟨rfl, hY'⟩ | ⟨s', hs', rfl, hs1', hno'⟩
    · rfl
    · exact (hcross ht htk ht' htk' hut hut' hY hno').elim
    · exact (hcross ht' htk' ht htk hut' hut hY' hno).elim
    · rw [hv.agree t ht s hs hs1 t' ht' s' hs' hs1' ⟨u, hu, hut, hut'⟩]

/-! ### The fusion -/

/-- The sequence of prefixes together with its union and the labels. -/
structure Run (E : Plan S hβ C Ω B X θ N ℓ W e) (p q₀ T : ZFSet.{u}) (w₀ : Node)
    (r : ZFSet.{u}) (q F H : ℕ → ZFSet.{u}) : Prop where
  mem : r ∈ (P S hβ).P
  res : ∀ i, restrict r (stage W i) = q i
  initial : q 0 = q₀
  first : ∀ t, (P S hβ).Le t (restrict p (stage W 0)) → ZFSet.pair t p ∈ F 0
  start : ∀ a, (P S (E.index 0)).Le a (restrict p (stage W 0)) →
    MeetP S hβ (lineRel C ℓ) (stage W 0) T p (nd w₀) a → ZFSet.pair a (lab p T w₀) ∈ H 0
  internal : ∀ i, F i ∈ M.carrier
  internal' : ∀ i, H i ∈ M.carrier
  valid : ∀ i, Valid (P S hβ) ∅ ∅ N ∅ (stage W i) (zfNat i) (q i) (F i)
  marked : ∀ i, Marked S hβ (lineRel C ℓ) (labs S hβ C Ω N) (stage W i) (q i) (F i) (H i)
  step : ∀ i, Progress (P S hβ) (stage W i) (stage W (i + 1)) (q i) (F i) (q (i + 1)) (F (i + 1))
  linked : ∀ i, Linked S hβ (lineRel C ℓ) N (labs S hβ C Ω N) (apply e (zfNat i)) (H i) (H (i + 1))

/-- Perform the fusion in the ground model. -/
theorem Plan.run (E : Plan S hβ C Ω B X θ N ℓ W e)
    (hq : IsNGenericIn M.carrier (P S (E.index 0)) N q₀)
    (hF : ∀ K, IsGeneric (P S (E.index 0)) K → q₀ ∈ K →
      Fast C Ω ℓ (reals (genericSubmodel (P S (E.index 0)) N K)))
    (hp : p ∈ N) (hpP : p ∈ (P S hβ).P) (hT : T ∈ N)
    (hpos : PosTable C Ω (P S hβ).P (P S hβ).le T p w₀) :
    ∃ r q F H, Run E p q₀ T w₀ r q F H := by
  obtain ⟨F₀, hF₀, H₀, hH₀, hv, hfirst, hm, hstart⟩ := start_labels E.ctx E.line_mem (E.index 0)
    (E.sub 0) (E.info 0).1 hq hF hp hpP hT hpos
  have hfast := E.ctx.fastP (E.index 0) (E.sub 0) (E.info 0).1 E.line_mem hq hF
  have hL := E.ctx.labs_mem
  have hN := E.ctx.arith.model.elem.1
  have hP := (P S hβ).P_mem
  have hA := prod_mem (pool_mem S hβ) (powersetIn_mem (prod_mem hP hL))
  have hx := ((prefix_iff (S := S) (hβ := hβ) (E.index 0) (E.sub 0)).mp hq.1).1
  obtain ⟨f, hf, hfn, q, z, he₁, he₂, he, hs⟩ := partial_sequence hP hA hx
    (ZFSet.pair_mem_prod.mpr ⟨hF₀, hH₀⟩)
    (R := Moves S hβ (lineRel C ℓ) (tabs S hβ C Ω N) (labs S hβ C Ω N) N W e)
    (definable_moves E.line_mem E.ctx.tabs_mem hL hN E.mem E.enum_mem)
  have hz (i : ℕ) : ∃ F ∈ Pool S hβ, ∃ H ∈ LabPool S hβ (labs S hβ C Ω N),
      z i = ZFSet.pair F H := by
    have h := apply_mem_codomain hfn (zfNat_mem_omega i)
    rw [he] at h
    exact ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp h).2
  choose F hFp H hHp hzi using hz
  obtain ⟨hF0, hH0⟩ := ZFSet.pair_inj.mp ((hzi 0).symm.trans he₂)
  subst he₁
  have hv' (i : ℕ) : IsNGenericIn M.carrier (P S (E.index i)) N (q i) ∧
      FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) (stage W i) (q i) ∧
      Valid (P S hβ) ∅ ∅ N ∅ (stage W i) (zfNat i) (q i) (F i) ∧
      Marked S hβ (lineRel C ℓ) (labs S hβ C Ω N) (stage W i) (q i) (F i) (H i) := by
    induction i with
    | zero => exact ⟨hq, hfast, hF0 ▸ hv, hF0 ▸ hH0 ▸ hm⟩
    | succ i ih =>
      have h := hs i (hzi i ▸ E.step i ih.1 ih.2.1 (hFp i) (hHp i) ih.2.2.1 ih.2.2.2)
      rw [hzi, hzi] at h
      have h := E.unpack i h
      exact ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1⟩
  have hstep (i : ℕ) := by
    have h := hs i (hzi i ▸ E.step i (hv' i).1 (hv' i).2.1 (hFp i) (hHp i) (hv' i).2.2.1
      (hv' i).2.2.2)
    rw [hzi, hzi] at h
    exact E.unpack i h
  -- The union of the prefixes is a condition.
  let A := N ∪ ZFSet.prod (Pool S hβ) (LabPool S hβ (labs S hβ C Ω N))
  have hW : ZFSet.IsFunc ZFSet.omega (A ∩ β) W := by
    refine ⟨fun z hz ↦ ?_, E.func.2⟩
    obtain ⟨a, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp (E.func.1 hz)
    obtain ⟨hN, hb⟩ := ZFSet.mem_inter.mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_inter.mpr ⟨ZFSet.mem_union.mpr (.inl hN), hb⟩⟩
  have hfA : ZFSet.IsFunc ZFSet.omega (ZFSet.prod (P S hβ).P A) f := by
    refine ⟨fun z hz ↦ ?_, hfn.2⟩
    obtain ⟨a, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hz)
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_union.mpr (.inr hy)⟩⟩
  obtain ⟨r, hr, hres, -⟩ := csIter_limit_union_of_seq S hβ (union_mem hN hA) hf hW E.inc hfA q z he
    (fun i ↦ (hv' i).1.1) (fun i ↦ by
      rw [hzi]
      exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hFp i, hHp i⟩)))
    fun i ↦ (hstep i).1
  exact ⟨r, q, F, H, hr, hres, rfl, hF0 ▸ hfirst, hH0 ▸ hstart,
    fun i ↦ M.model.trans (pool_mem S hβ) (hFp i),
    fun i ↦ ((mem_powersetIn (prod_mem hP hL)).mp (hHp i)).1, fun i ↦ (hv' i).2.2.1,
    fun i ↦ (hv' i).2.2.2, fun i ↦ (hstep i).2.2.2.2.1, fun i ↦ (hstep i).2.2.2.2.2.2⟩

/-! ### The union -/

/-- The labels along a generic set. -/
structure Thread (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (C Ω N : ZFSet.{u})
    (ℓ : Line.{u}) (e : ZFSet.{u}) (G : Set ZFSet.{u}) (x : ℕ → ZFSet.{u}) : Prop where
  isLab : ∀ i, x i ∈ labs S hβ C Ω N
  mem : ∀ i s T w, x i = lab s T w → s ∈ G
  link : ∀ i, Fulfils S hβ (lineRel C ℓ) N (apply e (zfNat i)) (x (i + 1)) (x i)

namespace Run

variable {E : Plan S hβ C Ω B X θ N ℓ W e} (L : Run E p q₀ T w₀ r q F H)

include L

/-- The comparison of labelled prefixes applies with empty P-point data. -/
theorem labelled : Labelled (S := S) (hβ := hβ) (θ := θ) (N := N) (w := W)
    ⟨E.ctx.arith.model, E.index, E.sub, E.grow, E.cof⟩ ∅ ∅ ∅ r q F :=
  ⟨L.mem, L.res, L.internal, L.valid, L.step⟩

/-- A generic set determines a sequence of labels. -/
theorem exists_thread (hG : IsGeneric (P S hβ) G) (hr : r ∈ G) :
    ∃ x : ℕ → ZFSet.{u}, Thread S hβ C Ω N ℓ e G x ∧
      ∀ a ∈ G, ∀ y ∈ labs S hβ C Ω N, ZFSet.pair a y ∈ H 0 → x 0 = y := by
  have hL := E.ctx.labs_mem
  have hx (i : ℕ) : ∃ x ∈ labs S hβ C Ω N, ∃ a ∈ G, a ∈ (P S (E.index i)).P ∧
      ZFSet.pair a x ∈ H i := by
    have hk := E.index i
    have hkb := E.sub i
    have hK := csIter_generic_restrict S hk hβ hkb hG
    have hrk : q i ∈ {p | p ∈ (P S hk).P ∧ p ∈ G} := by
      have h := csIter_le_restrict_self S hk hβ hkb L.mem
      rw [← L.res i]
      exact ⟨res_mem hk L.mem, hG.upward hr h.mem_right h⟩
    have hHM := L.internal' i
    obtain ⟨a, ha, ⟨x, hx, hax⟩, -⟩ := hK.meets_definable_denseBelow hrk
      (Q := fun a ↦ ∃ x ∈ labs S hβ C Ω N, ZFSet.pair a x ∈ H i) (by zfdef) fun v _ hv ↦ by
        obtain ⟨a, ha, h⟩ := (dense_iff hk hkb (L.labelled.prefix_mem i)).mp (L.marked i).dense v hv
        exact ⟨a, ha.mem_left, ha, h⟩
    exact ⟨x, hx, a, ha.2, ha.1, hax⟩
  choose x hxL a haG haP hax using hx
  have huniq (i) (b) (hb : b ∈ G) (y) (hy : y ∈ labs S hβ C Ω N) (h : ZFSet.pair b y ∈ H i) :
      x i = y := by
    obtain ⟨u, hu, h1, h2⟩ := hG.directed (haG i) hb
    exact (L.marked i).agree _ (hG.subset (haG i)) _ (hxL i) (hax i) b (hG.subset hb) y hy h
      ⟨u, hG.subset hu, h1, h2⟩
  refine ⟨x, ⟨hxL, fun i s T w h ↦ ?_, fun i ↦ ?_⟩, huniq 0⟩
  · obtain ⟨hsP, -, hT, -⟩ := E.ctx.mem_labs.mp (h ▸ hxL i)
    have h0 : ZFSet.pair (a i) (lab s T w) ∈ H i := h ▸ hax i
    have h1 := ((L.marked i).label _ (hG.subset (haG i)) s hsP T (E.ctx.trans hT) _
      (nd_mem_omega w) h0).1
    obtain ⟨u, hu, hur, hua⟩ := hG.directed hr (haG i)
    have h2 := L.labelled.below_choice i hur (haP i) hua hsP h1
    exact hG.upward hu hsP h2
  · obtain ⟨b, -, y, hy, h1, h2, h3⟩ := L.linked i _ (hG.subset (haG (i+1))) _ (hxL (i+1))
      (hax (i+1))
    rwa [huniq i b (hG.upward (haG (i+1)) h1.mem_right h1) y hy h2]

end Run

namespace Thread

variable {x : ℕ → ZFSet.{u}} (L : Thread S hβ C Ω N ℓ e G x)

include L

/-- Later tables are finer. -/
theorem finer {i j : ℕ} (hij : i ≤ j) : ∀ s T w s' T' w', x i = lab s T w →
    x j = lab s' T' w' → (s ∈ (P S hβ).P → (P S hβ).Le s' s) ∧
      Finer S hβ (lineRel C ℓ) T' (nd w') T (nd w) := by
  induction hij with
  | refl =>
    intro s T w s' T' w' h h'
    obtain ⟨rfl, rfl, rfl⟩ := lab_inj (h.symm.trans h')
    refine ⟨(P S hβ).le_refl s, fun r _ u hu h1 h2 ↦ ⟨u, hu, h1, h2, ?_⟩⟩
    obtain ⟨u, rfl⟩ := exists_node.mp ⟨u, hu, rfl⟩
    exact mem_nodeRel.mpr le_rfl
  | @step j _ ih =>
    intro s T w s' T' w' h h'
    obtain ⟨_, _, _, s₁, T₁, w₁, s₂, T₂, w₂, -, h1, h2, h3, -, -, -, h4, -⟩ := (L.link j).unpack
    obtain ⟨rfl, rfl, rfl⟩ := lab_inj (h'.symm.trans h2)
    obtain ⟨h5, h6⟩ := ih s T w s₁ T₁ w₁ h h1
    refine ⟨fun hs ↦ h3.trans (h5 hs), fun r hr u hu h7 h8 ↦ ?_⟩
    obtain ⟨v, hv, h9, h10, h11⟩ := h4 r hr u hu h7 h8
    obtain ⟨v', hv', h12, h13, h14⟩ := h6 r hr v hv h9 h10
    obtain ⟨u, rfl⟩ := exists_node.mp ⟨u, hu, rfl⟩
    obtain ⟨v, rfl⟩ := exists_node.mp ⟨v, hv, rfl⟩
    obtain ⟨v', rfl⟩ := exists_node.mp ⟨v', hv', rfl⟩
    exact ⟨_, hv', h12, h13, mem_nodeRel.mpr
      ((mem_nodeRel.mp h11).trans (mem_nodeRel.mp h14))⟩

/-- Tasks with long nodes occur arbitrarily late. -/
theorem long (E : Plan S hβ C Ω B X θ N ℓ W e) (i l : ℕ) :
    ∃ j ≥ i, ∃ s T w, x (j + 1) = lab s T w ∧ l ≤ w.length ∧ ZFSet.pair s (nd w) ∈ T := by
  have key (i : ℕ) : ∀ l, ∃ j ≥ i, ∃ U D, ∃ y : Node, apply e (zfNat j) =
      ZFSet.pair U (ZFSet.pair D (nd y)) ∧ l ≤ y.length := by
    induction i with
    | zero =>
      intro l
      have hm := E.ctx.arith.model
      have ht : ZFSet.pair (allTable S hβ) (ZFSet.pair (P S hβ).P (nd (List.replicate l 0))) ∈
          tasks S hβ C Ω N := by
        refine ZFSet.mem_sep.mpr ⟨elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
          (allTable_mem E.ctx) (elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
            E.ctx.carrier (E.ctx.arith.nat _)), _, allTable_tabs E.ctx, _, E.ctx.carrier, _,
              nd_mem_omega _, rfl, fun r hr ↦ ⟨r, hr, (P S hβ).le_refl r hr, hr⟩⟩
      obtain ⟨n, hn, hnt⟩ := E.enum.2 _ ht
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨j, Nat.zero_le _, _, _, _, apply_eq_of_mem (isFunction_of_isFunc E.enum.1) hnt,
        by simp⟩
    | succ i ih =>
      intro l
      obtain ⟨_, _, y, _, _, _, _, _, _, h1, -⟩ := (L.link i).unpack
      obtain ⟨j, hj, U, D, y', h2, h3⟩ := ih (l + y.length + 1)
      refine ⟨j, ?_, U, D, y', h2, by omega⟩
      rcases hj.eq_or_lt with rfl | hj
      · obtain rfl := nd_injective (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (h1.symm.trans h2)).2).2
        omega
      · exact hj
  obtain ⟨j, hj, U, D, y, h1, h2⟩ := key i l
  obtain ⟨_, _, y', _, _, _, s, T, w, h3, -, h4, -, -, h5, h6, -⟩ := (L.link j).unpack
  obtain rfl := nd_injective (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (h1.symm.trans h3)).2).2
  exact ⟨j, hj, s, T, w, h4, h2.trans h5, h6⟩

/-- If a table is coarser than the table of a label, then its tree meets the line. -/
theorem meets (E : Plan S hβ C Ω B X θ N ℓ W e) {i : ℕ}
    {s₁ T₁ U : ZFSet.{u}} {w₁ v : Node} (hx : x i = lab s₁ T₁ w₁)
    (hfin : Finer S hβ (lineRel C ℓ) T₁ (nd w₁) U (nd v)) (hs : (P S hβ).Le s₁ s) :
    Meets C ℓ (treeAt (quot S hβ β G) (P S hβ).le U s) v := by
  intro l
  obtain ⟨j, hj, s', T', w', h1, h2, h3⟩ := L.long E i l
  obtain ⟨h4, h5⟩ := L.finer (Nat.le_succ_of_le hj) _ _ _ _ _ _ hx h1
  have h6 := h4 hs.mem_left
  have hs' := L.mem _ _ _ _ h1
  obtain ⟨u, hu, h7, h8, h9⟩ := h5 s' h6.mem_left _ (nd_mem_omega w') h3
    (mem_nodeRel.mpr ⟨List.prefix_rfl, fun j x hj hx ↦ by
      have := (List.getElem?_eq_some_iff.mp hx).1
      omega⟩)
  obtain ⟨u', hu', h10, h11, h12⟩ := hfin s' h6.mem_left u hu h7 h8
  obtain ⟨u, rfl⟩ := exists_node.mp ⟨u, hu, rfl⟩
  obtain ⟨u', rfl⟩ := exists_node.mp ⟨u', hu', rfl⟩
  exact ⟨u', ⟨s', mem_quot.mpr ⟨h6.mem_left, (res_self h6.mem_left).symm ▸ hs'⟩, h6.trans hs, h10⟩,
    (mem_nodeRel.mp h11).1, h2.trans ((mem_nodeRel.mp h9).trans (mem_nodeRel.mp h12)),
    (mem_nodeRel.mp h11).2⟩

/-- For each task there is a label which fulfils it. -/
theorem task (E : Plan S hβ C Ω B X θ N ℓ W e) {U D : ZFSet.{u}}
    (hU : U ∈ tabs S hβ C Ω N) (hD : D ∈ N)
    (hd : ∀ r ∈ (P S hβ).P, ∃ r' ∈ (P S hβ).P, (P S hβ).Le r' r ∧ r' ∈ D) :
    ∃ i s T w, x i = lab s T w ∧ s ∈ D ∧
      ∃ v : Node, Finer S hβ (lineRel C ℓ) T (nd w) U (nd v) := by
  have hm := E.ctx.arith.model
  have ht : ZFSet.pair U (ZFSet.pair D (nd [])) ∈ tasks S hβ C Ω N :=
    ZFSet.mem_sep.mpr ⟨elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
      (ZFSet.mem_sep.mp hU).1 (elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
        hD (E.ctx.arith.nat _)), U, hU, D, hD, _, nd_mem_omega _, rfl, hd⟩
  obtain ⟨n, hn, hnt⟩ := E.enum.2 _ ht
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨U', D', y, _, _, _, s, T, w, h1, -, h2, -, h3, -, -, -, v, h4⟩ := (L.link j).unpack
  rw [apply_eq_of_mem (isFunction_of_isFunc E.enum.1) hnt] at h1
  obtain ⟨rfl, h5⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h5
  exact ⟨j + 1, s, T, w, h2, h3, v, h4⟩

end Thread

namespace Run

variable {E : Plan S hβ C Ω B X θ N ℓ W e} (L : Run E p q₀ T w₀ r q F H)

include L

/-- The union is generic over the submodel. -/
theorem generic : IsNGenericIn M.carrier (P S hβ) N r := by
  refine ⟨L.mem, fun D hd _ hden v hv ↦ ?_⟩
  obtain ⟨G, hG, hvG⟩ := exists_generic M (P S hβ) hv.mem_left
  obtain ⟨x, hx, -⟩ := L.exists_thread hG (hG.upward hvG L.mem hv)
  obtain ⟨i, s, T, w, h1, h2, -⟩ := hx.task E (allTable_tabs E.ctx) hd fun r hr ↦ by
    obtain ⟨a, ha, har⟩ := hden r hr
    exact ⟨a, har.mem_left, har, ha⟩
  obtain ⟨-, hsN, -, -⟩ := E.ctx.mem_labs.mp (h1 ▸ hx.isLab i)
  obtain ⟨u, hu, huv, hus⟩ := hG.directed hvG (hx.mem i s T w h1)
  exact ⟨s, ZFSet.mem_inter.mpr ⟨h2, hsN⟩, u, hG.subset hu, huv, hus⟩

/-- The union is a master condition for the given condition. -/
theorem master (hp : p ∈ (P S hβ).P) : Master (P S hβ) N (stage W 0) q₀ p r := by
  refine ⟨(L.res 0).trans L.initial, L.generic, fun v hv hvr hvp ↦ ?_⟩
  have ha := res_mem (E.index 0) hv
  have hle := proj_le (E.index 0) hvp (res_mem (E.index 0) hp)
  exact L.labelled.below_choice 0 hvr ha (csIter_le_restrict_self S (E.index 0) hβ (E.sub 0) hv)
    hp (L.first _ (lift_le hβ (E.sub 0) hle))

/-- The union forces that the trees of all tables in the submodel meet the line. -/
theorem fastP : FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) β r := by
  refine (fastP_iff (hk := hβ) (fun _ h ↦ h) L.mem).mpr fun U hU v hv ↦ ?_
  obtain ⟨G, hG, hvG⟩ := exists_generic M (P S hβ) hv.mem_left
  obtain ⟨x, hx, -⟩ := L.exists_thread hG (hG.upward hvG L.mem hv)
  obtain ⟨i, s, T, w, h1, -, w', h2⟩ := hx.task E hU E.ctx.carrier fun r hr ↦
    ⟨r, hr, (P S hβ).le_refl r hr, hr⟩
  have hs := hG.subset (hx.mem i s T w h1)
  have h3 := hx.meets E h1 h2 ((P S hβ).le_one s hs)
  obtain ⟨u, -, hu, h⟩ := exists_meetP (hk := hβ) (fun _ h ↦ h) E.line_mem
    (E.ctx.trans (ZFSet.mem_sep.mp hU).1) (P S hβ).one_mem_P hG h3 hvG
  exact ⟨u, hu, w', h⟩

/-- The tree of the given table meets the line in the extension, if it does so at the first
stage. -/
theorem follows (hpN : p ∈ N) (hT : T ∈ N)
    (hpos : PosTable C Ω (P S hβ).P (P S hβ).le T p w₀) (hG : IsGeneric (P S hβ) G)
    (hr : r ∈ G) (hp : p ∈ G)
    (hm : Meets C ℓ (treeAt (quot S hβ (stage W 0) G) (P S hβ).le T p) w₀) :
    Meets C ℓ (treeAt (quot S hβ β G) (P S hβ).le T p) w₀ := by
  obtain ⟨x, hx, hfirst⟩ := L.exists_thread hG hr
  have hk := E.index 0
  have hkb := E.sub 0
  have hpP := hG.subset hp
  have hK := csIter_generic_restrict S hk hβ hkb hG
  have hpK : restrict p (stage W 0) ∈ {p | p ∈ (P S hk).P ∧ p ∈ G} := by
    have h := csIter_le_restrict_self S hk hβ hkb hpP
    exact ⟨res_mem hk hpP, hG.upward hp h.mem_right h⟩
  rw [← quot_restrict hk] at hm
  obtain ⟨a, ha, hap, h⟩ := exists_meetP hkb E.line_mem (E.ctx.trans hT) hpP hK hm hpK
  have h0 := hfirst a ha.2 _ (E.ctx.mem_labs.mpr ⟨hpP, hpN, hT, hpos⟩) (L.start a hap h)
  exact hx.meets E h0 (hx.finer le_rfl _ _ _ _ _ _ h0 h0).2 ((P S hβ).le_refl p hpP)

end Run

/-- The set of tasks belongs to the model. -/
theorem tasks_mem (E : Ctx S hβ C Ω θ N) : tasks S hβ C Ω N ∈ M.carrier := by
  have hN := E.arith.model.elem.1
  have hP := (P S hβ).P_mem
  have hL := definable_le (P S hβ)
  have ht := E.tabs_mem
  exact sep_mem_of_definable (by zfdef [hL]) hN

/-- **The limit step**, including the empty iteration. -/
public theorem extendsAt_limit (hlim : ∀ γ ∈ β, insert γ γ ∈ β)
    (ih : ∀ l (hl : l ∈ insert κ κ), l ∈ β → ExtendsAt S C Ω B X hl) :
    ExtendsAt S C Ω B X hβ := by
  intro θ N ℓ k q p T w₀ hk E hB hX hℓ hkb hkN hq hF hp hpP hT hpos
  have hm := E.arith.model
  have hb := csIter_isOrdinal S hβ
  have hβN := csIter_reflect_ord S hm.mem hm.regular hm.omega hm.elem hβ E.carrier
  rcases (csIter_isOrdinal S hk).mem_trichotomous hb with hlt | rfl | hgt
  · obtain ⟨W, hW, hWf, hz, hi, hc⟩ := csIter_limit_cofinal_seq hm.mem hm.regular hm.omega hm.elem
      (csIter_mem_M S hβ) hb hlim hlt hkN
    have ht : ZFSet.pair (allTable S hβ) (ZFSet.pair (P S hβ).P (nd [])) ∈ tasks S hβ C Ω N :=
      ZFSet.mem_sep.mpr ⟨elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
        (allTable_mem E) (elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
          E.carrier (E.arith.nat _)), _, allTable_tabs E, _, E.carrier, _,
            nd_mem_omega _, rfl, fun r hr ↦ ⟨r, hr, (P S hβ).le_refl r hr, hr⟩⟩
    obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn (tasks_mem E) omega_mem ht
      (isCountableIn_of_subset (tasks_mem E) hm.elem.1 (fun _ h ↦ (ZFSet.mem_sep.mp h).1)
        hm.elem.2.1)
    have hz' : stage W 0 = k := hz
    subst k
    have H : Plan S hβ C Ω B X θ N ℓ W e := ⟨E, hB, hX, hℓ, hW, hWf, hi, hc, he, hen, ih⟩
    obtain ⟨r, Q, F, H', L⟩ := H.run hq hF hp hpP hT hpos
    refine ⟨r, L.master hpP, fun G hG hrG ↦ ⟨?_, fun hpG ↦ L.follows hp hT hpos hG hrG hpG⟩⟩
    exact E.fast hβ (fun _ h ↦ h) hβN H.line_mem L.generic L.fastP hG hrG
  · refine ⟨q, ⟨res_self hq.1, hq, fun v _ _ hv ↦ ?_⟩, fun G hG hqG ↦ ⟨hF G hG hqG, fun _ h ↦ h⟩⟩
    rwa [res_self hpP] at hv
  · exact (ZFSet.mem_irrefl β (hkb hgt)).elim

/-- For an iteration of limit length it suffices to prove the successor step. -/
public theorem extendsAt_of_succ (S : CSIterSpec M κ) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hsucc : ∀ γ (hγ : γ ∈ κ), ExtendsAt S C Ω B X (ZFSet.mem_insert_of_mem _ hγ) →
      ExtendsAt S C Ω B X (ZFSet.mem_insert_of_mem _ (hlim γ hγ))) :
    ∀ {α : ZFSet.{u}} (hα : α ∈ insert κ κ), ExtendsAt S C Ω B X hα := by
  intro α
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    intro hα
    have ha := csIter_isOrdinal S hα
    change ExtendsAt S C Ω B X hα
    rcases Classical.em (∀ γ ∈ α, insert γ γ ∈ α) with h | h
    · refine extendsAt_limit (S := S) (hβ := hα) h fun δ hδ hd ↦ ?_
      exact ih δ.rank (hrk ▸ ZFSet.rank_lt_of_mem hd) rfl hδ
    push Not at h
    obtain ⟨γ, hg, hnot⟩ := h
    have heq : α = insert γ γ := by
      rcases (ZFSet.isOrdinal_succ (ha.mem hg)).mem_trichotomous ha with h | h | h
      · exact (hnot h).elim
      · exact h.symm
      rcases ZFSet.mem_insert_iff.mp h with hEq | hlt
      · exact (ZFSet.mem_irrefl α (hEq ▸ hg)).elim
      exact (ZFSet.mem_irrefl α (ha.isTransitive.mem_trans hlt hg)).elim
    subst α
    have hγ := csIter_subset_kappa S hα hg
    change ExtendsAt S C Ω B X (ZFSet.mem_insert_of_mem _ (hlim γ hγ))
    exact hsucc γ hγ (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hg) rfl
      (ZFSet.mem_insert_of_mem _ hγ))

end TopologyByExample.Forcing.PartitionTight
