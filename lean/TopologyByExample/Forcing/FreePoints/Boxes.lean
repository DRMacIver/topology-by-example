/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.FreePoints.Points
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.FiniteBound
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.PPoint.Recursion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# A maximal ideal of families of boxes

A box in a product of point families is given by a finite set of pairs `(ξ, A)`. It contains the
points which are near `A` at the index `ξ` for each of these pairs. We consider families of boxes
whose indices belong to a countable set, and a maximal ideal `J` of such families such that no
member of `J` covers the product, and such that each set `A` in the cover with index `ξ` gives a
member of `J`. Since the product has the convergence property for countably many indices, the ideal
is closed under countable unions.

Let `O` be a family of boxes outside `J`. We call a point bad if the boxes of `O` which contain it
form a subfamily of a member of `J`. Then some member of `J` covers all bad points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ A F J N O O' S U W b g k l m n s t u x y z ξ η σ : ZFSet.{u}}

/-- The set of all sets of natural numbers. -/
abbrev rls (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  powersetIn V ZFSet.omega

/-- The set of boxes. -/
@[expose] def bxs (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : ZFSet.{u} :=
  b3FinSubsetsIn V (ZFSet.prod X (rls V))

/-- The point `x` belongs to the box `b`. -/
@[expose] def InBox (V : Set ZFSet.{u}) [TransitiveModel V] (X x b : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ X, ∀ A ∈ rls V, ZFSet.pair ξ A ∈ b → NearAt x ξ (· ∈ A)

/-- All indices of the box `b` belong to `u`. -/
@[expose] def OnSet (V : Set ZFSet.{u}) [TransitiveModel V] (X b u : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ X, ∀ A ∈ rls V, ZFSet.pair ξ A ∈ b → ξ ∈ u

/-- The set of families of boxes with countably many indices. -/
@[expose] def fms (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun O ↦ ∃ u ∈ powersetIn V X, IsCountableIn V u ∧ ∀ b ∈ O, OnSet V X b u)
    (powersetIn V (bxs V X))

/-- The point `x` belongs to some box of the family `O`. -/
@[expose] def InSome (V : Set ZFSet.{u}) [TransitiveModel V] (X x O : ZFSet.{u}) : Prop :=
  ∃ b ∈ O, InBox V X x b

/-- The boxes of `O` which contain `x` form a subfamily of a member of `J`. -/
@[expose] def Bad (V : Set ZFSet.{u}) [TransitiveModel V] (X J O x : ZFSet.{u}) : Prop :=
  ∃ S ∈ J, ∀ b ∈ O, InBox V X x b → b ∈ S

/-- A maximal ideal of families of boxes as described above. -/
structure MaxIdeal (V : Set ZFSet.{u}) [TransitiveModel V] (X τ φ J : ZFSet.{u}) : Prop where
  mem : J ∈ V
  sub : J ⊆ fms V X
  finite : ∀ F : Set ZFSet.{u}, F.Finite → (∀ O ∈ F, O ∈ J) →
    ∃ x ∈ pts V X τ, ∀ O ∈ F, ¬ InSome V X x O
  max : ∀ O ∈ fms V X, O ∉ J → ∃ F : Set ZFSet.{u}, F.Finite ∧ (∀ O ∈ F, O ∈ J) ∧
    ∀ x ∈ pts V X τ, InSome V X x O ∨ ∃ O' ∈ F, InSome V X x O'
  cover : ∀ ξ ∈ X, ∀ A ∈ rls V, ZFSet.pair ξ A ∈ φ → {{ZFSet.pair ξ A}} ∈ J

theorem rls_mem : rls V ∈ V := powersetIn_mem omega_mem

theorem bxs_mem (hX : X ∈ V) : bxs V X ∈ V := b3FinSubsetsIn_mem (prod_mem hX rls_mem)

theorem mem_bxs (hX : X ∈ V) : b ∈ bxs V X ↔
    b ⊆ ZFSet.prod X (rls V) ∧ {x | x ∈ b}.Finite := mem_finSubsetsIn_iff (prod_mem hX rls_mem)

theorem definable_inBox (hX : X ∈ V) : Definable2 V (InBox V X) := by
  have h1 := rls_mem (V := V)
  unfold InBox NearAt
  zfdef

theorem definable_onSet (hX : X ∈ V) : Definable2 V (OnSet V X) := by
  have h1 := rls_mem (V := V)
  unfold OnSet
  zfdef

theorem definable_inSome (hX : X ∈ V) : Definable2 V (InSome V X) := by
  have h := definable_inBox hX
  unfold InSome
  zfdef [h]

theorem definable_bad (hX : X ∈ V) (hJ : J ∈ V) : Definable2 V (Bad V X J) := by
  have h := definable_inBox hX
  unfold Bad
  zfdef [h]

theorem fms_mem (hX : X ∈ V) : fms V X ∈ V := by
  have h1 := powersetIn_mem hX
  have h := definable_onSet hX
  have h2 := definable1_isCountableIn (M := V)
  exact sep_mem_of_definable (by zfdef [h, h2]) (powersetIn_mem (bxs_mem hX))

theorem mem_fms (hX : X ∈ V) : O ∈ fms V X ↔ O ∈ V ∧ O ⊆ bxs V X ∧
    ∃ u ∈ V, u ⊆ X ∧ IsCountableIn V u ∧ ∀ b ∈ O, OnSet V X b u := by
  rw [fms, ZFSet.mem_sep, mem_powersetIn (bxs_mem hX), and_assoc]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun u ↦ ?_
  rw [mem_powersetIn hX, and_assoc]

theorem fms_union (hX : X ∈ V) (h : O ∈ fms V X) (h' : O' ∈ fms V X) : O ∪ O' ∈ fms V X := by
  obtain ⟨h1, h2, u, hu, huX, huc, h3⟩ := (mem_fms hX).mp h
  obtain ⟨h1', h2', u', hu', huX', huc', h3'⟩ := (mem_fms hX).mp h'
  refine (mem_fms hX).mpr ⟨union_mem h1 h1', fun b hb ↦ ?_, u ∪ u', union_mem hu hu',
    fun b hb ↦ ?_, isCountableIn_union hu hu' huc huc', fun b hb ξ hξ A hA h ↦ ?_⟩
  · exact (ZFSet.mem_union.mp hb).elim (h2 ·) (h2' ·)
  · exact (ZFSet.mem_union.mp hb).elim (huX ·) (huX' ·)
  · rw [ZFSet.mem_union]
    exact (ZFSet.mem_union.mp hb).imp (fun hb ↦ h3 b hb ξ hξ A hA h)
      fun hb ↦ h3' b hb ξ hξ A hA h

theorem fms_subset (hX : X ∈ V) (h : O ∈ fms V X) (hV : O' ∈ V) (hs : O' ⊆ O) :
    O' ∈ fms V X := by
  obtain ⟨-, h2, u, hu, huX, huc, h3⟩ := (mem_fms hX).mp h
  exact (mem_fms hX).mpr ⟨hV, fun b hb ↦ h2 (hs hb), u, hu, huX, huc, fun b hb ↦ h3 b (hs hb)⟩

/-- A set of boxes on a countable set of indices belongs to `fms V X`. -/
theorem sep_mem_fms (hX : X ∈ V) (hu : u ∈ V) (huX : u ⊆ X) (huc : IsCountableIn V u)
    {P : ZFSet.{u} → Prop} (hP : Definable1 V P) :
    ZFSet.sep (fun b ↦ OnSet V X b u ∧ P b) (bxs V X) ∈ fms V X := by
  have h := definable_onSet hX
  exact (mem_fms hX).mpr ⟨sep_mem_of_definable (by zfdef [h, hP]) (bxs_mem hX), ZFSet.sep_subset,
    u, hu, huX, huc, fun b hb ↦ (ZFSet.mem_sep.mp hb).2.1⟩

theorem single_mem_fms (hX : X ∈ V) (hξ : ξ ∈ X) (hA : A ∈ rls V) :
    {{ZFSet.pair ξ A}} ∈ fms V X := by
  have hξV := trans hX hξ
  have hp := ZFSet.pair_mem_prod.mpr ⟨hξ, hA⟩
  have hpV := trans (prod_mem hX rls_mem) hp
  have hc : IsCountableIn V {ξ} := by
    have := isCountableIn_insert hξV (empty_mem V) isCountableIn_empty
    rwa [LawfulSingleton.insert_empty_eq] at this
  refine (mem_fms hX).mpr ⟨singleton_mem (singleton_mem hpV), fun b hb ↦ ?_, {ξ},
    singleton_mem hξV, fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hξ, hc, fun b hb η _ B _ h ↦ ?_⟩
  · rw [ZFSet.mem_singleton.mp hb]
    refine (mem_bxs hX).mpr ⟨fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hp, ?_⟩
    exact (Set.finite_singleton (ZFSet.pair ξ A)).subset fun x hx ↦ ZFSet.mem_singleton.mp hx
  · rw [ZFSet.mem_singleton.mp hb, ZFSet.mem_singleton] at h
    exact ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp h).1

theorem inSome_single (hξ : ξ ∈ X) (hA : A ∈ rls V) :
    InSome V X x {{ZFSet.pair ξ A}} ↔ NearAt x ξ (· ∈ A) := by
  constructor
  · rintro ⟨b, hb, h⟩
    rw [ZFSet.mem_singleton.mp hb] at h
    exact h ξ hξ A hA (ZFSet.mem_singleton.mpr rfl)
  · refine fun h ↦ ⟨_, ZFSet.mem_singleton.mpr rfl, fun η _ B _ hp ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hp)
    exact h

/-! ### Neighbourhoods -/

/-- At the indices given by the pairs `(ξ, k)` in `g` the point `y` is near the row with number `k`
of `x`. -/
@[expose] def NearG (X x g y : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ X, ∀ k ∈ ZFSet.omega, ZFSet.pair ξ k ∈ g →
    NearAt y ξ fun j ↦ ZFSet.pair ξ (ZFSet.pair k j) ∈ x

/-- The finite sets of pairs `(ξ, k)` with `ξ ∈ u`. -/
abbrev gds (V : Set ZFSet.{u}) [TransitiveModel V] (u : ZFSet.{u}) : ZFSet.{u} :=
  b3FinSubsetsIn V (ZFSet.prod u ZFSet.omega)

theorem mem_gds (hu : u ∈ V) : g ∈ gds V u ↔
    g ⊆ ZFSet.prod u ZFSet.omega ∧ {x | x ∈ g}.Finite :=
  mem_finSubsetsIn_iff (prod_mem hu omega_mem)

theorem gds_countable (hu : u ∈ V) (huc : IsCountableIn V u) : IsCountableIn V (gds V u) :=
  b3_hasInjectionIn_finSubsetsIn (prod_mem hu omega_mem) omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h ↦ h) (isCountableIn_prod hu omega_mem huc isCountableIn_omega)

theorem NearG.mono (h : NearG X x g y) {g' : ZFSet.{u}} (hs : g' ⊆ g) : NearG X x g' y :=
  fun ξ hξ k hk hg ↦ h ξ hξ k hk (hs hg)

/-- Each box containing `x` contains a neighbourhood of `x`. -/
theorem exists_nhds (hX : X ∈ V) (hu : u ∈ V) (hb : b ∈ bxs V X) (hbu : OnSet V X b u)
    (hx : InBox V X x b) : ∃ g ∈ gds V u, ∀ ξ ∈ X, ∀ A ∈ rls V, ZFSet.pair ξ A ∈ b →
      ∃ k ∈ ZFSet.omega, ZFSet.pair ξ k ∈ g ∧
        ∀ j ∈ ZFSet.omega, ZFSet.pair ξ (ZFSet.pair k j) ∈ x → j ∈ A := by
  obtain ⟨hs, hf⟩ := (mem_bxs hX).mp hb
  have h (p : {p // p ∈ b}) : ∃ q ∈ ZFSet.prod u ZFSet.omega, ∃ ξ A k, p.val = ZFSet.pair ξ A ∧
      q = ZFSet.pair ξ k ∧ ∀ j ∈ ZFSet.omega, ZFSet.pair ξ (ZFSet.pair k j) ∈ x → j ∈ A := by
    obtain ⟨p, hp⟩ := p
    obtain ⟨ξ, hξ, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hs hp)
    obtain ⟨k, hk, h⟩ := hx ξ hξ A hA hp
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hbu ξ hξ A hA hp, hk⟩, ξ, A, k, rfl, rfl, h⟩
  choose q hq hqv using h
  have : Finite {p // p ∈ b} := hf
  have hr : (Set.range q).Finite := Set.finite_range q
  obtain ⟨g, hg, hgm⟩ := CccPrecaliber.exists_finite_mem (M := V) (prod_mem hu omega_mem)
    hr.toFinset fun x hx ↦ by
      obtain ⟨p, rfl⟩ := hr.mem_toFinset.mp hx
      exact hq p
  refine ⟨g, hg, fun ξ hξ A hA hp ↦ ?_⟩
  obtain ⟨ξ', A', k, he, he', h⟩ := hqv ⟨_, hp⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hm := (hgm _).mpr (hr.mem_toFinset.mpr ⟨⟨_, hp⟩, rfl⟩)
  rw [he'] at hm
  exact ⟨k, (ZFSet.pair_mem_prod.mp (he' ▸ hq ⟨_, hp⟩)).2, hm, h⟩

/-- The neighbourhood of `x` given by `g` is a box. -/
theorem exists_nhds_box (hX : X ∈ V) (hu : u ∈ V) (huX : u ⊆ X) (hx : x ∈ V)
    (hg : g ∈ gds V u) : ∃ b ∈ bxs V X, OnSet V X b u ∧ (∀ y, InBox V X y b ↔ NearG X x g y) ∧
      (∀ p ∈ b, ∃ ξ k, ZFSet.pair ξ k ∈ g ∧ p = ZFSet.pair ξ (ZFSet.sep
        (fun j ↦ ZFSet.pair ξ (ZFSet.pair k j) ∈ x) ZFSet.omega)) ∧
      ∀ ξ k, ZFSet.pair ξ k ∈ g → ZFSet.pair ξ (ZFSet.sep
        (fun j ↦ ZFSet.pair ξ (ZFSet.pair k j) ∈ x) ZFSet.omega) ∈ b := by
  obtain ⟨hs, hf⟩ := (mem_gds hu).mp hg
  have hω := omega_mem (M := V)
  have h (p : {p // p ∈ g}) : ∃ q ∈ ZFSet.prod X (rls V), ∃ ξ k, p.val = ZFSet.pair ξ k ∧
      q = ZFSet.pair ξ (ZFSet.sep (fun j ↦ ZFSet.pair ξ (ZFSet.pair k j) ∈ x) ZFSet.omega) := by
    obtain ⟨p, hp⟩ := p
    obtain ⟨ξ, hξ, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hs hp)
    have hξV := trans hu hξ
    have hkV := trans hω hk
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨huX hξ, (mem_powersetIn hω).mpr
      ⟨sep_mem_of_definable (by zfdef) hω, ZFSet.sep_subset⟩⟩, ξ, k, rfl, rfl⟩
  choose q hq hqv using h
  have : Finite {p // p ∈ g} := hf
  have hr : (Set.range q).Finite := Set.finite_range q
  obtain ⟨b, hb, hbm⟩ := CccPrecaliber.exists_finite_mem (M := V) (prod_mem hX rls_mem)
    hr.toFinset fun x hx ↦ by
      obtain ⟨p, rfl⟩ := hr.mem_toFinset.mp hx
      exact hq p
  have hbq (p) (hp : p ∈ b) : ∃ ξ k, ZFSet.pair ξ k ∈ g ∧ p = ZFSet.pair ξ (ZFSet.sep
      (fun j ↦ ZFSet.pair ξ (ZFSet.pair k j) ∈ x) ZFSet.omega) := by
    obtain ⟨⟨p', hp'⟩, rfl⟩ := hr.mem_toFinset.mp ((hbm p).mp hp)
    obtain ⟨ξ, k, he, he'⟩ := hqv ⟨p', hp'⟩
    exact ⟨ξ, k, (show p' = _ from he) ▸ hp', he'⟩
  refine ⟨b, hb, fun ξ hξ A hA hp ↦ ?_, fun y ↦ ⟨fun h ξ hξ k hk hp ↦ ?_,
    fun h ξ hξ A hA hp ↦ ?_⟩, hbq, fun ξ k hp ↦ ?_⟩
  · obtain ⟨η, k, hk, he⟩ := hbq _ hp
    exact (ZFSet.pair_inj.mp he).1 ▸ (ZFSet.pair_mem_prod.mp (hs hk)).1
  · obtain ⟨ξ', k', he, he'⟩ := hqv ⟨_, hp⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hm := (hbm _).mpr (hr.mem_toFinset.mpr ⟨⟨_, hp⟩, rfl⟩)
    have hA := (ZFSet.pair_mem_prod.mp (he' ▸ hq ⟨_, hp⟩)).2
    rw [he'] at hm
    exact (h ξ hξ _ hA hm).mono fun j _ hj ↦ (ZFSet.mem_sep.mp hj).2
  · obtain ⟨η, k, hk, he⟩ := hbq _ hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (h ξ hξ k (ZFSet.pair_mem_prod.mp (hs hk)).2 hk).mono fun j hj h ↦
      ZFSet.mem_sep.mpr ⟨hj, h⟩
  · obtain ⟨ξ', k', he, he'⟩ := hqv ⟨_, hp⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact he' ▸ (hbm _).mpr (hr.mem_toFinset.mpr ⟨⟨_, hp⟩, rfl⟩)

/-- Along `N` the points of the sequence `σ` converge to `y` at all indices in `u`. -/
@[expose] def ConvOn (σ N y u : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ u, ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ l ∈ N, m ∈ l →
    NearAt (apply σ l) ξ fun j ↦ ZFSet.pair ξ (ZFSet.pair k j) ∈ y

/-- Almost all points of a convergent sequence belong to a given neighbourhood of the limit. -/
theorem ConvOn.nearG (h : ConvOn σ N y u) (hNω : N ⊆ ZFSet.omega) (hu : u ∈ V)
    (hg : g ∈ gds V u) : ∃ m ∈ ZFSet.omega, ∀ l ∈ N, m ∈ l → NearG X y g (apply σ l) := by
  obtain ⟨hs, hf⟩ := (mem_gds hu).mp hg
  have h (p : {p // p ∈ g}) : ∃ m ∈ ZFSet.omega, ∀ ξ k, p.val = ZFSet.pair ξ k →
      ∀ l ∈ N, m ∈ l → NearAt (apply σ l) ξ fun j ↦ ZFSet.pair ξ (ZFSet.pair k j) ∈ y := by
    obtain ⟨p, hp⟩ := p
    obtain ⟨ξ, hξ, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hs hp)
    obtain ⟨m, hm, h⟩ := h ξ hξ k hk
    refine ⟨m, hm, fun ξ' k' he ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  choose q hq hqv using h
  have : Finite {p // p ∈ g} := hf
  obtain ⟨m, hm, hb⟩ := exists_omega_bound_finite (Set.finite_range q)
    (by rintro _ ⟨p, rfl⟩; exact hq p)
  exact ⟨m, hm, fun l hl hml ξ _ k _ hp ↦ hqv ⟨_, hp⟩ ξ k rfl l hl
    ((isOrdinal_omega.mem (hNω hl)).isTransitive _ hml (hb _ ⟨_, rfl⟩))⟩

/-- Almost all points of a convergent sequence belong to a given box around the limit. -/
theorem ConvOn.inBox (h : ConvOn σ N y u) (hNω : N ⊆ ZFSet.omega) (hu : u ∈ V)
    (hX : X ∈ V) (hb : b ∈ bxs V X) (hbu : OnSet V X b u) (hy : InBox V X y b) :
    ∃ m ∈ ZFSet.omega, ∀ l ∈ N, m ∈ l → InBox V X (apply σ l) b := by
  obtain ⟨g, hg, hgb⟩ := exists_nhds hX hu hb hbu hy
  obtain ⟨m, hm, h⟩ := h.nearG (X := X) hNω hu hg
  refine ⟨m, hm, fun l hl hml ξ hξ A hA hp ↦ ?_⟩
  obtain ⟨k, hk, hkg, h'⟩ := hgb ξ hξ A hA hp
  exact (h l hl hml ξ hξ k hk hkg).mono h'

/-! ### The maximal ideal -/

namespace MaxIdeal

variable (S₀ : Fams V X τ φ) (I : MaxIdeal V X τ φ J)

include S₀ I

omit S₀ in
/-- A finite union of members of the ideal is contained in a member of the ideal. -/
theorem mem_of_covered (hO : O ∈ fms V X) (F : Set ZFSet.{u}) (hF : F.Finite)
    (hFJ : ∀ O ∈ F, O ∈ J) (h : ∀ x ∈ pts V X τ, InSome V X x O → ∃ O' ∈ F, InSome V X x O') :
    O ∈ J := by
  by_contra hn
  obtain ⟨F', hF', hFJ', hc⟩ := I.max O hO hn
  obtain ⟨x, hx, hn⟩ := I.finite (F ∪ F') (hF.union hF') fun O hO ↦ hO.elim (hFJ O) (hFJ' O)
  rcases hc x hx with h' | ⟨O', hO', h'⟩
  · obtain ⟨O', hO', h''⟩ := h x hx h'
    exact hn O' (.inl hO') h''
  · exact hn O' (.inr hO') h'

theorem mono (hO : O' ∈ V) (hs : O' ⊆ O) (h : O ∈ J) : O' ∈ J :=
  I.mem_of_covered (fms_subset S₀.index_mem (I.sub h) hO hs) {O} (Set.finite_singleton _)
    (by rintro _ rfl; exact h) fun _ _ ⟨b, hb, h'⟩ ↦ ⟨O, rfl, b, hs hb, h'⟩

theorem union (h : O ∈ J) (h' : O' ∈ J) : O ∪ O' ∈ J := by
  refine I.mem_of_covered (fms_union S₀.index_mem (I.sub h) (I.sub h')) {O, O'}
    (Set.toFinite _) (by rintro _ (rfl | rfl) <;> assumption) fun x _ ⟨b, hb, hx⟩ ↦ ?_
  rcases ZFSet.mem_union.mp hb with hb | hb
  exacts [⟨O, .inl rfl, b, hb, hx⟩, ⟨O', .inr rfl, b, hb, hx⟩]

theorem empty_mem' : ∅ ∈ J := by
  have hX := S₀.index_mem
  refine I.mem_of_covered ((mem_fms hX).mpr ⟨empty_mem V, ZFSet.empty_subset _, ∅, empty_mem V,
    ZFSet.empty_subset _, isCountableIn_empty, fun b hb ↦ (ZFSet.notMem_empty _ hb).elim⟩) ∅
    Set.finite_empty (fun _ h ↦ h.elim) fun x _ ⟨b, hb, _⟩ ↦ (ZFSet.notMem_empty _ hb).elim

omit S₀ in
/-- No member of the ideal covers the product. -/
theorem exists_avoid (h : O ∈ J) : ∃ x ∈ pts V X τ, ¬ InSome V X x O := by
  obtain ⟨x, hx, h⟩ := I.finite {O} (Set.finite_singleton _) (by rintro _ rfl; exact h)
  exact ⟨x, hx, h O rfl⟩

/-- A family outside the ideal covers the product together with a member of the ideal. -/
theorem exists_compl (hO : O ∈ fms V X) (h : O ∉ J) :
    ∃ O' ∈ J, ∀ x ∈ pts V X τ, InSome V X x O ∨ InSome V X x O' := by
  obtain ⟨F, hF, hFJ, hc⟩ := I.max O hO h
  obtain ⟨U, hU, hUF⟩ : ∃ U ∈ J, ∀ O' ∈ F, O' ⊆ U := by
    clear hc
    induction F, hF using Set.Finite.induction_on with
    | empty => exact ⟨∅, I.empty_mem' S₀, fun _ h ↦ h.elim⟩
    | @insert a s _ _ ih =>
      obtain ⟨U, hU, h⟩ := ih fun O hO ↦ hFJ O (.inr hO)
      refine ⟨a ∪ U, I.union S₀ (hFJ a (.inl rfl)) hU, fun O hO b hb ↦ ZFSet.mem_union.mpr ?_⟩
      rcases hO with rfl | hO
      exacts [.inl hb, .inr (h O hO hb)]
  refine ⟨U, hU, fun x hx ↦ (hc x hx).imp_right fun ⟨O', hO', b, hb, h⟩ ↦ ⟨b, hUF O' hO' hb, h⟩⟩

/-- **The ideal is closed under countable unions.** -/
theorem sUnion (hS : S ∈ V) (hSc : IsCountableIn V S) (hSJ : S ⊆ J) : ZFSet.sUnion S ∈ J := by
  have hX := S₀.index_mem
  have hY := S₀.pts_mem
  have hR := rls_mem (V := V)
  have hω := omega_mem (M := V)
  have hUV := sUnion_mem hS
  have hsome := definable_inSome hX
  have hpX := powersetIn_mem hX
  have hcd := definable1_isCountableIn (M := V)
  have hond := definable_onSet hX
  have hU : ZFSet.sUnion S ∈ fms V X := by
    obtain ⟨c, hc, hcf, hcv⟩ := exists_selector_of_definable (I := S) (B := powersetIn V X)
      (P := fun O u ↦ IsCountableIn V u ∧ ∀ b ∈ O, OnSet V X b u) hS hpX (by zfdef [hcd, hond])
      fun O hO ↦ by
        obtain ⟨-, -, u, hu, huX, huc, h⟩ := (mem_fms hX).mp (I.sub (hSJ hO))
        exact ⟨u, (mem_powersetIn hX).mpr ⟨hu, huX⟩, huc, h⟩
    have hcF := isFunction_of_isFunc hcf
    have hr := ran_mem hc
    have hrc := hasInjectionIn_trans hr hS hω (hasInjectionIn_ran_of_func hS hc hcf) hSc
    have hr' {u : ZFSet.{u}} (hu : u ∈ ran c) : ∃ O ∈ S, u = apply c O := by
      obtain ⟨O, hO⟩ := mem_ran.mp hu
      exact ⟨O, (ZFSet.pair_mem_prod.mp (hcf.1 hO)).1, (apply_eq_of_mem hcF hO).symm⟩
    refine (mem_fms hX).mpr ⟨hUV, fun b hb ↦ ?_, ZFSet.sUnion (ran c), sUnion_mem hr,
      fun ξ hξ ↦ ?_, isCountableIn_sUnion_of_isCountableIn hr hrc fun u hu ↦ ?_,
      fun b hb ξ hξ A hA h ↦ ?_⟩
    · obtain ⟨O, hO, hb⟩ := ZFSet.mem_sUnion.mp hb
      exact ((mem_fms hX).mp (I.sub (hSJ hO))).2.1 hb
    · obtain ⟨u, hu, hξ⟩ := ZFSet.mem_sUnion.mp hξ
      obtain ⟨O, hO, rfl⟩ := hr' hu
      exact ((mem_powersetIn hX).mp (apply_mem_codomain hcf hO)).2 hξ
    · obtain ⟨O, hO, rfl⟩ := hr' hu
      exact (hcv O hO).1
    · obtain ⟨O, hO, hb⟩ := ZFSet.mem_sUnion.mp hb
      exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨O, pair_apply_mem hcF
        ((dom_eq_of_isFunc hcf).symm ▸ hO)⟩, (hcv O hO).2 b hb ξ hξ A hA h⟩
  by_cases hne : ∃ O, O ∈ S
  swap
  · have : ZFSet.sUnion S = ∅ := (ZFSet.eq_empty _).mpr fun b hb ↦
      let ⟨O, hO, _⟩ := ZFSet.mem_sUnion.mp hb
      hne ⟨O, hO⟩
    exact this ▸ I.empty_mem' S₀
  obtain ⟨O₀, hO₀⟩ := hne
  by_contra hn
  obtain ⟨W, hW, hcov⟩ := I.exists_compl S₀ hU hn
  have hWV := trans I.mem hW
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hS hω hO₀ hSc
  have heF := isFunction_of_isFunc hef
  obtain ⟨σ, hσ, hσf, hσv⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := pts V X τ)
    (P := fun l x ↦ ¬ InSome V X x W ∧ ∀ k ∈ l, ∀ O ∈ S, ZFSet.pair k O ∈ e → ¬ InSome V X x O)
    hω hY (by zfdef [hsome]) fun l hl ↦ by
      obtain ⟨x, hx, h⟩ := I.finite (insert W (apply e '' {k | k ∈ l}))
        (((finite_of_mem_omega hl).image _).insert W) (by
          rintro _ (rfl | ⟨k, hk, rfl⟩)
          exacts [hW, hSJ (apply_mem_codomain hef (isOrdinal_omega.isTransitive _ hl hk))])
      refine ⟨x, hx, h W (.inl rfl), fun k hk O _ hkO ↦ h O (.inr ⟨k, hk, apply_eq_of_mem heF hkO⟩)⟩
  obtain ⟨-, hUb, u, hu, huX, huc, hUu⟩ := (mem_fms hX).mp (fms_union hX hU (I.sub hW))
  have hωi : IsInfiniteSubOmega ZFSet.omega.{u} :=
    ⟨fun _ h ↦ h, fun n hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩⟩
  obtain ⟨N, -, hNi, -, y, hy, hc⟩ := S₀.exists_conv hσ hσf hω hωi hu huX huc
  replace hc : ConvOn σ N y u := hc
  have hsub {O} (hO : O ⊆ ZFSet.sUnion S ∪ W) (h : InSome V X y O) :
      ∃ m ∈ ZFSet.omega, ∀ l ∈ N, m ∈ l → InSome V X (apply σ l) O := by
    obtain ⟨b, hb, h⟩ := h
    obtain ⟨m, hm, h⟩ := hc.inBox hNi.1 hu hX (hUb (hO hb)) (hUu b (hO hb)) h
    exact ⟨m, hm, fun l hl hml ↦ ⟨b, hb, h l hl hml⟩⟩
  rcases hcov y hy with ⟨b, hb, h⟩ | h
  · obtain ⟨O, hO, hb⟩ := ZFSet.mem_sUnion.mp hb
    obtain ⟨k, hk, hkO⟩ := hes O hO
    obtain ⟨m, hm, h⟩ := hsub (O := O) (fun b hb ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_sUnion.mpr ⟨O, hO, hb⟩))) ⟨b, hb, h⟩
    obtain ⟨n, hn, h1⟩ := exists_omega_bound_finite (T := {m, k}) (Set.toFinite _)
      (by rintro _ (rfl | rfl) <;> assumption)
    obtain ⟨l, hl, hnl⟩ := hNi.2 n hn
    have hlt := (isOrdinal_omega.mem (hNi.1 hl)).isTransitive _ hnl
    exact (hσv l (hNi.1 hl)).2 k (hlt (h1 k (.inr rfl))) O hO hkO
      (h l hl (hlt (h1 m (.inl rfl))))
  · obtain ⟨m, hm, h⟩ := hsub (O := W) (fun b hb ↦ ZFSet.mem_union.mpr (.inr hb)) h
    obtain ⟨l, hl, hml⟩ := hNi.2 m hm
    exact (hσv l (hNi.1 hl)).1 (h l hl hml)

/-! ### Bad points -/

/-- A point which is not bad has a neighbourhood without bad points. -/
private theorem exists_good_box (hO : O ∈ fms V X) (hu : u ∈ V) (huX : u ⊆ X)
    (huc : IsCountableIn V u) (hOu : ∀ b ∈ O, OnSet V X b u) (hz : z ∈ pts V X τ)
    (hzb : ¬ Bad V X J O z) : ∃ b ∈ bxs V X, OnSet V X b u ∧ InBox V X z b ∧
      ∀ y ∈ pts V X τ, InBox V X y b → ¬ Bad V X J O y := by
  by_contra! hno
  have hX := S₀.index_mem
  have hY := S₀.pts_mem
  have hω := omega_mem (M := V)
  have hzV := trans hY hz
  have hOV := trans (fms_mem hX) hO
  have hOb := ((mem_fms hX).mp hO).2.1
  have hJ := I.mem
  have hin := definable_inBox hX
  have hgV : gds V u ∈ V := b3FinSubsetsIn_mem (prod_mem hu hω)
  obtain ⟨c, hc, hcf, hcv⟩ := exists_selector_of_definable (I := gds V u) (B := J)
    (P := fun g S ↦ ∃ y ∈ pts V X τ, NearG X z g y ∧ ∀ b ∈ O, InBox V X y b → b ∈ S) hgV hJ
    (by unfold NearG NearAt; zfdef [hin]) fun g hg ↦ by
      obtain ⟨b, hb, hbu, hbn, -, -⟩ := exists_nhds_box hX hu huX hzV hg
      obtain ⟨y, hy, hyb, S, hS, h⟩ := hno b hb hbu ((hbn z).mpr fun ξ _ k hk _ ↦ Fams.near_row hk)
      exact ⟨S, hS, y, hy, (hbn y).mp hyb, h⟩
  have hr := ran_mem hc
  refine hzb ⟨ZFSet.sUnion (ran c), I.sUnion S₀ hr (hasInjectionIn_trans hr hgV hω
    (hasInjectionIn_ran_of_func hgV hc hcf) (gds_countable hu huc)) fun S hS ↦ ?_,
      fun b hb hzb ↦ ?_⟩
  · obtain ⟨g, hg⟩ := mem_ran.mp hS
    exact (ZFSet.pair_mem_prod.mp (hcf.1 hg)).2
  · obtain ⟨g, hg, h⟩ := exists_nhds hX hu (hOb hb) (hOu b hb) hzb
    obtain ⟨y, -, hyg, h'⟩ := hcv g hg
    refine ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨g, pair_apply_mem (isFunction_of_isFunc hcf)
      ((dom_eq_of_isFunc hcf).symm ▸ hg)⟩, h' b hb fun ξ hξ A hA hp ↦ ?_⟩
    obtain ⟨k, hk, hkg, h⟩ := h ξ hξ A hA hp
    exact (hyg ξ hξ k hk hkg).mono h

/-- **Bad points.** Some member of the ideal covers all bad points of a family of boxes outside the
ideal. -/
theorem exists_covers_bad (hO : O ∈ fms V X) (hOJ : O ∉ J) :
    ∃ W ∈ J, ∀ z ∈ pts V X τ, Bad V X J O z → InSome V X z W := by
  have hX := S₀.index_mem
  have hY := S₀.pts_mem
  have hω := omega_mem (M := V)
  have hOV := trans (fms_mem hX) hO
  have hJ := I.mem
  have hin := definable_inBox hX
  have hsome := definable_inSome hX
  have hbad := definable_bad hX hJ
  obtain ⟨-, hOb, u, hu, huX, huc, hOu⟩ := (mem_fms hX).mp hO
  have hUF := sep_mem_fms (V := V) hX hu huX huc
    (P := fun b ↦ ∀ y ∈ pts V X τ, InBox V X y b → ¬ Bad V X J O y) (by zfdef [hin, hbad])
  set U := ZFSet.sep (fun b ↦ OnSet V X b u ∧ ∀ y ∈ pts V X τ, InBox V X y b →
    ¬ Bad V X J O y) (bxs V X) with hUd
  by_cases hUJ : U ∈ J
  swap
  · obtain ⟨W, hW, h⟩ := I.exists_compl S₀ hUF hUJ
    refine ⟨W, hW, fun z hz hzb ↦ (h z hz).resolve_left ?_⟩
    rintro ⟨b, hb, h⟩
    exact (ZFSet.mem_sep.mp hb).2.2 z hz h hzb
  exfalso
  have hUb (z) (hz : z ∈ pts V X τ) (h : ¬ InSome V X z U) : Bad V X J O z := by
    by_contra hn
    obtain ⟨b, hb, h1, h2, h3⟩ := I.exists_good_box S₀ hO hu huX huc hOu hz hn
    exact h ⟨b, ZFSet.mem_sep.mpr ⟨hb, h1, h3⟩, h2⟩
  obtain ⟨W, hW, hcov⟩ := I.exists_compl S₀ hO hOJ
  let B := ZFSet.pairSep (fun x P ↦ U ⊆ P ∧ W ⊆ P ∧ ¬ InSome V X x P) (pts V X τ) J
  have hUV := trans hJ hUJ
  have hWV := trans hJ hW
  have hB : B ∈ V := pairSep_mem (by zfdef [hsome]) hY hJ
  have hBm {x P} : ZFSet.pair x P ∈ B ↔ x ∈ pts V X τ ∧ P ∈ J ∧ U ⊆ P ∧ W ⊆ P ∧
      ¬ InSome V X x P := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨x', hx, P', hP, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hx, hP, h⟩
    · exact fun ⟨h1, h2, h3⟩ ↦ ⟨x, h1, P, h2, rfl, h3⟩
  have hUW := I.union S₀ hUJ hW
  obtain ⟨x₀, hx₀, hx₀'⟩ := I.exists_avoid hUW
  have ho1 {a b : ZFSet.{u}} : a ⊆ a ∪ b := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have ho2 {a b : ZFSet.{u}} : b ⊆ a ∪ b := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  obtain ⟨f, hf, hff, -, hfs⟩ := exists_sequence_of_definable (M := V) hB
    (hBm.mpr ⟨hx₀, hUW, ho1, ho2, hx₀'⟩)
    (R := fun _ p q ↦ ∃ x ∈ pts V X τ, ∃ P ∈ J, ∃ x' ∈ pts V X τ, ∃ P' ∈ J, p = ZFSet.pair x P ∧
      q = ZFSet.pair x' P' ∧ P ⊆ P' ∧ ∀ b ∈ O, InBox V X x b → b ∈ P') (by zfdef [hin])
    fun _ _ p hp ↦ by
      obtain ⟨x, -, P, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
      obtain ⟨hx, hP, hUP, hWP, hxP⟩ := hBm.mp hp
      obtain ⟨S, hS, h⟩ := hUb x hx fun ⟨b, hb, h⟩ ↦ hxP ⟨b, hUP hb, h⟩
      have hPS := I.union S₀ hP hS
      obtain ⟨x', hx', hn⟩ := I.exists_avoid hPS
      exact ⟨_, hBm.mpr ⟨hx', hPS, fun _ h ↦ ho1 (hUP h), fun _ h ↦ ho1 (hWP h), hn⟩, x, hx, P, hP,
        x', hx', _, hPS, rfl, rfl, ho1, fun b hb hxb ↦ ho2 (h b hb hxb)⟩
  have hfF := isFunction_of_isFunc hff
  have hfc (n : ℕ) : ∃ x P, apply f (zfNat n) = ZFSet.pair x P := by
    obtain ⟨x, -, P, -, h, -⟩ := ZFSet.mem_pairSep.mp
      (apply_mem_codomain hff (zfNat_mem_omega n))
    exact ⟨x, P, h⟩
  choose x P hxP using hfc
  have hn (n) := hBm.mp (hxP n ▸ apply_mem_codomain hff (zfNat_mem_omega n))
  have hstep (n) : P n ⊆ P (n + 1) ∧ ∀ b ∈ O, InBox V X (x n) b → b ∈ P (n + 1) := by
    obtain ⟨a, -, Q, -, a', -, Q', -, h1, h2, h3⟩ := hfs _ (zfNat_mem_omega n)
    rw [hxP] at h1
    rw [show insert (zfNat n) (zfNat n) = zfNat (n + 1) from rfl, hxP] at h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h3
  have hPm {m n : ℕ} (h : m ≤ n) : P m ⊆ P n := by
    induction n, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ (hstep n).1 (ih h)
  obtain ⟨σ, hσ, hσf, hσv⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := pts V X τ)
    (P := fun l x ↦ ∃ p ∈ B, ∃ P ∈ J, ZFSet.pair l p ∈ f ∧ p = ZFSet.pair x P) hω hY (by zfdef)
    fun l hl ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hl
      refine ⟨x n, (hn n).1, _, apply_mem_codomain hff hl, P n, (hn n).2.1, ?_, hxP n⟩
      exact pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ hl)
  have hσn (n) : apply σ (zfNat n) = x n := by
    obtain ⟨p, -, Q, -, h, h'⟩ := hσv _ (zfNat_mem_omega n)
    rw [← apply_eq_of_mem hfF h, hxP] at h'
    exact (ZFSet.pair_inj.mp h').1.symm
  obtain ⟨-, hOWb, u', hu', huX', huc', hOWu⟩ := (mem_fms hX).mp (fms_union hX hO (I.sub hW))
  have hωi : IsInfiniteSubOmega ZFSet.omega.{u} :=
    ⟨fun _ h ↦ h, fun n hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩⟩
  obtain ⟨N, -, hNi, -, y, hy, hc⟩ := S₀.exists_conv hσ hσf hω hωi hu' huX' huc'
  replace hc : ConvOn σ N y u' := hc
  obtain ⟨b, hb, hyb⟩ : ∃ b ∈ O ∪ W, InBox V X y b := by
    rcases hcov y hy with ⟨b, hb, h⟩ | ⟨b, hb, h⟩
    exacts [⟨b, ho1 hb, h⟩, ⟨b, ho2 hb, h⟩]
  obtain ⟨m, hm, h⟩ := hc.inBox hNi.1 hu' hX (hOWb hb) (hOWu b hb) hyb
  obtain ⟨l, hl, hml⟩ := hNi.2 m hm
  obtain ⟨l', hl', hll⟩ := hNi.2 l (hNi.1 hl)
  have hml' := (isOrdinal_omega.mem (hNi.1 hl')).isTransitive _ hll hml
  have h1 := h l hl hml
  have h2 := h l' hl' hml'
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hNi.1 hl)
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hNi.1 hl')
  rw [hσn] at h1 h2
  have hij : i + 1 ≤ j := zfNat_mem_iff.mp hll
  rcases ZFSet.mem_union.mp hb with hb | hb
  · exact (hn j).2.2.2.2 ⟨b, hPm hij ((hstep i).2 b hb h1), h2⟩
  · exact (hn j).2.2.2.2 ⟨b, (hn j).2.2.2.1 hb, h2⟩

end MaxIdeal

end TopologyByExample.Forcing.PointProduct
