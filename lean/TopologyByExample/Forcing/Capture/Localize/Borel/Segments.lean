/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Succ.Successor
public import TopologyByExample.Forcing.Capture.Localize.Borel.Criterion
public import TopologyByExample.Forcing.Capture.Localize.Borel.Limit
public import TopologyByExample.Forcing.Model.Elements

/-!
# Borel projections on every segment

At a successor, combine pure decision on a single ultrafilter tree
with the projection through the preceding segment. At a limit use
the simultaneous recurrence. The trace hypotheses needed at either
step are obtained from the previous projections to the empty cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorel

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j δ f b u E Z d n m X Y L U : ZFSet.{u}} {G : Set ZFSet.{u}} {I : C.Iter f i}

variable {S : ZFSet.{u}}

/-- Projection at a single cut preserves Borel names. -/
theorem same (I : C.Iter f i) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) :
    Projects I I X m := by
  intro E he
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  exact borel_congr hx hm he (I.rho_code I ht he.mem)
    fun _ hg _ ht' ↦ (I.rho_self hg ht ht' he.toCode).symm

/-- Composition of two Borel projection statements. -/
theorem compose (B : C.Built R Z d f δ) (I : C.Iter f i) (J : C.Iter f j)
    (hij : i ⊆ j) (hj : j ⊆ δ) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hi : Projects I J X m) (hk : Projects J B.iter X m) : Projects I B.iter X m := by
  intro E he
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  exact borel_congr hx hm (hi _ (hk _ he)) (I.rho_code B.iter ht he.mem)
    fun _ hg _ ht' ↦ B.rho_compose I J hij hj hc ht ht' he.toCode hg

namespace Criterion

variable (a : Criterion M X S R Z) (o : Origin C X)
include a o

/-- The one-step projection in the context supplied by the earlier cuts. -/
theorem successor (B : C.Built R Z d f (insert j j)) (b : Below B.iter.prev X)
    (hm : m ∈ ZFSet.omega) : Projects B.iter.prev B.iter X m := by
  obtain ⟨n, U, Y, hs, L⟩ := B.link
  exact fun _ he ↦ CaptureSucc.successor L o.ccc o.setup.mem hm
    (fun _ hg ↦ (o.prefix b hg).ccc) (fun _ hg ↦ a.limits L hs hg (o.prefix b hg) hm) he

/-- Pure projection preserves Borel tests on every segment of a built iteration. -/
theorem below (B : C.Built R Z d f δ) : Below B.iter X := by
  induction δ using ZFSet.inductionOn with
  | h δ ih =>
    intro i I hi m hm
    rcases I.ord.eq_or_mem_of_subset B.iter.ord hi with rfl | h
    · exact same I o.setup.mem hm
    by_cases he : ∃ j, δ = insert j j
    · obtain ⟨j, rfl⟩ := he
      have hj := ZFSet.mem_insert j j
      have hij : i ⊆ j := (ZFSet.mem_insert_iff.mp h).elim
        (fun e ↦ e ▸ (fun _ h ↦ h : j ⊆ j)) (B.iter.prev.ord.isTransitive i)
      have b := ih _ hj (B.stage _ hj)
      exact compose B I B.iter.prev hij (subset_insert_self _) o.ccc o.setup.mem hm (b _ I hij _ hm)
        (a.successor o B b hm)
    have hl : ∀ j ∈ δ, insert j j ∈ δ := by
      intro j hj
      have hs : insert j j ⊆ δ := fun _ hk ↦ (ZFSet.mem_insert_iff.mp hk).elim
        (fun e ↦ e ▸ hj) (fun hk ↦ B.iter.ord.isTransitive _ hj hk)
      exact ((ZFSet.isOrdinal_succ (B.iter.ord.mem hj)).eq_or_mem_of_subset
        B.iter.ord hs).resolve_left fun e ↦ he ⟨_, e.symm⟩
    have hp : Earlier B.iter X m := ⟨hl, o.ccc, o.setup.mem, hm,
      fun _ hj _ hg ↦ (o.augmented (ih _ hj (B.stage _ hj)) hg).ccc,
      fun _ hj _ hk hkj ↦ ih _ hj (B.stage _ hj) _ (B.iter.stage _ hk) hkj _ hm⟩
    exact fun _ he ↦ Earlier.allCuts (B := B) hp he i h

/-- The two trace properties hold in the extension by the iteration. -/
theorem traces (B : C.Built R Z d f δ) (hg : IsGeneric B.iter.poset G) :
    Traces (M.extend _ hg).carrier X := o.prefix (a.below o B) hg

end Criterion

end TopologyByExample.Forcing.CaptureBorel
