/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Basic
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Sacks.Tree

/-!
# Forcing with a Souslin tree removes the uncountable `Q`-sets

Let `S` be a Souslin tree in `M`, `B` the generic branch, and `e : ω₁ → 2^ω` an injection in
`M[B]`. Its values belong to `M`. In `M` there is `g : ω₁ → ω₁` such that all nodes of height at
least `g(ξ)` decide `e(ξ)`, and `ξ < g(ξ)`. Let `A = {e(ξ) : B(g(ξ)) = 1}`. If `A` were the trace
of a countable union of closed sets, a code `c` of the union would belong to `M`, as no reals are
added. Above any node `s` take `ξ` of the height of `s` and a node `r` above `s` of height `g(ξ)`.
It decides `e(ξ)`, and hence whether the union coded by `c` contains `e(ξ)`, but not the bit
`B(g(ξ))`. So a further extension refutes the equation. Hence no uncountable set of reals in
`M[B]` is a `Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The node `t` decides that the function named by `E` takes the value `x` at `ξ`. -/
private def Decides (Z E t ξ x : ZFSet.{u}) : Prop :=
  ∃ z ∈ Z, z = ZFSet.pair ξ x ∧ ZFSet.pair t z ∈ E

/-- The node `t` decides the value at `ξ`, or decides that there is none in `C`. -/
private def Settles (S C Z E ξ t : ZFSet.{u}) : Prop :=
  (∃ x ∈ C, Decides Z E t ξ x) ∨ ∀ y ∈ S, t ⊆ y → ∀ x ∈ C, ¬ Decides Z E y ξ x

/-- The point `x` belongs to the union of the closed sets with trees the rows of `c`. -/
private def InRows (c x : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∀ s ∈ rndBinSeqs, s ⊆ x → ZFSet.pair n s ∈ c

/-- The node `t` shows that the bits of the branch along `g` do not agree with the rows of `c`. -/
private def Refutes (S C Z E g c t : ZFSet.{u}) (w : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ w, ∃ δ ∈ dom t, ZFSet.pair ξ δ ∈ g ∧
    ((∀ y ∈ S, t ⊆ y → ∀ x ∈ C, ¬ Decides Z E y ξ x) ∨
      ∃ x ∈ C, Decides Z E t ξ x ∧ ¬ (ZFSet.pair δ (zfNat 1) ∈ t ↔ InRows c x))

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S C Z E g c : ZFSet.{u}}

private theorem definable2_settles (hS : S ∈ M) (hC : C ∈ M) (hZ : Z ∈ M) (hE : E ∈ M) :
    Definable2 M (Settles S C Z E) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (∃ x ∈ ρ 3, ∃ z ∈ ρ 5, z = ZFSet.pair (ρ 0) x ∧ ZFSet.pair (ρ 1) z ∈ ρ 4) ∨
      ∀ y ∈ ρ 2, ρ 1 ⊆ y → ∀ x ∈ ρ 3, ¬ ∃ z ∈ ρ 5, z = ZFSet.pair (ρ 0) x ∧
        ZFSet.pair y z ∈ ρ 4) :=
    (PureDelta0.bex 3 (PureDelta0.bex 6 ((PureDelta0.isPair 2 1 0).and
      (PureDelta0.pair_mem 3 0 6)))).or
      (PureDelta0.ball 2 ((PureDelta0.subset 2 0).imp (PureDelta0.ball 4
        (PureDelta0.bex 7 ((PureDelta0.isPair 3 1 0).and (PureDelta0.pair_mem 2 0 7))).not)))
  exact (h.toDefinable2 (M := M) [S, C, E, Z] (by simp [hS, hC, hZ, hE])).of_iff
    fun _ _ ↦ Iff.rfl

private theorem definable1_refutes {w : ZFSet.{u}} (hS : S ∈ M) (hC : C ∈ M) (hZ : Z ∈ M)
    (hE : E ∈ M) (hg : g ∈ M) (hc : c ∈ M) (hw : w ∈ M) :
    Definable1 M (fun t ↦ Refutes S C Z E g c t w) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ ξ ∈ ρ 1, ∃ δ ∈ dom (ρ 0), ZFSet.pair ξ δ ∈ ρ 5 ∧
        ((∀ y ∈ ρ 2, ρ 0 ⊆ y → ∀ x ∈ ρ 3, ¬ ∃ z ∈ ρ 10, z = ZFSet.pair ξ x ∧
          ZFSet.pair y z ∈ ρ 4) ∨
        ∃ x ∈ ρ 3, (∃ z ∈ ρ 10, z = ZFSet.pair ξ x ∧ ZFSet.pair (ρ 0) z ∈ ρ 4) ∧
          ¬ (ZFSet.pair δ (ρ 9) ∈ ρ 0 ↔
            ∃ n ∈ ρ 6, ∀ s ∈ ρ 7, s ⊆ x → ZFSet.pair n s ∈ ρ 8))) :=
    PureDelta0.bex 1 (PureDelta0.bex_dom 1 ((PureDelta0.pair_mem 1 0 7).and
      ((PureDelta0.ball 4 ((PureDelta0.subset 3 0).imp (PureDelta0.ball 6
        (PureDelta0.bex 14 ((PureDelta0.isPair 4 1 0).and (PureDelta0.pair_mem 2 0 9))).not))).or
      (PureDelta0.bex 5 ((PureDelta0.bex 13 ((PureDelta0.isPair 3 1 0).and
        (PureDelta0.pair_mem 4 0 8))).and (((PureDelta0.pair_mem 1 12 3).iff
          (PureDelta0.bex 9 (PureDelta0.ball 11 ((PureDelta0.subset 0 2).imp
            (PureDelta0.pair_mem 1 0 13))))).not))))))
  exact (h.toDefinable1 (M := M) [w, S, C, E, g, ZFSet.omega, rndBinSeqs, c, zfNat 1, Z]
    (by simp [hS, hC, hZ, hE, hg, hc, hw, omega_mem (M := M), rndBinSeqs_mem (M := M),
      trans (M := M) omega_mem (zfNat_mem_omega 1)])).of_iff fun _ _ ↦ Iff.rfl

variable (hmono : ∀ p ∈ S, ∀ q ∈ S, p ⊆ q → ∀ z, ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E)

include hmono in
private theorem Decides.mono' {p q ξ x : ZFSet.{u}} (hp : p ∈ S) (hq : q ∈ S) (hpq : p ⊆ q)
    (h : Decides Z E p ξ x) : Decides Z E q ξ x :=
  let ⟨z, hz, he, h⟩ := h
  ⟨z, hz, he, hmono p hp q hq hpq z h⟩

include hmono in
/-- A function assigning to `ξ` a level beyond `ξ` at which the value at `ξ` is settled. -/
private theorem exists_settling_level (hS : S ∈ M) (hT : IsBinarySouslinTreeIn M S) (hC : C ∈ M)
    (hZ : Z ∈ M) (hE : E ∈ M) :
    ∃ g ∈ M, ZFSet.IsFunc (aleph1In M) (aleph1In M) g ∧
      ∀ ξ δ, ZFSet.pair ξ δ ∈ g → ξ ∈ δ ∧ ∀ t ∈ S, δ ⊆ dom t → Settles S C Z E ξ t := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have ho := isOrdinal_aleph1In (M := M)
  have hD := definable2_settles hS hC hZ hE
  refine Singular.select_rel h1 h1 ?_ fun ξ hξ ↦ ?_
  · exact ((PureDelta0.mem 0 1).toDefinablePred.and (DefinablePred.ball_const trans hS
      ((PureDelta0.ball 2 (PureDelta0.mem_dom 0 1)).toDefinablePred.imp
        (hD.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ ↦ Iff.rfl
  · obtain ⟨γ, hγ, h⟩ := hT.exists_level hS (P := Settles S C Z E ξ)
      (hD.spec (trans h1 hξ) |>.of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ])
      (by
        rintro y hy z hz hyz (⟨x, hx, h⟩ | h)
        · exact .inl ⟨x, hx, h.mono' hmono hy hz hyz⟩
        · exact .inr fun v hv hzv ↦ h v hv fun _ hx ↦ hzv (hyz hx))
      (fun t ht ↦ by
        by_cases h : ∃ y ∈ S, t ⊆ y ∧ ∃ x ∈ C, Decides Z E y ξ x
        · obtain ⟨y, hy, hty, h⟩ := h
          exact ⟨y, hy, hty, .inl h⟩
        · push Not at h
          exact ⟨t, ht, fun _ h ↦ h, .inr h⟩)
    have hs := isLimitOrdinal_aleph1In.2.2 ξ hξ
    rcases (ho.mem hγ).mem_trichotomous (ho.mem hs) with hlt | rfl | hgt
    · exact ⟨_, hs, ZFSet.mem_insert _ _, fun t ht hd ↦ h t ht fun _ hx ↦
        hd ((ho.mem hs).isTransitive _ hlt hx)⟩
    · exact ⟨_, hs, ZFSet.mem_insert _ _, h⟩
    · exact ⟨γ, hγ, (ho.mem hγ).isTransitive _ hgt (ZFSet.mem_insert _ _), h⟩

include hmono in
/-- The nodes refuting a given code are dense. -/
private theorem exists_refutes (hT : IsBinarySouslinTreeIn M S)
    (hgf : ZFSet.IsFunc (aleph1In M) (aleph1In M) g)
    (hg : ∀ ξ δ, ZFSet.pair ξ δ ∈ g → ξ ∈ δ ∧ ∀ t ∈ S, δ ⊆ dom t → Settles S C Z E ξ t)
    {q : ZFSet.{u}} (hq : q ∈ S) :
    ∃ t ∈ S, q ⊆ t ∧ Refutes S C Z E g c t (aleph1In M) := by
  have hξ := hT.isOrdinal_dom hq
  obtain ⟨δ, hδ, -⟩ := hgf.2 _ hξ
  have hδ1 := (ZFSet.pair_mem_prod.mp (hgf.1 hδ)).2
  obtain ⟨hξδ, hset⟩ := hg _ _ hδ
  have hδo := isOrdinal_aleph1In.mem hδ1
  obtain ⟨r, hr, hrd, hqr⟩ := hT.2.2.2.2.1 q hq δ hδ1 (hδo.isTransitive _ hξδ)
  have hbit (v : ZFSet.{u}) (hv : v ∈ zfNat.{u} 2) := hT.2.2.2.1 r hr v hv
  rw [hrd] at hbit
  have hrs (v : ZFSet.{u}) : r ⊆ insert (ZFSet.pair δ v) r := fun _ h ↦
    ZFSet.mem_insert_iff.mpr (.inr h)
  have hdom (v : ZFSet.{u}) : δ ∈ dom (insert (ZFSet.pair δ v) r) :=
    mem_dom.mpr ⟨v, ZFSet.mem_insert _ _⟩
  have hnot (v : ZFSet.{u}) : ZFSet.pair δ v ∉ r := fun h ↦
    ZFSet.mem_irrefl δ (by simpa only [hrd] using mem_dom.mpr ⟨v, h⟩)
  have h0 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h1 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have h01 : zfNat.{u} 1 ≠ zfNat.{u} 0 := fun h ↦ by simpa using zfNat_injective h
  rcases hset r hr (hrd ▸ fun _ h ↦ h) with ⟨x, hx, hd⟩ | hno
  · by_cases hin : InRows c x
    · refine ⟨_, hbit _ h0, fun _ h ↦ hrs _ (hqr h), _, hξ, δ, hdom _, hδ,
        .inr ⟨x, hx, hd.mono' hmono hr (hbit _ h0) (hrs _), fun h ↦ ?_⟩⟩
      rcases ZFSet.mem_insert_iff.mp (h.mpr hin) with h | h
      · exact h01 (ZFSet.pair_inj.mp h).2
      · exact hnot _ h
    · exact ⟨_, hbit _ h1, fun _ h ↦ hrs _ (hqr h), _, hξ, δ, hdom _, hδ,
        .inr ⟨x, hx, hd.mono' hmono hr (hbit _ h1) (hrs _), fun h ↦
          hin (h.mp (ZFSet.mem_insert _ _))⟩⟩
  · exact ⟨_, hbit _ h0, fun _ h ↦ hrs _ (hqr h), _, hξ, δ, hdom _, hδ,
      .inl fun y hy hsy ↦ hno y hy fun _ h ↦ hsy (hrs _ h)⟩

end Ground

variable (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
  (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)

/-- The points of Cantor space are the same after forcing with a Souslin tree. -/
theorem souslinTree_cantorRealsIn_eq :
    cantorRealsIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier =
      cantorRealsIn M.carrier := by
  have h2 : zfNat.{u} 2 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 2)
  have hP : ZFSet.prod ZFSet.omega (zfNat.{u} 2) ∈ M.carrier := prod_mem omega_mem h2
  have hs : M.carrier ⊆ (M.extend (b3SouslinTreePoset S hS hT) hG).carrier :=
    subset_genericExtension _ hG.one_mem
  ext x
  unfold cantorRealsIn
  rw [mem_funsIn omega_mem h2, mem_funsIn omega_mem (hs h2)]
  exact ⟨fun ⟨hx, hf⟩ ↦ ⟨souslinTree_subset_mem M hS hT hG hx hP
    (isCountableIn_prod omega_mem h2 isCountableIn_omega
      (isCountableIn_of_subset h2 omega_mem (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2))
        isCountableIn_omega)) hf.1, hf⟩, fun ⟨hx, hf⟩ ↦ ⟨hs hx, hf⟩⟩

/-- A union of countably many closed sets in the extension is coded in the ground model. -/
private theorem exists_rows {ℱ : ZFSet.{u}}
    (hℱ : ℱ ∈ (M.extend (b3SouslinTreePoset S hS hT) hG).carrier)
    (hc : IsCountableIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ℱ) :
    ∃ c ∈ M.carrier, ∀ x, (∃ T ∈ ℱ, InTreeBody x T) ↔ InRows c x := by
  let N := (M.extend (b3SouslinTreePoset S hS hT) hG).carrier
  obtain ⟨j, hj, hji⟩ := hc
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  let R (n s : ZFSet.{u}) := ∃ T ∈ ℱ, ZFSet.pair T n ∈ j ∧ s ∈ T
  have hR : Definable2 N R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        ∃ T ∈ ρ 2, ZFSet.pair T (ρ 0) ∈ ρ 3 ∧ ρ 1 ∈ T) :=
      PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and (PureDelta0.mem 2 0))
    exact (h.toDefinable2 (M := N) [ℱ, j] (by simp [N, hℱ, hj])).of_iff fun _ _ ↦ Iff.rfl
  let c := ZFSet.pairSep R ZFSet.omega rndBinSeqs
  have hcm (n s : ZFSet.{u}) : ZFSet.pair n s ∈ c ↔ n ∈ ZFSet.omega ∧ s ∈ rndBinSeqs ∧ R n s := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨n, ha, s, hb, rfl, h⟩⟩
  refine ⟨c, souslinTree_subset_mem M hS hT hG (pairSep_mem hR omega_mem hB)
    (prod_mem omega_mem rndBinSeqs_mem) (isCountableIn_prod omega_mem rndBinSeqs_mem
      isCountableIn_omega isCountableIn_rndBinSeqs) (fun z hz ↦ by
      obtain ⟨n, hn, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hs⟩), fun x ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨T, hT, hx⟩
    obtain ⟨n, hn, -⟩ := hji.1.2 T hT
    have hnω := (ZFSet.pair_mem_prod.mp (hji.1.1 hn)).2
    exact ⟨n, hnω, fun s hs hsx ↦ (hcm n s).mpr ⟨hnω, hs, T, hT, hn, hx s hs hsx⟩⟩
  · rintro ⟨n, hn, h⟩
    have h0 : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} := empty_mem_rndBinSeqs
    obtain ⟨-, -, T, hT, hTn, -⟩ := (hcm n ∅).mp (h ∅ h0 (ZFSet.empty_subset x))
    refine ⟨T, hT, fun s hs hsx ↦ ?_⟩
    obtain ⟨-, -, U, hU, hUn, hsU⟩ := (hcm n s).mp (h s hs hsx)
    exact hji.2 T hT U hU n hn hTn hUn ▸ hsU

/-- After forcing with a Souslin tree every `Q`-set of reals is countable. -/
theorem souslinTree_not_existsQSetIn :
    ¬ ExistsQSetIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier := by
  rintro ⟨X, hX, hXu, hXC, hQ⟩
  let P := b3SouslinTreePoset S hS hT
  let N := (M.extend P hG).carrier
  have hle := @souslinTreePoset_le_iff M S hS hT
  have h1e : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M P (b3SouslinTreePoset_hasCCC S hS hT) hG
  have hCe := souslinTree_cantorRealsIn_eq M hS hT hG
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hC : cantorRealsIn M.carrier ∈ M.carrier := cantorRealsIn_mem
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  obtain ⟨e, he, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXu
  change IsInjection (aleph1In N) X e at hei
  rw [h1e] at hei
  let Z := ZFSet.prod (aleph1In M.carrier) (cantorRealsIn M.carrier)
  have hZ : Z ∈ M.carrier := prod_mem h1 hC
  obtain ⟨E, hE, hmono', hE'⟩ := exists_decisions M P hG he hZ
  have hmono : ∀ p ∈ S, ∀ q ∈ S, p ⊆ q → ∀ z, ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E :=
    fun p hp q hq hpq z ↦ hmono' p q z (hle.mpr ⟨hq, hp, hpq⟩)
  obtain ⟨g, hg, hgf, hgs⟩ := exists_settling_level hmono hS hT hC hZ hE
  have hgi := isFunction_of_isFunc hgf
  have hei' := isFunction_of_isFunc hei.1
  let A := ZFSet.sep (fun x ↦ ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ x ∈ e ∧
    ∃ δ ∈ aleph1In M.carrier, ZFSet.pair ξ δ ∈ g ∧
      ∃ s ∈ genericSet P G, ZFSet.pair δ (zfNat 1) ∈ s) X
  have hGN : genericSet P G ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  have hA : A ∈ N := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ZFSet.pair ξ (ρ 0) ∈ ρ 2 ∧
        ∃ δ ∈ ρ 1, ZFSet.pair ξ δ ∈ ρ 3 ∧ ∃ s ∈ ρ 4, ZFSet.pair δ (ρ 5) ∈ s) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.bex 2
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.bex 6 (PureDelta0.pair_mem 1 8 0)))))
    exact sep_mem_of_definable ((h.toDefinable1 (M := N)
      [aleph1In M.carrier, e, g, genericSet P G, zfNat 1] (by
        simp [N, P, hs h1, he, hs hg, hGN, trans (M := N) omega_mem (zfNat_mem_omega 1)])).of_iff
        fun _ _ ↦ Iff.rfl) hX
  obtain ⟨ℱ, hℱ, hℱc, hAℱ⟩ := hQ A hA ZFSet.sep_subset
  obtain ⟨c, hc, hrow⟩ := exists_rows M hS hT hG hℱ hℱc
  obtain ⟨t, htG, ⟨ξ, hξ, δ, hδt, hδ, hR⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (definable1_refutes hS hC hZ hE hg hc h1) fun q hq _ ↦ by
      obtain ⟨t, ht, hqt, h⟩ := exists_refutes hmono hT hgf hgs (c := c) hq
      exact ⟨t, ht, hle.mpr ⟨ht, hq, hqt⟩, h⟩
  obtain ⟨x₀, hx₀, -⟩ := hei.1.2 ξ hξ
  have hx₀X := (ZFSet.pair_mem_prod.mp (hei.1.1 hx₀)).2
  have hx₀C : x₀ ∈ cantorRealsIn M.carrier := hCe ▸ hXC hx₀X
  have hz₀ : ZFSet.pair ξ x₀ ∈ Z := ZFSet.pair_mem_prod.mpr ⟨hξ, hx₀C⟩
  obtain ⟨p, hpG, hp⟩ := (hE' _ hz₀).mp hx₀
  rcases hR with hno | ⟨x, hx, ⟨z, hz, rfl, hd⟩, hne⟩
  · obtain ⟨r, -, hrt, hrp⟩ := hG.directed htG hpG
    exact hno r (hle.mp hrt).1 (hle.mp hrt).2.2 x₀ hx₀C
      ⟨_, hz₀, rfl, hmono' p r _ hrp hp⟩
  · have hxe : ZFSet.pair ξ x ∈ e := (hE' _ hz).mpr ⟨t, htG, hd⟩
    obtain rfl := hei'.2 ξ x₀ x hx₀ hxe
    refine hne (Iff.trans ?_ ((hAℱ x₀ hx₀X).trans (hrow x₀)))
    rw [ZFSet.mem_sep]
    have hδ1 := (ZFSet.pair_mem_prod.mp (hgf.1 hδ)).2
    constructor
    · exact fun h ↦ ⟨hx₀X, ξ, hξ, hx₀, δ, hδ1, hδ, t, (mem_genericSet hG.subset).mpr htG, h⟩
    · rintro ⟨-, ξ', hξ', hx', δ', -, hδ', s, hsG, h⟩
      obtain rfl := hei.2 ξ hξ ξ' hξ' x₀ hx₀X hx₀ hx'
      obtain rfl := hgi.2 ξ δ δ' hδ hδ'
      obtain ⟨v, hv⟩ := mem_dom.mp hδt
      obtain ⟨r, -, hrt, hrs⟩ := hG.directed htG ((mem_genericSet hG.subset).mp hsG)
      have hrS := (hle.mp hrt).1
      obtain ⟨α, -, hrf⟩ := hT.1 r hrS
      exact (isFunction_of_isFunc hrf).2 δ v _ ((hle.mp hrt).2.2 hv) ((hle.mp hrs).2.2 h) ▸ hv

end TopologyByExample.Forcing
