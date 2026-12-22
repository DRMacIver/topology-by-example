/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.PartitionTight.System
import TopologyByExample.Forcing.TreePoset.Model

/-!
# A partition of the Cantor space which is met by all countable submodels

Under the continuum hypothesis there is a family of pairwise disjoint closed subsets of the Cantor
space with the following property. For every countable elementary submodel which contains a certain
parameter there is a line, whose requirements concern members of the family, such that every
positive tree in the submodel meets the line above some node. Moreover every point which avoids
almost all sets on the line within the bounds belongs to a member of the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit BoundedQSet Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C Ω E ι B θ N α : ZFSet.{u}}
  {G U : ZFSet.{u} → Set ℕ}

/-- The set of finite binary sequences with a given index. -/
@[expose] def sec (C b : ZFSet.{u}) : Set Str := {s | ZFSet.pair b (zfNat (encode s)) ∈ C}

/-- The indices of the members of the partition. -/
@[expose] noncomputable def Index (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.prod (aleph1In V) ZFSet.omega

/-- The closed sets given by `C` are pairwise disjoint or equal, and all eventually vanishing points
occur as singletons. -/
structure IsDisjoint (C Ω : ZFSet.{u}) : Prop where
  /-- The set `C` consists of pairs of an index and a number. -/
  sub : C ⊆ ZFSet.prod Ω ZFSet.omega
  /-- The numbers are codes of strings. -/
  code : ∀ b, ∀ n : ℕ, ZFSet.pair b (zfNat n) ∈ C → ∃ s : Str, encode s = n
  /-- The sets of strings are closed under initial segments. -/
  closed : ∀ b ∈ Ω, ∀ s t : Str, s ∈ sec C b → t <+: s → t ∈ sec C b
  /-- Sets with a common point are equal. -/
  disjoint : ∀ b ∈ Ω, ∀ b' ∈ Ω, ∀ x, InBody (sec C b) x → InBody (sec C b') x →
    sec C b = sec C b'
  /-- Each eventually vanishing point occurs as a singleton. -/
  point : ∀ σ : Str, ∃ b ∈ Ω, sec C b = PointTree σ

/-- Every point which almost always avoids the sets on the line within the bounds belongs to a
member of the family. -/
@[expose] def Line.Covers (C Ω : ZFSet.{u}) (ℓ : Line.{u}) : Prop :=
  ∀ x n, (∀ j, n ≤ j → EarlyAt (fun j ↦ sec C (ℓ.idx j)) ℓ.bd j x) → ∃ b ∈ Ω, InBody (sec C b) x

/-- The line is met by all positive trees in the submodel `N`, and every point which almost always
avoids the sets on the line within the bounds is covered. -/
structure IsGoodLine (V : Set ZFSet.{u}) (C Ω N : ZFSet.{u}) (ℓ : Line.{u}) : Prop where
  /-- The indices belong to `Ω`. -/
  idx : ∀ j, ℓ.idx j ∈ Ω
  /-- The positive trees of the submodel meet the line. -/
  fast : Fast C Ω ℓ (reals N)
  /-- The line is steep. -/
  steep : ℓ.Steep C
  /-- Lying on the line is arithmetical. -/
  arith : Ar (reals V) fun p : ℕ × Node ↦ On C ℓ p.1 p.2
  /-- The marks are increasing. -/
  mono : StrictMono ℓ.num
  /-- Marks and bounds alternate. -/
  bound : ∀ j, ℓ.num j < ℓ.bd j ∧ ℓ.bd j < ℓ.num (j + 1)
  /-- The line covers. -/
  covers : ℓ.Covers C Ω

/-- A point in a set of a stage lies in the tree of an eventually vanishing point or in a new
piece. -/
private theorem stageSet_cases {c : ℕ → Set Str} {β : ℕ → ℕ → Prop} {i : ℕ} {x : ℕ → Bool}
    (h : InBody (stageSet c β i) x) :
    (∃ (k : ℕ) (σ : Str), i = Nat.pair 0 k ∧ decode k = some σ ∧
      stageSet c β i = PointTree σ) ∨
    ∃ (k n : ℕ) (σ : Str), i = Nat.pair 1 k ∧ decode k = some (n, σ) ∧
      stageSet c β i = Piece c β n σ := by
  rcases h 0 with ⟨k, σ, rfl, hk, -⟩ | ⟨k, n, σ, rfl, hk, -⟩
  · refine .inl ⟨k, σ, rfl, hk, Set.ext fun s ↦ ⟨?_, fun hs ↦ .inl ⟨k, σ, rfl, hk, hs⟩⟩⟩
    rintro (⟨k', σ', he, hk', hs⟩ | ⟨k', n, σ', he, -⟩)
    · obtain rfl := (Nat.pair_eq_pair.mp he).2
      obtain rfl := Option.some.inj (hk.symm.trans hk')
      exact hs
    · exact absurd (Nat.pair_eq_pair.mp he).1 (by omega)
  · refine .inr ⟨k, n, σ, rfl, hk, Set.ext fun s ↦ ⟨?_, fun hs ↦ .inr ⟨k, n, σ, rfl, hk, hs⟩⟩⟩
    rintro (⟨k', σ', he, -⟩ | ⟨k', n', σ', he, hk', hs⟩)
    · exact absurd (Nat.pair_eq_pair.mp he).1 (by omega)
    · obtain rfl := (Nat.pair_eq_pair.mp he).2
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Option.some.inj (hk.symm.trans hk'))
      exact hs

namespace System

/-- The members of the family in terms of the stages. -/
private theorem sec_eq (h : System V E ι C B G U) (hα : α ∈ aleph1In V) (i : ℕ) :
    sec C (ZFSet.pair α (zfNat i)) = stageSet (setsOf (G α)) (Bound (U α)) i := by
  ext s
  refine (h.sets α hα i _).trans (((h.stage α hα).2.2.sets i _).trans ⟨?_, fun hs ↦ ⟨s, rfl, hs⟩⟩)
  rintro ⟨s', he, hs⟩
  exact encode_injective he ▸ hs

/-- The data of a stage are the earlier members of the family. -/
private theorem setsOf_eq (h : System V E ι C B G U) (hα : α ∈ aleph1In V) {β : ZFSet.{u}}
    (hβ : β ∈ α) {j : ℕ} (hE : ZFSet.pair α (ZFSet.pair (zfNat j.unpair.1) β) ∈ E) :
    setsOf (G α) j = sec C (ZFSet.pair β (zfNat j.unpair.2)) := by
  have hβ1 := isOrdinal_aleph1In.isTransitive _ hα hβ
  ext s
  constructor
  · rintro (hs | hs)
    · rw [h.sec_eq hβ1]
      exact .inl hs
    · obtain ⟨γ, -, hγ, hs⟩ := (h.left α hα j _).mp hs
      obtain rfl := h.enum_unique _ _ _ _ hE hγ
      exact (h.sets _ hβ1 _ _).mpr hs
  · exact fun hs ↦ .inr ((h.left α hα j _).mpr ⟨β, hβ, hE, (h.sets _ hβ1 _ _).mp hs⟩)

/-- The bounds of a stage are given by a function. -/
private theorem exists_bound_eq (h : System V E ι C B G U) (hα : α ∈ aleph1In V) :
    ∃ bd : ℕ → ℕ, ∀ m b, Bound (U α) m b ↔ b = bd m := by
  obtain ⟨num, bd, hU, -⟩ := (h.stage α hα).2.2.exists_line
  refine ⟨bd, fun m b ↦ ?_⟩
  simp only [Bound, hU]
  simp [eq_comm]

/-- The members of the family are pairwise disjoint. -/
private theorem isDisjoint (h : System V E ι C B G U) : IsDisjoint C (Index V) := by
  have ho := isOrdinal_aleph1In (M := V)
  have hnew {α : ZFSet.{u}} (hα : α ∈ aleph1In V) {n σ x}
      (hx : InBody (Piece (setsOf (G α)) (Bound (U α)) n σ) x) :
      (∀ τ : Str, ¬ InBody (PointTree τ) x) ∧
        ∀ β ∈ α, ∀ i, ¬ InBody (sec C (ZFSet.pair β (zfNat i))) x := by
    obtain ⟨bd, hbd⟩ := h.exists_bound_eq hα
    refine ⟨fun τ hτ ↦ hx.avoid hbd (Nat.pair 0 (Nat.pair 0 (encode τ))) fun k ↦
      .inl ⟨encode τ, τ, by simp, encodek τ, hτ k⟩, fun β hβ i hi ↦ ?_⟩
    have h0 : ∅ ∈ α := by
      rcases (ho.mem hα).mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero) with h | h | h
      · exact (ZFSet.notMem_empty _ h).elim
      · exact (ZFSet.notMem_empty _ (h ▸ hβ)).elim
      · exact h
    obtain ⟨n, hn⟩ := (h.enum α hα h0).2 β hβ
    refine hx.avoid hbd (Nat.pair n i) ?_
    rw [h.setsOf_eq hα hβ (by simpa using hn)]
    simpa using hi
  refine ⟨h.subC, fun b n hb ↦ ?_, fun b hb s t hs ht ↦ ?_,
    fun b hb b' hb' x hx hx' ↦ ?_, fun σ ↦ ?_⟩
  · obtain ⟨hb', -⟩ := ZFSet.pair_mem_prod.mp (h.subC hb)
    obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.mp hb'
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨s, hs, -⟩ := ((h.stage α hα).2.2.sets i _).mp ((h.sets α hα i n).mp hb)
    exact ⟨s, hs⟩
  · obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.mp hb
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨bd, hbd⟩ := h.exists_bound_eq hα
    rw [h.sec_eq hα] at hs ⊢
    rcases hs with ⟨k, σ, hi, hk, hs⟩ | ⟨k, n, σ, hi, hk, hs⟩
    · exact .inl ⟨k, σ, hi, hk, PointTree.prefix hs ht⟩
    · exact .inr ⟨k, n, σ, hi, hk, Piece.prefix hbd hs ht⟩
  · obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.mp hb
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨α', hα', i', hi', rfl⟩ := ZFSet.mem_prod.mp hb'
    obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi'
    have hy := hx
    have hy' := hx'
    rw [h.sec_eq hα] at hx
    rw [h.sec_eq hα'] at hx'
    rcases stageSet_cases hx with ⟨k, σ, -, -, he⟩ | ⟨k, n, σ, hi, hk, he⟩ <;>
      rcases stageSet_cases hx' with ⟨k', σ', -, -, he'⟩ | ⟨k', n', σ', hi', hk', he'⟩ <;>
        rw [he] at hx <;> rw [he'] at hx'
    · rw [h.sec_eq hα, h.sec_eq hα', he, he']
      have hp := (inBody_pointTree.mp hx).symm.trans (inBody_pointTree.mp hx')
      ext s
      rw [mem_pointTree, mem_pointTree, hp]
    · exact ((hnew hα' hx').1 _ hx).elim
    · exact ((hnew hα hx).1 _ hx').elim
    · rcases (ho.mem hα).mem_trichotomous (ho.mem hα') with hlt | rfl | hlt
      · exact ((hnew hα' hx').2 _ hlt _ hy).elim
      · obtain ⟨bd, hbd⟩ := h.exists_bound_eq hα
        obtain ⟨rfl, rfl⟩ := hx.unique hbd hx'
        rw [h.sec_eq hα, h.sec_eq hα, he, he']
      · exact ((hnew hα hx).2 _ hlt _ hy').elim
  · have h0 : (∅ : ZFSet.{u}) ∈ aleph1In V :=
      ho.isTransitive.mem_trans ZFSet.omega_zero omega_mem_aleph1In
    refine ⟨ZFSet.pair ∅ (zfNat (Nat.pair 0 (encode σ))),
      ZFSet.pair_mem_prod.mpr ⟨h0, zfNat_mem_omega _⟩, ?_⟩
    rw [h.sec_eq h0]
    have hb : InBody (stageSet (setsOf (G ∅)) (Bound (U ∅)) (Nat.pair 0 (encode σ))) (point σ) :=
      fun k ↦ .inl ⟨_, σ, rfl, encodek σ, inBody_pointTree.mpr rfl k⟩
    rcases stageSet_cases hb with ⟨k, τ, hk, hτ, he⟩ | ⟨k, n, τ, hk, -⟩
    · obtain rfl := (Nat.pair_eq_pair.mp hk).2
      rw [he, Option.some.inj (hτ.symm.trans (encodek σ))]
    · exact absurd (Nat.pair_eq_pair.mp hk).1 (by omega)

/-- **There is a good line for every countable elementary submodel which contains the numbering of
the sets of natural numbers.** -/
private theorem exists_isGoodLine (h : System V E ι C B G U) (hm : Model V θ N) (hι : ι ∈ N)
    (h1 : aleph1In V ∈ N) : ∃ ℓ, IsGoodLine V C (Index V) N ℓ ∧
      ∀ k : ℕ, ZFSet.pair (N ∩ aleph1In V) (zfNat k) ∈ B ↔ ∃ j, ℓ.num j = k := by
  have hδ : N ∩ aleph1In V ∈ aleph1In V := hm.height_mem
  have ho := isOrdinal_aleph1In (M := V)
  have h0 : ∅ ∈ N ∩ aleph1In V := ZFSet.mem_inter.mpr
    ⟨elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, h1⟩,
      ho.isTransitive.mem_trans ZFSet.omega_zero omega_mem_aleph1In⟩
  generalize hδe : N ∩ aleph1In V = δ at hδ h0 ⊢
  obtain ⟨hG, hU, hGU⟩ := h.stage δ hδ
  obtain ⟨num, bd, hn, hz, hs⟩ := hGU.exists_line
  obtain ⟨hen, hsur⟩ := h.enum δ hδ h0
  choose g hg hgE using hen
  let ℓ : Line.{u} := ⟨fun j ↦ ZFSet.pair (g j.unpair.1) (zfNat j.unpair.2), num, bd⟩
  have hidx (j) : ℓ.idx j ∈ Index V := ZFSet.pair_mem_prod.mpr
    ⟨ho.isTransitive _ hδ (hg _), zfNat_mem_omega _⟩
  have hset (j) : setsOf (G δ) j = sec C (ℓ.idx j) := h.setsOf_eq hδ (hg _) (hgE _)
  have hgood (j m x : ℕ) : Good C (ℓ.idx j) m x ↔ Avoids (setsOf (G δ) j) m x := by
    rw [hset]
    refine and_congr_right fun _ ↦ ⟨fun h s hs t ht ↦ ?_, fun h' s hs hC ↦ ?_⟩
    · exact fun htC ↦ h s hs (ht ▸ htC)
    · obtain ⟨t, rfl⟩ := h.isDisjoint.code _ _ hC
      exact h' _ hs t rfl hC
  have hb : Built C ℓ (setsOf (G δ)) (treesOf (G δ)) := ⟨hgood, hz, hs⟩
  have hbd (m b) : Bound (U δ) m b ↔ b = bd m := by
    simp only [Bound, hn]
    simp [eq_comm]
  refine ⟨ℓ, ⟨hidx, fun S hS hpos ↦ ?_, hb.steep, ?_, hb.num_mono, fun j ↦ ⟨?_, (hs j).lt_mark⟩,
    fun x n hx ↦ ?_⟩, fun k ↦ (h.tower δ hδ k).trans ?_⟩
  · have hSN : natSet.{u} (encode '' S) ∈ N := hS
    have hSP : natSet.{u} (encode '' S) ∈ powersetIn V ZFSet.omega :=
      (mem_powersetIn omega_mem).mpr ⟨hm.trans hSN, natSet_subset _⟩
    obtain ⟨ξ', hξ', hξι'⟩ := h.inj.1.2 _ hSP
    obtain ⟨ξ, hξN, hξ⟩ := hm.pick (hm.section_mem h1 hι hSN)
      ⟨ξ', ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (h.inj.1.1 hξ')).2, hξ'⟩⟩
    obtain ⟨hξ1, hξ⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨n, hξE⟩ := hsur ξ (hδe ▸ ZFSet.mem_inter.mpr ⟨hξN, hξ1⟩)
    have hSn : treesOf (G δ) n = S := by
      ext w
      refine (h.right δ hδ n _).trans ⟨?_, fun hw ↦ ⟨ξ, hξE, _, hξ,
        zfNat_mem_natSet.mpr ⟨w, hw, rfl⟩⟩⟩
      rintro ⟨η, hη, T, hT, hw⟩
      obtain rfl := h.enum_unique _ _ _ _ hξE hη
      obtain rfl := h.inj.2 _ (ZFSet.pair_mem_prod.mp (h.inj.1.1 hT)).1 _ hSP _ hξ1 hT hξ
      obtain ⟨w', hw', he⟩ := zfNat_mem_natSet.mp hw
      exact encode_injective he ▸ hw'
    rw [← hSn] at hpos ⊢
    exact hb.meets hidx hpos
  · have hA := arithClosed_reals (V := V)
    obtain ⟨Q, hQ, hQ'⟩ : ∃ Q : ℕ × ℕ × ℕ → Prop, Ar (reals V) Q ∧ ∀ j m x,
        Avoids (setsOf (G δ) j) m x ↔ Q (j, m, x) := ⟨_, uar_avoids.ar hG hG, fun _ _ _ ↦ Iff.rfl⟩
    have hUA : Ar (reals V) (fun n : ℕ ↦ n ∈ U δ) := by unfold Ar; simpa using hU
    have : Ar (reals V) fun p : ℕ × Node ↦ ∀ j x v : ℕ, p.1 ≤ j → p.2[j]? = some x →
        Nat.pair 0 (Nat.pair (j + 1) v) ∈ U δ → Q (j, v.unpair.1, x) ∧ x ≤ v.unpair.2 := by
      arith hA [hQ, hUA, Primrec₂.natPair, Primrec.unpair]
    refine this.of_iff fun p ↦ ⟨fun h j x hj hx ↦ ?_, fun h j x v hj hx hv ↦ ?_⟩
    · have := h j x _ hj hx ((hn j _).mpr rfl)
      rw [← hQ'] at this
      simpa [hgood, ℓ] using this
    · obtain rfl := (hn j v).mp hv
      have := h j x hj hx
      rw [← hQ']
      simpa [hgood, ℓ] using this
  · obtain ⟨H, hH⟩ := hb.advance j
    exact hH.lt_bound
  · by_contra! hno
    simp only [← hset] at hx
    obtain ⟨n, σ, hσ⟩ := exists_inBody (c := setsOf (G δ)) hbd
      (fun m ↦ hset m ▸ hno _ (hidx m)) hx
    refine hno (ZFSet.pair δ (zfNat (Nat.pair 1 (encode (n, σ)))))
      (ZFSet.pair_mem_prod.mpr ⟨hδ, zfNat_mem_omega _⟩) fun k ↦ ?_
    rw [h.sec_eq hδ]
    exact .inr ⟨_, n, σ, rfl, encodek _, hσ k⟩
  · constructor
    · rintro ⟨j, v, hv, rfl⟩
      exact ⟨j, by rw [(hn j v).mp hv]; simp [ℓ]⟩
    · rintro ⟨j, rfl⟩
      exact ⟨j, _, (hn j _).mpr rfl, by simp [ℓ]⟩

end System

/-- **The ground model.** Under the continuum hypothesis there are a family of pairwise disjoint
closed sets and a tower such that there is a good line for each countable elementary submodel which
contains a certain parameter, and the marks on the line form the row of the tower at the height of
the submodel. -/
theorem exists_ground (hCH : CHIn V) : ∃ C ∈ V, ∃ B A e, IsDisjoint C (Index V) ∧
    Setting V B A e ∅ ∧ ∃ X ∈ V, ∀ θ N, Model V θ N → X ∈ N →
      ArithModel V θ N ∧ C ∈ N ∧ Index V ∈ N ∧ B ∈ N ∧ A ∈ N ∧ e ∈ N ∧
        ∃ ℓ, IsGoodLine V C (Index V) N ℓ ∧
          ∀ k : ℕ, ZFSet.pair (N ∩ aleph1In V) (zfNat k) ∈ B ↔ ∃ j, ℓ.num j = k := by
  obtain ⟨E, ι, C, B, A, e, G, U, h, hs⟩ := exists_system hCH
  have h1 := aleph1In_mem (M := V)
  refine ⟨C, h.memC, B, A, e, h.isDisjoint, hs, ZFSet.pair (ZFSet.pair primSet ι)
    (ZFSet.pair (ZFSet.pair (aleph1In V) C) (ZFSet.pair (Index V) (ZFSet.pair B (ZFSet.pair A e)))),
    pair_mem (pair_mem primSet_mem h.memι) (pair_mem (pair_mem h1 h.memC)
      (pair_mem (prod_mem h1 omega_mem) (pair_mem hs.memB (pair_mem hs.memA hs.meme)))),
    fun θ N hm hX ↦ ?_⟩
  have hp {x y} (h : ZFSet.pair x y ∈ N) := elemSubmodel_pair_proj_mem hm.mem hm.regular
    hm.elem.2.2 h
  obtain ⟨h₁, h₂⟩ := hp hX
  obtain ⟨hprim, hι⟩ := hp h₁
  obtain ⟨h₃, h₄⟩ := hp h₂
  obtain ⟨h1N, hC⟩ := hp h₃
  obtain ⟨hΩ, h₅⟩ := hp h₄
  obtain ⟨hB, h₆⟩ := hp h₅
  obtain ⟨hA, he⟩ := hp h₆
  exact ⟨⟨hm, hprim⟩, hC, hΩ, hB, hA, he, h.exists_isGoodLine hm hι h1N⟩

end TopologyByExample.Forcing.PartitionTight
