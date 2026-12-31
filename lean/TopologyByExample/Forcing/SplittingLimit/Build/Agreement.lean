/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Listing
public import TopologyByExample.Forcing.SplittingLimit.Build.Logging
public import TopologyByExample.Forcing.SplittingLimit.Build.Sample
public import TopologyByExample.Forcing.SplittingLimit.Build.Revisit

/-!
# Reading requests in longer initial segments

An extension keeps the old levels and makes no new register entries at earlier
ranks. These two facts transfer the scheduled tests, including their preliminary
conditions, without changing any of the chosen requests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

/-- Agreement on levels through a and on register entries strictly before a. -/
structure Agreement (a H J H' J' : ZFSet.{u}) : Prop where
  same : ∀ b ∈ insert a a, apply H' b = apply H b
  old : J ⊆ J'
  prior : ∀ j ∈ J', fst j ∈ a → j ∈ J

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b c H H' H'' J J' J'' Q Q' N Z W C g f s : ZFSet.{u}}

theorem Agreement.refl (a H J : ZFSet.{u}) : Agreement a H J H J :=
  ⟨fun _ _ ↦ rfl, fun _ h ↦ h, fun _ h _ ↦ h⟩

theorem Agreement.trans (h : Agreement a H J H' J') (h' : Agreement b H' J' H'' J'')
    (hl : a ⊆ b) (hl' : insert a a ⊆ insert b b) : Agreement a H J H'' J'' :=
  ⟨fun i hi ↦ (h'.same i (hl' hi)).trans (h.same i hi), fun _ hj ↦ h'.old (h.old hj),
    fun j hj hr ↦ h.prior _ (h'.prior j hj (hl hr)) hr⟩

theorem Agreement.lower (h : Agreement a H J H' J') (hl : b ⊆ a)
    (hl' : insert b b ⊆ insert a a) : Agreement b H J H' J' :=
  ⟨fun i hi ↦ h.same i (hl' hi), h.old, fun j hj hr ↦ h.prior j hj (hl hr)⟩

theorem Agreement.drop (h : Agreement (insert a a) H J H' J') : Agreement a H J H' J' :=
  h.lower (subset_insert_self _) (subset_insert_self _)

theorem Agreement.plates_eq (h : Agreement a H J H' J') (hl : b ⊆ a)
    (Z i : ZFSet.{u}) : plates J' b Z i = plates J b Z i := by
  ext j
  rw [mem_plates, mem_plates]
  exact ⟨fun hs ↦ ⟨h.prior j hs.1 (hl hs.2.1), hs.2⟩, fun hs ↦ ⟨h.old hs.1, hs.2⟩⟩

theorem Logged.copy (h : Logged V H J b Z N) (he : Agreement a H J H' J')
    (hb : b ∈ insert a a) (hl : b ⊆ a) : Logged V H' J' b Z N := by
  intro i hi
  rw [he.plates_eq hl]
  simpa only [pointRequest, lowerRequest, points, familyRequest, combined, sources, lift,
    he.same _ hb] using h i hi

theorem Selected.copy (h : Selected V H J a b C N) (he : Agreement a H J H' J')
    (hb : b ∈ insert a a) (hl : b ⊆ a) : Selected V H' J' a b C N := by
  obtain ⟨Z, hz, W, hw, hsub, hc, hc', hD, hp⟩ := h
  refine ⟨Z, hz, W, hw, by rwa [he.same _ hb], hc, hc', hD, ?_⟩
  rintro ⟨r, hr, hh⟩
  have ht : Ready V H J b a (output b C r) Z W := by
    intro i hi
    have ht := hh i hi
    rw [he.plates_eq hl] at ht
    simpa only [PreSpread, PreLower, points, combined, lift, Within, Covers, Touches,
      he.same _ hb, he.same a (last a)] using ht
  obtain ⟨p, hm, hs⟩ := hp ⟨_, hr, ht⟩
  exact ⟨p, hm, hs.copy he hb hl⟩

theorem Traced.copy (h : Traced V H a b C N) (he : Agreement a H J H' J')
    (hb : b ∈ insert a a) : Traced V H' a b C N := by
  simpa only [Traced, Avoids, sampleRequest, samples, he.same _ hb, he.same a (last a)] using h

theorem Listed.copy (h : Listed V H J a c) (he : Agreement a H J H' J') :
    Listed V H' J' a c := by
  intro hb hp
  rw [decode_congr _ (he.same _ (before_last hb))] at hp ⊢
  obtain ⟨j, hj, hh, hs⟩ := h hb hp
  exact ⟨j, he.old hj, hh, by simpa only [Protects, he.same _ (last a)] using hs⟩

theorem ByRanks.earlier (h : ByRanks a g f) (he : Agreement a H J H' J')
    (hj : J ∈ V) (hj' : J' ∈ V) (hf : f ∈ funsIn V ZFSet.omega J') :
    f ∈ funsIn V ZFSet.omega J := by
  obtain ⟨hm, hg⟩ := (mem_funsIn omega_mem hj').mp hf
  refine (mem_funsIn omega_mem hj).mpr ⟨hm, ⟨fun p hp ↦ ?_, hg.2⟩⟩
  obtain ⟨n, hn, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hg.1 hp)
  have hr := (h n hn).1
  rw [apply_eq_of_mem (isFunction_of_isFunc hg) hp] at hr
  exact ZFSet.pair_mem_prod.mpr ⟨hn, he.prior j hj hr⟩

theorem Returning.copy (h : Returning V H J a g N) (he : Agreement a H J H' J')
    (hj : J ∈ V) (hj' : J' ∈ V) : Returning V H' J' a g N := by
  intro f hf hr
  obtain ⟨s, hs, ht⟩ := h f (hr.earlier he hj hj' hf) hr
  refine ⟨s, by rwa [he.same _ (last a)], ?_⟩
  simpa only [returnRequest, familyRequest, sources, lift, he.same _ (last a)] using ht

theorem Register.copy (h : Register V (insert a a) H Q J) (hs : Q ⊆ Q')
    (he : ∀ b ∈ insert a a, apply H' b = apply H b) : Register V (insert a a) H' Q' J :=
  ⟨h.mem, fun _ hj ↦ (h.plate _ hj).mono (fun _ hx ↦ hx) (fun _ hb ↦ (he _ hb).symm) hs,
    h.unique⟩

end TopologyByExample.Forcing.SplittingLimit.Build
