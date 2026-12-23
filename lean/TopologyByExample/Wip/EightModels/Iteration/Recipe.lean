/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.SmallConditions
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# The first suitable ultrafilter

At the stage `j` we choose the ultrafilter whose name comes first in a fixed list in the ground
model `M`. The list consists of names for elements of the extension of `M` by the part of the
generic filter below `j`. So the chosen name is determined by this part. It exists as soon as the
intermediate extension contains the name of a suitable ultrafilter.

* `IsPatternModel.exists_cut`: the part of the generic filter below `j` is generic for the patterns
  on `j`.
* `Recipe`: the relation which says that `K` is the first suitable name.
* `exists_recipe`: the first suitable name exists if there is a suitable name in the intermediate
  model.
* `exists_recipe_iteration`: the iteration with these choices.
* `exists_tree_of_mem`: the stages at which the task can be done.
* `recipe_agree`: this iteration is local.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler

variable {M N : CTM.{u}} {κ b i j t σ X K K' : ZFSet.{u}} {hκ : κ ∈ M.carrier}
  {H : Set ZFSet.{u}} {Z : ForcingPoset M.carrier}

/-- The part of the filter `H` below `j`. -/
@[expose] def cutFilter (H : Set ZFSet.{u}) (j : ZFSet.{u}) : Set ZFSet.{u} := {t ∈ H | dom t ⊆ j}

/-! ### The intermediate models -/

private theorem partials_mono (hκ : κ ∈ M.carrier) (hj : j ∈ M.carrier) (hjκ : j ⊆ κ) :
    t ∈ cntPartialFunsIn M.carrier j FS ↔ t ∈ cntPartialFunsIn M.carrier κ FS ∧ dom t ⊆ j := by
  rw [mem_partials hκ FS_mem, mem_partials hj FS_mem]
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    refine ⟨⟨h1, fun z hz ↦ ?_, h3, h4⟩, fun a ha ↦ ?_⟩
    · obtain ⟨a, ha, g, hg, rfl⟩ := ZFSet.mem_prod.mp (h2 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hjκ ha, hg⟩
    · obtain ⟨g, hg⟩ := mem_dom.mp ha
      exact (ZFSet.pair_mem_prod.mp (h2 hg)).1
  · rintro ⟨⟨h1, h2, h3, h4⟩, h5⟩
    refine ⟨h1, fun z hz ↦ ?_, h3, h4⟩
    obtain ⟨a, -, g, hg, rfl⟩ := ZFSet.mem_prod.mp (h2 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨h5 (GuideData.dom_of_mem hz), hg⟩

/-- **The part of a generic filter below `j` is generic**, and its extension is contained in the
whole one. -/
theorem IsPatternModel.exists_cut (h : IsPatternModel M N κ hκ H) (hj : j ∈ M.carrier)
    (hjκ : j ⊆ κ) : ∃ N' : CTM.{u}, IsPatternModel M N' j hj (cutFilter H j) ∧
      N'.carrier ⊆ N.carrier := by
  have hH := h.generic
  have hm {t : ZFSet.{u}} := partials_mono (t := t) hκ hj hjκ
  have hPj : (patternForcing M.carrier j FS hj FS_mem).P = _ := patternForcing_P hj FS_mem
  have hres {t : ZFSet.{u}} (ht : t ∈ cntPartialFunsIn M.carrier κ FS) :
      restrict t j ∈ cntPartialFunsIn M.carrier κ FS ∧ dom (restrict t j) ⊆ j := by
    have h1 := ((mem_partials hκ FS_mem).mp ht).1
    refine ⟨subset_mem_partials hκ FS_mem ht (restrict_mem h1 hj) restrict_subset, fun a ha ↦ ?_⟩
    obtain ⟨g, hg⟩ := mem_dom.mp ha
    exact (pair_mem_restrict.mp hg).2
  have hresH {t : ZFSet.{u}} (ht : t ∈ H) : restrict t j ∈ cutFilter H j := by
    have h1 := mem_partials_of_mem hH ht
    exact ⟨mem_of_almost hH ht (hres h1).1
      (.of_subset ((mem_partials hκ FS_mem).mp h1).2.2.1 restrict_subset), (hres h1).2⟩
  have halm {s t : ZFSet.{u}} (h : Almost s t) (ht : dom t ⊆ j) : Almost (restrict s j) t := by
    refine ⟨fun a ha ↦ ?_, h.2.subset ?_⟩
    · obtain ⟨g, hg⟩ := mem_dom.mp (h.1 ha)
      exact mem_dom.mpr ⟨g, pair_mem_restrict.mpr ⟨hg, ht ha⟩⟩
    · rintro a ⟨x, y, hx, hy, hne⟩
      exact ⟨x, y, hx, restrict_subset hy, hne⟩
  have hgen : IsGeneric (patternForcing M.carrier j FS hj FS_mem) (cutFilter H j) := by
    refine ⟨⟨fun t ht ↦ ?_, ?_, fun s t hs ht hst ↦ ?_, fun s t hs ht ↦ ?_⟩, fun E hE hEd ↦ ?_⟩
    · exact hPj ▸ hm.mpr ⟨mem_partials_of_mem hH ht.1, ht.2⟩
    · have h1 := hm.mp (hPj ▸ (patternForcing M.carrier j FS hj FS_mem).one_mem_P)
      refine ⟨?_, h1.2⟩
      have h3 := empty_mem_partials (M := M.carrier) hj FS_mem
      have h4 := (patternForcing_le_iff hj FS_mem).mp
        ((patternForcing M.carrier j FS hj FS_mem).le_one _ (hPj.symm ▸ h3))
      have h5 : dom (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun a ha ↦ by
        obtain ⟨g, hg⟩ := mem_dom.mp ha
        exact ZFSet.notMem_empty _ hg
      refine mem_of_almost hH hH.one_mem h1.1 (.trans (.of_subset
        ((mem_partials hκ FS_mem).mp (mem_partials_of_mem hH hH.one_mem)).2.2.1
          (ZFSet.empty_subset _)) h4.2.2)
    · rw [hPj, hm] at ht
      exact ⟨mem_of_almost hH hs.1 ht.1 ((patternForcing_le_iff hj FS_mem).mp hst).2.2, ht.2⟩
    · obtain ⟨r, hr, h1, h2⟩ := exists_almost hH hs.1 ht.1
      have h3 := hresH hr
      have h4 {t : ZFSet.{u}} (ht : t ∈ cutFilter H j) := hm.mpr
        ⟨mem_partials_of_mem hH ht.1, ht.2⟩
      exact ⟨_, h3, (patternForcing_le_iff hj FS_mem).mpr ⟨h4 h3, h4 hs, halm h1 hs.2⟩,
        (patternForcing_le_iff hj FS_mem).mpr ⟨h4 h3, h4 ht, halm h2 ht.2⟩⟩
    · have hP := cntPartialFunsIn_mem (M := M.carrier) hκ FS_mem
      have hF : ZFSet.sep (fun t ↦ restrict t j ∈ E) (cntPartialFunsIn M.carrier κ FS) ∈
          M.carrier := sep_mem_of_definable (by zfdef) hP
      obtain ⟨t, ht, h1⟩ := hH.meets_dense _ hF fun p hp ↦ by
        rw [patternForcing_P] at hp
        obtain ⟨e, he, h1⟩ := hEd (restrict p j) (hPj ▸ hm.mpr (hres hp))
        obtain ⟨h2, -, h3⟩ := (patternForcing_le_iff hj FS_mem).mp h1
        obtain ⟨h4, h5⟩ := hm.mp h2
        have h6 := over_mem_partials hκ FS_mem h4 hp
        have h7 := ((mem_partials hκ FS_mem).mp hp).2.2.1
        have h8 := ((mem_partials hκ FS_mem).mp h4).2.2.1
        have h9 : restrict (over e p) j = e := by
          refine ext_pairs (fun z hz ↦ ((mem_partials hκ FS_mem).mp h6).2.2.1.1 z
            (restrict_subset hz)) (fun z hz ↦ h8.1 z hz) fun a g ↦ ?_
          rw [pair_mem_restrict, pair_mem_over]
          constructor
          · rintro ⟨h | ⟨h, ha⟩, haj⟩
            · exact h
            · exact (ha (h3.1 (mem_dom.mpr ⟨g, pair_mem_restrict.mpr ⟨h, haj⟩⟩))).elim
          · exact fun h ↦ ⟨.inl h, h5 (GuideData.dom_of_mem h)⟩
        refine ⟨over e p, ZFSet.mem_sep.mpr ⟨h6, h9.symm ▸ he⟩,
          (patternForcing_le_iff hκ FS_mem).mpr ⟨h6, hp, .over_right h7 (h3.2.subset ?_)⟩⟩
        rintro a ⟨x, y, hx, hy, hne⟩
        exact ⟨x, y, pair_mem_restrict.mpr ⟨hx, h5 (GuideData.dom_of_mem hy)⟩, hy, hne⟩
      exact ⟨_, hresH ht, (ZFSet.mem_sep.mp h1).2⟩
  refine ⟨M.extend _ hgen, ⟨hgen, rfl⟩, ?_⟩
  rintro x ⟨τ, hτ, hn, rfl⟩
  have hg : genericSet (patternForcing M.carrier j FS hj FS_mem) (cutFilter H j) ∈ N.carrier := by
    have hG : genericSet (patternForcing M.carrier κ FS hκ FS_mem) H ∈ N.carrier := by
      have := genericSet_mem_genericExtension _ hH.toIsFilter
      rw [h.eq]
      exact this
    have hjN := h.sub hj
    convert sep_mem_of_definable (P := fun t ↦ dom t ⊆ j) (by zfdef) hG using 1
    ext t
    rw [mem_genericSet hgen.subset, ZFSet.mem_sep, mem_genericSet hH.subset]
    rfl
  exact genericExtension_subset_of_mem _ hgen.subset h.sub hg ⟨τ, hτ, hn, rfl⟩

/-! ### The list of names -/

/-- A list `e` in the ground model of all names for subsets of a closed set `B`. The set `B`
contains all thin conditions and all countable names for all generic filters. -/
structure Catalogue (M : CTM.{u}) (κ : ZFSet.{u}) (hκ : κ ∈ M.carrier)
    (Z : ForcingPoset M.carrier) (B e : ZFSet.{u}) : Prop where
  hull : IsHull M.carrier B
  sequences : FS.{u} ⊆ B
  numbers : ZFSet.omega.{u} ⊆ B
  stages : κ ⊆ B
  base : Z.P ⊆ B
  mem : e ∈ M.carrier
  isFunction : IsFunction e
  ordinal : ZFSet.IsOrdinal (dom e)
  onto : ∀ x ∈ M.carrier, x ⊆ ZFSet.prod B (cntPartialFunsIn M.carrier κ FS) →
    ∃ ξ, ZFSet.pair ξ x ∈ e

theorem exists_catalogue (hκ : κ ∈ M.carrier) (Z : ForcingPoset M.carrier) :
    ∃ B e, Catalogue M κ hκ Z B e := by
  obtain ⟨B, hB, hAB, -⟩ := exists_isHull (union_mem (union_mem (M := M.carrier) FS_mem omega_mem)
    (union_mem hκ Z.P_mem))
  have hP := prod_mem hB.mem (cntPartialFunsIn_mem (M := M.carrier) hκ FS_mem)
  obtain ⟨γ, -, hγ, e, he, hef, hes⟩ := TransitiveModel.choice (powersetIn_mem hP)
  refine ⟨B, e, hB,
    fun z hz ↦ hAB (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hz)))),
    fun z hz ↦ hAB (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr hz)))),
    fun z hz ↦ hAB (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hz)))),
    fun z hz ↦ hAB (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr hz)))),
    he, isFunction_of_isFunc hef, (dom_eq_of_isFunc hef).symm ▸ hγ,
    fun x hx hxs ↦ ?_⟩
  obtain ⟨ξ, -, h⟩ := hes x ((mem_powersetIn hP).mpr ⟨hx, hxs⟩)
  exact ⟨ξ, h⟩

theorem Catalogue.thin {B e : ZFSet.{u}} {D : GuideData N.carrier}
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hc : Catalogue M κ hκ Z B e)
    (h : IsPatternModel M N κ hκ H) (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ insert κ κ)
    (hF : Follows D (genericFrame h hκo hb Z) R) (hD : D.IsIteration) (hj : D.Cut j) :
    D.thin j ⊆ B ∧ thinNames D j ⊆ B :=
  thin_subset_ground hc.hull hc.sequences hc.numbers hc.stages hc.base h hκo hb hF hD hj

/-- The list can also be used for a smaller set of stages. -/
theorem Catalogue.cut {B e : ZFSet.{u}} (hc : Catalogue M κ hκ Z B e) (hj : j ∈ M.carrier)
    (hjκ : j ⊆ κ) : Catalogue M j hj Z B e where
  hull := hc.hull
  sequences := hc.sequences
  numbers := hc.numbers
  stages := hjκ.trans hc.stages
  base := hc.base
  mem := hc.mem
  isFunction := hc.isFunction
  ordinal := hc.ordinal
  onto x hx hxs := hc.onto x hx fun z hz ↦ by
    obtain ⟨w, hw, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hxs hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hw, ((partials_mono hκ hj hjκ).mp hr).1⟩

/-- The set `K` names an ultrafilter over the poset coded by `X`, and it does the task of the
stage `j`. -/
@[expose] def IsGood (N : CTM.{u}) (Task : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (j X K : ZFSet.{u}) : Prop :=
  K ∈ N.carrier ∧ ∃ P ∈ N.carrier, ∃ le ∈ N.carrier, X = ZFSet.pair P le ∧
    Frame.IsNice N.carrier P K ∧ UltraName N.carrier P le K ∧ Task j X K

/-- **The recipe.** The set `K` is good, and it is the value of the first name in the list `e` whose
value for the part of the filter below `j` is good. -/
@[expose] def Recipe (N : CTM.{u}) (H : Set ZFSet.{u}) (B e : ZFSet.{u})
    (Task : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (j X K : ZFSet.{u}) : Prop :=
  IsGood N Task j X K ∧ ∃ ξ x, ZFSet.pair ξ x ∈ e ∧ K = ev (cutFilter H j) B x ∧
    ∀ η ∈ ξ, ∀ y, ZFSet.pair η y ∈ e → ¬ IsGood N Task j X (ev (cutFilter H j) B y)

variable {B e : ZFSet.{u}} {Task Task' : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The recipe determines the name. -/
theorem Recipe.unique (hc : Catalogue M κ hκ Z B e) (h : Recipe N H B e Task j X K)
    (h' : Recipe N H B e Task j X K') : K = K' := by
  obtain ⟨hg, ξ, x, hx, rfl, h⟩ := h
  obtain ⟨hg', η, y, hy, rfl, h'⟩ := h'
  have hξ := hc.ordinal.mem (GuideData.dom_of_mem hx)
  have hη := hc.ordinal.mem (GuideData.dom_of_mem hy)
  rcases ZFSet.IsOrdinal.mem_trichotomous hξ hη with h1 | rfl | h1
  · exact (h' ξ h1 x hx hg).elim
  · rw [hc.isFunction.2 _ _ _ hx hy]
  · exact (h η h1 y hy hg').elim

/-- The recipe depends only on the part of the filter below `j` and on the task of the stage `j`. -/
theorem recipe_congr {H' : Set ZFSet.{u}} (hH : cutFilter H j = cutFilter H' j)
    (hT : ∀ X K, Task j X K ↔ Task' j X K) :
    Recipe N H B e Task j X K ↔ Recipe N H' B e Task' j X K := by
  have hg {K : ZFSet.{u}} : IsGood N Task j X K ↔ IsGood N Task' j X K := by
    simp only [IsGood, hT]
  simp only [Recipe, hH, hg]

/-- The values of names for the part of the filter below `j` belong to the model. -/
theorem IsPatternModel.ev_mem {x : ZFSet.{u}} (h : IsPatternModel M N κ hκ H) (hj : j ∈ N.carrier)
    (hB : B ∈ N.carrier) (hx : x ∈ N.carrier) : ev (cutFilter H j) B x ∈ N.carrier := by
  have hG : genericSet (patternForcing M.carrier κ FS hκ FS_mem) H ∈ N.carrier := by
    have := genericSet_mem_genericExtension _ h.generic.toIsFilter
    rw [h.eq]
    exact this
  have h1 : ZFSet.sep (fun w ↦ ∃ r ∈ genericSet (patternForcing M.carrier κ FS hκ FS_mem) H,
      dom r ⊆ j ∧ ZFSet.pair w r ∈ x) B ∈ N.carrier := sep_mem_of_definable (by zfdef) hB
  convert h1 using 1
  ext w
  rw [mem_ev, ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ ⟨fun ⟨r, ⟨hr, h1⟩, h2⟩ ↦
    ⟨r, (mem_genericSet h.generic.subset).mpr hr, h1, h2⟩, fun ⟨r, hr, h1, h2⟩ ↦
      ⟨r, ⟨(mem_genericSet h.generic.subset).mp hr, h1⟩, h2⟩⟩

/-- The recipe is definable in the model with generic patterns. -/
theorem definable_recipe (h : IsPatternModel M N κ hκ H) (hc : Catalogue M κ hκ Z B e)
    (hT : Definable3 N.carrier Task) : Definable3 N.carrier (Recipe N H B e Task) := by
  have hB := h.sub hc.hull.mem
  have he := h.sub hc.mem
  have hG : genericSet (patternForcing M.carrier κ FS hκ FS_mem) H ∈ N.carrier := by
    have := genericSet_mem_genericExtension _ h.generic.toIsFilter
    rw [h.eq]
    exact this
  have hgood : Definable3 N.carrier (IsGood N Task) := by
    have hu := definable_ultraName (M := N.carrier)
    have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
    have h' : Definable3 N.carrier fun j X K ↦ ∃ P ∈ N.carrier, ∃ le ∈ N.carrier,
        X = ZFSet.pair P le ∧ Frame.IsNice N.carrier P K ∧ UltraName N.carrier P le K ∧
          Task j X K := by
      unfold Frame.IsNice
      zfdef [hT, hu]
    exact h'.of_iff fun ρ hρ ↦ (and_iff_right (hρ 2)).symm
  have hev : Definable3 N.carrier fun j x K ↦ K = ev (cutFilter H j) B x := by
    have h' : Definable3 N.carrier fun j x K ↦ K ⊆ B ∧ ∀ w ∈ B, w ∈ K ↔
        ∃ r ∈ genericSet (patternForcing M.carrier κ FS hκ FS_mem) H, dom r ⊆ j ∧
          ZFSet.pair w r ∈ x := by zfdef
    refine h'.of_iff fun ρ _ ↦ ?_
    have hm {w : ZFSet.{u}} : (∃ r ∈ genericSet (patternForcing M.carrier κ FS hκ FS_mem) H,
        dom r ⊆ ρ 0 ∧ ZFSet.pair w r ∈ ρ 1) ↔ ∃ r ∈ cutFilter H (ρ 0), ZFSet.pair w r ∈ ρ 1 :=
      ⟨fun ⟨r, hr, h1, h2⟩ ↦ ⟨r, ⟨(mem_genericSet h.generic.subset).mp hr, h1⟩, h2⟩,
        fun ⟨r, ⟨hr, h1⟩, h2⟩ ↦ ⟨r, (mem_genericSet h.generic.subset).mpr hr, h1, h2⟩⟩
    constructor
    · rintro ⟨h1, h2⟩
      ext w
      rw [mem_ev]
      exact ⟨fun hw ↦ ⟨h1 hw, hm.mp ((h2 w (h1 hw)).mp hw)⟩, fun hw ↦ (h2 w hw.1).mpr (hm.mpr hw.2)⟩
    · intro h1
      rw [h1]
      exact ⟨ev_subset, fun w hw ↦ mem_ev.trans ((and_iff_right hw).trans hm.symm)⟩
  have hd : Definable3 N.carrier fun j X K ↦ IsGood N Task j X K ∧ ∃ ξ ∈ N.carrier,
      ∃ x ∈ N.carrier, ZFSet.pair ξ x ∈ e ∧ K = ev (cutFilter H j) B x ∧ ∀ η ∈ ξ, ∀ y ∈ N.carrier,
        ZFSet.pair η y ∈ e → ∀ K' ∈ N.carrier, K' = ev (cutFilter H j) B y →
          ¬ IsGood N Task j X K' := by
    zfdef [hgood, hev]
  refine hd.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦ ?_
  have hevN {x : ZFSet.{u}} (hx : x ∈ N.carrier) : ev (cutFilter H (ρ 0)) B x ∈ N.carrier :=
    h.ev_mem (hρ 0) hB hx
  constructor
  · rintro ⟨ξ, -, x, -, hx, hK, h1⟩
    exact ⟨ξ, x, hx, hK, fun η hη y hy ↦
      h1 η hη y (of_pair_mem (trans he hy)).2 hy _ (hevN (of_pair_mem (trans he hy)).2) rfl⟩
  · rintro ⟨ξ, x, hx, hK, h1⟩
    have hm := of_pair_mem (trans he hx)
    refine ⟨ξ, hm.1, x, hm.2, hx, hK, fun η hη y _ hy K' _ hK' ↦ ?_⟩
    rw [hK']
    exact h1 η hη y hy

/-- **The recipe finds a name if there is one in the intermediate model.** -/
theorem exists_recipe (hc : Catalogue M κ hκ Z B e) (hj : j ∈ M.carrier) (hjκ : j ⊆ κ)
    {N' : CTM.{u}} (h' : IsPatternModel M N' j hj (cutFilter H j)) (hK : K ∈ N'.carrier)
    (hKB : K ⊆ B) (hg : IsGood N Task j X K) : ∃ K', Recipe N H B e Task j X K' := by
  have hg' := h'.generic
  obtain ⟨x, hx, hxs, hev⟩ := exists_ev_eq hg' hc.hull.mem (h'.eq ▸ hK) hKB
  obtain ⟨ξ, hξ⟩ := hc.onto x hx fun z hz ↦ by
    obtain ⟨w, hw, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hxs hz)
    rw [patternForcing_P] at hr
    exact ZFSet.pair_mem_prod.mpr ⟨hw, ((partials_mono hκ hj hjκ).mp hr).1⟩
  have hgood : ∃ x, ZFSet.pair ξ x ∈ e ∧ IsGood N Task j X (ev (cutFilter H j) B x) :=
    ⟨x, hξ, hev.symm ▸ hg⟩
  clear hξ
  induction ξ using ZFSet.inductionOn with
  | h ξ ih =>
    by_cases h1 : ∃ η ∈ ξ, ∃ y, ZFSet.pair η y ∈ e ∧ IsGood N Task j X (ev (cutFilter H j) B y)
    · obtain ⟨η, hη, h1⟩ := h1
      exact ih η hη h1
    · obtain ⟨x, hx, hxg⟩ := hgood
      exact ⟨_, hxg, ξ, x, hx, rfl, fun η hη y hy h2 ↦ h1 ⟨η, hη, y, hy, h2⟩⟩

/-! ### The iteration -/

/-- **Stages at which the task can be done.** If the intermediate model at `j` contains a name for
an ultrafilter which does the task of the stage `j` and consists of names and conditions in `B`,
then the iterand at `j` is a poset of trees guided by an ultrafilter which does this task. -/
theorem exists_tree_of_mem (hc : Catalogue M κ hκ Z B e) {D : GuideData N.carrier}
    {F : Frame N.carrier} (hF : Follows D F (Recipe N H B e Task)) (hj : j ∈ M.carrier)
    (hjκ : j ⊆ κ) (hjD : j ∈ D.κ) (hjb : j ∉ D.b) {Q : ForcingPoset N.carrier}
    (hQ : D.IsStage j Q) {N' : CTM.{u}} (hN' : IsPatternModel M N' j hj (cutFilter H j))
    (hK : K ∈ N'.carrier) (hKB : K ⊆ B) (hKn : Frame.IsNice N.carrier Q.P K)
    (hKu : NamesUltrafilter Q K) (hKt : Task j (ZFSet.pair Q.P Q.le) K) :
    ∃ K, IsTreeName (Recipe N H B e Task) j Q K ∧ Task j (ZFSet.pair Q.P Q.le) K ∧
      (∀ x, D.Ent j x ↔ Entry N.carrier Q.P Q.le K x) ∧
        ∀ p x' x, D.Rel j p x' x ↔ EntryLe N.carrier Q.P Q.le K p x' x := by
  obtain ⟨K₁, hK₁⟩ := exists_recipe hc hj hjκ hN' hK hKB (N := N) (Task := Task)
    (X := ZFSet.pair Q.P Q.le)
    ⟨hKu.1, _, Q.P_mem, _, Q.le_mem, rfl, hKn, (ultraName_iff hKu.1).mpr hKu, hKt⟩
  rcases hF.high j hjD hjb Q hQ with ⟨K₂, hK₂, h3⟩ | ⟨hno, -⟩
  · obtain ⟨-, -, -, -, -, -, -, -, ht⟩ := hK₂.suitable.1
    exact ⟨K₂, hK₂, ht, h3⟩
  · obtain ⟨-, P, -, le, -, hX, h3, h4, -⟩ := hK₁.1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hX
    exact (hno _ ⟨(ultraName_iff hK₁.1.1).mp h4, h3, hK₁⟩).elim

/-- **The iteration with the first suitable ultrafilters** exists for all tasks which are given by a
definable relation. -/
theorem exists_recipe_iteration (h : IsPatternModel M N κ hκ H) (hc : Catalogue M κ hκ Z B e)
    (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ insert κ κ) (hb1 : b ⊆ {∅}) (hZ : HasCCC M.carrier Z)
    (hT : Definable3 N.carrier Task) :
    ∃ D : GuideData N.carrier, Follows D (genericFrame h hκo hb Z) (Recipe N H B e Task) ∧
      D.IsIteration := exists_iteration h hκo hb hb1 hZ (definable_recipe h hc hT)

/-- **Locality.** Let `σ` be a permutation in `M` of the stages which fixes the stages below `i`.
The iterations given by the recipe for a generic filter and for its image agree below `i` if the
tasks of the stages below `i` agree. -/
theorem recipe_agree (h : IsPatternModel M N κ hκ H) (hc : Catalogue M κ hκ Z B e)
    (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ insert κ κ) (hσ : IsPerm κ σ) (hσM : σ ∈ M.carrier)
    (hi : i ∈ insert κ κ) (hσi : ∀ a ∈ i, ZFSet.pair a a ∈ σ)
    (hT : ∀ j ∈ i, ∀ X K, Task j X K ↔ Task' j X K) {D D' : GuideData N.carrier}
    (hD : Follows D (genericFrame h hκo hb Z) (Recipe N H B e Task)) (hDi : D.IsIteration)
    (hD' : Follows D' (genericFrame (h.permute hσ hσM) hκo hb Z)
      (Recipe N (permute σ '' H) B e Task')) : GuideData.Agree D D' i := by
  have hio : ZFSet.IsOrdinal i := (ZFSet.mem_insert_iff.mp hi).elim (· ▸ hκo) hκo.mem
  refine agree_permute h hκo hb hσ hσM hi hσi (fun j hj X K ↦ recipe_congr ?_ (hT j hj))
    (fun j _ Q _ K K' hK hK' ↦ hK.suitable.unique hc hK'.suitable) hD hDi hD'
  have hji := hio.isTransitive _ hj
  ext t
  constructor
  · exact fun ⟨h1, h2⟩ ↦ ⟨(hσ.mem_image_iff h.generic hσi (h2.trans hji)).mpr h1, h2⟩
  · exact fun ⟨h1, h2⟩ ↦ ⟨(hσ.mem_image_iff h.generic hσi (h2.trans hji)).mp h1, h2⟩

end TopologyByExample.Forcing.EightModels

end
