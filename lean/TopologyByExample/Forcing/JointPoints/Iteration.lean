/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Maps

/-!
# Closing a small open set under one auxiliary function

Iterate the function at a fixed support, starting at a given open set in the
ideal. The successive values form a countable directed family. Its union is
again in the ideal. We can choose a function performing this enlargement
uniformly in the elementary submodel.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K θ F G v f g C U W x : ZFSet.{u}} {a b c d : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- A countable directed collection, starting with `F`, closed under applying
the given function, with union `G`. Countability is imposed separately. -/
def Orbit (V : Set ZFSet.{u}) [TransitiveModel V] (I f v F G C : ZFSet.{u}) :=
  F ∈ C ∧ (∀ U ∈ C, OpenAt V I v U ∧ ∃ W ∈ C, ZFSet.pair (ZFSet.pair v U) W ∈ f) ∧
    (∀ U ∈ C, ∀ W ∈ C, ∃ T ∈ C, U ⊆ T ∧ W ⊆ T) ∧ G = ZFSet.sUnion C

theorem Context.b_orbit (M : Context V I J θ K) (hf : f ∈ K) (ha : BTerm K a)
    (hb : BTerm K b) (hc : BTerm K c) (hd : BTerm K d) :
    BDef K fun ρ ↦ Orbit V I f (a ρ) (b ρ) (c ρ) (d ρ) := by
  have hne := M.nonempty
  refine .and (.mem hb hd) (.and (.ball hd (.and
    (M.b_openAt ha.shift (.var hne 0)) (.bex hd.shift
      (b_triple ha.shift.shift (.var hne 1) (.var hne 0) (.const hf))))) (.and ?_ ?_))
  · simp only [ZFSet.subset_def]
    bdef hne [hd, hd.shift, hd.shift.shift]
  · simp only [eq_sUnion_iff, ZFSet.subset_def]
    bdef hne [hc, hd, hc.shift.shift, hd.shift]

/-- Each value at the given support is enlarged by the second function. -/
def Dominates (V : Set ZFSet.{u}) [TransitiveModel V] (I J g f : ZFSet.{u}) :=
  ∀ v ∈ finSubsetsIn V I, ∀ F ∈ J, F ∈ opens V I v → value f v F ⊆ value g v F

theorem Dominates.refl : Dominates V I J f f := fun _ _ _ _ _ _ h ↦ h

theorem Dominates.trans {d : ZFSet.{u}} (h : Dominates V I J d g) (h' : Dominates V I J g f) :
    Dominates V I J d f := fun v hv F hf ho _ h₀ ↦ h v hv F hf ho (h' v hv F hf ho h₀)

namespace Ideal

variable (H : Ideal V I J)
include H

theorem orbit (hf : Enlarges V I J f) (hv : v ∈ finSubsetsIn V I) (hj : F ∈ J)
    (ho : F ∈ opens V I v) :
    ∃ G ∈ J, G ∈ opens V I v ∧ F ⊆ G ∧ ∃ C ∈ ctbl V J, Orbit V I f v F G C := by
  have hvV := mem_of_mem_finSubsetsIn H.mem hv
  have hfV := trans (maps_mem H.mem H.memJ) hf.mem
  have hX := inter_mem H.memJ (opens_mem H.mem hvV)
  have hi := ZFSet.mem_inter.mpr ⟨hj, ho⟩
  obtain ⟨r, hr, h0, he⟩ := exists_omega_chain_of_step hX hi
    (Step := fun _ U W ↦ W = apply f (ZFSet.pair v U))
    (by zfdef) fun _ _ U hU ↦ by
      obtain ⟨hj, ho⟩ := ZFSet.mem_inter.mp hU
      exact ⟨_, ZFSet.mem_inter.mpr ⟨hf.small H.mem H.memJ hv hj, (hf.grows hv hj ho).1⟩, rfl⟩
  obtain ⟨hr, hrf⟩ := (mem_funsIn omega_mem hX).mp hr
  have hrc := isCountableIn_ran_of_isFunc_omega hr hrf
  have hsmall : ran r ⊆ J := fun _ h ↦ (ZFSet.mem_inter.mp (ran_subset_of_isFunc hrf h)).1
  have hopen : ran r ⊆ opens V I v := fun _ h ↦
    (ZFSet.mem_inter.mp (ran_subset_of_isFunc hrf h)).2
  have hc := (mem_ctbl H.memJ).mpr ⟨ran_mem hr, hsmall, hrc⟩
  have hm (n : ℕ) : apply r (zfNat n) ∈ ran r :=
    (in_range hrf).mpr ⟨_, zfNat_mem_omega n, rfl⟩
  have hmem {U} (h : U ∈ ran r) : ∃ n : ℕ, U = apply r (zfNat n) := by
    obtain ⟨m, hm, rfl⟩ := (in_range hrf).mp h
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨n, rfl⟩
  have hle {n m : ℕ} (h : n ≤ m) : apply r (zfNat n) ⊆ apply r (zfNat m) := by
    induction m, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ m _ ih =>
      rw [he m]
      exact fun _ h ↦ (hf.grows hv (hsmall (hm m)) (hopen (hm m))).2 (ih h)
  have hF : F ∈ ran r := h0 ▸ hm 0
  refine ⟨_, H.sUnion hv hc hopen, opens_sUnion H.mem (ran_mem hr) hopen,
    fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨_, hF, h⟩, ran r, hc, hF, fun U hu ↦ ?_,
    fun U hu W hw ↦ ?_, rfl⟩
  · obtain ⟨n, rfl⟩ := hmem hu
    refine ⟨(openAt_iff H.mem hv).mpr (hopen hu), _, hm (n + 1), ?_⟩
    rw [he n]
    exact hf.entry H.mem H.memJ hv (hsmall hu)
  · obtain ⟨n, rfl⟩ := hmem hu
    obtain ⟨m, rfl⟩ := hmem hw
    exact ⟨_, hm (max n m), hle (le_max_left _ _), hle (le_max_right _ _)⟩

end Ideal

namespace Context

variable (M : Context V I J θ K)
include M

theorem close_map (H : Ideal V I J) (hf : Enlarges V I J f) (hk : f ∈ K) :
    ∃ g ∈ K, Enlarges V I J g ∧ ∀ v ∈ finSubsetsIn V I, v ∈ K → ∀ F ∈ J,
      F ∈ opens V I v → F ∈ K → ∃ C ∈ K, C ∈ ctbl V J ∧ Orbit V I f v F (value g v F) C := by
  have hne := M.nonempty
  obtain ⟨g, hg, hg', h⟩ := M.choose_map H
    (R := fun v F G ↦ ∃ C ∈ ctbl V J, Orbit V I f v F G C)
    (.bex (.const M.parts) (M.b_orbit hk (.var hne 3) (.var hne 2) (.var hne 1) (.var hne 0)))
    (fun _ hv _ hj ho ↦ H.orbit hf hv hj ho)
  refine ⟨g, hg, hg', fun v hv hvk F hj ho hfk ↦ ?_⟩
  exact witness M.toModel M.parts (M.b_orbit hk (.const hvk) (.const hfk)
    (.const (hg'.at_model M hg hv hvk hj hfk)) (.var hne 0)) (h v hv F hj ho)

theorem upper_map (H : Ideal V I J) (hf : Enlarges V I J f) (hk : f ∈ K)
    (hg : Enlarges V I J g) (hgk : g ∈ K) :
    ∃ d ∈ K, Enlarges V I J d ∧ Dominates V I J d f ∧ Dominates V I J d g := by
  let R (v F G : ZFSet.{u}) := ∃ U ∈ J, ∃ W ∈ J, ZFSet.pair (ZFSet.pair v F) U ∈ f ∧
    ZFSet.pair (ZFSet.pair v F) W ∈ g ∧ (∀ x ∈ U, x ∈ G) ∧ ∀ x ∈ W, x ∈ G
  have hne := M.nonempty
  have hd : BDef K fun ρ ↦ R (ρ 2) (ρ 1) (ρ 0) := by
    refine .bex (.const M.ideal) (.bex (.const M.ideal) (.and
      (b_triple (.var hne 4) (.var hne 3) (.var hne 1) (.const hk)) (.and
        (b_triple (.var hne 4) (.var hne 3) (.var hne 0) (.const hgk)) ?_)))
    bdef hne
  obtain ⟨d, hdk, hdr, h⟩ := M.choose_map H hd fun v hv F hj ho ↦ by
    obtain ⟨hu, hs⟩ := hf.grows hv hj ho
    have hw := (hg.grows hv hj ho).1
    have huJ := hf.small H.mem H.memJ hv hj
    have hwJ := hg.small H.mem H.memJ hv hj
    exact ⟨_, H.union huJ hwJ, opens_union H.mem hu hw, fun _ h ↦ ZFSet.mem_union.mpr (.inl (hs h)),
      _, huJ, _, hwJ, hf.entry H.mem H.memJ hv hj, hg.entry H.mem H.memJ hv hj,
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  have hu (v) (hv : v ∈ finSubsetsIn V I) (F) (hj : F ∈ J) (ho : F ∈ opens V I v) :
      value f v F ⊆ value d v F ∧ value g v F ⊆ value d v F := by
    obtain ⟨U, -, W, -, hu, hw, hs, hs'⟩ := h v hv F hj ho
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc (hf.func H.mem H.memJ)) hu
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc (hg.func H.mem H.memJ)) hw
    exact ⟨fun _ h ↦ hs _ h, fun _ h ↦ hs' _ h⟩
  exact ⟨d, hdk, hdr, fun v hv F hj ho ↦ (hu v hv F hj ho).1, fun v hv F hj ho ↦
    (hu v hv F hj ho).2⟩

theorem add_map (H : Ideal V I J) (hw : W ∈ J) (hk : W ∈ K) :
    ∃ f ∈ K, Enlarges V I J f ∧ ∀ v ∈ finSubsetsIn V I, ∀ F ∈ J, F ∈ opens V I v →
      W ∈ opens V I v → W ⊆ value f v F := by
  have hne := M.nonempty
  obtain ⟨f, hf, he, h⟩ := M.choose_map H
    (R := fun v _ G ↦ OpenAt V I v W → ∀ x ∈ W, x ∈ G)
    (.imp (M.b_openAt (.var hne 2) (.const hk)) (by bdef hne)) fun v hv F hj ho ↦ by
      by_cases h : W ∈ opens V I v
      · exact ⟨_, H.union hj hw, opens_union H.mem ho h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
          fun _ _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
      · exact ⟨F, hj, ho, fun _ h ↦ h, fun h' ↦ (h ((openAt_iff H.mem hv).mp h')).elim⟩
  exact ⟨f, hf, he, fun v hv F hj ho hw _ hx ↦ h _ hv _ hj ho ((openAt_iff H.mem hv).mpr hw) _ hx⟩

end Context

end TopologyByExample.Forcing.CompactPoints.Joint
