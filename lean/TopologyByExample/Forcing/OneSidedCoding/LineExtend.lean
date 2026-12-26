/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Decide
public import TopologyByExample.Forcing.PartitionQSet.System
public import TopologyByExample.Forcing.OneSidedCoding.Extend
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.PartitionTight.Sets

/-!
# Tables for the one-sided coding

Conditions of the one-sided coding which are undefined on a finite set can be extended such that all
extensions defined on this set are paired with one node of a positive table. So the trees of walks
through a closed sequence of conditions are positive. The proofs follow `PartitionQSet/Tables.lean`
and `PartitionQSet/System.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedLines

open TransitiveModel PartitionTight PartitionQSet Encodable PPointLimit PartitionForcing
  ProperIteration
open BoundedQSet (Has Free IsCode IsTower Open Corner Ev ev_iff not_free definable_free
  empty_mem_two one_mem_two Free.mono Has.mono)
open OneSidedCoding (Setting Cnd codeLe codePoset codePoset_le codeP_subset fr_iff mem_codeP
  pair_mem_codeLe)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N C Ω B A e Y U T l p g g₀ i r b : ZFSet.{u}}
  {n n₀ : ℕ} {u : Node} {F : List ℕ}

section Extend

variable (S : Setting V B A e Y)

include S

/-- Conditions can be extended to be defined on a finite set. -/
theorem exists_full (hr : r ∈ Cnd V B A e Y) (F : List ℕ) :
    ∃ s ∈ Cnd V B A e Y, s ⊆ r ∧ Full e s F := by
  obtain ⟨m, hm⟩ := setOf_subset F
  obtain ⟨q, hq, hqr, -, h⟩ := S.exists_fill hr (empty_mem V) (empty_mem V) m
  refine ⟨q, hq, hqr, fun k hk hf ↦ ?_⟩
  exact hf ∅ empty_mem_two ((h _ (hm (zfNat_mem_natSet.mpr hk)) (ZFSet.notMem_empty _)
    (hf.mono hqr)).2 (ZFSet.notMem_empty _))

/-- Extending a condition without values on `F`, so that an open property holds for all extensions
which are defined on `F`. -/
theorem exists_off {σ : Type*} [Preorder σ] {Γ : σ → ZFSet.{u} → Prop} (hr : r ∈ Cnd V B A e Y)
    (hf : Off e r F) (hΓ : ∀ a, ∀ s ∈ Cnd V B A e Y, s ⊆ r → Full e s F →
      ∃ a', a ≤ a' ∧ ∃ s' ∈ Cnd V B A e Y, s' ⊆ s ∧ Γ a' s')
    (hmono : ∀ a a' s s', Γ a s → a ≤ a' → s ∈ Cnd V B A e Y → s ⊆ r → s' ∈ Cnd V B A e Y →
      s' ⊆ s → Γ a' s') (a : σ) :
    ∃ a', a ≤ a' ∧ ∃ t ∈ Cnd V B A e Y, t ⊆ r ∧ Off e t F ∧
      ∀ s ∈ Cnd V B A e Y, s ⊆ t → Full e s F → Γ a' s := by
  obtain ⟨m, hm⟩ := setOf_subset F
  obtain ⟨a', h1, t, ht, h2, h3, h4⟩ := S.exists_decided
    (Γ := fun a s ↦ s ∈ Cnd V B A e Y ∧ s ⊆ r ∧ Γ a s) (p := r) (fun a s hs hsr ↦ by
      obtain ⟨s₁, hs₁, h1, h2⟩ := exists_full S hs F
      obtain ⟨a', ha, s', hs', h3, h4⟩ := hΓ a s₁ hs₁ (fun _ hx ↦ hsr (h1 hx)) h2
      exact ⟨a', ha, s', hs', fun _ hx ↦ h1 (h3 hx), hs', fun _ hx ↦ hsr (h1 (h3 hx)), h4⟩)
    (fun a a' s s' ⟨h1, h2, h3⟩ ha hs' hss ↦
      ⟨hs', fun _ hx ↦ h2 (hss hx), hmono a a' s s' h3 ha h1 h2 hs' hss⟩)
    hr (fun _ h ↦ h) (setOf_mem F) hm (forall_setOf.mpr hf) a
  exact ⟨a', h1, t, ht, h2, forall_setOf.mp h3, fun s hs hst hsF ↦
    (h4 s hs hst (forall_setOf.mpr hsF)).2.2⟩

/-- **Extending a state.** If all extensions of `r` defined on `F` are paired with `u`, then after
extending `r` without values on `F` they are paired with one extension of `u` by a label which is
good for a given requirement. -/
theorem exists_label (h : Tab C Ω (Cnd V B A e Y) T n r) (hr : r ∈ Cnd V B A e Y)
    (hf : Off e r F) (hd : Dcd e (Cnd V B A e Y) T r F u) (hn : n ≤ u.length) (hb : b ∈ Ω)
    (m : ℕ) : ∃ x, Good C b m x ∧ ∃ t ∈ Cnd V B A e Y, t ⊆ r ∧ Off e t F ∧
      Dcd e (Cnd V B A e Y) T t F (u ++ [x]) := by
  let _ : Preorder {x // Good C b m x} :=
    { le := fun x y ↦ Part x.val y.val
      lt := fun x y ↦ Part x.val y.val ∧ ¬ Part y.val x.val
      le_refl := fun x ↦ .refl _
      le_trans := fun _ _ _ h h' ↦ h.trans h' }
  obtain ⟨x₀, hx₀⟩ := exists_good C b m
  obtain ⟨x, -, t, ht, h1, h2, h3⟩ := exists_off S (σ := {x // Good C b m x})
    (Γ := fun x s ↦ ZFSet.pair s (nd (u ++ [x.val])) ∈ T) hr hf (fun x s hs hsr hsF ↦ by
      obtain ⟨s', hs', h1, y, hy, h2⟩ := h.ext s hs hsr u hn (hd s hs hsr hsF) b hb m
      obtain ⟨z, hz, h3, h4⟩ := exists_join x.property hy
      exact ⟨⟨z, hz⟩, h3, s', hs', h1, h.last hs' hn h4 h2⟩)
    (fun x y s s' hT hxy hs hsr hs' hss ↦ h.last hs' hn hxy (h.down s hs hsr s' hs' hss _ hT))
    ⟨x₀, hx₀⟩
  exact ⟨x.val, x.property, t, ht, h1, h2, h3⟩

end Extend

/-- A row of the tower which almost avoids the domains of all members of a sequence. -/
theorem exists_index (S : Setting V B A e Y) (h : ArithModel V θ N)
    (hP : Params N (Cnd V B A e Y) A e) (hB : B ∈ N) (hg : g ∈ N)
    (hgP : ∀ a, cond g a ∈ Cnd V B A e Y) :
    ∃ i ∈ N, i ∈ aleph1In V ∧ ∀ a, ∀ᶠ k : ℕ in Filter.atTop,
      ZFSet.pair i (zfNat k) ∈ B → Free e (cond g a) (zfNat k) := by
  have hne := h.nonempty
  have hω := h.omega
  have hm := h.model
  have h1 : aleph1In V ∈ N :=
    elemSubmodel_aleph1In_mem hm.mem hm.regular hm.large hm.elem.2.2 hne
  have h2 := hP.carrier
  let R i := ∀ a ∈ ZFSet.omega.{u}, ∃ r ∈ Cnd V B A e Y, IsCond g a r ∧ ∃ K ∈ ZFSet.omega.{u},
    ∀ k ∈ ZFSet.omega.{u}, k ∉ K → ZFSet.pair i k ∈ B → Free e r k
  have hRi (i) : R i ↔ ∀ a, ∀ᶠ k : ℕ in Filter.atTop,
      ZFSet.pair i (zfNat k) ∈ B → Free e (cond g a) (zfNat k) := by
    constructor
    · intro h a
      obtain ⟨r, hr, har, K, hK, h⟩ := h _ (zfNat_mem_omega a)
      obtain ⟨K, rfl⟩ := mem_omega_iff.mp hK
      obtain rfl := (isCond_iff (hP.sub r hr)).mp har
      filter_upwards [Filter.eventually_ge_atTop K] with k hk
      exact h _ (zfNat_mem_omega k) fun h' ↦ absurd (zfNat_mem_iff.mp h') (by omega)
    · intro h a ha
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp (h a)
      refine ⟨_, hgP a, (isCond_iff (hP.sub _ (hgP a))).mpr rfl, _, zfNat_mem_omega K,
        fun k hk hkK ↦ ?_⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact hK k (by by_contra h'; exact hkK (zfNat_mem_iff.mpr (by omega)))
  obtain ⟨i, hi, h3⟩ := hm.pick (sep_mem_model hm h1 (R := R) (by
    unfold R
    bdef hne [bdef_isCond h hP (.const hg) _ _, bdef_free h hP _ _])) (by
    have hgV := hm.trans hg
    have hrV := hm.trans hP.seqs
    have hBV := S.memB
    have hf := definable_free S.meme
    have hC := S.memC
    obtain ⟨α, hα, h4⟩ := exists_countable_bound (N := V) omega_mem isCountableIn_omega
      (R := fun a i ↦ ∃ r ∈ Cnd V B A e Y, (∀ s ∈ rndBinSeqs.{u}, s ∈ r ↔ ZFSet.pair a s ∈ g) ∧
        Ev fun k ↦ ZFSet.pair i k ∈ B → Free e r k) (by unfold Ev; zfdef [hf]) fun a ha ↦ by
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
        obtain ⟨i, hi, h5⟩ := (S.mem_iff.mp (hgP a)).2.2.2.2.1
        exact ⟨i, hi, _, hgP a, (isCond_iff (hP.sub _ (hgP a))).mpr rfl, h5⟩
    refine ⟨α, ZFSet.mem_sep.mpr ⟨hα, (hRi α).mpr fun a ↦ ?_⟩⟩
    obtain ⟨j, hj, r, hr, h5, h6⟩ := h4 _ (zfNat_mem_omega a)
    obtain rfl := (isCond_iff (hP.sub r hr)).mp h5
    exact S.index_mono hα (.inr hj) (ev_iff.mp h6))
  obtain ⟨hi1, h3⟩ := ZFSet.mem_sep.mp h3
  exact ⟨i, hi, hi1, (hRi i).mp h3⟩

/-- Conditions can be extended to be defined almost everywhere on a row of `A`. -/
theorem exists_alm (S : Setting V B A e Y) (hr : r ∈ Cnd V B A e Y) (hf : Off e r F)
    (hl : l ∈ aleph1In V) : ∃ t ∈ Cnd V B A e Y, t ⊆ r ∧ Off e t F ∧ Alm A e l t := by
  obtain ⟨m, hm⟩ := setOf_subset F
  obtain ⟨t, ht, htr, h1, h2⟩ := S.exists_decide hr (setOf_mem F) hl hm
  refine ⟨t, ht, htr, fun k hk ↦ h1 _ (zfNat_mem_omega k)
    (fun _ ↦ zfNat_mem_natSet.mpr hk) (hf k hk), ?_⟩
  obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp h2
  refine ⟨_, zfNat_mem_omega K, fun k hk hkK ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact hK k (by by_contra h'; exact hkK (zfNat_mem_iff.mpr (by omega)))

/-- The trees of walks through a closed sequence are positive. -/
theorem rich_sysOf (S : Setting V B A e Y) (hg : Closed (Cnd V B A e Y) A e U T l g₀ g)
    (hi : ∀ a, ∀ᶠ k : ℕ in Filter.atTop,
      ZFSet.pair i (zfNat k) ∈ B → Free e (cond g a) (zfNat k))
    (hl : l ∈ aleph1In V) (hU : Tab C Ω (Cnd V B A e Y) U n₀ p)
    (hT : ∀ n c, Tab C Ω (Cnd V B A e Y) (shade (Cnd V B A e Y) T [] n c) n p) {n c : ℕ}
    (hn : n₀ ≤ n) :
    Rich C Ω (sysOf B e i g) (decOf (Cnd V B A e Y) e U T p g n c) n := by
  have hb := hU.inter (hT n c) hn
  refine ⟨fun s u hu ⟨h1, h2⟩ hf F hF hFf b hbΩ m ↦ ?_, fun a ↦ ?_,
    fun s u x y hu hxy ⟨h1, h2⟩ ↦ ⟨h1, fun t ht hts hf ↦ ?_⟩⟩
  · have hf' : Off e (cond g s.1) F := fun k hk ↦ not_not.mp (hFf k hk)
    obtain ⟨x, hx, t, ht, h3, h4, h5⟩ := exists_label S (hb.below h1) (hg.mem _) hf'
      (h2.mono (fun _ h ↦ h) hF) hu hbΩ m
    obtain ⟨t', ht', h6, h7, h8⟩ := exists_alm S ht h4 hl
    obtain ⟨a', ha'⟩ := hg.ext s.1 F (u ++ [x]) n c ⟨t', ht', fun _ h ↦ h3 (h6 h), h7,
      h5.mono h6 (fun _ h ↦ h), h8⟩
    exact ⟨a', x, hx, ha'.sub, fun k hk ↦ not_not.mpr (ha'.off k hk),
      fun _ h ↦ h1 (ha'.sub h), ha'.dcd⟩
  · obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp (hi a)
    refine ⟨K, fun k hk hr ↦ ?_⟩
    by_contra h
    exact hk (hK k (by omega) hr)
  · exact hb.last ht hu hxy (h2 t ht hts hf)

end TopologyByExample.Forcing.OneSidedLines
