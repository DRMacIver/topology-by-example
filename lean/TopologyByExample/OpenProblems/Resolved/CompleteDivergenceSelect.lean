/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergencePromise
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Selection from a bounded positive family of exits

In A. Dow's construction in *Compact C-closed spaces need not be sequential*, the
second type of stage handles the exits below a fixed countable ordinal. A single
generic filter works for every positive family in the intermediate model. The order
may be given by any test relation with false diagonal.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Promise

open TopologyByExample.Forcing TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {O d e L R G Y : ZFSet.{u}}

/-- The part of genericity used at the stage. -/
structure Generic (V : Set ZFSet.{u}) (O L G : ZFSet.{u}) : Prop where
  sub : G ⊆ O
  dir : ∀ p ∈ G, ∀ q ∈ G, ∃ r ∈ G, ZFSet.pair r p ∈ L ∧ ZFSet.pair r q ∈ L
  meet : ∀ D ∈ V, (∀ p ∈ O, ∃ q ∈ D, q ∈ O ∧ ZFSet.pair q p ∈ L) → ∃ p ∈ G, p ∈ D

/-- All finite systems of tests admit a simultaneous witness. -/
def Positive (V : Set ZFSet.{u}) [TransitiveModel V] (O R Y : ZFSet.{u}) : Prop :=
  ∀ J ∈ b3FinSubsetsIn V O, ∃ i ∈ Y, ∀ j ∈ J, ZFSet.pair i j ∈ R

/-- A generic filter contains a condition protecting any given test. -/
theorem protect (h : Codes V O d e) (ho : O ∈ V) (hd : d ∈ V) (hl : Order e L R)
    (hg : Generic V O L G) {j : ZFSet.{u}} (hj : j ∈ O) :
    ∃ p ∈ G, ∃ s ∈ b3FinSubsetsIn V d, ∃ H ∈ b3FinSubsetsIn V O, At e p s H ∧ j ∈ H := by
  have hs := b3FinSubsetsIn_mem hd
  have ht := b3FinSubsetsIn_mem ho
  have he := h.mem
  have hm := trans ho hj
  let D := ZFSet.sep (fun p ↦ ∃ s ∈ b3FinSubsetsIn V d, ∃ H ∈ b3FinSubsetsIn V O,
    At e p s H ∧ j ∈ H) O
  have hD : D ∈ V := sep_mem_of_definable (by unfold At; zfdef) ho
  have dense (p) (hp : p ∈ O) : ∃ q ∈ D, q ∈ O ∧ ZFSet.pair q p ∈ L := by
    obtain ⟨s, ha, H, hb, hc⟩ := h.decode hp
    obtain ⟨hH, fH⟩ := (mem_finSubsetsIn_iff ho).mp hb
    have hi : insert j H ∈ b3FinSubsetsIn V O := (mem_finSubsetsIn_iff ho).mpr
      ⟨fun _ hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h' ↦ h' ▸ hj) (hH ·), finite_insert fH⟩
    obtain ⟨q, hq, hk⟩ := h.code ha hi
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, s, ha, _, hi, hk, ZFSet.mem_insert _ _⟩, hq,
      (hl hk hc).mpr ⟨fun _ a ↦ a, fun _ a ↦ ZFSet.mem_insert_of_mem _ a, fun _ a b ↦ (b a).elim⟩⟩
  obtain ⟨p, hp, ha⟩ := hg.meet D hD dense
  exact ⟨p, hp, (ZFSet.mem_sep.mp ha).2⟩

/-- A positive family contributes exits outside every prescribed finite set. -/
theorem hit (h : Codes V O d e) (ho : O ∈ V) (hd : d ∈ V) (hsd : d ⊆ O)
    (hl : Order e L R) (hf : ∀ i ∈ d, ZFSet.pair i i ∉ R) (hg : Generic V O L G)
    (hy : Y ∈ V) (hys : Y ⊆ d) (hpos : Positive V O R Y)
    {F : ZFSet.{u}} (hF : F ∈ b3FinSubsetsIn V d) :
    ∃ p ∈ G, ∃ s ∈ b3FinSubsetsIn V d, ∃ H ∈ b3FinSubsetsIn V O,
      At e p s H ∧ ∃ i ∈ s, i ∈ Y ∧ i ∉ F := by
  have hs := b3FinSubsetsIn_mem hd
  have ht := b3FinSubsetsIn_mem ho
  have he := h.mem
  have hm := trans hs hF
  let D := ZFSet.sep (fun p ↦ ∃ s ∈ b3FinSubsetsIn V d, ∃ H ∈ b3FinSubsetsIn V O,
    At e p s H ∧ ∃ i ∈ s, i ∈ Y ∧ i ∉ F) O
  have hD : D ∈ V := sep_mem_of_definable (by unfold At; zfdef) ho
  have dense (p) (hp : p ∈ O) : ∃ q ∈ D, q ∈ O ∧ ZFSet.pair q p ∈ L := by
    obtain ⟨s, ha, H, hb, hc⟩ := h.decode hp
    obtain ⟨hH, fH⟩ := (mem_finSubsetsIn_iff ho).mp hb
    obtain ⟨hF', fF⟩ := (mem_finSubsetsIn_iff hd).mp hF
    have hu : H ∪ F ∈ b3FinSubsetsIn V O := (mem_finSubsetsIn_iff ho).mpr
      ⟨fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (hH ·) (fun a ↦ hsd (hF' a)), finite_union fH fF⟩
    obtain ⟨i, hi, hi'⟩ := hpos _ hu
    have hn : i ∉ F := fun h' ↦ hf i (hys hi) (hi' i (ZFSet.mem_union.mpr (.inr h')))
    obtain ⟨ha', fa⟩ := (mem_finSubsetsIn_iff hd).mp ha
    have hi'' : insert i s ∈ b3FinSubsetsIn V d := (mem_finSubsetsIn_iff hd).mpr
      ⟨fun _ hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h' ↦ h' ▸ hys hi) (ha' ·),
        finite_insert fa⟩
    obtain ⟨q, hq, hk⟩ := h.code hi'' hb
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hq, _, hi'', H, hb, hk, i, ZFSet.mem_insert _ _, hi, hn⟩,
      hq, (hl hk hc).mpr ⟨fun _ a ↦ ZFSet.mem_insert_of_mem _ a, fun _ a ↦ a, ?_⟩⟩
    intro x hx hn' j hj
    rw [(ZFSet.mem_insert_iff.mp hx).resolve_right hn']
    exact hi' j (ZFSet.mem_union.mpr (.inl hj))
  obtain ⟨p, hp, ha⟩ := hg.meet D hD dense
  exact ⟨p, hp, (ZFSet.mem_sep.mp ha).2⟩


/-- In the larger model, the exits in the positive family that appeared in
the generic stems form an infinite set passing each test modulo a finite set. -/
theorem select (h : Codes V O d e) (ho : O ∈ V) (hd : d ∈ V) (hsd : d ⊆ O)
    (hl : Order e L R) (hf : ∀ i ∈ d, ZFSet.pair i i ∉ R) (hg : Generic V O L G)
    (hy : Y ∈ V) (hys : Y ⊆ d) (hpos : Positive V O R Y) (hw : V ⊆ W) (hG : G ∈ W) :
    ∃ Z ∈ W, Z ⊆ Y ∧ ¬IsFiniteIn W Z ∧
      ∀ j ∈ O, ∃ s ∈ b3FinSubsetsIn W d, ∀ i ∈ Z, i ∉ s → ZFSet.pair i j ∈ R := by
  have hs := hw (b3FinSubsetsIn_mem hd)
  have ht := hw (b3FinSubsetsIn_mem ho)
  have he := hw h.mem
  let Z := ZFSet.sep (fun i ↦ ∃ p ∈ G, ∃ s ∈ b3FinSubsetsIn V d, ∃ H ∈ b3FinSubsetsIn V O,
    At e p s H ∧ i ∈ s) Y
  have hZ : Z ∈ W := sep_mem_of_definable (by unfold At; zfdef) (hw hy)
  refine ⟨Z, hZ, ZFSet.sep_subset, fun hz ↦ ?_, fun j hj ↦ ?_⟩
  · have hfZ : Z ∈ b3FinSubsetsIn W d := (mem_b3FinSubsetsIn (hw hd)).mpr
      ⟨hZ, fun _ hi ↦ hys (ZFSet.mem_sep.mp hi).1, hz⟩
    rw [mem_finSubsetsIn_iff (hw hd), ← mem_finSubsetsIn_iff hd] at hfZ
    obtain ⟨p, hp, s, ha, H, hb, hc, i, hi, hi', hn⟩ :=
      hit h ho hd hsd hl hf hg hy hys hpos hfZ
    exact hn (ZFSet.mem_sep.mpr ⟨hi', p, hp, s, ha, H, hb, hc, hi⟩)
  · obtain ⟨p, hp, s, ha, H, -, hc, hj'⟩ := protect h ho hd hl hg hj
    refine ⟨s, (mem_finSubsetsIn_iff (hw hd)).mpr ((mem_finSubsetsIn_iff hd).mp ha), ?_⟩
    intro i hi hn
    obtain ⟨-, q, hq, t, -, J, -, hq', hi'⟩ := ZFSet.mem_sep.mp hi
    obtain ⟨r, hr, hrp, hrq⟩ := hg.dir _ hp _ hq
    obtain ⟨_, -, _, -, hr'⟩ := h.decode (hg.sub hr)
    exact ((hl hr' hc).mp hrp).2.2 _ (((hl hr' hq').mp hrq).1 hi') hn j hj'

end TopologyByExample.OpenProblems.Resolved.Dow.Promise
