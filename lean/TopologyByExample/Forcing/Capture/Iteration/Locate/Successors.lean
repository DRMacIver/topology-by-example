/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.ProjectTrees
public import TopologyByExample.Forcing.Capture.Steps.Branch.Answers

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
    Borel Q X m F :=
  Borel.of_assembly h hx hm he hf hh

variable {I : C.Iter f (insert j j)}

/-- Assembly at a fan stage. -/
theorem fan_extension (B : Link I n U Y) (hg : IsGeneric I.prev.poset G)
    (hh : IsGeneric (B.system hg).poset H) :
    (M.extend _ (B.assemble_generic hg hh)).carrier =
      ((M.extend _ hg).extend _ hh).carrier :=
  (B.dense hg).assemble_extension (sub_succ _) hh

/-- Pull a Borel name to the fan forcing. -/
theorem fan_pull (B : Link I n U Y) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hg : IsGeneric I.prev.poset G) (he : Borel I.poset X m E) :
    Borel (B.system hg).poset X m (B.pull hg (tuples M.carrier X m) E) :=
  (B.dense hg).pull_borel (sub_succ _) hx hm he

/-- Pull a Borel name to the region forcing. -/
theorem tree_pull (B : CaptureBranch.Link I U Y) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hg : IsGeneric I.prev.poset G) (he : Borel I.poset X m E) :
    Borel (B.system hg).poset X m (B.pull hg (tuples M.carrier X m) E) :=
  (B.dense hg).pull_borel (sub_succ _) hx hm he

/-- A fan stage projects Borel events by pure truth at the given stem. -/
theorem fan_projects (B : Link I n U Y) (h : Safe I) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega)
    (ht : ∀ G, ∀ hg : IsGeneric I.prev.poset G, TraceCCC (M.extend _ hg).carrier X)
    (hl : ∀ G, ∀ hg : IsGeneric I.prev.poset G, CaptureRank.Limits (B.system hg) X m) :
    Projects I.prev I X m := by
  refine Projects.of_guides h hx hm fun G hg ↦ ⟨_, _, B.dense hg, fun k hk ↦ ?_⟩
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  exact ⟨_, B.guideTags hg hk, GuideProjects.fan (B.system hg) (hv hx) hm (ht _ hg)
    (hl _ hg) (B.table.numbering.stem_at k)⟩

open CaptureFrame

/-- A tree stage projects Borel events by pure truth at the given guide. -/
theorem tree_projects (B : CaptureBranch.Link I U Y) (h : Safe I) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega)
    (hb : ∀ G, ∀ hg : IsGeneric I.prev.poset G, Base (M.extend _ hg).carrier X S)
    (hs : ∀ G, ∀ hg : IsGeneric I.prev.poset G, Sections (M.extend _ hg).carrier X)
    (hl : ∀ G, ∀ hg : IsGeneric I.prev.poset G, CaptureBranch.Panel (M.extend _ hg).carrier
      (aleph1In M.carrier) (apply (val G U) (aleph1In M.carrier)) S
      (tests (M.extend _ hg).carrier X S) (val G U)) : Projects I.prev I X m := by
  refine Projects.of_guides h hx hm fun G hg ↦ ⟨_, _, B.dense hg, fun k hk ↦ ?_⟩
  exact ⟨_, B.guideTags hg hk, GuideProjects.tree (B.system hg) (hb _ hg)
    (hs _ hg) hm ((hl _ hg).family _ hk)⟩

end TopologyByExample.Forcing.CaptureLocate
