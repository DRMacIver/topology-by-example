/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileWeakFamilies
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# σ-locally countable weak bases in k-spaces without a closed sequential fan

Take closures of the network members and pass to increasing layers. The
absence of a closed sequential fan supplies sequential neighborhoods that
are finite unions through the point. Local countability provides the
witnesses controlling the finite unions in the weak base construction.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.OpenProblems.Resolved.FanK

open Opit2Ch01To17

variable {X : Type} [TopologicalSpace X]

private def LC (P : Set (Set X)) : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (touch P U).Countable

private theorem closed_lc {ι : Type} {F : ι → Set X} (h : IsLocallyCountable F) :
    LC (range fun i ↦ closure (F i)) := by
  intro x
  obtain ⟨U, hu, hx, hc⟩ := h x
  refine ⟨U, hu, hx, (hc.image fun i ↦ closure (F i)).mono ?_⟩
  rintro A ⟨⟨i, rfl⟩, y, hy, hyU⟩
  exact ⟨i, mem_closure_iff.mp hy U hu hyU, rfl⟩

private theorem upto_lc {P : ℕ → Set (Set X)} (hp : ∀ n, LC (P n)) (n : ℕ) :
    LC (upto P n) := by
  intro x
  choose U hu hx hc using fun k ↦ hp k x
  have hf := finite_Iic n
  refine ⟨⋂ k ∈ Iic n, U k, hf.isOpen_biInter fun k _ ↦ hu k, mem_iInter₂.mpr
    (fun k _ ↦ hx k), ?_⟩
  rw [touch_upto]
  apply hf.countable.biUnion
  intro k hk
  refine (hc k).mono ?_
  rintro A ⟨ha, y, hy, h⟩
  exact ⟨ha, y, hy, mem_iInter₂.mp h k hk⟩

private theorem compact_lc {P : Set (Set X)} (hp : LC P) {K : Set X} (hk : IsCompact K) :
    (touch P K).Countable := by
  choose U hu hx hc using hp
  obtain ⟨I, hi⟩ := hk.elim_finite_subcover U hu (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  refine (I.countable_toSet.biUnion fun i _ ↦ hc i).mono ?_
  rintro A ⟨ha, y, hy, hyK⟩
  obtain ⟨i, hi, hyU⟩ := mem_iUnion₂.mp (hi hyK)
  exact mem_iUnion₂.mpr ⟨i, hi, ha, y, hy, hyU⟩

private theorem closed_network [RegularSpace X] {ι : ℕ → Type} {F : ∀ n, ι n → Set X}
    (hp : IsKNetworkFamily (⋃ n, range (F n))) :
    IsKNetworkFamily (⋃ n, range fun i ↦ closure (F n i)) := by
  classical
  intro K U hk hu hs
  obtain ⟨V, hv, hkv, hsub⟩ := hk.exists_isOpen_closure_subset (hu.mem_nhdsSet.mpr hs)
  obtain ⟨G, hg, hcov, hG⟩ := hp K V hk hv hkv
  refine ⟨G.image closure, ?_, ?_, ?_⟩
  · intro A ha
    obtain ⟨B, hb, rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨n, i, rfl⟩ := mem_iUnion.mp (hg B hb)
    exact mem_iUnion.mpr ⟨n, mem_range_self i⟩
  · intro x hx
    obtain ⟨A, ha, hx⟩ := mem_iUnion₂.mp (hcov hx)
    exact mem_iUnion₂.mpr ⟨closure A, Finset.mem_image_of_mem _ ha, subset_closure hx⟩
  · intro x hx
    obtain ⟨B, hb, hx⟩ := mem_iUnion₂.mp hx
    obtain ⟨A, ha, rfl⟩ := Finset.mem_image.mp hb
    exact hsub (closure_mono (show A ⊆ V from fun _ h ↦ hG (mem_iUnion₂.mpr ⟨A, ha, h⟩)) hx)

omit [TopologicalSpace X] in
private theorem bound_level {P : ℕ → Set (Set X)} (hp : Monotone P) {F : Set (Set X)}
    (hf : F.Finite) (h : F ⊆ ⋃ n, P n) : ∃ n, F ⊆ P n := by
  have he : ∀ᶠ n in atTop, ∀ A ∈ F, A ∈ P n := by
    refine hf.eventually_all.mpr ?_
    intro A ha
    obtain ⟨i, hi⟩ := mem_iUnion.mp (h ha)
    exact (eventually_ge_atTop i).mono fun _ h ↦ hp h hi
  obtain ⟨n, hn⟩ := he.exists
  exact ⟨n, fun _ ha ↦ hn _ ha⟩

private def good (P : ℕ → Set (Set X)) (n : ℕ) (V : Set X) :=
  (touch (P n) V).Countable

private theorem supply_lc {P : ℕ → Set (Set X)} (hp : ∀ n, LC (P n)) :
    Supply P (good P) := by
  intro n x
  obtain ⟨V, hv, hx, hc⟩ := hp n x
  refine ⟨V, hv, hx, fun _ B _ _ hs ↦ hc.mono ?_⟩
  rintro A ⟨ha, y, hy, h⟩
  exact ⟨ha, y, hy, hs h⟩


private theorem pieces_lc {P : ℕ → Set (Set X)} (hp : ∀ n, LC (P n)) (n : ℕ) :
    LC (pieces P (good P) n) := by
  intro x
  obtain ⟨V, hv, hx, hc⟩ := hp n.unpair.2 x
  refine ⟨V, hv, hx, Countable.mono (touch_pieces P (good P) n V) ?_⟩
  refine (hc.mono (sep_subset _ _)).biUnion ?_
  intro B hb
  exact (countable_ofPred_finite_subset hb.2).image _

private theorem meets_lc {P : ℕ → Set (Set X)} (hp : ∀ n, LC (P n)) (n : ℕ) :
    LC (meets P n) := by
  intro x
  obtain ⟨V, hv, hx, hc⟩ := upto_lc hp n x
  exact ⟨V, hv, hx, ((countable_ofPred_finite_subset hc).image sInter).mono (touch_meets P n V)⟩

private theorem restrict_lc {P : Set (Set X)} (hp : LC P) (B : Set (Set X)) :
    IsLocallyCountable (fun A : ↥(P ∩ B) ↦ A.val) := by
  intro x
  obtain ⟨V, hv, hx, hc⟩ := hp x
  refine ⟨V, hv, hx, (hc.preimage Subtype.val_injective).mono ?_⟩
  rintro A ⟨y, hy, ha⟩
  exact ⟨A.property.1, y, ha, hy⟩

/-- TBE-OP-3824. A k-space with a σ-locally countable k-network and no
closed copy of the countable sequential fan has a σ-locally countable weak base. -/
public theorem op3824 : LiuTanakaKSpaceSigmaLocallyCountableKNetworkNoSOmega := by
  rintro X _ hr ht hk ⟨ι, F, hF, hg⟩ hnf
  let D := fun n ↦ range fun i ↦ closure (F n i)
  let P := upto D
  have hp : IsKNetworkFamily (⋃ n, P n) := by
    rw [iUnion_upto]
    exact closed_network hg
  have hclosed : ∀ A ∈ ⋃ n, P n, IsClosed A := by
    rw [iUnion_upto]
    intro A ha
    obtain ⟨n, i, rfl⟩ := mem_iUnion.mp ha
    exact isClosed_closure
  have hl : ∀ n, LC (P n) := upto_lc (fun n ↦ closed_lc (hF n))
  have hct (K : Set X) (hK : IsCompact K) : (touch (⋃ n, P n) K).Countable := by
    refine (countable_iUnion fun n ↦ compact_lc (hl n) hK).mono ?_
    rintro A ⟨ha, h⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    exact mem_iUnion.mpr ⟨n, hn, h⟩
  have hc (x : X) : {A ∈ ⋃ n, P n | x ∈ A}.Countable := by
    apply (hct {x} isCompact_singleton).mono
    exact fun A h ↦ ⟨h.1, x, h.2, rfl⟩
  have he : Enough (fun x s ↦ Tendsto s atTop (𝓝 x)) P := by
    intro x U hu hx
    obtain ⟨G, hf, hs, hn⟩ := finite_near hk hnf hp hclosed hc hu hx
    obtain ⟨n, hG⟩ := bound_level (upto_mono D) hf (fun _ ha ↦ (hs ha).1)
    exact ⟨n, G, hf, fun _ ha ↦ ⟨hG ha, (hs ha).2⟩, hn⟩
  obtain ⟨B, hb, hsub⟩ := build he (supply_lc hl) (fun _ ↦ tendsto_const_nhds)
    (fun _ ↦ open_of_near hk hp hclosed hct)
  let Q := meets (pieces P (good P))
  refine ⟨B, (fun n ↦ ↥(Q n ∩ ⋃ x, B x)), fun _ A ↦ A.val, hb, ?_,
    fun n ↦ restrict_lc (meets_lc (pieces_lc hl) n) _⟩
  ext A
  constructor
  · intro ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hsub ha)
    exact mem_iUnion.mpr ⟨n, ⟨A, hn, ha⟩, rfl⟩
  · intro ha
    obtain ⟨n, U, rfl⟩ := mem_iUnion.mp ha
    exact U.property.2

assert_standard_axioms op3824

end TopologyByExample.OpenProblems.Resolved.FanK
