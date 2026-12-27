/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.LabelFusion
public import TopologyByExample.Forcing.ProperPreservation.Covering.Sizes

/-!
# Names for relations with sections of allowed sizes

Relations of a generic extension whose sections have sizes allowed by a relation `ρ` of the ground
model have names for which this is forced. For a countable elementary submodel there is a single
name which almost contains all these names in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation.Covering

open TransitiveModel PPointLimit PartitionForcing

section Model

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ρ y : ZFSet.{u}}

theorem narrow_of_allows (hy : y ∈ V) {n a : ℕ} (h : Allows ρ n a) (hs : size y ≤ a) :
    Narrow V ρ (zfNat n) y := by
  obtain ⟨b, hab, hb⟩ := h
  refine ⟨_, zfNat_mem_omega b, hb, ?_⟩
  rw [hasInjectionIn_iff_size hy (trans omega_mem (zfNat_mem_omega b))
    (size_zfNat b ▸ ENat.natCast_ne_top b), size_zfNat]
  exact hs.trans (by exact_mod_cast hab)

omit [TransitiveModel V] in
theorem exists_allows_of_narrow {n : ℕ} (h : Narrow V ρ (zfNat n) y) :
    ∃ a : ℕ, Allows ρ n a ∧ size y ≤ a := by
  obtain ⟨a, ha, hρ, hi⟩ := h
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
  exact ⟨a, ⟨a, le_rfl, hρ⟩, (size_le_of_injection hi).trans_eq (size_zfNat a)⟩

theorem narrow_empty {n : ℕ} (h : Allows ρ n 0) : Narrow V ρ (zfNat n) ∅ :=
  narrow_of_allows (empty_mem _) h (le_of_eq_of_le (Set.encard_eq_zero.mpr
    (Set.eq_empty_iff_forall_notMem.mpr ZFSet.notMem_empty)) zero_le)

end Model

variable {M : CTM.{u}} {R : ForcingPoset M.carrier} {X B Z T γ ε ρ δ σ θ N : ZFSet.{u}}
  {G : Set ZFSet.{u}} {A : ZFSet.{u} → ZFSet.{u} → Prop} {c : ℕ → ℕ}

/-- A name with sections of allowed sizes describes a relation with this property. -/
theorem _root_.TopologyByExample.Forcing.ProperPreservation.Small.sized (hρ : ρ ∈ M.carrier)
    (hX : X ∈ M.carrier) (h : Small R X (Narrow M.carrier ρ) Z) (hG : IsGeneric R G) :
    Sized (M.extend _ hG).carrier ρ X (read G X Z) := by
  refine ⟨read_mem hG hX h.mem, read_sub, fun n ↦ ?_⟩
  obtain ⟨y, -, hA, hr⟩ := h.cover hX (definable_narrow hρ) hG (zfNat_mem_omega n)
  obtain ⟨a, ha, hy⟩ := exists_allows_of_narrow hA
  rw [slice_read h.sub]
  exact ⟨a, ha, (Set.encard_le_encard (t := {x | x ∈ y}) fun x hx ↦ hr x hx).trans hy⟩

/-- A set with small sections in the extension is covered by sets of the model. -/
theorem Sized.exists_narrow {W : Set ZFSet.{u}} (hX : X ∈ M.carrier) (hT : Sized W ρ X T) (n : ℕ) :
    ∃ y ∈ TransitiveModel.powersetIn M.carrier X, Narrow M.carrier ρ (zfNat n) y ∧
      ∀ x, ZFSet.pair (zfNat n) x ∈ T → x ∈ y := by
  obtain ⟨a, ha, hTa⟩ := hT.bound n
  obtain ⟨y, hy, h⟩ := slice_mem (V := M.carrier) hX hT.sub (hT.finite n)
  exact ⟨y, hy, narrow_of_allows ((mem_powersetIn hX).mp hy).1 ha
    ((Set.encard_le_encard fun x hx ↦ (h x).mp hx).trans hTa), fun x ↦ (h x).mpr⟩

/-- Every relation of the extension with sections of allowed sizes has a name for which this is
forced. -/
theorem Sized.exists_name (hρ : ρ ∈ M.carrier) (h0 : ∀ n, Allows ρ n 0) (hX : X ∈ M.carrier)
    (hG : IsGeneric R G) (hT : Sized (M.extend _ hG).carrier ρ X T) :
    ∃ Z, Small R X (Narrow M.carrier ρ) Z ∧ ∀ n x, Reads G Z n x ↔ ZFSet.pair n x ∈ T :=
  exists_small hG hX (definable_narrow hρ) (fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact narrow_empty (h0 n)) hT.mem
    hT.sub fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact hT.exists_narrow hX n

/-- A single name contains a given name with sections of sizes allowed by `ρ` and almost contains
all names in a countable submodel with sections of sizes allowed by `σ`. -/
theorem exists_capture (hX : X ∈ M.carrier) (hc : Width M.carrier c ε) (hcg : Grows c)
    (hρ : ρ ∈ M.carrier) (hσ : σ ∈ M.carrier)
    (hσ0 : ∀ n, Allows σ n 0)
    (hγ : ∀ n a b, Allows ρ n a → Allows σ n b → Allows γ n (a + (c n - 1) * b))
    (hm : Model M.carrier θ N) (hZN : Z ∈ N) (hZ : Small R X (Narrow M.carrier ρ) Z) :
    ∃ g, Small R X (Narrow M.carrier γ) g ∧ Z ⊆ g ∧ ∀ T ∈ N, Small R X (Narrow M.carrier σ) T →
      ∃ m : ℕ, ∀ n, m ≤ n → ∀ a, ZFSet.pair (zfNat n) a ∈ T → ZFSet.pair (zfNat n) a ∈ g := by
  have hN := hm.elem.1
  have hZm := hZ.mem
  have hε := hc.mem
  have hs := definable_small (Q := R) hX (definable_narrow hσ)
  let E := ZFSet.sep (Small R X (Narrow M.carrier σ)) N
  have hE : E ∈ M.carrier := sep_mem_of_definable hs hN
  have h0N : ∅ ∈ E := ZFSet.mem_sep.mpr
    ⟨elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hZN⟩, empty_mem _,
      ZFSet.empty_subset _, fun n hn v hv ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        exact ⟨v, hv, .refl hv, ∅, (mem_powersetIn hX).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩,
          narrow_empty (hσ0 n), fun _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
  have hinj : HasInjectionIn M.carrier E ZFSet.omega :=
    hasInjectionIn_trans hE hN omega_mem
    (hasInjectionIn_of_subset hE ZFSet.sep_subset) hm.elem.2.1
  obtain ⟨e, he, hef, hen⟩ := hasSurjectionIn_of_hasInjectionIn hE omega_mem h0N hinj
  let F n x := ZFSet.pair n x ∈ Z ∨ ∃ i ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    ZFSet.pair n a ∈ ε ∧ insert i i ∈ a ∧ ∃ T ∈ E, ZFSet.pair i T ∈ e ∧ ZFSet.pair n x ∈ T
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
  have hEs {T} (hT : T ∈ E) := (ZFSet.mem_sep.mp hT).2
  refine ⟨g, .of_forall hX hg hgs fun G hG n hn ↦ ?_, fun z hz ↦ ?_, fun T hTN hT ↦ ?_⟩
  · suffices h : Sized (M.extend _ hG).carrier γ X (read G X g) by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨y, hy, hA, h⟩ := h.exists_narrow hX n
      exact ⟨y, hy, hA, fun x hx ↦ h x ((mem_read hgs).mpr hx)⟩
    refine ⟨read_mem hG hX hg, read_sub, fun n ↦ ?_⟩
    have hsub : slice (read G X g) n ⊆ slice (read G X Z) n ∪
        ⋃ i ∈ Finset.range (c n - 1), slice (read G X (apply e (zfNat i))) n := fun x hx ↦ by
      obtain ⟨u, hu, h⟩ := (mem_read hgs).mp hx
      obtain ⟨-, -, h | ⟨i, hi, a, -, ha, hia, T, hTE, hT, h⟩⟩ := hi.mp h
      · exact .inl ((mem_read hZ.sub).mpr ⟨u, hu, h⟩)
      · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain rfl := hc.eq ha
        obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hef) hT
        obtain ⟨m, hm, hme⟩ := mem_zfNat_nat_iff.mp hia
        obtain rfl : i + 1 = m := zfNat_injective hme
        exact .inr (Set.mem_biUnion (x := i) (Finset.mem_range.mpr (by omega))
          ((mem_read (hEs hTE).sub).mpr ⟨u, hu, h⟩))
    obtain ⟨a, ha, hZa⟩ := (hZ.sized hρ hX hG).bound n
    obtain ⟨b, hb, hK⟩ := exists_biUnion_le (P := Allows σ n) ⟨0, hσ0 n⟩ (Finset.range (c n - 1))
      (fun i ↦ slice (read G X (apply e (zfNat i))) n) fun i _ ↦
        ((hEs (apply_mem_codomain hef (zfNat_mem_omega i))).sized hσ hX hG).bound n
    refine ⟨_, hγ n a b ha hb, (Set.encard_le_encard hsub).trans ((Set.encard_union_le _ _).trans
      ((add_le_add hZa hK).trans (le_of_eq ?_)))⟩
    rw [Finset.card_range]
    norm_cast
  · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hZ.sub hz)
    exact hi.mpr ⟨hn, hx, .inl hz⟩
  · have hTE : T ∈ E := ZFSet.mem_sep.mpr ⟨hTN, hT⟩
    obtain ⟨i, hiω, hiT⟩ := hen T hTE
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hiω
    obtain ⟨m, hm⟩ := hcg (i+2)
    refine ⟨m, fun n hn x hx ↦ hi.mpr ⟨zfNat_mem_omega n, (ZFSet.pair_mem_prod.mp (hT.sub hx)).2,
      .inr ⟨_, hiω, _, zfNat_mem_omega _, hc.val n, ?_, T, hTE, hiT, hx⟩⟩⟩
    exact mem_zfNat_nat_iff.mpr ⟨i+1, hm n hn, rfl⟩

end TopologyByExample.Forcing.ProperPreservation.Covering
