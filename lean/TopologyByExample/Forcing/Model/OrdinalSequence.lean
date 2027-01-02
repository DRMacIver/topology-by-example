/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.CountableChoice
public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Ordinal recursion with local selection hypotheses

The graph of the next operation exists in ZF if that operation is unique
on every partial sequence. For nonunique steps a well-order of the target
suffices. A selector for unrestricted target sets is only needed in the
general form of recursion with arbitrary choices.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

private theorem run_step {κ A a₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) (hAM : A ∈ M) (ha₀ : a₀ ∈ A)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 M Step)
    (hres : (∀ I ∈ M, ChoiceOn M I A) ∨ (∀ α ∈ κ, ∀ r ∈ M, ZFSet.IsFunc α A r →
      ∀ y ∈ A, ∀ z ∈ A, Step α r y → Step α r z → y = z))
    (hStepEx : ∀ α ∈ κ, ∀ r ∈ M, ZFSet.IsFunc α A r →
      (∀ β ∈ α, Step β (restrict r β) (apply r β)) → ∃ y ∈ A, Step α r y) :
    ∃ f ∈ TransitiveModel.funsIn M κ A, ∀ α ∈ κ, Step α (restrict f α) (apply f α) := by
  have hκA := prod_mem hκM hAM
  -- the partial functions and a choice of the next value
  let I := ZFSet.sep (fun r ↦ ∃ α ∈ κ, ZFSet.IsFunc α A r) (powersetIn M (ZFSet.prod κ A))
  have hI : I ∈ M := sep_mem_of_definable (by zfdef) (powersetIn_mem hκA)
  let P (r y : ZFSet.{u}) := Step (dom r) r y ∨ ((¬ ∃ z ∈ A, Step (dom r) r z) ∧ y = a₀)
  have haM := trans hAM ha₀
  have hd : Definable2 M P := by unfold P; zfdef [hStepDef]
  have ht : ∀ r ∈ I, ∃ y ∈ A, P r y := by
    intro r _
    by_cases h : ∃ z ∈ A, Step (dom r) r z
    · exact h.imp fun z hz ↦ ⟨hz.1, .inl hz.2⟩
    exact ⟨a₀, ha₀, .inr ⟨h, rfl⟩⟩
  have select : ∃ F ∈ M, ZFSet.IsFunc I A F ∧ ∀ r ∈ I, P r (apply F r) := by
    rcases hres with hc | hu
    · exact (hc I hI).select hI hAM hd ht
    refine exists_graph_of_definable hI hAM hd ht fun r hr y hy z hz h k ↦ ?_
    obtain ⟨α, hα, hr'⟩ := (ZFSet.mem_sep.mp hr).2
    unfold P at h k
    rw [dom_eq_of_isFunc hr'] at h k
    rcases h with h | ⟨h, rfl⟩ <;> rcases k with k | ⟨k, rfl⟩
    · exact hu α hα r (trans hI hr) hr' y hy z hz h k
    · exact (k ⟨_, hy, h⟩).elim
    · exact (h ⟨_, hz, k⟩).elim
    rfl
  obtain ⟨F, hF, hFn, hFs⟩ := select
  let G (_ r : ZFSet.{u}) := apply F r
  have hGM : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M := fun _ _ r hr ↦ apply_mem hF hr
  have hf : wfRecGraph G κ ∈ M := wfRecGraph_mem hGM (by zfdef) hκM
  obtain ⟨hfn, hd, hv⟩ := wfRecGraph_props G κ
  set f := wfRecGraph G κ
  have key (α : ZFSet.{u}) : α ∈ κ → apply f α ∈ A ∧ Step α (restrict f α) (apply f α) := by
    refine ZFSet.inductionOn α fun α ih hα ↦ ?_
    have hαs := hκOrd.isTransitive _ hα
    have hr : ZFSet.IsFunc α A (restrict f α) := by
      refine ⟨fun p hp ↦ ?_, fun β hβ ↦ ?_⟩
      · obtain ⟨hp, β, hβ, y, rfl⟩ := mem_restrict.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hβ, apply_eq_of_mem hfn hp ▸ (ih β hβ (hαs hβ)).1⟩
      · exact ⟨_, pair_mem_restrict.mpr ⟨pair_apply_mem hfn (hd ▸ hαs hβ), hβ⟩, fun y hy ↦
          (apply_eq_of_mem hfn (pair_mem_restrict.mp hy).1).symm⟩
    have hrM := restrict_mem hf (trans hκM hα)
    have hrI : restrict f α ∈ I := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hκA).mpr ⟨hrM, fun p hp ↦ by
      obtain ⟨β, hβ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hr.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hαs hβ, hy⟩⟩, α, hα, hr⟩
    have he : apply f α = apply F (restrict f α) := by
      rw [hv α hα, wfRec_eq]
      refine congrArg (apply F) (ZFSet.ext fun p ↦ ?_)
      rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨β, hβ, rfl⟩
        exact ⟨mem_wfRecGraph.mpr ⟨β, hαs hβ, rfl⟩, β, hβ, _, rfl⟩
      · rintro ⟨hp, β, hβ, y, rfl⟩
        exact ⟨β, hβ, by rw [← hv β (hαs hβ), apply_eq_of_mem hfn hp]⟩
    rw [he]
    refine ⟨apply_mem_codomain hFn hrI, ?_⟩
    have h := hFs _ hrI
    unfold P at h
    rw [dom_eq_of_isFunc hr] at h
    refine h.resolve_right fun h ↦ h.1 (hStepEx α hα _ hrM hr fun β hβ ↦ ?_)
    rw [restrict_restrict_of_subset ((hκOrd.mem hα).isTransitive _ hβ),
      apply_restrict hfn (hd ▸ hαs hβ) hβ]
    exact (ih β hβ (hαs hβ)).2
  exact ⟨f, (mem_funsIn hκM hAM).mpr ⟨hf, fun p hp ↦ by
    obtain ⟨α, hα, rfl⟩ := mem_wfRecGraph.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hα, hv α hα ▸ (key α hα).1⟩, fun α hα ↦
      ⟨_, pair_apply_mem hfn (hd ▸ hα), fun y hy ↦ (apply_eq_of_mem hfn hy).symm⟩⟩,
    fun α hα ↦ (key α hα).2⟩

/-- Recursion with a uniquely determined next value. -/
theorem exists_ord_seq_of_unique {κ A a₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) (hAM : A ∈ M) (ha₀ : a₀ ∈ A)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 M Step)
    (hu : ∀ α ∈ κ, ∀ r ∈ M, ZFSet.IsFunc α A r → ∀ y ∈ A, ∀ z ∈ A,
      Step α r y → Step α r z → y = z)
    (hStepEx : ∀ α ∈ κ, ∀ r ∈ M, ZFSet.IsFunc α A r →
      (∀ β ∈ α, Step β (restrict r β) (apply r β)) → ∃ y ∈ A, Step α r y) :
    ∃ f ∈ TransitiveModel.funsIn M κ A, ∀ α ∈ κ, Step α (restrict f α) (apply f α) :=
  run_step hκM hκOrd hAM ha₀ hStepDef (.inr hu) hStepEx

/-- A well-order of the target supplies all choices made by the recursion. -/
theorem WellOrderableIn.ord_seq {κ A a₀ : ZFSet.{u}}
    (hw : WellOrderableIn M A) (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hAM : A ∈ M) (ha₀ : a₀ ∈ A)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 M Step)
    (hStepEx : ∀ α ∈ κ, ∀ r ∈ M, ZFSet.IsFunc α A r →
      (∀ β ∈ α, Step β (restrict r β) (apply r β)) → ∃ y ∈ A, Step α r y) :
    ∃ f ∈ TransitiveModel.funsIn M κ A, ∀ α ∈ κ, Step α (restrict f α) (apply f α) :=
  run_step hκM hκOrd hAM ha₀ hStepDef (.inl fun _ h ↦ hw.choiceOn h hAM) hStepEx

/-- Dependent choice on a well-orderable target. Let `a₀ ∈ A ∈ M`, and let `Step n x y`
be a definable relation such that for all `n ∈ ω` and `x ∈ A` there is `y ∈ A` with `Step n x y`.
Then there is a sequence `f ∈ M` in `A` with `f 0 = a₀` and `Step n (f n) (f (n + 1))`. -/
theorem WellOrderableIn.omega_chain {A a₀ : ZFSet.{u}} (hw : WellOrderableIn M A)
    (hAM : A ∈ M) (ha₀ : a₀ ∈ A)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 M Step)
    (hStepEx : ∀ n ∈ ZFSet.omega, ∀ prev ∈ A, ∃ y ∈ A, Step n prev y) :
    ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega A,
      apply f ∅ = a₀ ∧ ∀ n : ℕ, Step (zfNat.{u} n) (apply f (zfNat.{u} n))
        (apply f (zfNat.{u} (n + 1))) := by
  have ha := trans hAM ha₀
  obtain ⟨f, hf, h⟩ := hw.ord_seq omega_mem isOrdinal_omega hAM ha₀
    (Step := fun n r y ↦ (n = ∅ → y = a₀) ∧ ∀ k ∈ n, n = insert k k → Step k (apply r k) y)
    (by zfdef [hStepDef]) fun n hn r _ hr _ ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      cases m with
      | zero => exact ⟨a₀, ha₀, fun _ ↦ rfl, fun k hk ↦ (ZFSet.notMem_empty k hk).elim⟩
      | succ k =>
        obtain ⟨y, hy, h⟩ := hStepEx _ (zfNat_mem_omega k) _
          (apply_mem_codomain hr (ZFSet.mem_insert _ _))
        refine ⟨y, hy, fun h ↦ (ZFSet.notMem_empty (zfNat k) (h ▸ ZFSet.mem_insert _ _)).elim,
          fun j _ hj ↦ ?_⟩
        exact insert_self_inj hj ▸ h
  obtain ⟨-, hfn⟩ := (mem_funsIn omega_mem hAM).mp hf
  refine ⟨f, hf, (h ∅ ZFSet.omega_zero).1 rfl, fun n ↦ ?_⟩
  have h := (h _ (zfNat_mem_omega (n + 1))).2 _ (ZFSet.mem_insert _ _) rfl
  exact apply_restrict (isFunction_of_isFunc hfn)
    ((dom_eq_of_isFunc hfn).symm ▸ zfNat_mem_omega n) (ZFSet.mem_insert _ _) ▸ h

/-- Let `R` be a definable symmetric relation. Every subset `A₀` of `S`, of which any two different
members are related, is contained in a maximal subset with this property. -/
theorem WellOrderableIn.maximal_pairwise {S A₀ : ZFSet.{u}} (hw : WellOrderableIn M S)
    (hS : S ∈ M) (hA₀ : A₀ ∈ M)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R) (hs : ∀ p q, R p q → R q p)
    (hAS : A₀ ⊆ S) (h₀ : ∀ p ∈ A₀, ∀ q ∈ A₀, p ≠ q → R p q) :
    ∃ A ∈ M, A₀ ⊆ A ∧ A ⊆ S ∧ (∀ p ∈ A, ∀ q ∈ A, p ≠ q → R p q) ∧
      ∀ p ∈ S, p ∈ A ∨ ∃ q ∈ A, ¬ R p q := by
  obtain ⟨γ, hγ, ho, e, he, hen, hes⟩ := hw
  have h2 : zfNat.{u} 2 ∈ M := trans omega_mem (zfNat_mem_omega 2)
  -- `h α = 1` if the `α`-th member of `S` is related to all members which were taken before
  let Ok (α r : ZFSet.{u}) := (∀ q ∈ A₀, q ≠ apply e α → R (apply e α) q) ∧
    ∀ β ∈ α, apply r β = zfNat 1 → apply e β ≠ apply e α → R (apply e α) (apply e β)
  have hOk : Definable2 M Ok := by zfdef [hR]
  have hc := isCountableIn_of_subset h2 omega_mem
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)) isCountableIn_omega
  obtain ⟨h, hh, hstep⟩ := (hc.wellOrderable h2).ord_seq hγ ho h2
    (zfNat_mem_iff.mpr Nat.zero_lt_two)
    (Step := fun α r y ↦ (y = zfNat 1 ∧ Ok α r) ∨ (y = zfNat 0 ∧ ¬ Ok α r)) (by zfdef [hOk])
    fun α _ r _ _ _ ↦ by
      by_cases h : Ok α r
      · exact ⟨_, zfNat_mem_iff.mpr Nat.one_lt_two, .inl ⟨rfl, h⟩⟩
      · exact ⟨_, zfNat_mem_iff.mpr Nat.zero_lt_two, .inr ⟨rfl, h⟩⟩
  obtain ⟨hhM, hhn⟩ := (mem_funsIn hγ h2).mp hh
  have hOk' (α : ZFSet.{u}) (hα : α ∈ γ) : apply h α = zfNat 1 ↔ Ok α h := by
    have hr : Ok α (restrict h α) ↔ Ok α h := by
      refine and_congr_right fun _ ↦ forall₂_congr fun β hβ ↦ ?_
      rw [apply_restrict (isFunction_of_isFunc hhn)
        ((dom_eq_of_isFunc hhn).symm ▸ ho.isTransitive _ hα hβ) hβ]
    rw [← hr]
    rcases hstep α hα with ⟨h, h'⟩ | ⟨h, h'⟩
    · exact iff_of_true h h'
    · exact iff_of_false (fun h1 ↦ absurd (zfNat_injective (h1.symm.trans h)) one_ne_zero) h'
  let A := ZFSet.sep (fun p ↦ p ∈ A₀ ∨ ∃ α ∈ γ, apply h α = zfNat 1 ∧ apply e α = p) S
  have hA {p : ZFSet.{u}} : p ∈ A ↔ p ∈ S ∧ (p ∈ A₀ ∨ ∃ α ∈ γ, apply h α = zfNat 1 ∧
    apply e α = p) := ZFSet.mem_sep
  have hAe {α : ZFSet.{u}} (hα : α ∈ γ) (h : apply h α = zfNat 1) : apply e α ∈ A :=
    hA.mpr ⟨apply_mem_codomain hen hα, .inr ⟨α, hα, h, rfl⟩⟩
  refine ⟨A, sep_mem_of_definable (by zfdef) hS, fun p hp ↦ hA.mpr ⟨hAS hp, .inl hp⟩,
    ZFSet.sep_subset, fun p hp q hq hpq ↦ ?_, fun p hp ↦ ?_⟩
  · rcases (hA.mp hp).2 with hp | ⟨α, hα, h1, rfl⟩ <;>
      rcases (hA.mp hq).2 with hq | ⟨β, hβ, h1', rfl⟩
    · exact h₀ p hp q hq hpq
    · exact hs _ _ (((hOk' β hβ).mp h1').1 p hp hpq)
    · exact ((hOk' α hα).mp h1).1 q hq hpq.symm
    · rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h | rfl | h
      · exact hs _ _ (((hOk' β hβ).mp h1').2 α h h1 hpq)
      · exact (hpq rfl).elim
      · exact ((hOk' α hα).mp h1).2 β h h1' hpq.symm
  · obtain ⟨α, hα, hαp⟩ := hes p hp
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hen) hαp
    by_cases h1 : apply h α = zfNat 1
    · exact .inl (hAe hα h1)
    right
    by_contra hno
    push Not at hno
    exact h1 ((hOk' α hα).mpr ⟨fun q hq _ ↦ hno q (hA.mpr ⟨hAS hq, .inl hq⟩), fun β hβ h' _ ↦
      hno _ (hAe (ho.isTransitive _ hα hβ) h')⟩)

end TopologyByExample.Forcing
