/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Words.Fill

/-!
# Exact lists over a prefix generic

A word at a fixed tuple projects to an ordinary word in the prefix
extension. Merge that word with the discrepancy list, reserving room
for a further list if desired. Correct the finitely many missed
letters by pure decisions. The resulting matching witness forces
inclusion in the new list at every coordinate in the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces CaptureEvents CaptureIteration CaptureIteration.Plan
open CaptureStart PartitionForcing
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem)
open Filter (atTop)

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {b i j f H E F X Y t s L D p q m : ZFSet.{u}} {G : Set ZFSet.{u}}
  {I : C.Iter f i} {J : C.Iter f j} {r w c : ℕ → ℕ}
  {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {P : ForcingPoset V}

/-- Every possible letter below a condition belongs to the list. -/
def CoversAt (P : ForcingPoset V) (H E t p L : ZFSet.{u}) :=
  ∀ a ∈ H, ∀ q ∈ P.P, P.Le q p → At (apply E a) q t → a ∈ L

/-- The covering predicate is first order, with both condition and list varying. -/
theorem def_coversAt (P : ForcingPoset V) (hh : H ∈ V) (he : E ∈ V) (ht : t ∈ V) :
    Definable2 V (CoversAt P H E t) := by
  have hp := P.P_mem
  unfold CoversAt
  zfdef [definable_le P, def_at, def_app, app_mem]

/-- A stronger condition preserves an exact bound. -/
theorem CoversAt.mono (h : CoversAt P H E t p L) (hle : P.Le q p) :
    CoversAt P H E t q L :=
  fun _ ha _ hr hrq ↦ h _ ha _ hr (hrq.trans hle)

/-- A matching condition safely controlling the discrepancies forces the
desired containment in the quotient. -/
theorem Safe.coversAt (h : Safe I J H E F L t p) (hg : IsGeneric I.poset G)
    (ht : t ∈ M.carrier) (hf : Names I.poset X m H F)
    (hl : L ⊆ D) (hd : ∀ a ∈ H, Happens (apply F a) G t → a ∈ D) :
    CoversAt (J.quotient I hg) H E t p D := by
  intro a ha q hq hlq hat
  by_cases ha' : a ∈ L
  · exact hl ha'
  obtain ⟨hv, hq'⟩ := (J.mem_quotient I hg).mp hq
  have hqp := ((J.quotient_le I hg).mp hlq).2.2
  exact hd a ha ((h a ha ha' _ (J.mem_iff.mpr hv) hqp hat).truth
    (hf.borel _ ha).mem ht hg hq')

/-- At a given pattern, capture the word exactly and include an additional
list eventually. The two smaller budgets account for the two merges. -/
theorem Strong.matching_list (h : Strong I J X) (B : LocalizationHypotheses J b X)
    (hb : b ⊆ i) (hi : i ⊆ j) (hx : X ∈ M.carrier)
    (hg : IsGeneric I.poset G) (hn : FixedCounts M.carrier N)
    (hs : s ∈ N) (hpat : C.Pattern i s)
    (hm : m ∈ ZFSet.omega) (ha : Alphabet M.carrier Y H)
    (he : Names J.poset X m H E) (ht : t ∈ tuples M.carrier X m)
    (hr : Budget M.carrier r) (hw : Budget M.carrier w) (hc : Budget M.carrier c)
    (hrw : ∀ n, r n ^ 4 ≤ w n) (hwc : ∀ n, w n ^ 4 ≤ c n)
    (hu : Slim (M.extend _ hg).carrier Y r L) :
    ∃ S, Slim (M.extend _ hg).carrier Y c S ∧ (∀ᶠ n in atTop, slice L n ⊆ slice S n) ∧
      ∃ p ∈ (J.quotient I hg).P, restrict p i = ∅ ∧ Matches i j s p C.indices ∧
        CoversAt (J.quotient I hg) H E t p S := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hy := hv ha.values
  obtain ⟨F, hf⟩ := projection B I hb hi hx N hn s hs hpat _ hm _ _ ha _ he
  obtain ⟨D, hd, hd'⟩ := h N hn s hs hpat _ hm _ hr _ _ ha _ he _ hf
  obtain ⟨U, hu', hU⟩ := merge_pair hy hu ⟨hv hd.mem, hd.sub, hd.bound⟩ (hr.lift hv) hrw
  obtain ⟨A, hA, hfun, -, hval⟩ := hf.names.word_at hx hm ha ht hg
  obtain ⟨S, hS, hAS, hUS⟩ := fill hy hu' hA hfun (hw.lift hv) (hc.lift hv) hwc
  have h' := hU.and hUS
  obtain ⟨D', hm', hsub, hfin⟩ := trim ha hd (S := S) (h'.mono fun _ h _ hv ↦
    h.2 (h.1 (ZFSet.mem_union.mpr (.inr hv))))
  obtain ⟨p, hp, hp', hps, hsafe⟩ :=
    hd'.correct B I hb hi hpat hx hm ha.mem he hf hm' hfin _ ht
  exact ⟨S, hS, h'.mono (fun _ h _ hv ↦ h.2 (h.1 (ZFSet.mem_union.mpr (.inl hv)))),
    p, (J.mem_quotient I hg).mpr ⟨J.mem_iff.mp hp, by rw [hp']; exact hg.one_mem⟩,
    hp', hps, hsafe.coversAt hg (trans (tuples_mem _ hx _ (trans omega_mem hm)) ht)
      hf.names hsub fun _ ha' h ↦ hAS (hval _ ha' h)⟩

/-- At any prescribed pattern a matching condition forces an exact bound. -/
theorem Strong.exact_list (h : Strong I J X) (B : LocalizationHypotheses J b X)
    (hb : b ⊆ i) (hi : i ⊆ j) (hx : X ∈ M.carrier)
    (hg : IsGeneric I.poset G) (hn : FixedCounts M.carrier N)
    (hs : s ∈ N) (hpat : C.Pattern i s)
    (hm : m ∈ ZFSet.omega) (hc : Budget M.carrier c) (ha : Alphabet M.carrier Y H)
    (he : Names J.poset X m H E) (ht : t ∈ tuples M.carrier X m) :
    ∃ S, Slim (M.extend _ hg).carrier Y c S ∧
      ∃ p ∈ (J.quotient I hg).P, restrict p i = ∅ ∧ Matches i j s p C.indices ∧
        CoversAt (J.quotient I hg) H E t p S := by
  obtain ⟨w, hw, hwc⟩ := hc.root
  obtain ⟨r, hr, hrw⟩ := hw.root
  obtain ⟨S, hS, -, h⟩ := h.matching_list B hb hi hx hg hn hs hpat hm ha he ht
    hr hw hc hrw hwc slim_empty
  exact ⟨S, hS, h⟩

end TopologyByExample.Forcing.CaptureWords
