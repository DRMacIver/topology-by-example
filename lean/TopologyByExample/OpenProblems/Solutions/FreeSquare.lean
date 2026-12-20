/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
import TopologyByExample.Theorems.HewittBaseCondensation
import TopologyByExample.Theorems.StronglyConnectedPower
import TopologyByExample.Theorems.LocalOrderHomology
import TopologyByExample.Theorems.LeafBundle015
import TopologyByExample.Theorems.HalfLineCharts
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.Product
import Mathlib.Topology.Homotopy.Lifting

/-!
# A strongly connected space with a nontrivial double cover

Take two ordered pairs of points from a strongly connected Hausdorff space,
with at least one pair off the diagonal. Simultaneously swapping each pair
acts freely. The slices with one unequal pair held fixed are strongly
connected and link any two points through intersecting slices.

The action and quotient arguments adapt AntipodalSequences, written under the
direction of David R. MacIver. This file was written by Codex (OpenAI's AI model)
working under the direction of Deklan Webster.
-/

noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.FreeSquare

private abbrev X := HewittBaseCondensation Unit
local instance : T2Space X := HewittBaseCondensation.t2Space
local instance : LocallyPathConnectedSpace X := HewittBaseCondensation.locallyPathConnectedSpace
private abbrev B := X × X
private abbrev E := {p : B × B // p.1.1 ≠ p.1.2 ∨ p.2.1 ≠ p.2.2}

private theorem pair : ∃ a : B, a.1 ≠ a.2 := by
  obtain ⟨x, y, h⟩ := exists_pair_ne X
  exact ⟨(x, y), h⟩

private theorem strong : StronglyConnectedSpace E := by
  obtain ⟨a, ha⟩ := pair
  refine ⟨fun f x y ↦ ?_⟩
  have row (u : B) (hu : u.1 ≠ u.2) (v w : B) :
      f ⟨(u, v), Or.inl hu⟩ = f ⟨(u, w), Or.inl hu⟩ :=
    StronglyConnectedSpace.apply_eq_apply
      ⟨fun z ↦ f ⟨(u, z), Or.inl hu⟩,
        f.continuous.comp ((continuous_const.prodMk continuous_id).subtype_mk _)⟩ v w
  have col (v : B) (hv : v.1 ≠ v.2) (u w : B) :
      f ⟨(u, v), Or.inr hv⟩ = f ⟨(w, v), Or.inr hv⟩ :=
    StronglyConnectedSpace.apply_eq_apply
      ⟨fun z ↦ f ⟨(z, v), Or.inr hv⟩,
        f.continuous.comp ((continuous_id.prodMk continuous_const).subtype_mk _)⟩ u w
  have same (z : E) : f z = f ⟨(a, a), Or.inl ha⟩ := by
    rcases z with ⟨⟨u, v⟩, h | h⟩
    · exact (row u h v a).trans (col a ha u a)
    · exact (col v h u a).trans (row a ha v a)
  exact (same x).trans (same y).symm

private def flip (x : E) : E := ⟨(x.val.1.swap, x.val.2.swap), x.property.imp Ne.symm Ne.symm⟩

private theorem cont : Continuous flip :=
  ((continuous_swap.comp continuous_subtypeVal.fst).prodMk
    (continuous_swap.comp continuous_subtypeVal.snd)).subtype_mk _

private theorem free (x : E) : flip x ≠ x := by
  intro h
  exact x.property.elim (fun hn ↦ hn (congrArg (fun z : E ↦ z.val.1.2) h))
    (fun hn ↦ hn (congrArg (fun z : E ↦ z.val.2.2) h))

private abbrev G := Multiplicative (ZMod 2)
private theorem casesG (g : G) : g = 1 ∨ g = Multiplicative.ofAdd 1 :=
  ((show ∀ t : ZMod 2, t = 0 ∨ t = 1 by decide) g.toAdd).imp
    (fun h ↦ Multiplicative.toAdd.injective h)
    (fun h ↦ Multiplicative.toAdd.injective h)

local instance : MulAction G E where
  smul g x := if g.toAdd = 0 then x else flip x
  one_smul x := ite_eq_left rfl
  mul_smul g h x := by
    change (if (g * h).toAdd = 0 then x else flip x) =
      (if g.toAdd = 0 then (if h.toAdd = 0 then x else flip x)
        else flip (if h.toAdd = 0 then x else flip x))
    rcases casesG g with rfl | rfl <;> rcases casesG h with rfl | rfl <;>
      simp [show flip (flip x) = x from rfl, show (1 : ZMod 2) + 1 = 0 by decide]

private abbrev Y := Quotient (MulAction.orbitRel G E)
private def p : E → Y := Quotient.mk _

private theorem cover : IsQuotientCoveringMap p G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    rcases casesG g with rfl | rfl
    · simp only [one_smul]
      exact continuous_id
    change Continuous (fun x ↦ if (1 : ZMod 2) = 0 then x else flip x)
    simpa using cont
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    obtain ⟨U, V, hu, hv, hux, hvx, hd⟩ := t2_separation (free x)
    refine ⟨V ∩ flip ⁻¹' U, (hv.inter (hu.preimage cont)).mem_nhds ⟨hvx, hux⟩, fun g hg ↦ ?_⟩
    rcases casesG g with rfl | rfl
    · rfl
    obtain ⟨_, ⟨z, hz, rfl⟩, hw⟩ := hg
    have he : Multiplicative.ofAdd (1 : ZMod 2) • z = flip z := ite_eq_right one_ne_zero
    exact (disjoint_left.mp hd hz.2 (he ▸ hw.1)).elim

private theorem rel (u v : E) : p u = p v ↔ u = v ∨ u = flip v := by
  rw [cover.apply_eq_iff_mem_orbit]
  constructor
  · rintro ⟨g, h⟩
    rcases casesG g with rfl | rfl
    · exact Or.inl (h.symm.trans (one_smul _ _))
    · exact Or.inr (h.symm.trans (ite_eq_right one_ne_zero))
  · rintro (rfl | rfl)
    · exact ⟨1, one_smul _ _⟩
    · exact ⟨Multiplicative.ofAdd (1 : ZMod 2), ite_eq_right one_ne_zero⟩

/-- TBE-OP-11494. Unrestricted coordinates in a countable power obstruct local contractions. -/
public theorem op11494 : FrontierMined.RankedTriple0974 := by
  have he : LocallyPathConnectedSpace E := IsOpen.locallyPathConnectedSpace
    ((isOpen_ne_fun continuous_fst.fst continuous_fst.snd).union
      (isOpen_ne_fun continuous_snd.fst continuous_snd.snd))
  have hy : LocallyPathConnectedSpace Y := cover.toIsQuotientMap.locallyPathConnectedSpace
  have : T2Space Y := by
    apply (t2Space_iff_of_isOpenQuotientMap cover.isOpenQuotientMap).mpr
    simp only [rel]
    exact (isClosed_eq continuous_fst continuous_snd).union
      (isClosed_eq continuous_fst (cont.comp continuous_snd))
  obtain ⟨a, ha⟩ := pair
  let e : E := ⟨(a, a), Or.inl ha⟩
  have : Nonempty Y := ⟨p e⟩
  have := strong
  have : StronglyConnectedSpace Y := stronglyConnectedSpace_of_surjective cover.surjective
    cover.continuous
  have : ConnectedSpace Y := ⟨inferInstance⟩
  have hpc : PathConnectedSpace Y := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  have : LocallyPathConnectedSpace (ℕ → Y) :=
    locallyPathConnectedSpace_pi_nat_iff.mpr ⟨hy, ⟨hpc.joined⟩⟩
  have : LocallyHausdorffSpace (ℕ → Y) := ⟨fun _ ↦ ⟨univ, Filter.univ_mem, inferInstance⟩⟩
  have : StronglyConnectedSpace (ℕ → Y) := StronglyConnectedPower.stronglyConnectedSpace_pi
  have : BasicallyDisconnectedSpace (ℕ → Y) := stronglyConnected_basicallyDisconnected
  refine ⟨ℕ → Y, inferInstance, EmbeddedArcs.of_local_hausdorff_path, ?_,
    stronglyZeroDimensional_of_basicallyDisconnected⟩
  intro h
  have : ContractibleSpace Y := LocalHomotopy.semiContractible_power.mp h
  have hc := IsQuotientCoveringMap.isCoveringMap p G cover
  obtain ⟨g, ⟨hg, heq⟩, -⟩ := hc.existsUnique_continuousMap_lifts (.id Y) (p e) e rfl
  have hh : g ∘ p = id := hc.eq_of_comp_eq (g.continuous.comp cover.continuous) continuous_id
    (congrArg (fun t ↦ t ∘ p) heq) e hg
  exact free e (Function.LeftInverse.injective (show Function.LeftInverse g p from congrFun hh)
    ((rel _ _).mpr (Or.inr rfl)))

end TopologyByExample.OpenProblems.FreeSquare
