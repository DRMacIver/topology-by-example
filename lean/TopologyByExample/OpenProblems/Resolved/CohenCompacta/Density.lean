/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Select
public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Syntax
public import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Layer025
import Mathlib.Data.Set.Finite.Lattice

/-!
# Density of coloured witnesses to membership in a trace image

For each member of the generic filter find a point of the image where
this condition has no assigned bit. Keep only two witnesses and the
original condition, then write the desired bit. The predicate of having
both witnesses and the appropriate colour is definable in the ground.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallSplitting

open TransitiveModel
open CohenSymmetry (graph compatible_union finite_out meets_of_cofinal)

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {κ i n b m F J L D R p : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A condition writes the specified colour and contains witnesses from both
antichains, one for the trace and one for the relation. -/
def Coloured (w m i b F J L D p : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, m ∈ n ∧ Entry p i n b ∧ ∃ x ∈ L, ZFSet.pair x n ∈ D ∧
    (∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ u ∈ A, u ⊆ p) ∧
    (∃ B ∈ ran J, Entry J x n B ∧ ∃ v ∈ B, v ⊆ p)

open PureDelta0 in
private theorem coloured_def :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      Coloured (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8)) :=
  bex 0 ((mem 2 0).and ((entry_def 9 3 0 4).and
    (bex 7 ((pair_mem 0 1 9).and
      ((bex_ran 6 ((pair_mem 1 0 7).and (bex 0 (subset 0 12)))).and
        (bex_ran 7 ((entry_def 8 1 2 0).and (bex 0 (subset 0 12)))))))))

private theorem coloured_definable (hm : m ∈ M) (hi : i ∈ M) (hb : b ∈ M)
    (hf : F ∈ M) (hj : J ∈ M) (hl : L ∈ M) (hd : D ∈ M) :
    Definable1 M (Coloured ZFSet.omega m i b F J L D) :=
  (((((((coloured_def.toDefinablePred.spec omega_mem).spec hm).spec hi).spec hb).spec hf).spec
    hj).spec hl).spec hd

variable (hk : κ ∈ M) (hG : IsGeneric (cohenPoset M κ hk) G)

include hG in
private theorem union_in {u v : ZFSet.{u}} (hu : u ∈ G) (hv : v ∈ G) : u ∪ v ∈ G := by
  obtain ⟨r, hr, hru, hrv⟩ := hG.directed hu hv
  have h := compatible_union hk (p := u) (q := v) ⟨r, hG.subset hr, hru, hrv⟩
  exact hG.upward hr h ((cohenPoset_le_iff hk).mpr ⟨hG.subset hr, h, fun _ hz ↦
    (ZFSet.mem_union.mp hz).elim (fun hx ↦ ((cohenPoset_le_iff hk).mp hru).2.2 hx)
      (fun hx ↦ ((cohenPoset_le_iff hk).mp hrv).2.2 hx)⟩)

private theorem write (hp : p ∈ (cohenPoset M κ hk).P) (hi : i ∈ κ) (hn : n ∈ ZFSet.omega)
    (hb : b ∈ zfNat 2) (hf : ZFSet.pair i n ∉ dom p) :
    ∃ q ∈ (cohenPoset M κ hk).P, p ⊆ q ∧ Entry q i n b := by
  obtain ⟨hpm, hsub, hfun, hfin⟩ := (mem_cohenPoset_P hk).mp hp
  have ha := pair_mem (trans hk hi) (trans omega_mem hn)
  have hbm := trans (trans (M := M) omega_mem (zfNat_mem_omega 2)) hb
  refine ⟨insert (ZFSet.pair (ZFSet.pair i n) b) p,
    (mem_cohenPoset_P hk).mpr ⟨insert_mem (pair_mem ha hbm) hpm, ?_,
      isFunction_insert_pair hfun hf, ?_⟩, fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr h),
    ZFSet.mem_insert _ _⟩
  · intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩, hb⟩
    exact hsub h
  · rw [dom_insert_pair]
    exact isFiniteIn_insert ha (dom_mem hpm) hfin

private theorem fresh (hp : p ∈ (cohenPoset M κ hk).P) (hm : m ∈ ZFSet.omega)
    {T : ZFSet.{u} → Prop} (h : ∀ a ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, a ∈ n ∧ T n)
    (i : ZFSet.{u}) : ∃ n ∈ ZFSet.omega, m ∈ n ∧ T n ∧ ZFSet.pair i n ∉ dom p := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  have hf := finite_out ((mem_cohenPoset_P hk).mp hp).2.2.2
  have he : Function.Injective (fun t : ℕ ↦ ZFSet.pair i (zfNat t)) :=
    fun _ _ h ↦ zfNat_injective (ZFSet.pair_inj.mp h).2
  obtain ⟨s, hs⟩ := (hf.preimage he.injOn).bddAbove
  obtain ⟨n, hn, ha, ht⟩ := h _ (zfNat_mem_omega (max k s))
  obtain ⟨t, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨hk', hs'⟩ := max_lt_iff.mp (zfNat_mem_iff.mp ha)
  exact ⟨_, hn, zfNat_mem_iff.mpr hk', ht, fun h ↦ hs'.not_ge (hs (a := t) h)⟩

include hG

/-- For any bit and any bound, a coloured witness appears in the generic. -/
private theorem find_coloured (hi : i ∈ κ) (hb : b ∈ zfNat 2) (hm : m ∈ ZFSet.omega)
    (hf : F ∈ M) (hj : J ∈ M) (hl : L ∈ M) (hd : D ∈ M)
    (hR : ∀ z, z ∈ R ↔ z ∈ D ∧ Hit J (genericSet (cohenPoset M κ hk) G) z)
    (hc : Clean ZFSet.omega F L i) (hs : i ∉ CohenSymmetry.support J)
    (h : ∀ a ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, a ∈ n ∧
      ImageAt (genericSet (cohenPoset M κ hk) G) F L R n) :
    ∃ p ∈ G, Coloured ZFSet.omega m i b F J L D p := by
  have hbm := trans (trans (M := M) omega_mem (zfNat_mem_omega 2)) hb
  refine meets_of_cofinal hG (coloured_definable (trans omega_mem hm) (trans hk hi)
    hbm hf hj hl hd) ?_
  intro p hp
  obtain ⟨n, hn, hmn, ⟨x, hx, hxr, A, ha, hxa, u, hu, hug⟩, hnp⟩ :=
    fresh hk (hG.subset hp) hm h i
  obtain ⟨hxd, B, hbr, hxb, v, hv, hvg⟩ := (hR _).mp hxr
  have hu' := (mem_genericSet hG.subset).mp hug
  have hv' := (mem_genericSet hG.subset).mp hvg
  have hr := union_in hk hG hp (union_in hk hG hu' hv')
  have hfr : ZFSet.pair i n ∉ dom (p ∪ (u ∪ v)) := by
    intro hd'
    obtain ⟨c, he⟩ := mem_dom.mp hd'
    rcases ZFSet.mem_union.mp he with h | h
    · exact hnp (mem_dom.mpr ⟨c, h⟩)
    rcases ZFSet.mem_union.mp h with h' | h'
    · exact hc x hx A ha hxa u hu n hn c (mem_ran.mpr ⟨_, h'⟩) h'
    exact hs (CohenSymmetry.mem_coordinates.mpr
      ⟨v, ZFSet.mem_sUnion.mpr ⟨B, hbr, hv⟩, n, c, h'⟩)
  obtain ⟨q, hq, hsub, hbit⟩ := write hk (hG.subset hr) hi hn hb hfr
  refine ⟨q, hq, (cohenPoset_le_iff hk).mpr ⟨hq, hG.subset hp,
    fun _ hz ↦ hsub (ZFSet.mem_union.mpr (.inl hz))⟩, n, hn, hmn, hbit, x, hx, hxd,
    ⟨A, ha, hxa, u, hu, fun _ hz ↦ ?_⟩, B, hbr, hxb, v, hv, fun _ hz ↦ ?_⟩
  · exact hsub (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl hz))))
  exact hsub (ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr hz))))

private theorem hit_below {a u x T : ZFSet.{u}} (hp : p ∈ G)
    (hf : ZFSet.IsFunc T (antichainsIn M (cohenPoset M κ hk)) F)
    (hx : x ∈ T) (hxa : ZFSet.pair x a ∈ F) (hu : u ∈ a) (hs : u ⊆ p) :
    Hit F (genericSet (cohenPoset M κ hk) G) x := by
  have ha : apply F x = a := apply_eq_of_mem (isFunction_of_isFunc hf) hxa
  subst a
  have hc := ((mem_antichainsIn _).mp (apply_mem_codomain hf hx)).2.1 hu
  exact (hit_iff hG hf hx).mpr ⟨u, hu,
    hG.upward hp hc ((cohenPoset_le_iff hk).mpr ⟨hG.subset hp, hc, hs⟩)⟩

/-- A Cohen row outside the supports of a trace and a countable relation
splits their image whenever it is infinite. -/
theorem split_image (hi : i ∈ κ) (hl : L ∈ M) (hsub : L ⊆ κ)
    (hf : F ∈ maps M κ hk) (hd : D ∈ M)
    (hj : J ∈ funsIn M D (antichainsIn M (cohenPoset M κ hk)))
    (hR : ∀ z, z ∈ R ↔ z ∈ D ∧ Hit J (genericSet (cohenPoset M κ hk) G) z)
    (hc : Clean ZFSet.omega F L i) (hs : i ∉ CohenSymmetry.support J) :
    Split ZFSet.omega ∅ (genericSet (cohenPoset M κ hk) G) F L R i := by
  let P := cohenPoset M κ hk
  obtain ⟨hfm, hff⟩ := (mem_funsIn hk (antichainsIn_mem P)).mp hf
  obtain ⟨hjm, hjf⟩ := (mem_funsIn hd (antichainsIn_mem P)).mp hj
  intro h m hm
  have he (b : ZFSet.{u}) (hb : b ∈ zfNat 2) :
      ∃ n ∈ ZFSet.omega, m ∈ n ∧ ImageAt (genericSet P G) F L R n ∧
        Paint (genericSet P G) i n b := by
    obtain ⟨p, hp, n, hn, hmn, hbit, x, hx, hxd,
      ⟨_, _, hxa, _, hu, hup⟩, _, _, hxb, _, hv, hvp⟩ :=
      find_coloured hk hG hi hb hm hfm hjm hl hd hR hc hs h
    exact ⟨n, hn, hmn,
      ⟨x, hx, (hR _).mpr ⟨hxd, hit_below hk hG hp hjf hxd hxb hv hvp⟩,
        hit_below hk hG hp hff (hsub hx) hxa hu hup⟩,
      p, (mem_genericSet hG.subset).mpr hp, hbit⟩
  refine ⟨he _ (zfNat_mem_iff.mpr (show 0 < 2 by decide)), ?_⟩
  obtain ⟨n, hn, hmn, ha, p, hp, hb⟩ := he _ (zfNat_mem_iff.mpr (show 1 < 2 by decide))
  refine ⟨n, hn, hmn, ha, ?_⟩
  rintro ⟨q, hq, hz⟩
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed ((mem_genericSet hG.subset).mp hp)
    ((mem_genericSet hG.subset).mp hq)
  exact zfNat_ne_of_ne (show 1 ≠ 0 by decide)
    (CohenSymmetry.compatible_bits hk (p := p) (q := q) ⟨r, hG.subset hr, hrp, hrq⟩ hb hz)

end TopologyByExample.Forcing.SmallSplitting
