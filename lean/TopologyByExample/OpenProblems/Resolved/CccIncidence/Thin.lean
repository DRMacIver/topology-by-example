/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Safe
public import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Thinning to a common restriction

The common-bound argument of Eisworth, Nyikos and Shelah works one
coordinate at a time. At a given coordinate each row allowing the limit
point also allows some tail of the expansion. The height is countable,
so one tail works for unboundedly many rows. Retaining those rows gives
the next list in a finite induction.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {A B W R θ K L h Y : ZFSet.{u}}

/-- On the given coordinate all points forbidden by r lie outside the ε-th tail. -/
def Miss (i W ε r : ZFSet.{u}) : Prop :=
  ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ r → ZFSet.pair ε x ∉ W

/-- Retain rows whose forbidden section avoids the tail. -/
def thin (f i W ε : ZFSet.{u}) := ZFSet.sep (fun t ↦
  ∃ β ∈ aleph1In V, ∃ r ∈ T.scheme.sets, t = ZFSet.pair β r ∧ Miss (V := V) i W ε r) f

/-- Thinning one coordinate keeps a cofinal list and gives a restriction covering
all its forbidden points there. -/
theorem thin_one (hd : δ ∈ aleph1In V) (hi : i ∈ T.I) (hu : u ∈ T.supports) (hiu : i ∈ u)
    (ha : A ∈ R) (hw : W ∈ tails V δ) (ho : T.Outer i δ A w W)
    (hf : f ∈ T.scheme.lists) (hl : T.scheme.Legal u f) (hc : T.scheme.Cofinal f)
    (hp : ∀ β ∈ aleph1In V, ∀ r ∈ T.scheme.sets, ZFSet.pair β r ∈ f → ZFSet.pair i w ∉ r) :
    ∃ z ∈ T.masks δ R, ∃ g ∈ T.scheme.lists, g ⊆ f ∧ T.scheme.Cofinal g ∧
      ∀ β ∈ aleph1In V, ∀ r ∈ T.scheme.sets, ZFSet.pair β r ∈ g →
        ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ r → ZFSet.pair i x ∈ z := by
  have hv := trans aleph1In_mem hd
  have hW := trans (tails_mem hv) hw
  have hI := trans T.labels hi
  have hO : aleph1In V ∈ V := aleph1In_mem
  have hS := T.scheme.sets_mem
  obtain ⟨hF, hs⟩ := (mem_powersetIn T.scheme.rows_mem).mp hf
  let Q (ε α : ZFSet.{u}) := ∃ β ∈ aleph1In V, α ∈ β ∧ ∃ r ∈ T.scheme.sets,
    ZFSet.pair β r ∈ f ∧ Miss (V := V) i W ε r
  have hdef : Definable2 V (fun ε α ↦ ¬ Q ε α) := by
    unfold Q Miss
    zfdef
  obtain ⟨ε, he, h⟩ : ∃ ε ∈ δ, ∀ α ∈ aleph1In V, Q ε α := by
    by_contra! hn
    obtain ⟨α, hα, hb⟩ := exists_countable_bound hv (isCountableIn_of_mem_aleph1In hd) hdef hn
    obtain ⟨β, hβ, hab, r, hr, hrf⟩ := hc α hα
    obtain ⟨ε, he, hmiss⟩ := ho.2.2.2.1 u hu hiu β hβ r hr (hl _ hrf) (hp β hβ r hr hrf)
    obtain ⟨γ, hg, hn'⟩ := hb ε he
    exact hn' ⟨β, hβ, (isOrdinal_aleph1In.mem hβ).isTransitive.mem_trans hg hab,
      r, hr, hrf, hmiss⟩
  have hε := trans hv he
  refine ⟨_, T.outside_mask hd hi ha hw ho he, T.thin f i W ε,
    (mem_powersetIn T.scheme.rows_mem).mpr ⟨sep_mem_of_definable ?_ hF,
      fun _ h ↦ hs (ZFSet.mem_sep.mp h).1⟩, ZFSet.sep_subset, ?_, ?_⟩
  · unfold Miss
    zfdef
  · intro α hα
    obtain ⟨β, hb, hab, r, hr, hrf, hmiss⟩ := h α hα
    exact ⟨β, hb, hab, r, hr, ZFSet.mem_sep.mpr ⟨hrf, β, hb, r, hr, rfl, hmiss⟩⟩
  intro β _ r _ hrg x hx hxr
  obtain ⟨-, γ, -, s, -, e, hmiss⟩ := ZFSet.mem_sep.mp hrg
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  exact T.mem_outside.mpr ⟨hi, hx, rfl, hmiss _ hx hxr⟩

/-- Choose one outer limit in each coordinate of a finite support, together with
a domain for its expansion. -/
theorem tuple (C : T.Chain K L δ R) (hu : u ∈ T.supports) (hk : u ⊆ K) (hγ : γ ∈ δ) :
    ∃ Y ∈ T.scheme.sets, T.Fits u γ Y ∧ ∀ i ∈ u, ∃ w, ZFSet.pair i w ∈ Y ∧
      ∃ A ∈ R, ∃ W ∈ tails V δ, T.Outer i δ A w W := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff T.labels).mp hu
  have supply (i) (hi : i ∈ u) : ∃ w ∈ aleph1In V, ∃ A ∈ R, ∃ W ∈ tails V δ,
      T.Outer i δ A w W := by
    obtain ⟨A, ha, w, hw, W, hW, h⟩ := C.supply i (hs hi) (ZFSet.mem_union.mpr (.inl (hk hi)))
    exact ⟨w, hw, A, ha, W, hW, h⟩
  choose! d hd he using supply
  have hsub : (fun i ↦ ZFSet.pair i (d i)) '' {i | i ∈ u} ⊆ {x | x ∈ T.points} := by
    rintro _ ⟨i, hi, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨hs hi, hd i hi⟩
  obtain ⟨Y, hy, -, hmem⟩ := CohenSymmetry.realise_finite
    (M := V) (hf.image (fun i ↦ ZFSet.pair i (d i))) (fun _ hx ↦ trans T.points_mem (hsub hx))
  have eq (i x) (h : ZFSet.pair i x ∈ Y) : x = d i := by
    obtain ⟨j, -, e⟩ := (hmem _).mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    rfl
  refine ⟨Y, T.scheme.mem_sets.mpr ⟨hy, fun _ h ↦ hsub ((hmem _).mp h)⟩, ?_,
    fun i hi ↦ ⟨d i, (hmem _).mpr ⟨i, hi, rfl⟩, he i hi⟩⟩
  intro i hi x _ hx
  obtain ⟨A, -, W, -, ho⟩ := he i hi
  exact ⟨(eq i x hx).symm ▸ ho.1 γ hγ, fun y _ hy ↦ (eq i x hx).trans (eq i y hy).symm⟩

/-- Retain exactly the successful rows at the tuple. -/
theorem permitted_list (hf : f ∈ T.scheme.lists) (hy : Y ∈ T.scheme.sets)
    (hp : T.Permits f Y) :
    ∃ g ∈ T.scheme.lists, g ⊆ f ∧ T.scheme.Cofinal g ∧ ∀ β r, ZFSet.pair β r ∈ g →
      ∀ t ∈ Y, t ∉ r := by
  let g := ZFSet.sep (fun t ↦ ∃ β ∈ aleph1In V, ∃ r ∈ T.scheme.sets,
    t = ZFSet.pair β r ∧ ∀ y ∈ Y, y ∉ r) f
  have hO : aleph1In V ∈ V := aleph1In_mem
  have hs := T.scheme.sets_mem
  have hy' := trans hs hy
  obtain ⟨hv, hf'⟩ := (mem_powersetIn T.scheme.rows_mem).mp hf
  refine ⟨g, (mem_powersetIn T.scheme.rows_mem).mpr ⟨sep_mem_of_definable (by zfdef) hv,
    fun _ h ↦ hf' (ZFSet.mem_sep.mp h).1⟩, ZFSet.sep_subset, ?_, ?_⟩
  · intro α hα
    obtain ⟨β, hb, hab, r, hr, hrf, h⟩ := hp α hα
    exact ⟨β, hb, hab, r, hr, ZFSet.mem_sep.mpr ⟨hrf, β, hb, r, hr, rfl, h⟩⟩
  intro β r h
  obtain ⟨-, γ, -, s, -, e, he⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  exact he

end SpaceData

end TopologyByExample.Forcing.ENS
