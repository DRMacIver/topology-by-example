/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.IndependentSplitting.Internal
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# The covering property inside a transitive model

Consequences of the covering property for stationary sets, proved in a transitive model `M`.

* `Works M e h S F`: the finite set `F` witnesses the covering property for `S`;
* `StationaryCoveringIn.exists_tail`: one finite set works for all end segments of a stationary
  set;
* `StationaryCoveringIn.exists_often`: some countable ordinal belongs to infinitely many of the
  members of an infinite sequence of nonempty traces.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Finite subsets -/

section Finite

variable {O A B x : ZFSet.{u}}

/-- A finite subset of `O` is a member of the set of all finite subsets. -/
alias fin_of_subset := mem_finSubsetsIn_of_finite

theorem fin_sep (hO : O ∈ M) (hA : A ∈ finSubsetsIn M O) (p : ZFSet.{u} → Prop) :
    ZFSet.sep p A ∈ finSubsetsIn M O :=
  mem_finSubsetsIn_of_finite hO ((finite_of_mem_finSubsetsIn hO hA).subset fun _ hx ↦
    (ZFSet.mem_sep.mp hx).1)
      fun _ hx ↦ subset_of_mem_finSubsetsIn hO hA (ZFSet.mem_sep.mp hx).1

end Finite

/-! ### Traces in the model -/

/-- The set `W` hits `γ`. -/
def Strikes (e h : ZFSet.{u}) (W : Set ZFSet.{u}) (γ : ZFSet.{u}) : Prop :=
  Hits (· ∈ ·) (idx e) (fun γ n ↦ ZFSet.pair γ (zfNat n) ∈ h) W γ

/-- The set `W` is a trace. -/
def Trace (O e h : ZFSet.{u}) (W : Set ZFSet.{u}) : Prop :=
  IsTrace {x | x ∈ O} (· ∈ ·) (idx e) (fun γ n ↦ ZFSet.pair γ (zfNat n) ∈ h) W

/-- The covering relation, expressed by certificates in the model. -/
def CovIn (M : Set ZFSet.{u}) [TransitiveModel M] (O e h F T β : ZFSet.{u}) : Prop :=
  ∃ K ∈ finSubsetsIn M O, Certifies M ZFSet.omega O e h F T β K

/-- The finite set `F` witnesses the covering property for `S`. -/
def Works (M : Set ZFSet.{u}) [TransitiveModel M] (e h S F : ZFSet.{u}) : Prop :=
  ∀ β ∈ aleph1In M, ∃ T ∈ finSubsetsIn M (aleph1In M), T ⊆ S ∧ CovIn M (aleph1In M) e h F T β

section Definable

variable {e h : ZFSet.{u}}

theorem definable_covIn (he : e ∈ M) (hh : h ∈ M) :
    Definable3 M (fun F T β ↦ CovIn M (aleph1In M) e h F T β) := by
  have hF := finSubsetsIn_mem (aleph1In_mem (M := M))
  unfold CovIn Certifies HitsAt
  zfdef

theorem definable_works (he : e ∈ M) (hh : h ∈ M) : Definable2 M (Works M e h) := by
  have hF := finSubsetsIn_mem (aleph1In_mem (M := M))
  have hc := definable_covIn he hh
  unfold Works
  zfdef [hc]

variable {O F T β : ZFSet.{u}}

theorem covIn_iff (hi : IsIndexing O e) (hO : O ∈ M) (hT : T ⊆ O) (hβ : β ∈ O) :
    CovIn M O e h F T β ↔ CoversBy O e h F T β := (coversBy_iff_exists hi hO hT hβ).symm

end Definable

section Property

variable {e h S F : ZFSet.{u}}

theorem Works.covers (hi : IsIndexing (aleph1In M) e) (hw : Works M e h S F) {β : ZFSet.{u}}
    (hβ : β ∈ aleph1In M) : ∃ T ∈ finSubsetsIn M (aleph1In M), T ⊆ S ∧
      CoversBy (aleph1In M) e h F T β := by
  obtain ⟨T, hT, hTS, hc⟩ := hw β hβ
  exact ⟨T, hT, hTS, (covIn_iff hi aleph1In_mem (subset_of_mem_finSubsetsIn aleph1In_mem hT) hβ).mp
    hc⟩

theorem works_iff (hi : IsIndexing (aleph1In M) e) : Works M e h S F ↔ ∀ β ∈ aleph1In M,
    ∃ T ∈ finSubsetsIn M (aleph1In M), T ⊆ S ∧ CoversBy (aleph1In M) e h F T β := by
  refine ⟨fun h _ ↦ h.covers hi, fun h β hβ ↦ ?_⟩
  obtain ⟨T, hT, hTS, hc⟩ := h β hβ
  exact ⟨T, hT, hTS, (covIn_iff hi aleph1In_mem (subset_of_mem_finSubsetsIn aleph1In_mem hT) hβ).mpr
    hc⟩

theorem StationaryCoveringIn.exists_works (hc : StationaryCoveringIn M e h)
    (hi : IsIndexing (aleph1In M) e) (hSM : S ∈ M) (hS : IsStationaryIn M S) :
    ∃ F ∈ finSubsetsIn M (aleph1In M), Works M e h S F :=
  let ⟨F, h1, h2⟩ := hc S hSM hS; ⟨F, h1, (works_iff hi).mpr h2⟩

/-- A trace which contains `β` meets `F`, or strikes a member of the covering set. -/
theorem coversBy_apply {O T β : ZFSet.{u}} {W : Set ZFSet.{u}} (hc : CoversBy O e h F T β)
    (hW : Trace O e h W) (hβ : β ∈ W) : (∃ η ∈ F, η ∈ W) ∨ ∃ γ ∈ T, Strikes e h W γ :=
  hc W hW hβ

/-- Finitely many countable ordinals are covered by one finite subset. -/
theorem Works.exists_finite (hi : IsIndexing (aleph1In M) e) (hw : Works M e h S F)
    {K : ZFSet.{u}} (hK : K ∈ finSubsetsIn M (aleph1In M)) :
    ∃ G ∈ finSubsetsIn M (aleph1In M), G ⊆ S ∧ ∀ η ∈ K, CoversBy (aleph1In M) e h F G η := by
  have hO := aleph1In_mem (M := M)
  have hKf := finite_of_mem_finSubsetsIn hO hK
  have hw' (β : ZFSet.{u}) (hβ : β ∈ aleph1In M) := hw.covers hi hβ
  choose! T hT hTS hTc using hw'
  obtain ⟨G, hG, hGm⟩ := exists_mem_finSubsetsIn hO (hKf.biUnion fun η hη ↦
    finite_of_mem_finSubsetsIn hO (hT η (subset_of_mem_finSubsetsIn hO hK hη))) fun x hx ↦ by
      obtain ⟨η, hη, hx⟩ := Set.mem_iUnion₂.mp hx
      exact subset_of_mem_finSubsetsIn hO (hT η (subset_of_mem_finSubsetsIn hO hK hη)) hx
  refine ⟨G, hG, fun x hx ↦ ?_, fun η hη ↦ ?_⟩
  · obtain ⟨η, hη, hx⟩ := Set.mem_iUnion₂.mp ((hGm x).mp hx)
    exact hTS η (subset_of_mem_finSubsetsIn hO hK hη) hx
  · exact Covers.mono (hTc η (subset_of_mem_finSubsetsIn hO hK hη)) subset_rfl
      fun x hx ↦ (hGm x).mpr (Set.mem_iUnion₂.mpr ⟨η, hη, hx⟩)

/-- One finite set works for all end segments of a stationary set. -/
theorem StationaryCoveringIn.exists_tail (hc : StationaryCoveringIn M e h)
    (hi : IsIndexing (aleph1In M) e) (he : e ∈ M) (hh : h ∈ M) (hSM : S ∈ M)
    (hS : IsStationaryIn M S) : ∃ F ∈ finSubsetsIn M (aleph1In M), ∀ α ∈ aleph1In M,
      Works M e h (ZFSet.sep (fun δ ↦ α ∈ δ) S) F := by
  have hO := aleph1In_mem (M := M)
  have hFM := finSubsetsIn_mem hO
  obtain ⟨F₀, hF₀, hw₀⟩ := hc.exists_works hi hSM hS
  have hF₀M := mem_of_mem_finSubsetsIn hO hF₀
  have hcv := definable_covIn he hh
  have hSα {α : ZFSet.{u}} (hα : α ∈ aleph1In M) : ZFSet.sep (fun δ ↦ α ∈ δ) S ∈ M := by
    have := trans hO hα
    exact sep_mem_of_definable (by zfdef) hSM
  obtain ⟨G, hG, hs⟩ := hS.press_finite hSM (R := fun K γ ↦
    ∃ F ∈ finSubsetsIn M (aleph1In M), (∀ β ∈ aleph1In M, ∃ T ∈ finSubsetsIn M (aleph1In M),
      (∀ x ∈ T, x ∈ S ∧ γ ∈ x) ∧ CovIn M (aleph1In M) e h F T β) ∧
      ∃ G ∈ finSubsetsIn M (aleph1In M), (∀ x ∈ G, x ∈ S ∧ (x ∈ γ → x ∈ K)) ∧
        ∀ η ∈ F, CovIn M (aleph1In M) e h F₀ G η) (by zfdef [hcv]) fun γ hγ ↦ by
      have hγ1 := hS.1 hγ
      obtain ⟨F, hF, hw⟩ := hc.exists_works hi (hSα hγ1) (hS.above hγ1)
      obtain ⟨G, hG, hGS, hGc⟩ := hw₀.exists_finite hi hF
      refine ⟨_, fin_sep hO hG (· ∈ γ), fun x hx ↦ (ZFSet.mem_sep.mp hx).2, F, hF,
        fun β hβ ↦ ?_, G, hG, fun x hx ↦ ⟨hGS hx, fun h ↦ ZFSet.mem_sep.mpr ⟨hx, h⟩⟩,
        fun η hη ↦ (covIn_iff hi hO (subset_of_mem_finSubsetsIn hO hG)
        (subset_of_mem_finSubsetsIn hO hF hη)).mpr (hGc η hη)⟩
      obtain ⟨T, hT, hTS, h1⟩ := hw β hβ
      exact ⟨T, hT, fun x hx ↦ ZFSet.mem_sep.mp (hTS hx), h1⟩
  refine ⟨F₀ ∪ G, union_mem_finSubsetsIn hO hF₀ hG, fun α hα ↦ (works_iff hi).mpr fun β hβ ↦ ?_⟩
  obtain ⟨h1, h2⟩ := isClubIn_above hα
  obtain ⟨γ, hγ, hγC⟩ := hs.2 _ h1 h2
  obtain ⟨-, hαγ⟩ := ZFSet.mem_sep.mp hγC
  obtain ⟨hγS, F, hF, hFw, G', hG', hGG, hGc⟩ := ZFSet.mem_sep.mp hγ
  have hγ1 := hS.1 hγS
  obtain ⟨T, hT, hTS, hTc⟩ := hFw β hβ
  have hTc := (covIn_iff hi hO (subset_of_mem_finSubsetsIn hO hT) hβ).mp hTc
  refine ⟨T ∪ ZFSet.sep (· ∉ γ) G', union_mem_finSubsetsIn hO hT (fin_sep hO hG' _), fun x hx ↦ ?_,
    fun W hW hβW ↦ ?_⟩
  · rcases ZFSet.mem_union.mp hx with hx | hx
    · obtain ⟨h3, h4⟩ := hTS x hx
      exact ZFSet.mem_sep.mpr ⟨h3, mem_aleph1In_trans (hS.1 h3) hαγ h4⟩
    · obtain ⟨hx, hxγ⟩ := ZFSet.mem_sep.mp hx
      have hxS := (hGG x hx).1
      refine ZFSet.mem_sep.mpr ⟨hxS, ?_⟩
      rcases lt_trichotomy_aleph1 (hS.1 hxS) hγ1 with h | h | h
      · exact (hxγ h).elim
      · exact h ▸ hαγ
      · exact mem_aleph1In_trans (hS.1 hxS) hαγ h
  rcases coversBy_apply hTc hW hβW with ⟨η, hη, hηW⟩ | ⟨ζ, hζ, hh⟩
  · rcases coversBy_apply
      ((covIn_iff hi hO (subset_of_mem_finSubsetsIn hO hG')
      (subset_of_mem_finSubsetsIn hO hF hη)).mp
      (hGc η hη)) hW hηW with ⟨ζ, hζ, hζW⟩ | ⟨ζ, hζ, hh⟩
    · exact .inl ⟨ζ, ZFSet.mem_union.mpr (.inl hζ), hζW⟩
    · by_cases h : ζ ∈ γ
      · exact .inl ⟨ζ, ZFSet.mem_union.mpr (.inr ((hGG ζ hζ).2 h)),
          hW.mem_of_hits ζ (subset_of_mem_finSubsetsIn hO hG' hζ) hh⟩
      · exact .inr ⟨ζ, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hζ, h⟩)), hh⟩
  · exact .inr ⟨ζ, ZFSet.mem_union.mpr (.inl hζ), hh⟩

theorem isStationaryIn_aleph1 : IsStationaryIn M (aleph1In M) := ⟨fun _ h ↦ h, fun C _ hCc ↦ by
  obtain ⟨β, hβ, -⟩ := hCc.2.1 ∅ zero_mem_aleph1
  exact ⟨β, hCc.1 hβ, hβ⟩⟩

/-- If every stationary set can be completed by finitely many ordinals to meet each
row of an infinite sequence, some ordinal belongs to infinitely many rows. -/
theorem exists_often_of_cover {D V : ZFSet.{u}} (hD : D ∈ M) (hDω : D ⊆ ZFSet.omega)
    (hDi : {j | j ∈ D}.Infinite) (hV : V ∈ M)
    (hc : ∀ S ∈ M, IsStationaryIn M S → ∃ F ∈ finSubsetsIn M (aleph1In M),
      ∀ j ∈ D, (∃ η ∈ F, ZFSet.pair j η ∈ V) ∨ ∃ γ ∈ S, ZFSet.pair j γ ∈ V) :
    ∃ β ∈ aleph1In M, {j | j ∈ D ∧ ZFSet.pair j β ∈ V}.Infinite := by
  have hO := aleph1In_mem (M := M)
  have hw := omega_mem (M := M)
  by_contra! hno
  have hfin {β : ZFSet.{u}} (hβ : β ∈ aleph1In M) : {j | j ∈ D ∧ ZFSet.pair j β ∈ V}.Finite :=
    hno β hβ
  have hFω := finSubsetsIn_mem hw
  obtain ⟨E, hE, hs⟩ := (isStationaryIn_aleph1 (M := M)).press_countable hO
    (I := finSubsetsIn M ZFSet.omega) (R := fun E β ↦ ∀ j ∈ D, ZFSet.pair j β ∈ V → j ∈ E) hFω
    (hasInjectionIn_finSubsetsIn hw hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega) (by zfdef) fun β hβ ↦ by
        obtain ⟨E, h1, h2⟩ := exists_mem_finSubsetsIn hw (hfin hβ) fun j hj ↦ hDω hj.1
        exact ⟨E, h1, fun j hj hp ↦ (h2 j).mpr ⟨hj, hp⟩⟩
  have hEM := trans hFω hE
  obtain ⟨F, hF, hFw⟩ := hc _ (sep_mem_of_definable (by zfdef) hO) hs
  obtain ⟨j, hj, hjn⟩ := (hDi.sdiff (((finite_of_mem_finSubsetsIn hO hF).biUnion fun η hη ↦
    hfin (subset_of_mem_finSubsetsIn hO hF hη)).union (finite_of_mem_finSubsetsIn hw hE))).nonempty
  rcases hFw j hj with ⟨η, hη, hηW⟩ | ⟨γ, hγ, hh⟩
  · exact hjn (.inl (Set.mem_iUnion₂.mpr ⟨η, hη, hj, hηW⟩))
  exact hjn (.inr ((ZFSet.mem_sep.mp hγ).2 j hj hh))

/-- Among infinitely many nonempty traces, some countable ordinal belongs to infinitely many. -/
theorem StationaryCoveringIn.exists_often (hc : StationaryCoveringIn M e h)
    (hi : IsIndexing (aleph1In M) e) {D V : ZFSet.{u}} (hD : D ∈ M) (hDω : D ⊆ ZFSet.omega)
    (hDi : {j | j ∈ D}.Infinite) (hV : V ∈ M)
    (ht : ∀ j ∈ D, Trace (aleph1In M) e h {x | ZFSet.pair j x ∈ V})
    (hn : ∀ j ∈ D, ∃ β, ZFSet.pair j β ∈ V) :
    ∃ β ∈ aleph1In M, {j | j ∈ D ∧ ZFSet.pair j β ∈ V}.Infinite := by
  refine exists_often_of_cover hD hDω hDi hV fun S hS hs ↦ ?_
  obtain ⟨F, hF, hFw⟩ := hc.exists_works hi hS hs
  refine ⟨F, hF, fun j hj ↦ ?_⟩
  obtain ⟨β, hβ⟩ := hn j hj
  obtain ⟨T, hT, hTS, hTc⟩ := hFw.covers hi ((ht j hj).subset hβ)
  exact (coversBy_apply hTc (ht j hj) hβ).imp_right fun ⟨γ, hγ, hh⟩ ↦
    ⟨γ, hTS hγ, (ht j hj).mem_of_hits γ (hs.1 (hTS hγ)) hh⟩

end Property

end TopologyByExample.IndependentSplitting
