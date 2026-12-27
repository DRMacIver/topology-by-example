/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Omitted

/-!
# Catching banned tuples at an omitted label

In the omitted-coordinate argument of Eisworth, Nyikos and Shelah one
can use the entire relation of banned tuples. Filter members at late
stages avoid the countable anchor of the projected promise. Capturing
a tuple from a late product therefore gives a new point.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open RowHitting

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {Y X F : ZFSet.{u}}

/-- The positive points of a condition are bounded uniformly over all labels. -/
theorem anchor_bound (hp : p ∈ T.poset.P) :
    ∃ γ ∈ aleph1In V, ∀ j ∈ T.I, ∀ x ∈ aleph1In V, ZFSet.pair j x ∈ p → x ∈ γ := by
  let Q (t β : ZFSet.{u}) := ∀ j ∈ T.I, ∀ x ∈ aleph1In V, t = ZFSet.pair j x → x ∈ β
  have hi := T.labels
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hdef : Definable2 V Q := by unfold Q; zfdef
  obtain ⟨hv, -, hc, -⟩ := T.scheme.system.mem_conds.mp hp
  obtain ⟨γ, hg, he⟩ := exists_countable_bound hv hc hdef fun t _ ↦ by
    by_cases h : t ∈ T.points
    · obtain ⟨j, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp h
      refine ⟨_, isLimitOrdinal_aleph1In.2.2 _ hx, fun _ _ _ _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ZFSet.mem_insert _ _
    exact ⟨_, omega_mem_aleph1In, fun j hj x hx he ↦
      (h (he.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hj, hx⟩)).elim⟩
  refine ⟨γ, hg, fun j hj x hx h ↦ ?_⟩
  obtain ⟨β, hb, h'⟩ := he _ h
  exact (isOrdinal_aleph1In.mem hg).isTransitive.mem_trans (h' _ hj _ hx rfl) hb

/-- A filter member at a sufficiently high stage avoids the positive entries
already present when the promise was issued. -/
theorem disjoint_late (hb : ∀ i ∈ T.I, ∃ D, T.NeighbourhoodBase i D)
    (hp : p ∈ T.poset.P) :
    ∃ γ ∈ aleph1In V, ∀ β ∈ aleph1In V, γ ∈ β → ∀ Y ∈ T.scheme.sets, T.Fits T.I β Y →
      ∀ t ∈ Y, t ∉ p := by
  obtain ⟨γ, hg, he⟩ := T.anchor_bound hp
  refine ⟨γ, hg, fun β hβ hgβ Y hy hfit t ht ht' ↦ ?_⟩
  obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp ((T.scheme.mem_sets.mp hy).2 ht)
  obtain ⟨D, hD⟩ := hb i hi
  exact hD.escapes β hβ x hx (hfit i hi x hx ht).1
    ((isOrdinal_aleph1In.mem hβ).isTransitive.mem_trans (he i hi x hx ht') hgβ)

/-- An arbitrary legal promise can be located in the generic with a ground anchor. -/
theorem in_generic {G : Set ZFSet.{u}} (hg : IsGeneric T.poset G)
    (hu : u ∈ T.supports) (hf : f ∈ T.scheme.lists) (hl : T.scheme.Legal u f)
    (hc : T.scheme.Cofinal f) :
    ∃ p ∈ G, ∃ a ∈ T.scheme.sets, T.scheme.promise u f a ∈ p ∧ a ⊆ p := by
  have hu' := trans T.supports_mem hu
  have hf' := trans T.scheme.lists_mem hf
  have ht := T.scheme.data
  have hx := T.scheme.points
  have hs := T.scheme.sets_mem
  have hdef : Definable1 V (fun p ↦ ∃ a ∈ T.scheme.sets,
      T.scheme.promise u f a ∈ p ∧ a ⊆ p) := by
    unfold Scheme.promise
    zfdef
  obtain ⟨p, hp, h, -⟩ := hg.meets_definable_denseBelow hg.one_mem hdef fun q hq _ ↦ by
    have he := T.scheme.issue hq hu hf hl hc
    have ha : q ∩ T.scheme.X ∈ T.scheme.sets :=
      T.scheme.mem_sets.mpr ⟨inter_mem (trans T.poset.P_mem hq) hx,
        fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
    exact ⟨_, he.mem_left, he, _, ha, ZFSet.mem_insert _ _,
      fun _ h ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_inter.mp h).1⟩
  exact ⟨p, hp, h⟩

variable (D : SpaceData V)

/-- The omitted points which are caught meet every member of their closed filter. -/
theorem rich (hr : D.Regular) (hs : D.Safe) (hb : ∀ j ∈ D.I, ∃ B, D.NeighbourhoodBase j B)
    (ht : T.Decreasing) (hi : i ∈ T.I) (ho : T.Obstructs D i f)
    (ha : a ⊆ p) (hα : α ∈ aleph1In V) (hle : D.poset.Le q p) :
    ∃ r ∈ D.poset.P, D.poset.Le r q ∧ ∃ x ∈ aleph1In V, T.InCore i α x ∧ T.Caught D i f a x r := by
  have hd := D.decreasing hb
  obtain ⟨β, hβ, hadd⟩ := D.add_tuple hr hs hd hle.mem_left
  obtain ⟨γ, hγ, hdis⟩ := D.disjoint_late hb hle.mem_right
  obtain ⟨η, hη, h₁⟩ := threshold isOrdinal_aleph1In hα hβ
  obtain ⟨δ, hδ, h₂⟩ := threshold isOrdinal_aleph1In hη hγ
  have he := isLimitOrdinal_aleph1In.2.2 _ hδ
  obtain ⟨hηe, hγe⟩ := h₂ _ he (ZFSet.mem_insert _ _)
  obtain ⟨hαe, hβe⟩ := h₁ _ he hηe
  obtain ⟨Y, hy, hf, hfit, x, hx, hxc, hban⟩ := ho _ he
  have hfit' : D.Fits D.I β Y := by
    intro j hj y hy h
    obtain ⟨hc, h⟩ := hfit j hj y hy h
    exact ⟨hd j hj _ hβ _ he hβe y hy hc, h⟩
  have had := hadd Y hy hf hfit'
  exact ⟨_, had.mem_left, had, x, hx, ht _ hi _ hα _ he hαe _ hx hxc, Y, hy,
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun t h h' ↦ hdis _ he hγe Y hy hfit t h (ha h'),
    hban⟩

/-- A countable set of omitted points caught by one condition must be small. -/
theorem detected (hi : i ∈ T.I) (hu : u ∈ D.supports) (hd : T.Restricts D)
    (hf : f ∈ T.scheme.lists) (hl : T.scheme.Legal (insert i u) f) (ht : T.Detects i)
    (hp : p ∈ D.poset.P) (hm : D.scheme.promise u (T.project D f) a ∈ p)
    (ha : X ∈ V) (hx : X ⊆ aleph1In V) (hc : IsCountableIn V X)
    (hw : ∀ x ∈ X, ∃ q ∈ D.poset.P, D.poset.Le p q ∧ T.Caught D i f a x q) :
    ∃ s ∈ sections V, ZFSet.pair i s ∈ T.ideal ∧ X ⊆ s := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hv := trans D.poset.P_mem hp
  have hvf := trans T.scheme.lists_mem hf
  have hs := T.scheme.sets_mem
  have hs' := D.scheme.sets_mem
  have hπ := D.scheme.promise_iff.mp ((D.scheme.system.mem_conds.mp hp).2.2.2 _ hm)
  have hva := trans hs' hπ.2.2.1
  have hiv := trans T.labels hi
  let Q (x γ : ZFSet.{u}) := ∃ Y ∈ D.scheme.sets, Y ⊆ p ∧ (∀ t ∈ Y, t ∉ a) ∧ T.Banned i f Y x γ
  have hdef : Definable2 V Q := by unfold Q Banned; zfdef
  obtain ⟨η, hη, he⟩ := exists_countable_bound ha hc hdef fun x h ↦ by
    obtain ⟨q, -, hq, Y, hy, hsub, hdis, γ, hγ, hban⟩ := hw x h
    exact ⟨γ, hγ, Y, hy, fun _ h ↦ (D.scheme.system.le_iff.mp hq).2.2 (hsub h), hdis, hban⟩
  apply ht X ha hx hc
  intro γ hγ
  obtain ⟨δ, hδ, h⟩ := threshold isOrdinal_aleph1In hγ hη
  obtain ⟨β, hb, hδβ, z, -, hz, hav⟩ := hπ.2.2.2.2 δ hδ
  obtain ⟨r, hr, hrf, rfl⟩ := T.lift_row D hz
  obtain ⟨hγβ, hηβ⟩ := h β hb hδβ
  have hsupp : insert i u ∈ T.supports := by
    obtain ⟨hsub, hf⟩ := (mem_finSubsetsIn_iff D.labels).mp hu
    refine (mem_finSubsetsIn_iff T.labels).mpr ⟨?_, (hf.insert i).subset fun _ h ↦
      ZFSet.mem_insert_iff.mp h⟩
    intro j hj
    rcases ZFSet.mem_insert_iff.mp hj with rfl | h
    · exact hi
    exact hd.subset (hsub h)
  refine ⟨β, hb, hγβ, _, hsupp, ZFSet.mem_insert _ _, r, hr, hl _ hrf, fun x h ↦ ?_⟩
  obtain ⟨α, hα, Y, hy, hsub, hdis, hban⟩ := he _ h
  refine hban β hb ((isOrdinal_aleph1In.mem hb).isTransitive.mem_trans hα hηβ)
    r hr hrf fun t ht htr ↦ ?_
  exact hdis _ ht (hav t (hsub ht) (ZFSet.mem_inter.mpr ⟨htr, (D.scheme.mem_sets.mp hy).2 ht⟩))

variable {M : CTM.{u}}

/-- The omitted-coordinate conclusion, using the projection of one obstruction. -/
theorem omitted (T D : SpaceData M.carrier) (hr : D.Regular) (hs : D.Safe)
    (hb : ∀ j ∈ D.I, ∃ B, D.NeighbourhoodBase j B) (hd : T.Restricts D)
    (ht : T.Decreasing) (hi : i ∈ T.I) (hi' : i ∉ D.I) (hu : u ∈ D.supports)
    (hf : f ∈ T.scheme.lists) (hl : T.scheme.Legal (insert i u) f)
    (hc : T.scheme.Cofinal f) (ho : T.Obstructs D i f) (hdet : T.Detects i)
    {G : Set ZFSet.{u}} (hg : IsGeneric D.poset G) :
    T.LargeSmall (M.extend _ hg).carrier i := by
  have := M.model
  obtain ⟨p, hp, a, ha, hm, hap⟩ := D.in_generic hg hu (T.project_mem D hf)
    (T.project_legal D hd hi hi' hu hl) (T.project_cofinal D hc)
  refine T.large_of_relation (D.of_bases hr hs hb).1 hg hp hi
    (T.caught_def D hi hf (trans D.scheme.sets_mem ha))
    (fun _ hα _ _ hle ↦ T.rich D hr hs hb ht hi ho hap hα hle) ?_
  exact fun _ hq hle _ hA hsub hct hw ↦ T.detected D hi hu hd hf hl hdet hq
    ((D.scheme.system.le_iff.mp hle).2.2 hm) hA hsub hct hw

end SpaceData

end TopologyByExample.Forcing.ENS
