/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.FanGuessing.Predictive
import TopologyByExample.Forcing.ConvergenceModels.LastStep
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.Examples.NSVGammaNModel
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import all TopologyByExample.Forcing.FanGuessing.Internal
import all TopologyByExample.Forcing.FanGuessing.Iteration

/-!
# The fan guessing principle after forcing with a Souslin tree

Let `W` be a predictive extension of `V`, let `S` be a Souslin tree of `W` and let `Q` be a task in
the extension by a generic branch of `S`. For each countable history `t` and each node `p` we choose
in `W` a node `s` above `p` which decides what `Q` does with `t`. A set of countable ordinals can
code the decisions of all nodes about a set in the extension, and it can also mark one node `p`.
We predict the relation which says that a guess is correct for the decisions of the node chosen for
`t` and the marked node `p`. The function which we obtain belongs to `W`, and it solves the task in
the extension, because the nodes at which it is correct are dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel Runs PartitionForcing IndependentSplitting
open DiamondModels (IsCoded definable_settles)

/-! ### The predicted relation -/

/-- The ordinal `η` is a mark in `q`. -/
private def Marks (w q δ η : ZFSet.{u}) : Prop := ∃ i ∈ w, Tr q η i δ

/-- The guess is correct for the part of `q` which belongs to the only mark in `a`. -/
private def MarkedRel : Relation.{u} := fun T δ t q a b ζ ps ↦ ∀ η ∈ a, Marks (ps 0) q δ η →
  (∀ η' ∈ a, Marks (ps 0) q δ η' → η' = η) → ∃ q' ∈ T,
    (∀ y ∈ T, y ∈ q' ↔ ZFSet.pair η y ∈ q) ∧ GuessRel T δ t q' a b ζ ps

open PureDelta0 in
private theorem markedRel_isFirstOrder : IsFirstOrder MarkedRel.{u} := fun δ t q a b ζ p ↦
  .ball a ((bex (0 + p + 1) (delta0_tr (q + 2) 1 0 (δ + 2))).toPureFormula.imp
    ((ball (a + 1) ((bex (0 + p + 2) (delta0_tr (q + 3) 1 0 (δ + 3))).imp
      (eq 0 1))).toPureFormula.imp (.ex ((PureFormula.all
        ((mem 0 1).iff (pair_mem 2 0 (q + 3))).toPureFormula).and
          (guessRel_isFirstOrder (δ + 2) (t + 2) 0 (a + 2) (b + 2) (ζ + 2) (p + 2))))))

/-- The part of a task which matters at `δ`. -/
private noncomputable def taskPart (V : Set ZFSet.{u}) [TransitiveModel V] (δ : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.prod ZFSet.omega δ ∪ ZFSet.prod ZFSet.omega
    (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) (ZFSet.prod ZFSet.omega (fins V)))

/-- The task which belongs to the node `s`. A set is read from the codes of the pairs of a node
below `s` and an ordinal. The pairs `(i, δ)` serve as marks. -/
private def IsTask (S o c D δ t s y : ZFSet.{u}) : Prop :=
  (∃ i ∈ ZFSet.omega, y = ZFSet.pair i δ) ∨
  (∃ i ∈ ZFSet.omega, ∃ ζ ∈ δ, y = ZFSet.pair i ζ ∧ ∃ u ∈ S, u ⊆ s ∧ ∃ ξ ∈ δ,
    ZFSet.pair (ZFSet.pair u ξ) ζ ∈ c ∧ ZFSet.pair s (ZFSet.pair t (ZFSet.pair i ξ)) ∈ D) ∨
  ((∀ i ∈ ZFSet.omega, ∀ ζ ∈ o, ¬ y = ZFSet.pair i ζ) ∧ ZFSet.pair s (ZFSet.pair t y) ∈ D)

section Codes

variable {W : Set ZFSet.{u}} [TransitiveModel W] {S o c D DA p s δ q q' a : ZFSet.{u}}

/-- What is read from the decisions of a node is read from the codes of the decisions. -/
private theorem reads_codes (hT : IsBinarySouslinTreeIn W S) (ho : o.IsOrdinal) (hδo : δ ∈ o)
    (hc : IsInjection (ZFSet.prod S (insert o o)) o c) (hp : p ∈ S) (hs : s ∈ S)
    (hm : ∀ y ∈ S, ∀ z ∈ S, ∀ i, y ⊆ z → ZFSet.pair y i ∈ D → ZFSet.pair z i ∈ D)
    (hDA : IsCoded S o c D p DA) (hq' : ∀ i ∈ ZFSet.omega, ∀ ζ ∈ δ, ZFSet.pair i ζ ∈ q' ↔
      ∃ u ∈ S, u ⊆ s ∧ ∃ ξ ∈ δ, ZFSet.pair (ZFSet.pair u ξ) ζ ∈ c ∧ ZFSet.pair i ξ ∈ q)
    (ha : ∀ ξ ∈ δ, ξ ∈ a ↔ ZFSet.pair s ξ ∈ D) (hsd : δ ⊆ dom s)
    (hset : ∀ β ∈ δ, ∃ ε ∈ δ, ∀ t ∈ S, dom t = ε →
      DiamondModels.Settles S D t β ∧ ∃ ζ ∈ δ, ZFSet.pair (ZFSet.pair t β) ζ ∈ c) :
    ∀ y, Reads ZFSet.omega q δ a y → Reads ZFSet.omega q' δ (DA ∩ δ) y := by
  have hδs := ho.isTransitive _ hδo
  have hz {u β : ZFSet.{u}} (hu : u ∈ S) (hβ : β ∈ insert o o) :
      ZFSet.pair u β ∈ ZFSet.prod S (insert o o) := ZFSet.pair_mem_prod.mpr ⟨hu, hβ⟩
  refine fun y h ↦ ⟨h.1, fun i hi ↦ (h.2 i hi).trans ⟨?_, ?_⟩⟩
  · rintro ⟨ξ, hξ, h1, h2⟩
    obtain ⟨ε, hε, h⟩ := hset ξ hξ
    obtain ⟨u, hu, hud, hus⟩ := DiamondModels.exists_restriction hT s hs ε (hsd hε)
    obtain ⟨h, ζ, hζ, hζc⟩ := h u hu hud
    have hsD := (ha ξ hξ).mp h2
    have huD := h.resolve_right fun h ↦ h s hs hus hsD
    exact ⟨ζ, hζ, (hq' i hi ζ hζ).mpr ⟨u, hu, hus, ξ, hξ, hζc, h1⟩, ZFSet.mem_inter.mpr
      ⟨(hDA ζ (hδs hζ)).mpr (.inr ⟨u, hu, ξ, hδs hξ, hζc, huD⟩), hζ⟩⟩
  · rintro ⟨ζ, hζ, h1, h2⟩
    obtain ⟨u, hu, hus, ξ, hξ, hζc, hq⟩ := (hq' i hi ζ hζ).mp h1
    have hξo := hδs hξ
    refine ⟨ξ, hξ, hq, (ha ξ hξ).mpr ?_⟩
    have hinj {u' β : ZFSet.{u}} (hu' : u' ∈ S) (hβ : β ∈ insert o o)
        (h : ZFSet.pair (ZFSet.pair u' β) ζ ∈ c) : u' = u ∧ β = ξ :=
      ZFSet.pair_inj.mp (hc.2 _ (hz hu' hβ) _ (hz hu (ZFSet.mem_insert_of_mem _ hξo)) ζ (hδs hζ)
        h hζc)
    rcases (hDA ζ (hδs hζ)).mp (ZFSet.mem_inter.mp h2).1 with h | ⟨u', hu', β, hβ, h, hD⟩
    · obtain ⟨-, rfl⟩ := hinj hp (ZFSet.mem_insert _ _) h
      exact (ZFSet.mem_irrefl _ hξo).elim
    · obtain ⟨rfl, rfl⟩ := hinj hu' (ZFSet.mem_insert_of_mem _ hβ) h
      exact hm _ hu _ hs _ hus hD

end Codes

section Names

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {S D : ZFSet.{u}}

private theorem taskPart_mem (hVW : V ⊆ W) {δ : ZFSet.{u}} (hδ : δ ∈ W) : taskPart V δ ∈ W := by
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  exact union_mem (prod_mem hw hδ) (prod_mem hw (prod_mem (prod_mem hw hw) (prod_mem hw
    (hVW fins_mem))))

private theorem taskPart_countable (hVW : V ⊆ W) {δ : ZFSet.{u}} (hδ : δ ∈ W)
    (h : IsCountableIn W δ) : IsCountableIn W (taskPart V δ) := by
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have hF := hVW (fins_mem (V := V))
  have hFi : IsCountableIn W (fins V) := by
    obtain ⟨i, hi, hii⟩ := hasInjectionIn_fins (V := V)
    exact ⟨i, hVW hi, hii⟩
  have hi : IsCountableIn W ZFSet.omega.{u} := isCountableIn_omega
  exact isCountableIn_union (prod_mem hw hδ) (prod_mem hw (prod_mem (prod_mem hw hw)
    (prod_mem hw hF))) (isCountableIn_prod hw hδ hi h) (isCountableIn_prod hw (prod_mem
      (prod_mem hw hw) (prod_mem hw hF)) hi (isCountableIn_prod (prod_mem hw hw) (prod_mem hw hF)
        (isCountableIn_prod hw hw hi hi) (isCountableIn_prod hw hF hi hFi)))

private theorem definable_dom : Definable2 W (fun s γ : ZFSet.{u} ↦ dom s = γ) :=
  (pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl

/-- The histories. -/
private noncomputable def histories (W : Set ZFSet.{u}) [TransitiveModel W] (o : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ δ ∈ o, dom t = δ) (powersetIn W (ZFSet.prod o o))

/-- The restriction of a function is a history. -/
private theorem restrict_mem_histories {T δ : ZFSet.{u}} (ho : aleph1In V ∈ W) (hT : T ∈ W)
    (hTf : ZFSet.IsFunc (aleph1In V) (aleph1In V) T) (hδ : δ ∈ aleph1In V) :
    dom (restrict T δ) = δ ∧ restrict T δ ∈ histories W (aleph1In V) := by
  have hdom : dom (restrict T δ) = δ := by
    ext d
    rw [mem_dom]
    constructor
    · rintro ⟨v, hv⟩
      obtain ⟨-, a, ha, y, he⟩ := mem_restrict.mp hv
      exact (ZFSet.pair_inj.mp he).1 ▸ ha
    · intro hd
      obtain ⟨v, hv, -⟩ := hTf.2 d (isOrdinal_aleph1In.isTransitive _ hδ hd)
      exact ⟨v, mem_restrict.mpr ⟨hv, d, hd, v, rfl⟩⟩
  exact ⟨hdom, ZFSet.mem_sep.mpr ⟨(mem_powersetIn (prod_mem ho ho)).mpr
    ⟨restrict_mem hT (trans ho hδ), fun z hz ↦ hTf.1 (mem_restrict.mp hz).1⟩, δ, hδ, hdom⟩⟩

/-- The countable ordinals can code the pairs of a node and an ordinal which is at most `ω₁`. -/
private theorem exists_node_codes (hVW : V ⊆ W) (he : aleph1In W = aleph1In V) (hS : S ∈ W)
    (hT : IsBinarySouslinTreeIn W S) :
    HasInjectionIn W (ZFSet.prod S (insert (aleph1In V) (aleph1In V))) (aleph1In V) := by
  have hoW : aleph1In V ∈ W := hVW aleph1In_mem
  have hoi : insert (aleph1In V) (aleph1In V) ∈ W := insert_mem hoW hoW
  rw [← he] at hoi ⊢
  exact hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
    hS hoi (_root_.TopologyByExample.Forcing.SplittingColumns.souslinTree_small hS hT)
    (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem
      (isLimitOrdinal_aleph2In.2.2 _ aleph1In_mem_aleph2In))

/-- For each history and each node there is a node above it which decides the task. -/
private theorem exists_deciding (hVW : V ⊆ W) (he : aleph1In W = aleph1In V) (hS : S ∈ W)
    (hT : IsBinarySouslinTreeIn W S) (hD : D ∈ W)
    (hm : ∀ y ∈ S, ∀ z ∈ S, ∀ i, y ⊆ z → ZFSet.pair y i ∈ D → ZFSet.pair z i ∈ D) :
    ∃ σ ∈ W, ZFSet.IsFunc (ZFSet.prod (histories W (aleph1In V)) S) S σ ∧
      ∀ t ∈ histories W (aleph1In V), ∀ p ∈ S, ∀ s, ZFSet.pair (ZFSet.pair t p) s ∈ σ →
        p ⊆ s ∧ dom t ⊆ dom s ∧ ∀ y ∈ codeSet V, (∀ i ∈ ZFSet.omega, ∀ ζ ∈ aleph1In V,
          y = ZFSet.pair i ζ → ζ ∈ dom t) → DiamondModels.Settles S D s (ZFSet.pair t y) := by
  have hoW : aleph1In V ∈ W := hVW aleph1In_mem
  have hH : histories W (aleph1In V) ∈ W :=
    sep_mem_of_definable (by zfdef [definable_dom (W := W)]) (powersetIn_mem (prod_mem hoW hoW))
  have hCW := hVW (codeSet_mem (V := V))
  have hs := definable_settles hS hD
  have hpart {δ y : ZFSet.{u}} (hδ : δ ∈ aleph1In V) : y ∈ taskPart V δ ↔ y ∈ codeSet V ∧
      ∀ i ∈ ZFSet.omega, ∀ ζ ∈ aleph1In V, y = ZFSet.pair i ζ → ζ ∈ δ := by
    have hδo := isOrdinal_aleph1In.isTransitive _ hδ
    rw [taskPart, codeSet, ZFSet.mem_union, ZFSet.mem_union]
    constructor
    · rintro (h | h)
      · obtain ⟨i, hi, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp h
        refine ⟨.inl (ZFSet.pair_mem_prod.mpr ⟨hi, hδo hζ⟩), fun i' _ ζ' _ h ↦ ?_⟩
        exact (ZFSet.pair_inj.mp h).2 ▸ hζ
      · refine ⟨.inr h, fun i hi ζ hζ he ↦ ?_⟩
        subst he
        obtain ⟨u, -, v, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp h).2
        exact (pair_notMem_ordinal isOrdinal_aleph1In hζ).elim
    · rintro ⟨h | h, h'⟩
      · obtain ⟨i, hi, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp h
        exact .inl (ZFSet.pair_mem_prod.mpr ⟨hi, h' i hi ζ hζ rfl⟩)
      · exact .inr h
  obtain ⟨σ, hσ, hσf, h⟩ := exists_selector_of_definable
    (P := fun i s ↦ ∀ t ∈ histories W (aleph1In V), ∀ p ∈ S, i = ZFSet.pair t p →
      p ⊆ s ∧ dom t ⊆ dom s ∧ ∀ y ∈ codeSet V, (∀ i ∈ ZFSet.omega, ∀ ζ ∈ aleph1In V,
        y = ZFSet.pair i ζ → ζ ∈ dom t) → DiamondModels.Settles S D s (ZFSet.pair t y))
    (prod_mem hH hS) hS (by zfdef [hs]) fun i hi ↦ by
      obtain ⟨t, ht, p, hp, rfl⟩ := ZFSet.mem_prod.mp hi
      have htW := trans hH ht
      obtain ⟨δ, hδ, hδt⟩ := (ZFSet.mem_sep.mp ht).2
      have hδW := trans hoW hδ
      obtain ⟨γ, hγ, h⟩ := DiamondModels.exists_settled_level hS hT hD hm (taskPart_mem hVW hδW)
        (taskPart_countable hVW hδW (isCountableIn_of_mem_aleph1In (he ▸ hδ))) htW
      have hpd := hT.isOrdinal_dom hp
      have hu := union_mem_aleph1In hpd (union_mem_aleph1In hγ (he ▸ hδ))
      obtain ⟨s, hs, hsd, hps⟩ := hT.2.2.2.2.1 p hp _ hu fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)
      refine ⟨s, hs, fun t' _ p' _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨hps, fun x hx ↦ ?_, fun y hy h' ↦ h s hs (fun x hx ↦ ?_) y ((hpart hδ).mpr ⟨hy, ?_⟩)⟩
      · rw [hsd]
        exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr (hδt ▸ hx))))
      · rw [hsd]
        exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hx)))
      · exact hδt ▸ h'
  refine ⟨σ, hσ, hσf, fun t ht p hp s hts ↦ ?_⟩
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hσf) hts
  exact h _ (ZFSet.pair_mem_prod.mpr ⟨ht, hp⟩) t ht p hp rfl

/-- The guess of `T` at `δ` is correct for the decisions of the node `s`. -/
private def IsGoodAt (V W : Set ZFSet.{u}) [TransitiveModel V] (S D A B T D₁ D₂ s δ : ZFSet.{u}) :
    Prop :=
  δ ≠ ∅ ∧ δ ⊆ dom s ∧
  (∀ y ∈ codeSet V, (∀ i ∈ ZFSet.omega, ∀ ζ ∈ aleph1In V, y = ZFSet.pair i ζ → ζ ∈ δ) →
    DiamondModels.Settles S D s (ZFSet.pair (restrict T δ) y)) ∧
  (∀ β ∈ δ, DiamondModels.Settles S D₁ s β ∧ DiamondModels.Settles S D₂ s β) ∧
  ∃ q ∈ W, ∃ a ∈ W, ∃ b ∈ W,
    (∀ y ∈ codeSet V, y ∈ q ↔ ZFSet.pair s (ZFSet.pair (restrict T δ) y) ∈ D) ∧
    (a ⊆ δ ∧ ∀ ξ ∈ δ, ξ ∈ a ↔ ZFSet.pair s ξ ∈ D₁) ∧
    (b ⊆ δ ∧ ∀ ξ ∈ δ, ξ ∈ b ↔ ZFSet.pair s ξ ∈ D₂) ∧ ∃ ζ ∈ aleph1In V, ZFSet.pair δ ζ ∈ T ∧
      TupleRel W [ZFSet.omega, aleph1In V, A, B] (ZFSet.pair δ (ZFSet.pair (restrict T δ)
        (ZFSet.pair q (ZFSet.pair a (ZFSet.pair b ζ)))))

/-- Decisions of a node above a level which decides. -/
private theorem settles_mono {D₁ s u i : ZFSet.{u}} (hu : u ∈ S) (hs : s ∈ S) (hus : u ⊆ s)
    (hm : ∀ y ∈ S, ∀ z ∈ S, ∀ i, y ⊆ z → ZFSet.pair y i ∈ D₁ → ZFSet.pair z i ∈ D₁)
    (h : DiamondModels.Settles S D₁ u i) : DiamondModels.Settles S D₁ s i :=
  h.imp (hm u hu s hs i hus) fun h w hw hsw ↦ h w hw (hus.trans hsw)

/-- **A sequence of guesses which is correct for the decisions of densely many nodes.** -/
private theorem PredictiveExtension.exists_names_guess (h : PredictiveExtension V W) (hS : S ∈ W)
    (hT : IsBinarySouslinTreeIn W S) (hD : D ∈ W)
    (hm : ∀ y ∈ S, ∀ z ∈ S, ∀ i, y ⊆ z → ZFSet.pair y i ∈ D → ZFSet.pair z i ∈ D)
    {A B : ZFSet.{u}} (hAB : IsGuessTable V A B) :
    ∃ T ∈ W, ZFSet.IsFunc (aleph1In V) (aleph1In V) T ∧ ∀ D₁ ∈ W, ∀ D₂ ∈ W,
      (∀ y ∈ S, ∀ z ∈ S, ∀ i, y ⊆ z → ZFSet.pair y i ∈ D₁ → ZFSet.pair z i ∈ D₁) →
      (∀ y ∈ S, ∀ z ∈ S, ∀ i, y ⊆ z → ZFSet.pair y i ∈ D₂ → ZFSet.pair z i ∈ D₂) →
      ∀ E ∈ W, IsClubIn W E → ∀ p ∈ S, ∃ s ∈ S, p ⊆ s ∧ ∃ δ ∈ E,
        IsGoodAt V W S D A B T D₁ D₂ s δ := by
  have he := h.aleph1
  have hoV : aleph1In V ∈ V := aleph1In_mem
  have hoW : aleph1In V ∈ W := h.subset hoV
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have hwo : ZFSet.omega.{u} ⊆ aleph1In V := omega_subset_aleph1In
  have ho : (aleph1In V).IsOrdinal := isOrdinal_aleph1In
  have hH : histories W (aleph1In V) ∈ W :=
    sep_mem_of_definable (by zfdef [definable_dom (W := W)]) (powersetIn_mem (prod_mem hoW hoW))
  obtain ⟨σ, hσ, hσf, hσs⟩ := exists_deciding h.subset he hS hT hD hm
  obtain ⟨c, hc, hci⟩ := exists_node_codes h.subset he hS hT
  have hCV := codeSet_mem (V := V)
  have hCW := h.subset hCV
  let Y := ZFSet.prod (aleph1In V) (codeSet V)
  have hY : Y ∈ V := prod_mem hoV hCV
  have hYi : HasInjectionIn V Y (aleph1In V) := hasInjectionIn_prod_of_bounds hoV
    isCardinalIn_aleph1In hwo hoV hCV (hasInjectionIn_refl hoV) codeSet_small
  let R (t z : ZFSet.{u}) : Prop := ∃ p ∈ S, ∃ η ∈ aleph1In V, ∃ y ∈ codeSet V, z = ZFSet.pair η y ∧
    ZFSet.pair (ZFSet.pair p (aleph1In V)) η ∈ c ∧ ∃ s ∈ S, ZFSet.pair (ZFSet.pair t p) s ∈ σ ∧
      IsTask S (aleph1In V) c D (dom t) t s y
  have hR : Definable2 W R := by unfold R IsTask; zfdef
  let F := ZFSet.pairSep R (histories W (aleph1In V)) Y
  have hF : F ∈ W := pairSep_mem hR hH (h.subset hY)
  -- The task of a marked node.
  have hFs {t : ZFSet.{u}} (ht : t ∈ histories W (aleph1In V)) {p η s y : ZFSet.{u}} (hp : p ∈ S)
      (hη : ZFSet.pair (ZFSet.pair p (aleph1In V)) η ∈ c)
      (hs : ZFSet.pair (ZFSet.pair t p) s ∈ σ) : ZFSet.pair η y ∈ section_ F Y t ↔
        y ∈ codeSet V ∧ IsTask S (aleph1In V) c D (dom t) t s y := by
    have hηo := (ZFSet.pair_mem_prod.mp (hci.1.1 hη)).2
    rw [section_, ZFSet.mem_sep, ZFSet.mem_pairSep]
    constructor
    · rintro ⟨-, t', -, z, -, he, p', hp', η', hη', y', hy', hz, h1, s', -, h2, h3⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz
      have hpp := hci.2 _ (ZFSet.pair_mem_prod.mpr ⟨hp', ZFSet.mem_insert _ _⟩) _
        (ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_insert _ _⟩) _ hηo h1 hη
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hpp
      exact ⟨hy', (isFunction_of_isFunc hσf).2 _ _ _ h2 hs ▸ h3⟩
    · rintro ⟨hy, h3⟩
      have hz := ZFSet.pair_mem_prod.mpr ⟨hηo, hy⟩
      exact ⟨hz, t, ht, _, hz, rfl, p, hp, η, hηo, y, hy, rfl, hη, s,
        (ZFSet.pair_mem_prod.mp (hσf.1 hs)).2, hs, h3⟩
  obtain ⟨T, hTW, hTf, hpred⟩ := h.predicts Y hY hYi F hF MarkedRel markedRel_isFirstOrder
    [ZFSet.omega, aleph1In V, A, B] (by
      intro p hp
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl | rfl | rfl
      exacts [omega_mem, hoV, hAB.left_mem, hAB.right_mem])
    fun δ hδ _ t ht htf a ha _ b hb _ ↦ by
      by_cases hex : ∃ η ∈ a, Marks ZFSet.omega (section_ F Y t) δ η ∧
        ∀ η' ∈ a, Marks ZFSet.omega (section_ F Y t) δ η' → η' = η
      swap
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun η hη h1 h2 ↦
          (hex ⟨η, hη, h1, h2⟩).elim⟩
      obtain ⟨η, hη, h1, h2⟩ := hex
      have hηW := trans ha hη
      have hsW : section_ F Y t ∈ W := sep_mem_of_definable (by zfdef) (h.subset hY)
      have hq : ZFSet.sep (fun y ↦ ZFSet.pair η y ∈ section_ F Y t) (codeSet V) ∈ W :=
        sep_mem_of_definable (by zfdef) hCW
      obtain ⟨ζ, hζ, hg⟩ := exists_correct h.subset he h.localizes h.ground hAB hδ ht htf hq ha hb
      refine ⟨ζ, hζ, fun η' hη' h1' _ ↦ ?_⟩
      obtain rfl := h2 η' hη' h1'
      exact ⟨_, hq, fun y _ ↦ ZFSet.mem_sep.trans (and_iff_right_of_imp fun hy ↦
        (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hy).1).2), hg⟩
  refine ⟨T, hTW, hTf, fun D₁ hD₁ D₂ hD₂ hm₁ hm₂ E hE hEc p hp ↦ ?_⟩
  have hcf : ZFSet.IsFunc (ZFSet.prod S (insert (aleph1In V) (aleph1In V))) (aleph1In W) c := by
    rw [he]
    exact hci.1
  have hsub : aleph1In W ⊆ insert (aleph1In V) (aleph1In V) := by
    rw [he]
    exact fun x hx ↦ ZFSet.mem_insert_of_mem _ hx
  obtain ⟨E₁, hE₁, hE₁c, hE₁s⟩ := DiamondModels.exists_club_settled hS hT hD₁ hm₁ hc hcf hsub
  obtain ⟨E₂, hE₂, hE₂c, hE₂s⟩ := DiamondModels.exists_club_settled hS hT hD₂ hm₂ hc hcf hsub
  have hpo : ZFSet.pair p (aleph1In V) ∈ ZFSet.prod S (insert (aleph1In V) (aleph1In V)) :=
    ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_insert _ _⟩
  obtain ⟨η, hη, -⟩ := hci.1.2 _ hpo
  have hηo := (ZFSet.pair_mem_prod.mp (hci.1.1 hη)).2
  obtain ⟨h3, h4⟩ := isClubIn_above (M := W) (he.symm ▸ hηo)
  rw [he] at h3 h4
  have hcode {D' : ZFSet.{u}} (hD' : D' ∈ W) : ∃ f ∈ W, IsCoded S (aleph1In V) c D' p f := by
    have hpW := trans hS hp
    refine ⟨_, sep_mem_of_definable (P := fun x ↦ ZFSet.pair (ZFSet.pair p (aleph1In V)) x ∈ c ∨
      ∃ u ∈ S, ∃ β ∈ aleph1In V, ZFSet.pair (ZFSet.pair u β) x ∈ c ∧ ZFSet.pair u β ∈ D')
      (by zfdef) hoW, fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩
  obtain ⟨f, hf, hfc⟩ := hcode hD₁
  obtain ⟨x, hx, hxc⟩ := hcode hD₂
  have hE' := inter_mem (inter_mem hE h3) (inter_mem hE₁ hE₂)
  have hEc' := isClubIn_inter (inter_mem hE h3) (inter_mem hE₁ hE₂) (isClubIn_inter hE h3 hEc h4)
    (isClubIn_inter hE₁ hE₂ hE₁c hE₂c)
  unfold IsClubIn at hEc'
  rw [he] at hEc'
  obtain ⟨δ, hδ, hδ0, ζ, hζ, hrel⟩ := hpred f hf x hx _ hE' hEc'
  have hδo := hEc'.1 hδ
  obtain ⟨hδ', hδ''⟩ := ZFSet.mem_inter.mp hδ
  obtain ⟨hδE, hηδ⟩ := ZFSet.mem_inter.mp hδ'
  obtain ⟨hδ1, hδ2⟩ := ZFSet.mem_inter.mp hδ''
  have hηδ := (ZFSet.mem_sep.mp hηδ).2
  have hδW := trans hoW hδo
  have hδs := ho.isTransitive _ hδo
  have htW : restrict T δ ∈ W := restrict_mem hTW hδW
  obtain ⟨hdom, hth⟩ := restrict_mem_histories hoW hTW hTf hδo
  obtain ⟨s, hs, -⟩ := hσf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hth, hp⟩)
  have hsS := (ZFSet.pair_mem_prod.mp (hσf.1 hs)).2
  obtain ⟨hps, hds, hset⟩ := hσs _ hth p hp s hs
  have hsec {y : ZFSet.{u}} := hFs (y := y) hth hp hη hs
  rw [hdom] at hds hset hsec
  have hmark {η' : ZFSet.{u}} (hη' : η' ∈ f ∩ δ)
      (h' : Marks ZFSet.omega (section_ F Y (restrict T δ)) δ η') : η' = η := by
    obtain ⟨i, -, h'⟩ := h'
    obtain ⟨t', -, z, -, he, p', hp', η'', hη'', y', -, hz, h1, -⟩ :=
      ZFSet.mem_pairSep.mp (ZFSet.mem_sep.mp h').2
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hz
    have hi {u β : ZFSet.{u}} (hu : u ∈ S) (hβ : β ∈ insert (aleph1In V) (aleph1In V))
        (h : ZFSet.pair (ZFSet.pair u β) η' ∈ c) : p' = u ∧ aleph1In V = β :=
      ZFSet.pair_inj.mp (hci.2 _ (ZFSet.pair_mem_prod.mpr ⟨hp', ZFSet.mem_insert _ _⟩) _
        (ZFSet.pair_mem_prod.mpr ⟨hu, hβ⟩) _ hη'' h1 h)
    rcases (hfc η' hη'').mp (ZFSet.mem_inter.mp hη').1 with h | ⟨u, hu, β, hβ, h, -⟩
    · obtain ⟨rfl, -⟩ := hi hp (ZFSet.mem_insert _ _) h
      exact (isFunction_of_isFunc hci.1).2 _ _ _ h1 hη
    · obtain ⟨-, rfl⟩ := hi hu (ZFSet.mem_insert_of_mem _ hβ) h
      exact (ZFSet.mem_irrefl _ hβ).elim
  have hzo : ZFSet.pair ∅ δ ∈ codeSet V :=
    ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hδo⟩))
  obtain ⟨q', hq', hq'm, hg⟩ := hrel η (ZFSet.mem_inter.mpr ⟨(hfc η hηo).mpr (.inl hη), hηδ⟩)
    ⟨∅, ZFSet.omega_zero, hsec.mpr ⟨hzo, .inl ⟨∅, ZFSet.omega_zero, rfl⟩⟩⟩
    fun η' h1 h2 ↦ hmark h1 h2
  have hq'i {y : ZFSet.{u}} (hy : y ∈ codeSet V) :
      y ∈ q' ↔ IsTask S (aleph1In V) c D δ (restrict T δ) s y :=
    (hq'm y (trans hCW hy)).trans (hsec.trans (and_iff_right hy))
  -- The set which is assigned to the node, and the decisions of the node.
  have hsW := trans hS hsS
  let q := ZFSet.sep (fun y ↦ ZFSet.pair s (ZFSet.pair (restrict T δ) y) ∈ D) (codeSet V)
  have hq : q ∈ W := sep_mem_of_definable (by zfdef) hCW
  have hqi {y : ZFSet.{u}} (hy : y ∈ codeSet V) :
      y ∈ q ↔ ZFSet.pair s (ZFSet.pair (restrict T δ) y) ∈ D :=
    ZFSet.mem_sep.trans (and_iff_right hy)
  have hcut {D' : ZFSet.{u}} (hD' : D' ∈ W) : ZFSet.sep (fun ξ ↦ ZFSet.pair s ξ ∈ D') δ ∈ W :=
    sep_mem_of_definable (by zfdef) hδW
  have hcuti {D' ξ : ZFSet.{u}} (hξ : ξ ∈ δ) : ξ ∈ ZFSet.sep (fun ξ ↦ ZFSet.pair s ξ ∈ D') δ ↔
      ZFSet.pair s ξ ∈ D' := ZFSet.mem_sep.trans (and_iff_right hξ)
  have hpairs {i ζ : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (hζ : ζ ∈ δ) : ZFSet.pair i ζ ∈ q' ↔
      ∃ u ∈ S, u ⊆ s ∧ ∃ ξ ∈ δ, ZFSet.pair (ZFSet.pair u ξ) ζ ∈ c ∧ ZFSet.pair i ξ ∈ q := by
    have hC {ξ : ZFSet.{u}} (hξ : ξ ∈ δ) : ZFSet.pair i ξ ∈ codeSet V :=
      ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨hi, hδs hξ⟩))
    rw [hq'i (hC hζ)]
    constructor
    · rintro (⟨i', -, h⟩ | ⟨i', -, ζ', -, h, u, hu, hus, ξ, hξ, h1, h2⟩ | ⟨h, -⟩)
      · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp h).2 ▸ hζ)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        exact ⟨u, hu, hus, ξ, hξ, h1, (hqi (hC hξ)).mpr h2⟩
      · exact (h i hi ζ (hδs hζ) rfl).elim
    · rintro ⟨u, hu, hus, ξ, hξ, h1, h2⟩
      exact .inr (.inl ⟨i, hi, ζ, hζ, rfl, u, hu, hus, ξ, hξ, h1, (hqi (hC hξ)).mp h2⟩)
  have hset' {D' : ZFSet.{u}}
      (hm' : ∀ y ∈ S, ∀ z ∈ S, ∀ i, y ⊆ z → ZFSet.pair y i ∈ D' → ZFSet.pair z i ∈ D')
      (h : ∀ β ∈ δ, ∃ ε ∈ δ, ∀ t ∈ S, dom t = ε → DiamondModels.Settles S D' t β ∧
        ∃ ζ ∈ δ, ZFSet.pair (ZFSet.pair t β) ζ ∈ c) {β : ZFSet.{u}} (hβ : β ∈ δ) :
      DiamondModels.Settles S D' s β := by
    obtain ⟨ε, hε, h⟩ := h β hβ
    obtain ⟨u, hu, hud, hus⟩ := DiamondModels.exists_restriction hT s hsS ε (hds hε)
    exact settles_mono hu hsS hus hm' (h u hu hud).1
  have hr₁ := reads_codes hT ho hδo hci hp hsS hm₁ hfc (fun i hi ζ hζ ↦ hpairs hi hζ)
    (fun ξ hξ ↦ hcuti hξ) hds (hE₁s δ hδ1)
  have hr₂ := reads_codes hT ho hδo hci hp hsS hm₂ hxc (fun i hi ζ hζ ↦ hpairs hi hζ)
    (fun ξ hξ ↦ hcuti hξ) hds (hE₂s δ hδ2)
  have hζo := (ZFSet.pair_mem_prod.mp (hTf.1 hζ)).2
  refine ⟨s, hsS, hps, δ, hδE, hδ0, hds, hset, fun β hβ ↦ ⟨hset' hm₁ (hE₁s δ hδ1) hβ,
    hset' hm₂ (hE₂s δ hδ2) hβ⟩, q, hq, _, hcut hD₁, _, hcut hD₂, fun y hy ↦ hqi hy,
    ⟨ZFSet.sep_subset, fun ξ hξ ↦ hcuti hξ⟩, ⟨ZFSet.sep_subset, fun ξ hξ ↦ hcuti hξ⟩, ζ, hζo, hζ,
    _, hδW, _, htW, _, hq, _, hcut hD₁, _, hcut hD₂, ζ, trans hoW hζo, rfl,
    hg.congr h.subset hAB hδW htW (trans hoW hζo) hr₁ hr₂ fun k hk n hn r hr i hi z hz ↦ ?_⟩
  have hy : ZFSet.pair k (ZFSet.pair (ZFSet.pair n r) (ZFSet.pair i z)) ∈ codeSet V :=
    ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hk, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hr⟩, ZFSet.pair_mem_prod.mpr ⟨hi, mem_fins hi hz⟩⟩⟩))
  have hno {i' ζ' : ZFSet.{u}} (hζ' : ζ' ∈ aleph1In V) :
      ZFSet.pair k (ZFSet.pair (ZFSet.pair n r) (ZFSet.pair i z)) ≠ ZFSet.pair i' ζ' := fun h ↦
    pair_notMem_ordinal ho ((ZFSet.pair_inj.mp h).2 ▸ hζ')
  rw [Tr, Tr, hq'i hy, hqi hy]
  constructor
  · rintro (⟨i', -, h⟩ | ⟨i', -, ζ', hζ', h, -⟩ | ⟨-, h⟩)
    exacts [(hno hδo h).elim, (hno (hδs hζ') h).elim, h]
  · exact fun h ↦ .inr (.inr ⟨fun i' _ ζ' hζ' ↦ hno hζ', h⟩)

end Names

/-- **Forcing with a Souslin tree over a predictive extension gives the fan guessing
principle.** -/
theorem PredictiveExtension.fanGuessingIn_souslinTree {V : Set ZFSet.{u}} [TransitiveModel V]
    {W : CTM.{u}} (h : PredictiveExtension V W.carrier) {S : ZFSet.{u}} (hS : S ∈ W.carrier)
    (hT : IsBinarySouslinTreeIn W.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) :
    FanGuessingIn (W.extend _ hG).carrier := by
  have hWN : W.carrier ⊆ (W.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hVN := h.subset.trans hWN
  have he := (souslinTree_aleph1In_eq W hS hT hG).trans h.aleph1
  have hr := souslinTree_powersetIn_omega_eq W hS hT hG
  have hle {s t : ZFSet.{u}} : (b3SouslinTreePoset S hS hT).Le s t ↔ s ∈ S ∧ t ∈ S ∧ t ⊆ s :=
    souslinTreePoset_le_iff W hS hT
  have hoW : aleph1In V ∈ W.carrier := h.subset aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ W.carrier := omega_mem
  have hCW := h.subset (codeSet_mem (V := V))
  have hoo := prod_mem hoW hoW
  obtain ⟨A, B, hAB⟩ := exists_guessTable h.ch
  have hAW := h.subset hAB.left_mem
  have hBW := h.subset hAB.right_mem
  intro Q hQ hQf
  rw [he] at hQf ⊢
  obtain ⟨F, hF, hFi⟩ := exists_answers (hWN hoW) (hWN hAW) (hWN hBW) hQ (hWN hCW)
  have hup {D : ZFSet.{u}}
      (h : ∀ p q z, (b3SouslinTreePoset S hS hT).Le q p → ZFSet.pair p z ∈ D →
        ZFSet.pair q z ∈ D) :
      ∀ y ∈ S, ∀ z ∈ S, ∀ i, y ⊆ z → ZFSet.pair y i ∈ D → ZFSet.pair z i ∈ D :=
    fun y hy z hz i hyz ↦ h y z i (hle.mpr ⟨hz, hy, hyz⟩)
  have hset {D z s : ZFSet.{u}}
      (h : ∀ p q z, (b3SouslinTreePoset S hS hT).Le q p → ZFSet.pair p z ∈ D →
        ZFSet.pair q z ∈ D) (hs : s ∈ G) (h' : DiamondModels.Settles S D s z) :
      (∃ p ∈ G, ZFSet.pair p z ∈ D) ↔ ZFSet.pair s z ∈ D := by
    refine ⟨fun ⟨p, hp, hpz⟩ ↦ h'.resolve_right fun h' ↦ ?_, fun h ↦ ⟨s, hs, h⟩⟩
    obtain ⟨r, -, hrs, hrp⟩ := hG.directed hs hp
    exact h' r (hle.mp hrs).1 (hle.mp hrs).2.2 (h p r z hrp hpz)
  obtain ⟨D, hD, hDm, hDi⟩ := exists_decisions W _ hG hF (prod_mem (powersetIn_mem hoo) hCW)
  obtain ⟨T, hTW, hTf, hgood⟩ := h.exists_names_guess hS hT hD (hup hDm) hAB
  refine ⟨comp A T, comp_mem (hWN hAW) (hWN hTW), comp B T, comp_mem (hWN hBW) (hWN hTW),
    isGuess_comp hVN hAB hTf, fun f hf hfs x hx hxs g hg hgf ↦ ?_⟩
  obtain ⟨D₁, hD₁, hD₁m, hD₁i⟩ := exists_decisions W _ hG hf hoW
  obtain ⟨D₂, hD₂, hD₂m, hD₂i⟩ := exists_decisions W _ hG hx hoW
  -- A closed unbounded set of ordinals which are closed under the function.
  obtain ⟨E, hE, hEc, hEg⟩ := exists_club_closed (M := (W.extend _ hG).carrier)
    (R := fun ξ η ↦ ZFSet.pair ξ η ∈ g) (by zfdef) fun ξ hξ ↦ by
      rw [he] at hξ ⊢
      obtain ⟨η, hη, -⟩ := hgf.2 ξ hξ
      exact ⟨η, (ZFSet.pair_mem_prod.mp (hgf.1 hη)).2, hη⟩
  obtain ⟨E₀, hE₀, hE₀c, hE₀E⟩ := ccc_club_contains_ground_club W _
    (b3SouslinTreePoset_hasCCC _ hS hT) hG hE hEc
  have hrel := definable_tupleRel h.subset hAB
  obtain ⟨s, hsG, ⟨δ, hδE, hδ0, hδs, h1, h2, q, hq, a, ha, b, hb, hqi, hai, hbi, ζ, hζ, hδζ,
      δ', -, t', -, q', -, a', -, b', -, ζ', -, htup, hg⟩, -⟩ :=
    hG.meets_definable_denseBelow hG.one_mem
      (Q := fun s ↦ ∃ δ ∈ E₀, IsGoodAt V W.carrier S D A B T D₁ D₂ s δ) (by
        unfold IsGoodAt
        zfdef [hrel, definable_settles hS hD, definable_settles hS hD₁,
          definable_settles hS hD₂]) fun p hp _ ↦ by
      obtain ⟨s, hs, hps, h⟩ := hgood D₁ hD₁ D₂ hD₂ (hup hD₁m) (hup hD₂m) E₀ hE₀ hE₀c p hp
      exact ⟨s, hs, hle.mpr ⟨hs, hp, hps⟩, h⟩
  simp only [ZFSet.pair_inj] at htup
  obtain ⟨e₁, e₂, e₃, e₄, e₅, e₆⟩ := htup
  rw [← e₁, ← e₂, ← e₃, ← e₄, ← e₅, ← e₆] at hg
  have hδ : δ ∈ aleph1In V := h.aleph1 ▸ hE₀c.1 hδE
  have hδo := isOrdinal_aleph1In.isTransitive _ hδ
  have hδT := (isOrdinal_aleph1In.mem hδ).isTransitive
  obtain ⟨h0, hcl⟩ := hEg δ (hE₀E hδE)
  refine ⟨δ, hδ, ⟨∅, h0, rfl⟩, fun ξ hξ η _ hη ↦ ?_,
    fun s' hs' v hv e hee B' hB' u hu c hc hrs hrv hhe hce hTr ↦ ?_⟩
  · obtain ⟨β, hβ, -, η', hη', h'⟩ := hcl ξ hξ
    rw [(hgf.2 ξ (hδo hξ)).unique hη h']
    exact hδT _ hβ hη'
  subst hhe hce
  obtain rfl := eq_comp_restrict hrs
  obtain rfl := eq_comp_restrict hrv
  have hδW := trans hoW hδ
  have htW : restrict T δ ∈ W.carrier := restrict_mem hTW hδW
  have hts : restrict T δ ⊆ ZFSet.prod (aleph1In V) (aleph1In V) := fun z hz ↦
    hTf.1 (mem_restrict.mp hz).1
  have hζW := trans hoW hζ
  -- In the extension the decisions of the node are the values of the task and of the two sets.
  have hagree {y : ZFSet.{u}} (hy : y ∈ codeSet V) (hy' : ∀ i ∈ ZFSet.omega, ∀ ζ ∈ aleph1In V,
      y = ZFSet.pair i ζ → ζ ∈ δ) :
      y ∈ section_ F (codeSet V) (restrict T δ) ↔ y ∈ q := by
    rw [section_, ZFSet.mem_sep, and_iff_right hy, hqi y hy, hDi _ (ZFSet.pair_mem_prod.mpr
      ⟨(mem_powersetIn hoo).mpr ⟨htW, hts⟩, hy⟩)]
    exact hset hDm hsG (h1 y hy hy')
  have hread {f a D' y : ZFSet.{u}} (ha : ∀ ξ ∈ δ, ξ ∈ a ↔ ZFSet.pair s ξ ∈ D')
      (hf : ∀ ξ ∈ δ, ξ ∈ f ↔ ZFSet.pair s ξ ∈ D')
      (h : Reads ZFSet.omega (section_ F (codeSet V) (restrict T δ)) δ (f ∩ δ) y) :
      Reads ZFSet.omega q δ a y := by
    refine ⟨h.1, fun i hi ↦ (h.2 i hi).trans (exists_congr fun ξ ↦ and_congr_right fun hξ ↦
      and_congr (hagree (ZFSet.mem_union.mpr (.inl (ZFSet.pair_mem_prod.mpr ⟨hi, hδo hξ⟩)))
        fun i' _ ζ _ he ↦ (ZFSet.pair_inj.mp he).2 ▸ hξ) ?_)⟩
    rw [ZFSet.mem_inter, and_iff_left hξ, ha ξ hξ, hf ξ hξ]
  have hg' := (hg.mono h.subset hWN hr hAB hδW htW hζW).congr hVN hAB (hWN hδW) (hWN htW)
    (hWN hζW) (fun y ↦ hread hai.2 fun ξ hξ ↦ (hD₁i ξ (hδo hξ)).trans
      (hset hD₁m hsG (h2 ξ hξ).1)) (fun y ↦ hread hbi.2 fun ξ hξ ↦ (hD₂i ξ (hδo hξ)).trans
        (hset hD₂m hsG (h2 ξ hξ).2)) fun k hk n hn r hr i hi z hz ↦ by
      refine (hagree (ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hk,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hr⟩, ZFSet.pair_mem_prod.mpr
          ⟨hi, mem_fins hi hz⟩⟩⟩))) fun i' _ ζ' hζ' h ↦ ?_).symm
      exact (pair_notMem_ordinal isOrdinal_aleph1In ((ZFSet.pair_inj.mp h).2 ▸ hζ')).elim
  exact isCorrect_of_guessRel hVN hAB (hWN hTW) hTf hδ hδζ hee hB'
    (fun c hc c' hc' ↦ hQf δ hδ _ hu c hc c' hc') hTr (hFi _ (hWN htW) hts) hg'

end TopologyByExample.Forcing.Capturing
