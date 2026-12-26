/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Global.Eventual
public import TopologyByExample.Forcing.Capture.Iteration.Global.Uniform

/-!
# Global localization of words along the iteration

For each generic pattern choose an exact list covering discrepancies
and localize the corresponding lower word. The resulting list works
below any condition whose guide is part of the pattern. The chain
condition combines these into a single list which works densely at
each tuple, hence eventually in all generic extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces CaptureStart CaptureBorel CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns
open PartitionForcing
open Filter (atTop)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph)

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K W : Set ZFSet.{u}} {I : C.Iter f i} {I₀ : C.Iter f ∅} {J : C.Iter f j} {c : ℕ → ℕ}

/-- Each condition matching this pattern can be strengthened to give
an eventual bound at any prescribed tuple. -/
def Serves (I₀ : C.Iter f ∅) (J : C.Iter f j) (T Y H E D q : ZFSet.{u}) :=
  ∀ p ∈ J.poset.P, CaptureTransport.Matches I₀ J (ZFSet.pair p ∅) q →
    ∀ t ∈ T, ∃ r ∈ J.poset.P, J.poset.Le r p ∧ Captures J Y H E t D r

/-- The requirement on each condition of the initial augmented order
is first-order. -/
theorem def_serves (I₀ : C.Iter f ∅) (J : C.Iter f j) (ht : T ∈ M.carrier)
    (hy : Y ∈ M.carrier) (hh : H ∈ M.carrier) (he : E ∈ M.carrier) :
    Definable2 M.carrier (Serves I₀ J T Y H E) := by
  have hp := J.poset.P_mem
  unfold Serves
  zfdef [definable_le J.poset, CaptureTransport.def_matches I₀ J, def_captures J hy hh he]

/-- Along a fixed generic pattern one list suffices for all matching conditions. -/
theorem serves (o : Origin C X) (hg : IsGeneric I₀.augmented G)
    (hp : HasProjection I₀ J X) (h : Strong I₀ J X)
    (hm : m ∈ ZFSet.omega) (hc : Budget M.carrier c) (ha : Alphabet M.carrier Y H)
    (he : Names J.poset X m H E) :
    ∃ D, Slim M.carrier Y c D ∧ ∀ q ∈ G, Serves I₀ J (tuples M.carrier X m) Y H E D q := by
  obtain ⟨-, hK, hk⟩ := prod_generic_split hg
  have hs := pattern_of_generic (C := C) hK
  have hs' : System.total hK ∈ (M.extend _ hg).carrier :=
    (prodInr I₀.poset (C.sys.tail I₀.mem)).genericExtension_subset _ (System.total_mem hK)
  have hn := o.fixed _ I₀ _ hg
  obtain ⟨F, hf⟩ := hp _ hn _ hs' hs _ hm _ _ ha _ he
  obtain ⟨D, hd, hd'⟩ := exact_bound o hs hm hc ha he hf h hn hs'
  refine ⟨_, hd, fun q hq p hp hq' t ht ↦ ?_⟩
  obtain ⟨r, hr, hrs, hrd⟩ := hd' _ ht
  obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (hg.subset hq)
  have hb := System.sub_total hK ((hk _ _).mp hq).2
  have hp' := (CaptureTransport.matches_pair I₀ J hq').2.2
  rw [CaptureTransport.full_guide (J.mem_iff.mp hp)] at hp'
  rw [Matches, CaptureTransport.full_guide (J.mem_iff.mp hr)] at hrs
  obtain ⟨u, hu, hup, hur⟩ := J.compat_of_agree (J.mem_iff.mp hp) (J.mem_iff.mp hr)
    (fun i x y hx hy ↦ hs.fn.2 _ _ _ (hb (hp' hx)) (hrs hy))
  exact ⟨_, hu, hup, hrd.below hur⟩

/-- From exact bounds for each pattern obtain a single eventual bound
for all words at each tuple in every generic. -/
theorem global_of_strong (o : Origin C X) (I₀ : C.Iter f ∅) (hp : HasProjection I₀ J X)
    (h : Strong I₀ J X) : Global J X := by
  intro m hm c hc Y H ha E he
  have ht := tuples_mem _ o.setup.mem _ (trans omega_mem hm)
  obtain ⟨w, hw, hw'⟩ := hc.root
  obtain ⟨D, hd, hD⟩ := uniform_lists (I₀.prod_tail_ccc o.ccc) ha.values hw hw'
    (def_serves I₀ J ht ha.values ha.mem he.mem)
    (fun _ hg ↦ serves o hg hp h hm hw ha he)
  refine ⟨_, hd, fun G hg t ht' ↦ ?_⟩
  have htv := trans ht ht'
  have hv := hd.mem
  have hdef : Definable1 M.carrier (Captures J Y H E t D) := by
    zfdef [def_captures J ha.values ha.mem he.mem]
  obtain ⟨r, hr, hr', -⟩ := hg.meets_definable_denseBelow hg.one_mem hdef fun p hp _ ↦ by
    obtain ⟨q, hq, hq'⟩ := CaptureTransport.match_exists I₀ J _
      (ZFSet.pair_mem_prod.mpr ⟨hp, (C.sys.tail J.mem).one_mem_P⟩)
    obtain ⟨K, hk, hqk⟩ := exists_generic M I₀.augmented hq
    obtain ⟨L, -, hl, a, ha, ha'⟩ := hD _ hk
    obtain ⟨b, hb, hba, hbq⟩ := hk.directed ha hqk
    obtain ⟨r, hr, hrp, hcap⟩ := ha' _ (hk.subset hb) hba _ hp
      (CaptureTransport.matches_down I₀ J hbq hq') _ ht'
    exact ⟨_, hr, hrp, hcap.enlarge hl⟩
  exact hr'.truth ha he hg hr

end TopologyByExample.Forcing.CaptureWords
