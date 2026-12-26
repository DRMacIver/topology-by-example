/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Words.AtomicStep
public import TopologyByExample.Forcing.Capture.Steps.Wide.PreserveSuccessor

/-!
# Detection of positive traces by atomic guides

If every generic filter meets a matching cone, one letter accounts
for the entire interpretation of every event in that filter. In
particular a letter detects positivity, and the last step adds no
sets. Discrete ground coordinates have this covering property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureEvents CapturePatterns CaptureProjection
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true} {j f X : ZFSet.{u}}
  {I : C.Iter f (insert j j)} {G : Set ZFSet.{u}}

namespace CaptureIteration.Plan

/-- Every generic filter contains a matching cone. -/
def AtomicCover (I : C.Iter f (insert j j)) : Prop :=
  ∀ G, IsGeneric I.poset G → ∃ s, C.Pattern j s ∧ ∃ p ∈ G, MatchingCone I j s p

/-- Discrete letters account for every possible generic. -/
theorem Seed.Discrete.cover {P : ForcingPoset M.carrier} {S : Seed P true}
    (h : S.Discrete) (hf : apply f j = S.row C j) (hs : I.prev.Stable) : AtomicCover I := by
  intro G hg
  have hj := I.prev.mem
  have hd : Definable1 M.carrier (fun p ↦ j ∈ dom p) := by zfdef
  obtain ⟨p, hp, hd⟩ := generic_hit hg hd (by
    intro p hp
    have hv := I.mem_iff.mp (hg.subset hp)
    obtain ⟨n, hn, hl⟩ := S.dense _ (S.read_mem (j := j) hv)
    have hp' := I.prev.mem_iff.mpr (hv.cut hj)
    obtain ⟨q, hq, he, hd, he'⟩ := S.attach I hp' hn
    refine ⟨_, (S.last_iff I hf hq (hg.subset hp)).mpr ?_, hd⟩
    rw [he, he']
    exact ⟨.refl hp', fun _ ↦ hd, hl⟩)
  have hv := I.mem_iff.mp (hg.subset hp)
  obtain ⟨-, -, s, -, hpat, hp'⟩ := CaptureWords.matching_pattern hs (hg.subset hp)
  obtain ⟨q, hq⟩ := (h.atomic (J := I) hf) _ hpat
  refine ⟨_, hpat, _, hg.upward hp hq.mem ((S.last_iff I hf (hg.subset hp) hq.mem).mpr ?_), hq⟩
  rw [hq.cut]
  refine ⟨I.prev.poset.le_one _ (I.prev.mem_iff.mpr (hv.cut hj)), fun _ ↦ hd, ?_⟩
  by_cases hq' : j ∈ dom q
  · obtain ⟨n, -, _, -, hpn, -⟩ := hv.parts hd
    have hw := I.mem_iff.mp hq.mem
    obtain ⟨m, -, _, -, hqm, -⟩ := hw.parts hq'
    obtain rfl := hpat.fn.2 _ _ _ (hp'.entry (ZFSet.mem_insert _ _) (ZFSet.mem_irrefl _) hpn)
      (hq.letters.entry (ZFSet.mem_insert _ _) (ZFSet.mem_irrefl _) hqm)
    rw [S.read_of_mem hw hqm, ← S.read_of_mem hv hpn]
    exact .refl (S.read_mem hv)
  rw [S.read_of_notMem hq']
  exact P.le_one _ (S.read_mem hv)

/-- Each possible generic extension is the extension by the preceding cut. -/
theorem AtomicCover.extension (h : AtomicCover I) (hg : IsGeneric I.poset G) :
    (M.extend _ hg).carrier = (M.extend _ (I.prev_generic hg)).carrier := by
  obtain ⟨s, hs, p, hp, hcone⟩ := h _ hg
  exact hcone.extension (sub_succ _) hs (I.prev_generic hg)
    (I.quotient_generic I.prev (sub_succ _) hg) hp

/-- One letter detects positivity for any event with a positive set of possible tuples. -/
theorem AtomicCover.detects (h : AtomicCover I) (hc : HasCCC M.carrier I.poset)
    (hx : X ∈ M.carrier) : Detects I X := by
  intro m hm E he hp
  obtain ⟨G, hg, hpos⟩ := positive_somewhere hc hx hm he.toCode hp
  obtain ⟨s, hs, p, hp, hcone⟩ := h _ hg
  obtain ⟨n, hn, hsn⟩ := hs.value I.last_mem (ZFSet.mem_irrefl _)
  refine ⟨_, hn, ?_⟩
  rintro ⟨D, hd, hsub, ⟨a, ha, hi⟩, hh⟩
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨t, ht, hdis, hav, hE⟩ := hpos _ (hv hd) hsub ⟨_, hv ha, hi⟩
  rw [tuples_ext hv hx hm] at ht
  obtain ⟨q, hq, -, hqs, hf⟩ := hcone.hit (sub_succ _) (I.prev_generic hg)
    (I.quotient_generic I.prev (sub_succ _) hg) hp he.toCode (ZFSet.mem_sep.mp hE).2
  refine hh _ ht hdis hav ⟨_, hq, ?_, hf⟩
  intro k a b hka hkb
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hkb)
  exact hs.fn.2 _ _ _ (hqs.entry (ZFSet.mem_insert _ _) (ZFSet.mem_irrefl _) hka) hsn

end CaptureIteration.Plan

/-- Atomic letters covering every generic suffice for trace preservation. -/
theorem CaptureWide.Preserved.atomic (h : CaptureWide.Preserved I.prev X)
    (p : CaptureWide.Presentation I X) (hc : HasCCC M.carrier I.poset) (hm : Mixes I.prev)
    (ha : AtomicGuides I.prev I) (hk : AtomicCover I) : CaptureWide.Preserved I X :=
  h.successor p hc hm (ha.answers (sub_succ _))
    (fun hs _ hv ↦ ha.projects (sub_succ _) hs p.vertices hv)
    (hk.detects hc p.vertices)
    fun _ hg ↦ Full.of_eq (hk.extension hg) (h.full _ (I.prev_generic hg))

end TopologyByExample.Forcing
