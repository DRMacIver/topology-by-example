/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Closed unbounded and stationary sets in a transitive model

The pressing-down lemma inside a transitive model `M`, for relations which are definable over `M`:
if each member `γ` of a stationary set is related to some `ξ ∈ γ`, then one `ξ` is related to
stationarily many `γ`. The same holds for finite subsets of `γ`, and for the members of a countable
set.

* `exists_club_closed`: closure points of a definable relation;
* `IsStationaryIn.press`, `IsStationaryIn.press_countable`, `IsStationaryIn.press_finite`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S C I α β γ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

theorem mem_aleph1_trans (hα : α ∈ β) (hβ : β ∈ aleph1In M) : α ∈ aleph1In M :=
  isOrdinal_aleph1In.isTransitive.mem_trans hα hβ

theorem succ_mem_aleph1 (hα : α ∈ aleph1In M) : insert α α ∈ aleph1In M :=
  isLimitOrdinal_aleph1In.2.2 α hα

theorem zero_mem_aleph1 : (∅ : ZFSet.{u}) ∈ aleph1In M :=
  omega_subset_aleph1In ZFSet.omega_zero

/-- A countable ordinal is transitive. -/
theorem mem_trans_aleph1 (hγ : γ ∈ aleph1In M) (hα : α ∈ β) (hβ : β ∈ γ) : α ∈ γ :=
  (isOrdinal_aleph1In.mem hγ).isTransitive.mem_trans hα hβ

theorem lt_trichotomy_aleph1 (hα : α ∈ aleph1In M) (hβ : β ∈ aleph1In M) :
    α ∈ β ∨ α = β ∨ β ∈ α :=
  (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hβ)

theorem isClubIn_above (hα : α ∈ aleph1In M) :
    ZFSet.sep (fun δ ↦ α ∈ δ) (aleph1In M) ∈ M ∧
      IsClubIn M (ZFSet.sep (fun δ ↦ α ∈ δ) (aleph1In M)) := by
  have hαM := trans aleph1In_mem hα
  refine ⟨sep_mem_of_definable (by tvdef) aleph1In_mem, ZFSet.sep_subset, fun β hβ ↦ ?_,
    fun δ hδ hne h ↦ ZFSet.mem_sep.mpr ⟨hδ, ?_⟩⟩
  · refine ⟨_, ZFSet.mem_sep.mpr ⟨union_mem_aleph1In (succ_mem_aleph1 hα) (succ_mem_aleph1 hβ),
      ?_⟩, ?_⟩ <;> simp [ZFSet.mem_union]
  · obtain ⟨β, hβ⟩ : ∃ β, β ∈ δ := by
      by_contra! hno
      exact hne ((ZFSet.eq_empty δ).mpr hno)
    obtain ⟨γ, hγ, -, hγδ⟩ := h β hβ
    exact mem_trans_aleph1 hδ (ZFSet.mem_sep.mp hγ).2 hγδ

/-- The ordinals closed under a definable relation contain a closed unbounded set. -/
theorem exists_club_closed (hR : Definable2 M R) (h : ∀ γ ∈ aleph1In M, ∃ β ∈ aleph1In M, R γ β) :
    ∃ C ∈ M, IsClubIn M C ∧ ∀ δ ∈ C, ∅ ∈ δ ∧ ∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β ∧ ∃ β' ∈ β, R γ β' := by
  have hO := aleph1In_mem (M := M)
  have hw := omega_mem (M := M)
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := M)
    (I := ZFSet.prod ZFSet.omega (aleph1In M)) (B := aleph1In M)
    (P := fun p β ↦ ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ∃ γ ∈ aleph1In M, p = ZFSet.pair n γ ∧
      γ ∈ β ∧ ∃ β' ∈ β, R γ β') (prod_mem hw hO) hO (by tvdef [hR]) fun p hp ↦ by
        obtain ⟨n, hn, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨β, hβ, hr⟩ := h γ hγ
        exact ⟨_, union_mem_aleph1In (succ_mem_aleph1 hγ) (succ_mem_aleph1 hβ), n, hn, γ, hγ, rfl,
          by simp [ZFSet.mem_union], β, by simp [ZFSet.mem_union], hr⟩
  obtain ⟨h1, h2⟩ := isClubIn_closedUnder_omega_prod hf hff
  obtain ⟨h3, h4⟩ := isClubIn_above (M := M) zero_mem_aleph1
  refine ⟨_, inter_mem h1 h3, isClubIn_inter h1 h3 h2 h4, fun δ hδ ↦ ?_⟩
  obtain ⟨hδ, hδ'⟩ := ZFSet.mem_inter.mp hδ
  obtain ⟨hδ1, hδ⟩ := ZFSet.mem_sep.mp hδ
  refine ⟨(ZFSet.mem_sep.mp hδ').2, fun γ hγ ↦ ⟨_, hδ ∅ ZFSet.omega_zero γ hγ, ?_⟩⟩
  obtain ⟨n, -, γ', -, he, hr⟩ := hfs _ (ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.omega_zero, mem_aleph1_trans hγ hδ1⟩)
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
  exact hr

theorem _root_.TopologyByExample.Forcing.IsStationaryIn.inter_club (hS : IsStationaryIn M S)
    (hC : C ∈ M) (hCc : IsClubIn M C) : IsStationaryIn M (S ∩ C) := by
  refine ⟨fun x hx ↦ hS.1 (ZFSet.mem_inter.mp hx).1, fun D hD hDc ↦ ?_⟩
  obtain ⟨α, h1, h2⟩ := hS.2 _ (inter_mem hC hD) (isClubIn_inter hC hD hCc hDc)
  obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp h2
  exact ⟨α, ZFSet.mem_inter.mpr ⟨h1, h2⟩, h3⟩

theorem _root_.TopologyByExample.Forcing.IsStationaryIn.mono {T : ZFSet.{u}}
    (hS : IsStationaryIn M S) (h : S ⊆ T) (hT : T ⊆ aleph1In M) : IsStationaryIn M T :=
  ⟨hT, fun C hC hCc ↦ let ⟨α, h1, h2⟩ := hS.2 C hC hCc; ⟨α, h h1, h2⟩⟩

/-- The members of a stationary set above a given countable ordinal form a stationary set. -/
theorem _root_.TopologyByExample.Forcing.IsStationaryIn.above (hS : IsStationaryIn M S)
    (hα : α ∈ aleph1In M) : IsStationaryIn M (ZFSet.sep (fun δ ↦ α ∈ δ) S) := by
  obtain ⟨h1, h2⟩ := isClubIn_above hα
  refine (hS.inter_club h1 h2).mono (fun x hx ↦ ?_) fun x hx ↦ hS.1 (ZFSet.mem_sep.mp hx).1
  obtain ⟨h3, h4⟩ := ZFSet.mem_inter.mp hx
  exact ZFSet.mem_sep.mpr ⟨h3, (ZFSet.mem_sep.mp h4).2⟩

private theorem definable_club : Definable1 M (IsClubIn M) := by
  have h0 := empty_mem M
  unfold IsClubIn
  tvdef

/-- The pressing-down lemma in a transitive model. -/
theorem _root_.TopologyByExample.Forcing.IsStationaryIn.press (hS : IsStationaryIn M S)
    (hSM : S ∈ M) (hR : Definable2 M R) (h : ∀ γ ∈ S, ∃ ξ ∈ γ, R ξ γ) :
    ∃ ξ ∈ aleph1In M, IsStationaryIn M (ZFSet.sep (R ξ) S) := by
  have hO := aleph1In_mem (M := M)
  have hP := powersetIn_mem hO
  by_contra! hno
  have hclub := definable_club (M := M)
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := M) (I := aleph1In M)
    (B := powersetIn M (aleph1In M)) (P := fun ξ C ↦ IsClubIn M C ∧ ∀ γ ∈ C, γ ∈ S → ¬ R ξ γ)
    hO hP (by tvdef [hR, hclub]) fun ξ hξ ↦ by
      have h1 := hno ξ hξ
      simp only [IsStationaryIn, not_and, not_forall, not_exists] at h1
      obtain ⟨C, hC, hCc, h1⟩ := h1 fun x hx ↦ hS.1 (ZFSet.mem_sep.mp hx).1
      exact ⟨C, (mem_powersetIn hO).mpr ⟨hC, hCc.1⟩, hCc, fun γ hγ hγS hr ↦
        h1 γ (ZFSet.mem_sep.mpr ⟨hγS, hr⟩) hγ⟩
  have hfa {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) : ZFSet.pair ξ (apply f ξ) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hξ)
  obtain ⟨E, hE, hEc, hEs⟩ := exists_club_closed (M := M) (R := fun η β ↦ ∀ ξ ∈ insert η η,
      ∃ c ∈ β, η ∈ c ∧ ∃ C ∈ powersetIn M (aleph1In M), ZFSet.pair ξ C ∈ f ∧ c ∈ C)
      (by tvdef) fun η hη ↦ by
    have hηM := trans hO hη
    refine Forcing.exists_countable_bound (N := M) (R := fun ξ c ↦ η ∈ c ∧
      ∃ C ∈ powersetIn M (aleph1In M), ZFSet.pair ξ C ∈ f ∧ c ∈ C) (insert_mem hηM hηM)
      (isCountableIn_of_mem_aleph1In (succ_mem_aleph1 hη)) (by tvdef) fun ξ hξ ↦ ?_
    have hξ1 := mem_aleph1_trans hξ (succ_mem_aleph1 hη)
    obtain ⟨c, hc, hηc⟩ := (hfs ξ hξ1).1.2.1 η hη
    exact ⟨c, (hfs ξ hξ1).1.1 hc, hηc, _, apply_mem_codomain hff hξ1, hfa hξ1, hc⟩
  obtain ⟨δ, hδ, hδE⟩ := hS.2 E hE hEc
  obtain ⟨h0, hcl⟩ := hEs δ hδE
  have hδ1 := hS.1 hδ
  obtain ⟨ξ, hξ, hr⟩ := h δ hδ
  have hξ1 := mem_aleph1_trans hξ hδ1
  refine (hfs ξ hξ1).2 δ ((hfs ξ hξ1).1.2.2 δ hδ1 (fun he ↦ ?_) fun η hη ↦ ?_) hδ hr
  · exact ZFSet.notMem_empty _ (he ▸ h0)
  have hη1 := mem_aleph1_trans hη hδ1
  obtain ⟨μ, hμ, hημ, hξμ⟩ : ∃ μ ∈ δ, η ∈ insert μ μ ∧ ξ ∈ insert μ μ := by
    rcases lt_trichotomy_aleph1 hη1 hξ1 with h | h | h
    · exact ⟨ξ, hξ, ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _⟩
    · exact ⟨ξ, hξ, h ▸ ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
    · exact ⟨η, hη, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h⟩
  obtain ⟨β, hβ, -, β', hβ', hb⟩ := hcl μ hμ
  obtain ⟨c, hc, hμc, C, -, hfC, hcC⟩ := hb ξ hξμ
  rw [← apply_eq_of_mem (isFunction_of_isFunc hff) hfC] at hcC
  have hcδ := mem_trans_aleph1 hδ1 hc (mem_trans_aleph1 hδ1 hβ' hβ)
  refine ⟨c, hcC, ?_, hcδ⟩
  rcases ZFSet.mem_insert_iff.mp hημ with rfl | h
  · exact hμc
  · exact mem_trans_aleph1 (mem_aleph1_trans hcδ hδ1) h hμc

/-- A stationary set divided into countably many pieces has a stationary piece. -/
theorem _root_.TopologyByExample.Forcing.IsStationaryIn.press_countable
    (hS : IsStationaryIn M S) (hSM : S ∈ M) (hI : I ∈ M) (hc : IsCountableIn M I)
    (hR : Definable2 M R) (h : ∀ γ ∈ S, ∃ i ∈ I, R i γ) :
    ∃ i ∈ I, IsStationaryIn M (ZFSet.sep (R i) S) := by
  obtain ⟨e, he, hef, hei⟩ := hc
  have hw := omega_mem (M := M)
  have hS' := hS.above omega_mem_aleph1In
  have hSM' : ZFSet.sep (fun δ ↦ ZFSet.omega ∈ δ) S ∈ M := sep_mem_of_definable (by tvdef) hSM
  obtain ⟨ξ, -, hs⟩ := hS'.press hSM' (R := fun ξ γ ↦ ∃ i ∈ I, ZFSet.pair i ξ ∈ e ∧ R i γ)
    (by tvdef [hR]) fun γ hγ ↦ by
      obtain ⟨hγS, hγ⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨i, hi, hr⟩ := h γ hγS
      exact ⟨_, mem_trans_aleph1 (hS.1 hγS) (apply_mem_codomain hef hi) hγ, i, hi,
        pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ hi), hr⟩
  obtain ⟨γ, hγ, -⟩ := hs.2 _ (isClubIn_above zero_mem_aleph1).1 (isClubIn_above zero_mem_aleph1).2
  obtain ⟨-, i, hi, hp, -⟩ := ZFSet.mem_sep.mp hγ
  refine ⟨i, hi, hs.mono (fun x hx ↦ ?_) fun x hx ↦ hS.1 (ZFSet.mem_sep.mp hx).1⟩
  obtain ⟨hx, j, hj, hp', hr⟩ := ZFSet.mem_sep.mp hx
  obtain rfl := hei j hj i hi ξ (ZFSet.pair_mem_prod.mp (hef.1 hp)).2 hp' hp
  exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hx).1, hr⟩

/-- A finite subset of a limit ordinal is bounded. -/
theorem exists_bound_of_finite {K δ : ZFSet.{u}} (hK : {x | x ∈ K}.Finite) (hKδ : K ⊆ δ)
    (hδ : δ ∈ aleph1In M) (h0 : ∅ ∈ δ) (hs : ∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β) : ∃ η ∈ δ, K ⊆ η := by
  suffices h : ∀ s : Set ZFSet.{u}, s.Finite → (∀ x ∈ s, x ∈ δ) → ∃ η ∈ δ, ∀ x ∈ s, x ∈ η by
    obtain ⟨η, h1, h2⟩ := h _ hK fun x hx ↦ hKδ hx
    exact ⟨η, h1, fun x hx ↦ h2 x hx⟩
  intro s hs'
  induction s, hs' using Set.Finite.induction_on with
  | empty => exact fun _ ↦ ⟨∅, h0, fun x hx ↦ hx.elim⟩
  | @insert a s _ _ ih =>
    intro h
    obtain ⟨η, h1, h2⟩ := ih fun x hx ↦ h x (.inr hx)
    obtain ⟨β, h3, h4⟩ := hs a (h a (.inl rfl))
    rcases lt_trichotomy_aleph1 (mem_aleph1_trans h1 hδ) (mem_aleph1_trans h3 hδ) with h5 | h5 | h5
    · refine ⟨β, h3, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      exacts [h4, mem_trans_aleph1 (mem_aleph1_trans h3 hδ) (h2 x hx) h5]
    · refine ⟨β, h3, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      exacts [h4, h5 ▸ h2 x hx]
    · refine ⟨η, h1, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      exacts [mem_trans_aleph1 (mem_aleph1_trans h1 hδ) h4 h5, h2 x hx]

/-- The pressing-down lemma for finite subsets. -/
theorem _root_.TopologyByExample.Forcing.IsStationaryIn.press_finite (hS : IsStationaryIn M S)
    (hSM : S ∈ M) (hR : Definable2 M R)
    (h : ∀ γ ∈ S, ∃ K ∈ b3FinSubsetsIn M (aleph1In M), K ⊆ γ ∧ R K γ) :
    ∃ K ∈ b3FinSubsetsIn M (aleph1In M), IsStationaryIn M (ZFSet.sep (R K) S) := by
  have hO := aleph1In_mem (M := M)
  have hF := b3FinSubsetsIn_mem hO
  obtain ⟨c, hc, hcf, hci⟩ := b3_hasInjectionIn_finSubsetsIn hO hO isCardinalIn_aleph1In
    omega_subset_aleph1In (hasInjectionIn_refl hO)
  have hca {K : ZFSet.{u}} (hK : K ∈ b3FinSubsetsIn M (aleph1In M)) :
      ZFSet.pair K (apply c K) ∈ c :=
    pair_apply_mem (isFunction_of_isFunc hcf) ((dom_eq_of_isFunc hcf).symm ▸ hK)
  obtain ⟨E, hE, hEc, hEs⟩ := exists_club_closed (M := M)
      (R := fun η β ↦ ∀ K ∈ b3FinSubsetsIn M (aleph1In M), K ⊆ η → ∃ v ∈ β, ZFSet.pair K v ∈ c)
      (by tvdef) fun η hη ↦ by
    have hηM := trans hO hη
    have hc' : IsCountableIn M (b3FinSubsetsIn M η) :=
      b3_hasInjectionIn_finSubsetsIn hηM omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
        (isCountableIn_of_mem_aleph1In hη)
    have hup {K : ZFSet.{u}} (hK : K ∈ b3FinSubsetsIn M η) : K ∈ b3FinSubsetsIn M (aleph1In M) := by
      obtain ⟨h1, h2, h3⟩ := (mem_b3FinSubsetsIn hηM).mp hK
      exact (mem_b3FinSubsetsIn hO).mpr ⟨h1, fun x hx ↦ mem_aleph1_trans (h2 hx) hη, h3⟩
    obtain ⟨β, hβ, hb⟩ := Forcing.exists_countable_bound (N := M)
      (R := fun K v ↦ ZFSet.pair K v ∈ c) (b3FinSubsetsIn_mem hηM) hc' (by tvdef) fun K hK ↦
        ⟨_, apply_mem_codomain hcf (hup hK), hca (hup hK)⟩
    refine ⟨β, hβ, fun K hK hs ↦ hb K ((mem_b3FinSubsetsIn hηM).mpr ?_)⟩
    obtain ⟨h1, -, h3⟩ := (mem_b3FinSubsetsIn hO).mp hK
    exact ⟨h1, hs, h3⟩
  obtain ⟨ξ, -, hs⟩ := (hS.inter_club hE hEc).press (inter_mem hSM hE)
    (R := fun ξ γ ↦ ∃ K ∈ b3FinSubsetsIn M (aleph1In M), ZFSet.pair K ξ ∈ c ∧ R K γ)
    (by tvdef [hR]) fun γ hγ ↦ by
      obtain ⟨hγS, hγE⟩ := ZFSet.mem_inter.mp hγ
      obtain ⟨K, hK, hKγ, hr⟩ := h γ hγS
      obtain ⟨h0, hcl⟩ := hEs γ hγE
      obtain ⟨η, hη, hKη⟩ := exists_bound_of_finite (finite_of_mem_fin hO hK) hKγ (hS.1 hγS) h0
        fun γ hγ ↦ let ⟨β, h1, h2, _⟩ := hcl γ hγ; ⟨β, h1, h2⟩
      obtain ⟨β, hβ, -, β', hβ', hb⟩ := hcl η hη
      obtain ⟨v, hv, hp⟩ := hb K hK hKη
      exact ⟨v, mem_trans_aleph1 (hS.1 hγS) hv (mem_trans_aleph1 (hS.1 hγS) hβ' hβ), K, hK, hp, hr⟩
  obtain ⟨γ, hγ, -⟩ := hs.2 _ (isClubIn_above zero_mem_aleph1).1 (isClubIn_above zero_mem_aleph1).2
  obtain ⟨-, K, hK, hp, -⟩ := ZFSet.mem_sep.mp hγ
  refine ⟨K, hK, hs.mono (fun x hx ↦ ?_) fun x hx ↦ hS.1 (ZFSet.mem_sep.mp hx).1⟩
  obtain ⟨hx, L, hL, hp', hr⟩ := ZFSet.mem_sep.mp hx
  obtain rfl := hci L hL K hK ξ (ZFSet.pair_mem_prod.mp (hcf.1 hp)).2 hp' hp
  exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_inter.mp hx).1, hr⟩

end TopologyByExample.IndependentSplitting
