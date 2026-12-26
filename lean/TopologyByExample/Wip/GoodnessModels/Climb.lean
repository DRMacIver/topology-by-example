/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.GoodnessModels3.Successor
import TopologyByExample.Forcing.GoodnessModels.Bounded

/-!
# The induction along the stages

Let `K` be a countable elementary submodel which contains the iteration, and let its extension at
some stage `ζ` be good. We assume that each later stage in `K` either adds a generic function on
`ω₁` or uses the Mathias–Prikry forcing of a family which treats the proposals in the extension of
`K`. Then the extensions of `K` at all later stages in `K` are good, and so is the extension at the
last stage.

* `BookBase.goodAt_of_stages`: the induction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.GoodnessModels

open Forcing Forcing.TransitiveModel Forcing.PPointLimit Forcing.Book IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {Z : Set ZFSet.{u}}
variable {K c e h l α β ζ θ χ : ZFSet.{u}}

/-- The iterand at the stage `β` is the Mathias–Prikry forcing of a family in the extension of `K`
which treats the proposals. -/
def TreatedStage (hG : IsGeneric (B.poset B.index_top) G) (K : ZFSet.{u}) (Z : Set ZFSet.{u})
    (e h : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β) : Prop :=
  ∃ U ∈ subSt G K (B.index_lt hβ), ∃ b ∈ subSt G K (B.index_lt hβ),
    IsMathias (iterand hG hβ hg) U b ∧ (∀ A ∈ U, ∀ A' ∈ U, A ∩ A' ∈ U) ∧
      TreatsAt (subSt G K (B.index_lt hβ)) U Z (aleph1In M.carrier) e h (Model.height M.carrier K)

/-- An ordinal which is not a limit has a largest element. -/
theorem exists_pred (hβ : B.Index β) (hl : ¬ IsLim β) : ∃ γ ∈ β, β = insert γ γ := by
  unfold IsLim at hl
  push Not at hl
  obtain ⟨γ, hγ, h1⟩ := hl
  have ho := B.index_ordinal hβ
  refine ⟨γ, hγ, ZFSet.ext fun x ↦ Iff.trans ⟨fun hx ↦ ?_, fun hx ↦
    hx.elim (· ▸ hγ) (ho.isTransitive _ hγ ·)⟩ ZFSet.mem_insert_iff.symm⟩
  rcases (ho.mem hx).mem_trichotomous (ho.mem hγ) with h | h | h
  · exact .inr h
  · exact .inl h
  · refine (h1 ?_).elim
    have hx' := B.index_of_mem hβ hx
    have hs : insert γ γ ⊆ x := fun y hy ↦ (ZFSet.mem_insert_iff.mp hy).elim (· ▸ h)
      ((ho.mem hx).isTransitive _ h ·)
    exact (mem_or_eq_of_transitive hx' hs fun y hy z hz ↦ (ZFSet.mem_insert_iff.mp hy).elim
      (fun h ↦ ZFSet.mem_insert_of_mem _ (h ▸ hz)) fun h ↦ ZFSet.mem_insert_of_mem _
        ((ho.mem hγ).isTransitive _ h hz)).elim (ho.isTransitive _ hx ·) (· ▸ hx)

/-- **The induction along the stages.** If the extension of `K` at the stage `ζ` is good and all
later stages in `K` are of one of the two kinds, then the extensions at all later stages are
good. -/
theorem BookBase.goodAt_of_stages (h' : BookBase B θ K (items (aleph1In M.carrier)))
    (hw : HasPowers M K l χ) (hG : IsGeneric (B.poset B.index_top) G)
    (hR : Rich (aleph1In M.carrier) K) (hc : IsCohenCode M c) (hcK : c ∈ K)
    (hQK : cohen M.carrier ∈ K) (hg : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hζ : B.Index ζ) (hζK : ζ ∈ K) (hZ : Z ⊆ St hG hζ) (he : e ∈ M.carrier) (hh : h ∈ St hG hζ)
    (hstage : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier), β ∈ K → ζ ⊆ β →
      GoodAt (subSt G K (B.index_lt hβ)) Z (aleph1In M.carrier) e h (Model.height M.carrier K) →
        CohenAt B c hβ ∨ TreatedStage hG K Z e h hβ (hg β hβ))
    (h0 : GoodAt (subSt G K hζ) Z (aleph1In M.carrier) e h (Model.height M.carrier K))
    (hα : B.Index α) (hαK : α ∈ K) (hζα : ζ ⊆ α) :
    GoodAt (subSt G K hα) Z (aleph1In M.carrier) e h (Model.height M.carrier K) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  have ho := B.index_ordinal hα
  rcases mem_or_eq_of_transitive hα hζα (B.index_ordinal hζ).isTransitive with h1 | rfl
  swap
  · exact h0
  by_cases hl : IsLim α
  · exact h'.goodAt_limit hG hR hα hl hαK h1 hζK hZ he hh fun ξ hξ hξK hζξ ↦
      ih ξ hξ (B.index_of_mem hα hξ) hξK hζξ
  obtain ⟨γ, hγ, h2⟩ := exists_pred hα hl
  have hγK : γ ∈ K := by
    obtain ⟨γ', h3, h4, h5⟩ := h'.model.witness hαK (P := fun γ ↦ ∀ x ∈ α, x ∈ γ ∨ x = γ)
      (R := fun ρ ↦ ∀ x ∈ ρ 1, x ∈ ρ 0 ∨ x = ρ 0) (by bounded) [α] (by simpa using hαK)
        (fun _ _ ↦ Iff.rfl) ⟨γ, hγ, fun x hx ↦ (ZFSet.mem_insert_iff.mp (h2 ▸ hx)).symm⟩
    rcases h5 γ hγ with h6 | h6
    · rcases ZFSet.mem_insert_iff.mp (h2 ▸ h4) with h7 | h7
      · exact h7 ▸ h3
      · exact (ZFSet.mem_asymm h6 h7).elim
    · exact h6 ▸ h3
  have hγ2 := B.index_subset hα hγ
  have hζγ : ζ ⊆ γ := by
    rcases ZFSet.mem_insert_iff.mp (h2 ▸ h1 : ζ ∈ insert γ γ) with rfl | h3
    · exact fun _ h ↦ h
    · exact (ho.mem hγ).isTransitive _ h3
  have hgood := ih γ hγ (B.index_lt hγ2) hγK hζγ
  have hs := st_mono hG (B.index_lt hγ2) hζ hζγ
  subst h2
  rcases hstage γ hγ2 hγK hζγ hgood with h3 | ⟨U, hU, b, hb, h3, h4, h5⟩
  · exact h'.goodAt_succ hG hR hγ2 hγK hαK (hg γ hγ2) (hZ.trans hs) he (hs hh)
      (h'.reflects_cohenAt hG hγ2 hγK (hg γ hγ2) hc hcK hQK h3) hgood
  · exact h'.goodAt_mathias hw hG hR hγ2 hγK hαK (hg γ hγ2) h3 h4 hU hb (hZ.trans hs) he (hs hh) h5

end TopologyByExample.GoodnessModels
