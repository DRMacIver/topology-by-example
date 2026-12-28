/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Data.Set.Card
import Mathlib.Topology.Separation.Hausdorff

/-!
# Connected families of finite subsets of a totally path disconnected space

A family of uniformly bounded finite subsets is constant if it is
parametrised by a connected locally path connected space, membership
of each point is closed and meeting each open set is open. No hypothesis
about meeting arbitrary closed sets is required. In particular these
conditions persist on intersecting all the sets with a fixed open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.TotallyPathDisconnectedSpace

variable {X T : Type*} [TopologicalSpace X] [T2Space X] [TotallyPathDisconnectedSpace X]
  [TopologicalSpace T] [LocallyPathConnectedSpace T] {F : T → Set X}

/-- A finite value of maximum size persists on a neighbourhood of the parameter. -/
theorem locally_constant_at_maximum (hf : ∀ t, (F t).Finite)
    (ho : ∀ U : Set X, IsOpen U → IsOpen {t | (F t ∩ U).Nonempty})
    (a : T) (ha : ∀ t, (F t).ncard ≤ (F a).ncard) :
    {t | F t = F a} ∈ 𝓝 a := by
  have : Finite (F a) := (hf a).to_subtype
  obtain ⟨U, hu, hd⟩ := (hf a).t2_separation
  let W := ⋂ x : F a, {t | (F t ∩ U x.val).Nonempty}
  have hw : IsOpen W := isOpen_iInter_of_finite fun x ↦ ho _ (hu x.val).2
  have haw : a ∈ W := mem_iInter.mpr fun x ↦ ⟨x.val, x.property, (hu x.val).1⟩
  choose g hg using fun (w : W) (x : F a) ↦ mem_iInter.mp w.property x
  have sep {w : W} {x y : F a} (h : g w x ∈ U y.val) : x = y := by
    refine Subtype.ext (by_contra fun hn ↦ ?_)
    exact disjoint_left.mp (hd x.property y.property hn) (hg w x).2 h
  have hr (w : W) : range (g w) = F w.val := by
    have hi : Injective (g w) := fun x y h ↦ sep (y := y) (h.symm ▸ (hg w y).2)
    refine eq_of_subset_of_ncard_le (range_subset_iff.mpr fun x ↦ (hg w x).1) ?_ (hf _)
    rw [ncard_range_of_injective hi, Nat.card_coe_set_eq]
    exact ha _
  have hc (x : F a) : Continuous (fun w : W ↦ g w x) := by
    rw [continuous_def]
    intro V hv
    have he : (fun w : W ↦ g w x) ⁻¹' V =
        Subtype.val ⁻¹' {t | (F t ∩ (U x.val ∩ V)).Nonempty} := by
      ext w
      refine ⟨fun h ↦ ⟨g w x, (hg w x).1, (hg w x).2, h⟩, ?_⟩
      rintro ⟨z, hz, hx, hv⟩
      obtain ⟨y, rfl⟩ := (hr w).symm.subset hz
      rwa [← sep hx]
    rw [he]
    exact (ho _ ((hu x.val).2.inter hv)).preimage continuous_subtypeVal
  filter_upwards [pathComponentIn_mem_nhds (hw.mem_nhds haw)] with t ht
  have hj : JoinedIn W a t := ht
  have he : g ⟨a, hj.source_mem⟩ = g ⟨t, hj.target_mem⟩ :=
    funext fun x ↦ eq_of_joined _ _ (hj.joined_subtype.map (hc x))
  exact ((hr ⟨t, hj.target_mem⟩).symm.trans (congrArg range he.symm)).trans
    (hr ⟨a, hj.source_mem⟩)

/-- A bounded finite family with open hit sets and closed point membership
is constant on a connected locally path connected parameter space. -/
theorem finite_family_constant [PreconnectedSpace T] (hf : ∀ t, (F t).Finite)
    (hb : BddAbove (range fun t ↦ (F t).ncard))
    (ho : ∀ U : Set X, IsOpen U → IsOpen {t | (F t ∩ U).Nonempty})
    (hc : ∀ x, IsClosed {t | x ∈ F t}) (a b : T) : F a = F b := by
  obtain ⟨t, ht⟩ := Nat.sSup_mem ⟨_, mem_range_self a⟩ hb
  have hmax (s) : (F s).ncard ≤ (F t).ncard :=
    (le_csSup hb (mem_range_self s)).trans_eq ht.symm
  have hcl : IsClopen {s | F s = F t} := by
    constructor
    · have he : {s | F s = F t} = ⋂ x : F t, {s | x.val ∈ F s} := by
        ext s
        exact ⟨fun h ↦ mem_iInter.mpr fun x ↦ (show F s = F t from h).symm.subset x.property,
          fun h ↦ (eq_of_subset_of_ncard_le
            (fun x hx ↦ mem_iInter.mp h (⟨x, hx⟩ : F t)) (hmax s) (hf s)).symm⟩
      rw [he]
      exact isClosed_iInter fun x ↦ hc x.val
    · refine isOpen_iff_mem_nhds.mpr fun s (hs : F s = F t) ↦ ?_
      rw [← hs]
      exact locally_constant_at_maximum hf ho s fun r ↦ hs.symm ▸ hmax r
  have h (s : T) : F s = F t := (hcl.eq_univ ⟨t, rfl⟩).symm.subset (mem_univ s)
  exact (h a).trans (h b).symm

end TopologyByExample.TotallyPathDisconnectedSpace
