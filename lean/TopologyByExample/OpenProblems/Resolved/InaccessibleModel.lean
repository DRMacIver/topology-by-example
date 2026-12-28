/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenMatch

/-!
# A continuum which is a regular limit cardinal and equals the covering of the meagre ideal

After adding `κ` Cohen reals to a model in which `κ` is supercompact, `κ` is the continuum, it is
still a regular limit cardinal, and small families of functions have a common match.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.InaccessibleContinuum

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry CohenMatch
open TopologyByExample.Forcing (isOrdinal_omega)

/-- For every family of functions indexed by an element of `κ` one function agrees with each
member of the family at some place. -/
def MatchIn (N : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop :=
  ∀ α ∈ κ, ∀ F ∈ N,
    (∀ ξ ∈ α, ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair ξ n) m ∈ F ∧
      ∀ m' ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair ξ n) m' ∈ F → m' = m) →
    ∃ g ∈ N, (∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ m' ∈ ZFSet.omega,
      ZFSet.pair n m ∈ g → ZFSet.pair n m' ∈ g → m = m') ∧
      ∀ ξ ∈ α, ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair ξ n) m ∈ F ∧ ZFSet.pair n m ∈ g

/-- Functions from an element of `κ` to `κ` are bounded. -/
def BoundedIn (N : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop :=
  ∀ α ∈ κ, ∀ f ∈ N, ZFSet.IsFunc α κ f →
    ∃ β ∈ κ, ∀ ξ ∈ α, ∀ η ∈ κ, ZFSet.pair ξ η ∈ f → η ∈ β

/-- Inside a transitive model, some regular limit cardinal is equipotent to the reals and has the
matching property. -/
def HypothesisIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∃ κ ∈ N, ZFSet.IsOrdinal κ ∧ HasInjectionIn N κ (powersetIn N ZFSet.omega) ∧
    HasInjectionIn N (powersetIn N ZFSet.omega) κ ∧ (∀ α ∈ κ, ¬ HasInjectionIn N κ α) ∧
    (∀ α ∈ κ, ∃ β ∈ κ, ¬ HasInjectionIn N β α) ∧ BoundedIn N κ ∧ MatchIn N κ

variable (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
  (hreg : IsRegularCardinalIn M.carrier κ) (hω : ZFSet.omega ∈ κ)
  (hlim : ∀ β ∈ κ, cardSuccIn M.carrier β ∈ κ) {G : Set ZFSet.{u}}
  (hG : IsGeneric (cohenPoset M.carrier κ hκ) G)

include hκ hreg hω hlim in
/-- Every element of `κ` lies below an infinite cardinal in `κ`. -/
theorem exists_size {α : ZFSet.{u}} (hα : α ∈ κ) : ∃ μ ∈ κ, IsCardinalIn M.carrier μ ∧
    ZFSet.omega ⊆ μ ∧ α ⊆ μ := by
  have hκo := hreg.1.1
  obtain ⟨β, hβ, hαβ, hωβ⟩ : ∃ β ∈ κ, α ⊆ β ∧ ZFSet.omega ⊆ β := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκo.mem hα) (hκo.mem hω) with h | h | h
    · exact ⟨_, hω, isOrdinal_omega.isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨_, hω, h ▸ fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨_, hα, fun _ h ↦ h, (hκo.mem hα).isTransitive _ h⟩
  have hβM := trans hκ hβ
  have hμc := isCardinalIn_cardSuccIn hβM
  have hβμ : β ⊆ cardSuccIn M.carrier β :=
    hμc.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hβM (hκo.mem hβ))
  exact ⟨_, hlim β hβ, hμc, fun x hx ↦ hβμ (hωβ hx), fun x hx ↦ hβμ (hαβ hx)⟩

include hreg hω hlim in
/-- The cardinal `κ` is still regular in the extension. -/
theorem boundedIn_extension : BoundedIn (M.extend _ hG).carrier κ := by
  intro α hα f hf hff
  have hαM := trans hκ hα
  obtain ⟨μ, hμ, hμc, hωμ, hαμ⟩ := exists_size M hκ hreg hω hlim hα
  have hμM := trans hκ hμ
  obtain ⟨F, hF, hFf, hd, hF1, hF2⟩ :=
    ccc_countable_approx M _ (cohenPoset_hasCCC hκ) hG hαM hκ hf hff
  have hr := ran_mem hF
  have hY : ZFSet.sUnion (ran F) ∈ M.carrier := sUnion_mem hr
  have happ {x : ZFSet.{u}} (hx : x ∈ α) : apply F x ∈ ran F := by
    obtain ⟨y, hy⟩ := mem_dom.mp (hd ▸ hx)
    exact mem_ran.mpr ⟨x, (apply_eq_of_mem hFf hy).symm ▸ hy⟩
  have hYμ : HasInjectionIn M.carrier (ZFSet.sUnion (ran F)) μ :=
    hasInjectionIn_sUnion_of_indexed_card hμM hμc hωμ hαM (hasInjectionIn_of_subset hαM hαμ) hF hFf
      hd fun x hx ↦ hasInjectionIn_trans (trans hr (happ hx)) omega_mem hμM (hF1 x hx).2
        (hasInjectionIn_of_subset omega_mem hωμ)
  obtain ⟨β, hβ, hb⟩ := exists_bound_lt_of_regular hκ hreg hω hY (fun y hy ↦ by
    obtain ⟨s, hs, hys⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨x, hx⟩ := mem_ran.mp hs
    rw [← apply_eq_of_mem hFf hx] at hys
    exact (hF1 x (hd ▸ mem_dom.mpr ⟨_, hx⟩)).1 hys) ⟨μ, hμ, hYμ⟩
  refine ⟨β, hβ, fun ξ hξ η _ h ↦ hb η (ZFSet.mem_sUnion.mpr ⟨_, happ hξ, ?_⟩)⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hff) h ▸ hF2 ξ hξ

include hreg hω hlim in
/-- Small families of functions have a common match in the extension. -/
theorem matchIn_extension : MatchIn (M.extend _ hG).carrier κ := by
  intro α hα F hF hFt
  have up {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ (M.extend _ hG).carrier :=
    subset_genericExtension _ hG.one_mem hx
  have ho : ZFSet.omega ∈ M.carrier := omega_mem
  let W := ZFSet.prod (ZFSet.prod α ZFSet.omega) ZFSet.omega
  have hW : W ∈ M.carrier := prod_mem (prod_mem (trans hκ hα) ho) ho
  obtain ⟨g, hg, h1, h2⟩ := exists_match M hκ hreg hω hG hlim hα (F := F ∩ W)
    (inter_mem hF (up hW)) ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2, fun d hd ↦ by
      obtain ⟨ξ, hξ, n, hn, rfl⟩ := ZFSet.mem_prod.mp hd
      obtain ⟨m, hm, h, hu⟩ := hFt ξ hξ n hn
      refine ⟨m, ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨hd, hm⟩⟩, fun m' h' ↦ ?_⟩
      obtain ⟨h3, h4⟩ := ZFSet.mem_inter.mp h'
      exact hu m' (ZFSet.pair_mem_prod.mp h4).2 h3⟩
  refine ⟨g, hg, fun n _ m _ m' _ ↦ h1 n m m', fun ξ hξ ↦ ?_⟩
  obtain ⟨n, hn, m, hm, h, h'⟩ := h2 ξ hξ
  exact ⟨n, hn, m, hm, (ZFSet.mem_inter.mp h).1, h'⟩

end TopologyByExample.OpenProblems.Resolved.InaccessibleContinuum

namespace TopologyByExample.OpenProblems.Resolved.InaccessibleContinuum

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry CohenMatch

/-- Sequences in an ordinal have rank at most two more. -/
theorem rank_sequence {γ f : ZFSet.{u}} (hω : ZFSet.omega ⊆ γ)
    (hf : f ⊆ ZFSet.prod ZFSet.omega γ) : f.rank ≤ Order.succ (Order.succ γ.rank) := by
  refine ZFSet.rank_le_iff.mpr fun p hp ↦ ?_
  obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf hp)
  have h1 := ZFSet.rank_lt_of_mem (hω hn)
  have h2 := ZFSet.rank_lt_of_mem hb
  rw [Order.lt_succ_iff]
  refine ZFSet.rank_le_iff.mpr fun q hq ↦ ?_
  rw [Order.lt_succ_iff]
  refine ZFSet.rank_le_iff.mpr fun x hx ↦ ?_
  rcases ZFSet.mem_pair.mp hq with rfl | rfl
  · exact ZFSet.mem_singleton.mp hx ▸ h1
  · rcases ZFSet.mem_pair.mp hx with rfl | rfl
    · exact h1
    · exact h2

/-- There are only `κ` sequences of elements of a supercompact cardinal `κ`. -/
theorem hasInjectionIn_sequences {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}
    (h : IsSupercompactIn M κ) (hlim : ∀ β ∈ κ, cardSuccIn M β ∈ κ) :
    HasInjectionIn M (funsIn M ZFSet.omega κ) κ := by
  obtain ⟨hreg, -, -, -, -, hV, -⟩ := isStronglyInaccessibleIn_of_isSupercompactIn h
  have hκ := h.1
  have hω := h.2.1
  have hκo := hreg.1.1
  have hF : funsIn M ZFSet.omega κ ∈ M := funsIn_mem omega_mem hκ
  refine hasInjectionIn_trans hF (vStageIn_mem hκ) hκ (hasInjectionIn_of_subset hF fun f hf ↦ ?_) hV
  obtain ⟨hfM, hff⟩ := (mem_funsIn omega_mem hκ).mp hf
  obtain ⟨β, hβ, hb⟩ := hreg.2.2 _ hω f hfM hff
  obtain ⟨γ, hγ, hβγ, hωγ⟩ : ∃ γ ∈ κ, β ⊆ γ ∧ ZFSet.omega ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκo.mem hβ) (hκo.mem hω) with h | h | h
    · exact ⟨_, hω, isOrdinal_omega.isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨_, hω, h ▸ fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨_, hβ, fun _ h ↦ h, (hκo.mem hβ).isTransitive _ h⟩
  have hstep {δ : ZFSet.{u}} (hδ : δ ∈ κ) : ∃ ε ∈ κ, Order.succ δ.rank ≤ ε.rank :=
    ⟨_, hlim δ hδ, Order.succ_le_of_lt (ZFSet.rank_lt_of_mem
      (mem_cardSuccIn_of_isOrdinal (trans hκ hδ) (hκo.mem hδ)))⟩
  obtain ⟨δ, hδ, h1⟩ := hstep hγ
  obtain ⟨ε, hε, h2⟩ := hstep hδ
  refine (mem_vStageIn_iff hκ hκo).mpr ⟨hfM, ((rank_sequence hωγ fun p hp ↦ ?_).trans
    ((Order.succ_le_succ h1).trans h2)).trans_lt (ZFSet.rank_lt_of_mem hε)⟩
  obtain ⟨n, hn, b, hb', rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨hn, hβγ (apply_eq_of_mem (isFunction_of_isFunc hff) hp ▸ hb n hn)⟩

/-- A model with a supercompact cardinal has an extension satisfying the principle. -/
theorem exists_model (M : CTM.{u}) {κ : ZFSet.{u}} (h : IsSupercompactIn M.carrier κ) :
    ∃ N : CTM.{u}, HypothesisIn N.carrier := by
  obtain ⟨hreg, hpow, -⟩ := isStronglyInaccessibleIn_of_isSupercompactIn h
  have hκ := h.1
  have hω := h.2.1
  have hωκ : ZFSet.omega ⊆ κ := hreg.2.1
  have hκo := hreg.1.1
  have hlim (β : ZFSet.{u}) (hβ : β ∈ κ) : cardSuccIn M.carrier β ∈ κ := by
    have hβM := trans hκ hβ
    have hs := cardSuccIn_mem hβM
    obtain ⟨γ, hγ, hi⟩ := hpow β hβ
    have hγM := trans hκ hγ
    have hsγ := hasInjectionIn_trans hs (powersetIn_mem hβM) hγM
      (hasInjectionIn_cardSuccIn_powersetIn hβM) hi
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn hβM) hκo with h | h | h
    · exact h
    · exact (hreg.1.2 γ hγ (h ▸ hsγ)).elim
    · exact (hreg.1.2 γ hγ (hasInjectionIn_trans hκ hs hγM (hasInjectionIn_of_subset hκ
        ((isOrdinal_cardSuccIn hβM).isTransitive _ h)) hsγ)).elim
  have hseq := hasInjectionIn_sequences h hlim
  let P := cohenPoset M.carrier κ hκ
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκ
  have hanti := FanReflection.hasInjectionIn_antichains hκ hωκ hseq P hccc
    (hasInjectionIn_cohenPoset_card hκ hreg.1 hωκ)
  have hA := antichainsIn_mem P
  have hW : ZFSet.omega ∈ M.carrier := omega_mem
  have hF := funsIn_mem hW hA
  have hbound := hasInjectionIn_trans hF (funsIn_mem hW hκ) hκ
    (hasInjectionIn_funsIn_of_codomain hW hA hκ hanti) hseq
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have up {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ N.carrier :=
    subset_genericExtension P hG.one_mem hx
  have hPN : powersetIn N.carrier ZFSet.omega ∈ N.carrier := powersetIn_mem omega_mem
  refine ⟨N, κ, up hκ, hκo, cohenPoset_hasInjectionIn_powersetIn_omega M hκ hG, ?_,
    (ccc_preserves_cardinals M P hccc hG hκ hreg.1).2, fun α hα ↦ ?_,
    boundedIn_extension M hκ hreg hω hlim hG, matchIn_extension M hκ hreg hω hlim hG⟩
  · obtain ⟨f, hf, hfi⟩ := hbound
    exact hasInjectionIn_trans hPN (up hF) (up hκ)
      (ccc_powersetIn_injects_funsIn_antichains M P hG hW) ⟨f, up hf, hfi⟩
  · have hαM := trans hκ hα
    exact ⟨_, hlim α hα, (ccc_preserves_cardinals M P hccc hG (cardSuccIn_mem hαM)
      (isCardinalIn_cardSuccIn hαM)).2 α (mem_cardSuccIn_of_isOrdinal hαM (hκo.mem hα))⟩

end TopologyByExample.OpenProblems.Resolved.InaccessibleContinuum
