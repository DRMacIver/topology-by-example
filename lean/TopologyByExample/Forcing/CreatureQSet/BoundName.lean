/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Class
public import TopologyByExample.Forcing.ProperPreservation.SlalomName
import Mathlib.Data.Set.Card

/-!
# Names for classes of bounds

A class of bounds for the values of functions may depend on a generic filter: for example it may
consist of the functions which grow slowly in comparison with the enumeration of a generic set.
We consider classes given in all generic extensions by a poset, such that each bound has a name
which is forced by some condition to be a bound. Then each relation of a generic extension which is
bounded in the class has a name which is bounded in the class in all generic extensions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing ProperPreservation

/-- A class of bounds in each generic extension by `R`, closed under exponentiation, such that
each bound has a name which is forced by some condition to be a bound. -/
structure BoundName {M : CTM.{u}} (R : ForcingPoset M.carrier) where
  /-- The function is a bound in the extension by the filter. -/
  Bound : Set ZFSet.{u} → (ℕ → ℕ) → Prop
  pow : ∀ {G b}, Bound G b → Bound G fun n ↦ 2 ^ b n
  exists_bound : ∀ {G}, IsGeneric R G → ∃ b, Bound G b
  forced : ∀ {G b}, IsGeneric R G → Bound G b → ∃ φ ∈ M.carrier,
    (∀ n x, Reads G φ (zfNat n) x → x = zfNat (b n)) ∧
      ∃ p ∈ G, ∀ H, IsGeneric R H → p ∈ H →
        ∃ b', Bound H b' ∧ ∀ n, Reads H φ (zfNat n) (zfNat (b' n))

/-- A class of functions of the ground model, as a class of bounds in each extension. -/
@[expose] def BoundName.ofGround {M : CTM.{u}} (R : ForcingPoset M.carrier) (𝓑 : (ℕ → ℕ) → Prop)
    (hm : ∀ b, 𝓑 b → ∃ φ, Width M.carrier b φ) (hp : ∀ b, 𝓑 b → 𝓑 fun n ↦ 2 ^ b n)
    (h0 : ∃ b, 𝓑 b) : BoundName R where
  Bound _ := 𝓑
  pow := hp _
  exists_bound _ := h0
  forced {G b} hG hb := by
    obtain ⟨φ, hφ⟩ := hm b hb
    have hR := R.P_mem
    have h1 := R.one_mem
    let Z := ZFSet.pairSep (fun n a ↦ ∃ x ∈ ZFSet.omega.{u}, a = ZFSet.pair R.one x ∧
      ZFSet.pair n x ∈ φ) ZFSet.omega (ZFSet.prod R.P ZFSet.omega)
    have hφm := hφ.mem
    have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    have hZ : Z ∈ M.carrier := pairSep_mem (by zfdef) hω (prod_mem hR hω)
    have hi {n u x} : ZFSet.pair n (ZFSet.pair u x) ∈ Z ↔
        n ∈ ZFSet.omega ∧ x ∈ ZFSet.omega ∧ u = R.one ∧ ZFSet.pair n x ∈ φ := by
      constructor
      · intro h
        obtain ⟨_, hn, _, -, heq, x', hx', he, h⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨hn, hx', rfl, h⟩
      · rintro ⟨hn, hx, rfl, h⟩
        exact ZFSet.mem_pairSep.mpr ⟨n, hn, _, ZFSet.pair_mem_prod.mpr ⟨R.one_mem_P, hx⟩, rfl,
          x, hx, rfl, h⟩
    refine ⟨Z, hZ, fun n x ⟨u, _, h⟩ ↦ hφ.eq (hi.mp h).2.2.2, _, hG.one_mem, fun H hH _ ↦
      ⟨b, hb, fun n ↦ ⟨_, hH.one_mem, hi.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega _, rfl,
        hφ.val n⟩⟩⟩⟩

variable {M : CTM.{u}} {R : ForcingPoset M.carrier} {𝓑 : BoundName R} {X B F : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A name for a relation with finite sections which is bounded in the class in every generic
extension. -/
structure SmallIn (𝓑 : BoundName R) (X B : ZFSet.{u}) : Prop
    extends Small R X (FinIn M.carrier) B where
  bounds : ∀ {H}, IsGeneric R H → BoundedIn (𝓑.Bound H) (read H X B)

/-- The condition `w` decides a value `a` of `φ`, and `y` is a set of more than `a` values of
`B` below `w`. -/
private def Bad (M : Set ZFSet.{u}) [TransitiveModel M] (R : ForcingPoset M)
    (X B φ w : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ y ∈ TransitiveModel.powersetIn M X,
    (∃ u ∈ R.P, R.Le w u ∧ ZFSet.pair n (ZFSet.pair u a) ∈ φ) ∧
      (∀ x ∈ y, ∃ u ∈ R.P, R.Le w u ∧ ZFSet.pair n (ZFSet.pair u x) ∈ B) ∧
        ¬ HasInjectionIn M y a

private theorem injection_iff {y : ZFSet.{u}} (hy : y ∈ M.carrier) (k : ℕ) :
    HasInjectionIn M.carrier y (zfNat k) ↔ size y ≤ k := by
  rw [hasInjectionIn_iff_size hy (trans omega_mem (zfNat_mem_omega k))
    (size_zfNat k ▸ ENat.natCast_ne_top k), size_zfNat]

/-- Finitely many members of a section are witnessed by a single condition. -/
private theorem exists_common {A : Set ZFSet.{u}} (hA : A.Finite) (hG : IsGeneric R G)
    {n g : ZFSet.{u}} (hg : g ∈ G) (h : ∀ x ∈ A, Reads G B n x) :
    ∃ w ∈ G, R.Le w g ∧ ∀ x ∈ A, ∃ u ∈ R.P, R.Le w u ∧ ZFSet.pair n (ZFSet.pair u x) ∈ B := by
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨g, hg, .refl (hG.subset hg), fun _ h ↦ h.elim⟩
  | @insert a s _ _ ih =>
    obtain ⟨w, hw, hwg, hh⟩ := ih fun x hx ↦ h x (.inr hx)
    obtain ⟨u, hu, hB⟩ := h a (.inl rfl)
    obtain ⟨v, hv, hvw, hvu⟩ := hG.directed hw hu
    refine ⟨v, hv, hvw.trans hwg, fun x hx ↦ ?_⟩
    rcases hx with rfl | hx
    · exact ⟨u, hvu.mem_right, hvu, hB⟩
    · obtain ⟨t, ht, hwt, hB⟩ := hh x hx
      exact ⟨t, ht, hvw.trans hwt, hB⟩

/-- Restrict a name to the conditions below `q`. -/
private theorem exists_below (hX : X ∈ M.carrier) (hB : Small R X (FinIn M.carrier) B)
    {q : ZFSet.{u}} (hq : q ∈ R.P) :
    ∃ B', Small R X (FinIn M.carrier) B' ∧ ∀ n u x, ZFSet.pair n (ZFSet.pair u x) ∈ B' ↔
      R.Le u q ∧ ∃ v ∈ R.P, R.Le u v ∧ ZFSet.pair n (ZFSet.pair v x) ∈ B := by
  have hP := R.P_mem
  have hle := definable_le R
  have hBm := hB.mem
  have hqV : q ∈ M.carrier := trans hP hq
  let E n a := ∃ u ∈ R.P, ∃ x ∈ X, a = ZFSet.pair u x ∧ R.Le u q ∧
    ∃ v ∈ R.P, R.Le u v ∧ ZFSet.pair n (ZFSet.pair v x) ∈ B
  let Z := ZFSet.pairSep E ZFSet.omega (ZFSet.prod R.P X)
  have hZ : Z ∈ M.carrier := pairSep_mem (by unfold E; zfdef [hle]) omega_mem (prod_mem hP hX)
  have hi n u x : ZFSet.pair n (ZFSet.pair u x) ∈ Z ↔
      R.Le u q ∧ ∃ v ∈ R.P, R.Le u v ∧ ZFSet.pair n (ZFSet.pair v x) ∈ B := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, u', -, x', -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · rintro ⟨huq, v, hv, huv, h⟩
      have h' := ZFSet.pair_mem_prod.mp (hB.sub h)
      have hx := (ZFSet.pair_mem_prod.mp h'.2).2
      exact ZFSet.mem_pairSep.mpr ⟨n, h'.1, _, ZFSet.pair_mem_prod.mpr ⟨huq.mem_left, hx⟩, rfl,
        u, huq.mem_left, x, hx, rfl, huq, v, hv, huv, h⟩
  refine ⟨Z, ⟨hZ, fun z hz ↦ ?_, fun n hn v hv ↦ ?_⟩, hi⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · obtain ⟨w, hw, hwv, y, hy, hA, hr⟩ := hB.dec n hn v hv
    refine ⟨w, hw, hwv, y, hy, hA, fun r hr' hrw u _ x hx h hru ↦ ?_⟩
    obtain ⟨-, t, ht, hut, hB⟩ := (hi n u x).mp h
    exact hr r hr' hrw t ht x hx hB (hru.trans hut)

/-- Every relation of the extension bounded in the class has a name which is bounded in the class
in all extensions. -/
theorem exists_smallIn (hX : X ∈ M.carrier) (hG : IsGeneric R G)
    (hF : F ∈ (M.extend _ hG).carrier) (hFX : F ⊆ ZFSet.prod ZFSet.omega X)
    (h : BoundedIn (𝓑.Bound G) F) :
    ∃ B, SmallIn 𝓑 X B ∧ ∀ n x, Reads G B n x ↔ ZFSet.pair n x ∈ F := by
  obtain ⟨b, hb, hFb⟩ := h
  have hfin n : (slice F n).Finite :=
    Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hFb n))
  obtain ⟨B, hB, hBF⟩ := exists_fin hX hG hF hFX hfin
  obtain ⟨φ, hφ, hφG, p, hp, hφH⟩ := 𝓑.forced hG hb
  have hP := R.P_mem
  have hle := definable_le R
  have hBm := hB.mem
  have hY := powersetIn_mem hX
  have hj := definable_hasInjectionIn (V := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hbad : Definable1 M.carrier (Bad M.carrier R X B φ) := by
    unfold Bad
    zfdef [hle, hj]
  obtain ⟨q, hq, hgood, hqp⟩ := hG.meets_definable_denseBelow hp
    (Q := fun v ↦ Bad M.carrier R X B φ v ∨ ∀ w ∈ R.P, R.Le w v → ¬ Bad M.carrier R X B φ w)
    (by zfdef [hle, hbad]) fun v hv _ ↦ by
      by_cases h : ∃ w ∈ R.P, R.Le w v ∧ Bad M.carrier R X B φ w
      · obtain ⟨w, hw, hwv, h⟩ := h
        exact ⟨w, hw, hwv, .inl h⟩
      · exact ⟨v, hv, .refl hv, .inr fun w hw hwv hb ↦ h ⟨w, hw, hwv, hb⟩⟩
  have hgood : ∀ w ∈ R.P, R.Le w q → ¬ Bad M.carrier R X B φ w := by
    refine hgood.resolve_left ?_
    rintro ⟨n, hn, a, -, y, hy, ⟨u, hu, hqu, hua⟩, hyB, hinj⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain rfl := hφG n a ⟨u, hG.upward hq hu hqu, hua⟩
    refine hinj ((injection_iff ((mem_powersetIn hX).mp hy).1 _).mpr
      ((Set.encard_le_encard fun x hx ↦ ?_).trans (hFb n)))
    obtain ⟨u, hu, hqu, h⟩ := hyB x hx
    exact (hBF _ _).mp ⟨u, hG.upward hq hu hqu, h⟩
  obtain ⟨B', hB', hi⟩ := exists_below hX hB (hG.subset hq)
  refine ⟨B', ⟨hB', fun {H} hH ↦ ?_⟩, fun n x ↦ ⟨?_, fun h ↦ ?_⟩⟩
  · by_cases hqH : q ∈ H
    · obtain ⟨b', hb', hval⟩ := hφH H hH (hH.upward hqH hqp.mem_right hqp)
      refine ⟨b', hb', fun n ↦ ?_⟩
      have hfin := hB'.finite hX hH n
      obtain ⟨y, hy, hyS⟩ := slice_mem (V := M.carrier) (T := read H X B')
        hX read_sub hfin
      have hyS' x : x ∈ y ↔ x ∈ slice (read H X B') n := hyS x
      by_contra hlt
      obtain ⟨u, huH, hu⟩ := hval n
      obtain ⟨w₀, hw₀, hw₀u, hw₀q⟩ := hH.directed huH hqH
      obtain ⟨w, hw, hww, hwB⟩ := exists_common (B := B) hfin hH hw₀ (n := zfNat n) fun x hx ↦ by
        obtain ⟨u, hu, h⟩ := (mem_read hB'.sub).mp hx
        obtain ⟨-, v, hv, huv, h⟩ := (hi _ _ _).mp h
        exact ⟨v, hH.upward hu hv huv, h⟩
      refine hgood w (hH.subset hw) (hww.trans hw₀q) ⟨_, zfNat_mem_omega n, _,
        zfNat_mem_omega (b' n), y, hy, ⟨u, hw₀u.mem_right, hww.trans hw₀u, hu⟩, fun x hx ↦
          hwB x ((hyS' x).mp hx), fun h ↦ hlt ?_⟩
      have := (injection_iff ((mem_powersetIn hX).mp hy).1 _).mp h
      exact (Set.encard_le_encard fun x hx ↦ (hyS' x).mpr hx).trans this
    · obtain ⟨b', hb'⟩ := 𝓑.exists_bound hH
      refine ⟨b', hb', fun n ↦ le_of_eq_of_le (Set.encard_eq_zero.mpr
        (Set.eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_)) zero_le⟩
      obtain ⟨u, hu, h⟩ := (mem_read hB'.sub).mp hx
      have huq := ((hi _ _ _).mp h).1
      exact hqH (hH.upward hu huq.mem_right huq)
  · rintro ⟨u, hu, h⟩
    obtain ⟨-, v, hv, huv, h⟩ := (hi _ _ _).mp h
    exact (hBF n x).mp ⟨v, hG.upward hu hv huv, h⟩
  · obtain ⟨v, hv, h⟩ := (hBF n x).mpr h
    obtain ⟨u, hu, huv, huq⟩ := hG.directed hv hq
    exact ⟨u, hu, (hi _ _ _).mpr ⟨huq, v, huv.mem_right, huv, h⟩⟩

end TopologyByExample.Forcing.CreatureQSet
