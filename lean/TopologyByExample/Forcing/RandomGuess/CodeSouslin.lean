/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.RandomGuess.CodeBranch
public import TopologyByExample.Forcing.RandomGuess.CodeFusion
import TopologyByExample.Forcing.CreatureQSet.Souslin
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
import TopologyByExample.Forcing.TreePoset.Promise
import all TopologyByExample.Forcing.RandomGuess.CodeBranch
import all TopologyByExample.Forcing.RandomGuess.MergeTests

/-!
# Souslin trees and the forcing which codes a set of ordinals

A Souslin tree remains Souslin after forcing with the poset which codes a set of ordinals. Let a
dense upward closed set of nodes of the Souslin tree be named. A condition has only countably many
nodes. So there is a level such that each node `x` of the Souslin tree above it is put into the
named set by a condition below each restriction of the given condition. If `x` is a node at the
level `δ` given by a countable elementary submodel, then an initial segment of `x` in the submodel
is above this level. By a fusion over all these nodes one condition decides the level `δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different PartitionTight
open CreatureQSet Encodable

/-- Suitable submodels have generic conditions for all sequences of requirements. The requirement
with number `k` is given by a relation `R`, and below each node of each condition in the submodel
there is a condition which meets a stronger requirement `K` that is definable in the submodel. -/
@[expose] def HasFusion (W : Set ZFSet.{u}) [TransitiveModel W] (P : ZFSet.{u}) : Prop :=
  ∀ xs : List ZFSet.{u}, (∀ x ∈ xs, x ∈ W) → ∃ θ N, ArithModel W θ N ∧ (∀ x ∈ xs, x ∈ N) ∧
    ∀ R : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 W R →
      (∀ (k : ℕ) (T : Set Seq), codeT T ∈ N → codeT T ∈ P →
        ∃ K : ZFSet.{u} → ZFSet.{u} → Prop, BDef N (fun ρ ↦ K (ρ 0) (ρ 1)) ∧
          (∀ i : ℕ, ∀ t ∈ T, ∃ T', codeT T' ∈ P ∧ T' ⊆ restrict T t ∧ K (zfNat i) (codeT T')) ∧
          ∀ (i : ℕ) (T' : Set Seq), codeT T' ∈ P → K (zfNat i) (codeT T') →
            R (zfNat k) (codeT T')) →
      ∀ T₀, codeT T₀ ∈ N → codeT T₀ ∈ P → ∃ T, codeT T ∈ P ∧ T ⊆ T₀ ∧
        ∀ k : ℕ, ∃ n : ℕ, ∀ t ∈ T, n ≤ t.length →
          ∃ T', codeT T' ∈ N ∧ codeT T' ∈ P ∧ R (zfNat k) (codeT T') ∧ restrict T t ⊆ T'

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {Q : ForcingPoset M.carrier}
  {κ : Type*} {x : κ → ℕ → Bool} {Y : Set κ} {S E p : ZFSet.{u}}

/-- Conditions are codes of trees. -/
private theorem exists_tree (hP : IsCodes V M.carrier x Y Q.P) (hp : p ∈ Q.P) :
    ∃ T, p = codeT T ∧ IsCond (reals V) x Y T := by
  obtain ⟨G, rfl⟩ := exists_natSet (hP.omega p hp)
  obtain ⟨-, h1, h2⟩ := (hP.mem G).mp hp
  refine ⟨treeOf G, congrArg natSet (Set.ext fun n ↦ ⟨fun hn ↦ ?_, ?_⟩), h2⟩
  · obtain ⟨s, rfl⟩ := h1 n hn
    exact ⟨s, hn, rfl⟩
  · rintro ⟨s, hs, rfl⟩
    exact hs

/-- Restrictions of conditions are conditions. -/
private theorem restrict_cond (hP : IsCodes V M.carrier x Y Q.P) {T : Set Seq}
    (hT : codeT T ∈ Q.P) {t : Seq} (ht : t ∈ T) : codeT (restrict T t) ∈ Q.P := by
  obtain ⟨T', he, h⟩ := exists_tree hP hT
  obtain rfl := codeT_injective he
  refine (hP.mem _).mpr ⟨restrict_mem (trans Q.P_mem hT) t, fun n hn ↦ hn.imp fun _ h ↦ h.2, ?_⟩
  have : treeOf {n | ∃ s ∈ restrict T t, encode s = n} = restrict T t := dec_code _
  rw [this]
  exact h.restrict ht

/-- Comparability of finite sequences is a relation in the model. -/
private theorem exists_comparable (W : Set ZFSet.{u}) [TransitiveModel W] : ∃ O ∈ W,
    ∀ s t : Seq, ZFSet.pair (zfNat (encode s)) (zfNat (encode t)) ∈ O ↔ t <+: s ∨ s <+: t := by
  have hA := arithClosed_reals (V := W)
  obtain ⟨O, hO, h⟩ := exists_rel (V := W) (R := fun a b ↦ ∃ s t : Seq, encode s = a ∧
    encode t = b ∧ (t <+: s ∨ s <+: t)) (by arith hA)
  refine ⟨O, hO, fun s t ↦ (h _ _).trans ⟨?_, fun h ↦ ⟨_, _, rfl, rfl, s, t, rfl, rfl, h⟩⟩⟩
  rintro ⟨a, b, ha, hb, s', t', rfl, rfl, h⟩
  obtain rfl := encode_injective (zfNat_injective ha)
  obtain rfl := encode_injective (zfNat_injective hb)
  exact h

/-- **A named dense upward closed set can be decided on a whole level.** -/
private theorem exists_bounded (hP : IsCodes V M.carrier x Y Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) (hf : HasFusion M.carrier Q.P)
    (hS : S ∈ M.carrier) (hST : IsBinarySouslinTreeIn M.carrier S) (hE₀ : Marks Q p S E)
    (hp : p ∈ Q.P) : ∃ q, Q.Le q p ∧ ∃ γ ∈ aleph1In M.carrier, Bounded Q S E q γ := by
  have hPM := Q.P_mem
  have hpM := trans hPM hp
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1M := aleph1In_mem (M := M.carrier)
  obtain ⟨E', hE, hEE⟩ := hE₀.exists_extend hS
  have hEM := (hE ∅).mem
  obtain ⟨O, hO, hOc⟩ := exists_comparable M.carrier
  obtain ⟨C, hC, hnodes⟩ := exists_nodeList M hS hST
  -- the conditions below a node of a condition which put a node into the named set
  let D (p s x : ZFSet.{u}) : Prop := s ∈ p → ∃ r ∈ Q.P, r ⊆ p ∧ (∀ z ∈ r, ZFSet.pair s z ∈ O) ∧
    ZFSet.pair r x ∈ E'
  have hD : Definable3 M.carrier D := by zfdef
  obtain ⟨A, hA, hcA⟩ := code_sections (V := M.carrier) (domains := [Q.P]) h1M
    (by simp [hPM]) (R := fun ν ↦ ∀ x ∈ S, ν 0 ⊆ dom x → ∀ s ∈ ZFSet.omega.{u}, D (ν 1) s x)
    (by zfdef [hD])
  obtain ⟨θ, N, hm, hN, hfuse⟩ := hf [C, A, p, E'] (by simp [hC, hA, hpM, hEM])
  have hne := hm.nonempty
  have hE'N := hN E' (by simp)
  obtain ⟨δ, e, hL⟩ := hnodes θ N hm.model (hN C (by simp))
  replace hcA := hcA θ N hm.model (hN A (by simp))
  have he := hL.mem
  have hef := isFunction_of_isFunc hL.func
  have hee (n : ℕ) : ZFSet.pair (zfNat n) (apply e (zfNat n)) ∈ e :=
    pair_apply_mem hef ((dom_eq_of_isFunc hL.func).symm ▸ zfNat_mem_omega n)
  obtain ⟨T₀, rfl, -⟩ := exists_tree hP hp
  obtain ⟨T, hT, hTT, hk⟩ := hfuse (fun k r ↦ ∃ y ∈ S, ZFSet.pair k y ∈ e ∧ ZFSet.pair r y ∈ E')
    (by zfdef) (fun k T hTN hTP ↦ by
      obtain ⟨γ, hγN, hγ⟩ := hm.model.pick (hcA [codeT T] (.cons ⟨hTN, hTP⟩ .nil)) (by
        obtain ⟨γ, hγ, h⟩ := hST.exists_level hS
          (P := fun x ↦ ∀ s ∈ ZFSet.omega.{u}, D (codeT T) s x) (by
            have := trans hPM hTP
            zfdef [hD])
          (fun y _ z hz hyz h s hs hsT ↦ by
            obtain ⟨r, hr, h1, h2, h3⟩ := h s hs hsT
            exact ⟨r, hr, h1, h2, (hE ∅).up _ _ _ hz h3 hyz⟩)
          fun x hx ↦ hST.exists_common hS hω (hasInjectionIn_refl hω)
            (P := fun s x ↦ D (codeT T) s x) (by
              have := trans hPM hTP
              zfdef [hD])
            (fun s _ y _ z hz hyz h hsT ↦ by
              obtain ⟨r, hr, h1, h2, h3⟩ := h hsT
              exact ⟨r, hr, h1, h2, (hE ∅).up _ _ _ hz h3 hyz⟩)
            (fun s _ x hx ↦ by
              by_cases hsT : s ∈ codeT T
              · obtain ⟨t, ht, rfl⟩ := exists_of_mem_codeT hsT
                have hr := restrict_cond hP hTP ht
                obtain ⟨r, hrr, y, hy, hxy, h⟩ := (hE _).dense _ (.refl hr) x hx
                obtain ⟨hrP, -, hrs⟩ := (hle _ _).mp hrr
                refine ⟨y, hy, hxy, fun _ ↦ ⟨r, hrP, fun z hz ↦ ?_, fun z hz ↦ ?_, h⟩⟩
                · exact codeT_subset.mpr restrict_subset (hrs hz)
                · obtain ⟨t', ht', rfl⟩ := exists_of_mem_codeT (hrs hz)
                  exact (hOc _ _).mpr ht'.2
              · exact ⟨x, hx, fun _ h ↦ h, fun h ↦ (hsT h).elim⟩) hx
        exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
      obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨a, haN, haS, hae, hγa⟩ := hL.low γ hγN hγ1 k
      refine ⟨fun _ r ↦ ZFSet.pair r a ∈ E', by bdef hne, fun i t ht ↦ ?_, fun i T' _ h ↦ ?_⟩
      · obtain ⟨r, hr, h1, h2, h3⟩ := hγ a haS hγa _ (zfNat_mem_omega _) (mem_codeT.mpr ht)
        obtain ⟨T', rfl, -⟩ := exists_tree hP hr
        exact ⟨T', hr, fun s hs ↦ ⟨codeT_subset.mp h1 hs,
          (hOc _ _).mp (h2 _ (mem_codeT.mpr hs))⟩, h3⟩
      · have hek := apply_mem_codomain hL.func (zfNat_mem_omega k)
        exact ⟨_, hek, hee k, (hE ∅).up _ _ _ hek h hae⟩) T₀ (hN _ (by simp)) hp
  have hqp : Q.Le (codeT T) (codeT T₀) := (hle _ _).mpr ⟨hT, hp, codeT_subset.mpr hTT⟩
  refine ⟨_, hqp, δ, hL.level, hL.bounded hE₀ fun k s hs ↦ ?_⟩
  obtain ⟨hsP, -, hsT⟩ := (hle _ _).mp hs
  obtain ⟨T', rfl, hT'⟩ := exists_tree hP hsP
  obtain ⟨n, hn⟩ := hk k
  obtain ⟨t, ht, -, hl⟩ := hT'.exists_length hT'.root n
  obtain ⟨T'', -, hP'', ⟨y, hy, hky, hyE⟩, hsub⟩ := hn t (codeT_subset.mp hsT ht) hl
  obtain rfl := apply_eq_of_mem hef hky
  have hr := restrict_cond hP hsP ht
  have hrs : Q.Le (codeT (restrict T' t)) (codeT T') :=
    (hle _ _).mpr ⟨hr, hsP, codeT_subset.mpr restrict_subset⟩
  refine ⟨_, hrs, hEE _ _ ((hrs.trans hs).trans hqp) ((hE ∅).down _ _ _ hyE
    ((hle _ _).mpr ⟨hr, hP'', codeT_subset.mpr fun s hs ↦ hsub ⟨?_, hs.2⟩⟩))⟩
  exact codeT_subset.mp hsT hs.1

/-- Posets of trees with fusion preserve Souslin trees. -/
theorem preservesSouslin_of_hasFusion (hP : IsCodes V M.carrier x Y Q.P)
    (hle : ∀ p q, Q.Le p q ↔ p ∈ Q.P ∧ q ∈ Q.P ∧ p ⊆ q) (hf : HasFusion M.carrier Q.P)
    (hQ : IsProperIn M.carrier Q) : PreservesSouslin M Q :=
  fun _ hH _ hS hST ↦ souslin_of_bounded M hH hS hST (proper_preserves_aleph1 M Q hQ hH)
    fun _ _ hE hp ↦ exists_bounded hP hle hf hS hST hE hp

section CodePoset

variable {ι r Z : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-- The conditions of the coding poset are the codes of the trees which code the set. -/
theorem isCodes_codePoset (h : IsGround V ι r U) (hVM : V ⊆ M.carrier) (hZ : Z ∈ M.carrier)
    (hc : Catching V M.carrier U) :
    IsCodes V M.carrier (points V U) {l | l.val ∈ Z} (codePoset h hVM hZ).P := by
  refine ⟨hVM, fun G ↦ ?_, fun p hp ↦ ?_, fun l ↦ ar_point h (fun _ h ↦ h) l.property⟩
  · rw [mem_codePoset h hVM hZ hc]
    constructor
    · rintro ⟨hG, h1⟩
      obtain ⟨T, hT, hTc⟩ : ∃ T, natSet G = codeT T ∧ IsCode V U Z T := by
        rcases h1 with h1 | h1
        exacts [⟨_, h1, isCode_fullTree⟩, h1]
      obtain rfl := natSet_injective hT
      refine ⟨hG, fun n hn ↦ hn.imp fun _ h ↦ h.2, ?_⟩
      have : treeOf {n | ∃ s ∈ T, encode s = n} = T := dec_code _
      rw [this]
      exact hTc
    · rintro ⟨hG, h1, h2⟩
      refine ⟨hG, .inr ⟨treeOf G, congrArg natSet (Set.ext fun n ↦ ⟨fun hn ↦ ?_, ?_⟩), h2⟩⟩
      · obtain ⟨s, rfl⟩ := h1 n hn
        exact ⟨s, hn, rfl⟩
      · rintro ⟨s, hs, rfl⟩
        exact hs
  · obtain ⟨-, rfl | ⟨T, rfl, -⟩⟩ := (mem_codePoset h hVM hZ hc).mp hp
    exacts [natSet_subset _, natSet_subset _]

/-- Conditions are the codes of the trees which they give. -/
private theorem natSet_eq_codeT {P : ZFSet.{u}} (hP : IsCodes V M.carrier x Y P) {G : Set ℕ}
    (hG : natSet G ∈ P) : natSet.{u} G = codeT (treeOf G) := by
  refine congrArg natSet (Set.ext fun n ↦ ⟨fun hn ↦ ?_, ?_⟩)
  · obtain ⟨s, rfl⟩ := ((hP.mem G).mp hG).2.1 n hn
    exact ⟨s, hn, rfl⟩
  · rintro ⟨s, hs, rfl⟩
    exact hs

/-- **The coding poset has fusion.** -/
theorem hasFusion_codePoset (h : IsGround V ι r U) (hVM : V ⊆ M.carrier) (hZ : Z ∈ M.carrier)
    (hc : Catching V M.carrier U) : HasFusion M.carrier (codePoset h hVM hZ).P := by
  intro xs hxs
  have hP := isCodes_codePoset h hVM hZ hc
  have hPM := (codePoset h hVM hZ).P_mem
  have htree (T : Set Seq) : treeOf {n | ∃ s ∈ T, encode s = n} = T := dec_code _
  obtain ⟨θ, N, hm, hN⟩ := TreePoset.exists_model_list (V := M.carrier) ([primSet, r, aleph1In V,
    powersetIn V ZFSet.omega, (codePoset h hVM hZ).P] ++ xs) fun y hy ↦ by
      rcases List.mem_append.mp hy with hy | hy
      · simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
        rcases hy with rfl | rfl | rfl | rfl | rfl
        exacts [primSet_mem, hVM h.mem, hVM aleph1In_mem, hVM (powersetIn_mem omega_mem), hPM]
      · exact hxs y hy
  have hN' (y) (hy : y ∈ [primSet, r, aleph1In V, powersetIn V ZFSet.omega,
    (codePoset h hVM hZ).P]) : y ∈ N := hN y (List.mem_append_left _ hy)
  have hm' : ArithModel M.carrier θ N := ⟨hm, hN' _ (by simp)⟩
  refine ⟨θ, N, hm', fun y hy ↦ hN y (List.mem_append_right _ hy), fun R hR hK T₀ hT₀ hTP ↦ ?_⟩
  obtain ⟨G, -, hG, hGG, hGk⟩ := exists_fusion h hc hm' (hN' _ (by simp)) (hN' _ (by simp))
    (hN' _ (by simp)) hZ hP (hN' _ (by simp)) (R := fun k F ↦ R (zfNat k) (natSet F))
    (fun b hb ↦ ar_definable hR hb) (fun k G hG hGP ↦ by
      have he := natSet_eq_codeT hP hGP
      have hGN : natSet G ∈ N := hG
      obtain ⟨K, hKN, hKd, hKR⟩ := hK k (treeOf G) (he ▸ hGN) (he ▸ hGP)
      refine ⟨K, hKN, fun i t ht ↦ ?_, fun i _ F hF h ↦ ?_⟩
      · obtain ⟨T', h1, h2, h3⟩ := hKd i t ht
        exact ⟨{n | ∃ s ∈ T', encode s = n}, h1, (htree T').symm ▸ h2, h3⟩
      · have he' := natSet_eq_codeT hP hF
        rw [he'] at hF h ⊢
        exact hKR i _ hF h) (G₀ := {n | ∃ s ∈ T₀, encode s = n}) hT₀ hTP
  refine ⟨treeOf G, natSet_eq_codeT hP hG ▸ hG, fun s hs ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨s', hs', he⟩ := hGG hs
    exact encode_injective he ▸ hs'
  · obtain ⟨n, hn⟩ := hGk k
    refine ⟨n, fun t ht hl ↦ ?_⟩
    obtain ⟨F, hF, hFP, hFR, hs⟩ := hn t ht hl
    have he := natSet_eq_codeT hP hFP
    have hFN : natSet F ∈ N := hF
    rw [he] at hFN hFP hFR
    exact ⟨treeOf F, hFN, hFP, hFR, hs⟩

/-- **Souslin trees remain Souslin after coding a set of ordinals**, if the coding poset is
proper. -/
theorem preservesSouslin_codePoset_of_isProper (h : IsGround V ι r U) (hVM : V ⊆ M.carrier)
    (hZ : Z ∈ M.carrier) (hc : Catching V M.carrier U)
    (hQ : IsProperIn M.carrier (codePoset h hVM hZ)) :
    PreservesSouslin M (codePoset h hVM hZ) :=
  preservesSouslin_of_hasFusion (isCodes_codePoset h hVM hZ hc)
    (fun _ _ ↦ codePoset_le h hVM hZ) (hasFusion_codePoset h hVM hZ hc) hQ

end CodePoset

end TopologyByExample.Forcing.RandomGuess
