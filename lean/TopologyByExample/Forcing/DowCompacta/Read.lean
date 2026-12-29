/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Levels

/-!
# Reading finite sets at a bounded stage

For a family of finite subsets of a limit ordinal, use one nice name.
A member is read by a stage when both the member and the support of
one witnessing condition lie below the stage. Evaluating the same name
on the restricted filter gives the required intermediate approximation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel FSFrame

variable {M : CTM.{u}} {I : FSFrame M.carrier} {G : Set ZFSet.{u}} {book d b : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
  {N : ZFSet.{u} → CTM.{u}}

private theorem small_support (hm : b ∈ M.carrier) (hl : IsLimitOrdinal b)
    {p a : ZFSet.{u}} (hp : p ∈ I.conds b) (ha : a ∈ finSubsetsIn M.carrier b) :
    ∃ x ∈ b, a ⊆ x ∧ dom p ⊆ x := by
  obtain ⟨hpM, hs, -, hf⟩ := (I.mem_conds hm).mp hp
  obtain ⟨haM, has, haf⟩ := (mem_finSubsetsIn hm).mp ha
  have hu : a ∪ dom p ⊆ b := by
    intro t ht
    rcases ZFSet.mem_union.mp ht with h | h
    · exact has h
    obtain ⟨v, hv⟩ := mem_dom.mp h
    exact (ZFSet.pair_mem_prod.mp (hs hv)).1
  obtain ⟨x, hx, hx'⟩ := exists_bound_finite_subset_limit hl.1 hl.2.1 hl.2.2 hu
    (isFiniteIn_union haM (dom_mem hpM) haf hf)
  exact ⟨x, hx, fun _ h ↦ hx' (ZFSet.mem_union.mpr (.inl h)),
    fun _ h ↦ hx' (ZFSet.mem_union.mpr (.inr h))⟩

/-- The trace condition for the intermediate models of a ccc finite support iteration. -/
theorem Levels.traces (l : Levels I hb hbf G N d) (h : b ∈ insert d d)
    (hccc : HasCCC M.carrier (I.poset book hb hbf b (l.bound _ h)))
    (hl : IsLimitOrdinal b) : Traces N b := by
  intro A hA ha
  have hm := I.stage_mem (l.bound b h)
  let Y := finSubsetsIn M.carrier b
  have hy : Y ∈ M.carrier := finSubsetsIn_mem hm
  have hsub : A ⊆ Y := fun _ h ↦ (mem_finSubsetsIn_iff hm).mpr (ha _ h)
  have hex : A ∈ (M.extend _ (l.gen b h)).carrier := l.ext b h ▸ hA
  obtain ⟨τ, hτ, hτn, he⟩ := hex
  obtain ⟨F, hf, -, hv⟩ := I.exists_nice_name hb hbf (l.bound b h) hccc hy hτ hτn
  have hfM := ((mem_funsIn hy (cntSubsetsIn_mem (I.conds_mem I.L_mem))).mp hf).1
  have hval : nameValue Y F (cut I G b) = A := by
    rw [l.filter_eq h, hv _ (l.gen b h) (he.symm ▸ hsub), he]
  let R (a x : ZFSet.{u}) := a ⊆ x ∧ ∃ p ∈ apply F a, p ∈ cut I G b ∧ dom p ⊆ x
  have hfm := l.ground h hfM
  have hgm := l.cut_mem h
  have hr : Definable2 (N b).carrier R := by unfold R; zfdef
  refine ⟨R, hr, ?_, ?_⟩
  · intro a haA
    obtain ⟨hay, p, hp, hpg⟩ := mem_nameValue.mp (show a ∈ nameValue Y F (cut I G b) by
      rwa [hval])
    obtain ⟨x, hx, hs, hdom⟩ := small_support hm hl (I := I) (ZFSet.mem_sep.mp hpg).1 hay
    exact ⟨x, hx, hs, p, hp, hpg, hdom⟩
  intro c hc _
  have hc' := l.before h hc
  have hcm := I.stage_mem (l.bound c hc')
  have hbc := hl.1.isTransitive _ hc
  have hg := l.ground hc'
  let C := nameValue Y F (cut I G c) ∩ finSubsetsIn M.carrier c
  have hcV : C ∈ (N c).carrier := inter_mem
    (nameValue_mem (hg hy) (hg hfM) (l.cut_mem hc')) (hg (finSubsetsIn_mem hcm))
  refine ⟨C, hcV, fun _ h ↦ (mem_finSubsetsIn_iff hcm).mp (ZFSet.mem_inter.mp h).2, ?_, ?_⟩
  · intro a ham
    obtain ⟨hay, p, hp, hpg⟩ := mem_nameValue.mp (ZFSet.mem_inter.mp ham).1
    obtain ⟨hpc, hpG⟩ := ZFSet.mem_sep.mp hpg
    rw [← hval]
    exact mem_nameValue.mpr ⟨hay, p, hp, ZFSet.mem_sep.mpr ⟨I.conds_mono hcm hm hbc hpc, hpG⟩⟩
  rintro a ham x hx ⟨hs, p, hp, hpg, hdom⟩
  have hxc := (hl.1.mem hc).isTransitive _ hx
  obtain ⟨hpb, hpG⟩ := ZFSet.mem_sep.mp hpg
  exact ZFSet.mem_inter.mpr ⟨mem_nameValue.mpr ⟨hsub ham, p, hp,
    ZFSet.mem_sep.mpr ⟨(I.mem_conds_iff hcm hm hbc).mpr ⟨hpb, hdom.trans hxc⟩, hpG⟩⟩,
    mem_finSubsetsIn_of_finite hcm (ha _ ham).2 (hs.trans hxc)⟩

end TopologyByExample.Forcing.DowCompacta
