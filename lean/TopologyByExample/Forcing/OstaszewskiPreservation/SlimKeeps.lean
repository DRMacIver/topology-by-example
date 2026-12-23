/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Slim
public import TopologyByExample.Forcing.OstaszewskiPreservation.Stages
import TopologyByExample.Forcing.OstaszewskiPreservation.KeepBook
import TopologyByExample.Forcing.OstaszewskiPreservation.Traces
import all TopologyByExample.Forcing.HechlerQSet.Slim
import all TopologyByExample.Forcing.OstaszewskiPreservation.KeepBook

/-!
# Slim orders which keep a dense system

Let `T` be a dense system of neighbourhoods on `ω₁`. To be a slim order which keeps `T` is a
first-order property which passes to smaller models. Suppose that a finite support iteration of
length `ω₂` uses each name for such an order and that `T` is dense at all stages. The finite
antichains of a Souslin tree form such an order, so there are no Souslin trees in the final model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel CanjarIteration Runs

/-- There is no bad sequence in `N` for the relation `X` on `W`. -/
@[expose] def NoBad (N : Set ZFSet.{u}) (T X W : ZFSet.{u}) : Prop :=
  ∀ ρ ∈ N, ∀ υ ∈ N, ZFSet.IsFunc W W ρ →
    ¬ IsBad W T υ fun c c' ↦ Meet W X (apply ρ c) (apply ρ c')

private def SlimKeepsRaw (N : Set ZFSet.{u}) (σ : ℕ → ZFSet.{u}) : Prop :=
  ∃ x y, σ 2 = ZFSet.pair x y ∧ Avoid.SlimIf True N σ ∧
    ∀ ρ ∈ N, ∀ υ ∈ N, ZFSet.IsFunc (σ 1) (σ 1) ρ → ¬ BadSeq y x (σ 0) (σ 1) ρ υ

/-- To be a slim order which keeps the system is a first-order property. -/
theorem exists_slimKeeps_formula : ∃ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop,
    PureFormula Ψ ∧ ∀ (N : Set ZFSet.{u}) (R W T : ZFSet.{u}),
      Ψ N (FSBook.env R W (ZFSet.pair T ZFSet.omega)) ↔ Avoid.Slim N W R ∧ NoBad N T R W := by
  refine ⟨SlimKeepsRaw, PureFormula.bex_pair 2 (((Avoid.pureFormula_slimIf True).reindex
    (· + 2)).and (PureFormula.all (PureFormula.all ((PureDelta0.isFunc 5 5 1).toPureFormula.imp
      (delta0_badSeq 2 3 4 5 1 0).toPureFormula.not)))), fun N R W T ↦ ?_⟩
  have hi : (∀ ρ ∈ N, ∀ υ ∈ N, ZFSet.IsFunc W W ρ → ¬ BadSeq ZFSet.omega T R W ρ υ) ↔
      NoBad N T R W :=
    forall₄_congr fun ρ _ υ _ ↦ imp_congr_right fun hρ ↦ (badSeq_iff hρ).not
  constructor
  · rintro ⟨x, y, hxy, h, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair T ZFSet.omega = ZFSet.pair x y from hxy)
    exact ⟨h.2, hi.mp h'⟩
  · exact fun h ↦ ⟨T, ZFSet.omega, rfl, ⟨trivial, h.1⟩, hi.mpr h.2⟩

variable {M : CTM.{u}} {B : Book M} {T : ZFSet.{u}}

/-- In the extensions by the stages, a relation without bad sequences keeps the system. -/
theorem keeps_iff_noBad {α : ZFSet.{u}} (hα : B.Index α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset hα) K) {X : ZFSet.{u}} :
    Keeps (M.extend _ hK).carrier T (aleph1In M.carrier) X ↔
      NoBad (M.extend _ hK).carrier T X (aleph1In M.carrier) := by
  unfold Keeps
  rw [ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hK]
  exact Iff.rfl

/-- A `σ`-centred stage keeps the system where it is dense. -/
theorem keeps_rel_of_isSigmaCentredIn {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (h : ∃ hg : B.Good β, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M B.mem B.func (B.index_lt hβ)
        (Book.name_mem hβ) hg.1 hK)) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K) (hd : IsDenseIn (M.extend _ hK).carrier T) :
    Keeps (M.extend _ hK).carrier T (aleph1In M.carrier) (B.rel hβ K) :=
  keeps_of_isSigmaCentredIn hd (h.choose_spec K hK)

/-- Suppose that the book uses each name for a slim order which keeps the system, and that the
system is dense at all stages. Then there are no Souslin trees in the final model. -/
theorem not_existsBinarySouslinTreeIn_of_slimKeeps {Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΨ : PureFormula Ψ) (hΨi : ∀ (N : Set ZFSet.{u}) (R W T : ZFSet.{u}),
      Ψ N (FSBook.env R W (ZFSet.pair T ZFSet.omega)) ↔ Avoid.Slim N W R ∧ NoBad N T R W)
    (hT : T ∈ M.carrier) (hTs : NeighbourhoodSystem.IsSystem (sys T))
    (hd : ∀ α, ∀ hα : B.Index α, ∀ K, ∀ hK : IsGeneric (B.poset hα) K,
      IsDenseIn (M.extend _ hK).carrier T)
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        FSBook.Always M B.mem B.func Ψ (ZFSet.pair T ZFSet.omega) F hα) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  rintro ⟨S, hS, hST⟩
  obtain ⟨Q, hQ, hQk, hQt, 𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ :=
    Runs.exists_antichain_poset_countableTraces hS hST
  have hdG := hd _ B.index_top G hG
  have hQk := hQk T hdG
  have hw := aleph1In_mem (M := M.carrier)
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ _) hG
  rw [h1] at hQ h𝒟i
  have hsys : HasCCC (M.extend _ hG).carrier Q := hQk.hasCCC hTs
  have hp : ZFSet.pair T ZFSet.omega ∈ M.carrier := pair_mem hT omega_mem
  obtain ⟨H, hH, hHQ, -, -, hHd, hHm⟩ := FilteredBook.exists_filter B.mem B.func
    (A := fun α _ F ↦ ∀ hα : α ∈ aleph2In M.carrier,
      FSBook.Always M B.mem B.func Ψ (ZFSet.pair T ZFSet.omega) F hα)
    (fun F hF α₀ hα₀ h ↦ hhit F hF α₀ hα₀ fun α hα h0 ↦ h α hα h0 hα) hG Q hQ
    (fun π hπ l hl hπf hπ0 hπs hls hlπ ↦ by
      rw [← h1] at hπf hπs hlπ
      have hadm := Avoid.slim_of_poset hsys hQt hπ hπf hπ0 hπs hlπ
      have hk := hQk.pullback aleph1In_mem Q.P_mem hπ hπf hπs hlπ
      rw [h1] at hadm hk
      obtain ⟨F, hF, α₀, hα₀, hFα⟩ := FilteredBook.exists_name B.mem B.func (Φ := Ψ)
        (σ := envCons (aleph1In M.carrier) fun _ ↦ ZFSet.pair T ZFSet.omega) hΨ
        (fun | 0 => hw | _ + 1 => hp)
        (fun N N' hN X _ h ↦ (hΨi _ _ _ _).mpr (((hΨi _ _ _ _).mp h).imp (Avoid.Slim.anti hN)
          fun h ρ hρ υ hυ ↦ h ρ (hN hρ) υ (hN hυ)))
        (fun α hα K hK ↦ by
          have hα' := B.index_lt hα
          have h := Avoid.slim_full (N := (M.extend _ hK).carrier)
          rw [ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα') hK] at h
          exact (hΨi _ _ _ _).mpr ⟨h, (keeps_iff_noBad (B := B) hα' hK).mp
            (keeps_prod (hd α hα' K hK))⟩) hG hl hls
        ((hΨi _ _ _ _).mpr ⟨hadm, (keeps_iff_noBad B.index_top hG).mp hk⟩)
      exact ⟨F, hF, α₀, hα₀, fun α hα h0 ↦ ⟨fun _ ↦ (hFα α hα h0).1,
        Avoid.stageGood_of_always B.mem B.func (s := True) (p := ∅) hα hF fun K hK ↦
          ⟨trivial, ((hΨi _ _ _ _).mp ((hFα α hα h0).1 K hK)).1⟩, (hFα α hα h0).2⟩⟩)
    h𝒟 h𝒟i h𝒟d
  exact hno H hH hHQ hHd hHm

end TopologyByExample.Forcing.SubOstaszewski
