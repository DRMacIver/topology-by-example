/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.Resolved.GchNoUniverse
public import TopologyByExample.OpenProblems.Resolved.LindelofSubbaseLists
public import TopologyByExample.OpenProblems.Resolved.LindelofSubbasePower

/-!
# Lindelöf subbases of discrete spaces under the generalized continuum hypothesis

If a discrete space of infinite cardinality `λ` has an open subbase such that every cover by its
members has a countable subcover, then so has the discrete space of cardinality `2 ^ λ`. Under the
generalized continuum hypothesis, and if there are no inaccessible cardinals, induction on the
cardinality gives such a subbase for every discrete space. Hence there is no pair of uncountable
cardinals `κ < λ` such that the discrete space of size `λ` has such a subbase and that of size `κ`
does not. The hypothesis holds in a countable transitive model of ZFC. The question is from the
Handbook of Set-Theoretic Topology, Chapter 2.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LindelofSubbase

/-- The exponential step. -/
theorem HasFamily.powerset {X : Type} [Infinite X] (h : HasFamily X) : HasFamily (Set X) := by
  classical
  obtain ⟨-, ι, c, hc, hs⟩ := h
  obtain ⟨_, _⟩ := exists_wellFoundedLT X
  have hX : ℵ₀ ≤ #X := aleph0_le_mk X
  have hW : #(WithTop X) = #X := by
    change #(Option X) = _
    rw [mk_option, add_one_eq hX]
  obtain ⟨e⟩ := Cardinal.eq.mp hW
  let lab (σ : List X) : WithTop X := σ.getLast?.elim ⊤ e.symm
  let star (l : WithTop X) : List X := [e l]
  have hlab (σ : List X) (l : WithTop X) : lab (σ ++ [e l]) = l := by
    simp only [lab, List.getLast?_append, List.getLast?_singleton, Option.some_or, Option.elim_some,
      Equiv.symm_apply_apply]
  have hstar (l : WithTop X) : lab (star l) = l := hlab [] l
  have hT : HasFamily (Tree lab) := by
    have : Nonempty (Tree lab) :=
      ⟨⟨(⟨⊤, fun _ ↦ false, fun _ _ ↦ rfl⟩, star ⊤), hstar ⊤⟩⟩
    refine hasFamily_of_weak (treeFamily_good (c := box c) (fun J hJ l ↦ ?_) hstar)
      (treeFamily_splits hstar fun σ ↦ ?_)
    · obtain ⟨τ, hτ⟩ := box_good hc hJ
      exact ⟨τ ++ [e l], hlab τ l, hτ _ (List.prefix_append τ _)⟩
    · exact box_splits hs σ
  have hcard : #(Tree lab) = #(Set X) := by
    refine le_antisymm ?_ ?_
    · have h1 : #(Tree lab) ≤ #((WithTop X × Set X) × List X) := by
        refine mk_le_of_injective
          (f := fun p ↦ ((p.val.1.len, {a | p.val.1.val a = true}), p.val.2)) ?_
        rintro ⟨⟨⟨l, v, hv⟩, w⟩, hp⟩ ⟨⟨⟨l', v', hv'⟩, w'⟩, hp'⟩ he
        obtain ⟨he, rfl⟩ := Prod.ext_iff.mp he
        obtain ⟨rfl, he⟩ := Prod.ext_iff.mp he
        have : v = v' := funext fun a ↦ Bool.eq_iff_iff.mpr (Set.ext_iff.mp he a)
        subst this
        rfl
      refine h1.trans ?_
      have h2 : #X ≤ #(Set X) := by rw [mk_set]; exact (cantor _).le
      rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id, hW, mk_list_eq_mk]
      exact (mul_le_mul' (mul_le_mul' h2 le_rfl) h2).trans_eq (by
        rw [mul_eq_self (hX.trans h2), mul_eq_self (hX.trans h2)])
    · refine mk_le_of_injective (f := fun s : Set X ↦ ⟨(⟨⊤, fun a ↦ decide (a ∈ s),
        fun a ha ↦ (WithTop.coe_ne_top (top_le_iff.mp ha)).elim⟩, star ⊤), hstar ⊤⟩) ?_
      intro s s' he
      have h1 := congrArg (fun p : Tree lab ↦ p.val.1.val) he
      ext a
      have h2 := congrFun h1 a
      dsimp only at h2
      exact decide_eq_decide.mp h2
  obtain ⟨f⟩ := Cardinal.eq.mp hcard
  exact hT.congr f

/-- The induction. -/
theorem hasFamily_of_gch (hG : Cardinals.GCH.{0}) (hI : ∀ κ : Cardinal.{0}, ¬ IsInaccessible κ)
    (X : Type) [Nonempty X] : HasFamily X := by
  obtain ⟨κ, hκ⟩ : ∃ κ, κ = #X := ⟨_, rfl⟩
  induction κ using WellFoundedLT.induction generalizing X with
  | ind κ ih =>
  rcases le_or_gt #X ℵ₀ with h0 | h0
  · have : Countable X := mk_le_aleph0_iff.mp h0
    exact hasFamily_of_countable
  by_cases hsl : ∃ μ < κ, κ ≤ 2 ^ μ
  · obtain ⟨μ, hμ, hle⟩ := hsl
    have hμ0 : ℵ₀ ≤ μ := by
      by_contra! h
      exact ((hle.trans_lt (power_lt_aleph0 (natCast_lt_aleph0 (n := 2)) h)).trans h0).ne hκ
    have he : 2 ^ μ = κ := by
      refine le_antisymm ?_ hle
      rw [hG μ hμ0]
      exact Order.succ_le_of_lt hμ
    have hinf : Infinite μ.out := infinite_iff.mpr (by rwa [mk_out])
    obtain ⟨f⟩ := Cardinal.eq.mp (show #(Set μ.out) = #X by rw [mk_set, mk_out, he, hκ])
    exact (ih μ hμ μ.out (mk_out μ).symm).powerset.congr f
  · push Not at hsl
    have hcof : κ.ord.cof < κ := by
      by_contra! h
      exact hI κ ⟨hκ ▸ h0, h, fun {c} hc ↦ hsl c hc⟩
    obtain ⟨s, hs, hs'⟩ := Order.exists_cof_eq (α := κ.ord.ToType)
    rw [Ordinal.cof_toType] at hs'
    have hT : #κ.ord.ToType = κ := by rw [mk_toType, card_ord]
    have hT0 : 0 < #κ.ord.ToType := by rw [hT, hκ]; exact aleph0_pos.trans h0
    obtain ⟨x₀⟩ := mk_ne_zero_iff.mp hT0.ne'
    obtain ⟨i₀, hi₀, -⟩ := hs x₀
    have : Nonempty s := ⟨⟨i₀, hi₀⟩⟩
    have hsum : HasFamily (Σ i : s, Iic i.val) := by
      refine HasFamily.sigma (ih _ (hs' ▸ hcof) s rfl) fun i ↦ ?_
      have : Nonempty (Iic i.val) := ⟨⟨i.val, self_mem_Iic⟩⟩
      refine ih _ ?_ (Iic i.val) rfl
      have h1 := mk_Iic_lt i.val (by rw [hT, Ordinal.type_toType]) (by rw [hT, hκ]; exact h0.le)
      rwa [hT] at h1
    have hcard : #(Σ i : s, Iic i.val) = #X := by
      rw [← hκ]
      refine le_antisymm ?_ ?_
      · have h1 : #(Σ i : s, Iic i.val) ≤ #(κ.ord.ToType × κ.ord.ToType) := by
          refine mk_le_of_injective (f := fun p ↦ (p.1.val, p.2.val)) ?_
          rintro ⟨⟨i, hi⟩, ⟨a, ha⟩⟩ ⟨⟨j, hj⟩, ⟨b, hb⟩⟩ he
          obtain ⟨rfl, rfl⟩ := Prod.ext_iff.mp he
          rfl
        rwa [mk_prod, lift_id, hT, mul_eq_self (hκ ▸ h0.le)] at h1
      · have h1 : #κ.ord.ToType ≤ #(Σ i : s, Iic i.val) := by
          refine mk_le_of_surjective (f := fun p ↦ p.2.val) fun x ↦ ?_
          obtain ⟨i, hi, hx⟩ := hs x
          exact ⟨⟨⟨i, hi⟩, ⟨x, hx⟩⟩, rfl⟩
        rwa [hT] at h1
    obtain ⟨f⟩ := Cardinal.eq.mp hcard
    exact hsum.congr f

/-- If the generalized continuum hypothesis holds and there is no Grothendieck universe, then there
is no pair of uncountable cardinals `κ < λ` such that the discrete space of size `λ` has a Lindelöf
open subbase and the discrete space of size `κ` does not. -/
theorem op4830_not_of_gch_of_noUniverse
    (H : Cardinals.GCH.{0} ∧ ¬∃ U : ZFSet.{0}, LeastUniverse.IsUniverseIn Set.univ U) :
    ¬ CardinalInvariantsAndPartitions.SubbaseLindelofDiscreteMonotonicity := by
  rintro ⟨A, B, _, _, _, _, hA, -, -, hn⟩
  have : Nonempty A := mk_ne_zero_iff.mp (aleph0_pos.trans hA).ne'
  obtain ⟨𝒮, h1, h2⟩ := (hasFamily_of_gch H.1
    (fun κ hκ ↦ H.2 ⟨_, MeasurableUniverse.isUniverse hκ⟩) A).exists_subbase
  exact hn ⟨𝒮, fun U _ ↦ h1 U, h2⟩

end TopologyByExample.OpenProblems.Resolved.LindelofSubbase
