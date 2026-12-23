/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.ListedBook
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Crosswalk.AssertDecl
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerSouslin.Book
import all TopologyByExample.Forcing.HechlerQSet.Book
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Listed iterations whose stages have a given property

`Book.exists_companions` constructs a finite support iteration of length `ω₂` which uses companions
of listed relations. The companion is found in the intermediate model. Here we add a definable
property of partial orders in the ground model which all stages of the iteration must have. So the
name for the companion is chosen in the ground model, such that the next stage has the property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

variable {M : CTM.{u}}

private theorem restrict_restrict' {p β γ : ZFSet.{u}} (hs : β ⊆ γ) :
    restrict (restrict p γ) β = restrict p β := by
  ext z
  simp only [mem_restrict]
  exact ⟨fun ⟨⟨h, _⟩, h'⟩ ↦ ⟨h, h'⟩, fun ⟨h, β, hβ, ξ, he⟩ ↦ ⟨⟨h, β, hs hβ, ξ, he⟩, β, hβ, ξ, he⟩⟩

/-- The order of a stage depends only on the values of the bookkeeping function below the stage. -/
theorem fsIterLe_congr {B B' : Book M} {α : ZFSet.{u}} (hα : B.Index α)
    (h : ∀ β ∈ α, apply B'.f β = apply B.f β) :
    fsIterLe M.carrier B'.f α = fsIterLe M.carrier B.f α := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    have key (β) (hβ : β ∈ α) : fsIterLe M.carrier B'.f β = fsIterLe M.carrier B.f β :=
      ih β hβ (B.index_of_mem hα hβ) fun γ hγ ↦ h γ (B.subset_of_mem hα hβ hγ)
    have hs := B.index_subset hα
    have hm := B.index_mem hα
    have hp (p q : ZFSet.{u}) : ZFSet.pair p q ∈ fsIterLe M.carrier B'.f α ↔
        ZFSet.pair p q ∈ fsIterLe M.carrier B.f α := by
      rw [mem_fsIterLe_iff hs hm, mem_fsIterLe_iff hs hm]
      refine and_congr_right fun _ ↦ and_congr_right fun hq ↦ and_congr_right fun _ ↦
        forall₂_congr fun β hβ ↦ ?_
      have hβα := ((mem_fsDomain_iff_dom_subset hm aleph2In_mem hs).mp hq).2 hβ
      rw [key β hβα, h β hβα]
    ext z
    constructor
    · intro hz
      obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp ((B'.poset hα).le_subset hz)
      exact (hp p q).mp hz
    · intro hz
      obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp ((B.poset hα).le_subset hz)
      exact (hp p q).mpr hz

/-- One value of a bookkeeping function, and the later ones, can be changed. -/
theorem exists_update (B : Book M) {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier) :
    ∃ B' : Book M, (∀ β ∈ α, apply B'.f β = apply B.f β) ∧ apply B'.f α = F := by
  have hαM := trans aleph2In_mem hα
  have hFM := trans fsNicePreorders_mem hF
  have hBf := isFunction_of_isFunc B.func
  have hd := dom_eq_of_isFunc B.func
  let f := restrict B.f α ∪ ZFSet.prod (aleph2In M.carrier \ α) {F}
  have hf (β v : ZFSet.{u}) : ZFSet.pair β v ∈ f ↔
      ZFSet.pair β v ∈ B.f ∧ β ∈ α ∨ (β ∈ aleph2In M.carrier ∧ β ∉ α) ∧ v = F := by
    rw [ZFSet.mem_union, pair_mem_restrict, ZFSet.pair_mem_prod, ZFSet.mem_sdiff,
      ZFSet.mem_singleton]
  have hfun : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) f := by
    refine ⟨fun z hz ↦ ?_, fun β hβ ↦ ?_⟩
    · rcases ZFSet.mem_union.mp hz with h | h
      · exact B.func.1 (mem_restrict.mp h).1
      · obtain ⟨β, hβ, v, hv, rfl⟩ := ZFSet.mem_prod.mp h
        exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sdiff.mp hβ).1, ZFSet.mem_singleton.mp hv ▸ hF⟩
    · by_cases h : β ∈ α
      · refine ⟨apply B.f β, (hf _ _).mpr (.inl ⟨pair_apply_mem hBf (hd.symm ▸ hβ), h⟩),
          fun v hv ↦ ?_⟩
        rcases (hf _ _).mp hv with h' | h'
        exacts [(apply_eq_of_mem hBf h'.1).symm, (h'.1.2 h).elim]
      · refine ⟨F, (hf _ _).mpr (.inr ⟨⟨hβ, h⟩, rfl⟩), fun v hv ↦ ?_⟩
        rcases (hf _ _).mp hv with h' | h'
        exacts [(h h'.2).elim, h'.2]
  have hfm : f ∈ M.carrier := union_mem (restrict_mem B.mem hαM)
    (prod_mem (sdiff_mem aleph2In_mem hαM) (singleton_mem hFM))
  have hfi := isFunction_of_isFunc hfun
  refine ⟨⟨f, hfm, hfun⟩, fun β hβ ↦ ?_, ?_⟩
  · have hβ₂ := isOrdinal_aleph2In.isTransitive _ hα hβ
    exact apply_eq_of_mem hfi
      ((hf _ _).mpr (.inl ⟨pair_apply_mem hBf (hd.symm ▸ hβ₂), hβ⟩))
  · exact apply_eq_of_mem hfi ((hf _ _).mpr (.inr ⟨⟨hα, ZFSet.mem_irrefl α⟩, rfl⟩))

/-- The order of a successor stage in terms of the stage before. -/
private theorem pair_mem_succ_iff (B : Book M) {α p q : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) :
    ZFSet.pair p q ∈ fsIterLe M.carrier B.f (insert α α) ↔
      p ∈ fsDomain M.carrier (insert α α) ∧ q ∈ fsDomain M.carrier (insert α α) ∧ dom q ⊆ dom p ∧
        ZFSet.pair (restrict p α) (restrict q α) ∈ fsIterLe M.carrier B.f α ∧
          (α ∈ dom q → B.Good α → FSNameMem (fsDomain M.carrier α) (fsIterLe M.carrier B.f α)
            (apply B.f α) (restrict p α) (apply p α) (apply q α)) := by
  have hi := B.index_succ hα
  have hi' := B.index_lt hα
  have hs : α ⊆ insert α α := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  rw [mem_fsIterLe_iff (B.index_subset hi) (B.index_mem hi)]
  refine and_congr_right fun hp ↦ and_congr_right fun hq ↦ and_congr_right fun hd ↦ ?_
  have hpf := ((mem_fsDomain (B.index_mem hi)).mp hp).2.2.1
  have hqf := ((mem_fsDomain (B.index_mem hi)).mp hq).2.2.1
  have hqd := ((mem_fsDomain_iff_dom_subset (B.index_mem hi) aleph2In_mem
    (B.index_subset hi)).mp hq).2
  rw [mem_fsIterLe_iff (B.index_subset hi') (B.index_mem hi')]
  have hr {β} (hβ : β ∈ α) (hβq : β ∈ dom q) :
      restrict (restrict p α) β = restrict p β ∧ apply (restrict p α) β = apply p β ∧
        apply (restrict q α) β = apply q β :=
    ⟨restrict_restrict' (B.subset_of_mem hi' hβ), apply_restrict hpf (hd hβq) hβ,
      apply_restrict hqf hβq hβ⟩
  constructor
  · intro h
    refine ⟨⟨restrict_mem_domain hi hi' hs hp, restrict_mem_domain hi hi' hs hq, ?_, ?_⟩, h α⟩
    · intro β hβ
      rw [dom_restrict, ZFSet.mem_inter] at hβ ⊢
      exact ⟨hd hβ.1, hβ.2⟩
    · intro β hβ
      rw [dom_restrict, ZFSet.mem_inter] at hβ
      obtain ⟨h1, h2, h3⟩ := hr hβ.2 hβ.1
      rw [h1, h2, h3]
      exact h β hβ.1
  · rintro ⟨⟨-, -, -, h⟩, h'⟩ β hβ
    rcases ZFSet.mem_insert_iff.mp (hqd hβ) with rfl | hβα
    · exact h' hβ
    · obtain ⟨h1, h2, h3⟩ := hr hβα hβ
      have h := h β (by rw [dom_restrict, ZFSet.mem_inter]; exact ⟨hβ, hβα⟩)
      rwa [h1, h2, h3] at h

private theorem exists_good (M : CTM.{u}) : ∃ R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
    Definable3 M.carrier R ∧ ∀ α ∈ aleph2In M.carrier, ∀ l, ∀ F ∈ fsNicePreorders M.carrier,
      R α l F ↔ FSStageGood M.carrier α l F := by
  let f : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 0
  have h := (pureDelta0_fsStageGood.reindex f).toDefinablePred (M := M.carrier)
  have h := (((h.spec (empty_mem M.carrier)).spec fsCntFuns_mem).spec
    (fsDomain_mem aleph2In_mem)).spec aleph1In_mem
  exact ⟨_, h.of_iff fun ρ _ ↦ Iff.rfl, fun α hα l F hF ↦ (fsStageGood_iff_raw
    (trans aleph2In_mem hα) (isOrdinal_aleph2In.isTransitive _ hα) hF).symm⟩

/-- A definable property of the next stage is a definable property of the stage and the name. -/
private theorem exists_definable_next {Inv : ZFSet.{u} → ZFSet.{u} → Prop}
    (hInv : Definable2 M.carrier Inv) : ∃ I : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      Definable3 M.carrier I ∧ ∀ (B : Book M), ∀ α ∈ aleph2In M.carrier,
        (I α (fsIterLe M.carrier B.f α) (apply B.f α) ↔
          Inv (fsDomain M.carrier (insert α α)) (fsIterLe M.carrier B.f (insert α α))) := by
  obtain ⟨R, hR, hRG⟩ := exists_good M
  have hP₂ : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem aleph2In_mem
  set P₂ := fsDomain M.carrier (aleph2In M.carrier) with hP₂e
  refine ⟨fun α l F ↦ ∃ D ∈ M.carrier, ∃ E ∈ M.carrier,
    (∀ p ∈ M.carrier, p ∈ D ↔ p ∈ P₂ ∧ dom p ⊆ insert α α) ∧
    (∀ z ∈ M.carrier, z ∈ E ↔ ∃ p ∈ D, ∃ q ∈ D, z = ZFSet.pair p q ∧ dom q ⊆ dom p ∧
      ZFSet.pair (restrict p α) (restrict q α) ∈ l ∧ (α ∈ dom q → R α l F →
        ∃ x ∈ M.carrier, ∃ y ∈ M.carrier, ZFSet.pair α x ∈ p ∧ ZFSet.pair α y ∈ q ∧
          ∀ u ∈ P₂, dom u ⊆ α → ZFSet.pair u (restrict p α) ∈ l → ∃ r ∈ P₂, dom r ⊆ α ∧
            ZFSet.pair r u ∈ l ∧ ∃ S ∈ M.carrier, ZFSet.pair (ZFSet.pair x y) S ∈ F ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ l)) ∧ Inv D E, ?_, ?_⟩
  · zfdef [hR, hInv]
  intro B α hα
  have hi := B.index_succ hα
  have hi' := B.index_lt hα
  have hαM := B.index_mem hi'
  have hsM := B.index_mem hi
  have hFn := name_mem (B := B) hα
  have hFM : apply B.f α ∈ M.carrier := trans fsNicePreorders_mem hFn
  have hD : fsDomain M.carrier (insert α α) ∈ M.carrier := fsDomain_mem hsM
  have hE : fsIterLe M.carrier B.f (insert α α) ∈ M.carrier := fsIterLe_mem B.mem B.func hi
  have hdα {p} : p ∈ fsDomain M.carrier α ↔ p ∈ P₂ ∧ dom p ⊆ α :=
    mem_fsDomain_iff_dom_subset hαM aleph2In_mem (B.index_subset hi')
  have hds {p} : p ∈ fsDomain M.carrier (insert α α) ↔ p ∈ P₂ ∧ dom p ⊆ insert α α :=
    mem_fsDomain_iff_dom_subset hsM aleph2In_mem (B.index_subset hi)
  have hFf := (mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hFn |>.2
  have hFi := isFunction_of_isFunc hFf
  -- the condition at the last coordinate
  have hlast {p q} (hp : p ∈ fsDomain M.carrier (insert α α))
      (hq : q ∈ fsDomain M.carrier (insert α α)) (hd : dom q ⊆ dom p) (hαq : α ∈ dom q) :
      (∃ x ∈ M.carrier, ∃ y ∈ M.carrier, ZFSet.pair α x ∈ p ∧ ZFSet.pair α y ∈ q ∧
        ∀ u ∈ P₂, dom u ⊆ α → ZFSet.pair u (restrict p α) ∈ fsIterLe M.carrier B.f α →
          ∃ r ∈ P₂, dom r ⊆ α ∧ ZFSet.pair r u ∈ fsIterLe M.carrier B.f α ∧
            ∃ S ∈ M.carrier, ZFSet.pair (ZFSet.pair x y) S ∈ apply B.f α ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ fsIterLe M.carrier B.f α) ↔
      FSNameMem (fsDomain M.carrier α) (fsIterLe M.carrier B.f α) (apply B.f α) (restrict p α)
        (apply p α) (apply q α) := by
    have hpf := ((mem_fsDomain hsM).mp hp).2.2.1
    have hqf := ((mem_fsDomain hsM).mp hq).2.2.1
    obtain ⟨hx, hxp⟩ := dom_apply hi hp (hd hαq)
    obtain ⟨hy, hyq⟩ := dom_apply hi hq hαq
    have hxy := pair_apply_mem hFi ((dom_eq_of_isFunc hFf).symm ▸
      ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)
    have hO := aleph1In_mem (M := M.carrier)
    unfold FSNameMem
    constructor
    · rintro ⟨x, -, y, -, h1, h2, h⟩ u hu hup
      rw [apply_eq_of_mem hpf h1, apply_eq_of_mem hqf h2]
      obtain ⟨r, hr, hrd, hru, S, -, hS, t, ht, ht2, htd, hrt⟩ :=
        h u (hdα.mp hu).1 (hdα.mp hu).2 hup
      exact ⟨r, hdα.mpr ⟨hr, hrd⟩, hru, t, (apply_eq_of_mem hFi hS).symm ▸ ht,
        hdα.mpr ⟨ht2, htd⟩, hrt⟩
    · intro h
      refine ⟨_, trans hO hx, _, trans hO hy, hxp, hyq, fun u hu hud hup ↦ ?_⟩
      obtain ⟨r, hr, hru, t, ht, htd, hrt⟩ := h u (hdα.mpr ⟨hu, hud⟩) hup
      have hSM : apply (apply B.f α) (ZFSet.pair (apply p α) (apply q α)) ∈ M.carrier :=
        trans (cntSubsetsIn_mem hP₂) (apply_mem_codomain hFf (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩))
      exact ⟨r, (hdα.mp hr).1, (hdα.mp hr).2, hru, _, hSM, hxy, t, ht, (hdα.mp htd).1,
        (hdα.mp htd).2, hrt⟩
  have hext {a b : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
      (h : ∀ v ∈ M.carrier, v ∈ a ↔ v ∈ b) : a = b :=
    ZFSet.ext fun v ↦ ⟨fun hv ↦ (h v (trans ha hv)).mp hv, fun hv ↦ (h v (trans hb hv)).mpr hv⟩
  have hEz (z : ZFSet.{u}) : z ∈ fsIterLe M.carrier B.f (insert α α) ↔
      ∃ p ∈ fsDomain M.carrier (insert α α), ∃ q ∈ fsDomain M.carrier (insert α α),
        z = ZFSet.pair p q ∧ dom q ⊆ dom p ∧
          ZFSet.pair (restrict p α) (restrict q α) ∈ fsIterLe M.carrier B.f α ∧
            (α ∈ dom q → R α (fsIterLe M.carrier B.f α) (apply B.f α) →
              ∃ x ∈ M.carrier, ∃ y ∈ M.carrier, ZFSet.pair α x ∈ p ∧ ZFSet.pair α y ∈ q ∧
                ∀ u ∈ P₂, dom u ⊆ α → ZFSet.pair u (restrict p α) ∈ fsIterLe M.carrier B.f α →
                  ∃ r ∈ P₂, dom r ⊆ α ∧ ZFSet.pair r u ∈ fsIterLe M.carrier B.f α ∧
                    ∃ S ∈ M.carrier, ZFSet.pair (ZFSet.pair x y) S ∈ apply B.f α ∧
                      ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ α ∧
                        ZFSet.pair r t ∈ fsIterLe M.carrier B.f α) := by
    constructor
    · intro hz
      obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp ((B.poset hi).le_subset hz)
      obtain ⟨hp, hq, hd, h1, h2⟩ := (pair_mem_succ_iff B hα).mp hz
      exact ⟨p, hp, q, hq, rfl, hd, h1, fun h h' ↦
        (hlast hp hq hd h).mpr (h2 h ((hRG α hα _ _ hFn).mp h'))⟩
    · rintro ⟨p, hp, q, hq, rfl, hd, h1, h2⟩
      exact (pair_mem_succ_iff B hα).mpr ⟨hp, hq, hd, h1, fun h h' ↦
        (hlast hp hq hd h).mp (h2 h ((hRG α hα _ _ hFn).mpr h'))⟩
  constructor
  · rintro ⟨D, hDM, E, hEM, h1, h2, h⟩
    obtain rfl := hext hDM hD fun v hv ↦ (h1 v hv).trans hds.symm
    obtain rfl := hext hEM hE fun v hv ↦ (h2 v hv).trans (hEz v).symm
    exact h
  · exact fun h ↦ ⟨_, hD, _, hE, fun _ _ ↦ hds, fun z _ ↦ hEz z, h⟩

/-- **Listed iterations whose stages have a given property.** Let `Inv` be a definable property of
partial orders which passes to limit stages. Suppose that each iteration whose first stages have the
property can be continued by a companion of a given listed relation such that the next stage has the
property. Then there is an iteration as in `Book.exists_companions` all of whose stages have the
property. -/
theorem exists_companions_of_invariant (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {c : ZFSet.{u}}
    (hc : c ∈ M.carrier) {Inv : ZFSet.{u} → ZFSet.{u} → Prop} (hInv : Definable2 M.carrier Inv)
    (hlim : ∀ (B : Book M) (α : ZFSet.{u}), B.Index α →
      (∀ β ∈ aleph2In M.carrier, α ≠ insert β β) →
        (∀ β ∈ α, Inv (fsDomain M.carrier β) (fsIterLe M.carrier B.f β)) →
          Inv (fsDomain M.carrier α) (fsIterLe M.carrier B.f α))
    (hex : ∀ (B : Book M) (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      (∀ β ∈ insert α α, Inv (fsDomain M.carrier β) (fsIterLe M.carrier B.f β)) →
        ∀ F₀ ∈ fsNicePreorders M.carrier, ∃ B' : Book M,
          (∀ β ∈ α, apply B'.f β = apply B.f β) ∧
          (∀ K, ∀ hK : IsGeneric (B'.poset (B'.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B'.rel hα K) (B'.listed (B'.index_lt hα) F₀ K) (aleph1In M.carrier) c)) ∧
          Inv (fsDomain M.carrier (insert α α)) (fsIterLe M.carrier B'.f (insert α α))) :
    ∃ B : Book M,
      (∀ α, B.Index α → Inv (fsDomain M.carrier α) (fsIterLe M.carrier B.f α)) ∧
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∃ F ∈ fsNicePreorders M.carrier, ∀ K,
        ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
          (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c)) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
        ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K,
          ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
            (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K) (aleph1In M.carrier) c) := by
  obtain ⟨raw, hr, hrf, hrh⟩ := exists_fsBookkeeping_of_gch (M := M.carrier) hGCH
  obtain ⟨θ, hθ⟩ := FSBook.exists_formula_pair hΘ
  obtain ⟨I, hI, hIB⟩ := exists_definable_next hInv
  have hri := isFunction_of_isFunc hrf
  have hNM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  let L (α l F₀ F : ZFSet.{u}) := FSBook.Loc M.carrier θ (ZFSet.pair F₀ c) α l ∅ F
  let P (α l F : ZFSet.{u}) :=
    (∃ F₀ ∈ fsNicePreorders M.carrier, ZFSet.pair α F₀ ∈ raw ∧ L α l F₀ F) ∧ I α l F
  have hP : Definable3 M.carrier P :=
    -- the variables of the first part are `F₀, α, l, F`
    ((DefinablePred.bex_const trans hNM
      ((Delta0Pred.pair_mem_const trans nonempty hr 1 0).toDefinable.and
        (FSBook.definable_loc_pair (M := M.carrier) θ hc 1 2 3 0))).and hI).of_iff
          fun _ _ ↦ Iff.rfl
  obtain ⟨C, hC, hu, hs⟩ := FSBook.exists_choice (M := M.carrier) hNM FSBook.empty_nice hP
  obtain ⟨book, hb, hbf, hbC⟩ := b3_exists_dynamic_fsBook hC hu
  let B : Book M := ⟨book, hb, hbf⟩
  have hpM {F₀ : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier) : ZFSet.pair F₀ c ∈ M.carrier :=
    pair_mem (trans hNM hF₀) hc
  have hL (B : Book M) {F₀ α : ZFSet.{u}} (hF₀ : F₀ ∈ fsNicePreorders M.carrier)
      (hα : α ∈ aleph2In M.carrier) : L α (fsIterLe M.carrier B.f α) F₀ (apply B.f α) ↔
        ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, Θ (M.extend _ hK).carrier
          (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F₀ K) (aleph1In M.carrier) c) := by
    have hF := name_mem (B := B) hα
    refine (FSBook.loc_iff_realize M B.mem B.func (hpM hF₀) hF hα).trans
      (forall₂_congr fun K hK ↦ ?_)
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hG : genericSet (FSBook.before M B.mem B.func hα) K ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hE {F : ZFSet.{u}} (hF : F ∈ fsNicePreorders M.carrier) :=
      fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs hF hG
    exact hθ _ (trans (M := (M.extend _ hK).carrier)) _ (hs (trans hNM hF)) F₀
      (hs (trans hNM hF₀)) _ hG _ (hs aleph1In_mem) c (hs hc)
      (hs (hpM hF₀)) _ (hE hF) _ (hE hF₀)
      (FSBook.mem_evalRel_iff hF) (FSBook.mem_evalRel_iff hF₀)
  have hraw {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (h : apply raw α = F) :
      ZFSet.pair α F ∈ raw := h ▸ pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hα)
  have hbP (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier)
      (h : ∀ β ∈ insert α α, Inv (fsDomain M.carrier β) (fsIterLe M.carrier B.f β)) :
      P α (fsIterLe M.carrier B.f α) (apply B.f α) := by
    refine hs _ _ _ (hbC α hα) ?_
    have hF₀ := apply_mem_codomain hrf hα
    obtain ⟨B', hB, h1, h2⟩ := hex B α hα h _ hF₀
    have he := fsIterLe_congr (B.index_lt hα) hB
    refine ⟨apply B'.f α, name_mem hα, ⟨_, hF₀, hraw hα rfl, ?_⟩, ?_⟩
    · exact he ▸ (hL B' hF₀ hα).mpr h1
    · exact he ▸ (hIB B' α hα).mpr h2
  have hinv (α : ZFSet.{u}) (hα : B.Index α) :
      Inv (fsDomain M.carrier α) (fsIterLe M.carrier B.f α) := by
    induction α using ZFSet.inductionOn with
    | _ α ih =>
      have ih (β) (hβ : β ∈ α) := ih β hβ (B.index_of_mem hα hβ)
      by_cases h : ∃ β ∈ aleph2In M.carrier, α = insert β β
      · obtain ⟨β, hβ, rfl⟩ := h
        exact (hIB B β hβ).mp (hbP β hβ ih).2
      · push Not at h
        exact hlim B α hα h ih
  have hbP (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :=
    hbP α hα fun β hβ ↦ hinv β (B.index_of_mem (B.index_succ hα) hβ)
  refine ⟨B, hinv, fun α hα ↦ ?_, fun F hF γ hγ ↦ ?_⟩
  · obtain ⟨⟨F₀, hF₀, -, h⟩, -⟩ := hbP α hα
    exact ⟨F₀, hF₀, (hL B hF₀ hα).mp h⟩
  · obtain ⟨α, hα, hγα, hrα⟩ := hrh F hF γ hγ
    obtain ⟨⟨F₀, hF₀, hr₀, h⟩, -⟩ := hbP α hα
    obtain rfl := hri.2 _ _ _ hr₀ (hraw hα hrα)
    exact ⟨α, hα, hγα, (hL B hF₀ hα).mp h⟩

assert_standard_axioms exists_companions_of_invariant

end TopologyByExample.Forcing.Book
