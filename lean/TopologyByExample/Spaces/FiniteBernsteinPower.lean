/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FinitePointedPower
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.Algebra.Group.TransferInstance

/-!
# Finite-support powers of Bernstein's connected set

Starting with the constant family, change one coordinate at a time. Each finite
stage is Lindelöf even after taking a product with a second countable space.
Indeed the choice of coordinate can be compactified by adding a point that
makes no change. The choice of value is absorbed into the second countable
factor for the preceding stage.

An arbitrary group structure supplies a distinguished point and lets us use the
Σ-product lemma, which does not require continuity of the operations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

local notation "B" => BernsteinPlane.carrier

/-- A bijection fixing the choice of the distinguished point. -/
def bernsteinEquivReal : B ≃ ℝ :=
  (Cardinal.eq.mp (BernsteinPlane.cardinal_carrier.trans mk_real.symm)).some

/-- Transport addition to designate the support basepoint as zero. -/
local instance : AddGroup B := bernsteinEquivReal.addGroup
local instance : Nontrivial B := by
  rw [← one_lt_iff_nontrivial, BernsteinPlane.cardinal_carrier]
  exact one_lt_aleph0.trans_le aleph0_le_continuum

/-- The functions taking a fixed value outside a finite set of indices. -/
def FiniteBernsteinPower (ι : Type) : Set (ι → B) := {x | (support x).Finite}

namespace FiniteBernsteinPower

variable {ι : Type}

private def base : FiniteBernsteinPower ι := ⟨0, by simp [FiniteBernsteinPower]⟩

instance : Nonempty (FiniteBernsteinPower ι) := ⟨base⟩

open Classical in
private def edit (j : Option ι) (x : FiniteBernsteinPower ι) (b : B) : FiniteBernsteinPower ι :=
  ⟨fun i ↦ if j = some i then b else x.val i, by
    have hx : (support x.val).Finite := x.property
    cases j with
    | none => simpa [FiniteBernsteinPower] using hx
    | some k =>
      refine (hx.insert k).subset fun i hi ↦ ?_
      by_cases he : i = k
      · exact Or.inl he
      exact Or.inr (by simpa [mem_support, (Ne.symm he)] using hi)⟩

private def stage : ℕ → Set (FiniteBernsteinPower ι)
  | 0 => {base}
  | n+1 => range fun p : Option ι × (stage n × B) ↦ edit p.1 p.2.1.val p.2.2

private theorem stage_cover : (⋃ n, stage n : Set (FiniteBernsteinPower ι)) = univ := by
  classical
  refine eq_univ_of_forall fun x ↦ ?_
  have h (s : Finset ι) : ∀ y : FiniteBernsteinPower ι, support y.val ⊆ (s : Set ι) →
      y ∈ ⋃ n, stage n := by
    induction s using Finset.induction_on with
    | empty =>
      intro y hy
      have he : y = base := Subtype.ext (funext fun i ↦ by
        by_contra hn
        exact Finset.notMem_empty i (hy hn))
      exact mem_iUnion.mpr ⟨0, by simp [stage, he]⟩
    | insert i s hi ih =>
      intro y hy
      let z := edit (some i) y 0
      have hz : support z.val ⊆ s := by
        intro j hj
        by_cases he : i = j
        · simp [z, edit, he] at hj
        have hj' : j ∈ support y.val := by simpa [z, edit, he] using hj
        exact (Finset.mem_insert.mp (hy hj')).resolve_left (Ne.symm he)
      obtain ⟨n,hn⟩ := mem_iUnion.mp (ih z hz)
      refine mem_iUnion.mpr ⟨n+1, ?_⟩
      rw [stage]
      refine ⟨(some i,⟨z,hn⟩,y.val i), Subtype.ext (funext fun j ↦ ?_)⟩
      by_cases he : i = j <;> simp [edit,z,he]
  have hx : (support x.val).Finite := x.property
  exact h hx.toFinset x (by simp)

private theorem continuous_branch {D : Type} [TopologicalSpace D] {p : D → Prop}
    {f g : D → B} (dec : ∀ a, Decidable (p a)) (h : IsClopen {a | p a})
    (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun a ↦ @ite _ (p a) (dec a) (f a) (g a)) :=
  continuous_if (by rw [h.frontier_eq]; simp) hf.continuousOn hg.continuousOn

private theorem stage_lindelof (n : ℕ) (Z : Type) [TopologicalSpace Z]
    [SecondCountableTopology Z] :
    LindelofSpace (↥(stage n : Set (FiniteBernsteinPower ι)) × Z) := by
  classical
  induction n generalizing Z with
  | zero =>
    rw [stage]
    infer_instance
  | succ n ih =>
    let : TopologicalSpace ι := ⊥
    let : DiscreteTopology ι := ⟨rfl⟩
    have := ih (B × Z)
    let D := OnePoint ι × (↥(stage n : Set (FiniteBernsteinPower ι)) × (B × Z))
    let f : D → (↥(stage (n+1) : Set (FiniteBernsteinPower ι)) × Z) := fun p ↦
      (⟨edit p.1 p.2.1.val p.2.2.1, by rw [stage]; exact ⟨(p.1,p.2.1,p.2.2.1),rfl⟩⟩,p.2.2.2)
    have hf : Continuous f := by
      refine Continuous.prodMk (Continuous.subtype_mk (Continuous.subtype_mk
        (continuous_pi fun i ↦ ?_) _) _) (by fun_prop)
      have hc : IsClopen ({(i : OnePoint ι)} : Set (OnePoint ι)) := by
        refine ⟨isClosed_singleton, ?_⟩
        simpa using OnePoint.isOpenEmbedding_coe.isOpenMap {i} (isOpen_discrete _)
      refine continuous_branch _ ?_ (by fun_prop) ?_
      case refine_2 =>
        exact (continuous_apply i).comp (continuous_subtypeVal.comp (continuous_subtypeVal.comp
          (continuous_fst.comp continuous_snd)))
      exact hc.preimage (continuous_fst (Y := ↥(stage n : Set (FiniteBernsteinPower ι))
        × (B × Z)))
    have hs : Surjective f := by
      rintro ⟨⟨x,hx⟩,z⟩
      rw [stage] at hx
      obtain ⟨⟨j,y,b⟩,rfl⟩ := hx
      exact ⟨(j,y,b,z),rfl⟩
    have hh := isLindelof_univ.image hf
    rw [image_univ, hs.range_eq] at hh
    exact ⟨hh⟩

/-- The union of the Lindelöf stages is Lindelöf. -/
theorem lindelof : LindelofSpace (FiniteBernsteinPower ι) := by
  constructor
  rw [← stage_cover]
  apply isLindelof_iUnion
  intro n
  have := stage_lindelof (ι := ι) n Unit
  have h := isLindelof_univ.image (continuous_fst
    (X := ↥(stage n : Set (FiniteBernsteinPower ι))) (Y := Unit))
  rw [image_univ, (show Surjective (@Prod.fst ↥(stage n : Set (FiniteBernsteinPower ι)) Unit) from
    fun x ↦ ⟨(x,()), rfl⟩).range_eq] at h
  exact isLindelof_iff_lindelofSpace.mpr ⟨h⟩

/-- As a subspace of the countable-support product, the finite-support product
inherits the Fréchet–Urysohn property. -/
instance : FrechetUrysohnSpace (FiniteBernsteinPower ι) :=
  inferInstanceAs (FrechetUrysohnSpace (FinitePointedPower B ι))

/-- The net of finite truncations converges to the original family. -/
theorem dense : Dense (FiniteBernsteinPower ι) :=
  FinitePointedPower.dense

/-- A countable family of finitely supported points misses a coordinate. -/
theorem not_separable [Uncountable ι] : ¬ SeparableSpace (FiniteBernsteinPower ι) :=
  FinitePointedPower.not_separable

/-- A finite list of indices and values determines each point. -/
theorem card [Infinite ι] : #(FiniteBernsteinPower ι) = max #ι continuum :=
  (FinitePointedPower.card («B» := B) (ι := ι)).trans (by rw [BernsteinPlane.cardinal_carrier])

/-- Splitting off a coordinate gives a Bernstein factor and a non-perfectly normal factor. -/
theorem not_completelyNormalSpace [Uncountable ι] :
    ¬CompletelyNormalSpace (FiniteBernsteinPower ι) :=
  FinitePointedPower.not_completelyNormalSpace

/-- The countable chain condition follows from the compact metrizable envelope. -/
theorem ccc : ∀ S : Set (Set (FiniteBernsteinPower ι)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable :=
  FinitePointedPower.ccc

/-- A coordinate projection pulls the meagreness of the Bernstein set back to the power. -/
theorem meagre [Nonempty ι] : IsMeagre (univ : Set (FiniteBernsteinPower ι)) :=
  FinitePointedPower.meagre BernsteinPlane.isMeagre_univ

/-- Coordinate projections detect every nonconstant path. -/
theorem totallyPathDisconnected : TotallyPathDisconnectedSpace (FiniteBernsteinPower ι) := by
  have := BernsteinPlane.totally_path_disconnected
  exact FinitePointedPower.totallyPathDisconnected

/-- Every pair of points belongs to a connected finite subproduct. -/
theorem connected : PreconnectedSpace (FiniteBernsteinPower ι) :=
  FinitePointedPower.connected

/-- Connected cylinders form a neighbourhood base. -/
theorem locallyConnected : LocallyConnectedSpace (FiniteBernsteinPower ι) := by
  have := BernsteinPlane.locallyConnectedSpace
  exact FinitePointedPower.locallyConnected

/-- Countably many neighbourhoods of the origin contain a common nonzero spike. -/
theorem not_first [Uncountable ι] : ¬FirstCountableTopology (FiniteBernsteinPower ι) :=
  FinitePointedPower.not_first

/-- A coordinate projection precludes a countable cover by compact subsets. -/
theorem not_sigmaCompact [Nonempty ι] : ¬SigmaCompactSpace (FiniteBernsteinPower ι) := by
  classical
  intro h
  obtain ⟨i⟩ := ‹Nonempty ι›
  let f : FiniteBernsteinPower ι → B := fun x ↦ x.val i
  have hf : Continuous f := (continuous_apply i).comp continuous_subtypeVal
  have hs : Surjective f := by
    intro b
    let y : ι → B := fun j ↦ if j = i then b else 0
    have hy : (support y).Finite := (finite_singleton i).subset fun j hj ↦
      by_contra fun h ↦ hj (by simp [y, show j ≠ i from h])
    exact ⟨⟨y, hy⟩, by simp [f, y]⟩
  have hh := isSigmaCompact_univ.image hf
  rw [image_univ, hs.range_eq] at hh
  exact BernsteinPlane.not_sigmaCompactSpace ⟨hh⟩

end FiniteBernsteinPower

end TopologyByExample
