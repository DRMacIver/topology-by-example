/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.Answers
public import TopologyByExample.Forcing.CaptureLocate.Successors
public import TopologyByExample.Forcing.CaptureWideModels.Limit
public import TopologyByExample.Forcing.CaptureWide.Limit

/-!
# Wide projection induction across all three step types

We combine `CaptureLocate.fan_projects`, `CaptureLocate.tree_projects`,
`CaptureBorelStep.Link.borel_projects`, and `CaptureWideModels.limit_projects`
into a single inductive framework covering all three successor types (`L` fan,
Case 1 `S` tree, Case 2 `C_l ↾ B` Borel cone) and arbitrary limits inside a
wide iteration `C : Plan M.carrier true`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureEvents
open CaptureIteration CaptureIteration.Plan CapturePatterns CaptureLocate CaptureWide

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i j k δ f n l U Y X S B T m : ZFSet.{u}}

/-- Classification of a successor stage `I : C.Iter f (insert j j)` in the
two-case wide Q-set iteration: an `L` fan step, a Case 1 Souslin tree step,
or a Case 2 `C_l ↾ B` Borel-cone step. -/
inductive WideStep (I : C.Iter f (insert j j)) (X : ZFSet.{u}) : Prop where
  /-- An ultrafilter fan step (`L`). -/
  | fan (n U Y : ZFSet.{u}) (link : Plan.Link I n U Y)
      (trace : ∀ G, ∀ hg : IsGeneric I.prev.poset G,
        TraceCCC (M.extend _ hg).carrier X)
      (limits : ∀ m ∈ ZFSet.omega, ∀ G, ∀ hg : IsGeneric I.prev.poset G,
        CaptureRank.Limits (link.system hg) X m)
  /-- A Case 1 Souslin tree step (`S`). -/
  | tree (S U Y : ZFSet.{u}) (link : CaptureBranch.Link I U Y)
      (base : ∀ G, ∀ hg : IsGeneric I.prev.poset G,
        CaptureFrame.Base (M.extend _ hg).carrier X S)
      (sections : ∀ G, ∀ hg : IsGeneric I.prev.poset G,
        CaptureTraces.Sections (M.extend _ hg).carrier X)
      (panel : ∀ G, ∀ hg : IsGeneric I.prev.poset G,
        CaptureBranch.Panel (M.extend _ hg).carrier
          (aleph1In M.carrier) (apply (val G U) (aleph1In M.carrier)) S
          (CaptureFrame.tests (M.extend _ hg).carrier X S) (val G U))
  /-- A Case 2 restricted Borel cone step (`C_l ↾ B`). -/
  | borel (l B T : ZFSet.{u}) (link : CaptureBorelStep.Link I X l B T)
      (decide_borel : ∀ m ∈ ZFSet.omega,
        ∀ (G : Set ZFSet.{u}) (hg : IsGeneric I.prev.poset G)
          (n : ZFSet.{u}), n ∈ C.indices → ∀ (F : ZFSet.{u}),
          Borel I.poset X m F →
          CaptureTraces.Test (M.extend _ hg).carrier X m
            (link.Value hg n (link.pull hg (tuples M.carrier X m) F)))

/-- Every successor step preserves `HasCCC`. -/
theorem wideStep_ccc {I : C.Iter f (insert j j)} (hs : WideStep I X)
    (hprev : HasCCC M.carrier I.prev.poset) : HasCCC M.carrier I.poset := by
  cases hs with
  | fan _ _ _ link _ _ => exact CaptureBranch.fan_ccc link hprev
  | tree _ _ _ link _ _ _ => exact link.ccc
  | borel _ _ _ link _ => exact link.ccc

/-- Every successor step projects Borel events down to the preceding cut. -/
theorem wideStep_projects {I : C.Iter f (insert j j)} (hs : WideStep I X)
    (hsafe : Safe I) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) :
    Projects I.prev I X m := by
  cases hs with
  | fan _ _ _ link trace limits =>
    exact fan_projects link hsafe hx hm trace (limits m hm)
  | tree _ _ _ link base sections panel =>
    exact tree_projects link hsafe hx hm base sections panel
  | borel _ _ _ link decide_borel =>
    exact link.borel_projects hsafe hx hm (decide_borel m hm)

/-- Transfinite induction proving `CaptureLocate.Below K X` across all cuts of
a wide iteration with fan, Case 1 tree, and Case 2 Borel-cone successors and
safe limits. -/
theorem wide_below (K : C.Iter f δ)
    (hx : X ∈ M.carrier)
    (hsound : ∀ j, j ⊆ δ → C.Sound f j)
    (hmix : ∀ j, ∀ J : C.Iter f j, j ⊆ δ → Mixing J)
    (hsafe : ∀ j, ∀ J : C.Iter f j, j ⊆ δ → Safe J)
    (hstep : ∀ k, k ∈ δ → ∀ (J : C.Iter f (insert k k)),
      insert k k ⊆ δ → WideStep J X)
    (hlim : ∀ j, ∀ J : C.Iter f j, j ⊆ δ →
      (∀ k ∈ j, insert k k ∈ j) →
      (∀ k, ∀ hk : k ∈ j, Answers (J.stage k hk) J) ∧
      (∀ k, ∀ hk : k ∈ j, ∀ r, ∀ hr : r ∈ j, r ⊆ k →
        Answers (J.stage r hr) (J.stage k hk)) ∧
      (∀ k, ∀ hk : k ∈ j, ∀ G, ∀ hg : IsGeneric (J.stage k hk).augmented G,
        TraceCCC (M.extend _ hg).carrier X)) :
    Below K X := by
  have hmain : ∀ j, ∀ hj : j ⊆ δ, ∀ (J : C.Iter f j), Below J X := by
    intro j
    induction j using ZFSet.inductionOn with
    | h j ih =>
      intro hj J i I hi m hm
      rcases I.ord.eq_or_mem_of_subset J.ord hi with rfl | hmem
      · exact CaptureLocate.self I hx hm
      by_cases hsucc : ∃ k, j = insert k k
      · obtain ⟨k, rfl⟩ := hsucc
        have hk : k ∈ insert k k := ZFSet.mem_insert k k
        have hik : i ⊆ k := (ZFSet.mem_insert_iff.mp hmem).elim
          (fun e ↦ e ▸ (fun _ h ↦ h : k ⊆ k)) (J.prev.ord.isTransitive i)
        have hprev_below : Below J.prev X :=
          ih k hk (fun _ h ↦ hj (ZFSet.mem_insert_of_mem _ h)) J.prev
        have h1 : Projects I J.prev X m := hprev_below i I hik m hm
        have h2 : Projects J.prev J X m :=
          wideStep_projects (hstep k (hj hk) J hj) (hsafe _ J hj) hx hm
        exact CaptureLocate.compose hik (sub_succ _) (hsound _ hj) (hmix _ J hj)
          hx hm h1 h2
      · have hlim_j : ∀ k ∈ j, insert k k ∈ j := by
          intro k hk
          have hsub : insert k k ⊆ j := fun _ h' ↦
            (ZFSet.mem_insert_iff.mp h').elim (fun e ↦ e ▸ hk)
              (fun h'' ↦ J.ord.isTransitive k hk h'')
          exact ((ZFSet.isOrdinal_succ (J.ord.mem hk)).eq_or_mem_of_subset
            J.ord hsub).resolve_left fun e ↦ hsucc ⟨k, e.symm⟩
        obtain ⟨hans, hans_seg, htrace⟩ := hlim j J hj hlim_j
        have hproj : ∀ r, ∀ hr : r ∈ j, ∀ k, ∀ hk : k ∈ j, k ⊆ r →
            Projects (J.stage k hk) (J.stage r hr) X m := by
          intro r hr k hk hkr
          exact ih r hr (fun _ h' ↦ hj (J.ord.isTransitive r hr h'))
            (J.stage r hr) k (J.stage k hk) hkr m hm
        have hIeq : I = J.stage i hmem := by
          cases I; cases J.stage i hmem; rfl
        rw [hIeq]
        exact limit_projects J hlim_j (hsafe _ J hj).ccc (hsound _ hj) (hmix _ J hj)
          hans hans_seg hx hm (hsafe _ J hj)
          (fun r hr ↦ hsafe _ (J.stage r hr) (fun _ h' ↦ hj (J.ord.isTransitive r hr h')))
          htrace hproj hmem
  exact hmain δ (fun _ h ↦ h) K

/-- Every limit cut of a wide iteration with safe prefixes satisfies `HasCCC`. -/
theorem wide_limit_ccc (K : C.Iter f δ) (h0 : ∅ ∈ δ)
    (hlim : ∀ k ∈ δ, insert k k ∈ δ)
    (hsafe : ∀ j, ∀ h : j ∈ δ, Safe (K.stage j h)) :
    HasCCC M.carrier K.poset :=
  CaptureWide.limit_ccc K h0 hlim hsafe

end TopologyByExample.Forcing.CaptureWideModels
