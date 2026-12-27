/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Step
public import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Ambient.Ordinals

/-!
# From a sequence of finite guesses to a predictor

Use the coordinates with Cantor codes of pairs `(n,j)`, for `j < n`, for a block of
`n` guesses. A branch may supply many blocks of the same length. Selecting just one of
each length works because all sufficiently late blocks on the branch hit any given real.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e f x s k b X : ZFSet.{u}}

/-- A block guesses one entry of `x` at speed `f` on the coordinates reserved for its length. -/
def Hits (f x s : ZFSet.{u}) : Prop :=
  ∃ j ∈ dom s, ∃ i ∈ ZFSet.omega, i = pairNat (dom s) j ∧
    ∃ t ∈ ZFSet.omega, ZFSet.pair i t ∈ f ∧
      ∃ y ∈ ZFSet.omega, ZFSet.pair t y ∈ x ∧ ZFSet.pair j y ∈ s

/-- Block hits are definable over the model. -/
theorem definable_hits (hf : f ∈ V) : Definable2 V (Hits f) := by
  unfold Hits
  zfdef [definable3_pairNat]

/-- The codes of the blocks of at least the requested length which hit `x`. -/
def request (e f x k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun l ↦ ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair s l ∈ e ∧ k ⊆ dom s ∧ Hits f x s)
    ZFSet.omega

/-- Reading a request in terms of the witnessing finite word. -/
theorem mem_request {l : ZFSet.{u}} :
    l ∈ request e f x k ↔ l ∈ ZFSet.omega ∧
      ∃ s ∈ finSeqs ZFSet.omega, ZFSet.pair s l ∈ e ∧ k ⊆ dom s ∧ Hits f x s :=
  ZFSet.mem_sep

/-- A request is a set of natural numbers in the model. -/
theorem request_mem (he : e ∈ V) (hf : f ∈ V) (hx : x ∈ V) (hk : k ∈ V) :
    request e f x k ∈ V := by
  have hs : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  exact sep_mem_of_definable (by zfdef [definable_hits hf]) omega_mem

/-- Every request holds on a final segment of the branch. -/
def Captures (e f X b : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ k ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u},
    ∀ i ∈ ZFSet.omega.{u}, m ⊆ i → apply b i ∈ request e f x k

/-- The predictor hits each member of the family arbitrarily late. -/
def Predicts (f X g : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ k ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
    k ⊆ i ∧ apply x (apply f i) = apply g i

private theorem sub_pairNat {n j : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u})
    (hj : j ∈ ZFSet.omega.{u}) : n ⊆ pairNat n j := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  rw [pairNat_zfNat, zfNat_subset_iff]
  exact Nat.le_add_left _ _

/-- A block of length `n` that is among the entries coded on the branch. -/
private def Used (e b n s : ZFSet.{u}) : Prop :=
  dom s = n ∧ ∃ l ∈ ZFSet.omega, ZFSet.pair s l ∈ e ∧ l ∈ ran b

private theorem select_blocks (he : e ∈ V) (hb : b ∈ V) :
    ∃ D ∈ V, ZFSet.IsFunc ZFSet.omega (finSeqs ZFSet.omega) D ∧
      ∀ n ∈ ZFSet.omega, (∃ s ∈ finSeqs ZFSet.omega, Used e b n s) → Used e b n (apply D n) := by
  have hs : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hr : ran b ∈ V := ran_mem hb
  have hd : Definable2 V (fun n s ↦
      (∃ t ∈ finSeqs ZFSet.omega, Used e b n t) → Used e b n s) := by
    unfold Used
    zfdef
  refine exists_selector_of_definable omega_mem hs hd fun n _ ↦ ?_
  by_cases h : ∃ t ∈ finSeqs ZFSet.omega, Used e b n t
  · obtain ⟨s, hs, h⟩ := h
    exact ⟨s, hs, fun _ ↦ h⟩
  · exact ⟨_, empty_mem_finSeqs_omega, fun h' ↦ (h h').elim⟩

private theorem read_blocks {D : ZFSet.{u}} (hD : D ∈ V)
    (hd : ZFSet.IsFunc ZFSet.omega (finSeqs ZFSet.omega) D) :
    ∃ g ∈ omegaFunsIn V, ∀ n ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, j ∈ dom (apply D n) →
      apply g (pairNat n j) = apply (apply D n) j := by
  have hs : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  let P (i y : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i = pairNat n j →
    ∀ s ∈ finSeqs ZFSet.omega, ZFSet.pair n s ∈ D → j ∈ dom s → ZFSet.pair j y ∈ s
  have hP : Definable2 V P := by
    unfold P
    zfdef [definable3_pairNat]
  have h (i) (_ : i ∈ ZFSet.omega.{u}) : ∃ y ∈ ZFSet.omega, P i y := by
    by_cases h : ∃ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, i = pairNat n j ∧ j ∈ dom (apply D n)
    · obtain ⟨n, hn, j, hj, rfl, hjd⟩ := h
      have ht := apply_mem_codomain hd hn
      refine ⟨_, finSeqs_apply_mem_omega ht hjd, fun n' hn' j' hj' heq s _ hp _ ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := pairNat_inj hn hj hn' hj' heq
      rw [← apply_eq_of_mem (isFunction_of_isFunc hd) hp]
      exact pair_apply_mem (finSeqs_isFunction ht) hjd
    · refine ⟨∅, ZFSet.omega_zero, fun n hn j hj heq s _ hp hjd ↦ ?_⟩
      exact (h ⟨n, hn, j, hj, heq, by rwa [apply_eq_of_mem (isFunction_of_isFunc hd) hp]⟩).elim
  obtain ⟨g, hg, hgf, hgp⟩ := exists_selector_of_definable omega_mem omega_mem hP h
  refine ⟨g, mem_omegaFunsIn.mpr ⟨hg, hgf⟩, fun n hn j hj hjd ↦ ?_⟩
  have ht := apply_mem_codomain hd hn
  exact (apply_eq_of_mem (finSeqs_isFunction ht)
    (hgp _ (pairNat_mem_omega hn hj) n hn j hj rfl _ ht
      (pair_apply_mem (isFunction_of_isFunc hd) ((dom_eq_of_isFunc hd).symm ▸ hn)) hjd)).symm

/-- A finite initial segment of the branch uses only bounded lengths. -/
private theorem bound_lengths (hinj : IsInjection (finSeqs ZFSet.omega) ZFSet.omega e)
    {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (b : ZFSet.{u} → ZFSet.{u}) :
    ∃ r ∈ ZFSet.omega.{u}, ∀ i ∈ m, ∀ s, ZFSet.pair s (b i) ∈ e → dom s ∈ r := by
  refine Hechler.uniform (P := fun i r ↦ ∀ s, ZFSet.pair s (b i) ∈ e → dom s ∈ r)
    (fun _ _ _ h h' s hs ↦ h (h' s hs)) hm fun i _ ↦ ?_
  by_cases h : ∃ s, ZFSet.pair s (b i) ∈ e
  · obtain ⟨s, hs⟩ := h
    obtain ⟨ht, hω⟩ := ZFSet.pair_mem_prod.mp (hinj.1.1 hs)
    refine ⟨_, ZFSet.omega_succ (finSeqs_dom_mem_omega ht), fun t hp ↦ ?_⟩
    rw [hinj.2 t (ZFSet.pair_mem_prod.mp (hinj.1.1 hp)).1 s ht _ hω hp hs]
    exact ZFSet.mem_insert _ _
  · exact ⟨∅, ZFSet.omega_zero, fun s hs ↦ (h ⟨s, hs⟩).elim⟩

/-- Finite guesses successful along the branch give a single predictor in the extension. -/
theorem Captures.predicts (hc : Captures e f X b) (he : e ∈ V)
    (hinj : IsInjection (finSeqs ZFSet.omega) ZFSet.omega e)
    (hb : b ∈ omegaFunsIn V) (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
    (hX : X ⊆ omegaFunsIn V) :
    ∃ g ∈ omegaFunsIn V, Predicts f X g := by
  obtain ⟨hb, hbf⟩ := mem_omegaFunsIn.mp hb
  obtain ⟨D, hD, hd, hsel⟩ := select_blocks he hb
  obtain ⟨g, hg, hread⟩ := read_blocks hD hd
  refine ⟨g, hg, fun x hx k hk ↦ ?_⟩
  obtain ⟨m, hm, hh⟩ := hc x hx k hk
  obtain ⟨r, hr, hbound⟩ := bound_lengths hinj hm (apply b)
  obtain ⟨i, hi, hi'⟩ := hc x hx r hr
  obtain ⟨hl, s, hs, hcode, hrs, -⟩ := mem_request.mp (hi' i hi fun _ h ↦ h)
  have hn := finSeqs_dom_mem_omega hs
  have hused : Used e b (dom s) s := ⟨rfl, _, hl, hcode, mem_ran.mpr
    ⟨i, pair_apply_mem (isFunction_of_isFunc hbf) ((dom_eq_of_isFunc hbf).symm ▸ hi)⟩⟩
  obtain ⟨hdlen, l, hl, hdl, hrl⟩ := hsel (dom s) hn ⟨s, hs, hused⟩
  obtain ⟨p, hp⟩ := mem_ran.mp hrl
  have hpω := (ZFSet.pair_mem_prod.mp (hbf.1 hp)).1
  have hpm : p ∉ m := by
    intro h
    have hd' := hbound p h (apply D (dom s)) (by
      rw [apply_eq_of_mem (isFunction_of_isFunc hbf) hp]
      exact hdl)
    rw [hdlen] at hd'
    exact ZFSet.mem_irrefl _ (hrs hd')
  have h := hh p hpω (Hechler.omega_subset_of_not_mem hpω hm hpm)
  rw [apply_eq_of_mem (isFunction_of_isFunc hbf) hp] at h
  obtain ⟨-, t, ht, htl, hkt, hit⟩ := mem_request.mp h
  have hds := apply_mem_codomain hd hn
  have heq := hinj.2 t ht _ hds l hl htl hdl
  subst t
  obtain ⟨j, hj, _, hij, rfl, t, -, hft, y, -, hxy, hjy⟩ := hit
  have hjω := isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hds) hj
  refine ⟨_, hij, hkt.trans (sub_pairNat (finSeqs_dom_mem_omega hds) hjω), ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) hft,
    apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp (hX hx)).2) hxy,
    hdlen, hread _ hn _ hjω hj, apply_eq_of_mem (finSeqs_isFunction hds) hjy]

/-- A block large enough for a given finite set of reals can hit all of them. -/
theorem exists_block {A : Set ZFSet.{u}} (hA : A.Finite)
    (ha : ∀ x ∈ A, ZFSet.IsFunc ZFSet.omega ZFSet.omega x)
    (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) (hk : k ∈ ZFSet.omega.{u}) :
    ∃ s ∈ finSeqs ZFSet.omega, k ⊆ dom s ∧ ∀ x ∈ A, Hits f x s := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
  let n := zfNat.{u} (max m A.ncard)
  have hn : n ∈ ZFSet.omega := zfNat_mem_omega _
  obtain ⟨p, hp, hin⟩ := hA.exists_injOn_of_encard_le (t := {i | i ∈ n}) (by
    change A.encard ≤ PartitionForcing.size n
    rw [PartitionForcing.size_zfNat, ← hA.cast_ncard_eq, Nat.cast_le]
    exact le_max_right _ _)
  have his (j : n) : pairNat n j.val ∈ ZFSet.omega :=
    pairNat_mem_omega hn (isOrdinal_omega.isTransitive _ hn j.property)
  have aux (j : n) : ∃ y ∈ ZFSet.omega, ∀ x ∈ A, p x = j.val →
      apply x (apply f (pairNat n j.val)) = y := by
    by_cases h : ∃ x ∈ A, p x = j.val
    · obtain ⟨x, hx, he⟩ := h
      exact ⟨_, apply_mem_codomain (ha x hx) (apply_mem_codomain hf (his j)),
        fun z hz h' ↦ by rw [hin hz hx (h'.trans he.symm)]⟩
    · exact ⟨∅, ZFSet.omega_zero, fun x hx he ↦ (h ⟨x, hx, he⟩).elim⟩
  choose y hy he using aux
  have hfun := isFunc_funGraph hy
  refine ⟨_, mem_finSeqs.mpr ⟨n, hn, hfun⟩, ?_, fun x hx ↦ ?_⟩
  · rw [dom_eq_of_isFunc hfun]
    exact zfNat_subset_iff.mpr (le_max_left _ _)
  · let j : n := ⟨p x, hp hx⟩
    have ht := apply_mem_codomain hf (his j)
    unfold Hits
    rw [dom_eq_of_isFunc hfun]
    refine ⟨j.val, j.property, _, his j, rfl, _, ht,
      pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ his j),
      _, apply_mem_codomain (ha x hx) ht,
      pair_apply_mem (isFunction_of_isFunc (ha x hx)) ((dom_eq_of_isFunc (ha x hx)).symm ▸ ht),
      pair_mem_funGraph.mpr ⟨j.property, ?_⟩⟩
    exact (he j x hx rfl).symm

/-- Each finite list of requests has arbitrarily large common codes. -/
theorem common_request {A : Set ZFSet.{u}} (hA : A.Finite)
    (ha : ∀ x ∈ A, ZFSet.IsFunc ZFSet.omega ZFSet.omega x)
    (hinj : IsInjection (finSeqs ZFSet.omega) ZFSet.omega e)
    (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) (hk : k ∈ ZFSet.omega.{u}) :
    Hechler.Often fun l ↦ ∀ x ∈ A, l ∈ request e f x k := by
  intro m hm
  obtain ⟨r, hr, hbound⟩ := bound_lengths hinj (ZFSet.omega_succ hm) id
  obtain ⟨s, hs, hsr, hhit⟩ := exists_block hA ha hf (Hechler.omega_union hk hr)
  have hl := apply_mem_codomain hinj.1 hs
  have hp := pair_apply_mem (isFunction_of_isFunc hinj.1) ((dom_eq_of_isFunc hinj.1).symm ▸ hs)
  refine ⟨_, hl, ?_, fun x hx ↦ mem_request.mpr ⟨hl, s, hs, hp, fun i hi ↦
    hsr (ZFSet.mem_union.mpr (.inl hi)), hhit x hx⟩⟩
  by_contra h
  have h' : apply e s ∈ insert m m := by
    rcases (isOrdinal_omega.mem hl).mem_trichotomous (isOrdinal_omega.mem hm) with h' | h' | h'
    · exact ZFSet.mem_insert_of_mem _ h'
    · exact ZFSet.mem_insert_iff.mpr (.inl h')
    · exact (h h').elim
  exact ZFSet.mem_irrefl _ (hsr (ZFSet.mem_union.mpr (.inr (hbound _ h' s hp))))

end TopologyByExample.Forcing.Capture
