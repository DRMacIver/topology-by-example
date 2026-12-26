/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeProper
public import TopologyByExample.Forcing.HitSystems.FullTests
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.TreePoset.Promise
import all TopologyByExample.Forcing.RandomGuess.CodeSouslin

/-!
# Full systems and the forcing which codes a set of ordinals

The poset which codes a set of ordinals keeps full systems of neighbourhoods. Let a family of
finite sets with late members be named. For each of the countably many nodes of a condition the
sets which are put into the family below this node have all late points as limits. So there is one
countable ordinal such that all later points are limits for all nodes of the condition. By a fusion
over a sequence of neighbourhoods which contains one inside each neighbourhood of a late point
there is a condition such that below all its long nodes some member in the given neighbourhood is
put into the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different PartitionTight
open CreatureQSet Encodable SubOstaszewski

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {Q : ForcingPoset M.carrier}
  {κ : Type*} {x : κ → ℕ → Bool} {Y : Set κ} {Z A E p : ZFSet.{u}} {i : Bool}

/-- Families with members passing all tests are settled by a fusion. -/
private theorem exists_settled (hP : IsCodes V M.carrier x Y Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) (hfu : HasFusion M.carrier Q.P)
    (hZ : Z ∈ M.carrier) (hs : IsDenseSystemIn M.carrier Z) (hf : IsFullIn M.carrier Z)
    (hA : A ∈ M.carrier) (hAs : A ⊆ finSets M.carrier) (hAi : IsKind M.carrier i A)
    (hE : SubOstaszewski.IsFamily Q A E) (hl : FarFam M.carrier Z i Q A E) (hp : p ∈ Q.P) :
    ∃ q, Q.Le q p ∧ ∃ β ∈ aleph1In M.carrier, SettledFam Z Q A E q β := by
  have hPM := Q.P_mem
  have hpM := trans hPM hp
  have hEM := hE.mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1M := aleph1In_mem (M := M.carrier)
  have hnb := definable_near hZ
  obtain ⟨O, hO, hOc⟩ := exists_comparable M.carrier
  -- the neighbourhoods and the members of the family in them
  let C := ZFSet.prod (aleph1In M.carrier) ZFSet.omega.{u}
  have hC : C ∈ M.carrier := prod_mem h1M hω
  let B := ZFSet.pairSep (fun c F ↦ ∃ y ∈ aleph1In M.carrier, ∃ m ∈ ZFSet.omega.{u},
    c = ZFSet.pair y m ∧ Near Z y m F) C A
  have hB : B ∈ M.carrier := pairSep_mem (by zfdef [hnb]) hC hA
  have hBm {y m F : ZFSet.{u}} (hy : y ∈ aleph1In M.carrier) (hm : m ∈ ZFSet.omega.{u}) :
      ZFSet.pair (ZFSet.pair y m) F ∈ B ↔ F ∈ A ∧ Near Z y m F := by
    refine TreePoset.pair_mem_sep.trans ⟨?_, fun ⟨hF, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hm⟩, hF, y, hy, m, hm, rfl, h⟩⟩
    rintro ⟨-, hF, y', -, m', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hF, h⟩
  -- the sets put into the family below a node
  let D (p s F : ZFSet.{u}) : Prop := F ∈ A ∧ ∃ r ∈ Q.P, r ⊆ p ∧
    (∀ z ∈ r, ZFSet.pair s z ∈ O) ∧ ZFSet.pair r F ∈ E
  have hD : Definable3 M.carrier D := by zfdef
  obtain ⟨S, hS, hcS⟩ := code_sections (V := M.carrier) (domains := [Q.P]) h1M
    (by simp [hPM]) (R := fun ν ↦ ∀ s ∈ ZFSet.omega.{u}, s ∈ ν 1 → ∀ a ∈ aleph1In M.carrier,
      ν 0 ∈ a → ∀ n ∈ ZFSet.omega.{u}, ∃ F ∈ finSets M.carrier, D (ν 1) s F ∧ Near Z a n F) (by
      have := finSets_mem (N := M.carrier)
      zfdef [hD, hnb])
  obtain ⟨θ, N, hm, hN, hfuse⟩ := hfu [Z, B, S, p, E, A] (by simp [hZ, hB, hS, hpM, hEM, hA])
  have hne := hm.nonempty
  have hmm := hm.model
  have hZN := hN Z (by simp)
  have hBN := hN B (by simp)
  have hEN := hN E (by simp)
  have hAN := hN A (by simp)
  obtain ⟨e, he, y, m, hym, hei, β, hβ, hcl⟩ := hs.exists_list hZ hmm.height_mem
  obtain ⟨T₀, rfl, -⟩ := exists_tree hP hp
  obtain ⟨T, hT, hTT, hk⟩ := hfuse (fun k r ↦ ∃ a ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega.{u},
      ZFSet.pair k (ZFSet.pair a n) ∈ e ∧ ∃ F ∈ A, Near Z a n F ∧ ZFSet.pair r F ∈ E)
    (by zfdef [hnb]) (fun k T hTN hTP ↦ by
      obtain ⟨γ, hγN, hγ⟩ := hmm.pick (hcS θ N hmm (hN S (by simp)) [codeT T]
          (.cons ⟨hTN, hTP⟩ .nil)) (by
        have hTM := trans hPM hTP
        obtain ⟨W, -, -, hWi, hAW⟩ := hAi.exists_superset hAs
        obtain ⟨γ, hγ, h⟩ := exists_countable_bound (N := M.carrier) hω isCountableIn_omega
          (R := fun s γ ↦ s ∈ codeT T → ∀ a ∈ aleph1In M.carrier, γ ∈ a →
            ∀ n ∈ ZFSet.omega.{u}, ∃ F ∈ finSets M.carrier, D (codeT T) s F ∧ Near Z a n F) (by
              have := finSets_mem (N := M.carrier)
              zfdef [hD, hnb]) fun s hs' ↦ by
            by_cases hsT : s ∈ codeT T
            · obtain ⟨t, ht, rfl⟩ := exists_of_mem_codeT hsT
              have hr := restrict_cond hP hTP ht
              have hsM := trans hω hs'
              obtain ⟨γ, hγ, h⟩ := hf.exists_bound_tests hs (i := i)
                (P := D (codeT T) (zfNat (encode t))) (by zfdef [hD])
                (fun hi ↦ ⟨W, hWi hi, fun F _ hF ↦ hAW F hF.1⟩) fun c hc ↦ by
                  obtain ⟨r, hrP, hrr, F, hF, hFc, h⟩ := hl _ hr c hc
                  obtain ⟨-, -, hrs⟩ := (hle _ _).mp hrr
                  refine ⟨F, hAs hF, ⟨hF, r, hrP, fun z hz ↦ ?_, fun z hz ↦ ?_, h⟩, hFc⟩
                  · exact codeT_subset.mpr restrict_subset (hrs hz)
                  · obtain ⟨t', ht', rfl⟩ := exists_of_mem_codeT (hrs hz)
                    exact (hOc _ _).mpr ht'.2
              exact ⟨γ, hγ, fun _ ↦ h⟩
            · exact ⟨_, omega_mem_aleph1In, fun h ↦ (hsT h).elim⟩
        refine ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, fun s hs' hsT a ha hγa n hn ↦ ?_⟩⟩
        obtain ⟨γ', hγ', h⟩ := h s hs'
        exact h hsT a ha ((isOrdinal_aleph1In.mem ha).isTransitive.mem_trans hγ' hγa) n hn)
      obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨a, haN, ha, hγa, n, hn, han⟩ := hs.exists_target hmm hZN hγN hγ1 (hym k).1 (hym k).2
        (zfNat_mem_omega (m k))
      have hnN : n ∈ N := elemSubmodel_omega_subset hmm.mem hmm.regular hmm.omega
        hmm.elem.2.2 hne hn
      have hcN := hmm.pair haN hnN
      refine ⟨fun _ r ↦ ∃ F ∈ A, ZFSet.pair (ZFSet.pair a n) F ∈ B ∧ ZFSet.pair r F ∈ E, by
        bdef hne, fun j t ht ↦ ?_, fun j T' _ h ↦ ?_⟩
      · obtain ⟨F, -, ⟨hF, r, hr, h1, h2, h3⟩, hFa⟩ :=
          hγ _ (zfNat_mem_omega _) (mem_codeT.mpr ht) a ha hγa n hn
        obtain ⟨T', rfl, -⟩ := exists_tree hP hr
        exact ⟨T', hr, fun s hs ↦ ⟨codeT_subset.mp h1 hs,
          (hOc _ _).mp (h2 _ (mem_codeT.mpr hs))⟩, F, hF, (hBm ha hn).mpr ⟨hF, hFa⟩, h3⟩
      · obtain ⟨F, hF, hFB, h⟩ := h
        exact ⟨_, (hym k).1, _, zfNat_mem_omega (m k), (hei k _).mpr rfl, F, hF,
          fun z hz ↦ han z (((hBm ha hn).mp hFB).2 z hz), h⟩) T₀ (hN _ (by simp)) hp
  refine ⟨_, (hle _ _).mpr ⟨hT, hp, codeT_subset.mpr hTT⟩, β, hβ, fun b hb hβb n hn s hsP hs' ↦ ?_⟩
  obtain ⟨j, hj⟩ := hcl b hb hβb n hn
  obtain ⟨-, -, hsT⟩ := (hle _ _).mp hs'
  obtain ⟨T', rfl, hT'⟩ := exists_tree hP hsP
  obtain ⟨l, hl⟩ := hk j
  obtain ⟨t, ht, -, hlt⟩ := hT'.exists_length hT'.root l
  obtain ⟨T'', -, hP'', ⟨a, -, k, -, hje, F, hF, hFa, hFE⟩, hsub⟩ :=
    hl t (codeT_subset.mp hsT ht) hlt
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hei j _).mp hje)
  have hr := restrict_cond hP hsP ht
  refine ⟨_, hr, (hle _ _).mpr ⟨hr, hsP, codeT_subset.mpr restrict_subset⟩, F, hF,
    fun z hz ↦ hj z (hFa z hz), hE.down hFE ((hle _ _).mpr ⟨hr, hP'',
      codeT_subset.mpr fun s hs ↦ hsub ⟨codeT_subset.mp hsT hs.1, hs.2⟩⟩)⟩

/-- Posets of trees with fusion keep full systems. -/
theorem isFullIn_of_hasFusion (hP : IsCodes V M.carrier x Y Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) (hfu : HasFusion M.carrier Q.P)
    (hQ : IsProperIn M.carrier Q) (hZ : Z ∈ M.carrier) (hs : IsDenseSystemIn M.carrier Z)
    (hf : IsFullIn M.carrier Z) {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    IsFullIn (M.extend Q hH).carrier Z :=
  isFullIn_extend_of_tests hH (proper_preserves_aleph1 M Q hQ hH) hZ
    fun _ _ hA hAs hAi _ hE hl _ hp ↦ exists_settled hP hle hfu hZ hs hf hA hAs hAi hE hl hp

/-- **The coding poset keeps full systems**, if the model has the catching property. -/
theorem codePoset_isFullIn {ι r T : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ} (h : IsGround V ι r U)
    (hVM : V ⊆ M.carrier) (hT : T ∈ M.carrier) (hc : Catching V M.carrier U)
    (hZ : Z ∈ M.carrier) (hs : IsDenseSystemIn M.carrier Z) (hf : IsFullIn M.carrier Z)
    {H : Set ZFSet.{u}} (hH : IsGeneric (codePoset h hVM hT) H) :
    IsFullIn (M.extend _ hH).carrier Z :=
  isFullIn_of_hasFusion (isCodes_codePoset h hVM hT hc) (fun _ _ ↦ codePoset_le h hVM hT)
    (hasFusion_codePoset h hVM hT hc) (isProperIn_codePoset h hVM hT) hZ hs hf hH

end TopologyByExample.Forcing.RandomGuess
