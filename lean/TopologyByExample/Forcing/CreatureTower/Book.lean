/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Spec
public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.PartitionForcing.Names
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# Bookkeeping at odd stages

There is a bookkeeping function on `ω₂` which takes each small value at arbitrarily late odd
stages. From a bookkeeping function we define another one which at a successor stage also gives the
previous stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel PartitionForcing ProperIteration

local notation "𝒮" => PartitionForcing.Small

private theorem succ_inj {a b : ZFSet.{u}} (h : insert a a = (insert b b : ZFSet.{u})) :
    a = b := by
  rcases ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert a a : a ∈ insert b b) with h₁ | h₁
  · exact h₁
  rcases ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert b b : b ∈ insert a a) with h₂ | h₂
  · exact h₂.symm
  · exact (ZFSet.mem_asymm h₁ h₂).elim

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b : ZFSet.{u}}

/-- The empty stage is even. -/
theorem empty_mem_evens {κ : ZFSet.{u}} (h : ∅ ∈ κ) : ∅ ∈ evens κ := by
  refine ZFSet.mem_sep.mpr ⟨h, ?_⟩
  rw [wfRec_eq, parityStep, ZFSet.mem_sep]
  exact ⟨ZFSet.mem_singleton.mpr rfl, fun y hy ↦ (ZFSet.notMem_empty y hy).elim⟩

/-- An odd stage is the successor of an even one, which includes all even stages before it. -/
theorem exists_pred {M : CTM.{u}} {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    (ho : γ ∉ evens (aleph2In M.carrier)) : ∃ δ ∈ γ, γ = insert δ δ ∧
      δ ∈ evens (aleph2In M.carrier) ∧ ∀ ξ ∈ γ, ξ ⊆ δ := by
  have hκo : ZFSet.IsOrdinal (aleph2In M.carrier) := isOrdinal_aleph2In
  have hγo := hκo.mem hγ
  rcases ordinal_cases hγo with rfl | ⟨δ, rfl⟩ | hl
  · exact (ho (empty_mem_evens hγ)).elim
  · have hd : δ ∈ zfSucc δ := ZFSet.mem_insert _ _
    have hδ := hκo.isTransitive _ hγ hd
    refine ⟨δ, hd, rfl, not_not.mp fun h ↦ ho ((succ_mem_evens hδ hγ).mpr h), fun ξ hξ ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
    exacts [fun _ h ↦ h, (hκo.mem hδ).isTransitive _ hξ]
  · exact (ho (mem_evens_of_isLimitOrdinal hγ hl)).elim

/-- A function given by a definable total relation on `ω₂` with small values. -/
private theorem exists_book_of {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hu : ∀ β ∈ aleph2In V, ∃! x, x ∈ 𝒮 V ∧ R β x) :
    ∃ b ∈ V, ZFSet.IsFunc (aleph2In V) (𝒮 V) b ∧
      ∀ β ∈ aleph2In V, ∀ x ∈ 𝒮 V, R β x → ZFSet.pair β x ∈ b := by
  refine ⟨ZFSet.pairSep R (aleph2In V) (𝒮 V), pairSep_mem hR aleph2In_mem small_mem,
    ⟨fun z hz ↦ ?_, fun β hβ ↦ ?_⟩, fun β hβ x hx h ↦ ZFSet.mem_pairSep.mpr ⟨β, hβ, x, hx, rfl, h⟩⟩
  · obtain ⟨β, hβ, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hβ, hx⟩
  · obtain ⟨x, ⟨hx, h⟩, hu⟩ := hu β hβ
    refine ⟨x, ZFSet.mem_pairSep.mpr ⟨β, hβ, x, hx, rfl, h⟩, fun y hy ↦ hu y ?_⟩
    obtain ⟨_, -, _, hy, he, h⟩ := ZFSet.mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hy, h⟩

/-- **Bookkeeping at odd stages.** Under GCH there is a function on `ω₂` which takes each small
value at arbitrarily late odd stages. -/
theorem exists_oddBook {M : CTM.{u}} (hGCH : GCHIn M.carrier) : ∃ b ∈ M.carrier,
    ZFSet.IsFunc (aleph2In M.carrier) (𝒮 M.carrier) b ∧
      ∀ x ∈ 𝒮 M.carrier, ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧
        β ∉ evens (aleph2In M.carrier) ∧ ZFSet.pair β x ∈ b := by
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  have hκo : ZFSet.IsOrdinal (aleph2In M.carrier) := isOrdinal_aleph2In
  have hS := small_mem (V := M.carrier)
  have hκ := aleph2In_mem (M := M.carrier)
  have h0 := empty_mem M.carrier
  have hbF := isFunction_of_isFunc hbf
  -- The first and the second term of a value at a stage.
  let R₁ (β x : ZFSet.{u}) : Prop := (∃ z ∈ 𝒮 M.carrier, ∃ y ∈ 𝒮 M.carrier,
    y = ZFSet.pair x z ∧ ZFSet.pair β y ∈ b) ∨ (x = ∅ ∧ ¬ ∃ x' ∈ 𝒮 M.carrier,
      ∃ z ∈ 𝒮 M.carrier, ∃ y ∈ 𝒮 M.carrier, y = ZFSet.pair x' z ∧ ZFSet.pair β y ∈ b)
  let R₂ (β z : ZFSet.{u}) : Prop := (∃ δ ∈ aleph2In M.carrier, β = insert δ δ ∧
    ∃ x ∈ 𝒮 M.carrier, ∃ y ∈ 𝒮 M.carrier, y = ZFSet.pair x z ∧ ZFSet.pair δ y ∈ b) ∨
      (z = ∅ ∧ ¬ ∃ z' ∈ 𝒮 M.carrier, ∃ δ ∈ aleph2In M.carrier, β = insert δ δ ∧
        ∃ x ∈ 𝒮 M.carrier, ∃ y ∈ 𝒮 M.carrier, y = ZFSet.pair x z' ∧ ZFSet.pair δ y ∈ b)
  have hR₁ : Definable2 M.carrier R₁ := by unfold R₁; zfdef
  have hR₂ : Definable2 M.carrier R₂ := by unfold R₂; zfdef
  obtain ⟨b₁, hb₁, hbf₁, hv₁⟩ := exists_book_of hR₁ fun β hβ ↦ by
    by_cases h : ∃ x' ∈ 𝒮 M.carrier, ∃ z ∈ 𝒮 M.carrier, ∃ y ∈ 𝒮 M.carrier,
        y = ZFSet.pair x' z ∧ ZFSet.pair β y ∈ b
    · obtain ⟨x, hx, z, hz, y, hy, rfl, hv⟩ := h
      refine ⟨x, ⟨hx, .inl ⟨z, hz, _, hy, rfl, hv⟩⟩, ?_⟩
      rintro x' ⟨-, ⟨z', -, _, -, rfl, hv'⟩ | ⟨-, h⟩⟩
      · exact (ZFSet.pair_inj.mp (hbF.2 _ _ _ hv' hv)).1
      · exact (h ⟨x, hx, z, hz, _, hy, rfl, hv⟩).elim
    · refine ⟨∅, ⟨small_empty, .inr ⟨rfl, h⟩⟩, ?_⟩
      rintro x' ⟨hx', ⟨z', hz', _, hy', rfl, hv'⟩ | ⟨h, -⟩⟩
      exacts [(h ⟨x', hx', z', hz', _, hy', rfl, hv'⟩).elim, h]
  obtain ⟨b₂, hb₂, hbf₂, hv₂⟩ := exists_book_of hR₂ fun β hβ ↦ by
    by_cases h : ∃ z' ∈ 𝒮 M.carrier, ∃ δ ∈ aleph2In M.carrier, β = insert δ δ ∧
        ∃ x ∈ 𝒮 M.carrier, ∃ y ∈ 𝒮 M.carrier, y = ZFSet.pair x z' ∧ ZFSet.pair δ y ∈ b
    · obtain ⟨z, hz, δ, hδ, rfl, x, hx, y, hy, rfl, hv⟩ := h
      refine ⟨z, ⟨hz, .inl ⟨δ, hδ, rfl, x, hx, _, hy, rfl, hv⟩⟩, ?_⟩
      rintro z' ⟨-, ⟨δ', -, he, x', -, _, -, rfl, hv'⟩ | ⟨-, h⟩⟩
      · obtain rfl : δ = δ' := succ_inj he
        exact (ZFSet.pair_inj.mp (hbF.2 _ _ _ hv' hv)).2
      · exact (h ⟨z, hz, δ, hδ, rfl, x, hx, _, hy, rfl, hv⟩).elim
    · refine ⟨∅, ⟨small_empty, .inr ⟨rfl, h⟩⟩, ?_⟩
      rintro z' ⟨hz', ⟨δ', hδ', he, x', hx', _, hy', rfl, hv'⟩ | ⟨h, -⟩⟩
      exacts [(h ⟨z', hz', δ', hδ', he, x', hx', _, hy', rfl, hv'⟩).elim, h]
  by_cases h : ∀ x ∈ 𝒮 M.carrier, ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier,
      α ⊆ β ∧ β ∉ evens (aleph2In M.carrier) ∧ ZFSet.pair β x ∈ b₁
  · exact ⟨b₁, hb₁, hbf₁, h⟩
  push Not at h
  obtain ⟨x₀, hx₀, α₀, hα₀, hno⟩ := h
  refine ⟨b₂, hb₂, hbf₂, fun z hz α hα ↦ ?_⟩
  obtain ⟨μ, hμ, hα₀μ, hαμ⟩ : ∃ μ ∈ aleph2In M.carrier, α₀ ⊆ μ ∧ α ⊆ μ := by
    rcases (hκo.mem hα).mem_trichotomous (hκo.mem hα₀) with h | rfl | h
    · exact ⟨α₀, hα₀, fun _ h ↦ h, (hκo.mem hα₀).isTransitive _ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, (hκo.mem hα).isTransitive _ h, fun _ h ↦ h⟩
  obtain ⟨β, hβ, hμβ, hv⟩ := hbs _ (small_pair hx₀ hz) μ hμ
  have hβe : β ∈ evens (aleph2In M.carrier) := by
    by_contra ho
    exact hno β hβ (hα₀μ.trans hμβ) ho (hv₁ β hβ x₀ hx₀
      (.inl ⟨z, hz, _, small_pair hx₀ hz, rfl, hv⟩))
  have hs := isLimitOrdinal_aleph2In.2.2 β hβ
  exact ⟨insert β β, hs, fun _ h ↦ ZFSet.mem_insert_of_mem _ (hμβ (hαμ h)),
    fun h ↦ (succ_mem_evens hβ hs).mp h hβe,
    hv₂ _ hs z hz (.inl ⟨β, hβ, rfl, x₀, hx₀, _, small_pair hx₀ hz, rfl, hv⟩)⟩

/-- The bookkeeping function can be chosen to have the value `∅` at even stages. -/
theorem exists_oddBook_empty {M : CTM.{u}} (hGCH : GCHIn M.carrier) : ∃ b ∈ M.carrier,
    ZFSet.IsFunc (aleph2In M.carrier) (𝒮 M.carrier) b ∧
      (∀ x ∈ 𝒮 M.carrier, ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧
        β ∉ evens (aleph2In M.carrier) ∧ ZFSet.pair β x ∈ b) ∧
          ∀ β ∈ evens (aleph2In M.carrier), ∀ x, ZFSet.pair β x ∈ b → x = ∅ := by
  obtain ⟨b, hb, hbf, hbs⟩ := exists_oddBook hGCH
  have hE := evens_mem (aleph2In_mem (M := M.carrier))
  have h0 := empty_mem M.carrier
  let R (β x : ZFSet.{u}) : Prop := (β ∉ evens (aleph2In M.carrier) ∧ ZFSet.pair β x ∈ b) ∨
    (β ∈ evens (aleph2In M.carrier) ∧ x = ∅)
  have hu : ∀ β ∈ aleph2In M.carrier, ∃! x, x ∈ 𝒮 M.carrier ∧ R β x := fun β hβ ↦ by
    by_cases he : β ∈ evens (aleph2In M.carrier)
    · exact ⟨∅, ⟨small_empty, .inr ⟨he, rfl⟩⟩, fun x hx ↦
        (hx.2.resolve_left fun h ↦ h.1 he).2⟩
    · obtain ⟨x, hx, hxu⟩ := hbf.2 β hβ
      exact ⟨x, ⟨(ZFSet.pair_mem_prod.mp (hbf.1 hx)).2, .inl ⟨he, hx⟩⟩, fun y hy ↦
        hxu y (hy.2.resolve_right fun h ↦ he h.1).2⟩
  obtain ⟨b', hb', hbf', hv⟩ := exists_book_of (R := R) (by unfold R; zfdef) hu
  refine ⟨b', hb', hbf', fun x hx α hα ↦ ?_, fun β hβ x hx ↦ ?_⟩
  · obtain ⟨β, hβ, hαβ, ho, h⟩ := hbs x hx α hα
    exact ⟨β, hβ, hαβ, ho, hv β hβ x hx (.inl ⟨ho, h⟩)⟩
  · have hβκ := (ZFSet.pair_mem_prod.mp (hbf'.1 hx)).1
    exact (isFunction_of_isFunc hbf').2 _ _ _ hx (hv β hβκ ∅ small_empty (.inr ⟨hβ, rfl⟩))

/-- The bookkeeping function which gives at a successor stage the pair of the previous stage and
the value of `b`. -/
@[expose] noncomputable def predBook (κ b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun γ y ↦ ∃ δ ∈ κ, ∃ c ∈ ran b, γ = insert δ δ ∧ ZFSet.pair γ c ∈ b ∧
    y = ZFSet.pair δ c) κ (ZFSet.prod κ (ran b))

/-- The new bookkeeping function belongs to the model. -/
theorem predBook_mem {κ : ZFSet.{u}} (hκ : κ ∈ V) (hb : b ∈ V) : predBook κ b ∈ V := by
  have hr := ran_mem hb
  exact pairSep_mem (by zfdef) hκ (prod_mem hκ hr)

/-- The value of the new bookkeeping function at a successor stage. -/
theorem entry_predBook {κ δ c : ZFSet.{u}} (hf : IsFunction b) (hδ : δ ∈ κ)
    (hs : insert δ δ ∈ κ) (hc : ZFSet.pair (insert δ δ) c ∈ b) :
    entry (predBook κ b) (insert δ δ) = ZFSet.pair δ c := by
  have hi {γ y : ZFSet.{u}} (h : ZFSet.pair γ y ∈ predBook κ b) :
      ∃ δ c, γ = insert δ δ ∧ ZFSet.pair γ c ∈ b ∧ y = ZFSet.pair δ c := by
    obtain ⟨_, -, _, -, he, δ, -, c, -, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨δ, c, h⟩
  have hcr : c ∈ ran b := mem_ran.mpr ⟨_, hc⟩
  refine entry_eq ⟨fun z hz ↦ ?_, fun γ y y' hy hy' ↦ ?_⟩ (ZFSet.mem_pairSep.mpr ⟨_, hs, _,
    ZFSet.pair_mem_prod.mpr ⟨hδ, hcr⟩, rfl, δ, hδ, c, hcr, rfl, hc, rfl⟩)
  · obtain ⟨γ, -, y, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨γ, y, rfl⟩
  · obtain ⟨δ, c, rfl, hc, rfl⟩ := hi hy
    obtain ⟨δ', c', he, hc', rfl⟩ := hi hy'
    obtain rfl : δ = δ' := succ_inj he
    rw [hf.2 _ _ _ hc hc']

end TopologyByExample.Forcing.CreatureTower
