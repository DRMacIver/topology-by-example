/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiamondModels.MillerSplit
public import TopologyByExample.Forcing.ProperPreservation.Localize
import TopologyByExample.Forcing.ConvergenceModels.IterationModels
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.DiamondModels.Category
import TopologyByExample.Forcing.DiamondModels.Swap
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.Iterands
import all TopologyByExample.Forcing.DiamondModels.MillerSplit

/-!
# Countable ordinals read from a function

In a model `V` of CH we fix a list `f_η`, `η < ω₁`, of all functions on the natural numbers and a
surjection `i_η` from the natural numbers onto a countable set of ordinals which contains `η`. Let
`x` be a function in an extension with the Laver property. Some function of `V` differs from `x`
everywhere. Let `η` be least such that `f_η(n) ≠ x(n)` for all `n > 0`. Then the ordinal read from
`x` is `i_η(x(0))`.

Suppose that `x` is the function given by a coordinate of a generic filter for the iteration of
Miller forcing. The functions of the ground model are not meagre in the last model. So we can move
the filter by an involution of the ground model such that a given ordinal `ζ` is read: first we make
`x` agree at some number with each `f_a`, `a ≤ ζ`, then `η > ζ`, and then we change the value at
zero.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Capturing

open TransitiveModel PPointLimit LaverHitting.Successor Unpredictable Runs ProperIteration
open DiamondModels ProperPreservation PartitionForcing

/-- The ordinal `ζ` is read from the function with the graph `X`. -/
@[expose] def DecodesBy (w o Λ I : ZFSet.{u}) (X : ZFSet.{u} → ZFSet.{u} → Prop)
    (ζ : ZFSet.{u}) : Prop :=
  ∃ η ∈ o, (∀ n ∈ w, n ≠ ∅ → ∀ k ∈ w, Tr Λ η n k → ¬ X n k) ∧
    (∀ a ∈ η, ∃ n ∈ w, n ≠ ∅ ∧ ∃ k ∈ w, Tr Λ a n k ∧ X n k) ∧
      ∃ m ∈ w, X ∅ m ∧ Tr I η m ζ

/-- The list `Λ` of all functions and the family `I` of enumerations. -/
structure IsTable (V : Set ZFSet.{u}) [TransitiveModel V] (Λ I : ZFSet.{u}) : Prop where
  /-- The list belongs to the model. -/
  list_mem : Λ ∈ V
  /-- The family of enumerations belongs to the model. -/
  enum_mem : I ∈ V
  /-- Each function of the model is on the list. -/
  all : ∀ f ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega f → ∃ η ∈ aleph1In V,
    ∀ n k, Tr Λ η n k → ZFSet.pair n k ∈ f
  /-- The members of the list are functions. -/
  val : ∀ η ∈ aleph1In V, ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, Tr Λ η n k
  /-- The enumerations are functions. -/
  enum : ∀ η ∈ aleph1In V, ∀ m ∈ ZFSet.omega, ∃ ζ ∈ aleph1In V, Tr I η m ζ ∧
    ∀ ζ', Tr I η m ζ' → ζ' = ζ
  /-- Each ordinal below `η` is enumerated. -/
  surj : ∀ η ∈ aleph1In V, ∀ ζ ∈ η, ∃ m ∈ ZFSet.omega, Tr I η m ζ

section Ground

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {Λ I x : ZFSet.{u}}

/-- A family of sets of pairs, as a set of triples. -/
private theorem exists_triples {g F A B C : ZFSet.{u}} (hg : g ∈ V) (hF : F ∈ V) (hA : A ∈ V)
    (hB : B ∈ V) (hC : C ∈ V) (hgf : ZFSet.IsFunc A F g)
    (hFs : ∀ f ∈ F, f ⊆ ZFSet.prod B C) : ∃ Λ ∈ V, ∀ η f, ZFSet.pair η f ∈ g →
      ∀ n k, Tr Λ η n k ↔ ZFSet.pair n k ∈ f := by
  have hP := prod_mem hA (prod_mem hB hC)
  refine ⟨ZFSet.sep (fun z ↦ ∃ f ∈ F, ∃ η ∈ A, ∃ y ∈ f, z = ZFSet.pair η y ∧ ZFSet.pair η f ∈ g)
    (ZFSet.prod A (ZFSet.prod B C)), sep_mem_of_definable (by zfdef) hP, fun η f hf n k ↦ ?_⟩
  obtain ⟨hη, hfF⟩ := ZFSet.pair_mem_prod.mp (hgf.1 hf)
  rw [Tr, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, f', -, η', -, y, hy, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (hgf.2 η hη).unique h hf ▸ hy
  · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hFs f hfF h⟩, f, hfF, η, hη, _, h, rfl, hf⟩

/-- **A table exists under CH.** -/
theorem exists_table (hCH : CHIn V) : ∃ Λ I, IsTable V Λ I := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hww := prod_mem hw hw
  have hP := powersetIn_mem hww
  have hF : omegaFunsIn V ∈ V := sep_mem_of_definable (by zfdef) hP
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_alephNatIn 1 h0
  -- The list of the functions.
  obtain ⟨id, hid⟩ := exists_width (V := V) (R := fun x y ↦ x = y) (by zfdef) (c := fun n ↦ n)
    fun n m ↦ ⟨fun h ↦ (zfNat_injective h).symm, fun h ↦ h ▸ rfl⟩
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hF h1
    (mem_omegaFunsIn.mpr ⟨hid.mem, hid.func⟩) (hasInjectionIn_trans hF hP aleph1In_mem
      (hasInjectionIn_of_subset hF ZFSet.sep_subset) (hasInjectionIn_trans hP (powersetIn_mem hw)
        aleph1In_mem (hasInjectionIn_powersetIn_of_hasInjectionIn hww hw
          hasInjectionIn_omega_prod_omega) hCH))
  obtain ⟨Λ, hΛ, hΛt⟩ := exists_triples hg hF h1 hw hw hgf
    fun f hf ↦ (mem_omegaFunsIn.mp hf).2.1
  -- The enumerations.
  have hE : funsIn V ZFSet.omega (aleph1In V) ∈ V := funsIn_mem hw h1
  obtain ⟨i, hi, hif, his⟩ := Singular.select_rel h1 hE
    (R := fun η f ↦ ∀ ζ ∈ η, ∃ m ∈ ZFSet.omega, ZFSet.pair m ζ ∈ f) (by zfdef) fun η hη ↦ by
      have hηV := trans h1 hη
      have hsub : η ⊆ aleph1In V := isOrdinal_aleph1In.isTransitive _ hη
      rcases ZFSet.eq_empty_or_nonempty η with rfl | ⟨a, ha⟩
      · refine ⟨id, (mem_funsIn hw h1).mpr ⟨hid.mem, fun z hz ↦ ?_, hid.func.2⟩,
          fun ζ h ↦ (ZFSet.notMem_empty ζ h).elim⟩
        obtain ⟨m, hm, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hid.func.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hm, omega_subset_alephNatIn 1 hn⟩
      · obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hηV hw ha
          (isCountableIn_of_mem_aleph1In hη)
        refine ⟨f, (mem_funsIn hw h1).mpr ⟨hf, fun z hz ↦ ?_, hff.2⟩, hfs⟩
        obtain ⟨m, hm, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hm, hsub hn⟩
  obtain ⟨I, hI, hIt⟩ := exists_triples hi hE h1 hw h1 hif fun f hf ↦
    ((mem_funsIn hw h1).mp hf).2.1
  refine ⟨Λ, I, hΛ, hI, fun f hf hff ↦ ?_, fun η hη n hn ↦ ?_, fun η hη m hm ↦ ?_,
    fun η hη ζ hζ ↦ ?_⟩
  · obtain ⟨η, hη, h⟩ := hgs f (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
    exact ⟨η, hη, fun n k ↦ (hΛt η f h n k).mp⟩
  · obtain ⟨f, hf, -⟩ := hgf.2 η hη
    have hff := (mem_omegaFunsIn.mp (ZFSet.pair_mem_prod.mp (hgf.1 hf)).2).2
    obtain ⟨k, hk, -⟩ := hff.2 n hn
    exact ⟨k, (ZFSet.pair_mem_prod.mp (hff.1 hk)).2, (hΛt η f hf n k).mpr hk⟩
  · obtain ⟨f, hf, -⟩ := hif.2 η hη
    have hff := ((mem_funsIn hw h1).mp (ZFSet.pair_mem_prod.mp (hif.1 hf)).2).2
    obtain ⟨k, hk, hu⟩ := hff.2 m hm
    exact ⟨k, (ZFSet.pair_mem_prod.mp (hff.1 hk)).2, (hIt η f hf m k).mpr hk,
      fun k' h ↦ hu k' ((hIt η f hf m k').mp h)⟩
  · obtain ⟨f, hf, -⟩ := hif.2 η hη
    obtain ⟨m, hm, h⟩ := his η f hf ζ hζ
    exact ⟨m, hm, (hIt η f hf m ζ).mpr h⟩

/-- **Some function of the smaller model differs everywhere from a given function.** -/
theorem exists_different (hVW : V ⊆ W) (h : Localizes V V W) (hx : x ∈ W)
    (hxf : ZFSet.IsFunc ZFSet.omega ZFSet.omega x) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega f ∧ ∀ n k, ZFSet.pair n k ∈ f →
      ZFSet.pair n k ∉ x := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hwW := hVW hw
  obtain ⟨γ, hγ⟩ : ∃ γ, Width V (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  let F := ZFSet.pairSep (fun n k : ZFSet.{u} ↦ k ⊆ insert n n) ZFSet.omega ZFSet.omega
  have hF : F ∈ V := pairSep_mem (by zfdef) hw hw
  have hFi {n k : ℕ} : ZFSet.pair (zfNat n) (zfNat k) ∈ F ↔ k ≤ n + 1 := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, -, _, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact zfNat_subset_iff.mp (h : zfNat k ⊆ zfNat (n + 1))
    · exact fun h ↦ ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega k, rfl,
        (zfNat_subset_iff.mpr h : zfNat k ⊆ zfNat (n + 1))⟩
  have hFs : F ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  have hFW := hVW hF
  let y := ZFSet.pairSep (fun n k ↦ (ZFSet.pair n k ∈ x ∧ ZFSet.pair n k ∈ F) ∨
    k = ∅ ∧ ∀ l ∈ ZFSet.omega, ZFSet.pair n l ∈ x → ZFSet.pair n l ∉ F) ZFSet.omega ZFSet.omega
  have hy : y ∈ W := pairSep_mem (by zfdef) hwW hwW
  have hyi {n k : ZFSet.{u}} : ZFSet.pair n k ∈ y ↔ n ∈ ZFSet.omega ∧ k ∈ ZFSet.omega ∧
      ((ZFSet.pair n k ∈ x ∧ ZFSet.pair n k ∈ F) ∨
        k = ∅ ∧ ∀ l ∈ ZFSet.omega, ZFSet.pair n l ∈ x → ZFSet.pair n l ∉ F) := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, hn, _, hk, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, hk, h⟩
    · exact fun ⟨hn, hk, h⟩ ↦ ⟨n, hn, k, hk, rfl, h⟩
  have hyf : ZFSet.IsFunc ZFSet.omega ZFSet.omega y := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · obtain ⟨k, hk, hu⟩ := hxf.2 n hn
      have hkw := (ZFSet.pair_mem_prod.mp (hxf.1 hk)).2
      by_cases hkF : ZFSet.pair n k ∈ F
      · refine ⟨k, hyi.mpr ⟨hn, hkw, .inl ⟨hk, hkF⟩⟩, fun k' hk' ↦ ?_⟩
        rcases (hyi.mp hk').2.2 with h | ⟨-, h⟩
        exacts [hu k' h.1, (h k hkw hk hkF).elim]
      · refine ⟨∅, hyi.mpr ⟨hn, ZFSet.omega_zero, .inr ⟨rfl, fun l _ hl ↦ hu l hl ▸ hkF⟩⟩,
          fun k' hk' ↦ ?_⟩
        rcases (hyi.mp hk').2.2 with h | h
        exacts [(hkF (hu k' h.1 ▸ h.2)).elim, h.1]
  have hyF : y ⊆ F := fun z hz ↦ by
    obtain ⟨n, hn, k, -, rfl⟩ := ZFSet.mem_prod.mp (hyf.1 hz)
    rcases (hyi.mp hz).2.2 with h | ⟨rfl, -⟩
    · exact h.2
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact (hFi (k := 0)).mpr (Nat.zero_le _)
  obtain ⟨S, hS, hyS⟩ := h _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega) _ hw F hF
    hFs (fun n ↦ ((Set.finite_le_nat (n + 1)).image zfNat).subset fun k hk ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hFs hk)).2
      exact ⟨k, hFi.mp hk, rfl⟩) y hy hyf hyF
  have hSV := hS.mem
  obtain ⟨f, hf, hff, hfS⟩ := Singular.select_rel hw hw
    (R := fun n k ↦ ZFSet.pair n k ∈ F ∧ ZFSet.pair n k ∉ S) (by zfdef) fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      by_contra! hno
      have hle := Set.encard_le_encard_of_injOn (s := Set.Iio (n + 2)) (t := slice S n)
        (f := zfNat) (fun k hk ↦ hno _ (zfNat_mem_omega k) (hFi.mpr (Nat.lt_succ_iff.mp hk)))
        zfNat_injective.injOn
      rw [← Finset.coe_range, Set.encard_coe_eq_coe_finsetCard, Finset.card_range] at hle
      have := hle.trans (hS.bound n)
      norm_cast at this
      omega
  refine ⟨f, hf, hff, fun n k hk hkx ↦ ?_⟩
  obtain ⟨h1, h2⟩ := hfS n k hk
  obtain ⟨hn, hkw⟩ := ZFSet.pair_mem_prod.mp (hff.1 hk)
  exact h2 (hyS (hyi.mpr ⟨hn, hkw, .inl ⟨hkx, h1⟩⟩))

/-- **An ordinal is read from each function.** The ordinal `η` can be described. -/
theorem IsTable.exists_label (hT : IsTable V Λ I) (hVW : V ⊆ W) (h : Localizes V V W)
    (hx : x ∈ W) (hxf : ZFSet.IsFunc ZFSet.omega ZFSet.omega x) : ∃ η ∈ aleph1In V,
      (∀ n ∈ ZFSet.omega, n ≠ ∅ → ∀ k ∈ ZFSet.omega, Tr Λ η n k → ¬ ZFSet.pair n k ∈ x) ∧
        ∀ a ∈ η, ∃ n ∈ ZFSet.omega, n ≠ ∅ ∧ ∃ k ∈ ZFSet.omega, Tr Λ a n k ∧
          ZFSet.pair n k ∈ x := by
  obtain ⟨f, hf, hff, hfx⟩ := exists_different hVW h hx hxf
  obtain ⟨η₀, hη₀, h₀⟩ := hT.all f hf hff
  let B := ZFSet.sep (fun η ↦ ∀ n ∈ ZFSet.omega, n ≠ ∅ → ∀ k ∈ ZFSet.omega, Tr Λ η n k →
    ¬ ZFSet.pair n k ∈ x) (aleph1In V)
  obtain ⟨η, hη, hm⟩ := ZFSet.regularity B fun h' ↦ ZFSet.notMem_empty η₀ (h' ▸
    ZFSet.mem_sep.mpr ⟨hη₀, fun n _ _ k _ ht ↦ hfx n k (h₀ n k ht)⟩)
  obtain ⟨hη1, h2⟩ := ZFSet.mem_sep.mp hη
  refine ⟨η, hη1, h2, fun a ha ↦ ?_⟩
  by_contra! hno
  exact ZFSet.notMem_empty a (hm ▸ ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr
    ⟨isOrdinal_aleph1In.isTransitive _ hη1 ha, fun n hn h0 k hk ht ↦ hno n hn h0 k hk ht⟩, ha⟩)

/-- Only one ordinal is read. -/
theorem IsTable.unique (hT : IsTable V Λ I) {X : ZFSet.{u} → ZFSet.{u} → Prop} {ζ ζ' : ZFSet.{u}}
    (hX : ∀ m m', X ∅ m → X ∅ m' → m = m')
    (h : DecodesBy ZFSet.omega (aleph1In V) Λ I X ζ)
    (h' : DecodesBy ZFSet.omega (aleph1In V) Λ I X ζ') : ζ = ζ' := by
  obtain ⟨η, hη, h1, h2, m, hm, hm0, h3⟩ := h
  obtain ⟨η', hη', h1', h2', m', -, hm0', h3'⟩ := h'
  have key {a b : ZFSet.{u}} (hab : a ∈ b) (ha : ∀ n ∈ ZFSet.omega, n ≠ ∅ → ∀ k ∈ ZFSet.omega,
      Tr Λ a n k → ¬ X n k) (hb : ∀ a ∈ b, ∃ n ∈ ZFSet.omega, n ≠ ∅ ∧ ∃ k ∈ ZFSet.omega,
        Tr Λ a n k ∧ X n k) : False := by
    obtain ⟨n, hn, h0, k, hk, ht, hx⟩ := hb a hab
    exact ha n hn h0 k hk ht hx
  obtain rfl : η = η' := by
    rcases (isOrdinal_aleph1In.mem hη).mem_trichotomous (isOrdinal_aleph1In.mem hη') with
      hl | hl | hl
    exacts [(key hl h1 h2').elim, hl, (key hl h1' h2).elim]
  obtain rfl := hX m m' hm0 hm0'
  obtain ⟨ζ₀, -, -, hu⟩ := hT.enum η hη m hm
  exact (hu ζ h3).trans (hu ζ' h3').symm

end Ground

/-! ### Moving a filter of Miller trees -/

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- The filter at `γ` can be moved by an involution of the ground model such that a given countable
ordinal is read from it. -/
@[expose] def CanRead (S : CSIterSpec M κ) (B Sh Λ I : ZFSet.{u}) (G : Set ZFSet.{u}) : Prop :=
  ∀ γ (hγ : γ ∈ κ), ∀ ζ ∈ aleph1In M.carrier, ∃ Φ ∈ M.carrier, IsInvolution B Φ ∧
    SymmetricAt S hγ B Φ ∧ ∃ x, ZFSet.IsFunc ZFSet.omega ZFSet.omega x ∧
      DecodesBy ZFSet.omega (aleph1In M.carrier) Λ I (fun n k ↦ ZFSet.pair n k ∈ x) ζ ∧
      ∀ n l, ZFSet.pair n l ∈ x → ∃ T ∈ coord G γ, ∀ t ∈ img B Φ T, ∀ k ∈ ZFSet.omega,
        Tr Sh t n k → k = l

variable {G : Set ZFSet.{u}}

/-- **The filter at a coordinate can be moved to read a given ordinal.** The proof follows
`DiamondModels.canSplit_miller`. -/
theorem canRead_miller (hG : IsGeneric (millerIterPoset M) G) {Λ I : ZFSet.{u}}
    (hT : IsTable M.carrier Λ I)
    (hloc : Localizes M.carrier M.carrier (M.extend _ hG).carrier) :
    CanRead (millerIterSpec M) (finSeqs ZFSet.omega) showsValue Λ I G := by
  intro γ hγ ζ hζ
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hF := finSeqs_mem_of_mem hw
  have hγM := trans aleph2In_mem hγ
  have hread := reads_miller_coord hG γ hγ
  -- The function read at the coordinate `γ` belongs to the last model.
  have he : ({ZFSet.pair ∅ γ} : ZFSet.{u}) ∈ M.carrier :=
    singleton_mem (pair_mem (empty_mem _) hγM)
  obtain ⟨ν, hν, hνn, hg⟩ := exists_colouring_name (hb := hκ) (W := {∅}) subsetsOf_miller hF
    showsValue_mem he ⟨fun z hz ↦ by
      obtain rfl := ZFSet.mem_singleton.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hγ⟩, fun a ha ↦ by
      obtain rfl := ZFSet.mem_singleton.mp ha
      exact ⟨γ, ZFSet.mem_singleton.mpr rfl, fun d hd ↦
        (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hd)).2⟩⟩
  have hg := hg G hG ∅ γ (ZFSet.mem_singleton.mpr rfl)
  let W := M.extend _ hG
  have hgW : val G ν ∈ W.carrier := ⟨ν, hν, hνn, rfl⟩
  have hMW : M.carrier ⊆ W.carrier := subset_genericExtension _ hG.one_mem
  generalize val G ν = g at hg hgW
  obtain ⟨p, hp, hpa⟩ := CreatureQSet.exists_graph_of_primrec (V := M.carrier) Primrec.nat_add
  -- The dense sets.
  have hζM := trans aleph1In_mem hζ
  have hJ : insert ζ ζ ∈ M.carrier := insert_mem hζM hζM
  have hζ1 : insert ζ ζ ∈ aleph1In M.carrier := isLimitOrdinal_aleph1In.2.2 ζ hζ
  have hJ1 := isOrdinal_aleph1In.isTransitive _ hζ1
  have hΛ := hT.list_mem
  let D := ZFSet.pairSep (fun a s ↦ ∃ n ∈ ZFSet.omega, n ≠ ∅ ∧ ∃ l ∈ ZFSet.omega,
    ∃ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ZFSet.pair a (ZFSet.pair n l) ∈ Λ ∧
      ZFSet.pair ∅ (ZFSet.pair n i) ∈ g ∧ ZFSet.pair (ZFSet.pair i l) k ∈ p ∧ ZFSet.pair n k ∈ s)
    (insert ζ ζ) (finSeqs ZFSet.omega)
  have hD : D ∈ W.carrier := by
    have h1 := hMW hw
    have h2 := hMW hF
    have h3 := hMW hJ
    have h4 := hMW hp
    have h5 := empty_mem W.carrier
    have h6 := hMW hΛ
    exact pairSep_mem (by zfdef) h3 h2
  have hJc : IsCountableIn W.carrier (insert ζ ζ) := by
    obtain ⟨j, hj, hji⟩ := isCountableIn_of_mem_aleph1In hζ1
    exact ⟨j, hMW hj, hji⟩
  obtain ⟨c, hc, hcf, hcD⟩ := exists_ground_function (S := millerIterSpec M)
    (millerIterSpec_allProper M) isLimitOrdinal_aleph2In.2.2
    SplittingColumns.supplies_miller_rowPreserving.stage hG (hMW hJ) hJc hD
    fun a ha s hs ↦ by
      obtain ⟨b, hb⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs)
      have hn : zfNat.{u} (b + 1) ∈ ZFSet.omega := zfNat_mem_omega _
      have hns : zfNat.{u} (b + 1) ∉ dom s := fun h' ↦ by
        rw [hb] at h'
        have := zfNat_mem_iff.mp h'
        omega
      have hn0 : zfNat.{u} (b + 1) ≠ ∅ := fun h ↦
        ZFSet.notMem_empty (zfNat b) (h ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self b))
      obtain ⟨l, hl, hal⟩ := hT.val a (hJ1 ha) _ hn
      obtain ⟨i, hi, hni, -⟩ := hread _ hn
      obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨l', rfl⟩ := mem_omega_iff.mp hl
      obtain ⟨t, ht, hst, hnt⟩ := exists_extension hs hn (zfNat_mem_omega (i' + l')) hns
      exact ⟨t, ht, ZFSet.mem_pairSep.mpr ⟨a, ha, t, ht, rfl, _, hn, hn0, _, hl, _, hi, _,
        zfNat_mem_omega (i' + l'), hal, (hg _ hn _ hi).mpr hni, (hpa _ _ _).mpr rfl, hnt⟩, hst⟩
  -- The function which is read after moving the filter by the reflection for `c`.
  let refl (c : ZFSet.{u}) := ZFSet.pairSep (fun n k ↦ ∃ i ∈ ZFSet.omega,
    ZFSet.pair ∅ (ZFSet.pair n i) ∈ g ∧ ZFSet.pair n (ZFSet.pair i k) ∈ reflection c p)
    ZFSet.omega ZFSet.omega
  have hgi {n i : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega)
      (h : ZFSet.pair ∅ (ZFSet.pair n i) ∈ g) {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega)
      (h' : ZFSet.pair ∅ (ZFSet.pair n j) ∈ g) : i = j := by
    obtain ⟨l, -, -, hu⟩ := hread n hn
    exact (hu i hi ((hg n hn i hi).mp h)).trans (hu j hj ((hg n hn j hj).mp h')).symm
  have hrefl {c : ZFSet.{u}} (hcf : ZFSet.IsFunc ZFSet.omega ZFSet.omega c) {n k : ZFSet.{u}} :
      ZFSet.pair n k ∈ refl c ↔ n ∈ ZFSet.omega ∧ ∃ i ∈ ZFSet.omega,
        ZFSet.pair ∅ (ZFSet.pair n i) ∈ g ∧ Tr (reflection c p) n i k := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, hn, _, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, h⟩
    · rintro ⟨hn, i, hi, h1, h2⟩
      exact ⟨n, hn, k, ((reflection_levelwise hpa hcf).sub h2).2.2, rfl, i, hi, h1, h2⟩
  have hreflf {c : ZFSet.{u}} (hcf : ZFSet.IsFunc ZFSet.omega ZFSet.omega c) :
      ZFSet.IsFunc ZFSet.omega ZFSet.omega (refl c) := by
    have hl := reflection_levelwise hpa hcf
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
    · obtain ⟨i, hi, hr, -⟩ := hread n hn
      obtain ⟨k, hk⟩ := hl.total n hn i hi
      refine ⟨k, (hrefl hcf).mpr ⟨hn, i, hi, (hg n hn i hi).mpr hr, hk⟩, fun k' hk' ↦ ?_⟩
      obtain ⟨-, j, hj, h1, h2⟩ := (hrefl hcf).mp hk'
      obtain rfl := hgi hn hi ((hg n hn i hi).mpr hr) hj h1
      exact hl.unique h2 hk
  have hreflW {c : ZFSet.{u}} (hc : c ∈ M.carrier) : refl c ∈ W.carrier := by
    have h1 := hMW hw
    have h4 := hMW (reflection_mem hc hp)
    have h5 := empty_mem W.carrier
    exact pairSep_mem (by zfdef) h1 h1
  obtain ⟨η, hη, h1, h2⟩ := hT.exists_label hMW hloc (hreflW hc) (hreflf hcf)
  have hζη : ζ ∈ η := by
    by_contra hno
    have hη' : η ∈ insert ζ ζ := by
      rcases (isOrdinal_aleph1In.mem hη).mem_trichotomous (isOrdinal_aleph1In.mem hζ) with
        hl | hl | hl
      exacts [ZFSet.mem_insert_of_mem _ hl, hl ▸ ZFSet.mem_insert _ _, (hno hl).elim]
    obtain ⟨s, -, hsD, hsc⟩ := hcD η hη'
    obtain ⟨a, -, s', -, he, n, hn, hn0, l, hl, i, hi, k, hk, h3, h4, h5, h6⟩ :=
      ZFSet.mem_pairSep.mp hsD
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine h1 n hn hn0 l hl h3 ((hrefl hcf).mpr ⟨hn, i, hi, h4, ?_⟩)
    obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨l', rfl⟩ := mem_omega_iff.mp hl
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact (tr_reflection hpa hcf (hsc h6) _ _).mpr (.inl ((hpa _ _ _).mp h5).symm)
  -- We change the function at zero.
  obtain ⟨m, hm, hmζ⟩ := hT.surj η hη ζ hζη
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
  obtain ⟨i₀, hi₀, hr₀, -⟩ := hread ∅ h0
  obtain ⟨i₀, rfl⟩ := mem_omega_iff.mp hi₀
  have hsM : zfNat.{u} (i₀ + m) ∈ M.carrier := trans hw (zfNat_mem_omega _)
  let d := ZFSet.pairSep (fun n k ↦ (n ≠ ∅ ∧ ZFSet.pair n k ∈ c) ∨ (n = ∅ ∧ k = zfNat (i₀ + m)))
    ZFSet.omega ZFSet.omega
  have hd : d ∈ M.carrier := pairSep_mem (by zfdef) hw hw
  have hdi {n k : ZFSet.{u}} : ZFSet.pair n k ∈ d ↔ n ∈ ZFSet.omega ∧ k ∈ ZFSet.omega ∧
      ((n ≠ ∅ ∧ ZFSet.pair n k ∈ c) ∨ (n = ∅ ∧ k = zfNat (i₀ + m))) := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨_, hn, _, hk, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, hk, h⟩
    · exact fun ⟨hn, hk, h⟩ ↦ ⟨n, hn, k, hk, rfl, h⟩
  have hdf : ZFSet.IsFunc ZFSet.omega ZFSet.omega d := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
    · by_cases hn0 : n = ∅
      · refine ⟨_, hdi.mpr ⟨hn, zfNat_mem_omega (i₀ + m), .inr ⟨hn0, rfl⟩⟩, fun k hk ↦ ?_⟩
        exact ((hdi.mp hk).2.2.resolve_left fun h ↦ h.1 hn0).2
      · obtain ⟨k, hk, hu⟩ := hcf.2 n hn
        refine ⟨k, hdi.mpr ⟨hn, (ZFSet.pair_mem_prod.mp (hcf.1 hk)).2, .inl ⟨hn0, hk⟩⟩,
          fun k' hk' ↦ hu k' ((hdi.mp hk').2.2.resolve_right fun h ↦ hn0 h.1).2⟩
  -- The two moved functions agree apart from zero.
  have hsame {n k : ZFSet.{u}} (hn0 : n ≠ ∅) : ZFSet.pair n k ∈ refl d ↔
      ZFSet.pair n k ∈ refl c := by
    rw [hrefl hdf, hrefl hcf]
    refine and_congr_right fun hn ↦ exists_congr fun i ↦ and_congr_right fun hi ↦
      and_congr_right fun _ ↦ ?_
    obtain ⟨v, hv, -⟩ := hcf.2 n hn
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hcf.1 hv)).2
    have hv' := hdi.mpr ⟨hn, zfNat_mem_omega v, .inl ⟨hn0, hv⟩⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    constructor
    · intro h
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp ((reflection_levelwise hpa hdf).sub h).2.2
      exact (tr_reflection hpa hcf hv _ _).mpr ((tr_reflection hpa hdf hv' _ _).mp h)
    · intro h
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp ((reflection_levelwise hpa hcf).sub h).2.2
      exact (tr_reflection hpa hdf hv' _ _).mpr ((tr_reflection hpa hcf hv _ _).mp h)
  -- The involution.
  have hr := reflection_mem (V := M.carrier) hd hp
  have hl := reflection_levelwise hpa hdf
  refine ⟨_, turns_mem hw hr, turns_isInvolution hl, fun K hK ↦ ?_, refl d, hreflf hdf,
    ⟨η, hη, fun n hn hn0 k hk ht hx ↦ h1 n hn hn0 k hk ht ((hsame hn0).mp hx), fun a ha ↦ ?_,
      zfNat m, hm, (hrefl hdf).mpr ⟨h0, _, hi₀, (hg _ h0 _ hi₀).mpr hr₀, ?_⟩, hmζ⟩,
    fun n l hnl ↦ ?_⟩
  · rw [eval_miller hγ hK]
    exact miller_symmetric hl (subset_genericExtension _ hK.one_mem hr)
      fun n hn ↦ reflection_fix hpa hdf hn
  · obtain ⟨n, hn, hn0, k, hk, ht, hx⟩ := h2 a ha
    exact ⟨n, hn, hn0, k, hk, ht, (hsame hn0).mpr hx⟩
  · exact (tr_reflection hpa hdf (hdi.mpr ⟨h0, zfNat_mem_omega _, .inr ⟨rfl, rfl⟩⟩) _ _).mpr
      (.inl rfl)
  · obtain ⟨hn, i, hi, hgn, hnk⟩ := (hrefl hdf).mp hnl
    obtain ⟨T, hT, hTi⟩ := (hg n hn i hi).mp hgn
    refine ⟨T, hT, fun t ht k' hk' hs ↦ ?_⟩
    obtain ⟨htF, htT⟩ := (mem_img_turns hl).mp ht
    have hnk' := (tr_showsValue htF hn hk').mp hs
    obtain ⟨i', hi'⟩ := hl.total n hn k' hk'
    have h4 := hTi _ htT i' (hl.sub hi').2.2 ((tr_showsValue (turn_mem hl htF) hn
      (hl.sub hi').2.2).mpr ((mem_turn hl htF).mpr ⟨k', hnk', hi'⟩))
    subst h4
    exact hl.unique (hl.symm hi') hnk

end TopologyByExample.Forcing.Capturing
