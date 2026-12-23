/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Approx
public import TopologyByExample.Forcing.PartitionForcing.Different.Reflect
import all TopologyByExample.Forcing.PartitionForcing.Approx
import Mathlib.Data.Set.Finite.Lattice

/-!
# Bounding extensions

An extension `W` of a transitive model `V` is bounding when every function in `W` from the natural
numbers to a set of `V` is contained in a sequence of finite sets which belongs to `V`. The
property is transitive, and reflecting posets give bounding extensions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.Different

open TransitiveModel PPointLimit

variable {V W : Set ZFSet.{u}} [TransitiveModel V] {X S Z D f p : ZFSet.{u}}

/-- A sequence, in the model, of finite subsets of `X`. -/
structure Fat (V : Set ZFSet.{u}) (X S : ZFSet.{u}) : Prop where
  mem : S ∈ V
  sub : S ⊆ ZFSet.prod ZFSet.omega X
  fin : ∀ n, (slice S n).Finite

/-- Being a sequence of finite sets is definable. -/
theorem definable_fat (hX : X ∈ V) : Definable1 V (Fat V X) := by
  have hω := omega_mem (M := V)
  have hi := definable_hasInjectionIn (V := V)
  have hd : Definable1 V fun S ↦ (∀ z ∈ S, ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ X, z = ZFSet.pair n x) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
      ∃ y ∈ V, (∀ x ∈ X, x ∈ y ↔ ZFSet.pair n x ∈ S) ∧ y ⊆ X ∧ HasInjectionIn V y a := by
    zfdef [hi]
  have hV (k : ℕ) : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  refine hd.of_iff fun ρ hρ ↦ ?_
  have hS := hρ 0
  constructor
  · rintro ⟨h₁, h₂⟩
    have hs : ρ 0 ⊆ ZFSet.prod ZFSet.omega X := fun z hz ↦ ZFSet.mem_prod.mpr (h₁ z hz)
    refine ⟨hS, hs, fun n ↦ Set.finite_of_encard_le_coe (k := (h₂ _ (zfNat_mem_omega n)).choose_spec
      |>.1 |> mem_omega_iff.mp |>.choose) ?_⟩
    have h := (h₂ _ (zfNat_mem_omega n)).choose_spec
    obtain ⟨y, -, hy, hyX, hinj⟩ := h.2
    rw [(mem_omega_iff.mp h.1).choose_spec] at hinj
    refine (Set.encard_le_encard fun x hx ↦ ?_).trans
      ((size_le_of_injection hinj).trans_eq (size_zfNat _))
    exact (hy x (ZFSet.pair_mem_prod.mp (hs hx)).2).mpr hx
  · intro h
    refine ⟨fun z hz ↦ ZFSet.mem_prod.mp (h.sub hz), fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hm := slice_sep_mem hS hX (hV n)
    refine ⟨zfNat (h.fin n).toFinset.card, zfNat_mem_omega _, _, hm, fun x hx ↦
      ZFSet.mem_sep.trans (and_iff_right hx), ZFSet.sep_subset, ?_⟩
    rw [hasInjectionIn_iff_size hm (hV _) (size_zfNat _ ▸ ENat.natCast_ne_top _), size_zfNat,
      size, ← slice_eq_sep h.sub, (h.fin n).encard_eq_coe_toFinset_card]

/-- Every function in `W` from the natural numbers to a set of `V` is contained in a sequence of
finite sets of `V`. -/
def Bounding (V W : Set ZFSet.{u}) : Prop :=
  ∀ X ∈ V, ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → ∃ S, Fat V X S ∧ f ⊆ S

/-- A sequence of finite sets in the extension is covered by one of the ground model. -/
theorem Bounding.cover [TransitiveModel W] (hVW : V ⊆ W) (hs : Bounding V W)
    {U : ZFSet.{u}} (hX : X ∈ V) (hU : Fat W X U) : ∃ T, Fat V X T ∧ U ⊆ T := by
  have hUm := hU.mem
  have hXW := hVW hX
  have hω := omega_mem (M := V)
  have hi := definable_hasInjectionIn (V := V)
  have hV (k : ℕ) : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  let Y := ZFSet.sep (fun y ↦ ∃ a ∈ ZFSet.omega.{u}, HasInjectionIn V y a) (powersetIn V X)
  have hY : Y ∈ V := sep_mem_of_definable (by zfdef [hi]) (powersetIn_mem hX)
  have hYW := hVW hY
  have hYi {y} (h : y ∈ Y) : y ⊆ X ∧ {x | x ∈ y}.Finite := by
    obtain ⟨hy, a, ha, hinj⟩ := ZFSet.mem_sep.mp h
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    exact ⟨((mem_powersetIn hX).mp hy).2,
      Set.finite_of_encard_le_coe ((size_le_of_injection hinj).trans_eq (size_zfNat a))⟩
  let sl (n : ZFSet.{u}) := ZFSet.sep (fun x ↦ ZFSet.pair n x ∈ U) X
  have hsl (n : ℕ) : sl (zfNat n) ∈ Y := by
    have hf : {x | x ∈ sl (zfNat n)}.Finite := by
      rw [← slice_eq_sep hU.sub]
      exact hU.fin n
    obtain ⟨A, hA, h⟩ := finite_mem (V := V) hf
      (fun x hx ↦ trans hX (ZFSet.mem_sep.mp hx).1)
    obtain rfl : A = sl (zfNat n) := ZFSet.ext h
    refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hX).mpr ⟨hA, ZFSet.sep_subset⟩, _,
      zfNat_mem_omega hf.toFinset.card, ?_⟩
    rw [hasInjectionIn_iff_size hA (hV _) (size_zfNat _ ▸ ENat.natCast_ne_top _), size_zfNat,
      size, hf.encard_eq_coe_toFinset_card]
  let f := ZFSet.pairSep (fun n y ↦ ∀ x ∈ X, x ∈ y ↔ ZFSet.pair n x ∈ U) ZFSet.omega Y
  have hfm : f ∈ W := pairSep_mem (by zfdef) omega_mem hYW
  have hmem {n y} : ZFSet.pair n y ∈ f ↔ n ∈ ZFSet.omega ∧ y ∈ Y ∧ y = sl n := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hy, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      refine ⟨hn, hy, ZFSet.ext fun x ↦ ?_⟩
      have hyX := (hYi hy).1
      exact ⟨fun hx ↦ ZFSet.mem_sep.mpr ⟨hyX hx, (h x (hyX hx)).mp hx⟩,
        fun hx ↦ (h x (ZFSet.mem_sep.mp hx).1).mpr (ZFSet.mem_sep.mp hx).2⟩
    · rintro ⟨hn, hy, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, hy, rfl, fun x hx ↦
        ZFSet.mem_sep.trans (and_iff_right hx)⟩
  have hff : ZFSet.IsFunc ZFSet.omega Y f := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨_, hmem.mpr ⟨hn, hsl n, rfl⟩, fun y hy ↦ (hmem.mp hy).2.2⟩
  obtain ⟨S, hS, hfS⟩ := hs Y hY f hfm hff
  have hSm := hS.mem
  let R := fun n x ↦ ∃ y ∈ Y, ZFSet.pair n y ∈ S ∧ x ∈ y
  let T := ZFSet.pairSep R ZFSet.omega X
  have hTm : T ∈ V := pairSep_mem (by unfold R; zfdef) omega_mem hX
  have hT {n x} : ZFSet.pair n x ∈ T ↔ n ∈ ZFSet.omega ∧ x ∈ X ∧ R n x := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hy, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hn, hy, h⟩
    · rintro ⟨hn, hx, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, hx, rfl, h⟩
  refine ⟨T, ⟨hTm, fun z hz ↦ ?_, fun n ↦ ?_⟩, fun z hz ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · refine ((hS.fin n).biUnion (t := fun y ↦ {x | x ∈ y}) fun y hy ↦
      (hYi (ZFSet.pair_mem_prod.mp (hS.sub hy)).2).2).subset fun x hx ↦ ?_
    obtain ⟨-, -, y, -, hyS, hxy⟩ := hT.mp hx
    exact Set.mem_biUnion hyS hxy
  · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hU.sub hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact hT.mpr ⟨hn, hx, _, hsl n, hfS (hmem.mpr ⟨hn, hsl n, rfl⟩), ZFSet.mem_sep.mpr ⟨hx, hz⟩⟩

/-- Bounding extensions are transitive. -/
theorem Bounding.trans {W' : Set ZFSet.{u}} [TransitiveModel W] (hVW : V ⊆ W) (h₁ : Bounding V W)
    (h₂ : Bounding W W') : Bounding V W' := by
  intro X hX f hf hfun
  obtain ⟨U, hU, hfU⟩ := h₂ X (hVW hX) f hf hfun
  obtain ⟨T, hT, hUT⟩ := h₁.cover hVW hX hU
  exact ⟨T, hT, fun _ h ↦ hUT (hfU h)⟩

variable {Q : ForcingPoset V} {G : Set ZFSet.{u}}

/-- If sequences of finite sets are hit densely, the extension is bounding. -/
theorem bounding_of_hit (hG : IsGeneric Q G)
    (h : ∀ X p D, Table Q p X D → p ∈ Q.P →
      ∃ q, Q.Le q p ∧ ∃ S, Fat V X S ∧ ∀ n ∈ ZFSet.omega, Hit Q D q S n) :
    Bounding V (genericExtension V Q.P G) := by
  intro X hX f hf hfun
  obtain ⟨p, hp, D, hD, hs⟩ := exists_table hG hX hf hfun
  have hh := hD.definable_hit
  have hsl := definable_fat hX
  obtain ⟨q, hq, ⟨S, -, hS, hhit⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ S ∈ V, Fat V X S ∧ ∀ n ∈ ZFSet.omega, Hit Q D q S n)
    (by zfdef [hh, hsl]) (fun v hv hvp ↦ by
      obtain ⟨q, hq, S, hS, h⟩ := h X v D (hD.below hvp) hv
      exact ⟨q, hq.mem_left, hq, S, hS.mem, hS, h⟩)
  refine ⟨S, hS, fun z hz ↦ ?_⟩
  obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
  exact hD.captured hS.mem hG hfun hs hq (hhit n hn) hz

/-- Tables of reflecting posets hit sequences of finite sets. -/
theorem Reflecting.exists_hit (hQ : Reflecting V Q) (hD : Table Q p X D) (hp : p ∈ Q.P) :
    ∃ q, Q.Le q p ∧ ∃ S, Fat V X S ∧ ∀ n ∈ ZFSet.omega, Hit Q D q S n := by
  have hDm := hD.mem
  have hX := hD.set
  have hP := Q.P_mem
  have hpV := trans hP hp
  have hle := definable_le Q
  let R j s := (¬ ∃ t ∈ Q.P, Q.Le t s ∧ Q.Le t p) ∨ ∃ x ∈ X, ZFSet.pair s (ZFSet.pair j x) ∈ D
  have hR : Definable2 V R := by unfold R; zfdef [hle]
  let E := ZFSet.pairSep R ZFSet.omega Q.P
  have hE : E ∈ V := pairSep_mem hR omega_mem hP
  have hEi {j s} : ZFSet.pair j s ∈ E ↔ j ∈ ZFSet.omega ∧ s ∈ Q.P ∧ R j s := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := V) (xs := [Q.P, Q.le, E, p]) (by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro x (rfl | rfl | rfl | rfl)
    exacts [hP, Q.le_mem, hE, hpV])
  have hPN := hN Q.P (by simp)
  obtain ⟨q, hqp, A, hA, hAE, -, hAs⟩ := hQ θ N hm hPN (hN Q.le (by simp)) E hE (fun n ↦ by
      have hn := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
        (zfNat_mem_omega n)
      have h := hm.section_mem hPN (hN E (by simp)) hn
      have : sec E (zfNat n) = ZFSet.sep (fun s ↦ ZFSet.pair (zfNat n) s ∈ E) Q.P := by
        ext s
        rw [mem_sec, ZFSet.mem_sep]
        exact ⟨fun h ↦ ⟨(hEi.mp h).2.1, h⟩, And.right⟩
      exact this ▸ h)
    (fun _ _ h ↦ (hEi.mp h).2.1) (fun j a b h hb ↦ by
      obtain ⟨hj, -, h | ⟨x, hx, h⟩⟩ := hEi.mp h
      · exact hEi.mpr ⟨hj, hb.mem_left, .inl fun ⟨t, ht, htb, htp⟩ ↦ h ⟨t, ht, htb.trans hb, htp⟩⟩
      · exact hEi.mpr ⟨hj, hb.mem_left, .inr ⟨x, hx, hD.down _ _ _ _ h hb⟩⟩)
    (fun n r hr ↦ by
      by_cases h : ∃ t ∈ Q.P, Q.Le t r ∧ Q.Le t p
      · obtain ⟨t, ht, htr, htp⟩ := h
        obtain ⟨a, hat, x, hx⟩ := hD.dense _ (zfNat_mem_omega n) t htp
        exact ⟨a, hEi.mpr ⟨zfNat_mem_omega n, hat.mem_left, .inr ⟨x, (hD.sub _ _ _ hx).2.2, hx⟩⟩,
          hat.trans htr⟩
      · exact ⟨r, hEi.mpr ⟨zfNat_mem_omega n, hr, .inl h⟩, .refl hr⟩) p (hN p (by simp)) hp
  let S := ZFSet.pairSep (fun i x ↦ ∃ s ∈ Q.P, ZFSet.pair i s ∈ A ∧
    ZFSet.pair s (ZFSet.pair i x) ∈ D) ZFSet.omega X
  have hS : S ∈ V := pairSep_mem (by zfdef) omega_mem hX
  have hSi {i x} : ZFSet.pair i x ∈ S ↔ i ∈ ZFSet.omega ∧ x ∈ X ∧ ∃ s ∈ Q.P, ZFSet.pair i s ∈ A ∧
      ZFSet.pair s (ZFSet.pair i x) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  refine ⟨q, hqp, S, ⟨hS, fun z hz ↦ ?_, fun i ↦ ?_⟩, fun i hi s hs ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · refine ((hAs i).1.biUnion (t := fun s ↦ {x | ZFSet.pair s (ZFSet.pair (zfNat i) x) ∈ D})
      fun s _ ↦ Set.Subsingleton.finite fun x hx y hy ↦ hD.uniq _ _ _ _ hx hy).subset fun x hx ↦ ?_
    obtain ⟨-, -, s, -, ha, h⟩ := hSi.mp hx
    exact Set.mem_biUnion (x := s) ha h
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨a, ha, v, hv, hvs, hva⟩ := (hAs i).2 s hs
    obtain ⟨-, haP, h | ⟨x, hx, hxD⟩⟩ := hEi.mp (hAE ha)
    · exact (h ⟨v, hv, hva, hvs.trans (hs.trans hqp)⟩).elim
    · exact ⟨v, hvs, x, hD.down _ _ _ _ hxD hva, hSi.mpr ⟨hi, hx, a, haP, ha, hxD⟩⟩

/-- Forcing with a reflecting poset gives a bounding extension. -/
theorem Reflecting.bounding (hQ : Reflecting V Q) (hG : IsGeneric Q G) :
    Bounding V (genericExtension V Q.P G) :=
  bounding_of_hit hG fun _ _ _ hD hp ↦ hQ.exists_hit hD hp

section Stage

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {β k s p X D : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {G : Set ZFSet.{u}}

/-- If the extension at stage `k` is bounding, there are approximations by sequences of finite
sets. -/
theorem Bounding.exists_app (hb : k ⊆ β) (hD : Table (P S hβ) p X D) (hs : (P S hβ).Le s p)
    (hG : IsGeneric (P S hk) G) (hg : restrict s k ∈ G)
    (hsl : Bounding M.carrier (M.extend _ hG).carrier) :
    ∃ r, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ ∃ Z, Fat M.carrier X Z ∧
      App (P S hβ) D k r Z := by
  obtain ⟨f, hf, hfun, h⟩ := exists_run hb hD hs hG hg
  obtain ⟨Z, hZ, hfZ⟩ := hsl X hD.set f hf hfun
  obtain ⟨r, hr, hrG, ha⟩ := exists_app_of_generic hb hD hZ.mem hs.mem_left hG hg (fun m hm ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨q, hqs, hq, h⟩ := h m
    refine ⟨q, hqs, hq, fun n hn t ht ↦ ?_⟩
    obtain ⟨n, hnm, rfl⟩ := mem_zfNat_nat_iff.mp hn
    obtain ⟨x, hxf, hx⟩ := h n hnm
    exact ⟨t, .refl ht.mem_left, x, hD.down _ _ _ _ hx ht, hfZ hxf⟩)
  exact ⟨r, hr, hrG, Z, hZ, ha⟩

end Stage

end TopologyByExample.Forcing.PartitionForcing.Different
