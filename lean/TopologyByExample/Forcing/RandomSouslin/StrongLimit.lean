/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Regular
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Souslin.Levels

/-!
# Strong limit cardinals of cofinality `ω₁`

By recursion let `θ(ξ)` be the least ordinal without an injection into the set of subsets of
`ω₂ ∪ ⋃_{η < ξ} θ(η)`, and let `κ` be the supremum of the `θ(ξ)` for `ξ < ω₁`. Then `κ` is a
cardinal of cofinality `ω₁`, and `κ^ω = κ`, as every function from `ω` to `κ` is bounded.
By König's theorem there are more than `κ` functions from `ω₁` to `κ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set `κ` is the union of a sequence of its subsets, indexed by `W`, into which `κ` does not
inject. -/
@[expose] def IsShortUnionIn (M : Set ZFSet.{u}) (W κ t : ZFSet.{u}) : Prop :=
  IsFunction t ∧ dom t = W ∧ (∀ x ∈ κ, ∃ ξ ∈ W, ∃ θ, ZFSet.pair ξ θ ∈ t ∧ x ∈ θ) ∧
    ∀ ξ θ, ZFSet.pair ξ θ ∈ t → θ ⊆ κ ∧ ¬ HasInjectionIn M κ θ

/-- König's theorem: if `κ` is a union of short pieces indexed by `W`, then the functions from `W`
to `κ` do not inject into `κ`. -/
theorem IsShortUnionIn.not_hasInjectionIn_funsIn {W κ t : ZFSet.{u}} (h : IsShortUnionIn M W κ t)
    (hW : W ∈ M) (hκ : κ ∈ M) (ht : t ∈ M) : ¬ HasInjectionIn M (funsIn M W κ) κ := by
  rintro ⟨j, hj, hji⟩
  obtain ⟨htf, htd, htc, hts⟩ := h
  have hF : funsIn M W κ ∈ M := funsIn_mem hW hκ
  have hr : ran t ∈ M := ran_mem ht
  -- the value at `ξ` differs from those of all functions with index in the piece at `ξ`
  have hR : Definable2 M (fun ξ β ↦ ∀ θ ∈ ran t, ZFSet.pair ξ θ ∈ t → ∀ f ∈ funsIn M W κ,
      ∀ i ∈ θ, ZFSet.pair f i ∈ j → ¬ ZFSet.pair ξ β ∈ f) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ θ ∈ ρ 2, ZFSet.pair (ρ 0) θ ∈ ρ 3 → ∀ f ∈ ρ 4,
        ∀ i ∈ θ, ZFSet.pair f i ∈ ρ 5 → ¬ ZFSet.pair (ρ 0) (ρ 1) ∈ f) :=
      PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.ball 5 (PureDelta0.ball 1
        ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.pair_mem 3 4 1).not))))
    exact (h.toDefinable2 (M := M) [ran t, t, funsIn M W κ, j]
      (by simp [hr, ht, hF, hj])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hW hκ hR fun ξ hξ ↦ by
    by_contra hno
    push Not at hno
    obtain ⟨θ, hθ⟩ := mem_dom.mp (htd.symm ▸ hξ)
    refine (hts ξ θ hθ).2 ?_
    have hθM : θ ∈ M := trans hr (mem_ran.mpr ⟨ξ, hθ⟩)
    have hS : Definable2 M (fun β i ↦ ∃ f ∈ funsIn M W κ, ZFSet.pair f i ∈ j ∧
        ZFSet.pair ξ β ∈ f) := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ f ∈ ρ 2, ZFSet.pair f (ρ 1) ∈ ρ 3 ∧
          ZFSet.pair (ρ 4) (ρ 0) ∈ f) :=
        PureDelta0.bex 2 ((PureDelta0.pair_mem 0 2 4).and (PureDelta0.pair_mem 5 1 0))
      exact (h.toDefinable2 (M := M) [funsIn M W κ, j, ξ]
        (by simp [hF, hj, trans hW hξ])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨e, he, hef, hes⟩ := Singular.select_rel hκ hθM hS fun β hβ ↦ by
      obtain ⟨θ', -, hθ', f, hf, i, hi, hfi, hfβ⟩ := hno β hβ
      obtain rfl := htf.2 ξ θ θ' hθ hθ'
      exact ⟨i, hi, f, hf, hfi, hfβ⟩
    refine ⟨e, he, hef, fun β hβ β' hβ' i hi h1 h2 ↦ ?_⟩
    obtain ⟨f, hf, hfi, hfβ⟩ := hes β i h1
    obtain ⟨f', hf', hfi', hfβ'⟩ := hes β' i h2
    obtain rfl := hji.2 f hf f' hf' i ((hts ξ θ hθ).1 hi) hfi hfi'
    exact (isFunction_of_isFunc ((mem_funsIn hW hκ).mp hf).2).2 ξ β β' hfβ hfβ'
  have hgF : g ∈ funsIn M W κ := (mem_funsIn hW hκ).mpr ⟨hg, hgf⟩
  obtain ⟨i, hi, -⟩ := hji.1.2 g hgF
  obtain ⟨ξ, hξ, θ, hθ, hiθ⟩ := htc i (ZFSet.pair_mem_prod.mp (hji.1.1 hi)).2
  obtain ⟨β, hβ, -⟩ := hgf.2 ξ hξ
  exact hgs ξ β hβ θ (mem_ran.mpr ⟨ξ, hθ⟩) hθ g hgF i hiθ hi hβ

/-! ### The strong limit cardinal -/

/-- The union of `ω₂` and the values of `r`. -/
private noncomputable def base (M : Set ZFSet.{u}) [TransitiveModel M] (r : ZFSet.{u}) :
    ZFSet.{u} := aleph2In M ∪ ZFSet.sUnion (ran r)

private noncomputable def step (M : Set ZFSet.{u}) [TransitiveModel M] (_ r : ZFSet.{u}) :
    ZFSet.{u} := cardSuccIn M (powersetIn M (base M r))

private theorem base_mem {r : ZFSet.{u}} (hr : r ∈ M) : base M r ∈ M :=
  union_mem aleph2In_mem (sUnion_mem (ran_mem hr))

private theorem step_mem (x : ZFSet.{u}) (_ : x ∈ M) (r : ZFSet.{u}) (hr : r ∈ M) :
    step M x r ∈ M := cardSuccIn_mem (powersetIn_mem (base_mem hr))

private theorem definable3_step : Definable3 M (fun x r y ↦ y = step M x r) := by
  have h1 : Definable2 M (fun b r ↦ b = base M r) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        (∀ z ∈ ρ 0, z ∈ ρ 2 ∨ ∃ w ∈ ran (ρ 1), z ∈ w) ∧ (∀ z ∈ ρ 2, z ∈ ρ 0) ∧
          ∀ w ∈ ran (ρ 1), ∀ z ∈ w, z ∈ ρ 0) :=
      (PureDelta0.ball 0 ((PureDelta0.mem 0 3).or (PureDelta0.bex_ran 2 (PureDelta0.mem 1 0)))).and
        ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
          (PureDelta0.ball_ran 1 (PureDelta0.ball 0 (PureDelta0.mem 0 2))))
    refine (h.toDefinable2 (M := M) [aleph2In M] (by simp [aleph2In_mem (M := M)])).of_iff
      fun ρ _ ↦ ?_
    change ((∀ z ∈ ρ 0, z ∈ aleph2In M ∨ ∃ w ∈ ran (ρ 1), z ∈ w) ∧ (∀ z ∈ aleph2In M, z ∈ ρ 0) ∧
      ∀ w ∈ ran (ρ 1), ∀ z ∈ w, z ∈ ρ 0) ↔ _
    constructor
    · rintro ⟨h1, h2, h3⟩
      ext z
      rw [base, ZFSet.mem_union, ZFSet.mem_sUnion]
      exact ⟨h1 z, fun h ↦ h.elim (h2 z) fun ⟨w, hw, hz⟩ ↦ h3 w hw z hz⟩
    · intro h
      simp only [h, base, ZFSet.mem_union, ZFSet.mem_sUnion]
      exact ⟨fun _ h ↦ h, fun _ h ↦ .inl h, fun w hw z hz ↦ .inr ⟨w, hw, hz⟩⟩
  have h2 : Definable2 M (fun a b ↦ a = powersetIn M b) := by
    have h : DefinablePred M (fun ρ ↦ ∀ z ∈ M, z ∈ ρ 0 ↔ z ⊆ ρ 1) :=
      DefinablePred.all ((PureDelta0.mem 0 1).iff (PureDelta0.subset 0 2)).toDefinablePred
    refine h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ZFSet.ext fun z ↦ ?_, fun h z hz ↦ ?_⟩
    · rw [mem_powersetIn (hρ 1)]
      exact ⟨fun hz ↦ ⟨trans (hρ 0) hz, (h z (trans (hρ 0) hz)).mp hz⟩,
        fun hz ↦ (h z hz.1).mpr hz.2⟩
    · rw [h, mem_powersetIn (hρ 1), and_iff_right hz]
  have h3 : DefinablePred M (fun ρ ↦ ∃ b ∈ M, b = base M (ρ 1) ∧ ∃ a ∈ M, a = powersetIn M b ∧
      ρ 2 = cardSuccIn M a) :=
    DefinablePred.ex ((h1.reindex fun | 0 => 0 | _ => 2).and (DefinablePred.ex
      ((h2.reindex fun | 0 => 0 | _ => 1).and
        (definable2_cardSuccIn.reindex fun | 0 => 0 | _ => 4))))
  refine h3.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, base_mem (hρ 1), rfl, _,
    powersetIn_mem (base_mem (hρ 1)), rfl, h⟩⟩
  rintro ⟨_, -, rfl, _, -, rfl, h⟩
  exact h

/-- The sequence of cardinals. -/
private noncomputable def theta (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} → ZFSet.{u} :=
  wfRec (step M)

private theorem theta_mem {ξ : ZFSet.{u}} (hξ : ξ ∈ M) : theta M ξ ∈ M :=
  wfRec_mem step_mem definable3_step hξ

/-- The set whose subsets do not absorb `θ(ξ)`. -/
private noncomputable def below (M : Set ZFSet.{u}) [TransitiveModel M] (ξ : ZFSet.{u}) :
    ZFSet.{u} := base M (wfRecGraph (step M) ξ)

private theorem theta_eq (ξ : ZFSet.{u}) : theta M ξ = cardSuccIn M (powersetIn M (below M ξ)) :=
  wfRec_eq _ _

private theorem below_mem {ξ : ZFSet.{u}} (hξ : ξ ∈ M) : below M ξ ∈ M :=
  base_mem (wfRecGraph_mem step_mem definable3_step hξ)

private theorem isCardinalIn_theta {ξ : ZFSet.{u}} (hξ : ξ ∈ M) : IsCardinalIn M (theta M ξ) :=
  theta_eq (M := M) ξ ▸ isCardinalIn_cardSuccIn (powersetIn_mem (below_mem hξ))

private theorem theta_subset_below {η ξ : ZFSet.{u}} (h : η ∈ ξ) : theta M η ⊆ below M ξ :=
  fun _ hx ↦ ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr
    ⟨_, mem_ran.mpr ⟨η, mem_wfRecGraph.mpr ⟨η, h, rfl⟩⟩, hx⟩))

private theorem mem_theta {ξ α : ZFSet.{u}} (hξ : ξ ∈ M) (hα : α ∈ M) (ho : α.IsOrdinal)
    (h : α ⊆ below M ξ) : α ∈ theta M ξ := by
  have hP := powersetIn_mem (below_mem hξ)
  have hi := hasInjectionIn_trans hα (below_mem hξ) hP (hasInjectionIn_of_subset hα h)
    (hasInjectionIn_self_powersetIn (below_mem hξ))
  rw [theta_eq]
  have hc := isOrdinal_cardSuccIn hP
  rcases ho.mem_trichotomous hc with h | h | h
  · exact h
  · exact (not_hasInjectionIn_cardSuccIn hP (h ▸ hi)).elim
  · exact (not_hasInjectionIn_cardSuccIn hP (hasInjectionIn_trans (cardSuccIn_mem hP) hα hP
      (hasInjectionIn_of_subset (cardSuccIn_mem hP) (ho.isTransitive _ h)) hi)).elim

private theorem aleph2_subset_theta {ξ : ZFSet.{u}} (hξ : ξ ∈ M) : aleph2In M ⊆ theta M ξ :=
  (isCardinalIn_theta hξ).1.isTransitive _ (mem_theta hξ aleph2In_mem isOrdinal_aleph2In
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h))

private theorem power_theta {η ξ : ZFSet.{u}} (hξ : ξ ∈ M) (h : η ∈ ξ) :
    HasInjectionIn M (powersetIn M (theta M η)) (theta M ξ) := by
  have hη := theta_mem (trans hξ h)
  have hP := powersetIn_mem (below_mem hξ)
  exact hasInjectionIn_trans (powersetIn_mem hη) hP (theta_mem hξ)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hη (below_mem hξ)
      (hasInjectionIn_of_subset hη (theta_subset_below h)))
    (theta_eq (M := M) ξ ▸ hasInjectionIn_self_cardSuccIn hP)

/-- There is a cardinal `κ > ω₂` of cofinality `ω₁` with `κ^ω ≤ κ` and `2^ω ≤ κ`. -/
theorem exists_strong_limit_above_aleph2 (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ κ ∈ M, IsCardinalIn M κ ∧ aleph2In M ∈ κ ∧
      HasInjectionIn M (funsIn M ZFSet.omega κ) κ ∧
      HasInjectionIn M (powersetIn M ZFSet.omega) κ ∧
      ∃ t ∈ M, IsFunction t ∧ dom t = aleph1In M ∧
        (∀ x ∈ κ, ∃ ξ ∈ aleph1In M, ∃ θ, ZFSet.pair ξ θ ∈ t ∧ x ∈ θ) ∧
        ∀ ξ θ, ZFSet.pair ξ θ ∈ t → ∃ θ' ∈ M, IsCardinalIn M θ' ∧ θ ∈ θ' ∧ θ' ⊆ κ := by
  let W := aleph1In M
  have hW : W ∈ M := aleph1In_mem
  have hWM {ξ : ZFSet.{u}} (h : ξ ∈ W) : ξ ∈ M := trans hW h
  let t := wfRecGraph (step M) W
  have ht : t ∈ M := wfRecGraph_mem step_mem definable3_step hW
  have htm {ξ θ : ZFSet.{u}} : ZFSet.pair ξ θ ∈ t ↔ ξ ∈ W ∧ θ = theta M ξ := by
    rw [mem_wfRecGraph]
    constructor
    · rintro ⟨y, hy, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨hy, rfl⟩
    · rintro ⟨h, rfl⟩
      exact ⟨ξ, h, rfl⟩
  have htf : IsFunction t := ⟨fun z hz ↦ by
    obtain ⟨y, -, rfl⟩ := mem_wfRecGraph.mp hz
    exact ⟨_, _, rfl⟩, fun a b c h1 h2 ↦ (htm.mp h1).2.trans (htm.mp h2).2.symm⟩
  have htd : dom t = W := by
    ext ξ
    rw [mem_dom]
    exact ⟨fun ⟨θ, h⟩ ↦ (htm.mp h).1, fun h ↦ ⟨_, htm.mpr ⟨h, rfl⟩⟩⟩
  let κ := ZFSet.sUnion (ran t)
  have hκ : κ ∈ M := sUnion_mem (ran_mem ht)
  have hκm {x : ZFSet.{u}} : x ∈ κ ↔ ∃ ξ ∈ W, x ∈ theta M ξ := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨θ, hθ, hx⟩
      obtain ⟨ξ, h⟩ := mem_ran.mp hθ
      obtain ⟨hξ, rfl⟩ := htm.mp h
      exact ⟨ξ, hξ, hx⟩
    · rintro ⟨ξ, hξ, hx⟩
      exact ⟨_, mem_ran.mpr ⟨ξ, htm.mpr ⟨hξ, rfl⟩⟩, hx⟩
  have hsub {ξ : ZFSet.{u}} (h : ξ ∈ W) : theta M ξ ⊆ κ := fun _ hx ↦ hκm.mpr ⟨ξ, h, hx⟩
  have hsucc {ξ : ZFSet.{u}} (h : ξ ∈ W) : insert ξ ξ ∈ W := isLimitOrdinal_aleph1In.2.2 ξ h
  have h0 : ZFSet.omega ∈ W := omega_mem_aleph1In
  have h2 : aleph2In M ⊆ κ := fun _ h ↦ hsub h0 (aleph2_subset_theta (hWM h0) h)
  have hω2 : ZFSet.omega ⊆ aleph2In M := omega_subset_alephNatIn 2
  have hcard : IsCardinalIn M κ := by
    refine ⟨isOrdinal_sUnion fun θ hθ ↦ ?_, fun α hα hi ↦ ?_⟩
    · obtain ⟨ξ, h⟩ := mem_ran.mp hθ
      obtain ⟨hξ, rfl⟩ := htm.mp h
      exact (isCardinalIn_theta (hWM hξ)).1
    · obtain ⟨ξ, hξ, hαξ⟩ := hκm.mp hα
      have hθ := theta_mem (hWM hξ)
      exact (isCardinalIn_theta (hWM hξ)).2 α hαξ (hasInjectionIn_trans hθ hκ (trans hκ hα)
        (hasInjectionIn_of_subset hθ (hsub hξ)) hi)
  have hlt {ξ : ZFSet.{u}} (h : ξ ∈ W) : theta M ξ ∈ theta M (insert ξ ξ) :=
    mem_theta (hWM (hsucc h)) (theta_mem (hWM h)) (isCardinalIn_theta (hWM h)).1
      (theta_subset_below (ZFSet.mem_insert _ _))
  -- the functions from `ω` to one of the cardinals
  have hfun {ξ : ZFSet.{u}} (h : ξ ∈ W) :
      HasInjectionIn M (funsIn M ZFSet.omega (theta M ξ)) κ := by
    have hθ := theta_mem (hWM h)
    have hθθ := prod_mem hθ hθ
    have hωθ : ZFSet.omega ⊆ theta M ξ := fun _ hx ↦ aleph2_subset_theta (hWM h) (hω2 hx)
    have hF := funsIn_mem omega_mem hθ
    refine hasInjectionIn_trans hF (powersetIn_mem hθθ) hκ
      (hasInjectionIn_of_subset hF fun f hf ↦ ?_)
      (hasInjectionIn_trans (powersetIn_mem hθθ) (powersetIn_mem hθ) hκ
        (hasInjectionIn_powersetIn_of_hasInjectionIn hθθ hθ
          (hasInjectionIn_card_prod_self hθ (isCardinalIn_theta (hWM h)) hωθ))
        (hasInjectionIn_trans (powersetIn_mem hθ) (theta_mem (hWM (hsucc h))) hκ
          (power_theta (hWM (hsucc h)) (ZFSet.mem_insert _ _))
          (hasInjectionIn_of_subset (theta_mem (hWM (hsucc h))) (hsub (hsucc h)))))
    obtain ⟨hfM, hff⟩ := (mem_funsIn omega_mem hθ).mp hf
    refine (mem_powersetIn hθθ).mpr ⟨hfM, fun z hz ↦ ?_⟩
    obtain ⟨n, hn, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hωθ hn, ha⟩
  have h2mem : aleph2In M ∈ κ := hκm.mpr
    ⟨_, h0, mem_theta (hWM h0) aleph2In_mem isOrdinal_aleph2In
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩
  refine ⟨κ, hκ, hcard, h2mem, ?_, ?_, t, ht, htf, htd, fun x hx ↦ ?_, fun ξ θ h ↦ ?_⟩
  · -- every function from `ω` to `κ` is bounded
    have hF := funsIn_mem omega_mem hκ
    have hr := ran_mem ht
    have hPF := powersetIn_mem hF
    have hR : Definable2 M (fun ξ c ↦ ∀ θ ∈ ran t, ZFSet.pair ξ θ ∈ t →
        ∀ f ∈ funsIn M ZFSet.omega κ, f ∈ c ↔ ∀ y ∈ ran f, y ∈ θ) := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ θ ∈ ρ 2, ZFSet.pair (ρ 0) θ ∈ ρ 3 →
          ∀ f ∈ ρ 4, f ∈ ρ 1 ↔ ∀ y ∈ ran f, y ∈ θ) :=
        PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.ball 5
          ((PureDelta0.mem 0 3).iff (PureDelta0.ball_ran 0 (PureDelta0.mem 0 2)))))
      exact (h.toDefinable2 (M := M) [ran t, t, funsIn M ZFSet.omega κ]
        (by simp [hr, ht, hF])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨F, hFM, hFf, hFs⟩ := Singular.select_rel hW hPF hR fun ξ hξ ↦ by
      have hθ := theta_mem (hWM hξ)
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ y ∈ ran (ρ 0), y ∈ ρ 1) :=
        PureDelta0.ball_ran 0 (PureDelta0.mem 0 2)
      refine ⟨ZFSet.sep (fun f ↦ ∀ y ∈ ran f, y ∈ theta M ξ) (funsIn M ZFSet.omega κ),
        (mem_powersetIn hF).mpr ⟨sep_mem_of_definable ((h.toDefinable1 (M := M) [theta M ξ]
          (by simp [hθ])).of_iff fun _ _ ↦ Iff.rfl) hF, ZFSet.sep_subset⟩, fun θ _ h f hf ↦ ?_⟩
      rw [(htm.mp h).2, ZFSet.mem_sep, and_iff_right hf]
    have hFs' {ξ f : ZFSet.{u}} (hξ : ξ ∈ W) (hf : f ∈ funsIn M ZFSet.omega κ) :
        f ∈ apply F ξ ↔ ∀ y ∈ ran f, y ∈ theta M ξ :=
      have h := htm.mpr ⟨hξ, rfl⟩
      hFs ξ _ (pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hξ)) _
        (mem_ran.mpr ⟨ξ, h⟩) h f hf
    refine hasInjectionIn_trans hF (sUnion_mem (ran_mem hFM)) hκ
      (hasInjectionIn_of_subset hF fun f hf ↦ ?_)
      (hasInjectionIn_sUnion_of_indexed_card hκ hcard (fun _ h ↦ h2 (hω2 h)) hW
        (hasInjectionIn_of_subset hW fun _ h ↦
          h2 (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In h)) hFM
        (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf) fun ξ hξ ↦ ?_)
    · obtain ⟨hfM, hff⟩ := (mem_funsIn omega_mem hκ).mp hf
      have hB : Definable2 M (fun n ξ ↦ ∃ θ ∈ ran t, ZFSet.pair ξ θ ∈ t ∧
          ∃ y ∈ θ, ZFSet.pair n y ∈ f) := by
        have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ θ ∈ ρ 2, ZFSet.pair (ρ 1) θ ∈ ρ 3 ∧
            ∃ y ∈ θ, ZFSet.pair (ρ 0) y ∈ ρ 4) :=
          PureDelta0.bex 2 ((PureDelta0.pair_mem 2 0 4).and
            (PureDelta0.bex 0 (PureDelta0.pair_mem 2 0 6)))
        exact (h.toDefinable2 (M := M) [ran t, t, f] (by simp [hr, ht, hfM])).of_iff
          fun _ _ ↦ Iff.rfl
      obtain ⟨α, hα, hb⟩ := exists_countable_bound omega_mem isCountableIn_omega hB fun n hn ↦ by
        obtain ⟨y, hy, -⟩ := hff.2 n hn
        obtain ⟨ξ, hξ, hyξ⟩ := hκm.mp (ZFSet.pair_mem_prod.mp (hff.1 hy)).2
        have h := htm.mpr ⟨hξ, rfl⟩
        exact ⟨ξ, hξ, _, mem_ran.mpr ⟨ξ, h⟩, h, y, hyξ, hy⟩
      refine ZFSet.mem_sUnion.mpr ⟨apply F α, mem_ran.mpr ⟨α, pair_apply_mem
        (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hα)⟩,
        (hFs' hα hf).mpr fun y hy ↦ ?_⟩
      obtain ⟨n, hn⟩ := mem_ran.mp hy
      obtain ⟨ξ, hξα, θ, -, hθ, y', hy', hn'⟩ := hb n (ZFSet.pair_mem_prod.mp (hff.1 hn)).1
      obtain ⟨hξ, rfl⟩ := htm.mp hθ
      obtain rfl := (isFunction_of_isFunc hff).2 n y y' hn hn'
      exact (isCardinalIn_theta (hWM hα)).1.isTransitive _ (mem_theta (hWM hα)
        (theta_mem (hWM hξ)) (isCardinalIn_theta (hWM hξ)).1 (theta_subset_below hξα)) hy'
    · have hFξ := (mem_powersetIn hF).mp (apply_mem_codomain hFf hξ)
      refine hasInjectionIn_trans hFξ.1 (funsIn_mem omega_mem (theta_mem (hWM hξ))) hκ
        (hasInjectionIn_of_subset hFξ.1 fun f hf ↦ ?_) (hfun hξ)
      obtain ⟨hfM, hff⟩ := (mem_funsIn omega_mem hκ).mp (hFξ.2 hf)
      refine (mem_funsIn omega_mem (theta_mem (hWM hξ))).mpr ⟨hfM, fun z hz ↦ ?_, hff.2⟩
      obtain ⟨n, hn, a, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, (hFs' hξ (hFξ.2 hf)).mp hf a (mem_ran.mpr ⟨n, hz⟩)⟩
  · have hP := powersetIn_mem (omega_mem (M := M))
    have hθ := theta_mem (hWM h0)
    exact hasInjectionIn_trans hP (powersetIn_mem hθ) hκ
      (hasInjectionIn_powersetIn_of_hasInjectionIn omega_mem hθ (hasInjectionIn_of_subset omega_mem
        fun _ hx ↦ aleph2_subset_theta (hWM h0) (hω2 hx)))
      (hasInjectionIn_trans (powersetIn_mem hθ) (theta_mem (hWM (hsucc h0))) hκ
        (power_theta (hWM (hsucc h0)) (ZFSet.mem_insert _ _))
        (hasInjectionIn_of_subset (theta_mem (hWM (hsucc h0))) (hsub (hsucc h0))))
  · obtain ⟨ξ, hξ, h⟩ := hκm.mp hx
    exact ⟨ξ, hξ, _, htm.mpr ⟨hξ, rfl⟩, h⟩
  · obtain ⟨hξ, rfl⟩ := htm.mp h
    exact ⟨_, theta_mem (hWM (hsucc hξ)), isCardinalIn_theta (hWM (hsucc hξ)), hlt hξ,
      hsub (hsucc hξ)⟩

/-- There is a cardinal `κ ≥ ω₂` of cofinality `ω₁` with `κ^ω ≤ κ` and `2^ω ≤ κ`. -/
theorem exists_strong_limit (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ κ ∈ M, IsCardinalIn M κ ∧ aleph2In M ⊆ κ ∧
      HasInjectionIn M (funsIn M ZFSet.omega κ) κ ∧
      HasInjectionIn M (powersetIn M ZFSet.omega) κ ∧
      ∃ t ∈ M, IsFunction t ∧ dom t = aleph1In M ∧
        (∀ x ∈ κ, ∃ ξ ∈ aleph1In M, ∃ θ, ZFSet.pair ξ θ ∈ t ∧ x ∈ θ) ∧
        ∀ ξ θ, ZFSet.pair ξ θ ∈ t → ∃ θ' ∈ M, IsCardinalIn M θ' ∧ θ ∈ θ' ∧ θ' ⊆ κ := by
  obtain ⟨κ, hκ, hc, h2, h⟩ := exists_strong_limit_above_aleph2 M
  exact ⟨κ, hκ, hc, hc.1.isTransitive _ h2, h⟩

end TopologyByExample.Forcing
