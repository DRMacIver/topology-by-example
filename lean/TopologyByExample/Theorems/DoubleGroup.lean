/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoubleCharts
public import TopologyByExample.Theorems.RouteGluing
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# The fundamental group of an open double

Folding identifies the fundamental groups of both sides with that of the
target. On loops in the bridge, their inclusions in the amalgam agree.
Gluing gives a homomorphism from the fundamental group of the double to
the amalgam. The inverse is induced by including the two sides.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open CategoryTheory Set Topology

namespace TopologyByExample.OpenDouble

open AsphericalUnion

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (f : C(Y, X)) (y : Y)

private theorem cover_route [PathConnectedSpace X] [PathConnectedSpace Y] (z : Space f) :
    ∃ γ : Path (bridge f y) z, ∀ i, z ∈ side f i → range γ ⊆ side f i := by
  rcases z with ⟨⟨⟨i, x⟩⟩ | t⟩
  · obtain ⟨γ, hγ⟩ := (side_pathConnected f i).joinedIn _ (bridge_mem_side f i y)
      (copy f i x) rfl
    refine ⟨γ, fun j hj ↦ ?_⟩
    change i = j at hj
    subst j
    rintro _ ⟨s, rfl⟩
    exact hγ s
  · refine ⟨(PathConnectedSpace.somePath y t).map (bridge_embedding f).continuous, ?_⟩
    rintro _ _ _ ⟨_, rfl⟩
    exact trivial

private theorem fold_over_bridge (γ : Path (bridge f y) (bridge f y))
    (hγ : range γ ⊆ range (bridge f)) :
    ∃ g : FundamentalGroup Y y, FundamentalGroup.map (fold f) (bridge f y)
      (.of (FundamentalGroupoid.fromPath (.mk γ))) = FundamentalGroup.map f y g := by
  choose p hp using fun t ↦ hγ (mem_range_self t)
  have h : Continuous p := by
    rw [(bridge_embedding f).isInducing.continuous_iff, show bridge f ∘ p = γ from funext hp]
    exact γ.continuous
  let δ : Path y y := ⟨⟨p, h⟩, (bridge_embedding f).injective ((hp 0).trans γ.source),
    (bridge_embedding f).injective ((hp 1).trans γ.target)⟩
  refine ⟨FundamentalGroup.fromPath (.mk δ), ?_⟩
  have he : γ.map (fold f).continuous = δ.map f.continuous := by
    apply Path.ext
    funext t
    change fold f (γ t) = f (p t)
    rw [← hp t, fold_bridge]
  change FundamentalGroup.fromPath (.mk (γ.map (fold f).continuous)) =
    FundamentalGroup.fromPath (.mk (δ.map f.continuous))
  rw [he]
  rfl

private def sideGroup (i : Bool) :
    FundamentalGroup (side f i) ⟨bridge f y, bridge_mem_side f i y⟩ ≃*
      FundamentalGroup X (f y) :=
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv (sideEquiv f i)
  E.fullyFaithfulFunctor.mulEquivEnd (FundamentalGroupoid.mk ⟨bridge f y, bridge_mem_side f i y⟩)

private def inclGroup (i : Bool) :
    FundamentalGroup (side f i) ⟨bridge f y, bridge_mem_side f i y⟩ →*
      FundamentalGroup (Space f) (bridge f y) :=
  FundamentalGroup.map ⟨Subtype.val, continuous_subtypeVal⟩ ⟨bridge f y, bridge_mem_side f i y⟩

private theorem fold_incl (i : Bool)
    (g : FundamentalGroup (side f i) ⟨bridge f y, bridge_mem_side f i y⟩) :
    FundamentalGroup.map (fold f) (bridge f y) (inclGroup f y i g) = sideGroup f y i g := by
  rcases g with ⟨q⟩
  exact Quotient.inductionOn q fun _ ↦ rfl

private theorem through_bridge (i : Bool) (g : FundamentalGroup Y y) :
    inclGroup f y i ((sideGroup f y i).symm (FundamentalGroup.map f y g)) =
      FundamentalGroup.map ⟨bridge f, (bridge_embedding f).continuous⟩ y g := by
  let m : C(Y, side f i) := ⟨fun t ↦ ⟨bridge f t, trivial⟩,
    (bridge_embedding f).continuous.subtype_mk _⟩
  have h : (sideGroup f y i).symm (FundamentalGroup.map f y g) =
      FundamentalGroup.map m y g := by
    apply (sideGroup f y i).injective
    rw [MulEquiv.apply_symm_apply]
    rcases g with ⟨q⟩
    exact Quotient.inductionOn q fun _ ↦ rfl
  rw [h]
  rcases g with ⟨q⟩
  exact Quotient.inductionOn q fun _ ↦ rfl

/-- At a bridge point, the fundamental group is the pushout of the induced map with itself. -/
public theorem fundamentalGroup [PathConnectedSpace X] [PathConnectedSpace Y]
    (hX : LocalHomotopy.LocalContractible X) (hY : LocalHomotopy.LocalContractible Y)
    (y : Y) : Nonempty (FundamentalGroup (Space f) (bridge f y) ≃*
      Monoid.PushoutI (fun _ : Bool ↦ FundamentalGroup.map f y)) := by
  have := pathConnected f
  have hs := LocalHomotopy.simple_of_local (localContractible f hX hY)
  have := LocalHomotopy.local_of_one (LocalHomotopy.one_of_simple hs)
  choose c hm ho _ hsc using fun w : Space f ↦ hs w univ Filter.univ_mem
  let A : FinitePoset.SimplyConnectedAtlas (Space f) (Space f) :=
    ⟨c, ho, hsc, id, fun w ↦ mem_of_mem_nhds (hm w)⟩
  let φ := fun _ : Bool ↦ FundamentalGroup.map f y
  let ψ (i : Bool) := (Monoid.PushoutI.of (φ := φ) i).comp
    (FundamentalGroup.map (fold f) (bridge f y))
  have hc (x : Space f) : ∃ i, x ∈ side f i := by
    have hx : x ∈ side f false ∪ side f true := (union f).symm ▸ mem_univ x
    exact hx.elim (fun h ↦ ⟨false, h⟩) (fun h ↦ ⟨true, h⟩)
  have agree (i j : Bool) (γ : Path (bridge f y) (bridge f y))
      (hγ : range γ ⊆ side f i ∩ side f j) :
      ψ i (.of (FundamentalGroupoid.fromPath (.mk γ))) =
        ψ j (.of (FundamentalGroupoid.fromPath (.mk γ))) := by
    by_cases hij : i = j
    · rw [hij]
    have hr : side f i ∩ side f j = range (bridge f) := by
      cases i <;> cases j <;> first | contradiction | exact inter f | rw [inter_comm, inter]
    obtain ⟨g, hg⟩ := fold_over_bridge f y γ (hγ.trans_eq hr)
    have base (k : Bool) : ψ k (.of (FundamentalGroupoid.fromPath (.mk γ))) =
        Monoid.PushoutI.base φ g :=
      (congrArg (Monoid.PushoutI.of (φ := φ) k) hg).trans
        (Monoid.PushoutI.of_apply_eq_base φ k g)
    exact (base i).trans (base j).symm
  obtain ⟨F, hF⟩ := glueAlongRoutes A (bridge f y) (side f) (open_side f) hc
    (cover_route f y) ψ agree
  refine ⟨pushoutMulEquiv (φ := φ) (side f) (open_side f) (union f)
    (fun i ↦ bridge_mem_side f i y) (cover_route f y) F (sideGroup f y) ?_ ?_⟩
  · intro i
    refine MonoidHom.ext fun g ↦ (hF i (bridge_mem_side f i y) g).trans ?_
    exact congrArg (Monoid.PushoutI.of (φ := φ) i) (fold_incl f y i g)
  · exact MonoidHom.ext fun g ↦ (through_bridge f y false g).trans (through_bridge f y true g).symm

end TopologyByExample.OpenDouble
