/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Specialise
import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# The auxiliary order of a Souslin tree has no uncountable antichain

If forcing with a coherent Souslin tree `S` adds a Souslin tree, then the ground model has an order
`D` which is thin in every extension by `S`. Here `D` is chosen so that moreover each set of
pairwise incomparable elements in the ground model is countable. For this the first node of the
construction must also force that the order `R` on `ω₁` read off from a branch has no uncountable
antichain. Some branch of `S` contains the first coordinates of uncountably many elements of a
given uncountable subset of the auxiliary order, and gives an uncountable antichain of `R` if the
elements are pairwise incomparable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel SouslinPair

variable {N : CTM.{u}} {S : ZFSet.{u}} {hS : S ∈ N.carrier}
  {hT : IsBinarySouslinTreeIn N.carrier S} {b : Set ZFSet.{u}}

/-- In `K`, each subset of `κ` without pairs related by some member of `g` is countable. -/
private def NoAntichain (K : Set ZFSet.{u}) (g E κ w : ZFSet.{u}) : Prop :=
  ∀ A ∈ K, (∀ α ∈ A, α ∈ κ) →
    (∀ α ∈ A, ∀ β ∈ A, ¬ ∃ s ∈ g, ZFSet.pair s (ZFSet.pair α β) ∈ E) → HasInjectionIn K A w

private theorem pureFormula_noAntichain :
    PureFormula (fun K (ρ : ℕ → ZFSet.{u}) ↦ NoAntichain K (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have htriple (i x p e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ x) (ZFSet.pair (ρ p) (ρ e)) ∈ ρ i) :=
    (PureDelta0.bex_ran i ((PureDelta0.isPair (p + 1) (e + 1) 0).and
      (PureDelta0.pair_mem (x + 1) 0 (i + 1)))).of_iff fun ρ ↦
        ⟨fun ⟨q, _, he, h⟩ ↦ by
          simp only [envCons_zero, envCons_succ] at he h
          rwa [he] at h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
  exact (((PureDelta0.ball 0 (PureDelta0.mem 0 4)).toPureFormula.imp
    ((PureDelta0.ball 0 (PureDelta0.ball 1 (PureDelta0.bex 3
      (htriple 5 0 2 1)).not)).toPureFormula.imp (PureFormula.hasInjectionIn 0 4))).all).of_iff
        fun _ _ _ _ ↦ Iff.rfl

variable {E s₀ : ZFSet.{u}} {R : Set ZFSet.{u} → ZFSet.{u}}

/-- The first node can be chosen to force that the order has no uncountable antichain. -/
private theorem Reading.exists_noAntichain (r : Reading N hS hT E s₀ R)
    (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) (h₀ : s₀ ∈ b)
    (ha : ∀ A ∈ (N.extend _ hb).carrier, A ⊆ aleph1In N.carrier →
      ¬ IsCountableIn (N.extend _ hb).carrier A → ∃ α ∈ A, ∃ β ∈ A, ZFSet.pair α β ∈ R b) :
    ∃ s₁ ∈ b, Reading N hS hT E s₁ R ∧
      ∀ b' (hb' : IsGeneric (b3SouslinTreePoset S hS hT) b'), s₁ ∈ b' →
        ∀ A ∈ (N.extend _ hb').carrier, A ⊆ aleph1In N.carrier →
          (∀ α ∈ A, ∀ β ∈ A, ZFSet.pair α β ∉ R b') → IsCountableIn (N.extend _ hb').carrier A := by
  let P := b3SouslinTreePoset S hS hT
  let κ := aleph1In N.carrier
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => gDot P.P P.one | 1 => check P.one E | 2 => check P.one κ | _ => check P.one ZFSet.omega
  have hval (b) (hb : IsGeneric P b) : val b (ρ 0) = genericSet P b ∧ val b (ρ 1) = E ∧
      val b (ρ 2) = κ ∧ val b (ρ 3) = ZFSet.omega :=
    ⟨val_gDot hb.toIsFilter, val_check hb.one_mem _, val_check hb.one_mem _,
      val_check hb.one_mem _⟩
  have hiff (b) (hb : IsGeneric P b) : NoAntichain (N.extend _ hb).carrier (val b (ρ 0))
      (val b (ρ 1)) (val b (ρ 2)) (val b (ρ 3)) ↔ ∀ A ∈ (N.extend _ hb).carrier, A ⊆ κ →
        (∀ α ∈ A, ∀ β ∈ A, ZFSet.pair α β ∉ R b) → IsCountableIn (N.extend _ hb).carrier A := by
    obtain ⟨h1, h2, h3, h4⟩ := hval b hb
    rw [h1, h2, h3, h4]
    refine forall₂_congr fun A _ ↦ forall_congr' fun hA ↦ imp_congr ?_ Iff.rfl
    refine forall₂_congr fun α hα ↦ forall₂_congr fun β hβ ↦ not_congr ?_
    rw [r.read b hb α (hA α hα) β (hA β hβ)]
    exact exists_congr fun s ↦ and_congr_left fun _ ↦ mem_genericSet hb.subset
  obtain ⟨p, hp, hf⟩ := pureFormula_noAntichain.exists_forcing N P hb (ρ := ρ)
    (fun i ↦ by
      rcases i with _ | _ | _ | i
      exacts [gDot_mem P, check_mem P.one_mem r.mem, check_mem P.one_mem aleph1In_mem,
        check_mem P.one_mem omega_mem])
    (fun i ↦ by
      rcases i with _ | _ | _ | i
      exacts [isName_gDot P.one_mem_P, isName_check P.one_mem_P _, isName_check P.one_mem_P _,
        isName_check P.one_mem_P _])
    ((hiff b hb).mpr fun A hA hAκ h ↦ by
      by_contra hu
      obtain ⟨α, hα, β, hβ, hαβ⟩ := ha A hA hAκ hu
      exact h α hα β hβ hαβ)
  have hbr := isBranch_of_isGeneric hS hT hb
  obtain ⟨s₁, hs₁, h01, hp1⟩ : ∃ s₁ ∈ b, s₀ ⊆ s₁ ∧ p ⊆ s₁ := by
    rcases hbr.chain s₀ h₀ p hp with h | h
    exacts [⟨p, hp, h, fun _ h ↦ h⟩, ⟨s₀, h₀, fun _ h ↦ h, h⟩]
  have hdown (b') (hb' : IsGeneric P b') (h : s₁ ∈ b') {t} (ht : t ∈ S) (hts : t ⊆ s₁) : t ∈ b' :=
    (isBranch_of_isGeneric hS hT hb').down s₁ h t ht hts
  exact ⟨s₁, hs₁, ⟨r.mem, hb.subset hs₁, r.mono, r.val_mem, r.read, fun b' hb' h ↦
    r.tree b' hb' (hdown b' hb' h r.node h01)⟩, fun b' hb' h ↦
      (hiff b' hb').mp (hf b' hb' (hdown b' hb' h (hb.subset hp) hp1))⟩

/-- The auxiliary set has size at most ℵ₁. -/
private theorem Reading.card_X (r : Reading N hS hT E s₀ R) :
    HasInjectionIn N.carrier r.X (aleph1In N.carrier) := by
  have h1 := aleph1In_mem (M := N.carrier)
  exact hasInjectionIn_trans r.X_mem (prod_mem h1 h1) h1 (hasInjectionIn_trans r.X_mem
    (prod_mem hS h1) (prod_mem h1 h1) (hasInjectionIn_of_subset r.X_mem ZFSet.sep_subset)
      (hasInjectionIn_prod_map hS h1 h1 h1 (souslinTree_empty_and_inj hS hT).2
        (hasInjectionIn_of_subset h1 fun _ h ↦ h)))
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1))

/-- The auxiliary set is uncountable. -/
private theorem Reading.not_countable_X (r : Reading N hS hT E s₀ R)
    (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) (h₀ : s₀ ∈ b) :
    ¬ IsCountableIn N.carrier r.X := by
  intro h
  refine not_isCountableIn_aleph1In (M := N.carrier) (SouslinPair.countable_of_relation aleph1In_mem
    r.X_mem h (R := fun β x ↦ ∃ s ∈ S, x = ZFSet.pair s β) ((DefinablePred.bex_const trans hS
      (Delta0Pred.isPair trans nonempty 0 1 2).toDefinable).of_iff fun _ _ ↦ Iff.rfl)
        (fun β hβ ↦ ?_) ?_)
  · obtain ⟨s, hs, h⟩ := r.exists_node hb h₀ hβ
    exact ⟨_, h, s, hb.subset hs, rfl⟩
  · rintro β - β' - _ - ⟨s, -, rfl⟩ ⟨s', -, he⟩
    exact (ZFSet.pair_inj.mp he).2

/-- A set of pairwise incomparable elements of the auxiliary order is countable. -/
private theorem Reading.antichain_countable (r : Reading N hS hT E s₀ R)
    (ha : ∀ b (hb : IsGeneric (b3SouslinTreePoset S hS hT) b), s₀ ∈ b →
      ∀ A ∈ (N.extend _ hb).carrier, A ⊆ aleph1In N.carrier →
        (∀ α ∈ A, ∀ β ∈ A, ZFSet.pair α β ∉ R b) → IsCountableIn (N.extend _ hb).carrier A)
    {A : ZFSet.{u}} (hA : A ∈ N.carrier) (hAX : A ⊆ r.X)
    (hanti : ∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∉ r.D) : IsCountableIn N.carrier A := by
  by_contra hu
  let κ := aleph1In N.carrier
  have hκN : κ ∈ N.carrier := aleph1In_mem
  obtain ⟨i, hi, hif, hii⟩ := r.card_X
  have hin := isFunction_of_isFunc hif
  let Q (ξ s : ZFSet.{u}) := ∃ x ∈ A, ∃ β ∈ κ, x = ZFSet.pair s β ∧ ZFSet.pair x ξ ∈ i
  have hQ : Definable2 N.carrier Q := ((PureDelta0.bex 2 (PureDelta0.bex 4
    ((PureDelta0.isPair 3 0 1).and (PureDelta0.pair_mem 1 2 6)))).toDefinable2 (M := N.carrier)
      [A, κ, i] (by simp [hA, hκN, hi])).of_iff fun _ _ ↦ Iff.rfl
  have hW {ξ s : ZFSet.{u}} : ZFSet.pair ξ s ∈ ZFSet.pairSep Q κ S ↔ ξ ∈ κ ∧ s ∈ S ∧ Q ξ s := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, c, hc, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hc, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨ξ, ha, s, hb, rfl, h⟩⟩
  -- a branch through uncountably many first coordinates
  obtain ⟨b, hb, hbu⟩ := Filling.exists_generic_unbounded N (b3SouslinTreePoset S hS hT)
    (b3SouslinTreePoset_hasCCC S hS hT) (pairSep_mem hQ hκN hS) fun γ hγ ↦ by
      by_contra hno
      refine hu (SouslinPair.countable_of_relation hA (trans hκN (isLimitOrdinal_aleph1In.2.2 γ hγ))
        (isCountableIn_of_mem_aleph1In (isLimitOrdinal_aleph1In.2.2 γ hγ))
          (R := fun x ξ ↦ ZFSet.pair x ξ ∈ i)
          ((Delta0Pred.pair_mem_const trans nonempty hi 0 1).toDefinable.of_iff
            fun _ _ ↦ Iff.rfl) (fun x hx ↦ ?_) fun x hx y hy ξ _ h h' ↦
              hii x (hAX hx) y (hAX hy) ξ (ZFSet.pair_mem_prod.mp (hif.1 h)).2 h h')
      obtain ⟨ξ, hξ, -⟩ := hif.2 x (hAX hx)
      have hξκ := (ZFSet.pair_mem_prod.mp (hif.1 hξ)).2
      refine ⟨ξ, ?_, hξ⟩
      rcases (ord hξκ).mem_trichotomous (ord hγ) with h | h | h
      · exact ZFSet.mem_insert_of_mem _ h
      · exact h ▸ ZFSet.mem_insert _ _
      obtain ⟨s, β, rfl⟩ := specialNodes_cases (hAX hx)
      obtain ⟨hs, hβ, -⟩ := mem_specialNodes.mp (hAX hx)
      exact (hno ⟨ξ, hξκ, s, hs, h, hW.mpr ⟨hξκ, hs, _, hx, β, hβ, rfl, hξ⟩⟩).elim
  let K := (N.extend _ hb).carrier
  have hNK : N.carrier ⊆ K := subset_genericExtension _ hb.one_mem
  have h1 : aleph1In K = κ := ccc_aleph1In_eq N _ (b3SouslinTreePoset_hasCCC S hS hT) hb
  have hκ : κ ∈ K := hNK hκN
  let g := genericSet (b3SouslinTreePoset S hS hT) b
  have hg : g ∈ K := genericSet_mem_genericExtension _ hb.toIsFilter
  have hgm {z} : z ∈ g ↔ z ∈ b := mem_genericSet hb.subset
  have hbr := isBranch_of_isGeneric hS hT hb
  let C := ZFSet.sep (fun β ↦ ∃ s ∈ g, ∃ x ∈ A, x = ZFSet.pair s β) κ
  have hC : C ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans hg
    (DefinablePred.bex_const trans (hNK hA)
      (Delta0Pred.isPair trans nonempty 1 2 0).toDefinable)).of_iff fun _ _ ↦ Iff.rfl) hκ
  let B := ZFSet.sep (fun x ↦ ∃ s ∈ g, ∃ β ∈ κ, x = ZFSet.pair s β) A
  have hB : B ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans hg
    (DefinablePred.bex_const trans hκ
      (Delta0Pred.isPair trans nonempty 1 0 2).toDefinable)).of_iff fun _ _ ↦ Iff.rfl) (hNK hA)
  have h₀ : s₀ ∈ b := by
    obtain ⟨ξ, -, s, hs, -, h⟩ := hbu ∅ (omega_subset_aleph1In ZFSet.omega_zero)
    obtain ⟨-, -, _, hx, β, -, rfl, -⟩ := hW.mp h
    exact hbr.down s hs _ r.node (mem_specialNodes.mp (hAX hx)).2.2.1.1
  have hCc : IsCountableIn K C := ha b hb h₀ C hC ZFSet.sep_subset fun α hα β hβ h ↦ by
    obtain ⟨-, s, hs, _, hx, rfl⟩ := ZFSet.mem_sep.mp hα
    obtain ⟨-, s', hs', _, hy, rfl⟩ := ZFSet.mem_sep.mp hβ
    exact hanti _ hx _ hy
      ((r.order_iff hb (hAX hx) (hAX hy) (hgm.mp hs) (hgm.mp hs')).mpr h)
  have hBc : IsCountableIn K B := by
    refine SouslinPair.countable_of_relation hB hC hCc (R := fun x β ↦ ∃ s ∈ g, x = ZFSet.pair s β)
      ((DefinablePred.bex_const trans hg
        (Delta0Pred.isPair trans nonempty 0 2 1).toDefinable).of_iff fun _ _ ↦ Iff.rfl)
          (fun x hx ↦ ?_) ?_
    · obtain ⟨hx, s, hs, β, hβ, rfl⟩ := ZFSet.mem_sep.mp hx
      exact ⟨β, ZFSet.mem_sep.mpr ⟨hβ, s, hs, _, hx, rfl⟩, s, hs, rfl⟩
    rintro _ hx _ hy β - ⟨s, hs, rfl⟩ ⟨s', hs', rfl⟩
    have hx := hAX (ZFSet.mem_sep.mp hx).1
    have hy := hAX (ZFSet.mem_sep.mp hy).1
    have hc := hbr.chain s (hgm.mp hs) s' (hgm.mp hs')
    have h₁ := r.sub_of_le hx (mem_specialNodes.mp hy).1 (mem_specialNodes.mp hy).2.2.1
      (fun _ h ↦ h) hc
    have h₂ := r.sub_of_le hy (mem_specialNodes.mp hx).1 (mem_specialNodes.mp hx).2.2.1
      (fun _ h ↦ h) hc.symm
    rw [ZFSet.ext fun z ↦ ⟨fun h ↦ h₁ h, fun h ↦ h₂ h⟩]
  obtain ⟨α, hα, hbd⟩ := exists_countable_bound hB hBc (R := fun x ξ ↦ ZFSet.pair x ξ ∈ i)
    ((Delta0Pred.pair_mem_const trans nonempty (hNK hi) 0 1).toDefinable.of_iff
      fun _ _ ↦ Iff.rfl) fun x hx ↦ by
        obtain ⟨ξ, hξ, -⟩ := hif.2 x (hAX (ZFSet.mem_sep.mp hx).1)
        exact ⟨ξ, h1.symm ▸ (ZFSet.pair_mem_prod.mp (hif.1 hξ)).2, hξ⟩
  obtain ⟨ξ, -, s, hs, hαξ, h⟩ := hbu α (show α ∈ κ from h1 ▸ hα)
  obtain ⟨-, -, x, hx, β, hβ, rfl, hξ⟩ := hW.mp h
  obtain ⟨ξ', hξ', h'⟩ := hbd _ (ZFSet.mem_sep.mpr ⟨hx, s, hgm.mpr hs, β, hβ, rfl⟩)
  exact ZFSet.mem_asymm hαξ (hin.2 _ _ _ hξ h' ▸ hξ')

/-- **An order without uncountable antichains.** If forcing with the coherent Souslin tree `S` adds
a Souslin tree, then the ground model has an uncountable set `X` of size ℵ₁ and an order on `X`
which is thin in every extension by a branch of `S`, and for which every set of pairwise
incomparable elements in the ground model is countable. -/
theorem exists_thinOrder_antichain (hc : Coherent S)
    (hb : IsGeneric (b3SouslinTreePoset S hS hT) b)
    (hsou : ExistsBinarySouslinTreeIn (N.extend _ hb).carrier) :
    ∃ X ∈ N.carrier, ∃ D ∈ N.carrier, HasInjectionIn N.carrier X (aleph1In N.carrier) ∧
      ¬ IsCountableIn N.carrier X ∧
      (∀ b (hb : IsGeneric (b3SouslinTreePoset S hS hT) b),
        ThinOrder (N.extend _ hb).carrier X D) ∧
      ∀ A ∈ N.carrier, A ⊆ X → (∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∉ D) →
        IsCountableIn N.carrier A := by
  obtain ⟨E, s₀, R, r, h₀, ha⟩ := exists_reading_of_isGeneric hb hsou
  obtain ⟨s₁, h₁, r', ha'⟩ := r.exists_noAntichain hb h₀ ha
  exact ⟨r'.X, r'.X_mem, r'.D, r'.D_mem, r'.card_X, r'.not_countable_X hb h₁,
    fun b hb ↦ r'.thin hc hb, fun A hA hAX h ↦ r'.antichain_countable ha' hA hAX h⟩

end TopologyByExample.Forcing.CoherentTree
