/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Accumulation
public import TopologyByExample.Forcing.SplittingLimit.Search.Targets

/-!
# Refining a target into the lower level

If a designated perfect set works for the target then it meets a cylinder at the lower
level where every point works. The cylinder can also be taken disjoint from any given
closed countable set. For a finite family of targets choose a finite family of cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H J a b j t d U C Q : ZFSet.{u}}

theorem System.covered (h : System V H J) (ha : a ∈ aleph1In V) (hb : b ∈ aleph1In V)
    (hab : a ⊆ b) (hd : d ∈ apply H a) (hu : U ∈ basic V b) (hc : Covers H a b d U) :
    ∃ B ∈ basic V a, Hits d B ∧ ∀ y, Hits y B → Covers H a b y U := by
  have ha' := trans aleph1In_mem ha
  obtain ⟨x, hx, hx'⟩ := h.onto a ha b hb hab _ hd
  obtain ⟨B, hB, hh, he⟩ := (h.closed b hb).exists_basic (trans aleph1In_mem hb) ha' hab
    (h.level hb) hx hu (fun _ hy hy' ↦ hc _ hy (hy'.trans hx'))
  have hs := inter_hits (x := x) (basic_support ha' hB)
  refine ⟨B, hB, hx' ▸ hs.mpr hh, fun y hy z hz hz' ↦ he _ hz ?_⟩
  exact (inter_hits (basic_support ha' hB)).mp (hz' ▸ hy)

theorem System.region (h : System V H J) (ha : a ∈ aleph1In V) (hb : b ∈ aleph1In V)
    (hab : a ⊆ b) (hj : j ∈ J) (hja : fst j ⊆ a) (ht : t ∈ apply H a)
    (hu : U ∈ basic V b) (hw : Within H a b (lift H a j) t U)
    (hQ : Q ∈ V) (hc : Closed V a Q) (hn : IsCountableIn V Q) :
    ∃ B ∈ basic V a, Meets V H j B ∧ ∀ y, Hits y B → y ≠ t ∧ y ∉ Q ∧ Covers H a b y U := by
  have ha' := trans aleph1In_mem ha
  obtain ⟨d, hd, hne, hd'⟩ := hw
  have hd₀ := (mem_lift.mp hd).1
  obtain ⟨B, hB, hh, he⟩ := h.covered ha hb hab hd₀ hu hd'
  obtain ⟨W, hW, hw, hnt, hw'⟩ := exists_refine_ne ha' (h.subset _ ha _ hd₀)
    (h.subset _ ha _ ht) hne hB hh
  have hp := h.lifted _ hj _ ha hja
  have hl := lift_mem h.mem ha' (trans h.reg hj)
  obtain ⟨x, hx, hx', hnx⟩ := hp.exists_outside ha' hl hW ⟨d, hd, hw⟩ hQ hn
  have hn : ¬ Adh V a Q x := fun hh ↦ hnx (hc.2 x (hp.1.1 hx) hh)
  unfold Adh at hn
  push Not at hn
  obtain ⟨Y, hY, hy, hy'⟩ := hn
  have hf := union_mem_finSubsetsIn ha' (mem_basic hY).2.1 (mem_basic hW).2.1
  have hm := hood_mem (x := x) ha' hf
  refine ⟨_, hm, (h.meets_iff ha hja hm).mpr ⟨x, hx, hits_self⟩, fun y hh ↦ ?_⟩
  have hyw := hx'.of_hood (fun _ hi ↦ ZFSet.mem_union.mpr (.inr hi)) hh
  exact ⟨fun h ↦ hnt (h ▸ hyw), fun h ↦ hy' y h
    (hy.of_hood (fun _ hi ↦ ZFSet.mem_union.mpr (.inl hi)) hh), he _ (hw' _ hyw)⟩

theorem System.regions (h : System V H J) (ha : a ∈ aleph1In V) (hb : b ∈ aleph1In V)
    (hab : a ⊆ b) (hj : j ∈ J) (hja : fst j ⊆ a) (ht : t ∈ apply H a)
    (hc : C ∈ finSubsetsIn V (basic V b)) (hw : ∀ U ∈ C, Within H a b (lift H a j) t U) :
    ∃ F ∈ finSubsetsIn V (basic V a), (∀ B ∈ F, Meets V H j B) ∧
      ∀ D, (∀ B ∈ F, ∃ x ∈ D, Hits x B) → ∀ U ∈ C, Within H a b D t U := by
  have ha' := trans aleph1In_mem ha
  have hv := basic_mem (trans aleph1In_mem hb)
  have hs := subset_of_mem_finSubsetsIn hv hc
  choose! W hW hm he using fun U hU ↦ h.region ha hb hab hj hja ht (hs hU)
    (hw U hU) (empty_mem V) (closed_empty ha') (isCountableIn_of_finite (empty_mem V) (by simp))
  obtain ⟨F, hF, hF'⟩ := exists_mem_finSubsetsIn (basic_mem ha')
    ((finite_of_mem_finSubsetsIn hv hc).image W)
    (by rintro _ ⟨U, hu, rfl⟩; exact hW U hu)
  refine ⟨F, hF, fun B hb ↦ ?_, fun D hd U hu ↦ ?_⟩
  · obtain ⟨U, hu, rfl⟩ := (hF' B).mp hb
    exact hm _ hu
  obtain ⟨d, hd, hh⟩ := hd _ ((hF' _).mpr ⟨U, hu, rfl⟩)
  have h' := he U hu d hh
  exact ⟨d, hd, h'.1, h'.2.2⟩

end TopologyByExample.Forcing.SplittingLimit
