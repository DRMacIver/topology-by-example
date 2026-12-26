/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Transport.Image
public import TopologyByExample.Forcing.Capture.Frame.Rank.Disjoint

/-!
# Transfer of the trace chain condition

A disjoint sequence of Borel events projects to a disjoint sequence.
The trace chain condition in each pattern extension therefore gives
a ground bound beyond which even the possible tuples are thin. Every
tuple realized by the original event is possible for its projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureVertices CaptureTraces
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X m n A B C T E F Y I J K L f g α β a p q r s t u : ZFSet.{u}} {D : ZFSet.{u} → ZFSet.{u} → Prop}

namespace Projection

variable (h : Projection P Q X D)
include h

/-- A ground bound for the projected sequence of events. -/
theorem eventually_thin (hm : m ∈ ZFSet.omega) (ha : Apart P X m g)
    (hc : ∀ G, ∀ hG : IsGeneric Q G, TraceCCC (M.extend _ hG).carrier X) :
    CaptureRank.EventuallyThin M.carrier X m fun α t ↦
      ∃ q ∈ Q.P, At (image P Q D (tuples M.carrier X m) (apply g α)) q t := by
  have ht := tuples_mem _ h.mem _ (trans omega_mem hm)
  exact CaptureRank.disjoint_family h.qccc h.mem hm ht (h.def_image ht ha.mem)
    (fun _ hα ↦ (h.image_borel hm (ha.test _ hα)).toCode) hc
    (fun _ hG _ hα ↦ (h.image_borel hm (ha.test _ hα)).happens h.mem hm hG)
    (fun _ hG _ hα _ hβ _ ht ↦ h.unique ha hG hα hβ ht)

/-- Every tuple in an interpretation is possible for the projected event. -/
theorem possible (hH : IsGeneric P H) (he : Code P T E) (ht : t ∈ eval T E H) :
    ∃ q ∈ Q.P, At (image P Q D T E) q t := by
  obtain ⟨ht, p, hp, ha⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨q, hq, hd⟩ := h.match_exists _ (hH.subset hp)
  exact ⟨_, hq, at_image.mpr ⟨hq, ht, _, hH.subset hp, he.forces ha, hd⟩⟩

/-- The trace chain condition transfers from the pattern extensions. -/
theorem traceCCC (hc : ∀ G, ∀ hG : IsGeneric Q G, TraceCCC (M.extend _ hG).carrier X)
    (hH : IsGeneric P H) : TraceCCC (M.extend _ hH).carrier X := by
  have hs : M.carrier ⊆ (M.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  by_contra hn
  obtain ⟨m, hm, f, hf⟩ := separate (hs h.mem) hn
  obtain ⟨g, hg, he⟩ := hf.name h.pccc h.mem hm hH
  obtain ⟨α, hα, hh⟩ := h.eventually_thin hm hg hc
  obtain ⟨Y, hy, hyx, ⟨e, hev, hi⟩, ht⟩ := hh _ hα (fun _ h ↦ h)
  have hα' : α ∈ aleph1In (M.extend _ hH).carrier := by
    rw [ccc_aleph1In_eq M P h.pccc hH]
    exact hα
  obtain ⟨t, htu, hd, ha, htf⟩ := hf.positive _ hα' _ (hs hy) hyx ⟨_, hs hev, hi⟩
  rw [tuples_ext hs h.mem hm] at htu
  rw [← he _ hα] at htf
  exact ht _ htu hd ha (h.possible hH (hg.test _ hα).toCode htf)

end Projection

end TopologyByExample.Forcing.CaptureTransport
