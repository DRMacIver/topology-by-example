/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MillerModels.UltraLocalize
public import TopologyByExample.Forcing.PPoint.Basic
public import TopologyByExample.Forcing.ProperPreservation.HitName
import TopologyByExample.Forcing.Proper.CountableWitnesses
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Names for slaloms which are narrow on a member of an ultrafilter

For a poset in a countable transitive model and an ultrafilter of the model we consider names for
relations whose sections are forced to be as small as a given width allows, for all numbers in
some member of the ultrafilter. If the ultrafilter is a P-point, a single name of larger width
almost contains all those in a countable submodel.

The proofs adapt those for slaloms in `TopologyByExample.Forcing.ProperPreservation.SlalomName`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UltraLaver

open TransitiveModel PPointLimit PartitionForcing ProperPreservation

/-- If `n` is in `A`, then `y` has at most as many elements as the width `ρ` allows at `n`. -/
@[expose] def NarrowOn (V : Set ZFSet.{u}) (A ρ n y : ZFSet.{u}) : Prop :=
  n ∈ A → Narrow V ρ n y

/-- It is forced that the sections of the relation described by `Z` are narrow on a member
of `U`. -/
@[expose] def SmallMod {V : Set ZFSet.{u}} [TransitiveModel V] (U : ZFSet.{u}) (Q : ForcingPoset V)
    (X ρ Z : ZFSet.{u}) : Prop :=
  ∃ A ∈ U, Small Q X (NarrowOn V A ρ) Z

/-- A name whose sections are narrow on a member of `U` and whose entries lie under `B`. -/
@[expose] def NamedMod {V : Set ZFSet.{u}} [TransitiveModel V] (U : ZFSet.{u}) (R : ForcingPoset V)
    (X ρ B Z : ZFSet.{u}) : Prop :=
  SmallMod U R X ρ Z ∧ Under R X B Z

section

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R : ForcingPoset V}
  {U X Z B T A ρ σ : ZFSet.{u}} {G : Set ZFSet.{u}} {c : ℕ → ℕ}

theorem definable3_narrowOn (hρ : ρ ∈ V) : Definable3 V fun A n y ↦ NarrowOn V A ρ n y := by
  have h := definable_narrow hρ
  unfold NarrowOn
  zfdef [h]

theorem definable_narrowOn (hA : A ∈ V) (hρ : ρ ∈ V) : Definable2 V (NarrowOn V A ρ) := by
  have h := definable_narrow hρ
  unfold NarrowOn
  zfdef [h]

theorem definable2_smallOn (hX : X ∈ V) (hρ : ρ ∈ V) :
    Definable2 V fun A Z ↦ Small R X (NarrowOn V A ρ) Z := by
  have hP := R.P_mem
  have hle := definable_le R
  have hY := powersetIn_mem hX
  have hA := definable3_narrowOn (V := V) hρ
  have hW : ZFSet.prod ZFSet.omega (ZFSet.prod R.P X) ∈ V := prod_mem omega_mem (prod_mem hP hX)
  have hd : Definable2 V fun A Z ↦ Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod R.P X) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ R.P, ∃ w ∈ R.P, R.Le w v ∧
      ∃ y ∈ TransitiveModel.powersetIn V X, NarrowOn V A ρ n y ∧ ∀ r ∈ R.P, R.Le r w →
        ∀ u ∈ R.P, ∀ x ∈ X, ZFSet.pair n (ZFSet.pair u x) ∈ Z → R.Le r u → x ∈ y := by
    zfdef [hA, hle]
  exact hd.of_iff fun η hη ↦ ⟨fun h ↦ ⟨hη 1, h.1, h.2⟩, fun h ↦ ⟨h.sub, h.dec⟩⟩

theorem definable_smallMod (hU : U ∈ V) (hX : X ∈ V) (hρ : ρ ∈ V) :
    Definable1 V (SmallMod U R X ρ) := by
  have h := definable2_smallOn (R := R) hX hρ
  unfold SmallMod
  zfdef [h]

theorem definable_namedMod (hU : U ∈ V) (hX : X ∈ V) (hρ : ρ ∈ V) (hB : B ∈ V) :
    Definable1 V (NamedMod U R X ρ B) := by
  have hs := definable_smallMod (R := R) hU hX hρ
  have hu := definable_under (Q := R) hX hB
  unfold NamedMod
  zfdef [hs, hu]

theorem SmallMod.mem (h : SmallMod U R X ρ Z) : Z ∈ V := let ⟨_, _, h⟩ := h; h.mem

theorem SmallMod.sub (h : SmallMod U R X ρ Z) :
    Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod R.P X) := let ⟨_, _, h⟩ := h; h.sub

theorem SmallMod.mem_names (hX : X ∈ V) (h : SmallMod U R X ρ Z) : Z ∈ names R X :=
  let ⟨_, _, h⟩ := h; h.mem_names hX

/-- The part of a name lying under `B`. -/
theorem exists_namedMod (h : SmallMod U R X ρ Z) (hX : X ∈ V) (hB : B ∈ V)
    (hG : IsGeneric R G) :
    ∃ Z', NamedMod U R X ρ B Z' ∧ ∀ n x, Reads G Z n x → Reads G B n x → Reads G Z' n x := by
  obtain ⟨A, hA, h⟩ := h
  obtain ⟨Z', ⟨hZ', hu⟩, h⟩ := h.exists_under hX hB hG
  exact ⟨Z', ⟨⟨A, hA, hZ'⟩, hu⟩, h⟩

/-- Use one name where the width is above `j` and the other elsewhere. -/
theorem NamedMod.mixture {j Z₁ Z₂ ε : ZFSet.{u}} (hU : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U) (hX : X ∈ V)
    (hε : ε ∈ V) (hj : j ∈ V) (h₁ : NamedMod U R X ρ B Z₁) (h₂ : NamedMod U R X ρ B Z₂) :
    ∃ Z, NamedMod U R X ρ B Z ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ a,
      (Thr ε j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₁)) ∧
      (¬ Thr ε j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₂)) := by
  obtain ⟨⟨A₁, hA₁, hn₁⟩, hu₁⟩ := h₁
  obtain ⟨⟨A₂, hA₂, hn₂⟩, hu₂⟩ := h₂
  obtain ⟨Z, hZ, key⟩ := (hn₁.imp (A' := NarrowOn V (A₁ ∩ A₂) ρ)
    fun _ _ _ _ h hn ↦ h (ZFSet.mem_inter.mp hn).1).mixture hX hε hj
      (hn₂.imp fun _ _ _ _ h hn ↦ h (ZFSet.mem_inter.mp hn).2)
  exact ⟨Z, ⟨⟨_, hU _ hA₁ _ hA₂, hZ⟩, hu₁.mixture hu₂ key⟩, key⟩

end

section Names

variable {M : CTM.{u}} {R : ForcingPoset M.carrier} {U A X Z T ρ σ θ N g : ZFSet.{u}} {c : ℕ → ℕ}
  {G : Set ZFSet.{u}}

/-- Names for narrow relations describe relations which are small on a member of `U`. -/
theorem SmallMod.slim (hU : U ∈ M.carrier) (hc : Width M.carrier c ρ) (hX : X ∈ M.carrier)
    (h : SmallMod U R X ρ Z) (hG : IsGeneric R G) :
    SlimMod U (M.extend _ hG).carrier X c (read G X Z) := by
  obtain ⟨A, hA, h⟩ := h
  refine ⟨read_mem hG hX h.mem, read_sub, A, hA, fun n hn ↦ ?_⟩
  obtain ⟨y, hy, hA, hr⟩ := h.cover hX (definable_narrowOn (trans hU hA) hc.mem) hG
    (zfNat_mem_omega n)
  rw [slice_read h.sub]
  exact (Set.encard_le_encard (t := {x | x ∈ y}) fun x hx ↦ hr x hx).trans
    ((narrow_iff hc ((mem_powersetIn hX).mp hy).1 n).mp (hA hn))

/-- Every relation of the generic extension which is small on a member of `U` has a name. -/
theorem exists_slimMod (hU : U ∈ M.carrier) (hc : Width M.carrier c ρ) (hX : X ∈ M.carrier)
    (hG : IsGeneric R G) (hT : SlimMod U (M.extend _ hG).carrier X c T) :
    ∃ Z, SmallMod U R X ρ Z ∧ ∀ n x, Reads G Z n x ↔ ZFSet.pair n x ∈ T := by
  obtain ⟨A, hA, hb⟩ := hT.bound
  obtain ⟨Z, hZ, h⟩ := exists_small hG hX (definable_narrowOn (trans hU hA) hc.mem)
    (fun n hn _ ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine (narrow_iff hc (empty_mem _) n).mpr (le_of_eq_of_le ?_ zero_le)
      exact Set.encard_eq_zero.mpr (Set.eq_empty_iff_forall_notMem.mpr ZFSet.notMem_empty))
    hT.mem hT.sub fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      by_cases hnA : zfNat n ∈ A
      · obtain ⟨y, hy, h⟩ := slice_mem (V := M.carrier) hX hT.sub
          (Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hb n hnA)))
        exact ⟨y, hy, fun _ ↦ (narrow_iff hc ((mem_powersetIn hX).mp hy).1 n).mpr
          ((Set.encard_le_encard fun x hx ↦ (h x).mp hx).trans (hb n hnA)), fun x ↦ (h x).mpr⟩
      · exact ⟨X, (mem_powersetIn hX).mpr ⟨hX, fun _ h ↦ h⟩, fun h ↦ (hnA h).elim,
          fun x hx ↦ (ZFSet.pair_mem_prod.mp (hT.sub hx)).2⟩
  exact ⟨Z, ⟨A, hA, hZ⟩, h⟩

/-- A set of triples is a name for a narrow relation if it describes one in every generic
extension. -/
theorem small_of_bound_on (hc : Width M.carrier c ρ) (hX : X ∈ M.carrier)
    (hZ : Z ∈ M.carrier) (hs : Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod R.P X))
    (h : ∀ G, IsGeneric R G → ∀ n, zfNat n ∈ A → (slice (read G X Z) n).encard ≤ c n) :
    Small R X (NarrowOn M.carrier A ρ) Z :=
  .of_forall hX hZ hs fun G hG n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    by_cases hnA : zfNat n ∈ A
    · obtain ⟨y, hy, hyr⟩ := slice_mem (V := M.carrier) (T := read G X Z) hX read_sub
        (Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (h G hG n hnA)))
      exact ⟨y, hy, fun _ ↦ (narrow_iff hc ((mem_powersetIn hX).mp hy).1 n).mpr
        ((Set.encard_le_encard fun x hx ↦ (hyr x).mp hx).trans (h G hG n hnA)),
        fun x hx ↦ (hyr x).mpr ((mem_read hs).mpr hx)⟩
    · exact ⟨X, (mem_powersetIn hX).mpr ⟨hX, fun _ h ↦ h⟩, fun h ↦ (hnA h).elim, fun x ⟨_, _, h⟩ ↦
        (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hs h)).2).2⟩

/-- Names for narrow relations may be regarded as names of larger width. -/
theorem SmallMod.mono {d : ℕ → ℕ} (hc : Width M.carrier c ρ)
    (hd : Width M.carrier d σ) (hcd : ∀ n, c n ≤ d n) (hX : X ∈ M.carrier)
    (h : SmallMod U R X ρ Z) : SmallMod U R X σ Z := by
  obtain ⟨A, hA, h⟩ := h
  refine ⟨A, hA, h.imp fun n hn y hy hAy hnA ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hyV := ((mem_powersetIn hX).mp hy).1
  exact (narrow_iff hd hyV n).mpr
    (((narrow_iff hc hyV n).mp (hAy hnA)).trans (by exact_mod_cast hcd n))

/-- The name `g` almost contains every name in `N` for a relation of width `σ` modulo `U`. -/
@[expose] def CapturesMod (U : ZFSet.{u}) (R : ForcingPoset M.carrier) (N X σ g : ZFSet.{u}) :
    Prop :=
  ∀ T ∈ N, SmallMod U R X σ T → ∃ m : ℕ, ∀ n, m ≤ n → ∀ a,
    ZFSet.pair (zfNat n) a ∈ T → ZFSet.pair (zfNat n) a ∈ g

/-- For a P-point, a single name of width `c ^ 4` contains a given one of width `c` and almost
contains all those of width `c ^ 3` in a countable submodel. -/
theorem exists_capturesMod (hu : IsPPointIn M.carrier U) {ζ : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hc : Width M.carrier c ρ)
    (hσ : Width M.carrier (fun n ↦ c n * c n * c n) σ)
    (hζ : Width M.carrier (fun n ↦ c n * c n * c n * c n) ζ) (hcg : Grows c)
    (h1 : ∀ n, 1 ≤ c n) (hm : Model M.carrier θ N) (hZN : Z ∈ N)
    (hZ : SmallMod U R X ρ Z) :
    ∃ g, SmallMod U R X ζ g ∧ Z ⊆ g ∧ CapturesMod U R N X σ g := by
  have hU := hu.mem
  have hN := hm.elem.1
  have hZm := hZ.mem
  have hρ := hc.mem
  have hs := definable_smallMod (R := R) hU hX hσ.mem
  let E := ZFSet.sep (SmallMod U R X σ) N
  have hE : E ∈ M.carrier := sep_mem_of_definable hs hN
  have hZE : Z ∈ E :=
    ZFSet.mem_sep.mpr ⟨hZN, hZ.mono hc hσ (fun n ↦ by nlinarith [h1 n]) hX⟩
  have hinj : HasInjectionIn M.carrier E ZFSet.omega :=
    hasInjectionIn_trans hE hN omega_mem
    (hasInjectionIn_of_subset hE ZFSet.sep_subset) hm.elem.2.1
  obtain ⟨e, he, hef, hen⟩ := hasSurjectionIn_of_hasInjectionIn hE omega_mem hZE hinj
  have hEs {T} (hT : T ∈ E) := (ZFSet.mem_sep.mp hT).2
  -- choose sets on which the names are narrow
  obtain ⟨b, hb, hbf, hbs⟩ := exists_selector_of_definable hE hU
    (P := fun T A ↦ Small R X (NarrowOn M.carrier A σ) T) (by
      have h := definable2_smallOn (R := R) hX hσ.mem
      zfdef [h]) fun T hT ↦ hEs hT
  have hdom := dom_eq_of_isFunc hbf
  have hran : ran b ⊆ U := fun a ha ↦ by
    obtain ⟨k, hk⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hbf.1 hk)).2
  obtain ⟨A₀, hA₀, hAb⟩ := hu.pseudo (ran_mem hb) hran
    (countable_ran_of_isFunction hb (isFunction_of_isFunc hbf) (hdom.symm ▸ hinj))
  obtain ⟨A₁, hA₁, hZA⟩ := hZ
  have hAU := hu.inter hA₀ hA₁
  have hAm := hu.mem_model hAU
  let F n x := n ∉ A₀ ∩ A₁ ∨ ZFSet.pair n x ∈ Z ∨ ∃ i ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    ZFSet.pair n a ∈ ρ ∧ insert i i ∈ a ∧ ∃ T ∈ E, ZFSet.pair i T ∈ e ∧
      (∃ B ∈ U, ZFSet.pair T B ∈ b ∧ n ∈ B) ∧ ZFSet.pair n x ∈ T
  let g := ZFSet.pairSep F ZFSet.omega (ZFSet.prod R.P X)
  have hg : g ∈ M.carrier := pairSep_mem (by unfold F; zfdef) omega_mem (prod_mem R.P_mem hX)
  have hi {n x} : ZFSet.pair n x ∈ g ↔ n ∈ ZFSet.omega ∧ x ∈ ZFSet.prod R.P X ∧ F n x := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  have hgs : g ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod R.P X) := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  refine ⟨g, ⟨_, hAU, small_of_bound_on hζ hX hg hgs fun G hG n hnA ↦ ?_⟩, fun z hz ↦ ?_,
    fun T hTN hT ↦ ?_⟩
  · let K (i : ℕ) : Prop := ∃ B ∈ U, ZFSet.pair (apply e (zfNat i)) B ∈ b ∧ zfNat n ∈ B
    classical
    have hsub : slice (read G X g) n ⊆ slice (read G X Z) n ∪
        ⋃ i ∈ (Finset.range (c n - 1)).filter K,
          slice (read G X (apply e (zfNat i))) n := fun x hx ↦ by
      obtain ⟨u, hu, h⟩ := (mem_read hgs).mp hx
      obtain ⟨-, -, h | h | ⟨i, hi, a, -, ha, hia, T, hTE, hT, hB, h⟩⟩ := hi.mp h
      · exact (h hnA).elim
      · exact .inl ((mem_read hZA.sub).mpr ⟨u, hu, h⟩)
      · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain rfl := hc.eq ha
        obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hef) hT
        obtain ⟨m, hm, hme⟩ := mem_zfNat_nat_iff.mp hia
        obtain rfl : i + 1 = m := zfNat_injective hme
        exact .inr (Set.mem_biUnion (x := i) (Finset.mem_coe.mpr (Finset.mem_filter.mpr
          ⟨Finset.mem_range.mpr (by omega), hB⟩)) ((mem_read (hEs hTE).sub).mpr ⟨u, hu, h⟩))
    have hZn : (slice (read G X Z) n).encard ≤ c n := by
      obtain ⟨y, hy, hAy, hr⟩ := hZA.cover hX (definable_narrowOn (hu.mem_model hA₁) hρ) hG
        (zfNat_mem_omega n)
      rw [slice_read hZA.sub]
      exact (Set.encard_le_encard (t := {x | x ∈ y}) fun x hx ↦ hr x hx).trans
        ((narrow_iff hc ((mem_powersetIn hX).mp hy).1 n).mp (hAy (ZFSet.mem_inter.mp hnA).2))
    have hTn (i : ℕ) (hi : i ∈ (Finset.range (c n - 1)).filter K) :
        (slice (read G X (apply e (zfNat i))) n).encard ≤ (c n * c n * c n : ℕ) := by
      obtain ⟨-, B, hB, hTB, hnB⟩ := Finset.mem_filter.mp hi
      have hT := hbs _ (apply_mem_codomain hef (zfNat_mem_omega i))
      rw [apply_eq_of_mem (isFunction_of_isFunc hbf) hTB] at hT
      obtain ⟨y, hy, hAy, hr⟩ := hT.cover hX (definable_narrowOn (hu.mem_model hB) hσ.mem) hG
        (zfNat_mem_omega n)
      rw [slice_read hT.sub]
      exact (Set.encard_le_encard (t := {x | x ∈ y}) fun x hx ↦ hr x hx).trans
        ((narrow_iff hσ ((mem_powersetIn hX).mp hy).1 n).mp (hAy hnB))
    have hcard : (((Finset.range (c n - 1)).filter K).card : ℕ∞) ≤ (c n - 1 : ℕ) := by
      exact_mod_cast (Finset.card_filter_le _ _).trans_eq (Finset.card_range _)
    refine (Set.encard_le_encard hsub).trans ((Set.encard_union_le _ _).trans
      ((add_le_add hZn ((encard_biUnion_le _ _ hTn).trans (mul_le_mul_left hcard _))).trans ?_))
    norm_cast
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' (h1 n)
    rw [hm, Nat.add_sub_cancel]
    nlinarith [Nat.zero_le m, Nat.zero_le (m*m), Nat.zero_le (m*m*m)]
  · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hZA.sub hz)
    exact hi.mpr ⟨hn, hx, .inr (.inl hz)⟩
  · have hTE : T ∈ E := ZFSet.mem_sep.mpr ⟨hTN, hT⟩
    obtain ⟨i, hiω, hiT⟩ := hen T hTE
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hiω
    obtain ⟨m, hm⟩ := hcg (i+2)
    have hTb := pair_apply_mem (isFunction_of_isFunc hbf) (hdom.symm ▸ hTE)
    obtain ⟨k, hk, hAk⟩ := hAb _ (mem_ran.mpr ⟨_, hTb⟩)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    refine ⟨max m (k+1), fun n hn x hx ↦ hi.mpr ⟨zfNat_mem_omega n,
      (ZFSet.pair_mem_prod.mp (hT.sub hx)).2, or_iff_not_imp_left.mpr fun hnA ↦
      .inr ⟨_, hiω, _, zfNat_mem_omega _, hc.val n, ?_, T, hTE, hiT,
        ⟨_, apply_mem_codomain hbf hTE, hTb, ?_⟩, hx⟩⟩⟩
    · exact mem_zfNat_nat_iff.mpr ⟨i+1, hm n ((le_max_left _ _).trans hn), rfl⟩
    · exact hAk _ (ZFSet.mem_inter.mp (not_not.mp hnA)).1
        (zfNat_mem_iff.mpr ((le_max_right _ _).trans hn))

end Names

end TopologyByExample.Forcing.UltraLaver
