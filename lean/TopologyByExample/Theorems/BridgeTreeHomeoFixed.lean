/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BiconnectedBridgeTree
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles

/-!
# Fixed points of homeomorphisms of bridge trees

The complement of an ultrafilter-large set of apexes is totally disconnected.
Pruning one prescribed point per root still leaves a nontrivial connected set over
any large set of roots. A colouring argument makes this applicable to the images
of the apexes under a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology
open TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.TreeFixedPoint

private def colour (r g : ℕ → ℕ) (n : ℕ) : Prop :=
  if _ : r (g n) < r n then ¬ colour r g (g n) else False
termination_by r n

private theorem colour_step (r g : ℕ → ℕ) (n : ℕ) (h : r (g n) < r n) :
    colour r g n ↔ ¬ colour r g (g n) := by
  rw [colour, dite_eq_left h]

/-- A map on the natural numbers has no nontrivial edges inside some large set. -/
private theorem sparse (g : ℕ → ℕ) :
    ∃ D ∈ freeU, ∀ n ∈ D, g n ∈ D → g n = n := by
  have split : ∃ P : ℕ → Prop, ∀ᶠ n in freeU, g n ≠ n → (P n ↔ ¬ P (g n)) := by
    rcases freeU.mem_or_compl_mem {n | g n < n} with hd | hu
    · refine ⟨colour id g, ?_⟩
      exact mem_of_superset hd fun n hn _ ↦ colour_step id g n hn
    · refine ⟨fun n ↦ ∀ᶠ k in freeU, colour (k - ·) g n, ?_⟩
      refine mem_of_superset hu fun n hn hne ↦ ?_
      have hlt := lt_of_le_of_ne (le_of_not_gt hn) (Ne.symm hne)
      rw [← Ultrafilter.eventually_not]
      apply eventually_congr
      have hk : ∀ᶠ k in freeU, n < k :=
        mem_freeU_of_cofinite ((finite_Iic n).subset fun _ h ↦ Nat.le_of_not_lt h)
      filter_upwards [hk] with k hk'
      exact colour_step (k - ·) g n (by omega)
  obtain ⟨P, hP⟩ := split
  rcases freeU.mem_or_compl_mem {n | P n} with hp | hp
  · refine ⟨_, freeU.inter_mem hp hP, fun n hn hg ↦ ?_⟩
    exact by_contra fun hne ↦ (hn.2 hne).mp hn.1 hg.1
  · refine ⟨_, freeU.inter_mem hp hP, fun n hn hg ↦ ?_⟩
    exact by_contra fun hne ↦ hn.1 ((hn.2 hne).mpr hg.1)

/-- A tree has the homeomorphism fixed-point property if deleting a large set of apexes
leaves a totally disconnected space, but one can retain a connected set over any large
set of roots while omitting one prescribed non-root point per root. -/
theorem of_pruning {X : Type*} [TopologicalSpace X] (a : ℕ → X) (root : X → ℕ)
    (ha : Function.Injective a)
    (hdel : ∀ D ∈ freeU, IsTotallyDisconnected (a '' D)ᶜ)
    (hprune : ∀ D ∈ freeU, ∀ u : ℕ → X, (∀ n, u n ≠ a n) →
      ∃ S : Set X, IsPreconnected S ∧ (∀ n ∈ D, a n ∈ S) ∧
        ∀ x ∈ S, root x ∈ D ∧ x ≠ u (root x)) : HomeomorphismFixedPointProperty X := by
  refine ⟨fun f ↦ ?_⟩
  by_contra! hfix
  obtain ⟨D, hD, hs⟩ := sparse (fun n ↦ root (f (a n)))
  obtain ⟨S, hc, hmem, hn⟩ := hprune D hD (fun n ↦ f (a n)) (fun n ↦ hfix (a n))
  have hsub : f.symm '' S ⊆ (a '' D)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨n, hnD, he⟩
    have he' : f (a n) = x := by rw [he, f.apply_symm_apply]
    subst x
    obtain ⟨hi, hne⟩ := hn _ hx
    exact hne (congrArg (fun j ↦ f (a j)) (hs n hnD hi).symm)
  have hsing := hdel D hD _ hsub (hc.image f.symm f.symm.continuous.continuousOn)
  obtain ⟨n, hnD⟩ := freeU.nonempty_of_mem hD
  obtain ⟨m, hmD, hmn⟩ := freeU.nonempty_of_mem
    (freeU.inter_mem hD (compl_singleton_mem_freeU n))
  exact hmn (ha (f.symm.injective (hsing (mem_image_of_mem _ (hmem m hmD))
    (mem_image_of_mem _ (hmem n hnD)))))

end TopologyByExample.TreeFixedPoint

open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type}

private def apexRoot : BiconnectedBridgeTree B → ℕ
  | .apex n => n
  | .base _ => 0
  | .child w _ => apexRoot w

private theorem thin_rows {D : Set ℕ} (hD : D ∈ freeU) (w x : BiconnectedBridgeTree B) :
    ∃ E ∈ freeU, E ⊆ D ∧ ∀ r : BiconnectedBridge.Ord, r.val ∈ keep E → child w r ≠ x := by
  by_cases h : ∃ r, child w r = x
  · obtain ⟨r, rfl⟩ := h
    obtain ⟨n, z, hz⟩ := (eq_neg_or_slice r.val).resolve_left r.property.1
    refine ⟨_, freeU.inter_mem hD (compl_singleton_mem_freeU n), inter_subset_left, ?_⟩
    rintro q hq he
    cases he
    rw [hz, slice_mem_keep] at hq
    exact hq.2 rfl
  · exact ⟨D, hD, Subset.rfl, fun r _ he ↦ h ⟨r, he⟩⟩

variable [TopologicalSpace B]

/-- Over a totally disconnected seed, every homeomorphism of the bridge tree
has a fixed point. -/
theorem homeomorphismFixedPointProperty [TotallyDisconnectedSpace B] :
    HomeomorphismFixedPointProperty (BiconnectedBridgeTree B) := by
  apply TreeFixedPoint.of_pruning apex apexRoot apex_injective
    (fun _ hD ↦ isTotallyDisconnected_compl_apex hD)
  intro D hD u hu
  let S := {w : BiconnectedBridgeTree B | apexRoot w ∈ D ∧ w ≠ u (apexRoot w)}
  have hmem (n : ℕ) (hn : n ∈ D) : apex n ∈ S := ⟨hn, (hu n).symm⟩
  refine ⟨S, isPreconnected_iff_preconnectedSpace.mpr ?_, hmem, fun _ h ↦ h⟩
  have visit {V : Set S} (hV : IsClopen V) (w : S) (hw : w ∈ V) :
      {n | ∃ hn : n ∈ D, (⟨apex n, hmem n hn⟩ : S) ∈ V} ∈ freeU := by
    obtain ⟨E, hE, hED, havoid⟩ := thin_rows hD w.val (u (apexRoot w.val))
    let φ (z : keep E) : S := ⟨copy w.val z.val, by
      rcases bridge_cases z.val with hz | ⟨n, hz⟩ | ⟨r, hz⟩
      · rw [hz, copy_neg]
        exact w.property
      · rw [hz, copy_topPt]
        exact hmem n (hED (show topPt n ∈ keep E by rw [← hz]; exact z.property))
      · rw [hz, copy_ord]
        exact ⟨w.property.1, havoid r (by rw [← hz]; exact z.property)⟩⟩
    have hφ : Continuous φ := ((continuous_copy w.val).comp continuous_subtypeVal).subtype_mk _
    have h0 : φ ⟨neg, neg_mem_keep E⟩ = w := Subtype.ext (copy_neg _)
    have h := mem_freeU_of_isClopen hE (hV.preimage hφ)
      (show φ ⟨neg, neg_mem_keep E⟩ ∈ V by rwa [h0])
    refine mem_of_superset h ?_
    rintro n ⟨hn, hv⟩
    have he : φ ⟨topPt n, hn⟩ = ⟨apex n, hmem n (hED hn)⟩ := Subtype.ext (copy_topPt _ _)
    exact ⟨hED hn, he ▸ hv⟩
  apply preconnectedSpace_iff_clopen.mpr
  intro V hV
  by_contra! hn
  obtain ⟨x, hx⟩ := hn.1
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hn.2
  obtain ⟨n, ⟨_, h⟩, ⟨_, h'⟩⟩ := freeU.nonempty_of_mem
    (freeU.inter_mem (visit hV x hx) (visit hV.compl y hy))
  exact h' h

end TopologyByExample.BiconnectedBridgeTree

namespace TopologyByExample.BridgeProfiles

attribute [local instance] TychonoffCorkscrew.scatteredSpace
  DeletedTychonoffCorkscrew.totallySeparatedSpace

/-- The bridge tree over the Tychonoff corkscrew has the homeomorphism fixed-point property. -/
theorem Corkscrew.homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty Corkscrew :=
  BiconnectedBridgeTree.homeomorphismFixedPointProperty

/-- The bridge tree over the Tychonoff corkscrew and Balogh's space has the homeomorphism
fixed-point property. -/
theorem CorkscrewBalogh.homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty CorkscrewBalogh :=
  BiconnectedBridgeTree.homeomorphismFixedPointProperty

/-- The bridge tree over the deleted corkscrew has the homeomorphism fixed-point property. -/
theorem DeletedCorkscrew.homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty DeletedCorkscrew :=
  BiconnectedBridgeTree.homeomorphismFixedPointProperty

/-- The bridge tree over the deleted corkscrew and Balogh's space has the homeomorphism
fixed-point property. -/
theorem DeletedCorkscrewBalogh.homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty DeletedCorkscrewBalogh :=
  BiconnectedBridgeTree.homeomorphismFixedPointProperty

end TopologyByExample.BridgeProfiles
