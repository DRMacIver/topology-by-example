/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Capture.Frame.Rank.Approximate
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Open covers of products of countable sets

A cover by basic open sets which works for all functions in a transitive model works
for arbitrary functions. This is useful when meeting a dense set of one model subject to
side conditions coming from another model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I A : ZFSet.{u}}

/-- An open cover of `Aᴵ` in the model covers external functions as well. A member of
the cover is specified by a finite subset of the graph of the function. -/
theorem external_open_cover (hi : I ∈ V) (ha : A ∈ V) (hic : IsCountableIn V I)
    (hac : IsCountableIn V A) (hne : I ≠ ∅)
    {P : ZFSet.{u} → Prop} (hp : Definable1 V P)
    (cover : ∀ f ∈ V, ZFSet.IsFunc I A f → ∃ s ∈ finSubsetsIn V f, P s)
    {g : ZFSet.{u} → ZFSet.{u}} (hg : ∀ i ∈ I, g i ∈ A) :
    ∃ s ∈ finSubsetsIn V (ZFSet.prod I A), P s ∧ ∀ i a, ZFSet.pair i a ∈ s → g i = a := by
  let S := finSubsetsIn V (ZFSet.prod I A)
  have hia := prod_mem hi ha
  have hs : S ∈ V := finSubsetsIn_mem hia
  have hz := empty_mem V
  have hw := aleph1In_mem (M := V)
  let Step (B s _ : ZFSet.{u}) := (∃ t ∈ S, t ⊆ s ∧ P t) ∨
    ∃ i ∈ I, ∀ a ∈ A, ZFSet.pair (insert (ZFSet.pair i a) s) ∅ ∈ B
  have hd : Definable3 V Step := by unfold Step; zfdef [hp]
  obtain ⟨H, h⟩ := CaptureRank.chain hs (singleton_mem hz) hd
  have hh := h.mem
  have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  let T := ZFSet.sep (fun s ↦ ∀ α ∈ aleph1In V, ZFSet.pair s ∅ ∉ apply H α) S
  have ht : T ∈ V := sep_mem_of_definable (by zfdef) hs
  by_contra! hno
  have safe (s : ZFSet.{u}) (hS : s ∈ S) (he : ∀ i a, ZFSet.pair i a ∈ s → g i = a) :
      s ∈ T := by
    refine ZFSet.mem_sep.mpr ⟨hS, fun α hα ↦ ?_⟩
    induction α using ZFSet.inductionOn generalizing s with
    | h α ih =>
      intro hmem
      obtain ⟨β, hβ, ht | ⟨i, hi', hf⟩⟩ := (h.iff α hα s hS _ h0).mp hmem
      · obtain ⟨t, ht, hts, hP⟩ := ht
        obtain ⟨i, a, hx, hn⟩ := hno t ht hP
        exact hn (he i a (hts hx))
      · refine ih β hβ _ (insert_mem_finSubsetsIn hia
          (ZFSet.pair_mem_prod.mpr ⟨hi', hg _ hi'⟩) hS) ?_ (isOrdinal_aleph1In.isTransitive _ hα hβ)
          (hf _ (hg _ hi'))
        intro j a hja
        rcases ZFSet.mem_insert_iff.mp hja with e | e
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
          rfl
        · exact he j a e
  have start : (∅ : ZFSet.{u}) ∈ T :=
    safe _ (empty_mem_finSubsetsIn hia) fun _ _ he ↦ (ZFSet.notMem_empty _ he).elim
  obtain ⟨e, he, hef, hes⟩ := ((isCountableIn_iff_empty_or_surj hi).mp hic).resolve_left hne
  obtain ⟨F, hF, hff, -, hstep⟩ := exists_sequence_of_definable ht start
    (R := fun n s t ↦ s ⊆ t ∧ ∃ a ∈ A, ZFSet.pair (apply e n) a ∈ t) (by zfdef)
    fun n hn s hst ↦ by
      let i := apply e n
      have hi' : i ∈ I := apply_mem_codomain hef hn
      have hiv := trans hi hi'
      obtain ⟨hS, hnrank⟩ := ZFSet.mem_sep.mp hst
      have hsv := trans hs hS
      suffices ∃ a ∈ A, insert (ZFSet.pair i a) s ∈ T by
        obtain ⟨a, ha', ht'⟩ := this
        exact ⟨_, ht', fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx, _, ha', ZFSet.mem_insert _ _⟩
      by_contra! hn'
      obtain ⟨α, hα, hαb⟩ := exists_countable_bound ha hac
        (R := fun a β ↦ ZFSet.pair (insert (ZFSet.pair i a) s) ∅ ∈ apply H β)
        (by zfdef) fun a ha' ↦ by
          by_contra! hc
          exact hn' a ha' (ZFSet.mem_sep.mpr ⟨insert_mem_finSubsetsIn hia
            (ZFSet.pair_mem_prod.mpr ⟨hi', ha'⟩) hS, hc⟩)
      have hsucc := succ_mem_aleph1 hα
      refine hnrank _ hsucc ((h.iff _ hsucc s hS _ h0).mpr
        ⟨α, ZFSet.mem_insert _ _, .inr ⟨i, hi', fun a ha' ↦ ?_⟩⟩)
      obtain ⟨β, hβ, hb⟩ := hαb a ha'
      exact h.mono hα hβ hb
  have hω := omega_mem (M := V)
  obtain ⟨f, hf, hfi, hfg⟩ := exists_selector_of_definable hi ha
    (P := fun i a ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair i a ∈ apply F n) (by zfdef)
    fun i hii ↦ by
      obtain ⟨n, hn, hni⟩ := hes i hii
      obtain ⟨a, ha', hx⟩ := (hstep n hn).2
      rw [apply_eq_of_mem (isFunction_of_isFunc hef) hni] at hx
      exact ⟨a, ha', _, ZFSet.omega_succ hn, hx⟩
  obtain ⟨s, hs', hps⟩ := cover f hf hfi
  obtain ⟨hsf, hsf'⟩ := (mem_finSubsetsIn_iff hf).mp hs'
  have hmono : Monotone fun n : ℕ ↦ {x | x ∈ apply F (zfNat n)} :=
    monotone_nat_of_le_succ fun n _ hx ↦ (hstep _ (zfNat_mem_omega n)).1 hx
  have hinc (x : ZFSet.{u}) (hx : x ∈ s) : ∃ n : ℕ, x ∈ apply F (zfNat n) := by
    obtain ⟨i, hi', a, -, rfl⟩ := ZFSet.mem_prod.mp (hfi.1 (hsf hx))
    obtain ⟨n, hn, hmem⟩ := hfg i hi'
    rw [apply_eq_of_mem (isFunction_of_isFunc hfi) (hsf hx)] at hmem
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨k, hmem⟩
  choose! j hj using hinc
  obtain ⟨n, hn⟩ := (hsf'.image j).bddAbove
  obtain ⟨ht', ht0⟩ := ZFSet.mem_sep.mp (apply_mem_codomain hff (zfNat_mem_omega n))
  have h1 := omega_subset_aleph1In (M := V) (zfNat_mem_omega 1)
  exact ht0 _ h1 ((h.iff _ h1 _ ht' _ h0).mpr ⟨∅, ZFSet.mem_insert _ _,
    .inl ⟨s, mem_finSubsetsIn_of_finite hia hsf' (hsf.trans hfi.1),
      fun x hx ↦ hmono (hn (Set.mem_image_of_mem j hx)) (hj x hx), hps⟩⟩)

end TopologyByExample.Forcing
