/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Table
public import TopologyByExample.Forcing.ProperPreservation.SlalomName

/-!
# Tables of decisions and names for slaloms

A condition decides a value of a function to be a member of a named slalom when it decides the
value and lies below a condition putting that value into the slalom. We collect the relations
between tables of decisions, conditions and names which are used in the proof that the Laver
property is preserved by iterations: names are hit by tables, they cover each other below a
condition, and they lie under a name for a relation with finite sections.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing

section Definitions

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The condition `s` decides the value at `n` to be a member of the slalom named by `Z`. -/
@[expose] def DecidesIn (Q : ForcingPoset V) (X D Z n s : ZFSet.{u}) : Prop :=
  ∃ x ∈ X, ZFSet.pair s (ZFSet.pair n x) ∈ D ∧ ∃ v ∈ Q.P, ZFSet.pair n (ZFSet.pair v x) ∈ Z ∧
    Q.Le s v

/-- The conditions deciding the value at `n` to be a member of the slalom named by `Z` are dense
below `r`. -/
@[expose] def HitName (Q : ForcingPoset V) (X D r Z n : ZFSet.{u}) : Prop :=
  ∀ s ∈ Q.P, Q.Le s r → ∃ t ∈ Q.P, Q.Le t s ∧ DecidesIn Q X D Z n t

/-- Below `r` it is forced that the section at `n` of the relation named by `Z` is contained in
that of the relation named by `T`. -/
@[expose] def Covers (Q : ForcingPoset V) (X r Z T n : ZFSet.{u}) : Prop :=
  ∀ s ∈ Q.P, Q.Le s r → ∀ x ∈ X, ∀ v ∈ Q.P, ZFSet.pair n (ZFSet.pair v x) ∈ Z → Q.Le s v →
    ∃ t ∈ Q.P, Q.Le t s ∧ ∃ w ∈ Q.P, ZFSet.pair n (ZFSet.pair w x) ∈ T ∧ Q.Le t w

/-- Each entry of the name `Z` lies below an entry of `B` for the same pair. -/
@[expose] def Under (Q : ForcingPoset V) (X B Z : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ w ∈ Q.P, ∀ x ∈ X, ZFSet.pair n (ZFSet.pair w x) ∈ Z →
    ∃ v ∈ Q.P, ZFSet.pair n (ZFSet.pair v x) ∈ B ∧ Q.Le w v

/-- Each decision recorded in the table puts the value into the relation named by `B`. -/
@[expose] def Bounded (Q : ForcingPoset V) (D B : ZFSet.{u}) : Prop :=
  ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ∃ v ∈ Q.P, ZFSet.pair n (ZFSet.pair v x) ∈ B ∧
    Q.Le s v

/-- A name for a slalom of width `ρ` whose entries lie under `B`. -/
@[expose] def Named (R : ForcingPoset V) (X ρ B Z : ZFSet.{u}) : Prop :=
  Small R X (Narrow V ρ) Z ∧ Under R X B Z

variable {Q R : ForcingPoset V} {X D B Z T r q n ρ p f F : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem definable_hitName (hX : X ∈ V) (hD : D ∈ V) : Definable3 V (HitName Q X D) := by
  have hP := Q.P_mem
  have hle := definable_le Q
  unfold HitName DecidesIn
  zfdef [hle]

theorem definable_covers (hX : X ∈ V) (hT : T ∈ V) :
    Definable3 V fun r Z n ↦ Covers Q X r Z T n := by
  have hP := Q.P_mem
  have hle := definable_le Q
  unfold Covers
  zfdef [hle]

theorem definable_under (hX : X ∈ V) (hB : B ∈ V) : Definable1 V (Under Q X B) := by
  have hP := Q.P_mem
  have hle := definable_le Q
  unfold Under
  zfdef [hle]

theorem definable_named (hX : X ∈ V) (hρ : ρ ∈ V) (hB : B ∈ V) :
    Definable1 V (Named R X ρ B) := by
  have hs := definable_small (Q := R) hX (definable_narrow hρ)
  have hu := definable_under (Q := R) hX hB
  unfold Named
  zfdef [hs, hu]

theorem HitName.below (h : HitName Q X D r Z n) (hq : Q.Le q r) : HitName Q X D q Z n :=
  fun s hs hsq ↦ h s hs (hsq.trans hq)

theorem HitName.of_dense (h : ∀ s ∈ Q.P, Q.Le s r → ∃ t, Q.Le t s ∧ HitName Q X D t Z n) :
    HitName Q X D r Z n := fun s hs hsr ↦ by
  obtain ⟨t, ht, hh⟩ := h s hs hsr
  obtain ⟨u, hu, hut, hd⟩ := hh t ht.mem_left (.refl ht.mem_left)
  exact ⟨u, hu, hut.trans ht, hd⟩

theorem Covers.below (h : Covers Q X r Z T n) (hq : Q.Le q r) : Covers Q X q Z T n :=
  fun s hs hsq ↦ h s hs (hsq.trans hq)

theorem Covers.of_subset (h : ∀ a, ZFSet.pair n a ∈ Z → ZFSet.pair n a ∈ T) :
    Covers Q X r Z T n :=
  fun s hs _ _ _ v hv hvZ hsv ↦ ⟨s, hs, .refl hs, v, hv, h _ hvZ, hsv⟩

theorem Covers.enlarge {T' : ZFSet.{u}} (h : Covers Q X r Z T n)
    (hT : ∀ a, ZFSet.pair n a ∈ T → ZFSet.pair n a ∈ T') : Covers Q X r Z T' n :=
  fun s hs hsr x hx v hv hvZ hsv ↦ by
    obtain ⟨t, ht, hts, w, hw, hwT, htw⟩ := h s hs hsr x hx v hv hvZ hsv
    exact ⟨t, ht, hts, w, hw, hT _ hwT, htw⟩

theorem Covers.shrink {Z' : ZFSet.{u}} (h : Covers Q X r Z T n)
    (hZ : ∀ a, ZFSet.pair n a ∈ Z' → ZFSet.pair n a ∈ Z) : Covers Q X r Z' T n :=
  fun s hs hsr x hx v hv hvZ hsv ↦ h s hs hsr x hx v hv (hZ _ hvZ) hsv

/-- Covering is transitive. -/
theorem Covers.trans {T' : ZFSet.{u}} (h : Covers Q X r Z T n) (h' : Covers Q X r T T' n) :
    Covers Q X r Z T' n := fun s hs hsr x hx v hv hvZ hsv ↦ by
  obtain ⟨t, ht, hts, w, hw, hwT, htw⟩ := h s hs hsr x hx v hv hvZ hsv
  obtain ⟨t', ht', htt, h⟩ := h' t ht (hts.trans hsr) x hx w hw hwT htw
  exact ⟨t', ht', htt.trans hts, h⟩

/-- Hitting a name passes to every name covering it. -/
theorem HitName.covers (h : HitName Q X D r Z n) (hD : Table Q p X D)
    (hc : Covers Q X r Z T n) : HitName Q X D r T n := fun s hs hsr ↦ by
  obtain ⟨t, ht, hts, x, hx, hxD, v, hv, hvZ, htv⟩ := h s hs hsr
  obtain ⟨u, hu, hut, w, hw, hwT, huw⟩ := hc t ht (hts.trans hsr) x hx v hv hvZ htv
  exact ⟨u, hu, hut.trans hts, x, hx, hD.down _ _ _ _ hxD hut, w, hw, hwT, huw⟩

theorem HitName.enlarge (h : HitName Q X D r Z n)
    (hT : ∀ a, ZFSet.pair n a ∈ Z → ZFSet.pair n a ∈ T) : HitName Q X D r T n :=
  fun s hs hsr ↦ by
    obtain ⟨t, ht, hts, x, hx, hxD, v, hv, hvZ, htv⟩ := h s hs hsr
    exact ⟨t, ht, hts, x, hx, hxD, v, hv, hT _ hvZ, htv⟩

/-- In the extension, entries of a name under `B` are read from `B`. -/
theorem Under.reads (h : Under R X B Z) (hs : Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod R.P X))
    (hG : IsGeneric R G) {x : ZFSet.{u}} (hx : Reads G Z n x) : Reads G B n x := by
  obtain ⟨u, hu, hx⟩ := hx
  have h' := ZFSet.pair_mem_prod.mp (hs hx)
  obtain ⟨v, hv, hvB, huv⟩ := h n h'.1 u (hG.subset hu) x (ZFSet.pair_mem_prod.mp h'.2).2 hx
  exact ⟨v, hG.upward hu hv huv, hvB⟩

/-- Mixtures of names under `B` lie under `B`. -/
theorem Under.mixture {Z₁ Z₂ : ZFSet.{u}} {A : ZFSet.{u} → Prop} (h₁ : Under Q X B Z₁)
    (h₂ : Under Q X B Z₂) (h : ∀ n ∈ ZFSet.omega.{u}, ∀ a,
      (A n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₁)) ∧
      (¬ A n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₂))) : Under Q X B Z :=
  fun n hn w hw x hx hZ ↦ by
    by_cases hA : A n
    exacts [h₁ n hn w hw x hx (((h n hn _).1 hA).mp hZ),
      h₂ n hn w hw x hx (((h n hn _).2 hA).mp hZ)]

/-- The part of a name lying under `B`. -/
theorem Small.exists_under {A : ZFSet.{u} → ZFSet.{u} → Prop} (h : Small R X A Z) (hX : X ∈ V)
    (hB : B ∈ V) (hG : IsGeneric R G) : ∃ Z', (Small R X A Z' ∧ Under R X B Z') ∧
      ∀ n x, Reads G Z n x → Reads G B n x → Reads G Z' n x := by
  have hP := R.P_mem
  have hle := definable_le R
  have hZ := h.mem
  let E n a := ∃ r ∈ R.P, ∃ x ∈ X, a = ZFSet.pair r x ∧ (∃ u ∈ R.P,
    ZFSet.pair n (ZFSet.pair u x) ∈ Z ∧ R.Le r u) ∧ ∃ v ∈ R.P,
      ZFSet.pair n (ZFSet.pair v x) ∈ B ∧ R.Le r v
  let Z' := ZFSet.pairSep E ZFSet.omega (ZFSet.prod R.P X)
  have hZ' : Z' ∈ V := pairSep_mem (by unfold E; zfdef [hle]) omega_mem (prod_mem hP hX)
  have hi {n r x} : ZFSet.pair n (ZFSet.pair r x) ∈ Z' ↔ n ∈ ZFSet.omega ∧ r ∈ R.P ∧ x ∈ X ∧
      (∃ u ∈ R.P, ZFSet.pair n (ZFSet.pair u x) ∈ Z ∧ R.Le r u) ∧ ∃ v ∈ R.P,
        ZFSet.pair n (ZFSet.pair v x) ∈ B ∧ R.Le r v := by
    constructor
    · intro h
      obtain ⟨_, hn, _, -, heq, r', hr, x', hx, rfl, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
      exact ⟨hn, hr, hx, h⟩
    · rintro ⟨hn, hr, hx, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, ZFSet.pair_mem_prod.mpr ⟨hr, hx⟩, rfl,
        r, hr, x, hx, rfl, h⟩
  refine ⟨Z', ⟨⟨hZ', fun z hz ↦ ?_, fun n hn v hv ↦ ?_⟩, fun n _ w _ x _ hw ↦
    (hi.mp hw).2.2.2.2⟩, fun n x ⟨u, hu, hux⟩ ⟨v, hv, hvx⟩ ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · obtain ⟨w, hw, hwv, y, hy, hA, h⟩ := h.dec n hn v hv
    refine ⟨w, hw, hwv, y, hy, hA, fun r hr hrw u _ x hx hu hru ↦ ?_⟩
    obtain ⟨-, -, -, ⟨u', hu', hZ, huu'⟩, -⟩ := hi.mp hu
    exact h r hr hrw u' hu' x hx hZ (hru.trans huu')
  · obtain ⟨r, hr, hru, hrv⟩ := hG.directed hu hv
    have h' := ZFSet.pair_mem_prod.mp (h.sub hux)
    exact ⟨r, hr, hi.mpr ⟨h'.1, hG.subset hr, (ZFSet.pair_mem_prod.mp h'.2).2,
      ⟨u, hG.subset hu, hux, hru⟩, v, hG.subset hv, hvx, hrv⟩⟩

/-- The part of a name for a slalom lying under `B`. -/
theorem exists_named (h : Small R X (Narrow V ρ) Z) (hX : X ∈ V) (hB : B ∈ V)
    (hG : IsGeneric R G) :
    ∃ Z', Named R X ρ B Z' ∧ ∀ n x, Reads G Z n x → Reads G B n x → Reads G Z' n x :=
  h.exists_under hX hB hG

/-- Inclusions between the relations in the extension are forced by a single condition. -/
theorem exists_covers (hG : IsGeneric Q G) (hX : X ∈ V) (hZ : Z ∈ V) (hT : T ∈ V)
    {A : ZFSet.{u} → Prop} (hA : Definable1 V A)
    (h : ∀ n ∈ ZFSet.omega, A n → ∀ x, Reads G Z n x → Reads G T n x) :
    ∃ w ∈ G, ∀ n ∈ ZFSet.omega, A n → Covers Q X w Z T n := by
  have hP := Q.P_mem
  have hle := definable_le Q
  have hc := definable_covers (Q := Q) hX hT
  obtain ⟨w, hw, h' | ⟨n, hn, hAn, x, hx, ⟨v, hv, hvZ, hwv⟩, hno⟩, -⟩ :=
    hG.meets_definable_denseBelow hG.one_mem
    (Q := fun w ↦ (∀ n ∈ ZFSet.omega.{u}, A n → Covers Q X w Z T n) ∨
      ∃ n ∈ ZFSet.omega.{u}, A n ∧ ∃ x ∈ X,
        (∃ v ∈ Q.P, ZFSet.pair n (ZFSet.pair v x) ∈ Z ∧ Q.Le w v) ∧
        ∀ t ∈ Q.P, Q.Le t w → ∀ v ∈ Q.P, ZFSet.pair n (ZFSet.pair v x) ∈ T → ¬ Q.Le t v)
    (by zfdef [hA, hle, hc]) (fun v hv _ ↦ by
      by_cases h : ∀ n ∈ ZFSet.omega.{u}, A n → Covers Q X v Z T n
      · exact ⟨v, hv, .refl hv, .inl h⟩
      · unfold Covers at h
        push Not at h
        obtain ⟨n, hn, hAn, s, hs, hsv, x, hx, u, hu, huZ, hsu, h⟩ := h
        exact ⟨s, hs, hsv, .inr ⟨n, hn, hAn, x, hx, ⟨u, hu, huZ, hsu⟩, h⟩⟩)
  · exact ⟨w, hw, h'⟩
  · obtain ⟨u, hu, huT⟩ := h n hn hAn x ⟨v, hG.upward hw hv hwv, hvZ⟩
    obtain ⟨t, ht, htw, htu⟩ := hG.directed hw hu
    exact (hno t (hG.subset ht) htw u (hG.subset hu) huT htu).elim

/-- A function contained in the relation named by `B` has a table bounded by `B`. -/
theorem exists_boundedTable (hG : IsGeneric Q G) (hX : X ∈ V) (hB : B ∈ V)
    (hf : f ∈ genericExtension V Q.P G) (hfun : ZFSet.IsFunc ZFSet.omega X f)
    (hfB : ∀ n x, ZFSet.pair n x ∈ f → Reads G B n x) :
    ∃ p ∈ G, ∃ D, Table Q p X D ∧ Bounded Q D B ∧
      ∀ s ∈ G, ∀ a, ZFSet.pair s a ∈ D → a ∈ f := by
  obtain ⟨p, hp, D, hD, hs⟩ := exists_table hG hX hf hfun
  have hP := Q.P_mem
  have hle := definable_le Q
  have hDm := hD.mem
  let E s a := ZFSet.pair s a ∈ D ∧ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ X, a = ZFSet.pair n x ∧
    ∃ v ∈ Q.P, ZFSet.pair n (ZFSet.pair v x) ∈ B ∧ Q.Le s v
  let D' := ZFSet.pairSep E Q.P (ZFSet.prod ZFSet.omega X)
  have hD' : D' ∈ V := pairSep_mem (by unfold E; zfdef [hle]) hP (prod_mem omega_mem hX)
  have hi {s n x} : ZFSet.pair s (ZFSet.pair n x) ∈ D' ↔ ZFSet.pair s (ZFSet.pair n x) ∈ D ∧
      ∃ v ∈ Q.P, ZFSet.pair n (ZFSet.pair v x) ∈ B ∧ Q.Le s v := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, hD, n', -, x', -, rfl, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
      exact ⟨hD, h⟩
    · rintro ⟨h, h'⟩
      obtain ⟨h₁, h₂, h₃⟩ := hD.sub _ _ _ h
      exact ZFSet.mem_pairSep.mpr ⟨_, h₁, _, ZFSet.pair_mem_prod.mpr ⟨h₂, h₃⟩, rfl, h,
        n, h₂, x, h₃, rfl, h'⟩
  obtain ⟨q, hq, hqp, hd⟩ := simultaneous_dense (R := fun n t ↦ ∃ x ∈ X, ZFSet.pair t
    (ZFSet.pair n x) ∈ D') hG hp omega_mem (by zfdef) (fun n _ t ⟨x, hx, h⟩ s hs ↦ ⟨x, hx, by
      obtain ⟨h₁, v, hv, hvB, htv⟩ := hi.mp h
      exact hi.mpr ⟨hD.down _ _ _ _ h₁ hs, v, hv, hvB, hs.trans htv⟩⟩) (fun n hn ↦ by
      have hnV : n ∈ V := trans omega_mem hn
      obtain ⟨t, ht, ⟨x, hx, h⟩, -⟩ := hG.meets_definable_denseBelow hp
        (Q := fun t ↦ ∃ x ∈ X, ZFSet.pair t (ZFSet.pair n x) ∈ D) (by zfdef) (fun v _ hv ↦ by
          obtain ⟨t, ht, x, hx⟩ := hD.dense n hn v hv
          exact ⟨t, ht.mem_left, ht, x, (hD.sub _ _ _ hx).2.2, hx⟩)
      obtain ⟨v, hv, hvB⟩ := hfB n x (hs t ht _ h)
      obtain ⟨r, hr, hrt, hrv⟩ := hG.directed ht hv
      exact ⟨r, hr, x, hx, hi.mpr ⟨hD.down _ _ _ _ h hrt, v, hG.subset hv, hvB, hrv⟩⟩)
  refine ⟨q, hq, D', ⟨hD', hX, fun s n x h ↦ hD.sub _ _ _ (hi.mp h).1, fun s t n x h hts ↦ ?_,
    fun s n x y h₁ h₂ ↦ hD.uniq _ _ _ _ (hi.mp h₁).1 (hi.mp h₂).1, fun n hn s hsq ↦ ?_⟩,
      fun s n x h ↦ (hi.mp h).2, fun s hsG a ha ↦ ?_⟩
  · obtain ⟨h₁, v, hv, hvB, h⟩ := hi.mp h
    exact hi.mpr ⟨hD.down _ _ _ _ h₁ hts, v, hv, hvB, hts.trans h⟩
  · obtain ⟨t, ht, x, -, h⟩ := hd n hn s hsq
    exact ⟨t, ht, x, h⟩
  · obtain ⟨_, -, _, -, heq, h, -⟩ := ZFSet.mem_pairSep.mp ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact hs _ hsG _ h

/-- Hitting a name densely below a condition of the generic filter captures the value. -/
theorem HitName.captured (hD : Table Q p X D) (hZ : Z ∈ V) (hG : IsGeneric Q G)
    (hfun : ZFSet.IsFunc ZFSet.omega X f) (hs : ∀ s ∈ G, ∀ a, ZFSet.pair s a ∈ D → a ∈ f)
    (hr : r ∈ G) (h : HitName Q X D r Z n) {x : ZFSet.{u}} (hx : ZFSet.pair n x ∈ f) :
    Reads G Z n x := by
  have hnV : n ∈ V := trans omega_mem (ZFSet.pair_mem_prod.mp (hfun.1 hx)).1
  have hX := hD.set
  have hDm := hD.mem
  have hP := Q.P_mem
  have hle := definable_le Q
  obtain ⟨q, hq, ⟨y, -, hy, v, hv, hvZ, hqv⟩, -⟩ := hG.meets_definable_denseBelow hr
    (Q := DecidesIn Q X D Z n) (by unfold DecidesIn; zfdef [hle]) (fun v hv hvr ↦ h v hv hvr)
  obtain rfl := (isFunction_of_isFunc hfun).2 _ _ _ hx (hs q hq _ hy)
  exact ⟨v, hG.upward hq hv hqv, hvZ⟩

end Definitions

end TopologyByExample.Forcing.ProperPreservation
