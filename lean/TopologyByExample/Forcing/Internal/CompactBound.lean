/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.LocalBases
public import TopologyByExample.Forcing.Internal.PerfectLocal
public import TopologyByExample.Forcing.Internal.AmbientCovers

/-!
# A cardinal bound for first countable compact Hausdorff spaces

Close a small set under sequence limits and under one witness outside
each finite family of basic opens which fails to cover the space.
After ω₁ stages the union is closed. Compactness then rules out a
point outside that union. All the operations, including the recursion,
are performed in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}

private theorem closing_step (hh : Hausdorff S.carrier S.opens) (b : LocalBases S)
    (C : ZFSet.{u}) (hc : C ∈ powersetIn M S.carrier) (h : Small M C) :
    ∃ Y ∈ powersetIn M S.carrier, Small M Y ∧
      (limits M S.carrier S.opens C ⊆ Y ∧ ∀ F ∈ finSubsetsIn M (b.over C),
        (∃ x ∈ S.carrier, x ∉ ZFSet.sUnion F) → ∃ x ∈ Y, x ∉ ZFSet.sUnion F) := by
  obtain ⟨hm, hs⟩ := (mem_powersetIn S.carrier_mem).mp hc
  have hu := b.over_mem hm
  have hsm := (b.small_over hm hs h).finite_parts hu
  obtain ⟨D, hd, hsd, he⟩ := hsm.witnesses (finSubsetsIn_mem hu) S.carrier_mem
    (P := fun F x ↦ x ∉ ZFSet.sUnion F)
  obtain ⟨hdm, hd'⟩ := (mem_powersetIn S.carrier_mem).mp hd
  have hl : limits M S.carrier S.opens C ∈ M := by in_model
  refine ⟨_, (mem_powersetIn S.carrier_mem).mpr ⟨union_mem hl hdm, fun _ hy ↦ ?_⟩,
    (h.seqLimits S.carrier_mem S.opens_mem hm hh).union hsd hl hdm,
    fun _ hy ↦ ZFSet.mem_union.mpr (.inl hy), fun F hf hn ↦ ?_⟩
  · exact (ZFSet.mem_union.mp hy).elim (fun h ↦ (mem_limits.mp h).1) (fun h ↦ hd' h)
  · obtain ⟨x, hx, hnx⟩ := he F hf hn
    exact ⟨x, ZFSet.mem_union.mpr (.inr hx), hnx⟩

/-- Only the small closed subspaces have to be compact. -/
theorem FirstCountable.small_of_closed (hf : FirstCountable M S.carrier S.opens)
    (hc : ∀ D : S.Part, Small M D.val → D.IsClosed → Compact M D.val D.traces)
    (hh : Hausdorff S.carrier S.opens) :
    Small M S.carrier := by
  obtain ⟨b⟩ := hf.bases (S := S)
  obtain ⟨s, h⟩ := Stages.run S.carrier_mem (closing_step hh b)
    (by unfold LocalBases.over; in_model [b.bases.mem])
  let D := S.part s.part
  have hseq := s.seqClosed (X := S.carrier) (τ := S.opens) fun i hi ↦ (h i hi).1
  have hd : D.IsClosed := (hf.frechet (S := S) TransitiveModel.countableChoice).sequential
    _ s.part hseq
  refine s.small_total.of_subset S.carrier_mem D.mem fun x hx ↦ ?_
  by_contra hn
  let B := ZFSet.sep (fun U ↦ x ∉ U) (b.over D.val)
  have hB : B ∈ powersetIn M S.opens := by
    refine (mem_powersetIn S.opens_mem).mpr ⟨sep_mem_of_definable
      (by in_model) (b.over_mem D.mem), fun _ hu ↦ b.over_subset D.subset (ZFSet.mem_sep.mp hu).1⟩
  have hcov : Covers D.val B := by
    intro y hy
    obtain ⟨U, hu, hyu, hxu⟩ := hh.t1 y (D.subset hy) x hx (fun h ↦ hn (h ▸ hy))
    obtain ⟨V, hv, hs⟩ := b.refines _ (D.subset hy) U hu hyu
    exact ⟨V, ZFSet.mem_sep.mpr ⟨(b.mem_over D.subset).mpr ⟨y, hy, hv⟩, fun h ↦ hxu (hs h)⟩,
      b.contains _ (D.subset hy) _ hv⟩
  obtain ⟨F, hf, hF⟩ := (hc D s.small_total hd).ambient hB hcov
  obtain ⟨hm, hs, hfin⟩ := (mem_finSubsetsIn (trans (powersetIn_mem S.opens_mem) hB)).mp hf
  obtain ⟨α, ha, hb⟩ := b.bounded s hm (fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).1)
    (isCountableIn_of_isFiniteIn hm hfin)
  have ht := b.over_mem (sUnion_mem (ran_mem (restrict_mem s.sets.mem (trans aleph1In_mem ha))))
  have hnx : x ∉ ZFSet.sUnion F := by
    intro hx
    obtain ⟨U, hu, hxu⟩ := ZFSet.mem_sUnion.mp hx
    exact (ZFSet.mem_sep.mp (hs hu)).2 hxu
  obtain ⟨y, hy, hn⟩ := (h α ha).2 F ((mem_finSubsetsIn ht).mpr ⟨hm, hb, hfin⟩) ⟨x, hx, hnx⟩
  exact hn (ZFSet.mem_sUnion.mpr (hF y (s.mem_total.mpr ⟨α, ha, hy⟩)))

/-- Arhangelskiĭ's bound for first countable compacta, inside a model of ZFC. -/
theorem FirstCountable.small_compact (hf : FirstCountable M S.carrier S.opens)
    (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens) :
    Small M S.carrier :=
  hf.small_of_closed (S := S) (fun _ _ hd ↦ hc.closed_subspace hd) hh

end TopologyByExample.Forcing.Internal
