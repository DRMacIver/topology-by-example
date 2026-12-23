/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionQSet.Lists
import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Walks through coding conditions

The members of a closed sequence of coding conditions are the functions of a system of states. The
relations of this system are arithmetical in the submodel, and its trees of walks are positive.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight BoundedQSet Encodable PPointLimit PartitionForcing
  ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N C Ω B A e Y P U T l p g g₀ i r : ZFSet.{u}}
  {n₀ : ℕ} {F : List ℕ}

/-- The system given by a sequence of conditions and a row of `B`. -/
def sysOf (B e i g : ZFSet.{u}) : Sys where
  le a b := cond g a ⊆ cond g b
  dom a k := ¬ Free e (cond g a) (zfNat k)
  row k := ZFSet.pair i (zfNat k) ∈ B

/-- The states of the system below `p` which decide a node. -/
def decOf (P e U T p g : ZFSet.{u}) (n c : ℕ) (s : St) (u : Node) : Prop :=
  cond g s.1 ⊆ p ∧ Dcd e P (both P U T n c) (cond g s.1) s.2 u

/-- Entering the state `s` at the node `u` from a state of the family `G`. -/
def entOf (P A e U T l g₀ g : ZFSet.{u}) (G : Set (Node × St)) (u : Node) (s : St) (K : ℕ) : Prop :=
  ∃ a, (u, (a, s.2)) ∈ G ∧ Reach P A e U T l (cond g₀ a) s.2 u u.length K (cond g s.1)

section Arithmetical

variable (h : ArithModel V θ N) (hP : Params N P A e)

include h hP

private theorem ar_sub (hg : g ∈ N) (hg₀ : g₀ ∈ N) :
    Ar (reals N) fun p : ℕ × ℕ ↦ cond g p.1 ⊆ cond g₀ p.2 := by
  have hne := h.nonempty
  have h1 := hP.seqs
  refine Ar.of_iff (ar_four h (R := fun a b _ _ ↦ ∀ s ∈ rndBinSeqs.{u}, ZFSet.pair a s ∈ g →
    ZFSet.pair b s ∈ g₀) (fun i j k l ↦ by bdef hne) .fst .snd .fst .fst) fun p ↦ ?_
  simp only [cond]
  constructor
  · intro h s hs
    obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hs
    exact ZFSet.mem_sep.mpr ⟨h1, h s h1 h2⟩
  · intro h s hs hsg
    exact (ZFSet.mem_sep.mp (h (ZFSet.mem_sep.mpr ⟨hs, hsg⟩))).2

private theorem ar_with (hg : g ∈ N) (hgP : ∀ a, cond g a ∈ P)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : ∀ i j k l, BDef N fun ρ ↦ R (ρ i) (ρ j) (ρ k) (ρ l)) {α : Type*} [Primcodable α]
    {f₁ f₂ f₃ f₄ : α → ℕ} (h₁ : Primrec f₁) (h₂ : Primrec f₂) (h₃ : Primrec f₃)
    (h₄ : Primrec f₄) :
    Ar (reals N) fun a ↦ R (cond g (f₁ a)) (zfNat (f₂ a)) (zfNat (f₃ a)) (zfNat (f₄ a)) := by
  have hne := h.nonempty
  have h1 := hP.carrier
  refine Ar.of_iff (ar_four h (R := fun a b c d ↦ ∃ r ∈ P, IsCond g a r ∧ R r b c d)
    (fun i j k l ↦ by bdef hne [bdef_isCond h hP (.const hg) _ _, hR _ _ _ _]) h₁ h₂ h₃ h₄)
    fun a ↦ ?_
  constructor
  · rintro ⟨r, hr, h2, h3⟩
    rwa [← (isCond_iff (hP.sub r hr)).mp h2]
  · exact fun h ↦ ⟨_, hgP _, (isCond_iff (hP.sub _ (hgP _))).mpr rfl, h⟩

/-- The relations of the system are arithmetical in the submodel. -/
theorem arith_sysOf (hg : g ∈ N) (hgP : ∀ a, cond g a ∈ P) (hB : B ∈ N) (hi : i ∈ N) :
    (sysOf B e i g).Arith (reals N) where
  le := ar_sub h hP hg hg
  dom := (ar_with h hP hg hgP (R := fun r k _ _ ↦ ¬ Free e r k)
    (fun i j _ _ ↦ (bdef_free h hP i j).not) .fst .snd .fst .fst)
  row := by
    have hne := h.nonempty
    exact ar_four h (R := fun k _ _ _ ↦ ZFSet.pair i k ∈ B) (fun _ _ _ _ ↦ by bdef hne)
      .id .id .id .id

/-- Deciding a node is arithmetical in the submodel. -/
theorem arDec_decOf (hg : g ∈ N) (hgP : ∀ a, cond g a ∈ P) (hU : U ∈ N) (hT : T ∈ N)
    (hp : p ∈ N) : ArDec (reals N) (decOf P e U T p g) := by
  have hne := h.nonempty
  have h𝒩 := h.arithClosed
  obtain ⟨D, hD, hDd⟩ := exists_dcd h hP hU hT
  have hs : Primrec fun q : ((ℕ × ℕ) × St) × Node ↦ q.1.2 := Primrec.snd.comp .fst
  have hn : Primrec fun q : ((ℕ × ℕ) × St) × Node ↦ q.1.1 := Primrec.fst.comp .fst
  have h1 := ar_with h hP hg hgP (R := fun r _ _ _ ↦ ∀ z ∈ r, z ∈ p) (fun _ _ _ _ ↦ by bdef hne)
    (Primrec.fst.comp hs) (Primrec.fst.comp hs) (Primrec.fst.comp hs) (Primrec.fst.comp hs)
  have h2 := ar_with h hP hg hgP hDd (Primrec.fst.comp hs)
    (Primrec.encode.comp (Primrec.snd.comp hs)) (Primrec.encode.comp .snd)
    (Primrec.encode.comp (Primrec.list_cons.comp (Primrec.fst.comp hn) (Primrec.list_cons.comp
      (Primrec.snd.comp hn) (.const []))))
  exact Ar.of_iff (h1.and h𝒩 h2) fun q ↦ and_congr ⟨fun h z hz ↦ h z hz, fun h z hz ↦ h hz⟩
    (hD (cond g q.1.2.1) q.1.2.2 q.2 [q.1.1.1, q.1.1.2])

/-- Entering a state is arithmetical in the submodel. -/
theorem ar_entOf (hg : g ∈ N) (hgP : ∀ a, cond g a ∈ P) (hU : U ∈ N) (hT : T ∈ N) (hl : l ∈ N)
    (hg₀ : g₀ ∈ N) {G : Set (Node × St)} (hG : Ar (reals N) (· ∈ G)) :
    Ar (reals N) fun q : (Node × St) × ℕ ↦ entOf P A e U T l g₀ g G q.1.1 q.1.2 q.2 := by
  have h𝒩 := h.arithClosed
  obtain ⟨D, hD, hDd⟩ := exists_dcd h hP hU hT
  have hu : Primrec fun q : ((Node × St) × ℕ) × ℕ ↦ q.1.1.1 :=
    Primrec.fst.comp (Primrec.fst.comp .fst)
  have hs : Primrec fun q : ((Node × St) × ℕ) × ℕ ↦ q.1.1.2 :=
    Primrec.snd.comp (Primrec.fst.comp .fst)
  have hK : Primrec fun q : ((Node × St) × ℕ) × ℕ ↦ q.1.2 := Primrec.snd.comp .fst
  have ha := Primrec.fst.comp hs
  have h1 : Ar (reals N) fun q : ((Node × St) × ℕ) × ℕ ↦ (q.1.1.1, (q.2, q.1.1.2.2)) ∈ G :=
    hG.comp h𝒩 (Primrec.pair hu (Primrec.pair .snd (Primrec.snd.comp hs)))
  have h2 := ar_comp₂ h𝒩 (R := fun a b ↦ cond g a ⊆ cond g₀ b) (ar_sub h hP hg hg₀) ha .snd
  have h3 : Ar (reals N) fun q : (((Node × St) × ℕ) × ℕ) × ℕ ↦
      Free e (cond g q.1.1.1.2.1) (zfNat q.2) :=
    ar_with h hP hg hgP (R := fun r k _ _ ↦ Free e r k) (fun i j _ _ ↦ bdef_free h hP i j)
      (ha.comp .fst) .snd .snd .snd
  have h4 : Ar (reals N) fun q : ((Node × St) × ℕ) × ℕ ↦ ∀ k : ℕ, k ∈ q.1.1.2.2 →
      Free e (cond g q.1.1.2.1) (zfNat k) :=
    .all h𝒩 (.imp h𝒩 (.listMem h𝒩 .snd (Primrec.snd.comp (hs.comp .fst))) h3)
  have h5 := ar_with h hP hg hgP hDd ha (Primrec.encode.comp (Primrec.snd.comp hs))
    (Primrec.encode.comp hu) (Primrec.encode.comp (Primrec.list_cons.comp
      (Primrec.list_length.comp hu) (Primrec.list_cons.comp hK (.const []))))
  have h6 := ar_with h hP hg hgP (R := fun r _ _ _ ↦ Alm A e l r) (fun i _ _ _ ↦ bdef_alm h hP hl i)
    ha ha ha ha
  refine .ex h𝒩 (h1.and h𝒩 (Ar.of_iff (.and h𝒩 h2 (.and h𝒩 h4 (.and h𝒩 h5 h6))) fun q ↦ ?_))
  have h7 := hD (cond g q.1.1.2.1) q.1.1.2.2 q.1.1.1 [q.1.1.1.length, q.1.2]
  exact ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, h7.mp c, d⟩, fun ⟨a, b, c, d⟩ ↦ ⟨a, b, h7.mpr c, d⟩⟩

end Arithmetical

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
  refine ⟨t, ht, htr, fun k hk ↦ h1 _ (zfNat_mem_natSet.mpr hk) (hf k hk), ?_⟩
  obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp h2
  refine ⟨_, zfNat_mem_omega K, fun k hk hkK ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact hK k (by by_contra h'; exact hkK (zfNat_mem_iff.mpr (by omega)))

/-- The table with a second node is closed under replacing labels by larger ones. -/
theorem both_last {s : ZFSet.{u}} (h : Tab C Ω P U n₀ p) {w : Node} {n c x y : ℕ}
    (hn : n₀ ≤ w.length) (hw : n = w.length + 1) (hxy : PartitionTight.Part x y)
    (hs : ZFSet.pair s (nd (w ++ [x])) ∈ both P U T n c) :
    ZFSet.pair s (nd (w ++ [y])) ∈ both P U T n c := by
  obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp hs
  obtain ⟨hsP, v, h3, h4, h5, h6⟩ := mem_shade.mp h2
  refine ZFSet.mem_inter.mpr ⟨h.last hsP hn hxy h1, mem_shade.mpr ⟨hsP, v, h3,
    ⟨by rw [h4.1]; simp, fun j a b hj ha _ ↦ ?_⟩, h5, h6⟩⟩
  have := (List.getElem?_eq_some_iff.mp ha).1
  rw [h4.1] at this
  simp at this
  omega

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
    obtain ⟨x, hx, t, ht, h3, h4, h5⟩ := (hb.below h1).exists_dcd S (hg.mem _) hf'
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

end TopologyByExample.Forcing.PartitionQSet
