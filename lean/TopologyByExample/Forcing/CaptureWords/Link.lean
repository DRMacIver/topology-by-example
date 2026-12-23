/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.CaptureWords.Supply

/-!
# Exact localization on one link

First cover the relevant part of the one-step slalom by a ground
slalom, using localization up to the previous cut. A second merging
argument makes this choice independent of the prefix generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- A slalom in a prefix extension admits a ground cover on the
alphabet, at the cost of squaring the width. -/
theorem Global.cover (h : Global J X) (hc : HasCCC M.carrier J.poset)
    (hx : X ∈ M.carrier) (hg : IsGeneric J.poset G)
    (ha : Alphabet M.carrier Y H) (hb : Budget M.carrier c)
    (hl : Slim (M.extend _ hg).carrier Y c L) :
    ∃ D, Slim M.carrier Y (fun n ↦ c n * c n) D ∧ L ∩ H ⊆ D := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hs : Slim (M.extend _ hg).carrier Y c (L ∩ H) :=
    ⟨inter_mem hl.mem (hv ha.mem), fun _ h ↦ hl.sub (ZFSet.mem_inter.mp h).1,
      fun n ↦ (Set.encard_le_encard (show slice (L ∩ H) n ⊆ slice L n from
        fun _ h ↦ (ZFSet.mem_inter.mp h).1)).trans (hl.bound n)⟩
  obtain ⟨γ, hγ⟩ := hb.code
  exact (h.localizesIn hc hx hg).cover (fun _ h ↦ h) hv hγ hγ hb.grows hb.one
    (fun _ h ↦ h.pow) (Capture.Trace.widths_wide_iff.mpr hb.wide) ha.values ha.mem ha.bound hs
    (fun _ h ↦ (ZFSet.mem_inter.mp h).2)

/-- Every prefix generic admits a list which supplies all its conditions. -/
theorem link_list (a : CaptureBorel.Criterion M X S R Z) (o : CaptureBorel.Origin C X)
    (B : C.Built R Z d f (insert j j)) (h : Global B.iter.prev X)
    (hs : C.Pattern j s) (hw : ∀ p, Matches j (insert j j) s p ↔ Matches j (insert j j) w p)
    (hm : m ∈ ZFSet.omega) (hc : Budget M.carrier c) (ha : Alphabet M.carrier Y H)
    (he : Names B.iter.poset X m H E)
    (hf : Projects B.iter.prev B.iter s X m H E F)
    (hA : A ∈ M.carrier) (hg : IsGeneric B.iter.prev.poset G) :
    ∃ L, Slim M.carrier Y c L ∧ ∀ q ∈ G,
      Supplies B.iter.prev B.iter w (tuples M.carrier X m) Y H E F A L q := by
  obtain ⟨r, hr, hr'⟩ := hc.root
  obtain ⟨U, hu, hu'⟩ := CaptureStep.successor a o B hg hm hr ha he
  obtain ⟨L, hl, hl'⟩ := h.cover (B.iter.prev.ccc o.ccc) o.setup.mem hg ha hr hu
  refine ⟨_, hl.mono fun n ↦ ?_, fun q hq D hd he' t ht ↦ ?_⟩
  · rw [← sq]
    exact (Nat.pow_le_pow_right (hr.one n) (by decide : 2 ≤ 4)).trans (hr' n)
  have hfin : ((U ∩ H) \ D).toSet.Finite := by
    obtain ⟨k, hk, hk'⟩ := he'
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact missed_finite ha (Filter.eventually_atTop.mpr ⟨k, fun n hn y hy hy' ↦
      hk' _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hn) _
        (ZFSet.pair_mem_prod.mp (ha.sub hy)).2 hy (hl' (ZFSet.mem_inter.mpr ⟨hy', hy⟩))⟩)
  obtain ⟨p, hp, hpg, hpm, hsafe⟩ := hu' _ ht s hs D (trans hA hd) hfin F hf.names.mem
    (fun _ h' ↦ (hf.names.borel _ h').toCode) (fun a ha' h' ↦ by
      obtain ⟨p, hp, hpg, hpm, hv⟩ := h'
      exact (hf.iff _ hg _ ht _ ha').mpr ⟨p, ⟨hp, hpg, hpm⟩, hv⟩)
  obtain ⟨u, hu, huq, hup⟩ := hg.directed hq hpg
  exact ⟨_, hg.subset hu, huq, p, hp, hup, (hw _).mp hpm, hsafe⟩

/-- Exact localization at the last coordinate. -/
theorem link (a : CaptureBorel.Criterion M X S R Z) (o : CaptureBorel.Origin C X)
    (B : C.Built R Z d f (insert j j)) (h : Global B.iter.prev X) :
    Strong B.iter.prev B.iter X := by
  intro N _ _ s _ hs m hm c hc Y H ha E he F hf
  obtain ⟨w, hw, hw'⟩ := last_pattern B.iter hs
  obtain ⟨b, hb, hb'⟩ := hc.root
  obtain ⟨γ, hγ⟩ := hc.code
  have hA := slaloms_mem ha.values hγ
  have hT := tuples_mem _ o.setup.mem _ (trans omega_mem hm)
  obtain ⟨D, hd, hd'⟩ := uniform_lists (B.iter.prev.ccc o.ccc) ha.values hb hb'
    (def_supplies B.iter.prev B.iter hw hT ha.values ha.mem he.mem hf.names.mem hA)
    (fun _ hg ↦ link_list a o B h hs hw' hm hb ha he hf hA hg)
  refine ⟨_, hd, fun t ht ↦ enforce B B.iter.prev (sub_succ _) o.ccc hs o.setup.mem hm
    ha.mem he hf.names hd.mem ht fun G hg ↦ ?_⟩
  obtain ⟨L, -, hL, q, hq, hu⟩ := hd' _ hg
  obtain ⟨p, hp, hv⟩ := supplied B.iter.prev B.iter hw hT ha.mem he.mem hf.names.mem
    hg hq ((mem_slaloms ha.values).mpr hd) hA hL hu ht
  exact ⟨_, ⟨hp.mem, hp.cut, (hw' _).mpr hp.match_guide⟩, hv⟩

end TopologyByExample.Forcing.CaptureWords
