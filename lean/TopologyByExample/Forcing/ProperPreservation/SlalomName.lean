/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.PPoint.LimitDense

/-!
# Names for relations with small sections

A relation between natural numbers and members of a set `X` in a generic extension is described by
a set of triples in the ground model, each consisting of a number, a condition and a member of
`X`. We consider those sets of triples for which it is forced that every section has a small cover
in the ground model, and show that each relation of the extension whose sections have small covers
is described in this way. In particular every slalom of the extension has a name which is forced
to be a slalom.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing

/-- The set of triples `Z` puts `x` into the section at `n`, as seen from the filter `G`. -/
@[expose] def Reads (G : Set ZFSet.{u}) (Z n x : ZFSet.{u}) : Prop :=
  ∃ u ∈ G, ZFSet.pair n (ZFSet.pair u x) ∈ Z

/-- The relation described by a set of triples and a filter. -/
@[expose] noncomputable def read (G : Set ZFSet.{u}) (X Z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (Reads G Z) ZFSet.omega X

/-- It is forced that every section of the relation described by `Z` has a cover in the ground
model with the property `A`. -/
structure Small {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (X : ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → Prop) (Z : ZFSet.{u}) : Prop where
  mem : Z ∈ V
  sub : Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod Q.P X)
  dec : ∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ Q.P, ∃ w ∈ Q.P, Q.Le w v ∧
    ∃ y ∈ TransitiveModel.powersetIn V X, A n y ∧ ∀ r ∈ Q.P, Q.Le r w → ∀ u ∈ Q.P, ∀ x ∈ X,
      ZFSet.pair n (ZFSet.pair u x) ∈ Z → Q.Le r u → x ∈ y

/-- The names for relations between natural numbers and members of `X`. -/
@[expose] noncomputable def names {V : Set ZFSet.{u}} [TransitiveModel V] (R : ForcingPoset V)
    (X : ZFSet.{u}) : ZFSet.{u} :=
  TransitiveModel.powersetIn V (ZFSet.prod ZFSet.omega (ZFSet.prod R.P X))

section

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {X Z n x : ZFSet.{u}}
  {A : ZFSet.{u} → ZFSet.{u} → Prop} {G : Set ZFSet.{u}}

theorem definable_small (hX : X ∈ V) (hA : Definable2 V A) : Definable1 V (Small Q X A) := by
  have hP := Q.P_mem
  have hle := definable_le Q
  have hY := powersetIn_mem hX
  have hW : ZFSet.prod ZFSet.omega (ZFSet.prod Q.P X) ∈ V := prod_mem omega_mem (prod_mem hP hX)
  have hd : Definable1 V fun Z ↦ Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod Q.P X) ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ Q.P, ∃ w ∈ Q.P, Q.Le w v ∧
      ∃ y ∈ TransitiveModel.powersetIn V X, A n y ∧ ∀ r ∈ Q.P, Q.Le r w → ∀ u ∈ Q.P, ∀ x ∈ X,
        ZFSet.pair n (ZFSet.pair u x) ∈ Z → Q.Le r u → x ∈ y := by
    zfdef [hA, hle]
  exact hd.of_iff fun ρ hρ ↦ ⟨fun h ↦ ⟨hρ 0, h.1, h.2⟩, fun h ↦ ⟨h.sub, h.dec⟩⟩

/-- Names for relations with small sections, for a weaker notion of smallness. -/
theorem Small.imp {A' : ZFSet.{u} → ZFSet.{u} → Prop} (h : Small Q X A Z)
    (hA : ∀ n ∈ ZFSet.omega, ∀ y ∈ TransitiveModel.powersetIn V X, A n y → A' n y) :
    Small Q X A' Z :=
  ⟨h.mem, h.sub, fun n hn v hv ↦
    let ⟨w, hw, hwv, y, hy, hAy, h⟩ := h.dec n hn v hv
    ⟨w, hw, hwv, y, hy, hA n hn y hy hAy, h⟩⟩

/-- The set of names belongs to the model. -/
theorem names_mem (hX : X ∈ V) : names Q X ∈ V :=
  powersetIn_mem (prod_mem omega_mem (prod_mem Q.P_mem hX))

/-- A name for a relation with small sections is a name. -/
theorem Small.mem_names (hX : X ∈ V) (h : Small Q X A Z) : Z ∈ names Q X :=
  (mem_powersetIn (prod_mem omega_mem (prod_mem Q.P_mem hX))).mpr ⟨h.mem, h.sub⟩

/-- Use one name where the width is above `j` and the other elsewhere. -/
theorem Small.mixture {ε j Z₁ Z₂ : ZFSet.{u}}
    (hX : X ∈ V) (hε : ε ∈ V) (hj : j ∈ V) (h₁ : Small Q X A Z₁)
    (h₂ : Small Q X A Z₂) :
    ∃ Z, Small Q X A Z ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ a,
      (Thr ε j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₁)) ∧
      (¬ Thr ε j n → (ZFSet.pair n a ∈ Z ↔ ZFSet.pair n a ∈ Z₂)) := by
  obtain ⟨Z, hZ, hs, key⟩ := exists_mixture_of_subset
    (prod_mem Q.P_mem hX) hε hj h₁.mem h₂.mem h₁.sub h₂.sub
  refine ⟨Z, ⟨hZ, hs, fun n hn v hv ↦ ?_⟩, key⟩
  by_cases h : Thr ε j n
  · obtain ⟨w, hw, hwv, y, hy, hA, hr⟩ := h₁.dec n hn v hv
    exact ⟨w, hw, hwv, y, hy, hA, fun r hr' hrw u hu x hx hZ ↦
      hr r hr' hrw u hu x hx (((key n hn _).1 h).mp hZ)⟩
  · obtain ⟨w, hw, hwv, y, hy, hA, hr⟩ := h₂.dec n hn v hv
    exact ⟨w, hw, hwv, y, hy, hA, fun r hr' hrw u hu x hx hZ ↦
      hr r hr' hrw u hu x hx (((key n hn _).2 h).mp hZ)⟩

theorem mem_read (hs : Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod Q.P X)) :
    ZFSet.pair n x ∈ read G X Z ↔ Reads G Z n x := by
  constructor
  · intro h
    obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact h
  · rintro ⟨u, hu, h⟩
    obtain ⟨hn, hx⟩ := ZFSet.pair_mem_prod.mp (hs h)
    exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, (ZFSet.pair_mem_prod.mp hx).2, rfl, u, hu, h⟩

theorem read_sub : read G X Z ⊆ ZFSet.prod ZFSet.omega X := fun z hz ↦ by
  obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩

theorem slice_read (hs : Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod Q.P X)) (n : ℕ) :
    slice (read G X Z) n = {x | Reads G Z (zfNat n) x} :=
  Set.ext fun _ ↦ mem_read hs

/-- In a generic extension the sections have small covers. -/
theorem Small.cover (h : Small Q X A Z) (hX : X ∈ V) (hA : Definable2 V A) (hG : IsGeneric Q G)
    (hn : n ∈ ZFSet.omega) :
    ∃ y ∈ TransitiveModel.powersetIn V X, A n y ∧ ∀ x, Reads G Z n x → x ∈ y := by
  have hP := Q.P_mem
  have hle := definable_le Q
  have hY := powersetIn_mem hX
  have hZ := h.mem
  have hnV : n ∈ V := trans omega_mem hn
  obtain ⟨w, hw, ⟨y, hy, hAy, hr⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun w ↦ ∃ y ∈ TransitiveModel.powersetIn V X, A n y ∧ ∀ r ∈ Q.P, Q.Le r w →
      ∀ u ∈ Q.P, ∀ x ∈ X, ZFSet.pair n (ZFSet.pair u x) ∈ Z → Q.Le r u → x ∈ y)
    (by zfdef [hA, hle]) (fun v hv _ ↦ by
      obtain ⟨w, hw, hwv, h⟩ := h.dec n hn v hv
      exact ⟨w, hw, hwv, h⟩)
  refine ⟨y, hy, hAy, fun x ⟨u, hu, hx⟩ ↦ ?_⟩
  obtain ⟨r, hr', hrw, hru⟩ := hG.directed hw hu
  exact hr r (hG.subset hr') hrw u (hG.subset hu) x
    (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (h.sub hx)).2).2 hx hru

/-- A relation of a generic extension whose sections have small covers has a name for which this
is forced. -/
theorem exists_small (hG : IsGeneric Q G) (hX : X ∈ V) (hA : Definable2 V A)
    (h0 : ∀ n ∈ ZFSet.omega, A n ∅) {T : ZFSet.{u}} (hT : T ∈ genericExtension V Q.P G)
    (hTs : T ⊆ ZFSet.prod ZFSet.omega X)
    (hc : ∀ n ∈ ZFSet.omega, ∃ y ∈ TransitiveModel.powersetIn V X, A n y ∧
      ∀ x, ZFSet.pair n x ∈ T → x ∈ y) :
    ∃ Z, Small Q X A Z ∧ ∀ n x, Reads G Z n x ↔ ZFSet.pair n x ∈ T := by
  obtain ⟨τ, hτ, hτn, rfl⟩ := hT
  have h1 := Q.one_mem
  have hP := Q.P_mem
  have hchk {a} (ha : a ∈ V) := check_mem h1 ha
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
  have htruth {n x} (hn : n ∈ ZFSet.omega.{u}) (hx : x ∈ X) :
      ZFSet.pair n x ∈ val G τ ↔ ∃ t ∈ G, F t n x := by
    have h := truth_mem hG (hchk (TransitiveModel.pair_mem (trans omega_mem hn) (trans hX hx))) hτ
      (isName_check Q.one_mem_P _) hτn
    rwa [val_check hG.one_mem] at h
  have hle := definable_le Q
  have hY := powersetIn_mem hX
  obtain ⟨g, hg, -, hgd⟩ := simultaneous_dense hG hG.one_mem omega_mem
    (R := fun n t ↦ ∃ y ∈ TransitiveModel.powersetIn V X, A n y ∧ ∀ r ∈ Q.P, Q.Le r t →
      ∀ x ∈ X, F r n x → x ∈ y) (by zfdef [hA, hF, hle])
    (fun _ _ _ ⟨y, hy, hAy, h⟩ _ hs ↦ ⟨y, hy, hAy, fun r hr hrs ↦ h r hr (hrs.trans hs)⟩)
    (fun n hn ↦ by
      obtain ⟨y, hy, hAy, hyT⟩ := hc n hn
      have hnV : n ∈ V := trans omega_mem hn
      have hyV : y ∈ V := trans hY hy
      obtain ⟨t, ht, h | ⟨x, hx, hxy, hF'⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
        (Q := fun t ↦ (∀ r ∈ Q.P, Q.Le r t → ∀ x ∈ X, F r n x → x ∈ y) ∨
          ∃ x ∈ X, x ∉ y ∧ F t n x) (by zfdef [hF, hle]) (fun v hv _ ↦ by
          by_cases h : ∀ r ∈ Q.P, Q.Le r v → ∀ x ∈ X, F r n x → x ∈ y
          · exact ⟨v, hv, .refl hv, .inl h⟩
          · push Not at h
            obtain ⟨r, hr, hrv, x, hx, hF, hxy⟩ := h
            exact ⟨r, hr, hrv, .inr ⟨x, hx, hxy, hF⟩⟩)
      · exact ⟨t, ht, y, hy, hAy, h⟩
      · exact (hxy (hyT x ((htruth hn hx).mpr ⟨t, ht, hF'⟩))).elim)
  have hgV : g ∈ V := trans hP (hG.subset hg)
  let R n a := ∃ r ∈ Q.P, ∃ x ∈ X, a = ZFSet.pair r x ∧ Q.Le r g ∧ F r n x
  let Z := ZFSet.pairSep R ZFSet.omega (ZFSet.prod Q.P X)
  have hZ : Z ∈ V := pairSep_mem (by unfold R; zfdef [hF, hle]) omega_mem (prod_mem hP hX)
  have hi {n r x} : ZFSet.pair n (ZFSet.pair r x) ∈ Z ↔
      n ∈ ZFSet.omega ∧ x ∈ X ∧ Q.Le r g ∧ F r n x := by
    constructor
    · intro h
      obtain ⟨_, hn, _, -, heq, r', hr, x', hx, rfl, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
      exact ⟨hn, hx, h⟩
    · rintro ⟨hn, hx, hrg, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, ZFSet.pair_mem_prod.mpr ⟨hrg.mem_left, hx⟩, rfl,
        r, hrg.mem_left, x, hx, rfl, hrg, h⟩
  refine ⟨Z, ⟨hZ, fun z hz ↦ ?_, fun n hn v hv ↦ ?_⟩, fun n x ↦ ⟨?_, fun h ↦ ?_⟩⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · by_cases h : ∃ t, Q.Le t v ∧ Q.Le t g
    · obtain ⟨t, htv, htg⟩ := h
      obtain ⟨w, hw, y, hy, hAy, h⟩ := hgd n hn t htg
      exact ⟨w, hw.mem_left, hw.trans htv, y, hy, hAy, fun r hr hrw u _ x hx hxZ hru ↦
        h r hr hrw x hx ((hi.mp hxZ).2.2.2.mono hru)⟩
    · refine ⟨v, hv, .refl hv, ∅, (mem_powersetIn hX).mpr ⟨empty_mem _,
        fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩, h0 n hn, fun r _ hrv u _ x _ hxZ hru ↦ ?_⟩
      exact (h ⟨r, hrv, hru.trans (hi.mp hxZ).2.2.1⟩).elim
  · rintro ⟨u, hu, h⟩
    obtain ⟨hn, hx, -, h⟩ := hi.mp h
    exact (htruth hn hx).mpr ⟨u, hu, h⟩
  · obtain ⟨hn, hx⟩ := ZFSet.pair_mem_prod.mp (hTs h)
    obtain ⟨t, ht, h⟩ := (htruth hn hx).mp h
    obtain ⟨r, hr, hrt, hrg⟩ := hG.directed ht hg
    exact ⟨r, hr, hi.mpr ⟨hn, hx, hrg, h.mono hrt⟩⟩

/-- The set `y` has at most as many elements as the width `ρ` allows at `n`. -/
@[expose] def Narrow (V : Set ZFSet.{u}) (ρ n y : ZFSet.{u}) : Prop :=
  ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ ρ ∧ HasInjectionIn V y a

/-- The set `y` is finite in the model. -/
@[expose] def FinIn (V : Set ZFSet.{u}) (_n y : ZFSet.{u}) : Prop :=
  ∃ a ∈ ZFSet.omega.{u}, HasInjectionIn V y a

theorem definable_narrow {ρ : ZFSet.{u}} (hρ : ρ ∈ V) : Definable2 V (Narrow V ρ) := by
  have hi := definable_hasInjectionIn (V := V)
  unfold Narrow
  zfdef [hi]

theorem definable_fin : Definable2 V (FinIn V) := by
  have hi := definable_hasInjectionIn (V := V)
  unfold FinIn
  zfdef [hi]

theorem narrow_iff {c : ℕ → ℕ} {ρ y : ZFSet.{u}} (hc : Width V c ρ) (hy : y ∈ V) (n : ℕ) :
    Narrow V ρ (zfNat n) y ↔ size y ≤ c n := by
  have hk (k : ℕ) : HasInjectionIn V y (zfNat k) ↔ size y ≤ k := by
    rw [hasInjectionIn_iff_size hy (trans omega_mem (zfNat_mem_omega k))
      (size_zfNat k ▸ ENat.natCast_ne_top k), size_zfNat]
  constructor
  · rintro ⟨a, -, ha, h⟩
    obtain rfl := hc.eq ha
    exact (hk _).mp h
  · exact fun h ↦ ⟨_, zfNat_mem_omega _, hc.val n, (hk _).mpr h⟩

theorem fin_iff {n y : ZFSet.{u}} (hy : y ∈ V) : FinIn V n y ↔ {x | x ∈ y}.Finite := by
  constructor
  · rintro ⟨a, ha, h⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp ha
    exact Set.encard_ne_top_iff.mp (size_ne_top_of_le ((size_le_of_injection h).trans_eq
      (size_zfNat k)))
  · intro h
    obtain ⟨k, hk⟩ := ENat.ne_top_iff_exists.mp (Set.encard_ne_top_iff.mpr h)
    refine ⟨_, zfNat_mem_omega k, ?_⟩
    rw [hasInjectionIn_iff_size hy (trans omega_mem (zfNat_mem_omega k))
      (size_zfNat k ▸ ENat.natCast_ne_top k), size_zfNat]
    exact hk.symm.le

/-- The finite sections of a relation belong to the ground model. -/
theorem slice_mem {T : ZFSet.{u}} (hX : X ∈ V) (hT : T ⊆ ZFSet.prod ZFSet.omega X) {n : ℕ}
    (h : (slice T n).Finite) :
    ∃ y ∈ TransitiveModel.powersetIn V X, ∀ x, x ∈ y ↔ ZFSet.pair (zfNat n) x ∈ T := by
  have hs : slice T n ⊆ {x | x ∈ X} := fun x hx ↦ (ZFSet.pair_mem_prod.mp (hT hx)).2
  obtain ⟨y, hy, h⟩ := finite_mem (V := V) h fun x hx ↦ trans hX (hs hx)
  exact ⟨y, (mem_powersetIn hX).mpr ⟨hy, fun x hx ↦ hs ((h x).mp hx)⟩, h⟩

variable {M : CTM.{u}} {R : ForcingPoset M.carrier}

/-- The relation described by a name belongs to the generic extension. -/
theorem read_mem (hG : IsGeneric R G) (hX : X ∈ M.carrier) (hZ : Z ∈ M.carrier) :
    read G X Z ∈ (M.extend _ hG).carrier := by
  have hVW : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hXW := hVW hX
  have hZW := hVW hZ
  have hGW : genericSet R G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hd : Definable2 (M.extend _ hG).carrier fun n x ↦
      ∃ u ∈ genericSet R G, ZFSet.pair n (ZFSet.pair u x) ∈ Z := by zfdef
  refine Eq.mp (congrArg (· ∈ _) ?_) (pairSep_mem hd omega_mem hXW)
  ext z
  simp only [read, ZFSet.mem_pairSep, Reads, mem_genericSet hG.subset]

/-- A name with narrow sections describes a slalom. -/
theorem Small.slim {c : ℕ → ℕ} {ρ : ZFSet.{u}} (hc : Width M.carrier c ρ) (hX : X ∈ M.carrier)
    (h : Small R X (Narrow M.carrier ρ) Z) (hG : IsGeneric R G) :
    Slim (M.extend _ hG).carrier X c (read G X Z) := by
  refine ⟨read_mem hG hX h.mem, read_sub, fun n ↦ ?_⟩
  obtain ⟨y, hy, hA, hr⟩ := h.cover hX (definable_narrow hc.mem) hG (zfNat_mem_omega n)
  rw [slice_read h.sub]
  exact (Set.encard_le_encard (t := {x | x ∈ y}) fun x hx ↦ hr x hx).trans
    ((narrow_iff hc ((mem_powersetIn hX).mp hy).1 n).mp hA)

/-- A name with finite sections describes a relation with finite sections. -/
theorem Small.finite (hX : X ∈ M.carrier) (h : Small R X (FinIn M.carrier) Z)
    (hG : IsGeneric R G) (n : ℕ) : (slice (read G X Z) n).Finite := by
  obtain ⟨y, hy, hA, hr⟩ := h.cover hX definable_fin hG (zfNat_mem_omega n)
  rw [slice_read h.sub]
  exact ((fin_iff ((mem_powersetIn hX).mp hy).1).mp hA).subset hr

/-- A set of triples is a name for a relation with small sections if it describes one in every
generic extension. -/
theorem Small.of_forall (hX : X ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (hs : Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod R.P X))
    (h : ∀ G, IsGeneric R G → ∀ n ∈ ZFSet.omega, ∃ y ∈ TransitiveModel.powersetIn M.carrier X,
      A n y ∧ ∀ x, Reads G Z n x → x ∈ y) : Small R X A Z := by
  refine ⟨hZ, hs, fun n hn v hv ↦ ?_⟩
  obtain ⟨G, hG, hvG⟩ := exists_generic M R hv
  obtain ⟨y, hy, hA, hyr⟩ := h G hG n hn
  have hP := R.P_mem
  have hle := definable_le R
  have hyV := ((mem_powersetIn hX).mp hy).1
  have hnV : n ∈ M.carrier := trans omega_mem hn
  obtain ⟨w, hw, h' | ⟨x, -, hxy, u, hu, hZu, hwu⟩, hwv⟩ := hG.meets_definable_denseBelow hvG
    (Q := fun w ↦ (∀ r ∈ R.P, R.Le r w → ∀ u ∈ R.P, ∀ x ∈ X,
      ZFSet.pair n (ZFSet.pair u x) ∈ Z → R.Le r u → x ∈ y) ∨
        ∃ x ∈ X, x ∉ y ∧ ∃ u ∈ R.P, ZFSet.pair n (ZFSet.pair u x) ∈ Z ∧ R.Le w u)
    (by zfdef [hle]) (fun v hv _ ↦ by
      by_cases h : ∀ r ∈ R.P, R.Le r v → ∀ u ∈ R.P, ∀ x ∈ X,
          ZFSet.pair n (ZFSet.pair u x) ∈ Z → R.Le r u → x ∈ y
      · exact ⟨v, hv, .refl hv, .inl h⟩
      · push Not at h
        obtain ⟨r, hr, hrv, u, hu, x, hx, hZ, hru, hxy⟩ := h
        exact ⟨r, hr, hrv, .inr ⟨x, hx, hxy, u, hu, hZ, hru⟩⟩)
  · exact ⟨w, hG.subset hw, hwv, y, hy, hA, h'⟩
  · exact (hxy (hyr x ⟨u, hG.upward hw hu hwu, hZu⟩)).elim

/-- A set of triples is a name for a slalom if it describes one in every generic extension. -/
theorem Small.of_bound {c : ℕ → ℕ} {ρ : ZFSet.{u}} (hc : Width M.carrier c ρ)
    (hX : X ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (hs : Z ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod R.P X))
    (h : ∀ G, IsGeneric R G → ∀ n, (slice (read G X Z) n).encard ≤ c n) :
    Small R X (Narrow M.carrier ρ) Z :=
  .of_forall hX hZ hs fun G hG n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨y, hy, hyr⟩ := slice_mem (V := M.carrier) (T := read G X Z) hX read_sub
      (Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (h G hG n)))
    exact ⟨y, hy, (narrow_iff hc ((mem_powersetIn hX).mp hy).1 n).mpr
      ((Set.encard_le_encard fun x hx ↦ (hyr x).mp hx).trans (h G hG n)),
      fun x hx ↦ (hyr x).mpr ((mem_read hs).mpr hx)⟩

/-- Names for slaloms may be regarded as names of larger width. -/
theorem Small.mono {c d : ℕ → ℕ} {ρ σ : ZFSet.{u}} (hc : Width M.carrier c ρ)
    (hd : Width M.carrier d σ) (hcd : ∀ n, c n ≤ d n) (hX : X ∈ M.carrier)
    (h : Small R X (Narrow M.carrier ρ) Z) :
    Small R X (Narrow M.carrier σ) Z :=
  .of_bound hd hX h.mem h.sub fun _ hG n ↦
    ((h.slim hc hX hG).bound n).trans (by exact_mod_cast hcd n)

/-- Every slalom of the generic extension has a name with narrow sections. -/
theorem exists_slim {c : ℕ → ℕ} {ρ T : ZFSet.{u}} (hc : Width M.carrier c ρ) (hX : X ∈ M.carrier)
    (hG : IsGeneric R G) (hT : Slim (M.extend _ hG).carrier X c T) :
    ∃ Z, Small R X (Narrow M.carrier ρ) Z ∧ ∀ n x, Reads G Z n x ↔ ZFSet.pair n x ∈ T := by
  refine exists_small hG hX (definable_narrow hc.mem) (fun n hn ↦ ?_) hT.mem hT.sub fun n hn ↦ ?_
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine (narrow_iff hc (empty_mem _) n).mpr (le_of_eq_of_le ?_ zero_le)
    exact Set.encard_eq_zero.mpr (Set.eq_empty_iff_forall_notMem.mpr ZFSet.notMem_empty)
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨y, hy, h⟩ := slice_mem (V := M.carrier) hX hT.sub
      (Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) (hT.bound n)))
    exact ⟨y, hy, (narrow_iff hc ((mem_powersetIn hX).mp hy).1 n).mpr
      ((Set.encard_le_encard fun x hx ↦ (h x).mp hx).trans (hT.bound n)), fun x ↦ (h x).mpr⟩

/-- Every relation of the generic extension with finite sections has a name with finite
sections. -/
theorem exists_fin {T : ZFSet.{u}} (hX : X ∈ M.carrier) (hG : IsGeneric R G)
    (hT : T ∈ (M.extend _ hG).carrier) (hTs : T ⊆ ZFSet.prod ZFSet.omega X)
    (hf : ∀ n, (slice T n).Finite) :
    ∃ Z, Small R X (FinIn M.carrier) Z ∧ ∀ n x, Reads G Z n x ↔ ZFSet.pair n x ∈ T := by
  refine exists_small hG hX definable_fin (fun n hn ↦ ?_) hT hTs fun n hn ↦ ?_
  · refine (fin_iff (empty_mem _)).mpr (Set.Finite.subset Set.finite_empty fun x hx ↦ ?_)
    exact (ZFSet.notMem_empty x hx).elim
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨y, hy, h⟩ := slice_mem (V := M.carrier) hX hTs (hf n)
    exact ⟨y, hy, (fin_iff ((mem_powersetIn hX).mp hy).1).mpr
      ((hf n).subset fun x hx ↦ (h x).mp hx), fun x ↦ (h x).mpr⟩

end

end TopologyByExample.Forcing.ProperPreservation
