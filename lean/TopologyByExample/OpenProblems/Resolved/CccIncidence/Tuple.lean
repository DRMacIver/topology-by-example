/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.LimitsIn

/-!
# Adjoining a tuple at finitely many coordinates

For each condition in a safe family a single ordinal suffices to satisfy
all its promises. Adjoining finitely many points in distinct coordinates,
sufficiently far down the closed filters, is a strengthening. This is the
tuple density argument of *Gently killing S-spaces*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {Y E : ZFSet.{u}}

/-- Membership in the closed filter bases is decreasing in the index. -/
def Decreasing : Prop :=
  ∀ i ∈ T.I, ∀ γ ∈ aleph1In V, ∀ β ∈ aleph1In V, γ ∈ β →
    ∀ x ∈ aleph1In V, T.InCore i β x → T.InCore i γ x

/-- This property follows from the base conditions. -/
theorem decreasing (hb : ∀ i ∈ T.I, ∃ D, T.NeighbourhoodBase i D) : T.Decreasing := by
  intro i hi
  obtain ⟨D, hD⟩ := hb i hi
  exact hD.decreasing

/-- Fitting the filters at a late stage implies fitting them on any finite support
at an earlier stage. -/
theorem fits_earlier (hd : T.Decreasing) (hu : u ∈ T.supports)
    (ha : α ∈ aleph1In V) (hb : β ∈ aleph1In V) (hab : α ∈ β) (h : T.Fits T.I β Y) :
    T.Fits u α Y := by
  intro i hi x hx hxy
  have hi' := ((mem_finSubsetsIn_iff T.labels).mp hu).1 hi
  obtain ⟨hc, hs⟩ := h i hi' x hx hxy
  exact ⟨hd i hi' α ha β hb hab x hx hc, hs⟩

/-- All surviving lists in p permit every tuple fitting at some common stage. -/
theorem simultaneous (hs : T.Safe) (hd : T.Decreasing) (hp : p ∈ T.poset.P) :
    ∃ β ∈ aleph1In V, ∀ Y ∈ T.scheme.sets, T.Fits T.I β Y →
      ∀ u f a, T.scheme.promise u f a ∈ p → T.scheme.Live f a (p ∪ Y) := by
  let Q (t γ : ZFSet.{u}) := ∀ u ∈ T.supports, ∀ f ∈ T.scheme.lists, ∀ a ∈ T.scheme.sets,
    t = T.scheme.promise u f a → ∀ g ∈ T.scheme.lists,
      (∀ α ∈ aleph1In V, ∀ z ∈ T.scheme.sets,
        ZFSet.pair α z ∈ g ↔ ZFSet.pair α z ∈ f ∧ Avoid a p z) → T.SafeAt u g γ
  obtain ⟨hv, -, hc, ht⟩ := T.scheme.system.mem_conds.mp hp
  have hdef : Definable2 V Q := by
    have hu := T.supports_mem
    have hf := T.scheme.lists_mem
    have hz := T.scheme.sets_mem
    have ho : aleph1In V ∈ V := aleph1In_mem
    have hx := T.scheme.points
    have htag := T.scheme.data
    have hcore := T.core_mem
    unfold Q Scheme.promise Avoid SafeAt Fits InCore Permits
    zfdef
  obtain ⟨β, hb, hβ⟩ := exists_countable_bound hv hc hdef fun t htp ↦ by
    have h : T.scheme.Test t p := ht t htp
    rcases h with ⟨hx, -⟩ | ⟨u, hu, f, hf, a, ha, rfl, hl⟩
    · exact ⟨_, omega_mem_aleph1In, fun _ _ _ _ _ _ he ↦
        (T.scheme.promise_not_point (he ▸ hx)).elim⟩
    obtain ⟨hg, hlg, hcg⟩ := T.remaining (ht _ htp) hv
    obtain ⟨γ, hγ, hsafe⟩ := hs _ hu _ hg hlg hcg
    refine ⟨γ, hγ, fun v _ r _ b _ he g hg' he' ↦ ?_⟩
    obtain ⟨he'', rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he''
    have hge : g = T.remain f a p := by
      ext t
      by_cases hrow : t ∈ T.scheme.rows
      · obtain ⟨α, hα, z, hz, rfl⟩ := ZFSet.mem_prod.mp hrow
        rw [he' α hα z hz, T.mem_remain, and_iff_right hα, and_iff_right hz]
      exact iff_of_false
        (fun h ↦ hrow (((mem_powersetIn T.scheme.rows_mem).mp hg').2 h))
        (fun h ↦ hrow (((mem_powersetIn T.scheme.rows_mem).mp hg).2 h))
    exact hge.symm ▸ hsafe
  refine ⟨β, hb, fun Y hy hfit u f a hm α hα ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := hβ _ hm
  obtain ⟨hu, hf, ha, -⟩ := T.scheme.promise_iff.mp (ht _ hm)
  have hg := (T.remaining (ht _ hm) hv).1
  have hsafe := h u hu f hf a ha rfl _ hg (fun α hα z hz ↦ by
    rw [T.mem_remain, and_iff_right hα, and_iff_right hz])
  obtain ⟨δ, hδ, hαδ, z, hz, hzr, hdis⟩ := hsafe _ hy
    (T.fits_earlier hd hu (isOrdinal_aleph1In.isTransitive.mem_trans hγ hb) hb hγ hfit) α hα
  obtain ⟨hzf, -, -, hav⟩ := T.mem_remain.mp hzr
  refine ⟨δ, hδ, hαδ, z, hz, hzf, fun t ht' htz ↦ ?_⟩
  rcases ZFSet.mem_union.mp ht' with htp | hty
  · exact hav _ htp htz
  exact (hdis _ hty htz).elim

/-- Even an empty coordinate is covered by a small set. -/
theorem small_cover (hr : T.Regular) (hp : p ∈ T.poset.P) (hi : i ∈ T.I) :
    ∃ s ∈ sections V, ZFSet.pair i s ∈ T.ideal ∧ Inside (V := V) i p s := by
  by_cases h : ∃ x ∈ aleph1In V, ZFSet.pair i x ∈ p
  · obtain ⟨x, hx, h⟩ := h
    exact T.small_of_mem hp hi hx h
  have hw : ZFSet.omega ∈ aleph1In V := omega_mem_aleph1In
  refine ⟨_, (mem_powersetIn aleph1In_mem).mpr ⟨singleton_mem omega_mem, ?_⟩,
    hr.single i hi _ hw, fun x hx hxp ↦ (h ⟨x, hx, hxp⟩).elim⟩
  intro x hx
  rwa [ZFSet.mem_singleton.mp hx]

/-- Adding one point per coordinate preserves local smallness. -/
theorem small_tuple (hr : T.Regular) (hp : p ∈ T.poset.P)
    (hfit : T.Fits T.I β Y) (ht : t ∈ T.points) : T.Small t (p ∪ Y) := by
  obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp ht
  obtain ⟨s, hs, hj, hin⟩ := T.small_cover hr hp hi
  refine ⟨i, hi, x, hx, rfl, ?_⟩
  by_cases h : ∃ y ∈ aleph1In V, ZFSet.pair i y ∈ Y
  · obtain ⟨y, hyo, hyt⟩ := h
    have hsec : ({y} : ZFSet.{u}) ∈ sections V := (mem_powersetIn aleph1In_mem).mpr
      ⟨singleton_mem (trans aleph1In_mem hyo), fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hyo⟩
    refine ⟨_, sections_union hs hsec, hr.join i hi _ hs _ hsec hj (hr.single i hi _ hyo),
      fun z hz h ↦ ZFSet.mem_union.mpr ?_⟩
    exact (ZFSet.mem_union.mp h).imp (hin z hz)
      (fun h ↦ ZFSet.mem_singleton.mpr ((hfit _ hi _ hz h).2 _ hyo hyt))
  exact ⟨s, hs, hj, fun z hz h' ↦ hin z hz
    ((ZFSet.mem_union.mp h').resolve_right fun h' ↦ h ⟨z, hz, h'⟩)⟩

/-- Every sufficiently late finite tuple can be adjoined to the positive points. -/
theorem add_tuple (hr : T.Regular) (hs : T.Safe) (hd : T.Decreasing) (hp : p ∈ T.poset.P) :
    ∃ β ∈ aleph1In V, ∀ Y ∈ T.scheme.sets, Set.Finite {x | x ∈ Y} →
      T.Fits T.I β Y → T.poset.Le (p ∪ Y) p := by
  obtain ⟨β, hb, hβ⟩ := T.simultaneous hs hd hp
  refine ⟨β, hb, fun Y hy hf hfit ↦ ?_⟩
  obtain ⟨hv, hsub⟩ := T.scheme.mem_sets.mp hy
  obtain ⟨hm, hps, hc, ht⟩ := T.scheme.system.mem_conds.mp hp
  have hcy := isCountableIn_of_isFiniteIn hv (CohenSymmetry.finite_in hv hf)
  refine T.scheme.system.le_iff.mpr ⟨T.scheme.system.mem_conds.mpr ⟨union_mem hm hv, ?_,
    isCountableIn_union hm hv hc hcy, ?_⟩, hp, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩
  · intro x hx
    rcases ZFSet.mem_union.mp hx with h | h
    · exact hps h
    exact ZFSet.mem_union.mpr (.inl (hsub h))
  intro t h
  rcases ZFSet.mem_union.mp h with h | h
  · rcases show T.scheme.Test t p from ht _ h with ⟨hx, -⟩ | ⟨u, hu, f, hf, a, ha, rfl, hl, -⟩
    · exact Or.inl ⟨hx, T.small_tuple hr hp hfit hx⟩
    exact T.scheme.promise_iff.mpr ⟨hu, hf, ha, hl, hβ Y hy hfit u f a h⟩
  exact Or.inl ⟨hsub h, T.small_tuple hr hp hfit (hsub h)⟩

end SpaceData

end TopologyByExample.Forcing.ENS
