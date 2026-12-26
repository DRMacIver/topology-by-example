/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Order
public import TopologyByExample.Forcing.FilledTowers.Normal
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.TowerAutomorphisms.Order

/-!
# The order of an iteration with tower forcings at some stages

The permutations and the sets named by promises are the same for a generic filter and for its
restrictions. So the order of the iteration can be read off coordinate by coordinate, from the
stems and promises at each coordinate and from the permutations of earlier stages. At a free
stage the order is given by the relation of this stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {K K' : Set ZFSet.{u}}
  {α β γ p q : ZFSet.{u}}

/-- The iterand at each stage in `D.T` is the tower forcing. -/
def IsTower (D : Code.{u}) (B : Book N) : Prop :=
  ∀ β ∈ D.T, ∀ hβ : β ∈ aleph2In N.carrier, ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K →
    ∀ a ∈ aleph1In N.carrier, ∀ b ∈ aleph1In N.carrier,
      (ZFSet.pair a b ∈ B.rel hβ K ↔ Rel D K β a b)

/-- The order at the coordinate `γ`: the order of the tower forcing for stages in `D.T`, and the
relation of the iteration for free stages which the iteration uses. -/
def Rel' (D : Code.{u}) (B : Book N) (hγ : γ ∈ aleph2In N.carrier) (K : Set ZFSet.{u})
    (a b : ZFSet.{u}) : Prop :=
  (γ ∈ D.T → Rel D K γ a b) ∧ (γ ∉ D.T → B.Good γ → ZFSet.pair a b ∈ B.rel hγ K)

/-- Two sets of conditions give the same permutations and the same sets before `β`. -/
structure Agree (D : Code.{u}) (β : ZFSet.{u}) (K K' : Set ZFSet.{u}) : Prop where
  tow : ∀ ζ ∈ β, tow D K ζ = tow D K' ζ
  ev : ∀ L ∈ D.X, ∀ ζ ∈ β, ∀ ν, ZFSet.pair ζ ν ∈ L → ev K ν = ev K' ν

namespace Agree

theorem symm (h : Agree D β K K') : Agree D β K' K :=
  ⟨fun ζ hζ ↦ (h.tow ζ hζ).symm, fun L hL ζ hζ ν hx ↦ (h.ev L hL ζ hζ ν hx).symm⟩

private theorem keeps (h : Agree D β K K') {L : ZFSet.{u}} (hL : L ∈ D.X) (hβ : low L β = L)
    (hα : α ∈ β) {k : ℕ} (hk : Keeps D K α L k) : Keeps D K' α L k := by
  refine ⟨h.tow α hα ▸ hk.1, fun ζ ν hx ↦ ?_⟩
  have hζ := (pair_mem_low.mp (hβ.symm ▸ hx)).2
  rw [← h.tow α hα, ← h.tow ζ hζ, ← h.ev L hL ζ hζ ν hx]
  exact hk.2 ζ ν hx

private theorem act (h : Agree D β K K') {a : ZFSet.{u}} (hL : D.pr β a ∈ D.X)
    (hβ : low (D.pr β a) β = D.pr β a) (ha : Act D K β a) : Act D K' β a :=
  let ⟨k, hk, hc⟩ := ha
  ⟨k, hk, hc.imp_right fun ⟨α, hα, hT, h'⟩ ↦ ⟨α, hα, hT, h.keeps hL hβ hα h'⟩⟩

/-- The order of a stage depends only on the permutations and sets of earlier stages. -/
theorem rel (h : Agree D β K K') {a b : ZFSet.{u}} (ha : D.pr β a ∈ D.X)
    (ha' : low (D.pr β a) β = D.pr β a) (hb : D.pr β b ∈ D.X)
    (hb' : low (D.pr β b) β = D.pr β b) (hr : Rel D K β a b) : Rel D K' β a b := by
  intro hc
  obtain ⟨⟨k, hk, h1, h2, h3⟩, h4⟩ := hr (h.symm.act hb hb' hc)
  refine ⟨⟨k, hk, h1, h2, fun ζ ν hx ↦ ?_⟩, h4.imp_left (h.act ha ha')⟩
  have hζ := (pair_mem_low.mp (hb'.symm ▸ hx)).2
  rw [← h.tow ζ hζ, ← h.ev _ hb ζ hζ ν hx]
  exact h3 ζ ν hx

end Agree

section Conditions

variable (hα : B.Index α)

include hα

/-- The support of a normal condition contains the levels of its promises, so it is a normal
condition at each stage of the iteration. -/
theorem NormalAt.low_eq {n : ℕ} {L : ZFSet.{u}} (ok : D.Ok N.carrier) (h : NormalAt D n L p)
    (hp : p ∈ fsDomain N.carrier α) : low L α = L := by
  refine ZFSet.ext fun x ↦ ⟨fun h ↦ low_subset h, fun hx ↦ ?_⟩
  obtain ⟨ζ, -, ν, rfl, -⟩ := ok.name L h.mem x hx
  exact pair_mem_low.mpr ⟨hx, (cond_spec hα hp).2.2.1 (h.level ζ ν hx)⟩

theorem normal_restrict {n : ℕ} {L : ZFSet.{u}} (ok : D.Ok N.carrier) (h : NormalAt D n L p)
    (hp : p ∈ fsDomain N.carrier α) (hγ : B.Index γ) :
    NormalAt D n (low L γ) (restrict p γ) :=
  h.restrict (cond_spec hα hp).1 (fun _ hζ ↦ (B.index_ordinal hγ).isTransitive _ hζ)
    (ok.low L h.mem γ hγ)

/-- A generic filter and its restriction give the same permutations. -/
theorem tow_res (ok : D.Ok N.carrier) (hK : IsGeneric (B.poset hα) K) (hγ : B.Index γ)
    (hs : γ ⊆ α) {ζ : ZFSet.{u}} (hζ : ζ ∈ γ) : tow D (B.res K γ) ζ = tow D K ζ := by
  funext i j
  refine propext ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp.1, h⟩, fun ⟨p, hp, ⟨n, L, hn⟩, hd, h⟩ ↦ ?_⟩
  have hpd := hK.subset hp
  have hf := (cond_spec hα hpd).1
  refine ⟨restrict p γ, Book.restrict_mem_res hα hγ hs hK hp,
    ⟨n, _, normal_restrict hα ok hn hpd hγ⟩, ?_, ?_⟩
  · rw [dom_restrict, ZFSet.mem_inter]
    exact ⟨hd, hζ⟩
  · rwa [apply_restrict hf hd hζ]

/-- A generic filter and its restriction give the same permutations and sets. -/
theorem agree_res (ok : D.Ok N.carrier) (hK : IsGeneric (B.poset hα) K) (hγ : B.Index γ)
    (hs : γ ⊆ α) (hc : D.Closed N.carrier γ) : Agree D γ (B.res K γ) K :=
  ⟨fun _ hζ ↦ tow_res hα ok hK hγ hs hζ, fun L hL ζ hζ ν hx ↦ Set.ext fun _ ↦
    ⟨fun ⟨t, ht, h⟩ ↦ ⟨t, ht.1, h⟩, fun ⟨t, ht, h⟩ ↦
      ⟨t, ⟨ht, hc L hL ζ hζ ν hx _ t h⟩, h⟩⟩⟩

/-- In a generic filter, a stronger condition is stronger at each coordinate. -/
theorem rel_of_le (ok : D.Ok N.carrier) (ht : IsTower D B) (hK : IsGeneric (B.poset hα) K)
    (hg : ∀ γ ∈ α, γ ∈ D.T → B.Good γ) (hqp : (B.poset hα).Le q p) (hq : q ∈ K)
    (hγ : γ ∈ dom p) (hT : γ ∈ D.T) :
    Rel D K γ (apply q γ) (apply p γ) := by
  obtain ⟨hqd, hpd, hdom, h⟩ := (mem_fsIterLe_iff (B.index_subset hα) (B.index_mem hα)).mp hqp
  have hγα := (cond_spec hα hpd).2.2.1 hγ
  have hγ2 := B.index_subset hα hγα
  have hs := B.subset_of_mem hα hγα
  have hKγ := Book.res_generic hα (B.index_lt hγ2) hs hK
  have ha := ((cond_spec hα hqd).2.2.2 γ (hdom hγ)).1
  have hb := ((cond_spec hα hpd).2.2.2 γ hγ).1
  have hr := (fsNameMem_iff_forall_generic N B.mem B.func (B.index_lt hγ2) (Book.name_mem hγ2)
    (Book.restrict_mem_domain hα (B.index_lt hγ2) hs hqd) ha hb).mp (h γ hγ (hg γ hγα hT)) _ hKγ
      (Book.restrict_mem_res hα (B.index_lt hγ2) hs hK hq)
  have h1 := ok.prom γ hγ2 _ ha
  have h2 := ok.prom γ hγ2 _ hb
  exact (agree_res hα ok hK (B.index_lt hγ2) hs (ok.closed γ hT)).rel h1.1 h1.2 h2.1 h2.2
    ((ht γ hT hγ2 _ hKγ _ ha _ hb).mp hr)

/-- A condition which is stronger at each coordinate is stronger. -/
theorem le_of_rel (ht : IsTower D B) (hq : q ∈ fsDomain N.carrier α)
    (hp : p ∈ fsDomain N.carrier α) (hdom : dom p ⊆ dom q)
    (h : ∀ γ ∈ dom p, ∀ hγ : γ ∈ aleph2In N.carrier, ∀ K,
      IsGeneric (B.poset (B.index_lt hγ)) K → restrict q γ ∈ K →
        Rel' D B hγ K (apply q γ) (apply p γ)) : (B.poset hα).Le q p := by
  refine (mem_fsIterLe_iff (B.index_subset hα) (B.index_mem hα)).mpr
    ⟨hq, hp, hdom, fun γ hγ hgood ↦ ?_⟩
  have hγα := (cond_spec hα hp).2.2.1 hγ
  have hγ2 := B.index_subset hα hγα
  have ha := ((cond_spec hα hq).2.2.2 γ (hdom hγ)).1
  have hb := ((cond_spec hα hp).2.2.2 γ hγ).1
  refine (fsNameMem_iff_forall_generic N B.mem B.func (B.index_lt hγ2) (Book.name_mem hγ2)
    (Book.restrict_mem_domain hα (B.index_lt hγ2) (B.subset_of_mem hα hγα) hq) ha hb).mpr
      fun K hK hqK ↦ ?_
  by_cases hT : γ ∈ D.T
  · exact (ht γ hT hγ2 K hK _ ha _ hb).mpr ((h γ hγ hγ2 K hK hqK).1 hT)
  · exact (h γ hγ hγ2 K hK hqK).2 hT hgood

/-- A stronger condition is stronger at each coordinate, for filters of earlier stages. -/
theorem rel'_of_le (ht : IsTower D B) (hg : ∀ γ ∈ α, γ ∈ D.T → B.Good γ)
    (hqp : (B.poset hα).Le q p) (hγ : γ ∈ dom p) (hγ2 : γ ∈ aleph2In N.carrier)
    (hK : IsGeneric (B.poset (B.index_lt hγ2)) K) (hqK : restrict q γ ∈ K) :
    Rel' D B hγ2 K (apply q γ) (apply p γ) := by
  obtain ⟨hqd, hpd, hdom, h⟩ := (mem_fsIterLe_iff (B.index_subset hα) (B.index_mem hα)).mp hqp
  have hγα := (cond_spec hα hpd).2.2.1 hγ
  have ha := ((cond_spec hα hqd).2.2.2 γ (hdom hγ)).1
  have hb := ((cond_spec hα hpd).2.2.2 γ hγ).1
  have key (hgood : B.Good γ) := (fsNameMem_iff_forall_generic N B.mem B.func (B.index_lt hγ2)
    (Book.name_mem hγ2) (Book.restrict_mem_domain hα (B.index_lt hγ2) (B.subset_of_mem hα hγα) hqd)
      ha hb).mp (h γ hγ hgood) K hK hqK
  exact ⟨fun hT ↦ (ht γ hT hγ2 K hK _ ha _ hb).mp (key (hg γ hγα hT)), fun _ ↦ key⟩

end Conditions

/-- The order at a coordinate is reflexive. -/
theorem Rel'.refl {hγ : γ ∈ aleph2In N.carrier} (hK : IsGeneric (B.poset (B.index_lt hγ)) K)
    {a : ZFSet.{u}} (ha : a ∈ aleph1In N.carrier) : Rel' D B hγ K a a :=
  ⟨fun _ ↦ Rel.refl K γ a, fun _ hg ↦ ((fsIter_isPreorder_iff N B.mem B.func (B.index_lt hγ)
    (Book.name_mem hγ)).mp hg.1 K hK).1 a ha⟩

/-- The order at a coordinate is transitive. -/
theorem Rel'.trans {hγ : γ ∈ aleph2In N.carrier} (ok : D.Ok N.carrier)
    (hK : IsGeneric (B.poset (B.index_lt hγ)) K) {a b c : ZFSet.{u}}
    (ha : a ∈ aleph1In N.carrier) (h : Rel' D B hγ K a b) (h' : Rel' D B hγ K b c) :
    Rel' D B hγ K a c := by
  refine ⟨fun hT ↦ ?_, fun hT hg ↦ ((fsIter_isPreorder_iff N B.mem B.func (B.index_lt hγ)
    (Book.name_mem hγ)).mp hg.1 K hK).2.2 a b c (h.2 hT hg) (h'.2 hT hg)⟩
  obtain ⟨n, hn⟩ := ok.stem γ hγ a ha
  exact (h.1 hT).trans hn (h'.1 hT)

/-- The normal conditions of height at least `m` form a definable class. -/
theorem definable_normal (ok : D.Ok N.carrier) (hα : B.Index α) (m : ℕ) :
    ∃ Q, Definable1 N.carrier Q ∧ ∀ p ∈ fsDomain N.carrier α,
      (Q p ↔ ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L p) := by
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hW : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hS := ok.S_mem
  have hE := ok.E_mem
  have hX := ok.X_mem
  have hT := ok.T_mem
  have hU : ZFSet.sUnion D.X ∈ N.carrier := sUnion_mem hX
  have hm : zfNat.{u} m ∈ N.carrier := trans hω (zfNat_mem_omega m)
  refine ⟨fun p ↦ ∃ n ∈ ZFSet.omega.{u}, zfNat.{u} m ⊆ n ∧ ∃ L ∈ D.X,
    (∀ x ∈ L, ∃ ζ ∈ dom p, ∃ ν ∈ N.carrier, x = ZFSet.pair ζ ν) ∧
    (∀ δ ∈ dom p, δ ∉ D.T → ∃ θ ∈ dom p, θ ∈ D.T ∧ θ ∈ δ ∧ ∀ ζ ∈ D.T, ζ ∈ δ → ζ ∈ θ ∨ ζ = θ) ∧
    ∀ γ ∈ dom p, γ ∈ D.T → ∀ a ∈ aleph1In N.carrier, ZFSet.pair γ a ∈ p →
      ((∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
        ZFSet.pair γ (ZFSet.pair a (ZFSet.pair i j)) ∈ D.S → i ∈ n ∧ j ∈ n) ∧
      (∀ i ∈ n, ∃ j ∈ n, ZFSet.pair γ (ZFSet.pair a (ZFSet.pair i j)) ∈ D.S) ∧
      (∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∀ j' ∈ ZFSet.omega.{u},
        ZFSet.pair γ (ZFSet.pair a (ZFSet.pair i j)) ∈ D.S →
          ZFSet.pair γ (ZFSet.pair a (ZFSet.pair i j')) ∈ D.S → j = j') ∧
      ∀ i ∈ ZFSet.omega.{u}, ∀ i' ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
        ZFSet.pair γ (ZFSet.pair a (ZFSet.pair i j)) ∈ D.S →
          ZFSet.pair γ (ZFSet.pair a (ZFSet.pair i' j)) ∈ D.S → i = i') ∧
      ∀ x ∈ ZFSet.sUnion D.X, ZFSet.pair γ (ZFSet.pair a x) ∈ D.E ↔
        x ∈ L ∧ ∃ ζ ∈ γ, ∃ ν ∈ N.carrier, x = ZFSet.pair ζ ν, by zfdef, fun p hp ↦ ?_⟩
  obtain ⟨hf, -, -, ha⟩ := cond_spec hα hp
  have hν {L x ζ ν : ZFSet.{u}} (hL : L ∈ D.X) (hx : x ∈ L) (he : x = ZFSet.pair ζ ν) :
      ν ∈ N.carrier := by
    have h1 : ZFSet.pair ζ ν ∈ N.carrier := he ▸ trans (trans hX hL) hx
    have h2 : ({ζ, ν} : ZFSet.{u}) ∈ ZFSet.pair ζ ν := by simp [ZFSet.pair]
    exact trans (trans h1 h2) (by simp)
  constructor
  · rintro ⟨n, hn, hmn, L, hL, h1, h0, h2⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨n, zfNat_subset_iff.mp hmn, L, hL, fun ζ ν hx ↦ ?_, fun γ hγ hγT ↦ ?_,
      fun γ hγ hγT ↦ ?_, h0⟩
    · obtain ⟨ζ', hζ', ν', -, he⟩ := h1 _ hx
      exact (ZFSet.pair_inj.mp he).1 ▸ hζ'
    · exact isStem_iff.mpr (h2 γ hγ hγT _ (ha γ hγ).1 (ha γ hγ).2).1
    · have h3 := (h2 γ hγ hγT _ (ha γ hγ).1 (ha γ hγ).2).2
      ext x
      refine ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
      · obtain ⟨hxU, hxE⟩ := ZFSet.mem_sep.mp hx
        obtain ⟨h4, ζ, hζ, ν, -, he⟩ := (h3 x hxU).mp hxE
        exact ZFSet.mem_sep.mpr ⟨h4, ζ, hζ, ν, he⟩
      · obtain ⟨h4, ζ, hζ, ν, he⟩ := ZFSet.mem_sep.mp hx
        have hxU := ZFSet.mem_sUnion.mpr ⟨L, hL, h4⟩
        exact ZFSet.mem_sep.mpr ⟨hxU, (h3 x hxU).mpr ⟨h4, ζ, hζ, ν, hν hL h4 he, he⟩⟩
  · rintro ⟨n, hmn, L, h⟩
    refine ⟨_, zfNat_mem_omega n, zfNat_subset_iff.mpr hmn, L, h.mem, fun x hx ↦ ?_,
      h.prev, fun γ hγ hγT a _ hγa ↦ ?_⟩
    · obtain ⟨ζ, -, ν, rfl, -⟩ := ok.name L h.mem x hx
      exact ⟨ζ, h.level ζ ν hx, ν, hν h.mem hx rfl, rfl⟩
    · obtain rfl := apply_eq_of_mem hf hγa
      refine ⟨isStem_iff.mp (h.stem γ hγ hγT), fun x hxU ↦ ?_⟩
      have h3 : x ∈ D.pr γ (apply p γ) ↔ x ∈ low L γ := by rw [h.prom γ hγ hγT]
      constructor
      · intro hx
        obtain ⟨h4, ζ, hζ, ν, he⟩ := ZFSet.mem_sep.mp (h3.mp (ZFSet.mem_sep.mpr ⟨hxU, hx⟩))
        exact ⟨h4, ζ, hζ, ν, hν h.mem h4 he, he⟩
      · rintro ⟨h4, ζ, hζ, ν, -, he⟩
        exact (ZFSet.mem_sep.mp (h3.mpr (ZFSet.mem_sep.mpr ⟨h4, ζ, hζ, ν, he⟩))).2

end TopologyByExample.Forcing.MixedTower
