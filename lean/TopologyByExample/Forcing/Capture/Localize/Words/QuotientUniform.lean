/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.InclusionQuotient
public import TopologyByExample.Forcing.Capture.Localize.Words.Quotient

/-!
# One list for all quotient generics

Take a pattern through the guide of a given quotient condition and
amalgamate with the exact witness over the prefix generic. These
bounds are dense. The quotient has the countable chain condition,
so one list suffices eventually in every quotient generic. It can
also be made exact at a prescribed pattern.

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
open Filter (atTop)

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {b i j f H E X Y t s L p m : ZFSet.{u}} {G K : Set ZFSet.{u}}
  {I : C.Iter f i} {J : C.Iter f j} {c : ℕ → ℕ}
  {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]

/-- Every generic gives eventual membership in the same list. -/
def EventualList (P : ForcingPoset V) (H E t L : ZFSet.{u}) : Prop :=
  ∀ K, IsGeneric P K → ∀ᶠ n in atTop, ∀ y, ZFSet.pair (zfNat n) y ∈ H →
    Happens (apply E (ZFSet.pair (zfNat n) y)) K t → ZFSet.pair (zfNat n) y ∈ L

/-- A condition in the quotient enforcing a bound gives the bound in
any quotient generic containing the condition. -/
theorem CoversAt.truth (hg : IsGeneric I.poset G)
    (h : CoversAt (J.quotient I hg) H E t p L)
    (he : Names J.poset X m H E) (hk : IsGeneric (J.quotient I hg) K)
    (hp : p ∈ K) : ∀ a ∈ H, Happens (apply E a) K t → a ∈ L := by
  rintro a ha ⟨q, hq, hat⟩
  obtain ⟨r, hr, hrp, hrq⟩ := hk.directed hp hq
  exact h _ ha _ (hk.subset hr) hrp
    ((he.borel _ ha).down ((J.quotient_le I hg).mp hrq).2.2 hat)

/-- Densely in the quotient, some list captures all columns. -/
theorem Strong.dense_list (h : Strong I J X) (B : LocalizationHypotheses J b X)
    (hb : b ⊆ i) (hi : i ⊆ j) (hx : X ∈ M.carrier) (hs : I.Stable)
    (hg : IsGeneric I.poset G) (hm : m ∈ ZFSet.omega)
    (hc : Budget M.carrier c) (ha : Alphabet M.carrier Y H)
    (he : Names J.poset X m H E) (ht : t ∈ tuples M.carrier X m)
    (hp : p ∈ (J.quotient I hg).P) :
    ∃ q, (J.quotient I hg).Le q p ∧ ∃ L, Slim (M.extend _ hg).carrier Y c L ∧
      CoversAt (J.quotient I hg) H E t q L := by
  obtain ⟨hv, hpg⟩ := (J.mem_quotient I hg).mp hp
  obtain ⟨N, hn, s, hsm, hpat, hps⟩ := matching_pattern hs (J.mem_iff.mpr hv)
  obtain ⟨L, hl, r, hr, -, hrs, hcap⟩ := h.exact_list B hb hi hx hg hn hsm hpat hm hc ha he ht
  obtain ⟨hr', hrg⟩ := (J.mem_quotient I hg).mp hr
  obtain ⟨q, hqp, hqr, hqg, -⟩ := J.meet_generic I hi hg hv hr' hpg hrg
    (hps.agree hrs hpat.fn)
  have hq := (J.mem_quotient I hg).mpr ⟨J.mem_iff.mp hqp.mem_left, hqg⟩
  exact ⟨q, (J.quotient_le I hg).mpr ⟨hq, hp, hqp⟩, _, hl,
    hcap.mono ((J.quotient_le I hg).mpr ⟨hq, hr, hqr⟩)⟩

/-- A single list in the lower extension is forced by the quotient to
capture the word eventually. -/
theorem Strong.uniform_list (h : Strong I J X) (B : LocalizationHypotheses J b X)
    (hb : b ⊆ i) (hi : i ⊆ j) (hx : X ∈ M.carrier) (hs : I.Stable)
    (hg : IsGeneric I.poset G) (hm : m ∈ ZFSet.omega)
    (hc : Budget M.carrier c) (ha : Alphabet M.carrier Y H)
    (he : Names J.poset X m H E) (ht : t ∈ tuples M.carrier X m) :
    ∃ L, Slim (M.extend _ hg).carrier Y c L ∧ EventualList (J.quotient I hg) H E t L := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨w, hw, hwc⟩ := hc.root
  obtain ⟨γ, hγ⟩ := (hw.lift hv).code
  have hy := hv ha.values
  have hS := slaloms_mem hy hγ
  have htv := hv (trans (tuples_mem _ hx _ (trans omega_mem hm)) ht)
  let Q := J.quotient I hg
  have hd := def_coversAt Q (hv ha.mem) (hv he.mem) htv
  have hl : Definable1 (M.extend _ hg).carrier fun p ↦
      ∃ L ∈ slaloms (M.extend _ hg).carrier Y w, CoversAt Q H E t p L := by zfdef [hd]
  have hcc := J.quotient_ccc_of_ccc I hi hg (B.sound.ccc J)
  obtain ⟨D, hd', hD⟩ := uniform_witness hcc hy (hw.lift hv) hwc hd
    (fun _ _ _ hq h ↦ h.mono hq) fun K hk ↦ by
      obtain ⟨q, hq, ⟨L, hL, hqL⟩, -⟩ := hk.meets_definable_denseBelow hk.one_mem hl
        fun p hp _ ↦ by
          obtain ⟨q, hqp, L, hL, hqL⟩ := h.dense_list B hb hi hx hs hg hm hw ha he ht hp
          exact ⟨_, hqp.mem_left, hqp, _, (mem_slaloms hy).mpr hL, hqL⟩
      exact ⟨L, (mem_slaloms hy).mp hL, q, hq, hqL⟩
  refine ⟨_, hd', fun K hk ↦ ?_⟩
  obtain ⟨L, -, hL, p, hp, hcap⟩ := hD _ hk
  exact hL.mono fun _ hn _ ha' h' ↦ hn (hcap.truth hg he hk hp _ ha' h')

/-- A single lower-model list works eventually for every quotient generic
and exactly below a condition matching the designated pattern. -/
theorem Strong.quotient_lists (h : Strong I J X) (B : LocalizationHypotheses J b X)
    (hb : b ⊆ i) (hi : i ⊆ j) (hx : X ∈ M.carrier) (hs : I.Stable)
    (hg : IsGeneric I.poset G) (hn : FixedCounts M.carrier N)
    (hsm : s ∈ N) (hpat : C.Pattern i s)
    (hm : m ∈ ZFSet.omega) (hc : Budget M.carrier c) (ha : Alphabet M.carrier Y H)
    (he : Names J.poset X m H E) (ht : t ∈ tuples M.carrier X m) :
    ∃ S, Slim (M.extend _ hg).carrier Y c S ∧ EventualList (J.quotient I hg) H E t S ∧
      ∃ p ∈ (J.quotient I hg).P, restrict p i = ∅ ∧ Matches i j s p C.indices ∧
        CoversAt (J.quotient I hg) H E t p S := by
  obtain ⟨w, hw, hwc⟩ := hc.root
  obtain ⟨r, hr, hrw⟩ := hw.root
  obtain ⟨L, hl, hL⟩ := h.uniform_list B hb hi hx hs hg hm hr ha he ht
  obtain ⟨S, hS, hLS, hex⟩ := h.matching_list B hb hi hx hg hn hsm hpat hm ha he ht
    hr hw hc hrw hwc hl
  exact ⟨_, hS, fun _ hk ↦ ((hL _ hk).and hLS).mono fun _ hn y ha' h' ↦
    hn.2 (hn.1 y ha' h'), hex⟩

end TopologyByExample.Forcing.CaptureWords
