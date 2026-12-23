/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OCAZFC.Stages
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsPrinciple
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.CohenReal
public import TopologyByExample.Forcing.TrivialAutomorphisms.RealNames
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Internal.Selector

/-!
# Guessing and reflecting automorphisms

Let `M` be a model of GCH with the diamond principle for stationary systems. One sequence `g` in `M`
guesses all lifted automorphisms `F` of `P(ω)/Fin` in all extensions by finite support iterations of
length `ω₂`: for some stage `α < ω₂` of uncountable cofinality, the restriction of `F` to the
subsets of `ω` at the stage `α` belongs to this stage, lifts an automorphism there, and is computed
from the guess `g α` and the generic set at the stage `α`. Moreover `α` is a limit of stages of
uncountable cofinality to which `F` reflects in the same way.

At such an earlier stage the killing step applies: a tower and a name at this stage are defeated by
a set at any later stage which has a Cohen real.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.Book
  Forcing.MillerReflect Forcing.OCAZFC Forcing.PartitionForcing Forcing.FilterMiller
  IndependentSplitting

/-- The restriction of the function `F` to the subsets of `ω` in the model `N`. -/
@[expose] noncomputable def below (N : Set ZFSet.{u}) [TransitiveModel N] (F : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (· ∈ F) (ZFSet.prod (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega))

/-- The function `F` reflects to the model `N`: its restriction to the subsets of `ω` in `N` belongs
to `N`, has values in `N`, and lifts an automorphism in `N`. -/
structure ReflectsTo (N : Set ZFSet.{u}) [TransitiveModel N] (F : ZFSet.{u}) : Prop where
  /-- The restriction belongs to the model. -/
  mem : below N F ∈ N
  /-- The restriction is a function. -/
  func : ZFSet.IsFunc (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega) (below N F)
  /-- The restriction lifts an automorphism. -/
  lifts : LiftsAut (powersetIn N ZFSet.omega) ZFSet.omega (below N F)

section Restrict

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {F : ZFSet.{u}}

theorem pair_mem_below {x y : ZFSet.{u}} : ZFSet.pair x y ∈ below N F ↔
    (x ∈ powersetIn N ZFSet.omega ∧ y ∈ powersetIn N ZFSet.omega) ∧ ZFSet.pair x y ∈ F := by
  rw [below, ZFSet.mem_sep, ZFSet.pair_mem_prod]

theorem powersetIn_mono (hN : N ⊆ N') :
    powersetIn N ZFSet.omega ⊆ powersetIn N' ZFSet.omega := fun _ h ↦
  let ⟨h1, h2⟩ := (mem_powersetIn omega_mem).mp h
  (mem_powersetIn omega_mem).mpr ⟨hN h1, h2⟩

/-- The restriction of a lifted automorphism to a model over which it is closed is a lifted
automorphism. -/
theorem ReflectsTo.of_closed (hN : N ⊆ N')
    (hF : ZFSet.IsFunc (powersetIn N' ZFSet.omega) (powersetIn N' ZFSet.omega) F)
    (hL : LiftsAut (powersetIn N' ZFSet.omega) ZFSet.omega F) (hm : below N F ∈ N)
    (hc : ∀ x ∈ powersetIn N ZFSet.omega, apply F x ∈ powersetIn N ZFSet.omega)
    (hs : ∀ y ∈ powersetIn N ZFSet.omega, ∃ x ∈ powersetIn N ZFSet.omega,
      ∃ k ∈ (ZFSet.omega : ZFSet.{u}), ∀ n ∈ (ZFSet.omega : ZFSet.{u}), k ∈ n →
        (n ∈ apply F x ↔ n ∈ y)) : ReflectsTo N F := by
  have hp := powersetIn_mono hN
  have hv {x : ZFSet.{u}} (hx : x ∈ powersetIn N ZFSet.omega) : ZFSet.pair x (apply F x) ∈ F :=
    (pair_mem_iff_apply hF (hp hx)).mpr rfl
  refine ⟨hm, ⟨ZFSet.sep_subset, fun x hx ↦ ⟨apply F x, pair_mem_below.mpr ⟨⟨hx, hc x hx⟩, hv hx⟩,
    fun y hy ↦ (pair_mem_iff_apply hF (hp hx)).mp (pair_mem_below.mp hy).2⟩⟩, ?_, ?_, ?_, ?_⟩
  · exact fun x hx y hy z hz x' hx' y' hy' z' hz' h1 h2 h3 ↦
      hL.1 x (hp hx) y (hp hy) z (hp hz) x' (hp hx') y' (hp hy') z' (hp hz')
        (pair_mem_below.mp h1).2 (pair_mem_below.mp h2).2 (pair_mem_below.mp h3).2
  · exact fun x hx x' hx' y hy y' hy' h1 h2 ↦ hL.2.1 x (hp hx) x' (hp hx') y (hp hy) y' (hp hy')
      (pair_mem_below.mp h1).2 (pair_mem_below.mp h2).2
  · exact fun x hx x' hx' h ↦ hL.2.2.1 x (hp hx) x' (hp hx') (pair_mem_below.mp h).2
  · intro y hy
    obtain ⟨x, hx, h⟩ := hs y hy
    exact ⟨x, hx, _, hc x hx, pair_mem_below.mpr ⟨⟨hx, hc x hx⟩, hv hx⟩, h⟩

end Restrict

section External

variable {N : Set ZFSet.{u}} [TransitiveModel N] {F : ZFSet.{u}}

/-- The function on sets of natural numbers given by a function of a model. -/
@[expose] noncomputable def ofFun (F : ZFSet.{u}) (A : Set ℕ) : Set ℕ := rd ℕ (apply F (st A))

private theorem st_mem_pow {A : Set ℕ} (hA : FilterMiller.Real N A) :
    st A ∈ powersetIn N ZFSet.omega := (mem_powersetIn omega_mem).mpr ⟨hA, st_subset A⟩

private theorem zfNat_mem_st {A : Set ℕ} {n : ℕ} : zfNat.{u} n ∈ st A ↔ n ∈ A :=
  en_mem_st (a := n)

private theorem finite_iff {P : ZFSet.{u} → Prop} {A B : Set ℕ}
    (h : ∀ n, P (zfNat n) ↔ (n ∈ A ↔ n ∈ B)) :
    (∃ k ∈ (ZFSet.omega : ZFSet.{u}), ∀ n ∈ (ZFSet.omega : ZFSet.{u}), k ∈ n → P n) ↔
      A =* B := by
  rw [almostEq_iff_eventually, eventually_atTop]
  constructor
  · rintro ⟨k, hk, hP⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k + 1, fun n hn ↦ (h n).mp (hP _ (zfNat_mem_omega n) (zfNat_mem_iff.mpr hn))⟩
  · rintro ⟨k, hk⟩
    refine ⟨_, zfNat_mem_omega k, fun n hn hkn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact (h n).mpr (hk n (zfNat_mem_iff.mp hkn).le)

private theorem st_rd {x : ZFSet.{u}} (h : x ⊆ ZFSet.omega) : st (rd ℕ x) = x := by
  ext y
  rw [mem_st]
  constructor
  · rintro ⟨n, hn, rfl⟩
    exact hn
  · intro hy
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (h hy)
    exact ⟨n, hy, rfl⟩

private theorem finite_iff_almostEq {A : Set ℕ} : A.Finite ↔ A =* ∅ :=
  ⟨fun h ↦ .of_finite h finite_empty, fun h ↦ h.finite_of_finite finite_empty⟩

/-- A lifted automorphism which reflects to `N` preserves the operations on the sets in `N` and maps
these sets onto the sets in `N`. -/
theorem ReflectsTo.partialAut (h : ReflectsTo N F) (hF : Forcing.IsFunction F) :
    PartialAut (ofFun F) {A | FilterMiller.Real N A} ∧
      (∀ A, FilterMiller.Real N A → FilterMiller.Real N (ofFun F A)) ∧
        ∀ A, FilterMiller.Real N A → ∃ B, FilterMiller.Real N B ∧ ofFun F B =* A := by
  have hval {x y : ZFSet.{u}} (hxy : ZFSet.pair x y ∈ below N F) : st (rd ℕ (apply F x)) = y := by
    obtain ⟨⟨-, hy⟩, hp⟩ := pair_mem_below.mp hxy
    rw [apply_eq_of_mem hF hp, st_rd ((mem_powersetIn omega_mem).mp hy).2]
  have hv {A : Set ℕ} (hA : FilterMiller.Real N A) : st.{u} (ofFun F A) ∈ powersetIn N ZFSet.omega ∧
      ZFSet.pair (st A) (st (ofFun F A)) ∈ below N F := by
    have hx := st_mem_pow hA
    have h1 := (pair_mem_iff_apply h.func hx).mpr rfl
    have h2 : st.{u} (ofFun F A) = apply (below N F) (st A) := hval h1
    rw [h2]
    exact ⟨apply_mem_codomain h.func hx, h1⟩
  have hreal {A : Set ℕ} (hA : FilterMiller.Real N A) : FilterMiller.Real N (ofFun F A) :=
    ((mem_powersetIn omega_mem).mp (hv hA).1).1
  have hi {A B : Set ℕ} (hA : FilterMiller.Real N A) (hB : FilterMiller.Real N B) :
      FilterMiller.Real N (A ∩ B) := STerm.real (.inter (.const hA) (.const hB))
  have hu {A B : Set ℕ} (hA : FilterMiller.Real N A) (hB : FilterMiller.Real N B) :
      FilterMiller.Real N (A ∪ B) := STerm.real (.union (.const hA) (.const hB))
  have hc {A : Set ℕ} (hA : FilterMiller.Real N A) : FilterMiller.Real N Aᶜ :=
    STerm.real (STerm.const hA).compl
  have hsd {A B : Set ℕ} : symmDiff A B = (A ∪ B) ∩ (A ∩ B)ᶜ := by
    ext n
    simp only [mem_symmDiff, mem_inter_iff, mem_union, mem_compl_iff]
    tauto
  have hs {A B : Set ℕ} (hA : FilterMiller.Real N A) (hB : FilterMiller.Real N B) :
      FilterMiller.Real N (symmDiff A B) := hsd ▸ hi (hu hA hB) (hc (hi hA hB))
  have hinter {A B : Set ℕ} (hA : FilterMiller.Real N A) (hB : FilterMiller.Real N B) :
      ofFun F (A ∩ B) =* ofFun F A ∩ ofFun F B := by
    refine (finite_iff fun n ↦ ?_).mp ((h.lifts.1 _ (st_mem_pow hA) _ (st_mem_pow hB) _
      (st_mem_pow (hi hA hB)) _ (hv hA).1 _ (hv hB).1 _ (hv (hi hA hB)).1 (hv hA).2 (hv hB).2
      (hv (hi hA hB)).2).2 fun n hn ↦ ?_)
    · simp only [zfNat_mem_st, mem_inter_iff]
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      simp only [zfNat_mem_st, mem_inter_iff]
  have hunion {A B : Set ℕ} (hA : FilterMiller.Real N A) (hB : FilterMiller.Real N B) :
      ofFun F (A ∪ B) =* ofFun F A ∪ ofFun F B := by
    refine (finite_iff fun n ↦ ?_).mp ((h.lifts.1 _ (st_mem_pow hA) _ (st_mem_pow hB) _
      (st_mem_pow (hu hA hB)) _ (hv hA).1 _ (hv hB).1 _ (hv (hu hA hB)).1 (hv hA).2 (hv hB).2
      (hv (hu hA hB)).2).1 fun n hn ↦ ?_)
    · simp only [zfNat_mem_st, mem_union]
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      simp only [zfNat_mem_st, mem_union]
  have hcompl {A : Set ℕ} (hA : FilterMiller.Real N A) : ofFun F Aᶜ =* (ofFun F A)ᶜ := by
    refine (finite_iff fun n ↦ ?_).mp (h.lifts.2.1 _ (st_mem_pow hA) _ (hv hA).1 _
      (st_mem_pow (hc hA)) _ (hv (hc hA)).1 (hv hA).2 (hv (hc hA)).2 fun n hn ↦ ?_)
    · simp only [zfNat_mem_st, mem_compl_iff]
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      simp only [zfNat_mem_st, mem_compl_iff]
  refine ⟨⟨fun A hA B hB ↦ hi hA hB, fun A hA B hB ↦ hs hA hB, fun A hA B hB ↦ hinter hA hB,
    fun A hA B hB ↦ hunion hA hB, fun A hA B hB ↦ ?_, fun A hA ↦ ?_⟩, fun A hA ↦ hreal hA,
    fun A hA ↦ ?_⟩
  · have h1 := almostEq_iff_eventually.mp (hinter (hu hA hB) (hc (hi hA hB)))
    have h2 := almostEq_iff_eventually.mp (hunion hA hB)
    have h3 := almostEq_iff_eventually.mp (hcompl (hi hA hB))
    have h4 := almostEq_iff_eventually.mp (hinter hA hB)
    rw [hsd, hsd, almostEq_iff_eventually]
    filter_upwards [h1, h2, h3, h4] with n h1 h2 h3 h4
    rw [h1, mem_inter_iff, mem_inter_iff, h2, h3, mem_compl_iff, mem_compl_iff, h4]
  · have h1 := h.lifts.2.2.1 _ (st_mem_pow hA) _ (hv hA).1 (hv hA).2
    have h2 (C : Set ℕ) (n : ℕ) : zfNat.{u} n ∉ st C ↔ (n ∈ C ↔ n ∈ (∅ : Set ℕ)) := by
      rw [zfNat_mem_st, mem_empty_iff_false, iff_false]
    rw [finite_iff (h2 A), finite_iff (h2 _)] at h1
    exact finite_iff_almostEq.trans (h1.symm.trans finite_iff_almostEq.symm)
  · obtain ⟨x, hx, x', -, hxx, hk⟩ := h.lifts.2.2.2 _ (st_mem_pow hA)
    obtain ⟨hxN, hxs⟩ := (mem_powersetIn omega_mem).mp hx
    refine ⟨rd ℕ x, show st _ ∈ N from (st_rd hxs).symm ▸ hxN, (finite_iff fun n ↦ ?_).mp hk⟩
    rw [ofFun, st_rd hxs, ← hval hxx, zfNat_mem_st, zfNat_mem_st]

end External

section Iteration

variable {M : CTM.{u}} {E F f α : ZFSet.{u}}

/-- The function computed at a stage from a guess `h` for the numbers of its values. -/
@[expose] noncomputable def decode (N : Set ZFSet.{u}) [TransitiveModel N] (E s α h : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ i ∈ α, ∃ j ∈ α, ZFSet.pair i j ∈ h ∧
    z = ZFSet.pair (realAt E s i) (realAt E s j))
      (ZFSet.prod (powersetIn N ZFSet.omega) (powersetIn N ZFSet.omega))

/-- The function computed from a guess belongs to the stage. -/
theorem RealNames.decode_mem (hE : RealNames M.carrier E) {N : Set ZFSet.{u}} [TransitiveModel N]
    (hN : M.carrier ⊆ N) {s h : ZFSet.{u}} (hs : s ∈ N) (hα : α ∈ aleph2In M.carrier)
    (hh : h ∈ N) : decode N E s α h ∈ N := by
  have h1 := hE.definable hN hs
  have hp := powersetIn_mem (omega_mem (M := N))
  have hαN := trans (hN aleph2In_mem) hα
  have hαs := isOrdinal_aleph2In.isTransitive _ hα
  have hd : Definable1 N (fun z ↦ ∃ i ∈ α, ∃ j ∈ α, ZFSet.pair i j ∈ h ∧
      ∃ x ∈ powersetIn N ZFSet.omega, ∃ y ∈ powersetIn N ZFSet.omega, z = ZFSet.pair x y ∧
        (∀ n ∈ (ZFSet.omega : ZFSet.{u}), n ∈ x ↔ i ∈ aleph2In M.carrier ∧ n ∈ realAt E s i) ∧
        ∀ n ∈ (ZFSet.omega : ZFSet.{u}), n ∈ y ↔ j ∈ aleph2In M.carrier ∧ n ∈ realAt E s j) := by
    zfdef [h1]
  have := sep_mem_of_definable hd (prod_mem hp hp)
  convert this using 1
  rw [decode]
  congr 1
  funext z
  refine propext (exists_congr fun i ↦ and_congr_right fun hi ↦ exists_congr fun j ↦
    and_congr_right fun hj ↦ and_congr_right fun _ ↦ ?_)
  have hm {i : ZFSet.{u}} (hi : i ∈ α) : realAt E s i ∈ powersetIn N ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨hE.realAt_mem hN hs (hαs hi), realAt_subset⟩
  have he {i x : ZFSet.{u}} (hi : i ∈ α) (hx : x ∈ powersetIn N ZFSet.omega)
      (h : ∀ n ∈ (ZFSet.omega : ZFSet.{u}), n ∈ x ↔ i ∈ aleph2In M.carrier ∧ n ∈ realAt E s i) :
      x = realAt E s i := ZFSet.ext fun n ↦
    ⟨fun hn ↦ ((h n (((mem_powersetIn omega_mem).mp hx).2 hn)).mp hn).2,
      fun hn ↦ (h n (realAt_subset hn)).mpr ⟨hαs hi, hn⟩⟩
  constructor
  · rintro rfl
    exact ⟨_, hm hi, _, hm hj, rfl, fun n _ ↦ (and_iff_right (hαs hi)).symm,
      fun n _ ↦ (and_iff_right (hαs hj)).symm⟩
  · rintro ⟨x, hx, y, hy, rfl, h2, h3⟩
    rw [he hi hx h2, he hj hy h3]

variable {B : Book M} {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)

/-- The functions `f` and `f'` in the ground model code the function `F` and preimages under `F`
modulo finite sets. -/
structure Coding (E F f f' : ZFSet.{u}) : Prop where
  /-- The first function belongs to the ground model. -/
  mem : f ∈ M.carrier
  /-- The second function belongs to the ground model. -/
  mem' : f' ∈ M.carrier
  /-- The first function is defined on `ω₂`. -/
  func : ZFSet.IsFunc (aleph2In M.carrier) (aleph2In M.carrier) f
  /-- The second function is defined on `ω₂`. -/
  func' : ZFSet.IsFunc (aleph2In M.carrier) (aleph2In M.carrier) f'
  /-- The first function gives the numbers of the values. -/
  value : ∀ i ∈ aleph2In M.carrier, realAt E (gs (G := G) B.index_top) (apply f i) =
    apply F (realAt E (gs (G := G) B.index_top) i)
  /-- The second function gives the numbers of preimages. -/
  preimage : ∀ i ∈ aleph2In M.carrier, ∃ k ∈ (ZFSet.omega : ZFSet.{u}),
    ∀ n ∈ (ZFSet.omega : ZFSet.{u}), k ∈ n →
      (n ∈ apply F (realAt E (gs (G := G) B.index_top) (apply f' i)) ↔
        n ∈ realAt E (gs (G := G) B.index_top) i)

/-- Each lifted automorphism in the last model is coded in the ground model. -/
theorem exists_coding (hE : RealNames M.carrier E) (hFm : F ∈ St hG B.index_top)
    (hF : ZFSet.IsFunc (powersetIn (St hG B.index_top) ZFSet.omega)
      (powersetIn (St hG B.index_top) ZFSet.omega) F)
    (hL : LiftsAut (powersetIn (St hG B.index_top) ZFSet.omega) ZFSet.omega F) :
    ∃ f f', Coding (M := M) (B := B) (G := G) E F f f' := by
  have hN := ground_subset hG B.index_top
  have hs := gs_mem hG B.index_top
  have h1 := hE.definable hN hs
  have h2 := hN (aleph2In_mem (M := M.carrier))
  have hp := powersetIn_mem (omega_mem (M := St hG B.index_top))
  have hm {i : ZFSet.{u}} (hi : i ∈ aleph2In M.carrier) :
      realAt E (gs (G := G) B.index_top) i ∈ powersetIn (St hG B.index_top) ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨hE.realAt_mem hN hs hi, realAt_subset⟩
  have he {i x : ZFSet.{u}} (hx : x ∈ powersetIn (St hG B.index_top) ZFSet.omega)
      (h : ∀ n ∈ (ZFSet.omega : ZFSet.{u}), n ∈ x ↔
        i ∈ aleph2In M.carrier ∧ n ∈ realAt E (gs (G := G) B.index_top) i)
      (hi : i ∈ aleph2In M.carrier) : x = realAt E (gs (G := G) B.index_top) i :=
    ZFSet.ext fun n ↦ ⟨fun hn ↦ ((h n (((mem_powersetIn omega_mem).mp hx).2 hn)).mp hn).2,
      fun hn ↦ (h n (realAt_subset hn)).mpr ⟨hi, hn⟩⟩
  obtain ⟨u, hu, huf, hus⟩ := exists_selector_of_definable h2 hp
    (P := fun i y ↦ ∃ x ∈ powersetIn (St hG B.index_top) ZFSet.omega, (∀ n ∈ (ZFSet.omega :
      ZFSet.{u}), n ∈ x ↔ i ∈ aleph2In M.carrier ∧ n ∈ realAt E (gs (G := G) B.index_top) i) ∧
        ZFSet.pair x y ∈ F) (by zfdef [h1]) fun i hi ↦
      ⟨_, apply_mem_codomain hF (hm hi), _, hm hi, fun n _ ↦ (and_iff_right hi).symm,
        (pair_mem_iff_apply hF (hm hi)).mpr rfl⟩
  obtain ⟨v, hv, hvf, hvs⟩ := exists_selector_of_definable h2 hp
    (P := fun i x ↦ ∃ y ∈ powersetIn (St hG B.index_top) ZFSet.omega, ZFSet.pair x y ∈ F ∧
      ∃ k ∈ (ZFSet.omega : ZFSet.{u}), ∀ n ∈ (ZFSet.omega : ZFSet.{u}), k ∈ n → (n ∈ y ↔
        i ∈ aleph2In M.carrier ∧ n ∈ realAt E (gs (G := G) B.index_top) i))
      (by zfdef [h1]) fun i hi ↦ by
    obtain ⟨x, hx, y, hy, hxy, k, hk, h⟩ := hL.2.2.2 _ (hm hi)
    exact ⟨x, hx, y, hy, hxy, k, hk, fun n hn hkn ↦ (h n hn hkn).trans (and_iff_right hi).symm⟩
  obtain ⟨f, hf, hff, hfs⟩ := hE.exists_code hG hu huf
  obtain ⟨f', hf', hff', hfs'⟩ := hE.exists_code hG hv hvf
  refine ⟨f, f', hf, hf', hff, hff', fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨x, hx, h3, h4⟩ := hus i hi
    rw [hfs i hi, ← he hx h3 hi]
    exact (pair_mem_iff_apply hF hx).mp h4
  · obtain ⟨y, hy, h3, k, hk, h4⟩ := hvs i hi
    refine ⟨k, hk, fun n hn hkn ↦ ?_⟩
    rw [hfs' i hi, ← (pair_mem_iff_apply hF (apply_mem_codomain hvf hi)).mp h3, h4 n hn hkn,
      and_iff_right hi]

/-- The closure test for the reflection of a coded function. -/
@[expose] def CodeClosed (M : Set ZFSet.{u}) [TransitiveModel M] (E f f' x y : ZFSet.{u}) : Prop :=
  RealClosed M E x y ∧ (∀ i ∈ x, ∃ j ∈ y, ZFSet.pair i j ∈ f) ∧
    ∀ i ∈ x, ∃ j ∈ y, ZFSet.pair i j ∈ f'

theorem Coding.closureTest {f f' : ZFSet.{u}} (hE : RealNames M.carrier E)
    (h : Coding (M := M) (B := B) (G := G) E F f f') (hCH : CHIn M.carrier) :
    ClosureTest M.carrier (CodeClosed M.carrier E f f') := by
  have h1 := h.mem
  have h2 := h.mem'
  exact (hE.closureTest hCH).and ((ClosureTest.of_bound (R := fun i j ↦ ZFSet.pair i j ∈ f)
    (by zfdef) fun i hi ↦ ⟨_, apply_mem_codomain h.func hi,
      (pair_mem_iff_apply h.func hi).mpr rfl⟩).and (ClosureTest.of_bound
        (R := fun i j ↦ ZFSet.pair i j ∈ f') (by zfdef) fun i hi ↦
          ⟨_, apply_mem_codomain h.func' hi, (pair_mem_iff_apply h.func' hi).mpr rfl⟩))

/-- **Reflection.** A coded lifted automorphism reflects to each closed stage of uncountable
cofinality, and its restriction to the stage is computed there from the code. -/
theorem Coding.reflectsTo {f f' : ZFSet.{u}} (hE : RealNames M.carrier E)
    (h : Coding (M := M) (B := B) (G := G) E F f f')
    (hF : ZFSet.IsFunc (powersetIn (St hG B.index_top) ZFSet.omega)
      (powersetIn (St hG B.index_top) ZFSet.omega) F)
    (hL : LiftsAut (powersetIn (St hG B.index_top) ZFSet.omega) ZFSet.omega F)
    (hα : α ∈ aleph2In M.carrier) (hb : CountablyBounded M.carrier α)
    (hcl : ClosedFor (CodeClosed M.carrier E f f') α) :
    ReflectsTo (St hG (B.index_lt hα)) F ∧ below (St hG (B.index_lt hα)) F =
      decode (St hG (B.index_lt hα)) E (gs (G := G) (B.index_lt hα)) α (restrict f α) := by
  have hN := ground_subset hG (B.index_lt hα)
  have hs := gs_mem hG (B.index_lt hα)
  have hαs := isOrdinal_aleph2In.isTransitive _ hα
  have hαM := trans aleph2In_mem hα
  have hm : St hG (B.index_lt hα) ⊆ St hG B.index_top :=
    st_mono hG B.index_top (B.index_lt hα) hαs
  have hRC : ClosedFor (RealClosed M.carrier E) α := hcl.mono fun _ _ h ↦ h.1
  have hr {i : ZFSet.{u}} (hi : i ∈ α) := hE.realAt_stage hG hα hRC hi
  have hp {i : ZFSet.{u}} (hi : i ∈ α) : realAt E (gs (G := G) B.index_top) i ∈
      powersetIn (St hG (B.index_lt hα)) ZFSet.omega :=
    hr hi ▸ (mem_powersetIn omega_mem).mpr ⟨hE.realAt_mem hN hs (hαs hi), realAt_subset⟩
  have hx {x : ZFSet.{u}} (hx : x ∈ powersetIn (St hG (B.index_lt hα)) ZFSet.omega) :
      ∃ i ∈ α, realAt E (gs (G := G) B.index_top) i = x := by
    obtain ⟨h1, h2⟩ := (mem_powersetIn omega_mem).mp hx
    obtain ⟨i, hi, he⟩ := hE.exists_realAt_stage hG hα hb hRC h1 h2
    exact ⟨i, hi, hr hi ▸ he⟩
  have hfα {i : ZFSet.{u}} (hi : i ∈ α) : apply f i ∈ α := by
    obtain ⟨γ, -, hiγ, h1⟩ := hcl i hi
    obtain ⟨j, hj, h2⟩ := h1.2.1 i hiγ
    exact (pair_mem_iff_apply h.func (hαs hi)).mp h2 ▸ hj
  have hfα' {i : ZFSet.{u}} (hi : i ∈ α) : apply f' i ∈ α := by
    obtain ⟨γ, -, hiγ, h1⟩ := hcl i hi
    obtain ⟨j, hj, h2⟩ := h1.2.2 i hiγ
    exact (pair_mem_iff_apply h.func' (hαs hi)).mp h2 ▸ hj
  have hdec : below (St hG (B.index_lt hα)) F =
      decode (St hG (B.index_lt hα)) E (gs (G := G) (B.index_lt hα)) α (restrict f α) := by
    ext z
    rw [below, decode, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ ?_
    obtain ⟨x, hx1, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    constructor
    · intro hxy
      obtain ⟨i, hi, rfl⟩ := hx hx1
      refine ⟨i, hi, apply f i, hfα hi, pair_mem_restrict.mpr
        ⟨(pair_mem_iff_apply h.func (hαs hi)).mpr rfl, hi⟩, ?_⟩
      rw [hr hi, hr (hfα hi), h.value i (hαs hi),
        ← (pair_mem_iff_apply hF (powersetIn_mono hm hx1)).mp hxy]
    · rintro ⟨i, hi, j, hj, hij, he⟩
      obtain rfl := (pair_mem_iff_apply h.func (hαs hi)).mp (pair_mem_restrict.mp hij).1
      rw [he, hr hi, hr hj, h.value i (hαs hi)]
      exact (pair_mem_iff_apply hF (powersetIn_mono hm (hp hi))).mpr rfl
  refine ⟨.of_closed hm hF hL ?_ (fun x hx1 ↦ ?_) fun y hy ↦ ?_, hdec⟩
  · rw [hdec]
    exact hE.decode_mem hN hs hα (hN (restrict_mem h.mem hαM))
  · obtain ⟨i, hi, rfl⟩ := hx hx1
    exact h.value i (hαs hi) ▸ hp (hfα hi)
  · obtain ⟨i, hi, rfl⟩ := hx hy
    exact ⟨_, hp (hfα' hi), h.preimage i (hαs hi)⟩

/-- **Guessing automorphisms.** Let `M` satisfy GCH and the diamond principle for stationary
systems. There are in `M` an enumeration `E` of names for reals and a sequence `g` such that, for
each finite support iteration of length `ω₂` and each generic filter, each lifted automorphism `F`
of the last model, and each closure test `P`, some closed stage `α` of uncountable cofinality has
the following properties: `F` reflects to the stage `α`, the restriction is computed in this stage
from the guess `g α`, and `α` is a limit of closed stages of uncountable cofinality to which `F`
reflects. -/
theorem exists_guess (hGCH : GCHIn M.carrier) (hD : DiamondStatIn M.carrier) :
    ∃ E g, RealNames M.carrier E ∧ g ∈ M.carrier ∧
      ZFSet.IsFunc (aleph2In M.carrier)
        (powersetIn M.carrier (ZFSet.prod (aleph2In M.carrier) (aleph2In M.carrier))) g ∧
      ∀ (B : Book M) (G : Set ZFSet.{u}) (hG : IsGeneric (B.poset B.index_top) G),
        ∀ F ∈ St hG B.index_top,
          ZFSet.IsFunc (powersetIn (St hG B.index_top) ZFSet.omega)
            (powersetIn (St hG B.index_top) ZFSet.omega) F →
          LiftsAut (powersetIn (St hG B.index_top) ZFSet.omega) ZFSet.omega F →
          ∀ P, ClosureTest M.carrier P →
            ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded M.carrier α ∧ ClosedFor P α ∧
              ReflectsTo (St hG (B.index_lt hα)) F ∧
              below (St hG (B.index_lt hα)) F = decode (St hG (B.index_lt hα)) E
                (gs (G := G) (B.index_lt hα)) α (apply g α) ∧
              ∀ β ∈ α, ∃ μ ∈ α, ∃ hμ : μ ∈ aleph2In M.carrier, β ∈ μ ∧
                CountablyBounded M.carrier μ ∧ ClosedFor P μ ∧
                  ReflectsTo (St hG (B.index_lt hμ)) F := by
  obtain ⟨E, hE⟩ := exists_realNames hGCH
  obtain ⟨g, hg, hgf, hgs⟩ := exists_guessing_sequence hD
  refine ⟨E, g, hE, hg, hgf, fun B G hG F hFm hF hL P hP ↦ ?_⟩
  obtain ⟨f, f', hc⟩ := exists_coding hG hE hFm hF hL
  have h1 := (hc.closureTest hE (gchIn_implies_chIn hGCH)).and hP
  have h2 := h1.and h1.limit
  obtain ⟨α, hα, hb, hcl, hgα⟩ := hgs f hc.mem hc.func _ h2.definable h2.cofinal h2.mono
  have hcl : ClosedFor (fun x y ↦ (CodeClosed M.carrier E f f' x y ∧ P x y) ∧
      ∃ μ ∈ y, x ∈ μ ∧ CountablyBounded M.carrier μ ∧
        ClosedFor (fun x y ↦ CodeClosed M.carrier E f f' x y ∧ P x y) μ) α := hcl
  obtain ⟨h3, h4⟩ := hc.reflectsTo hG hE hF hL hα hb (hcl.mono fun _ _ h ↦ h.1.1)
  refine ⟨α, hα, hb, hcl.mono fun _ _ h ↦ h.1.2, h3, hgα ▸ h4, fun β hβ ↦ ?_⟩
  obtain ⟨γ, -, hβγ, -, μ, hμ, hγμ, hbμ, hclμ⟩ := hcl β hβ
  have hμ2 := isOrdinal_aleph2In.isTransitive _ hα hμ
  exact ⟨μ, hμ, hμ2, (isOrdinal_aleph2In.mem hμ2).isTransitive _ hγμ hβγ, hbμ,
    hclμ.mono fun _ _ h ↦ h.2, (hc.reflectsTo hG hE hF hL hμ2 hbμ (hclμ.mono fun _ _ h ↦ h.1)).1⟩

/-- Some countable transitive model satisfies the hypotheses of `exists_guess`. -/
theorem exists_ctm_diamond : ∃ M : CTM.{u}, GCHIn M.carrier ∧ DiamondStatIn M.carrier :=
  let ⟨M, h1, h2, _⟩ := exists_ctm_constructible.{u}
  ⟨M, h2, diamondStatIn_of_satisfies_axL h1⟩

/-- **Killing at a reflecting stage.** Let the lifted automorphism `F` of the last model reflect to
the stages `μ ⊆ α`, and let the stage `α` contain a Cohen real over the stage `μ`. Let a tower with
members almost disjoint from `E₀`, and a name `Y`, be in the stage `μ`. If no relation in the stage
`μ` induces `F` on the subsets of `E₀` in this stage, then the stage `α` contains a set which codes
the tower, all finite changes of which decide `Y`, and such that no finite change gives by `Y` the
trace on `F E₀` of the image of `X ∩ E₀`. -/
theorem ReflectsTo.exists_killing {μ : ZFSet.{u}} (hμ : B.Index μ) (hα : B.Index α) (hμα : μ ⊆ α)
    (hF : Forcing.IsFunction F) (h : ReflectsTo (St hG hμ) F) (h' : ReflectsTo (St hG hα) F)
    {t : ℕ → Cond} {E₀ x : Set ℕ} {Y : Name} (ht : TowerIn (St hG hμ) t)
    (hE₀ : FilterMiller.Real (St hG hμ) E₀) (hf : ∀ k, ((t k).1 ∩ E₀).Finite)
    (hx : CohenOver (St hG hμ) x) (hxα : FilterMiller.Real (St hG hα) x)
    (hY : NameIn (St hG hμ) t Y) (hc : Y.Coherent (towerPoset (range t)))
    (hd : ∀ j, ∀ p ∈ towerPoset (range t), ∃ q ∈ towerPoset (range t), Extends q p ∧
      (Y.yes q j ∨ Y.no q j))
    (hn : ¬ ∃ g : ℕ → Set ℕ, FilterMiller.Real (St hG hμ) {p : ℕ × ℕ | p.2 ∈ g p.1} ∧
      (∀ i, (g i).Finite) ∧ ∀ Δ, FilterMiller.Real (St hG hμ) Δ → Δ ⊆ E₀ →
        addMap g Δ =* ofFun F Δ) :
    ∃ X, FilterMiller.Real (St hG hα) X ∧ Codes X (range t) ∧
      (∀ X', (symmDiff X X').Finite → Y.Decided (towerPoset (range t)) X') ∧
      ∀ ρ : Set ℕ, ρ.Finite → ¬ ofFun F (X ∩ E₀) =*
        Y.val (towerPoset (range t)) (symmDiff X ρ) ∩ ofFun F E₀ :=
  let ⟨_, h1, h2⟩ := h.partialAut hF
  ht.exists_killing hE₀ hf (st_mono hG hα hμ hμα) hx hxα hY hc hd (h'.partialAut hF).1 h1 h2 hn

end Iteration

end TopologyByExample.TrivialAutomorphisms
