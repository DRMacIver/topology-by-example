/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Codes
public import TopologyByExample.Forcing.EfimovTree.Descend
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Families given at an early stage

A family of the last model whose drops avoid one side is replaced by a set `F` of pairs of a
countable ordinal and a code. The set `F` belongs to the stage where the levels of the family end,
and the drops between its members avoid the same side.

* `IsNodeModel`: the hypotheses on the iteration;
* `Reduct`, `exists_reduct`: the set `F`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {I d c γ δ κ lam a b s s' t t' D D' e i n q w x φ C ρ F A E : ZFSet.{u}}

/-- The properties of the iteration which are used for the system of nodes. -/
structure IsNodeModel (hG : IsGeneric (B.poset B.index_top) G) (I d c : ZFSet.{u}) : Prop where
  blocks : IsBlocks M.carrier d
  num : IsNumbering (aleph1In M.carrier) I
  num_mem : I ∈ M.carrier
  code_mem : c ∈ M.carrier
  step : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier), StepAt hG hβ
  ch : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier), CHIn (St hG (B.index_lt hβ))
  cohen : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier), IsLim β → ∃ H,
    IsGenExt (St hG (B.index_lt hβ)) (St hG (B.index_succ hβ)) (cohen (St hG (B.index_lt hβ)))
      (cohenLe (St hG (B.index_lt hβ))) H ∧
        (∃ X ∈ St hG (B.index_succ hβ), ∀ p, p ∈ X ↔ p ∈ H) ∧
          ∀ x ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u},
            (Bit H (place d x n) {∅} ↔ BitAt M d c (gs (G := G) B.index_top) β x n)

/-- The ordinal `t` is the code of the node `(s, a)` with the place `D`. -/
def CodeOf (e s a D t : ZFSet.{u}) : Prop := ZFSet.pair (ZFSet.pair s (ZFSet.pair a D)) t ∈ e

/-- It suffices to consider one set of sides. -/
theorem avoids_iff {g : ZFSet.{u}} (hI : IsNumbering (aleph1In M.carrier) I)
    (hC : Along M (aleph1In M.carrier) I d c g s C) (ha : a ∈ aleph1In M.carrier) (hq : q ∈ a) :
    Avoids M I d c g s a n i q ↔ ∀ m ∈ ZFSet.omega.{u}, LevelAt I C s a q m →
      (∀ z ∈ n, z ∈ m) → ¬(ZFSet.pair a q ∈ C ↔ ∅ ∈ i) := by
  have hO : ZFSet.IsOrdinal (aleph1In M.carrier) := isOrdinal_aleph1In
  refine ⟨fun h ↦ h C hC, fun h C' hC' m hm hl hn ↦ ?_⟩
  have h₁ := hC.levelAt_congr hO hI hC' ha hq (fun _ _ ↦ Iff.rfl) (fun _ _ _ _ ↦ Iff.rfl) hm
  have h₂ := hC.pair_mem_congr hO hI hC' ha hq (fun _ _ ↦ Iff.rfl) (fun _ _ _ _ ↦ Iff.rfl)
  rw [← h₂]
  exact h m hm (h₁.mpr hl) hn

section Definable

variable {N : Set ZFSet.{u}} [TransitiveModel N] {g : ZFSet.{u}}

theorem exists_definable_avoids (hN : M.carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier)
    (hI : IsNumbering (aleph1In M.carrier) I) (hIN : I ∈ N) (hg : g ∈ N) (hd : d ∈ N)
    (hc : c ∈ N) (hn : n ∈ N) :
    ∃ Φ, Definable3 N Φ ∧ ∀ s ∈ powersetIn N (aleph1In M.carrier), ∀ a ∈ aleph1In M.carrier,
      ∀ q ∈ a, (Φ s a q ↔ Avoids M I d c g s a n i q) := by
  have hO := hN (aleph1In_mem (M := M.carrier))
  have hw := omega_mem (M := N)
  have h0 := empty_mem N
  have hP := powersetIn_mem (prod_mem hO hO)
  obtain ⟨Ψ, hΨ, hΨm⟩ := definable_along (M := M) hN h1 hIN hg hd hc
  rw [h1] at hΨm
  refine ⟨fun s a q ↦ ∃ C ∈ powersetIn N (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)),
    Ψ s C ∧ ∀ m ∈ ZFSet.omega.{u}, LevelAt I C s a q m → (∀ z ∈ n, z ∈ m) →
      ¬(ZFSet.pair a q ∈ C ↔ ∅ ∈ i), ?_, fun s hs a ha q hq ↦ ?_⟩
  · unfold LevelAt Sep Tr
    generalize powersetIn N (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) = P at *
    tvdef [hΨ]
  · constructor
    · rintro ⟨C, -, hC, h⟩
      exact (avoids_iff hI ((hΨm s hs C).mp hC) ha hq).mpr h
    · intro h
      obtain ⟨C, hC, hC'⟩ := exists_along (M := M) hN h1 hIN hg hd hc ((mem_powersetIn hO).mp hs).1
      exact ⟨C, hC, (hΨm s hs C).mpr hC', (avoids_iff hI hC' ha hq).mp h⟩

/-- The relation which is reflected. -/
theorem exists_obeyed (hN : M.carrier ⊆ N) (h1 : aleph1In N = aleph1In M.carrier)
    (hI : IsNumbering (aleph1In M.carrier) I) (hIN : I ∈ N) (hg : g ∈ N) (hd : d ∈ N)
    (hc : c ∈ N) (hn : n ∈ N) (he : e ∈ N) (hδ : δ ∈ N) :
    ∃ E ∈ N, ∀ w ∈ aleph1In M.carrier, ∀ t' ∈ aleph1In M.carrier, ∀ x ∈ aleph1In M.carrier,
      ∀ t ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.pair w t') (ZFSet.pair x t) ∈ E ↔
        ∀ s ∈ powersetIn N (aleph1In M.carrier), ∀ a ∈ aleph1In M.carrier,
          ∀ D ∈ aleph1In M.carrier, ∀ s' ∈ powersetIn N (aleph1In M.carrier),
            ∀ a' ∈ aleph1In M.carrier, ∀ D' ∈ aleph1In M.carrier, CodeOf e s a D t →
              CodeOf e s' a' D' t' → ∀ q ∈ a, Drops δ w s' D' x s q →
                Avoids M I d c g s a n i q := by
  have hO := hN (aleph1In_mem (M := M.carrier))
  have hP := powersetIn_mem hO
  obtain ⟨Φ, hΦ, hΦm⟩ := exists_definable_avoids (M := M) (i := i) hN h1 hI hIN hg hd hc
    hn
  have hOO := prod_mem hO hO
  refine ⟨ZFSet.sep (fun z ↦ ∃ w ∈ aleph1In M.carrier, ∃ t' ∈ aleph1In M.carrier,
    ∃ x ∈ aleph1In M.carrier, ∃ t ∈ aleph1In M.carrier,
      z = ZFSet.pair (ZFSet.pair w t') (ZFSet.pair x t) ∧
        ∀ s ∈ powersetIn N (aleph1In M.carrier), ∀ a ∈ aleph1In M.carrier,
          ∀ D ∈ aleph1In M.carrier, ∀ s' ∈ powersetIn N (aleph1In M.carrier),
            ∀ a' ∈ aleph1In M.carrier, ∀ D' ∈ aleph1In M.carrier, CodeOf e s a D t →
              CodeOf e s' a' D' t' → ∀ q ∈ a, Drops δ w s' D' x s q → Φ s a q)
      (ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
        (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))), ?_, ?_⟩
  · refine sep_mem_of_definable ?_ (prod_mem hOO hOO)
    unfold CodeOf Drops
    generalize powersetIn N (aleph1In M.carrier) = P, aleph1In M.carrier = O at *
    tvdef [hΦ]
  · intro w hw t' ht' x hx t ht
    have key : (∀ s ∈ powersetIn N (aleph1In M.carrier), ∀ a ∈ aleph1In M.carrier,
        ∀ D ∈ aleph1In M.carrier, ∀ s' ∈ powersetIn N (aleph1In M.carrier),
          ∀ a' ∈ aleph1In M.carrier, ∀ D' ∈ aleph1In M.carrier, CodeOf e s a D t →
            CodeOf e s' a' D' t' → ∀ q ∈ a, Drops δ w s' D' x s q → Φ s a q) ↔
        ∀ s ∈ powersetIn N (aleph1In M.carrier), ∀ a ∈ aleph1In M.carrier,
          ∀ D ∈ aleph1In M.carrier, ∀ s' ∈ powersetIn N (aleph1In M.carrier),
            ∀ a' ∈ aleph1In M.carrier, ∀ D' ∈ aleph1In M.carrier, CodeOf e s a D t →
              CodeOf e s' a' D' t' → ∀ q ∈ a, Drops δ w s' D' x s q →
                Avoids M I d c g s a n i q :=
      forall₂_congr fun s hs ↦ forall₂_congr fun a ha ↦ forall₂_congr fun D _ ↦
        forall₂_congr fun s' _ ↦ forall₂_congr fun a' _ ↦ forall₂_congr fun D' _ ↦
          imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ forall₂_congr fun q hq ↦
            imp_congr_right fun _ ↦ hΦm s hs a ha q hq
    rw [← key]
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, w₁, _, t₁, _, x₁, _, t₂, _, h, h'⟩ ↦ ?_, fun h ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hw, ht'⟩, ZFSet.pair_mem_prod.mpr
        ⟨hx, ht⟩⟩, w, hw, t', ht', x, hx, t, ht, rfl, h⟩⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact h'

end Definable

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- The set `F` of pairs of an index and a code belongs to the stage `lam`, and drops between its
members avoid one side. It contains the codes of the members of the family `φ` with indices in the
stationary set `A`. -/
structure Reduct (I d c δ γ n i φ e F A lam : ZFSet.{u}) (hlam : lam ∈ aleph2In M.carrier) :
    Prop where
  family : IsFamily (St hG B.index_top) δ γ φ
  code_injective : ∀ p q t, ZFSet.pair p t ∈ e → ZFSet.pair q t ∈ e → p = q
  mem : F ∈ St hG (B.index_lt hlam)
  subset : F ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
  obeys : ∀ w t' x t, ZFSet.pair w t' ∈ F → ZFSet.pair x t ∈ F → w ∈ x → t' ∈ x →
    ∀ s a D s' a' D', CodeOf e s a D t → CodeOf e s' a' D' t' → s ⊆ a → s' ⊆ a' →
      a ∈ aleph1In M.carrier → D ∈ aleph1In M.carrier → a' ∈ aleph1In M.carrier →
        D' ∈ aleph1In M.carrier → (∃ ρ ∈ lam, HasLevel hG ρ s) → s' ∈ St hG (B.index_lt hlam) →
          ∀ q ∈ a, Drops δ w s' D' x s q →
            Avoids M I d c (gs (G := G) B.index_top) s a n i q
  index_mem : A ∈ St hG B.index_top
  index_subset : A ⊆ dom φ
  stationary : IsStationaryIn (St hG B.index_top) A
  follows : ∀ x ∈ A, ∀ s a D, Member φ x s a D → ∃ t, CodeOf e s a D t ∧ ZFSet.pair x t ∈ F
  level : ∀ x ∈ A, ∀ s a D, Member φ x s a D → ∃ ρ ∈ lam, HasLevel hG ρ s

/-- The drops of each member of the family avoid one side. -/
def Bad (I d c δ n i φ : ZFSet.{u}) (_ : IsGeneric (B.poset B.index_top) G) : Prop :=
  ∀ x s a D w s' a' D', Member φ x s a D → Member φ w s' a' D' → w ∈ x → ∀ q,
    Drops δ w s' D' x s q → Avoids M I d c (gs (G := G) B.index_top) s a n i q

theorem exists_reduct (hM : IsNodeModel hG I d c) (hφ : IsFamily (St hG B.index_top) δ γ φ)
    (hn : n ∈ ZFSet.omega.{u}) (hbad : Bad I d c δ n i φ hG)
    (hκ : κ ∈ aleph2In M.carrier) (hlam : lam ∈ aleph2In M.carrier) (hκl : κ ⊆ lam)
    (hA : A ∈ St hG B.index_top) (hAs : A ⊆ dom φ) (hAst : IsStationaryIn (St hG B.index_top) A)
    (hs : ∀ x ∈ A, ∀ s a D, Member φ x s a D → s ∈ St hG (B.index_lt hκ))
    (hl : ∀ x ∈ A, ∀ s a D, Member φ x s a D → ∃ ρ ∈ lam, HasLevel hG ρ s) :
    ∃ e ∈ St hG (B.index_lt hκ), ∃ F A', A' ⊆ A ∧
      Reduct hG I d c δ γ n i φ e F A' lam hlam := by
  classical
  have hT := aleph1_st hG B.index_top
  have hNT := ground_subset hG B.index_top
  have hOT := hNT (aleph1In_mem (M := M.carrier))
  have hκi := B.index_lt hκ
  have hli := B.index_lt hlam
  have hκT := st_mono hG B.index_top hκi (B.index_subset hκi)
  have h1κ := aleph1_st hG hκi
  have hN := ground_subset hG hli
  have h1 := aleph1_st hG hli
  have hON := hN (aleph1In_mem (M := M.carrier))
  obtain ⟨e, he, htot, hinj⟩ := exists_code (hM.ch κ hκ)
  rw [h1κ] at htot
  have hφT := hφ.mem
  have heT := hκT he
  have hPT := powersetIn_mem hOT
  have hmO {x s a D : ZFSet.{u}} (hm : Member φ x s a D) : x ∈ aleph1In M.carrier ∧
      a ∈ aleph1In M.carrier ∧ D ∈ aleph1In M.carrier ∧ s ⊆ a ∧ s ⊆ aleph1In M.carrier ∧
        s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier) := by
    obtain ⟨h₁, h₂, h₃, h₄, h₅, -⟩ := hφ.member hm
    rw [hT] at h₁ h₃ h₄
    have h₆ : s ⊆ aleph1In M.carrier := fun z hz ↦ mem_aleph1_trans (h₅ hz) h₃
    exact ⟨h₁, h₃, h₄, h₅, h₆, (mem_powersetIn hOT).mpr ⟨h₂, h₆⟩⟩
  -- the codes of the family
  have hm₀ {x t : ZFSet.{u}} := pair_mem_pairSep (a := x) (b := t) (A := aleph1In M.carrier)
    (B := aleph1In M.carrier) (R := fun x t ↦ x ∈ A ∧
      ∃ s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier), ∃ a ∈ aleph1In M.carrier,
        ∃ D ∈ aleph1In M.carrier, Member φ x s a D ∧ CodeOf e s a D t)
  have hf : ZFSet.pairSep (fun x t ↦ x ∈ A ∧
      ∃ s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier), ∃ a ∈ aleph1In M.carrier,
        ∃ D ∈ aleph1In M.carrier, Member φ x s a D ∧ CodeOf e s a D t) (aleph1In M.carrier)
          (aleph1In M.carrier) ∈ St hG B.index_top := by
    refine pairSep_mem ?_ hOT hOT
    unfold Member CodeOf
    generalize powersetIn (St hG B.index_top) (aleph1In M.carrier) = P, aleph1In M.carrier = O at *
    tvdef
  have hfsub := Filling.pairSep_subset (A := aleph1In M.carrier) (B := aleph1In M.carrier)
    (R := fun x t ↦ x ∈ A ∧
      ∃ s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier), ∃ a ∈ aleph1In M.carrier,
        ∃ D ∈ aleph1In M.carrier, Member φ x s a D ∧ CodeOf e s a D t)
  generalize ZFSet.pairSep (fun x t ↦ x ∈ A ∧
      ∃ s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier), ∃ a ∈ aleph1In M.carrier,
        ∃ D ∈ aleph1In M.carrier, Member φ x s a D ∧ CodeOf e s a D t) (aleph1In M.carrier)
          (aleph1In M.carrier) = f at hm₀ hf hfsub
  obtain ⟨α, hα, hlα, hfα⟩ := exists_stage_rel hG hlam hf hfsub
  have hδ : δ ∈ St hG hli := by
    rcases ZFSet.mem_insert_iff.mp hφ.bound with h | h
    · exact h ▸ hT ▸ hON
    · have h' : δ ∈ aleph1In M.carrier := hT ▸ h
      exact TransitiveModel.trans hON h'
  obtain ⟨E, hE, hEm⟩ := exists_obeyed (M := M) (δ := δ) (i := i) hN h1 hM.num (hN hM.num_mem)
    (gs_mem hG hli) (hN hM.blocks.mem) (hN hM.code_mem) (trans (omega_mem (M := St hG hli)) hn)
      (st_mono hG hli hκi hκl he) hδ
  have hav {s a q : ZFSet.{u}} (hs : s ⊆ aleph1In M.carrier) (h : ∃ ρ ∈ lam, HasLevel hG ρ s) :
      Avoids M I d c (gs (G := G) hli) s a n i q ↔
        Avoids M I d c (gs (G := G) B.index_top) s a n i q := by
    obtain ⟨ρ, hρ, h⟩ := h
    exact forall_congr' fun C ↦ imp_congr_left (along_congr hG hli hs hρ h)
  have hf₀ {x t : ZFSet.{u}} (h : ZFSet.pair x t ∈ f) : x ∈ A ∧ ∃ s a D, Member φ x s a D ∧
      CodeOf e s a D t :=
    let ⟨_, _, h₁, s, _, a, _, D, _, h₂⟩ := hm₀.mp h
    ⟨h₁, s, a, D, h₂⟩
  have hdec {s a D s' a' D' t : ZFSet.{u}} (h : CodeOf e s a D t) (h' : CodeOf e s' a' D' t) :
      s = s' ∧ a = a' ∧ D = D' :=
    let ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (hinj _ _ _ h h')
    ⟨h₁, ZFSet.pair_inj.mp h₂⟩
  obtain ⟨F, hF, hFs, hFE, A', hA', hA's, hA'st, hfol⟩ := exists_reflects hG hM.step hα hli hlα hE
    hfα hfsub (f := f) (A := A) (fun w t' x t h h' hw ht ↦ by
      obtain ⟨hw₁, ht₁⟩ := ZFSet.pair_mem_prod.mp (hfsub h)
      obtain ⟨hx₁, ht₂⟩ := ZFSet.pair_mem_prod.mp (hfsub h')
      refine (hEm w hw₁ t' ht₁ x hx₁ t ht₂).mpr fun s _ a _ D _ s' _ a' _ D' _ hc hc' q _ hq ↦ ?_
      obtain ⟨-, s₁, a₁, D₁, hm₁, h₁⟩ := hf₀ h
      obtain ⟨hxA, s₂, a₂, D₂, hm₂, h₂⟩ := hf₀ h'
      obtain ⟨rfl, rfl, rfl⟩ := hdec hc h₂
      obtain ⟨rfl, rfl, rfl⟩ := hdec hc' h₁
      exact (hav (hmO hm₂).2.2.2.2.1 (hl x hxA _ _ _ hm₂)).mpr
        (hbad _ _ _ _ _ _ _ _ hm₂ hm₁ hw q hq)) hf hA hAst (fun x hx ↦ by
      obtain ⟨s, a, D, hm⟩ := hφ.exists_member (hAs hx)
      obtain ⟨h₁, h₂, h₃, h₄, -, h₅⟩ := hmO hm
      obtain ⟨t, ht, h⟩ := htot s (hs x hx s a D hm) a h₂ D h₃ h₄
      have := hm₀.mpr ⟨h₁, ht, hx, s, h₅, a, h₂, D, h₃, hm, h⟩
      exact ⟨t, this, this⟩)
  refine ⟨e, he, F, A', hA's, hφ, hinj, hF, hFs, fun w t' x t h h' hw ht s a D s' a' D' hc hc' hsa
    hsa' ha hD ha' hD' hls hls' q hq hdr ↦ ?_, hA', fun x hx ↦ hAs (hA's hx), hA'st,
      fun x hx s a D hm ↦ ?_, fun x hx ↦ hl x (hA's hx)⟩
  · obtain ⟨hw₁, ht₁⟩ := ZFSet.pair_mem_prod.mp (hFs h)
    obtain ⟨hx₁, ht₂⟩ := ZFSet.pair_mem_prod.mp (hFs h')
    have hP {s a : ZFSet.{u}} (hsa : s ⊆ a) (ha : a ∈ aleph1In M.carrier)
        (h : ∃ ρ ∈ lam, HasLevel hG ρ s) : s ∈ powersetIn (St hG hli) (aleph1In M.carrier) := by
      obtain ⟨ρ, hρ, h⟩ := h
      have hs : s ⊆ aleph1In M.carrier := fun z hz ↦ mem_aleph1_trans (hsa hz) ha
      exact (mem_powersetIn hON).mpr ⟨st_mono hG hli (B.index_of_mem hli hρ)
        (B.subset_of_mem hli hρ) (h.mem hG hs (B.index_of_mem hli hρ)).2, hs⟩
    exact (hav (fun z hz ↦ mem_aleph1_trans (hsa hz) ha) hls).mp
      ((hEm w hw₁ t' ht₁ x hx₁ t ht₂).mp (hFE w t' x t h h' hw ht) s (hP hsa ha hls) a ha D hD s'
        ((mem_powersetIn hON).mpr ⟨hls', fun z hz ↦ mem_aleph1_trans (hsa' hz) ha'⟩) a' ha' D'
          hD' hc hc' q hq hdr)
  · obtain ⟨t, h₁, h₂⟩ := hfol x hx
    obtain ⟨-, s', a', D', hm', hc⟩ := hf₀ h₂
    obtain ⟨rfl, rfl, rfl⟩ := hφ.member_unique hm hm'
    exact ⟨t, hc, h₁⟩

end TopologyByExample.Forcing.EfimovTree
