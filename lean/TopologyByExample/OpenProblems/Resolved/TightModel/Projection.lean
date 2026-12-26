/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ConeTrace

/-!
# Reflecting a stationary projection to a cone

If bad cones are dense, a countable level consists entirely of
bad nodes. Choose a submodel with height in the stationary projection.
Each node of the level is in the model, so its avoiding club can be
chosen there. This excludes the height at every label.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel

namespace TreeTrace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T R X b r s w i δ Ω : ZFSet.{u}}

open ENS PPointLimit PartitionTight

/-- No label for a member of C is compatible with r. -/
def Avoids (T R r C : ZFSet.{u}) : Prop :=
  ∀ i ∈ C, ∀ w ∈ T, (∀ x ∈ r, x ∈ w) → ∀ s ∈ T, (∀ x ∈ s, x ∈ w) → ZFSet.pair s i ∉ R

/-- A cone on which the projection misses a club. -/
def Bad (V : Set ZFSet.{u}) [TransitiveModel V] (T R r : ZFSet.{u}) :=
  ∃ C ∈ clubsIn V, Avoids T R r C

/-- Badness is a ground predicate. -/
theorem bad_def (ht : T ∈ V) (hr : R ∈ V) : Definable1 V (Bad V T R) := by
  have hc : clubsIn V ∈ V := clubsIn_mem
  unfold Bad Avoids
  zfdef

/-- A cone is bad just when its projection is nonstationary. -/
theorem not_bad : ¬ Bad V T R r ↔ IsStationaryIn V (possible (aleph1In V) T R r) := by
  constructor
  · intro h
    refine ⟨ZFSet.sep_subset, fun C hc hcl ↦ ?_⟩
    by_contra hn
    apply h
    refine ⟨C, mem_clubsIn.mpr ⟨hc, hcl⟩, ?_⟩
    intro i hi w hw hr s hs hs' hsi
    exact hn ⟨i, ZFSet.mem_sep.mpr ⟨hcl.1 hi, w, hw, fun _ h ↦ hr _ h, s, hs,
      fun _ h ↦ hs' _ h, hsi⟩, hi⟩
  rintro h ⟨C, hc, ha⟩
  obtain ⟨i, hi, hi'⟩ := h.2 C (mem_clubsIn.mp hc).1 (mem_clubsIn.mp hc).2
  obtain ⟨-, w, hw, hr, s, hs, hs', hsi⟩ := ZFSet.mem_sep.mp hi
  exact ha _ hi' _ hw (fun _ h ↦ hr h) _ hs (fun _ h ↦ hs' h) hsi

/-- A stationary projection admits a cone forcing stationarity of the trace. -/
theorem cone (ht : T ∈ V) (hT : IsBinarySouslinTreeIn V T)
    (hr : R ∈ V) (hsub : R ⊆ ZFSet.prod T (aleph1In V)) (h : IsStationaryIn V (ran R)) :
    ∃ b ∈ T, Frequent V T R b := by
  by_contra hn
  have hd (b) (hb : b ∈ T) : ∃ r ∈ T, b ⊆ r ∧ Bad V T R r := by
    by_contra h'
    exact hn ⟨_, hb, fun r hr hs ↦ not_bad.mp fun hx ↦ h' ⟨_, hr, hs, hx⟩⟩
  have hm (y) (_ : y ∈ T) (z) (_ : z ∈ T) (h : y ⊆ z) : Bad V T R y → Bad V T R z := by
    rintro ⟨C, hc, ha⟩
    exact ⟨C, hc, fun i hi w hw hzw ↦ ha i hi w hw (fun _ hx ↦ hzw _ (h hx))⟩
  obtain ⟨α, hα, ha⟩ := hT.exists_level ht (bad_def ht hr) hm hd
  obtain ⟨θ, K, H, hδ, hk⟩ := stationary_model h [T, R, α, clubsIn V]
    (by simp [ht, hr, trans aleph1In_mem hα, clubsIn_mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨htk, hrk, hak, hck⟩ := hk
  obtain ⟨s, hs⟩ := mem_ran.mp hδ
  have hst := (ZFSet.pair_mem_prod.mp (hsub hs)).1
  obtain ⟨w, hw, he, hsw⟩ := hT.2.2.2.2.1 s hst _
    (union_mem_of_isOrdinal isOrdinal_aleph1In (hT.isOrdinal_dom hst) hα)
    (fun _ hi ↦ ZFSet.mem_union.mpr (.inl hi))
  obtain ⟨r, hr', he', hrw⟩ := TreePoset.exists_restrict hT hw hα (by
    rw [he]
    exact fun _ hi ↦ ZFSet.mem_union.mpr (.inr hi))
  have hrk' := TreePoset.level_subset H (TreePoset.mem_trees.mpr ⟨ht, hT⟩)
    htk hr' (he'.symm ▸ hak)
  have hn' : ∃ x, x ∈ K := ⟨_, htk⟩
  obtain ⟨C, hC, hc, hy⟩ := pick_bounded H hck (R := Avoids T R r)
    (by unfold Avoids; bdef hn') (ha r hr' (by rw [he']))
  exact hy _ (BranchLadder.height_in_club H hC (mem_clubsIn.mp hc).2)
    w hw (fun _ h ↦ hrw h) s hst (fun _ h ↦ hsw h) hs

/-- Some generic branch reads a stationary trace. -/
theorem some_stationary {M : CTM.{u}} (ht : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    (hr : R ∈ M.carrier) (hsub : R ⊆ ZFSet.prod T (aleph1In M.carrier))
    (h : IsStationaryIn M.carrier (ran R)) :
    ∃ G, ∃ hg : IsGeneric (b3SouslinTreePoset T ht hT) G,
      IsStationaryIn (M.extend _ hg).carrier (traceOf (aleph1In M.carrier) R G) := by
  obtain ⟨b, hb, h⟩ := cone ht hT hr hsub h
  obtain ⟨G, hg, hbg⟩ := exists_generic M (b3SouslinTreePoset T ht hT) hb
  exact ⟨G, hg, stationary ht hT hg hr hbg h⟩

end TreeTrace

end TopologyByExample.Forcing.TreePromises
