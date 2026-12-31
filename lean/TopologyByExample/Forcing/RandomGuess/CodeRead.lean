/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodeFusion
import TopologyByExample.Forcing.Arithmetic.Submodel
import TopologyByExample.Forcing.MeasuredQSet.Codes
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Continuous reading of names for the coding forcing

A table of names for the forcing which codes a set gives a relation between conditions, places and
codes of lists. A condition reads the names continuously if each value is decided by all its
restrictions to long nodes. By fusion there are such conditions below all conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r θ N P Y : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ} {κ : Type*} {x : κ → ℕ → Bool} {Z : Set κ} {F G : Set ℕ} {s t t' : Seq}
  {Dc : Set ℕ → ℕ → ℕ → ℕ → Prop} {e m a a' : ℕ} {T : Set Seq} {E : Set Str}

/-! ### Restrictions of conditions to nodes -/

/-- The code of the restriction of the condition with code `F` to the node `t`. -/
def cut (F : Set ℕ) (t : Seq) : Set ℕ := {n | ∃ s ∈ restrict (treeOf F) t, encode s = n}

/-- The restriction is coded. -/
theorem treeOf_cut (F : Set ℕ) (t : Seq) : treeOf (cut F t) = restrict (treeOf F) t := by
  ext s
  exact ⟨fun ⟨_, h, he⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨s, h, rfl⟩⟩

/-- The restriction is smaller. -/
theorem cut_subset (F : Set ℕ) (t : Seq) : cut F t ⊆ F := by
  rintro _ ⟨s, hs, rfl⟩
  exact hs.1

/-- Restrictions to longer nodes are smaller. -/
theorem cut_anti (h : t <+: t') : cut F t' ⊆ cut F t := by
  rintro _ ⟨s, ⟨hs, h1⟩, rfl⟩
  refine ⟨s, ⟨hs, ?_⟩, rfl⟩
  rcases h1 with h1 | h1
  · exact List.prefix_or_prefix_of_prefix h1 h
  · exact .inr (h.trans h1)

/-- Restrictions preserve inclusions. -/
theorem cut_mono (h : F ⊆ G) : cut F t ⊆ cut G t := by
  rintro _ ⟨s, ⟨hs, h1⟩, rfl⟩
  exact ⟨s, ⟨h hs, h1⟩, rfl⟩

/-- Sets of codes of sequences are determined by the sequences. -/
theorem IsCodes.subset (hP : IsCodes V W x Z P) (hF : natSet F ∈ P) (h : treeOf F ⊆ treeOf G) :
    F ⊆ G := fun n hn ↦ by
  obtain ⟨s, rfl⟩ := ((hP.mem F).mp hF).2.1 n hn
  exact h hn

/-- Restrictions of conditions are conditions. -/
theorem IsCodes.cut_mem (hP : IsCodes V W x Z P) (hF : natSet F ∈ P) (ht : t ∈ treeOf F) :
    natSet (cut F t) ∈ P := by
  obtain ⟨R, hR, hRt⟩ := hP.exists_restrict hF ht
  have h : R = cut F t := by
    refine (hP.subset hR ?_).antisymm ?_
    · rw [hRt, treeOf_cut]
    · rintro _ ⟨s, hs, rfl⟩
      exact (hRt.symm ▸ hs : s ∈ treeOf R)
  exact h ▸ hR

/-- Restrictions are arithmetical. -/
theorem ar_cut {𝒲 : Set (Set ℕ)} (h𝒲 : ArithClosed 𝒲) {α : Type*} [Primcodable α] {F : α → Set ℕ}
    (hF : Ar 𝒲 fun p : α × ℕ ↦ p.2 ∈ F p.1) :
    Ar 𝒲 fun p : (α × Seq) × ℕ ↦ p.2 ∈ cut (F p.1.1) p.1.2 := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : α × ℕ → Prop, Ar 𝒲 Q ∧ ∀ a n, n ∈ F a ↔ Q (a, n) :=
    ⟨_, hF, fun _ _ ↦ Iff.rfl⟩
  have : Ar 𝒲 fun p : (α × Seq) × ℕ ↦ ∃ s : Seq, (Q (p.1.1, encode s) ∧
      (s <+: p.1.2 ∨ p.1.2 <+: s)) ∧ encode s = p.2 := by arith h𝒲 [hQ]
  refine this.of_iff fun p ↦ ?_
  simp only [← h]
  rfl

/-- Walks from nodes of a tree stay in the tree. -/
theorem IsWalk.mem (h : IsWalk T E s t) (hs : s ∈ T) : t ∈ T := by
  rcases List.eq_nil_or_concat t with rfl | ⟨r, v, rfl⟩
  · exact (List.prefix_nil.mp h.1) ▸ hs
  · simp only [List.concat_eq_append] at h ⊢
    rcases List.prefix_concat_iff.mp h.1 with h1 | h1
    · exact h1 ▸ hs
    · exact (h.2 r v h1 List.prefix_rfl).1

/-! ### Names of double sequences of lists -/

/-- The relation `Dc` describes when conditions decide the values of the names. -/
structure Decided (P : ZFSet.{u}) (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop) : Prop where
  down : ∀ {F G e m a}, natSet F ∈ P → F ⊆ G → Dc G e m a → Dc F e m a
  unique : ∀ {F e m a a'}, Dc F e m a → Dc F e m a' → a = a'
  small : ∀ {F e m a}, Dc F e m a → weight (listSet a) ≤ 2⁻¹ ^ m
  dense : ∀ F, natSet F ∈ P → ∀ e m, ∃ F' ⊆ F, natSet F' ∈ P ∧ ∃ a, Dc F' e m a

/-- The names are given by a table in the submodel. -/
def TabledIn (N : ZFSet.{u}) (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop) : Prop :=
  ∃ A ∈ N, ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
    (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A

/-- The condition reads the first `d` names continuously. -/
def ReadsC (Dc : Set ℕ → ℕ → ℕ → ℕ → Prop) (F : Set ℕ) (d : ℕ) : Prop := ∀ e < d, ∀ m : ℕ,
  ∃ n : ℕ, ∀ t ∈ treeOf F, n ≤ t.length → ∃ a, Dc (cut F t) e m a

/-- A table of names in terms of the code of the place. -/
private theorem tabled_iff {A : ZFSet.{u}} (hD : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
    (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A) :
    (∃ g ∈ ZFSet.prod ZFSet.omega ZFSet.omega, g = ZFSet.pair (zfNat e) (zfNat m) ∧
      ZFSet.pair (natSet F) (ZFSet.pair g (zfNat a)) ∈ A) ↔ Dc F e m a := by
  rw [hD]
  constructor
  · rintro ⟨_, -, rfl, h⟩
    exact h
  · exact fun h ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩, rfl, h⟩

/-- Decisions of sequences of conditions in the submodel are arithmetical. -/
theorem TabledIn.ar (hm : ArithModel W θ N) (hPN : P ∈ N) (hPω : ∀ p ∈ P, p ⊆ ZFSet.omega)
    (hD : TabledIn N Dc) {H : Set ℕ} (hH : H ∈ reals N) (hHP : ∀ n, natSet (row H n) ∈ P) :
    Ar (reals N) fun p : ℕ × ℕ × ℕ × ℕ ↦ Dc (row H p.1) p.2.1 p.2.2.1 p.2.2.2 := by
  have hne := hm.nonempty
  have hω := hm.omega
  have hg := Model.prod_mem hm.model hω hω
  have hA := hm.arithClosed
  obtain ⟨A, hAN, hAD⟩ := hD
  obtain ⟨K, hK, hKR⟩ := PAr.bdef hm (R := fun H U n ↦ ∀ m : ℕ, m ∈ U ↔ Nat.pair n m ∈ H)
    (by parith [Primrec₂.natPair]) hH
  have h1 : BDef N fun ρ ↦ ∃ p ∈ P, K (ρ 0) p ∧ ∃ g ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
      g = ZFSet.pair (ρ 1) (ρ 2) ∧ ZFSet.pair p (ZFSet.pair g (ρ 3)) ∈ A := by
    have e : BDef N fun ρ ↦ K (ρ 1) (ρ 0) := bdef_reindex hK fun | 0 => 1 | _ => 0
    bdef hne [e]
  have h2 := (ar_of_bdef hm (R := fun n e m a _ ↦ ∃ p ∈ P, K n p ∧
    ∃ g ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
      g = ZFSet.pair e m ∧ ZFSet.pair p (ZFSet.pair g a) ∈ A) h1).comp hA
    (f := fun p : ℕ × ℕ × ℕ × ℕ ↦ (p.1, p.2.1, p.2.2.1, p.2.2.2, 0)) (by arith hA)
  refine h2.of_iff fun ⟨n, e, m, a⟩ ↦ ?_
  constructor
  · rintro ⟨p, hp, h1, h2⟩
    obtain ⟨S, rfl⟩ := exists_natSet (hPω p hp)
    have h3 : S = row H n := Set.ext ((hKR _ _).mp h1)
    exact h3 ▸ (tabled_iff hAD).mp h2
  · exact fun h ↦ ⟨_, hHP n, (hKR _ _).mpr fun m ↦ Iff.rfl, (tabled_iff hAD).mpr h⟩

/-- Continuous reading is given by a bounded formula. -/
theorem TabledIn.reads (hm : ArithModel W θ N) (hP : IsCodes V W x Z P) (hPN : P ∈ N)
    (hD : TabledIn N Dc) (d : ℕ) : ∃ K : ZFSet.{u} → Prop, BDef N (fun ρ ↦ K (ρ 1)) ∧
      ∀ F, natSet F ∈ P → (K (natSet F) ↔ ReadsC Dc F d) := by
  have hne := hm.nonempty
  have hω := hm.omega
  have hg := Model.prod_mem hm.model hω hω
  have hA := hm.arithClosed
  have hd := hm.nat d
  obtain ⟨A, hAN, hAD⟩ := hD
  obtain ⟨C, hC, hCm⟩ := MeasuredQSet.exists_rel_model hm (R := fun s t _ ↦ ∃ s' t' : Seq,
    encode s' = s ∧ encode t' = t ∧ (s' <+: t' ∨ t' <+: s')) (by arith hA)
  obtain ⟨L, hL, hLm⟩ := MeasuredQSet.exists_rel_model hm (R := fun n t _ ↦ ∃ t' : Seq,
    encode t' = t ∧ n ≤ t'.length) (by arith hA)
  refine ⟨fun F ↦ ∀ e ∈ zfNat d, ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, ∀ t ∈ ZFSet.omega, t ∈ F →
    (∃ o ∈ ZFSet.omega, ZFSet.pair n (ZFSet.pair t o) ∈ L) → ∃ p ∈ P, (∀ s ∈ ZFSet.omega,
      (s ∈ p → s ∈ F ∧ ∃ o ∈ ZFSet.omega, ZFSet.pair s (ZFSet.pair t o) ∈ C) ∧
      (s ∈ F → (∃ o ∈ ZFSet.omega, ZFSet.pair s (ZFSet.pair t o) ∈ C) → s ∈ p)) ∧
      ∃ g ∈ ZFSet.prod ZFSet.omega ZFSet.omega, g = ZFSet.pair e m ∧ ∃ a ∈ ZFSet.omega,
        ZFSet.pair p (ZFSet.pair g a) ∈ A, by bdef hne, fun F hF ↦ ?_⟩
  have hc (t : Seq) {S : Set ℕ} : (∀ s ∈ ZFSet.omega.{u},
      (s ∈ natSet S → s ∈ natSet F ∧ ∃ o ∈ ZFSet.omega,
        ZFSet.pair s (ZFSet.pair (zfNat (encode t)) o) ∈ C) ∧
      (s ∈ natSet F → (∃ o ∈ ZFSet.omega, ZFSet.pair s (ZFSet.pair (zfNat (encode t)) o) ∈ C) →
        s ∈ natSet S)) ↔ S = cut F t := by
    have h1 (n : ℕ) : (∃ o ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat n) (ZFSet.pair (zfNat (encode t)) o)
        ∈ C) ↔ ∃ s : Seq, encode s = n ∧ (s <+: t ∨ t <+: s) := by
      simp only [exists_mem_omega, hCm]
      constructor
      · rintro ⟨-, s, t', rfl, he, h2⟩
        exact ⟨s, rfl, encode_injective he ▸ h2⟩
      · rintro ⟨s, rfl, h2⟩
        exact ⟨0, s, t, rfl, rfl, h2⟩
    constructor
    · refine fun h ↦ Set.ext fun n ↦ ?_
      obtain ⟨h2, h3⟩ := h _ (zfNat_mem_omega n)
      rw [h1, zfNat_mem_natSet, zfNat_mem_natSet] at h2 h3
      constructor
      · intro hn
        obtain ⟨hn, s, rfl, hs⟩ := h2 hn
        exact ⟨s, ⟨hn, hs⟩, rfl⟩
      · rintro ⟨s, ⟨hn, hs⟩, rfl⟩
        exact h3 hn ⟨s, rfl, hs⟩
    · rintro rfl s hsω
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hsω
      rw [h1, zfNat_mem_natSet, zfNat_mem_natSet]
      constructor
      · rintro ⟨s, ⟨hn, hs⟩, rfl⟩
        exact ⟨hn, s, rfl, hs⟩
      · rintro hn ⟨s, rfl, hs⟩
        exact ⟨s, ⟨hn, hs⟩, rfl⟩
  constructor
  · intro h e he m
    obtain ⟨n, hn, h⟩ := h _ (zfNat_mem_iff.mpr he) _ (zfNat_mem_omega m)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨n, fun t ht hl ↦ ?_⟩
    obtain ⟨p, hp, h1, g, -, rfl, a, ha, h2⟩ := h _ (zfNat_mem_omega (encode t))
      (zfNat_mem_natSet.mpr ht) ⟨_, zfNat_mem_omega 0, (hLm _ _ _).mpr ⟨t, rfl, hl⟩⟩
    obtain ⟨S, rfl⟩ := exists_natSet (hP.omega p hp)
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    exact ⟨a, (hc t).mp h1 ▸ (hAD _ _ _ _).mpr h2⟩
  · intro h e he m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨e, hed, rfl⟩ := mem_zfNat_nat_iff.mp he
    obtain ⟨n, h⟩ := h e hed m
    refine ⟨_, zfNat_mem_omega n, fun t ht htF hl ↦ ?_⟩
    obtain ⟨t, rfl⟩ := mem_omega_iff.mp ht
    obtain ⟨t, rfl⟩ := ((hP.mem F).mp hF).2.1 t (zfNat_mem_natSet.mp htF)
    obtain ⟨o, ho, hl⟩ := hl
    obtain ⟨o, rfl⟩ := mem_omega_iff.mp ho
    obtain ⟨t', he, hl⟩ := (hLm _ _ _).mp hl
    rw [encode_injective he] at hl
    obtain ⟨a, ha⟩ := h t (zfNat_mem_natSet.mp htF) hl
    exact ⟨_, hP.cut_mem hF (zfNat_mem_natSet.mp htF), (hc t).mpr rfl, _,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega e, zfNat_mem_omega m⟩, rfl, _, zfNat_mem_omega a,
      (hAD _ _ _ _).mp ha⟩

/-- Decisions of conditions given by the rows of a set of the model are arithmetical. -/
theorem ar_decided {A : ZFSet.{u}} (hAW : A ∈ W) (hA : ∀ F e m a, Dc F e m a ↔
    ZFSet.pair (natSet F) (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A) {b : Set ℕ}
    (hb : b ∈ reals W) :
    Ar (reals W) fun p : (ℕ × ℕ × ℕ) × ℕ ↦ Dc (row b p.2) p.1.1 p.1.2.1 p.1.2.2 := by
  have hAr := arithClosed_reals (V := W)
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := W) Primrec₂.natPair
  have h1 := ar_definable (R := fun q F ↦ ∃ e ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega,
    ∃ c ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair m a) c ∈ π ∧ ZFSet.pair (ZFSet.pair e c) q ∈ π ∧
      ZFSet.pair F (ZFSet.pair (ZFSet.pair e m) a) ∈ A) (by zfdef) hb
  refine (h1.comp hAr (f := fun p : (ℕ × ℕ × ℕ) × ℕ ↦
    (Nat.pair p.1.1 (Nat.pair p.1.2.1 p.1.2.2), p.2)) (by arith hAr [Primrec₂.natPair])).of_iff
    fun ⟨⟨e, m, a⟩, n⟩ ↦ ?_
  simp only [exists_mem_omega, hpi, ← hA]
  constructor
  · rintro ⟨e', m', a', c, h1, h2, h⟩
    obtain ⟨rfl, h3⟩ := Nat.pair_eq_pair.mp h2
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp (h3.trans h1)
    exact h
  · exact fun h ↦ ⟨e, m, a, _, rfl, rfl, h⟩

/-- **Continuous reading of dense choices.** This also applies to relations with several
possible values at a place. -/
theorem exists_readsC (h : IsGround V ι r U) (hc : Catching V W U) (hY : Y ∈ W) (hPW : P ∈ W)
    (hP : IsCodes V W (points V U) (indices V Y) P)
    (down : ∀ {F G e m a}, natSet F ∈ P → F ⊆ G → Dc G e m a → Dc F e m a)
    (dense : ∀ F, natSet F ∈ P → ∀ e m, ∃ F' ⊆ F, natSet F' ∈ P ∧ ∃ a, Dc F' e m a)
    {A : ZFSet.{u}}
    (hAW : A ∈ W) (hA : ∀ F e m a, Dc F e m a ↔ ZFSet.pair (natSet F)
      (ZFSet.pair (ZFSet.pair (zfNat e) (zfNat m)) (zfNat a)) ∈ A)
    {F : Set ℕ} (hF : natSet F ∈ P) (d : ℕ) : ∃ F' ⊆ F, natSet F' ∈ P ∧ ReadsC Dc F' d := by
  obtain ⟨θ, N, hm, hN⟩ := TreePoset.exists_model_list (V := W) [primSet, r, aleph1In V,
    powersetIn V ZFSet.omega, P, A, natSet F] fun y hy ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
      rcases hy with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [primSet_mem, hP.sub h.mem, hP.sub aleph1In_mem, hP.sub (powersetIn_mem omega_mem),
        hPW, hAW, trans hPW hF]
  have hm' : ArithModel W θ N := ⟨hm, hN _ (by simp)⟩
  have hne := hm'.nonempty
  have hω := hm'.omega
  have hAN : A ∈ N := hN _ (by simp)
  have hPN : P ∈ N := hN _ (by simp)
  have hr : r ∈ N := hN _ (by simp)
  have h1 : aleph1In V ∈ N := hN _ (by simp)
  have hPV : powersetIn V ZFSet.omega ∈ N := hN _ (by simp)
  have hFN : natSet F ∈ N := hN _ (by simp)
  have hg := Model.prod_mem hm hω hω
  have hAr := arithClosed_reals (V := W)
  obtain ⟨G, -, hG, hGG, hGk⟩ := exists_fusion h hc hm' hr h1 hPV hY hP hPN
    (R := fun k F ↦ ∃ a, Dc F k.unpair.1 k.unpair.2 a) (fun b hb ↦ by
      have h1 := ar_decided hAW hA hb
      obtain ⟨Q, hQ, hQD⟩ : ∃ Q : (ℕ × ℕ × ℕ) × ℕ → Prop, Ar (reals W) Q ∧ ∀ n e m a,
        Dc (row b n) e m a ↔ Q ((e, m, a), n) := ⟨_, h1, fun _ _ _ _ ↦ Iff.rfl⟩
      simp only [hQD]
      arith hAr [hQ, Primrec.unpair])
    (fun k G hG hGP ↦ by
      have h1 := hm'.nat k.unpair.1
      have h2 := hm'.nat k.unpair.2
      refine ⟨fun _ F ↦ ∃ g ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
        g = ZFSet.pair (zfNat k.unpair.1) (zfNat k.unpair.2) ∧ ∃ a ∈ ZFSet.omega,
          ZFSet.pair F (ZFSet.pair g a) ∈ A, by bdef hne, fun i t ht ↦ ?_, fun i _ F hF ↦ ?_⟩
      · obtain ⟨F', hF', hF'P, a, ha⟩ := dense _ (hP.cut_mem hGP ht) k.unpair.1 k.unpair.2
        exact ⟨F', hF'P, fun s hs ↦ treeOf_cut G t ▸ hF' hs, _, ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, rfl, _, zfNat_mem_omega a, (hA _ _ _ _).mp ha⟩
      · rintro ⟨g, -, rfl, a, ha, h3⟩
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
        exact ⟨a, (hA _ _ _ _).mpr h3⟩) hFN hF
  refine ⟨G, hGG, hG, fun e _ m ↦ (hGk (Nat.pair e m)).imp fun n hn t ht hl ↦ ?_⟩
  obtain ⟨F', -, -, ⟨a, ha⟩, h1⟩ := hn t ht hl
  rw [Nat.unpair_pair] at ha
  have h2 := hP.cut_mem hG ht
  exact ⟨a, down h2 (hP.subset h2 (treeOf_cut G t ▸ h1)) ha⟩

end TopologyByExample.Forcing.RandomGuess
