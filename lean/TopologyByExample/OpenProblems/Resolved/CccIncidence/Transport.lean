/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Protect

/-!
# Transporting a ladder test

A single finite support in the left model can control all relevant labels
on both sides. The fixed parameter tag yields pointwise transfer of the
ladder relation for labels and ordinals in the first model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit PartitionTight

variable {θ K L h I v : ZFSet.{u}}

/-- Choose an internal finite support containing every relevant left label,
including the preimages of the relevant right labels. -/
theorem support (H : IsoPair V θ K L h) (hi : I ∈ K) (hv : v ∈ b3FinSubsetsIn V I) :
    ∃ u ∈ b3FinSubsetsIn V I, u ∈ K ∧
      ∀ i ∈ I, i ∈ K → (i ∈ v ∨ apply h i ∈ v) → i ∈ u := by
  have hm := H.model₁
  have hvf := ((mem_finSubsetsIn_iff (hm.trans hi)).mp hv).2
  have hs : Set.Finite {i | i ∈ K ∧ apply h i ∈ v} :=
    Set.Finite.of_injOn (f := apply h) (fun _ hi ↦ hi.2)
      (fun _ hx _ hy e ↦ H.inj hx.1 hy.1 e) hvf
  let s := {i | i ∈ I ∧ i ∈ K ∧ (i ∈ v ∨ apply h i ∈ v)}
  have hf : s.Finite := (hvf.union hs).subset fun _ h ↦
    h.2.2.imp_right fun h' ↦ ⟨h.2.1, h'⟩
  obtain ⟨u, -, -, he⟩ := CohenSymmetry.realise_finite (M := V) hf (fun _ h ↦ hm.trans h.2.1)
  have huf : {x | x ∈ u}.Finite := hf.subset fun _ h ↦ (he _).mp h
  exact ⟨u, (mem_finSubsetsIn_iff (hm.trans hi)).mpr
    ⟨fun _ h ↦ ((he _).mp h).1, huf⟩, hm.finite_mem hi huf (fun _ h ↦ ((he _).mp h).2.1),
    fun i h₁ h₂ h₃ ↦ (he i).mpr ⟨h₁, h₂, h₃⟩⟩

namespace Ladder

variable (T : Ladder V) {i j x y a b t u v α β γ δ e f p q z r : ZFSet.{u}}

variable (H : Pair T.scheme T.I θ K L h)

include H

/-- The parameter tag yields the ground data needed for elementarity and transfer. -/
theorem parameters : T.scheme.sets ∈ K ∧ T.rules ∈ K ∧ (T.I ∈ K ∧ apply h T.I = T.I) ∧
    (T.graph ∈ K ∧ apply h T.graph = T.graph) := by
  obtain ⟨hs, hr⟩ := H.unpair_fixed H.tag.1 H.tag.2
  obtain ⟨hr, ht⟩ := H.unpair_fixed hr.1 hr.2
  exact ⟨hs.1, hr.1, H.unpair_fixed ht.1 ht.2⟩

/-- The ladder table is read the same way on a label and its image. -/
theorem map_has (hi : i ∈ K) (ha : α ∈ Model.height V K) (hx : x ∈ Model.height V K) :
    T.Has i α x ↔ T.Has (apply h i) α x := by
  obtain ⟨hak, hao⟩ := ZFSet.mem_inter.mp ha
  obtain ⟨hxk, hxo⟩ := ZFSet.mem_inter.mp hx
  have hm := H.iso.model₁
  have hg := (T.parameters H).2.2.2
  have he := H.iso.mem_iff (hm.pair hi (hm.pair hak hxk)) hg.1
  rw [H.iso.map_pair hi (hm.pair hak hxk), H.iso.map_pair hak hxk, H.value hao hak,
    H.value hxo hxk, hg.2] at he
  exact he

/-- A test computed from data in the first submodel belongs to it. -/
theorem internal_ban (hu : u ∈ T.supports) (huk : u ∈ K)
    (hb : β ∈ Model.height V K) (hf : f ∈ b3FinSubsetsIn V (Model.height V K)) :
    T.ban u β f ∈ K := by
  have hm := H.iso.model₁
  obtain ⟨hs, -, ⟨hi, -⟩, hg, -⟩ := T.parameters H
  obtain ⟨hbk, hbo⟩ := ZFSet.mem_inter.mp hb
  have ho := hm.aleph1 hbk
  have hfk := fin_height hm hbk hf
  have hn : ∃ x, x ∈ K := ⟨_, hbk⟩
  have hf' := fin_mono (trans aleph1In_mem hm.height_mem) aleph1In_mem
    (isOrdinal_aleph1In.isTransitive _ hm.height_mem) hf
  have hz := (T.rule hu hbo hf').1
  have hd : BDef K (fun ρ ↦ T.IsBan u β f (ρ 0)) := by
    unfold IsBan Has
    simp only [iff_iff_implies_and_implies]
    bdef hn
  obtain ⟨y, hy, hys, he⟩ := pick_bounded hm hs (R := T.IsBan u β f)
    hd ⟨_, hz, (T.isBan_iff T.ban_subset).mpr rfl⟩
  rwa [(T.isBan_iff (T.scheme.mem_sets.mp hys).2).mp he] at hy

/-- An internal test controlling a support on both sides controls the merged extension. -/
theorem transfer_avoid (hp : p ∈ side T.scheme.system K) (hq : q ∈ side T.scheme.system K)
    (hu : ∀ i ∈ T.I, i ∈ K → (i ∈ v ∨ apply h i ∈ v) → i ∈ u)
    (hb : β ∈ Model.height V K) (ha : Avoid p q (T.ban u β f)) :
    Avoid (both h p) (both h q) (T.ban v β f) := by
  intro t ht hz
  obtain ⟨i, hi, x, hx, rfl, hiv, hbad⟩ := T.of_ban hz
  rcases ZFSet.mem_union.mp ht with ht | ht
  · have hik := (H.point_mem hq ht).1
    exact ZFSet.mem_union.mpr (.inl (ha _ ht
      (T.mem_ban.mpr ⟨hi, hx, hu _ hi hik (.inl hiv), hbad⟩)))
  obtain ⟨G, hG, -⟩ := H.reverse
  obtain ⟨hil, hxl⟩ := hG.point_mem (H.image hq) ht
  obtain ⟨j, hj, rfl⟩ := H.iso.preimage hil
  have hi' := (T.parameters H).2.2.1
  have hjI := (H.iso.mem_iff hj hi'.1).mpr (hi'.2.symm ▸ hi)
  have hxk := H.iso.mem_left hxl (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hx)
  have ht' := (H.map_point hq hj hx hxk).mpr ht
  rw [← T.map_has H hj hb (ZFSet.mem_inter.mpr ⟨hxk, hx⟩)] at hbad
  have hpt := ha _ ht' (T.mem_ban.mpr ⟨hjI, hx, hu _ hjI hj (.inr hiv), hbad⟩)
  exact ZFSet.mem_union.mpr (.inr ((H.map_point hp hj hx hxk).mp hpt))

end Ladder

end TopologyByExample.Forcing.ENS
