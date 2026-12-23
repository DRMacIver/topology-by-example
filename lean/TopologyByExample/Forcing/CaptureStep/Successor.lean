/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureStep.Match

/-!
# A slalom for the passage from a prefix to its successor

For each family of Borel words on the successor forcing, one slalom
in the prefix model suffices for all tuples and assignments of patterns.
It may be replaced by any ground slalom covering all but finitely many
of its relevant pairs. The resulting implications hold for every
column on a cone at the prescribed guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep

open TransitiveModel CaptureTraces CaptureFrame CaptureBorel CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureSucc
open PartitionForcing
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph)

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K W : Set ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f (insert j j)} {c : ℕ → ℕ}

/-- The single-link form of pure localization of discrepancies. -/
theorem successor (a : Criterion M X S R Z) (o : Origin C X)
    (B : C.Built R Z d f (insert j j)) (hG : IsGeneric B.iter.prev.poset G)
    (hm : m ∈ ZFSet.omega) (hc : Budget M.carrier c) (ha : Alphabet M.carrier Y H)
    (he : Names B.iter.poset X m H E) :
    ∃ L, Slim (M.extend _ hG).carrier Y c L ∧
      ∀ t ∈ tuples M.carrier X m, ∀ s, C.Pattern j s →
      ∀ D ∈ M.carrier, ((L ∩ H) \ D).toSet.Finite → ∀ F ∈ M.carrier,
      (∀ a ∈ H, Code B.iter.prev.poset (tuples M.carrier X m) (apply F a)) →
      (∀ a ∈ H, (∃ p ∈ B.iter.poset.P, restrict p j ∈ G ∧ Matches j (insert j j) s p ∧
        CaptureEvents.Forces B.iter.poset (apply E a) p t) → Happens (apply F a) G t) →
      ∃ p ∈ B.iter.poset.P, restrict p j ∈ G ∧ Matches j (insert j j) s p ∧
        ∀ a ∈ H, a ∉ D → ∀ q ∈ B.iter.poset.P, B.iter.poset.Le q p → At (apply E a) q t →
          CaptureEvents.Forces B.iter.prev.poset (apply F a) (restrict q j) t := by
  obtain ⟨n, U, A, hserved, link⟩ := B.link
  have hx := o.setup.mem
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have ht := a.traces o (B.stage j (ZFSet.mem_insert _ _)) hG
  have hbase := a.lift (N := M.extend _ hG) hv
  obtain ⟨P, hp, hp'⟩ := pull_names link hG hx hm ha.mem he
  obtain ⟨L, hl, hh⟩ := hp.pure hv hbase ht.sections hm ht.ccc
    (a.limits link hserved hG ht hm) (fun _ hs ↦ (a.filters link hserved hG ht _ hs).lists) hc ha
  refine ⟨L, hl, fun t ht' s hs D hd hfin F hf hF h ↦ ?_⟩
  obtain ⟨k, hk, hsk⟩ := hs.value B.iter.last_mem (ZFSet.mem_irrefl _)
  have ht'' : t ∈ tuples (M.extend _ hG).carrier X m := by
    rw [tuples_ext hv hx hm]
    exact ht'
  obtain ⟨p, hpm, hps, he'⟩ := hh _ (link.table.numbering.stem hk) _ ht''
  obtain ⟨q, hqm, hqs, hq⟩ := replace_list (fun _ h ↦ (hp.borel _ h).toCode)
    (hv (trans hT ht')) hpm hps (fun K hK hk a ha' ↦ by
      obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (ha.sub ha')
      exact he' _ hK hk _ hi _ ha') hfin
  exact matching link hG hT ht' ha.mem hd he.mem hf (fun _ ha ↦ (he.borel _ ha).toCode) hF
    hs hk hsk hp' hqm hqs hq h

end TopologyByExample.Forcing.CaptureStep
