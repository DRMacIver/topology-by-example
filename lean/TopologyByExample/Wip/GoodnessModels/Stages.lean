/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.CohenStep
public import TopologyByExample.Wip.GoodnessModels.Keeps
public import TopologyByExample.Forcing.GoodnessModels.Submodel
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.GoodnessModels.Bounded

/-!
# Good submodels in finite-support iterations

Let `K` be a countable elementary submodel of the ground model which contains a finite-support
iteration of length `ω₂`. For each stage `α` in `K` let `K_α` be the extension of `K` by the
restriction of the generic filter to `α`. If `K_ξ` is good for all stages `ξ` in `K` with
`ζ ≤ ξ < α`, where `α` is a limit, then `K_α` is good. The support of a condition is finite; so its
part in `K` is bounded below `α` by some `ξ` in `K`, and over the stage `ξ` the condition is
compatible with all conditions in `K_ξ`.

* `BookBase`, `BookBase.base`: submodels which contain an iteration;
* `BookBase.exists_table_mem`: labelled sets of `K_α` have tables in `K`;
* `BookBase.goodAt_limit`: the limit stages;
* `BookBase.goodAt_succ`: the successor stages, for iterands with reflections;
* `BookBase.reflects_cohenAt`: the stages which add Cohen reals have reflections.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

open Set

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit Forcing.Book IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {Z : Set ZFSet.{u}}
variable {C I K p q z α β ζ θ ξ : ZFSet.{u}}

/-- A countable elementary submodel which contains the iteration and the sets of tables for subsets
of `I`. -/
structure BookBase (B : Book M) (θ K I : ZFSet.{u}) : Prop where
  /-- The submodel. -/
  model : Model M.carrier θ K
  /-- The iterations satisfy the countable chain condition. -/
  ccc : ∀ (α : ZFSet.{u}) (hα : B.Index α), HasCCC M.carrier (B.poset hα)
  /-- The set of all conditions belongs to the submodel. -/
  domain : fsDomain M.carrier (aleph2In M.carrier) ∈ K
  /-- The order belongs to the submodel. -/
  le : fsIterLe M.carrier B.f (aleph2In M.carrier) ∈ K
  /-- The power set of the set of conditions belongs to the submodel. -/
  pow : powersetIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)) ∈ K
  /-- The set `I` belongs to the submodel. -/
  index : I ∈ K
  /-- The set of tables belongs to the submodel. -/
  tables : powersetIn M.carrier
    (ZFSet.prod (fsDomain M.carrier (aleph2In M.carrier)) I) ∈ K

/-- The extension of `K` by the restriction of the filter to `α`. -/
noncomputable abbrev subSt (G : Set ZFSet.{u})
    (K : ZFSet.{u}) (hα : B.Index α) : ZFSet.{u} := genericSubmodel (B.poset hα) K (B.res G α)

/-- A condition in a submodel has its support and its values in the submodel. -/
theorem dom_subset_of_mem (hK : Model M.carrier θ K)
    (hα : B.Index α) (hq : q ∈ fsDomain M.carrier α) (hqK : q ∈ K) (hβ : β ∈ dom q) :
    β ∈ K ∧ apply q β ∈ K := by
  have h1 : {x | x ∈ q}.Finite := ((dom_finite hα hq).image fun β ↦
    ZFSet.pair β (apply q β)).subset fun x hx ↦ by
      obtain ⟨β, hβ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp
        (((mem_fsDomain (B.index_mem hα)).mp hq).2.1 hx)
      exact ⟨β, mem_dom.mpr ⟨ξ, hx⟩, congrArg _ (apply_eq hα hq hx)⟩
  exact hK.unpair (hK.countable_subset hqK
    (CccPrecaliber.isCountableIn_of_finite (hK.trans hqK) h1) (dom_apply hα hq hβ).2)

namespace BookBase

variable (h : BookBase B θ K I)

include h

theorem domain_mem (hα : B.Index α) (hαK : α ∈ K) : fsDomain M.carrier α ∈ K := by
  have ht := B.index_top
  have h1 : fsDomain M.carrier α = ZFSet.sep (fun p ↦ ∀ x ∈ p, ∃ β ∈ α, ∃ ξ ∈ aleph1In M.carrier,
      x = ZFSet.pair β ξ) (fsDomain M.carrier (aleph2In M.carrier)) := by
    ext p
    rw [ZFSet.mem_sep, mem_fsDomain (B.index_mem hα), mem_fsDomain (B.index_mem ht)]
    have hs := B.index_subset hα
    constructor
    · rintro ⟨h1, h2, h3, h4⟩
      refine ⟨⟨h1, fun x hx ↦ ?_, h3, h4⟩, fun x hx ↦ ZFSet.mem_prod.mp (h2 hx)⟩
      obtain ⟨β, hβ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (h2 hx)
      exact ZFSet.pair_mem_prod.mpr ⟨hs hβ, hξ⟩
    · rintro ⟨⟨h1, -, h3, h4⟩, h2⟩
      exact ⟨h1, fun x hx ↦ ZFSet.mem_prod.mpr (h2 x hx), h3, h4⟩
  rw [h1]
  exact h.model.sep h.domain (R := fun ρ ↦ ∀ x ∈ ρ 0, ∃ β ∈ ρ 1, ∃ ξ ∈ ρ 2, x = ZFSet.pair β ξ)
    (by bounded) [α, aleph1In M.carrier] (by simp [hαK, h.model.aleph1 hαK]) fun _ _ ↦ Iff.rfl

theorem order_mem (hα : B.Index α) (hαK : α ∈ K) : fsIterLe M.carrier B.f α ∈ K := by
  have ht := B.index_top
  have h1 : fsIterLe M.carrier B.f α = ZFSet.sep (fun x ↦ ∃ q ∈ fsDomain M.carrier α,
      ∃ p ∈ fsDomain M.carrier α, x = ZFSet.pair q p)
        (fsIterLe M.carrier B.f (aleph2In M.carrier)) := by
    have hd := domain_mono ht hα (B.index_subset hα)
    ext x
    rw [ZFSet.mem_sep]
    constructor
    · intro hx
      obtain ⟨q, hq, p, hp, rfl⟩ := ZFSet.mem_prod.mp ((B.poset hα).le_subset hx)
      obtain ⟨-, -, h1, h2⟩ := (le_iff hα).mp hx
      exact ⟨(le_iff ht).mpr ⟨hd hq, hd hp, h1, h2⟩, q, hq, p, hp, rfl⟩
    · rintro ⟨h1, q, hq, p, hp, rfl⟩
      obtain ⟨-, -, h1, h2⟩ := (le_iff ht).mp h1
      exact (le_iff hα).mpr ⟨hq, hp, h1, h2⟩
  rw [h1]
  exact h.model.sep h.le (R := fun ρ ↦ ∃ q ∈ ρ 1, ∃ p ∈ ρ 1, ρ 0 = ZFSet.pair q p) (by bounded)
    [fsDomain M.carrier α] (by simp [h.domain_mem hα hαK]) fun _ _ ↦ Iff.rfl

/-- The submodel can be extended at each of its stages. -/
theorem base (hα : B.Index α) (hαK : α ∈ K) : CccBase (B.poset hα) θ K where
  model := h.model
  ccc := h.ccc α hα
  P_mem := h.domain_mem hα hαK
  le_mem := h.order_mem hα hαK
  one_mem := h.model.countable_subset (h.model.omega_mem hαK) isCountableIn_omega ZFSet.omega_zero
  pow := by
    have hd := h.domain_mem hα hαK
    have hs := domain_mono B.index_top hα (B.index_subset hα)
    have h1 := fsDomain_mem (M := M.carrier) (B.index_mem hα)
    have h2 := fsDomain_mem (M := M.carrier) (B.index_mem B.index_top)
    have h3 : powersetIn M.carrier (fsDomain M.carrier α) = ZFSet.sep
        (fun A ↦ A ⊆ fsDomain M.carrier α)
          (powersetIn M.carrier (fsDomain M.carrier (aleph2In M.carrier))) := by
      ext A
      rw [ZFSet.mem_sep, mem_powersetIn h1, mem_powersetIn h2]
      exact ⟨fun ⟨h, h'⟩ ↦ ⟨⟨h, fun _ hx ↦ hs (h' hx)⟩, h'⟩, fun ⟨h, h'⟩ ↦ ⟨h.1, h'⟩⟩
    refine h.model.hered (x := powersetIn M.carrier (fsDomain M.carrier α)) ?_
    rw [h3]
    exact h.model.sep h.pow (R := fun ρ ↦ ρ 0 ⊆ ρ 1) (by bounded) [fsDomain M.carrier α]
      (by simp [hd]) fun _ _ ↦ Iff.rfl

variable (hG : IsGeneric (B.poset B.index_top) G)

include hG

theorem model_st (hα : B.Index α) (hαK : α ∈ K) : Model (St hG hα) θ (subSt G K hα) :=
  (h.base hα hαK).extend (res_gen hG hα)

theorem sub_st (hα : B.Index α) (hαK : α ∈ K) {x : ZFSet.{u}} (hx : x ∈ K) : x ∈ subSt G K hα :=
  (h.base hα hαK).sub (res_gen hG hα) hx

theorem ground_st (hα : B.Index α) (hαK : α ∈ K) {x A : ZFSet.{u}} (hx : x ∈ subSt G K hα)
    (hA : A ∈ K) (hxA : x ∈ A) : x ∈ K := (h.base hα hαK).ground (res_gen hG hα) hx hA hxA

theorem height_st (hα : B.Index α) (hαK : α ∈ K) :
    Model.height (St hG hα) (subSt G K hα) = Model.height M.carrier K :=
  (h.base hα hαK).height (res_gen hG hα)

/-- The restriction of the filter belongs to the extension of `K`. -/
theorem gs_mem_st (hα : B.Index α) (hαK : α ∈ K) : gs (G := G) hα ∈ subSt G K hα := by
  have hb := h.base hα hαK
  have hg := res_gen hG hα
  exact (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, NoNewReals.gDot_mem_model h.model
    hb.one_mem hb.P_mem, isName_gDot (B.poset hα).one_mem_P, val_gDot hg.toIsFilter⟩

/-- The quotients of the iteration belong to the extensions of `K`. -/
theorem quot_mem_st (hζ : B.Index ζ) (hζK : ζ ∈ K) (hα : B.Index α) (hαK : α ∈ K) :
    quot G hζ α ∈ subSt G K hζ := by
  have hs {x : ZFSet.{u}} (hx : x ∈ K) := h.sub_st hG hζ hζK hx
  exact (h.model_st hG hζ hζK).sep (hs (h.domain_mem hα hαK)) (R := fun ρ ↦ ∃ r ∈ ρ 1, r ⊆ ρ 0 ∧
    ∀ β ∈ ρ 2, ∀ ξ ∈ ρ 3, ZFSet.pair β ξ ∈ ρ 0 → ZFSet.pair β ξ ∈ r) (by bounded)
      [gs (G := G) hζ, ζ, aleph1In M.carrier]
        (by simp [h.gs_mem_st hG hζ hζK, hs hζK, hs (h.model.aleph1 hζK)]) fun _ _ ↦ Iff.rfl

/-- Subsets of `I` in the extension of `K` have tables in `K`. -/
theorem exists_table_mem (hα : B.Index α) (hαK : α ∈ K) (hC : C ∈ subSt G K hα) :
    ∃ E ∈ K, ∀ P ⊆ fsDomain M.carrier α,
      IsTable P (fsIterLe M.carrier B.f α) (B.res G α) I C E := by
  have hm := h.model_st hG hα hαK
  have hs {x : ZFSet.{u}} (hx : x ∈ K) := h.sub_st hG hα hαK hx
  have hI := h.model.trans h.index
  have hD := h.domain_mem hα hαK
  have hDM := h.model.trans hD
  have hD2 := h.model.trans h.domain
  have hg := gs_mem hG hα
  obtain ⟨E, hE, hmono, hEm⟩ := exists_decisions M _ (res_gen hG hα) (hm.trans hC) hI
  have hdt := domain_mono B.index_top hα (B.index_subset hα)
  obtain ⟨E', hE', hE'W, h1, h2⟩ := hm.witness (hs h.tables)
    (P := fun E ↦ (∀ p ∈ fsDomain M.carrier α, ∀ q ∈ fsDomain M.carrier α, ∀ i ∈ I,
      ZFSet.pair q p ∈ fsIterLe M.carrier B.f α → ZFSet.pair p i ∈ E → ZFSet.pair q i ∈ E) ∧
        ∀ i ∈ I, i ∈ C ↔ ∃ q ∈ gs (G := G) hα, ZFSet.pair q i ∈ E)
    (R := fun ρ ↦ (∀ p ∈ ρ 1, ∀ q ∈ ρ 1, ∀ i ∈ ρ 2, ZFSet.pair q p ∈ ρ 3 → ZFSet.pair p i ∈ ρ 0 →
      ZFSet.pair q i ∈ ρ 0) ∧ ∀ i ∈ ρ 2, i ∈ ρ 4 ↔ ∃ q ∈ ρ 5, ZFSet.pair q i ∈ ρ 0) (by bounded)
    [fsDomain M.carrier α, I, fsIterLe M.carrier B.f α, C, gs (G := G) hα]
    (by simp [hs hD, hs h.index, hs (h.order_mem hα hαK), hC, h.gs_mem_st hG hα hαK])
    (fun _ _ ↦ Iff.rfl) ⟨E ∩ ZFSet.prod (fsDomain M.carrier (aleph2In M.carrier)) I,
      (mem_powersetIn (prod_mem hD2 hI)).mpr ⟨inter_mem hE (prod_mem hD2 hI), fun _ hx ↦
        (ZFSet.mem_inter.mp hx).2⟩, fun p _ q hq i hi h1 h2 ↦ ZFSet.mem_inter.mpr
          ⟨hmono p q i h1 (ZFSet.mem_inter.mp h2).1, ZFSet.pair_mem_prod.mpr ⟨hdt hq, hi⟩⟩,
            fun i hi ↦ (hEm i hi).trans ⟨fun ⟨q, hq, h1⟩ ↦ ⟨q, (mem_gs hG hα).mpr hq,
              ZFSet.mem_inter.mpr ⟨h1, ZFSet.pair_mem_prod.mpr ⟨hdt hq.2, hi⟩⟩⟩,
                fun ⟨q, hq, h1⟩ ↦ ⟨q, (mem_gs hG hα).mp hq, (ZFSet.mem_inter.mp h1).1⟩⟩⟩
  have h3 := ((mem_powersetIn (prod_mem hD2 hI)).mp hE'W).2
  exact ⟨E', h.ground_st hG hα hαK hE' h.tables hE'W, fun P hP ↦ ⟨fun p hp q hq i h4 h5 ↦
    h1 p (hP hp) q (hP hq) i (ZFSet.pair_mem_prod.mp (h3 h5)).2 h4 h5, fun i hi ↦ (h2 i hi).trans
      ⟨fun ⟨q, hq, h4⟩ ↦ ⟨q, (mem_gs hG hα).mp hq, h4⟩,
        fun ⟨q, hq, h4⟩ ↦ ⟨q, (mem_gs hG hα).mpr hq, h4⟩⟩⟩⟩

omit hG in
/-- A finite set of ordinals of `K` below a limit in `K` is bounded in `K`. -/
theorem exists_bound (hα : B.Index α) (hl : IsLim α) (hαK : α ∈ K) (hζ : ζ ∈ α) (hζK : ζ ∈ K)
    {A : Set ZFSet.{u}} (hA : A.Finite) (hAK : ∀ β ∈ A, β ∈ α ∧ β ∈ K) :
    ∃ γ ∈ α, γ ∈ K ∧ ζ ⊆ γ ∧ ∀ β ∈ A, β ∈ γ := by
  have ho := B.index_ordinal hα
  have hsucc {β : ZFSet.{u}} (hβ : β ∈ α) (hβK : β ∈ K) : insert β β ∈ K := by
    have h1 : insert β β = ZFSet.sep (fun x ↦ x ∈ β ∨ x = β) α := by
      ext x
      rw [ZFSet.mem_sep, ZFSet.mem_insert_iff]
      exact ⟨fun h ↦ ⟨h.elim (fun h ↦ h ▸ hβ) (ho.isTransitive _ hβ ·), h.symm⟩, fun h ↦ h.2.symm⟩
    exact h1 ▸ h.model.sep hαK (R := fun ρ ↦ ρ 0 ∈ ρ 1 ∨ ρ 0 = ρ 1) (by bounded) [β]
      (by simp [hβK]) fun _ _ ↦ Iff.rfl
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨ζ, hζ, hζK, fun _ h ↦ h, fun _ h ↦ h.elim⟩
  | @insert a A _ _ ih =>
    obtain ⟨γ, hγ, hγK, h1, h2⟩ := ih fun β hβ ↦ hAK β (.inr hβ)
    obtain ⟨ha, haK⟩ := hAK a (.inl rfl)
    by_cases h3 : a ∈ γ
    · exact ⟨γ, hγ, hγK, h1, fun β hβ ↦ hβ.elim (fun h ↦ h ▸ h3) (h2 β)⟩
    · have h4 : γ ⊆ insert a a := by
        rcases (ho.mem hγ).mem_trichotomous (ho.mem ha) with h | h | h
        · exact fun x hx ↦ ZFSet.mem_insert_of_mem _ ((ho.mem ha).isTransitive _ h hx)
        · exact h ▸ fun x hx ↦ ZFSet.mem_insert_of_mem _ hx
        · exact (h3 h).elim
      exact ⟨_, hl a ha, hsucc ha haK, fun x hx ↦ h4 (h1 hx), fun β hβ ↦
        hβ.elim (fun h ↦ h ▸ ZFSet.mem_insert _ _) fun h ↦ h4 (h2 β h)⟩

/-- The sets which are needed to speak about patterns belong to the extensions of `K`. -/
theorem rich_st (hα : B.Index α) (hαK : α ∈ K) {O : ZFSet.{u}} (hR : Rich O K) :
    Rich O (subSt G K hα) :=
  have hs {x : ZFSet.{u}} (hx : x ∈ K) := h.sub_st hG hα hαK hx
  ⟨hs hR.base, hs hR.fins, hs hR.stems, hs hR.sets, hs hR.items⟩

end BookBase

/-- A condition whose support in `K` is contained in `ξ` is compatible over the stage `ξ` with the
conditions in `K_ξ`. -/
theorem BookBase.exists_amalgam (h : BookBase B θ K I) (hG : IsGeneric (B.poset B.index_top) G)
    (hα : B.Index α) (hαK : α ∈ K) (hξ : ξ ∈ α) (hξK : ξ ∈ K) (hp : p ∈ B.res G α)
    (hb : ∀ β ∈ dom p, β ∈ K → β ∈ ξ) (hq : q ∈ quot G (B.index_of_mem hα hξ) α)
    (hqK : q ∈ subSt G K (B.index_of_mem hα hξ)) :
    ∃ w ∈ quot G (B.index_of_mem hα hξ) α, (B.poset hα).Le w p ∧ (B.poset hα).Le w q ∧
      ∀ β η, β ∉ ξ → ZFSet.pair β η ∈ p → ZFSet.pair β η ∈ w := by
  have hξ' := B.index_of_mem hα hξ
  have hξα := B.subset_of_mem hα hξ
  obtain ⟨hqd, hqG⟩ := (mem_quot hG hξ' hα hξα).mp hq
  have hqK' := h.ground_st hG hξ' hξK hqK (h.domain_mem hα hαK) hqd
  obtain ⟨r, hr, hrp, hrq⟩ := (res_gen hG hξ').directed
    (⟨(restrict_mem_res hα hξ' hξα (res_gen hG hα) hp).1.1, restrict_mem_domain hα hξ' hξα hp.2⟩ :
      restrict p ξ ∈ B.res G ξ)
      (⟨hqG, restrict_mem_domain hα hξ' hξα hqd⟩ : restrict q ξ ∈ B.res G ξ)
  obtain ⟨w, hw, hwp, hwq, hwr, h1⟩ := IndependentSplitting.exists_amalgam hα hξ' hξα hp.2 hqd
    (fun β hβ hβ' ↦ hb β hβ (dom_subset_of_mem h.model hα hqd hqK' hβ').1) hr.2 hrp hrq
  exact ⟨w, (mem_quot hG hξ' hα hξα).mpr ⟨hw, hwr ▸ hr.1⟩, hwp, hwq, fun β η hβ h2 ↦
    (h1 β η hβ).mpr (.inl h2)⟩

variable {e h : ZFSet.{u}}

/-- **Limit stages.** If the extensions of the submodel are good at the earlier stages from `ζ` on,
then the extension at the limit is good. -/
theorem BookBase.goodAt_limit (h' : BookBase B θ K (items (aleph1In M.carrier)))
    (hG : IsGeneric (B.poset B.index_top) G) (hR : Rich (aleph1In M.carrier) K)
    (hα : B.Index α) (hl : IsLim α) (hαK : α ∈ K) (hζ : ζ ∈ α) (hζK : ζ ∈ K)
    (hZ : Z ⊆ St hG (B.index_of_mem hα hζ)) (he : e ∈ M.carrier)
    (hh : h ∈ St hG (B.index_of_mem hα hζ))
    (hgood : ∀ (ξ : ZFSet.{u}) (hξ : ξ ∈ α), ξ ∈ K → ζ ⊆ ξ →
      GoodAt (subSt G K (B.index_of_mem hα hξ)) Z (aleph1In M.carrier) e h
        (Model.height M.carrier K)) :
    GoodAt (subSt G K hα) Z (aleph1In M.carrier) e h (Model.height M.carrier K) := by
  have hζ' := B.index_of_mem hα hζ
  have hζα := B.subset_of_mem hα hζ
  have hN := ground_subset hG hζ'
  have hX := isGenExt_quot hG hζ' hα hζα
  have hδM : Model.height M.carrier K ∈ M.carrier := trans aleph1In_mem h'.model.height_mem
  have hδ {ξ : ZFSet.{u}} (hξ : B.Index ξ) (hξK : ξ ∈ K) := h'.height_st hG hξ hξK
  refine goodAt_of_forall (h'.model_st hG hα hαK) fun C hC hCe z hz hc ↦ ?_
  obtain ⟨E, hEK, hT⟩ := h'.exists_table_mem hG hα hαK hC
  have hTq {ξ : ZFSet.{u}} (hξ : B.Index ξ) := hT (quot G hξ α) ZFSet.sep_subset
  obtain ⟨Y, h1, s, h2, h3, h4⟩ := exists_shows_of_forall (K := K) hX
    (hN (h'.model.trans hEK)) (hTq hζ') (shown_mem (hN aleph1In_mem) (hN h'.model.elem.1) (hN he)
      hh (hN hδM) (hZ hz)) fun p hp ↦ by
    obtain ⟨ξ, hξ, hξK, hζξ, hb⟩ := h'.exists_bound hα hl hαK hζ hζK
      (A := {β | β ∈ dom p ∧ β ∈ K}) ((dom_finite hα hp.2).subset fun β hβ ↦ hβ.1)
        fun β hβ ↦ ⟨dom_subset hα hp.2 hβ.1, hβ.2⟩
    have hξ' := B.index_of_mem hα hξ
    have hξα := B.subset_of_mem hα hξ
    have hm := h'.model_st hG hξ' hξK
    have hs {x : ZFSet.{u}} (hx : x ∈ K) := h'.sub_st hG hξ' hξK hx
    have hXξ := isGenExt_quot hG hξ' hα hξα
    have hPξ := h'.quot_mem_st hG hξ' hξK hα hαK
    have hQ : Near (subSt G K hξ') (quot G hξ' α) (fsIterLe M.carrier B.f α) (quot G hξ' α) p :=
      ⟨hPξ, fun _ h ↦ h, hXξ.subset p hp, fun _ _ r hr _ ↦ hr, fun q hq hqK ↦
        let ⟨w, hw, h1, h2, _⟩ := h'.exists_amalgam hG hα hαK hξ hξK hp
          (fun β hβ hβK ↦ hb β ⟨hβ, hβK⟩) hq hqK
        ⟨w, hw, h1, h2⟩⟩
    obtain ⟨r, hr, hrp, s, Y, h1, h2, h3, h4, h5⟩ := exists_shows_ext hXξ hm
      (h'.rich_st hG hξ' hξK hR) hPξ (hs (h'.order_mem hα hαK)) (hs hEK)
        ((hδ hξ' hξK).symm ▸ hgood ξ hξ hξK hζξ) hCe (hTq hξ') hp hQ hz
          ((hδ hξ' hξK).symm ▸ hc)
    exact ⟨r, quot_anti hG hα hξ' hζ' hξα hζξ hr, hrp, _, mem_shown.mpr
      ⟨h2, h'.ground_st hG hξ' hξK h3 hR.items h2, h1, (hδ hξ' hξK) ▸ h5⟩, h4⟩
  exact ⟨Y, h1, s, h'.sub_st hG hα hαK h3, h4⟩

/-- **Successor stages.** If the iterand has reflections in the submodel, then the extension at the
next stage is good. -/
theorem BookBase.goodAt_succ (h' : BookBase B θ K (items (aleph1In M.carrier)))
    (hG : IsGeneric (B.poset B.index_top) G) (hR : Rich (aleph1In M.carrier) K)
    (hβ : β ∈ aleph2In M.carrier) (hβK : β ∈ K) (hβK' : insert β β ∈ K) (hg : B.Good β)
    (hZ : Z ⊆ St hG (B.index_lt hβ)) (he : e ∈ M.carrier) (hh : h ∈ St hG (B.index_lt hβ))
    (href : Reflects (subSt G K (B.index_lt hβ)) (aleph1In M.carrier) (B.rel hβ (B.res G β))
      {ξ | ξ ∈ aleph1In M.carrier ∧ ∃ q ∈ G, q ∈ fsDomain M.carrier (insert β β) ∧ β ∈ dom q ∧
        ZFSet.pair (apply q β) ξ ∈ B.rel hβ (B.res G β)})
    (hgood : GoodAt (subSt G K (B.index_lt hβ)) Z (aleph1In M.carrier) e h
      (Model.height M.carrier K)) :
    GoodAt (subSt G K (B.index_succ hβ)) Z (aleph1In M.carrier) e h
      (Model.height M.carrier K) := by
  have hl := B.index_lt hβ
  have hi := B.index_succ hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hgl := res_gen hG hl
  have hgi := res_gen hG hi
  have hX := isGenExt_quot hG hl hi hs
  have hXr := isGenExt_succ hG hβ hg
  have hm := h'.model_st hG hl hβK
  have hS {x : ZFSet.{u}} (hx : x ∈ K) := h'.sub_st hG hl hβK hx
  have hd := h'.height_st hG hl hβK
  have hd' := h'.height_st hG hi hβK'
  have hpre := (fsIter_isPreorder_iff M B.mem B.func hl (name_mem hβ)).mp hg.1
  have hname {r a b : ZFSet.{u}} (hr : r ∈ fsDomain M.carrier β) (ha : a ∈ aleph1In M.carrier)
      (hb : b ∈ aleph1In M.carrier) :=
    fsNameMem_iff_forall_generic M B.mem B.func hl (name_mem (B := B) hβ) hr ha hb
  have hres {q : ZFSet.{u}} (hq : q ∈ B.res G (insert β β)) : restrict q β ∈ B.res G β :=
    ⟨(restrict_mem_res hi hl hs hgi hq).1.1, restrict_mem_domain hi hl hs hq.2⟩
  have hdown {u v a b : ZFSet.{u}} (h : (B.poset hl).Le u v)
      (hf : FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier B.f β) (apply B.f β) v a b) :
      FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier B.f β) (apply B.f β) u a b :=
    fsNameMem_of_le (fun _ _ _ h h' ↦ (B.poset hl).le_trans h h') h hf
  have hrefl : Reflects (subSt G K hl) (quot G hl (insert β β))
      (fsIterLe M.carrier B.f (insert β β)) (B.res G (insert β β)) := by
    intro p hp
    obtain ⟨q₁, hq₁, hβ₁, h1⟩ := exists_top hβ hgi hp
    have ha₁ := (dom_apply hi hq₁.2 hβ₁).1
    obtain ⟨x, ⟨hx, q₂, hq₂, hq₂d, hβ₂, h2⟩, h3, q, hqK, hq, h4, h5⟩ := href (apply q₁ β)
      ⟨ha₁, q₁, hq₁.1, hq₁.2, hβ₁, (hpre _ hgl).1 _ ha₁⟩
    have hq₂' : q₂ ∈ B.res G (insert β β) := ⟨hq₂, hq₂d⟩
    have ha₂ := (dom_apply hi hq₂d hβ₂).1
    obtain ⟨u₁, hu₁, h6⟩ := exists_forces_rel hβ hgl h2
    obtain ⟨u₂, hu₂, h7⟩ := exists_forces_rel hβ hgl h3
    obtain ⟨u₃, hu₃, h8⟩ := exists_forces_rel hβ hgl h4
    obtain ⟨v₁, hv₁, h9, h10⟩ := hgl.directed hu₁ hu₂
    obtain ⟨v₂, hv₂, h11, h12⟩ := hgl.directed hu₃ (hres hq₁)
    obtain ⟨u, hu, h13, h14⟩ := hgl.directed hv₁ hv₂
    have huD : u ∈ fsDomain M.carrier β := hu.2
    have hlt {a b c : ZFSet.{u}} := (B.poset hl).le_trans (p := a) (q := b) (r := c)
    have hins {v y : ZFSet.{u}} (hv : v ∈ fsDomain M.carrier β) (hy : y ∈ aleph1In M.carrier) :
        insert (ZFSet.pair β y) v ∈ fsDomain M.carrier (insert β β) ∧
          restrict (insert (ZFSet.pair β y) v) β = v ∧
            β ∈ dom (insert (ZFSet.pair β y) v) ∧ apply (insert (ZFSet.pair β y) v) β = y := by
      have h1 := (insert_le (B := B) hβ hv hy (empty_mem_fsDomain (B.index_mem hi))
        ((B.poset hl).le_trans ((B.poset hl).le_one v hv) (by
          rw [show restrict (∅ : ZFSet.{u}) β = ∅ from by ext; simp [mem_restrict]]
          exact (B.poset hl).le_refl _ (B.poset hl).one_mem_P)) fun _ h ↦ by
            obtain ⟨y, hy⟩ := mem_dom.mp h
            exact (ZFSet.notMem_empty _ hy).elim).mem_left
      have h2 : ZFSet.pair β y ∈ insert (ZFSet.pair β y) v := ZFSet.mem_insert _ _
      refine ⟨h1, ?_, mem_dom.mpr ⟨y, h2⟩, apply_eq hi h1 h2⟩
      ext w
      rw [mem_restrict]
      constructor
      · rintro ⟨h3, γ, hγ, η, rfl⟩
        rcases ZFSet.mem_insert_iff.mp h3 with h3 | h3
        · exact (ZFSet.mem_irrefl β ((ZFSet.pair_inj.mp h3).1 ▸ hγ)).elim
        · exact h3
      · intro h3
        obtain ⟨γ, hγ, η, -, rfl⟩ := ZFSet.mem_prod.mp
          (((mem_fsDomain (B.index_mem hl)).mp hv).2.1 h3)
        exact ⟨ZFSet.mem_insert_of_mem _ h3, γ, hγ, η, rfl⟩
    obtain ⟨h15, h16, h17, h18⟩ := hins huD hx
    obtain ⟨h19, h20, h21, h22⟩ := hins (empty_mem_fsDomain (B.index_mem hl)) hq
    have hpq₁ : (B.poset hi).Le (insert (ZFSet.pair β x) u) q₁ :=
      insert_le hβ huD hx hq₁.2 (hlt h14 h12) fun _ _ ↦ hdown (hlt h13 h10) h7
    refine ⟨insert (ZFSet.pair β x) u, ?_, (B.poset hi).le_trans hpq₁ h1,
      insert (ZFSet.pair β q) ∅, ?_, (mem_quot hG hl hi hs).mpr ⟨h19, h20.symm ▸ hgl.one_mem.1⟩,
        insert_le hβ huD hx h19 (h20.symm ▸ (B.poset hl).le_one u huD) fun _ _ ↦
          h22.symm ▸ hdown (hlt h14 h11) h8, fun r hr hrK hrq ↦ ?_⟩
    · have hu' : u ∈ B.res G (insert β β) := ⟨hu.1, domain_mono hi hl hs hu.2⟩
      obtain ⟨q₃, hq₃, h23, h24⟩ := hgi.directed hq₂' hu'
      obtain ⟨-, -, h25, h26⟩ := (le_iff hi).mp h24
      obtain ⟨-, -, h27, h28⟩ := (le_iff hi).mp h23
      have hβ₃ := h27 hβ₂
      have ha₃ := (dom_apply hi hq₃.2 hβ₃).1
      have hr₃ : (B.poset hl).Le (restrict q₃ β) u := by
        have h29 := fsIter_le_restrict (book := B.f) hi hl hs h24
        have h30 : restrict u β = u := by
          have := h16
          ext w
          rw [mem_restrict]
          refine ⟨fun h ↦ h.1, fun h3 ↦ ?_⟩
          obtain ⟨γ, hγ, η, -, rfl⟩ := ZFSet.mem_prod.mp
            (((mem_fsDomain (B.index_mem hl)).mp huD).2.1 h3)
          exact ⟨h3, γ, hγ, η, rfl⟩
        rwa [h30] at h29
      have hrd := restrict_mem_domain hi hl hs hq₃.2
      refine hgi.upward hq₃ h15 ((le_iff hi).mpr ⟨hq₃.2, h15, fun γ hγ ↦ ?_, fun γ hγ hgγ ↦ ?_⟩)
      · obtain ⟨y, hy⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_insert_iff.mp hy with hy | hy
        · exact (ZFSet.pair_inj.mp hy).1 ▸ hβ₃
        · exact h25 (mem_dom.mpr ⟨y, hy⟩)
      · obtain ⟨y, hy⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_insert_iff.mp hy with hy' | hy'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy'
          rw [h18]
          refine (hname hrd ha₃ hx).mpr fun L hL hrL ↦ ?_
          have h31 := (hname hrd ha₃ ha₂).mp (h28 _ hβ₂ hgγ) L hL hrL
          have h32 := (hname hrd ha₂ hx).mp (hdown (hlt hr₃ (hlt h13 h9)) h6) L hL hrL
          exact (hpre L hL).2.2 _ _ _ h31 h32
        · rw [apply_eq hi h15 hy, ← apply_eq hl huD hy']
          exact h26 γ (mem_dom.mpr ⟨y, hy'⟩) hgγ
    · have h0 := (h'.base hl hβK).one_mem
      refine hm.finite_mem hqK (by simp) fun w hw ↦ ?_
      rcases ZFSet.mem_insert_iff.mp hw with rfl | hw
      · exact hm.pair (hS hβK) hqK
      · exact (ZFSet.notMem_empty _ hw).elim
    · obtain ⟨hrd, hrG⟩ := (mem_quot hG hl hi hs).mp hr
      have hrd' := restrict_mem_domain hi hl hs hrd
      have hrK' := h'.ground_st hG hl hβK hrK (h'.domain_mem hi hβK') hrd
      have hβr := ((le_iff hi).mp hrq).2.2.1 h21
      have har := (dom_apply hi hrd hβr).1
      have h23 := rel_of_le hβ hg hgl hrq h21 ⟨hrG, hrd'⟩
      rw [h22] at h23
      obtain ⟨t, ht, h24, h25⟩ := h5 _ har (hS (dom_subset_of_mem h'.model hi hrd hrK' hβr).2) h23
      obtain ⟨w₁, hw₁, h26⟩ := exists_forces_rel hβ hgl h24
      obtain ⟨w₂, hw₂, h27⟩ := exists_forces_rel hβ hgl h25
      obtain ⟨w₃, hw₃, h28, h29⟩ := hgl.directed hw₁ hw₂
      obtain ⟨w₄, hw₄, h30, h31⟩ := hgl.directed hu
        (⟨hrG, hrd'⟩ : restrict r β ∈ B.res G β)
      obtain ⟨w, hw, h32, h33⟩ := hgl.directed hw₃ hw₄
      obtain ⟨h34, h35, -, -⟩ := hins hw.2 ht
      exact ⟨insert (ZFSet.pair β t) w, (mem_quot hG hl hi hs).mpr ⟨h34, h35.symm ▸ hw.1⟩,
        insert_le hβ hw.2 ht h15 (h16.symm ▸ hlt h33 h30) fun _ _ ↦
          h18.symm ▸ hdown (hlt h32 h28) h26,
        insert_le hβ hw.2 ht hrd (hlt h33 h31) fun _ _ ↦ hdown (hlt h32 h29) h27⟩
  rw [← hd']
  refine GoodAt.extend hX hm (h'.rich_st hG hl hβK hR) (h'.model_st hG hi hβK')
    (fun x hx hxK ↦ h'.sub_st hG hi hβK' (h'.ground_st hG hl hβK hxK hR.items hx))
      (hd'.trans hd.symm) (h'.quot_mem_st hG hl hβK hi hβK') (hS (h'.order_mem hi hβK'))
        (fun C hC _ ↦ ?_) hrefl hZ (ground_subset hG hl he) hh (hd.symm ▸ hgood)
  obtain ⟨E, hE, hT⟩ := h'.exists_table_mem hG hi hβK' hC
  exact ⟨E, hS hE, hT _ ZFSet.sep_subset⟩

/-- The stages at which the iterand is the poset of finite partial functions from `ω₁` to `2` have
reflections in the submodel. -/
theorem BookBase.reflects_cohenAt (h : BookBase B θ K I)
    (hG : IsGeneric (B.poset B.index_top) G) (hβ : β ∈ aleph2In M.carrier) (hβK : β ∈ K)
    (hg : B.Good β) {c : ZFSet.{u}} (hc : IsCohenCode M c) (hcK : c ∈ K)
    (hQK : cohen M.carrier ∈ K) (hC : CohenAt B c hβ) :
    Reflects (subSt G K (B.index_lt hβ)) (aleph1In M.carrier) (B.rel hβ (B.res G β))
      {ξ | ξ ∈ aleph1In M.carrier ∧ ∃ q ∈ G, q ∈ fsDomain M.carrier (insert β β) ∧ β ∈ dom q ∧
        ZFSet.pair (apply q β) ξ ∈ B.rel hβ (B.res G β)} := by
  have hl := B.index_lt hβ
  have hX := isGenExt_succ hG hβ hg
  have hm := h.model_st hG hl hβK
  have he := cohen_eq (M := M) (aleph1_st hG hl)
  have hS {x : ZFSet.{u}} (hx : x ∈ K) := h.sub_st hG hl hβK hx
  have hle : ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ∀ p ∈ cohen (St hG hl),
      ∀ q ∈ cohen (St hG hl), ZFSet.pair ξ p ∈ c → ZFSet.pair η q ∈ c →
        (ZFSet.pair ξ η ∈ B.rel hβ (B.res G β) ↔ ZFSet.pair p q ∈ cohenLe (St hG hl)) :=
    fun ξ hξ η hη p hp q hq h1 h2 ↦ by
      rw [hC _ (res_gen hG hl) ξ hξ η hη p (he ▸ hp) q (he ▸ hq) h1 h2, pair_mem_cohenLe]
      exact ⟨fun h ↦ ⟨hp, hq, h⟩, fun h ↦ h.2.2⟩
  have hX' := hX.of_copy (Q := cohen (St hG hl)) cohen_mem cohenLe_mem
    (ground_subset hG hl hc.mem) (he ▸ hc.total) (he ▸ hc.surj) hle
  exact Reflects.of_copy hX hm (hS (h.model.aleph1 hβK)) (he ▸ hS hQK) (hS hcK) (he ▸ hc.total)
    (he ▸ hc.surj) hle (reflects_cohen hX' hm (hS hβK))

end TopologyByExample.GoodnessModels
