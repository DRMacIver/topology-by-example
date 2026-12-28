/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import TopologyByExample.Forcing.ProperPreservation.SlalomName
import Mathlib.Data.Set.Finite.Powerset
import Mathlib.Tactic.Linarith

/-!
# Catching functions by relations with small sections

A relation `ρ` between natural numbers says which sizes are allowed at each number, and a class of
such relations closed under taking roots is called a size system. Given a size system in a model
`M`, an extension `V` of `M`, and a class of bounds, a further extension `W` catches functions over
`V` if each function of `W` contained in a bound of `V` is contained in a relation of `V` whose
sections have sizes allowed by any given member of the system.

The Laver property, the Sacks property and the property that every function lies in a sequence of
finite sets of the ground model are of this form. We show that the property is transitive. The
slaloms whose widths belong to a class of functions closed under fourth roots form a size system,
and so do the sequences of finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation.Covering

open TransitiveModel PPointLimit PartitionForcing

/-- The relation `ρ` allows sets with `a` elements at `n`. -/
@[expose] def Allows (ρ : ZFSet.{u}) (n a : ℕ) : Prop :=
  ∃ b, a ≤ b ∧ ZFSet.pair (zfNat n) (zfNat b) ∈ ρ

theorem Allows.mono {ρ : ZFSet.{u}} {n a b : ℕ} (h : Allows ρ n b) (hab : a ≤ b) :
    Allows ρ n a := h.imp fun _ h ↦ ⟨hab.trans h.1, h.2⟩

/-- A relation of the model between the natural numbers and `X` whose sections have sizes allowed
by `ρ`. -/
structure Sized (V : Set ZFSet.{u}) (ρ X S : ZFSet.{u}) : Prop where
  mem : S ∈ V
  sub : S ⊆ ZFSet.prod ZFSet.omega X
  bound : ∀ n, ∃ a : ℕ, Allows ρ n a ∧ (slice S n).encard ≤ a

theorem Sized.finite {V : Set ZFSet.{u}} {ρ X S : ZFSet.{u}} (h : Sized V ρ X S) (n : ℕ) :
    (slice S n).Finite := (h.bound n).elim fun _ h ↦ Set.finite_of_encard_le_coe h.2

/-- A class of relations describing allowed sizes. The field `root` says what is needed to repeat a
covering argument countably many times. -/
structure SizeSystem (M : Set ZFSet.{u}) [TransitiveModel M] where
  /-- The relation belongs to the class. -/
  Wide : ZFSet.{u} → Prop
  mem : ∀ {γ}, Wide γ → γ ∈ M
  one : ∀ {γ}, Wide γ → ∀ n, Allows γ n 1
  root : ∀ {γ}, Wide γ → ∃ (c : ℕ → ℕ) (ε ρ δ σ : ZFSet.{u}), Width M c ε ∧ Grows c ∧ Wide ρ ∧
    δ ∈ M ∧ σ ∈ M ∧ (∀ n b, Allows ρ n b → Allows δ n (c n * b)) ∧
    (∀ n a b, Allows ρ n a → Allows δ n b → Allows σ n (a * b)) ∧
    (∀ n a b, Allows ρ n a → Allows σ n b → Allows γ n (a + (c n - 1) * b)) ∧
    ∀ n a b, Allows ρ n a → Allows ρ n b → Allows γ n (a * b)

/-- Functions of `W` contained in a relation `F` of `V` with the property `𝓕` are contained in
relations of `V` with sections of any size allowed by the system. -/
@[expose] def Catches {M : Set ZFSet.{u}} [TransitiveModel M] (𝒲 : SizeSystem M)
    (𝓕 : ZFSet.{u} → Prop) (V W : Set ZFSet.{u}) : Prop :=
  ∀ γ, 𝒲.Wide γ → ∀ X ∈ M, ∀ F ∈ V, F ⊆ ZFSet.prod ZFSet.omega X → 𝓕 F →
    ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → f ⊆ F → ∃ S, Sized V γ X S ∧ f ⊆ S

/-- The subsets, in `M`, of the sections of `F`. -/
@[expose] noncomputable def subsections (M : Set ZFSet.{u}) [TransitiveModel M]
    (X F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun n y ↦ ∀ x ∈ y, ZFSet.pair n x ∈ F) ZFSet.omega (powersetIn M X)

theorem mem_subsections {M : Set ZFSet.{u}} [TransitiveModel M] {X F n y : ZFSet.{u}} :
    ZFSet.pair n y ∈ subsections M X F ↔
      n ∈ ZFSet.omega ∧ y ∈ powersetIn M X ∧ ∀ x ∈ y, ZFSet.pair n x ∈ F := by
  constructor
  · intro h
    obtain ⟨_, hn, _, hy, heq, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hn, hy, h⟩
  · exact fun ⟨hn, hy, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hn, _, hy, rfl, h⟩

/-- A finite union of sets whose sizes are bounded by numbers with a property `P` is bounded by a
multiple of one such number. -/
theorem exists_biUnion_le {ι α : Type*} {P : ℕ → Prop} (hP : ∃ b, P b) (K : Finset ι)
    (f : ι → Set α) (h : ∀ i ∈ K, ∃ b, P b ∧ (f i).encard ≤ b) :
    ∃ b, P b ∧ (⋃ i ∈ K, f i).encard ≤ (K.card * b : ℕ) := by
  classical
  obtain ⟨b, hb, hK⟩ : ∃ b, P b ∧ ∀ i ∈ K, (f i).encard ≤ b := by
    induction K using Finset.induction_on with
    | empty => exact hP.imp fun b hb ↦ ⟨hb, by simp⟩
    | insert i K _ ih =>
      obtain ⟨b, hb, hK⟩ := ih fun i hi ↦ h i (Finset.mem_insert_of_mem hi)
      obtain ⟨b', hb', hi⟩ := h i (Finset.mem_insert_self _ _)
      have key (m) (hbm : b ≤ m) (hbm' : b' ≤ m) : ∀ j ∈ insert i K, (f j).encard ≤ m := by
        intro j hj
        rcases Finset.mem_insert.mp hj with rfl | hj
        · exact hi.trans (by exact_mod_cast hbm')
        · exact (hK j hj).trans (by exact_mod_cast hbm)
      rcases le_total b b' with hbb | hbb
      · exact ⟨b', hb', key _ hbb le_rfl⟩
      · exact ⟨b, hb, key _ le_rfl hbb⟩
  exact ⟨b, hb, by rw [Nat.cast_mul]; exact encard_biUnion_le K f hK⟩

variable {M V W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V] {𝒲 : SizeSystem M}
  {𝓕 : ZFSet.{u} → Prop} {X F U f γ ρ δ σ : ZFSet.{u}}

omit [TransitiveModel V] in
/-- A model catches its own functions. -/
theorem Catches.of_no_new (h : ∀ X ∈ M, ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → f ∈ V) :
    Catches 𝒲 𝓕 V W := by
  intro γ hγ X hX _ _ _ _ f hf hfun _
  refine ⟨f, ⟨h X hX f hf hfun, hfun.1, fun n ↦ ⟨1, 𝒲.one hγ n, ?_⟩⟩, fun _ h ↦ h⟩
  have : slice f n ⊆ {apply f (zfNat n)} := fun x hx ↦
    (apply_eq_of_mem (isFunction_of_isFunc hfun) hx).symm
  exact (Set.encard_le_encard this).trans (by rw [Set.encard_singleton]; rfl)

/-- A sequence of small sets below a bounded relation of `V` is covered by a relation of `V` with
small sections. -/
theorem Catches.cover [TransitiveModel W] (hMV : M ⊆ V) (hVW : V ⊆ W) (hs : Catches 𝒲 𝓕 V W)
    (hρ : 𝒲.Wide ρ) (hδM : δ ∈ M) (hmul : ∀ n a b, Allows ρ n a → Allows δ n b → Allows σ n (a * b))
    (hX : X ∈ M) (hF : F ∈ V) (hFb : 𝓕 (subsections M X F)) (hU : Sized W δ X U) (hUF : U ⊆ F) :
    ∃ T, Sized V σ X T ∧ U ⊆ T := by
  have hUm := hU.mem
  have hδ := hMV hδM
  have hXV := hMV hX
  have hXW := hVW hXV
  have hω := omega_mem (M := V)
  have hi := definable_hasInjectionIn (V := V)
  have hV (k : ℕ) : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
  let Y := TransitiveModel.powersetIn M X
  have hY : Y ∈ M := powersetIn_mem hX
  have hYV := hMV hY
  have hYW := hVW hYV
  let sl (n : ZFSet.{u}) := ZFSet.sep (fun x ↦ ZFSet.pair n x ∈ U) X
  have hsl (n : ℕ) : sl (zfNat n) ∈ Y := by
    have hf : {x | x ∈ sl (zfNat n)}.Finite := by
      rw [← slice_eq_sep hU.sub]
      exact hU.finite n
    obtain ⟨A, hA, h⟩ := finite_mem (V := M) hf fun x hx ↦ trans hX (ZFSet.mem_sep.mp hx).1
    obtain rfl : A = sl (zfNat n) := ZFSet.ext h
    exact (mem_powersetIn hX).mpr ⟨hA, ZFSet.sep_subset⟩
  let f := ZFSet.pairSep (fun n y ↦ ∀ x ∈ X, x ∈ y ↔ ZFSet.pair n x ∈ U) ZFSet.omega Y
  have hfm : f ∈ W := pairSep_mem (by zfdef) omega_mem hYW
  have hmem {n y} : ZFSet.pair n y ∈ f ↔ n ∈ ZFSet.omega ∧ y ∈ Y ∧ y = sl n := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hy, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      refine ⟨hn, hy, ZFSet.ext fun x ↦ ?_⟩
      have hyX := ((mem_powersetIn hX).mp hy).2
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
  obtain ⟨S, hS, hfS⟩ := hs ρ hρ Y hY (subsections M X F)
    (pairSep_mem (by zfdef) omega_mem hYV) (fun z hz ↦ by
      obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩) hFb f hfm hff fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    obtain ⟨-, -, rfl⟩ := hmem.mp hz
    exact mem_subsections.mpr ⟨hn, hy, fun x hx ↦ hUF (ZFSet.mem_sep.mp hx).2⟩
  have hSm := hS.mem
  let R := fun n x ↦ ∃ y ∈ Y, ZFSet.pair n y ∈ S ∧ x ∈ y ∧ Narrow V δ n y
  let T := ZFSet.pairSep R ZFSet.omega X
  have hnar := definable_narrow hδ
  have hTm : T ∈ V := pairSep_mem (by unfold R; zfdef [hnar]) omega_mem hXV
  have hT {n x} : ZFSet.pair n x ∈ T ↔ n ∈ ZFSet.omega ∧ x ∈ X ∧ R n x := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hy, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hn, hy, h⟩
    · rintro ⟨hn, hx, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hn, _, hx, rfl, h⟩
  have hsz {y : ZFSet.{u}} (hy : y ∈ Y) (k : ℕ) : HasInjectionIn V y (zfNat k) ↔ size y ≤ k := by
    rw [hasInjectionIn_iff_size (trans hYV hy) (hV k) (size_zfNat k ▸ ENat.natCast_ne_top k),
      size_zfNat]
  have hns (n : ℕ) : ∃ b : ℕ, Allows δ n b ∧ (slice U n).encard ≤ b := hU.bound n
  refine ⟨T, ⟨hTm, fun z hz ↦ ?_, fun n ↦ ?_⟩, fun z hz ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · obtain ⟨a, ha, hSa⟩ := hS.bound n
    classical
    let K := (hS.finite n).toFinset.filter fun y ↦ y ∈ Y ∧ Narrow V δ (zfNat n) y
    obtain ⟨b, hb, hK⟩ := exists_biUnion_le (P := Allows δ n)
      ((hU.bound n).imp fun _ h ↦ h.1) K (fun y ↦ {x | x ∈ y}) fun y hy ↦ by
        obtain ⟨-, hy, k, hk, hkδ, hyk⟩ := Finset.mem_filter.mp hy
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        exact ⟨k, ⟨k, le_rfl, hkδ⟩, (hsz hy k).mp hyk⟩
    have hcard : K.card ≤ a := by
      have : (K.card : ℕ∞) ≤ a := by
        refine le_trans ?_ hSa
        rw [← Set.encard_coe_eq_coe_finsetCard]
        exact Set.encard_le_encard fun y hy ↦
          (hS.finite n).mem_toFinset.mp (Finset.mem_filter.mp hy).1
      exact_mod_cast this
    refine ⟨a * b, hmul n a b ha hb, (Set.encard_le_encard fun x hx ↦ ?_).trans
      (hK.trans (by exact_mod_cast Nat.mul_le_mul_right b hcard))⟩
    obtain ⟨-, -, y, hy, hyS, hxy, hyδ⟩ := hT.mp hx
    exact Set.mem_biUnion (x := y) (Finset.mem_coe.mpr (Finset.mem_filter.mpr
      ⟨(hS.finite n).mem_toFinset.mpr hyS, hy, hyδ⟩)) hxy
  · obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hU.sub hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨b, ⟨b', hbb, hb'⟩, hUb⟩ := hU.bound n
    refine hT.mpr ⟨hn, hx, _, hsl n, hfS (hmem.mpr ⟨hn, hsl n, rfl⟩),
      ZFSet.mem_sep.mpr ⟨hx, hz⟩, _, zfNat_mem_omega b', hb', (hsz (hsl n) _).mpr ?_⟩
    rw [size, ← slice_eq_sep hU.sub]
    exact hUb.trans (by exact_mod_cast hbb)

/-- Catching is transitive. -/
theorem Catches.trans {W' : Set ZFSet.{u}} [TransitiveModel W] (hMV : M ⊆ V) (hVW : V ⊆ W)
    (hpow : ∀ X ∈ M, ∀ F, 𝓕 F → 𝓕 (subsections M X F))
    (h₁ : Catches 𝒲 𝓕 V W) (h₂ : Catches 𝒲 𝓕 W W') : Catches 𝒲 𝓕 V W' := by
  intro γ hγ X hX F hF hFX hFb f hf hfun hfF
  obtain ⟨c, ε, ρ, δ, σ, -, -, hρ, -, -, -, -, -, hmul⟩ := 𝒲.root hγ
  obtain ⟨U, hU, hfU⟩ := h₂ ρ hρ X hX F (hVW hF) hFX hFb f hf hfun hfF
  obtain ⟨T, hT, hUT⟩ := h₁.cover hMV hVW hρ (𝒲.mem hρ) hmul hX hF (hpow X hX F hFb)
    (U := U ∩ F) ⟨inter_mem hU.mem (hVW hF), fun z hz ↦ hU.sub (ZFSet.mem_inter.mp hz).1,
      fun n ↦ (hU.bound n).imp fun _ h ↦ ⟨h.1, (Set.encard_le_encard
        (slice_mono (fun _ hx ↦ (ZFSet.mem_inter.mp hx).1) n)).trans h.2⟩⟩
    fun _ h ↦ (ZFSet.mem_inter.mp h).2
  exact ⟨T, hT, fun _ h ↦ hUT (ZFSet.mem_inter.mpr ⟨hfU h, hfF h⟩)⟩

/-- Catching functions without a restriction on the relations above them. -/
theorem catches_true : Catches 𝒲 (fun _ ↦ True) M W ↔ ∀ γ, 𝒲.Wide γ → ∀ X ∈ M, ∀ f ∈ W,
    ZFSet.IsFunc ZFSet.omega X f → ∃ S, Sized M γ X S ∧ f ⊆ S :=
  ⟨fun h γ hγ X hX f hf hfun ↦ h γ hγ X hX _ (prod_mem omega_mem hX) (fun _ h ↦ h) trivial f hf hfun
    hfun.1, fun h γ hγ X hX _ _ _ _ f hf hfun _ ↦ h γ hγ X hX f hf hfun⟩

/-! ### Slaloms and sequences of finite sets -/

section Systems

variable {M V W : Set ZFSet.{u}} [TransitiveModel M] {X S γ : ZFSet.{u}} {c : ℕ → ℕ}

omit [TransitiveModel M] in
/-- A width allows the numbers up to its value. -/
theorem _root_.TopologyByExample.Forcing.PartitionForcing.Width.allows (h : Width M c γ) {n a : ℕ} :
    Allows γ n a ↔ a ≤ c n :=
  ⟨fun ⟨_, hab, hb⟩ ↦ hab.trans_eq (zfNat_injective (h.eq hb)), fun h' ↦ ⟨_, h', h.val n⟩⟩

omit [TransitiveModel M] in
/-- The relations with sections of sizes allowed by a width are the slaloms of this width. -/
theorem _root_.TopologyByExample.Forcing.PartitionForcing.Width.sized (h : Width M c γ) :
    Sized V γ X S ↔ Slim V X c S :=
  ⟨fun h' ↦ ⟨h'.mem, h'.sub, fun n ↦ (h'.bound n).elim fun _ hb ↦
    hb.2.trans (by exact_mod_cast h.allows.mp hb.1)⟩,
    fun h' ↦ ⟨h'.mem, h'.sub, fun n ↦ ⟨c n, h.allows.mpr le_rfl, h'.bound n⟩⟩⟩

/-- Slaloms whose widths belong to a class of functions closed under fourth roots. -/
@[expose] def SizeSystem.ofWidths (𝒲 : (ℕ → ℕ) → Prop) (hroot : ∀ {c : ℕ → ℕ} {γ : ZFSet.{u}},
    Width M c γ → Grows c → (∀ n, 1 ≤ c n) → 𝒲 c → ∃ r ρ, Width M r ρ ∧ Grows r ∧
      (∀ n, 1 ≤ r n) ∧ 𝒲 r ∧ ∀ n, r n ^ 4 ≤ c n) : SizeSystem M where
  Wide γ := ∃ c, Width M c γ ∧ Grows c ∧ (∀ n, 1 ≤ c n) ∧ 𝒲 c
  mem := fun ⟨_, h, _⟩ ↦ h.mem
  one := fun ⟨_, h, _, h1, _⟩ n ↦ h.allows.mpr (h1 n)
  root := fun ⟨c, h, hg, h1, hw⟩ ↦ by
    obtain ⟨r, ρ, hr, hrg, hr1, hrw, hrc⟩ := hroot h hg h1 hw
    obtain ⟨δ, hδ⟩ := hr.mul hr
    obtain ⟨σ, hσ⟩ := hδ.mul hr
    refine ⟨r, ρ, ρ, δ, σ, hr, hrg, ⟨r, hr, hrg, hr1, hrw⟩, hδ.mem, hσ.mem, ?_⟩
    simp only [h.allows, hr.allows, hδ.allows, hσ.allows]
    refine ⟨fun n b hb ↦ Nat.mul_le_mul_left _ hb, fun n a b ha hb ↦
      (Nat.mul_le_mul ha hb).trans_eq (Nat.mul_comm _ _), fun n a b ha hb ↦ ?_,
        fun n a b ha hb ↦ ?_⟩
    · refine (Nat.add_le_add ha (Nat.mul_le_mul_left _ hb)).trans (le_trans ?_ (hrc n))
      obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le' (hr1 n)
      rw [hm, Nat.add_sub_cancel]
      nlinarith [Nat.zero_le m, Nat.zero_le (m*m), Nat.zero_le (m*m*m)]
    · exact (Nat.mul_le_mul ha hb).trans ((pow_two (r n)).symm.trans_le
        ((Nat.pow_le_pow_right (hr1 n) (by decide)).trans (hrc n)))

/-- Catching functions by slaloms whose widths belong to a class. -/
theorem catches_ofWidths {𝒲 : (ℕ → ℕ) → Prop} {hroot} {𝓕 : ZFSet.{u} → Prop} :
    Catches (.ofWidths (M := M) 𝒲 hroot) 𝓕 V W ↔
    ∀ (c : ℕ → ℕ) (γ : ZFSet.{u}), Width M c γ → Grows c → (∀ n, 1 ≤ c n) → 𝒲 c →
      ∀ X ∈ M, ∀ F ∈ V, F ⊆ ZFSet.prod ZFSet.omega X → 𝓕 F →
        ∀ f ∈ W, ZFSet.IsFunc ZFSet.omega X f → f ⊆ F → ∃ S, Slim V X c S ∧ f ⊆ S := by
  constructor
  · intro h c γ hc hg h1 hw X hX F hF hFX hFb f hf hfun hfF
    obtain ⟨S, hS, hfS⟩ := h γ ⟨c, hc, hg, h1, hw⟩ X hX F hF hFX hFb f hf hfun hfF
    exact ⟨S, hc.sized.mp hS, hfS⟩
  · rintro h γ ⟨c, hc, hg, h1, hw⟩ X hX F hF hFX hFb f hf hfun hfF
    obtain ⟨S, hS, hfS⟩ := h c γ hc hg h1 hw X hX F hF hFX hFb f hf hfun hfF
    exact ⟨S, hc.sized.mpr hS, hfS⟩

/-- Slaloms of all widths. -/
@[expose] def allWidths (M : Set ZFSet.{u}) [TransitiveModel M] : SizeSystem M :=
  .ofWidths (fun _ ↦ True) fun h hg h1 _ ↦ by
    obtain ⟨r, ρ, hr, hrg, hr1, hrc⟩ := h.exists_root hg h1
    exact ⟨r, ρ, hr, hrg, hr1, trivial, hrc⟩

/-- Sequences of finite sets. -/
@[expose] def finiteSets (M : Set ZFSet.{u}) [TransitiveModel M] : SizeSystem M where
  Wide γ := γ = ZFSet.prod ZFSet.omega ZFSet.omega
  mem h := h ▸ prod_mem omega_mem omega_mem
  one h n := h ▸ ⟨1, le_rfl, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩⟩
  root h := by
    obtain ⟨ε, hε⟩ : ∃ ε, Width M (fun n ↦ n + 1) ε :=
      exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
        ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
    have hp : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ M := prod_mem omega_mem omega_mem
    have ha (n a) : Allows (ZFSet.prod ZFSet.omega.{u} ZFSet.omega) n a :=
      ⟨a, le_rfl, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩⟩
    exact ⟨_, ε, _, _, _, hε, fun k ↦ ⟨k, fun n hn ↦ show k ≤ n + 1 by omega⟩, rfl, hp, hp,
      fun _ _ _ ↦ ha _ _, fun _ _ _ _ _ ↦ ha _ _, fun _ _ _ _ _ ↦ h ▸ ha _ _,
      fun _ _ _ _ _ ↦ h ▸ ha _ _⟩

/-- A section of `subsections M X F` consists of subsets of a section of `F`. -/
theorem slice_subsections (F : ZFSet.{u}) (n : ℕ) :
    Set.InjOn (fun y : ZFSet.{u} ↦ {x | x ∈ y}) (slice (subsections M X F) n) ∧
      (fun y : ZFSet.{u} ↦ {x | x ∈ y}) '' slice (subsections M X F) n ⊆ 𝒫 slice F n := by
  refine ⟨fun _ _ _ _ he ↦ ZFSet.ext (Set.ext_iff.mp he), ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact Set.mem_powerset fun x hx ↦ (mem_subsections.mp hy).2.2 x hx

/-- The relation `subsections M X F` has finite sections if `F` has. -/
theorem finite_subsections {F : ZFSet.{u}} (h : ∀ n, (slice F n).Finite) (n : ℕ) :
    (slice (subsections M X F) n).Finite :=
  .of_finite_image ((h n).powerset.subset (slice_subsections F n).2) (slice_subsections F n).1

end Systems

end TopologyByExample.Forcing.ProperPreservation.Covering
