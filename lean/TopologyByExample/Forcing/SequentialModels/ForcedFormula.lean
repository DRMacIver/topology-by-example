/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.PicFormula
public import TopologyByExample.Forcing.Iteration.UniformForces
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Stage

/-!
# A formula for statements about all generic extensions

Let `Θ` be a property of a set `x` which is given by a formula. There is a formula which says in
every countable transitive model that `Θ(x)` holds in all generic extensions by a given poset. In
this formula the canonical name of `x` has to be described by a formula as well.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.NamedOrder

open TransitiveModel CanjarIteration TreePoset

/-- The set `c` is the canonical name of `x`, for the formula below. The function `f` assigns to
each element of the transitive set `d` its canonical name. -/
def CheckF (T : Set ZFSet.{u}) (x c : ZFSet.{u}) : Prop :=
  ∃ d ∈ T, ∃ f ∈ T, (∀ y ∈ d, y ⊆ d) ∧ x ∈ d ∧ ZFSet.pair x c ∈ f ∧
    (∀ y ∈ d, ∃ e ∈ T, ZFSet.pair y e ∈ f) ∧
      ∀ y ∈ d, ∀ e ∈ T, ZFSet.pair y e ∈ f → ∀ z ∈ T, z ∈ e ↔
        ∃ t ∈ y, ∃ v ∈ T, ZFSet.pair t v ∈ f ∧ ∃ o ∈ T, o = ∅ ∧ z = ZFSet.pair v o

/-- The formula describes the canonical name. -/
theorem checkF_iff {T : Set ZFSet.{u}} [TransitiveModel T] {x c : ZFSet.{u}} (hx : x ∈ T)
    (hc : c ∈ T) : CheckF T x c ↔ c = check ∅ x := by
  have h0 := empty_mem T
  constructor
  · rintro ⟨d, hd, f, hf, hdt, hxd, hxc, htot, h⟩
    have key (y : ZFSet.{u}) : y ∈ d → ∀ e ∈ T, ZFSet.pair y e ∈ f → e = check ∅ y := by
      induction y using ZFSet.inductionOn with
      | h y ih =>
        intro hy e he hye
        ext z
        rw [mem_check]
        constructor
        · intro hz
          obtain ⟨t, ht, v, hv, htv, _, -, rfl, rfl⟩ := (h y hy e he hye z (trans he hz)).mp hz
          exact ⟨t, ht, by rw [ih t ht (hdt y hy ht) v hv htv]⟩
        · rintro ⟨t, ht, rfl⟩
          obtain ⟨v, hv, htv⟩ := htot t (hdt y hy ht)
          obtain rfl := ih t ht (hdt y hy ht) v hv htv
          exact (h y hy e he hye _ (pair_mem hv h0)).mpr ⟨t, ht, _, hv, htv, ∅, h0, rfl, rfl⟩
    exact key x hxd c hc hxc
  · rintro rfl
    have hck : Definable2 T fun y x ↦ y = check ∅ x :=
      ((definable2_check (M := T) h0).reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    let d := tc ({x} : ZFSet.{u})
    have hd : d ∈ T := tc_mem (singleton_mem hx)
    have hxd : x ∈ d := subset_tc _ (ZFSet.mem_singleton.mpr rfl)
    let f := ZFSet.pairSep (fun y e ↦ e = check ∅ y) d (checkN d)
    have hf : f ∈ T := pairSep_mem (by zfdef [hck]) hd (checkN_mem hd)
    have hm {y e : ZFSet.{u}} (hy : y ∈ d) : ZFSet.pair y e ∈ f ↔ e = check ∅ y := by
      refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨y, hy, e, mem_checkN.mpr ⟨y, hy, h⟩, rfl, h⟩⟩
      rintro ⟨_, -, _, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    have hdt (y) (hy : y ∈ d) : y ⊆ d := fun _ h ↦ isTransitive_tc _ _ hy h
    refine ⟨d, hd, f, hf, hdt, hxd, (hm hxd).mpr rfl, fun y hy ↦
      ⟨_, check_mem h0 (trans hd hy), (hm hy).mpr rfl⟩, fun y hy e he hye z hz ↦ ?_⟩
    obtain rfl := (hm hy).mp hye
    rw [mem_check]
    constructor
    · rintro ⟨t, ht, rfl⟩
      exact ⟨t, ht, _, check_mem h0 (trans hd (hdt y hy ht)), (hm (hdt y hy ht)).mpr rfl, ∅, h0,
        rfl, rfl⟩
    · rintro ⟨t, ht, v, -, htv, _, -, rfl, rfl⟩
      exact ⟨t, ht, by rw [(hm (hdt y hy ht)).mp htv]⟩

/-- The formula for canonical names is uniform. -/
theorem pure_checkF (x c : ℕ) : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ CheckF T (ρ x) (ρ c) := by
  unfold CheckF
  refine pure_ex (pure_ex (.and ?_ (.and ?_ (.and ?_ (.and ?_ (pure_ball 1 (pure_all
    (.imp ?_ (pure_all ((PureDelta0.mem 0 1).toPureFormula.iff (pure_bex 2 (pure_ex
      (.and ?_ (pure_ex (.and ?_ (PureDelta0.isPair 1 0 3).toPureFormula)))))))))))))))
  all_goals pure_terms

/-! ### Uniform forcing -/

/-- The property `Φ` is given by one formula in all transitive models of set theory. -/
def ModelFormula (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∃ Ψ, PureFormula Ψ ∧ ∀ T, TransitiveModel T → ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ T) →
    (Ψ T ρ ↔ Φ T ρ)

namespace ModelFormula

variable {Φ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

theorem of_pure (h : PureFormula Φ) : ModelFormula Φ := ⟨Φ, h, fun _ _ _ _ ↦ Iff.rfl⟩

theorem and (h : ModelFormula Φ) (h' : ModelFormula Ψ) : ModelFormula fun T ρ ↦ Φ T ρ ∧ Ψ T ρ :=
  let ⟨_, hA, hA'⟩ := h
  let ⟨_, hB, hB'⟩ := h'
  ⟨_, hA.and hB, fun T hT ρ hρ ↦ and_congr (hA' T hT ρ hρ) (hB' T hT ρ hρ)⟩

theorem or (h : ModelFormula Φ) (h' : ModelFormula Ψ) : ModelFormula fun T ρ ↦ Φ T ρ ∨ Ψ T ρ :=
  let ⟨_, hA, hA'⟩ := h
  let ⟨_, hB, hB'⟩ := h'
  ⟨_, hA.or hB, fun T hT ρ hρ ↦ or_congr (hA' T hT ρ hρ) (hB' T hT ρ hρ)⟩

theorem not (h : ModelFormula Φ) : ModelFormula fun T ρ ↦ ¬Φ T ρ :=
  let ⟨_, hA, hA'⟩ := h
  ⟨_, hA.not, fun T hT ρ hρ ↦ not_congr (hA' T hT ρ hρ)⟩

theorem ex {Φ : Set ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (h : ModelFormula fun T ρ ↦ Φ T (ρ 0) fun i ↦ ρ (i + 1)) :
    ModelFormula fun T ρ ↦ ∃ x ∈ T, Φ T x ρ :=
  let ⟨_, hA, hA'⟩ := h
  ⟨_, hA.ex, fun T hT ρ hρ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦
    hA' T hT (envCons x ρ) fun i ↦ by cases i <;> [exact hx; exact hρ _]⟩

/-- The same in the form in which it can be applied to formulas. -/
theorem exists_mem (h : ModelFormula Φ) :
    ModelFormula fun T ρ ↦ ∃ x ∈ T, Φ T (envCons x ρ) :=
  let ⟨_, hA, hA'⟩ := h
  ⟨_, hA.ex, fun T hT ρ hρ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦
    hA' T hT (envCons x ρ) fun i ↦ by cases i <;> [exact hx; exact hρ _]⟩

/-- There is a formula for the property. -/
theorem exists_formula {Θ : Set ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ModelFormula fun T ρ ↦ Θ T (ρ 0)) :
    ∃ θ : ZFFormula, ∀ T, TransitiveModel T → ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ T) →
      (Realize T θ ρ ↔ Θ T (ρ 0)) :=
  let ⟨_, hA, hA'⟩ := h
  let ⟨θ, hθ⟩ := hA.exists_formula
  ⟨θ, fun T hT ρ hρ ↦ (hθ T hT.trans ρ hρ).trans (hA' T hT ρ hρ)⟩

end ModelFormula

/-- Forcing a formula is given by one formula in all models. The poset is a variable. -/
theorem modelFormula_uniformForces (φ : ZFFormula) (P le p : ℕ) (σ : ℕ → ℕ) :
    ModelFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
      UniformForces T (ρ P) (ρ le) φ (ρ p) (ρ ∘ σ) := by
  induction φ generalizing P le p σ with
  | mem i j =>
    refine ⟨_, PureFormula.reindex ⟨Classical.choose exists_formula_forcesMem_model.{u},
      fun _ _ _ _ ↦ Iff.rfl⟩ (fun | 0 => P | 1 => le | 2 => p | 3 => σ i | _ => σ j),
        fun T _ ρ _ ↦ Iff.of_eq (congrArg _ ?_)⟩
    funext i
    rcases i with _ | _ | _ | _ | _ <;> rfl
  | eq i j =>
    refine ⟨_, PureFormula.reindex ⟨Classical.choose exists_formula_forcesEq_model.{u},
      fun _ _ _ _ ↦ Iff.rfl⟩ (fun | 0 => P | 1 => le | 2 => p | 3 => σ i | _ => σ j),
        fun T _ ρ _ ↦ Iff.of_eq (congrArg _ ?_)⟩
    funext i
    rcases i with _ | _ | _ | _ | _ <;> rfl
  | and φ ψ hφ hψ =>
    obtain ⟨A, hA, hA'⟩ := hφ P le p σ
    obtain ⟨B, hB, hB'⟩ := hψ P le p σ
    exact ⟨_, hA.and hB, fun T hT ρ hρ ↦ and_congr (hA' T hT ρ hρ) (hB' T hT ρ hρ)⟩
  | not φ ih =>
    obtain ⟨A, hA, hA'⟩ := ih (P + 1) (le + 1) 0 fun i ↦ σ i + 1
    refine ⟨_, (PureDelta0.mem p P).toPureFormula.and (((PureDelta0.pair_mem 0 (p + 1)
      (le + 1)).toPureFormula.imp hA.not).ball P), fun T hT ρ hρ ↦ and_congr_right fun _ ↦
        forall₂_congr fun q hq ↦ imp_congr_right fun _ ↦ not_congr (hA' T hT (envCons q ρ) ?_)⟩
    rintro (_ | i) <;> [exact trans (hρ P) hq; exact hρ i]
  | ex φ ih =>
    obtain ⟨A, hA, hA'⟩ := ih (P + 3) (le + 3) 1 (fun | 0 => 0 | i + 1 => σ i + 3)
    have hn : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 1 ∈ ρ 0 ∧ IsNameSet (ρ (P + 4)) (ρ 0) :=
      (PureDelta0.mem 1 0).and (PureDelta0.ball 0 (PureDelta0.ball 0
        (PureDelta0.bex 2 (PureDelta0.bex (P + 7) (PureDelta0.isPair 1 0 2)))))
    refine ⟨_, (PureDelta0.mem p P).toPureFormula.and (((PureDelta0.pair_mem 0 (p + 1)
      (le + 1)).toPureFormula.imp (((PureDelta0.pair_mem 0 1 (le + 2)).toPureFormula.and
        (hn.toPureFormula.ex.and hA).ex).bex (P + 1))).ball P), fun T hT ρ hρ ↦
          and_congr_right fun _ ↦ forall₂_congr fun q hq ↦ imp_congr_right fun _ ↦
            exists_congr fun r ↦ and_congr_right fun hr ↦ and_congr_right fun _ ↦
              exists_congr fun τ ↦ and_congr_right fun hτ ↦ and_congr ?_ ?_⟩
    · exact ⟨fun ⟨_, _, hx, hs⟩ ↦ hs.isName hx, IsName.exists_nameSet_mem (hρ P) hτ⟩
    · refine (hA' T hT (envCons τ (envCons r (envCons q ρ))) ?_).trans ?_
      · rintro (_ | _ | _ | i) <;>
          [exact hτ; exact trans (hρ P) hr; exact trans (hρ P) hq; exact hρ i]
      · refine Iff.of_eq (congrArg _ ?_)
        funext i
        cases i <;> rfl

/-! ### Statements about all generic extensions -/

/-- The formula which says that `Θ(x)` holds in all generic extensions, for a property `Θ` given by
the formula `θ`. -/
def ForcedF (θ : ZFFormula) (T : Set ZFSet.{u}) (P le x : ZFSet.{u}) : Prop :=
  ∃ c ∈ T, CheckF T x c ∧ ∃ o ∈ T, o = ∅ ∧ UniformForces T P le θ o fun _ ↦ c

/-- The formula is uniform. -/
theorem modelFormula_forcedF (θ : ZFFormula) (P le x : ℕ) :
    ModelFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ ForcedF θ T (ρ P) (ρ le) (ρ x) := by
  obtain ⟨A, hA, hA'⟩ := modelFormula_uniformForces.{u} θ (P + 2) (le + 2) 0 fun _ ↦ 1
  refine ⟨_, ((pure_checkF (x + 1) 0).and ((PureDelta0.isEmpty 0).toPureFormula.and hA).ex).ex,
    fun T hT ρ hρ ↦ exists_congr fun c ↦ and_congr_right fun hc ↦ and_congr_right fun _ ↦
      exists_congr fun o ↦ and_congr_right fun ho ↦ and_congr_right fun _ ↦
        hA' T hT (envCons o (envCons c ρ)) ?_⟩
  rintro (_ | _ | i) <;> [exact ho; exact hc; exact hρ i]

/-- **The meaning of the formula.** -/
theorem forcedF_iff {Θ : Set ZFSet.{u} → ZFSet.{u} → Prop} {θ : ZFFormula}
    (hθ : ∀ T, TransitiveModel T → ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ T) →
      (Realize T θ ρ ↔ Θ T (ρ 0))) (N : CTM.{u}) (P : ForcingPoset N.carrier) (ho : P.one = ∅)
    {x : ZFSet.{u}} (hx : x ∈ N.carrier) : ForcedF θ N.carrier P.P P.le x ↔
      ∀ H (hH : IsGeneric P H), Θ (N.extend P hH).carrier x := by
  have h0 := empty_mem N.carrier
  have h0P : ∅ ∈ P.P := ho ▸ P.one_mem_P
  have hc : check ∅ x ∈ N.carrier := check_mem h0 hx
  have hcn : IsName P.P (check ∅ x) := isName_check h0P x
  have h1 : ForcedF θ N.carrier P.P P.le x ↔ Forces P θ ∅ fun _ ↦ check ∅ x := by
    rw [← uniformForces_iff_forces P θ h0 fun _ ↦ hc]
    constructor
    · rintro ⟨c, hcN, h, _, -, rfl, h'⟩
      exact (checkF_iff hx hcN).mp h ▸ h'
    · exact fun h ↦ ⟨_, hc, (checkF_iff hx hc).mpr rfl, ∅, h0, rfl, h⟩
  rw [h1, forces_iff_forall_generic N P θ h0P (fun _ ↦ hc) fun _ ↦ hcn]
  refine forall_congr' fun H ↦ ⟨fun h hH ↦ ?_, fun h hH _ ↦ ?_⟩
  · have h2 := (hθ _ (N.extend P hH).model _ fun _ ↦ ⟨_, hc, hcn, rfl⟩).mp
      (h hH (ho ▸ hH.one_mem))
    simp only [val_check (ho ▸ hH.one_mem)] at h2
    exact h2
  · refine (hθ _ (N.extend P hH).model _ fun _ ↦ ⟨_, hc, hcn, rfl⟩).mpr ?_
    simp only [val_check (ho ▸ hH.one_mem)]
    exact h hH

end TopologyByExample.Forcing.NamedOrder
