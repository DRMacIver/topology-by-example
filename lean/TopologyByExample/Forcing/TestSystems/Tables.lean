/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitCofinal
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.ProperModels.TraceReflect
public import TopologyByExample.Forcing.TestSystems.Basic
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector

/-!
# Tables of names and their interpretations at an earlier stage

A table of names of a double sequence assigns values to pairs of numbers, decided by the conditions
of a poset. Let `P` be a projection of a poset `Q`, as the earlier stages of an iteration are. A
table for `P` interprets a table for `Q` below a pair of conditions if every finite part of the
values given by the first table is also decided by conditions of the second poset with the same
projection.

We show that interpretations exist, and that an interpretation of a table at the stage `P` can be
divided at an intermediate stage: there is a table for the intermediate poset which interprets the
given one, and which is itself interpreted by the given interpretation. These notions are given by
bounded formulas, so the tables can be found in each countable elementary submodel which contains
the given ones.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel

/-! ## Interpretations -/

section Interpretations

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P P' Q : ForcingPoset V}
  {I C W D E E' F k k' p r r' s s' t v w x a b i j : ZFSet.{u}}

/-- The restriction of conditions to `k` is a projection from `Q` to `P`. -/
structure Proj (P Q : ForcingPoset V) (k : ZFSet.{u}) : Prop where
  res : ∀ {r}, r ∈ Q.P → restrict r k ∈ P.P
  mono : ∀ {r r'}, Q.Le r r' → P.Le (restrict r k) (restrict r' k)
  meet : ∀ {r s}, r ∈ Q.P → P.Le s (restrict r k) → ∃ r', Q.Le r' r ∧ restrict r' k = s ∧
    ∀ x, Q.Le x r → P.Le (restrict x k) s → Q.Le x r'
  top : ∀ {s}, s ∈ P.P → P.Le s (restrict Q.one k)

/-- Conditions can be strengthened below `k`. -/
theorem Proj.glue (h : Proj P Q k) (hr : r ∈ Q.P) (hs : P.Le s (restrict r k)) :
    ∃ r', Q.Le r' r ∧ restrict r' k = s := by
  obtain ⟨r', h1, h2, -⟩ := h.meet hr hs
  exact ⟨r', h1, h2⟩

/-- The conditions `s` and `r` decide the same values of the two tables for all pairs of numbers
less than `i`. -/
def Agree (C E D s r i : ZFSet.{u}) : Prop := ∀ e ∈ i, ∀ m ∈ i, ∃ a ∈ C,
  ZFSet.pair s (ZFSet.pair (ZFSet.pair e m) a) ∈ E ∧
    ZFSet.pair r (ZFSet.pair (ZFSet.pair e m) a) ∈ D

/-- The condition `r` decides the values of the table for all pairs of numbers less than `i`. -/
def Decides (C D r i : ZFSet.{u}) : Prop := ∀ e ∈ i, ∀ m ∈ i, ∃ a ∈ C,
  ZFSet.pair r (ZFSet.pair (ZFSet.pair e m) a) ∈ D

/-- Below `s` the table `E` for `P` interprets the table `D` for `Q` below the condition `r`. -/
def Reads (C : ZFSet.{u}) (P Q : ForcingPoset V) (k E D s r : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∀ s' ∈ P.P, P.Le s' s → ∃ r' ∈ Q.P, Q.Le r' r ∧
    P.Le (restrict r' k) s' ∧ Agree C E D (restrict r' k) r' i

/-- Agreement passes to stronger conditions. -/
theorem Agree.mono (h : Agree C E D s r i) (hE : Table P grid C W E) (hD : Table Q grid C W D)
    (hs : P.Le s' s) (hr : Q.Le r' r) : Agree C E D s' r' i := fun e he m hm ↦ by
  obtain ⟨a, ha, h1, h2⟩ := h e he m hm
  exact ⟨a, ha, hE.down hs h1, hD.down hr h2⟩

/-- Agreement for fewer numbers. -/
theorem Agree.of_subset (h : Agree C E D s r i) (hj : j ⊆ i) : Agree C E D s r j :=
  fun e he m hm ↦ h e (hj he) m (hj hm)

/-- Interpretations pass to stronger conditions in the smaller poset and weaker conditions in the
larger one. -/
theorem Reads.mono (h : Reads C P Q k E D s r) (hs : P.Le s' s) (hr : Q.Le r r') :
    Reads C P Q k E D s' r' := fun i hi t ht hle ↦ by
  obtain ⟨u, hu, h1, h2⟩ := h i hi t ht (hle.trans hs)
  exact ⟨u, hu, h1.trans hr, h2⟩

/-- The elements of a natural number. -/
theorem mem_zfNat {n : ℕ} : x ∈ zfNat.{u} n ↔ ∃ m < n, x = zfNat m := by
  constructor
  · intro h
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) h)
    exact ⟨m, zfNat_mem_iff.mp h, rfl⟩
  · rintro ⟨m, h, rfl⟩
    exact zfNat_mem_iff.mpr h

/-- Every condition has an extension deciding a given finite part of the table. -/
theorem Table.exists_decides (h : Table Q grid C W D) (hi : i ∈ ZFSet.omega) (hr : r ∈ Q.P) :
    ∃ r', Q.Le r' r ∧ Decides C D r' i := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  have key (S : Finset (ℕ × ℕ)) : ∃ r', Q.Le r' r ∧ ∀ c ∈ S, ∃ a ∈ C,
      ZFSet.pair r' (ZFSet.pair (ZFSet.pair (zfNat c.1) (zfNat c.2)) a) ∈ D := by
    classical
    induction S using Finset.induction_on with
    | empty => exact ⟨r, .refl hr, fun _ h ↦ by simp at h⟩
    | insert c S _ ih =>
      obtain ⟨r₁, h1, h2⟩ := ih
      obtain ⟨r₂, a, h3, h4⟩ := h.dense r₁ h1.mem_left _
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega c.1, zfNat_mem_omega c.2⟩)
      refine ⟨r₂, h3.trans h1, fun d hd ↦ ?_⟩
      rcases Finset.mem_insert.mp hd with rfl | hd
      · exact ⟨a, (h.mem h4).2.2, h4⟩
      · obtain ⟨b, hb, h5⟩ := h2 d hd
        exact ⟨b, hb, h.down h3 h5⟩
  obtain ⟨r', h1, h2⟩ := key (Finset.range n ×ˢ Finset.range n)
  refine ⟨r', h1, fun e he m hm ↦ ?_⟩
  obtain ⟨e', he', rfl⟩ := mem_zfNat.mp he
  obtain ⟨m', hm', rfl⟩ := mem_zfNat.mp hm
  exact h2 (e', m') (by simp [he', hm'])

/-! ### Coherent assignments -/

/-- The relation `F` assigns to the members of a dense set of conditions of `P` a condition of `Q`,
and compatible conditions the same one. -/
structure Start (P Q : ForcingPoset V) (k F : ZFSet.{u}) : Prop where
  sub : F ⊆ ZFSet.prod P.P Q.P
  down : ∀ {v w r}, P.Le w v → ZFSet.pair v r ∈ F → ZFSet.pair w r ∈ F
  unique : ∀ {v r r'}, ZFSet.pair v r ∈ F → ZFSet.pair v r' ∈ F → r = r'
  dense : ∀ s ∈ P.P, ∃ v r, P.Le v s ∧ ZFSet.pair v r ∈ F
  le : ∀ {v r}, ZFSet.pair v r ∈ F → P.Le v (restrict r k)

theorem Start.mem (h : Start P Q k F) (hx : ZFSet.pair v r ∈ F) : v ∈ P.P ∧ r ∈ Q.P :=
  ZFSet.pair_mem_prod.mp (h.sub hx)

/-- A definable relation between conditions and members of `C` whose domain is dense contains a
coherent assignment. -/
theorem exists_names (hC : C ∈ V) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hd : ∀ s ∈ P.P, ∃ v, P.Le v s ∧ ∃ r ∈ C, R v r) :
    ∃ F ∈ V, F ⊆ ZFSet.prod P.P C ∧
      (∀ v w r, P.Le w v → ZFSet.pair v r ∈ F → ZFSet.pair w r ∈ F) ∧
      (∀ v r r', ZFSet.pair v r ∈ F → ZFSet.pair v r' ∈ F → r = r') ∧
      (∀ s ∈ P.P, ∃ v r, P.Le v s ∧ ZFSet.pair v r ∈ F) ∧
      ∀ v r, ZFSet.pair v r ∈ F → ∃ a, P.Le v a ∧ R a r := by
  have hP := P.P_mem
  have hL := definable_le P
  let X := ZFSet.sep (fun v ↦ ∃ r ∈ C, R v r) P.P
  have hX : X ∈ V := sep_mem_of_definable (by zfdef [hR]) hP
  obtain ⟨A, hA, hAX, hmax⟩ := exists_max_antichain_in_subset P hX ZFSet.sep_subset
  obtain ⟨hA, hanti⟩ := (mem_antichainsIn P).mp hA
  obtain ⟨g, hg, hgf, hgR⟩ := exists_selector_of_definable hA hC hR
    fun a ha ↦ (ZFSet.mem_sep.mp (hAX ha)).2
  have hgfn := isFunction_of_isFunc hgf
  let F := ZFSet.pairSep (fun v r ↦ ∃ a ∈ A, P.Le v a ∧ ZFSet.pair a r ∈ g) P.P C
  have hFm : ∀ {v r}, ZFSet.pair v r ∈ F ↔ ∃ a ∈ A, P.Le v a ∧ r = apply g a := by
    intro v r
    constructor
    · intro h
      obtain ⟨_, _, _, _, he, a, ha, h1, h2⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨a, ha, h1, (apply_eq_of_mem hgfn h2).symm⟩
    · rintro ⟨a, ha, h1, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨v, h1.mem_left, _, apply_mem_codomain hgf ha, rfl, a, ha, h1,
        pair_apply_mem hgfn ((dom_eq_of_isFunc hgf).symm ▸ ha)⟩
  refine ⟨F, pairSep_mem (by zfdef [hL]) hP hC, fun z hz ↦ ?_, fun v w r h1 h2 ↦ ?_,
    fun v r r' h1 h2 ↦ ?_, fun s hs ↦ ?_, fun v r h ↦ ?_⟩
  · obtain ⟨v, hv, r, hr, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hv, hr⟩
  · obtain ⟨a, ha, h3, h4⟩ := hFm.mp h2
    exact hFm.mpr ⟨a, ha, h1.trans h3, h4⟩
  · obtain ⟨a, ha, h3, rfl⟩ := hFm.mp h1
    obtain ⟨b, hb, h4, rfl⟩ := hFm.mp h2
    by_cases hab : a = b
    · rw [hab]
    · exact (hanti.2 a ha b hb hab ⟨_, h3.mem_left, h3, h4⟩).elim
  · obtain ⟨v, hv, r, hr, h⟩ := hd s hs
    obtain ⟨a, ha, w, -, hwv, hwa⟩ := hmax v (ZFSet.mem_sep.mpr ⟨hv.mem_left, r, hr, h⟩)
    exact ⟨w, _, hwv.trans hv, hFm.mpr ⟨a, ha, hwa, rfl⟩⟩
  · obtain ⟨a, ha, h3, rfl⟩ := hFm.mp h
    exact ⟨a, h3, hgR a ha⟩

/-- **Tables exist.** A definable relation which has values densely often contains a table. -/
theorem exists_table (hI : I ∈ V) (hC : C ∈ V) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 V R) (hW : ∀ u x a, R u x a → ZFSet.pair x a ∈ W)
    (hd : ∀ s ∈ P.P, ∀ x ∈ I, ∃ v, P.Le v s ∧ ∃ a ∈ C, R v x a) :
    ∃ D ∈ V, Table P I C W D ∧ ∀ v x a, ZFSet.pair v (ZFSet.pair x a) ∈ D →
      ∃ u, P.Le v u ∧ R u x a := by
  have hP := P.P_mem
  have hL := definable_le P
  have hB : powersetIn V (ZFSet.prod P.P C) ∈ V := powersetIn_mem (prod_mem hP hC)
  let Φ (x F : ZFSet.{u}) : Prop :=
    (∀ v ∈ P.P, ∀ w ∈ P.P, ∀ r ∈ C, P.Le w v → ZFSet.pair v r ∈ F → ZFSet.pair w r ∈ F) ∧
    (∀ v ∈ P.P, ∀ r ∈ C, ∀ r' ∈ C, ZFSet.pair v r ∈ F → ZFSet.pair v r' ∈ F → r = r') ∧
    (∀ s ∈ P.P, ∃ v ∈ P.P, ∃ r ∈ C, P.Le v s ∧ ZFSet.pair v r ∈ F) ∧
    ∀ v ∈ P.P, ∀ r ∈ C, ZFSet.pair v r ∈ F → ∃ a ∈ P.P, P.Le v a ∧ R a x r
  have hΦ : Definable2 V Φ := by unfold Φ; zfdef [hL, hR]
  obtain ⟨f, hf, hff, hfΦ⟩ := exists_selector_of_definable hI hB hΦ fun x hx ↦ by
    have hxV := trans hI hx
    obtain ⟨F, hF, h1, h2, h3, h4, h5⟩ := exists_names (P := P) hC (R := fun v a ↦ R v x a)
      (by zfdef [hR]) fun s hs ↦ hd s hs x hx
    refine ⟨F, (mem_powersetIn (prod_mem hP hC)).mpr ⟨hF, h1⟩,
      fun v _ w _ r _ ↦ h2 v w r, fun v _ r _ r' _ ↦ h3 v r r', fun s hs ↦ ?_,
      fun v _ r _ h ↦ ?_⟩
    · obtain ⟨v, r, h6, h7⟩ := h4 s hs
      exact ⟨v, h6.mem_left, r, (ZFSet.pair_mem_prod.mp (h1 h7)).2, h6, h7⟩
    · obtain ⟨a, h6, h7⟩ := h5 v r h
      exact ⟨a, h6.mem_right, h6, h7⟩
  let D := ZFSet.sep (fun z ↦ ∃ v ∈ P.P, ∃ x ∈ I, ∃ a ∈ C, z = ZFSet.pair v (ZFSet.pair x a) ∧
    ∃ F ∈ powersetIn V (ZFSet.prod P.P C), ZFSet.pair x F ∈ f ∧ ZFSet.pair v a ∈ F)
    (ZFSet.prod P.P (ZFSet.prod I C))
  have hDV : D ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hP (prod_mem hI hC))
  have hDm {v x a} : ZFSet.pair v (ZFSet.pair x a) ∈ D ↔
      v ∈ P.P ∧ x ∈ I ∧ a ∈ C ∧ ZFSet.pair v a ∈ apply f x := by
    constructor
    · intro h
      obtain ⟨-, v', hv, x', hx, a', ha, he, F, -, h1, h2⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact ⟨hv, hx, ha, (apply_eq_of_mem (isFunction_of_isFunc hff) h1).symm ▸ h2⟩
    · rintro ⟨hv, hx, ha, h⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, ZFSet.pair_mem_prod.mpr ⟨hx, ha⟩⟩,
        v, hv, x, hx, a, ha, rfl, _, apply_mem_codomain hff hx,
        pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hx), h⟩
  refine ⟨D, hDV, ⟨ZFSet.sep_subset, fun {p q z} hle h ↦ ?_, fun h h' ↦ ?_, fun h ↦ ?_,
    fun s hs x hx ↦ ?_⟩, fun v x a h ↦ ?_⟩
  · obtain ⟨-, v, -, x, -, a, -, he, -⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hv, hx, ha, h⟩ := hDm.mp h
    exact hDm.mpr ⟨hle.mem_left, hx, ha, (hfΦ _ hx).1 _ hv _ hle.mem_left _ ha hle h⟩
  · obtain ⟨hv, hx, ha, h⟩ := hDm.mp h
    obtain ⟨-, -, ha', h'⟩ := hDm.mp h'
    exact (hfΦ _ hx).2.1 _ hv _ ha _ ha' h h'
  · obtain ⟨hv, hx, ha, h⟩ := hDm.mp h
    obtain ⟨u, -, -, h⟩ := (hfΦ _ hx).2.2.2 _ hv _ ha h
    exact hW u _ _ h
  · obtain ⟨v, hv, a, ha, h1, h2⟩ := (hfΦ x hx).2.2.1 s hs
    exact ⟨v, a, h1, hDm.mpr ⟨hv, hx, ha, h2⟩⟩
  · obtain ⟨hv, hx, ha, h⟩ := hDm.mp h
    obtain ⟨u, -, h⟩ := (hfΦ _ hx).2.2.2 _ hv _ ha h
    exact ⟨u, h⟩

/-- A definable relation with dense domain contains a coherent assignment. -/
theorem exists_start {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hd : ∀ s ∈ P.P, ∃ v, P.Le v s ∧ ∃ r ∈ Q.P, R v r)
    (hle : ∀ v r, R v r → P.Le v (restrict r k)) :
    ∃ F ∈ V, Start P Q k F ∧
      ∀ v r, ZFSet.pair v r ∈ F → ∃ a, P.Le v a ∧ R a r := by
  obtain ⟨F, hF, h1, h2, h3, h4, h5⟩ := exists_names (P := P) Q.P_mem hR hd
  refine ⟨F, hF, ⟨h1, h2 _ _ _, h3 _ _ _, h4, fun h ↦ ?_⟩, h5⟩
  obtain ⟨a, h6, h7⟩ := h5 _ _ h
  exact h6.trans (hle _ _ h7)

/-- **Interpretations exist.** For a coherent assignment there is one table which interprets the
given table below all assigned conditions. -/
theorem exists_reads (hk : k ∈ V) (hpr : Proj P Q k) (hC : C ∈ V) (hD : Table Q grid C W D)
    (hDV : D ∈ V) (hF : Start P Q k F) (hFV : F ∈ V) :
    ∃ E ∈ V, Table P grid C W E ∧ ∀ v r, ZFSet.pair v r ∈ F → Reads C P Q k E D v r := by
  have hP := P.P_mem
  have hQ := Q.P_mem
  have hL := definable_le P
  have hLQ := definable_le Q
  have hω := omega_mem (M := V)
  let B := powersetIn V (ZFSet.prod P.P Q.P)
  have hB : B ∈ V := powersetIn_mem (prod_mem hP hQ)
  have hBm {X} : X ∈ B ↔ X ∈ V ∧ X ⊆ ZFSet.prod P.P Q.P := mem_powersetIn (prod_mem hP hQ)
  -- One step refines an assignment and decides more values.
  let R (i X Y : ZFSet.{u}) : Prop := (∀ v ∈ P.P, ∀ w ∈ P.P, ∀ r ∈ Q.P, P.Le w v →
      ZFSet.pair v r ∈ Y → ZFSet.pair w r ∈ Y) ∧
    (∀ v ∈ P.P, ∀ r ∈ Q.P, ∀ r' ∈ Q.P, ZFSet.pair v r ∈ Y → ZFSet.pair v r' ∈ Y → r = r') ∧
    (∀ s ∈ P.P, ∃ v ∈ P.P, ∃ r ∈ Q.P, P.Le v s ∧ ZFSet.pair v r ∈ Y) ∧
    (∀ v ∈ P.P, ∀ r ∈ Q.P, ZFSet.pair v r ∈ Y → P.Le v (restrict r k)) ∧
    ∀ v ∈ P.P, ∀ r ∈ Q.P, ZFSet.pair v r ∈ Y → ∃ r' ∈ Q.P, ZFSet.pair v r' ∈ X ∧ Q.Le r r' ∧
      Decides C D r i
  have hR : Definable3 V R := by
    unfold R Decides
    zfdef [hL, hLQ]
  have hRS {i X Y} (hY : Y ∈ B) (h : R i X Y) : Start P Q k Y := by
    have hs := (hBm.mp hY).2
    have hm {v r} (h : ZFSet.pair v r ∈ Y) := ZFSet.pair_mem_prod.mp (hs h)
    exact ⟨hs, fun h1 h2 ↦ h.1 _ (hm h2).1 _ h1.mem_left _ (hm h2).2 h1 h2,
      fun h1 h2 ↦ h.2.1 _ (hm h1).1 _ (hm h1).2 _ (hm h2).2 h1 h2, fun s hs ↦ by
        obtain ⟨v, -, r, -, h⟩ := h.2.2.1 s hs
        exact ⟨v, r, h⟩, fun h1 ↦ h.2.2.2.1 _ (hm h1).1 _ (hm h1).2 h1⟩
  have hstep {i X} (hi : i ∈ ZFSet.omega) (hX : Start P Q k X) (hXV : X ∈ V) :
      ∃ Y ∈ B, R i X Y := by
    have hiV := trans hω hi
    obtain ⟨Y, hY, hYs, hYR⟩ := exists_start (P := P) (Q := Q) (k := k)
      (R := fun v r ↦ ∃ r' ∈ Q.P, ZFSet.pair v r' ∈ X ∧ Q.Le r r' ∧ Decides C D r i ∧
        P.Le v (restrict r k)) (by unfold Decides; zfdef [hL, hLQ]) (fun s hs ↦ by
          obtain ⟨v, r, h1, h2⟩ := hX.dense s hs
          obtain ⟨r₁, h3, h4⟩ := hpr.glue (hX.mem h2).2 (hX.le h2)
          obtain ⟨r₂, h5, h6⟩ := hD.exists_decides hi h3.mem_left
          have h7 := hpr.mono h5
          rw [h4] at h7
          exact ⟨_, h7.trans h1, r₂, h5.mem_left, r, (hX.mem h2).2, hX.down h7 h2, h5.trans h3,
            h6, .refl h7.mem_left⟩) fun v r ⟨_, _, _, _, _, h⟩ ↦ h
    refine ⟨Y, hBm.mpr ⟨hY, hYs.sub⟩, fun v _ w _ r _ h1 h2 ↦ hYs.down h1 h2,
      fun v _ r _ r' _ h1 h2 ↦ hYs.unique h1 h2, fun s hs ↦ ?_, fun v _ r _ h ↦ hYs.le h,
      fun v _ r _ h ↦ ?_⟩
    · obtain ⟨v, r, h1, h2⟩ := hYs.dense s hs
      exact ⟨v, h1.mem_left, r, (hYs.mem h2).2, h1, h2⟩
    · obtain ⟨a, h1, r', h2, h3, h4, h5, -⟩ := hYR v r h
      exact ⟨r', h2, hX.down h1 h3, h4, h5⟩
  obtain ⟨f, hf, hff, h0, hs⟩ := exists_sequence_of_definable hB (hBm.mpr ⟨hFV, hF.sub⟩)
    (R := fun i X Y ↦ (∃ Z ∈ B, R i X Z) → R i X Y) (by zfdef [hR]) fun i hi X hX ↦ by
      by_cases h : ∃ Z ∈ B, R i X Z
      · obtain ⟨Z, hZ, h⟩ := h
        exact ⟨Z, hZ, fun _ ↦ h⟩
      · exact ⟨X, hX, fun h' ↦ (h h').elim⟩
  let G (n : ℕ) := apply f (zfNat n)
  have hGB (n : ℕ) : G n ∈ B := apply_mem_codomain hff (zfNat_mem_omega n)
  have hGs (n : ℕ) : Start P Q k (G n) ∧ R (zfNat n) (G n) (G (n + 1)) := by
    induction n with
    | zero =>
      have h : Start P Q k (G 0) := (show G 0 = F from h0).symm ▸ hF
      exact ⟨h, hs _ (zfNat_mem_omega 0) (hstep (zfNat_mem_omega 0) h (hBm.mp (hGB 0)).1)⟩
    | succ n ih =>
      have h : Start P Q k (G (n + 1)) := hRS (hGB _) ih.2
      exact ⟨h, hs _ (zfNat_mem_omega (n + 1))
        (hstep (zfNat_mem_omega (n + 1)) h (hBm.mp (hGB _)).1)⟩
  have hdec {n : ℕ} {v r : ZFSet.{u}} (h : ZFSet.pair v r ∈ G (n + 1)) : ∃ r' ∈ Q.P,
      ZFSet.pair v r' ∈ G n ∧ Q.Le r r' ∧ Decides C D r (zfNat n) :=
    (hGs n).2.2.2.2.2 v ((hGs (n + 1)).1.mem h).1 r ((hGs (n + 1)).1.mem h).2 h
  have hback {m n : ℕ} (hmn : m ≤ n) {v r : ZFSet.{u}} (h : ZFSet.pair v r ∈ G n) :
      ∃ r', ZFSet.pair v r' ∈ G m ∧ Q.Le r r' := by
    induction hmn generalizing r with
    | refl => exact ⟨r, h, .refl ((hGs _).1.mem h).2⟩
    | step _ ih =>
      obtain ⟨r₁, -, h1, h2, -⟩ := hdec h
      obtain ⟨r₂, h3, h4⟩ := ih h1
      exact ⟨r₂, h3, h2.trans h4⟩
  let E := ZFSet.sep (fun z ↦ ∃ v ∈ P.P, ∃ x ∈ ZFSet.prod grid C, z = ZFSet.pair v x ∧
    ∃ i ∈ ZFSet.omega, ∃ X ∈ B, ZFSet.pair i X ∈ f ∧ ∃ r ∈ Q.P, ZFSet.pair v r ∈ X ∧
      ZFSet.pair r x ∈ D) (ZFSet.prod P.P (ZFSet.prod grid C))
  have hEm {v x} : ZFSet.pair v x ∈ E ↔ ∃ (n : ℕ) (r : ZFSet.{u}), ZFSet.pair v r ∈ G n ∧
      ZFSet.pair r x ∈ D := by
    constructor
    · intro h
      obtain ⟨-, v', -, x', -, he, i, hi, X, -, h1, r, -, h2, h3⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
      rw [← apply_eq_of_mem (isFunction_of_isFunc hff) h1] at h2
      exact ⟨n, r, h2, h3⟩
    · rintro ⟨n, r, h2, h3⟩
      have h4 := (hGs n).1.mem h2
      have h5 := (ZFSet.pair_mem_prod.mp (hD.sub h3)).2
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h4.1, h5⟩, v, h4.1, x, h5, rfl, _,
        zfNat_mem_omega n, _, hGB n, pair_apply_mem (isFunction_of_isFunc hff)
          ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n), r, h4.2, h2, h3⟩
  have hgrid : ZFSet.prod grid C ∈ V := prod_mem (prod_mem hω hω) hC
  have hE : E ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hP hgrid)
  refine ⟨E, hE, ⟨ZFSet.sep_subset, fun h1 h2 ↦ ?_, fun h1 h2 ↦ ?_, fun h1 ↦ ?_,
    fun s hs x hx ↦ ?_⟩, fun v r h i hi s hs hle ↦ ?_⟩
  · obtain ⟨n, r, h3, h4⟩ := hEm.mp h2
    exact hEm.mpr ⟨n, r, (hGs n).1.down h1 h3, h4⟩
  · obtain ⟨n, r, h3, h4⟩ := hEm.mp h1
    obtain ⟨n', r', h5, h6⟩ := hEm.mp h2
    rcases le_total n n' with hn | hn
    · obtain ⟨r₁, h7, h8⟩ := hback hn h5
      obtain rfl := (hGs n).1.unique h3 h7
      exact hD.unique (hD.down h8 h4) h6
    · obtain ⟨r₁, h7, h8⟩ := hback hn h3
      obtain rfl := (hGs n').1.unique h5 h7
      exact hD.unique h4 (hD.down h8 h6)
  · obtain ⟨n, r, h3, h4⟩ := hEm.mp h1
    exact hD.small h4
  · obtain ⟨e, he, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨v, r, h1, h2⟩ := (hGs (max e m + 1 + 1)).1.dense s hs
    obtain ⟨-, -, -, -, h3⟩ := hdec h2
    obtain ⟨a, -, h4⟩ := h3 _ (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_left e m))) _
      (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_max_right e m)))
    exact ⟨v, a, h1, hEm.mpr ⟨_, r, h2, h4⟩⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨w, r₁, h1, h2⟩ := (hGs (n + 1)).1.dense s hs
    obtain ⟨-, -, -, -, h3⟩ := hdec h2
    obtain ⟨r₀, h4, h5⟩ := hback (Nat.zero_le _) h2
    have h6 : ZFSet.pair v r ∈ G 0 := (show G 0 = F from h0).symm ▸ h
    obtain rfl := (hGs 0).1.unique ((hGs 0).1.down (h1.trans hle) h6) h4
    obtain ⟨r₂, h7, h8⟩ := hpr.glue ((hGs _).1.mem h2).2 ((hGs _).1.le h2)
    refine ⟨r₂, h7.mem_left, h7.trans h5, h8.symm ▸ h1, fun e he m hm ↦ ?_⟩
    obtain ⟨a, ha, h9⟩ := h3 e he m hm
    exact ⟨a, ha, h8.symm ▸ hEm.mpr ⟨_, r₁, h2, h9⟩, hD.down h7 h9⟩

/-! ### Intermediate stages -/

/-- The condition `r` below `p` with restriction `u` agrees with the table `E` up to a number `i`,
and no condition below `p` whose restriction lies below `u` agrees up to `i + 1`. -/
def Last (C : ZFSet.{u}) (P' Q : ForcingPoset V) (k k' E D p u r : ZFSet.{u}) : Prop :=
  Q.Le r p ∧ restrict r k' = u ∧ ∃ i ∈ ZFSet.omega, Agree C E D (restrict r k) r i ∧
    ∀ r' ∈ Q.P, Q.Le r' p → P'.Le (restrict r' k') u →
      ¬ Agree C E D (restrict r' k) r' (insert i i)

/-- **Division at an intermediate stage.** Let `E` interpret the table `D` for `Q` below the
condition `p`. For an intermediate poset `P'` there is a table `E'` which interprets `D` below `p`,
and which is interpreted by `E` below the restriction of `p`. -/
theorem exists_divide (hkV : k ∈ V) (hkV' : k' ∈ V) (hkk : k ⊆ k') (h₁ : Proj P P' k)
    (h₂ : Proj P' Q k') (hC : C ∈ V) (hD : Table Q grid C W D) (hDV : D ∈ V)
    (hE : Table P grid C W E) (hEV : E ∈ V) (hp : p ∈ Q.P)
    (hr : Reads C P Q k E D (restrict p k) p) :
    ∃ E' ∈ V, Table P' grid C W E' ∧ Reads C P' Q k' E' D (restrict p k') p ∧
      Reads C P P' k E E' (restrict p k) (restrict p k') := by
  have hP := P'.P_mem
  have hQ := Q.P_mem
  have hL := definable_le P'
  have hLQ := definable_le Q
  have hω := omega_mem (M := V)
  have hpV := trans hQ hp
  have h1V := Q.one_mem
  have hgV : grid ∈ V := prod_mem hω hω
  have hrr (r : ZFSet.{u}) : restrict (restrict r k') k = restrict r k :=
    restrict_restrict_of_subset hkk
  let S := Last C P' Q k k' E D p
  have hS : Definable2 V S := by
    unfold S Last Agree
    zfdef [hL, hLQ]
  have hSd {u v r} (h : S u r) (hv : P'.Le v u) : ∃ r', Q.Le r' r ∧ S v r' := by
    obtain ⟨h1, rfl, i, hi, h2, h3⟩ := h
    obtain ⟨r', h4, rfl⟩ := h₂.glue h1.mem_left hv
    refine ⟨r', h4, h4.trans h1, rfl, i, hi, h2.mono hE hD ?_ h4,
      fun r₁ hr₁ h5 h6 ↦ h3 r₁ hr₁ h5 (h6.trans hv)⟩
    have h5 := h₁.mono hv
    rwa [hrr, hrr] at h5
  -- No condition below `v` has a last agreement.
  let Z (v : ZFSet.{u}) : Prop := ∀ u ∈ P'.P, P'.Le u v → ∀ r ∈ Q.P, ¬ S u r
  have hZ : Definable1 V Z := by
    unfold Z
    zfdef [hL, hS]
  have hZd {u v} (h : Z v) (hu : P'.Le u v) : Z u := fun w hw h1 ↦ h w hw (h1.trans hu)
  obtain ⟨F, hFV, hF, hFR⟩ := exists_start (P := P') (Q := Q) (k := k')
    (R := fun u r ↦ (P'.Le u u ∧ Q.Le r r ∧ S u r) ∨ (P'.Le u u ∧ Z u ∧ r = Q.one))
    (by zfdef [hL, hLQ, hS, hZ]) (fun s hs ↦ by
      by_cases h : Z s
      · exact ⟨s, .refl hs, Q.one, Q.one_mem_P, .inr ⟨.refl hs, h, rfl⟩⟩
      · unfold Z at h
        push Not at h
        obtain ⟨u, hu, h1, r, hr, h2⟩ := h
        exact ⟨u, h1, r, hr, .inl ⟨.refl hu, .refl hr, h2⟩⟩) fun v r h ↦ by
      rcases h with ⟨h1, -, -, rfl, -⟩ | ⟨h1, -, rfl⟩
      · exact h1
      · exact h₂.top h1.mem_left
  obtain ⟨E₁, hE₁V, hE₁, hE₁r⟩ := exists_reads hkV' h₂ hC hD hDV hF hFV
  let Y (v : ZFSet.{u}) : Prop := ∃ a ∈ P'.P, P'.Le v a ∧ ∃ r ∈ Q.P, ZFSet.pair v r ∈ F ∧ S a r
  have hY : Definable1 V Y := by
    unfold Y
    zfdef [hL, hS]
  have hYd {u v} (h : Y v) (hu : P'.Le u v) : Y u := by
    obtain ⟨a, ha, h1, r, hr, h2, h3⟩ := h
    exact ⟨a, ha, hu.trans h1, r, hr, hF.down hu h2, h3⟩
  have hYZ {v} (h : Y v) (h' : Z v) : False := by
    obtain ⟨a, ha, h1, r, hr, h2, h3⟩ := h
    obtain ⟨r', h4, h5⟩ := hSd h3 h1
    exact h' v h1.mem_left (.refl h1.mem_left) r' h4.mem_left h5
  have hd (s : ZFSet.{u}) (hs : s ∈ P'.P) : ∃ v, P'.Le v s ∧ (Y v ∨ Z v) := by
    obtain ⟨v, r, h1, h2⟩ := hF.dense s hs
    obtain ⟨a, h3, ⟨h4, h5, h6⟩ | ⟨-, h6, -⟩⟩ := hFR v r h2
    · exact ⟨v, h1, .inl ⟨a, h4.mem_left, h3, r, h5.mem_left, h2, h6⟩⟩
    · exact ⟨v, h1, .inr (hZd h6 h3)⟩
  let E' := ZFSet.sep (fun z ↦ ∃ v ∈ P'.P, ∃ x ∈ ZFSet.prod grid C, z = ZFSet.pair v x ∧
    ((Y v ∧ z ∈ E₁) ∨ (Z v ∧ ZFSet.pair (restrict v k) x ∈ E)))
      (ZFSet.prod P'.P (ZFSet.prod grid C))
  have hgC : ZFSet.prod grid C ∈ V := prod_mem hgV hC
  have hE'V : E' ∈ V := sep_mem_of_definable (by zfdef [hY, hZ]) (prod_mem hP hgC)
  have hm {v x} (hv : v ∈ P'.P) : ZFSet.pair v x ∈ E' ↔
      (Y v ∧ ZFSet.pair v x ∈ E₁) ∨ (Z v ∧ ZFSet.pair (restrict v k) x ∈ E) := by
    constructor
    · intro h
      obtain ⟨-, v', -, x', -, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · intro h
      have hx : x ∈ ZFSet.prod grid C := by
        rcases h with ⟨-, h⟩ | ⟨-, h⟩
        · exact (ZFSet.pair_mem_prod.mp (hE₁.sub h)).2
        · exact (ZFSet.pair_mem_prod.mp (hE.sub h)).2
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, hx⟩, v, hv, x, hx, rfl, h⟩
  have hE'P {v x} (h : ZFSet.pair v x ∈ E') : v ∈ P'.P :=
    (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h).1).1
  refine ⟨E', hE'V, ⟨ZFSet.sep_subset, fun h1 h2 ↦ ?_, fun h1 h2 ↦ ?_, fun h1 ↦ ?_,
    fun s hs x hx ↦ ?_⟩, fun i hi s hs hle ↦ ?_, fun i hi s hs hle ↦ ?_⟩
  · refine (hm h1.mem_left).mpr ?_
    rcases (hm h1.mem_right).mp h2 with ⟨h3, h4⟩ | ⟨h3, h4⟩
    · exact .inl ⟨hYd h3 h1, hE₁.down h1 h4⟩
    · exact .inr ⟨hZd h3 h1, hE.down (h₁.mono h1) h4⟩
  · rcases (hm (hE'P h1)).mp h1 with ⟨h3, h4⟩ | ⟨h3, h4⟩ <;>
      rcases (hm (hE'P h2)).mp h2 with ⟨h5, h6⟩ | ⟨h5, h6⟩
    · exact hE₁.unique h4 h6
    · exact (hYZ h3 h5).elim
    · exact (hYZ h5 h3).elim
    · exact hE.unique h4 h6
  · rcases (hm (hE'P h1)).mp h1 with ⟨-, h4⟩ | ⟨-, h4⟩
    · exact hE₁.small h4
    · exact hE.small h4
  · obtain ⟨v, h1, h2 | h2⟩ := hd s hs
    · obtain ⟨w, a, h3, h4⟩ := hE₁.dense v h1.mem_left x hx
      exact ⟨w, a, h3.trans h1, (hm h3.mem_left).mpr (.inl ⟨hYd h2 h3, h4⟩)⟩
    · obtain ⟨w, a, h3, h4⟩ := hE.dense _ (h₁.res h1.mem_left) x hx
      obtain ⟨w', h5, rfl⟩ := h₁.glue h1.mem_left h3
      exact ⟨w', a, h5.trans h1, (hm h5.mem_left).mpr (.inr ⟨hZd h2 h5, h4⟩)⟩
  · obtain ⟨v, h1, ⟨a, ha, h2, r, hr, h3, h4⟩ | h2⟩ := hd s hs
    · obtain ⟨r₁, h5, h6, h7, h8⟩ := hE₁r v r h3 i hi v h1.mem_left (.refl h1.mem_left)
      refine ⟨r₁, h5, h6.trans h4.1, h7.trans h1, fun e he m hm' ↦ ?_⟩
      obtain ⟨b, hb, h9, h10⟩ := h8 e he m hm'
      exact ⟨b, hb, (hm h7.mem_left).mpr (.inl ⟨hYd ⟨a, ha, h2, r, hr, h3, h4⟩ h7, h9⟩), h10⟩
    · have key (n : ℕ) : ∃ r₁, Q.Le r₁ p ∧ P'.Le (restrict r₁ k') v ∧
          Agree C E D (restrict r₁ k) r₁ (zfNat n) := by
        induction n with
        | zero =>
          obtain ⟨r₁, h3, h4⟩ := h₂.glue hp (h1.trans hle)
          exact ⟨r₁, h3, h4.symm ▸ .refl h1.mem_left, fun e he ↦ (ZFSet.notMem_empty e he).elim⟩
        | succ n ih =>
          obtain ⟨r₁, h3, h4, h5⟩ := ih
          by_contra! h
          refine h2 _ h4.mem_left h4 r₁ h3.mem_left ⟨h3, rfl, _, zfNat_mem_omega n, h5,
            fun r' _ h6 h7 ↦ h r' h6 (h7.trans h4)⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨r₁, h3, h4, h5⟩ := key n
      refine ⟨r₁, h3.mem_left, h3, h4.trans h1, fun e he m hm' ↦ ?_⟩
      obtain ⟨b, hb, h9, h10⟩ := h5 e he m hm'
      exact ⟨b, hb, (hm h4.mem_left).mpr (.inr ⟨hZd h2 h4, by rwa [hrr]⟩), h10⟩
  · obtain ⟨r, hrQ, h1, h2, h3⟩ := hr i hi s hs hle
    obtain ⟨v, h4, h5⟩ := hd _ (h₂.res hrQ)
    have h6 := h₁.mono h4
    rw [hrr] at h6
    rcases h5 with ⟨a, ha, h7, r₁, hr₁, h8, h9⟩ | h5
    · have hy : Y v := ⟨a, ha, h7, r₁, hr₁, h8, h9⟩
      obtain ⟨h10, rfl, j, hj, h11, h12⟩ := h9
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨r', h13, h14⟩ := h₂.glue hrQ h4
      have hr' : P.Le (restrict r' k) (restrict r k) := by
        have := h₁.mono (h14.symm ▸ h4)
        rwa [hrr, hrr] at this
      have hnj : n ≤ j := by
        by_contra! hlt
        refine h12 r' h13.mem_left (h13.trans h1) (h14.symm ▸ h7)
          ((h3.mono hE hD hr' h13).of_subset fun x hx ↦ ?_)
        obtain ⟨m, hm, rfl⟩ := mem_zfNat.mp (show x ∈ zfNat (j + 1) from hx)
        exact zfNat_mem_iff.mpr (by omega)
      obtain ⟨r₂, h15, h16, h17, h18⟩ := hE₁r v r₁ h8 _ hi v h4.mem_left (.refl h4.mem_left)
      have h19 := h₁.mono (h17.trans h7)
      rw [hrr, hrr] at h19
      refine ⟨restrict r₂ k', h17.mem_left, (h17.trans h4).trans (h₂.mono h1),
        ((h₁.mono h17).trans h6).trans h2, fun e he m hm' ↦ ?_⟩
      have hs {x : ZFSet.{u}} (hx : x ∈ zfNat n) : x ∈ zfNat j := by
        obtain ⟨m, hm, rfl⟩ := mem_zfNat.mp hx
        exact zfNat_mem_iff.mpr (by omega)
      obtain ⟨b, hb, h20, h21⟩ := h11 e (hs he) m (hs hm')
      obtain ⟨c, -, h22, h23⟩ := h18 e he m hm'
      obtain rfl := hD.unique (hD.down h16 h21) h23
      exact ⟨b, hb, by rw [hrr]; exact hE.down h19 h20,
        (hm h17.mem_left).mpr (.inl ⟨hYd hy h17, h22⟩)⟩
    · refine ⟨v, h4.mem_left, h4.trans (h₂.mono h1), h6.trans h2, fun e he m hm' ↦ ?_⟩
      obtain ⟨b, hb, h7, -⟩ := h3 e he m hm'
      exact ⟨b, hb, hE.down h6 h7, (hm h4.mem_left).mpr (.inr ⟨h5, hE.down h6 h7⟩)⟩

end Interpretations

/-! ## Tables in an elementary submodel -/

section Submodels

open PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P P' Q : ForcingPoset V}
  {θ N I C W D E F k k' p r s : ZFSet.{u}}

/-- The submodel contains the poset. -/
structure Has (N : ZFSet.{u}) (P : ForcingPoset V) : Prop where
  carrier : P.P ∈ N
  order : P.le ∈ N

/-- The pairs of a condition and its restriction. -/
noncomputable def resSet (P Q : ForcingPoset V) (k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun r u ↦ u = restrict r k) Q.P P.P

/-- Elements of the set of pairs. -/
theorem mem_resSet (h : Proj P Q k) : ZFSet.pair r s ∈ resSet P Q k ↔
    r ∈ Q.P ∧ s = restrict r k := by
  constructor
  · intro hz
    obtain ⟨_, h1, _, -, he, h2⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2⟩
  · rintro ⟨h1, rfl⟩
    exact ZFSet.mem_pairSep.mpr ⟨r, h1, _, h.res h1, rfl, rfl⟩

/-- The set of natural numbers belongs to the submodel. -/
theorem omega_in (hm : Model V θ N) (hP : Has N P) : ZFSet.omega ∈ N :=
  elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP.carrier⟩

/-- Products of members belong to the submodel. -/
theorem prod_in (hm : Model V θ N) {A B : ZFSet.{u}} (hA : A ∈ N) (hB : B ∈ N) :
    ZFSet.prod A B ∈ N :=
  ProperIteration.prod_mem_submodel hm hA hB

/-- The set of pairs of natural numbers belongs to the submodel. -/
theorem grid_in (hm : Model V θ N) (hP : Has N P) : grid ∈ N :=
  prod_in hm (omega_in hm hP) (omega_in hm hP)

/-- The restriction relation belongs to the submodel. -/
theorem resSet_in (hm : Model V θ N) (hP : Has N P) (hQ : Has N Q) (hk : k ∈ N) :
    resSet P Q k ∈ N := by
  have hkV := hm.trans hk
  exact LaverHitting.reflect_relation hm.mem hm.regular hm.omega hm.elem.2.2 hQ.carrier hP.carrier
    (by zfdef) (pureDelta0_isRestrict 0 1 2).toPureFormula (ρ := fun _ ↦ k) (fun _ ↦ hk)
    fun _ _ _ _ ↦ Iff.rfl

/-- Being a table, by a bounded formula. -/
def TableB (P le J I C W D : ZFSet.{u}) : Prop :=
  (∀ z ∈ D, z ∈ J) ∧
  (∀ p ∈ P, ∀ q ∈ P, ∀ x ∈ I, ∀ a ∈ C, ZFSet.pair q p ∈ le →
    ZFSet.pair p (ZFSet.pair x a) ∈ D → ZFSet.pair q (ZFSet.pair x a) ∈ D) ∧
  (∀ p ∈ P, ∀ x ∈ I, ∀ a ∈ C, ∀ b ∈ C, ZFSet.pair p (ZFSet.pair x a) ∈ D →
    ZFSet.pair p (ZFSet.pair x b) ∈ D → a = b) ∧
  (∀ p ∈ P, ∀ x ∈ I, ∀ a ∈ C, ZFSet.pair p (ZFSet.pair x a) ∈ D → ZFSet.pair x a ∈ W) ∧
  ∀ p ∈ P, ∀ x ∈ I, ∃ q ∈ P, ∃ a ∈ C, ZFSet.pair q p ∈ le ∧ ZFSet.pair q (ZFSet.pair x a) ∈ D

/-- The bounded formula describes tables. -/
theorem tableB_iff : TableB Q.P Q.le (ZFSet.prod Q.P (ZFSet.prod I C)) I C W D ↔
    Table Q I C W D := by
  constructor
  · rintro ⟨h1, h2, h3, h4, h5⟩
    have hs {p x a} (h : ZFSet.pair p (ZFSet.pair x a) ∈ D) : p ∈ Q.P ∧ x ∈ I ∧ a ∈ C := by
      obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (h1 _ h)
      exact ⟨h1, ZFSet.pair_mem_prod.mp h2⟩
    refine ⟨fun z hz ↦ h1 z hz, fun {p q x} hle h ↦ ?_, fun h h' ↦ ?_, fun h ↦ ?_,
      fun p hp x hx ↦ ?_⟩
    · obtain ⟨-, hz⟩ := ZFSet.pair_mem_prod.mp (h1 _ h)
      obtain ⟨y, hy, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz
      exact h2 p hle.mem_right q hle.mem_left y hy a ha hle h
    · exact h3 _ (hs h).1 _ (hs h).2.1 _ (hs h).2.2 _ (hs h').2.2 h h'
    · exact h4 _ (hs h).1 _ (hs h).2.1 _ (hs h).2.2 h
    · obtain ⟨q, -, a, -, h⟩ := h5 p hp x hx
      exact ⟨q, a, h⟩
  · intro h
    refine ⟨fun z hz ↦ h.sub hz, fun p _ q _ x _ a _ hle ↦ h.down hle,
      fun p _ x _ a _ b _ ↦ h.unique, fun p _ x _ a _ ↦ h.small, fun p hp x hx ↦ ?_⟩
    obtain ⟨q, a, h1, h2⟩ := h.dense p hp x hx
    exact ⟨q, h1.mem_left, a, (h.mem h2).2.2, h1, h2⟩

/-- Interpretation, by a bounded formula. -/
def ReadsB (O G C PP Pl QP Ql R E D s r : ZFSet.{u}) : Prop :=
  ∀ i ∈ O, ∀ s' ∈ PP, ZFSet.pair s' s ∈ Pl → ∃ r' ∈ QP, ZFSet.pair r' r ∈ Ql ∧
    ∃ t ∈ PP, ZFSet.pair r' t ∈ R ∧ ZFSet.pair t s' ∈ Pl ∧ ∀ e ∈ i, ∀ m ∈ i, ∃ a ∈ C,
      ∃ x ∈ G, x = ZFSet.pair e m ∧ ZFSet.pair t (ZFSet.pair x a) ∈ E ∧
        ZFSet.pair r' (ZFSet.pair x a) ∈ D

/-- The bounded formula describes interpretations. -/
theorem readsB_iff (h : Proj P Q k) : ReadsB ZFSet.omega grid C P.P P.le Q.P Q.le (resSet P Q k)
    E D s r ↔ Reads C P Q k E D s r := by
  refine forall₂_congr fun i hi ↦ forall₂_congr fun s' _ ↦ imp_congr_right fun _ ↦
    exists_congr fun r' ↦ and_congr_right fun hr' ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨t, -, h1, h2, h3⟩
    obtain rfl := ((mem_resSet h).mp h1).2
    refine ⟨h2, fun e he m hm ↦ ?_⟩
    obtain ⟨a, ha, x, -, rfl, h4⟩ := h3 e he m hm
    exact ⟨a, ha, h4⟩
  · rintro ⟨h2, h3⟩
    refine ⟨_, h.res hr', (mem_resSet h).mpr ⟨hr', rfl⟩, h2, fun e he m hm ↦ ?_⟩
    obtain ⟨a, ha, h4⟩ := h3 e he m hm
    have hs {x : ZFSet.{u}} (hx : x ∈ i) : x ∈ ZFSet.omega :=
      isOrdinal_omega.isTransitive _ hi hx
    exact ⟨a, ha, _, ZFSet.pair_mem_prod.mpr ⟨hs he, hs hm⟩, rfl, h4⟩

/-- **Division at an intermediate stage in the submodel.** -/
theorem exists_divide_mem (hm : Model V θ N) (hP : Has N P) (hP' : Has N P') (hQ : Has N Q)
    (hk : k ∈ N) (hk' : k' ∈ N) (hkk : k ⊆ k') (h₁ : Proj P P' k) (h₂ : Proj P' Q k')
    (hC : C ∈ N) (hW : W ∈ N) (hD : Table Q grid C W D) (hDN : D ∈ N) (hE : Table P grid C W E)
    (hEN : E ∈ N) (hp : p ∈ Q.P) (hpN : p ∈ N) (hs : restrict p k ∈ N) (hs' : restrict p k' ∈ N)
    (hr : Reads C P Q k E D (restrict p k) p) :
    ∃ E' ∈ N, Table P' grid C W E' ∧ Reads C P' Q k' E' D (restrict p k') p ∧
      Reads C P P' k E E' (restrict p k) (restrict p k') := by
  obtain ⟨E', hE', h1, h2, h3⟩ := exists_divide (hm.trans hk) (hm.trans hk') hkk h₁ h₂
    (hm.trans hC) hD (hm.trans hDN) hE (hm.trans hEN) hp hr
  have hne : ∃ a, a ∈ N := ⟨_, hk⟩
  have hω := omega_in hm hP
  have hg := grid_in hm hP
  have hR₁ := resSet_in hm hP hP' hk
  have hR₂ := resSet_in hm hP' hQ hk'
  obtain ⟨hPc, hPo⟩ := hP
  obtain ⟨hPc', hPo'⟩ := hP'
  obtain ⟨hQc, hQo⟩ := hQ
  have hJ := prod_in hm hPc' (prod_in hm hg hC)
  obtain ⟨X, hX, h4, h5, h6⟩ := exists_mem_model hm hJ (R := fun X ↦
    TableB P'.P P'.le (ZFSet.prod P'.P (ZFSet.prod grid C)) grid C W X ∧
    ReadsB ZFSet.omega grid C P'.P P'.le Q.P Q.le (resSet P' Q k') X D (restrict p k') p ∧
    ReadsB ZFSet.omega grid C P.P P.le P'.P P'.le (resSet P P' k) E X (restrict p k)
      (restrict p k')) (by unfold TableB ReadsB; bdef hne) hE' h1.sub
    ⟨tableB_iff.mpr h1, (readsB_iff h₂).mpr h2, (readsB_iff h₁).mpr h3⟩
  exact ⟨X, hX, tableB_iff.mp h4, (readsB_iff h₂).mp h5, (readsB_iff h₁).mp h6⟩

/-- The stages of a countable support iteration are projections. -/
theorem proj_stage {M : CTM.{u}} {κ β : ZFSet.{u}} (S : CSIterSpec M κ) (hk : k ∈ insert κ κ)
    (hβ : β ∈ insert κ κ) (hkβ : k ⊆ β) : Proj (csIterPoset M S hk) (csIterPoset M S hβ) k where
  res := res_mem hk
  mono := csIter_le_restrict S hk hβ
  meet {r s} hr hs := by
    obtain ⟨h0, h1, h2, -⟩ := csIterConcat_props S hk hβ hkβ hs.mem_left hr hs
    refine ⟨_, h2, h1, fun x hx hxs ↦ le_of_tail hx.mem_left h0 (h1.symm ▸ hxs) ?_⟩
    intro γ hg hnk hd hi K hK hxK
    have hsk := ((mem_csIterP S hk).mp hs.mem_left).2.2.1
    have hmem {v : ZFSet.{u}} : ZFSet.pair γ v ∈ csIterConcat s k r ↔ ZFSet.pair γ v ∈ r := by
      unfold csIterConcat
      rw [ZFSet.mem_union, ZFSet.mem_sep]
      constructor
      · rintro (h | h)
        · exact (hnk (hsk (mem_dom.mpr ⟨v, h⟩))).elim
        · exact h.1
      · exact fun h ↦ .inr ⟨h, γ, v, rfl, hnk⟩
    have hdr : γ ∈ dom r := by
      obtain ⟨v, hv⟩ := mem_dom.mp hd
      exact mem_dom.mpr ⟨v, hmem.mp hv⟩
    have he : apply (csIterConcat s k r) γ = apply r γ := by
      have hfr := ((mem_csIterP S hβ).mp hr).2.1
      have hfc := ((mem_csIterP S hβ).mp h0).2.1
      exact apply_eq_of_mem hfc (hmem.mpr (pair_apply_mem hfr hdr))
    rw [he]
    exact eval_le hx hg hdr hK hxK
  top {s} hs := by
    have h : restrict (csIterPoset M S hβ).one k = (csIterPoset M S hk).one :=
      (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (mem_restrict.mp hz).1
    rw [h]
    exact (csIterPoset M S hk).le_one s hs

end Submodels

end TopologyByExample.Forcing.RandomGuess
