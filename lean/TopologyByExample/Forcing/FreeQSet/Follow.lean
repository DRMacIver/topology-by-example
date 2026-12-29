/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Successor
public import TopologyByExample.Forcing.HechlerSplitting.Coupling

/-!
# Extending one side at a successor stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

open Book

variable {hβ : β ∈ aleph2In M.carrier}

/-- Extend a prescribed label to a tuple, imposing no restriction at coordinates
outside the submodel. -/
private theorem Setup.match_one (h : Setup B R e T A) (hk : Frame B e T A θ K ξ)
    (hpos : ∅ ∈ β) (hg : Realises B e T A K ξ m c (B.index_lt hβ) p G)
    (hf : Fresh B T K β G) (hs : Strong B e T A (B.index_lt hβ))
    (i : ι) {a : ZFSet.{u}} (ha : a ∈ aleph1In M.carrier) :
    ∃ x : ι → ZFSet.{u}, x i = a ∧ (∀ j, x j ∈ aleph1In M.carrier) ∧
      Ready B e T A K ξ m c β G x := by
  have hn : β ≠ ∅ := fun he ↦ ZFSet.mem_irrefl _ (he ▸ hpos)
  by_cases hb : β ∈ K
  · obtain ⟨x, he, hx, hr⟩ := h.lift (hβ := hβ) hk.toInside hb hpos hg.generic hg.agree
      hf (hs.rows h) i ha
    exact ⟨x, he, hx, fun he ↦ (hn he).elim, fun _ _ ↦ hr⟩
  exact ⟨fun _ ↦ a, rfl, fun _ ↦ ha, fun he ↦ (hn he).elim, fun _ he ↦ (hb he).elim⟩

/-- Adding a column gives a stronger tuple in the successor order. -/
theorem append_le (B : Book M) (hβ : β ∈ aleph2In M.carrier)
    {a b u : ZFSet.{u}} (hu : u ∈ fsDomain M.carrier β) (hb : b ∈ aleph1In M.carrier)
    (ha : a ∈ fsDomain M.carrier β) (hle : (B.poset (B.index_lt hβ)).Le u a) :
    (B.poset (B.index_succ hβ)).Le (insert (ZFSet.pair β b) u) a := by
  have hi := B.index_lt hβ
  refine insert_le hβ hu hb (domain_mono (B.index_succ hβ) hi (subset_insert_self β) ha)
    ?_ fun _ hd ↦ ?_
  · rwa [restrict_eq_self_of_mem_fsDomain (B.index_mem hi) ha]
  exact (ZFSet.mem_irrefl _ (pair_mem_condition hi ha (dom_apply hi ha hd).2).1).elim

/-- If one side has a prescribed extension at the next stage, the other sides can
follow it. Their earlier conditions may need strengthening. -/
theorem Strong.follow [Finite ι] [Nonempty ι] (hs : Strong B e T A (B.index_lt hβ))
    (h : Setup B R e T A) (hk : Frame B e T A θ K ξ) (hpos : ∅ ∈ β)
    (hp : ∀ i, p i ∈ fsDomain M.carrier β) (hal : Aligned B e T A K ξ m c p)
    (i : ι) {a : ZFSet.{u}} (ha : a ∈ fsDomain M.carrier (insert β β))
    (hle : (B.poset (B.index_lt hβ)).Le (p i) (restrict a β)) :
    ∃ q, (∀ j, (B.poset (B.index_succ hβ)).Le (q j) (p j)) ∧
      Aligned B e T A K ξ m c q ∧ (B.poset (B.index_succ hβ)).Le (q i) a := by
  let P := B.poset (B.index_lt hβ)
  obtain ⟨G, hg, hf⟩ := hs hk m ι c p hp hal
  have ht := label_mem (B.index_succ hβ) ha β
  obtain ⟨x, he, hx, hr⟩ := h.match_one (hβ := hβ) hk hpos hg hf hs i ht
  obtain ⟨y, hy, hl, hal'⟩ := hr.attach (hβ := hβ) h hk hg hx hg.mem
  have hv (j) := (hg.generic j).subset (hy j)
  refine ⟨append y β x, fun j ↦ append_le B hβ (hv j) (hx j) (hp j) (hl j), hal', ?_⟩
  rw [append, he]
  exact insert_le hβ (hv i) ht ha (P.le_trans (hl i) hle) fun good _ ↦
    (fsNameMem_iff_forall_generic M B.mem B.func (B.index_lt hβ) (B.name_mem hβ)
      (hv i) ht ht).mpr fun H hh _ ↦ (B.rel_isPre hβ good hh).refl _ ht

/-- Lift a prescribed extension on one side through a bounded part of the iteration.
At a limit step one need only reach a stage above the finite support. -/
theorem Earlier.lift [Finite ι] [Nonempty ι] (ih : Earlier B e T A α)
    (h : Setup B R e T A) (hk : Frame B e T A θ K ξ) (hα : B.Index α)
    (hδ : B.Index δ) (hpos : ∅ ∈ δ) (hp : ∀ i, p i ∈ fsDomain M.carrier δ)
    (hal : Aligned B e T A K ξ m c p) (i : ι) {γ a : ZFSet.{u}} (hγ : γ ∈ α)
    (hγ' : B.Index γ) (hs : δ ⊆ γ) (ha : a ∈ fsDomain M.carrier γ)
    (hle : (B.poset hδ).Le (p i) (restrict a δ)) :
    ∃ q, (∀ j, (B.poset hγ').Le (q j) (p j)) ∧ Aligned B e T A K ξ m c q ∧
      (B.poset hγ').Le (q i) a := by
  induction γ using ZFSet.inductionOn generalizing a with
  | h γ step =>
    rcases (B.index_ordinal hδ).eq_or_mem_of_subset (B.index_ordinal hγ') hs with eq | hd
    · subst γ
      rw [restrict_eq_self_of_mem_fsDomain (B.index_mem hδ) ha] at hle
      exact ⟨p, fun j ↦ (B.poset hδ).le_refl _ (hp j), hal, hle⟩
    by_cases hlim : ∀ β ∈ γ, insert β β ∈ γ
    · obtain ⟨β, hb, hd', hab⟩ := exists_stage_above hγ' hd hlim ha
      have hi := B.index_of_mem hγ' hb
      have hbg := B.subset_of_mem hγ' hb
      obtain ⟨q, hq, hq', hqa⟩ := step _ hb (B.subset_of_mem hα hγ hb) hi hd' hab hle
      exact ⟨q, fun j ↦ (fsIter_le_iff_of_mem hγ' hi hbg (hq j).mem_left
        (hq j).mem_right).mpr (hq j), hq', (fsIter_le_iff_of_mem hγ' hi hbg
          hqa.mem_left hab).mpr hqa⟩
    push Not at hlim
    obtain ⟨β, hb, hn⟩ := hlim
    obtain rfl := eq_succ_of_notMem (B.index_ordinal hγ') hb hn
    have hbα := B.subset_of_mem hα hγ hb
    have hu := B.index_subset hα hbα
    have hi := B.index_lt hu
    have hs' : δ ⊆ β := (B.index_ordinal hδ).subset_iff_eq_or_mem
      (B.index_ordinal hi) |>.mpr (ZFSet.mem_insert_iff.mp hd)
    have hs₁ := subset_insert_self β
    have hparts := restrict_mem_domain hγ' hi hs₁ ha
    obtain ⟨q, hq, hq', hqa⟩ := step _ hb hbα hi hs' hparts
      (by rwa [restrict_restrict_of_subset hs'])
    have hpos' := hs' hpos
    obtain ⟨z, hz, hz', hza⟩ := (ih β hbα hi hpos').follow (hβ := hu) h hk hpos'
      (fun j ↦ (hq j).mem_left) hq' i ha hqa
    exact ⟨z, fun j ↦ (B.poset hγ').le_trans (hz j)
      ((fsIter_le_iff_of_mem hγ' hi hs₁ (hq j).mem_left (hq j).mem_right).mpr (hq j)), hz', hza⟩

end TopologyByExample.Forcing.FreeQSet
