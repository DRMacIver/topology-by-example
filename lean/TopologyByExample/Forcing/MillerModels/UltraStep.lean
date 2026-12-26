/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.UltraName
import TopologyByExample.Forcing.PPoint.LimitDense
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.Iteration.Splice
import all TopologyByExample.Forcing.PartitionForcing.Approx
import all TopologyByExample.Forcing.ProperPreservation.Approx

/-!
# One step in the construction of a named relation at a limit stage

Let `Z` be a name for a relation which is narrow on a member of the ultrafilter `U` and which
approximates a function below a condition `s`, relative to a stage `k` of an iteration. For each
number `j` there are, in the extension at stage `k`, better approximations relative to a later
stage `l`, which agree with `Z` as long as the width is not above `j`.

The construction is that of `TopologyByExample.Forcing.ProperPreservation.Step`, for relations
which are narrow only modulo `U`. The approximations are covered only for unboundedly many `j`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UltraLaver

open TransitiveModel PPointLimit PartitionForcing ProperPreservation

section Relations

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Below `s`, the slalom named by `Z'` approximates at stage `l`, and where the width is not
above `j` the values lie in the old slalom, whose name there contains `Z'`. -/
@[expose] def UNCand (U : ZFSet.{u}) (R Q : ForcingPoset V)
    (D ρ X B l s Z j q Z' : ZFSet.{u}) : Prop :=
  Q.Le q s ∧ NamedMod U R X ρ B Z' ∧ AppName Q X D l q Z' ∧ ∀ n ∈ ZFSet.omega.{u}, ¬ Thr ρ j n →
    HitName Q X D q Z n ∧ ∀ v ∈ R.P, ∀ x ∈ X, ZFSet.pair n (ZFSet.pair v x) ∈ Z' →
      ZFSet.pair n (ZFSet.pair v x) ∈ Z

/-- The condition `t` is the projection of a candidate of index `j` covered by `T`. -/
@[expose] def UNMeet (U : ZFSet.{u}) (R Q : ForcingPoset V)
    (D ρ X B k l s Z T j t : ZFSet.{u}) : Prop :=
  ∃ q ∈ Q.P, ∃ Z' ∈ names R X, (Q.Le t (restrict q k) ∧ Q.Le q t) ∧
    UNCand U R Q D ρ X B l s Z j q Z' ∧ NBig Q ρ X T j Z' t

/-- Candidates of all indices are met densely below `t`. -/
@[expose] def UNGood (U : ZFSet.{u}) (R Q : ForcingPoset V)
    (D ρ X B k l s Z T t : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega.{u}, ∀ v ∈ Q.P, v = restrict v k → Q.Le v t →
    ∃ u ∈ Q.P, u = restrict u k ∧ Q.Le u v ∧ ∃ i ∈ ZFSet.omega.{u}, j ⊆ i ∧
      UNMeet U R Q D ρ X B k l s Z T i u

/-- Some name for a slalom of width `σ` is good at `t`. -/
@[expose] def UNFound (U : ZFSet.{u}) (R Q : ForcingPoset V)
    (D ρ σ X B k l s Z t : ZFSet.{u}) : Prop :=
  ∃ T ∈ names R X, SmallMod U R X σ T ∧ UNGood U R Q D ρ X B k l s Z T t

/-- The operations for finding conditions and names inside a submodel. -/
structure UNClosed (U N : ZFSet.{u}) (R Q : ForcingPoset V) (β D ρ σ X B : ZFSet.{u}) : Prop where
  first : ClosedSections N Q.P [β, β, Q.P, names R X] fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    (UNFound U R Q D ρ σ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ UNFound U R Q D ρ σ X B (ν 1) (ν 2) (ν 3) (ν 4) u)
  slalom : ClosedSections N (names R X) [β, β, Q.P, names R X, Q.P] fun ν ↦
    SmallMod U R X σ (ν 0) ∧ UNGood U R Q D ρ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) (ν 5)
  second : ClosedSections N Q.P [β, β, Q.P, names R X, names R X, ZFSet.omega, Q.P] fun ν ↦
    ν 0 = restrict (ν 0) (ν 1) ∧ ((¬ ∃ v ∈ Q.P, Q.Le v (ν 0) ∧ Q.Le v (ν 7)) ∨
      ∃ i ∈ ZFSet.omega.{u}, ν 6 ⊆ i ∧
        UNMeet U R Q D ρ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) i (ν 0))
  pair : ClosedSections N (ZFSet.prod Q.P (names R X))
    [β, β, Q.P, names R X, names R X, ZFSet.omega, Q.P] fun ν ↦
    ∃ q ∈ Q.P, ∃ Z' ∈ names R X, ν 0 = ZFSet.pair q Z' ∧
      (Q.Le (ν 7) (restrict q (ν 1)) ∧ Q.Le q (ν 7)) ∧ ∃ i ∈ ZFSet.omega.{u}, ν 6 ⊆ i ∧
      UNCand U R Q D ρ X B (ν 2) (ν 3) (ν 4) i q Z' ∧ NBig Q ρ X (ν 5) i Z' (ν 7)

variable {R Q : ForcingPoset V} {U X B Z Z' T ρ σ D β : ZFSet.{u}}

private theorem closed_first (hU : U ∈ V) (hβ : β ∈ V) (hX : X ∈ V) (hD : D ∈ V)
    (hB : B ∈ V) (hρ : ρ ∈ V) (hσ : σ ∈ V) :
    ∃ T ∈ V, ∀ θ N, Model V θ N → T ∈ N →
      ClosedSections N Q.P [β, β, Q.P, names R X] fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
        (UNFound U R Q D ρ σ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
          Q.Le u (ν 0) → ¬ UNFound U R Q D ρ σ X B (ν 1) (ν 2) (ν 3) (ν 4) u) := by
  have hP := Q.P_mem
  have hRP := R.P_mem
  have hY : names R X ∈ V := names_mem hX
  have hω := omega_mem (M := V)
  have hle := definable_le Q
  have hh := definable_hitName (Q := Q) hX hD
  have ha := definable_appName (Q := Q) hX hD
  have ht := definable_thr hρ
  have hs := definable_namedMod (R := R) hU hX hρ hB
  have hs' := definable_smallMod (R := R) hU hX hσ
  exact code_sections (V := V)
    (domains := [β, β, Q.P, names R X]) hP
    (by simp [hβ, hP, hY]) (R := fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    (UNFound U R Q D ρ σ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ UNFound U R Q D ρ σ X B (ν 1) (ν 2) (ν 3) (ν 4) u))
    (by unfold UNFound UNGood UNMeet UNCand NBig ProperPreservation.Covers
        zfdef [hle, hh, ha, ht, hs, hs'])

private theorem closed_slalom (hU : U ∈ V) (hβ : β ∈ V) (hX : X ∈ V) (hD : D ∈ V)
    (hB : B ∈ V) (hρ : ρ ∈ V) (hσ : σ ∈ V) :
    ∃ T ∈ V, ∀ θ N, Model V θ N → T ∈ N →
      ClosedSections N (names R X) [β, β, Q.P, names R X, Q.P] fun ν ↦
        SmallMod U R X σ (ν 0) ∧ UNGood U R Q D ρ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) (ν 5) := by
  have hP := Q.P_mem
  have hRP := R.P_mem
  have hY : names R X ∈ V := names_mem hX
  have hω := omega_mem (M := V)
  have hle := definable_le Q
  have hh := definable_hitName (Q := Q) hX hD
  have ha := definable_appName (Q := Q) hX hD
  have ht := definable_thr hρ
  have hs := definable_namedMod (R := R) hU hX hρ hB
  have hs' := definable_smallMod (R := R) hU hX hσ
  exact code_sections (V := V)
    (domains := [β, β, Q.P, names R X, Q.P]) hY
    (by simp [hβ, hP, hY]) (R := fun ν ↦ SmallMod U R X σ (ν 0) ∧
    UNGood U R Q D ρ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 0) (ν 5))
    (by unfold UNGood UNMeet UNCand NBig ProperPreservation.Covers
        zfdef [hle, hh, ha, ht, hs, hs'])

private theorem closed_second (hU : U ∈ V) (hβ : β ∈ V) (hX : X ∈ V) (hD : D ∈ V)
    (hB : B ∈ V) (hρ : ρ ∈ V) (hσ : σ ∈ V) :
    ∃ T ∈ V, ∀ θ N, Model V θ N → T ∈ N →
      ClosedSections N Q.P [β, β, Q.P, names R X, names R X, ZFSet.omega, Q.P] fun ν ↦
        ν 0 = restrict (ν 0) (ν 1) ∧ ((¬ ∃ v ∈ Q.P, Q.Le v (ν 0) ∧ Q.Le v (ν 7)) ∨
          ∃ i ∈ ZFSet.omega.{u}, ν 6 ⊆ i ∧
            UNMeet U R Q D ρ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) i (ν 0)) := by
  have hP := Q.P_mem
  have hRP := R.P_mem
  have hY : names R X ∈ V := names_mem hX
  have hω := omega_mem (M := V)
  have hle := definable_le Q
  have hh := definable_hitName (Q := Q) hX hD
  have ha := definable_appName (Q := Q) hX hD
  have ht := definable_thr hρ
  have hs := definable_namedMod (R := R) hU hX hρ hB
  have hs' := definable_smallMod (R := R) hU hX hσ
  exact code_sections (V := V)
    (domains := [β, β, Q.P, names R X, names R X, ZFSet.omega, Q.P]) hP
    (by simp [hβ, hP, hY, hω]) (R := fun ν ↦
    ν 0 = restrict (ν 0) (ν 1) ∧ ((¬ ∃ v ∈ Q.P, Q.Le v (ν 0) ∧ Q.Le v (ν 7)) ∨
      ∃ i ∈ ZFSet.omega.{u}, ν 6 ⊆ i ∧
        UNMeet U R Q D ρ X B (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) i (ν 0)))
    (by unfold UNMeet UNCand NBig ProperPreservation.Covers
        zfdef [hle, hh, ha, ht, hs, hs'])

private theorem closed_pair (hU : U ∈ V) (hβ : β ∈ V) (hX : X ∈ V) (hD : D ∈ V)
    (hB : B ∈ V) (hρ : ρ ∈ V) (hσ : σ ∈ V) :
    ∃ T ∈ V, ∀ θ N, Model V θ N → T ∈ N →
      ClosedSections N (ZFSet.prod Q.P (names R X))
        [β, β, Q.P, names R X, names R X, ZFSet.omega, Q.P] fun ν ↦
        ∃ q ∈ Q.P, ∃ Z' ∈ names R X, ν 0 = ZFSet.pair q Z' ∧
          (Q.Le (ν 7) (restrict q (ν 1)) ∧ Q.Le q (ν 7)) ∧ ∃ i ∈ ZFSet.omega.{u}, ν 6 ⊆ i ∧
          UNCand U R Q D ρ X B (ν 2) (ν 3) (ν 4) i q Z' ∧ NBig Q ρ X (ν 5) i Z' (ν 7) := by
  have hP := Q.P_mem
  have hRP := R.P_mem
  have hY : names R X ∈ V := names_mem hX
  have hω := omega_mem (M := V)
  have hle := definable_le Q
  have hh := definable_hitName (Q := Q) hX hD
  have ha := definable_appName (Q := Q) hX hD
  have ht := definable_thr hρ
  have hs := definable_namedMod (R := R) hU hX hρ hB
  have hs' := definable_smallMod (R := R) hU hX hσ
  exact code_sections (V := V)
    (domains := [β, β, Q.P, names R X, names R X, ZFSet.omega, Q.P]) (prod_mem hP hY)
    (by simp [hβ, hP, hY, hω]) (R := fun ν ↦
    ∃ q ∈ Q.P, ∃ Z' ∈ names R X, ν 0 = ZFSet.pair q Z' ∧
      (Q.Le (ν 7) (restrict q (ν 1)) ∧ Q.Le q (ν 7)) ∧ ∃ i ∈ ZFSet.omega.{u}, ν 6 ⊆ i ∧
      UNCand U R Q D ρ X B (ν 2) (ν 3) (ν 4) i q Z' ∧ NBig Q ρ X (ν 5) i Z' (ν 7))
    (by unfold UNCand NBig ProperPreservation.Covers
        zfdef [hle, hh, ha, ht, hs, hs'])

/-- A single parameter makes all operations available. -/
theorem exists_unclosed (hU : U ∈ V) (hβ : β ∈ V) (hX : X ∈ V) (hD : D ∈ V)
    (hB : B ∈ V) (hρ : ρ ∈ V) (hσ : σ ∈ V) :
    ∃ T ∈ V, ∀ θ N, Model V θ N → T ∈ N → UNClosed U N R Q β D ρ σ X B := by
  obtain ⟨T₁, h₁, hT₁⟩ := closed_first (R := R) (Q := Q) hU hβ hX hD hB hρ hσ
  obtain ⟨T₂, h₂, hT₂⟩ := closed_slalom (R := R) (Q := Q) hU hβ hX hD hB hρ hσ
  obtain ⟨T₃, h₃, hT₃⟩ := closed_second (R := R) (Q := Q) hU hβ hX hD hB hρ hσ
  obtain ⟨T₄, h₄, hT₄⟩ := closed_pair (R := R) (Q := Q) hU hβ hX hD hB hρ hσ
  refine ⟨_, TransitiveModel.pair_mem h₁
    (TransitiveModel.pair_mem h₂ (TransitiveModel.pair_mem h₃ h₄)), fun θ N hm hN ↦ ?_⟩
  obtain ⟨n₁, hN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  obtain ⟨n₂, hN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  obtain ⟨n₃, n₄⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  exact ⟨hT₁ θ N hm n₁, hT₂ θ N hm n₂, hT₃ θ N hm n₃, hT₄ θ N hm n₄⟩

/-- Use one name where the width is above `j` and the other elsewhere. -/
private theorem exists_mixture {j Z₁ Z₂ : ZFSet.{u}}
    (hu : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U) (hX : X ∈ V) (hρ : ρ ∈ V) (hj : j ∈ V)
    (h₁ : NamedMod U R X ρ B Z₁) (h₂ : NamedMod U R X ρ B Z₂) :
    ∃ Z, NamedMod U R X ρ B Z ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ a,
      (Thr ρ j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₁)) ∧
      (¬ Thr ρ j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₂)) := by
  have hm₁ := h₁.1.mem
  have hm₂ := h₂.1.mem
  obtain ⟨A₁, hA₁, hn₁⟩ := h₁.1
  obtain ⟨A₂, hA₂, hn₂⟩ := h₂.1
  have ht := definable_thr hρ
  let E n a := (Thr ρ j n ∧ ZFSet.pair n a ∈ Z₁) ∨ (¬ Thr ρ j n ∧ ZFSet.pair n a ∈ Z₂)
  let Z := ZFSet.pairSep E ZFSet.omega (ZFSet.prod R.P X)
  have hZ : Z ∈ V := pairSep_mem (by unfold E; zfdef [ht]) omega_mem (prod_mem R.P_mem hX)
  have hi {n a} : ZFSet.pair n a ∈ Z ↔ E n a := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact h
    · intro h
      have := ZFSet.pair_mem_prod.mp (h.elim (fun h ↦ h₁.1.sub h.2) fun h ↦ h₂.1.sub h.2)
      exact ZFSet.mem_pairSep.mpr ⟨_, this.1, _, this.2, rfl, h⟩
  have key : ∀ n ∈ ZFSet.omega.{u}, ∀ a,
      (Thr ρ j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₁)) ∧
      (¬ Thr ρ j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₂)) := fun n _ x ↦
    ⟨fun h ↦ hi.trans ⟨fun h' ↦ h'.elim (·.2) fun h' ↦ (h'.1 h).elim, fun h' ↦ .inl ⟨h, h'⟩⟩,
      fun h ↦ hi.trans ⟨fun h' ↦ h'.elim (fun h' ↦ (h h'.1).elim) (·.2), fun h' ↦ .inr ⟨h, h'⟩⟩⟩
  refine ⟨Z, ⟨⟨_, hu _ hA₁ _ hA₂, hZ, fun z hz ↦ ?_, fun n hn v hv ↦ ?_⟩,
    fun n hn w hw x hx h ↦ ?_⟩, key⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · by_cases h : Thr ρ j n
    · obtain ⟨w, hw, hwv, y, hy, hA, hr⟩ := hn₁.dec n hn v hv
      exact ⟨w, hw, hwv, y, hy, fun hnA ↦ hA (ZFSet.mem_inter.mp hnA).1,
        fun r hr' hrw u hu x hx hZ ↦
        hr r hr' hrw u hu x hx (((key n hn _).1 h).mp hZ)⟩
    · obtain ⟨w, hw, hwv, y, hy, hA, hr⟩ := hn₂.dec n hn v hv
      exact ⟨w, hw, hwv, y, hy, fun hnA ↦ hA (ZFSet.mem_inter.mp hnA).2,
        fun r hr' hrw u hu x hx hZ ↦
        hr r hr' hrw u hu x hx (((key n hn _).2 h).mp hZ)⟩
  · exact (hi.mp h).elim (fun h ↦ h₁.2 n hn w hw x hx h.2) fun h ↦ h₂.2 n hn w hw x hx h.2

end Relations

/-- The Laver property modulo `U` of the extension at stage `k` over the extension at the earlier
stage `d`. -/
@[expose] def BetweenMod {M : CTM.{u}} {κ : ZFSet.{u}} (U : ZFSet.{u}) (S : CSIterSpec M κ)
    {d k : ZFSet.{u}} (hd : d ∈ insert κ κ) (hk : k ∈ insert κ κ) (hdk : d ⊆ k) : Prop :=
  ∀ K (hK : IsGeneric (P S hk) K), LocalizesMod U M.carrier
    (M.extend _ (csIter_generic_restrict S hd hk hdk hK)).carrier (M.extend _ hK).carrier

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {U β d k l s p q t v X D B Z Z' T j ρ σ : ZFSet.{u}} {hβ : β ∈ insert κ κ}
  {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ} {hd : d ∈ insert κ κ} {G : Set ZFSet.{u}}
  {c : ℕ → ℕ}

/-- If the extension at stage `k` has the property over that at stage `d`, there are named
approximations of any width. -/
theorem BetweenMod.exists_app (hU : U ∈ M.carrier) (hdk : d ⊆ k) (hb : k ⊆ β)
    (hD : Table (P S hβ) p X D)
    (hB : Small (P S hd) X (FinIn M.carrier) B) (hDB : Bounded (P S hβ) D B)
    (hs : (P S hβ).Le s p) (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G)
    (hL : BetweenMod U S hd hk hdk) {c : ℕ → ℕ} (hc : Width M.carrier c ρ) (hcg : Grows c)
    (h1 : ∀ n, 1 ≤ c n) :
    ∃ r, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ ∃ Z, NamedMod U (P S hd) X ρ B Z ∧
      AppName (P S hβ) X D k r Z := by
  have hX := hD.set
  let H := {p | p ∈ (P S hd).P ∧ p ∈ G}
  have hH : IsGeneric (P S hd) H := csIter_generic_restrict S hd hk hdk hG
  have hBH {n x} : Reads H B n x ↔ Reads G B n x := reads_restrict hB.sub
  obtain ⟨f, hf, hfun, h⟩ := exists_run hb hD hs hG hg
  have hent {m n : ℕ} {q x} (hqG : restrict q k ∈ G)
      (hx : ZFSet.pair q (ZFSet.pair (zfNat n) x) ∈ D) : Reads G B (zfNat n) x := by
    obtain ⟨v, -, hvB, hqv⟩ := hDB _ _ _ hx
    have hvd := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hB.sub hvB)).2).1
    have hvk := (lift_le hk hdk (.refl hvd)).mem_left
    exact ⟨v, hG.upward hqG hvk (proj_le hk hqv hvk), hvB⟩
  have hfB : f ⊆ read H X B := fun z hz ↦ by
    obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨q, -, hqG, hh⟩ := h (n+1)
    obtain ⟨x', hx', hq⟩ := hh n (by omega)
    obtain rfl := (isFunction_of_isFunc hfun).2 _ _ _ hz hx'
    exact (mem_read hB.sub).mpr (hBH.mpr (hent (m := n) hqG hq))
  obtain ⟨T, hT, hfT⟩ := hL G hG c ρ hc hcg h1 X hX _ (read_mem hH hX hB.mem) read_sub
    (hB.finite hX hH) f hf hfun hfB
  obtain ⟨Z₀, hZ₀, hZT⟩ := exists_slimMod hU hc hX hH hT
  obtain ⟨Z, hZ, hZZ⟩ := exists_namedMod hZ₀ hX hB.mem hH
  have hread {n x} (hx : ZFSet.pair n x ∈ f) : Reads G Z n x :=
    (reads_restrict hZ.1.sub).mp (hZZ n x ((hZT n x).mpr (hfT hx))
      ((mem_read hB.sub).mp (hfB hx)))
  obtain ⟨r, hr, hrG, ha⟩ := exists_appName_of_generic hb hX hD.mem hZ.1.mem hs.mem_left hG hg
    (fun m hm ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨q, hqs, hq, h⟩ := h m
      obtain ⟨w, hw, hwq, hh⟩ := exists_common hG (R := fun n v ↦ ∃ x, ZFSet.pair q
        (ZFSet.pair (zfNat n) x) ∈ D ∧ ZFSet.pair (zfNat n) (ZFSet.pair v x) ∈ Z) hq m
        (fun n hn ↦ by
          obtain ⟨x, hxf, hx⟩ := h n hn
          obtain ⟨v, hv, hvZ⟩ := hread hxf
          exact ⟨v, hv, x, hx, hvZ⟩)
      obtain ⟨-, he, hcq, hcw⟩ := csIterConcat_props S hk hβ hb hwq.mem_left hqs.mem_left hwq
      refine ⟨_, hcq.trans hqs, he.symm ▸ hw, fun n hn t ht htc ↦ ?_⟩
      obtain ⟨n, hnm, rfl⟩ := mem_zfNat_nat_iff.mp hn
      obtain ⟨v, hv, ⟨x, hx, hvZ⟩, hwv⟩ := hh n hnm
      have hwv' := lift_le hβ hb hwv
      exact ⟨t, ht, .refl ht, x, (hD.sub _ _ _ hx).2.2, hD.down _ _ _ _ hx (htc.trans hcq), v,
        hwv'.mem_right, hvZ, htc.trans (hcw.trans hwv')⟩)
  exact ⟨r, hr, hrG, Z, hZ, ha⟩

/-- Refining the projection of a candidate gives a candidate. -/
theorem UNCand.refine (hkl : k ⊆ l) (hlb : l ⊆ β)
    (h : UNCand U (P S hd) (P S hβ) D ρ X B l s Z j q Z') (hv : (P S hk).Le v (restrict q k)) :
    UNCand U (P S hd) (P S hβ) D ρ X B l s Z j (csIterConcat v k q) Z' := by
  obtain ⟨-, -, hcq, -⟩ := csIterConcat_props S hk hβ (fun _ hx ↦ hlb (hkl hx)) hv.mem_left
    h.1.mem_left hv
  exact ⟨hcq.trans h.1, h.2.1, h.2.2.1.refine hkl hlb h.1.mem_left hv, fun n hn ht ↦
    ⟨(h.2.2.2 n hn ht).1.below hcq, (h.2.2.2 n hn ht).2⟩⟩

/-- Candidates are met below a refinement of the projection. -/
theorem UNMeet.below (hkl : k ⊆ l) (hlb : l ⊆ β)
    (h : UNMeet U (P S hd) (P S hβ) D ρ X B k l s Z T j t) (hv : (P S hk).Le v t) :
    UNMeet U (P S hd) (P S hβ) D ρ X B k l s Z T j v := by
  have hkb : k ⊆ β := fun _ hx ↦ hlb (hkl hx)
  obtain ⟨q, hq, Z', hZ', ⟨htq, -⟩, hc, hb⟩ := h
  have hvq := hv.trans ((csIter_le_iff_of_mem S hk hβ hkb hv.mem_right (res_mem hk hq)).mp htq)
  obtain ⟨hcm, he, -, hcv⟩ := csIterConcat_props S hk hβ hkb hv.mem_left hq hvq
  have hv' := lift_le hβ hkb hv
  exact ⟨_, hcm, Z', hZ', ⟨he.symm ▸ .refl hv'.mem_left, hcv⟩, hc.refine hkl hlb hvq,
    fun n hn ht ↦ (hb n hn ht).below hv'⟩

/-- Candidates of every index occur in the generic extension. -/
theorem exists_uncand (hdk : d ⊆ k) (hkl : k ⊆ l) (hlb : l ⊆ β) (hD : Table (P S hβ) p X D)
    (hB : Small (P S hd) X (FinIn M.carrier) B) (hDB : Bounded (P S hβ) D B)
    (hc : Width M.carrier c ρ) (hcg : Grows c) (h1 : ∀ n, 1 ≤ c n)
    (hUM : U ∈ M.carrier) (hu : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U)
    (hL : BetweenMod U S hd hl fun _ hx ↦ hkl (hdk hx))
    (hs : (P S hβ).Le s p) (hZ : NamedMod U (P S hd) X ρ B Z) (ha : AppName (P S hβ) X D k s Z)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G) (j : ℕ) :
    ∃ q ∈ (P S hβ).P, restrict q k ∈ G ∧ ∃ Z',
      UNCand U (P S hd) (P S hβ) D ρ X B l s Z (zfNat j) q Z' := by
  have hkb : k ⊆ β := fun _ hx ↦ hlb (hkl hx)
  have hU := hUM
  have hZm := hZ.1.mem
  have hX := hD.set
  have hP := (P S hβ).P_mem
  have hRP := (P S hd).P_mem
  have hkV := csIter_mem_M S hk
  have hlV := csIter_mem_M S hl
  have hsV : s ∈ M.carrier := trans hP hs.mem_left
  have hY : names (P S hd) X ∈ M.carrier := names_mem hX
  have hjV : zfNat.{u} j ∈ M.carrier := trans omega_mem (zfNat_mem_omega j)
  obtain ⟨m, hm⟩ := hcg (j+1)
  have hthr (n) (hn : n ∈ ZFSet.omega.{u}) (h : ¬ Thr ρ (zfNat j) n) : n ∈ zfNat m := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine mem_zfNat_nat_iff.mpr ⟨n, not_le.mp fun hmn ↦ h ?_, rfl⟩
    exact (hc.thr_iff j n).mpr fun i hi ↦ hm i (hmn.trans hi)
  obtain ⟨q₁, hq₁, hqG, hhit⟩ := ha.generic hkb hX hD.mem hZm hs.mem_left hG hg (zfNat_mem_omega m)
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  have hh := definable_hitName (Q := P S hβ) hX hD.mem
  have hap := definable_appName (Q := P S hβ) hX hD.mem
  have ht := definable_thr hc.mem
  have hsd := definable_namedMod (R := P S hd) hU hX hc.mem hB.mem
  obtain ⟨t, ht, ⟨q, hq, Z', -, htq, h⟩, -⟩ := hG.meets_definable_denseBelow hqG
    (Q := fun t ↦ ∃ q ∈ (P S hβ).P, ∃ Z' ∈ names (P S hd) X, (P S hk).Le t (restrict q k) ∧
      UNCand U (P S hd) (P S hβ) D ρ X B l s Z (zfNat j) q Z')
    (by unfold UNCand; zfdef [hle, hle', hh, hap, ht, hsd]) (fun v hv hvs ↦ by
      obtain ⟨hw, he, hwq, -⟩ := csIterConcat_props S hk hβ hkb hv hq₁.mem_left hvs
      obtain ⟨K, hK, hwK⟩ := exists_generic M (P S hl) (res_mem hl hw)
      obtain ⟨r, hr, -, Z₁, hZ₁, hrZ⟩ := hL.exists_app hU _ hlb hD hB hDB
        (hwq.trans (hq₁.trans hs)) hK hwK hc hcg h1
      obtain ⟨Z', hZ', hmix⟩ := exists_mixture hu hX hc.mem hjV hZ₁ hZ
      have hrv := csIter_le_restrict S hk hβ hr
      rw [he] at hrv
      have hold (n) (hn : n ∈ ZFSet.omega.{u}) (h : ¬ Thr ρ (zfNat j) n) :
          HitName (P S hβ) X D r Z n := (hhit n (hthr n hn h)).below (hr.trans hwq)
      refine ⟨_, hrv.mem_left, hrv, r, hr.mem_left, Z', hZ'.1.mem_names hX, .refl hrv.mem_left,
        hr.trans (hwq.trans hq₁), hZ', fun i hi t htP ht ↦ ?_, fun n hn h ↦
          ⟨hold n hn h, fun v _ x _ ↦ ((hmix n hn _).2 h).mp⟩⟩
      obtain ⟨q, hq, hqr, hqt, hh⟩ := hrZ i hi t htP ht
      refine ⟨q, hq, hqr, hqt, fun n hn ↦ ?_⟩
      have hnω : n ∈ ZFSet.omega := by
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨n, -, rfl⟩ := mem_zfNat_nat_iff.mp hn
        exact zfNat_mem_omega n
      by_cases h : Thr ρ (zfNat j) n
      · exact (hh n hn).enlarge fun x ↦ ((hmix n hnω x).1 h).mpr
      · exact ((hold n hnω h).below hqr).enlarge fun x ↦ ((hmix n hnω x).2 h).mpr)
  exact ⟨q, hq, hG.upward ht htq.mem_right htq, Z', h⟩

end TopologyByExample.Forcing.UltraLaver
