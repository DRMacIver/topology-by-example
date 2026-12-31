/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Set.Finite.List
public import TopologyByExample.Theorems.Consolidated.OcaTrivial
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.OcaTrivialPart02`

Consolidated from 7 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
The extensions for indexed covers were written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

-- Source: OcaTrivial/FinalCore.lean
section _Consolidated_001

/-!
# A completely additive lifting from the uniformization dichotomy

This file proves the last combinatorial step of the argument that `OCA_T` makes every
automorphism of `P(ℕ)/Fin` trivial: if `Φ` lifts an automorphism, the ideal `Jca Φ` of sets on
which `Φ` has a completely additive lifting is nonmeagre and meets every perfect tree-like
almost disjoint family, and the dichotomy for families of partial selectors (De Bondt–Farah–
Vignati, Proposition 3.7) holds, then a single completely additive map lifts `Φ` on all of
`P(ℕ)`.

The architecture (coherence of the local liftings, their countable covering inside a fixed
element of `Jca`, the exclusion of the second alternative of the dichotomy) follows the proof of
Theorem 4.7 in B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between reduced
products*, arXiv:2307.06731 (preprint), Lemmas 4.4 and 4.6. In place of their use of the
Jankov–von Neumann uniformization theorem we take a closure in the compact space of partial
selectors `(ℕ → P(ℕ)) × P(ℕ)`: its projection is closed, hereditary and nonmeagre, hence
contains a tail `[k, ∞)`, and a selector on that tail agrees modulo finite sets with every local
lifting. The derivation of a global lifting from a lifting on the nonmeagre ideal uses that
`Φ` lifts an automorphism. These replacements are our own; the result itself is DFV's and is
not claimed as new.

The ingredients proved elsewhere (category lemma, meeting perfect families, nonmeagreness,
selector dichotomy) enter `exists_addMap_lift_of` as hypotheses and are discharged in the final
assembly file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace FinalCore

/-- A cover whose pieces each have a finite bound on the differences. -/
def SelCover (ι : Type) (F : Set ((ℕ → Set ℕ) × Set ℕ)) : Prop :=
  ∃ C : ι → Set ((ℕ → Set ℕ) × Set ℕ), F ⊆ ⋃ n, C n ∧ ∀ n, ∃ N : ℕ, ∀ p ∈ C n, ∀ q ∈ C n,
    ∀ S : Finset ℕ, (↑S : Set ℕ) ⊆ diffSet p q → S.card ≤ N

/-- The first alternative of the selector dichotomy for a family `F`. -/
def SelAlt1 (F : Set ((ℕ → Set ℕ) × Set ℕ)) : Prop := SelCover ℕ F

/-- The second alternative of the selector dichotomy for a family `F`. -/
def SelAlt2 (F : Set ((ℕ → Set ℕ) × Set ℕ)) : Prop :=
  ∃ (Z : Set (ℕ → Bool)) (f : (ℕ → Bool) → (ℕ → Set ℕ) × Set ℕ) (𝒥 : PerfectTL),
    ¬ Z.Countable ∧ (∀ z ∈ Z, f z ∈ F) ∧ ∀ x ∈ Z, ∀ y ∈ Z, x ≠ y → ∀ h : ℕ → Bool,
      (diffSet (f x) (f y) ∩ 𝒥.branch h).Nonempty

/-- The category lemma: a nonmeagre hereditary family contains an infinite subset of every
infinite set. -/
def InfSubsetLemma : Prop :=
  ∀ H : Set (Set ℕ), (∀ X ∈ H, ∀ Y ⊆ X, Y ∈ H) → ¬ IsMeagre H →
    ∀ D : Set ℕ, D.Infinite → ∃ B ⊆ D, B.Infinite ∧ B ∈ H

lemma almostEq_union_finite {X F : Set ℕ} (hF : F.Finite) : X ∪ F =* X :=
  hF.subset fun n hn => by
    simp only [symmDiff_def, mem_union, Set.mem_sdiff] at hn; tauto


variable {Φ : Set ℕ → Set ℕ}

lemma LiftedHom.congr' (hΦ : LiftedHom Φ) {X Y : Set ℕ} (h : X =* Y) : Φ X =* Φ Y := by
  have key : ∀ X Y : Set ℕ, (X \ Y).Finite → Φ X =* Φ (X ∩ Y) := by
    intro X Y hXY
    have e : X = (X ∩ Y) ∪ (X \ Y) := (inter_union_sdiff X Y).symm
    have h1 : Φ X =* Φ (X ∩ Y) ∪ Φ (X \ Y) := by
      have := hΦ.union (X ∩ Y) (X \ Y); rwa [← e] at this
    exact h1.trans (almostEq_union_finite (hΦ.finite _ hXY))
  rw [almostEq_iff] at h
  have h2 := key Y X h.2
  rw [inter_comm] at h2
  exact (key X Y h.1).trans h2.symm

lemma LiftedHom.diff_finite_of_subset (hΦ : LiftedHom Φ) {X Y : Set ℕ} (h : X ⊆ Y) :
    (Φ X \ Φ Y).Finite := by
  have h1 := hΦ.inter X Y
  rw [inter_eq_left.mpr h] at h1
  exact h1.subset fun n hn => by
    simp only [symmDiff_def, mem_union, Set.mem_sdiff, mem_inter_iff] at hn ⊢; tauto

lemma LiftedHom.inter_finite_of_disjoint (hΦ : LiftedHom Φ) {X Y : Set ℕ} (h : X ∩ Y = ∅) :
    (Φ X ∩ Φ Y).Finite := by
  have h1 := hΦ.inter X Y
  rw [h] at h1
  exact (Set.Finite.union (hΦ.finite ∅ finite_empty) h1).subset fun n hn => by
    simp only [symmDiff_def, mem_union, Set.mem_sdiff, mem_inter_iff] at hn ⊢; tauto

lemma jca_hered {A B : Set ℕ} (hA : A ∈ Jca Φ) (hB : B ⊆ A) : B ∈ Jca Φ := by
  classical
  obtain ⟨g, hfin, hoff, hdisj, hlift⟩ := hA
  refine ⟨fun m => if m ∈ B then g m else ∅, fun m => ?_, fun m hm => by simp [hm], ?_, ?_⟩
  · change (if m ∈ B then g m else ∅).Finite
    split_ifs; exacts [hfin m, finite_empty]
  · intro i j hij
    simp only [onFun]
    split_ifs
    · exact hdisj hij
    all_goals simp
  · intro C hC
    have : addMap (fun m => if m ∈ B then g m else ∅) C = addMap g C := by
      ext x; simp only [addMap, mem_iUnion]
      constructor
      · rintro ⟨m, hm, hx⟩; simp only [hC hm, ↓reduceIte] at hx; exact ⟨m, hm, hx⟩
      · rintro ⟨m, hm, hx⟩; exact ⟨m, hm, by simpa only [hC hm, ↓reduceIte] using hx⟩
    rw [this]; exact hlift C (hC.trans hB)

/-- A chosen completely additive witness for `A ∈ Jca Φ` (the zero map otherwise). -/
def gw (Φ : Set ℕ → Set ℕ) (A : Set ℕ) : ℕ → Set ℕ := by
  classical
  exact if h : A ∈ Jca Φ then Classical.choose h else fun _ => ∅

lemma gw_spec {A : Set ℕ} (hA : A ∈ Jca Φ) :
    (∀ m, (gw Φ A m).Finite) ∧ (∀ m ∉ A, gw Φ A m = ∅) ∧ Pairwise (Disjoint on gw Φ A) ∧
      LiftsOn Φ (addMap (gw Φ A)) A := by
  classical
  simp only [gw, hA, ↓reduceDIte]
  exact Classical.choose_spec hA

/-- Greedy extraction: from an infinite set pick an infinite subset in which no later element
lies in the (finite) forbidden set of an earlier one. -/
lemma exists_infinite_sparse (C : Set ℕ) (hC : C.Infinite) (N : ℕ → Set ℕ)
    (hN : ∀ n, (N n).Finite) :
    ∃ C' ⊆ C, C'.Infinite ∧ ∀ n ∈ C', ∀ m ∈ C', n < m → m ∉ N n := by
  classical
  -- bound b n ≥ n and above N n
  have hb : ∀ n, ∃ b, n ≤ b ∧ ∀ m ∈ N n, m ≤ b := fun n => by
    obtain ⟨b, hb⟩ := (hN n).bddAbove
    exact ⟨max n b, le_max_left _ _, fun m hm => (hb hm).trans (le_max_right _ _)⟩
  choose b hbn hbN using hb
  have hgt : ∀ k, ∃ c ∈ C, k < c := fun k => hC.exists_gt k
  choose nxt hnxtC hnxt using hgt
  let x : ℕ → ℕ := fun k => Nat.rec (nxt 0) (fun _ xk => nxt (b xk)) k
  have hxC : ∀ k, x k ∈ C := fun k => by cases k <;> exact hnxtC _
  have hstep : ∀ k, b (x k) < x (k + 1) := fun k => hnxt _
  have hmono : StrictMono x := strictMono_nat_of_lt_succ fun k =>
    (hbn _).trans_lt (hstep k)
  refine ⟨range x, range_subset_iff.mpr hxC, infinite_range_of_injective hmono.injective, ?_⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij hmem
  have hij' : i < j := hmono.lt_iff_lt.mp hij
  have h1 : x j ≤ b (x i) := hbN _ _ hmem
  have h2 : b (x i) < x (i + 1) := hstep i
  have h3 : x (i + 1) ≤ x j := hmono.monotone hij'
  omega

lemma finite_setOf_meets {g : ℕ → Set ℕ} (hd : Pairwise (Disjoint on g)) {F : Set ℕ}
    (hF : F.Finite) : {m | (F ∩ g m).Nonempty}.Finite := by
  have : {m | (F ∩ g m).Nonempty} ⊆ ⋃ x ∈ F, {m | x ∈ g m} := by
    rintro m ⟨x, hxF, hxm⟩; exact mem_biUnion hxF hxm
  refine Set.Finite.subset (hF.biUnion fun x _ => ?_) this
  refine Set.Subsingleton.finite fun m hm m' hm' => ?_
  by_contra hne
  exact Set.disjoint_left.mp (hd hne) hm hm'

/-- Two completely additive maps with finite pairwise disjoint values that agree modulo finite
sets on all subsets of the set where they differ pointwise differ at only finitely many
points (DFV Lemma 4.4(1)). -/
lemma finite_of_addMap_almostEq (g₁ g₂ : ℕ → Set ℕ) (h₁f : ∀ m, (g₁ m).Finite)
    (h₂f : ∀ m, (g₂ m).Finite) (h₁d : Pairwise (Disjoint on g₁))
    (h₂d : Pairwise (Disjoint on g₂)) (C₀ : Set ℕ) (hne : ∀ m ∈ C₀, g₁ m ≠ g₂ m)
    (heq : ∀ C ⊆ C₀, addMap g₁ C =* addMap g₂ C) : C₀.Finite := by
  classical
  by_contra hinf
  obtain ⟨C, hCC, hCinf, hsp⟩ := exists_infinite_sparse C₀ hinf
    (fun n => {m | (g₁ n ∩ g₂ m).Nonempty} ∪ {m | (g₂ n ∩ g₁ m).Nonempty})
    (fun n => (finite_setOf_meets h₂d (h₁f n)).union (finite_setOf_meets h₁d (h₂f n)))
  have hind : ∀ n ∈ C, ∀ m ∈ C, n ≠ m → g₁ n ∩ g₂ m = ∅ := by
    intro n hn m hm hnm
    rcases lt_or_gt_of_ne hnm with h | h
    · have := hsp n hn m hm h
      simp only [mem_union, mem_ofPred_eq, not_or] at this
      exact not_nonempty_iff_eq_empty.mp this.1
    · have := hsp m hm n hn h
      simp only [mem_union, mem_ofPred_eq, not_or] at this
      rw [inter_comm]; exact not_nonempty_iff_eq_empty.mp this.2
  have hpt : ∀ n ∈ C, (symmDiff (g₁ n) (g₂ n)).Nonempty := fun n hn =>
    Set.ne_empty_iff_nonempty.mp fun h => hne n (hCC hn) (symmDiff_eq_bot.mp h)
  choose! x hx using hpt
  have hmaps : MapsTo x C (symmDiff (addMap g₁ C) (addMap g₂ C)) := by
    intro n hn
    have := hx n hn
    simp only [symmDiff_def, mem_union, Set.mem_sdiff, addMap, mem_iUnion, not_exists] at this ⊢
    rcases this with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · left
      refine ⟨⟨n, hn, h1⟩, fun m hm hxm => ?_⟩
      by_cases hnm : n = m
      · subst hnm; exact h2 hxm
      · exact (hind n hn m hm hnm ▸ (show x n ∈ g₁ n ∩ g₂ m from ⟨h1, hxm⟩) : x n ∈ (∅ : Set ℕ))
    · right
      refine ⟨⟨n, hn, h1⟩, fun m hm hxm => ?_⟩
      by_cases hnm : n = m
      · subst hnm; exact h2 hxm
      · exact (hind m hm n hn (Ne.symm hnm) ▸
          (show x n ∈ g₁ m ∩ g₂ n from ⟨hxm, h1⟩) : x n ∈ (∅ : Set ℕ))
  have hinj : InjOn x C := by
    intro n hn m hm hxe
    by_contra hnm
    have hxn := hx n hn
    have hxm := hx m hm
    rw [← hxe] at hxm
    simp only [symmDiff_def, mem_union, Set.mem_sdiff] at hxn hxm
    have d1 : x n ∈ g₁ n → x n ∉ g₁ m := fun h h' => Set.disjoint_left.mp (h₁d hnm) h h'
    have d2 : x n ∈ g₂ n → x n ∉ g₂ m := fun h h' => Set.disjoint_left.mp (h₂d hnm) h h'
    have i1 : x n ∈ g₁ n → x n ∉ g₂ m := fun h h' =>
      (hind n hn m hm hnm ▸ (show x n ∈ g₁ n ∩ g₂ m from ⟨h, h'⟩) : x n ∈ (∅ : Set ℕ))
    have i2 : x n ∈ g₂ n → x n ∉ g₁ m := fun h h' =>
      (hind m hm n hn (Ne.symm hnm) ▸ (show x n ∈ g₁ m ∩ g₂ n from ⟨h', h⟩) : x n ∈ (∅ : Set ℕ))
    tauto
  exact (hCinf.image hinj) ((heq C hCC).subset hmaps.image_subset)

lemma coherence {A B : Set ℕ} (hA : A ∈ Jca Φ) (hB : B ∈ Jca Φ) :
    {m | m ∈ A ∧ m ∈ B ∧ gw Φ A m ≠ gw Φ B m}.Finite := by
  obtain ⟨hAf, -, hAd, hAl⟩ := gw_spec hA
  obtain ⟨hBf, -, hBd, hBl⟩ := gw_spec hB
  refine finite_of_addMap_almostEq _ _ hAf hBf hAd hBd _ (fun m hm => hm.2.2) fun C hC => ?_
  exact (hAl C fun m hm => (hC hm).1).trans (hBl C fun m hm => (hC hm).2.1).symm

/-- The family of partial selectors attached to the chosen local liftings. -/
def selF (Φ : Set ℕ → Set ℕ) : Set ((ℕ → Set ℕ) × Set ℕ) :=
  {p | ∃ A ∈ Jca Φ, p = (gw Φ A, A)}

/-- A finite set of naturals as a `Finset` (the empty `Finset` otherwise). -/
def toFs (S : Set ℕ) : Finset ℕ := by
  classical
  exact if h : S.Finite then h.toFinset else ∅

lemma toFs_inj {S T : Set ℕ} (hS : S.Finite) (hT : T.Finite) (h : toFs S = toFs T) : S = T := by
  classical
  simp only [toFs, hS, hT, ↓reduceDIte] at h
  rw [← hS.coe_toFinset, ← hT.coe_toFinset, h]

/-- DFV Lemma 4.6 in the form used: the second alternative of the selector dichotomy fails for
`selF Φ` once some branch of every perfect tree-like family lies in `Jca Φ`. -/
lemma not_selAlt2 (hmeet : ∀ 𝒥 : PerfectTL, ∃ f, 𝒥.branch f ∈ Jca Φ) : ¬ SelAlt2 (selF Φ) := by
  classical
  rintro ⟨Z, f, 𝒥, hZ, hfZ, hdiff⟩
  obtain ⟨h₀, hD⟩ := hmeet 𝒥
  set D := 𝒥.branch h₀
  choose! A hA hfA using hfZ
  have hE : ∀ z ∈ Z, ∃ n, ∀ m, m ∈ A z → m ∈ D → gw Φ (A z) m ≠ gw Φ D m → m < n := by
    intro z hz
    obtain ⟨n, hn⟩ := (coherence (hA z hz) hD).bddAbove
    exact ⟨n + 1, fun m h1 h2 h3 => Nat.lt_succ_of_le (hn ⟨h1, h2, h3⟩)⟩
  choose! n hn using hE
  let κ : (ℕ → Bool) → List (Option (Finset ℕ)) := fun z =>
    (List.range (n z)).map fun i => if i ∈ A z ∧ i ∈ D then some (toFs (gw Φ (A z) i)) else none
  have hnotinj : ¬ InjOn κ Z := fun hinj =>
    hZ ((mapsTo_univ κ Z).countable_of_injOn hinj (to_countable _))
  simp only [InjOn, not_forall] at hnotinj
  obtain ⟨x, hx, y, hy, hκ, hxy⟩ := hnotinj
  obtain ⟨m, ⟨hmx, hmy, hne⟩, hmD⟩ := hdiff x hx y hy hxy h₀
  rw [hfA x hx] at hmx hne
  rw [hfA y hy] at hmy hne
  simp only at hmx hmy hne
  change m ∈ D at hmD
  have hlen : n x = n y := by simpa [κ] using congrArg List.length hκ
  by_cases hm : m < n x
  · have h1 := congrArg (fun l => l[m]?) hκ
    simp only [κ, List.getElem?_map, List.getElem?_range hm,
      List.getElem?_range (hlen ▸ hm : m < n y), Option.map_some, hmx, hmy, hmD, and_self,
      ↓reduceIte, Option.some.injEq] at h1
    exact hne (toFs_inj ((gw_spec (hA x hx)).1 m) ((gw_spec (hA y hy)).1 m) h1)
  · have ex : gw Φ (A x) m = gw Φ D m := by
      by_contra h; exact hm (hn x hx m hmx hmD h)
    have ey : gw Φ (A y) m = gw Φ D m := by
      by_contra h; exact hm (hlen ▸ hn y hy m hmy hmD h)
    exact hne (ex.trans ey.symm)

/-- Every open subset of `P(ℕ)` contains, around each of its points, all sets agreeing with that
point on an initial segment. -/
lemma exists_initial_cyl_subset {O : Set (Set ℕ)} (hO : IsOpen O) {X₀ : Set ℕ} (hX₀ : X₀ ∈ O) :
    ∃ k, ∀ Y : Set ℕ, Y ∩ Iio k = X₀ ∩ Iio k → Y ∈ O := by
  have hO' : IsOpen (toBool.symm ⁻¹' O) := hO.preimage toBool.symm.continuous
  have hmem : toBool X₀ ∈ toBool.symm ⁻¹' O := by simpa only [mem_preimage,
      Homeomorph.symm_apply_apply] using hX₀
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hO' _ hmem
  refine ⟨I.sup id + 1, fun Y hY => ?_⟩
  have : toBool Y ∈ (I : Set ℕ).pi u := by
    intro a ha
    have hlt : a < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)
    have hiff : a ∈ Y ↔ a ∈ X₀ := by
      have := congrArg (a ∈ ·) hY
      simpa only [mem_inter_iff, mem_Iio, hlt, and_true, eq_iff_iff] using this
    have : toBool Y a = toBool X₀ a := by
      simp only [toBool_apply, chi]; exact decide_eq_decide.mpr hiff
    rw [this]; exact (hu a ha).2
  simpa only [mem_preimage, Homeomorph.symm_apply_apply] using hsub this

/-- The set of pairs of partial selectors all of whose finite sets of disagreements have at most
`N` elements is closed. -/
lemma isClosed_diffBound (N : ℕ) :
    IsClosed {pq : ((ℕ → Set ℕ) × Set ℕ) × ((ℕ → Set ℕ) × Set ℕ) |
      ∀ S : Finset ℕ, (↑S : Set ℕ) ⊆ diffSet pq.1 pq.2 → S.card ≤ N} := by
  rw [← isOpen_compl_iff]
  have : {pq : ((ℕ → Set ℕ) × Set ℕ) × ((ℕ → Set ℕ) × Set ℕ) |
      ∀ S : Finset ℕ, (↑S : Set ℕ) ⊆ diffSet pq.1 pq.2 → S.card ≤ N}ᶜ =
      ⋃ S : Finset ℕ, ⋃ (_ : N < S.card), ⋂ l ∈ S,
        {pq | l ∈ pq.1.2 ∧ l ∈ pq.2.2 ∧ pq.1.1 l ≠ pq.2.1 l} := by
    ext pq
    simp only [mem_compl_iff, mem_ofPred_eq, not_forall, not_le, mem_iUnion, mem_iInter,
      exists_prop]
    constructor
    · rintro ⟨S, hS, hc⟩; exact ⟨S, hc, fun l hl => hS hl⟩
    · rintro ⟨S, hc, hS⟩; exact ⟨S, fun l hl => hS l hl, hc⟩
  rw [this]
  refine isOpen_iUnion fun S => isOpen_iUnion fun _ => ?_
  refine isOpen_biInter_finset fun l _ => ?_
  have c11 : Continuous fun pq : ((ℕ → Set ℕ) × Set ℕ) × ((ℕ → Set ℕ) × Set ℕ) => pq.1.2 :=
    continuous_snd.comp continuous_fst
  have c22 : Continuous fun pq : ((ℕ → Set ℕ) × Set ℕ) × ((ℕ → Set ℕ) × Set ℕ) => pq.2.2 :=
    continuous_snd.comp continuous_snd
  have h3 : IsOpen {pq : ((ℕ → Set ℕ) × Set ℕ) × ((ℕ → Set ℕ) × Set ℕ) |
      pq.1.1 l ≠ pq.2.1 l} :=
    isOpen_ne_fun ((continuous_apply l).comp (continuous_fst.comp continuous_fst))
      ((continuous_apply l).comp (continuous_fst.comp continuous_snd))
  exact ((isOpen_mem l).preimage c11).inter (((isOpen_mem l).preimage c22).inter h3)

/-- Restriction of a partial selector to `B'`. -/
def restr (B' : Set ℕ) (p : (ℕ → Set ℕ) × Set ℕ) : (ℕ → Set ℕ) × Set ℕ := by
  classical
  exact (fun m => if m ∈ B' then p.1 m else ∅, p.2 ∩ B')

lemma continuous_restr (B' : Set ℕ) : Continuous (restr B') := by
  classical
  refine Continuous.prodMk (continuous_pi fun m => ?_) ((continuous_inter_const B').comp
    continuous_snd)
  by_cases hm : m ∈ B'
  · simp only [hm, ↓reduceIte]
    exact (continuous_apply m).comp continuous_fst
  · simpa only [hm, ↓reduceIte] using continuous_const

lemma restr_restr (B B' : Set ℕ) (p : (ℕ → Set ℕ) × Set ℕ) :
    restr B' (restr B p) = restr (B ∩ B') p := by
  classical
  simp only [restr, Prod.mk.injEq]
  refine ⟨funext fun m => ?_, by rw [inter_assoc]⟩
  by_cases h1 : m ∈ B <;> by_cases h2 : m ∈ B' <;> simp [h1, h2]

lemma restr_gw_self {A : Set ℕ} (hA : A ∈ Jca Φ) : restr A (gw Φ A, A) = (gw Φ A, A) := by
  classical
  simp only [restr, inter_self, Prod.mk.injEq, and_true]
  funext m
  by_cases hm : m ∈ A
  · simp only [hm, ↓reduceIte]
  · simp only [hm, ↓reduceIte, (gw_spec hA).2.1 m hm]

/-- DFV's uniformization step, replaced by a compactness argument of our own: from the first
alternative of the dichotomy, a nonmeagre piece `Xn` and a single selector `h` on a tail
`[k, ∞)` that is uniformly close to every local lifting in `Xn`. -/
lemma exists_tail_selector_of_cover {ι : Type}
    (hadd : ∀ A : ι → Set (Set ℕ), (∀ i, IsMeagre (A i)) → IsMeagre (⋃ i, A i))
    (h1 : SelCover ι (selF Φ)) (hnm : ¬ IsMeagre (Jca Φ)) :
    ∃ (Xn : Set (Set ℕ)) (N k : ℕ) (h : ℕ → Set ℕ), Xn ⊆ Jca Φ ∧ ¬ IsMeagre Xn ∧
      ∀ C ∈ Xn, ∀ S : Finset ℕ, (↑S : Set ℕ) ⊆ diffSet (h, Ici k) (gw Φ C, C) →
        S.card ≤ N := by
  classical
  obtain ⟨Cc, hcov, hbd⟩ := h1
  have hex : ∃ n, ¬ IsMeagre {A | A ∈ Jca Φ ∧ (gw Φ A, A) ∈ Cc n} := by
    by_contra hall
    push Not at hall
    refine hnm ((hadd _ hall).mono fun A hA => ?_)
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov ⟨A, hA, rfl⟩)
    exact mem_iUnion.mpr ⟨n, hA, hn⟩
  obtain ⟨n, hXn⟩ := hex
  set Xn := {A | A ∈ Jca Φ ∧ (gw Φ A, A) ∈ Cc n}
  obtain ⟨N, hN⟩ := hbd n
  set G₀ : Set ((ℕ → Set ℕ) × Set ℕ) :=
    {p | ∃ A ∈ Xn, ∃ B ⊆ A, p = restr B (gw Φ A, A)}
  set R := {pq : ((ℕ → Set ℕ) × Set ℕ) × ((ℕ → Set ℕ) × Set ℕ) |
      ∀ S : Finset ℕ, (↑S : Set ℕ) ⊆ diffSet pq.1 pq.2 → S.card ≤ N}
  have hG₀R : G₀ ×ˢ G₀ ⊆ R := by
    rintro ⟨p, q⟩ ⟨⟨A, hA, B, hB, rfl⟩, ⟨A', hA', B', hB', rfl⟩⟩ S hS
    refine hN (gw Φ A, A) hA.2 (gw Φ A', A') hA'.2 S fun l hl => ?_
    obtain ⟨h1, h2, h3⟩ := hS hl
    simp only [restr, mem_inter_iff] at h1 h2 h3
    refine ⟨h1.1, h2.1, ?_⟩
    simpa only [ne_eq, h1.2, ↓reduceIte, h2.2] using h3
  set G := closure G₀
  have hGR : G ×ˢ G ⊆ R := by
    rw [← closure_prod_eq]
    exact closure_minimal hG₀R (isClosed_diffBound N)
  set W := Prod.snd '' G
  have hWc : IsClosed W := (isClosed_closure.isCompact.image continuous_snd).isClosed
  have hXW : Xn ⊆ W := fun A hA =>
    ⟨restr A (gw Φ A, A), subset_closure ⟨A, hA, A, subset_rfl, rfl⟩, by simp [restr]⟩
  have hrestrG : ∀ B' : Set ℕ, ∀ p ∈ G, restr B' p ∈ G := by
    intro B' p hp
    refine image_closure_subset_closure_image (continuous_restr B') ⟨p, hp, rfl⟩ |>
      closure_mono ?_
    rintro _ ⟨_, ⟨A, hA, B, hB, rfl⟩, rfl⟩
    exact ⟨A, hA, B ∩ B', inter_subset_left.trans hB, restr_restr _ _ _⟩
  have hint : (interior W).Nonempty := by
    by_contra h0
    rw [not_nonempty_iff_eq_empty] at h0
    exact hXn ((hWc.isNowhereDense_iff.mpr h0).isMeagre.mono hXW)
  obtain ⟨X₀, hX₀⟩ := hint
  obtain ⟨k, hk⟩ := exists_initial_cyl_subset isOpen_interior hX₀
  have hY : (X₀ ∩ Iio k) ∪ Ici k ∈ W := interior_subset (hk _ (by
    ext m; simp only [mem_inter_iff, mem_union, mem_Iio, mem_Ici]; constructor
    · rintro ⟨h | h, h'⟩; exacts [h, absurd h (not_le.mpr h')]
    · rintro ⟨h, h'⟩; exact ⟨Or.inl ⟨h, h'⟩, h'⟩))
  obtain ⟨p, hp, hpY⟩ := hY
  have hq := hrestrG (Ici k) p hp
  have hq2 : (restr (Ici k) p).2 = Ici k := by
    simp only [restr, hpY]; ext m; simp only [le_sup_right, inf_of_le_right, mem_Ici]
  refine ⟨Xn, N, k, (restr (Ici k) p).1, fun A hA => hA.1, hXn, fun C hC S hS => ?_⟩
  have hCG : (gw Φ C, C) ∈ G := subset_closure ⟨C, hC, C, subset_rfl, (restr_gw_self hC.1).symm⟩
  have := hGR (show (restr (Ici k) p, (gw Φ C, C)) ∈ G ×ˢ G from ⟨hq, hCG⟩) S
  have e : ((restr (Ici k) p).1, Ici k) = restr (Ici k) p := Prod.ext rfl hq2.symm
  rw [e] at hS
  exact this hS

/-- The tail selector for a countable cover. -/
lemma exists_tail_selector (h1 : SelAlt1 (selF Φ)) (hnm : ¬ IsMeagre (Jca Φ)) :
    ∃ (Xn : Set (Set ℕ)) (N k : ℕ) (h : ℕ → Set ℕ), Xn ⊆ Jca Φ ∧ ¬ IsMeagre Xn ∧
      ∀ C ∈ Xn, ∀ S : Finset ℕ, (↑S : Set ℕ) ⊆ diffSet (h, Ici k) (gw Φ C, C) →
        S.card ≤ N := by
  exact exists_tail_selector_of_cover (ι := ℕ) (fun _ => isMeagre_iUnion) h1 hnm

lemma finite_of_card_le {S : Set ℕ} {N : ℕ} (h : ∀ T : Finset ℕ, (↑T : Set ℕ) ⊆ S → T.card ≤ N) :
    S.Finite := by
  by_contra hS
  obtain ⟨T, hT, hc⟩ := Set.Infinite.exists_subset_card_eq hS (N + 1)
  have := h T hT
  omega

lemma symmDiff_addMap_subset (g₁ g₂ : ℕ → Set ℕ) (B : Set ℕ) :
    symmDiff (addMap g₁ B) (addMap g₂ B) ⊆ ⋃ m ∈ {m | m ∈ B ∧ g₁ m ≠ g₂ m}, g₁ m ∪ g₂ m := by
  intro x hx
  simp only [symmDiff_def, mem_union, Set.mem_sdiff, addMap, mem_iUnion, not_exists,
    exists_prop] at hx
  simp only [mem_iUnion, mem_union, exists_prop, mem_ofPred_eq]
  rcases hx with ⟨⟨m, hm, hx⟩, h⟩ | ⟨⟨m, hm, hx⟩, h⟩
  · exact ⟨m, ⟨hm, fun e => h m ⟨hm, e ▸ hx⟩⟩, Or.inl hx⟩
  · exact ⟨m, ⟨hm, fun e => h m ⟨hm, e.symm ▸ hx⟩⟩, Or.inr hx⟩

/-- **The final combinatorial step.** Under the stated ingredients, a lifted automorphism has a
completely additive lifting with finite values on all of `P(ℕ)`. -/
theorem exists_addMap_lift_of_cover {ι : Type} (hΦ : LiftedAut Φ) (hInf : InfSubsetLemma)
    (hmeet : ∀ 𝒥 : PerfectTL, ∃ f, 𝒥.branch f ∈ Jca Φ) (hnm : ¬ IsMeagre (Jca Φ))
    (hadd : ∀ A : ι → Set (Set ℕ), (∀ i, IsMeagre (A i)) → IsMeagre (⋃ i, A i))
    (hsel : SelCover ι (selF Φ) ∨ SelAlt2 (selF Φ)) :
    ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ ∀ X, addMap g X =* Φ X := by
  classical
  have hH : LiftedHom Φ := hΦ.toLiftedHom
  obtain ⟨Xn, N, k, h, hXJ, hXnm, hXb⟩ :=
    exists_tail_selector_of_cover hadd (hsel.resolve_right (not_selAlt2 hmeet)) hnm
  have hJh : ∀ X ∈ Jca Φ, ∀ Y ⊆ X, Y ∈ Jca Φ := fun X hX Y hY => jca_hered hX hY
  -- the selector agrees with every local lifting off a finite set
  have hD : ∀ A ∈ Jca Φ, {m | m ∈ A ∧ k ≤ m ∧ h m ≠ gw Φ A m}.Finite := by
    intro A hA
    by_contra hinf
    have hhat : ∀ X ∈ {B | ∃ C ∈ Xn, B ⊆ C}, ∀ Y ⊆ X, Y ∈ {B | ∃ C ∈ Xn, B ⊆ C} :=
      fun X hX Y hY => by obtain ⟨C, hC, hXC⟩ := hX; exact ⟨C, hC, hY.trans hXC⟩
    have hnm' : ¬ IsMeagre {B | ∃ C ∈ Xn, B ⊆ C} := fun hm =>
      hXnm (hm.mono fun C hC => (show ∃ D ∈ Xn, C ⊆ D from ⟨C, hC, subset_rfl⟩))
    obtain ⟨B, hBD, hBinf, hBhat⟩ := hInf _ hhat hnm' _ hinf
    obtain ⟨C, hC, hBC⟩ := hBhat
    refine hBinf (((coherence hA (hXJ hC)).union
      (finite_of_card_le (hXb C hC))).subset fun m hm => ?_)
    obtain ⟨hmA, hkm, hne⟩ := hBD hm
    by_cases he : gw Φ A m = gw Φ C m
    · right; exact ⟨mem_Ici.mpr hkm, hBC hm, by simpa only [← he, ne_eq] using hne⟩
    · left; exact ⟨hmA, hBC hm, he⟩
  set h' : ℕ → Set ℕ := fun m => if k ≤ m ∧ (h m).Finite then h m else ∅ with hh'
  have hh'f : ∀ m, (h' m).Finite := fun m => by
    simp only [hh']; split_ifs with hc; exacts [hc.2, finite_empty]
  have hE : ∀ A ∈ Jca Φ, {m | m ∈ A ∧ h' m ≠ gw Φ A m}.Finite := by
    intro A hA
    refine ((finite_Iio k).union (hD A hA)).subset fun m ⟨hmA, hne⟩ => ?_
    by_cases hkm : k ≤ m
    · right
      refine ⟨hmA, hkm, fun he => hne ?_⟩
      have hf : (h m).Finite := he ▸ (gw_spec hA).1 m
      simp only [hh', show k ≤ m ∧ (h m).Finite from ⟨hkm, hf⟩]
      exact he
    · left; exact not_le.mp hkm
  have hlift : ∀ A ∈ Jca Φ, ∀ B ⊆ A, addMap h' B =* Φ B := by
    intro A hA B hB
    refine AlmostEq.trans ?_ ((gw_spec hA).2.2.2 B hB)
    refine Set.Finite.subset ?_ (symmDiff_addMap_subset h' (gw Φ A) B)
    refine Set.Finite.biUnion (s := {m | m ∈ B ∧ h' m ≠ gw Φ A m})
      ((hE A hA).subset fun m hm => ⟨hB hm.1, hm.2⟩) fun m _ => ?_
    exact (hh'f m).union ((gw_spec hA).1 m)
  -- (b) the lifting does not overshoot
  have hb : ∀ X, (addMap h' X \ Φ X).Finite := by
    intro X
    by_contra hinf
    set M := {m | m ∈ X ∧ ¬ h' m ⊆ Φ X}
    have hMinf : M.Infinite := by
      intro hMf
      refine hinf ((hMf.biUnion fun m _ => hh'f m).subset fun x hx => ?_)
      obtain ⟨hx1, hx2⟩ := hx
      simp only [addMap, mem_iUnion, exists_prop] at hx1
      obtain ⟨m, hmX, hxm⟩ := hx1
      exact mem_biUnion (show m ∈ M from ⟨hmX, fun hs => hx2 (hs hxm)⟩) hxm
    obtain ⟨B, hBM, hBinf, hBJ⟩ := hInf _ hJh hnm M hMinf
    have hfin : (addMap h' B \ Φ X).Finite := by
      refine (Set.Finite.union (hlift B hBJ B subset_rfl)
        (LiftedHom.diff_finite_of_subset hH fun m hm => (hBM hm).1)).subset fun x ⟨hx1, hx2⟩ => ?_
      by_cases hxB : x ∈ Φ B
      · exact Or.inr ⟨hxB, hx2⟩
      · exact Or.inl (Or.inl ⟨hx1, hxB⟩)
    have hpick : ∀ m ∈ B, ∃ x ∈ h' m, x ∉ Φ X := fun m hm => by
      have := (hBM hm).2; rw [Set.not_subset] at this; exact this
    choose! x hxh hxn using hpick
    have hinj : InjOn x (B \ {m | m ∈ B ∧ h' m ≠ gw Φ B m}) := by
      intro m hm m' hm' he
      by_contra hne
      have e1 : h' m = gw Φ B m := by by_contra c; exact hm.2 ⟨hm.1, c⟩
      have e2 : h' m' = gw Φ B m' := by by_contra c; exact hm'.2 ⟨hm'.1, c⟩
      have h1 := hxh m hm.1
      have h2 := hxh m' hm'.1
      rw [e1] at h1; rw [e2, ← he] at h2
      exact Set.disjoint_left.mp ((gw_spec hBJ).2.2.1 hne) h1 h2
    refine ((hBinf.sdiff (hE B hBJ)).image hinj) (hfin.subset ?_)
    rintro _ ⟨m, hm, rfl⟩
    exact ⟨mem_biUnion hm.1 (hxh m hm.1), hxn m hm.1⟩
  -- (a) the lifting does not undershoot (uses that `Φ` is an automorphism)
  have ha : ∀ X, (Φ X \ addMap h' X).Finite := by
    intro X
    set T := Φ X \ addMap h' X
    obtain ⟨S, hS⟩ := hΦ.surjective T
    set S' := S ∩ X
    have hY : ∀ Y ∈ Jca Φ, (S' ∩ Y).Finite := by
      intro Y hY
      refine hΦ.injective _ ?_
      have hsub : S' ∩ Y ⊆ S := fun m hm => hm.1.1
      have h1 := LiftedHom.diff_finite_of_subset hH hsub
      have h2 := (almostEq_iff.mp hS).1
      have h3 := (almostEq_iff.mp (hlift Y hY (S' ∩ Y) inter_subset_right)).2
      refine ((h1.union h2).union h3).subset fun x hx => ?_
      by_cases hxS : x ∈ Φ S
      · by_cases hxT : x ∈ T
        · right
          refine ⟨hx, fun hxa => hxT.2 ?_⟩
          simp only [addMap, mem_iUnion, exists_prop] at hxa ⊢
          obtain ⟨m, hm, hxm⟩ := hxa
          exact ⟨m, hm.1.2, hxm⟩
        · exact Or.inl (Or.inr ⟨hxS, hxT⟩)
      · exact Or.inl (Or.inl ⟨hx, hxS⟩)
    have hS'f : S'.Finite := by
      by_contra hinf
      obtain ⟨B, hBS, hBinf, hBJ⟩ := hInf _ hJh hnm S' hinf
      exact hBinf ((hY B hBJ).subset fun m hm => ⟨hBS hm, hm⟩)
    have h4 := (almostEq_iff.mp (hH.inter S X)).2
    have h5 := (almostEq_iff.mp hS).2
    refine (((h5.union h4).union (hH.finite _ hS'f))).subset fun x hx => ?_
    by_cases hxS' : x ∈ Φ S'
    · exact Or.inr hxS'
    · by_cases hxS : x ∈ Φ S
      · exact Or.inl (Or.inr ⟨⟨hxS, hx.1⟩, hxS'⟩)
      · exact Or.inl (Or.inl ⟨hx, hxS⟩)
  exact ⟨h', hh'f, fun X => almostEq_iff.mpr ⟨hb X, ha X⟩⟩

/-- The final step for the original countable selector dichotomy. -/
theorem exists_addMap_lift_of (hΦ : LiftedAut Φ) (hInf : InfSubsetLemma)
    (hmeet : ∀ 𝒥 : PerfectTL, ∃ f, 𝒥.branch f ∈ Jca Φ) (hnm : ¬ IsMeagre (Jca Φ))
    (hsel : SelAlt1 (selF Φ) ∨ SelAlt2 (selF Φ)) :
    ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ ∀ X, addMap g X =* Φ X := by
  exact exists_addMap_lift_of_cover (ι := ℕ) hΦ hInf hmeet hnm (fun _ => isMeagre_iUnion) hsel

end FinalCore

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_001

-- Source: OcaTrivial/TreeHalf.lean
section _Consolidated_002

/-!
# Veličković's argument: from a `K0`-free cover to branches in `Jsigma`

Fix a lifted endomorphism `Φ`, a perfect tree-like family `𝒥`, a cover of `Tree.XJ Φ 𝒥` by
`K0`-free pieces with countable dense subsets `D n` (`Tree.CoverData`), and a branch sequence `ft`
that is not the branch coordinate of any point of any `D n`. We show that the branch
`At = 𝒥.branch ft` lies in `Jsigma Φ`, assuming the stabilization result of Step D(f) (countably
many Baire measurable functions jointly lifting `Φ` on `P(A)` give `A ∈ Jsigma Φ`) as a
hypothesis `hDf`; the final assembly supplies it.

* `Tree.mplus`, `Tree.mseq`: the recursion `m ↦ m⁺` producing a fast increasing sequence of
  bounds; past `m⁺` the dense points needed to approximate patterns below `m` have left `At`.
* `Tree.half_mem_Jsigma`: if `B ⊆ At` misses every interval `[a (2 j + 1), a (2 j + 2))` of a
  sequence with the `m⁺` property, then `B ∈ Jsigma Φ`. The witnesses are
  `X ↦ lex (Zset n) X ∩ Φ B`, where `Zset n` is a closed set whose sections contain `Φ X` and
  consist of almost-correct guesses (Claims 2(a) and 2(b)).
* `Tree.branch_mem_Jsigma_aux`: splitting `At` along the even and odd intervals of the sequence
  gives two halves, each handled by the previous item.

The argument is that of I. Farah, *Biba's trick, with applications*, arXiv:2412.09716
(preprint), Lemma 3.4 (Veličković's argument), as used in B. De Bondt, I. Farah, A. Vignati,
*Trivial isomorphisms between reduced products*, arXiv:2307.06731 (preprint). We depart from it
in two places, with arguments of our own (not claimed as new): the guessing set `Zset n` is
taken closed (each of its conditions depends on a finite window), and the selector is the greedy
lexicographic one of `TreeLex` instead of a Jankov–von Neumann uniformization.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace Tree

variable {Φ : Set ℕ → Set ℕ} {𝒥 : PerfectTL}

/-! ### Patterns below a bound -/

/-- The four set coordinates of a point. -/
def quad (x : XJ Φ 𝒥) : Set ℕ × Set ℕ × Set ℕ × Set ℕ := (pC x, pB x, pC' x, pB' x)

/-- The traces of four sets below `m`. -/
def trunc (m : ℕ) (q : Set ℕ × Set ℕ × Set ℕ × Set ℕ) : Set ℕ × Set ℕ × Set ℕ × Set ℕ :=
  (q.1 ∩ Iio m, q.2.1 ∩ Iio m, q.2.2.1 ∩ Iio m, q.2.2.2 ∩ Iio m)

/-- Equality of traces below `m`, coordinatewise. -/
lemma trunc_eq_iff {m : ℕ} {q q' : Set ℕ × Set ℕ × Set ℕ × Set ℕ} :
    trunc m q = trunc m q' ↔ q.1 ∩ Iio m = q'.1 ∩ Iio m ∧ q.2.1 ∩ Iio m = q'.2.1 ∩ Iio m ∧
      q.2.2.1 ∩ Iio m = q'.2.2.1 ∩ Iio m ∧ q.2.2.2 ∩ Iio m = q'.2.2.2 ∩ Iio m := by
  simp only [trunc, Prod.ext_iff]

/-- The points with a given pattern below `m` form an open set. -/
lemma isOpen_trunc_eq (m : ℕ) (x : XJ Φ 𝒥) :
    IsOpen {y : XJ Φ 𝒥 | trunc m (quad y) = trunc m (quad x)} := by
  have h : {y : XJ Φ 𝒥 | trunc m (quad y) = trunc m (quad x)} =
      pC ⁻¹' cyl (Iio m) (pC x) ∩ pB ⁻¹' cyl (Iio m) (pB x) ∩ pC' ⁻¹' cyl (Iio m) (pC' x) ∩
        pB' ⁻¹' cyl (Iio m) (pB' x) := by
    ext y
    simp only [mem_ofPred_eq, trunc_eq_iff, quad, mem_inter_iff, mem_preimage, cyl, and_assoc]
  rw [h]
  have hc := fun S => (isClopen_cyl (finite_Iio m) S).isOpen
  exact (((hc _).preimage continuous_pC).inter ((hc _).preimage continuous_pB)).inter
    ((hc _).preimage continuous_pC') |>.inter ((hc _).preimage continuous_pB')

/-! ### The recursion `m ↦ m⁺` -/

/-- `l` is a valid choice of `m⁺`: for every `n ≤ m` and every point of `C n` on the branch `ft`,
some point of `D n` has the same pattern below `m` and its `B`-coordinate meets `At` below `l`. -/
def MPlus (cd : FreeData Φ 𝒥) (ft : ℕ → Bool) (m l : ℕ) : Prop :=
  m < l ∧ ∀ n ≤ m, ∀ x ∈ cd.C n, pF x = ft → ∃ d ∈ cd.D n,
    pB d ∩ 𝒥.branch ft ⊆ Iio l ∧ trunc m (quad d) = trunc m (quad x)

section Local

variable (cd : FreeData Φ 𝒥) {ft : ℕ → Bool}

/-- Valid choices of `m⁺` exist: there are finitely many patterns below `m`, each realised
pattern is realised in `D n` by density, and the `B`-coordinate of a point of `D n` meets `At` in
a finite set. -/
lemma exists_mplus (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) (m : ℕ) : ∃ l, MPlus cd ft m l := by
  classical
  set T : Set (Set ℕ) := {S | S ⊆ Iio m}
  have hT : T.Finite := (finite_Iio m).finite_subsets
  set I : Set (ℕ × Set ℕ × Set ℕ × Set ℕ × Set ℕ) := Iic m ×ˢ T ×ˢ T ×ˢ T ×ˢ T
  have hI : I.Finite := (finite_Iic m).prod (hT.prod (hT.prod (hT.prod hT)))
  have hloc : ∀ i : ℕ × Set ℕ × Set ℕ × Set ℕ × Set ℕ, ∃ l, ∀ x ∈ cd.C i.1, pF x = ft →
      trunc m (quad x) = i.2 → ∃ d ∈ cd.D i.1,
        pB d ∩ 𝒥.branch ft ⊆ Iio l ∧ trunc m (quad d) = i.2 := by
    rintro ⟨n, π⟩
    by_cases hex : ∃ x ∈ cd.C n, pF x = ft ∧ trunc m (quad x) = π
    · obtain ⟨x, hx, -, hxπ⟩ := hex
      obtain ⟨d, hd, hdU⟩ := cd.D_dense n x hx _ (isOpen_trunc_eq m x) rfl
      have hfin : (pB d ∩ 𝒥.branch ft).Finite :=
        (branch_inter_finite 𝒥 (hft n d hd)).subset (inter_subset_inter_left _ (pB_subset d))
      obtain ⟨b, hb⟩ := hfin.bddAbove
      refine ⟨b + 1, fun _ _ _ _ => ⟨d, hd, fun k hk => ?_, ?_⟩⟩
      · exact mem_Iio.2 (Nat.lt_succ_of_le (hb hk))
      · rw [← hxπ]
        exact hdU
    · exact ⟨0, fun x hx hfx hxπ => absurd ⟨x, hx, hfx, hxπ⟩ hex⟩
  choose L hL using hloc
  obtain ⟨b, hb⟩ := (hI.image L).bddAbove
  refine ⟨b + m + 1, by omega, fun n hn x hx hfx => ?_⟩
  have hmem : (n, trunc m (quad x)) ∈ I := by
    refine ⟨mem_Iic.2 hn, ?_, ?_, ?_, ?_⟩ <;> exact inter_subset_right
  obtain ⟨d, hd, hdB, hdt⟩ := hL (n, trunc m (quad x)) x hx hfx rfl
  have hLb : L (n, trunc m (quad x)) ≤ b := hb (mem_image_of_mem L hmem)
  exact ⟨d, hd, hdB.trans fun k hk => mem_Iio.2 (by have := mem_Iio.1 hk; omega), hdt⟩

open Classical in
/-- A chosen value of `m⁺`. -/
def mplus (ft : ℕ → Bool) (m : ℕ) : ℕ :=
  if h : ∃ l, MPlus cd ft m l then Classical.choose h else m + 1

/-- The chosen `m⁺` is valid. -/
lemma mplus_spec (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) (m : ℕ) : MPlus cd ft m (mplus cd ft m) := by
  classical
  have h := exists_mplus cd hft m
  rw [mplus, dite_eq_left h]
  exact Classical.choose_spec h

/-- The sequence `m 0 = 0`, `m (i + 1) = (m i)⁺`. -/
def mseq (ft : ℕ → Bool) : ℕ → ℕ
  | 0 => 0
  | i + 1 => mplus cd ft (mseq ft i)

/-- Consecutive terms of `mseq` have the `m⁺` property. -/
lemma mseq_spec (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) (i : ℕ) :
    MPlus cd ft (mseq cd ft i) (mseq cd ft (i + 1)) :=
  mplus_spec cd hft _

/-- `mseq` is strictly increasing. -/
lemma strictMono_mseq (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) : StrictMono (mseq cd ft) :=
  strictMono_nat_of_lt_succ fun i => (mseq_spec cd hft i).1

/-! ### The half-lemma -/

/-- A set of pairs that depends only on traces below `M` is open. -/
lemma isOpen_of_determined {S : Set (Set ℕ × Set ℕ)} (M : ℕ)
    (h : ∀ X Y X' Y' : Set ℕ, X ∩ Iio M = X' ∩ Iio M → Y ∩ Iio M = Y' ∩ Iio M → (X, Y) ∈ S →
      (X', Y') ∈ S) : IsOpen S := by
  rw [isOpen_iff_mem_nhds]
  rintro ⟨X, Y⟩ hp
  have ho : IsOpen (cyl (Iio M) X ×ˢ cyl (Iio M) Y) :=
    (isClopen_cyl (finite_Iio M) X).isOpen.prod (isClopen_cyl (finite_Iio M) Y).isOpen
  refine Filter.mem_of_superset (ho.mem_nhds ⟨rfl, rfl⟩) ?_
  rintro ⟨X', Y'⟩ ⟨hX', hY'⟩
  exact h X Y X' Y' hX'.symm hY'.symm hp

/-- A set of pairs that depends only on traces below `M` is closed. -/
lemma isClosed_of_determined {S : Set (Set ℕ × Set ℕ)} (M : ℕ)
    (h : ∀ X Y X' Y' : Set ℕ, X ∩ Iio M = X' ∩ Iio M → Y ∩ Iio M = Y' ∩ Iio M → (X, Y) ∈ S →
      (X', Y') ∈ S) : IsClosed S := by
  rw [← isOpen_compl_iff]
  exact isOpen_of_determined M fun X Y X' Y' hX hY hn hS => hn (h X' Y' X Y hX.symm hY.symm hS)

variable (ft) in
/-- The closed guessing set: pairs `(X, Y)` with `X ⊆ B` such that, at every stage `j ≥ n`, some
point of `D n` has the pattern of `(X, B, Y, Φ B)` below `a (2 j + 1)` and its `B`-coordinate
meets `At` below `a (2 j + 2)`. -/
def Zset (Φ : Set ℕ → Set ℕ) (cd : FreeData Φ 𝒥) (a : ℕ → ℕ) (B : Set ℕ) (n : ℕ) :
    Set (Set ℕ × Set ℕ) :=
  {p | p.1 ⊆ B ∧ ∀ j, n ≤ j → ∃ d ∈ cd.D n, pB d ∩ 𝒥.branch ft ⊆ Iio (a (2 * j + 2)) ∧
    trunc (a (2 * j + 1)) (quad d) = trunc (a (2 * j + 1)) (p.1, B, p.2, Φ B)}

/-- The guessing set is closed. -/
lemma isClosed_Zset (a : ℕ → ℕ) (B : Set ℕ) (n : ℕ) : IsClosed (Zset ft Φ cd a B n) := by
  have h1 : IsClosed {p : Set ℕ × Set ℕ | p.1 ⊆ B} := by
    have : {p : Set ℕ × Set ℕ | p.1 ⊆ B} = ⋂ k ∈ Bᶜ, Prod.fst ⁻¹' {X | k ∉ X} := by
      ext p
      simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff, mem_preimage]
      exact ⟨fun h k hk hkp => hk (h hkp), fun h k hkp => by_contra fun hk => h k hk hkp⟩
    rw [this]
    exact isClosed_biInter fun k _ => (isClopen_mem k).compl.isClosed.preimage continuous_fst
  have h2 : ∀ j, IsClosed {p : Set ℕ × Set ℕ | n ≤ j → ∃ d ∈ cd.D n,
      pB d ∩ 𝒥.branch ft ⊆ Iio (a (2 * j + 2)) ∧
      trunc (a (2 * j + 1)) (quad d) = trunc (a (2 * j + 1)) (p.1, B, p.2, Φ B)} := by
    intro j
    refine isClosed_of_determined (a (2 * j + 1)) fun X Y X' Y' hX hY h hnj => ?_
    obtain ⟨d, hd, hdB, hdt⟩ := h hnj
    refine ⟨d, hd, hdB, ?_⟩
    rw [hdt]
    simp only [trunc, hX, hY]
  have : Zset ft Φ cd a B n = {p : Set ℕ × Set ℕ | p.1 ⊆ B} ∩ ⋂ j, {p : Set ℕ × Set ℕ |
      n ≤ j → ∃ d ∈ cd.D n, pB d ∩ 𝒥.branch ft ⊆ Iio (a (2 * j + 2)) ∧
      trunc (a (2 * j + 1)) (quad d) = trunc (a (2 * j + 1)) (p.1, B, p.2, Φ B)} := by
    ext p
    simp only [Zset, mem_inter_iff, mem_iInter, mem_ofPred_eq]
  rw [this]
  exact h1.inter (isClosed_iInter h2)

section Half

variable {a : ℕ → ℕ} (ha : StrictMono a) (haP : ∀ j, MPlus cd ft (a j) (a (j + 1)))
  {B : Set ℕ} (hB : B ⊆ 𝒥.branch ft)
  (hgap : ∀ j, ∀ p ∈ B, p < a (2 * j + 1) ∨ a (2 * j + 2) ≤ p)
include ha haP

/-- **Claim 2(a).** If the point `(X, B, ft, Φ X, Φ B)` lies in `C n`, then `(X, Φ X)` lies in the
guessing set. -/
lemma mem_Zset_of_mem {X : Set ℕ} (hX : X ⊆ B) {n : ℕ}
    (hx : mkPt Φ 𝒥 hB hX ∈ cd.C n) : (X, Φ X) ∈ Zset ft Φ cd a B n := by
  refine ⟨hX, fun j hj => ?_⟩
  have hn : n ≤ a (2 * j + 1) := hj.trans ((by omega : j ≤ 2 * j + 1).trans (ha.id_le _))
  obtain ⟨d, hd, hdB, hdt⟩ := (haP (2 * j + 1)).2 n hn _ hx rfl
  exact ⟨d, hd, hdB, hdt⟩

omit haP in
include hgap in
/-- **Claim 2(b).** If the point `(X, B, ft, Φ X, Φ B)` lies in `C n` and `(X, Y)` lies in the
guessing set, then `Φ B ∩ Y` and `Φ X ∩ Φ B` differ by a finite set. -/
lemma finite_symmDiff_of_mem (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) {X Y : Set ℕ} (hX : X ⊆ B)
    {n : ℕ} (hx : mkPt Φ 𝒥 hB hX ∈ cd.C n) (hXY : (X, Y) ∈ Zset ft Φ cd a B n) :
    (symmDiff (Φ B ∩ Y) (Φ X ∩ Φ B)).Finite := by
  have hbound : ∀ S : Finset ℕ, ↑S ⊆ symmDiff (Φ B ∩ Y) (Φ X ∩ Φ B) → S.card ≤ 2 * n := by
    intro S hS
    set M₀ := S.sup id + 1
    have hSM₀ : ∀ k ∈ S, k < M₀ := fun k hk => Nat.lt_succ_of_le (Finset.le_sup (f := id) hk)
    set j := n + M₀
    set M := a (2 * j + 1)
    have hM₀M : M₀ ≤ M := (by omega : M₀ ≤ 2 * j + 1).trans (ha.id_le _)
    obtain ⟨d, hd, hdB, hdt⟩ := hXY.2 j (by omega)
    obtain ⟨hC, hBd, hC', hB'⟩ := trunc_eq_iff.1 hdt
    simp only [quad] at hC hBd hC' hB'
    have hdC : d ∈ cd.C n := cd.D_sub n hd
    have hfree := cd.free n _ hx d hdC
    -- points of `B ∩ pB d` lie below `M`
    have hlow : ∀ k, k ∈ B → k ∈ pB d → k < M := by
      intro k hkB hkd
      have hk2 : k < a (2 * j + 2) := mem_Iio.1 (hdB ⟨hkd, hB hkB⟩)
      rcases hgap j k hkB with h | h
      · exact h
      · omega
    have heq : B ∩ pC d = X ∩ pB d := by
      ext k
      constructor
      · rintro ⟨hkB, hkC⟩
        have hkM := hlow k hkB (pC_subset_pB d hkC)
        exact ⟨(mem_iff_of_inter_eq hC (mem_Iio.2 hkM)).1 hkC, pC_subset_pB d hkC⟩
      · rintro ⟨hkX, hkd⟩
        have hkM := hlow k (hX hkX) hkd
        exact ⟨hX hkX, (mem_iff_of_inter_eq hC (mem_Iio.2 hkM)).2 hkX⟩
    by_contra hcard
    push Not at hcard
    refine hfree ⟨fun h => hft n d hd (h.symm.trans rfl), heq, S, hcard, fun k hk => ?_⟩
    have hkM : k ∈ Iio M := mem_Iio.2 ((hSM₀ k hk).trans_le hM₀M)
    have := hS hk
    change k ∈ symmDiff (Φ B ∩ pC' d) (Φ X ∩ pB' d)
    simp only [mem_symmDiff, mem_inter_iff] at this ⊢
    rw [mem_iff_of_inter_eq hC' hkM, mem_iff_of_inter_eq hB' hkM]
    exact this
  by_contra hinf
  obtain ⟨S, hS, hcard⟩ := Set.Infinite.exists_subset_card_eq hinf (2 * n + 1)
  have := hbound S hS
  omega

include hB hgap in
/-- Each independent piece supplies a Baire measurable selector on the half with gaps.
Correctness is required only on inputs whose point belongs to that piece. -/
theorem half_selectors (hΦ : LiftedHom Φ) (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) :
    ∃ Θ : ℕ → Set ℕ → Set ℕ,
      (∀ n, ∀ V : Set (Set ℕ), IsOpen V → BaireMeasurableSet {x : Cyl B ∅ ∅ | Θ n x.val ∈ V}) ∧
      ∀ X, ∀ hX : X ⊆ B, ∀ n, mkPt Φ 𝒥 hB hX ∈ cd.C n → Θ n X =* Φ X := by
  refine ⟨(fun n X => lex (Zset ft Φ cd a B n) X ∩ Φ B),
    (fun n V hV => ?_), fun X hX n hn => ?_⟩
  · refine baireMeasurableSet_preimage_of_mem (g := fun x : Cyl B ∅ ∅ =>
      lex (Zset ft Φ cd a B n) x.val ∩ Φ B) (fun k => ?_) hV
    exact (baireMeasurableSet_mem_lex (isClosed_Zset cd a B n)
      continuous_subtypeVal k).inter
      (baireMeasurableSet_const _)
  · have hZ := mem_Zset_of_mem cd ha haP hB hX hn
    have hlex := lex_mem (isClosed_Zset cd a B n) hZ
    have hfin := finite_symmDiff_of_mem cd ha hB hgap hft hX hn hlex
    have h1 : lex (Zset ft Φ cd a B n) X ∩ Φ B =* Φ X ∩ Φ B := by
      rw [inter_comm]
      exact hfin
    have h2 : Φ X =* Φ X ∩ Φ B := by
      have := hΦ.inter X B
      rwa [inter_eq_left.2 hX] at this
    exact h1.trans h2.symm

end Half
end Local

variable (cd : CoverData Φ 𝒥) {ft : ℕ → Bool}

section Half

variable {a : ℕ → ℕ} (ha : StrictMono a) (haP : ∀ j, MPlus cd.toFreeData ft (a j) (a (j + 1)))
  {B : Set ℕ} (hB : B ⊆ 𝒥.branch ft)
  (hgap : ∀ j, ∀ p ∈ B, p < a (2 * j + 1) ∨ a (2 * j + 2) ≤ p)
include ha haP

include hB hgap in
/-- **The half-lemma.** If `B ⊆ At` misses every interval `[a (2 j + 1), a (2 j + 2))` of a
strictly increasing sequence with the `m⁺` property, then `B ∈ Jsigma Φ` (given Step D(f)). -/
theorem half_mem_Jsigma (hΦ : LiftedHom Φ) (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft)
    (hDf : ∀ {A : Set ℕ} (Θ : ℕ → Set ℕ → Set ℕ),
      (∀ k, ∀ V : Set (Set ℕ), IsOpen V → BaireMeasurableSet {x : Cyl A ∅ ∅ | Θ k x.val ∈ V}) →
      (∀ B ⊆ A, ∃ k, Θ k B =* Φ B) → A ∈ Jsigma Φ) :
    B ∈ Jsigma Φ := by
  obtain ⟨Θ, hc, he⟩ := half_selectors cd.toFreeData ha haP hB hgap hΦ hft
  refine hDf Θ hc fun X hX => ?_
  obtain ⟨n, hn⟩ := cd.cover (mkPt Φ 𝒥 hB hX)
  exact ⟨n, he X hX n hn⟩

end Half

/-! ### Both halves -/

/-- Split the branch into alternate intervals. Each half avoids the odd intervals
of a shift of the original sequence. -/
theorem branch_mem_Jsigma_of_halves (hΦ : LiftedHom Φ) {m : ℕ → ℕ} (hm : StrictMono m)
    (h : ∀ t : ℕ, ∀ B ⊆ 𝒥.branch ft,
      (∀ j, ∀ p ∈ B, p < m (2 * j + 1 + t) ∨ m (2 * j + 2 + t) ≤ p) → B ∈ Jsigma Φ) :
    𝒥.branch ft ∈ Jsigma Φ := by
  set At := 𝒥.branch ft
  set B₀ := At ∩ ⋃ i, Ico (m (2 * i)) (m (2 * i + 1)) with hB₀_def
  have hB₀ : B₀ ∈ Jsigma Φ := by
    refine h 0 B₀ inter_subset_left fun j p hp => ?_
    obtain ⟨-, hp⟩ := hp
    obtain ⟨i, hi1, hi2⟩ := mem_iUnion.1 hp
    rcases le_or_gt i j with hij | hij
    · exact Or.inl (hi2.trans_le (hm.monotone (show 2 * i + 1 ≤ 2 * j + 1 by omega)))
    · exact Or.inr ((hm.monotone (show 2 * j + 2 ≤ 2 * i by omega)).trans hi1)
  have hB₁ : At \ B₀ ∈ Jsigma Φ := by
    refine h 1 _ sdiff_subset fun j p hp => ?_
    obtain ⟨hpA, hpB⟩ := hp
    by_contra h
    push Not at h
    refine hpB ⟨hpA, mem_iUnion.2 ⟨j + 1, ?_, ?_⟩⟩
    · rw [show 2 * (j + 1) = 2 * j + 1 + 1 by ring]
      exact h.1
    · rw [show 2 * (j + 1) + 1 = 2 * j + 2 + 1 by ring]
      exact h.2
  have := union_mem_Jsigma hΦ hB₀ hB₁
  rwa [union_sdiff_cancel inter_subset_left] at this

/-- **The branch `At` lies in `Jsigma Φ`** (given Step D(f)), for every `ft` that is not the
branch coordinate of a point of any `D n`. -/
theorem branch_mem_Jsigma_aux (hΦ : LiftedHom Φ)
    (hDf : ∀ {A : Set ℕ} (Θ : ℕ → Set ℕ → Set ℕ),
      (∀ k, ∀ V : Set (Set ℕ), IsOpen V → BaireMeasurableSet {x : Cyl A ∅ ∅ | Θ k x.val ∈ V}) →
      (∀ B ⊆ A, ∃ k, Θ k B =* Φ B) → A ∈ Jsigma Φ)
    (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) : 𝒥.branch ft ∈ Jsigma Φ := by
  set m := mseq cd.toFreeData ft with hm_def
  have hm : StrictMono m := strictMono_mseq cd.toFreeData hft
  have hmP : ∀ j, MPlus cd.toFreeData ft (m j) (m (j + 1)) := mseq_spec cd.toFreeData hft
  refine branch_mem_Jsigma_of_halves hΦ hm fun t B hB hgap => ?_
  exact half_mem_Jsigma (a := fun j => m (j + t)) cd (fun i j hij => hm (by omega))
    (fun j => by simpa only [Nat.add_right_comm j 1 t] using hmP (j + t)) hB hgap hΦ hft hDf

end Tree

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_002

-- Source: OcaTrivial/Add.lean
section _Consolidated_003

/-!
# Continuous liftings are completely additive: `Jcont Φ ⊆ Jca Φ`

For a lifted endomorphism `Φ` of `P(ℕ)/Fin`, every set `A` on whose power set `Φ` has a
continuous lifting also has a completely additive lifting with finite, pairwise disjoint values
vanishing off `A` (`Jcont_subset_Jca`).

The proof: a continuous lifting `F` on `P(A)` gives the continuous approximate homomorphism
`Ψ X = F (X ∩ A)`. Choose stabilising block data (`exists_blockData`) with input super-blocks
`[N j, N (j + 1))` and output cut points `K j`. For a parity `q`, freeze the patterns `P j` in
the super-blocks `j = 2i + 1 + q` and let `X` vary in the super-blocks `j = 2i + 2 + q`; the
resulting map is in block form (output block `[K (2i + 1 + q), K (2i + 3 + q))` depends only on
the input super-block `2i + 2 + q`), so the block lemma `exists_addMap_of_blocks` makes it
completely additive modulo finite sets, and intersecting with the image of the union of the
varying super-blocks gives a completely additive lifting of `Ψ` there (`BlockData.part`). The
two parities and a finite initial segment cover `ℕ`, giving `exists_addMap_of_continuous`; the
values are then cut down to `A` and made disjoint (`mem_Jca_of_addMap`).

B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between reduced products*,
arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with applications*, arXiv:2412.09716
(preprint), use this inclusion, quoting it from the literature (Veličković; Farah). The proof
given here is our own elementary argument, written without consulting those sources; it is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace BlockData

variable {Ψ : Set ℕ → Set ℕ} (D : BlockData Ψ)

/-- The input super-block `[N j, N (j + 1))`. -/
def SB (j : ℕ) : Set ℕ := Ico (D.N j) (D.N (j + 1))

/-- Each point lies in at most one super-block. -/
lemma mem_SB_unique {p j j' : ℕ} (h : p ∈ D.SB j) (h' : p ∈ D.SB j') : j = j' :=
  eq_of_mem_Ico_of_strictMono D.N_mono h h'

/-- Each pattern lies in its super-block. -/
lemma P_sub_SB (j : ℕ) : D.P j ⊆ D.SB j := (D.P_sub j).trans (D.W_sub j)

/-- The varying super-blocks for parity `q`: those of index `2i + 2 + q`. -/
def E (q : ℕ) : Set ℕ := ⋃ i, D.SB (2 * i + 2 + q)

/-- The frozen patterns for parity `q`: those of index `2i + 1 + q`. -/
def U (q : ℕ) : Set ℕ := ⋃ i, D.P (2 * i + 1 + q)

/-- `Ψ` with the input cut down to the varying super-blocks and the frozen patterns added. -/
def Θ (q : ℕ) (X : Set ℕ) : Set ℕ := Ψ ((X ∩ D.E q) ∪ D.U q)

/-- A point of the super-block `j` is varying for parity `q` iff `j = 2i + 2 + q`. -/
lemma mem_E_iff {q p j : ℕ} (hp : p ∈ D.SB j) : p ∈ D.E q ↔ ∃ i, j = 2 * i + 2 + q := by
  simp only [E, mem_iUnion]
  constructor
  · rintro ⟨i, hi⟩
    exact ⟨i, D.mem_SB_unique hp hi⟩
  · rintro ⟨i, rfl⟩
    exact ⟨i, hp⟩

/-- A point of the super-block `j` is frozen for parity `q` iff `j = 2i + 1 + q` and the point
lies in the pattern `P j`. -/
lemma mem_U_iff {q p j : ℕ} (hp : p ∈ D.SB j) :
    p ∈ D.U q ↔ (∃ i, j = 2 * i + 1 + q) ∧ p ∈ D.P j := by
  simp only [U, mem_iUnion]
  constructor
  · rintro ⟨i, hi⟩
    have := D.mem_SB_unique hp (D.P_sub_SB _ hi)
    subst this
    exact ⟨⟨i, rfl⟩, hi⟩
  · rintro ⟨⟨i, rfl⟩, h⟩
    exact ⟨i, h⟩

/-- Frozen patterns and varying super-blocks are disjoint. -/
lemma U_inter_E (q : ℕ) : D.U q ∩ D.E q = ∅ := by
  ext p
  simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  intro hU hE
  obtain ⟨i, hi⟩ := mem_iUnion.mp hU
  obtain ⟨i', hi'⟩ := (D.mem_E_iff (D.P_sub_SB _ hi)).mp hE
  omega

/-- `Θ q` preserves binary unions modulo finite sets. -/
lemma Θ_union (hΨ : ApproxHom Ψ) (q : ℕ) (X Y : Set ℕ) :
    D.Θ q (X ∪ Y) =* D.Θ q X ∪ D.Θ q Y := by
  have h : ((X ∪ Y) ∩ D.E q) ∪ D.U q = ((X ∩ D.E q) ∪ D.U q) ∪ ((Y ∩ D.E q) ∪ D.U q) := by
    ext p
    simp only [mem_union, mem_inter_iff]
    tauto
  simp only [Θ, h]
  exact hΨ.union _ _

/-- The output block `[K (2i + 1 + q), K (2i + 3 + q))` of `Θ q` depends only on the input
super-block `2i + 2 + q`. -/
lemma Θ_dep (q i : ℕ) (X : Set ℕ) :
    D.Θ q X ∩ Ico (D.K (2 * i + 1 + q)) (D.K (2 * i + 1 + q + 2)) =
      D.Θ q (X ∩ D.SB (2 * i + 2 + q)) ∩ Ico (D.K (2 * i + 1 + q)) (D.K (2 * i + 1 + q + 2)) := by
  have hpat : AgreeOn (D.W (2 * i + 1 + q)) ((X ∩ D.E q) ∪ D.U q) (D.P (2 * i + 1 + q)) := by
    intro p hp
    have hpSB : p ∈ D.SB (2 * i + 1 + q) := D.W_sub _ hp
    have hE : p ∉ D.E q := by
      rw [D.mem_E_iff hpSB]
      rintro ⟨i', hi'⟩
      omega
    rw [mem_union, mem_inter_iff, D.mem_U_iff hpSB]
    simp only [hE, and_false, false_or]
    exact ⟨fun h => h.2, fun h => ⟨⟨i, rfl⟩, h⟩⟩
  have hagree : AgreeOn (Ico (D.N (2 * i + 1 + q)) (D.N (2 * i + 1 + q + 3)))
      ((X ∩ D.E q) ∪ D.U q) (((X ∩ D.SB (2 * i + 2 + q)) ∩ D.E q) ∪ D.U q) := by
    intro p hp
    obtain ⟨j, hj⟩ := exists_mem_Ico_of_strictMono D.N_mono (p := p)
      ((D.N_mono.monotone (Nat.zero_le _)).trans hp.1)
    have hja : 2 * i + 1 + q < j + 1 := D.N_mono.lt_iff_lt.mp (lt_of_le_of_lt hp.1 hj.2)
    have hj3 : j < 2 * i + 1 + q + 3 := D.N_mono.lt_iff_lt.mp (lt_of_le_of_lt hj.1 hp.2)
    simp only [mem_union, mem_inter_iff]
    constructor
    · rintro (⟨hX, hE⟩ | hU)
      · refine Or.inl ⟨⟨hX, ?_⟩, hE⟩
        obtain ⟨i', hi'⟩ := (D.mem_E_iff (q := q) hj).mp hE
        have : j = 2 * i + 2 + q := by omega
        exact this ▸ hj
      · exact Or.inr hU
    · rintro (⟨⟨hX, -⟩, hE⟩ | hU)
      · exact Or.inl ⟨hX, hE⟩
      · exact Or.inr hU
  have h := D.agreeOn_window hpat hagree
  ext p
  simp only [mem_inter_iff]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨(h p h2).1 h1, h2⟩
  · rintro ⟨h1, h2⟩
    exact ⟨(h p h2).2 h1, h2⟩

/-- For each parity `q`, `X ↦ Ψ (X ∩ E q)` has a completely additive lifting with finite
values. -/
theorem part (hΨ : ApproxHom Ψ) (q : ℕ) :
    ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ ∀ X, Ψ (X ∩ D.E q) =* addMap g X := by
  obtain ⟨g, hgfin, -, hgΘ⟩ := exists_addMap_of_blocks (D.Θ_union hΨ q)
    (B := fun i => D.SB (2 * i + 2 + q))
    (O := fun i => Ico (D.K (2 * i + 1 + q)) (D.K (2 * i + 1 + q + 2)))
    (fun i => finite_Ico _ _) (fun i => finite_Ico _ _)
    (fun i i' hii' => disjoint_left.mpr fun p hp hp' => hii' (by
      have := D.mem_SB_unique hp hp'
      omega))
    (fun i i' hii' => disjoint_left.mpr fun p hp hp' => by
      rcases lt_or_gt_of_ne hii' with hlt | hlt
      · have := D.K_mono.monotone (show 2 * i + 1 + q + 2 ≤ 2 * i' + 1 + q by omega)
        exact absurd (lt_of_lt_of_le hp.2 this) (not_lt.mpr hp'.1)
      · have := D.K_mono.monotone (show 2 * i' + 1 + q + 2 ≤ 2 * i + 1 + q by omega)
        exact absurd (lt_of_lt_of_le hp'.2 this) (not_lt.mpr hp.1))
    (M := D.K (1 + q))
    (fun p hp => by
      obtain ⟨j, hj⟩ := exists_mem_Ico_of_strictMono D.K_mono (p := p)
        ((D.K_mono.monotone (Nat.zero_le _)).trans hp)
      have hjq : 1 + q < j + 1 := D.K_mono.lt_iff_lt.mp (lt_of_le_of_lt hp hj.2)
      refine ⟨(j - (1 + q)) / 2, ?_, ?_⟩
      · exact (D.K_mono.monotone (by omega)).trans hj.1
      · exact lt_of_lt_of_le hj.2 (D.K_mono.monotone (by omega)))
    (fun i X => D.Θ_dep q i X)
  refine ⟨fun m => g m ∩ Ψ (D.E q), fun m => (hgfin m).subset inter_subset_left, fun X => ?_⟩
  have h1 : Ψ (X ∩ D.E q) = Ψ (((X ∩ D.E q) ∪ D.U q) ∩ D.E q) := by
    rw [union_inter_distrib_right, inter_assoc, inter_self, U_inter_E, union_empty]
  have h2 : Ψ (((X ∩ D.E q) ∪ D.U q) ∩ D.E q) =* (D.Θ q ∅ ∪ addMap g X) ∩ Ψ (D.E q) :=
    (hΨ.inter _ _).trans ((hgΘ X).inter (AlmostEq.refl _))
  have h3 : (D.Θ q ∅ ∪ addMap g X) ∩ Ψ (D.E q) =
      (Ψ (D.U q) ∩ Ψ (D.E q)) ∪ addMap (fun m => g m ∩ Ψ (D.E q)) X := by
    have hΘ : D.Θ q ∅ = Ψ (D.U q) := by simp only [Θ, empty_subset, inf_of_le_left, sup_of_le_right]
    rw [hΘ, union_inter_distrib_right]
    congr 1
    ext p
    simp only [addMap, mem_inter_iff, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨⟨m, hm, hp⟩, hpE⟩
      exact ⟨m, hm, hp, hpE⟩
    · rintro ⟨m, hm, hp, hpE⟩
      exact ⟨⟨m, hm, hp⟩, hpE⟩
  have h4 : Ψ (D.U q) ∩ Ψ (D.E q) =* ∅ := by
    have := (hΨ.inter (D.U q) (D.E q)).symm
    rw [U_inter_E] at this
    exact this.trans (AlmostEq.of_finite (hΨ.finite ∅ finite_empty) finite_empty)
  rw [h1]
  refine h2.trans ?_
  rw [h3]
  simpa only [empty_subset,
      sup_of_le_right] using h4.union (AlmostEq.refl (addMap (fun m => g m ∩ Ψ (D.E q)) X))

/-- The two parities together with the initial segment below `N 2` cover `ℕ`. -/
lemma split (X : Set ℕ) : X = ((X ∩ D.E 0) ∪ (X ∩ D.E 1)) ∪ (X ∩ Iio (D.N 2)) := by
  ext p
  constructor
  · intro hp
    by_cases hpN : p < D.N 2
    · exact Or.inr ⟨hp, hpN⟩
    · obtain ⟨j, hj⟩ := exists_mem_Ico_of_strictMono D.N_mono (p := p)
        ((D.N_mono.monotone (Nat.zero_le _)).trans (not_lt.mp hpN))
      have h2j : 2 < j + 1 := D.N_mono.lt_iff_lt.mp (lt_of_le_of_lt (not_lt.mp hpN) hj.2)
      refine Or.inl ?_
      rcases Nat.even_or_odd j with ⟨r, hr⟩ | ⟨r, hr⟩
      · exact Or.inl ⟨hp, (D.mem_E_iff hj).mpr ⟨r - 1, by omega⟩⟩
      · exact Or.inr ⟨hp, (D.mem_E_iff hj).mpr ⟨r - 1, by omega⟩⟩
  · rintro ((⟨h, -⟩ | ⟨h, -⟩) | ⟨h, -⟩) <;> exact h

end BlockData

/-- A continuous approximate homomorphism `Ψ : Set ℕ → Set ℕ` agrees modulo finite sets with a
completely additive map with finite values. -/
theorem exists_addMap_of_continuous {Ψ : Set ℕ → Set ℕ} (hc : Continuous Ψ)
    (hΨ : ApproxHom Ψ) : ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ ∀ X, addMap g X =* Ψ X := by
  obtain ⟨D⟩ := exists_blockData hc hΨ
  obtain ⟨g₀, hg₀, h₀⟩ := D.part hΨ 0
  obtain ⟨g₁, hg₁, h₁⟩ := D.part hΨ 1
  refine ⟨fun m => g₀ m ∪ g₁ m, fun m => (hg₀ m).union (hg₁ m), fun X => ?_⟩
  have hadd : addMap (fun m => g₀ m ∪ g₁ m) X = addMap g₀ X ∪ addMap g₁ X := by
    ext p
    simp only [addMap, mem_union, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨m, hm, hp | hp⟩
      · exact Or.inl ⟨m, hm, hp⟩
      · exact Or.inr ⟨m, hm, hp⟩
    · rintro (⟨m, hm, hp⟩ | ⟨m, hm, hp⟩)
      · exact ⟨m, hm, Or.inl hp⟩
      · exact ⟨m, hm, Or.inr hp⟩
  rw [hadd]
  have h := ((h₀ X).symm.union (h₁ X).symm).trans ((hΨ.union _ _).symm.trans
    (hΨ.union_finite ((X ∩ D.E 0) ∪ (X ∩ D.E 1)) (w := X ∩ Iio (D.N 2))
      ((finite_Iio (D.N 2)).subset inter_subset_right)).symm)
  rwa [← D.split X] at h

/-- **Continuous liftings are completely additive.** For a lifted endomorphism `Φ` of
`P(ℕ)/Fin`, every set on whose power set `Φ` has a continuous lifting has a completely additive
lifting with finite, pairwise disjoint values vanishing off the set. -/
theorem Jcont_subset_Jca {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) : Jcont Φ ⊆ Jca Φ := by
  rintro A ⟨F, hFc, hF⟩
  obtain ⟨g, hg, hgΨ⟩ := exists_addMap_of_continuous (Ψ := fun X => F (X ∩ A))
    (hFc.comp (continuous_inter_const A)) (ApproxHom.restrict hΦ hF)
  refine mem_Jca_of_addMap hΦ hg fun B hB => (hgΨ B).trans ?_
  have hBA : B ∩ A = B := inter_eq_left.mpr hB
  simpa only [hBA] using hF B hB

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_003

-- Source: OcaTrivial/UnionH2.lean
section _Consolidated_004

/-!
# From σ-continuous to continuous liftings, part 2: one step of the recursion

Fix a lifted endomorphism `Φ` of `P(ℕ)/Fin`, pairwise disjoint sets `A n` none of which carries
a continuous lifting of `Φ`, and continuous functions `F n : P(ℕ) → P(ℕ)`. This file proves the
step of the recursion of B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between
reduced products*, arXiv:2307.06731 (preprint), Appendix A (proof of Proposition A.2), which
builds `a n ⊆ A n` such that no `F n` lifts `Φ` at `⋃ n, a n`.

* `UnionH.exists_good_point`: if `R` is relatively comeagre in a piece of `P(A' ∪ C')` (with `A'`,
  `C'` disjoint and `A' ∉ Jcont Φ`) and `G` is continuous, some `a` in the `A'`-trace of the piece
  has a non-meagre set of `z` in the `C'`-trace with `a ∪ z ∈ R` and `G (a ∪ z) ≠* Φ a`. This
  combines the light Kuratowski–Ulam theorem with Lemma A.3′ (`UnionH.mem_Jcont_of_sections`).
* `UnionH.Inv` is the state after `n` steps: the union `p` of the chosen `a j` (`j < n`), and a
  nonempty piece `Cyl (Hi A n) d t` of `P(⋃ j ≥ n, A j)` in which the continuations `b` with
  `F j (p ∪ b) ∩ Φ (A j) ≠* Φ (p ∩ A j)` for all `j < n` are relatively comeagre, and every
  member `b` of which already satisfies the first `n` of the open conditions making up these
  `G_δ` requirements.
* `UnionH.step`: each state extends to a state at stage `n + 1` whose set of completions
  `p ∪ b` is contained in the previous one.

The explicit bookkeeping (the state `Inv`, the shrinking of the piece around a good point so that
finitely many open conditions are forced, and the nesting of the sets of completions) is our own
arrangement of the limit argument of De Bondt–Farah–Vignati; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace UnionH

/-! ### The generic step -/

/-- **Choice of the next piece.** Let `A'`, `C'` be disjoint with `A' ∉ Jcont Φ`, let `R` be
relatively comeagre in the piece `Cyl (A' ∪ C') d t` (`d` finite), and let `G` be continuous.
Then some `a` in the trace `Cyl A' d (t ∩ A')` has a non-meagre set of `z` in the trace
`Cyl C' d (t ∩ C')` with `a ∪ z ∈ R` and `G (a ∪ z) ≠* Φ a`. -/
theorem exists_good_point {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A' C' d t : Set ℕ}
    (hdisj : Disjoint A' C') (hA' : A' ∉ Jcont Φ) (hd : d.Finite) (ht : t ∩ d ⊆ A' ∪ C')
    {R : Set (Set ℕ)} (hR : RelComeager (Cyl (A' ∪ C') d t) R) {G : Set ℕ → Set ℕ}
    (hG : Continuous G) :
    ∃ a ∈ Cyl A' d (t ∩ A'),
      ¬ RelMeagre (Cyl C' d (t ∩ C')) {z | a ∪ z ∈ R ∧ ¬ G (a ∪ z) =* Φ a} := by
  have hQ : unionHomeo hdisj ht ⁻¹' {w | w.val ∈ R} ∈
      residual (Cyl A' d (t ∩ A') × Cyl C' d (t ∩ C')) :=
    preimage_mem_residual_homeomorph _ hR
  have hT := residual_sections_of_mem_residual hQ
  have : Nonempty (Cyl C' d (t ∩ C')) :=
    ⟨⟨_, inter_mem_Cyl (A := C') (d := d) (t := t ∩ C')
      fun _ h => (h : _ ∈ (t ∩ C') ∩ d).1.2⟩⟩
  have hnot : ¬ RelComeager (Cyl A' d (t ∩ A'))
      {a | {z : Cyl C' d (t ∩ C') | G (a ∪ z.val) =* Φ a} ∈ residual (Cyl C' d (t ∩ C'))} :=
    fun h => hA' (mem_Jcont_of_sections hΦ hd (fun _ h' => (h' : _ ∈ (t ∩ A') ∩ d).1.2)
      (H := fun q : Set ℕ × Cyl C' d (t ∩ C') => G (q.1 ∪ q.2.val))
      (hG.comp (continuous_union.comp
        (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)))) h)
  obtain ⟨x, hxT, hxT'⟩ : ∃ x : Cyl A' d (t ∩ A'),
      {z : Cyl C' d (t ∩ C') | (x, z) ∈ unionHomeo hdisj ht ⁻¹' {w | w.val ∈ R}} ∈
        residual (Cyl C' d (t ∩ C')) ∧
      ¬ {z : Cyl C' d (t ∩ C') | G (x.val ∪ z.val) =* Φ x.val} ∈
        residual (Cyl C' d (t ∩ C')) := by
    by_contra! h
    exact hnot (mem_of_superset hT h)
  refine ⟨x.val, x.property, fun hM => hxT' ?_⟩
  filter_upwards [hM, hxT] with z hz1 hz2
  by_contra hne
  exact hz1 ⟨hz2, hne⟩

/-! ### The state of the recursion -/

section Recursion

variable (Φ : Set ℕ → Set ℕ) (A : ℕ → Set ℕ) (F : ℕ → Set ℕ → Set ℕ)

/-- The union of the pieces `A j` with `j < n`. -/
def Lo (n : ℕ) : Set ℕ := {m | ∃ j < n, m ∈ A j}

/-- The union of the pieces `A j` with `n ≤ j`. -/
def Hi (n : ℕ) : Set ℕ := {m | ∃ j, n ≤ j ∧ m ∈ A j}

/-- The requirement at index `j`: `F j y ∩ Φ (A j)` is not almost equal to `c`. -/
def NotAE (j : ℕ) (c : Set ℕ) : Set (Set ℕ) := {y | ¬ F j y ∩ Φ (A j) =* c}

/-- The open approximations of `NotAE`: `F j y ∩ Φ (A j)` and `c` differ beyond `k`. -/
def Oset (j : ℕ) (c : Set ℕ) (k : ℕ) : Set (Set ℕ) :=
  {y | ∃ m, k ≤ m ∧ m ∈ symmDiff (F j y ∩ Φ (A j)) c}

/-- The good continuations at stage `n` of the partial choice `p`. -/
def Rset (n : ℕ) (p : Set ℕ) : Set (Set ℕ) :=
  {b | ∀ j < n, p ∪ b ∈ NotAE Φ A F j (Φ (p ∩ A j))}

/-- The completions `p ∪ b` of a partial choice `p` by members `b` of the piece. -/
def Lset (n : ℕ) (p d t : Set ℕ) : Set (Set ℕ) := (fun b => p ∪ b) '' Cyl (Hi A n) d t

/-- The state of the recursion after `n` steps: the partial choice `p ⊆ ⋃ j < n, A j` and a
nonempty piece `Cyl (Hi A n) d t` with finite window, in which the good continuations are
relatively comeagre and every member satisfies the first `n` open conditions. -/
structure Inv (n : ℕ) (p d t : Set ℕ) : Prop where
  sub : p ⊆ Lo A n
  fin : d.Finite
  nonempty : t ∩ d ⊆ Hi A n
  comeager : RelComeager (Cyl (Hi A n) d t) (Rset Φ A F n p)
  forced : ∀ b ∈ Cyl (Hi A n) d t, ∀ j < n, ∀ k < n, p ∪ b ∈ Oset Φ A F j (Φ (p ∩ A j)) k

variable {Φ A F}

/-- The pieces from `n` on are the piece `A n` and the pieces from `n + 1` on. -/
lemma Hi_succ (n : ℕ) : Hi A n = A n ∪ Hi A (n + 1) := by
  ext m
  constructor
  · rintro ⟨j, hj, hm⟩
    rcases hj.eq_or_lt with rfl | hj
    · exact Or.inl hm
    · exact Or.inr ⟨j, hj, hm⟩
  · rintro (hm | ⟨j, hj, hm⟩)
    · exact ⟨n, le_rfl, hm⟩
    · exact ⟨j, by omega, hm⟩

/-- Distinct pieces of a pairwise disjoint family share no point. -/
lemma disjoint_of_ne (hdisj : Pairwise (Disjoint on A)) {i j : ℕ} (hij : i ≠ j) {m : ℕ}
    (hi : m ∈ A i) (hj : m ∈ A j) : False :=
  Set.disjoint_left.1 (hdisj hij) hi hj

/-- The piece `A n` is disjoint from the pieces from `n + 1` on. -/
lemma disjoint_A_Hi (hdisj : Pairwise (Disjoint on A)) (n : ℕ) : Disjoint (A n) (Hi A (n + 1)) :=
  Set.disjoint_left.2 fun _ hm ⟨_, hj, hm'⟩ => disjoint_of_ne hdisj (by omega) hm hm'

/-- A subset of the pieces from `n` on misses every piece `A j` with `j < n`. -/
lemma Hi_inter_A {n j : ℕ} (hdisj : Pairwise (Disjoint on A)) (hj : j < n) {b : Set ℕ}
    (hb : b ⊆ Hi A n) : b ∩ A j = ∅ := by
  ext m
  simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  intro hmb hmj
  obtain ⟨i, hi, hmi⟩ := hb hmb
  exact disjoint_of_ne hdisj (by omega) hmi hmj

/-- A subset of the pieces before `n` misses the piece `A n`. -/
lemma Lo_inter_A {n : ℕ} (hdisj : Pairwise (Disjoint on A)) {p : Set ℕ} (hp : p ⊆ Lo A n) :
    p ∩ A n = ∅ := by
  ext m
  simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  intro hmp hmn
  obtain ⟨i, hi, hmi⟩ := hp hmp
  exact disjoint_of_ne hdisj (by omega) hmi hmn

/-- Each requirement `NotAE` implies each of its open approximations. -/
lemma notAE_subset_oset (j : ℕ) (c : Set ℕ) (k : ℕ) : NotAE Φ A F j c ⊆ Oset Φ A F j c k :=
  fun _ hy => not_almostEq_iff.1 hy k

/-- The approximations `Oset` are open when the `F j` are continuous. -/
lemma isOpen_oset (hF : ∀ k, Continuous (F k)) (j : ℕ) (c : Set ℕ) (k : ℕ) :
    IsOpen (Oset Φ A F j c k) :=
  isOpen_disagree_beyond ((continuous_inter_const _).comp (hF j)) c k

/-- Adding a fixed set is continuous. -/
lemma continuous_union_left (p : Set ℕ) : Continuous fun y : Set ℕ => p ∪ y :=
  continuous_union.comp (continuous_const.prodMk continuous_id)

/-- The initial state. -/
lemma inv_zero : Inv Φ A F 0 ∅ ∅ ∅ where
  sub := empty_subset _
  fin := finite_empty
  nonempty := by simp only [Std.le_refl, inf_of_le_left, empty_subset]
  comeager := univ_mem' fun _ j hj => absurd hj (Nat.not_lt_zero j)
  forced _ _ j hj := absurd hj (Nat.not_lt_zero j)

/-- **One step of the recursion.** If `A n ∉ Jcont Φ`, every state at stage `n` extends to a
state at stage `n + 1` whose completions are among the completions of the old one. -/
theorem step (hΦ : LiftedHom Φ) (hdisj : Pairwise (Disjoint on A))
    (hF : ∀ k, Continuous (F k)) {n : ℕ} (hbad : A n ∉ Jcont Φ) {p d t : Set ℕ}
    (h : Inv Φ A F n p d t) :
    ∃ p' d' t', Inv Φ A F (n + 1) p' d' t' ∧ Lset A (n + 1) p' d' t' ⊆ Lset A n p d t := by
  have hsplit := Hi_succ (A := A) n
  have ht : t ∩ d ⊆ A n ∪ Hi A (n + 1) := hsplit ▸ h.nonempty
  have hR : RelComeager (Cyl (A n ∪ Hi A (n + 1)) d t) (Rset Φ A F n p) :=
    hsplit ▸ h.comeager
  obtain ⟨a, ha, hM⟩ := exists_good_point hΦ (disjoint_A_Hi hdisj n) hbad h.fin ht hR
    (G := fun y => F n (p ∪ y) ∩ Φ (A n))
    ((continuous_inter_const _).comp ((hF n).comp (continuous_union_left p)))
  have haA : a ⊆ A n := ha.1
  have hpa_lt : ∀ j < n, (p ∪ a) ∩ A j = p ∩ A j := by
    intro j hj
    rw [union_inter_distrib_right, Hi_inter_A (n := j + 1) hdisj (Nat.lt_succ_self j)
      (fun m hm => ⟨n, by omega, haA hm⟩), union_empty]
  have hpa_n : (p ∪ a) ∩ A n = a := by
    rw [union_inter_distrib_right, Lo_inter_A hdisj h.sub, empty_union, inter_eq_left.2 haA]
  have hsubR : {z | a ∪ z ∈ Rset Φ A F n p ∧ ¬ (fun y => F n (p ∪ y) ∩ Φ (A n)) (a ∪ z) =* Φ a} ⊆
      Rset Φ A F (n + 1) (p ∪ a) := by
    rintro z ⟨hz1, hz2⟩ j hj
    rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
    · rw [hpa_lt j hj, union_assoc]
      exact hz1 j hj
    · rw [hpa_n]
      change ¬ F j (p ∪ a ∪ z) ∩ Φ (A j) =* Φ a
      rwa [union_assoc]
  have hnm : ¬ RelMeagre (Cyl (Hi A (n + 1)) d (t ∩ Hi A (n + 1))) (Rset Φ A F (n + 1) (p ∪ a)) :=
    fun h' => hM (h'.mono fun z hz => hsubR hz)
  have hBM : BaireMeasurableSet
      {z : Cyl (Hi A (n + 1)) d (t ∩ Hi A (n + 1)) | z.val ∈ Rset Φ A F (n + 1) (p ∪ a)} := by
    have : {z : Cyl (Hi A (n + 1)) d (t ∩ Hi A (n + 1)) | z.val ∈ Rset Φ A F (n + 1) (p ∪ a)} =
        ⋂ j ∈ Iio (n + 1), {z : Cyl (Hi A (n + 1)) d (t ∩ Hi A (n + 1)) |
          F j (p ∪ a ∪ z.val) ∩ Φ (A j) =* Φ ((p ∪ a) ∩ A j)}ᶜ := by
      ext z
      simp only [Rset, Order.lt_add_one_iff, NotAE, mem_ofPred_eq, mem_Iio, mem_iInter,
          mem_compl_iff]
    rw [this]
    refine BaireMeasurableSet.biInter (to_countable _) fun j _ => BaireMeasurableSet.compl ?_
    exact baireMeasurableSet_almostEq ((continuous_inter_const _).comp ((hF j).comp
      ((continuous_union_left _).comp continuous_subtypeVal))) continuous_const
  obtain ⟨d1, t1, -, hd1, hsub1, hne1, hR1⟩ := exists_relComeager_subCyl h.fin hBM hnm
  obtain ⟨b, hb1, hbR⟩ := exists_mem_of_relComeager hne1 hR1
  set O : Set (Set ℕ) := ⋂ j ∈ Iio (n + 1), ⋂ k ∈ Iio (n + 1),
    (fun y => p ∪ a ∪ y) ⁻¹' Oset Φ A F j (Φ ((p ∪ a) ∩ A j)) k with hOdef
  have hO : IsOpen O := (finite_Iio _).isOpen_biInter fun j _ =>
    (finite_Iio _).isOpen_biInter fun k _ =>
      (isOpen_oset hF j _ k).preimage (continuous_union_left _)
  have hbO : b ∈ O := by
    simp only [hOdef, mem_iInter₂, mem_preimage, mem_Iio]
    exact fun j hj k _ => notAE_subset_oset j _ k (hbR j hj)
  obtain ⟨m, hm⟩ := exists_cyl_subset hO hbO
  have hsub2 : Cyl (Hi A (n + 1)) (d1 ∪ Iio m) b ⊆ Cyl (Hi A (n + 1)) d1 t1 := by
    rintro X ⟨hXC, hX⟩
    refine ⟨hXC, ?_⟩
    rw [← hb1.2]
    ext k
    have := Set.ext_iff.1 hX k
    simp only [mem_inter_iff, mem_union] at this ⊢
    tauto
  have hcyl : ∀ z ∈ Cyl (Hi A (n + 1)) (d1 ∪ Iio m) b, z ∈ cyl (Iio m) b := by
    rintro z ⟨-, hz⟩
    refine mem_cyl_iff.2 fun k hk => ?_
    have := Set.ext_iff.1 hz k
    simp only [mem_inter_iff, mem_union] at this
    tauto
  refine ⟨p ∪ a, d1 ∪ Iio m, b, ⟨?_, hd1.union (finite_Iio m), ?_, ?_, ?_⟩, ?_⟩
  · refine union_subset (h.sub.trans fun x ⟨j, hj, hx⟩ => ⟨j, by omega, hx⟩) ?_
    exact fun x hx => ⟨n, Nat.lt_succ_self n, haA hx⟩
  · exact inter_subset_left.trans hb1.1
  · exact relComeager_of_subset (hd1.union (finite_Iio m)) hsub2 hR1
  · intro z hz j hj k hk
    have := hm (hcyl z hz)
    simp only [hOdef, mem_iInter₂, mem_preimage, mem_Iio] at this
    exact this j hj k hk
  · rintro _ ⟨z, hz, rfl⟩
    refine ⟨a ∪ z, ?_, by simp only [union_assoc]⟩
    have := union_mem_Cyl ht ha (hsub1 (hsub2 hz))
    rwa [← hsplit] at this

end Recursion

end UnionH

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_004

-- Source: OcaTrivial/Tree.lean
section _Consolidated_005

/-!
# Under `OCA#`, all but countably many branches of a perfect tree-like family lie in `Jsigma`

For a lifted endomorphism `Φ` of `P(ℕ)/Fin` and a perfect tree-like almost disjoint family `𝒥`,
`OCA#` implies that the branches `𝒥.branch f` lying outside `Jsigma Φ` come from only countably
many sequences `f` (`tree_branch_mem_Jsigma`).

Proof: `OCA#` applied to the colourings `K0` on the space `XJ` (`TreeBasic`) gives a cover by
`K0`-free pieces with countable dense subsets; every `f` that is not the branch coordinate of one
of the countably many dense points has its branch in `Jsigma Φ` (`TreeHalf`), using the
stabilization result of Step D(f) (`mem_Jsigma_of_baireMeasurable`).

This is Lemma 3.4 of I. Farah, *Biba's trick, with applications*, arXiv:2412.09716 (preprint)
(Veličković's argument), for the ideal of finite sets, as used in B. De Bondt, I. Farah,
A. Vignati, *Trivial isomorphisms between reduced products*, arXiv:2307.06731 (preprint).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-- **Step G** (Biba's Lemma 3.4 for the ideal of finite sets). Under `OCA#`, for a lifted
endomorphism `Φ` and a perfect tree-like family `𝒥`, only countably many branches of `𝒥` lie
outside `Jsigma Φ`. -/
theorem tree_branch_mem_Jsigma {Φ : Set ℕ → Set ℕ} (hO : OCASharp) (hΦ : LiftedHom Φ)
    (𝒥 : PerfectTL) : {f : ℕ → Bool | 𝒥.branch f ∉ Jsigma Φ}.Countable := by
  obtain ⟨cd⟩ := Tree.nonempty_coverData hO hΦ 𝒥
  refine (countable_iUnion fun n => (cd.D_countable n).image Tree.pF).mono fun f hf => ?_
  by_contra hnot
  refine hf (Tree.branch_mem_Jsigma_aux cd hΦ
    (fun Θ hΘ hcov => mem_Jsigma_of_baireMeasurable hΦ Θ hΘ hcov) fun n d hd hdf => hnot ?_)
  exact mem_iUnion.2 ⟨n, d, hd, hdf⟩

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_005

-- Source: OcaTrivial/StepI.lean
section _Consolidated_006

/-!
# `Jcont` meets every perfect tree-like family and is not meagre

This file proves Proposition 4.3 of B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms
between reduced products*, arXiv:2307.06731 (preprint), in the form needed for automorphisms of
`P(ℕ)/Fin`: given the conclusion of the tree lemma (all but countably many branches of a perfect
tree-like family lie in `Jsigma Φ`; Farah, arXiv:2412.09716, Lemma 3.4, after Veličković) and
the partition lemma (DFV Proposition A.2, continuous version), the ideal `Jcont Φ` contains a
branch of every perfect tree-like family. The odd-digit grouping follows Lemma 1.11 of
arXiv:2412.09716. The deduction that `Jcont Φ` is not meagre, by building a perfect tree-like
family out of the blocks witnessing meagreness, follows the same sources; the way the family is
indexed is our own. Nothing here is claimed as new.

The tree and partition lemmas enter as the hypotheses `TreeProp Φ` and `PartitionProp Φ`; they
are discharged in the final assembly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace StepI

variable {Φ : Set ℕ → Set ℕ}

/-- Equal prefixes have equal lengths and agreeing entries. -/
lemma pref_inj {f g : ℕ → Bool} {a b : ℕ} (h : pref f a = pref g b) :
    a = b ∧ ∀ i < a, f i = g i := by
  have hab : a = b := by simpa only [length_pref] using congrArg List.length h
  subst hab
  exact ⟨rfl, fun i hi => by
    have := congrArg (fun l => l[i]?) h
    simpa [pref, hi] using this⟩

/-- Two distinct branches of a perfect tree-like family meet in a finite set. -/
lemma branch_inter_finite (𝒥 : PerfectTL) {f g : ℕ → Bool} (hfg : f ≠ g) :
    (𝒥.branch f ∩ 𝒥.branch g).Finite := by
  obtain ⟨d, hd⟩ : ∃ d, f d ≠ g d := by
    by_contra h; push Not at h; exact hfg (funext h)
  refine (Set.finite_le_nat d |>.biUnion fun a _ => 𝒥.finite (pref f a)).subset ?_
  rintro x ⟨hx1, hx2⟩
  simp only [PerfectTL.branch, mem_iUnion] at hx1 hx2
  obtain ⟨a, ha⟩ := hx1
  obtain ⟨b, hb⟩ := hx2
  have he : pref f a = pref g b := by
    by_contra hne
    exact Set.disjoint_left.mp (𝒥.disjoint hne) ha hb
  obtain ⟨-, hagree⟩ := pref_inj he
  have : a ≤ d := by
    by_contra hlt; exact hd (hagree d (by omega))
  exact mem_biUnion (show a ∈ {i | i ≤ d} from this) ha

/-- `Jcont Φ` is hereditary. -/
lemma jcont_hered {A B : Set ℕ} (hA : A ∈ Jcont Φ) (hB : B ⊆ A) : B ∈ Jcont Φ := by
  obtain ⟨F, hF, hl⟩ := hA
  exact ⟨F, hF, fun C hC => hl C (hC.trans hB)⟩

/-- `Jsigma Φ` is hereditary. -/
lemma jsigma_hered {A B : Set ℕ} (hA : A ∈ Jsigma Φ) (hB : B ⊆ A) : B ∈ Jsigma Φ := by
  obtain ⟨F, hF, hl⟩ := hA
  exact ⟨F, hF, fun C hC => hl C (hC.trans hB)⟩

/-- `Jcont` is closed under adding a finite set. -/
lemma jcont_union_finite (hΦ : LiftedHom Φ) {A E : Set ℕ} (hA : A ∈ Jcont Φ) (hE : E.Finite) :
    A ∪ E ∈ Jcont Φ := by
  obtain ⟨F, hF, hl⟩ := hA
  refine ⟨fun X => F (X ∩ A), hF.comp (continuous_inter_const A), fun B hB => ?_⟩
  have h1 : F (B ∩ A) =* Φ (B ∩ A) := hl _ inter_subset_right
  have hfin : (Φ (B \ A)).Finite := hΦ.finite _ (hE.subset fun x hx => (hB hx.1).resolve_left hx.2)
  have h2 : Φ B =* Φ (B ∩ A) ∪ Φ (B \ A) := by
    have := hΦ.union (B ∩ A) (B \ A); rwa [inter_union_sdiff] at this
  have h3 : Φ (B ∩ A) ∪ Φ (B \ A) =* Φ (B ∩ A) :=
    hfin.subset fun n hn => by
      simp only [symmDiff_def, mem_union, Set.mem_sdiff] at hn; tauto
  exact h1.trans (h2.trans h3).symm

/-- The odd digits of a binary sequence. -/
def oddD (g : ℕ → Bool) : ℕ → Bool := fun j => g (2 * j + 1)

/-- The strings `t` that contribute to the node `s` of the odd-digit family. -/
def oddT (s : List Bool) : Set (List Bool) :=
  {t | t.length ≤ 2 * s.length + 1 ∧ ∃ g m, 2 * s.length ≤ m ∧ t = pref g m ∧
    pref (oddD g) s.length = s}

/-- Sequences agreeing below `n` have the same prefix of length `n`. -/
lemma pref_eq_of_agree {f g : ℕ → Bool} {n : ℕ} (h : ∀ i < n, f i = g i) :
    pref f n = pref g n := by
  simp only [pref, List.ofFn_inj]
  funext i; exact h i i.isLt

/-- Biba's Lemma 1.11: grouping a perfect tree-like family by odd digits. -/
def oddFamily (𝒥 : PerfectTL) : PerfectTL where
  J s := ⋃ t ∈ oddT s, 𝒥.J t
  finite s := ((List.finite_length_le (α := Bool) (2 * s.length + 1)).subset
    fun t (ht : t ∈ oddT s) => ht.1).biUnion fun t _ => 𝒥.finite t
  disjoint := by
    intro s s' hss'
    refine Set.disjoint_left.mpr fun x hx hx' => hss' ?_
    simp only [mem_iUnion, exists_prop] at hx hx'
    obtain ⟨t, ⟨hl, g, m, hm, rfl, hs⟩, hxt⟩ := hx
    obtain ⟨t', ⟨hl', g', m', hm', rfl, hs'⟩, hxt'⟩ := hx'
    have he : pref g m = pref g' m' := by
      by_contra hne; exact Set.disjoint_left.mp (𝒥.disjoint hne) hxt hxt'
    obtain ⟨rfl, hag⟩ := pref_inj he
    simp only [length_pref] at hl hl'
    have hlen : s.length = s'.length := by omega
    rw [← hs, ← hs', hlen]
    exact pref_eq_of_agree fun j hj => hag _ (by omega)
  branch_infinite := by
    intro f
    set g : ℕ → Bool := fun i => if i % 2 = 1 then f (i / 2) else false
    have hg : oddD g = f := by
      funext j
      simp only [oddD, g, show (2 * j + 1) % 2 = 1 by omega, ↓reduceIte]
      congr 1; omega
    refine (𝒥.branch_infinite g).mono ?_
    intro x hx
    simp only [mem_iUnion] at hx ⊢
    obtain ⟨m, hm⟩ := hx
    refine ⟨m / 2, pref g m, ⟨by simp; omega, g, m, by simp; omega, rfl,
      by rw [hg, length_pref]⟩, hm⟩

/-- A branch lies inside the odd-digit branch along its odd digits. -/
lemma branch_subset_oddFamily (𝒥 : PerfectTL) (g : ℕ → Bool) :
    𝒥.branch g ⊆ (oddFamily 𝒥).branch (oddD g) := by
  intro x hx
  simp only [PerfectTL.branch, oddFamily, mem_iUnion] at hx ⊢
  obtain ⟨m, hm⟩ := hx
  exact ⟨m / 2, pref g m, ⟨by simp; omega, g, m, by simp; omega, rfl, by rw [length_pref]⟩, hm⟩

/-- Cantor: the binary sequences are uncountable. -/
lemma not_countable_univ_cantor : ¬ (univ : Set (ℕ → Bool)).Countable := by
  intro h
  obtain ⟨e, he⟩ := h.exists_eq_range ⟨fun _ => true, trivial⟩
  obtain ⟨k, hk⟩ : (fun n => !(e n n)) ∈ Set.range e := he ▸ trivial
  have := congrFun hk k
  cases h' : e k k <;> simp [h'] at this

/-- The tree lemma (Farah, arXiv:2412.09716, Lemma 3.4, after Veličković), as a property of `Φ`:
all but countably many branches of each perfect tree-like family lie in `Jsigma Φ`. -/
def TreeProp (Φ : Set ℕ → Set ℕ) : Prop :=
  ∀ 𝒥 : PerfectTL, {f : ℕ → Bool | 𝒥.branch f ∉ Jsigma Φ}.Countable

/-- The partition lemma (DFV Proposition A.2, continuous version), as a property of `Φ`. -/
def PartitionProp (Φ : Set ℕ → Set ℕ) : Prop :=
  ∀ A : ℕ → Set ℕ, Pairwise (Disjoint on A) → (⋃ n, A n) ∈ Jsigma Φ → {n | A n ∉ Jcont Φ}.Finite

/-- One branch in `Jsigma` per perfect family suffices for the partition argument. -/
theorem Jcont_meets_perfect_of_branch (hΦ : LiftedHom Φ)
    (hT : ∀ 𝒥 : PerfectTL, ∃ f, 𝒥.branch f ∈ Jsigma Φ) (hP : PartitionProp Φ)
    (𝒥 : PerfectTL) : ∃ f, 𝒥.branch f ∈ Jcont Φ := by
  classical
  obtain ⟨f, hf⟩ := hT (oddFamily 𝒥)
  set g : ℕ → ℕ → Bool := fun k i => if i % 2 = 1 then f (i / 2) else decide (i = 2 * k)
  have hgo : ∀ k, oddD (g k) = f := fun k => by
    funext j
    simp only [oddD, g, show (2 * j + 1) % 2 = 1 by omega, ↓reduceIte]
    congr 1; omega
  have hginj : ∀ k k', k ≠ k' → g k ≠ g k' := by
    intro k k' hkk' he
    have := congrFun he (2 * k)
    simp only [g, show 2 * k % 2 = 0 by omega, zero_ne_one, ↓reduceIte, decide_true] at this
    exact hkk' (by simpa using this.symm)
  set A : ℕ → Set ℕ := fun k => 𝒥.branch (g k) \ ⋃ i < k, 𝒥.branch (g i)
  have hAd : Pairwise (Disjoint on A) := by
    intro i j hij
    refine Set.disjoint_left.mpr fun x hxi hxj => ?_
    rcases lt_or_gt_of_ne hij with h | h
    · exact hxj.2 (mem_iUnion₂.mpr ⟨i, h, hxi.1⟩)
    · exact hxi.2 (mem_iUnion₂.mpr ⟨j, h, hxj.1⟩)
  have hAs : (⋃ k, A k) ∈ Jsigma Φ := jsigma_hered hf fun x hx => by
    obtain ⟨k, hk⟩ := mem_iUnion.mp hx
    exact (hgo k) ▸ branch_subset_oddFamily 𝒥 (g k) hk.1
  obtain ⟨k, hk⟩ := (hP A hAd hAs).infinite_compl.nonempty
  refine ⟨g k, jcont_hered (jcont_union_finite hΦ (not_not.mp hk)
    ((finite_lt_nat k).biUnion fun i hi =>
      branch_inter_finite 𝒥 (hginj k i (Nat.ne_of_gt hi)))) fun x hx => ?_⟩
  by_cases hxA : x ∈ A k
  · exact Or.inl hxA
  · right
    have : x ∈ ⋃ i < k, 𝒥.branch (g i) := by
      by_contra hc; exact hxA ⟨hx, hc⟩
    simp only [mem_iUnion, exists_prop] at this ⊢
    obtain ⟨i, hi, hxi⟩ := this
    exact ⟨i, hi, hx, hxi⟩

/-- DFV Proposition 4.3: `Jcont Φ` contains a branch of every perfect tree-like family. -/
theorem Jcont_meets_perfect (hΦ : LiftedHom Φ) (hT : TreeProp Φ) (hP : PartitionProp Φ)
    (𝒥 : PerfectTL) : ∃ f, 𝒥.branch f ∈ Jcont Φ := by
  refine Jcont_meets_perfect_of_branch hΦ (fun 𝒢 => ?_) hP 𝒥
  by_contra h
  push Not at h
  exact not_countable_univ_cantor ((hT 𝒢).mono fun f _ => h f)

/-- The perfect tree-like family `s ↦ F (idx s)` built from disjoint nonempty finite blocks. -/
def blockFamily (F : ℕ → Set ℕ) (hF : ∀ j, (F j).Finite ∧ (F j).Nonempty)
    (hd : Pairwise (Function.onFun Disjoint F)) : PerfectTL where
  J s := F (idx s)
  finite s := (hF _).1
  disjoint s t hst := hd fun h => hst (idx_injective h)
  branch_infinite f := by
    intro hfin
    have hinj : Injective fun n => idx (pref f n) := fun a b h => by
      simpa only [length_pref] using congrArg List.length (idx_injective h)
    choose x hx using fun n => (hF (idx (pref f n))).2
    have hxinj : Injective x := fun a b h => by
      by_contra hab
      exact Set.disjoint_left.mp (hd (hinj.ne hab)) (hx a) (h ▸ hx b)
    exact (infinite_range_of_injective hxinj) (hfin.subset (range_subset_iff.mpr fun n =>
      mem_iUnion.mpr ⟨n, hx n⟩))

/-- A hereditary `Jcont` meeting every perfect family is nonmeagre. -/
theorem not_isMeagre_Jcont_of_meets (hmeet : ∀ 𝒥 : PerfectTL, ∃ f, 𝒥.branch f ∈ Jcont Φ) :
    ¬ IsMeagre (Jcont Φ) := by
  intro hm
  obtain ⟨F, hF, hd, hS⟩ := exists_blocks_of_isMeagre _ (fun X hX Y hY => jcont_hered hX hY) hm
  obtain ⟨f, hf⟩ := hmeet (blockFamily F hF hd)
  have hinj : Injective fun n => idx (pref f n) := fun a b h => by
    simpa only [length_pref] using congrArg List.length (idx_injective h)
  refine hS (range fun n => idx (pref f n)) (infinite_range_of_injective hinj) ?_
  convert hf using 1
  ext x
  simp only [mem_range, iUnion_exists, iUnion_iUnion_eq', mem_iUnion, PerfectTL.branch, blockFamily]

/-- `Jcont Φ` is not meagre. -/
theorem not_isMeagre_Jcont (hΦ : LiftedHom Φ) (hT : TreeProp Φ) (hP : PartitionProp Φ) :
    ¬ IsMeagre (Jcont Φ) := by
  exact not_isMeagre_Jcont_of_meets (Jcont_meets_perfect hΦ hT hP)

end StepI

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_006

-- Source: OcaTrivial/UnionH.lean
section _Consolidated_007

/-!
# From σ-continuous to continuous liftings: Proposition A.2 of De Bondt–Farah–Vignati

For a lifted endomorphism `Φ` of `P(ℕ)/Fin` and pairwise disjoint sets `A n` whose union lies in
`Jsigma Φ` (the graph of a lifting of `Φ` on the power set of the union is covered by countably
many continuous functions), all but finitely many of the `A n` lie in `Jcont Φ`:
`mem_Jcont_of_Jsigma_partition`. This is Proposition A.2 of B. De Bondt, I. Farah, A. Vignati,
*Trivial isomorphisms between reduced products*, arXiv:2307.06731 (preprint), Appendix A, in the
setting where the covering functions are continuous.

The proof first shows that some `A n` lies in `Jcont Φ` (`UnionH.exists_mem_Jcont_of_Jsigma`).
If none does, the step of `UnionH2` is iterated: the stage-`n` sets of completions are nested,
nonempty and compact, so they have a common point `y ⊆ ⋃ n, A n`; for every `j` the trace
`y ∩ A j` is the chosen `a j` and `F j y ∩ Φ (A j)` differs from `Φ (y ∩ A j)` beyond every bound,
so no `F j` lifts `Φ` at `y`, which contradicts the choice of the `F j`. Then the set of bad
indices is finite, since otherwise the union of the bad pieces, which lies in `Jsigma Φ` by
heredity, would contain no piece of `Jcont Φ`.

The recursion and the reduction to "some `n`" follow De Bondt–Farah–Vignati. Our own parts are the
continuous Lemma A.3′ (via the light Kuratowski–Ulam theorem instead of Novikov's theorem and the
Jankov–von Neumann uniformization theorem, file `UnionH1`), and the explicit bookkeeping of the
recursion (open conditions forced on shrinking pieces, and a compactness argument for the limit);
nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace UnionH

/-- A sequence built by dependent recursion from an initial point satisfying `P 0` and a step
taking a point satisfying `P n` to one satisfying `P (n + 1)`. -/
def recSeq {α : Type*} {P : ℕ → α → Prop} (x0 : α) (h0 : P 0 x0)
    (next : ∀ n, {x // P n x} → {x // P (n + 1) x}) : ∀ n, {x // P n x}
  | 0 => ⟨x0, h0⟩
  | n + 1 => next n (recSeq x0 h0 next n)

/-- **Proposition A.2, "some `n`" form.** If the union of the pairwise disjoint sets `A n` lies
in `Jsigma Φ`, then some `A n` lies in `Jcont Φ`. -/
theorem exists_mem_Jcont_of_Jsigma {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) (A : ℕ → Set ℕ)
    (hdisj : Pairwise (Disjoint on A)) (hX : (⋃ n, A n) ∈ Jsigma Φ) : ∃ n, A n ∈ Jcont Φ := by
  by_contra! hbad
  obtain ⟨F, hF, hcov⟩ := hX
  have hstep : ∀ n (s : {s : Set ℕ × Set ℕ × Set ℕ // Inv Φ A F n s.1 s.2.1 s.2.2}),
      ∃ s' : {s : Set ℕ × Set ℕ × Set ℕ // Inv Φ A F (n + 1) s.1 s.2.1 s.2.2},
        Lset A (n + 1) s'.val.1 s'.val.2.1 s'.val.2.2 ⊆ Lset A n s.val.1 s.val.2.1 s.val.2.2 := by
    rintro n ⟨⟨p, d, t⟩, h⟩
    obtain ⟨p', d', t', h', hsub⟩ := step hΦ hdisj hF (hbad n) h
    exact ⟨⟨(p', d', t'), h'⟩, hsub⟩
  choose next hnext using hstep
  set s := recSeq (P := fun n (s : Set ℕ × Set ℕ × Set ℕ) => Inv Φ A F n s.1 s.2.1 s.2.2)
    (∅, ∅, ∅) inv_zero next with hs
  set L : ℕ → Set (Set ℕ) := fun n => Lset A n (s n).val.1 (s n).val.2.1 (s n).val.2.2 with hL
  have hL_anti : ∀ n, L (n + 1) ⊆ L n := fun n => hnext n (s n)
  have hL_ne : ∀ n, (L n).Nonempty := fun n =>
    (Cyl_nonempty_iff.2 (s n).property.nonempty).image _
  have hL_cpt : ∀ n, IsCompact (L n) := fun n =>
    (isClosed_Cyl _ _ _).isCompact.image (continuous_union_left _)
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed L hL_anti
    hL_ne (hL_cpt 0) fun n => (hL_cpt n).isClosed
  have hyL : ∀ n, y ∈ L n := mem_iInter.1 hy
  have key : ∀ N, ∀ j < N, ∀ k < N, y ∈ Oset Φ A F j (Φ (y ∩ A j)) k := by
    intro N j hj k hk
    obtain ⟨b, hb, rfl⟩ := hyL N
    have e : ((s N).val.1 ∪ b) ∩ A j = (s N).val.1 ∩ A j := by
      rw [union_inter_distrib_right, Hi_inter_A hdisj hj hb.1, union_empty]
    rw [e]
    exact (s N).property.forced b hb j hj k hk
  have hyX : y ⊆ ⋃ n, A n := by
    obtain ⟨b, hb, rfl⟩ := hyL 0
    rintro m (hm | hm)
    · obtain ⟨j, hj, -⟩ := (s 0).property.sub hm
      omega
    · obtain ⟨j, -, hj⟩ := hb.1 hm
      exact mem_iUnion.2 ⟨j, hj⟩
  obtain ⟨j, hj⟩ := hcov y hyX
  have h1 : F j y ∩ Φ (A j) =* Φ (y ∩ A j) :=
    (hj.inter (AlmostEq.refl _)).trans (hΦ.inter y (A j)).symm
  exact not_almostEq_iff.2 (fun k => key (max j k + 1) j (by omega) k (by omega)) h1

end UnionH

/-- **Proposition A.2 of De Bondt–Farah–Vignati (continuous version).** If the union of the
pairwise disjoint sets `A n` lies in `Jsigma Φ`, then all but finitely many `A n` lie in
`Jcont Φ`. -/
theorem mem_Jcont_of_Jsigma_partition {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) (A : ℕ → Set ℕ)
    (hdisj : Pairwise (Disjoint on A)) (hX : (⋃ n, A n) ∈ Jsigma Φ) :
    {n | A n ∉ Jcont Φ}.Finite := by
  by_contra hinf
  let e := Set.Infinite.natEmbedding _ hinf
  obtain ⟨k, hk⟩ := UnionH.exists_mem_Jcont_of_Jsigma hΦ (fun k => A (e k))
    (fun i j hij => hdisj fun h => hij (e.injective (Subtype.ext h)))
    (UnionH.Jsigma_mono (iUnion_subset fun k => subset_iUnion A (e k)) hX)
  exact (e k).property hk

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_007
