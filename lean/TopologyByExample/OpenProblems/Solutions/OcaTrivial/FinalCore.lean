/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.SelectorCode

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

/-- The first alternative of the selector dichotomy for a family `F`. -/
def SelAlt1 (F : Set ((ℕ → Set ℕ) × Set ℕ)) : Prop :=
  ∃ C : ℕ → Set ((ℕ → Set ℕ) × Set ℕ), F ⊆ ⋃ n, C n ∧ ∀ n, ∃ N : ℕ, ∀ p ∈ C n, ∀ q ∈ C n,
    ∀ S : Finset ℕ, (↑S : Set ℕ) ⊆ diffSet p q → S.card ≤ N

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
  have hmem : toBool X₀ ∈ toBool.symm ⁻¹' O := by simpa using hX₀
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hO' _ hmem
  refine ⟨I.sup id + 1, fun Y hY => ?_⟩
  have : toBool Y ∈ (I : Set ℕ).pi u := by
    intro a ha
    have hlt : a < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)
    have hiff : a ∈ Y ↔ a ∈ X₀ := by
      have := congrArg (a ∈ ·) hY
      simpa [hlt] using this
    have : toBool Y a = toBool X₀ a := by
      simp only [toBool_apply, chi]; exact decide_eq_decide.mpr hiff
    rw [this]; exact (hu a ha).2
  simpa using hsub this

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
  · simpa [restr, hm] using continuous_const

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
  · simp [hm]
  · simp [hm, (gw_spec hA).2.1 m hm]

/-- DFV's uniformization step, replaced by a compactness argument of our own: from the first
alternative of the dichotomy, a nonmeagre piece `Xn` and a single selector `h` on a tail
`[k, ∞)` that is uniformly close to every local lifting in `Xn`. -/
lemma exists_tail_selector (h1 : SelAlt1 (selF Φ)) (hnm : ¬ IsMeagre (Jca Φ)) :
    ∃ (Xn : Set (Set ℕ)) (N k : ℕ) (h : ℕ → Set ℕ), Xn ⊆ Jca Φ ∧ ¬ IsMeagre Xn ∧
      ∀ C ∈ Xn, ∀ S : Finset ℕ, (↑S : Set ℕ) ⊆ diffSet (h, Ici k) (gw Φ C, C) →
        S.card ≤ N := by
  classical
  obtain ⟨Cc, hcov, hbd⟩ := h1
  have hex : ∃ n, ¬ IsMeagre {A | A ∈ Jca Φ ∧ (gw Φ A, A) ∈ Cc n} := by
    by_contra hall
    push Not at hall
    refine hnm ((isMeagre_iUnion hall).mono fun A hA => ?_)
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
    simpa [h1.2, h2.2] using h3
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
    simp only [restr, hpY]; ext m; simp
  refine ⟨Xn, N, k, (restr (Ici k) p).1, fun A hA => hA.1, hXn, fun C hC S hS => ?_⟩
  have hCG : (gw Φ C, C) ∈ G := subset_closure ⟨C, hC, C, subset_rfl, (restr_gw_self hC.1).symm⟩
  have := hGR (show (restr (Ici k) p, (gw Φ C, C)) ∈ G ×ˢ G from ⟨hq, hCG⟩) S
  have e : ((restr (Ici k) p).1, Ici k) = restr (Ici k) p := Prod.ext rfl hq2.symm
  rw [e] at hS
  exact this hS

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
theorem exists_addMap_lift_of (hΦ : LiftedAut Φ) (hInf : InfSubsetLemma)
    (hmeet : ∀ 𝒥 : PerfectTL, ∃ f, 𝒥.branch f ∈ Jca Φ) (hnm : ¬ IsMeagre (Jca Φ))
    (hsel : SelAlt1 (selF Φ) ∨ SelAlt2 (selF Φ)) :
    ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ ∀ X, addMap g X =* Φ X := by
  classical
  have hH : LiftedHom Φ := hΦ.toLiftedHom
  obtain ⟨Xn, N, k, h, hXJ, hXnm, hXb⟩ :=
    exists_tail_selector (hsel.resolve_right (not_selAlt2 hmeet)) hnm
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
    · right; exact ⟨mem_Ici.mpr hkm, hBC hm, by simpa [← he] using hne⟩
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

end FinalCore

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
