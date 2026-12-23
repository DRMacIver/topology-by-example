/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.Forcing.Examples.CountablyClosedForcing
public import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.IndependentSplitting.Ultrafilter
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset
import TopologyByExample.Forcing.Precaliber.Toolkit
import all TopologyByExample.Forcing.Layer010

/-!
# Infinite sets of natural numbers modulo finite sets

The infinite subsets of `ω` in a transitive model, ordered by almost inclusion, form a countably
closed poset. It satisfies the isomorphism condition for proper posets. A generic filter contains
a lower bound of each of its countable subsets in the extension.

* `infPoset`: the poset.
* `infPoset_isCountablyClosed`, `isPicIn_infPoset`.
* `exists_lower_generic`: lower bounds of countable subsets of the generic filter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel ProperIteration CccPrecaliber

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b c f x y α : ZFSet.{u}}

/-- The infinite sets of natural numbers in the model. -/
noncomputable def infs (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep IsInfiniteSubOmega (powersetIn V ZFSet.omega)

theorem infs_mem : infs V ∈ V :=
  sep_mem_of_definable definable1_infiniteSubOmega (powersetIn_mem omega_mem)

theorem mem_infs : a ∈ infs V ↔ a ∈ V ∧ IsInfiniteSubOmega a := by
  rw [infs, ZFSet.mem_sep, mem_powersetIn omega_mem]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, h.2.1⟩, h.2⟩⟩

theorem infs_sub : infs V ⊆ powersetIn V ZFSet.omega := ZFSet.sep_subset

theorem infs_omega (h : a ∈ infs V) : a ⊆ ZFSet.omega := (mem_infs.mp h).2.1

theorem omega_mem_infs : ZFSet.omega ∈ infs V :=
  mem_infs.mpr ⟨omega_mem, fun _ h ↦ h,
    fun N hN ↦ ⟨insert N N, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩

/-- A set of the model which almost contains an infinite set is infinite. -/
theorem infs_mono (h : a ∈ infs V) (hb : b ∈ powersetIn V ZFSet.omega) (hab : AlmostSubset a b) :
    b ∈ infs V :=
  let hb := (mem_powersetIn omega_mem).mp hb
  mem_infs.mpr ⟨hb.1, (mem_infs.mp h).2.mono_almost hab hb.2⟩

/-- The infinite sets of natural numbers, ordered by almost inclusion. -/
noncomputable def infPoset (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V where
  P := infs V
  le := ZFSet.sep (fun z ↦ ∃ a ∈ infs V, ∃ b ∈ infs V, z = ZFSet.pair a b ∧ AlmostSubset a b)
    (ZFSet.prod (infs V) (infs V))
  one := ZFSet.omega
  P_mem := infs_mem
  le_mem := by
    have hi := infs_mem (V := V)
    have h := definable2_almostSubset (M := V)
    exact sep_mem_of_definable (by zfdef [h]) (prod_mem hi hi)
  one_mem := omega_mem
  one_mem_P := omega_mem_infs
  le_subset := ZFSet.sep_subset
  le_refl a ha := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ha⟩, a, ha, a, ha, rfl,
    .of_subset fun _ h ↦ h⟩
  le_trans a b c h h' := by
    obtain ⟨-, a, ha, b, -, h₁, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨-, b', -, c, hc, h₂, h'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hc⟩, _, ha, _, hc, rfl,
      h.trans h' (infs_omega ha)⟩
  le_one a ha := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, omega_mem_infs⟩, a, ha, _,
    omega_mem_infs, rfl, .of_subset (infs_omega ha)⟩

theorem infPoset_le : (infPoset V).Le a b ↔ a ∈ infs V ∧ b ∈ infs V ∧ AlmostSubset a b := by
  change ZFSet.pair a b ∈ (infPoset V).le ↔ _
  dsimp only [infPoset]
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h, h', hs⟩ ↦
    ⟨ZFSet.pair_mem_prod.mpr ⟨h, h'⟩, a, h, b, h', rfl, hs⟩⟩
  rintro ⟨-, a, ha, b, hb, h, hs⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact ⟨ha, hb, hs⟩

/-- Finitely many values of a function with values in a directed set of conditions have a common
lower bound in the set. -/
theorem exists_lower_finite {G : Set ZFSet.{u}} (h1 : ∃ q, q ∈ G)
    (hd : ∀ p ∈ G, ∀ q ∈ G, ∃ r ∈ G, (infPoset V).Le r p ∧ (infPoset V).Le r q)
    {L : Set ZFSet.{u}} (hL : L.Finite) {F : ZFSet.{u} → ZFSet.{u}} (hF : ∀ ξ ∈ L, F ξ ∈ G) :
    ∃ q ∈ G, ∀ ξ ∈ L, (infPoset V).Le q (F ξ) := by
  induction L, hL using Set.Finite.induction_on with
  | empty => exact let ⟨q, hq⟩ := h1; ⟨q, hq, fun _ h ↦ h.elim⟩
  | @insert x s _ _ ih =>
    obtain ⟨q, hq, h⟩ := ih fun ξ hξ ↦ hF ξ (.inr hξ)
    obtain ⟨r, hr, hrq, hrx⟩ := hd q hq _ (hF x (.inl rfl))
    refine ⟨r, hr, fun ξ hξ ↦ ?_⟩
    rcases hξ with rfl | hξ
    exacts [hrx, (infPoset V).le_trans hrq (h ξ hξ)]

/-- An infinite set which is almost contained in each value of a function on a finite set has
arbitrarily large members in the intersection of the values. -/
theorem often_inter {q m : ZFSet.{u}} (hq : q ∈ infs V) {L : Set ZFSet.{u}} (hL : L.Finite)
    {F : ZFSet.{u} → ZFSet.{u}} (hF : ∀ ξ ∈ L, AlmostSubset q (F ξ)) (hm : m ∈ ZFSet.omega) :
    ∃ j ∈ q, m ∈ j ∧ ∀ ξ ∈ L, j ∈ F ξ := by
  have : ∃ N ∈ ZFSet.omega, ∀ j ∈ q, N ∈ j → m ∈ j ∧ ∀ ξ ∈ L, j ∈ F ξ := by
    induction L, hL using Set.Finite.induction_on with
    | empty => exact ⟨m, hm, fun j _ h ↦ ⟨h, fun _ h ↦ h.elim⟩⟩
    | @insert x s _ _ ih =>
      obtain ⟨N, hN, h⟩ := ih fun ξ hξ ↦ hF ξ (.inr hξ)
      obtain ⟨N', hN', h'⟩ := hF x (.inl rfl)
      obtain ⟨c, hc, hd⟩ := omega_max hN hN'
      refine ⟨c, hc, fun j hj hcj ↦ ?_⟩
      obtain ⟨h₁, h₂⟩ := hd _ (infs_omega hq hj) hcj
      refine ⟨(h j hj h₁).1, fun ξ hξ ↦ ?_⟩
      rcases hξ with rfl | hξ
      exacts [h' j hj h₂, (h j hj h₁).2 ξ hξ]
  obtain ⟨N, hN, h⟩ := this
  obtain ⟨j, hj, hNj⟩ := (mem_infs.mp hq).2.2 N hN
  exact ⟨j, hj, h j hj hNj⟩

private theorem pair_iff {A B F : ZFSet.{u}} (hF : ZFSet.IsFunc A B F) (hx : x ∈ A) :
    ZFSet.pair x y ∈ F ↔ y = apply F x :=
  ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hF) h).symm, fun h ↦ h ▸
    pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hx)⟩

/-- A countable family of infinite sets of which any finitely many have a common lower bound has
one lower bound. -/
theorem exists_lower (hα : α ∈ aleph1In V) (hf : f ∈ V) (hff : ZFSet.IsFunc α (infs V) f)
    (h : ∀ L : Set ZFSet.{u}, L.Finite → L ⊆ {ξ | ξ ∈ α} → ∃ q ∈ infs V,
      ∀ ξ ∈ L, AlmostSubset q (apply f ξ)) :
    ∃ q ∈ infs V, ∀ ξ ∈ α, AlmostSubset q (apply f ξ) := by
  have h1 := aleph1In_mem (M := V)
  obtain ⟨S, hS, hSi, -, hSf⟩ := IndependentSplitting.exists_pseudointersection hα hf
    (omega_mem (M := V)) fun L hL hLα m hm ↦ by
      obtain ⟨q, hq, hqL⟩ := h {ξ | ξ ∈ L} (finite_of_mem_fin h1 hL) fun _ h ↦ hLα h
      obtain ⟨j, hj, hmj, hjL⟩ := often_inter hq (finite_of_mem_fin h1 hL) hqL hm
      refine ⟨j, infs_omega hq hj, hmj, infs_omega hq hj, fun ξ hξ B _ hB ↦ ?_⟩
      rw [(pair_iff hff (hLα hξ)).mp hB]
      exact hjL ξ hξ
  refine ⟨S, mem_infs.mpr ⟨hS, hSi⟩, fun ξ hξ ↦ ?_⟩
  exact hSf ξ hξ _ (infs_sub (apply_mem_codomain hff hξ)) ((pair_iff hff hξ).mpr rfl)

/-- A decreasing sequence of countable length of infinite sets below `b` has a lower bound below
`b`. -/
theorem exists_lower_chain (hα : α ∈ aleph1In V) (hf : f ∈ V)
    (hff : ZFSet.IsFunc α (infs V) f) (hb : b ∈ infs V)
    (hle : ∀ ξ ∈ α, AlmostSubset (apply f ξ) b)
    (hd : ∀ η ∈ α, ∀ ξ ∈ η, AlmostSubset (apply f η) (apply f ξ)) :
    ∃ q ∈ infs V, AlmostSubset q b ∧ ∀ ξ ∈ α, AlmostSubset q (apply f ξ) := by
  have hαo := isOrdinal_aleph1In.mem hα
  by_cases hne : ∃ ξ, ξ ∈ α
  swap
  · exact ⟨b, hb, .of_subset fun _ h ↦ h, fun ξ hξ ↦ (hne ⟨ξ, hξ⟩).elim⟩
  obtain ⟨ζ, hζ⟩ := hne
  have hm {ξ : ZFSet.{u}} (hξ : ξ ∈ α) : apply f ξ ∈ (infPoset V).P := apply_mem_codomain hff hξ
  have hlt {ξ η : ZFSet.{u}} (hη : η ∈ α) (hξ : ξ ∈ η) :
      (infPoset V).Le (apply f η) (apply f ξ) :=
    infPoset_le.mpr ⟨hm hη, hm (hαo.isTransitive _ hη hξ), hd η hη ξ hξ⟩
  obtain ⟨q, hq, h⟩ := exists_lower hα hf hff fun L hL hLα ↦ by
    obtain ⟨_, ⟨ξ, hξ, rfl⟩, h⟩ := exists_lower_finite (V := V) (G := {y | ∃ ξ ∈ α, apply f ξ = y})
      ⟨_, ζ, hζ, rfl⟩ (by
        rintro _ ⟨ξ, hξ, rfl⟩ _ ⟨η, hη, rfl⟩
        rcases (hαo.mem hξ).mem_trichotomous (hαo.mem hη) with h | rfl | h
        · exact ⟨_, ⟨η, hη, rfl⟩, hlt hη h, (infPoset _).le_refl _ (hm hη)⟩
        · exact ⟨_, ⟨ξ, hξ, rfl⟩, (infPoset _).le_refl _ (hm hξ), (infPoset _).le_refl _ (hm hξ)⟩
        · exact ⟨_, ⟨ξ, hξ, rfl⟩, (infPoset _).le_refl _ (hm hξ), hlt hξ h⟩) hL
      (F := apply f) fun ξ hξ ↦ ⟨ξ, hLα hξ, rfl⟩
    exact ⟨_, hm hξ, fun η hη ↦ (infPoset_le.mp (h η hη)).2.2⟩
  exact ⟨q, hq, (h ζ hζ).trans (hle ζ hζ) (infs_omega hq), h⟩

/-- **The poset of infinite sets modulo finite sets is countably closed.** -/
theorem infPoset_isCountablyClosed : IsCountablyClosedIn V (infPoset V) := by
  refine (isCountablyClosedIn_iff_isSigmaClosed _).mpr fun s hs hsf hd ↦ ?_
  have hm (n : ℕ) : apply s (zfNat n) ∈ infs V := apply_mem_codomain hsf (zfNat_mem_omega n)
  have hle {m n : ℕ} (h : m ≤ n) : (infPoset V).Le (apply s (zfNat n)) (apply s (zfNat m)) := by
    induction n, h using Nat.le_induction with
    | base => exact (infPoset V).le_refl _ (hm m)
    | succ n _ ih => exact (infPoset V).le_trans (hd n) ih
  obtain ⟨q, hq, h⟩ := exists_lower omega_mem_aleph1In hs hsf fun L hL hLω ↦ by
    obtain ⟨q, ⟨n, rfl⟩, h⟩ := exists_lower_finite (V := V)
      (G := Set.range fun n : ℕ ↦ apply s (zfNat n)) ⟨_, 0, rfl⟩ (by
        rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
        exact ⟨_, ⟨max m n, rfl⟩, hle (le_max_left _ _), hle (le_max_right _ _)⟩) hL
      (F := apply s) fun ξ hξ ↦ let ⟨n, hn⟩ := mem_omega_iff.mp (hLω hξ); ⟨n, hn ▸ rfl⟩
    exact ⟨_, hm n, fun ξ hξ ↦ (infPoset_le.mp (h ξ hξ)).2.2⟩
  exact ⟨q, hq, fun n ↦ infPoset_le.mpr ⟨hq, hm n, h _ (zfNat_mem_omega n)⟩⟩

/-- **The poset of infinite sets modulo finite sets satisfies the isomorphism condition for proper
posets.** -/
theorem isPicIn_infPoset : IsPicIn V (infPoset V) := by
  exact isPicIn_of_countable (isProperIn_of_isCountablyClosed _ infPoset_isCountablyClosed)
    fun a ha ↦ subset_mem_heredCardLtIn_of_mem aleph1In_mem isRegularCardinalIn_aleph1In.1
      (mem_infs.mp ha).1 (omega_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In.1
        omega_mem_aleph1In) (infs_omega ha)

section Generic

variable (M : CTM.{u})

/-- If a larger model has no new sequences of members of `A`, then it has no new functions on a
countable ordinal with values in `A`. -/
theorem func_mem_of_sequences {K L : Set ZFSet.{u}} [TransitiveModel K] [TransitiveModel L]
    (hsub : K ⊆ L) {A : ZFSet.{u}} (hA : A ∈ K)
    (hs : ∀ g ∈ L, ZFSet.IsFunc ZFSet.omega A g → g ∈ K) (hα : α ∈ aleph1In K)
    (hf : f ∈ L) (hff : ZFSet.IsFunc α A f) : f ∈ K := by
  have hω := omega_mem (M := K)
  have hαM := trans aleph1In_mem hα
  by_cases hne : ∃ ξ, ξ ∈ α
  swap
  · obtain rfl : f = ∅ := ZFSet.ext fun z ↦ ⟨fun hz ↦ by
      obtain ⟨ξ, hξ, _⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact (hne ⟨ξ, hξ⟩).elim, fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
    exact empty_mem _
  obtain ⟨ξ₀, hξ₀⟩ := hne
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hαM hω hξ₀
    (isCountableIn_of_mem_aleph1In hα)
  have hg := hs (compFunc ZFSet.omega α A e f)
    (compFunc_mem (hsub hω) (hsub hαM) (hsub hA) (hsub he) hf) (isFunc_compFunc hef hff)
  have h : f = ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ ξ ∈ α, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
      ZFSet.pair n ξ ∈ e ∧ ZFSet.pair n y ∈ compFunc ZFSet.omega α A e f) (ZFSet.prod α A) := by
    ext z
    rw [ZFSet.mem_sep]
    constructor
    · intro hz
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      obtain ⟨n, hn, hnξ⟩ := hes ξ hξ
      exact ⟨hff.1 hz, n, hn, ξ, hξ, y, hy, rfl, hnξ, pair_mem_compFunc.mpr
        ⟨hn, hy, ξ, hξ, hnξ, hz⟩⟩
    · rintro ⟨-, n, hn, ξ, hξ, y, hy, rfl, hnξ, h⟩
      obtain ⟨-, -, ξ', -, h₁, h₂⟩ := pair_mem_compFunc.mp h
      rwa [(isFunction_of_isFunc hef).2 n ξ ξ' hnξ h₁]
  rw [h]
  generalize compFunc ZFSet.omega α A e f = g at hg
  exact sep_mem_of_definable (by zfdef) (prod_mem hαM hA)

/-- Countably closed forcing adds no function on a countable ordinal with values in a set of the
ground model. -/
theorem closed_func_mem {P : ForcingPoset M.carrier} (hP : IsCountablyClosedIn M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hα : α ∈ aleph1In M.carrier) {A : ZFSet.{u}}
    (hA : A ∈ M.carrier) (hf : f ∈ (M.extend _ hG).carrier) (hff : ZFSet.IsFunc α A f) :
    f ∈ M.carrier :=
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  func_mem_of_sequences hsub hA (fun g hg hgf ↦ countablyClosed_no_new_funs_omega M P hP hG hA g
    ((mem_funsIn omega_mem (hsub hA)).mpr ⟨hg, hgf⟩)) hα hf hff

variable {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U)

include hU

/-- **A countable part of the generic filter has a lower bound in the filter.** -/
theorem exists_lower_generic (hα : α ∈ aleph1In M.carrier) (hf : f ∈ (M.extend _ hU).carrier)
    (hff : ZFSet.IsFunc α (infs M.carrier) f) (hfU : ∀ ξ ∈ α, apply f ξ ∈ U) :
    ∃ q ∈ U, ∀ ξ ∈ α, AlmostSubset q (apply f ξ) := by
  have hω := omega_mem (M := M.carrier)
  have hi := infs_mem (V := M.carrier)
  have h1 := aleph1In_mem (M := M.carrier)
  have hαM := trans h1 hα
  replace hf := closed_func_mem M infPoset_isCountablyClosed hU hα hi hf hff
  have hfin := b3FinSubsetsIn_mem h1
  have halm := definable2_almostSubset (M := M.carrier)
  let D := ZFSet.sep (fun q ↦ (∀ ξ ∈ α, ∀ B ∈ infs M.carrier, ZFSet.pair ξ B ∈ f →
      AlmostSubset q B) ∨ ∃ L ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier), L ⊆ α ∧
      ∃ m ∈ ZFSet.omega, ∀ j ∈ q, m ∈ j → ∃ ξ ∈ L, ∃ B ∈ infs M.carrier,
        ZFSet.pair ξ B ∈ f ∧ j ∉ B) (infs M.carrier)
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef [halm]) hi
  obtain ⟨q, hq, hqD⟩ := hU.meets_dense D hD fun b hb ↦ by
    replace hb : b ∈ infs M.carrier := hb
    by_cases h : ∃ L ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier), L ⊆ α ∧
      ∃ m ∈ ZFSet.omega, ∀ j ∈ b, m ∈ j → ∃ ξ ∈ L, ∃ B ∈ infs M.carrier,
        ZFSet.pair ξ B ∈ f ∧ j ∉ B
    · exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, .inr h⟩, (infPoset _).le_refl _ hb⟩
    push Not at h
    obtain ⟨S, hS, hSi, hSb, hSf⟩ := IndependentSplitting.exists_pseudointersection hα hf
      (mem_infs.mp hb).1 fun L hL hLα m hm ↦ by
        obtain ⟨j, hj, hmj, h⟩ := h L hL hLα m hm
        refine ⟨j, infs_omega hb hj, hmj, hj, fun ξ hξ B _ hB ↦ h ξ hξ B ?_ hB⟩
        exact (ZFSet.pair_mem_prod.mp (hff.1 hB)).2
    have hS' : S ∈ infs M.carrier := mem_infs.mpr ⟨hS, hSi⟩
    exact ⟨S, ZFSet.mem_sep.mpr ⟨hS', .inl fun ξ hξ B hB h ↦ hSf ξ hξ B (infs_sub hB) h⟩,
      infPoset_le.mpr ⟨hS', hb, .of_subset hSb⟩⟩
  refine ⟨q, hq, fun ξ hξ ↦ ?_⟩
  obtain ⟨hqi, h | ⟨L, hL, hLα, m, hm, h⟩⟩ := ZFSet.mem_sep.mp hqD
  · exact h ξ hξ _ (apply_mem_codomain hff hξ) ((pair_iff hff hξ).mpr rfl)
  have hLf := finite_of_mem_fin h1 hL
  obtain ⟨r', hr', hrL⟩ := exists_lower_finite (V := M.carrier) ⟨q, hq⟩
    (fun p hp q hq ↦ hU.directed hp hq) hLf fun ξ hξ ↦ hfU ξ (hLα hξ)
  obtain ⟨r, -, hrr, hrq⟩ := hU.directed hr' hq
  obtain ⟨hr, -, N, hN, hNq⟩ := infPoset_le.mp hrq
  obtain ⟨c, hc, hd⟩ := omega_max hm hN
  obtain ⟨j, hj, hcj, hjL⟩ := often_inter hr hLf
    (fun ξ hξ ↦ (infPoset_le.mp ((infPoset _).le_trans hrr (hrL ξ hξ))).2.2) hc
  obtain ⟨hmj, hNj⟩ := hd _ (infs_omega hr hj) hcj
  obtain ⟨ζ, hζ, B, -, hB, hjB⟩ := h j (hNq j hj hNj) hmj
  exact (hjB ((pair_iff hff (hLα hζ)).mp hB ▸ hjL ζ hζ)).elim

end Generic

end TopologyByExample.SymmetricSystems
