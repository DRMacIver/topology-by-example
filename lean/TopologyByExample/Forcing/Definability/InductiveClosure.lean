/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Successor
public import TopologyByExample.Forcing.PPoint.Recursion
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Inductive definitions inside a transitive model

Let `I` be a set of a transitive model, and let `R` be a definable relation between subsets and
members of `I`, read as a rule: if `C` lies in the set being defined and `R C x`, then `x` is
in it. The premises `C` range over all sets of the model.

* `inductiveClosure`: the model has a set `B ⊆ I` closed under the rule which admits induction, also
  for predicates which are not definable over the model. The rule is applied up to the successor
  cardinal of the power set of `I`, so that two stages agree.
* `InductiveClosure.iff_least`: it is the least set in the model closed under the rule.
* `RelationClosure.exists_of_definable`: the same for relations, with rules on pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- An internal set closed under a rule and admitting induction on its derivations. -/
structure InductiveClosure (V : Set ZFSet.{u}) (I : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (B : ZFSet.{u}) : Prop where
  /-- The set belongs to the model. -/
  mem : B ∈ V
  /-- The set lies in the specified domain. -/
  sub : B ⊆ I
  /-- Any internal subset may supply the premises of a rule. -/
  step : ∀ C ∈ V, C ⊆ B → ∀ x ∈ I, R C x → x ∈ B
  /-- Induct on the formation of a member, including for external predicates. -/
  ind : ∀ P : ZFSet.{u} → Prop, (∀ C ∈ V, C ⊆ B →
    (∀ y ∈ C, P y) → ∀ x ∈ I, R C x → P x) → ∀ x ∈ B, P x

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Every internally definable rule admits an internal inductive closure. -/
theorem inductiveClosure (hi : I ∈ V) (hr : Definable2 V R) :
    ∃ B, InductiveClosure V I R B := by
  let Add (f α x : ZFSet.{u}) := ∃ β ∈ α, ∃ D ∈ V, ZFSet.pair β D ∈ f ∧
    ∃ C ∈ V, C ⊆ D ∧ R C x
  have had : Definable3 V Add := by unfold Add; zfdef [hr]
  let Next (α f Y : ZFSet.{u}) := ∀ x ∈ I, x ∈ Y ↔ Add f α x
  have hd : Definable3 V Next := by unfold Next; zfdef [had]
  let κ := cardSuccIn V (powersetIn V I)
  have hk : κ ∈ V := cardSuccIn_mem (powersetIn_mem hi)
  have ho : ZFSet.IsOrdinal κ := isOrdinal_cardSuccIn (powersetIn_mem hi)
  obtain ⟨f, hf, hff, h⟩ := exists_recursion_of_definable hk ho (powersetIn_mem hi)
    ((mem_powersetIn hi).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩) hd
  have hs (α) (hα : α ∈ κ) := (mem_powersetIn hi).mp (apply_mem_codomain hff hα)
  have he (α) (hα : α ∈ κ) (x) (hx : x ∈ I) : x ∈ apply f α ↔
      ∃ β ∈ α, ∃ C ∈ V, C ⊆ apply f β ∧ R C x := by
    have hαv := trans hk hα
    have hsv := restrict_mem hf hαv
    have ha : Definable1 V (Add (restrict f α) α) := by zfdef [had]
    have he' : Next α (restrict f α) (apply f α) := h α hα
      ⟨_, (mem_powersetIn hi).mpr ⟨sep_mem_of_definable ha hi, ZFSet.sep_subset⟩, fun _ hx ↦
        ZFSet.mem_sep.trans (and_iff_right hx)⟩
    refine (he' x hx).trans (exists_congr fun β ↦ and_congr_right fun hβ ↦ ?_)
    have hβk := ho.isTransitive _ hα hβ
    constructor
    · rintro ⟨D, -, hp, hh⟩
      rw [apply_eq_of_mem (isFunction_of_isFunc hff) (pair_mem_restrict.mp hp).1]
      exact hh
    exact fun hh ↦ ⟨_, (hs _ hβk).1, pair_mem_restrict.mpr ⟨pair_apply_mem
      (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hβk), hβ⟩, hh⟩
  have mono (α) (hα : α ∈ κ) (β) (hβ : β ∈ α) : apply f β ⊆ apply f α := by
    intro x hx
    have hβk := ho.isTransitive _ hα hβ
    have hxi := (hs _ hβk).2 hx
    obtain ⟨γ, hγ, hh⟩ := (he _ hβk _ hxi).mp hx
    exact (he _ hα _ hxi).mpr ⟨_, (ho.mem hα).isTransitive _ hβ hγ, hh⟩
  have hex : ∃ α ∈ κ, ∃ β ∈ κ, α ∈ β ∧ apply f α = apply f β := by
    by_contra hn
    refine not_hasInjectionIn_cardSuccIn (powersetIn_mem hi)
      ⟨_, hf, isInjection_of_apply_inj hff ?_⟩
    intro α hα β hβ e
    have h₁ := ((ho.mem hα).mem_or_subset (ho.mem hβ)).resolve_left
      fun h ↦ hn ⟨_, hα, _, hβ, h, e⟩
    have h₂ := ((ho.mem hβ).mem_or_subset (ho.mem hα)).resolve_left
      fun h ↦ hn ⟨_, hβ, _, hα, h, e.symm⟩
    exact ZFSet.ext fun _ ↦ ⟨fun h ↦ h₂ h, fun h ↦ h₁ h⟩
  obtain ⟨α, hα, β, hβ, hab, e⟩ := hex
  refine ⟨_, (hs _ hα).1, (hs _ hα).2, ?_, ?_⟩
  · intro C hc hsub x hx hr
    rw [e]
    exact (he _ hβ x hx).mpr ⟨_, hab, _, hc, hsub, hr⟩
  intro P hp
  suffices ∀ γ ∈ κ, apply f γ ⊆ apply f α → ∀ x ∈ apply f γ, P x from
    this _ hα (fun _ h ↦ h)
  intro γ
  induction γ using ZFSet.inductionOn with
  | h γ ih =>
    intro hγ hsub x hx
    have hxi := (hs _ hγ).2 hx
    obtain ⟨η, hη, C, hc, hcs, hcx⟩ := (he _ hγ _ hxi).mp hx
    have hηs : apply f η ⊆ apply f α := fun _ h ↦ hsub (mono _ hγ _ hη h)
    exact hp C hc (fun _ h ↦ hηs (hcs h))
      (fun _ h ↦ ih _ hη (ho.isTransitive _ hγ hη) hηs _ (hcs h)) _ hxi hcx

namespace InductiveClosure

variable {V : Set ZFSet.{u}} {I A B : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Closed under the rule with premises drawn from the model. -/
def Closed (V : Set ZFSet.{u}) (I : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop)
    (A : ZFSet.{u}) :=
  A ⊆ I ∧ ∀ C ∈ V, C ⊆ A → ∀ x ∈ I, R C x → x ∈ A

/-- The least closed set among all sets in the model. -/
def Least (V : Set ZFSet.{u}) (I : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop)
    (A : ZFSet.{u}) :=
  Closed V I R A ∧ ∀ B ∈ V, Closed V I R B → A ⊆ B

theorem minimal (h : InductiveClosure V I R A) (hb : Closed V I R B) : A ⊆ B :=
  fun x hx ↦ h.ind (· ∈ B) (fun C hc _ ih ↦ hb.2 C hc (fun _ h ↦ ih _ h)) x hx

theorem least (h : InductiveClosure V I R A) : Least V I R A :=
  ⟨⟨h.sub, h.step⟩, fun _ _ hb ↦ h.minimal hb⟩

theorem least_iff (h : InductiveClosure V I R A) : Least V I R B ↔ B = A := by
  refine ⟨fun hb ↦ ZFSet.ext fun _ ↦ ?_, fun e ↦ e.symm ▸ h.least⟩
  exact ⟨fun e ↦ hb.2 _ h.mem h.least.1 e, fun e ↦ h.minimal hb.1 e⟩

theorem unique (h : InductiveClosure V I R A) (h' : InductiveClosure V I R B) : A = B :=
  h'.least_iff.mp h.least

variable [TransitiveModel V]

theorem def_closed (hi : I ∈ V) (hr : Definable2 V R) : Definable1 V (Closed V I R) := by
  unfold Closed
  zfdef [hr]

theorem def_least (hi : I ∈ V) (hr : Definable2 V R) : Definable1 V (Least V I R) := by
  unfold Least
  zfdef [def_closed hi hr]

/-- The least internal closed set admits external induction as well. -/
theorem iff_least (hi : I ∈ V) (hr : Definable2 V R) :
    InductiveClosure V I R A ↔ Least V I R A := by
  obtain ⟨B, hb⟩ := inductiveClosure hi hr
  exact ⟨least, fun ha ↦ (hb.least_iff.mp ha).symm ▸ hb⟩

end InductiveClosure

/-- A relation closed under a rule with any internal set of premises. -/
structure RelationClosure (V : Set ZFSet.{u}) (I J : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (A : ZFSet.{u}) : Prop where
  /-- The graph belongs to the model. -/
  mem : A ∈ V
  /-- Its domain and range are bounded. -/
  sub : A ⊆ ZFSet.prod I J
  /-- Any internal subrelation may supply the premises. -/
  step : ∀ C ∈ V, C ⊆ A → ∀ i ∈ I, ∀ j ∈ J, R C i j → ZFSet.pair i j ∈ A
  /-- External induction over derivations, retaining membership in the graph. -/
  induction : ∀ P : ZFSet.{u} → ZFSet.{u} → Prop, (∀ C ∈ V, C ⊆ A →
    (∀ i j, ZFSet.pair i j ∈ C → P i j) → ∀ i ∈ I, ∀ j ∈ J, R C i j → P i j) →
    ∀ i j, ZFSet.pair i j ∈ A → P i j

namespace RelationClosure

variable {V : Set ZFSet.{u}} {I J A i j : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The generated relation expressed solely by quantification inside the model. -/
def Holds (V : Set ZFSet.{u}) (I J : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (i j : ZFSet.{u}) :=
  ∀ B ∈ V, (∀ C ∈ V, C ⊆ B → ∀ s ∈ I, ∀ t ∈ J, R C s t → ZFSet.pair s t ∈ B) →
    ZFSet.pair i j ∈ B

theorem holds_iff (h : RelationClosure V I J R A) :
    Holds V I J R i j ↔ ZFSet.pair i j ∈ A := by
  refine ⟨fun hf ↦ hf _ h.mem h.step, fun hp B _ hb ↦ ?_⟩
  refine h.induction (fun s t ↦ ZFSet.pair s t ∈ B) ?_ i j hp
  intro C hc hs ih
  apply hb C hc
  intro z hz
  obtain ⟨s, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (h.sub (hs hz))
  exact ih s t hz

/-- Induction restricted to the last inference. -/
theorem cases (h : RelationClosure V I J R A) (hp : ZFSet.pair i j ∈ A) :
    ∃ C ∈ V, C ⊆ A ∧ R C i j :=
  h.induction (fun s t ↦ ∃ C ∈ V, C ⊆ A ∧ R C s t)
    (fun _ hc hs _ _ _ _ _ hr ↦ ⟨_, hc, hs, hr⟩) i j hp

/-- Construct the relation by ordinary inductive closure on the product. -/
theorem exists_of_definable [TransitiveModel V] (hi : I ∈ V) (hj : J ∈ V)
    (hr : Definable3 V R) : ∃ A, RelationClosure V I J R A := by
  let S C z := ∃ i ∈ I, ∃ j ∈ J, z = ZFSet.pair i j ∧ R C i j
  have hs : Definable2 V S := by unfold S; zfdef [hr]
  obtain ⟨A, h⟩ := inductiveClosure (prod_mem hi hj) hs
  refine ⟨A, h.mem, h.sub, fun C hc ha i hi j hj hr ↦
    h.step C hc ha _ (ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩) ⟨i, hi, j, hj, rfl, hr⟩, ?_⟩
  intro P step i j hp
  let Q z := ∀ i j, z = ZFSet.pair i j → P i j
  refine h.ind Q ?_ _ hp i j rfl
  rintro C hc ha ih _ _ ⟨s, hs, t, ht, rfl, hr⟩ i j he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact step C hc ha (fun _ _ h ↦ ih _ h _ _ rfl) s hs t ht hr

end RelationClosure

end TopologyByExample.Forcing
