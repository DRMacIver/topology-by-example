/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SmallSplitting.CohenReal
public import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.FiniteNorm.Decide
import TopologyByExample.Forcing.IndependentSplitting.Extension
import TopologyByExample.Forcing.Layer015
import TopologyByExample.Forcing.Precaliber.Complex
import TopologyByExample.Forcing.SmallSplitting.Coherent
import TopologyByExample.Forcing.SmallSplitting.TreeAntichain
import all TopologyByExample.Forcing.Layer012

/-!
# Adding a Cohen real adds a Souslin tree

Let `e α : α → ω`, for `α < ω₁`, be coherent injections in the ground model and let `C ⊆ ω` be a
Cohen real over it. The binary sequences of countable length `α` which differ from
`β ↦ C(2 e(α, β) + i)` at finitely many places form a normal tree. An uncountable subset of the tree
gives an uncountable set of codes of its members in the ground model, and by
genericity two of these codes belong to comparable members. So the tree is a Souslin tree
(`existsBinarySouslinTreeIn_extend`).

It is well known that a Cohen real adds a Souslin tree, and also that such a tree can be read off
from coherent injections in this way.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CohenTree

open TransitiveModel FilterMiller CccPrecaliber CohenReal SouslinPair

variable {N : Set ZFSet.{u}} [TransitiveModel N] {e : ZFSet.{u} → ZFSet.{u} → ℕ} {C : Set ℕ}
  {α σ η τ β t s : ZFSet.{u}} {i : ℕ}

/-! ### Injections given by a set -/

/-- The coherent injections of a model can be given by one of its elements, so they are definable in
each larger model. -/
private theorem exists_coherent (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ e : ZFSet.{u} → ZFSet.{u} → ℕ,
      (∀ N : Set ZFSet.{u}, ∀ [TransitiveModel N], M ⊆ N →
        Definable3 N (fun n x y ↦ de ℕ n = e x y)) ∧
      (∀ α ∈ aleph1In M, ∀ β ∈ α, ∀ γ ∈ α, e α β = e α γ → β = γ) ∧
      ∀ α ∈ aleph1In M, ∀ γ ∈ α, {β | β ∈ γ ∧ e α β ≠ e γ β}.Finite := by
  obtain ⟨e, he, hinj, hcoh⟩ := exists_coherent_injections M
  have hO := aleph1In_mem (M := M)
  have hOo := isOrdinal_aleph1In (M := M)
  let E := ZFSet.sep (fun z ↦ ∃ x ∈ aleph1In M, ∃ y ∈ aleph1In M, ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
    z = ZFSet.pair (ZFSet.pair x y) n ∧ de ℕ n = e x y)
      (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) ZFSet.omega)
  have hE : E ∈ M := sep_mem_of_definable (by tvdef [natFun₂ he])
    (prod_mem (prod_mem hO hO) omega_mem)
  let e' (x y : ZFSet.{u}) : ℕ := sInf {n | ZFSet.pair (ZFSet.pair x y) (en n) ∈ E}
  have hee {x y : ZFSet.{u}} (hx : x ∈ aleph1In M) (hy : y ∈ x) : e' x y = e x y := by
    have hy := hOo.isTransitive _ hx hy
    have h : {n | ZFSet.pair (ZFSet.pair x y) (en n) ∈ E} = {e x y} := by
      ext n
      refine ⟨fun h ↦ ?_, ?_⟩
      · obtain ⟨-, x', -, y', -, m, -, h1, h2⟩ := ZFSet.mem_sep.mp h
        obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
        rwa [de_en] at h2
      · rintro rfl
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩,
          en_mem_omega _⟩, x, hx, y, hy, _, en_mem_omega _, rfl, de_en _⟩
    change sInf {n | _} = _
    rw [h, csInf_singleton]
  refine ⟨e', fun N _ hMN ↦ ?_, fun α hα β hβ γ hγ h ↦ ?_, fun α hα γ hγ ↦ ?_⟩
  · have hEN := hMN hE
    have h : FilterMiller.Term N (fun ρ ↦ e' (ρ 0) (ρ 1)) :=
      term_sInf (V := fun ρ n ↦ ZFSet.pair (ZFSet.pair (ρ 0) (ρ 1)) (en n) ∈ E) (by tvdef [hen])
    exact h
  · rw [hee hα hβ, hee hα hγ] at h
    exact hinj α hα β hβ γ hγ h
  · refine (hcoh α hα γ hγ).subset fun β ⟨hβ, h⟩ ↦ ⟨hβ, ?_⟩
    rwa [hee hα ((hOo.mem hα).isTransitive _ hγ hβ), hee (hOo.isTransitive _ hα hγ) hβ] at h

/-! ### The tree -/

/-- The sequence `t` of length `α` is the function given by `σ` and the real `C` along `e α`. -/
private def Fits (N : Set ZFSet.{u}) [TransitiveModel N] (C : Set ℕ)
    (e : ZFSet.{u} → ZFSet.{u} → ℕ) (i : ℕ) (t α σ : ZFSet.{u}) : Prop :=
  (∀ β ∈ aleph1In N, β ∈ α ↔ ZFSet.pair β (zfNat 1) ∈ t ∨ ZFSet.pair β (zfNat 0) ∈ t) ∧
    ∀ β ∈ α, ZFSet.pair β (zfNat 1) ∈ t ↔ Val C e α σ β i

/-- The countable sequences which differ from the functions given by the real at finitely many
places. -/
private noncomputable def tree (N : Set ZFSet.{u}) [TransitiveModel N] (C : Set ℕ)
    (e : ZFSet.{u} → ZFSet.{u} → ℕ) (i : ℕ) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ α ∈ aleph1In N, ∃ σ ∈ b3FinSubsetsIn N
    (ZFSet.prod (aleph1In N) ZFSet.omega), ZFSet.pair α σ ∈ pairs N ∧ Fits N C e i t α σ)
      (binSeqsIn N)

private theorem definable_fits (he : Definable3 N (fun n x y ↦ de ℕ n = e x y)) (hC : Real N C) :
    Definable3 N (Fits N C e i) := by
  have h0 := empty_mem N
  have h1 := trans (M := N) omega_mem (zfNat_mem_omega 1)
  have h2 := trans (M := N) omega_mem (zfNat_mem_omega 0)
  have hCt := STerm.const hC
  have hm {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term N a) :
      DefinablePred N (fun ρ ↦ a ρ ∈ C) := Term.mem ha hCt
  unfold Fits Val
  tvdef [pred_dec, natFun₂ he, hm]

private theorem tree_mem (he : Definable3 N (fun n x y ↦ de ℕ n = e x y)) (hC : Real N C) :
    tree N C e i ∈ N := by
  have hO := aleph1In_mem (M := N)
  have hF := fin_mem (M := N)
  have hp := pairs_mem (M := N)
  exact sep_mem_of_definable (by tvdef [definable_fits he hC]) binSeqsIn_mem

private theorem bin_fits (ht : Bin α t)
    (h : ∀ β ∈ α, ZFSet.pair β (zfNat 1) ∈ t ↔ Val C e α σ β i) : Fits N C e i t α σ := by
  refine ⟨fun β hβ ↦ ⟨fun hβ ↦ ?_, fun h ↦ h.elim ht.idx ht.idx⟩, h⟩
  obtain ⟨b, hb⟩ := ht.total hβ
  rcases mem_zfNat_two.mp (ht.digit hb) with rfl | rfl
  exacts [.inr hb, .inl hb]

private theorem Fits.bin (h : Fits N C e i t α σ) (hα : α ∈ aleph1In N) (ht : t ∈ binSeqsIn N) :
    Bin α t := by
  obtain ⟨-, η, hη, hb⟩ := mem_binSeqsIn.mp ht
  have hO := isOrdinal_aleph1In (M := N)
  suffices α = η from this ▸ hb
  refine ZFSet.ext fun β ↦ ⟨fun hβ ↦ ?_, fun hβ ↦ ?_⟩
  · exact ((h.1 β (hO.isTransitive _ hα hβ)).mp hβ).elim hb.idx hb.idx
  · refine (h.1 β (hO.isTransitive _ hη hβ)).mpr ?_
    obtain ⟨b, hb'⟩ := hb.total hβ
    rcases mem_zfNat_two.mp (hb.digit hb') with rfl | rfl
    exacts [.inr hb', .inl hb']

/-- A sequence is contained in a longer one if it has the same places with value one. -/
private theorem subset_of_ones (ht : Bin α t) (hs : Bin η s) (h : α ⊆ η)
    (h1 : ∀ β ∈ α, ZFSet.pair β (zfNat 1) ∈ t ↔ ZFSet.pair β (zfNat 1) ∈ s) : t ⊆ s := by
  intro z hz
  obtain ⟨β, hβ, b, hb, rfl⟩ := ht.cases hz
  obtain ⟨c, hc⟩ := hs.total (h hβ)
  rcases mem_zfNat_two.mp hb with rfl | rfl
  · rcases mem_zfNat_two.mp (hs.digit hc) with rfl | rfl
    · exact hc
    · exact absurd (ht.uniq hz ((h1 β hβ).mpr hc)) zfNat_zero_ne_zfNat_one
  · exact (h1 β hβ).mp hz

/-- The members of the tree are the sequences with finitely many differences from the function given
by the real. -/
private theorem mem_tree (hi : i < 2) : t ∈ tree N C e i ↔ t ∈ N ∧ ∃ α ∈ aleph1In N, Bin α t ∧
    {β | β ∈ α ∧ ¬ (ZFSet.pair β (zfNat 1) ∈ t ↔ 2 * e α β + i ∈ C)}.Finite := by
  classical
  have hP := prod_mem (aleph1In_mem (M := N)) omega_mem
  refine ⟨fun h ↦ ?_, fun ⟨htN, α, hα, ht, hf⟩ ↦ ?_⟩
  · obtain ⟨ht, α, hα, σ, hσ, -, h⟩ := ZFSet.mem_sep.mp h
    refine ⟨(mem_binSeqsIn.mp ht).1, α, hα, h.bin hα ht, ?_⟩
    have hσ := finite_of_mem_fin hP hσ
    have hv (v : ℕ) : {β | Dec σ β i v}.Finite := Set.Finite.of_injOn
      (f := fun β ↦ ZFSet.pair β (en (Nat.pair i v))) (fun _ h ↦ h)
        (fun _ _ _ _ h ↦ (ZFSet.pair_inj.mp h).1) hσ
    refine ((hv 1).union (hv 0)).subset fun β ⟨hβ, hn⟩ ↦ ?_
    by_contra hno
    obtain ⟨h1, h0⟩ : ¬ Dec σ β i 1 ∧ ¬ Dec σ β i 0 := not_or.mp hno
    refine hn ((h.2 β hβ).trans ?_)
    simp [Val, h1, h0]
  · have hαs := isOrdinal_aleph1In.isTransitive _ hα
    let g (β : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair β (en (Nat.pair i
      (if ZFSet.pair β (zfNat 1) ∈ t then 1 else 0)))
    obtain ⟨σ, hσ, hσm⟩ := IndependentSplitting.exists_fin hP (hf.image g) (by
      rintro _ ⟨β, hβ, rfl⟩
      exact ZFSet.pair_mem_prod.mpr ⟨hαs hβ.1, en_mem_omega _⟩)
    have hdec {β : ZFSet.{u}} {v : ℕ} : Dec σ β i v ↔ (β ∈ α ∧
        ¬ (ZFSet.pair β (zfNat 1) ∈ t ↔ 2 * e α β + i ∈ C)) ∧
          v = if ZFSet.pair β (zfNat 1) ∈ t then 1 else 0 := by
      refine (hσm _).trans ⟨fun ⟨β', h, he⟩ ↦ ?_, fun ⟨h, he⟩ ↦ ⟨β, h, by rw [he]⟩⟩
      obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp he
      exact ⟨h, (Nat.pair_eq_pair.mp (en_injective (α := ℕ) h2)).2.symm⟩
    refine ZFSet.mem_sep.mpr ⟨mem_binSeqsIn.mpr ⟨htN, α, hα, ht⟩, α, hα, σ, hσ,
      mem_pairs.mpr ⟨hα, hσ, fun z hz ↦ ?_⟩, bin_fits ht fun β hβ ↦ ?_⟩
    · obtain ⟨β, hβ, rfl⟩ := (hσm z).mp hz
      exact ⟨β, hβ.1, i, _, hi, by split_ifs <;> omega, rfl⟩
    · unfold Val
      rw [hdec, hdec]
      by_cases h1 : ZFSet.pair β (zfNat 1) ∈ t <;> by_cases h2 : 2 * e α β + i ∈ C <;>
        simp [h1, h2, hβ]

private theorem normalTree_tree (hi : i < 2) (he : Definable3 N (fun n x y ↦ de ℕ n = e x y))
    (hC : Real N C)
    (hcoh : ∀ α ∈ aleph1In N, ∀ γ ∈ α, {β | β ∈ γ ∧ e α β ≠ e γ β}.Finite) :
    NormalTree (aleph1In N) (tree N C e i) := by
  classical
  have hO := isOrdinal_aleph1In (M := N)
  have hOm := aleph1In_mem (M := N)
  have h1m := trans (M := N) omega_mem (zfNat_mem_omega 1)
  have h0m := trans (M := N) omega_mem (zfNat_mem_omega 0)
  refine ⟨fun t ht ↦ ?_, fun h ↦ ?_, fun t ht β hβ ↦ ?_, fun t ht b hb ↦ ?_,
    fun t ht β hβ hd ↦ ?_⟩
  · obtain ⟨-, α, hα, hb, -⟩ := (mem_tree hi).mp ht
    exact ⟨α, hα, hb⟩
  · have hz : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
    refine (ZFSet.eq_empty _).mp h ∅ ((mem_tree hi).mpr ⟨empty_mem N, ∅, hz,
      .mk (by simp) (by simp) (by simp), ?_⟩)
    exact Set.finite_empty.subset fun β hβ ↦ (ZFSet.notMem_empty β hβ.1).elim
  · obtain ⟨htN, α, hα, hb, hf⟩ := (mem_tree hi).mp ht
    rw [hb.dom_eq] at hβ
    have hβ1 := hO.isTransitive _ hα hβ
    have hβα := (hO.mem hα).isTransitive _ hβ
    refine (mem_tree hi).mpr ⟨restrictBin_mem htN (trans hOm hβ1), β, hβ1,
      restrictBin_isFunc hβα hb, (hf.union (hcoh α hα β hβ)).subset fun γ ⟨hγ, h⟩ ↦ ?_⟩
    by_cases heq : e α γ = e β γ
    · refine .inl ⟨hβα hγ, fun h' ↦ h ?_⟩
      rw [← heq, ← h', mem_restrictBin]
      exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, γ, hγ, _, hb.digit h, rfl⟩⟩
    · exact .inr ⟨hγ, heq⟩
  · obtain ⟨htN, α, hα, hbt, hf⟩ := (mem_tree hi).mp ht
    have hs := isLimitOrdinal_aleph1In.2.2 α hα
    rw [hbt.dom_eq]
    refine (mem_tree hi).mpr ⟨insert_mem (pair_mem (trans hOm hα)
      (trans (trans omega_mem (zfNat_mem_omega 2)) hb)) htN, insert α α, hs,
      insert_bin_isFunc (hO.mem hα) hbt hb,
      ((hf.union (hcoh _ hs α (ZFSet.mem_insert _ _))).union (Set.finite_singleton α)).subset
        fun γ ⟨hγ, h⟩ ↦ ?_⟩
    by_cases hγα : γ = α
    · exact .inr hγα
    have hγ := (ZFSet.mem_insert_iff.mp hγ).resolve_left hγα
    by_cases heq : e (insert α α) γ = e α γ
    · refine .inl (.inl ⟨hγ, fun h' ↦ h ?_⟩)
      rw [heq, ← h', ZFSet.mem_insert_iff]
      exact ⟨fun h ↦ h.resolve_left fun h ↦ hγα (ZFSet.pair_inj.mp h).1, .inr⟩
    · exact .inl (.inr ⟨hγ, heq⟩)
  · obtain ⟨htN, α, hα, hb, hf⟩ := (mem_tree hi).mp ht
    rw [hb.dom_eq] at hd
    have hCt := STerm.const hC
    have hm {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term N a) :
        DefinablePred N (fun ρ ↦ a ρ ∈ C) := Term.mem ha hCt
    have hβN := trans hOm hβ
    have hαN := trans hOm hα
    let Q (z : ZFSet.{u}) : Prop := z ∈ t ∨ ∃ γ ∈ β, γ ∉ α ∧
      ((2 * e β γ + i ∈ C ∧ z = ZFSet.pair γ (zfNat 1)) ∨
        (¬ 2 * e β γ + i ∈ C ∧ z = ZFSet.pair γ (zfNat 0)))
    have h2 {b : ZFSet.{u}} : b ∈ zfNat 2 ↔ b = zfNat 0 ∨ b = zfNat 1 := mem_zfNat_two
    let s := ZFSet.sep Q (ZFSet.prod β (zfNat 2))
    have hsN : s ∈ N := sep_mem_of_definable (by
      unfold Q
      tvdef [natFun₂ he, hm]) (prod_mem hβN (trans omega_mem (zfNat_mem_omega 2)))
    have hsm (z : ZFSet.{u}) : z ∈ s ↔ Q z := by
      refine ZFSet.mem_sep.trans ⟨fun h ↦ h.2, fun h ↦ ⟨?_, h⟩⟩
      rcases h with h | ⟨γ, hγ, -, ⟨-, rfl⟩ | ⟨-, rfl⟩⟩
      · obtain ⟨γ, hγ, b, hb, rfl⟩ := hb.cases h
        exact ZFSet.pair_mem_prod.mpr ⟨hd hγ, hb⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨hγ, h2.mpr (.inr rfl)⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨hγ, h2.mpr (.inl rfl)⟩
    have hold {γ b : ZFSet.{u}} (hγ : γ ∈ α) : ZFSet.pair γ b ∈ s ↔ ZFSet.pair γ b ∈ t := by
      refine (hsm _).trans ⟨fun h ↦ ?_, .inl⟩
      rcases h with h | ⟨γ', -, hn, ⟨-, h⟩ | ⟨-, h⟩⟩
      · exact h
      all_goals exact (hn ((ZFSet.pair_inj.mp h).1 ▸ hγ)).elim
    have hnew {γ b : ZFSet.{u}} (hγ : γ ∈ β) (hn : γ ∉ α) : ZFSet.pair γ b ∈ s ↔
        b = if 2 * e β γ + i ∈ C then zfNat 1 else zfNat 0 := by
      refine (hsm _).trans ⟨fun h ↦ ?_, fun h ↦ .inr ⟨γ, hγ, hn, ?_⟩⟩
      · rcases h with h | ⟨γ', -, -, ⟨hc, h⟩ | ⟨hc, h⟩⟩
        · exact (hn (hb.idx h)).elim
        all_goals
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
          simp [hc]
      · split_ifs at h with hc
        exacts [.inl ⟨hc, by rw [h]⟩, .inr ⟨hc, by rw [h]⟩]
    have hsb : Bin β s := by
      refine .mk (fun z hz ↦ ?_) (fun γ hγ ↦ ?_) fun γ b c h h' ↦ ?_
      · obtain ⟨γ, hγ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
        exact ⟨γ, hγ, b, hb, rfl⟩
      · by_cases h : γ ∈ α
        · exact (hb.total h).imp fun b h' ↦ (hold h).mpr h'
        · exact ⟨_, (hnew hγ h).mpr rfl⟩
      · have hγ := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h).1).1
        by_cases hγα : γ ∈ α
        · exact hb.uniq ((hold hγα).mp h) ((hold hγα).mp h')
        · exact ((hnew hγ hγα).mp h).trans ((hnew hγ hγα).mp h').symm
    have hfin : {γ | γ ∈ α ∧ e β γ ≠ e α γ}.Finite := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hO.mem hα) (hO.mem hβ) with h | rfl | h
      · exact hcoh β hβ α h
      · exact Set.finite_empty.subset fun γ h ↦ (h.2 rfl).elim
      · exact (ZFSet.mem_irrefl _ (hd h)).elim
    refine ⟨s, (mem_tree hi).mpr ⟨hsN, β, hβ, hsb, (hf.union hfin).subset fun γ ⟨hγ, h⟩ ↦ ?_⟩,
      hsb.dom_eq, fun z hz ↦ (hsm z).mpr (.inl hz)⟩
    by_cases hγα : γ ∈ α
    · by_cases heq : e β γ = e α γ
      · refine .inl ⟨hγα, fun h' ↦ h ?_⟩
        rw [heq, ← h', hold hγα]
      · exact .inr ⟨hγα, heq⟩
    · refine (h ?_).elim
      rw [hnew hγ hγα]
      split_ifs with hc
      · simp [hc]
      · simp [hc, zfNat_zero_ne_zfNat_one.symm]

/-! ### The Cohen real -/

/-- The real given by the generic filter. -/
private def real (G : Set ZFSet.{u}) : Set ℕ := {k | ∃ p, p ∈ nums G ∧ k < len p ∧ k ∈ bits p}

private theorem mem_real {M : Set ZFSet.{u}} [TransitiveModel M] {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M) G) {p : ℕ} (hp : p ∈ nums G) {k : ℕ} (hk : k < len p) :
    k ∈ bits p ↔ k ∈ real G := by
  refine ⟨fun h ↦ ⟨p, hp, hk, h⟩, fun ⟨q, hq, hkq, h⟩ ↦ ?_⟩
  obtain ⟨r, -, h1, h2⟩ := nums_directed hG hp hq
  exact (h1.2 k hk).mp ((h2.2 k hkq).mpr h)

private theorem real_real (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M.carrier) G) : Real (M.extend _ hG).carrier (real G) := by
  have hg := STerm.const (real_nums M hG)
  have h : DefinablePred (M.extend _ hG).carrier (fun ρ ↦ ∃ p, p ∈ nums G ∧ de ℕ (ρ 0) < len p ∧
      de ℕ (ρ 0) ∈ bits p) := ex_coded (.and (Term.mem (.ofDef (.var 0)) hg)
    (.and (Term.lt (.ofDef (.var 1)) (term_len (.ofDef (.var 0))))
      (mem_bits (.ofDef (.var 1)) (.ofDef (.var 0)))))
  exact STerm.real h

/-- An uncountable set of codes in the extension contains two codes, for different ordinals, such
that the functions given by the second one extend those given by the first one. -/
private theorem exists_agree (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M.carrier) G)
    (heM : Definable3 M.carrier (fun n x y ↦ de ℕ n = e x y))
    (hinj : ∀ α ∈ aleph1In M.carrier, ∀ β ∈ α, ∀ γ ∈ α, e α β = e α γ → β = γ)
    (hcoh : ∀ α ∈ aleph1In M.carrier, ∀ γ ∈ α, {β | β ∈ γ ∧ e α β ≠ e γ β}.Finite)
    {Y : ZFSet.{u}} (hY : Y ∈ (M.extend _ hG).carrier) (hYp : Y ⊆ pairs M.carrier)
    (hYu : ¬ IsCountableIn (M.extend _ hG).carrier Y) :
    ∃ α σ η τ, ZFSet.pair α σ ∈ Y ∧ ZFSet.pair η τ ∈ Y ∧ α ∈ η ∧
      ∀ β ∈ α, ∀ i < 2, Val (real G) e α σ β i ↔ Val (real G) e η τ β i := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := fun _ hx ↦
    subset_genericExtension _ hG.one_mem hx
  have hZ := pairs_mem (M := M.carrier)
  -- uncountably many of them are forced into the set by one condition
  obtain ⟨E, hEd, -, hE⟩ := exists_nat_table M hG hY hZ
  have hEN : ∀ p : ℕ, ZFSet.sep (fun x ↦ E x p) (pairs M.carrier) ∈ M.carrier := fun p ↦
    sep_mem_of_definable (P := fun x ↦ E x p) (mixed hEd (.var 0) (.const p)) hZ
  obtain ⟨W, hW, hWm⟩ : ∃ W ∈ M.carrier, ∀ x n, ZFSet.pair x (en n) ∈ W ↔
      x ∈ pairs M.carrier ∧ E x n := by
    refine ⟨ZFSet.sep (fun z ↦ ∃ x ∈ pairs M.carrier, ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
      z = ZFSet.pair x n ∧ E x (de ℕ n)) (ZFSet.prod (pairs M.carrier) ZFSet.omega),
      sep_mem_of_definable (by tvdef [hEd]) (prod_mem hZ omega_mem), fun x n ↦ ⟨fun h ↦ ?_,
        fun ⟨h1, h2⟩ ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, en_mem_omega n⟩, x, h1, _,
          en_mem_omega n, rfl, by rwa [de_en]⟩⟩⟩
    obtain ⟨-, x', hx', m, -, h2, h3⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hx', by rwa [de_en] at h3⟩
  have hWN := hsub hW
  have hg := STerm.const (real_nums M hG)
  have hgm {a : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term (M.extend _ hG).carrier a) :
      DefinablePred (M.extend _ hG).carrier (fun ρ ↦ a ρ ∈ nums G) := Term.mem ha hg
  obtain ⟨p, hXN, hXu⟩ := exists_uncountable_piece (Q := fun x p ↦ p ∈ nums G ∧
    ZFSet.pair x (en p) ∈ W) hY hYu (by tvdef [hgm, hen]) fun x hx ↦ by
      have hxZ := hYp hx
      obtain ⟨p, hp, h⟩ := (hE x hxZ).mp hx
      exact ⟨p, hp, (hWm x p).mpr ⟨hxZ, h⟩⟩
  have hp : p ∈ nums G := by
    by_contra hp
    refine hXu (isCountableIn_of_finite hXN (Set.finite_empty.subset fun x hx ↦ ?_))
    exact hp (ZFSet.mem_sep.mp hx).2.1
  let X := ZFSet.sep (fun x ↦ E x p) (pairs M.carrier)
  have hX : X ∈ M.carrier := hEN p
  have hXc : ¬ IsCountableIn M.carrier X := fun ⟨f, hf, hc⟩ ↦
    hXu (isCountableIn_of_subset hXN (hsub hX) (fun x hx ↦ by
      obtain ⟨-, -, h⟩ := ZFSet.mem_sep.mp hx
      exact ZFSet.mem_sep.mpr ((hWm x p).mp h)) ⟨f, hsub hf, hc⟩)
  have hOM := aleph1In_mem (M := M.carrier)
  have hFM := fin_mem (M := M.carrier)
  have hbits {a b : (ℕ → ZFSet.{u}) → ℕ} (ha : FilterMiller.Term M.carrier a)
      (hb : FilterMiller.Term M.carrier b) :
      DefinablePred M.carrier (fun ρ ↦ a ρ ∈ (↑(bits (b ρ)) : Set ℕ)) := mem_bits ha hb
  obtain ⟨q, hq, -, α, -, σ, -, η, -, τ, -, h2, h3, hαη, h0, h1⟩ := meets_nat hG (Φ := fun q ↦
    ∃ α ∈ aleph1In M.carrier, ∃ σ ∈ b3FinSubsetsIn M.carrier
      (ZFSet.prod (aleph1In M.carrier) ZFSet.omega), ∃ η ∈ aleph1In M.carrier,
      ∃ τ ∈ b3FinSubsetsIn M.carrier (ZFSet.prod (aleph1In M.carrier) ZFSet.omega),
      ZFSet.pair α σ ∈ X ∧ ZFSet.pair η τ ∈ X ∧ α ∈ η ∧
      (∀ β ∈ α, Same q e α σ η τ β 0) ∧ ∀ β ∈ α, Same q e α σ η τ β 1) (by
        unfold Same Known Val
        tvdef [pred_dec, natFun₂ heM, term_len, hbits]) hp fun q _ ↦ by
          obtain ⟨r, hr, α, σ, η, τ, h2, h3, h4, h5⟩ := exists_same heM hinj hcoh hX
            ZFSet.sep_subset hXc q
          obtain ⟨hα, hσ, -⟩ := mem_pairs.mp (ZFSet.mem_sep.mp h2).1
          obtain ⟨hη, hτ, -⟩ := mem_pairs.mp (ZFSet.mem_sep.mp h3).1
          exact ⟨r, hr, α, hα, σ, hσ, η, hη, τ, hτ, h2, h3, h4,
            fun β hβ ↦ h5 β hβ 0 (by omega), fun β hβ ↦ h5 β hβ 1 (by omega)⟩
  have hmem {x : ZFSet.{u}} (h : x ∈ X) : x ∈ Y := by
    obtain ⟨hZ, h⟩ := ZFSet.mem_sep.mp h
    exact (hE _ hZ).mpr ⟨p, hp, h⟩
  refine ⟨α, σ, η, τ, hmem h2, hmem h3, hαη, fun β hβ i hi ↦ ?_⟩
  have hs : Same q e α σ η τ β i := match i, hi with
    | 0, _ => h0 β hβ
    | 1, _ => h1 β hβ
  exact hs.val_iff fun k hk ↦ mem_real hG hq hk

/-- The tree given by a Cohen real is a Souslin tree. -/
private theorem isBinarySouslinTreeIn_tree (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M.carrier) G)
    (he : ∀ N : Set ZFSet.{u}, ∀ [TransitiveModel N], M.carrier ⊆ N →
      Definable3 N (fun n x y ↦ de ℕ n = e x y))
    (hinj : ∀ α ∈ aleph1In M.carrier, ∀ β ∈ α, ∀ γ ∈ α, e α β = e α γ → β = γ)
    (hcoh : ∀ α ∈ aleph1In M.carrier, ∀ γ ∈ α, {β | β ∈ γ ∧ e α β ≠ e γ β}.Finite)
    (hi : i < 2) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier
      (tree (M.extend _ hG).carrier (real G) e i) := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := fun _ hx ↦
    subset_genericExtension _ hG.one_mem hx
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ realPoset_hasCCC hG
  have heN := he _ hsub
  have heM := he _ subset_rfl
  have hC := real_real M hG
  refine isBinarySouslinTreeIn_iff.mpr
    ⟨normalTree_tree hi heN hC (h1 ▸ hcoh), fun A hA hAT hanti ↦ by_contra fun hAu ↦ ?_⟩
  have hP := prod_mem (aleph1In_mem (M := M.carrier)) omega_mem
  have hOm := aleph1In_mem (M := (M.extend _ hG).carrier)
  have hFm := fin_mem (M := (M.extend _ hG).carrier)
  have hZ := pairs_mem (M := M.carrier)
  have hfit := definable_fits (i := i) heN hC
  have hnode {t : ZFSet.{u}} (ht : t ∈ A) : ∃ α ∈ aleph1In (M.extend _ hG).carrier,
      ∃ σ ∈ b3FinSubsetsIn (M.extend _ hG).carrier
        (ZFSet.prod (aleph1In (M.extend _ hG).carrier) ZFSet.omega),
        ZFSet.pair α σ ∈ pairs M.carrier ∧ Fits (M.extend _ hG).carrier (real G) e i t α σ := by
    obtain ⟨-, α, hα, σ, hσ, hp, h⟩ := ZFSet.mem_sep.mp (hAT ht)
    refine ⟨α, hα, σ, hσ, mem_pairs.mpr ⟨h1 ▸ hα, ?_, (mem_pairs.mp hp).2.2⟩, h⟩
    refine IndependentSplitting.fin_of_subset hP (finite_of_mem_fin (prod_mem hOm omega_mem) hσ)
      (h1 ▸ ((mem_b3FinSubsetsIn (prod_mem hOm omega_mem)).mp hσ).2.1)
  -- the codes of the members of `A`
  let R (x t : ZFSet.{u}) : Prop := ∃ α ∈ aleph1In (M.extend _ hG).carrier,
    ∃ σ ∈ b3FinSubsetsIn (M.extend _ hG).carrier
      (ZFSet.prod (aleph1In (M.extend _ hG).carrier) ZFSet.omega),
      x = ZFSet.pair α σ ∧ Fits (M.extend _ hG).carrier (real G) e i t α σ
  have hR : Definable2 (M.extend _ hG).carrier R := by
    unfold R
    tvdef [hfit]
  let Y := ZFSet.sep (fun x ↦ ∃ t ∈ A, R x t) (pairs M.carrier)
  have hY : Y ∈ (M.extend _ hG).carrier := sep_mem_of_definable (by tvdef [hR]) (hsub hZ)
  have hYu : ¬ IsCountableIn (M.extend _ hG).carrier Y := fun hc ↦ by
    refine hAu (isCountableIn_of_injective hA hY hc hR (fun t ht ↦ ?_)
      fun x _ t ht s hs ⟨α, hα, σ, _, hx, h⟩ ⟨α', _, σ', _, hx', h'⟩ ↦ ?_)
    · obtain ⟨α, hα, σ, hσ, hp, h⟩ := hnode ht
      have hx : R (ZFSet.pair α σ) t := ⟨α, hα, σ, hσ, rfl, h⟩
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hp, t, ht, hx⟩, hx⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hx.symm.trans hx')
      have hb := h.bin hα (ZFSet.mem_sep.mp (hAT ht)).1
      have hb' := h'.bin hα (ZFSet.mem_sep.mp (hAT hs)).1
      have h2 : ∀ β ∈ α, ZFSet.pair β (zfNat 1) ∈ t ↔ ZFSet.pair β (zfNat 1) ∈ s := fun β hβ ↦
        (h.2 β hβ).trans (h'.2 β hβ).symm
      exact ZFSet.ext fun z ↦ ⟨fun hz ↦ subset_of_ones hb hb' (fun _ h ↦ h) h2 hz, fun hz ↦
        subset_of_ones hb' hb (fun _ h ↦ h) (fun β hβ ↦ (h2 β hβ).symm) hz⟩
  obtain ⟨α, σ, η, τ, h2, h3, hαη, h⟩ := exists_agree M hG heM hinj hcoh hY ZFSet.sep_subset hYu
  have hmem {α σ : ZFSet.{u}} (h : ZFSet.pair α σ ∈ Y) :
      ∃ t ∈ A, Bin α t ∧ Fits (M.extend _ hG).carrier (real G) e i t α σ := by
    obtain ⟨-, t, ht, α', hα', σ', -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨t, ht, h.bin hα' (ZFSet.mem_sep.mp (hAT ht)).1, h⟩
  obtain ⟨t, ht, htb, htf⟩ := hmem h2
  obtain ⟨s, hs, hsb, hsf⟩ := hmem h3
  have hη := (mem_pairs.mp (ZFSet.mem_sep.mp h3).1).1
  have hηt := (isOrdinal_aleph1In.mem hη).isTransitive
  refine hanti t ht s hs (fun hts ↦ ?_) (subset_of_ones htb hsb (hηt _ hαη) fun β hβ ↦ ?_)
  · subst hts
    have : α = η := htb.dom_eq.symm.trans hsb.dom_eq
    subst this
    exact ZFSet.mem_irrefl _ hαη
  · rw [htf.2 β hβ, hsf.2 β (hηt _ hαη hβ)]
    exact h β hβ i hi

/-- **Adding a Cohen real adds a Souslin tree.** -/
theorem existsBinarySouslinTreeIn_extend (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M.carrier) G) :
    ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  obtain ⟨e, he, hinj, hcoh⟩ := exists_coherent M.carrier
  exact ⟨tree _ (real G) e 0, tree_mem (he _ (subset_genericExtension _ hG.one_mem))
    (real_real M hG), isBinarySouslinTreeIn_tree M hG he hinj hcoh (by omega)⟩

end TopologyByExample.Forcing.CohenTree
