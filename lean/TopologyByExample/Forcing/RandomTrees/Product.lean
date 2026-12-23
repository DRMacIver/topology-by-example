/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Principle
public import TopologyByExample.Forcing.TreePoset.Poset
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Examples.NSVGammaNDefs

/-!
# Good ideals and their finite products

A directed ideal of countable subsets of `ω₁` is good if every uncountable set of the model has an
infinite subset in it. The good ideals of a transitive model form a set of the model. For a finite
set `F` of directed ideals on `ω₁`, the countable subsets of `F × ω₁` whose section at each `I ∈ F`
belongs to `I` form a directed ideal on `F × ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {F I J x y z w a S : ZFSet.{u}}

/-! ### Good ideals -/

/-- A directed ideal on `ω₁` with an infinite member inside each uncountable set. -/
@[expose] def IsGoodIdeal (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) : Prop :=
  IsDirectedIdeal V (aleph1In V) I ∧
    ∀ S ∈ V, S ⊆ aleph1In V → IsCofinalAleph1In V S → ∃ x ∈ I, x ⊆ S ∧ {a | a ∈ x}.Infinite

variable (V) in
/-- The set of all good ideals of the model. -/
def goods : ZFSet.{u} := ZFSet.sep (IsGoodIdeal V) (powersetIn V (ctbl V (aleph1In V)))

theorem mem_goods : I ∈ goods V ↔ IsGoodIdeal V I := by
  rw [goods, ZFSet.mem_sep, mem_powersetIn (ctbl_mem aleph1In_mem)]
  refine ⟨fun h ↦ h.2, fun h ↦ ⟨⟨h.1.mem, fun x hx ↦ ?_⟩, h⟩⟩
  exact (mem_ctbl aleph1In_mem).mpr ⟨trans h.1.mem hx, h.1.subset x hx, h.1.countable x hx⟩

/-- The bounded form of being a good ideal. -/
private def GoodForm (W C E PC PW I : ZFSet.{u}) : Prop :=
  (∀ e ∈ E, e ∈ I) ∧ (∀ x ∈ I, ∀ y ∈ C, y ⊆ x → y ∈ I) ∧
    (∀ x ∈ I, ∀ y ∈ I, ∃ z ∈ I, x ⊆ z ∧ y ⊆ z) ∧
    (∀ c ∈ PC, c ⊆ I → ∃ y ∈ I, ∀ x ∈ c, ∃ e ∈ E, ∀ a ∈ x, a ∈ y ∨ a ∈ e) ∧
    ∀ S ∈ PW, (∀ γ ∈ W, ∃ ξ ∈ S, γ ∈ ξ) → ∃ x ∈ I, x ⊆ S ∧ x ∉ E

private theorem pureDelta0_goodForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    GoodForm (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 0)) :=
  ((PureDelta0.ball 3 (PureDelta0.mem 0 1)).and
    ((PureDelta0.ball 0 (.ball 3 ((PureDelta0.subset 0 1).imp (.mem 0 2)))).and
    ((PureDelta0.ball 0 (.ball 1 (.bex 2 ((PureDelta0.subset 2 0).and (.subset 1 0))))).and
    ((PureDelta0.ball 4 ((PureDelta0.subset 0 1).imp (.bex 1 (.ball 1 (.bex 6 (.ball 1
      ((PureDelta0.mem 0 3).or (.mem 0 1)))))))).and
    (PureDelta0.ball 5 ((PureDelta0.ball 2 (.bex 1 (.mem 1 0))).imp
      (.bex 1 ((PureDelta0.subset 0 1).and (PureDelta0.mem 0 5).not)))))))).of_iff fun _ ↦ Iff.rfl

private theorem goodForm_iff (hI : I ∈ powersetIn V (ctbl V (aleph1In V))) :
    GoodForm (aleph1In V) (ctbl V (aleph1In V)) (b3FinSubsetsIn V (aleph1In V))
      (ctbl V (ctbl V (aleph1In V))) (powersetIn V (aleph1In V)) I ↔ IsGoodIdeal V I := by
  have hW := aleph1In_mem (M := V)
  have hC := ctbl_mem hW
  obtain ⟨hIV, hIC⟩ := (mem_powersetIn hC).mp hI
  have hm {x} (hx : x ∈ I) := (mem_ctbl hW).mp (hIC hx)
  constructor
  · rintro ⟨h₁, h₂, h₃, h₄, h₅⟩
    have hd : ∀ x ∈ I, ∀ y ∈ V, y ⊆ x → y ∈ I := fun x hx y hy hyx ↦ h₂ x hx y ((mem_ctbl hW).mpr
      ⟨hy, fun a ha ↦ (hm hx).2.1 (hyx ha), isCountableIn_of_subset hy (hm hx).1 hyx
        (hm hx).2.2⟩) hyx
    refine ⟨⟨hW, hIV, fun x hx ↦ (hm hx).2.1, fun x hx ↦ (hm hx).2.2, h₁, hd, fun x hx y hy ↦ ?_,
      fun c hc hcI hcc ↦ ?_⟩, fun S hS hSW hSu ↦ ?_⟩
    · obtain ⟨z, hz, hxz, hyz⟩ := h₃ x hx y hy
      exact hd z hz _ (union_mem (hm hx).1 (hm hy).1) fun a ha ↦
        (ZFSet.mem_union.mp ha).elim (fun h ↦ hxz h) fun h ↦ hyz h
    · obtain ⟨y, hy, h⟩ := h₄ c ((mem_ctbl hC).mpr ⟨hc, fun x hx ↦ hIC (hcI hx), hcc⟩) hcI
      exact ⟨y, hy, fun x hx ↦ (almost_iff hW (hm (hcI hx)).2.1).mpr (h x hx)⟩
    · obtain ⟨x, hx, hxS, hxf⟩ := h₅ S ((mem_powersetIn hW).mpr ⟨hS, hSW⟩) hSu
      exact ⟨x, hx, hxS, fun hf ↦ hxf ((mem_finSubsetsIn_iff hW).mpr ⟨(hm hx).2.1, hf⟩)⟩
  · rintro ⟨h, h₅⟩
    refine ⟨h.finite, fun x hx y hy hyx ↦ h.down x hx y (trans hC hy) hyx,
      fun x hx y hy ↦ ⟨_, h.union x hx y hy, fun a ha ↦ ZFSet.mem_union.mpr (.inl ha),
        fun a ha ↦ ZFSet.mem_union.mpr (.inr ha)⟩, fun c hc hcI ↦ ?_, fun S hS hSu ↦ ?_⟩
    · obtain ⟨hcV, -, hcc⟩ := (mem_ctbl hC).mp hc
      obtain ⟨y, hy, hb⟩ := h.directed c hcV hcI hcc
      exact ⟨y, hy, fun x hx ↦ (almost_iff hW (hm (hcI hx)).2.1).mp (hb x hx)⟩
    · obtain ⟨hS, hSW⟩ := (mem_powersetIn hW).mp hS
      obtain ⟨x, hx, hxS, hxi⟩ := h₅ S hS hSW hSu
      exact ⟨x, hx, hxS, fun hf ↦ hxi ((mem_finSubsetsIn_iff hW).mp hf).2⟩

/-- The set of good ideals is in the model. -/
theorem goods_mem : goods V ∈ V := by
  have hW := aleph1In_mem (M := V)
  have hC := ctbl_mem hW
  have h : goods V = ZFSet.sep (GoodForm (aleph1In V) (ctbl V (aleph1In V))
      (b3FinSubsetsIn V (aleph1In V)) (ctbl V (ctbl V (aleph1In V))) (powersetIn V (aleph1In V)))
      (powersetIn V (ctbl V (aleph1In V))) := ZFSet.ext fun I ↦ by
    rw [goods, ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right fun hI ↦ (goodForm_iff hI).symm
  rw [h]
  exact sep_mem_of_definable ((pureDelta0_goodForm.toDefinable1 (M := V) [aleph1In V,
    ctbl V (aleph1In V), b3FinSubsetsIn V (aleph1In V), ctbl V (ctbl V (aleph1In V)),
    powersetIn V (aleph1In V)] (by
      simp [hW, hC, ctbl_mem hC, b3FinSubsetsIn_mem hW, powersetIn_mem hW])).of_iff
        fun _ _ ↦ Iff.rfl) (powersetIn_mem hC)

/-! ### Finite products -/

variable (V) in
/-- The section of `z` at `I` is contained in a member of `I`. -/
@[expose] def Fits (z I : ZFSet.{u}) : Prop :=
  ∃ s ∈ I, ∀ a ∈ aleph1In V, ZFSet.pair I a ∈ z → a ∈ s

theorem Fits.mono (h : Fits V z I) (hy : y ⊆ z) : Fits V y I := by
  obtain ⟨s, hs, h⟩ := h
  exact ⟨s, hs, fun a ha hz ↦ h a ha (hy hz)⟩

theorem IsDirectedIdeal.empty_mem (h : IsDirectedIdeal V x I) : ∅ ∈ I :=
  h.finite _ ((mem_finSubsetsIn_iff h.base_mem).mpr ⟨ZFSet.empty_subset _, by simp⟩)

variable (V) in
/-- The countable subsets of `F × ω₁` whose section at each `I ∈ F` belongs to `I`. -/
def prodIdeal (F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∀ I ∈ F, Fits V z I) (ctbl V (ZFSet.prod F (aleph1In V)))

theorem mem_prodIdeal (hF : F ∈ V) : z ∈ prodIdeal V F ↔ (z ∈ V ∧
    z ⊆ ZFSet.prod F (aleph1In V) ∧ IsCountableIn V z) ∧ ∀ I ∈ F, Fits V z I := by
  rw [prodIdeal, ZFSet.mem_sep, mem_ctbl (prod_mem hF aleph1In_mem)]

theorem prodIdeal_mem (hF : F ∈ V) : prodIdeal V F ∈ V := by
  have hW := aleph1In_mem (M := V)
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ I ∈ ρ 1, ∃ s ∈ I, ∀ a ∈ ρ 2,
      ZFSet.pair I a ∈ ρ 0 → a ∈ s) :=
    .ball 1 (.bex 0 (.ball 4 ((PureDelta0.pair_mem 2 0 3).imp (.mem 0 1))))
  exact sep_mem_of_definable ((hR.toDefinable1 (M := V) [F, aleph1In V] (by
    simp [hF, hW])).of_iff fun _ _ ↦ Iff.rfl) (ctbl_mem (prod_mem hF hW))

/-- Finitely many countable sets are the sections of one countable set. -/
theorem exists_glue (hF : F ∈ V) (hf : Set.Finite {I | I ∈ F}) {g : ZFSet.{u} → ZFSet.{u}}
    (hg : ∀ I ∈ F, g I ∈ V ∧ g I ⊆ aleph1In V ∧ IsCountableIn V (g I)) :
    ∃ y ∈ V, y ⊆ ZFSet.prod F (aleph1In V) ∧ IsCountableIn V y ∧
      ∀ I a, ZFSet.pair I a ∈ y ↔ I ∈ F ∧ a ∈ g I := by
  obtain ⟨C, hC, hCf, hCm⟩ := CohenSymmetry.realise_finite (M := V)
    (hf.image fun I ↦ ZFSet.prod {I} (g I)) (by
      rintro _ ⟨I, hI, rfl⟩
      exact prod_mem (singleton_mem (trans hF hI)) (hg I hI).1)
  have hm (I a) : ZFSet.pair I a ∈ ZFSet.sUnion C ↔ I ∈ F ∧ a ∈ g I := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨_, hz, h⟩
      obtain ⟨J, hJ, rfl⟩ := (hCm _).mp hz
      obtain ⟨h₁, h₂⟩ := ZFSet.pair_mem_prod.mp h
      obtain rfl := ZFSet.mem_singleton.mp h₁
      exact ⟨hJ, h₂⟩
    · rintro ⟨hI, ha⟩
      exact ⟨_, (hCm _).mpr ⟨I, hI, rfl⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ha⟩⟩
  refine ⟨_, sUnion_mem hC, fun b hb ↦ ?_, isCountableIn_sUnion_of_isCountableIn hC
    (isCountableIn_of_isFiniteIn hC hCf) fun z hz ↦ ?_, hm⟩
  · obtain ⟨z, hz, h⟩ := ZFSet.mem_sUnion.mp hb
    obtain ⟨J, hJ, rfl⟩ := (hCm _).mp hz
    obtain ⟨I, hI, a, ha, rfl⟩ := ZFSet.mem_prod.mp h
    obtain rfl := ZFSet.mem_singleton.mp hI
    exact ZFSet.pair_mem_prod.mpr ⟨hJ, (hg _ hJ).2.1 ha⟩
  · obtain ⟨J, hJ, rfl⟩ := (hCm _).mp hz
    have hs := singleton_mem (trans hF hJ)
    exact isCountableIn_prod hs (hg J hJ).1 (isCountableIn_singleton (trans hF hJ)) (hg J hJ).2.2

/-- **Finite products.** The product of finitely many directed ideals on `ω₁` is a directed
ideal. -/
theorem isDirectedIdeal_prodIdeal (hF : F ∈ V) (hf : Set.Finite {I | I ∈ F})
    (hI : ∀ I ∈ F, IsDirectedIdeal V (aleph1In V) I) :
    IsDirectedIdeal V (ZFSet.prod F (aleph1In V)) (prodIdeal V F) := by
  have hW := aleph1In_mem (M := V)
  have hX := prod_mem hF hW
  refine ⟨hX, prodIdeal_mem hF, fun x hx ↦ ((mem_prodIdeal hF).mp hx).1.2.1,
    fun x hx ↦ ((mem_prodIdeal hF).mp hx).1.2.2, fun e he ↦ ?_, fun x hx y hy hyx ↦ ?_,
    fun x hx y hy ↦ ?_, fun C hC hCI hCc ↦ ?_⟩
  · have heV := trans (b3FinSubsetsIn_mem hX) he
    obtain ⟨hes, hef⟩ := (mem_finSubsetsIn_iff hX).mp he
    refine (mem_prodIdeal hF).mpr ⟨⟨heV, hes, CccPrecaliber.isCountableIn_of_finite heV hef⟩,
      fun I hIF ↦ ⟨ZFSet.sep (fun a ↦ ZFSet.pair I a ∈ e) (aleph1In V), (hI I hIF).finite _
        ((mem_finSubsetsIn_iff hW).mpr ⟨ZFSet.sep_subset, ?_⟩),
        fun a ha h ↦ ZFSet.mem_sep.mpr ⟨ha, h⟩⟩⟩
    exact Set.Finite.of_finite_image (f := ZFSet.pair I) (hef.subset (by
      rintro _ ⟨a, ha, rfl⟩
      exact (ZFSet.mem_sep.mp ha).2)) fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).2
  · obtain ⟨⟨hxV, hxs, hxc⟩, h⟩ := (mem_prodIdeal hF).mp hx
    exact (mem_prodIdeal hF).mpr ⟨⟨hy, fun a ha ↦ hxs (hyx ha),
      isCountableIn_of_subset hy hxV hyx hxc⟩, fun I hI ↦ (h I hI).mono hyx⟩
  · obtain ⟨⟨hxV, hxs, hxc⟩, h⟩ := (mem_prodIdeal hF).mp hx
    obtain ⟨⟨hyV, hys, hyc⟩, h'⟩ := (mem_prodIdeal hF).mp hy
    refine (mem_prodIdeal hF).mpr ⟨⟨union_mem hxV hyV, fun a ha ↦ (ZFSet.mem_union.mp ha).elim
      (fun h ↦ hxs h) fun h ↦ hys h, isCountableIn_union hxV hyV hxc hyc⟩, fun I hIF ↦ ?_⟩
    obtain ⟨s, hs, h⟩ := h I hIF
    obtain ⟨t, ht, h'⟩ := h' I hIF
    exact ⟨_, (hI I hIF).union s hs t ht, fun a ha hz ↦ ZFSet.mem_union.mpr
      ((ZFSet.mem_union.mp hz).imp (h a ha) (h' a ha))⟩
  · -- the sections of the members of `C` at one ideal have a bound
    have key (I) (hIF : I ∈ F) : ∃ y ∈ I, ∀ x ∈ C, Almost
        (ZFSet.sep (fun a ↦ ZFSet.pair I a ∈ x) (aleph1In V)) y := by
      have hIV := trans hF hIF
      let R (s x : ZFSet.{u}) := ∀ a ∈ aleph1In V, a ∈ s ↔ ZFSet.pair I a ∈ x
      have hR : Definable2 V R := by zfdef
      let D := ZFSet.sep (fun s ↦ ∃ x ∈ C, R s x) I
      have hD : D ∈ V := sep_mem_of_definable (by zfdef [hR]) hIV
      have hDs {s} (hs : s ∈ D) : s ⊆ aleph1In V := (hI I hIF).subset s (ZFSet.mem_sep.mp hs).1
      have hDc : IsCountableIn V D := by
        obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hD hC hR
          fun s hs ↦ (ZFSet.mem_sep.mp hs).2
        refine isCountableIn_of_hasInjectionIn hD hC ⟨g, hg, hgf, fun s hs t ht x _ h h' ↦ ?_⟩ hCc
        have h₁ := apply_eq_of_mem (isFunction_of_isFunc hgf) h ▸ hgs s hs
        have h₂ := apply_eq_of_mem (isFunction_of_isFunc hgf) h' ▸ hgs t ht
        exact ZFSet.ext fun a ↦ ⟨fun ha ↦ (h₂ a (hDs hs ha)).mpr ((h₁ a (hDs hs ha)).mp ha),
          fun ha ↦ (h₁ a (hDs ht ha)).mpr ((h₂ a (hDs ht ha)).mp ha)⟩
      obtain ⟨y, hy, hb⟩ := (hI I hIF).directed D hD ZFSet.sep_subset hDc
      refine ⟨y, hy, fun x hx ↦ hb _ (ZFSet.mem_sep.mpr ⟨?_, x, hx, fun a ha ↦ ?_⟩)⟩
      · obtain ⟨s, hs, h⟩ := ((mem_prodIdeal hF).mp (hCI hx)).2 I hIF
        have hxV := trans hC hx
        exact (hI I hIF).down s hs _ (sep_mem_of_definable (by zfdef) hW) fun a ha ↦
          h a (ZFSet.mem_sep.mp ha).1 (ZFSet.mem_sep.mp ha).2
      · rw [ZFSet.mem_sep, and_iff_right ha]
    choose! g hgI hg using key
    obtain ⟨y, hy, hys, hyc, hym⟩ := exists_glue hF hf (g := g) fun I hIF ↦
      ⟨trans (trans hF hIF) (hgI I hIF), (hI I hIF).subset _ (hgI I hIF),
        (hI I hIF).countable _ (hgI I hIF)⟩
    refine ⟨y, (mem_prodIdeal hF).mpr ⟨⟨hy, hys, hyc⟩, fun I hIF ↦ ⟨g I, hgI I hIF,
      fun a _ h ↦ ((hym I a).mp h).2⟩⟩, fun x hx ↦ ?_⟩
    refine (hf.biUnion (t := fun I ↦ ZFSet.pair I '' {a | a ∈ ZFSet.sep
      (fun a ↦ ZFSet.pair I a ∈ x) (aleph1In V) ∧ a ∉ g I}) fun I hIF ↦
        (hg I hIF x hx).image _).subset ?_
    rintro b ⟨hb, hby⟩
    obtain ⟨I, hIF, a, ha, rfl⟩ := ZFSet.mem_prod.mp (((mem_prodIdeal hF).mp (hCI hx)).1.2.1 hb)
    exact Set.mem_biUnion (show I ∈ {I | I ∈ F} from hIF) ⟨a, ⟨ZFSet.mem_sep.mpr ⟨ha, hb⟩,
      fun h ↦ hby ((hym I a).mpr ⟨hIF, h⟩)⟩, rfl⟩

/-- A member of one ideal, placed at its coordinate, belongs to the product. -/
theorem single_mem_prodIdeal (hF : F ∈ V) (hI : ∀ I ∈ F, IsDirectedIdeal V (aleph1In V) I)
    (hIF : I ∈ F) (hw : w ∈ I) : ZFSet.prod {I} w ∈ prodIdeal V F := by
  have hIV := trans hF hIF
  refine (mem_prodIdeal hF).mpr ⟨⟨prod_mem (singleton_mem hIV) (trans hIV hw), fun b hb ↦ ?_,
    isCountableIn_prod (singleton_mem hIV) (trans hIV hw) (isCountableIn_singleton hIV)
      ((hI I hIF).countable w hw)⟩, fun J hJ ↦ ?_⟩
  · obtain ⟨J, hJ, a, ha, rfl⟩ := ZFSet.mem_prod.mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mp hJ ▸ hIF, (hI I hIF).subset w hw ha⟩
  · by_cases h : J = I
    · subst h
      exact ⟨w, hw, fun a _ h ↦ (ZFSet.pair_mem_prod.mp h).2⟩
    · exact ⟨∅, (hI J hJ).empty_mem, fun a _ h' ↦
        (h (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h').1)).elim⟩

end TopologyByExample.Forcing.RandomTrees
