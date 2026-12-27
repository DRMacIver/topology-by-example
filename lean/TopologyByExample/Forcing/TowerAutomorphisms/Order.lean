/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Stage
public import TopologyByExample.Forcing.TowerAutomorphisms.Normal
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The order of an iteration of tower forcings

The permutations and the sets named by promises are the same for a generic filter and for its
restrictions. So the order of the iteration can be read off coordinate by coordinate, from the
stems and promises at each coordinate and from the permutations of earlier stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {K K' : Set ZFSet.{u}}
  {α β γ p q : ZFSet.{u}}

/-- The iterand at each stage is the tower forcing. -/
def IsTower (D : Code.{u}) (B : Book N) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In N.carrier, ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K →
    ∀ a ∈ aleph1In N.carrier, ∀ b ∈ aleph1In N.carrier,
      (ZFSet.pair a b ∈ B.rel hβ K ↔ Rel D K β a b)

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
  ⟨k, hk, hc.imp_right fun ⟨α, hα, h'⟩ ↦ ⟨α, hα, h.keeps hL hβ hα h'⟩⟩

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

/-- Conditions are functions with finite domain in the index of the stage. -/
theorem cond_spec (hp : p ∈ fsDomain N.carrier α) :
    IsFunction p ∧ {x | x ∈ dom p}.Finite ∧ dom p ⊆ α ∧
      ∀ γ ∈ dom p, apply p γ ∈ aleph1In N.carrier ∧ ZFSet.pair γ (apply p γ) ∈ p := by
  obtain ⟨-, hs, hf, hfin⟩ := (mem_fsDomain (B.index_mem hα)).mp hp
  refine ⟨hf, CohenSymmetry.finite_out hfin, fun x hx ↦ ?_, fun γ hγ ↦ Book.dom_apply hα hp hγ⟩
  obtain ⟨y, hy⟩ := mem_dom.mp hx
  exact (ZFSet.pair_mem_prod.mp (hs hy)).1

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

/-- A generic filter and its restriction give the same permutations and sets. -/
theorem agree_res (ok : D.Ok N.carrier) (hK : IsGeneric (B.poset hα) K) (hγ : B.Index γ)
    (hs : γ ⊆ α) : Agree D γ (B.res K γ) K := by
  refine ⟨fun ζ hζ ↦ ?_, fun L hL ζ hζ ν hx ↦ Set.ext fun i ↦ ?_⟩
  · funext i j
    refine propext ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp.1, h⟩, fun ⟨p, hp, ⟨n, L, hn⟩, hd, h⟩ ↦ ?_⟩
    have hpd := hK.subset hp
    have hf := (cond_spec hα hpd).1
    refine ⟨restrict p γ, Book.restrict_mem_res hα hγ hs hK hp,
      ⟨n, _, normal_restrict hα ok hn hpd hγ⟩, ?_, ?_⟩
    · rw [dom_restrict, ZFSet.mem_inter]
      exact ⟨hd, hζ⟩
    · rwa [apply_restrict hf hd hζ]
  · refine ⟨fun ⟨t, ht, h⟩ ↦ ⟨t, ht.1, h⟩, fun ⟨t, ht, h⟩ ↦ ⟨t, ⟨ht, ?_⟩, h⟩⟩
    obtain ⟨ζ', -, ν', he, hν⟩ := ok.name L hL _ hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hζ2 := B.index_of_mem hγ hζ
    refine Book.domain_mono hγ (B.index_succ (B.index_subset hγ hζ)) (fun x hx ↦ ?_) (hν _ t h)
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hζ, (B.index_ordinal hγ).isTransitive _ hζ hx]

/-- In a generic filter, a stronger condition is stronger at each coordinate. -/
theorem rel_of_le (ok : D.Ok N.carrier) (ht : IsTower D B) (hK : IsGeneric (B.poset hα) K)
    (hg : ∀ γ ∈ α, B.Good γ) (hqp : (B.poset hα).Le q p) (hq : q ∈ K) (hγ : γ ∈ dom p) :
    Rel D K γ (apply q γ) (apply p γ) := by
  obtain ⟨hqd, hpd, hdom, h⟩ := (mem_fsIterLe_iff (B.index_subset hα) (B.index_mem hα)).mp hqp
  have hγα := (cond_spec hα hpd).2.2.1 hγ
  have hγ2 := B.index_subset hα hγα
  have hs := B.subset_of_mem hα hγα
  have hKγ := Book.res_generic hα (B.index_lt hγ2) hs hK
  have ha := ((cond_spec hα hqd).2.2.2 γ (hdom hγ)).1
  have hb := ((cond_spec hα hpd).2.2.2 γ hγ).1
  have hr := (fsNameMem_iff_forall_generic N B.mem B.func (B.index_lt hγ2) (Book.name_mem hγ2)
    (Book.restrict_mem_domain hα (B.index_lt hγ2) hs hqd) ha hb).mp (h γ hγ (hg γ hγα)) _ hKγ
      (Book.restrict_mem_res hα (B.index_lt hγ2) hs hK hq)
  have h1 := ok.prom γ hγ2 _ ha
  have h2 := ok.prom γ hγ2 _ hb
  exact (agree_res hα ok hK (B.index_lt hγ2) hs).rel h1.1 h1.2 h2.1 h2.2
    ((ht γ hγ2 _ hKγ _ ha _ hb).mp hr)

/-- A condition which is stronger at each coordinate is stronger. -/
theorem le_of_rel (ht : IsTower D B) (hq : q ∈ fsDomain N.carrier α)
    (hp : p ∈ fsDomain N.carrier α) (hdom : dom p ⊆ dom q)
    (h : ∀ γ ∈ dom p, ∀ hγ : γ ∈ aleph2In N.carrier, ∀ K,
      IsGeneric (B.poset (B.index_lt hγ)) K → restrict q γ ∈ K →
        Rel D K γ (apply q γ) (apply p γ)) : (B.poset hα).Le q p := by
  refine (mem_fsIterLe_iff (B.index_subset hα) (B.index_mem hα)).mpr
    ⟨hq, hp, hdom, fun γ hγ _ ↦ ?_⟩
  have hγα := (cond_spec hα hp).2.2.1 hγ
  have hγ2 := B.index_subset hα hγα
  have ha := ((cond_spec hα hq).2.2.2 γ (hdom hγ)).1
  have hb := ((cond_spec hα hp).2.2.2 γ hγ).1
  exact (fsNameMem_iff_forall_generic N B.mem B.func (B.index_lt hγ2) (Book.name_mem hγ2)
    (Book.restrict_mem_domain hα (B.index_lt hγ2) (B.subset_of_mem hα hγα) hq) ha hb).mpr
      fun K hK hqK ↦ (ht γ hγ2 K hK _ ha _ hb).mpr (h γ hγ hγ2 K hK hqK)

end Conditions

/-- A stem in terms of members of `ω`. -/
theorem isStem_iff {n : ℕ} {γ a : ZFSet.{u}} : IsStem n (D.st γ a) ↔
    (∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair γ (ZFSet.pair a (ZFSet.pair i j)) ∈
      D.S → i ∈ zfNat.{u} n ∧ j ∈ zfNat.{u} n) ∧
    (∀ i ∈ zfNat.{u} n, ∃ j ∈ zfNat.{u} n, ZFSet.pair γ (ZFSet.pair a (ZFSet.pair i j)) ∈ D.S) ∧
    (∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∀ j' ∈ ZFSet.omega.{u},
      ZFSet.pair γ (ZFSet.pair a (ZFSet.pair i j)) ∈ D.S →
        ZFSet.pair γ (ZFSet.pair a (ZFSet.pair i j')) ∈ D.S → j = j') ∧
    ∀ i ∈ ZFSet.omega.{u}, ∀ i' ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
      ZFSet.pair γ (ZFSet.pair a (ZFSet.pair i j)) ∈ D.S →
        ZFSet.pair γ (ZFSet.pair a (ZFSet.pair i' j)) ∈ D.S → i = i' := by
  have hn {x : ZFSet.{u}} (hx : x ∈ zfNat.{u} n) : ∃ i < n, x = zfNat i := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hx (zfNat_mem_omega n))
    exact ⟨i, zfNat_mem_iff.mp hx, rfl⟩
  constructor
  · intro h
    refine ⟨fun i hi j hj h' ↦ ?_, fun i hi ↦ ?_, fun i hi j hj j' hj' h1 h2 ↦ ?_,
      fun i hi i' hi' j hj h1 h2 ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨zfNat_mem_iff.mpr (h.lt h').1, zfNat_mem_iff.mpr (h.lt h').2⟩
    · obtain ⟨m, hm, rfl⟩ := hn hi
      obtain ⟨j, hj, h'⟩ := h.cut m hm
      exact ⟨_, zfNat_mem_iff.mpr hj, h'⟩
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj'
      rw [h.func h1 h2]
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi'
      rw [h.inj h1 h2]
  · rintro ⟨h1, h2, h3, h4⟩
    have hω := zfNat_mem_omega.{u}
    refine ⟨⟨fun {i j j'} h h' ↦ ?_, fun {i i' j} h h' ↦ ?_⟩, fun {i j} h ↦ ?_, fun i hi ↦ ?_⟩
    · exact zfNat_injective (h3 _ (hω i) _ (hω j) _ (hω j') h h')
    · exact zfNat_injective (h4 _ (hω i) _ (hω i') _ (hω j) h h')
    · exact (h1 _ (hω i) _ (hω j) h).imp zfNat_mem_iff.mp zfNat_mem_iff.mp
    · obtain ⟨j, hj, h⟩ := h2 _ (zfNat_mem_iff.mpr hi)
      obtain ⟨m, hm, rfl⟩ := hn hj
      exact ⟨m, hm, h⟩

/-- The normal conditions of height at least `m` form a definable class. -/
theorem definable_normal (ok : D.Ok N.carrier) (hα : B.Index α) (m : ℕ) :
    ∃ Q, Definable1 N.carrier Q ∧ ∀ p ∈ fsDomain N.carrier α,
      (Q p ↔ ∃ n, m ≤ n ∧ ∃ L, NormalAt D n L p) := by
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hW : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hS := ok.S_mem
  have hE := ok.E_mem
  have hX := ok.X_mem
  have hU : ZFSet.sUnion D.X ∈ N.carrier := sUnion_mem hX
  have hm : zfNat.{u} m ∈ N.carrier := trans hω (zfNat_mem_omega m)
  refine ⟨fun p ↦ ∃ n ∈ ZFSet.omega.{u}, zfNat.{u} m ⊆ n ∧ ∃ L ∈ D.X,
    (∀ x ∈ L, ∃ ζ ∈ dom p, ∃ ν ∈ N.carrier, x = ZFSet.pair ζ ν) ∧
    ∀ γ ∈ dom p, ∀ a ∈ aleph1In N.carrier, ZFSet.pair γ a ∈ p →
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
  · rintro ⟨n, hn, hmn, L, hL, h1, h2⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨n, zfNat_subset_iff.mp hmn, L, hL, fun ζ ν hx ↦ ?_, fun γ hγ ↦ ?_, fun γ hγ ↦ ?_⟩
    · obtain ⟨ζ', hζ', ν', -, he⟩ := h1 _ hx
      exact (ZFSet.pair_inj.mp he).1 ▸ hζ'
    · exact isStem_iff.mpr (h2 γ hγ _ (ha γ hγ).1 (ha γ hγ).2).1
    · have h3 := (h2 γ hγ _ (ha γ hγ).1 (ha γ hγ).2).2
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
      fun γ hγ a _ hγa ↦ ?_⟩
    · obtain ⟨ζ, -, ν, rfl, -⟩ := ok.name L h.mem x hx
      exact ⟨ζ, h.level ζ ν hx, ν, hν h.mem hx rfl, rfl⟩
    · obtain rfl := apply_eq_of_mem hf hγa
      refine ⟨isStem_iff.mp (h.stem γ hγ), fun x hxU ↦ ?_⟩
      have h3 : x ∈ D.pr γ (apply p γ) ↔ x ∈ low L γ := by rw [h.prom γ hγ]
      constructor
      · intro hx
        obtain ⟨h4, ζ, hζ, ν, he⟩ := ZFSet.mem_sep.mp (h3.mp (ZFSet.mem_sep.mpr ⟨hxU, hx⟩))
        exact ⟨h4, ζ, hζ, ν, hν h.mem h4 he, he⟩
      · rintro ⟨h4, ζ, hζ, ν, -, he⟩
        exact (ZFSet.mem_sep.mp (h3.mpr (ZFSet.mem_sep.mpr ⟨h4, ζ, hζ, ν, he⟩))).2

end TopologyByExample.Forcing.Tower
