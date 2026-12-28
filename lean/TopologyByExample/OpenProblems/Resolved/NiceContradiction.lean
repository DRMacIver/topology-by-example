/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NiceCode
import TopologyByExample.OpenProblems.Resolved.NiceHull

/-!
# Constructibility excludes nice families

If every set is constructible, no ordinal is moved by a nice family of sets. Suppose that `κ` is the
least moved ordinal, and let `f` be a function to `κ` which is constant on no member of the nice
family `τ`. Let `θ` be the limit of a sufficiently fast sequence of ordinals. We choose a countable
set of functions to the level of `θ` which contains `f` and is closed under Skolem functions, under
the local ranks of functions to the ordinals and under localisation, and a point `x` outside
countably many null sets. The values at `x` of all these functions form an elementary subset of the
level, and so do the values of the local functions among them. By the properties of ranks both sets
are isomorphic to the same level `η`. Since the least moved ordinal is definable, both isomorphisms
map `κ` to the same ordinal. This is impossible: the smaller set contains all elements of the larger
one that lie below one of its elements in `κ`, but it does not contain `f x`.

This is a version, without generic extensions, of the argument that a generic elementary embedding
of the constructible universe into itself has a definable critical point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.NiceFamilies

open Forcing KurepaPairs

private theorem moved_of_hasCode {b : ℕ → Ordinal.{0}} {θ : Ordinal.{0}} (hb : StrictMono b)
    (hω : ZFSet.omega ∈ lStage (b 0))
    (hsub : ∀ n, ∀ s ⊆ lStage (b n), s ∈ lStage (b (n + 1)))
    (hmem : ∀ x, x ∈ lStage θ ↔ ∃ n, x ∈ lStage (b n)) {ζ : Ordinal.{0}}
    (h : HasCode {x | x ∈ lStage θ} fun _ => ζ.toZFSet) : Moved ζ := by
  obtain ⟨t, ht, F, -, w, -, h⟩ := h
  obtain ⟨n, hn⟩ := (hmem t).mp ht
  have hT (n : ℕ) : ZFSet.IsTransitive (lStage (b n)) := isTransitive_lStage _
  have h1 : ZFSet.sUnion t ⊆ lStage (b n) := by
    intro y hy
    obtain ⟨U, hU, hy⟩ := ZFSet.mem_sUnion.mp hy
    exact hT n _ (hT n _ hn hU) hy
  have h2 : ZFSet.omega ⊆ lStage (b n) :=
    fun y hy => hT n _ (lStage_mono (hb.monotone (Nat.zero_le n)) hω) hy
  refine h.moved (fun A hA => (hmem A).mpr ⟨n + 1, hsub n A fun y hy => h1 (hA hy)⟩) fun G hG =>
    (hmem G).mpr ⟨n + 3, hsub (n + 2) G fun p hp => ?_⟩
  obtain ⟨y, hy, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hG hp)
  refine hsub (n + 1) _ fun s hs => hsub n _ fun z hz => ?_
  rcases ZFSet.mem_pair.mp hs with rfl | rfl
  · exact ZFSet.mem_singleton.mp hz ▸ h1 hy
  · rcases ZFSet.mem_pair.mp hz with rfl | rfl
    · exact h1 hy
    · exact h2 hm

/-- The value `g y` as an element of a well-ordered type, if its rank is less than `β`. -/
private noncomputable def trunc {X : Type} {N : Set ZFSet.{0}} {β : Ordinal.{0}} (hβ : 0 < β)
    (g : X → N) (y : X) : β.ToType :=
  open Classical in if h : (g y).val.rank < β then Ordinal.ToType.mk ⟨_, h⟩
    else Ordinal.ToType.mk ⟨0, hβ⟩

private theorem trunc_lt {X : Type} {N : Set ZFSet.{0}} {β : Ordinal.{0}} (hβ : 0 < β)
    {g h : X → N} {y : X} (h1 : (g y).val.rank < (h y).val.rank) (h2 : (h y).val.rank < β) :
    trunc hβ g y < trunc hβ h y := by
  simp only [trunc, dite_eq_left h2, dite_eq_left (h1.trans h2)]
  exact Ordinal.ToType.mk.lt_iff_lt.mpr h1

/-- Below the least moved ordinal, functions are local. -/
private theorem null_localize {X : Type} {τ : Set (Set X)} (hτ : Nice τ) {N : Set ZFSet.{0}}
    {κ : Ordinal.{0}} (hmin : ∀ ζ < κ, ¬ Moved ζ) (d : N) (g r : X → N) :
    Null τ {y | Local τ r ∧ (g y).val ∈ (r y).val ∧ (r y).val ∈ κ.toZFSet ∧
      localize τ d g y ≠ g y} := by
  classical
  intro V hV hVN
  obtain ⟨y, hy⟩ := hτ.nonempty_of_mem V hV
  obtain ⟨W, hW, hWV, a, ha⟩ := (hVN hy).1 V hV
  obtain ⟨y, hy⟩ := hτ.nonempty_of_mem W hW
  obtain ⟨-, -, h1, -⟩ := hVN (hWV hy)
  rw [ha y hy] at h1
  obtain ⟨ζ, hζ, hζa⟩ := Ordinal.mem_toZFSet_iff.mp h1
  have h2 {z : X} (hz : z ∈ W) : ∃ c < ζ, (g z).val = c.toZFSet := by
    have h := (hVN (hWV hz)).2.1
    rw [ha z hz, ← hζa] at h
    obtain ⟨c, hc, h⟩ := Ordinal.mem_toZFSet_iff.mp h
    exact ⟨c, hc, h.symm⟩
  refine hmin ζ hζ ⟨X, {Z ∈ τ | Z ⊆ W}, fun z => if z ∈ W then (g z).val.rank else 0,
    hτ.below hW, fun z => ?_, fun Z hZ c hc => ?_⟩
  · obtain ⟨c, hc, -⟩ := h2 hy
    by_cases hz : z ∈ W
    · obtain ⟨e, he, h⟩ := h2 hz
      simp only [ite_eq_left hz, h, Ordinal.rank_toZFSet]
      exact he
    · simp only [ite_eq_right hz]
      exact (zero_le (a := c)).trans_lt hc
  · obtain ⟨z₀, hz₀⟩ := hτ.nonempty_of_mem Z hZ.1
    have h3 {z : X} (hz : z ∈ Z) : (g z).val = c.toZFSet := by
      obtain ⟨e, -, h⟩ := h2 (hZ.2 hz)
      have h4 := hc z hz
      simp only [ite_eq_left (hZ.2 hz), h, Ordinal.rank_toZFSet] at h4
      rw [h, h4]
    refine (hVN (hWV (hZ.2 hz₀))).2.2.2 (localize_eq hZ.1 (a := g z₀) (fun z hz => ?_) hz₀)
    exact Subtype.ext ((h3 hz).trans (h3 hz₀).symm)

/-- Outside countably many null sets, local functions behave like constants. -/
private theorem exists_point {X : Type} {τ : Set (Set X)} (hτ : Nice τ) {N : Set ZFSet.{0}}
    {κ : Ordinal.{0}} (hmin : ∀ ζ < κ, ¬ Moved ζ) (d : N) {𝒢 : Set (X → N)} (h𝒢 : 𝒢.Countable)
    {f : X → N} (hf : ∀ V ∈ τ, ∀ a, ¬ ∀ y ∈ V, f y = a) (P : ℕ → (X → N) → (X → N) → X → Prop)
    (hP : ∀ n g h, Null τ {y | ¬ P n g h y}) :
    ∃ x, (∀ r ∈ 𝒢, Local τ r → r x ≠ f x) ∧
      (∀ g ∈ 𝒢, ∀ r ∈ 𝒢, Local τ r → (g x).val ∈ (r x).val → (r x).val ∈ κ.toZFSet →
        localize τ d g x = g x) ∧ ∀ n, ∀ g ∈ 𝒢, ∀ h ∈ 𝒢, P n g h x := by
  have := h𝒢.to_subtype
  have n1 := hτ.null_iUnion (N := fun r : 𝒢 => {y | Local τ r.val ∧ r.val y = f y})
    fun r V hV hVN => by
      obtain ⟨y, hy⟩ := hτ.nonempty_of_mem V hV
      obtain ⟨W, hW, hWV, a, ha⟩ := (hVN hy).1 V hV
      exact hf W hW a fun z hz => (hVN (hWV hz)).2.symm.trans (ha z hz)
  have n2 := hτ.null_iUnion fun p : 𝒢 × 𝒢 => null_localize hτ hmin d p.1.val p.2.val
  have n3 := hτ.null_iUnion fun p : ℕ × 𝒢 × 𝒢 => hP p.1 p.2.1.val p.2.2.val
  obtain ⟨U, hU⟩ := hτ.nonempty
  obtain ⟨V₁, hV₁, -, h1⟩ := hτ.exists_disjoint n1 hU
  obtain ⟨V₂, hV₂, hV₂₁, h2⟩ := hτ.exists_disjoint n2 hV₁
  obtain ⟨V₃, hV₃, hV₃₂, h3⟩ := hτ.exists_disjoint n3 hV₂
  obtain ⟨x, hx⟩ := hτ.nonempty_of_mem V₃ hV₃
  refine ⟨x, fun r hr hrl hrx => ?_, fun g hg r hr hrl hgr hrκ => ?_, fun n g hg h hh => ?_⟩
  · exact h1 x (hV₂₁ (hV₃₂ hx)) (mem_iUnion.mpr ⟨⟨r, hr⟩, hrl, hrx⟩)
  · by_contra hne
    exact h2 x (hV₃₂ hx) (mem_iUnion.mpr ⟨(⟨g, hg⟩, ⟨r, hr⟩), hrl, hgr, hrκ, hne⟩)
  · by_contra hne
    exact h3 x hx (mem_iUnion.mpr ⟨(n, ⟨g, hg⟩, ⟨h, hh⟩), hne⟩)

/-- The limit of an increasing sequence of levels. -/
private theorem exists_limit {b : ℕ → Ordinal.{0}} (hb : StrictMono b)
    (hW : Ordinal.omega0 < b 0) : ∃ θ : Ordinal.{0}, (∀ n, b n < θ) ∧ (∀ a < θ, ∃ n, a < b n) ∧
      IsSuccLimit θ ∧ ∀ x, x ∈ lStage θ ↔ ∃ n, x ∈ lStage (b n) := by
  have hbθ (n : ℕ) : b n < ⨆ n, b n :=
    (hb (Nat.lt_succ_self n)).trans_le (Ordinal.le_iSup b (n + 1))
  have hθ (a : Ordinal.{0}) (ha : a < ⨆ n, b n) : ∃ n, a < b n := Ordinal.lt_iSup_iff.mp ha
  have hLim : IsSuccLimit (⨆ n, b n) := by
    refine ⟨not_isMin_iff.mpr ⟨_, hbθ 0⟩, fun a ha => ?_⟩
    obtain ⟨n, hn⟩ := hθ a ha.lt
    exact ha.2 hn (hbθ n)
  refine ⟨_, hbθ, hθ, hLim, fun x => ?_⟩
  rw [mem_lStage_limit (Ordinal.omega0_pos.trans (hW.trans (hbθ 0))).ne' fun β h =>
    hLim.isSuccPrelimit β (h ▸ covBy_succ β)]
  constructor
  · rintro ⟨β, hβ, hx⟩
    obtain ⟨n, hn⟩ := hθ β hβ
    exact ⟨n, lStage_mono hn.le hx⟩
  · rintro ⟨n, hx⟩
    exact ⟨b n, hbθ n, hx⟩

/-- If every set is constructible, no ordinal is moved by a nice family. -/
theorem not_moved (hAx : Satisfies (univ : Set ZFSet.{0}) axL.{0}) (κ : Ordinal.{0}) :
    ¬ Moved κ := by
  classical
  intro hκ
  obtain ⟨κ, hκ, hmin⟩ := (wellFounded_lt (α := Ordinal.{0})).has_min {κ | Moved κ} ⟨κ, hκ⟩
  replace hmin (ζ : Ordinal.{0}) (h : ζ < κ) : ¬ Moved ζ := fun h' => hmin ζ h' h
  have hL : SatisfiesAxLProp (univ : Set ZFSet.{0}) :=
    (satisfies_axL_iff (fun _ _ _ _ => trivial) trivial).mp hAx
  obtain ⟨t, F, hcode⟩ := Moved.exists_isCode hκ
  obtain ⟨X, τ, f, hτ, hfκ, hfτ⟩ := hκ
  choose Θ R hΘ hloc hnull using fun β : Ordinal.{0} => exists_rank hτ β.ToType
  -- the level
  obtain ⟨b, hb, hpb, hWb, hb'⟩ := exists_levels hL {κ.toZFSet, t, F, ZFSet.omega} Θ
  obtain ⟨θ, hbθ, hθ, hLim, hmem⟩ := exists_limit hb hWb
  have hW : Ordinal.omega0 < θ := hWb.trans (hbθ 0)
  let N : Set ZFSet.{0} := {x | x ∈ lStage θ}
  have hN : IsTransitiveClass N := fun _ _ ha hb => isTransitive_lStage θ _ ha hb
  have hNrank {x : ZFSet.{0}} (hx : x ∈ N) : x.rank < θ :=
    (ZFSet.rank_lt_of_mem hx).trans_eq (rank_lStage θ)
  have hNord {a : Ordinal.{0}} (ha : a < θ) : a.toZFSet ∈ N := toZFSet_mem_lStage_of_lt ha
  have hpN {x : ZFSet.{0}} (hx : x ∈ ({κ.toZFSet, t, F, ZFSet.omega} : ZFSet.{0})) : x ∈ N :=
    (hmem x).mpr ⟨0, hpb hx⟩
  have hκN : κ.toZFSet ∈ N := hpN (by simp)
  have hκcode : HasCode N fun _ => κ.toZFSet :=
    ⟨t, hpN (by simp), F, hpN (by simp), _, hpN (by simp), hcode N⟩
  have hdef {ζ : Ordinal.{0}} (h : HasCode N fun _ => ζ.toZFSet) : Moved ζ :=
    moved_of_hasCode hb (hpb (by simp)) (fun n => (hb' n).2) hmem h
  -- the functions
  let d : N := ⟨κ.toZFSet, hκN⟩
  have hfN (y : X) : (f y).toZFSet ∈ N := hN hκN (Ordinal.toZFSet_mem_toZFSet_iff.mpr (hfκ y))
  let f' : X → N := fun y => ⟨(f y).toZFSet, hfN y⟩
  have hb0 (n : ℕ) : 0 < b n :=
    (Ordinal.omega0_pos.trans hWb).trans_le (hb.monotone (Nat.zero_le n))
  let R' (n : ℕ) (g : X → N) (y : X) : Ordinal.{0} := R (b n) (trunc (hb0 n) g) y
  have hR' (n : ℕ) (g : X → N) (y : X) : (R' n g y).toZFSet ∈ N :=
    hNord ((hΘ _ _ _).trans_le ((hb' n).1.trans (hbθ (n + 1)).le))
  let rk (n : ℕ) (g : X → N) : X → N := fun y => ⟨(R' n g y).toZFSet, hR' n g y⟩
  let op : ZFFormula ⊕ ℕ ⊕ Unit → List (X → N) → X → N
    | .inl φ, l => fun y => skolem d φ (l.map fun g => g y)
    | .inr (.inl n), l => rk n (l.headD f')
    | .inr (.inr _), l => localize τ d (l.headD f')
  obtain ⟨𝒢, h𝒢S, h𝒢c, h𝒢⟩ := exists_countable_closure (S := {(fun _ => d), f'})
    ((countable_singleton _).insert _) op
  have h𝒢1 : (fun _ => d) ∈ 𝒢 := h𝒢S (mem_insert _ _)
  have h𝒢2 : f' ∈ 𝒢 := h𝒢S (mem_insert_of_mem _ rfl)
  have h𝒢3 (n : ℕ) {g : X → N} (hg : g ∈ 𝒢) : rk n g ∈ 𝒢 :=
    h𝒢 (.inr (.inl n)) [g] fun g' h => List.mem_singleton.mp h ▸ hg
  have h𝒢4 {g : X → N} (hg : g ∈ 𝒢) : localize τ d g ∈ 𝒢 :=
    h𝒢 (.inr (.inr ())) [g] fun g' h => List.mem_singleton.mp h ▸ hg
  have hrk (n : ℕ) (g : X → N) : Local τ (rk n g) := by
    intro U hU
    obtain ⟨V, hV, hVU, a, ha⟩ := hloc (b n) (trunc (hb0 n) g) U hU
    obtain ⟨y₀, hy₀⟩ := hτ.nonempty_of_mem V hV
    exact ⟨V, hV, hVU, rk n g y₀, fun y hy =>
      Subtype.ext (congrArg Ordinal.toZFSet ((ha y hy).trans (ha y₀ hy₀).symm))⟩
  -- the point
  obtain ⟨x, hx1, hx2, hx3⟩ : ∃ x, (∀ r ∈ 𝒢, Local τ r → r x ≠ f' x) ∧
      (∀ g ∈ 𝒢, ∀ r ∈ 𝒢, Local τ r → (g x).val ∈ (r x).val → (r x).val ∈ κ.toZFSet →
        localize τ d g x = g x) ∧
      ∀ n, ∀ g ∈ 𝒢, ∀ h ∈ 𝒢, trunc (hb0 n) g x < trunc (hb0 n) h x → R' n g x < R' n h x := by
    refine exists_point hτ hmin d h𝒢c (fun V hV a ha => hfτ V hV a.val.rank fun z hz => ?_)
      (fun n g h y => trunc (hb0 n) g y < trunc (hb0 n) h y → R' n g y < R' n h y)
      fun n g h => (hnull (b n) (trunc (hb0 n) h) (trunc (hb0 n) g)).mono fun y hy => ?_
    · rw [← ha z hz, Ordinal.rank_toZFSet]
    · exact Classical.not_imp.mp hy
  -- the elementary subsets
  let M : Set ZFSet.{0} := {z | ∃ g ∈ {g | g ∈ 𝒢 ∧ Local τ g}, (g x).val = z}
  let M' : Set ZFSet.{0} := {z | ∃ g ∈ 𝒢, (g x).val = z}
  have hM : Elem M N := elem_values (𝒦 := {g | g ∈ 𝒢 ∧ Local τ g}) d (fun φ l hl =>
    ⟨h𝒢 (.inl φ) l fun g hg => (hl g hg).1, (local_list fun g hg => (hl g hg).2).comp _⟩) x
  have hM' : Elem M' N := elem_values d (fun φ l hl => h𝒢 (.inl φ) l hl) x
  have hMM' : M ⊆ M' := fun z ⟨g, hg, hz⟩ => ⟨g, hg.1, hz⟩
  have hκM : κ.toZFSet ∈ M := ⟨fun _ => d, ⟨h𝒢1, local_const d⟩, rfl⟩
  obtain ⟨hi, hm, η, hη⟩ := exists_collapse hLim hW hM ⟨_, hκM⟩
  obtain ⟨hi', hm', η', hη'⟩ := exists_collapse hLim hW hM' ⟨_, hMM' hκM⟩
  let π := mostowskiCollapse M
  let π' := mostowskiCollapse M'
  have hT : IsTransitiveClass (π '' M) := isTransitiveClass_mostowskiCollapse_image M
  have hT' : IsTransitiveClass (π' '' M') := isTransitiveClass_mostowskiCollapse_image M'
  have hπη {z : ZFSet.{0}} (hz : z ∈ M) : (π z).rank < η := by
    have h : π z ∈ π '' M := mem_image_of_mem π hz
    rw [hη] at h
    exact (ZFSet.rank_lt_of_mem h).trans_eq (rank_lStage η)
  have hπη' {z : ZFSet.{0}} (hz : z ∈ M') : (π' z).rank < η' := by
    have h : π' z ∈ π' '' M' := mem_image_of_mem π' hz
    rw [hη'] at h
    exact (ZFSet.rank_lt_of_mem h).trans_eq (rank_lStage η')
  have hOrd := (PureDelta0.isOrdinal.{0} 0).toPureFormula
  -- both sets have the same height
  have c1 (a : Ordinal.{0}) (ha : a.toZFSet ∈ M) : (π a.toZFSet).rank ≤ (π' a.toZFSet).rank := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      refine ZFSet.rank_le_iff.mpr fun z hz => ?_
      obtain ⟨y, hyM, hya, rfl⟩ := mem_mostowskiCollapse.mp hz
      obtain ⟨c, hc, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hya
      exact (ih c hc hyM).trans_lt (ZFSet.rank_lt_of_mem
        (mem_mostowskiCollapse.mpr ⟨_, hMM' hyM, hya, rfl⟩))
  have c2 (n : ℕ) (a : Ordinal.{0}) (han : a < b n) : ∀ g ∈ 𝒢, (g x).val = a.toZFSet →
      (π' a.toZFSet).rank ≤ (π (rk n g x).val).rank := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      intro g hg hga
      refine ZFSet.rank_le_iff.mpr fun z hz => ?_
      obtain ⟨y, ⟨h, hh, hhy⟩, hya, rfl⟩ := mem_mostowskiCollapse.mp hz
      obtain ⟨c, hc, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hya
      refine (ih c hc (hc.trans han) h hh hhy).trans_lt (ZFSet.rank_lt_of_mem
        (mem_mostowskiCollapse.mpr ⟨_, ⟨rk n h, ⟨h𝒢3 n hh, hrk n h⟩, rfl⟩, ?_, rfl⟩))
      refine Ordinal.toZFSet_mem_toZFSet_iff.mpr (hx3 n h hh g hg (trunc_lt _ ?_ ?_))
      · rw [hga, hhy, Ordinal.rank_toZFSet, Ordinal.rank_toZFSet]
        exact hc
      · rw [hga, Ordinal.rank_toZFSet]
        exact han
  have hηη' : η = η' := by
    refine le_antisymm ?_ ?_
    · by_contra! hlt
      obtain ⟨m, hmM, hme⟩ : η'.toZFSet ∈ π '' M := hη ▸ toZFSet_mem_lStage_of_lt hlt
      have ho : ZFSet.IsOrdinal m := (pureFormula_iff hN hM hi hm hT hOrd (ρ := fun _ => m)
        fun _ => hmM).mp (by
          change ZFSet.IsOrdinal (π m)
          rw [hme]
          exact ZFSet.isOrdinal_toZFSet η')
      rw [← ho.toZFSet_rank_eq] at hmM hme
      have h := (c1 _ hmM).trans_lt (hπη' (hMM' hmM))
      rw [hme, Ordinal.rank_toZFSet] at h
      exact lt_irrefl _ h
    · by_contra! hlt
      obtain ⟨m, hmM, hme⟩ : η.toZFSet ∈ π' '' M' := hη' ▸ toZFSet_mem_lStage_of_lt hlt
      have ho : ZFSet.IsOrdinal m := (pureFormula_iff hN hM' hi' hm' hT' hOrd (ρ := fun _ => m)
        fun _ => hmM).mp (by
          change ZFSet.IsOrdinal (π' m)
          rw [hme]
          exact ZFSet.isOrdinal_toZFSet η)
      obtain ⟨n, hn⟩ := hθ _ (hNrank (hM'.1 hmM))
      obtain ⟨g, hg, hgm⟩ := hmM
      rw [← ho.toZFSet_rank_eq] at hme hgm
      have h := (c2 n _ hn g hg hgm).trans_lt (hπη ⟨rk n g, ⟨h𝒢3 n hg, hrk n g⟩, rfl⟩)
      rw [hme, Ordinal.rank_toZFSet] at h
      exact lt_irrefl _ h
  have hsame : π '' M = π' '' M' := by rw [hη, hη', hηη']
  -- both isomorphisms agree at the least moved ordinal
  have hord : ZFSet.IsOrdinal (π κ.toZFSet) := (pureFormula_iff hN hM hi hm hT hOrd
    (ρ := fun _ => κ.toZFSet) fun _ => hκM).mpr (ZFSet.isOrdinal_toZFSet κ)
  have hord' : ZFSet.IsOrdinal (π' κ.toZFSet) := (pureFormula_iff hN hM' hi' hm' hT' hOrd
    (ρ := fun _ => κ.toZFSet) fun _ => hMM' hκM).mpr (ZFSet.isOrdinal_toZFSet κ)
  have hcodeπ : HasCode (π '' M) fun _ => π κ.toZFSet :=
    (pureFormula_iff hN hM hi hm hT pureFormula_hasCode fun _ => hκM).mpr hκcode
  have hcodeπ' : HasCode (π' '' M') fun _ => π' κ.toZFSet :=
    (pureFormula_iff hN hM' hi' hm' hT' pureFormula_hasCode fun _ => hMM' hκM).mpr hκcode
  have hκκ : π κ.toZFSet = π' κ.toZFSet := by
    rcases hord.mem_trichotomous hord' with h | h | h
    · obtain ⟨y, hyM, hyκ, hy⟩ := mem_mostowskiCollapse.mp h
      obtain ⟨ζ, hζ, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hyκ
      rw [hsame] at hcodeπ
      refine (hmin ζ hζ (hdef ?_)).elim
      refine (pureFormula_iff hN hM' hi' hm' hT' pureFormula_hasCode fun _ => hyM).mp ?_
      change HasCode _ fun _ => mostowskiCollapse M' ζ.toZFSet
      rw [hy]
      exact hcodeπ
    · exact h
    · obtain ⟨y, hyM, hyκ, hy⟩ := mem_mostowskiCollapse.mp h
      obtain ⟨ζ, hζ, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hyκ
      rw [← hsame] at hcodeπ'
      refine (hmin ζ hζ (hdef ?_)).elim
      refine (pureFormula_iff hN hM hi hm hT pureFormula_hasCode fun _ => hyM).mp ?_
      change HasCode _ fun _ => mostowskiCollapse M ζ.toZFSet
      rw [hy]
      exact hcodeπ'
  -- but the larger set contains a new element of it
  have hinit {y c : ZFSet.{0}} (hy : y ∈ M') (hc : c ∈ M) (hyc : y ∈ c) (hcκ : c ∈ κ.toZFSet) :
      y ∈ M := by
    obtain ⟨g, hg, rfl⟩ := hy
    obtain ⟨r, ⟨hr, hrl⟩, rfl⟩ := hc
    exact ⟨localize τ d g, ⟨h𝒢4 hg, hτ.local_localize d g⟩,
      congrArg Subtype.val (hx2 g hg r hr hrl hyc hcκ)⟩
  have hagree (a : Ordinal.{0}) (ha : a < κ) (haM : a.toZFSet ∈ M) :
      π a.toZFSet = π' a.toZFSet := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      have haκ := Ordinal.toZFSet_mem_toZFSet_iff.mpr ha
      ext z
      rw [mem_mostowskiCollapse, mem_mostowskiCollapse]
      constructor
      · rintro ⟨y, hyM, hya, rfl⟩
        obtain ⟨c, hc, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hya
        exact ⟨_, hMM' hyM, hya, (ih c hc (hc.trans ha) hyM).symm⟩
      · rintro ⟨y, hyM, hya, rfl⟩
        have hyM' := hinit hyM haM hya haκ
        obtain ⟨c, hc, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hya
        exact ⟨_, hyM', hya, ih c hc (hc.trans ha) hyM'⟩
  have hfM : (f x).toZFSet ∈ M' := ⟨f', h𝒢2, rfl⟩
  have h1 : π' (f x).toZFSet ∈ π κ.toZFSet := by
    rw [hκκ]
    exact (hm' _ hfM _ (hMM' hκM)).mpr (Ordinal.toZFSet_mem_toZFSet_iff.mpr (hfκ x))
  obtain ⟨y, hyM, hyκ, hy⟩ := mem_mostowskiCollapse.mp h1
  obtain ⟨c, hc, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hyκ
  have h2 : c.toZFSet = (f x).toZFSet :=
    hi' (hMM' hyM) hfM ((hagree c hc hyM).symm.trans hy)
  obtain ⟨r, ⟨hr, hrl⟩, hrx⟩ := hyM
  exact hx1 r hr hrl (Subtype.ext (hrx.trans h2))

end TopologyByExample.OpenProblems.Resolved.NiceFamilies
