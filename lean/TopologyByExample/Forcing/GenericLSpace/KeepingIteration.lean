/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GenericLSpace.KeepingOrder
public import TopologyByExample.Forcing.GenericLSpace.MixedBook
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.MixedIteration.Book
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.GenericLSpace.FiniteSupportLimit
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Book
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Finite support iterations which keep approximation systems tight

Let `Y` be a set of tight approximation systems in the ground model. Consider a finite support
iteration of length `ω₂` in which each order belongs to the class of orders for `Y` or has a
countable colouring with compatible conditions in each colour. Then the systems are tight at all
stages. If each name for an order in the class is used, then in the final model a ccc poset of size
at most `ℵ₁` which has countable traces and keeps the systems has filters which meet `ℵ₁` given
dense sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel Approximation

variable {M : CTM.{u}} {B : Book M} {J O C L R Y q : ZFSet.{u}}
  {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

/-- **Finite support iterations.** If the order used at each good stage keeps a system which is
tight at this stage, then the system is tight at all stages. -/
theorem isTight_stage (h : IsApprox M.carrier J O C L R) (ht : IsTight M.carrier J O L R)
    (hB : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, IsTight (M.extend _ hK).carrier J O L R →
        KeepsSequences (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) J O L R)
    (α : ZFSet.{u}) : ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      IsTight (M.extend _ hG).carrier J O L R := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have h1 {γ : ZFSet.{u}} (hγ : B.Index γ) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hγ) K) :
      aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hγ) hK
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · intro E hE hEO
    rw [h1 hα hG]
    exact ht E (no_new_zero hG h.obj_mem hE hEO) hEO
  · have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hβt := ih β (ZFSet.mem_insert _ _) (B.index_lt hβ) _ hK
    by_cases hgood : B.Good β
    · exact isTight_succ h hβ hgood hG hK (hB β hβ hgood _ hK hβt)
    · intro E hE hEO
      rw [h1 hα hG, ← h1 _ hK]
      exact hβt E (no_new_bad hβ hgood hG hK h.obj_mem hE hEO) hEO
  · exact isTight_limit h hα h0 hlim (fun k hk hki K hK ↦ ih k hk hki K hK) hG

/-- In each extension by a stage the iteration uses an order in the class for `(J, Y)`, or an order
with a countable colouring such that two conditions of one colour have a common lower bound. -/
@[expose] def KeepsSystems (B : Book M) (J Y : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
    KeepingOrder (M.extend _ hK).carrier J Y (aleph1In M.carrier) (B.rel hβ K) ∨
      ∃ c ∈ (M.extend _ hK).carrier, ZFSet.IsFunc (aleph1In M.carrier) ZFSet.omega c ∧
        ∀ n ∈ ZFSet.omega, ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
          ZFSet.pair ξ n ∈ c → ZFSet.pair η n ∈ c →
            Meets (aleph1In M.carrier) (B.rel hβ K) ξ η

/-- The order used at a stage of the first kind belongs to the class. -/
theorem Uses.keepingOrder {β : ZFSet.{u}} {hβ : β ∈ aleph2In M.carrier}
    (h : B.Uses InClass (ZFSet.pair J Y) hβ) (hJ : J ∈ M.carrier) (hY : Y ∈ M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
    KeepingOrder (M.extend _ hK).carrier J Y (aleph1In M.carrier) (B.rel hβ K) := by
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  exact (h K hK).2 J (hs hJ) Y (hs hY) rfl

/-- **The systems stay tight.** -/
theorem KeepsSystems.allTight (hB : B.KeepsSystems J Y) (hY : IsSystems M.carrier J Y)
    (ht : AllTight M.carrier J Y) {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset hα) G) : AllTight (M.extend _ hG).carrier J Y := by
  intro U A P hy
  obtain ⟨C, hC⟩ := hY.approx U A P hy
  refine isTight_stage hC (ht U A P hy) (fun β hβ _ K hK hβt ↦ ?_) α hα G hG
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
  rcases hB β hβ K hK with h | ⟨c, hc, hcf, hcl⟩
  · exact h.keeps U (hs hC.obj_mem) _ (pair_mem (hs hC.left_mem)
      (hs hC.right_mem)) hy A (hs hC.left_mem) P (hs hC.right_mem) rfl
  · rw [← h1] at hcf hcl ⊢
    exact keeps_of_linked (hC.mono hs h1) hβt hc hcf hcl

/-- A name for an order in the class gives a ccc poset. -/
theorem stageGood_of_always (hY : IsSystems M.carrier J Y) {α F : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) (hF : F ∈ fsNicePreorders M.carrier)
    (h : FSBook.Always M B.mem B.func InClass (ZFSet.pair J Y) F hα) :
    FSStageGood M.carrier α (fsIterLe M.carrier B.f α) F := by
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hA (K) (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
      KeepingOrder (M.extend _ hK).carrier J Y (aleph1In M.carrier)
        (fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα)) K)) := by
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact (h K hK).2 J (hs hY.mem_label) Y (hs hY.mem) rfl
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier B.f α) F := by
    refine (fsIter_isPreorder_iff M B.mem B.func hα' hF).mpr fun K hK ↦ ?_
    have hA := hA K hK
    refine ⟨hA.refl, fun ξ hξ ↦ hA.top ξ hξ ∅ h0 rfl, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hA.trans ξ hξ η hη ζ (mem_fsEvalRel.mp h2).2.1 h1 h2
  refine ⟨hpre, (fsIter_isCCC_iff M B.mem B.func hα' hF hpre (fsIter_hasCCC M B.mem B.func α
    hα')).mpr fun K hK ↦ ?_⟩
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα') hK
  have hl := (hA K hK).linked
  refine FamilyLinked.hasCCC (Q := fsStagePoset M B.mem B.func hα' hF hpre hK) h1.symm ?_
  rw [h1]
  exact hl

/-- **Martin's axiom for the class.** Suppose that the iteration uses each name for an order in the
class. In the final model a ccc poset of size at most `ℵ₁` which has countable traces and keeps the
systems has a filter which meets any `ℵ₁` given dense sets. -/
theorem KeepsSystems.exists_filter (hB : B.KeepsSystems J Y) (hY : IsSystems M.carrier J Y)
    (ht : AllTight M.carrier J Y)
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        FSBook.Always M B.mem B.func InClass (ZFSet.pair J Y) F hα) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply B.f α = F)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    {Q : ForcingPoset (M.extend _ hG).carrier}
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hQc : HasCCC (M.extend _ hG).carrier Q) (hQt : HasCountableTraces (M.extend _ hG).carrier Q)
    (hQk : ∀ U A P, ZFSet.pair U (ZFSet.pair A P) ∈ Y → KeepsSystem Q J U A P)
    {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In (M.extend _ hG).carrier))
    (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  have h1 {γ : ZFSet.{u}} (hγ : B.Index γ) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hγ) K) :
      aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hγ) hK
  have hw := aleph1In_mem (M := M.carrier)
  have hs {γ : ZFSet.{u}} {hγ : B.Index γ} {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hγ) K) :
      M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1G := h1 _ hG
  rw [h1G] at hQ h𝒟i
  have hp : ZFSet.pair J Y ∈ M.carrier := pair_mem hY.mem_label hY.mem
  refine FilteredBook.exists_filter B.mem B.func
    (A := fun α _ F ↦ ∀ hα : α ∈ aleph2In M.carrier,
      FSBook.Always M B.mem B.func InClass (ZFSet.pair J Y) F hα)
    (fun F hF α₀ hα₀ h ↦ hhit F hF α₀ hα₀ fun α hα h0 ↦ h α hα h0 hα) hG Q hQ
    (fun π hπ l hl hπf hπ0 hπs hls hlπ ↦ ?_) h𝒟 h𝒟i h𝒟d
  rw [← h1G] at hπf hπs hlπ
  have hadm := keepingOrder_of_poset hQc hQt hQk hπ hπf hπ0 hπs hlπ
  rw [h1G] at hadm
  obtain ⟨F, hF, α₀, hα₀, hFα⟩ := FilteredBook.exists_name B.mem B.func (Φ := InClass)
    (σ := envCons (aleph1In M.carrier) fun _ ↦ ZFSet.pair J Y) pureFormula_inClass
    (fun | 0 => hw | _ + 1 => hp) (fun N N' hN X _ h ↦ h.anti hN)
    (fun α hα K hK ↦ by
      have h := keepingOrder_full_of_allTight (hY.mono (hs hK) (h1 (B.index_lt hα) hK))
        (hB.allTight hY ht (B.index_lt hα) hK)
      rw [h1 (B.index_lt hα) hK] at h
      exact h.inClass) hG hl hls hadm.inClass
  exact ⟨F, hF, α₀, hα₀, fun α hα h0 ↦ ⟨fun _ ↦ (hFα α hα h0).1,
    stageGood_of_always hY hα hF (hFα α hα h0).1, (hFα α hα h0).2⟩⟩

end TopologyByExample.Forcing.Book
