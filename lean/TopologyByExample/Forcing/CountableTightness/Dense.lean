/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Model
public import TopologyByExample.Forcing.CountableTightness.Poset
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.TreePoset.Params

/-!
# Meeting dense sets with new points in a box

Let `p` be a condition, `D` a dense set, `v` a finite set of indices and `y` a countable ordinal.
Then there is a countable ordinal `a` such that each box on `v` which meets the closed sets with
some number `z` above `a` contains all new points of a condition of `D` below `p`, at the indices
in `v`, and these points belong to the closed sets with number `y`.

Otherwise the boxes for which this fails form a promise. We add it to `p`, and demand that new
points with indices in `v` belong to the closed sets with number `y`. A condition of `D` below the
result keeps the promise, so its new points are contained in one of these boxes.

For a countable elementary submodel which contains `p`, `D`, `v` and `y`, the ordinal `a` and, for
boxes in the submodel, the condition can be found in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit PartitionTight
open FarRelationRows (sup ht pro sup_mem ht_mem pro_mem definable_sup mem_fst fst_pair)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {D K a b f p q r t v y z θ Φ : ZFSet.{u}}

/-- The new points of `q` over `p` belong to the box `b`, and to the closed sets with number `y` at
the indices in `v`. -/
@[expose] def Catches (V : Set ZFSet.{u}) [TransitiveModel V] (X U A v y p b q : ZFSet.{u}) :
    Prop :=
  Within V X U (sup q) (sup p) b ∧ ∀ i ∈ v, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ sup q →
    ZFSet.pair i x ∉ sup p → At A i y x

namespace Spaces

variable (S : Spaces V X U A)

include S

omit S in
/-- The second and the third component of a condition can be enlarged. -/
theorem enlarge (hp : p ∈ conds V X U A) (ht' : t ∈ ctbl V (cells V X)) (hs : ht p ⊆ t)
    (hΦ : Φ ∈ ctbl V (proms V X U A)) (hs' : pro p ⊆ Φ) :
    cond X U A (sup p) t Φ ∈ conds V X U A ∧ CondLe V X U A (cond X U A (sup p) t Φ) p := by
  obtain ⟨h1, -, -, h4⟩ := mem_conds hp
  refine ⟨mk_mem.mpr ⟨h1, ht', hΦ, h4⟩, by rw [sup_mk], by rwa [ht_mk], ?_, fun f hf ↦ ?_⟩
  · rw [sup_mk]
    exact .of_eq
  · rw [sup_mk, pro_mk, restr_self]
    exact hs' hf

/-- **Dense sets.** Late boxes on a finite set of indices contain the new points of some extension
in a given dense set. -/
theorem exists_bound (hp : p ∈ conds V X U A) (hDV : D ∈ V)
    (hd : ∀ q ∈ conds V X U A, ∃ r ∈ D, r ∈ conds V X U A ∧ CondLe V X U A r q)
    (hv : v ∈ b3FinSubsetsIn V X) (hy : y ∈ aleph1In V) :
    ∃ a ∈ aleph1In V, ∀ z ∈ aleph1In V, a ∈ z → ∀ b ∈ boxes V X,
      ZFSet.IsFunc v (aleph1In V) b → Meets V X U A z b →
        ∃ q ∈ D, CondLe V X U A q p ∧ Catches V X U A v y p b q := by
  by_contra! hno
  have h1 := aleph1In_mem (M := V)
  have hX := S.index_mem
  have hA := S.closed_mem
  have hB := boxes_mem (V := V) hX
  have hC := cells_mem (V := V) hX
  have hvV := trans (b3FinSubsetsIn_mem hX) hv
  obtain ⟨hvX, hvf⟩ := (mem_finSubsetsIn_iff hX).mp hv
  have hyV := trans h1 hy
  have hpV := trans S.conds_mem hp
  obtain ⟨-, hc2, hc3, -⟩ := mem_conds hp
  obtain ⟨hc4, hc5, hc6⟩ := (mem_ctbl hC).mp hc2
  obtain ⟨hc7, hc8, hc9⟩ := (mem_ctbl S.proms_mem).mp hc3
  -- the boxes for which the statement fails
  let f := ZFSet.pairSep (fun z b ↦ ZFSet.IsFunc v (aleph1In V) b ∧ Meets V X U A z b ∧
    ∀ q ∈ D, CondLe V X U A q p → ¬ Catches V X U A v y p b q) (aleph1In V)
      (boxes V X)
  have hf : f ∈ V := pairSep_mem (by
    unfold Catches At
    zfdef [S.definable_meets, S.definable_condLe, S.definable_within, definable_sup]
    all_goals exact fun _ ↦ sup_mem) h1 hB
  have hfm {z b} : ZFSet.pair z b ∈ f ↔ _ := pair_mem_sep
  have hfp : f ∈ proms V X U A := by
    refine (mem_proms hX).mpr ⟨hf, fun e he ↦ ?_, ⟨v, hv, fun z _ b _ h ↦ ?_⟩, fun a ha ↦ ?_⟩
    · obtain ⟨z, hz, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp he
      exact ZFSet.pair_mem_prod.mpr ⟨hz, hb⟩
    · exact ⟨(hfm.mp h).2.2.1, (hfm.mp h).2.2.2.1⟩
    · obtain ⟨z, hz, haz, b, hb, h2, h3, h4⟩ := hno a ha
      exact ⟨z, hz, b, hb, hfm.mpr ⟨hz, hb, h2, h3, h4⟩, trivial, haz⟩
  -- the condition with the new promise
  have hvy : ZFSet.prod v {y} ∈ V := prod_mem hvV (singleton_mem hyV)
  have hT : ht p ∪ ZFSet.prod v {y} ∈ ctbl V (cells V X) := by
    refine (mem_ctbl hC).mpr ⟨union_mem hc4 hvy, fun e he ↦ ?_, isCountableIn_union hc4 hvy
      hc6 (isCountableIn_prod hvV (singleton_mem hyV)
        (isCountableIn_of_isFiniteIn hvV
          (CohenSymmetry.finite_in hvV hvf)) (isCountableIn_singleton hyV))⟩
    rcases ZFSet.mem_union.mp he with he | he
    · exact hc5 he
    · obtain ⟨i, hi, y', hy', rfl⟩ := ZFSet.mem_prod.mp he
      obtain rfl := ZFSet.mem_singleton.mp hy'
      exact ZFSet.pair_mem_prod.mpr ⟨hvX hi, hy⟩
  have hF : insert f (pro p) ∈ ctbl V (proms V X U A) := by
    refine (mem_ctbl S.proms_mem).mpr ⟨insert_mem hf hc7, fun g hg ↦ ?_,
      isCountableIn_insert hf hc7 hc9⟩
    rcases ZFSet.mem_insert_iff.mp hg with rfl | hg
    exacts [hfp, hc8 hg]
  obtain ⟨hp', hle⟩ := enlarge hp hT (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hF
    fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  obtain ⟨q, hqD, hq, hqp⟩ := hd _ hp'
  -- it keeps the promise, so its new points are in one of the boxes
  have hk := hqp.2.2.2 f (by rw [pro_mk]; exact ZFSet.mem_insert _ _)
  have hw := hqp.2.2.1
  rw [sup_mk] at hk hw
  rw [ht_mk] at hw
  obtain ⟨-, -, -, hoft⟩ := (mem_proms hX).mp
    (((mem_ctbl S.proms_mem).mp (mem_conds hq).2.2.1).2.1 hk)
  obtain ⟨z, -, b, -, hzb, -, -⟩ := hoft ∅ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨hzb, hb⟩ := pair_mem_restr.mp hzb
  exact (hfm.mp hzb).2.2.2.2 q hqD (hqp.trans hle) ⟨hb, fun i hi x hx h h' ↦
    hw i (hvX hi) x hx h h' y hy (ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr
      ⟨hi, ZFSet.mem_singleton.mpr rfl⟩)))⟩

/-! ### Elementary submodels -/

omit S in
/-- The parameters and the components of a condition belong to each elementary submodel containing
the condition. -/
theorem pars_mem_model (hK : Model V θ K) (hp : p ∈ conds V X U A) (hpK : p ∈ K) :
    (X ∈ K ∧ U ∈ K ∧ A ∈ K) ∧ pars X U A ∈ K ∧ sup p ∈ K ∧ ht p ∈ K ∧ pro p ∈ K := by
  rw [eq_mk hp] at hpK
  obtain ⟨h1, h2⟩ := hK.unpair hpK
  obtain ⟨h3, h4⟩ := hK.unpair h2
  obtain ⟨h5, h6⟩ := hK.unpair h4
  obtain ⟨h7, h8⟩ := hK.unpair h1
  obtain ⟨h9, h10⟩ := hK.unpair h8
  exact ⟨⟨h3, h5, h6⟩, h2, h7, h9, h10⟩

/-- The pairs `(q, c)` such that `q` belongs to `D` and `c` is a point of `q` with its index. -/
private def points (V : Set ZFSet.{u}) [TransitiveModel V] (X D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ q c, z = ZFSet.pair q c ∧ ∃ a b, q = ZFSet.pair a b ∧
    ∃ s t, a = ZFSet.pair s t ∧ c ∈ s) (ZFSet.prod D (cells V X))

omit S in
private theorem mem_points {c : ZFSet.{u}} (hD : D ⊆ conds V X U A) (hX : X ∈ V) (hq : q ∈ D) :
    ZFSet.pair q c ∈ points V X D ↔ c ∈ sup q := by
  rw [points, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_iff_right hq]
  constructor
  · rintro ⟨-, _, _, h, _, _, rfl, _, _, rfl, hc⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    simpa [sup] using hc
  · intro h
    refine ⟨((mem_ctbl (cells_mem hX)).mp (mem_conds (hD hq)).1).2.1 h, _, _, rfl, ?_⟩
    rw [eq_mk (hD hq)]
    exact ⟨_, _, rfl, _, _, rfl, h⟩

omit S in
private theorem points_mem_model (hK : Model V θ K) (hD : D ∈ K) (hX : X ∈ K) :
    points V X D ∈ K :=
  hK.sep (model_prod_mem hK hD (model_prod_mem hK hX (hK.aleph1 hD)))
    (R := fun ρ ↦ ∃ q c, ρ 0 = ZFSet.pair q c ∧ ∃ a b, q = ZFSet.pair a b ∧
      ∃ s t, a = ZFSet.pair s t ∧ c ∈ s)
    (.bex_pair 0 (.bex_pair 1 (.bex_pair 1 (PureDelta0.mem 4 1)))) [] (by simp) fun _ _ ↦ Iff.rfl

omit S in
/-- A bounded form of being a box on `v`. -/
theorem isFunc_iff (hb : b ⊆ cells V X) :
    ZFSet.IsFunc v (aleph1In V) b ↔
      (∀ i ∈ X, ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b → i ∈ v) ∧
        ∀ i ∈ v, ∃ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b ∧
          ∀ β ∈ aleph1In V, ZFSet.pair i β ∈ b → β = γ := by
  constructor
  · refine fun h ↦ ⟨fun i _ γ _ hi ↦ (ZFSet.pair_mem_prod.mp (h.1 hi)).1, fun i hi ↦ ?_⟩
    obtain ⟨γ, hγ, hu⟩ := h.2 i hi
    exact ⟨γ, (ZFSet.pair_mem_prod.mp (h.1 hγ)).2, hγ, fun β _ hβ ↦ hu β hβ⟩
  · rintro ⟨h, h'⟩
    refine ⟨fun e he ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨i, hi, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp (hb he)
      exact ZFSet.pair_mem_prod.mpr ⟨h i hi γ hγ he, hγ⟩
    · obtain ⟨γ, -, hγ, hu⟩ := h' i hi
      exact ⟨γ, hγ, fun β hβ ↦ hu β (ZFSet.pair_mem_prod.mp (hb hβ)).2 hβ⟩

/-- **Dense sets of a submodel.** The bounds are given by a relation in the submodel. For
boxes in the submodel the extension can be found in the submodel. -/
theorem exists_bound_model (hK : Model V θ K) (hL : S.poset.le ∈ K) (hp : p ∈ conds V X U A)
    (hpK : p ∈ K) (hDK : D ∈ K) (hDs : D ⊆ conds V X U A)
    (hd : ∀ q ∈ conds V X U A, ∃ r ∈ D, CondLe V X U A r q) (hv : v ∈ b3FinSubsetsIn V X)
    (hvK : v ∈ K) :
    ∃ B ∈ K, (∀ y ∈ aleph1In V, ∃ a ∈ aleph1In V, ZFSet.pair y a ∈ B) ∧
      ∀ y ∈ aleph1In V, y ∈ K → ∀ a, ZFSet.pair y a ∈ B → ∀ z ∈ aleph1In V, a ∈ z →
        ∀ b ∈ boxes V X, b ∈ K → ZFSet.IsFunc v (aleph1In V) b → Meets V X U A z b →
          ∃ q ∈ D, q ∈ K ∧ CondLe V X U A q p ∧ Catches V X U A v y p b q := by
  obtain ⟨⟨hX, hU, hA⟩, -, hs, -, -⟩ := pars_mem_model hK hp hpK
  have h1 := hK.aleph1 hpK
  have hne : ∃ x, x ∈ K := ⟨p, hpK⟩
  have hXV := S.index_mem
  have hB : boxes V X ∈ K := model_finSubsets_mem hK (model_prod_mem hK hX h1)
  have hE := points_mem_model hK hDK hX
  set E := points V X D with hEd
  let R₁ (y q b : ZFSet.{u}) : Prop := ZFSet.pair q p ∈ S.poset.le ∧
    (∀ i ∈ X, ∀ x ∈ aleph1In V, ZFSet.pair q (ZFSet.pair i x) ∈ E → ZFSet.pair i x ∉ sup p →
      ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b → ZFSet.pair i (ZFSet.pair γ x) ∈ U) ∧
    ∀ i ∈ v, ∀ x ∈ aleph1In V, ZFSet.pair q (ZFSet.pair i x) ∈ E → ZFSet.pair i x ∉ sup p →
      ZFSet.pair i (ZFSet.pair y x) ∈ A
  let R₂ (z b : ZFSet.{u}) : Prop := ((∀ i ∈ X, ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b → i ∈ v) ∧
      ∀ i ∈ v, ∃ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b ∧
        ∀ β ∈ aleph1In V, ZFSet.pair i β ∈ b → β = γ) ∧
    ∀ i ∈ X, ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b → ∃ x ∈ aleph1In V,
      ZFSet.pair i (ZFSet.pair z x) ∈ A ∧ ZFSet.pair i (ZFSet.pair γ x) ∈ U
  have hR₁ {y q b} (hq : q ∈ D) : R₁ y q b ↔
      CondLe V X U A q p ∧ Catches V X U A v y p b q := by
    have he {c} : ZFSet.pair q c ∈ E ↔ c ∈ sup q := mem_points hDs hXV hq
    simp only [R₁, he]
    exact and_congr (S.le_iff.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hDs hq, hp, h⟩⟩) Iff.rfl
  have hR₂ {z b} (hb : b ∈ boxes V X) :
      R₂ z b ↔ ZFSet.IsFunc v (aleph1In V) b ∧ Meets V X U A z b :=
    and_congr (isFunc_iff ((mem_boxes hXV).mp hb).1).symm Iff.rfl
  let R (e : ZFSet.{u}) : Prop := ∃ y ∈ aleph1In V, ∃ a ∈ aleph1In V, e = ZFSet.pair y a ∧
    ∀ z ∈ aleph1In V, a ∈ z → ∀ b ∈ boxes V X, R₂ z b → ∃ q ∈ D, R₁ y q b
  refine ⟨_, sep_mem_model hK (model_prod_mem hK h1 h1) (R := R) (by unfold R R₁ R₂; bdef hne),
    fun y hy ↦ ?_, fun y hy hyK a hya z hz haz b hb hbK h2 h3 ↦ ?_⟩
  · obtain ⟨a, ha, h⟩ := S.exists_bound hp (hK.trans hDK)
      (fun q hq ↦ let ⟨r, hr, h⟩ := hd q hq; ⟨r, hr, hDs hr, h⟩) hv hy
    refine ⟨a, ha, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, ha⟩, y, hy, a, ha, rfl,
      fun z hz haz b hb hR ↦ ?_⟩⟩
    obtain ⟨h2, h3⟩ := (hR₂ hb).mp hR
    obtain ⟨q, hq, h4⟩ := h z hz haz b hb h2 h3
    exact ⟨q, hq, (hR₁ hq).mpr h4⟩
  · obtain ⟨-, y', -, a', -, he, h'⟩ := ZFSet.mem_sep.mp hya
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨q, hq, h4⟩ := h' z hz haz b hb ((hR₂ hb).mpr ⟨h2, h3⟩)
    obtain ⟨q', hqK, hq'⟩ := hK.pick (sep_mem_model hK hDK (R := fun q ↦ R₁ y q b)
      (by unfold R₁; bdef hne)) ⟨q, ZFSet.mem_sep.mpr ⟨hq, h4⟩⟩
    obtain ⟨hq', h4⟩ := ZFSet.mem_sep.mp hq'
    exact ⟨q', hq', hqK, (hR₁ hq').mp h4⟩

end Spaces

end TopologyByExample.Forcing.SpacePromise
