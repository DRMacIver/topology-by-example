/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Combinatorics.ClubRegular
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closed unbounded and stationary subsets of `ω₁`

The results on clubs in a regular uncountable cardinal, for the first uncountable cardinal of a
transitive model `M`. The intersection of countably many clubs is a club, and so are the limit
points of an uncountable set and the ordinals closed under countably many functions. If each member
`γ` of a stationary set is related to some `ξ ∈ γ`, then one `ξ` is related to stationarily many
`γ`. The same holds for finite subsets of `γ`, and for the members of a countable set. The relations
have to be definable over `M`.

* `exists_countable_bound`: countably many choices of a countable ordinal have a common bound;
* `exists_club_closed`: closure points of a definable relation;
* `IsStationaryIn.press`, `IsStationaryIn.press_countable`, `IsStationaryIn.press_finite`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S C I α β γ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Every countable subset of `ω₁^M` in `M` is bounded below `ω₁^M`. -/
theorem exists_bound_of_isCountableIn_aleph1 {A : ZFSet.{u}} (hAM : A ∈ M)
    (hAsub : A ⊆ aleph1In M) (hAcnt : IsCountableIn M A) :
    ∃ β ∈ aleph1In M, ∀ α ∈ A, α ∈ β :=
  exists_bound_lt_of_regular aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In hAM hAsub
    ⟨_, omega_mem_aleph1In, hAcnt⟩

/-- Countable ordinals with definable properties, chosen for the members of a countable set, can be
chosen below one countable ordinal. -/
theorem exists_countable_bound (hI : I ∈ M) (hc : IsCountableIn M I) (hR : Definable2 M R)
    (h : ∀ i ∈ I, ∃ γ ∈ aleph1In M, R i γ) : ∃ α ∈ aleph1In M, ∀ i ∈ I, ∃ γ ∈ α, R i γ :=
  exists_bound_of_regular aleph1In_mem isRegularUncountableIn_aleph1In hI
    ⟨_, omega_mem_aleph1In, hc⟩ hR h

/-- Every uncountable subset `A ∈ M` of `ω₁^M` is unbounded in `ω₁^M`. -/
theorem unbounded_of_uncountable_aleph1 {A : ZFSet.{u}} (hAM : A ∈ M)
    (hAsub : A ⊆ aleph1In M) (hAUnc : ¬ IsCountableIn M A) :
    ∀ α ∈ aleph1In M, ∃ β ∈ A, α ∈ β := by
  intro α hα1
  by_contra hno
  push Not at hno
  have hsub : A ⊆ insert α α := by
    intro β hβA
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem (hAsub hβA)) with hlt | rfl | hgt
    · exact (hno β hβA hlt).elim
    · exact ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _ hgt
  exact hAUnc (isCountableIn_of_hasInjectionIn hAM
    (TransitiveModel.trans aleph1In_mem (succ_mem_aleph1 hα1))
    (hasInjectionIn_of_subset hAM hsub)
    (isCountableIn_of_mem_aleph1In (succ_mem_aleph1 hα1)))

/-! ### Clubs -/

/-- The intersection of two clubs in `ω₁^M` belonging to `M` is a club in `ω₁^M`. -/
theorem isClubIn_inter {C₁ C₂ : ZFSet.{u}} (hC₁M : C₁ ∈ M) (hC₂M : C₂ ∈ M)
    (hC₁ : IsClubIn M C₁) (hC₂ : IsClubIn M C₂) : IsClubIn M (C₁ ∩ C₂) :=
  (isClubInAt_inter aleph1In_mem isRegularUncountableIn_aleph1In hC₁M hC₂M hC₁ hC₂).2

/-- A countable intersection of clubs in `ω₁^M` (indexed by `F : ω → 𝒫^M(ω₁^M)` in `M`) is a club
in `ω₁^M`. -/
theorem isClubIn_iInter_omega {F : ZFSet.{u}} (hFM : F ∈ M)
    (_ : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn M (aleph1In M)) F)
    (hClub : ∀ n ∈ ZFSet.omega.{u}, IsClubIn M (apply F n)) :
    let C := ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, α ∈ apply F n) (aleph1In M)
    C ∈ M ∧ IsClubIn M C :=
  isClubInAt_iInter aleph1In_mem isRegularUncountableIn_aleph1In omega_mem
    ⟨_, omega_mem_aleph1In, isCountableIn_omega⟩ (R := fun n α ↦ α ∈ apply F n) (by zfdef)
    fun n hn ↦ (sep_mem_eq_of_subset (hClub n hn).1).symm ▸ hClub n hn

/-- The set of limit points of any uncountable `A ⊆ ω₁^M` in `M` belongs to `M` and is a club
in `ω₁^M`. -/
theorem isClubIn_limitPoints {A : ZFSet.{u}} (hAM : A ∈ M) (hAsub : A ⊆ aleph1In M)
    (hAUnc : ¬ IsCountableIn M A) :
    let LimA := ZFSet.sep (fun α => IsLimitOrdinal α ∧ ∀ β ∈ α, ∃ γ ∈ A, β ∈ γ ∧ γ ∈ α)
      (aleph1In M)
    LimA ∈ M ∧ IsClubIn M LimA :=
  isClubInAt_limitPoints aleph1In_mem isRegularUncountableIn_aleph1In hAM hAsub
    (unbounded_of_uncountable_aleph1 hAM hAsub hAUnc)

/-- For any function `φ : ω × ω₁^M → ω₁^M` in `M`, the closure set
`{ α ∈ ω₁^M | ∀ n ∈ ω, ∀ ξ ∈ α, φ(n, ξ) ∈ α }` is a club in `ω₁^M`. -/
theorem isClubIn_closedUnder_omega_prod {φ : ZFSet.{u}} (hφM : φ ∈ M)
    (hφFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) (aleph1In M) φ) :
    let C := ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ α,
        apply φ (ZFSet.pair n ξ) ∈ α) (aleph1In M)
    C ∈ M ∧ IsClubIn M C :=
  isClubInAt_closedUnder aleph1In_mem isRegularUncountableIn_aleph1In omega_mem
    ⟨_, omega_mem_aleph1In, isCountableIn_omega⟩ hφM hφFunc

theorem isClubIn_above (hα : α ∈ aleph1In M) :
    ZFSet.sep (fun δ ↦ α ∈ δ) (aleph1In M) ∈ M ∧
      IsClubIn M (ZFSet.sep (fun δ ↦ α ∈ δ) (aleph1In M)) :=
  isClubInAt_above aleph1In_mem isRegularUncountableIn_aleph1In hα

/-- The ordinals closed under a definable relation contain a closed unbounded set. -/
theorem exists_club_closed (hR : Definable2 M R) (h : ∀ γ ∈ aleph1In M, ∃ β ∈ aleph1In M, R γ β) :
    ∃ C ∈ M, IsClubIn M C ∧ ∀ δ ∈ C, ∅ ∈ δ ∧ ∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β ∧ ∃ β' ∈ β, R γ β' :=
  exists_club_closed_at aleph1In_mem isRegularUncountableIn_aleph1In hR h

theorem definable_club : Definable1 M (IsClubIn M) := by
  have h0 := empty_mem M
  unfold IsClubIn IsClubInAt
  zfdef

/-! ### Stationary sets -/

theorem IsStationaryIn.inter_club (hS : IsStationaryIn M S)
    (hC : C ∈ M) (hCc : IsClubIn M C) : IsStationaryIn M (S ∩ C) :=
  IsStationaryInAt.inter_club aleph1In_mem isRegularUncountableIn_aleph1In hS hC hCc

theorem IsStationaryIn.mono {T : ZFSet.{u}}
    (hS : IsStationaryIn M S) (h : S ⊆ T) (hT : T ⊆ aleph1In M) : IsStationaryIn M T :=
  ⟨hT, fun C hC hCc ↦ let ⟨α, h1, h2⟩ := hS.2 C hC hCc; ⟨α, h h1, h2⟩⟩

/-- The members of a stationary set above a given countable ordinal form a stationary set. -/
theorem IsStationaryIn.above (hS : IsStationaryIn M S)
    (hα : α ∈ aleph1In M) : IsStationaryIn M (ZFSet.sep (fun δ ↦ α ∈ δ) S) := by
  obtain ⟨h1, h2⟩ := isClubIn_above hα
  refine (hS.inter_club h1 h2).mono (fun x hx ↦ ?_) fun x hx ↦ hS.1 (ZFSet.mem_sep.mp hx).1
  obtain ⟨h3, h4⟩ := ZFSet.mem_inter.mp hx
  exact ZFSet.mem_sep.mpr ⟨h3, (ZFSet.mem_sep.mp h4).2⟩

/-- The pressing-down lemma in a transitive model. -/
theorem IsStationaryIn.press (hS : IsStationaryIn M S)
    (hSM : S ∈ M) (hR : Definable2 M R) (h : ∀ γ ∈ S, ∃ ξ ∈ γ, R ξ γ) :
    ∃ ξ ∈ aleph1In M, IsStationaryIn M (ZFSet.sep (R ξ) S) :=
  IsStationaryInAt.press aleph1In_mem isRegularUncountableIn_aleph1In hS hSM hR h

/-- A stationary set divided into countably many pieces has a stationary piece. -/
theorem IsStationaryIn.press_countable
    (hS : IsStationaryIn M S) (hSM : S ∈ M) (hI : I ∈ M) (hc : IsCountableIn M I)
    (hR : Definable2 M R) (h : ∀ γ ∈ S, ∃ i ∈ I, R i γ) :
    ∃ i ∈ I, IsStationaryIn M (ZFSet.sep (R i) S) := by
  obtain ⟨e, he, hef, hei⟩ := hc
  have hw := omega_mem (M := M)
  have hS' := hS.above omega_mem_aleph1In
  have hSM' : ZFSet.sep (fun δ ↦ ZFSet.omega ∈ δ) S ∈ M := sep_mem_of_definable (by zfdef) hSM
  obtain ⟨ξ, -, hs⟩ := hS'.press hSM' (R := fun ξ γ ↦ ∃ i ∈ I, ZFSet.pair i ξ ∈ e ∧ R i γ)
    (by zfdef [hR]) fun γ hγ ↦ by
      obtain ⟨hγS, hγ⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨i, hi, hr⟩ := h γ hγS
      exact ⟨_, mem_aleph1In_trans (hS.1 hγS) (apply_mem_codomain hef hi) hγ, i, hi,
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
  obtain ⟨η, h1, h2⟩ := exists_bound_finite (isOrdinal_aleph1In.mem hδ) h0 hs hK fun _ h ↦ hKδ h
  exact ⟨η, h1, fun x hx ↦ h2 x hx⟩

/-- The pressing-down lemma for finite subsets. -/
theorem IsStationaryIn.press_finite (hS : IsStationaryIn M S)
    (hSM : S ∈ M) (hR : Definable2 M R)
    (h : ∀ γ ∈ S, ∃ K ∈ finSubsetsIn M (aleph1In M), K ⊆ γ ∧ R K γ) :
    ∃ K ∈ finSubsetsIn M (aleph1In M), IsStationaryIn M (ZFSet.sep (R K) S) := by
  have hO := aleph1In_mem (M := M)
  have hF := finSubsetsIn_mem hO
  obtain ⟨c, hc, hcf, hci⟩ := hasInjectionIn_finSubsetsIn hO hO isCardinalIn_aleph1In
    omega_subset_aleph1In (hasInjectionIn_refl hO)
  have hca {K : ZFSet.{u}} (hK : K ∈ finSubsetsIn M (aleph1In M)) :
      ZFSet.pair K (apply c K) ∈ c :=
    pair_apply_mem (isFunction_of_isFunc hcf) ((dom_eq_of_isFunc hcf).symm ▸ hK)
  obtain ⟨E, hE, hEc, hEs⟩ := exists_club_closed (M := M)
      (R := fun η β ↦ ∀ K ∈ finSubsetsIn M (aleph1In M), K ⊆ η → ∃ v ∈ β, ZFSet.pair K v ∈ c)
      (by zfdef) fun η hη ↦ by
    have hηM := trans hO hη
    have hc' : IsCountableIn M (finSubsetsIn M η) :=
      hasInjectionIn_finSubsetsIn hηM omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
        (isCountableIn_of_mem_aleph1In hη)
    have hup {K : ZFSet.{u}} (hK : K ∈ finSubsetsIn M η) : K ∈ finSubsetsIn M (aleph1In M) := by
      obtain ⟨h1, h2, h3⟩ := (mem_finSubsetsIn hηM).mp hK
      exact (mem_finSubsetsIn hO).mpr ⟨h1, fun x hx ↦ mem_aleph1_trans (h2 hx) hη, h3⟩
    obtain ⟨β, hβ, hb⟩ := exists_countable_bound
      (R := fun K v ↦ ZFSet.pair K v ∈ c) (finSubsetsIn_mem hηM) hc' (by zfdef) fun K hK ↦
        ⟨_, apply_mem_codomain hcf (hup hK), hca (hup hK)⟩
    refine ⟨β, hβ, fun K hK hs ↦ hb K ((mem_finSubsetsIn hηM).mpr ?_)⟩
    obtain ⟨h1, -, h3⟩ := (mem_finSubsetsIn hO).mp hK
    exact ⟨h1, hs, h3⟩
  obtain ⟨ξ, -, hs⟩ := (hS.inter_club hE hEc).press (inter_mem hSM hE)
    (R := fun ξ γ ↦ ∃ K ∈ finSubsetsIn M (aleph1In M), ZFSet.pair K ξ ∈ c ∧ R K γ)
    (by zfdef [hR]) fun γ hγ ↦ by
      obtain ⟨hγS, hγE⟩ := ZFSet.mem_inter.mp hγ
      obtain ⟨K, hK, hKγ, hr⟩ := h γ hγS
      obtain ⟨h0, hcl⟩ := hEs γ hγE
      obtain ⟨η, hη, hKη⟩ := exists_bound_of_finite
        (IsFiniteIn.finite ((mem_finSubsetsIn hO).mp hK).2.2) hKγ (hS.1 hγS) h0
        fun γ hγ ↦ let ⟨β, h1, h2, _⟩ := hcl γ hγ; ⟨β, h1, h2⟩
      obtain ⟨β, hβ, -, β', hβ', hb⟩ := hcl η hη
      obtain ⟨v, hv, hp⟩ := hb K hK hKη
      exact ⟨v, mem_aleph1In_trans (hS.1 hγS) hv (mem_aleph1In_trans (hS.1 hγS) hβ' hβ), K, hK, hp,
        hr⟩
  obtain ⟨γ, hγ, -⟩ := hs.2 _ (isClubIn_above zero_mem_aleph1).1 (isClubIn_above zero_mem_aleph1).2
  obtain ⟨-, K, hK, hp, -⟩ := ZFSet.mem_sep.mp hγ
  refine ⟨K, hK, hs.mono (fun x hx ↦ ?_) fun x hx ↦ hS.1 (ZFSet.mem_sep.mp hx).1⟩
  obtain ⟨hx, L, hL, hp', hr⟩ := ZFSet.mem_sep.mp hx
  obtain rfl := hci L hL K hK ξ (ZFSet.pair_mem_prod.mp (hcf.1 hp)).2 hp' hp
  exact ZFSet.mem_sep.mpr ⟨(ZFSet.mem_inter.mp hx).1, hr⟩

end TopologyByExample.Forcing
