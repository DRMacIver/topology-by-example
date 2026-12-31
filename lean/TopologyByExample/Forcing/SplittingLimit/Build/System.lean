/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Witness

/-!
# The perfect-set register of the completed system

Every registered perfect set has a constant-source request. A cylinder
meeting a later lift therefore covers a whole fibre from the perfect set.
Shrinking the cylinder to the registration level transfers the protection
obtained at that stage to the later level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

namespace Outcome

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T g L a b c j Y D F t U : ZFSet.{u}} (h : Outcome V T g L)

include h

theorem fixed_hit (hq : fixed V a Y D ∈ logged V L) (hd : D ∈ levels V) (ht : t ∈ Y)
    (hb : b ∈ aleph1In V) (hl : a ⊆ b) (hu : U ∈ basic V b)
    (hh : Touches (table V L) a b t U) : Within (table V L) a b D t U := by
  have hs : t ⊆ a := by
    obtain ⟨x, _, rfl, _⟩ := hh
    exact zfInter_subset_right
  have ht' : t ∈ pin (fixed V a Y D) := by rwa [fixed, pin_pack]
  obtain ⟨r, hw⟩ := h.witness hq ht'
  have hi := hw.hits b hb
  rw [high_focus, pin_focus, low_focus, centre_focus, fixed, high_pack, low_pack,
    cut_self hs] at hi
  obtain ⟨n, hn, d, hm, hne, hc⟩ := (hi hl U hu hh).exists
  obtain ⟨E, he, he'⟩ := hw.source n hn
  rw [fixed_block hn hd, ZFSet.mem_singleton] at he
  exact ⟨d, he ▸ he' hm, hne, hc⟩

private theorem protect (hj : j ∈ directory V L)
    (hl : a ⊆ fst j) (hp : Protects V (table V L) (fst j) a F (snd j))
    (hb : b ∈ aleph1In V) (hl' : fst j ⊆ b)
    (hu : U ∈ basic V b) (hh : ∃ x ∈ lift (table V L) b j, Hits x U) :
    ∃ t ∈ F, Covers (table V L) a b t U := by
  have hJ := h.reg.plate _ hj
  have hc := hJ.rank
  have hm := h.bound hc (snd_mem (trans h.reg.mem hj)) hJ.sub
  obtain ⟨x, hx, hx'⟩ := hh
  obtain ⟨hk, ht⟩ := mem_lift.mp hx
  obtain ⟨d, hd, _, hd'⟩ := h.fixed_hit hJ.req hm ht hb hl' hu ⟨x, hk, rfl, hx'⟩
  obtain ⟨y, hy, hy'⟩ := h.chain.onto _ hc _ hb hl' _ (hJ.sub hd)
  have hb' := trans aleph1In_mem hb
  have hc' := trans aleph1In_mem hc
  obtain ⟨W, hw, hw', hi⟩ := (h.chain.closed _ hb).exists_basic hb' hc' hl'
    (apply_mem h.chain.dm hb') hy hu (fun z hz he ↦ hd' z hz (he.trans hy'))
  have hs := basic_support hc' hw
  obtain ⟨t, hF, ht'⟩ := hp W hw ⟨d, hd, hy' ▸ (inter_hits hs).mpr hw'⟩
  refine ⟨t, hF, fun z hz he ↦ hi _ hz ((inter_hits hs).mp ?_)⟩
  exact ht' _ (h.chain.down _ hc _ hb hl' _ hz) ((cut_cut hl).trans he)

theorem register (ha : a ∈ aleph1In V) (hf : F ∈ V) (hs : F ⊆ apply (table V L) a)
    (hp : Perfect V a F) :
    ∃ j ∈ directory V L, a ⊆ fst j ∧ ∀ b ∈ aleph1In V, fst j ⊆ b →
      ∀ U ∈ basic V b, (∃ x ∈ lift (table V L) b j, Hits x U) →
        ∃ t ∈ F, Covers (table V L) a b t U := by
  obtain ⟨C, hc, he⟩ := exists_decode (trans aleph1In_mem ha) hf hp.1
    (h.chain.closed _ ha) hs
  obtain ⟨c, hc', hl, he'⟩ := h.calendar.perfect _ ha _ hc
  have hh := h.listed hc'
  rw [Listed, he', fst_pair, snd_pair, he] at hh
  obtain ⟨j, hj, hr, hd⟩ := hh hl hp
  have ht : a ⊆ fst j := by rw [hr]; exact (h.chain.ord.mem hc').subset_of_mem hl
  rw [← hr] at hd
  exact ⟨j, hj, ht, fun _ hb hl' _ hu hx ↦ h.protect hj ht hd hb hl' hu hx⟩

theorem system : System V (table V L) (directory V L) := by
  refine ⟨h.chain.dm, h.subset, h.chain.root ?_, h.chain.closed, h.chain.down,
    h.chain.onto, h.split, h.reg.mem, ?_, h.reg.unique, fun _ hj _ hb ↦ h.lifted hj hb,
    fun _ ha _ hf ↦ h.register ha hf⟩
  · exact zero_mem_aleph1
  intro j hj
  have hp := h.reg.plate _ hj
  exact ⟨hp.1, hp.rank, hp.sub, hp.perfect⟩

end Outcome

end TopologyByExample.Forcing.SplittingLimit.Build
