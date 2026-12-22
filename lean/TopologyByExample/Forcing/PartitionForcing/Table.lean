/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import TopologyByExample.Forcing.PartitionForcing.Poset
import TopologyByExample.Forcing.PPoint.LimitDense

/-!
# Tables of decisions and the slalom property

A function on the natural numbers in a generic extension is described in the ground model by the
table of the values decided by the conditions. The slalom property of the extension amounts to
the existence of slaloms of the ground model which are hit by such tables. Finitely decisive
posets have extensions with the slalom property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {X S S' D f p q r s t n x y : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A table of decisions, below `p`, about the values of a function from the natural numbers to
`X`. -/
structure Table (Q : ForcingPoset V) (p X D : ZFSet.{u}) : Prop where
  mem : D ∈ V
  set : X ∈ V
  sub : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → s ∈ Q.P ∧ n ∈ ZFSet.omega ∧ x ∈ X
  down : ∀ s t n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → Q.Le t s →
    ZFSet.pair t (ZFSet.pair n x) ∈ D
  uniq : ∀ s n x y, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair s (ZFSet.pair n y) ∈ D → x = y
  dense : ∀ n ∈ ZFSet.omega.{u}, ∀ s, Q.Le s p →
    ∃ t, Q.Le t s ∧ ∃ x, ZFSet.pair t (ZFSet.pair n x) ∈ D

/-- The condition `s` decides the value at `n` to be a member of the slalom. -/
def Decides (D S n s : ZFSet.{u}) : Prop :=
  ∃ x, ZFSet.pair s (ZFSet.pair n x) ∈ D ∧ ZFSet.pair n x ∈ S

/-- The conditions deciding the value at `n` to be a member of the slalom are dense below `r`. -/
def Hit (Q : ForcingPoset V) (D r S n : ZFSet.{u}) : Prop :=
  ∀ s, Q.Le s r → ∃ t, Q.Le t s ∧ Decides D S n t

/-- Being hit passes to stronger conditions. -/
theorem Hit.below (h : Hit Q D r S n) (hq : Q.Le q r) : Hit Q D q S n :=
  fun s hs ↦ h s (hs.trans hq)

/-- Being hit passes to larger slaloms. -/
theorem Hit.enlarge (h : Hit Q D r S n) (hS : ∀ x, ZFSet.pair n x ∈ S → ZFSet.pair n x ∈ S') :
    Hit Q D r S' n := fun s hs ↦ by
  obtain ⟨t, ht, x, hx, hxS⟩ := h s hs
  exact ⟨t, ht, x, hx, hS x hxS⟩

/-- It is enough to be hit densely often. -/
theorem Hit.of_dense (h : ∀ s, Q.Le s r → ∃ t, Q.Le t s ∧ Hit Q D t S n) : Hit Q D r S n :=
  fun s hs ↦ by
    obtain ⟨t, ht, hh⟩ := h s hs
    obtain ⟨u, hu, hd⟩ := hh t (.refl ht.mem_left)
    exact ⟨u, hu.trans ht, hd⟩

/-- A table below `p` is a table below every stronger condition. -/
theorem Table.below (h : Table Q p X D) (hq : Q.Le q p) : Table Q q X D :=
  { h with dense := fun n hn s hs ↦ h.dense n hn s (hs.trans hq) }

/-- The entries of a table belong to the model. -/
theorem Table.pair_mem (h : Table Q p X D)
    (hx : ZFSet.pair s (ZFSet.pair n x) ∈ D) : s ∈ V ∧ n ∈ V ∧ x ∈ V :=
  ⟨trans Q.P_mem (h.sub _ _ _ hx).1, trans omega_mem (h.sub _ _ _ hx).2.1,
    trans h.set (h.sub _ _ _ hx).2.2⟩

/-- The decisions given by a table are definable. -/
theorem Table.definable_decides (h : Table Q p X D) : Definable3 V (Decides D) := by
  have hD := h.mem
  have hX := h.set
  have hd : Definable3 V fun S n s ↦ ∃ x ∈ X, ZFSet.pair s (ZFSet.pair n x) ∈ D ∧
      ZFSet.pair n x ∈ S := by zfdef
  exact hd.of_iff fun _ _ ↦ ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩, fun ⟨x, h₁, h₂⟩ ↦
    ⟨x, (h.sub _ _ _ h₁).2.2, h₁, h₂⟩⟩

/-- Being hit is definable for the decisions of a table. -/
theorem Table.definable_hit (h : Table Q p X D) : Definable3 V (Hit Q D) := by
  have hP := Q.P_mem
  have hd := h.definable_decides
  have hl := definable_le Q
  have hd : Definable3 V fun r S n ↦ ∀ s ∈ Q.P, Q.Le s r → ∃ t ∈ Q.P, Q.Le t s ∧
      Decides D S n t := by zfdef [hd, hl]
  refine hd.of_iff fun _ _ ↦ forall_congr' fun s ↦ ⟨fun h hs ↦ ?_, fun h _ hs ↦ ?_⟩
  · obtain ⟨t, -, ht⟩ := h hs.mem_left hs
    exact ⟨t, ht⟩
  · obtain ⟨t, ht⟩ := h hs
    exact ⟨t, ht.1.mem_left, ht⟩

/-- Every function on the natural numbers in a generic extension has a table. -/
theorem exists_table (hG : IsGeneric Q G) (hX : X ∈ V) (hf : f ∈ genericExtension V Q.P G)
    (hfun : ZFSet.IsFunc ZFSet.omega X f) :
    ∃ p ∈ G, ∃ D, Table Q p X D ∧ ∀ s ∈ G, ∀ a, ZFSet.pair s a ∈ D → a ∈ f := by
  obtain ⟨τ, hτ, hτn, rfl⟩ := hf
  have h1 := Q.one_mem
  have hP := Q.P_mem
  have hchk {a} (ha : a ∈ V) := check_mem h1 ha
  have hname a := isName_check Q.one_mem_P a
  have hval a := val_check hG.one_mem a
  let F s n x := ForcesMem Q s (check Q.one (ZFSet.pair n x)) τ
  have hF : Definable3 V F := by
    have h₁ := definable3_forcesMem Q
    have h₂ := definable2_check h1
    have hd : Definable3 V fun s n x ↦ ∃ a ∈ V, a = ZFSet.pair n x ∧ ∃ b ∈ V, b = check Q.one a ∧
        ForcesMem Q s b τ := by zfdef [h₁, h₂]
    refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨_, -, rfl, _, -, rfl, h⟩
      exact h
    · have ha := TransitiveModel.pair_mem (hρ 1) (hρ 2)
      exact ⟨_, ha, rfl, _, hchk ha, rfl, h⟩
  have hle := definable_le Q
  let E s n x := F s n x ∧ ∀ t ∈ Q.P, Q.Le t s → ∀ y ∈ X, F t n y → y = x
  have hE : Definable3 V E := by unfold E; zfdef [hF, hle]
  let D := ZFSet.pairSep (fun s a ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ X, a = ZFSet.pair n x ∧ E s n x)
    Q.P (ZFSet.prod ZFSet.omega X)
  have hωX := prod_mem omega_mem hX
  have hD : D ∈ V := pairSep_mem (by zfdef [hE]) hP hωX
  have hiff {s n x} : ZFSet.pair s (ZFSet.pair n x) ∈ D ↔
      s ∈ Q.P ∧ n ∈ ZFSet.omega ∧ x ∈ X ∧ E s n x := by
    constructor
    · intro h
      obtain ⟨_, hs, _, -, heq, n', hn, x', hx, rfl, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
      exact ⟨hs, hn, hx, h⟩
    · rintro ⟨hs, hn, hx, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hs, _, ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩, rfl,
        n, hn, x, hx, rfl, h⟩
  have htruth {n x} (hn : n ∈ ZFSet.omega.{u}) (hx : x ∈ X) :
      ZFSet.pair n x ∈ val G τ ↔ ∃ t ∈ G, F t n x := by
    have h := truth_mem hG (hchk (TransitiveModel.pair_mem (trans omega_mem hn) (trans hX hx))) hτ
      (hname _) hτn
    rwa [hval] at h
  have huniq {n x y} (h₁ : ZFSet.pair n x ∈ val G τ) (h₂ : ZFSet.pair n y ∈ val G τ) : x = y :=
    (isFunction_of_isFunc hfun).2 _ _ _ h₁ h₂
  have hsound (s) (hs : s ∈ G) (a) (h : ZFSet.pair s a ∈ D) : a ∈ val G τ := by
    obtain ⟨_, -, _, -, heq, n, hn, x, hx, rfl, h'⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact (htruth hn hx).mpr ⟨_, hs, h'.1⟩
  have hhit : ∀ n ∈ ZFSet.omega.{u}, ∃ t ∈ G, ∃ x ∈ X, ZFSet.pair t (ZFSet.pair n x) ∈ D := by
    intro n hn
    obtain ⟨x, hx, -⟩ := hfun.2 n hn
    have hxX := (ZFSet.pair_mem_prod.mp (hfun.1 hx)).2
    obtain ⟨t, ht, hF'⟩ := (htruth hn hxX).mp hx
    have hnV : n ∈ V := trans omega_mem hn
    have hxV : x ∈ V := trans hX hxX
    obtain ⟨q, hq, h, hqt⟩ := hG.meets_definable_denseBelow ht
      (Q := fun q ↦ (∀ t ∈ Q.P, Q.Le t q → ∀ y ∈ X, F t n y → y = x) ∨ ∃ y ∈ X, y ≠ x ∧ F q n y)
      (by zfdef [hF, hle]) (fun v hv hvt ↦ by
        by_cases h : ∀ t ∈ Q.P, Q.Le t v → ∀ y ∈ X, F t n y → y = x
        · exact ⟨v, hv, .refl hv, .inl h⟩
        · push Not at h
          obtain ⟨t, ht, htv, y, hy, hF, hne⟩ := h
          exact ⟨t, ht, htv, .inr ⟨y, hy, hne, hF⟩⟩)
    refine ⟨q, hq, x, hxX, hiff.mpr ⟨hG.subset hq, hn, hxX, hF'.mono hqt, h.resolve_right ?_⟩⟩
    rintro ⟨y, hy, hne, hF⟩
    exact hne (huniq ((htruth hn hy).mpr ⟨q, hq, hF⟩) hx)
  have hdown s t n x (h : ZFSet.pair s (ZFSet.pair n x) ∈ D) (hts : Q.Le t s) :
      ZFSet.pair t (ZFSet.pair n x) ∈ D := by
    obtain ⟨-, hn, hx, hF, hu⟩ := hiff.mp h
    exact hiff.mpr ⟨hts.mem_left, hn, hx, hF.mono hts, fun v hv hvt ↦ hu v hv (hvt.trans hts)⟩
  obtain ⟨p, hp, -, hd⟩ := simultaneous_dense (R := fun n t ↦ ∃ x ∈ X, ZFSet.pair t
    (ZFSet.pair n x) ∈ D) hG hG.one_mem omega_mem (by zfdef)
    (fun n _ t ⟨x, hx, h⟩ s hs ↦ ⟨x, hx, hdown _ _ _ _ h hs⟩) hhit
  refine ⟨p, hp, D, ⟨hD, hX, fun s n x h ↦ ?_, hdown, fun s n x y hx hy ↦ ?_, fun n hn s hs ↦ ?_⟩,
    hsound⟩
  · exact ⟨(hiff.mp h).1, (hiff.mp h).2.1, (hiff.mp h).2.2.1⟩
  · have h₁ := hiff.mp hx
    exact ((hiff.mp hy).2.2.2.2 s h₁.1 (.refl h₁.1) x h₁.2.2.1 h₁.2.2.2.1)
  · obtain ⟨t, ht, x, -, h⟩ := hd n hn s hs
    exact ⟨t, ht, x, h⟩

/-- Hitting a slalom densely below a condition of the generic filter captures the value. -/
theorem Table.captured (h : Table Q p X D) (hS : S ∈ V) (hG : IsGeneric Q G)
    (hfun : ZFSet.IsFunc ZFSet.omega X f) (hs : ∀ s ∈ G, ∀ a, ZFSet.pair s a ∈ D → a ∈ f)
    (hr : r ∈ G) (hh : Hit Q D r S n) (hx : ZFSet.pair n x ∈ f) : ZFSet.pair n x ∈ S := by
  have hnV : n ∈ V := trans omega_mem (ZFSet.pair_mem_prod.mp (hfun.1 hx)).1
  have hd := h.definable_decides
  obtain ⟨q, hq, ⟨y, hy, hyS⟩, -⟩ := hG.meets_definable_denseBelow hr (Q := Decides D S n)
    (by zfdef [hd]) (fun v _ hv ↦ by
      obtain ⟨t, ht⟩ := hh v hv
      exact ⟨t, ht.1.mem_left, ht⟩)
  rwa [(isFunction_of_isFunc hfun).2 _ _ _ hx (hs q hq _ hy)]

/-- If slaloms are hit densely, the extension has the slalom property. -/
theorem slalom_of_hit (hG : IsGeneric Q G)
    (h : ∀ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width V c γ → Grows c → (∀ n, 1 ≤ c n) →
      ∀ X p D, Table Q p X D → p ∈ Q.P →
      ∃ q, Q.Le q p ∧ ∃ S, Slim V X c S ∧ ∀ n ∈ ZFSet.omega, Hit Q D q S n) :
    Slalom V (genericExtension V Q.P G) := by
  intro c γ hc hg h1 X hX f hf hfun
  obtain ⟨p, hp, D, hD, hs⟩ := exists_table hG hX hf hfun
  have hh := hD.definable_hit
  have hsl := definable_slim hc hX
  obtain ⟨q, hq, ⟨S, -, hS, hhit⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ S ∈ V, Slim V X c S ∧ ∀ n ∈ ZFSet.omega, Hit Q D q S n)
    (by zfdef [hh, hsl]) (fun v hv hvp ↦ by
      obtain ⟨q, hq, S, hS, h⟩ := h c γ hc hg h1 X v D (hD.below hvp) hv
      exact ⟨q, hq.mem_left, hq, S, hS.mem, hS, h⟩)
  refine ⟨S, hS, fun z hz ↦ ?_⟩
  obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
  exact hD.captured hS.mem hG hfun hs hq (hhit n hn) hz

/-- Over an extension with the slalom property, slaloms are hit by a table. -/
theorem Slalom.exists_hit {G : Set ZFSet.{u}} (hG : IsGeneric Q G)
    (h : Slalom V (genericExtension V Q.P G))
    (hD : Table Q p X D) (hp : p ∈ G) {c : ℕ → ℕ} {γ : ZFSet.{u}} (hc : Width V c γ)
    (hg : Grows c) (h1 : ∀ n, 1 ≤ c n) :
    ∃ q ∈ G, Q.Le q p ∧ ∃ S, Slim V X c S ∧ ∀ n ∈ ZFSet.omega, Hit Q D q S n := by
  have hD' := hD.mem
  have hX := hD.set
  have hP := Q.P_mem
  let W := genericExtension V Q.P G
  have hW : TransitiveModel W := transitiveModel_genericExtension hG
  have hVW : V ⊆ W := subset_genericExtension Q hG.one_mem
  have hDW := hVW hD'
  have hXW := hVW hX
  have hGW : genericSet Q G ∈ W := genericSet_mem_genericExtension Q hG.toIsFilter
  have hgs {t} : t ∈ genericSet Q G ↔ t ∈ G := mem_genericSet hG.subset
  let f := ZFSet.pairSep (fun n x ↦ ∃ t ∈ genericSet Q G, ZFSet.pair t (ZFSet.pair n x) ∈ D)
    ZFSet.omega X
  have hfW : f ∈ W := pairSep_mem (by zfdef) omega_mem hXW
  have hiff {n x} : ZFSet.pair n x ∈ f ↔ ∃ t ∈ G, ZFSet.pair t (ZFSet.pair n x) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, t, ht, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨t, hgs.mp ht, h⟩
    · rintro ⟨t, ht, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, (hD.sub _ _ _ h).2.1, _, (hD.sub _ _ _ h).2.2, rfl,
        t, hgs.mpr ht, h⟩
  have hfun : ZFSet.IsFunc ZFSet.omega X f := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · have hnV : n ∈ V := TransitiveModel.trans omega_mem hn
      obtain ⟨q, hq, ⟨x, -, hx⟩, -⟩ := hG.meets_definable_denseBelow hp
        (Q := fun q ↦ ∃ x ∈ X, ZFSet.pair q (ZFSet.pair n x) ∈ D) (by zfdef) (fun v _ hv ↦ by
          obtain ⟨t, ht, x, hx⟩ := hD.dense n hn v hv
          exact ⟨t, ht.mem_left, ht, x, (hD.sub _ _ _ hx).2.2, hx⟩)
      refine ⟨x, hiff.mpr ⟨q, hq, hx⟩, fun y hy ↦ ?_⟩
      obtain ⟨t, ht, hy⟩ := hiff.mp hy
      obtain ⟨u, -, h₁, h₂⟩ := hG.directed hq ht
      exact hD.uniq u n _ _ (hD.down _ _ _ _ hy h₂) (hD.down _ _ _ _ hx h₁)
  obtain ⟨S, hS, hfS⟩ := h c γ hc hg h1 X hX f hfW hfun
  have hSm := hS.mem
  have hdec := hD.definable_decides
  obtain ⟨q, hq, hqp, hh⟩ := simultaneous_dense (R := Decides D S) hG hp omega_mem
    (by zfdef [hdec])
    (fun n _ t ⟨x, h, h'⟩ s hs ↦ ⟨x, hD.down _ _ _ _ h hs, h'⟩) (fun n hn ↦ by
      obtain ⟨x, hx, -⟩ := hfun.2 n hn
      obtain ⟨t, ht, h⟩ := hiff.mp hx
      exact ⟨t, ht, x, h, hfS hx⟩)
  exact ⟨q, hq, hqp, S, hS, hh⟩

end TopologyByExample.Forcing.PartitionForcing
