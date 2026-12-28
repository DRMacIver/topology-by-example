/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitReflect
import Mathlib.Algebra.Order.Algebra
import Mathlib.Algebra.Order.Field.Power
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.EReal.Inv
import Mathlib.Geometry.Convex.ConvexSpace.Defs
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sequence.Finite
import TopologyByExample.Forcing.Submodels.CountableModel

/-!
# Wide families and finite choices in elementary submodels

A family of triples `((d, q), a)` is wide if for each countable set `Q` it has a member such that
`d` is not in `Q` and `a` is disjoint from `Q`. We prove two principles for definable relations. The
first one says that a section of a family is wide if it has one member which avoids a suitable
countable elementary submodel containing the parameter of the section. By the second one the finite
sequences of members of a family with definable relations between them can be found in suitable
elementary submodels which contain the parameter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit

/-- The family `F` of triples `((d, q), a)` has for each countable set a member avoiding it. -/
@[expose] def WideFam (V : Set ZFSet.{u}) (F : ZFSet.{u}) : Prop :=
  ∀ Q ∈ V, IsCountableIn V Q → ∃ d q a, ZFSet.pair (ZFSet.pair d q) a ∈ F ∧ d ∉ Q ∧ ∀ x ∈ a, x ∉ Q

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A F I U W : ZFSet.{u}}

/-- **Wide sections.** If a section of a family at a parameter in a suitable submodel has a member
avoiding the submodel, then the section is wide. -/
theorem exists_wide_code (hI : I ∈ V) (hU : U ∈ V) (hW : W ∈ V) (hF : F ∈ V)
    (hFs : F ⊆ ZFSet.prod (ZFSet.prod U W) (powersetIn V U)) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : Definable2 V P) :
    ∃ B ∈ V, ∀ θ K, Model V θ K → B ∈ K → ∀ i ∈ K, i ∈ I → ∀ d q a,
      ZFSet.pair (ZFSet.pair d q) a ∈ F → P i (ZFSet.pair (ZFSet.pair d q) a) → d ∉ K →
        (∀ x ∈ a, x ∉ K) → WideFam V (ZFSet.sep (P i) F) := by
  have hc := definable1_isCountableIn (M := V)
  have hPU := powersetIn_mem hU
  obtain ⟨B, hB, h⟩ := code_sections (V := V) (domains := [I]) hPU (by simp [hI])
    (R := fun ν ↦ IsCountableIn V (ν 0) ∧ ∀ e ∈ F, P (ν 1) e → ∀ d ∈ U, ∀ q ∈ W,
      ∀ a ∈ powersetIn V U, e = ZFSet.pair (ZFSet.pair d q) a → d ∈ ν 0 ∨ ∃ x ∈ a, x ∈ ν 0)
    (by zfdef [hc, hP])
  refine ⟨B, hB, fun θ K hK hBK i hi hiI d q a hF' hPi hd ha ↦ ?_⟩
  by_contra hw
  have hs := h θ K hK hBK [i] (.cons ⟨hi, hiI⟩ .nil)
  obtain ⟨Q, hQK, hQ⟩ := hK.pick hs (by
    simp only [WideFam, not_forall, not_exists, not_and, not_not] at hw
    obtain ⟨Q, hQ, hQc, hw⟩ := hw
    have hQU := inter_mem hQ hU
    refine ⟨Q ∩ U, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hU).mpr ⟨hQU, fun x hx ↦
      (ZFSet.mem_inter.mp hx).2⟩, isCountableIn_of_subset hQU hQ (fun x hx ↦
        (ZFSet.mem_inter.mp hx).1) hQc, ?_⟩⟩
    rintro _ he hPe d hd q - a ha rfl
    by_cases hdQ : d ∈ Q
    · exact .inl (ZFSet.mem_inter.mpr ⟨hdQ, hd⟩)
    · obtain ⟨x, hx, hxQ⟩ := hw d q a (ZFSet.mem_sep.mpr ⟨he, hPe⟩) hdQ
      exact .inr ⟨x, hx, ZFSet.mem_inter.mpr ⟨hxQ, ((mem_powersetIn hU).mp ha).2 hx⟩⟩)
  obtain ⟨-, hQc, hQ⟩ := ZFSet.mem_sep.mp hQ
  have hsub := hK.countable_subset hQK hQc
  obtain ⟨hdq, ha'⟩ := ZFSet.pair_mem_prod.mp (hFs hF')
  obtain ⟨hd', hq⟩ := ZFSet.pair_mem_prod.mp hdq
  rcases hQ _ hF' hPi d hd' q hq a ha' rfl with h | ⟨x, hx, h⟩
  exacts [hd (hsub h), ha x hx (hsub h)]

/-- The set of the parameters for which the section of a family is not wide belongs to the model. -/
theorem exists_not_wide_set (hI : I ∈ V) (hU : U ∈ V) (hW : W ∈ V) (hF : F ∈ V)
    (hFs : F ⊆ ZFSet.prod (ZFSet.prod U W) (powersetIn V U)) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : Definable2 V P) :
    ∃ E ∈ V, ∀ i, i ∈ E ↔ i ∈ I ∧ ¬ WideFam V (ZFSet.sep (P i) F) := by
  have hc := definable1_isCountableIn (M := V)
  have hPU := powersetIn_mem hU
  refine ⟨ZFSet.sep (fun i ↦ ∃ Q ∈ V, IsCountableIn V Q ∧ ∀ e ∈ F, P i e → ∀ d ∈ U, ∀ q ∈ W,
      ∀ a ∈ powersetIn V U, e = ZFSet.pair (ZFSet.pair d q) a → d ∈ Q ∨ ∃ x ∈ a, x ∈ Q) I,
    sep_mem_of_definable (by zfdef [hc, hP]) hI, fun i ↦ ZFSet.mem_sep.trans
      (and_congr_right fun _ ↦ ?_)⟩
  simp only [WideFam, not_forall, not_exists, not_and, not_not]
  constructor
  · rintro ⟨Q, hQ, hQc, h⟩
    refine ⟨Q, hQ, hQc, fun d q a he hd ↦ ?_⟩
    obtain ⟨he, hPe⟩ := ZFSet.mem_sep.mp he
    obtain ⟨hdq, ha⟩ := ZFSet.pair_mem_prod.mp (hFs he)
    obtain ⟨hd', hq⟩ := ZFSet.pair_mem_prod.mp hdq
    rcases h _ he hPe d hd' q hq a ha rfl with h | ⟨x, hx, h⟩
    exacts [(hd h).elim, ⟨x, hx, h⟩]
  · rintro ⟨Q, hQ, hQc, h⟩
    refine ⟨Q, hQ, hQc, ?_⟩
    rintro _ he hPe d - q - a - rfl
    by_cases hd : d ∈ Q
    · exact .inl hd
    · obtain ⟨x, hx, h⟩ := h d q a (ZFSet.mem_sep.mpr ⟨he, hPe⟩) hd
      exact .inr ⟨x, hx, h⟩

/-- A finite family of definable relations is one relation with a parameter. -/
private theorem exists_uniform (hF : F ∈ V) (hA : A ∈ V) {P : ℕ → ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : ∀ j, Definable2 V (P j)) (N : ℕ) :
    ∃ X ∈ V, ∀ j < N, ∀ e ∈ F, ∀ o ∈ A,
      ZFSet.pair (zfNat j) (ZFSet.pair e o) ∈ X ↔ P j e o := by
  have hn (n : ℕ) : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
  induction N with
  | zero => exact ⟨∅, empty_mem V, fun j hj ↦ (Nat.not_lt_zero j hj).elim⟩
  | succ N ih =>
    obtain ⟨X, hX, h⟩ := ih
    have hPN := hP N
    have hN := hn N
    let Y := ZFSet.sep (fun z ↦ (∃ j ∈ zfNat.{u} N, ∃ y ∈ ZFSet.prod F A, z = ZFSet.pair j y ∧
      z ∈ X) ∨ ∃ e ∈ F, ∃ o ∈ A, z = ZFSet.pair (zfNat N) (ZFSet.pair e o) ∧ P N e o)
        (ZFSet.prod (zfNat (N + 1)) (ZFSet.prod F A))
    have hFA := prod_mem hF hA
    have hY : Y ∈ V := by
      unfold Y
      generalize ZFSet.prod F A = D at hFA ⊢
      exact sep_mem_of_definable (by zfdef [hPN]) (prod_mem (hn _) hFA)
    refine ⟨Y, hY, fun j hj e he o ho ↦ ZFSet.mem_sep.trans ⟨?_, fun h' ↦ ?_⟩⟩
    · rintro ⟨-, ⟨j', hj', y, -, he', hX'⟩ | ⟨e', -, o', -, he', hP'⟩⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
        exact (h j (zfNat_mem_iff.mp hj') e he o ho).mp hX'
      · obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
        exact zfNat_injective h₁ ▸ hP'
    · have heo := ZFSet.pair_mem_prod.mpr ⟨he, ho⟩
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hj, heo⟩, ?_⟩
      rcases (Nat.lt_succ_iff.mp hj).lt_or_eq with hlt | rfl
      · exact .inl ⟨_, zfNat_mem_iff.mpr hlt, _, heo, rfl, (h j hlt e he o ho).mpr h'⟩
      · exact .inr ⟨e, he, o, ho, rfl, h'⟩

/-- A sequence of `N` members of the family with given relations to `o` and to each other. -/
@[expose] def Chosen (F : ZFSet.{u}) (P : ℕ → ZFSet.{u} → ZFSet.{u} → Prop)
    (D : ZFSet.{u} → ZFSet.{u} → Prop) {N : ℕ} (o : ZFSet.{u}) (e : Fin N → ZFSet.{u}) : Prop :=
  (∀ j, e j ∈ F ∧ P j (e j) o) ∧ ∀ i j, i ≠ j → D (e i) (e j)

/-- **Finite choices.** The set of the `o` for which there is a sequence of `N` members of the
family with given definable relations belongs to the model, and for each `o` of this set in a
suitable submodel there is such a sequence in the submodel. -/
theorem exists_choice_code (hF : F ∈ V) (hA : A ∈ V) {P : ℕ → ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : ∀ j, Definable2 V (P j)) {D : ZFSet.{u} → ZFSet.{u} → Prop} (hD : Definable2 V D)
    (N : ℕ) : ∃ E ∈ V, (∀ o, o ∈ E ↔ o ∈ A ∧ ∃ e : Fin N → ZFSet.{u}, Chosen F P D o e) ∧
      ∃ B ∈ V, ∀ θ K, Model V θ K → B ∈ K → ∀ o ∈ K, o ∈ E →
        ∃ e : Fin N → ZFSet.{u}, Chosen F P D o e ∧ ∀ j, e j ∈ K := by
  obtain ⟨X, hX, hXP⟩ := exists_uniform hF hA hP N
  have hNV : zfNat.{u} N ∈ V := trans omega_mem (zfNat_mem_omega N)
  have hNF := prod_mem hNV hF
  have hPF := powersetIn_mem hNF
  let R (G o : ZFSet.{u}) : Prop := (∀ j ∈ zfNat.{u} N, ∃ e ∈ F, ZFSet.pair j e ∈ G) ∧
    (∀ j ∈ zfNat.{u} N, ∀ e ∈ F, ZFSet.pair j e ∈ G → ZFSet.pair j (ZFSet.pair e o) ∈ X) ∧
      ∀ i ∈ zfNat.{u} N, ∀ j ∈ zfNat.{u} N, ∀ e ∈ F, ∀ e' ∈ F, ZFSet.pair i e ∈ G →
        ZFSet.pair j e' ∈ G → i ≠ j → D e e'
  have hR : Definable2 V R := by unfold R; zfdef [hD]
  -- a set as in `R` gives a sequence
  have key {G o} (ho : o ∈ A) (h : R G o) (e : Fin N → ZFSet.{u})
      (he : ∀ j : Fin N, e j ∈ F ∧ ZFSet.pair (zfNat j) (e j) ∈ G) : Chosen F P D o e :=
    ⟨fun j ↦ ⟨(he j).1, (hXP j j.isLt _ (he j).1 o ho).mp (h.2.1 _ (zfNat_mem_iff.mpr j.isLt) _
      (he j).1 (he j).2)⟩, fun i j hij ↦ h.2.2 _ (zfNat_mem_iff.mpr i.isLt) _
        (zfNat_mem_iff.mpr j.isLt) _ (he i).1 _ (he j).1 (he i).2 (he j).2 fun h ↦
          hij (Fin.ext (zfNat_injective h))⟩
  let E := ZFSet.sep (fun o ↦ ∃ G ∈ powersetIn V (ZFSet.prod (zfNat N) F), R G o) A
  have hE : E ∈ V := by
    unfold E
    generalize powersetIn V (ZFSet.prod (zfNat N) F) = Y at hPF ⊢
    exact sep_mem_of_definable (by zfdef [hR]) hA
  obtain ⟨B, hB, hcB⟩ := code_sections (V := V) (domains := [A]) hPF (by simp [hA])
    (R := fun ν ↦ R (ν 0) (ν 1)) (by zfdef [hR])
  refine ⟨E, hE, fun o ↦ ZFSet.mem_sep.trans (and_congr_right fun ho ↦ ⟨fun ⟨G, _, h⟩ ↦ ?_,
    fun ⟨e, h⟩ ↦ ?_⟩), ZFSet.pair B F, pair_mem hB hF, fun θ K hK hBK o hoK ho ↦ ?_⟩
  · have := fun j : Fin N ↦ h.1 _ (zfNat_mem_iff.mpr j.isLt)
    choose e he using this
    exact ⟨e, key ho h e he⟩
  · obtain ⟨G, hG, -, hGe⟩ := exists_isFiniteIn_of_finite (M := V)
      (Set.finite_range fun j : Fin N ↦ ZFSet.pair (zfNat j) (e j)) (by
        rintro _ ⟨j, rfl⟩
        exact pair_mem (trans hNV (zfNat_mem_iff.mpr j.isLt)) (trans hF (h.1 j).1))
    have hG' {j e'} (h' : ZFSet.pair j e' ∈ G) : ∃ i : Fin N, j = zfNat i ∧ e' = e i := by
      obtain ⟨i, hi⟩ := (hGe _).mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
      exact ⟨i, rfl, rfl⟩
    refine ⟨G, (mem_powersetIn hNF).mpr ⟨hG, fun z hz ↦ ?_⟩, fun j hj ↦ ?_, fun j _ e' he' h' ↦ ?_,
      fun i _ j _ e₁ _ e₂ _ h₁ h₂ hij ↦ ?_⟩
    · obtain ⟨j, rfl⟩ := (hGe _).mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr j.isLt, (h.1 j).1⟩
    · obtain ⟨j, hjN, rfl⟩ := mem_zfNat_nat_iff.mp hj
      exact ⟨_, (h.1 ⟨j, hjN⟩).1, (hGe _).mpr ⟨⟨j, hjN⟩, rfl⟩⟩
    · obtain ⟨i, rfl, rfl⟩ := hG' h'
      exact (hXP i i.isLt _ he' o ho).mpr (h.1 i).2
    · obtain ⟨i, rfl, rfl⟩ := hG' h₁
      obtain ⟨j, rfl, rfl⟩ := hG' h₂
      exact h.2 i j fun h ↦ hij (h ▸ rfl)
  · obtain ⟨hBK, hFK⟩ := hK.unpair hBK
    obtain ⟨hoA, G, hG, h⟩ := ZFSet.mem_sep.mp ho
    obtain ⟨G, hGK, hG⟩ := hK.pick (hcB θ K hK hBK [o] (.cons ⟨hoK, hoA⟩ .nil))
      ⟨G, ZFSet.mem_sep.mpr ⟨hG, h⟩⟩
    replace h : R G o := (ZFSet.mem_sep.mp hG).2
    have := fun j : Fin N ↦ hK.pick (hK.section_mem hFK hGK (hK.countable_subset
      (hK.omega_mem hoK) isCountableIn_omega (zfNat_mem_omega j))) (by
        obtain ⟨e, he, h⟩ := h.1 _ (zfNat_mem_iff.mpr j.isLt)
        exact ⟨e, ZFSet.mem_sep.mpr ⟨he, h⟩⟩)
    choose e heK he using this
    exact ⟨e, key hoA h e fun j ↦ ZFSet.mem_sep.mp (he j), heK⟩

/-- **Finite choices of all lengths.** The version of `exists_choice_code` for one relation, where
the length of the sequence is a parameter. -/
theorem exists_choices_code (hF : F ∈ V) (hA : A ∈ V) {P D : ZFSet.{u} → ZFSet.{u} → Prop}
    (hP : Definable2 V P) (hD : Definable2 V D) :
    ∃ E ∈ V, (∀ (N : ℕ) (o), ZFSet.pair (zfNat N) o ∈ E ↔ o ∈ A ∧
      ∃ e : Fin N → ZFSet.{u}, Chosen F (fun _ ↦ P) D o e) ∧
        ∃ B ∈ V, ∀ θ K, Model V θ K → B ∈ K → ∀ (N : ℕ), ∀ o ∈ K, ZFSet.pair (zfNat N) o ∈ E →
          ∃ e : Fin N → ZFSet.{u}, Chosen F (fun _ ↦ P) D o e ∧ ∀ j, e j ∈ K := by
  have hω := omega_mem (M := V)
  have hNF := prod_mem hω hF
  have hPF := powersetIn_mem hNF
  let Q (G M o : ZFSet.{u}) : Prop := (∀ j ∈ M, ∃ e ∈ F, ZFSet.pair j e ∈ G) ∧
    (∀ j ∈ M, ∀ e ∈ F, ZFSet.pair j e ∈ G → P e o) ∧ ∀ i ∈ M, ∀ j ∈ M, ∀ e ∈ F, ∀ e' ∈ F,
      ZFSet.pair i e ∈ G → ZFSet.pair j e' ∈ G → i ≠ j → D e e'
  have hQ : Definable3 V Q := by unfold Q; zfdef [hP, hD]
  have key {N : ℕ} {G o} (h : Q G (zfNat N) o) (e : Fin N → ZFSet.{u})
      (he : ∀ j : Fin N, e j ∈ F ∧ ZFSet.pair (zfNat j) (e j) ∈ G) :
      Chosen F (fun _ ↦ P) D o e :=
    ⟨fun j ↦ ⟨(he j).1, h.2.1 _ (zfNat_mem_iff.mpr j.isLt) _ (he j).1 (he j).2⟩, fun i j hij ↦
      h.2.2 _ (zfNat_mem_iff.mpr i.isLt) _ (zfNat_mem_iff.mpr j.isLt) _ (he i).1 _ (he j).1
        (he i).2 (he j).2 fun h ↦ hij (Fin.ext (zfNat_injective h))⟩
  let E := ZFSet.pairSep (fun M o ↦ ∃ G ∈ powersetIn V (ZFSet.prod ZFSet.omega F), Q G M o)
    ZFSet.omega A
  have hE : E ∈ V := by
    unfold E
    generalize powersetIn V (ZFSet.prod ZFSet.omega F) = Y at hPF ⊢
    exact pairSep_mem (by zfdef [hQ]) hω hA
  have hmE {M o : ZFSet.{u}} : ZFSet.pair M o ∈ E ↔ M ∈ ZFSet.omega ∧ o ∈ A ∧
      ∃ G ∈ powersetIn V (ZFSet.prod ZFSet.omega F), Q G M o := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h1, h2, h⟩ ↦ ⟨_, h1, _, h2, rfl, h⟩⟩
    rintro ⟨_, h1, _, h2, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2, h⟩
  obtain ⟨B, hB, hcB⟩ := code_sections (V := V) (domains := [ZFSet.omega, A]) hPF (by simp [hA, hω])
    (R := fun ν ↦ Q (ν 0) (ν 1) (ν 2)) (by zfdef [hQ])
  refine ⟨E, hE, fun N o ↦ hmE.trans ⟨fun ⟨_, ho, G, _, h⟩ ↦ ⟨ho, ?_⟩, fun ⟨ho, e, h⟩ ↦
    ⟨zfNat_mem_omega N, ho, ?_⟩⟩, ZFSet.pair B F, pair_mem hB hF, fun θ K hK hBK N o hoK ho ↦ ?_⟩
  · have := fun j : Fin N ↦ h.1 _ (zfNat_mem_iff.mpr j.isLt)
    choose e he using this
    exact ⟨e, key h e he⟩
  · obtain ⟨G, hG, -, hGe⟩ := exists_isFiniteIn_of_finite (M := V)
      (Set.finite_range fun j : Fin N ↦ ZFSet.pair (zfNat j) (e j)) (by
        rintro _ ⟨j, rfl⟩
        exact pair_mem (trans hω (zfNat_mem_omega _)) (trans hF (h.1 j).1))
    have hG' {j e'} (h' : ZFSet.pair j e' ∈ G) : ∃ i : Fin N, j = zfNat i ∧ e' = e i := by
      obtain ⟨i, hi⟩ := (hGe _).mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
      exact ⟨i, rfl, rfl⟩
    refine ⟨G, (mem_powersetIn hNF).mpr ⟨hG, fun z hz ↦ ?_⟩, fun j hj ↦ ?_, fun j _ e' he' h' ↦ ?_,
      fun i _ j _ e₁ _ e₂ _ h₁ h₂ hij ↦ ?_⟩
    · obtain ⟨j, rfl⟩ := (hGe _).mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, (h.1 j).1⟩
    · obtain ⟨j, hjN, rfl⟩ := mem_zfNat_nat_iff.mp hj
      exact ⟨_, (h.1 ⟨j, hjN⟩).1, (hGe _).mpr ⟨⟨j, hjN⟩, rfl⟩⟩
    · obtain ⟨i, rfl, rfl⟩ := hG' h'
      exact (h.1 i).2
    · obtain ⟨i, rfl, rfl⟩ := hG' h₁
      obtain ⟨j, rfl, rfl⟩ := hG' h₂
      exact h.2 i j fun h ↦ hij (h ▸ rfl)
  · obtain ⟨hBK, hFK⟩ := hK.unpair hBK
    have hnK (j : ℕ) : zfNat.{u} j ∈ K :=
      hK.countable_subset (hK.omega_mem hoK) isCountableIn_omega (zfNat_mem_omega j)
    obtain ⟨-, hoA, G, hG, h⟩ := hmE.mp ho
    obtain ⟨G, hGK, hG⟩ := hK.pick (hcB θ K hK hBK [zfNat N, o]
      (.cons ⟨hnK N, zfNat_mem_omega N⟩ (.cons ⟨hoK, hoA⟩ .nil))) ⟨G, ZFSet.mem_sep.mpr ⟨hG, h⟩⟩
    replace h : Q G (zfNat N) o := (ZFSet.mem_sep.mp hG).2
    have := fun j : Fin N ↦ hK.pick (hK.section_mem hFK hGK (hnK j)) (by
        obtain ⟨e, he, h⟩ := h.1 _ (zfNat_mem_iff.mpr j.isLt)
        exact ⟨e, ZFSet.mem_sep.mpr ⟨he, h⟩⟩)
    choose e heK he using this
    exact ⟨e, key h e fun j ↦ ZFSet.mem_sep.mp (he j), heK⟩

end TopologyByExample.Forcing.CompactLSpaces
