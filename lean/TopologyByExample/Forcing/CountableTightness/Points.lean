/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.CountableTightness.Poset
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Definability.Choice

/-!
# Adding points to a condition

The family of spaces is *safe* if for every promise `f` on `v` there is a countable ordinal `a` such
that each point of the product over `v` of the closed sets with number `a` belongs to uncountably
many of the boxes in `f`.

Let the family be safe, let `p` be a condition and let `u` be a finite set of indices. Then there is
a countable ordinal `a` such that all points of the product over `u` of the closed sets with
number `a` can be added to `p`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset
open FarRelationRows (fst snd sup ht pro snd_pair snd_mem sup_mem definable_snd)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {a b c d e f g i p q s t v w x y z β γ : ZFSet.{u}}

/-- The function `t` chooses for each index in `v` a point of the closed set with number `a`. -/
@[expose] def Chooses (V : Set ZFSet.{u}) [TransitiveModel V] (A v a t : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc v (aleph1In V) t ∧ ∀ i ∈ v, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ t → At A i a x

/-- For every promise all late points of the product belong to uncountably many of its boxes. -/
@[expose] def Safe (V : Set ZFSet.{u}) [TransitiveModel V] (X U A : ZFSet.{u}) : Prop :=
  ∀ v ∈ finSubsetsIn V X, ∀ f ∈ proms V X U A, BoxesOn V X U A v f →
    ∃ a ∈ aleph1In V, ∀ t ∈ boxes V X, Chooses V A v a t → Often V X (Within V X U t ∅) f

/-- The value of a function is unique. -/
private theorem func_unique (h : ZFSet.IsFunc v w t) (hx : ZFSet.pair i x ∈ t)
    (hy : ZFSet.pair i y ∈ t) : x = y := by
  obtain ⟨z, -, hu⟩ := h.2 i (ZFSet.pair_mem_prod.mp (h.1 hx)).1
  exact (hu x hx).trans (hu y hy).symm

/-- A function on a finite set is finite. -/
private theorem finite_func (hv : {x | x ∈ v}.Finite) (h : ZFSet.IsFunc v w t) :
    {x | x ∈ t}.Finite := by
  refine (hv.image fun i ↦ ZFSet.pair i (apply t i)).subset fun e he ↦ ?_
  obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (h.1 he)
  exact ⟨i, hi, congrArg _ (apply_eq_of_mem (isFunction_of_isFunc h) he)⟩

/-- A countable set has a countable image under a definable function. -/
private theorem exists_countable_image {C Y : ZFSet.{u}} (hC : C ∈ V) (hY : Y ∈ V)
    (hc : IsCountableIn V C) {F : ZFSet.{u} → ZFSet.{u}} (hF : Definable2 V fun x y ↦ y = F x)
    (h : ∀ x ∈ C, F x ∈ Y) : ∃ D ∈ ctbl V Y, ∀ y, y ∈ D ↔ ∃ x ∈ C, F x = y := by
  let D := ZFSet.sep (fun y ↦ ∃ x ∈ C, y = F x) Y
  have hD : D ∈ V := sep_mem_of_definable (by zfdef [hF]) hY
  have hm {y} : y ∈ D ↔ ∃ x ∈ C, F x = y := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, x, hx, h⟩ ↦ ⟨x, hx, h.symm⟩, ?_⟩
    rintro ⟨x, hx, rfl⟩
    exact ⟨h x hx, x, hx, rfl⟩
  refine ⟨D, (mem_ctbl hY).mpr ⟨hD, ZFSet.sep_subset, ?_⟩, fun _ ↦ hm⟩
  rcases ZFSet.eq_empty_or_nonempty D with he | ⟨y, hy⟩
  · exact he ▸ isCountableIn_empty
  have hG : ZFSet.pairSep (fun x y ↦ y = F x) C D ∈ V := pairSep_mem hF hC hD
  refine isCountableIn_of_hasSurjectionIn hD hC ⟨_, hG, ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩,
    fun y hy ↦ ?_⟩ hc
  · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  · exact ⟨F x, pair_mem_pairSep.mpr ⟨hx, hm.mpr ⟨x, hx, rfl⟩, rfl⟩,
      fun y hy ↦ (pair_mem_pairSep.mp hy).2.2⟩
  · obtain ⟨x, hx, h⟩ := hm.mp hy
    exact ⟨x, hx, pair_mem_pairSep.mpr ⟨hx, hy, h.symm⟩⟩

namespace Spaces

variable (S : Spaces V X U A)

include S

/-- It is definable that a set is the restriction of a promise. -/
theorem definable_restr (hs : s ∈ V) (ht : t ∈ V) :
    Definable2 V fun f g : ZFSet.{u} ↦ g = restr V X U f s t := by
  have h : Definable2 V fun f g : ZFSet.{u} ↦
      (∀ e ∈ g, e ∈ f ∧ Within V X U s t (snd e)) ∧
        ∀ e ∈ f, Within V X U s t (snd e) → e ∈ g := by
    zfdef [S.definable_within, definable_snd] <;> exact fun _ ↦ snd_mem
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h, h'⟩ ↦ ZFSet.ext fun e ↦ ⟨fun he ↦ mem_restr.mpr (h e he),
    fun he ↦ h' e (mem_restr.mp he).1 (mem_restr.mp he).2⟩, fun h ↦ ?_⟩
  change ρ 1 = _ at h
  exact ⟨fun _ he ↦ mem_restr.mp (h ▸ he), fun _ he hw ↦ h ▸ mem_restr.mpr ⟨he, hw⟩⟩

/-- A choice of points on `u` can be changed to a choice on `v` with the same points at the common
indices. -/
private theorem exists_transfer (hv : v ∈ finSubsetsIn V X) (ha : a ∈ aleph1In V)
    (ht : t ∈ boxes V X) {u : ZFSet.{u}} (hu : Chooses V A u a t) :
    ∃ t' ∈ boxes V X, Chooses V A v a t' ∧ ∀ b, ZFSet.IsFunc v (aleph1In V) b →
      Within V X U t' ∅ b → Within V X U t ∅ b := by
  have hX := S.index_mem
  have hA := S.closed_mem
  have h1 := aleph1In_mem (M := V)
  have haV := trans h1 ha
  have hvV := trans (finSubsetsIn_mem hX) hv
  have htV := trans (boxes_mem hX) ht
  obtain ⟨hvX, hvf⟩ := (mem_finSubsetsIn_iff hX).mp hv
  obtain ⟨F, -, hF, hFs⟩ := exists_selector_of_definable hvV h1
    (P := fun i x ↦ (∀ y ∈ aleph1In V, ZFSet.pair i y ∈ t → y = x) ∧
      ZFSet.pair i (ZFSet.pair a x) ∈ A) (by zfdef) fun i hi ↦ by
      by_cases h : ∃ x ∈ aleph1In V, ZFSet.pair i x ∈ t
      · obtain ⟨x, hx, h⟩ := h
        exact ⟨x, hx, fun y _ hy ↦ func_unique hu.1 hy h,
          hu.2 i (ZFSet.pair_mem_prod.mp (hu.1.1 h)).1 x hx h⟩
      · obtain ⟨x, hx, h'⟩ := S.nonempty i (hvX hi) a ha
        exact ⟨x, hx, fun y hy hy' ↦ (h ⟨y, hy, hy'⟩).elim, h'⟩
  have hFF := isFunction_of_isFunc hF
  refine ⟨F, (mem_boxes hX).mpr ⟨fun e he ↦ ?_, finite_func hvf hF⟩, ⟨hF, fun i hi x _ h ↦ ?_⟩,
    fun b hb h i hi x hx hix _ γ hγ hb' ↦ ?_⟩
  · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hF.1 he)
    exact ZFSet.pair_mem_prod.mpr ⟨hvX hi, hy⟩
  · exact apply_eq_of_mem hFF h ▸ (hFs i hi).2
  · have hiv := (ZFSet.pair_mem_prod.mp (hb.1 hb')).1
    refine h i hi x hx ?_ (ZFSet.notMem_empty _) γ hγ hb'
    rw [(hFs i hiv).1 x hx hix]
    exact pair_apply_mem hFF ((dom_eq_of_isFunc hF).symm ▸ hiv)

/-- A promise is kept if late points are added. -/
private theorem exists_keeps (hS : Safe V X U A) (hf : f ∈ proms V X U A) {u : ZFSet.{u}} :
    ∃ a ∈ aleph1In V, ∀ t ∈ boxes V X, Chooses V A u a t → Often V X (Within V X U t ∅) f := by
  obtain ⟨-, -, ⟨v, hv, hvf⟩, -⟩ := (mem_proms S.index_mem).mp hf
  obtain ⟨a, ha, h⟩ := hS v hv f hf hvf
  refine ⟨a, ha, fun t ht hu γ hγ ↦ ?_⟩
  obtain ⟨t', ht', hc, hw⟩ := S.exists_transfer hv ha ht hu
  obtain ⟨z, hz, b, hb, h2, h3, h4⟩ := h t' ht' hc γ hγ
  exact ⟨z, hz, b, hb, h2, hw b (hvf z hz b hb h2).1 h3, h4⟩

/-- The points of the closed sets with a larger number belong to those with a smaller number. -/
theorem chooses_mono {u : ZFSet.{u}} (hu : u ⊆ X) (ha : a ∈ aleph1In V) (hγ : γ ∈ a)
    (h : Chooses V A u a t) : Chooses V A u γ t :=
  ⟨h.1, fun i hi x hx hix ↦ S.anti i (hu hi) a ha γ hγ x hx (h.2 i hi x hx hix)⟩

/-- Finitely many points can be added to a set which is small at each index. -/
private theorem apart_union {u : ZFSet.{u}} (hs : Apart V X U A s)
    (ht : ZFSet.IsFunc u (aleph1In V) t) : Apart V X U A (s ∪ t) := by
  intro i hi
  obtain ⟨z, hz, h⟩ := hs i hi
  by_cases hx : ∃ y ∈ aleph1In V, ZFSet.pair i y ∈ t
  · obtain ⟨y, hy, hiy⟩ := hx
    obtain ⟨z', hz', h'⟩ := S.avoid i hi y hy
    obtain ⟨m, hm, hzm, hzm'⟩ := exists_aleph1In_upper hz hz'
    refine ⟨m, hm, fun x hx hA ↦ ?_⟩
    obtain ⟨γ, hγ, hγx, h1⟩ := h x hx (S.closed_le hi hm hzm hz hx hA)
    obtain ⟨β, hβ, hβx, h2⟩ := S.separate i hi x hx y hy fun he ↦
      h' (he ▸ S.closed_le hi hm hzm' hz' hx hA)
    obtain ⟨η, hη, hηx, h3⟩ := S.inter i hi x hx γ hγ β hβ hγx hβx
    refine ⟨η, hη, hηx, fun w hw hiw hηw ↦ ?_⟩
    rcases ZFSet.mem_union.mp hiw with h4 | h4
    · exact h1 w hw h4 (h3 w hw hηw).1
    · exact h2 (func_unique ht h4 hiy ▸ (h3 w hw hηw).2)
  · refine ⟨z, hz, fun x hx' hA ↦ ?_⟩
    obtain ⟨γ, hγ, hγx, h1⟩ := h x hx' hA
    exact ⟨γ, hγ, hγx, fun w hw hiw ↦ (ZFSet.mem_union.mp hiw).elim (h1 w hw)
      fun h4 ↦ (hx ⟨w, hw, h4⟩).elim⟩

/-- **Adding points.** If the family of spaces is safe, then all late points at finitely many
indices can be added to a condition, and they are new. -/
theorem exists_add (hS : Safe V X U A) (hp : p ∈ conds V X U A) {u : ZFSet.{u}}
    (hu : u ∈ finSubsetsIn V X) :
    ∃ a ∈ aleph1In V, ∀ t ∈ boxes V X, Chooses V A u a t → (∀ e ∈ t, e ∉ sup p) ∧
      ∃ q ∈ conds V X U A, CondLe V X U A q p ∧ sup q = sup p ∪ t := by
  have h1 := aleph1In_mem (M := V)
  have hX := S.index_mem
  have hA := S.closed_mem
  have hB := boxes_mem (V := V) hX
  have hC := cells_mem (V := V) hX
  have hP := S.proms_mem
  have huV := trans (finSubsetsIn_mem hX) hu
  obtain ⟨huX, huf⟩ := (mem_finSubsetsIn_iff hX).mp hu
  obtain ⟨hc1, hc2, hc3, hc4⟩ := mem_conds hp
  obtain ⟨hs1, hs2, hs3⟩ := (mem_ctbl hC).mp hc1
  obtain ⟨ht1, ht2, ht3⟩ := (mem_ctbl hC).mp hc2
  obtain ⟨hp1, hp2, hp3⟩ := (mem_ctbl hP).mp hc3
  -- bounds for the promises, the closed sets and the old points
  obtain ⟨a₁, ha₁, h₁⟩ := exists_countable_bound hp1 hp3
    (R := fun f a ↦ ∀ t ∈ boxes V X, Chooses V A u a t → Often V X (Within V X U t ∅) f)
    (by
      have h0 := empty_mem V
      unfold Chooses At Often
      zfdef [S.definable_within]) fun f hf ↦ S.exists_keeps hS (hp2 hf)
  obtain ⟨a₂, ha₂, h₂⟩ := exists_countable_bound ht1 ht3
    (R := fun e a ↦ ∀ i ∈ X, ∀ z ∈ aleph1In V, e = ZFSet.pair i z → z = a) (by zfdef)
    fun e he ↦ by
      obtain ⟨i, -, z, hz, rfl⟩ := ZFSet.mem_prod.mp (ht2 he)
      exact ⟨z, hz, fun _ _ _ _ h ↦ (ZFSet.pair_inj.mp h).2.symm⟩
  obtain ⟨a₃, ha₃, h₃⟩ := exists_countable_bound hs1 hs3
    (R := fun e a ↦ ∀ i ∈ X, ∀ x ∈ aleph1In V, e = ZFSet.pair i x →
      ZFSet.pair i (ZFSet.pair a x) ∉ A) (by zfdef) fun e he ↦ by
      obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hs2 he)
      obtain ⟨z, hz, h⟩ := S.avoid i hi x hx
      refine ⟨z, hz, fun _ _ _ _ h' ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
      exact h
  obtain ⟨m, hm, hm₁, hm₂⟩ := exists_aleph1In_upper ha₁ ha₂
  obtain ⟨a, ha, hma, ha₃'⟩ := exists_aleph1In_upper hm ha₃
  refine ⟨a, ha, fun t htB hct ↦ ?_⟩
  have htV := trans hB htB
  obtain ⟨htX, htf⟩ := (mem_boxes hX).mp htB
  have hnew : ∀ e ∈ t, e ∉ sup p := fun e he hes ↦ by
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hct.1.1 he)
    obtain ⟨γ, hγ, h⟩ := h₃ _ hes
    exact h i (huX hi) x hx rfl (S.anti i (huX hi) a ha γ (ha₃' hγ) x hx (hct.2 i hi x hx he))
  refine ⟨hnew, ?_⟩
  -- the restricted promises
  have hsV : sup p ∪ t ∈ V := union_mem hs1 htV
  have hkeep {f} (hf : f ∈ pro p) : restr V X U f (sup p ∪ t) (sup p) ∈ proms V X U A := by
    obtain ⟨hfV, hfs, ⟨v, hv, hvf⟩, -⟩ := (mem_proms hX).mp (hp2 hf)
    refine (mem_proms hX).mpr ⟨S.restr_mem hfV hsV hs1, fun _ h ↦ hfs (restr_subset h),
      ⟨v, hv, fun z hz b hb h ↦ hvf z hz b hb (restr_subset h)⟩, ?_⟩
    obtain ⟨γ, hγ, h⟩ := h₁ f hf
    refine (h t htB (S.chooses_mono huX ha (hma (hm₁ hγ)) hct)).mono fun z b hzb hw ↦
      ⟨pair_mem_restr.mpr ⟨hzb, fun i hi x hx h h' ↦ ?_⟩, trivial⟩
    exact hw i hi x hx ((ZFSet.mem_union.mp h).resolve_left h') (ZFSet.notMem_empty _)
  obtain ⟨Φ, hΦ, hΦm⟩ := exists_countable_image hp1 hP hp3 (S.definable_restr hsV hs1)
    fun f hf ↦ hkeep hf
  have htc : IsCountableIn V t := isCountableIn_of_isFiniteIn htV (isFiniteIn_of_finite htV htf)
  refine ⟨cond X U A (sup p ∪ t) (ht p) Φ, mk_mem.mpr ⟨(mem_ctbl hC).mpr ⟨hsV, fun e he ↦
    (ZFSet.mem_union.mp he).elim (fun h ↦ hs2 h) fun h ↦ htX h,
      isCountableIn_union hs1 htV hs3 htc⟩, hc2, hΦ, S.apart_union hc4 hct.1⟩, ⟨?_, ?_, ?_, ?_⟩,
        sup_mk⟩
  · rw [sup_mk]
    exact fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  · rw [ht_mk]
  · rw [sup_mk]
    intro i hi x hx h h' γ hγ hiγ
    have hit := (ZFSet.mem_union.mp h).resolve_left h'
    obtain ⟨γ', hγ', he⟩ := h₂ _ hiγ
    obtain rfl := he i hi γ hγ rfl
    exact S.anti i hi a ha γ (hma (hm₂ hγ')) x hx
      (hct.2 i (ZFSet.pair_mem_prod.mp (hct.1.1 hit)).1 x hx hit)
  · intro f hf
    rw [sup_mk, pro_mk]
    exact (hΦm _).mpr ⟨f, hf, rfl⟩

end Spaces

end TopologyByExample.Forcing.SpacePromise
