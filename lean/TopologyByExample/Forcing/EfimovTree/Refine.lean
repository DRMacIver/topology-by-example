/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Reduce
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Refinements of families

A refinement of a family consists of a stationary set of indices and a set of places for each index.
The places contain the drops from the earlier members, they avoid the same side as these drops, and
each restriction of a member of the family splits them or has a smaller level than some earlier
member.

* `IsRefinement`;
* `Reduct.exists_isRefinement`: refinements are obtained from sets of pairs at an early stage;
* `splits_of_table`: a new real splits a set which has a table at the stage of the real;
* `exists_club_triples`: closure of countable ordinals under a relation for triples.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {I d c γ δ κ lam a b s s' t t' D D' e i n q w x φ C ρ F F' A E K O P : ZFSet.{u}}

/-- The place `q` is a drop of `s` from an earlier member of `F`. -/
def Dropping (P O e F δ x s q : ZFSet.{u}) : Prop :=
  ∃ w ∈ x, ∃ t ∈ x, ZFSet.pair w t ∈ F ∧ ∃ s' ∈ P, ∃ a' ∈ O, ∃ D' ∈ O, CodeOf e s' a' D' t ∧
    (∀ z ∈ s', z ∈ a') ∧ Drops δ w s' D' x s q

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- The restriction of `s` to `b` has a smaller level than a member of the family with an index
in `x`. -/
def Covered (φ x s b : ZFSet.{u}) : Prop :=
  ∃ w ∈ x, ∃ s' a' D', Member φ w s' a' D' ∧ ∃ ρ ∈ aleph2In M.carrier,
    ∃ ρ' ∈ aleph2In M.carrier, HasLevel hG ρ (s ∩ b) ∧ HasLevel hG ρ' s' ∧ ρ ∈ ρ'

/-- A stationary set `A` of indices with sets of places which contain the drops between the members
with indices in `A` and avoid one side, such that each restriction of a member splits the places or
has a smaller level than an earlier member of the family. -/
structure IsRefinement (I d c δ n i φ A H : ZFSet.{u}) : Prop where
  index_mem : A ∈ St hG B.index_top
  mem : H ∈ St hG B.index_top
  subset : A ⊆ dom φ
  stationary : IsStationaryIn (St hG B.index_top) A
  below : ∀ x q, ZFSet.pair x q ∈ H → q ∈ x ∧ q ∈ δ
  avoids : ∀ x ∈ A, ∀ s a D, Member φ x s a D → ∀ q, ZFSet.pair x q ∈ H →
    Avoids M I d c (gs (G := G) B.index_top) s a n i q
  drops : ∀ x ∈ A, ∀ w ∈ A, w ∈ x → ∀ s a D s' a' D', Member φ x s a D → Member φ w s' a' D' →
    ∀ q, Drops δ w s' D' x s q → ZFSet.pair x q ∈ H
  good : ∀ x ∈ A, ∀ s a D, Member φ x s a D → ∀ b ∈ insert a a, (∀ q ∈ x, q ∈ δ → q ∈ b) →
    Covered hG φ x s b ∨
      Splits M I d c (gs (G := G) B.index_top) (s ∩ b) b (ZFSet.pair x · ∈ H)

/-- The places of a refinement are the drops from the earlier members of a set of pairs. -/
theorem Reduct.exists_isRefinement {hlam : lam ∈ aleph2In M.carrier}
    (hR : Reduct hG I d c δ γ n i φ e F A lam hlam) (hκ : κ ∈ aleph2In M.carrier) (hκl : κ ⊆ lam)
    (he : e ∈ St hG (B.index_lt hκ)) (hF' : F' ∈ St hG B.index_top) (hFF : F' ⊆ F)
    {A' : ZFSet.{u}} (hA' : A' ∈ St hG B.index_top) (hAA : A' ⊆ A)
    (hst : IsStationaryIn (St hG B.index_top) A')
    (hsm : ∀ x ∈ A, ∀ s a D, Member φ x s a D → s ∈ St hG (B.index_lt hκ))
    (hfol : ∀ x ∈ A', ∀ s a D, Member φ x s a D → ∃ t, CodeOf e s a D t ∧ ZFSet.pair x t ∈ F')
    (hgood : ∀ x ∈ A', ∀ s a D, Member φ x s a D → ∀ b ∈ insert a a,
      (∀ q ∈ x, q ∈ δ → q ∈ b) → Covered hG φ x s b ∨
        Splits M I d c (gs (G := G) B.index_top) (s ∩ b) b
          (Dropping (powersetIn (St hG (B.index_lt hκ)) (aleph1In M.carrier))
            (aleph1In M.carrier) e F' δ x s)) :
    ∃ A₁ H, A₁ ⊆ A' ∧ IsRefinement hG I d c δ n i φ A₁ H := by
  have hT := aleph1_st hG B.index_top
  have hOT := ground_subset hG B.index_top (aleph1In_mem (M := M.carrier))
  have hκi := B.index_lt hκ
  have hκT := st_mono hG B.index_top hκi (B.index_subset hκi)
  have hOκ := ground_subset hG hκi (aleph1In_mem (M := M.carrier))
  have hP := hκT (powersetIn_mem hOκ)
  have hPm {s : ZFSet.{u}} : s ∈ powersetIn (St hG hκi) (aleph1In M.carrier) ↔
    s ∈ St hG hκi ∧ s ⊆ aleph1In M.carrier := mem_powersetIn hOκ
  have heT := hκT he
  have hφ := hR.family
  have hφT := hφ.mem
  have hδT : δ ∈ St hG B.index_top := by
    rcases ZFSet.mem_insert_iff.mp hφ.bound with h | h
    · exact h ▸ hT ▸ hOT
    · exact TransitiveModel.trans aleph1In_mem h
  have hmO {x s a D : ZFSet.{u}} (hx : x ∈ A) (hm : Member φ x s a D) : x ∈ aleph1In M.carrier ∧
      a ∈ aleph1In M.carrier ∧ D ∈ aleph1In M.carrier ∧ s ⊆ a ∧
        s ∈ powersetIn (St hG hκi) (aleph1In M.carrier) := by
    obtain ⟨h₁, h₂, h₃, h₄, h₅, -⟩ := hφ.member hm
    rw [hT] at h₁ h₃ h₄
    exact ⟨h₁, h₃, h₄, h₅, hPm.mpr ⟨hsm x hx s a D hm, fun z hz ↦ mem_aleph1_trans (h₅ hz) h₃⟩⟩
  generalize hPe : powersetIn (St hG hκi) (aleph1In M.carrier) = P at *
  obtain ⟨C, hC, hCc, hCm⟩ := exists_club_closed (M := St hG B.index_top) (R := fun x t ↦
    x ∈ A' → ∃ s ∈ P, ∃ a ∈ aleph1In M.carrier, ∃ D ∈ aleph1In M.carrier, Member φ x s a D ∧
      CodeOf e s a D t ∧ ZFSet.pair x t ∈ F') (by
        unfold Member CodeOf
        generalize aleph1In M.carrier = O at *
        tvdef) fun x _ ↦ by
    by_cases hx : x ∈ A'
    · obtain ⟨s, a, D, hm⟩ := hφ.exists_member (hR.index_subset (hAA hx))
      obtain ⟨-, h₂, h₃, -, h₄⟩ := hmO (hAA hx) hm
      obtain ⟨t, h₅, h₆⟩ := hfol x hx s a D hm
      exact ⟨t, hT ▸ (ZFSet.pair_mem_prod.mp (hR.subset (hFF h₆))).2, fun _ ↦
        ⟨s, h₄, a, h₂, D, h₃, hm, h₅, h₆⟩⟩
    · exact ⟨∅, zero_mem_aleph1, fun h ↦ (hx h).elim⟩
  have hHm {x q : ZFSet.{u}} := Filling.pair_mem_pairSep (a := x) (b := q) (A := aleph1In M.carrier)
    (B := aleph1In M.carrier) (R := fun x q ↦ ∃ s ∈ P, ∃ a ∈ aleph1In M.carrier,
      ∃ D ∈ aleph1In M.carrier, Member φ x s a D ∧ Dropping P (aleph1In M.carrier) e F' δ x s q)
  have hH : ZFSet.pairSep (fun x q ↦ ∃ s ∈ P, ∃ a ∈ aleph1In M.carrier,
      ∃ D ∈ aleph1In M.carrier, Member φ x s a D ∧ Dropping P (aleph1In M.carrier) e F' δ x s q)
        (aleph1In M.carrier) (aleph1In M.carrier) ∈ St hG B.index_top := by
    refine pairSep_mem ?_ hOT hOT
    unfold Member Dropping CodeOf Drops
    generalize aleph1In M.carrier = O at *
    tvdef
  generalize ZFSet.pairSep (fun x q ↦ ∃ s ∈ P, ∃ a ∈ aleph1In M.carrier,
      ∃ D ∈ aleph1In M.carrier, Member φ x s a D ∧ Dropping P (aleph1In M.carrier) e F' δ x s q)
        (aleph1In M.carrier) (aleph1In M.carrier) = H at hHm hH
  have hiff {x s a D q : ZFSet.{u}} (hx : x ∈ A) (hm : Member φ x s a D) :
      ZFSet.pair x q ∈ H ↔ Dropping P (aleph1In M.carrier) e F' δ x s q := by
    obtain ⟨h₁, h₂, h₃, -, h₄⟩ := hmO hx hm
    refine hHm.trans ⟨fun ⟨_, _, s', _, a', _, D', _, h, h'⟩ ↦ (hφ.member_unique hm h).1 ▸ h',
      fun h ↦ ⟨h₁, ?_, s, h₄, a, h₂, D, h₃, hm, h⟩⟩
    obtain ⟨w, -, t, -, -, s', -, a', -, D', -, -, -, h, -⟩ := h
    exact mem_aleph1_trans h h₁
  refine ⟨A' ∩ C, H, inter_sub fun _ h ↦ h, inter_mem hA' hC, hH, fun x hx ↦
    hR.index_subset (hAA (ZFSet.mem_inter.mp hx).1), hst.inter_club hC hCc, fun x q h ↦ ?_,
      fun x hx s a D hm q hq ↦ ?_, fun x hx w hw hwx s a D s' a' D' hm hm' q hq ↦ ?_,
        fun x hx s a D hm b hb hab ↦ ?_⟩
  · obtain ⟨-, -, s, -, a, -, D, -, -, w, -, t, -, -, s', -, a', -, D', -, -, -, h₁, h₂, -⟩ :=
      hHm.mp h
    exact ⟨h₁, h₂⟩
  · have hx := (ZFSet.mem_inter.mp hx).1
    obtain ⟨h₁, h₂, h₃, h₄, h₅⟩ := hmO (hAA hx) hm
    obtain ⟨w, hw, t', ht', hF, s', hs', a', ha', D', hD', hc', hsa', hdr⟩ :=
      (hiff (hAA hx) hm).mp hq
    obtain ⟨t, hc, ht⟩ := hfol x hx s a D hm
    exact hR.obeys w t' x t (hFF hF) (hFF ht) hw ht' s a D s' a' D' hc hc' h₄ hsa' h₂ h₃ ha' hD'
      (hR.level x (hAA hx) s a D hm) (st_mono hG (B.index_lt hlam) hκi hκl (hPm.mp hs').1) q
        ((hφ.member hm).2.2.2.2.2.1 q hdr.1 hdr.2.1) hdr
  · obtain ⟨hx, hxC⟩ := ZFSet.mem_inter.mp hx
    obtain ⟨hw, -⟩ := ZFSet.mem_inter.mp hw
    obtain ⟨β, hβ, -, t, ht, h⟩ := (hCm x hxC).2 w hwx
    obtain ⟨s₁, h₁, a₁, h₂, D₁, h₃, hm₁, hc, h₄⟩ := h hw
    obtain ⟨rfl, rfl, rfl⟩ := hφ.member_unique hm' hm₁
    exact (hiff (hAA hx) hm).mpr ⟨w, hwx, t, mem_aleph1In_trans (hCc.1 hxC) ht hβ, h₄, s', h₁, a',
    h₂,
      D', h₃, hc, (hmO (hAA hw) hm').2.2.2.1, hq⟩
  · have hx := (ZFSet.mem_inter.mp hx).1
    refine (hgood x hx s a D hm b hb hab).imp_right fun h ↦ ?_
    have : (ZFSet.pair x · ∈ H) = Dropping P (aleph1In M.carrier) e F' δ x s :=
      funext fun q ↦ propext (hiff (hAA hx) hm)
    exact this ▸ h

/-- A new real splits a set of places which has a table at the stage of the real, if the table does
not mention the block of the node. -/
theorem splits_of_table (hM : IsNodeModel hG I d c) (hρ : ρ ∈ aleph2In M.carrier)
    {H : Set ZFSet.{u}} (hX : IsGenExt (St hG (B.index_lt hρ)) (St hG (B.index_succ hρ))
      (cohen (St hG (B.index_lt hρ))) (cohenLe (St hG (B.index_lt hρ))) H)
    (hbit : ∀ δ ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u},
      (Bit H (place d δ n) {∅} ↔ BitAt M d c (gs (G := G) B.index_top) ρ δ n))
    (hb : b ∈ aleph1In M.carrier) (hs : s ⊆ b) (hl : HasLevel hG ρ s) {Q : ZFSet.{u} → Prop}
    (hK : K ∈ St hG (B.index_lt hρ)) (hKp : ∀ p e, ZFSet.pair p e ∈ K → p ∈ cohen M.carrier ∧
      e ∈ b ∧ ∀ m ∈ ZFSet.omega.{u}, ∀ j, ZFSet.pair (place d b m) j ∉ p)
    (hQ : ∀ q, Q q ↔ ∃ p ∈ H, ZFSet.pair p q ∈ K) :
    Splits M I d c (gs (G := G) B.index_top) s b Q := by
  intro C hC hinf R k hk
  obtain ⟨n, hn, hkn, h₁, q, p, hp, hq, h₂⟩ := exists_split hG hM.blocks hM.num hM.num_mem
    hM.code_mem hρ hX hbit hb hs hl hC hK hKp (fun k hk ↦ by
      obtain ⟨n, hn, hkn, q, hq, h⟩ := hinf k hk
      obtain ⟨p, hp, h'⟩ := (hQ q).mp hq
      exact ⟨n, hn, hkn, q, p, hp, h', h⟩) R hk
  refine ⟨n, hn, hkn, q, (hQ q).mpr ⟨p, hp, hq⟩, h₂, Iff.trans ?_ h₁⟩
  exact (hC b hb q (hKp p q hq).2.1).trans ⟨fun ⟨m, hm, h, h'⟩ ↦ h.unique h₂ hm hn ▸ h',
    fun h ↦ ⟨n, hn, h₂, h⟩⟩

/-- Almost all countable ordinals are closed under a relation for triples. -/
theorem exists_club_triples {N : Set ZFSet.{u}} [TransitiveModel N]
    {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 N Q)
    (h : ∀ w ∈ aleph1In N, ∀ t ∈ aleph1In N, ∀ z ∈ aleph1In N, ∃ v ∈ aleph1In N,
      Q (ZFSet.pair w (ZFSet.pair t z)) v) :
    ∃ C ∈ N, IsClubIn N C ∧ ∀ x ∈ C, ∀ w ∈ x, ∀ t ∈ x, ∀ z ∈ x, ∃ v ∈ x,
      Q (ZFSet.pair w (ZFSet.pair t z)) v := by
  have hO := aleph1In_mem (M := N)
  have hOO := prod_mem hO (prod_mem hO hO)
  obtain ⟨C, hC, hCc, hCm⟩ := exists_club_closed (M := N) (R := fun γ β ↦
    ∀ p ∈ ZFSet.prod (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)),
      (∃ w ∈ γ, ∃ t ∈ γ, ∃ z ∈ γ, p = ZFSet.pair w (ZFSet.pair t z)) → ∃ v ∈ β, Q p v) (by
        generalize ZFSet.prod (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) = J at *
        tvdef [hQ]) fun γ hγ ↦ by
    have hγN := TransitiveModel.trans hO hγ
    have hc := isCountableIn_of_mem_aleph1In hγ
    have hγγ := prod_mem hγN hγN
    obtain ⟨β, hβ, h'⟩ := Forcing.exists_countable_bound (prod_mem hγN hγγ)
      (isCountableIn_prod hγN hγγ hc (isCountableIn_prod hγN hγN hc hc)) hQ fun p hp ↦ by
        obtain ⟨w, hw, p', hp', rfl⟩ := ZFSet.mem_prod.mp hp
        obtain ⟨t, ht, z, hz, rfl⟩ := ZFSet.mem_prod.mp hp'
        exact h w (mem_aleph1_trans hw hγ) t (mem_aleph1_trans ht hγ) z (mem_aleph1_trans hz hγ)
    refine ⟨β, hβ, fun p _ ⟨w, hw, t, ht, z, hz, he⟩ ↦ h' p ?_⟩
    exact he ▸ ZFSet.pair_mem_prod.mpr ⟨hw, ZFSet.pair_mem_prod.mpr ⟨ht, hz⟩⟩
  refine ⟨C, hC, hCc, fun x hx w hw t ht z hz ↦ ?_⟩
  have hxO := hCc.1 hx
  obtain ⟨-, hcl⟩ := hCm x hx
  have hsup {y y' : ZFSet.{u}} (hy : y ∈ x) (hy' : y' ∈ x) : ∃ β ∈ x, y ∈ β ∧ y' ∈ β := by
    obtain ⟨β, hβ, h₁, -⟩ := hcl y hy
    obtain ⟨β', hβ', h₂, -⟩ := hcl y' hy'
    have h₃ := mem_aleph1_trans hβ hxO
    have h₄ := mem_aleph1_trans hβ' hxO
    rcases lt_trichotomy_aleph1 h₃ h₄ with h | h | h
    · exact ⟨β', hβ', mem_aleph1In_trans h₄ h₁ h, h₂⟩
    · exact ⟨β, hβ, h₁, h ▸ h₂⟩
    · exact ⟨β, hβ, h₁, mem_aleph1In_trans h₃ h₂ h⟩
  obtain ⟨β, hβ, h₁, h₂⟩ := hsup hw ht
  obtain ⟨γ, hγ, h₃, h₄⟩ := hsup hβ hz
  have hγO := mem_aleph1_trans hγ hxO
  obtain ⟨β₁, hβ₁, -, β₂, hβ₂, h₅⟩ := hcl γ hγ
  obtain ⟨v, hv, h₆⟩ := h₅ _ (ZFSet.pair_mem_prod.mpr ⟨mem_aleph1_trans hw hxO,
    ZFSet.pair_mem_prod.mpr ⟨mem_aleph1_trans ht hxO, mem_aleph1_trans hz hxO⟩⟩)
      ⟨w, mem_aleph1In_trans hγO h₁ h₃, t, mem_aleph1In_trans hγO h₂ h₃, z, h₄, rfl⟩
  exact ⟨v, mem_aleph1In_trans hxO (mem_aleph1In_trans (mem_aleph1_trans hβ₁ hxO) hv hβ₂) hβ₁, h₆⟩

end TopologyByExample.Forcing.EfimovTree
