/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureLocate.Projects
public import TopologyByExample.Forcing.CaptureBranch.Answers
public import TopologyByExample.Forcing.CaptureBranch.Borel
public import TopologyByExample.Forcing.CaptureRank.Successor

/-!
# Borel projection through a fan or a tree stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate

open TransitiveModel

open CaptureEvents CaptureStart CapturePatterns CaptureTraces
open CaptureVertices (def_app app_mem graph countable_range)

variable {M N : CTM.{u}} {G H J : Set ZFSet.{u}}
  {X T A B D E F L Y Z S p q r x y z t u w a b c i j k n m s f g ξ η α β δ d e U : ZFSet.{u}}

open CaptureIteration CaptureIteration.Plan CaptureWide

variable {C : Plan M.carrier true} {I : C.Iter f i} {K : C.Iter f j} {R : C.Iter f δ}

/-- Transport a Borel event to the second forcing via assembly of filters. -/
theorem assemble_borel {P : ForcingPoset M.carrier} {Q : ForcingPoset N.carrier}
    (h : M.carrier ⊆ N.carrier) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Borel P X m E) (hf : Code Q (tuples M.carrier X m) F)
    (hh : ∀ H, ∀ hH : IsGeneric Q H, ∃ G, ∃ hG : IsGeneric P G,
      (M.extend _ hG).carrier ⊆ (N.extend _ hH).carrier ∧
      ∀ t ∈ tuples M.carrier X m, Happens F H t ↔ Happens E G t) :
    Borel Q X m F := by
  apply Borel.of_happens _ (h hx) hm
  · intro H hg
    obtain ⟨G, hg', hv, hh⟩ := hh H hg
    have hs : M.carrier ⊆ (M.extend _ hg').carrier := subset_genericExtension _ hg'.one_mem
    refine (CaptureSucc.test_up hv (hs hx) hm (he.happens hx hm hg')).of_iff fun t ht ↦ ?_
    rw [tuples_ext (hs.trans hv) hx hm] at ht
    exact (hh _ ht).symm
  rw [tuples_ext h hx hm]
  exact hf

variable {I : C.Iter f (insert j j)}

/-- Assembly at a fan stage. -/
theorem fan_extension (B : Link I n U Y) (hg : IsGeneric I.prev.poset G)
    (hh : IsGeneric (B.system hg).poset H) :
    (M.extend _ (B.assemble_generic hg hh)).carrier =
      ((M.extend _ hg).extend _ hh).carrier := by
  have same (G' H' : Set ZFSet.{u}) (hg' : IsGeneric I.prev.poset G')
      (hh' : IsGeneric (B.system hg').poset H') (eg : G' = G) (eh : H' = H) :
      ((M.extend _ hg').extend _ hh').carrier = ((M.extend _ hg).extend _ hh).carrier := by
    subst G' H'
    rfl
  exact (B.extension (B.assemble_generic hg hh)).trans
    (same _ _ _ _ (B.project_assemble hg hh) (B.trees_assemble hg hh))

/-- Pull a Borel name to the fan forcing. -/
theorem fan_pull (B : Link I n U Y) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hg : IsGeneric I.prev.poset G) (he : Borel I.poset X m E) :
    Borel (B.system hg).poset X m (B.pull hg (tuples M.carrier X m) E) :=
  assemble_borel (subset_genericExtension _ hg.one_mem) hx hm he
    (B.pull_code hg (tuples_mem _ hx _ (trans omega_mem hm)) he.mem)
    fun _ hh ↦ ⟨_, B.assemble_generic hg hh, (fan_extension B hg hh).subset,
      fun _ ht ↦ B.happens_pull hg hh ht⟩

/-- Pull a Borel name to the region forcing. -/
theorem tree_pull (B : CaptureBranch.Link I U Y) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hg : IsGeneric I.prev.poset G) (he : Borel I.poset X m E) :
    Borel (B.system hg).poset X m (B.pull hg (tuples M.carrier X m) E) :=
  assemble_borel (subset_genericExtension _ hg.one_mem) hx hm he
    (B.pull_code hg (tuples_mem _ hx _ (trans omega_mem hm)) he.mem)
    fun _ hh ↦ ⟨_, B.assemble_generic hg hh, (B.assemble_extension hg hh).subset,
      fun _ ht ↦ B.happens_pull hg hh ht⟩

/-- A fan stage projects Borel events by pure truth at the given stem. -/
theorem fan_projects (B : Link I n U Y) (h : Safe I) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega)
    (ht : ∀ G, ∀ hg : IsGeneric I.prev.poset G, TraceCCC (M.extend _ hg).carrier X)
    (hl : ∀ G, ∀ hg : IsGeneric I.prev.poset G, CaptureRank.Limits (B.system hg) X m) :
    Projects I.prev I X m := by
  refine of_witness (sub_succ _) hx hm ?_
  intro E he G hg s hs
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨y, hy, hys, F, hf, hr⟩ := read_pattern h hx hm he
    (hs.tail I.prev.mem I.mem (sub_succ _))
  obtain ⟨k, hk, hks⟩ := hs.value I.last_mem (ZFSet.mem_irrefl _)
  have htest := CaptureRank.successor (hv hx) hm (ht _ hg) (hl _ hg)
    (fan_pull B hx hm hg hf) (B.table.numbering.stem_at k)
  refine htest.of_iff fun t ht' ↦ ?_
  rw [tuples_ext hv hx hm] at ht'
  exact (B.value_iff hg hs.fn hk hks (tuples_mem _ hx _ (trans omega_mem hm)) ht' hf.toCode).trans
    (hr.witness hy hs.fn hys ht').symm

open CaptureFrame

/-- A tree stage projects Borel events by pure truth at the given guide. -/
theorem tree_projects (B : CaptureBranch.Link I U Y) (h : Safe I) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega)
    (hb : ∀ G, ∀ hg : IsGeneric I.prev.poset G, Base (M.extend _ hg).carrier X S)
    (hs : ∀ G, ∀ hg : IsGeneric I.prev.poset G, Sections (M.extend _ hg).carrier X)
    (hl : ∀ G, ∀ hg : IsGeneric I.prev.poset G, CaptureBranch.Panel (M.extend _ hg).carrier
      (aleph1In M.carrier) (apply (val G U) (aleph1In M.carrier)) S
      (tests (M.extend _ hg).carrier X S) (val G U)) : Projects I.prev I X m := by
  refine of_witness (sub_succ _) hx hm ?_
  intro E he G hg s hp
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨y, hy, hys, F, hf, hr⟩ := read_pattern h hx hm he
    (hp.tail I.prev.mem I.mem (sub_succ _))
  obtain ⟨k, hk, hks⟩ := hp.value I.last_mem (ZFSet.mem_irrefl _)
  have htest := (B.system hg).borel_value (hb _ hg) (hs _ hg) hm
    (tree_pull B hx hm hg hf) ((hl _ hg).family _ hk)
  refine htest.of_iff fun t ht' ↦ ?_
  rw [tuples_ext hv hx hm] at ht'
  exact (B.value_iff hg hp.fn hk hks (tuples_mem _ hx _ (trans omega_mem hm)) ht' hf.toCode).trans
    (hr.witness hy hp.fn hys ht').symm

end TopologyByExample.Forcing.CaptureLocate
