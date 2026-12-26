/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideBook
public import TopologyByExample.Forcing.CompactnessFails.WideRecursion
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.Layer026
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.Examples.MartinAxiom

/-!
# Stages of finite support iterations of large posets

This file collects facts about restrictions of conditions, common extensions, the generic filter of
an iterand, and the subsets of a countable set which are added at a limit stage.

* `Frame.extend_subset`: later extensions contain the earlier ones.
* `Frame.no_new_limit`: at a limit stage of large cofinality no subset of a countable set is added.
* `Frame.stage_generic`: the last coordinates form a generic filter of the iterand.

The proofs are adapted from `TopologyByExample.Forcing.HechlerIteration.Cond`,
`TopologyByExample.Forcing.QSetIteration.Limit` and
`TopologyByExample.Forcing.Examples.MartinAxiom`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Frame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : Frame M) {α β γ : ZFSet.{u}}

/-- Every stage is an ordinal. -/
theorem ordinal (hα : α ∈ insert I.L I.L) : ZFSet.IsOrdinal α := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  · exact I.L_ord
  · exact I.L_ord.mem h

/-- Elements of a stage are stages. -/
theorem stage_of_mem (hα : α ∈ insert I.L I.L) (h : β ∈ α) : β ∈ insert I.L I.L :=
  ZFSet.mem_insert_of_mem _ (I.stage_subset hα h)

/-- The part of a filter below a stage. -/
def res (G : Set ZFSet.{u}) (β : ZFSet.{u}) : Set ZFSet.{u} := {p | p ∈ G ∧ p ∈ I.conds β}

/-- A condition is extended at the last coordinate of a successor stage by a value that is forced
to be strong enough. -/
theorem insert_spec {book β u ζ : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hβ2 : β ∈ I.L)
    (hβIns : insert β β ∈ insert I.L I.L)
    (hu : u ∈ I.conds β) (hζ1 : ζ ∈ I.W) :
    let w := insert (ZFSet.pair β ζ) u
    w ∈ I.conds (insert β β) ∧ restrict w β = u ∧ ∀ p ∈ I.conds (insert β β),
      (I.poset book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).Le u (restrict p β) →
      (I.Good β (I.le book β) (apply book β) → β ∈ dom p →
        FSNameMem (I.conds β) (I.le book β) (apply book β) u ζ (apply p β)) →
      (I.poset book hBookM hBookFunc (insert β β) hβIns).Le w p := by
  intro w
  have hβM : β ∈ M := TransitiveModel.trans I.L_mem hβ2
  have hInsM : insert β β ∈ M := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have h1M : I.W ∈ M := I.W_mem
  obtain ⟨huM, huSub, huFn, huFin⟩ := (I.mem_conds hβM).mp hu
  have hβNotDomU : β ∉ dom u := fun h =>
    ZFSet.mem_irrefl β ((ZFSet.pair_mem_prod.mp (huSub (mem_dom.mp h).choose_spec)).1)
  have hwM : w ∈ M := TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hβM (TransitiveModel.trans h1M hζ1)) huM
  have hwP : w ∈ I.conds (insert β β) := by
    refine (I.mem_conds hInsM).mpr ⟨hwM, fun z hz => ?_, ⟨fun z hz => ?_, fun γ ξ₁ ξ₂ h1 h2 => ?_⟩,
      ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hζ1⟩
      · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hξ⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
      · exact ⟨β, ζ, rfl⟩
      · exact huFn.1 z hzu
    · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
      · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'; exact (hβNotDomU (mem_dom.mpr ⟨ξ₂, h2u⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'; exact (hβNotDomU (mem_dom.mpr ⟨ξ₁, h1u⟩)).elim
      · exact huFn.2 γ ξ₁ ξ₂ h1u h2u
    · have hDomW : dom w = insert β (dom u) := by
        ext γ; simp only [w, mem_dom, ZFSet.mem_insert_iff, ZFSet.pair_inj]
        constructor
        · rintro ⟨ξ, ⟨rfl, _⟩ | hzu⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨ξ, hzu⟩
        · rintro (rfl | ⟨ξ, hzu⟩)
          · exact ⟨ζ, Or.inl ⟨rfl, rfl⟩⟩
          · exact ⟨ξ, Or.inr hzu⟩
      rw [hDomW]; exact isFiniteIn_insert hβM (dom_mem huM) huFin
  have hwRes : restrict w β = u := by
    ext z; rw [mem_restrict]; constructor
    · rintro ⟨hzw, γ, hγβ, ξ, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hzw with hEq | hzu
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl _ hγβ).elim
      · exact hzu
    · intro hzu
      obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact ⟨ZFSet.mem_insert_of_mem _ hzu, γ, hγβ, ξ, rfl⟩
  have hwAppβ : apply w β = ζ :=
    apply_eq_of_mem ((I.mem_conds hInsM).mp hwP).2.2.1 (ZFSet.mem_insert _ _)
  have hβSub : β ⊆ I.L := I.L_ord.isTransitive _ hβ2
  have hInsSub : insert β β ⊆ I.L := fun x hx =>
    (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hβ2) (fun h => hβSub h)
  have hwLe : ∀ p ∈ I.conds (insert β β),
      (I.poset book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).Le u (restrict p β) →
      (I.Good β (I.le book β) (apply book β) → β ∈ dom p →
        FSNameMem (I.conds β) (I.le book β) (apply book β) u ζ (apply p β)) →
      (I.poset book hBookM hBookFunc (insert β β) hβIns).Le w p := by
    intro p hpP hup hGoodβ
    change ZFSet.pair w p ∈ I.le book (insert β β)
    rw [I.mem_le_iff hInsSub hInsM]
    refine ⟨hwP, hpP, fun γ hγp => ?_, fun γ hγp hGoodγ => ?_⟩
    · have hγIns : γ ∈ insert β β :=
        (ZFSet.pair_mem_prod.mp (((I.mem_conds hInsM).mp hpP).2.1 (mem_dom.mp hγp).choose_spec)).1
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · exact mem_dom.mpr ⟨ζ, ZFSet.mem_insert _ _⟩
      · have hγRes : γ ∈ dom (restrict p β) := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
          exact mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩
        have hγU := ((I.mem_le_iff hβSub hβM).mp hup).2.2.1 hγRes
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγU
        exact mem_dom.mpr ⟨ξ, ZFSet.mem_insert_of_mem _ hγξ⟩
    · have hγIns : γ ∈ insert β β :=
        (ZFSet.pair_mem_prod.mp (((I.mem_conds hInsM).mp hpP).2.1 (mem_dom.mp hγp).choose_spec)).1
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · rw [hwRes, hwAppβ]; exact hGoodβ hGoodγ hγp
      · have hγSubβ : γ ⊆ β := (I.L_ord.mem hβ2).isTransitive _ hγβ
        have hResW : restrict w γ = restrict u γ := by
          rw [← restrict_restrict_of_subset hγSubβ, hwRes]
        have hResP : restrict p γ = restrict (restrict p β) γ :=
          (restrict_restrict_of_subset hγSubβ).symm
        have hAppW : apply w γ = apply u γ := by
          have hγRes : γ ∈ dom (restrict p β) := by
            obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
            exact mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩
          have hγU := ((I.mem_le_iff hβSub hβM).mp hup).2.2.1 hγRes
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγU
          rw [apply_eq_of_mem ((I.mem_conds hInsM).mp hwP).2.2.1 (ZFSet.mem_insert_of_mem _ hγξ),
            apply_eq_of_mem huFn hγξ]
        have hAppP : apply p γ = apply (restrict p β) γ := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
          have hpFn := ((I.mem_conds hInsM).mp hpP).2.2.1
          rw [apply_eq_of_mem hpFn hγξ, apply_eq_of_mem
            ((I.mem_conds hβM).mp (I.restrict_mem_conds hInsM hβM hβSubIns hpP)).2.2.1
            (mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩)]
        have hγRes : γ ∈ dom (restrict p β) := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγp
          exact mem_dom.mpr ⟨ξ, mem_restrict.mpr ⟨hγξ, γ, hγβ, ξ, rfl⟩⟩
        rw [hResW, hAppW, hAppP]
        exact ((I.mem_le_iff hβSub hβM).mp hup).2.2.2 γ hγRes hGoodγ
  exact ⟨hwP, hwRes, hwLe⟩

variable {book : ZFSet.{u}} (hb : book ∈ M) (hbf : ZFSet.IsFunc I.L I.names book)
  {hα : α ∈ insert I.L I.L}

/-- A condition is stronger than each of its restrictions. -/
theorem le_restrict (hs : β ⊆ α) (hβ : β ∈ insert I.L I.L) {p : ZFSet.{u}}
    (hp : p ∈ I.conds α) : (I.poset book hb hbf α hα).Le p (restrict p β) := by
  have hr := I.restrict_mem_conds (I.stage_mem hα) (I.stage_mem hβ) hs hp
  have h := (I.iter_compat_of_le_restrict hα hβ hs hp hr
    ((I.poset book hb hbf β hβ).le_refl _ hr)).2.2.1
  have he : restrict p β ∪ (p \ restrict p β) = p := by
    ext z
    by_cases hz : z ∈ restrict p β
    · simp [hz, (mem_restrict.mp hz).1]
    · simp [hz]
  rwa [he] at h

/-- Restrictions of members of a generic filter belong to its part below the stage. -/
theorem restrict_mem_res {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hs : β ⊆ α) (hβ : β ∈ insert I.L I.L) {p : ZFSet.{u}} (hp : p ∈ G) :
    restrict p β ∈ I.res G β := by
  have hpα := hG.subset hp
  have hr := I.restrict_mem_conds (I.stage_mem hα) (I.stage_mem hβ) hs hpα
  exact ⟨hG.upward hp (I.conds_mono (I.stage_mem hβ) (I.stage_mem hα) hs hr)
    (I.le_restrict hb hbf hs hβ hpα), hr⟩

/-- Two conditions are compatible when their restrictions have a common extension and their
domains are disjoint above. -/
theorem compat_of_restrict (hs : β ⊆ α) (hβ : β ∈ insert I.L I.L)
    {p q r : ZFSet.{u}} (hp : p ∈ I.conds α) (hq : q ∈ I.conds α)
    (hd : dom p ∩ dom q ⊆ β) (hr : r ∈ I.conds β)
    (h1 : (I.poset book hb hbf β hβ).Le r (restrict p β))
    (h2 : (I.poset book hb hbf β hβ).Le r (restrict q β)) :
    (I.poset book hb hbf α hα).Compat p q := by
  by_cases he : β = α
  · subst he
    rw [I.restrict_eq_self (I.stage_mem hβ) hp] at h1
    rw [I.restrict_eq_self (I.stage_mem hβ) hq] at h2
    exact ⟨r, hr, h1, h2⟩
  · have hβα : β ∈ α := by
      rcases (I.ordinal hβ).mem_trichotomous (I.ordinal hα) with h | h | h
      · exact h
      · exact (he h).elim
      · exact (ZFSet.mem_irrefl _ (hs h)).elim
    exact I.compat_limit hb hbf hα hβα hp hq hd hr hβ h1 h2

/-- The domain of a condition is a subset of its stage. -/
theorem mem_dom_or_lt {p γ : ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hp : p ∈ I.conds α) (h : γ ∈ dom p) : γ ∈ α := by
  obtain ⟨ξ, h⟩ := mem_dom.mp h
  exact (ZFSet.pair_mem_prod.mp (((I.mem_conds (I.stage_mem hα)).mp hp).2.1 h)).1

/-- If `β ⊆ α` and `K' ∩ P_β = K`, then `M[K] ⊆ M[K']`. -/
theorem extend_subset {book α β : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (hβSubα : β ⊆ α) {K K' : Set ZFSet.{u}}
    (_hK : IsGeneric (I.poset book hBookM hBookFunc β hβ) K)
    (_hK' : IsGeneric (I.poset book hBookM hBookFunc α hα) K')
    (hInter : { p | p ∈ K' ∧ p ∈ I.conds β } = K) :
    genericExtension M (I.poset book hBookM hBookFunc β hβ).P K ⊆
      genericExtension M (I.poset book hBookM hBookFunc α hα).P K' := by
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact I.L_mem
    · exact TransitiveModel.trans I.L_mem h
  have hNameMono : ∀ (o : Ordinal.{u}) (τ : ZFSet.{u}), τ.rank = o →
      IsName (I.conds β) τ → IsName (I.conds α) τ := fun o =>
    WellFounded.induction (C := fun o => ∀ τ : ZFSet.{u}, τ.rank = o →
        IsName (I.conds β) τ → IsName (I.conds α) τ)
      (wellFounded_lt (α := Ordinal.{u})) o (fun o ih τ hr hτ => by
      rw [isName_iff] at hτ ⊢
      intro z hz
      obtain ⟨σ, p, rfl, hpβ, hσ⟩ := hτ z hz
      have hσLt : σ.rank < o := by
        rw [← hr]
        have h1 : σ ∈ ({σ} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        have h2 : ({σ} : ZFSet.{u}) ∈ ZFSet.pair σ p := by unfold ZFSet.pair; simp
        exact lt_trans (lt_trans (ZFSet.rank_lt_of_mem h1) (ZFSet.rank_lt_of_mem h2))
          (ZFSet.rank_lt_of_mem hz)
      exact ⟨σ, p, rfl, I.conds_mono hβM hαM hβSubα hpβ, ih σ.rank hσLt σ rfl hσ⟩)
  intro x ⟨τ, hτM, hτName, hxEq⟩
  exact ⟨τ, hτM, hNameMono τ.rank τ rfl hτName, by rw [val_eq_of_inter_eq hInter hτName, hxEq]⟩

end

section CTM

variable {M : CTM.{u}} (I : Frame M.carrier) {book α β : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book}

/-- If no set of size at most `κ` is cofinal in `α`, then at most `κ` members of `α` chosen
definably have a common bound. -/
private theorem exists_bound (hα : α ∈ M.carrier) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hno : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K κ → K ⊆ α → ∃ γ ∈ α, K ⊆ γ)
    {I : ZFSet.{u}} (hI : I ∈ M.carrier) (hc : HasInjectionIn M.carrier I κ)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M.carrier R)
    (h : ∀ i ∈ I, ∃ γ ∈ α, R i γ) : ∃ δ ∈ α, ∀ i ∈ I, ∃ γ ∈ δ, R i γ := by
  obtain ⟨f, hf, hfun, hfs⟩ := Singular.select_rel hI hα hR h
  have hs : ran f ⊆ α := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hfun.1 hx)).2
  have hrc : HasInjectionIn M.carrier (ran f) κ := by
    refine hasInjectionIn_trans (ran_mem hf) hI hκ
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hf) hI ⟨f, hf, ⟨fun z hz ↦ ?_, hfun.2⟩,
        fun y hy ↦ ?_⟩) hc
    · obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
    · obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact ⟨x, (ZFSet.pair_mem_prod.mp (hfun.1 hx)).1, hx⟩
  obtain ⟨δ, hδ, hb⟩ := hno _ (ran_mem hf) hrc hs
  refine ⟨δ, hδ, fun i hi ↦ ?_⟩
  obtain ⟨y, hy, -⟩ := hfun.2 i hi
  exact ⟨y, hb (mem_ran.mpr ⟨i, hy⟩), hfs i y hy⟩

/-- At a limit stage without a cofinal set of size at most `κ`, every subset of a ground-model set
of size at most `κ` belongs to an earlier extension. -/
theorem no_new_limit {G : Set ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hccc : HasCCC M.carrier (I.poset book hb hbf α hα)) (h0 : α ≠ ∅)
    (hlim : ∀ β ∈ α, insert β β ∈ α)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hωκ : ZFSet.omega ⊆ κ)
    (hno : ∀ K ∈ M.carrier, HasInjectionIn M.carrier K κ → K ⊆ α → ∃ γ ∈ α, K ⊆ γ)
    (hG : IsGeneric (I.poset book hb hbf α hα) G) {X C : ZFSet.{u}} (hI : X ∈ M.carrier)
    (hc : HasInjectionIn M.carrier X κ) (hC : C ∈ (M.extend _ hG).carrier) (hCI : C ⊆ X) :
    ∃ β, ∃ hβ : β ∈ α, ∃ hK : IsGeneric (I.poset book hb hbf β (I.stage_of_mem hα hβ)) (I.res G β),
      C ∈ (M.extend _ hK).carrier := by
  let P := I.poset book hb hbf α hα
  have hαM := I.stage_mem hα
  have hαo := I.ordinal hα
  obtain ⟨τ, hτ, hn, rfl⟩ := hC
  obtain ⟨F, hF, -, hFτ⟩ := ccc_nice_antichain_map M (P) hI hτ hn
  have hAM := antichainsIn_mem (M := M.carrier) (P)
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hI hAM).mp hF
  have hff := isFunction_of_isFunc hFf
  have hFi (i : ZFSet.{u}) (hi : i ∈ X) : apply F i ∈ antichainsIn M.carrier (P) ∧
      ZFSet.pair i (apply F i) ∈ F :=
    ⟨apply_mem_codomain hFf hi, pair_apply_mem hff (dom_eq_of_isFunc hFf ▸ hi)⟩
  have hdom : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ dom (ρ 0), x ∈ ρ 1) :=
    PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)
  have h1 (i : ZFSet.{u}) (hi : i ∈ X) : ∃ γ ∈ α, ∀ p ∈ apply F i, dom p ⊆ γ := by
    obtain ⟨hAm, hA⟩ := (mem_antichainsIn _).mp (hFi i hi).1
    obtain ⟨δ, hδ, h⟩ := exists_bound hαM hκ hno hAm
      (hasInjectionIn_trans hAm omega_mem hκ (hccc _ hAm hA)
        (hasInjectionIn_of_subset omega_mem hωκ))
      ((hdom.toDefinable2 (M := M.carrier) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl) fun p hp ↦ by
        obtain ⟨hpM, hps, -, hpf⟩ := (I.mem_conds hαM).mp (hA.1 hp)
        exact exists_bound_finite_subset_limit hαo h0 hlim (fun x hx ↦ by
          obtain ⟨y, hy⟩ := mem_dom.mp hx
          exact (ZFSet.pair_mem_prod.mp (hps hy)).1) hpf
    refine ⟨δ, hδ, fun p hp x hx ↦ ?_⟩
    obtain ⟨γ, hγ, hx'⟩ := h p hp
    exact (hαo.mem hδ).isTransitive _ hγ (hx' hx)
  have hR : Definable2 M.carrier (fun i γ ↦ ∀ A ∈ antichainsIn M.carrier (P),
      ZFSet.pair i A ∈ F → ∀ p ∈ A, ∀ x ∈ dom p, x ∈ γ) :=
    ((PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.ball 0
      (PureDelta0.ball_dom 0 (PureDelta0.mem 0 4))))).toDefinable2 (M := M.carrier)
        [antichainsIn M.carrier (P), F] (by simp [hAM, hFM])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨β, hβ, h⟩ := exists_bound hαM hκ hno hI hc hR fun i hi ↦ by
    obtain ⟨γ, hγ, h⟩ := h1 i hi
    exact ⟨γ, hγ, fun A _ hiA p hp ↦ h p (hff.2 _ _ _ hiA (hFi i hi).2 ▸ hp)⟩
  have hβi := I.stage_of_mem hα hβ
  let Q := I.poset book hb hbf β hβi
  have hs := hαo.isTransitive _ hβ
  have hK := I.iter_generic_restrict hb hbf hα hβi hs hG
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  refine ⟨β, hβ, hK, ?_⟩
  have hD : Definable1 (M.extend _ hK).carrier (fun i ↦ ∃ A ∈ antichainsIn M.carrier (P),
      ZFSet.pair i A ∈ F ∧ ∃ p ∈ A, p ∈ genericSet (Q) (I.res G β)) :=
    ((PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.bex 0
      (PureDelta0.mem 0 5)))).toDefinable1 (M := (M.extend _ hK).carrier)
        [antichainsIn M.carrier (P), F, genericSet (Q) (I.res G β)] (by
          simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
          exact ⟨hMN hAM, hMN hFM, genericSet_mem_genericExtension _ hK.toIsFilter⟩)).of_iff
            fun _ _ ↦ Iff.rfl
  refine Eq.mpr (congrArg (· ∈ _) (?_ : val G τ = _)) (sep_mem_of_definable hD (hMN hI))
  ext i
  rw [ZFSet.mem_sep]
  constructor
  · intro hiC
    have hi := hCI hiC
    obtain ⟨p, hp, hpG⟩ := (hFτ i hi G hG).mp hiC
    obtain ⟨γ, hγ, hb⟩ := h i hi
    refine ⟨hi, _, (hFi i hi).1, (hFi i hi).2, p, hp, (mem_genericSet hK.subset).mpr ⟨hpG, ?_⟩⟩
    exact (I.mem_conds_iff (I.stage_mem hβi) hαM hs).mpr ⟨hG.subset hpG, fun x hx ↦
      (hαo.mem hβ).isTransitive _ hγ (hb _ (hFi i hi).1 (hFi i hi).2 p hp x hx)⟩
  · rintro ⟨hi, A, hA, hiA, p, hp, hpG⟩
    obtain rfl := hff.2 _ _ _ hiA (hFi i hi).2
    exact (hFτ i hi G hG).mpr ⟨p, hp, ((mem_genericSet hK.subset).mp hpG).1⟩

variable {hβ : β ∈ I.L} {hα : insert β β ∈ insert I.L I.L}

/-- The relation at the last coordinate is decided by the filter below. -/
theorem mem_rel_iff {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)
    {ξ η : ZFSet.{u}} (hξ : ξ ∈ I.W) (hη : η ∈ I.W) :
    ZFSet.pair ξ η ∈ I.eval (apply book β)
      (genericSet (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K) ↔
    ∃ r ∈ K, FSNameMem (I.conds β) (I.le book β) (apply book β) r ξ η := by
  constructor
  · intro h
    obtain ⟨-, -, t, ht, htK⟩ := I.mem_eval.mp h
    have htK := (mem_genericSet hK.subset).mp htK
    exact ⟨t, htK, fun q hq hqt ↦ ⟨q, hq, (I.poset book hb hbf β
      (ZFSet.mem_insert_of_mem _ hβ)).le_refl q hq, t, ht, hK.subset htK, hqt⟩⟩
  · rintro ⟨r, hr, h⟩
    exact (I.nameMem_iff_forall_generic hb hbf (ZFSet.mem_insert_of_mem _ hβ)
      (apply_mem_codomain hbf hβ) (hK.subset hr) hξ hη).mp h K hK hr

/-- The last value of a condition is a countable I.ordinal. -/
theorem apply_mem_aleph1 (hα : insert β β ∈ insert I.L I.L)
    {p : ZFSet.{u}} (hp : p ∈ I.conds (insert β β))
    (h : β ∈ dom p) : apply p β ∈ I.W := by
  have hp := (I.mem_conds (I.stage_mem hα)).mp hp
  exact (ZFSet.pair_mem_prod.mp (hp.2.1 (pair_apply_mem hp.2.2.1 h))).2

/-- Two conditions whose restrictions are in the filter have a common extension with a
prescribed last value below both last values. -/
theorem exists_ext {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)
    {p q ζ : ZFSet.{u}} (hp : p ∈ I.conds (insert β β))
    (hq : q ∈ I.conds (insert β β)) (hpK : restrict p β ∈ K) (hqK : restrict q β ∈ K)
    (hζ : ζ ∈ I.W)
    (h1 : β ∈ dom p → ZFSet.pair ζ (apply p β) ∈ I.eval (apply book β)
      (genericSet (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K))
    (h2 : β ∈ dom q → ZFSet.pair ζ (apply q β) ∈ I.eval (apply book β)
      (genericSet (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)) :
    ∃ w ∈ I.conds (insert β β), restrict w β ∈ K ∧ ZFSet.pair β ζ ∈ w ∧
      (I.poset book hb hbf (insert β β) hα).Le w p ∧
      (I.poset book hb hbf (insert β β) hα).Le w q := by
  let P := I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)
  have key {p : ZFSet.{u}} (hp : p ∈ I.conds (insert β β))
      (h : β ∈ dom p → ZFSet.pair ζ (apply p β) ∈ I.eval (apply book β)
        (genericSet P K)) : ∃ r ∈ K, β ∈ dom p → FSNameMem (I.conds β)
          (I.le book β) (apply book β) r ζ (apply p β) := by
    by_cases hd : β ∈ dom p
    · obtain ⟨r, hr, h⟩ := (I.mem_rel_iff (hβ := hβ) hK hζ (I.apply_mem_aleph1 hα hp hd)).mp (h hd)
      exact ⟨r, hr, fun _ ↦ h⟩
    · exact ⟨∅, hK.one_mem, fun h ↦ (hd h).elim⟩
  obtain ⟨r, hr, hr'⟩ := key hp h1
  obtain ⟨s, hs, hs'⟩ := key hq h2
  obtain ⟨a, ha, ha1, ha2⟩ := hK.directed hpK hqK
  obtain ⟨b, hb', hb1, hb2⟩ := hK.directed hr hs
  obtain ⟨c, hc, hca, hcb⟩ := hK.directed ha hb'
  have hmono {x r ξ η : ZFSet.{u}} (hcr : P.Le c r) (h : FSNameMem (I.conds β)
      (I.le book β) x r ξ η) : FSNameMem (I.conds β)
      (I.le book β) x c ξ η := fun q hq hqc ↦ h q hq (P.le_trans hqc hcr)
  obtain ⟨hw, hwr, hle⟩ := I.insert_spec hb hbf hβ hα (hK.subset hc) hζ
  refine ⟨_, hw, by rwa [hwr], ZFSet.mem_insert _ _, hle p hp (P.le_trans hca ha1) fun _ h ↦ ?_,
    hle q hq (P.le_trans hca ha2) fun _ h ↦ ?_⟩
  · exact hmono (P.le_trans hcb hb1) (hr' h)
  · exact hmono (P.le_trans hcb hb2) (hs' h)

/-- A stronger condition has a stronger last value. -/
theorem last_rel {K : Set ZFSet.{u}}
    (hK : IsGeneric (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K)
    (hgood : I.Good β (I.le book β) (apply book β))
    {p q η : ZFSet.{u}} (hle : (I.poset book hb hbf (insert β β) hα).Le p q)
    (hpK : restrict p β ∈ K) (hq : ZFSet.pair β η ∈ q) :
    ∃ ξ, ZFSet.pair β ξ ∈ p ∧ ZFSet.pair ξ η ∈ I.eval (apply book β)
      (genericSet (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K) := by
  have hM := I.stage_mem hα
  have h := (I.mem_le_iff (I.stage_subset hα) hM).mp hle
  have hqd : β ∈ dom q := mem_dom.mpr ⟨_, hq⟩
  have hpd := h.2.2.1 hqd
  have hqa := apply_eq_of_mem ((I.mem_conds hM).mp h.2.1).2.2.1 hq
  refine ⟨apply p β, pair_apply_mem ((I.mem_conds hM).mp h.1).2.2.1 hpd, ?_⟩
  refine (I.mem_rel_iff (hβ := hβ) hK (I.apply_mem_aleph1 hα h.1 hpd)
    (hqa ▸ I.apply_mem_aleph1 hα h.2.1 hqd)).mpr ⟨_, hpK, ?_⟩
  exact hqa ▸ h.2.2.2 β hqd hgood

private theorem last_mem {N : Set ZFSet.{u}} [TransitiveModel N] {β W g : ZFSet.{u}} (hβ : β ∈ N)
    (hW : W ∈ N) (hg : g ∈ N) : ZFSet.sep (fun ξ ↦ ∃ p ∈ g, ZFSet.pair β ξ ∈ p) W ∈ N :=
  sep_mem_of_definable (by zfdef) hW

/-- **The generic filter of an iterand.** The last coordinates of the conditions in a generic filter
of a successor stage form a filter which meets the dense sets of the extension by the earlier
stages. -/
theorem stage_generic (hgood : I.Good β (I.le book β) (apply book β)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.poset book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β)) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ I.W ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ I.eval (apply book β) (genericSet (I.poset book
        hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β)) ∧ ZFSet.pair ζ η ∈
          I.eval (apply book β) (genericSet (I.poset book hb hbf β
            (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β))) ∧
      ∀ D ∈ (M.extend _ hK).carrier, (∀ ξ ∈ I.W, ∃ η ∈ D, η ∈ I.W ∧ ZFSet.pair η ξ ∈
        I.eval (apply book β) (genericSet (I.poset book hb hbf β
          (ZFSet.mem_insert_of_mem _ hβ)) (I.res G β))) → ∃ ξ ∈ H, ξ ∈ D := by
  have hβM : β ∈ M.carrier := I.stage_mem (ZFSet.mem_insert_of_mem _ hβ)
  have hαM := I.stage_mem hα
  have hW := I.W_mem
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem I.L hβ
  let P := I.poset book hb hbf β hβ'
  let Q := I.poset book hb hbf (insert β β) hα
  have hGN := genericSet_mem_genericExtension Q hG.toIsFilter
  have hsub : M.carrier ⊆ (M.extend Q hG).carrier := subset_genericExtension Q hG.one_mem
  have hβN := hsub hβM
  have hWN := hsub hW
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ I.res G β :=
    I.restrict_mem_res hb hbf hG hs hβ' hp
  let H := ZFSet.sep (fun ξ ↦ ∃ p ∈ genericSet Q G, ZFSet.pair β ξ ∈ p) I.W
  have hH : H ∈ (M.extend Q hG).carrier := last_mem hβN hWN hGN
  have hmem {ξ : ZFSet.{u}} : ξ ∈ H ↔ ξ ∈ I.W ∧ ∃ p ∈ G, ZFSet.pair β ξ ∈ p :=
    ZFSet.mem_sep.trans (and_congr_right fun _ ↦ exists_congr fun p ↦
      and_congr_left fun _ ↦ mem_genericSet hG.subset)
  refine ⟨H, hH, ZFSet.sep_subset, fun ξ hξ η hη ↦ ?_, fun D hD hd ↦ ?_⟩
  · obtain ⟨-, p, hp, hpξ⟩ := hmem.mp hξ
    obtain ⟨-, q, hq, hqη⟩ := hmem.mp hη
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    obtain ⟨ζ, hζ, h1⟩ := I.last_rel (hβ := hβ) (hα := hα) hK hgood hrp (hres hr) hpξ
    obtain ⟨ζ', hζ', h2⟩ := I.last_rel (hβ := hβ) (hα := hα) hK hgood hrq (hres hr) hqη
    obtain rfl := ((I.mem_conds hαM).mp (hG.subset hr)).2.2.1.2 _ _ _ hζ hζ'
    exact ⟨ζ, hmem.mpr ⟨(I.mem_eval.mp h1).1, r, hr, hζ⟩, h1, h2⟩
  · obtain ⟨τ, hτ, hn, rfl⟩ := hD
    obtain ⟨g, hg, -, hgτ⟩ := ccc_nice_antichain_map M P hW hτ hn
    have hAM := antichainsIn_mem (M := M.carrier) P
    obtain ⟨hgM, hgf⟩ := (mem_funsIn hW hAM).mp hg
    have hgn := isFunction_of_isFunc hgf
    have hga {ξ : ZFSet.{u}} (hξ : ξ ∈ I.W) : ZFSet.pair ξ (apply g ξ) ∈ g :=
      pair_apply_mem hgn (dom_eq_of_isFunc hgf ▸ hξ)
    have hPM := P.P_mem
    have hPle := P.le_mem
    have hQM := Q.P_mem
    have hQle := Q.le_mem
    let U := ZFSet.sep (fun q ↦ ∃ η ∈ I.W, ZFSet.pair β η ∈ q ∧ ∃ A ∈ antichainsIn M.carrier P,
      ZFSet.pair η A ∈ g ∧ ∃ t ∈ A, ZFSet.pair (restrict q β) t ∈ P.le) Q.P
    have hU : U ∈ M.carrier := sep_mem_of_definable (by zfdef) hQM
    have hhit {q : ZFSet.{u}} (hq : q ∈ G) (hqU : q ∈ U) : ∃ ξ ∈ H, ξ ∈ val (I.res G β) τ := by
      obtain ⟨-, η, hη, hqη, A, hA, hηA, t, ht, hle⟩ := ZFSet.mem_sep.mp hqU
      refine ⟨η, hmem.mpr ⟨hη, q, hq, hqη⟩, (hgτ η hη _ hK).mpr ⟨t, ?_, ?_⟩⟩
      · rwa [apply_eq_of_mem hgn hηA]
      · exact hK.upward (hres hq) (((mem_antichainsIn P).mp hA).2.1 ht) hle
    let V := ZFSet.sep (fun q ↦ q ∈ U ∨ ∀ r ∈ U, ZFSet.pair r q ∉ Q.le) Q.P
    have hV : V ∈ M.carrier := sep_mem_of_definable (by zfdef) hQM
    obtain ⟨q, hqG, hqV⟩ := hG.meets_dense V hV fun p hp ↦ by
      by_cases h : ∃ r ∈ U, ZFSet.pair r p ∈ Q.le
      · obtain ⟨r, hr, hrp⟩ := h
        exact ⟨r, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hr).1, .inl hr⟩, hrp⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun r hr hrp ↦ h ⟨r, hr, hrp⟩⟩, Q.le_refl p hp⟩
    rcases (ZFSet.mem_sep.mp hqV).2 with hqU | hno
    · exact hhit hqG hqU
    · exfalso
      have hq := hG.subset hqG
      obtain ⟨ξ, hξ, hξq⟩ : ∃ ξ ∈ I.W, β ∈ dom q → apply q β = ξ := by
        by_cases h : β ∈ dom q
        · exact ⟨_, I.apply_mem_aleph1 hα hq h, fun _ ↦ rfl⟩
        · exact ⟨∅, I.zero, fun h' ↦ (h h').elim⟩
      obtain ⟨η, hηD, hη, hηξ⟩ := hd ξ hξ
      obtain ⟨t, ht, htK⟩ := (hgτ η hη _ hK).mp hηD
      have htβ := hK.subset htK
      have htr := I.restrict_eq_self hβM htβ
      have htd : β ∉ dom t := fun h ↦ by
        obtain ⟨ζ, h⟩ := mem_dom.mp h
        exact ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (((I.mem_conds hβM).mp htβ).2.1 h)).1
      obtain ⟨w, hw, hwK, hwη, hwq, hwt⟩ := I.exists_ext (hβ := hβ) (hα := hα) hK hq
        (I.conds_mono hβM hαM hs htβ) (hres hqG) (htr.symm ▸ htK) hη
        (fun h ↦ (hξq h).symm ▸ hηξ) fun h ↦ (htd h).elim
      refine hno w (ZFSet.mem_sep.mpr ⟨hw, η, hη, hwη, _, apply_mem_codomain hgf hη, hga hη, t, ht,
        ?_⟩) hwq
      have := I.iter_le_restrict hα hβ' hs hwt
      rwa [htr] at this

end CTM

end Frame

end TopologyByExample.Forcing
