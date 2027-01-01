/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.Fusion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Pruning a system to avoid a single task

At each retained node, a task which is not good has a finite set witnessing its failure.
The norms available in a fusion allow its successors to avoid the witnesses for a single task
while keeping the requested norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R O W K θ f E₀ a₀ : ZFSet.{u}}
  {s : ℕ → ZFSet.{u}} {task n : ℕ}

/-- If the root is not good for a task, a fusion with at least `2 * n` diagonal norm has
an extension avoiding every node good for that task. Its domain remains the union of the domains
of the fusion sequence. -/
theorem exists_thinned_avoiding_good (hT : IsThinTree V T R) (hG : IsGuide V T R O θ K)
    (hW : IsSettledSet V T R K W) (hWV : W ∈ V) (hf : f ∈ V)
    (hsf : ∀ j q, ZFSet.pair (zfNat j) q ∈ f ↔ q = s j)
    (hs : ∀ j, s j ∈ K ∧ s j ∈ conds V T R)
    (hfs : IsFusionSeq T R s)
    (hroom : ∀ j E a, Nd (s j) j E a → Norm T R (s (j + 1)) (2 * n) j E a)
    (hroot : Nd (s 0) 0 E₀ a₀) (hbad : ¬ Good V T R K W task n (s 0) E₀ a₀) :
    ∃ q ∈ conds V T R, (∀ j, Below q (s j)) ∧ (∀ x, InDom q x ↔ ∃ j, InDom (s j) x) ∧
      NormFrom T R q n 0 ∧ ∀ j E a, Nd q j E a →
        Nd (s j) j E a ∧ ¬ Good V T R K W task n (s j) E a := by
  have hKV : K ∈ V := hG.model.elem.1
  have hsV j : s j ∈ V := ((mem_conds hT.mem).mp (hs j).2).1
  obtain ⟨L, hLV, hL⟩ := exists_limit hT.mem hf hsf hfs.sys
  have hLs := hfs.isSys_limit hL
  let Keep (j : ℕ) (E a : ZFSet.{u}) : Prop :=
    ∀ k ≤ j, ∀ F ∈ V, ∀ b ∈ V, Nd L k F b → Above F b E a →
      ∀ p ∈ V, ZFSet.pair (zfNat k) p ∈ f → ¬ Good V T R K W task n p F b
  have hKeep {j E a} : Keep j E a ↔
      ∀ k ≤ j, ∀ F b, Nd L k F b → Above F b E a → ¬ Good V T R K W task n (s k) F b := by
    constructor
    · intro h k hk F b hF hFb
      exact h k hk F (hF.mem_model hLV).1 b (hF.mem_model hLV).2 hF hFb (s k) (hsV k)
        ((hsf _ _).mpr rfl)
    · intro h k hk F _ b _ hF hFb p _ hp
      exact (hsf _ _).mp hp ▸ h k hk F b hF hFb
  have hdef : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ Keep (de ℕ (ρ 0)) (ρ 1) (ρ 2)) := by
    have hdg := @def_good V _ T R W K
    unfold Keep
    nddef [hdg hT.mem hT.rel_mem hKV hWV]
  obtain ⟨q, hqV, hqs, hqn⟩ := exists_thinned hT.mem hLV hLs hdef
  have hnorm j E a (hEa : Nd L j E a) (hK : Keep j E a) (k : ℕ)
      (hn : Norm T R (s (j + 1)) (k + n) j E a) : Norm T R q k j E a := by
    have hsEa := (hfs.nd_limit hL (Nat.le_succ j)).mp hEa
    have hZ : ∃ Z : Set ZFSet.{u}, (∀ z ∈ Z, z ∈ T) ∧ Z.encard ≤ n ∧
        ∀ E' a', Nd (s (j + 1)) (j + 1) E' a' → Above E a E' a' → Off R a' E Z →
          ¬ Good V T R K W task n (s (j + 1)) E' a' := by
      by_contra! hno
      exact (hKeep.mp hK j le_rfl E a hEa .refl)
        ((good_of_succ hT hG hW (hs (j + 1)).1 (hs (j + 1)).2 hsEa hno).mono (hfs.below j))
    obtain ⟨Z, hZT, hZn, hZ⟩ := hZ
    intro Y hY hk
    obtain ⟨E', a', h', ha', hoff⟩ := hn (Y ∪ Z)
      (fun z hz ↦ hz.elim (hY z) (hZT z))
      ((Set.encard_union_le _ _).trans ((add_le_add hk hZn).trans_eq (by simp)))
    have h'L := hL.nd.mpr h'
    refine ⟨E', a', (hqn _ _ _).mpr ⟨h'L, hKeep.mpr ?_⟩, ha',
      fun x hx hxE y hy ↦ hoff x hx hxE y (.inl hy)⟩
    intro i hi F b hF hab
    rcases Nat.le_succ_iff.mp hi with hi | rfl
    · obtain ⟨F', b', hF', ha⟩ := hLs.exists_pred hi hEa
      obtain ⟨rfl, rfl⟩ := hLs.eq_of_above hF hF' hab (ha.trans ha')
      exact hKeep.mp hK i hi F b hF ha
    · obtain ⟨rfl, rfl⟩ := hLs.eq_of_above hF h'L hab .refl
      exact hZ _ _ h' ha' fun x hx hxE y hy ↦ hoff x hx hxE y (.inr hy)
  have hbase j E a (hEa : Nd L j E a) (hK : Keep j E a) : Norm T R q n j E a :=
    hnorm j E a hEa hK n (by rw [← two_mul]; exact hroom j E a (hL.nd.mp hEa))
  have hthin : IsThinned T R L Keep q := by
    refine ⟨hqs, fun {j E a} ↦ hqn j E a, ?_, ?_, ?_,
      fun j E a hEa hK ↦ (hbase j E a hEa hK).mono (Nat.zero_le n)⟩
    · intro E a h
      refine hKeep.mpr fun k hk F b hF hab ↦ ?_
      have : k = 0 := Nat.le_zero.mp hk
      subst k
      obtain ⟨rfl, rfl⟩ := hLs.eq_of_above hF (hL.nd.mpr hroot) (by
        obtain ⟨E₁, a₁, _, he⟩ := hLs.root
        obtain ⟨rfl, rfl⟩ := he _ _ h
        obtain ⟨rfl, rfl⟩ := he _ _ (hL.nd.mpr hroot)
        exact hab) .refl
      exact hbad
    · intro j E a E' a' _ _ ha hK
      exact hKeep.mpr fun k hk F b hF hab ↦
        hKeep.mp hK k (hk.trans (Nat.le_succ j)) F b hF (hab.trans ha)
    · intro k
      obtain ⟨i, hi⟩ := hfs.norm (k + n)
      exact ⟨i, fun j hj E a hEa hK ↦ hnorm j E a hEa hK k (hi j hj E a (hL.nd.mp hEa))⟩
  exact ⟨q, (mem_conds hT.mem).mpr ⟨hqV, hthin.isSys hLs⟩,
    fun j ↦ (hthin.below hLs).trans (hfs.below_limit hL j),
    fun x ↦ (hthin.inDom_iff hLs).trans (hfs.inDom_limit hL),
    fun j _ E a hn ↦ hbase j E a (hthin.nd.mp hn).1 (hthin.nd.mp hn).2,
    fun j E a hn ↦ ⟨hL.nd.mp (hthin.nd.mp hn).1,
      hKeep.mp (hthin.nd.mp hn).2 j le_rfl E a (hthin.nd.mp hn).1 .refl⟩⟩

/-- A dense open set has finitely many predense answers below a rooted refinement, provided
there is a fusion anchored at that root with sufficient norms and covering the submodel's nodes. -/
theorem good_root_of_dense_fusion (hT : IsThinTree V T R) (hG : IsGuide V T R {∅} θ K)
    {D : ZFSet.{u}} (hD : D ∈ K) (hDsub : D ⊆ conds V T R)
    (hopen : ∀ r ∈ D, ∀ q ∈ conds V T R, Below q r → q ∈ D)
    (hdense : ∀ r ∈ conds V T R, ∃ d ∈ D, Below d r)
    (hO : ({∅} : ZFSet.{u}) ∈ K)
    (hcopy : HasCopies V T R {∅} K (fun _ ↦ True) ∅)
    (hf : f ∈ V) (hsf : ∀ j q, ZFSet.pair (zfNat j) q ∈ f ↔ q = s j)
    (hs : ∀ j, s j ∈ K ∧ s j ∈ conds V T R) (hfs : IsFusionSeq T R s)
    (hroom : ∀ j E a, Nd (s j) j E a → Norm T R (s (j + 1)) (2 * n) j E a)
    (hcover : ∀ x ∈ T, x ∈ K → ∃ j, InDom (s j) x)
    (hroot : Nd (s 0) 0 E₀ a₀) :
    Good V T R K (ZFSet.prod ZFSet.omega (D ∩ K)) 0 n (s 0) E₀ a₀ := by
  by_contra hbad
  have hK := hG.model
  let W := ZFSet.prod ZFSet.omega (D ∩ K)
  have hWV : W ∈ V := prod_mem omega_mem (inter_mem (hK.trans hD) hK.elem.1)
  have hW : IsSettledSet V T R K W := fun i g hg ↦ by
    obtain ⟨hgD, hgK⟩ := ZFSet.mem_inter.mp (ZFSet.pair_mem_prod.mp hg).2
    exact ⟨hgK, hDsub hgD⟩
  obtain ⟨q, hq, hqs, hqd, -, havoid⟩ := exists_thinned_avoiding_good hT hG hW hWV hf hsf hs
    hfs hroom hroot hbad
  obtain ⟨r, hrD, hrq⟩ := hdense q hq
  have hqS := ((mem_conds hT.mem).mp hq).2
  have hrS := ((mem_conds hT.mem).mp (hDsub hrD)).2
  obtain ⟨k₀, -, hk₀⟩ := hrS.exists_normFrom n 0
  obtain ⟨k₁, hk₁⟩ := hqS.exists_trace hrS hrq 0
  obtain ⟨E, a, hn⟩ := hrS.exists_nd (max k₀ k₁)
  obtain ⟨l, -, F, b, hF, ht⟩ := hk₁ _ (le_max_right _ _) E a hn
  obtain ⟨hFL, hbad'⟩ := havoid l F b hF
  refine hbad' (good_of_touch hT hG hW (hs l).1 (hs l).2
    (hK.prod_mem hD hO) (fun z hz ↦ ?_) (fun x o r' h h' h'' ↦ ?_)
    (S := fun _ ↦ True) (fun g hg o hgo _ ↦ ?_) hcopy (hDsub hrD)
    (ZFSet.pair_mem_prod.mpr ⟨hrD, ZFSet.mem_singleton.mpr rfl⟩) (hrq.trans (hqs l))
    (hk₀.mono le_rfl (le_max_left _ _)) hn hFL ?_ ?_)
  · obtain ⟨x, hx, o, ho, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hDsub hx, ho⟩
  · obtain ⟨hx, ho⟩ := ZFSet.pair_mem_prod.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hopen x hx r' h' h'', ho⟩
  · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero,
      ZFSet.mem_inter.mpr ⟨(ZFSet.pair_mem_prod.mp hgo).1, hg⟩⟩
  · exact ⟨ht.1, fun x hx hs ↦ ht.2.1 x hx ((hqs l).1 x hs),
      fun x hs ↦ ht.2.2 x ((hqs l).1 x hs)⟩
  · intro x hx hxK
    exact (ht.2.2 x ((hqd x).mpr (hcover x (hrS.sub hn (hrS.mem hn hx)) hxK))).mp hx

assert_standard_axioms exists_thinned_avoiding_good
assert_standard_axioms good_root_of_dense_fusion

end TopologyByExample.Forcing.CompactLSpaces
