/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Product
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Uncountable sets inside all good ideals: the poset

A condition is a pair `(x, S)` of countable sets. The set `x` consists of pairs `(I, a)` of a good
ideal and a countable ordinal, and its section at each ideal belongs to the ideal. The set `S`
consists of promises `(F, Y)`, where `F` is a finite set of good ideals and `Y` a family of
countable sets of such pairs, and the part of `x` over `F` has room in `Y`. Conditions are ordered
by inclusion of both parts.

* `insert_promise`: a promise in which the condition has room can be added.
* `exists_point`: a point above a given countable ordinal can be added at a given coordinate.

The poset for one ideal is due to Abraham and Todorčević.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {F I J Y x y z w a t p q r S T α : ZFSet.{u}}

/-! ### Conditions -/

variable (V) in
/-- The pairs of a good ideal and a countable ordinal. -/
@[expose] def points : ZFSet.{u} := ZFSet.prod (goods V) (aleph1In V)

variable (V) in
/-- The pairs of a finite set of good ideals and a family of countable sets of points. -/
@[expose] def promises : ZFSet.{u} :=
  ZFSet.prod (b3FinSubsetsIn V (goods V)) (powersetIn V (ctbl V (points V)))

variable (V) in
/-- The part of `x` over `F` has room in `Y`. -/
@[expose] def Holds (x F Y : ZFSet.{u}) : Prop :=
  Room (prodIdeal V F) Y (x ∩ ZFSet.prod F (aleph1In V))

theorem points_mem : points V ∈ V := prod_mem goods_mem aleph1In_mem

theorem promises_mem : promises V ∈ V :=
  prod_mem (b3FinSubsetsIn_mem goods_mem) (powersetIn_mem (ctbl_mem points_mem))

theorem pair_mem_promises : ZFSet.pair F Y ∈ promises V ↔
    (F ⊆ goods V ∧ Set.Finite {I | I ∈ F}) ∧ Y ∈ V ∧ Y ⊆ ctbl V (points V) := by
  rw [promises, ZFSet.pair_mem_prod, mem_finSubsetsIn_iff goods_mem,
    mem_powersetIn (ctbl_mem points_mem)]

theorem mem_of_finite (hF : F ⊆ goods V) (hf : Set.Finite {I | I ∈ F}) : F ∈ V :=
  trans (b3FinSubsetsIn_mem goods_mem) ((mem_finSubsetsIn_iff goods_mem).mpr ⟨hF, hf⟩)

/-- The product of a finite set of good ideals is a directed ideal. -/
theorem directed_of_goods (hF : F ⊆ goods V) (hf : Set.Finite {I | I ∈ F}) :
    IsDirectedIdeal V (ZFSet.prod F (aleph1In V)) (prodIdeal V F) :=
  isDirectedIdeal_prodIdeal (mem_of_finite hF hf) hf fun _ hI ↦ (mem_goods.mp (hF hI)).1

/-- The part of a set of points over a finite set of coordinates belongs to the product. -/
theorem inter_mem_prodIdeal (hF : F ∈ V) (hx : x ∈ V) (hc : IsCountableIn V x)
    (h : ∀ I ∈ F, Fits V x I) : x ∩ ZFSet.prod F (aleph1In V) ∈ prodIdeal V F := by
  have hs {y : ZFSet.{u}} : x ∩ y ⊆ x := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have hm := inter_mem hx (prod_mem hF (aleph1In_mem (M := V)))
  exact (mem_prodIdeal hF).mpr ⟨⟨hm, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
    isCountableIn_of_subset hm hx hs hc⟩, fun I hI ↦ (h I hI).mono hs⟩

/-- The bounded form of `Holds`. -/
@[expose] def HoldsForm (W C E F Y x : ZFSet.{u}) : Prop :=
  ∀ z ∈ C, (∀ b ∈ z, ∃ I ∈ F, ∃ a ∈ W, b = ZFSet.pair I a) →
    (∀ I ∈ F, ∃ s ∈ I, ∀ a ∈ W, ZFSet.pair I a ∈ z → a ∈ s) →
    ∃ y ∈ Y, (∀ I ∈ F, ∀ a ∈ W, ZFSet.pair I a ∈ x → ZFSet.pair I a ∈ y) ∧
      ∃ e ∈ E, ∀ b ∈ z, b ∈ y ∨ b ∈ e

theorem pureDelta0_holdsForm (w c e f y x : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    HoldsForm (ρ w) (ρ c) (ρ e) (ρ f) (ρ y) (ρ x)) :=
  (PureDelta0.ball c ((PureDelta0.ball 0 (.bex (f + 2) (.bex (w + 3) (.isPair 1 0 2)))).imp
    ((PureDelta0.ball (f + 1) (.bex 0 (.ball (w + 3)
      ((PureDelta0.pair_mem 2 0 3).imp (.mem 0 1))))).imp
    (PureDelta0.bex (y + 1) ((PureDelta0.ball (f + 2) (.ball (w + 3)
      ((PureDelta0.pair_mem 1 0 (x + 4)).imp (.pair_mem 1 0 2)))).and
      (PureDelta0.bex (e + 2) (.ball 2 ((PureDelta0.mem 0 2).or (.mem 0 1))))))))).of_iff
        fun _ ↦ Iff.rfl

theorem holdsForm_iff (hF : F ⊆ goods V) (hf : Set.Finite {I | I ∈ F}) :
    HoldsForm (aleph1In V) (ctbl V (points V)) (b3FinSubsetsIn V (points V)) F Y x ↔
      Holds V x F Y := by
  have hFV := mem_of_finite hF hf
  have hsub {z} (hz : z ⊆ ZFSet.prod F (aleph1In V)) : z ⊆ points V := fun b hb ↦ by
    obtain ⟨I, hI, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hz hb)
    exact ZFSet.pair_mem_prod.mpr ⟨hF hI, ha⟩
  have hx {y} : (∀ I ∈ F, ∀ a ∈ aleph1In V, ZFSet.pair I a ∈ x → ZFSet.pair I a ∈ y) ↔
      x ∩ ZFSet.prod F (aleph1In V) ⊆ y := by
    constructor
    · intro h b hb
      obtain ⟨hb, hb'⟩ := ZFSet.mem_inter.mp hb
      obtain ⟨I, hI, a, ha, rfl⟩ := ZFSet.mem_prod.mp hb'
      exact h I hI a ha hb
    · exact fun h I hI a ha hb ↦ h (ZFSet.mem_inter.mpr ⟨hb, ZFSet.pair_mem_prod.mpr ⟨hI, ha⟩⟩)
  constructor
  · intro h z hz
    obtain ⟨⟨hzV, hzs, hzc⟩, hfit⟩ := (mem_prodIdeal hFV).mp hz
    obtain ⟨y, hy, hxy, hzy⟩ := h z ((mem_ctbl points_mem).mpr ⟨hzV, hsub hzs, hzc⟩)
      (fun b hb ↦ ZFSet.mem_prod.mp (hzs hb)) hfit
    exact ⟨y, hy, hx.mp hxy, (almost_iff points_mem (hsub hzs)).mpr hzy⟩
  · intro h z hz hzs hfit
    obtain ⟨hzV, hzp, hzc⟩ := (mem_ctbl points_mem).mp hz
    obtain ⟨y, hy, hxy, hzy⟩ := h z ((mem_prodIdeal hFV).mpr
      ⟨⟨hzV, fun b hb ↦ ZFSet.mem_prod.mpr (hzs b hb), hzc⟩, hfit⟩)
    exact ⟨y, hy, hx.mpr hxy, (almost_iff points_mem hzp).mp hzy⟩

variable (V) in
/-- The conditions. -/
def idealConds : ZFSet.{u} :=
  ZFSet.pairSep (fun x S ↦ (∀ I ∈ goods V, Fits V x I) ∧
    ∀ F Y, ZFSet.pair F Y ∈ S → Holds V x F Y) (ctbl V (points V)) (ctbl V (promises V))

/-- The defining property of the conditions. -/
theorem mem_idealConds : ZFSet.pair x S ∈ idealConds V ↔
    (x ∈ V ∧ x ⊆ points V ∧ IsCountableIn V x) ∧
      (S ∈ V ∧ S ⊆ promises V ∧ IsCountableIn V S) ∧ (∀ I ∈ goods V, Fits V x I) ∧
        ∀ F Y, ZFSet.pair F Y ∈ S → Holds V x F Y := by
  rw [idealConds, pair_mem_sep, mem_ctbl points_mem, mem_ctbl promises_mem]

/-- A condition is a pair. -/
theorem exists_of_mem_idealConds (hp : p ∈ idealConds V) : ∃ x S, p = ZFSet.pair x S := by
  obtain ⟨x, -, S, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
  exact ⟨x, S, rfl⟩

/-- The set of conditions is in the model. -/
theorem idealConds_mem : idealConds V ∈ V := by
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ I ∈ ρ 2, ∃ s ∈ I, ∀ a ∈ ρ 3,
      ZFSet.pair I a ∈ ρ 0 → a ∈ s) ∧ ∀ t ∈ ρ 1, ∃ F Y, t = ZFSet.pair F Y ∧
        HoldsForm (ρ 3) (ρ 4) (ρ 5) F Y (ρ 0)) :=
    (PureDelta0.ball 2 (.bex 0 (.ball 5 ((PureDelta0.pair_mem 2 0 3).imp (.mem 0 1))))).and
      (.ball 1 (.bex_pair 0 (pureDelta0_holdsForm 6 7 8 1 0 3)))
  have hd : Definable2 V (fun x S ↦ (∀ I ∈ goods V, Fits V x I) ∧ ∀ t ∈ S, ∃ F Y,
      t = ZFSet.pair F Y ∧ HoldsForm (aleph1In V) (ctbl V (points V))
        (b3FinSubsetsIn V (points V)) F Y x) :=
    (hR.toDefinable2 (M := V) [goods V, aleph1In V, ctbl V (points V),
      b3FinSubsetsIn V (points V)] (by simp [goods_mem, aleph1In_mem, ctbl_mem points_mem,
        b3FinSubsetsIn_mem points_mem])).of_iff fun _ _ ↦ Iff.rfl
  have hm := pairSep_mem hd (ctbl_mem (points_mem (V := V))) (ctbl_mem (promises_mem (V := V)))
  convert hm using 1
  have key {x S} (hS : S ∈ ctbl V (promises V)) :
      (∀ F Y, ZFSet.pair F Y ∈ S → Holds V x F Y) ↔ ∀ t ∈ S, ∃ F Y, t = ZFSet.pair F Y ∧
        HoldsForm (aleph1In V) (ctbl V (points V)) (b3FinSubsetsIn V (points V)) F Y x := by
    have hs := ((mem_ctbl promises_mem).mp hS).2.1
    constructor
    · intro h t ht
      obtain ⟨F, -, Y, -, rfl⟩ := ZFSet.mem_prod.mp (hs ht)
      obtain ⟨hF, hf⟩ := (pair_mem_promises.mp (hs ht)).1
      exact ⟨F, Y, rfl, (holdsForm_iff hF hf).mpr (h F Y ht)⟩
    · intro h F Y ht
      obtain ⟨F', Y', he, h⟩ := h _ ht
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hF, hf⟩ := (pair_mem_promises.mp (hs ht)).1
      exact (holdsForm_iff hF hf).mp h
  ext p
  rw [idealConds, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
  refine exists_congr fun x ↦ and_congr_right fun _ ↦ exists_congr fun S ↦ and_congr_right
    fun hS ↦ and_congr_right fun _ ↦ and_congr Iff.rfl (key hS)

theorem one_mem_idealConds : ZFSet.pair ∅ ∅ ∈ idealConds V :=
  mem_idealConds.mpr ⟨⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩,
    ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩,
    fun _ hI ↦ ⟨∅, (mem_goods.mp hI).1.empty_mem, fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
    fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

variable (V) in
/-- The poset which adds, for all good ideals at the same time, an uncountable set all of whose
countable subsets belong to the ideal. -/
@[expose] def idealPoset : ForcingPoset V where
  P := idealConds V
  le := ZFSet.pairSep CondLe (idealConds V) (idealConds V)
  one := ZFSet.pair ∅ ∅
  P_mem := idealConds_mem
  le_mem := pairSep_mem ((pureDelta0_condLe 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    idealConds_mem idealConds_mem
  one_mem := trans idealConds_mem one_mem_idealConds
  one_mem_P := one_mem_idealConds
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ by
    obtain ⟨a, F, rfl⟩ := exists_of_mem_idealConds hp
    exact pair_mem_sep.mpr ⟨hp, hp, condLe_pair.mpr ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, -, h₁⟩ := pair_mem_sep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_sep.mp h'
    exact pair_mem_sep.mpr ⟨hp, hr, h₁.trans h₂⟩
  le_one := fun p hp ↦ by
    obtain ⟨a, F, rfl⟩ := exists_of_mem_idealConds hp
    exact pair_mem_sep.mpr ⟨hp, one_mem_idealConds,
      condLe_pair.mpr ⟨ZFSet.empty_subset _, ZFSet.empty_subset _⟩⟩

/-- The order of the poset is `CondLe` between conditions. -/
theorem idealPoset_le_iff :
    (idealPoset V).Le p q ↔ p ∈ idealConds V ∧ q ∈ idealConds V ∧ CondLe p q := pair_mem_sep

/-! ### Extending conditions -/

/-- A promise in which the condition has room can be added to the condition. -/
theorem insert_promise (hp : ZFSet.pair x S ∈ idealConds V) (ht : ZFSet.pair F Y ∈ promises V)
    (h : Holds V x F Y) : ZFSet.pair x (insert (ZFSet.pair F Y) S) ∈ idealConds V := by
  obtain ⟨hx, ⟨hS, hSs, hSc⟩, hfit, hr⟩ := mem_idealConds.mp hp
  have htV := trans promises_mem ht
  refine mem_idealConds.mpr ⟨hx, ⟨insert_mem htV hS, fun t hm ↦ ?_,
    isCountableIn_insert htV hS hSc⟩, hfit, fun F' Y' hm ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hm with rfl | hm
    exacts [ht, hSs hm]
  · rcases ZFSet.mem_insert_iff.mp hm with he | hm
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact hr F' Y' hm

/-- The point `a` cannot be added at the coordinate `I` because of the promise `t`. -/
private def Bad (V : Set ZFSet.{u}) [TransitiveModel V] (I x a t : ZFSet.{u}) : Prop :=
  ∃ F Y, t = ZFSet.pair F Y ∧ I ∈ F ∧ ∃ x' ∈ ctbl V (points V), (ZFSet.pair I a ∈ x' ∧ x ⊆ x' ∧
    ∀ b ∈ x', b ∈ x ∨ b = ZFSet.pair I a) ∧
      ¬ HoldsForm (aleph1In V) (ctbl V (points V)) (b3FinSubsetsIn V (points V)) F Y x'

private theorem definable2_bad (hI : I ∈ V) (hx : x ∈ V) : Definable2 V (Bad V I x) := by
  have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ F Y, ρ 1 = ZFSet.pair F Y ∧ ρ 2 ∈ F ∧
      ∃ x' ∈ ρ 5, (ZFSet.pair (ρ 2) (ρ 0) ∈ x' ∧ ρ 3 ⊆ x' ∧
        ∀ b ∈ x', b ∈ ρ 3 ∨ b = ZFSet.pair (ρ 2) (ρ 0)) ∧
          ¬ HoldsForm (ρ 4) (ρ 5) (ρ 6) F Y x') :=
    .bex_pair 1 ((PureDelta0.mem 4 1).and (.bex 7 (((PureDelta0.pair_mem 5 3 0).and
      ((PureDelta0.subset 6 0).and (.ball 0 ((PureDelta0.mem 0 7).or (.isPair 6 4 0))))).and
        (pureDelta0_holdsForm 7 8 9 2 1 0).not)))
  exact (hR.toDefinable2 (M := V) [I, x, aleph1In V, ctbl V (points V),
    b3FinSubsetsIn V (points V)] (by simp [hI, hx, aleph1In_mem, ctbl_mem points_mem,
      b3FinSubsetsIn_mem points_mem])).of_iff fun _ _ ↦ Iff.rfl

/-- Two countable ordinals lie below a third one. -/
private theorem exists_above {α β : ZFSet.{u}} (hα : α ∈ aleph1In V) (hβ : β ∈ aleph1In V) :
    ∃ γ ∈ aleph1In V, α ∈ γ ∧ β ∈ γ := by
  have hW := aleph1In_mem (M := V)
  have hαV := trans hW hα
  have hβV := trans hW hβ
  obtain ⟨γ, hγ, h⟩ := exists_bound_of_isCountableIn_aleph1 (M := V) (A := {α, β})
    (upair_mem hαV hβV) (fun x hx ↦ by
      rcases ZFSet.mem_pair.mp hx with rfl | rfl
      exacts [hα, hβ]) (isCountableIn_upair hαV hβV)
  exact ⟨γ, hγ, h α (ZFSet.mem_pair.mpr (.inl rfl)), h β (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- **Adding a point.** At each coordinate a condition can be extended by a point above a given
countable ordinal. -/
theorem exists_point (hp : ZFSet.pair x S ∈ idealConds V) (hI : I ∈ goods V)
    (hα : α ∈ aleph1In V) : ∃ a ∈ aleph1In V, α ∈ a ∧
      ZFSet.pair (insert (ZFSet.pair I a) x) S ∈ idealConds V := by
  have hW := aleph1In_mem (M := V)
  obtain ⟨⟨hx, hxs, hxc⟩, ⟨hS, hSs, hSc⟩, hfit, hr⟩ := mem_idealConds.mp hp
  have hIV := trans goods_mem hI
  obtain ⟨hId, hIg⟩ := mem_goods.mp hI
  have hpV {a} (ha : a ∈ aleph1In V) : ZFSet.pair I a ∈ V := pair_mem hIV (trans hW ha)
  have hins {a} (ha : a ∈ aleph1In V) : insert (ZFSet.pair I a) x ∈ V ∧
      insert (ZFSet.pair I a) x ⊆ points V ∧ IsCountableIn V (insert (ZFSet.pair I a) x) :=
    ⟨insert_mem (hpV ha) hx, fun b hb ↦ by
      rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
      exacts [ZFSet.pair_mem_prod.mpr ⟨hI, ha⟩, hxs hb], isCountableIn_insert (hpV ha) hx hxc⟩
  -- some point is not excluded by any promise
  have hex : ∃ a ∈ aleph1In V, α ∈ a ∧ ∀ F Y, ZFSet.pair F Y ∈ S → I ∈ F →
      Holds V (insert (ZFSet.pair I a) x) F Y := by
    by_contra hno
    push Not at hno
    let A := ZFSet.sep (α ∈ ·) (aleph1In V)
    have hAV : A ∈ V := by
      have hαV := trans hW hα
      exact sep_mem_of_definable (by zfdef) hW
    have hAu : IsCofinalAleph1In V A := fun γ hγ ↦ by
      obtain ⟨a, ha, h₁, h₂⟩ := exists_above hα hγ
      exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, h₁⟩, h₂⟩
    obtain ⟨t, ht, hu⟩ := hAu.exists_fibre hAV ZFSet.sep_subset hS hSc (definable2_bad hIV hx)
      fun a ha ↦ by
        obtain ⟨ha, hαa⟩ := ZFSet.mem_sep.mp ha
        obtain ⟨F, Y, ht, hIF, hn⟩ := hno a ha hαa
        obtain ⟨hF, hf⟩ := (pair_mem_promises.mp (hSs ht)).1
        exact ⟨_, ht, F, Y, rfl, hIF, _, (mem_ctbl points_mem).mpr (hins ha),
          ⟨ZFSet.mem_insert _ _, fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
            fun b hb ↦ (ZFSet.mem_insert_iff.mp hb).symm⟩, fun h ↦ hn ((holdsForm_iff hF hf).mp h)⟩
    have hBV := sep_mem_of_definable (M := V) (P := fun a ↦ Bad V I x a t) (by
      have hb := definable2_bad hIV hx
      have htV := trans hS ht
      zfdef [hb]) hAV
    obtain ⟨w, hw, hwB, hwi⟩ := hIg _ hBV (fun a ha ↦
      (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp ha).1).1) hu
    obtain ⟨F, -, Y, -, rfl⟩ := ZFSet.mem_prod.mp (hSs ht)
    obtain ⟨⟨hF, hf⟩, hY, -⟩ := pair_mem_promises.mp (hSs ht)
    have hFV := mem_of_finite hF hf
    obtain ⟨a₀, ha₀⟩ := hwi.nonempty
    have hIF : I ∈ F := by
      obtain ⟨F', Y', he, h, -⟩ := (ZFSet.mem_sep.mp (hwB ha₀)).2
      exact (ZFSet.pair_inj.mp he).1 ▸ h
    have hfin := (hr F Y ht).finite_bad (directed_of_goods hF hf) hY
      (inter_mem hx (prod_mem hFV hW)) (single_mem_prodIdeal hFV
        (fun J hJ ↦ (mem_goods.mp (hF hJ)).1) hIF hw)
    refine hwi (Set.Finite.of_finite_image (f := ZFSet.pair I) (hfin.subset ?_)
      fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).2)
    rintro _ ⟨a, ha, rfl⟩
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ha⟩, fun hroom ↦ ?_⟩
    obtain ⟨haA, F', Y', he, -, x', -, ⟨-, -, hx'⟩, hn⟩ := ZFSet.mem_sep.mp (hwB ha)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine hn ((holdsForm_iff hF hf).mpr (hroom.mono fun b hb ↦ ?_))
    obtain ⟨hb, hb'⟩ := ZFSet.mem_inter.mp hb
    rcases hx' b hb with h | rfl
    exacts [ZFSet.mem_insert_of_mem _ (ZFSet.mem_inter.mpr ⟨h, hb'⟩), ZFSet.mem_insert _ _]
  obtain ⟨a, ha, hαa, h⟩ := hex
  refine ⟨a, ha, hαa, mem_idealConds.mpr ⟨hins ha, ⟨hS, hSs, hSc⟩, fun J hJ ↦ ?_,
    fun F Y ht ↦ ?_⟩⟩
  · obtain ⟨s, hs, hsx⟩ := hfit J hJ
    have hJd := (mem_goods.mp hJ).1
    have ha1 : ({a} : ZFSet.{u}) ∈ J := hJd.finite _ ((mem_finSubsetsIn_iff hW).mpr
      ⟨fun b hb ↦ ZFSet.mem_singleton.mp hb ▸ ha, by simp⟩)
    refine ⟨_, hJd.union s hs _ ha1, fun b hb h ↦ ZFSet.mem_union.mpr ?_⟩
    rcases ZFSet.mem_insert_iff.mp h with h | h
    · exact .inr (ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp h).2)
    · exact .inl (hsx b hb h)
  · by_cases hIF : I ∈ F
    · exact h F Y ht hIF
    · refine (hr F Y ht).mono fun b hb ↦ ?_
      obtain ⟨hb, hb'⟩ := ZFSet.mem_inter.mp hb
      rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
      · exact (hIF (ZFSet.pair_mem_prod.mp hb').1).elim
      · exact ZFSet.mem_inter.mpr ⟨hb, hb'⟩

end TopologyByExample.Forcing.RandomTrees
