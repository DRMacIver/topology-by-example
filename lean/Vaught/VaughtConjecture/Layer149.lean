/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer021
public import VaughtConjecture.Layer030
public import VaughtConjecture.Layer031
public import VaughtConjecture.Layer043
public import VaughtConjecture.Layer053
public import VaughtConjecture.Layer097
public import VaughtConjecture.Layer108
public import VaughtConjecture.Layer110
public import VaughtConjecture.Layer117
public import VaughtConjecture.Layer118
public import VaughtConjecture.Layer145
public import VaughtConjecture.Layer147
public import VaughtConjecture.Layer148

/-!
# `VaughtConjecture.Layer149`

DAG-level consolidated bundle of 5 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.FirstLossAcquisitionCore
section _Consolidated_001

/-! # The first-loss acquisition at finite characteristic

The acquisition step of the finite-characteristic residual receiver (newapproach17 new34 §1,
newapproach18 new40 §3), from the residual property of `TopSupportRigidCore`: in an exactly
consistent realization with a constant top-grade tail `K > 0`
and without globally rigid cores, over **any** actual root,

* the root is enlarged to an actual context `B⁺` past which every labelled cover has top grade
  exactly `K` (the explicit coinitial-tail hypothesis); `B⁺` carries a full-scope
  grade-`K` top;
* the residual property supplies an actual cover of `B⁺` with a proper admissible top support
  `H` containing every top of the `B⁺`-face;
* a maximal full visible face above the `B⁺`-face has an immediate nonfull superface,
  giving a **first loss**: consecutive visible
  faces `g ⊂ g ⌢ c` with every top of the `g`-face in `H` and some top `x` of the `g ⌢ c`-face
  outside `H` (`exists_adjacent_loss`, with the `exists_first_loss` compatibility wrapper);
* top availability from the protected grade-`K` top supplies a **surviving full-scope grade-`K`
  owner** `o ∈ H` of the larger face (completeness gives the full-scope grade-`K` index), and
  finite characteristic bounds the grade of the lost top by `K`, so it lies in `o`'s lower
  domain; source separation then gives the **strict source gaps**
  `evr (E o x) K K < E o a` for every retained top `a` below `o`, `o` itself and every top of
  the smaller face included (`first_loss`).

Separately, the donor is **enlarged over the larger root** by the constructed ordinary coatom
supplier and its pinned-coface consumer (`FixedHeight.pinnedCofaceLift` with
`CanonicalCoatomSupply.supply`), and the tops it introduces above grade `K` are **removed** by
the uniform lowering at a cap visible at the enlarged arity: the set of tops of grade at most
`K` is an admissible support (`admissible_gradeTrunc`, new41 §5), so the lowering is lawful,
retains the root literally and restricts to the original donor exactly (`exists_enlarged_donor`).

No physical receiver or realization covering is used or asserted. The tail is eventual
constancy above every starting context, not merely frequent occurrences.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FirstLossAcquisition

open TypeTower StageType KnightRealization Value ExtOrd TopSupport CellScheme.restrictFace
  AmalgamationPlan

universe w

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-! ## Grade truncation of admissible supports -/

/-- **Grade truncation preserves admissibility**: the tops of grade at most `K` in an admissible
support form an admissible support (availability preserves the grade; an omitted top below a
retained owner of grade at most `K` has grade at most `K`, so it was already omitted). -/
theorem admissible_gradeTrunc {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {P : Cell D → ExtOrd} {H : Set (Cell D)} (hH : Admissible sem P H)
    (K : ℕ) : Admissible sem P {d | d ∈ H ∧ D.grade d ≤ K} where
  subset d hd := hH.subset hd.1
  available := by
    intro d hd Xi₀ hsc hgr
    obtain ⟨Xi, hcell, hXi⟩ := hH.available d hd.1 Xi₀ hsc hgr
    refine ⟨Xi, hcell, hXi, ?_⟩
    have hg : D.grade Xi = D.grade Xi₀ := congrArg Prod.snd hcell
    rw [hg, ← hgr]
    exact hd.2
  separated := by
    intro c hc a ha d hdtop hdH
    exact hH.separated c hc.1 a ha.1 d hdtop fun hdmem => hdH ⟨hdmem, d.2.2.trans hc.2⟩

/-! ## Adjacent loss at a maximal full visible face -/

/-- The support `H` is **full on the face `f`**: every top cell of the cover's type whose scope
lies in the face is in `H`. -/
def Full {m : ℕ} (Q : S α.1 m) (H : Set (Cell Q.scheme.scheme)) {n : ℕ} (f : Fin n ↪ Fin m) :
    Prop :=
  ∀ x : Cell Q.scheme.scheme, Q.scheme.scheme.scope x ⊆ Finset.univ.image f → Q.label x = ⊤ →
    x ∈ H

/-! A maximal full face gives the required adjacent loss without choosing a chain. -/

/-- An adjacent full/nonfull pair above the protected root, chosen by finite maximality. -/
theorem exists_adjacent_loss {α : LimitStage} {m n : ℕ} (Q : S α.1 m)
    {H : Set (Cell Q.scheme.scheme)} (hsub : H ⊆ topSet Q.label)
    (hne : H ≠ topSet Q.label) (f : Fin n ↪ Fin m)
    (hvis : Finset.univ.image f ∈ Q.scheme.scheme.plan) (hfull : Full Q H f) :
    ∃ (k : ℕ) (g : Fin k ↪ Fin m) (c : Fin m) (hc : c ∉ Set.range g) (e : Fin n ↪ Fin k),
      e.trans g = f ∧ Finset.univ.image g ∈ Q.scheme.scheme.plan ∧
      Finset.univ.image (snoc g c hc) ∈ Q.scheme.scheme.plan ∧
      Full Q H g ∧ ¬ Full Q H (snoc g c hc) := by
  classical
  let faces : Finset (Finset (Fin m)) := Finset.univ.filter fun B =>
    B ∈ Q.scheme.scheme.plan ∧ ∃ (k : ℕ) (g : Fin k ↪ Fin m) (e : Fin n ↪ Fin k),
      e.trans g = f ∧ Finset.univ.image g = B ∧ Full Q H g
  have hinit : Finset.univ.image f ∈ faces := by
    apply Finset.mem_filter.mpr
    exact ⟨Finset.mem_univ _, hvis, n, f, Function.Embedding.refl _,
      Function.Embedding.refl_trans _, rfl, hfull⟩
  obtain ⟨B, hB, hmax⟩ := faces.exists_max_image Finset.card ⟨_, hinit⟩
  obtain ⟨hBvis, k, g, e, he, hBimage, hBg⟩ := (Finset.mem_filter.mp hB).2
  subst B
  have hneB : Finset.univ.image g ≠ (Finset.univ : Finset (Fin m)) := by
    intro h
    apply hne
    apply Set.Subset.antisymm hsub
    intro d hd
    exact hBg d (by rw [h]; exact Finset.subset_univ _) hd
  obtain ⟨C, hC, hsubC, hcardC⟩ :=
    Q.scheme.scheme.isPlan.exists_visible_card_succ_superface hBvis hneB
  obtain ⟨c, hcC, hcB⟩ := Finset.exists_of_ssubset hsubC
  have hc : c ∉ Set.range g := by
    rintro ⟨i, rfl⟩
    exact hcB (Finset.mem_image_of_mem g (Finset.mem_univ i))
  have hCeq : C = insert c (Finset.univ.image g) := by
    symm
    apply Finset.eq_of_subset_of_card_le
    · exact Finset.insert_subset hcC hsubC.subset
    · rw [Finset.card_insert_of_notMem hcB, hcardC]
  have himage : Finset.univ.image (snoc g c hc) = C := by
    rw [image_snoc_univ, hCeq]
  refine ⟨k, g, c, hc, e, he, hBvis, himage ▸ hC, hBg, ?_⟩
  intro hfullC
  have hCmem : C ∈ faces := by
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _, hC, k + 1, snoc g c hc, e.trans Fin.castSuccEmb,
      ?_, himage, hfullC⟩
    rw [Function.Embedding.trans_assoc, castSuccEmb_trans_snoc, he]
  have hle := hmax C hCmem
  omega

/-- **The first loss**: for a proper support `H` full on a visible face `f`, a saturated chain of
visible faces above `f` contains consecutive faces `g ⊂ g ⌢ c` with `H` full on `g` and not full
on `g ⌢ c`. -/
theorem exists_first_loss {m : ℕ} (Q : S α.1 m) {H : Set (Cell Q.scheme.scheme)}
    (hsub : H ⊆ topSet Q.label) (hne : H ≠ topSet Q.label) (r : ℕ) :
    ∀ {n : ℕ} (f : Fin n ↪ Fin m), n + r = m → Finset.univ.image f ∈ Q.scheme.scheme.plan →
      Full Q H f →
      ∃ (k : ℕ) (g : Fin k ↪ Fin m) (c : Fin m) (hc : c ∉ Set.range g) (e : Fin n ↪ Fin k),
        e.trans g = f ∧ Finset.univ.image g ∈ Q.scheme.scheme.plan ∧
        Finset.univ.image (snoc g c hc) ∈ Q.scheme.scheme.plan ∧
        Full Q H g ∧ ¬ Full Q H (snoc g c hc) := by
  intro n f _ hvis hfull
  exact exists_adjacent_loss Q hsub hne f hvis hfull

/-- The tops of a visible face of a type have grade at most the type's top grade. -/
theorem face_top_grade_le {m n : ℕ} {Q : S α.1 m} {f : Fin n ↪ Fin m} {p : S α.1 n}
    (h : typeMap f Q = some p) (d : Cell p.scheme.scheme) (hd : p.label d = ⊤) :
    p.scheme.scheme.grade d ≤ Q.topGrade := by
  have hv : Finset.univ.image f ∈ Q.scheme.scheme.plan :=
    (typeMap_isSome_iff f Q).mp (by rw [h]; rfl)
  have hs : Q.scheme.restrictFace f hv = p.scheme :=
    congrArg StageType.scheme (Option.some.inj ((typeMap_eq_some f Q hv).symm.trans h))
  have hl := (typeMap_eq_some_iff_labels f Q p hv hs).mp h (SemScheme.castCell hs.symm d)
  have htop : Q.label (toCell Q.scheme.scheme f hv (SemScheme.castCell hs.symm d)) = ⊤ := by
    rw [hl]; exact hd
  have hg : (Q.scheme.restrictFace f hv).scheme.grade (SemScheme.castCell hs.symm d) ≤
      Q.topGrade := grade_le_topGrade_of_top htop
  rw [CappedDonor.castCell_grade hs.symm d] at hg
  exact hg

/-! ## The first-loss acquisition -/

/-- **The first-loss acquisition.**  In a model of characteristic arity `K > 0` without globally
rigid cores, over any actual root `t ↦ p`: an actual cover `C ↦ Q` of top grade `K` containing
the root, an admissible top support `H` of `Q`, consecutive visible faces `g ⊂ g ⌢ c` of the
cover above the root, with `H` full on `g` and a lost top `x` of the larger face outside `H`, a
surviving full-scope grade-`K` owner `o ∈ H` of the larger face, the lost top in `o`'s lower
domain, and the strict source gaps `evr (E o x) K K < E o a` at every retained top `a` below
`o`. -/
theorem first_loss_of_tail (hcons : R.IsExactParentConsistent) {K : ℕ}
    (hcoin : KnightRealization.IsCoinitial {x : R.LabelledExt | x.type.topGrade = K})
    (hKpos : 0 < K)
    (hres : ∀ {k : ℕ} (B : Fin k ↪ M), ¬ TopSupportRigidCore.RigidCore R B)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : R.eval t = some p) :
    ∃ (m : ℕ) (C : Fin m ↪ M) (Q : S α.1 m), R.eval C = some Q ∧ Q.topGrade = K ∧
      ∃ (k : ℕ) (g : Fin k ↪ Fin m) (c : Fin m) (hc : c ∉ Set.range g) (e : Fin n ↪ Fin k),
        (e.trans g).trans C = t ∧
        Finset.univ.image g ∈ Q.scheme.scheme.plan ∧
        Finset.univ.image (snoc g c hc) ∈ Q.scheme.scheme.plan ∧
        ∃ H : Set (Cell Q.scheme.scheme), Admissible Q.scheme.rows Q.label H ∧
          Full Q H g ∧
          ∃ (x o : Cell Q.scheme.scheme),
            Q.scheme.scheme.scope x ⊆ Finset.univ.image (snoc g c hc) ∧ Q.label x = ⊤ ∧
            x ∉ H ∧ o ∈ H ∧ Q.scheme.scheme.cell o = (Finset.univ.image (snoc g c hc), K) ∧
            ∃ hxo : GradedLe (Q.scheme.scheme.cell x) (Q.scheme.scheme.cell o),
              ∀ a : Q.scheme.scheme.below (Q.scheme.scheme.cell o), a.1 ∈ H →
                extVisibilityReplace (Q.scheme.rows.E o ⟨x, hxo⟩) K K < Q.scheme.rows.E o a := by
  -- the context past which every cover has top grade `K`
  let x₀ : LabelledExt R := ⟨n, t, p, hp⟩
  obtain ⟨y, hxy, hy⟩ := hcoin x₀
  have hyK : y.type.topGrade = K := hy (le_refl y)
  -- the flexible cover of that context
  obtain ⟨m, C, Q, hQ, e, he, H, hH, htops, hne⟩ :=
    TopSupportRigidCore.exists_flexible_cover_of_not_rigidCore (hres y.tuple)
  have htyp : typeMap e Q = some y.type := by
    have h := hcons C Q e hQ
    rw [he, y.eval_eq] at h
    exact h.symm
  have hyz : y ≤ (⟨m, C, Q, hQ⟩ : LabelledExt R) := ⟨e, he, htyp⟩
  have hQK : Q.topGrade = K := hy hyz
  have hve : Finset.univ.image e ∈ Q.scheme.scheme.plan :=
    (typeMap_isSome_iff e Q).mp (by rw [htyp]; rfl)
  have hse : Q.scheme.restrictFace e hve = y.type.scheme :=
    congrArg StageType.scheme (Option.some.inj ((typeMap_eq_some e Q hve).symm.trans htyp))
  -- maximality supplies the adjacent loss above the context face
  obtain ⟨k, g, c, hc, e', he', hvg, hvg', hfull, hnot⟩ :=
    exists_adjacent_loss Q hH.subset hne e hve htops
  obtain ⟨f₀, hf₀, -⟩ := hxy
  refine ⟨m, C, Q, hQ, hQK, k, g, c, hc, f₀.trans e', ?_, hvg, hvg', H, hH, hfull, ?_⟩
  · rw [Function.Embedding.trans_assoc, Function.Embedding.trans_assoc,
      ← Function.Embedding.trans_assoc e' g C, he', he]
    exact hf₀
  -- the lost top
  obtain ⟨x, hxs, hxtop, hxH⟩ : ∃ x : Cell Q.scheme.scheme,
      Q.scheme.scheme.scope x ⊆ Finset.univ.image (snoc g c hc) ∧ Q.label x = ⊤ ∧ x ∉ H := by
    by_contra hall
    apply hnot
    intro x hx hxt
    by_contra hxH
    exact hall ⟨x, hx, hxt, hxH⟩
  -- the protected grade-`K` top of the context, as a cell of the cover
  obtain ⟨Θ, hΘs, hΘg, hΘt⟩ := exists_topCell_of_topGrade_pos y.type (by rw [hyK]; exact hKpos)
  set a₀ : Cell Q.scheme.scheme :=
    toCell Q.scheme.scheme e hve (SemScheme.castCell hse.symm Θ) with ha₀def
  have ha₀t : Q.label a₀ = ⊤ := by
    rw [ha₀def, (typeMap_eq_some_iff_labels e Q y.type hve hse).mp htyp]
    exact hΘt
  have ha₀g : Q.scheme.scheme.grade a₀ = K := by
    have h : (Q.scheme.restrictFace e hve).scheme.grade (SemScheme.castCell hse.symm Θ) = K := by
      rw [CappedDonor.castCell_grade hse.symm Θ, hΘg, hyK]
    exact h
  have heg : Finset.univ.image e ⊆ Finset.univ.image g := by
    rw [← he']
    intro z hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
    exact Finset.mem_image_of_mem g (Finset.mem_univ _)
  have hgg' : Finset.univ.image g ⊆ Finset.univ.image (snoc g c hc) := by
    intro z hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
    rw [← snoc_apply_castSucc g c hc i]
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  have ha₀s : Q.scheme.scheme.scope a₀ ⊆ Finset.univ.image g :=
    (scope_toCell_subset (D := Q.scheme.scheme) e hve _).trans heg
  have ha₀H : a₀ ∈ H := hfull a₀ ha₀s ha₀t
  -- the full-scope grade-`K` index of the larger face is occupied, and a surviving owner there
  have hKcard : K ≤ (Finset.univ.image (snoc g c hc)).card := by
    rw [← ha₀g]
    exact (CellScheme.grade_le_card_scope _ a₀).trans
      (Finset.card_le_card (ha₀s.trans hgg'))
  obtain ⟨Xi₀, hXi₀⟩ := Q.scheme.complete (Finset.univ.image (snoc g c hc), K)
    (Plan.mem_gradedPlan.mpr ⟨hvg', hKpos, hKcard⟩)
  have hXi₀s : Q.scheme.scheme.scope Xi₀ = Finset.univ.image (snoc g c hc) :=
    congrArg Prod.fst hXi₀
  have hXi₀g : Q.scheme.scheme.grade Xi₀ = K := congrArg Prod.snd hXi₀
  obtain ⟨o, hocell, hoH⟩ := hH.available a₀ ha₀H Xi₀
    (by rw [hXi₀s]; exact ha₀s.trans hgg') (by rw [ha₀g, hXi₀g])
  have hocell' : Q.scheme.scheme.cell o = (Finset.univ.image (snoc g c hc), K) :=
    hocell.trans hXi₀
  -- the lost top lies in the owner's lower domain
  have hxo : GradedLe (Q.scheme.scheme.cell x) (Q.scheme.scheme.cell o) := by
    rw [hocell']
    refine ⟨hxs, ?_⟩
    change Q.scheme.scheme.grade x ≤ K
    rw [← hQK]
    exact grade_le_topGrade_of_top hxtop
  refine ⟨x, o, hxs, hxtop, hxH, hoH, hocell', hxo, fun a ha => ?_⟩
  have hog : Q.scheme.scheme.grade o = K := congrArg Prod.snd hocell'
  have hsep := hH.separated o hoH a ha ⟨x, hxo⟩ hxtop hxH
  rwa [hog] at hsep

/-! ## Donor enlargement over the larger root, with the high tops removed -/

/-- **Donor enlargement.**  A legal donor coface `q` of the public root `p`, with tops of grade at
most `K`, enlarges over a larger root `pR ⊇ p` (its tops of grade at most `K`) to a coface `Q`
of `pR` restricting to `q` along `extendFace e`, all of whose tops have grade at most `K`: the
pinned-coface consumer of the constructed coatom supplier enlarges the donor, and the uniform
lowering at a cap visible at the enlarged arity removes the tops above `K`, the support of tops
of grade at most `K` being admissible. -/
theorem exists_enlarged_donor {n k : ℕ} (pR : S α.1 k) (e : Fin n ↪ Fin k) (p : S α.1 n)
    (hep : typeMap e pR = some p) {K : ℕ}
    (hR : ∀ d, pR.label d = ⊤ → pR.scheme.scheme.grade d ≤ K)
    (q : S α.1 (n + 1)) (hq : IsCoface p q)
    (hqK : ∀ d, q.label d = ⊤ → q.scheme.scheme.grade d ≤ K) :
    ∃ Q : S α.1 (k + 1), IsCoface pR Q ∧ typeMap (FixedHeight.extendFace e) Q = some q ∧
      ∀ d, Q.label d = ⊤ → Q.scheme.scheme.grade d ≤ K := by
  have hnk : n ≤ k := by
    have := Fintype.card_le_of_embedding e
    simpa only [Fintype.card_fin] using this
  obtain ⟨Q₀, hQ₀cof, hQ₀e⟩ := FixedHeight.pinnedCofaceLift (CanonicalCoatomSupply.supply α.2)
    (k - n) (by omega) pR e p hep q hq
  -- the tops of grade at most `K`, an admissible support
  let HK : Set (Cell Q₀.scheme.scheme) :=
    {d | d ∈ topSet Q₀.label ∧ Q₀.scheme.scheme.grade d ≤ K}
  have hHK : Admissible Q₀.scheme.rows Q₀.label HK :=
    admissible_gradeTrunc (admissible_of_respects Q₀.respects fun _ _ => rfl) K
  -- the cap: visible at `k + 1`, above every proper label of `Q₀`
  obtain ⟨b, hb, _, hβ, hβgt⟩ := Q₀.exists_lawful_cutoff α.2.pos (k + 1)
  -- the root's tops have grade at most `K`, so they are retained
  have hroot : rootTops hQ₀cof ⊆ HK := by
    rintro c ⟨d, rfl, hd⟩
    refine ⟨hd, ?_⟩
    have h1 : (Q₀.scheme.restrictFace Fin.castSuccEmb hQ₀cof.extendsDomain.visible).scheme.grade
        (SemScheme.castCell hQ₀cof.extendsDomain.restrict.symm d) ≤ K := by
      rw [CappedDonor.castCell_grade]
      apply hR
      rw [← hQ₀cof.label_cellOf d]
      exact hd
    exact h1
  refine ⟨lowerType Q₀ HK hb hβ hβgt hHK, isCoface_lowerType hQ₀cof hb hβ hβgt hHK hroot, ?_, ?_⟩
  · -- the original donor is retained: its tops have grade at most `K`
    have hv' : Finset.univ.image (FixedHeight.extendFace e) ∈ Q₀.scheme.scheme.plan :=
      (typeMap_isSome_iff _ Q₀).mp (by rw [hQ₀e]; rfl)
    have hs' : Q₀.scheme.restrictFace (FixedHeight.extendFace e) hv' = q.scheme :=
      congrArg StageType.scheme (Option.some.inj ((typeMap_eq_some _ Q₀ hv').symm.trans hQ₀e))
    have hlab := (typeMap_eq_some_iff_labels _ Q₀ q hv' hs').mp hQ₀e
    refine (typeMap_eq_some_iff_labels (FixedHeight.extendFace e)
      (lowerType Q₀ HK hb hβ hβgt hHK) q hv' hs').mpr fun i => ?_
    change lower Q₀.label HK _ (toCell Q₀.scheme.scheme (FixedHeight.extendFace e) hv' i) = _
    by_cases htop : Q₀.label (toCell Q₀.scheme.scheme (FixedHeight.extendFace e) hv' i) = ⊤
    · have hmem : toCell Q₀.scheme.scheme (FixedHeight.extendFace e) hv' i ∈ HK := by
        refine ⟨htop, ?_⟩
        have h2 : (Q₀.scheme.restrictFace (FixedHeight.extendFace e) hv').scheme.grade i ≤
            K := by
          rw [← CappedDonor.castCell_grade hs' i]
          apply hqK
          rw [← hlab i]
          exact htop
        exact h2
      rw [lower_of_mem htop hmem]
      exact ((hlab i).symm.trans htop).symm
    · rw [lower_of_ne_top htop]
      exact hlab i
  · intro d hd
    have hmem : d ∈ topSet (lower Q₀.label HK (ofOrd b)) := hd
    rw [topSet_lower hHK.subset (ofOrd_ne_top _)] at hmem
    exact hmem.2

end VaughtConjecture.Knight.FirstLossAcquisition

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.FirstLossLowFamilyCore
section _Consolidated_002

/-! # From the first-loss acquisition to the gate-free LOW family

The literal adapter from `FirstLossAcquisition` to KVC's `LowOnly.Family`: the two actual legal
cofaces of the finite-characteristic receiver, their literal common root, the actual owner and
low source, every strict-gap hypothesis, and the admissibility of the actual pair.

* **The private face** is the acquired cover's type restricted to the larger first-loss face
  `g ⌢ c`; **the donor** is the enlarged donor over the smaller face `g`
  (`exists_enlarged_donor`), whose tops have grade at most `K`.  Both are cofaces of the type of
  the smaller face along `Fin.castSuccEmb`.
* **The common root** (`commonRoot_of_cofaces`): two cofaces of one type have a literal common
  root along the initial face — the identification is `CappedDonor.commonFace`, and its grade,
  scope and row identities are derived from the two literal restrictions (rows transport along
  the scheme equalities, `rows_castCell`).  The actual labellings agree on the root
  (`shared_of_cofaces`).
* **The source gap**: the surviving full-scope grade-`K` owner and the lost top, read as cells
  of the private face; the strict gap at the owner is the acquired gap, since the restricted
  rows are the cover's rows.
* **The family**: the donor labelling, its top-grade bound, the root inside the owner's scope,
  and the strict gaps at every root top (retained tops of the smaller face lie below the owner,
  and the acquired gap covers them).
* **Admissibility of the actual pair**: for every cutoff `b` visible at `min j K`, the state
  `(donor labels, private labels, b)` is `Admissible j` — both labellings are lawful through
  every grade, agree on the root, are `1`-visible on future fields (orderliness), and LOW's
  conclusion is met since every designated donor top is literally `⊤`.  Higher-grade proper root
  values are retained literally; nothing is truncated to grade `K`.

No physical receiver is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FirstLossLowFamily

open TypeTower StageType KnightRealization Value ExtOrd TopSupport CellScheme.restrictFace
  AmalgamationPlan CappedDonor

universe w

/-! ## Transport lemmas -/

/-- Rows transport along an equality of schemes. -/
theorem rows_castCell {n : ℕ} {X Y : SemScheme n} (h : X = Y) (Sig : Cell X.scheme)
    (d : X.scheme.below (X.scheme.cell Sig))
    (hd : GradedLe (Y.scheme.cell (SemScheme.castCell h d.1))
      (Y.scheme.cell (SemScheme.castCell h Sig))) :
    Y.rows.E (SemScheme.castCell h Sig) ⟨SemScheme.castCell h d.1, hd⟩ = X.rows.E Sig d := by
  subst h; rfl

theorem gradedLe_castCell {n : ℕ} {X Y : SemScheme n} (h : X = Y) {c c' : Cell X.scheme}
    (hc : GradedLe (X.scheme.cell c) (X.scheme.cell c')) :
    GradedLe (Y.scheme.cell (SemScheme.castCell h c))
      (Y.scheme.cell (SemScheme.castCell h c')) := by
  subst h; exact hc

/-- The scope of the image of a transported cell of a literal restriction. -/
theorem scope_toCell_castCell {m n : ℕ} {X : SemScheme n} {f : Fin m ↪ Fin n}
    {hv : Finset.univ.image f ∈ X.scheme.plan} {Z : SemScheme m}
    (h : X.restrictFace f hv = Z) (c : Cell Z.scheme) :
    X.scheme.scope (toCell X.scheme f hv (SemScheme.castCell h.symm c)) =
      (Z.scheme.scope c).image f := by
  subst h
  exact (image_scope_restrictFace X.scheme f hv c).symm

/-- A row entry depends only on the owner and the underlying cell of the argument. -/
theorem E_congr {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    (sem : Semantics D) {Sig Sig' : Cell D} (h : Sig = Sig') (d : D.below (D.cell Sig))
    (d' : D.below (D.cell Sig')) (hd : d.1 = d'.1) : sem.E Sig d = sem.E Sig' d' := by
  subst h
  congr 1
  exact Subtype.ext hd

/-! ## The literal common root of two cofaces -/

section CommonRoot

variable {α : Ordinal.{0}} {k : ℕ} {pR : S α k} {P C : S α (k + 1)} (hP : IsCoface pR P)
  (hC : IsCoface pR C)

/-- The root face on `k + 1` points. -/
abbrev rootFace (k : ℕ) : Finset (Fin (k + 1)) := Finset.univ.image Fin.castSuccEmb

/-- The identification of the two copies of the root. -/
noncomputable def faceOf :
    P.scheme.scheme.below (rootFace k, (rootFace k).card) ≃
      C.scheme.scheme.below (rootFace k, (rootFace k).card) :=
  commonFace Fin.castSuccEmb hP.extendsDomain.visible hP.extendsDomain.restrict
    Fin.castSuccEmb hC.extendsDomain.visible hC.extendsDomain.restrict (rootFace k).card

/-- The root cell of a root-face cell of the donor. -/
noncomputable def rootCell (a : P.scheme.scheme.below (rootFace k, (rootFace k).card)) :
    Cell pR.scheme.scheme :=
  SemScheme.castCell hP.extendsDomain.restrict
    ((bP Fin.castSuccEmb hP.extendsDomain.visible (rootFace k).card).symm a).1

theorem toCell_rootCell (a : P.scheme.scheme.below (rootFace k, (rootFace k).card)) :
    toCell P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible
      (SemScheme.castCell hP.extendsDomain.restrict.symm (rootCell hP a)) = a.1 :=
  toCell_belowEquiv_symm_val P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible
    (BJ' := (Finset.univ, (rootFace k).card)) (BJ := (rootFace k, (rootFace k).card)) rfl a

theorem faceOf_val (a : P.scheme.scheme.below (rootFace k, (rootFace k).card)) :
    (faceOf hP hC a).1 = toCell C.scheme.scheme Fin.castSuccEmb hC.extendsDomain.visible
      (SemScheme.castCell hC.extendsDomain.restrict.symm (rootCell hP a)) :=
  commonFace_val Fin.castSuccEmb hP.extendsDomain.visible hP.extendsDomain.restrict
    Fin.castSuccEmb hC.extendsDomain.visible hC.extendsDomain.restrict (rootFace k).card a

theorem scopeP (a : P.scheme.scheme.below (rootFace k, (rootFace k).card)) :
    P.scheme.scheme.scope a.1 =
      (pR.scheme.scheme.scope (rootCell hP a)).image Fin.castSuccEmb := by
  rw [← toCell_rootCell hP a]
  exact scope_toCell_castCell hP.extendsDomain.restrict (rootCell hP a)

theorem scopeC (a : P.scheme.scheme.below (rootFace k, (rootFace k).card)) :
    C.scheme.scheme.scope (faceOf hP hC a).1 =
      (pR.scheme.scheme.scope (rootCell hP a)).image Fin.castSuccEmb := by
  rw [faceOf_val hP hC a]
  exact scope_toCell_castCell hC.extendsDomain.restrict (rootCell hP a)

/-- The rows of two cofaces agree on the root, through the identification. -/
theorem row_of_cofaces (a : P.scheme.scheme.below (rootFace k, (rootFace k).card))
    (d : P.scheme.scheme.below (P.scheme.scheme.cell a.1))
    (hd : GradedLe (C.scheme.scheme.cell (faceOf hP hC ⟨d.1, d.2.trans a.2⟩).1)
      (C.scheme.scheme.cell (faceOf hP hC a).1)) :
    P.scheme.rows.E a.1 d =
      C.scheme.rows.E (faceOf hP hC a).1 ⟨(faceOf hP hC ⟨d.1, d.2.trans a.2⟩).1, hd⟩ := by
  have hda : P.scheme.scheme.scope d.1 ⊆ rootFace k := d.2.1.trans a.2.1
  obtain ⟨d'', hd''⟩ := exists_toCell_eq (D := P.scheme.scheme) (f := Fin.castSuccEmb)
    (hr := hP.extendsDomain.visible) hda
  -- the argument as a cell of the restricted donor, below the root cell
  have hle : GradedLe (P.scheme.scheme.cell (toCell P.scheme.scheme Fin.castSuccEmb
      hP.extendsDomain.visible d''))
      (P.scheme.scheme.cell (toCell P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible
        (SemScheme.castCell hP.extendsDomain.restrict.symm (rootCell hP a)))) := by
    rw [hd'', toCell_rootCell hP a]
    exact d.2
  have hle' := (gradedLe_restrictFace_iff P.scheme.scheme Fin.castSuccEmb
    hP.extendsDomain.visible).mpr hle
  let dR : pR.scheme.scheme.below (pR.scheme.scheme.cell (rootCell hP a)) :=
    ⟨SemScheme.castCell hP.extendsDomain.restrict d'',
      gradedLe_castCell hP.extendsDomain.restrict hle'⟩
  -- the donor side, read through the root
  have hL : P.scheme.rows.E a.1 d = pR.scheme.rows.E (rootCell hP a) dR := by
    have e1 : P.scheme.rows.E a.1 d = P.scheme.rows.E (toCell P.scheme.scheme Fin.castSuccEmb
        hP.extendsDomain.visible (SemScheme.castCell hP.extendsDomain.restrict.symm
          (rootCell hP a)))
        ⟨toCell P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible d'', hle⟩ :=
      E_congr P.scheme.rows (toCell_rootCell hP a).symm d _ hd''.symm
    have e2 : (P.scheme.restrictFace Fin.castSuccEmb hP.extendsDomain.visible).rows.E
        (SemScheme.castCell hP.extendsDomain.restrict.symm (rootCell hP a)) ⟨d'', hle'⟩ =
        pR.scheme.rows.E (rootCell hP a) dR :=
      (rows_castCell hP.extendsDomain.restrict _ ⟨d'', hle'⟩
        (gradedLe_castCell hP.extendsDomain.restrict hle')).symm
    exact e1.trans e2
  -- the private side, read through the root
  have hd3 : ((bP Fin.castSuccEmb hP.extendsDomain.visible (rootFace k).card).symm
      ⟨d.1, d.2.trans a.2⟩).1 = d'' := by
    apply toCell_injective P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible
    rw [hd'']
    exact toCell_belowEquiv_symm_val P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible
      (BJ' := (Finset.univ, (rootFace k).card)) (BJ := (rootFace k, (rootFace k).card)) rfl _
  have hrc : rootCell hP ⟨d.1, d.2.trans a.2⟩ =
      SemScheme.castCell hP.extendsDomain.restrict d'' := by
    unfold rootCell
    rw [hd3]
  have hleC : GradedLe ((C.scheme.restrictFace Fin.castSuccEmb hC.extendsDomain.visible).scheme.cell
      (SemScheme.castCell hC.extendsDomain.restrict.symm dR.1))
      ((C.scheme.restrictFace Fin.castSuccEmb hC.extendsDomain.visible).scheme.cell
        (SemScheme.castCell hC.extendsDomain.restrict.symm (rootCell hP a))) :=
    gradedLe_castCell hC.extendsDomain.restrict.symm dR.2
  have hR : C.scheme.rows.E (faceOf hP hC a).1 ⟨(faceOf hP hC ⟨d.1, d.2.trans a.2⟩).1, hd⟩ =
      pR.scheme.rows.E (rootCell hP a) dR := by
    have e1 : C.scheme.rows.E (faceOf hP hC a).1 ⟨(faceOf hP hC ⟨d.1, d.2.trans a.2⟩).1, hd⟩ =
        C.scheme.rows.E (toCell C.scheme.scheme Fin.castSuccEmb hC.extendsDomain.visible
          (SemScheme.castCell hC.extendsDomain.restrict.symm (rootCell hP a)))
          ⟨toCell C.scheme.scheme Fin.castSuccEmb hC.extendsDomain.visible
            (SemScheme.castCell hC.extendsDomain.restrict.symm dR.1),
            gradedLe_of_restrictFace C.scheme.scheme Fin.castSuccEmb hC.extendsDomain.visible
              hleC⟩ :=
      E_congr C.scheme.rows (faceOf_val hP hC a) _ _ (by
        rw [faceOf_val hP hC ⟨d.1, d.2.trans a.2⟩, hrc])
    have e2 : (C.scheme.restrictFace Fin.castSuccEmb hC.extendsDomain.visible).rows.E
        (SemScheme.castCell hC.extendsDomain.restrict.symm (rootCell hP a))
        ⟨SemScheme.castCell hC.extendsDomain.restrict.symm dR.1, hleC⟩ =
        pR.scheme.rows.E (rootCell hP a) dR :=
      rows_castCell hC.extendsDomain.restrict.symm (rootCell hP a) dR hleC
    exact e1.trans e2
  exact hL.trans hR.symm

/-- Two cofaces of one type have a literal common root along the initial face. -/
noncomputable def commonRoot_of_cofaces : LowOnly.CommonRoot P.scheme C.scheme where
  A := rootFace k
  B := rootFace k
  A_mem := hP.extendsDomain.visible
  B_mem := hC.extendsDomain.visible
  card := rfl
  face := faceOf hP hC
  grade a := (commonFace_grade Fin.castSuccEmb hP.extendsDomain.visible
    hP.extendsDomain.restrict Fin.castSuccEmb hC.extendsDomain.visible
    hC.extendsDomain.restrict (rootFace k).card a).symm
  scope a b := by rw [scopeP hP a, scopeP hP b, scopeC hP hC a, scopeC hP hC b]
  row := row_of_cofaces hP hC

/-- The labels of two cofaces agree on the common root. -/
theorem shared_of_cofaces : (commonRoot_of_cofaces hP hC).Shared P.label C.label := by
  intro a
  change P.label a.1 = C.label (faceOf hP hC a).1
  have hPl := (typeMap_eq_some_iff_labels Fin.castSuccEmb P pR hP.extendsDomain.visible
    hP.extendsDomain.restrict).mp hP
    (SemScheme.castCell hP.extendsDomain.restrict.symm (rootCell hP a))
  have hCl := (typeMap_eq_some_iff_labels Fin.castSuccEmb C pR hC.extendsDomain.visible
    hC.extendsDomain.restrict).mp hC
    (SemScheme.castCell hC.extendsDomain.restrict.symm (rootCell hP a))
  rw [← toCell_rootCell hP a, faceOf_val hP hC a]
  exact hPl.trans hCl.symm

end CommonRoot

/-! ## The family from the first-loss acquisition -/

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

/-- **The gate-free LOW family from the first-loss acquisition.**  In a model of characteristic
arity `K > 0` without globally rigid cores, over any actual root `t ↦ p` and any legal donor
coface `q` of `p` with tops of grade at most `K`: an actual private context `u ↦ CT` containing
the root, an enlarged donor `Q'` restricting to `q` along the extended root embedding, both
cofaces of one type `pR` along `Fin.castSuccEmb`, and KVC's family `F` on their schemes with the
donor labelling `Q'.label`, the root along the initial face, the owner and low source both `⊤`
in the actual private labelling, and every pair `(Q'.label, CT.label, b)` admissible at every
grade for every cutoff `b` visible at `min j K`. -/
theorem exists_lowOnlyFamily_of_tail (hcons : R.IsExactParentConsistent) {K : ℕ}
    (hcoin : KnightRealization.IsCoinitial {x : R.LabelledExt | x.type.topGrade = K})
    (hKpos : 0 < K) (hres : ∀ {k : ℕ} (B : Fin k ↪ M), ¬ TopSupportRigidCore.RigidCore R B)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : R.eval t = some p) (q : S α.1 (n + 1))
    (hq : IsCoface p q) (hqK : ∀ d, q.label d = ⊤ → q.scheme.scheme.grade d ≤ K) :
    ∃ (k : ℕ) (u : Fin (k + 1) ↪ M) (CT : S α.1 (k + 1)) (e : Fin n ↪ Fin k)
      (pR : S α.1 k) (Q' : S α.1 (k + 1)),
      R.eval u = some CT ∧ (e.trans Fin.castSuccEmb).trans u = t ∧
      IsCoface pR CT ∧ IsCoface pR Q' ∧ typeMap (FixedHeight.extendFace e) Q' = some q ∧
      ∃ F : LowOnly.Family Q'.scheme CT.scheme K,
        F.p = Q'.label ∧ F.root.A = rootFace k ∧ F.root.B = rootFace k ∧
        CT.label F.gap.c = ⊤ ∧ CT.label F.gap.r.1 = ⊤ ∧
        ∀ (j : ℕ) (b : ExtOrd), SelfVis (min j K) b →
          F.Admissible j ⟨Q'.label, CT.label, b⟩ := by
  obtain ⟨m, Cov, Q, hQ, hQK, k, g, c, hc, e, het, hvg, hvg', H, hH, hfull, x, o, hxs, hxtop, hxH,
    hoH, hocell, hxo, hgap⟩ := FirstLossAcquisition.first_loss_of_tail hcons hcoin hKpos hres t p hp
  set g₁ : Fin (k + 1) ↪ Fin m := snoc g c hc with hg₁def
  have hg : Fin.castSuccEmb.trans g₁ = g := castSuccEmb_trans_snoc g c hc
  -- the two face types of the cover: the smaller face `pR`, the larger face `CT`
  set pR : S α.1 k := Q.restrictFace g hvg with hpRdef
  set CT : S α.1 (k + 1) := Q.restrictFace g₁ hvg' with hCTdef
  have hpR : typeMap g Q = some pR := typeMap_eq_some g Q hvg
  have hCT : typeMap g₁ Q = some CT := typeMap_eq_some g₁ Q hvg'
  have hcofCT : IsCoface pR CT := by
    change typeMap Fin.castSuccEmb CT = some pR
    rw [typeMap_trans Fin.castSuccEmb g₁ Q CT hCT, hg]
    exact hpR
  -- the root type is the restriction of `pR` along `e`
  have hep : typeMap e pR = some p := by
    rw [typeMap_trans e g Q pR hpR]
    have h := hcons Cov Q (e.trans g) hQ
    rw [het, hp] at h
    exact h.symm
  have hRtops : ∀ d, pR.label d = ⊤ → pR.scheme.scheme.grade d ≤ K := fun d hd =>
    (FirstLossAcquisition.face_top_grade_le hpR d hd).trans_eq hQK
  -- the enlarged donor
  obtain ⟨Q', hcofQ', hQ'e, hQ'K⟩ :=
    FirstLossAcquisition.exists_enlarged_donor pR e p hep hRtops q hq hqK
  -- the owner and the low source as cells of the private face
  have hos : Q.scheme.scheme.scope o = Finset.univ.image g₁ := congrArg Prod.fst hocell
  have hog : Q.scheme.scheme.grade o = K := congrArg Prod.snd hocell
  obtain ⟨oC, hoC⟩ := exists_toCell_eq (D := Q.scheme.scheme) (f := g₁) (hr := hvg')
    (Finset.subset_of_eq hos)
  obtain ⟨xC, hxC⟩ := exists_toCell_eq (D := Q.scheme.scheme) (f := g₁) (hr := hvg') hxs
  have hxoC : GradedLe (CT.scheme.scheme.cell xC) (CT.scheme.scheme.cell oC) :=
    (gradedLe_restrictFace_iff Q.scheme.scheme g₁ hvg').mpr (by rw [hoC, hxC]; exact hxo)
  have hoCg : CT.scheme.scheme.grade oC = K := by
    change Q.scheme.scheme.grade (toCell Q.scheme.scheme g₁ hvg' oC) = K
    rw [hoC]; exact hog
  have hb1 := gradedLe_of_restrictFace Q.scheme.scheme g₁ hvg' hxoC
  have hb2 := gradedLe_of_restrictFace Q.scheme.scheme g₁ hvg'
    (GradedLe.refl (CT.scheme.scheme.cell oC))
  let gap : LowOnly.SourceGap CT.scheme K :=
    { c := oC
      c_grade := hoCg
      r := ⟨xC, hxoC⟩
      gap_c := by
        have h := hgap ⟨o, GradedLe.refl _⟩ hoH
        change extVisibilityReplace (Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
          ⟨toCell Q.scheme.scheme g₁ hvg' xC, hb1⟩) K K <
          Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
            ⟨toCell Q.scheme.scheme g₁ hvg' oC, hb2⟩
        calc extVisibilityReplace (Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
              ⟨toCell Q.scheme.scheme g₁ hvg' xC, hb1⟩) K K
            = extVisibilityReplace (Q.scheme.rows.E o ⟨x, hxo⟩) K K :=
              congrArg (fun z => extVisibilityReplace z K K)
                (E_congr Q.scheme.rows hoC _ _ hxC)
          _ < Q.scheme.rows.E o ⟨o, GradedLe.refl _⟩ := h
          _ = Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
              ⟨toCell Q.scheme.scheme g₁ hvg' oC, hb2⟩ :=
              (E_congr Q.scheme.rows hoC _ _ hoC).symm }
  -- the common root and the family
  let root := commonRoot_of_cofaces hcofQ' hcofCT
  have hshared : root.Shared Q'.label CT.label := shared_of_cofaces hcofQ' hcofCT
  have hroot_sub : root.B ⊆ CT.scheme.scheme.scope gap.c := by
    intro y _
    change y ∈ Finset.univ.filter (fun j => g₁ j ∈ Q.scheme.scheme.scope
      (toCell Q.scheme.scheme g₁ hvg' oC))
    rw [Finset.mem_filter, hoC, hos]
    exact ⟨Finset.mem_univ _, Finset.mem_image_of_mem _ (Finset.mem_univ _)⟩
  -- a root-face cell of the private face, as a cell of the cover, has scope inside `g`
  have hface_scope : ∀ a : Q'.scheme.scheme.below (rootFace k, (rootFace k).card),
      Q.scheme.scheme.scope (toCell Q.scheme.scheme g₁ hvg' (root.face a).1) ⊆
        Finset.univ.image g := by
    intro a
    have him := image_scope_restrictFace Q.scheme.scheme g₁ hvg' (root.face a).1
    rw [← him]
    intro y hy
    obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hy
    have hzB : z ∈ rootFace k := (root.face a).2.1 hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hzB
    rw [← hg]
    exact Finset.mem_image_of_mem _ (Finset.mem_univ i)
  have hgg₁ : Finset.univ.image g ⊆ Finset.univ.image g₁ := by
    intro z hz
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hz
    rw [← snoc_apply_castSucc g c hc i]
    exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
  let F : LowOnly.Family Q'.scheme CT.scheme K :=
    { root := root
      gap := gap
      p := Q'.label
      p_lawful := Q'.respects
      top_grade := hQ'K
      root_sub := hroot_sub
      root_gap := by
        intro a ht
        -- the root top is a retained top of the smaller face, below the owner
        have hlab : Q.label (toCell Q.scheme.scheme g₁ hvg' (root.face a).1) = ⊤ := by
          change CT.label (root.face a).1 = ⊤
          rw [← hshared a]
          exact ht
        have hmem : toCell Q.scheme.scheme g₁ hvg' (root.face a).1 ∈ H :=
          hfull _ (hface_scope a) hlab
        have hbelow : GradedLe (Q.scheme.scheme.cell (toCell Q.scheme.scheme g₁ hvg'
            (root.face a).1)) (Q.scheme.scheme.cell o) := by
          rw [hocell]
          refine ⟨(hface_scope a).trans hgg₁, ?_⟩
          change Q.scheme.scheme.grade _ ≤ K
          rw [← hQK]
          exact grade_le_topGrade_of_top hlab
        have h := hgap ⟨_, hbelow⟩ hmem
        have hb3 : GradedLe (CT.scheme.scheme.cell (root.face a).1) (CT.scheme.scheme.cell oC) :=
          ⟨(root.face a).2.1.trans hroot_sub,
            (root.grade a).symm.trans_le ((hQ'K a.1 ht).trans_eq hoCg.symm)⟩
        have hb3' := gradedLe_of_restrictFace Q.scheme.scheme g₁ hvg' hb3
        change extVisibilityReplace (Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
          ⟨toCell Q.scheme.scheme g₁ hvg' xC, hb1⟩) K K <
          Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
            ⟨toCell Q.scheme.scheme g₁ hvg' (root.face a).1, hb3'⟩
        calc extVisibilityReplace (Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
              ⟨toCell Q.scheme.scheme g₁ hvg' xC, hb1⟩) K K
            = extVisibilityReplace (Q.scheme.rows.E o ⟨x, hxo⟩) K K :=
              congrArg (fun z => extVisibilityReplace z K K)
                (E_congr Q.scheme.rows hoC _ _ hxC)
          _ < Q.scheme.rows.E o ⟨_, hbelow⟩ := h
          _ = Q.scheme.rows.E (toCell Q.scheme.scheme g₁ hvg' oC)
              ⟨toCell Q.scheme.scheme g₁ hvg' (root.face a).1, hb3'⟩ :=
              (E_congr Q.scheme.rows hoC _ _ rfl).symm }
  refine ⟨k, g₁.trans Cov, CT, e, pR, Q', ?_, ?_, hcofCT, hcofQ', hQ'e, F, rfl, rfl, rfl,
    ?_, ?_, ?_⟩
  · have h := hcons Cov Q g₁ hQ
    rw [h]
    exact hCT
  · rw [Function.Embedding.trans_assoc, ← Function.Embedding.trans_assoc Fin.castSuccEmb, hg,
      ← Function.Embedding.trans_assoc]
    exact het
  · change Q.label (toCell Q.scheme.scheme g₁ hvg' oC) = ⊤
    rw [hoC]
    exact mem_topSet.mp (hH.subset hoH)
  · change Q.label (toCell Q.scheme.scheme g₁ hvg' xC) = ⊤
    rw [hxC]
    exact hxtop
  · intro j b hb
    exact
      { lawfulP := Q'.respects.toBelow _
        lawfulC := CT.respects.toBelow _
        shared := hshared
        futureP := fun d _ => SelfVis.mono (show SelfVis (Q'.scheme.scheme.grade d) (Q'.label d)
          from (Q'.respects.orderly d).symm) (Q'.scheme.scheme.grade_pos d)
        futureC := fun d _ => SelfVis.mono (show SelfVis (CT.scheme.scheme.grade d) (CT.label d)
          from (CT.respects.orderly d).symm) (CT.scheme.scheme.grade_pos d)
        cutoff := hb
        low := fun _ _ d hd => by
          have hd' : Q'.label d = ⊤ := hd
          exact le_top.trans_eq hd'.symm }

end VaughtConjecture.Knight.FirstLossLowFamily

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LowOnlyPaddedLegalCertificate
section _Consolidated_003

/-! # Stage-bounded exact-readback data on the legal LOW scheme

The constructed legal carrier, literal ordered faces, bounded whole display,
and arbitrary-section certificate are composed here. A subsequent model
application must still produce the received tuple and its finite-cut receipts.
No realization of a selected display is inferred from bottom patterns alone.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedLegalCertificate
open Transform Value ExtOrd CappedDonor LowOnly LowOnlyOrderedLadder
open LowOnlyPaddedIteration LowOnlyPaddedInstallation LowOnlyPaddedEndpoints
noncomputable section
variable {l m n K : ℕ} {B C : Finset (Fin l)} {R : Finset (Finset (Fin l))}
  (I : WholeDonorBoundary.Input Finset.univ B C R m n n)
  (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ (Finset.univ : Finset (Fin l)).card)
  (hB : B ⊂ Finset.univ) (hC : C ⊂ Finset.univ)
  (hcover : ∀ S ∈ R, S ≠ Finset.univ → S ⊆ B ∨ S ⊆ C)

local notation "E" => LowOnlyPaddedLegal.semScheme I F hroot hA hB hC hcover
local notation "donor" => LowOnlyPaddedLegal.donor I F hroot hA hB hC hcover
local notation "priv" => LowOnlyPaddedLegal.privateFace I F hroot hA hB hC hcover

/-- A raw supported display and exact readback certificate, before imposing a stage bound. -/
theorem exists_supported_certificate {S : State I.left I.right}
    (hS : F.Admissible (Finset.univ : Finset (Fin l)).card S)
    (hdonor : S.u = F.p) (hc : S.v F.gap.c = ⊤) (hr : S.v F.gap.r.1 = ⊤)
    (hactive : LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < S.b) :
    ∃ w : Cell (E).scheme → ExtOrd,
      RespectsSemantics (E).rows w ∧
      (∀ d, w ((donor).map d) = F.p d) ∧
      (∀ d, w ((priv).map d) = S.v d) ∧
      (∀ d, OrbitPrefixSupport.Supported (Finset.univ : Finset (Fin l)).card
        ({⊤} : Set ExtOrd) S.profile (w d)) ∧
      ∀ q : Cell (E).scheme → ExtOrd,
        RespectsSemantics (E).rows q →
        (∀ d, q ((priv).map d) = S.v d) →
        ∀ δ, LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < δ →
          (∀ d, min (q d) δ = min (w d) δ) →
          ∀ d, q ((donor).map d) = F.p d := by
  obtain ⟨w, hw, ho, hsupp, hread⟩ :=
    LowOnlyPaddedFiniteCertificate.certificate I hA hB hC F hroot hS hdonor hc hactive
  have hdmap (d : Cell I.left.scheme) : (donor).map d =
      original I F hroot hA hB hC ((Finset.univ : Finset (Fin l)).card - 2) (by omega)
        (I.leftFace.map d) :=
    face_map I F hroot hA hB hC I.leftFace hB.not_ge _ _ d
  have hcmap (d : Cell I.right.scheme) : (priv).map d =
      original I F hroot hA hB hC ((Finset.univ : Finset (Fin l)).card - 2) (by omega)
        (I.rightFace.map d) :=
    face_map I F hroot hA hB hC I.rightFace hC.not_ge _ _ d
  refine ⟨w, hw, ?_, ?_, hsupp, ?_⟩
  · intro d
    exact (congrArg w (hdmap d)).trans ((ho (I.leftFace.map d)).trans
      ((field_donor I S d).trans (congrFun hdonor d)))
  · intro d
    exact (congrArg w (hcmap d)).trans ((ho (I.rightFace.map d)).trans
      (field_private I F hroot
        (LowOnlyRecursiveCoverage.admissible_down F (by omega) (by omega) hS) d))
  · intro q hq hp δ hδ hcap d
    exact (congrArg q (hdmap d)).trans (hread q hq
      (((congrArg q (hcmap F.gap.c)).symm.trans (hp F.gap.c)).trans hc)
      (((congrArg q (hcmap F.gap.r.1)).symm.trans (hp F.gap.r.1)).trans hr) δ hδ hcap d)

/-- Exact finite readback on the same legal scheme as the stage-bounded
display. All data on both ordered faces are literal. -/
theorem exists_bounded_certificate {S : State I.left I.right}
    (hS : F.Admissible (Finset.univ : Finset (Fin l)).card S)
    (hdonor : S.u = F.p) (hc : S.v F.gap.c = ⊤) (hr : S.v F.gap.r.1 = ⊤)
    (hactive : LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < S.b)
    {α : Ordinal.{0}} (hα : limitPart α = α)
    (hbound : ∀ f, S.profile f ≠ ⊤ → S.profile f < ofOrd α) :
    ∃ w : Cell (E).scheme → ExtOrd,
      RespectsSemantics (E).rows w ∧
      (∀ d, w ((donor).map d) = F.p d) ∧
      (∀ d, w ((priv).map d) = S.v d) ∧
      (∀ d, w d ≠ ⊤ → w d < ofOrd α) ∧
      ∀ q : Cell (E).scheme → ExtOrd,
        RespectsSemantics (E).rows q →
        (∀ d, q ((priv).map d) = S.v d) →
        ∀ δ, LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < δ →
          (∀ d, min (q d) δ = min (w d) δ) →
          ∀ d, q ((donor).map d) = F.p d := by
  obtain ⟨w, hw, hd, hp, hsupp, hread⟩ :=
    exists_supported_certificate I F hroot hA hB hC hcover hS hdonor hc hr hactive
  exact ⟨w, hw, hd, hp, fun d hd =>
    CappedDonor.Ref.supported_top_lt_limit hα hbound (hsupp d) hd, hread⟩

end
end VaughtConjecture.Knight.LowOnlyPaddedLegalCertificate

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.LowOnlyPaddedReceivingCore
section _Consolidated_004

/-! # Cap-native exact receiving from the constructed LOW certificate

Finite-cover receiving installs an approximation to the lawful whole display
over an actual private tuple. The private labels stay literal by consistency;
the two physical separator readings then force the donor labels exactly.

The family, its ordered two-face attachment, and an active state with a cutoff
below the stage are explicit inputs. The finished display is truncated once;
its auxiliary labels need no stage bounds. The historical bounded-state API
is retained as a wrapper. No exact-receiving or physical-probe hypothesis is used.
The target supplies only exact consistency and finite-cut receiving, not realization covering.
Finite geometric coverage of the attachment remains explicit. The first-loss acquisition and
its rootwise attachment are separate adapters.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyPaddedModelReceiving
open TypeTower StageType KnightRealization Value ExtOrd CappedDonor LowOnly
open CellScheme.restrictFace
noncomputable section
universe w
variable {l m n K : ℕ} {B C : Finset (Fin l)} {R : Finset (Finset (Fin l))}
  (I : WholeDonorBoundary.Input Finset.univ B C R m n n)
  (F : LowOnly.Family I.left I.right K)
  (hroot : ∀ i : Cell I.common.scheme,
    ∃ a : I.left.scheme.below (F.root.A, F.root.A.card),
      a.1 = I.shared.f i ∧ (F.root.face a).1 = I.shared.g i)
  (hA : 2 ≤ (Finset.univ : Finset (Fin l)).card)
  (hB : B ⊂ Finset.univ) (hC : C ⊂ Finset.univ)
  (hcover : ∀ S ∈ R, S ≠ Finset.univ → S ⊆ B ∨ S ⊆ C)

local notation "E" => LowOnlyPaddedLegal.semScheme I F hroot hA hB hC hcover
local notation "donor" => LowOnlyPaddedLegal.donor I F hroot hA hB hC hcover
local notation "priv" => LowOnlyPaddedLegal.privateFace I F hroot hA hB hC hcover

include hroot hA hB hC hcover in
/-- Receive from a raw certificate by truncating the finished lawful display.
Only the cutoff is bounded by the stage; the actual private face remains literal.
The separator certificate, not cap cancellation alone, recovers donor tops. -/
theorem receive_raw_of_receiving {M : Type w} {α : LimitStage} {W : KnightRealization α M}
    (hcons : W.IsExactParentConsistent) (hFC : FiniteCutReceiving W) {S : State I.left I.right}
    (hS : F.Admissible (Finset.univ : Finset (Fin l)).card S)
    (hdonor : S.u = F.p) (hc : S.v F.gap.c = ⊤) (hr : S.v F.gap.r.1 = ⊤)
    (hactive : LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < S.b)
    (hb : S.b < ofOrd α.1)
    (u : Fin n ↪ M) (pC : StageType α.1 n) (hu : W.eval u = some pC)
    (hCs : pC.scheme = I.right)
    (hCv : ∀ d, pC.label d = S.v (SemScheme.castCell hCs d)) :
    ∃ (v : Fin l ↪ M) (pD : StageType α.1 n),
      I.placeRight.trans v = u ∧ W.eval (I.placeLeft.trans v) = some pD ∧
      I.commonLeft.trans (I.placeLeft.trans v) = I.commonRight.trans u ∧
      ∃ h : pD.scheme = I.left,
        ∀ d, pD.label d = F.p (SemScheme.castCell h d) := by
  obtain ⟨w, hw, -, hwp, -, hread⟩ :=
    LowOnlyPaddedLegalCertificate.exists_supported_certificate I F hroot hA hB hC hcover
      hS hdonor hc hr hactive
  let Q : StageType α.1 l := ofRespects α.2 E w hw
  have hvC := LowOnlyPaddedLegal.private_visible I F hroot hA hB hC hcover
  have hsC := LowOnlyPaddedLegal.restrict_private I F hroot hA hB hC hcover
  have hoccC (d : Cell I.right.scheme) :
      toCell (E).scheme I.placeRight hvC (SemScheme.castCell hsC.symm d) = (priv).map d :=
    LowOnlyPaddedLegal.private_occurrence I F hroot hA hB hC hcover d
  have hp : typeMap I.placeRight Q = some pC := by
    apply (typeMap_eq_some_iff_labels I.placeRight Q pC hvC (hsC.trans hCs.symm)).mpr
    change ∀ i : Cell ((E).restrictFace I.placeRight hvC).scheme,
      truncExt α.1 (w (toCell (E).scheme I.placeRight hvC i)) =
        pC.label (SemScheme.castCell (hsC.trans hCs.symm) i)
    intro i
    have hi := hoccC (SemScheme.castCell hsC i)
    simp only [SemScheme.castCell_castCell_symm] at hi
    change truncExt α.1 (w (toCell (E).scheme I.placeRight hvC i)) = _
    rw [(congrArg w hi).trans ((hwp _).trans
      (hCv (SemScheme.castCell (hsC.trans hCs.symm) i)).symm)]
    exact truncExt_id_of_bound (pC.label_bound _)
  obtain ⟨v, Q', hv, hev, hq, hcap⟩ :=
    FiniteCoverReceiving.finiteCoverReceiving_of_receiving hcons hFC Q I.placeRight u pC hp hu S.b
      (lt_of_le_of_lt bot_le hactive) hb
  let q : Cell (E).scheme → ExtOrd := fun d => Q'.label (SemScheme.castCell hq.symm d)
  have hqLaw : RespectsSemantics (E).rows q := respects_castCell hq Q'.respects
  let T : StageType α.1 l := ⟨E, q, fun d => Q'.label_bound _, hqLaw⟩
  have hQT : Q' = T := StageType.eq_of_label hq (fun _ => rfl)
  rw [hQT] at hev
  have hprivate : typeMap I.placeRight T = some pC := by
    have h := hcons v T I.placeRight hev
    rw [hv, hu] at h
    exact h.symm
  have hretain : ∀ d, q ((priv).map d) = S.v d := by
    intro d
    have h := (typeMap_eq_some_iff_labels I.placeRight T pC hvC
      (hsC.trans hCs.symm)).mp hprivate (SemScheme.castCell hsC.symm d)
    rw [hoccC d, hCv] at h
    exact h
  have hcaps : ∀ d, min (q d) S.b = min (w d) S.b := by
    intro d
    have he := hcap (SemScheme.castCell hq.symm d)
    change min (q d) S.b = min (truncExt α.1 (w d)) S.b at he
    exact he.trans (FiniteCoverReceiving.min_truncExt_of_lt hb (w d))
  have hdon : ∀ d, q ((donor).map d) = F.p d := hread q hqLaw hretain S.b hactive hcaps
  have hvD := LowOnlyPaddedLegal.donor_visible I F hroot hA hB hC hcover
  have hsD := LowOnlyPaddedLegal.restrict_donor I F hroot hA hB hC hcover
  refine ⟨v, T.restrictFace I.placeLeft hvD, hv, ?_, ?_, hsD, ?_⟩
  · rw [hcons v T I.placeLeft hev]
    exact typeMap_eq_some I.placeLeft T hvD
  · rw [← Function.Embedding.trans_assoc, I.commute, Function.Embedding.trans_assoc, hv]
  · intro d
    have hocc := LowOnlyPaddedLegal.donor_occurrence I F hroot hA hB hC hcover
      (SemScheme.castCell hsD d)
    change q (toCell (E).scheme I.placeLeft hvD d) = _
    have hd := hdon (SemScheme.castCell hsD d)
    rw [← hocc] at hd
    exact hd

include hroot hA hB hC hcover in
/-- The actual donor tuple is on the exact input scheme and has every donor
label literally, including top. It shares the literal common root with the
given private tuple. -/
theorem receive_of_receiving {M : Type w} {α : LimitStage} {W : KnightRealization α M}
    (hcons : W.IsExactParentConsistent) (hFC : FiniteCutReceiving W) {S : State I.left I.right}
    (hS : F.Admissible (Finset.univ : Finset (Fin l)).card S)
    (hdonor : S.u = F.p) (hc : S.v F.gap.c = ⊤) (hr : S.v F.gap.r.1 = ⊤)
    (hactive : LowSeparator.cutoffCut K (LowSeparator.donorField F) S.profile < S.b)
    (hb : S.b < ofOrd α.1)
    (hbound : ∀ f, S.profile f ≠ ⊤ → S.profile f < ofOrd α.1)
    (u : Fin n ↪ M) (pC : StageType α.1 n) (hu : W.eval u = some pC)
    (hCs : pC.scheme = I.right)
    (hCv : ∀ d, pC.label d = S.v (SemScheme.castCell hCs d)) :
    ∃ (v : Fin l ↪ M) (pD : StageType α.1 n),
      I.placeRight.trans v = u ∧ W.eval (I.placeLeft.trans v) = some pD ∧
      I.commonLeft.trans (I.placeLeft.trans v) = I.commonRight.trans u ∧
      ∃ h : pD.scheme = I.left,
        ∀ d, pD.label d = F.p (SemScheme.castCell h d) := by
  have _ := hbound -- Retained for compatibility; raw receiving does not need it.
  exact receive_raw_of_receiving I F hroot hA hB hC hcover hcons hFC
    hS hdonor hc hr hactive hb u pC hu hCs hCv

include hroot hA hB hC hcover in
/-- Exact receiving from the actual private tuple and a lawful donor sharing
its root. The active state and cutoff are constructed, not supplied. -/
theorem receive_of_shared_of_receiving {M : Type w} {α : LimitStage} {W : KnightRealization α M}
    (hcons : W.IsExactParentConsistent) (hFC : FiniteCutReceiving W) (u : Fin n ↪ M) (pC :
      StageType α.1 n)
    (hu : W.eval u = some pC) (hCs : pC.scheme = I.right)
    (hshared : F.root.Shared F.p (fun d => pC.label (SemScheme.castCell hCs.symm d)))
    (hc : pC.label (SemScheme.castCell hCs.symm F.gap.c) = ⊤)
    (hr : pC.label (SemScheme.castCell hCs.symm F.gap.r.1) = ⊤)
    (hpbound : ∀ d, F.p d ≠ ⊤ → F.p d < ofOrd α.1) :
    ∃ (v : Fin l ↪ M) (pD : StageType α.1 n),
      I.placeRight.trans v = u ∧ W.eval (I.placeLeft.trans v) = some pD ∧
      I.commonLeft.trans (I.placeLeft.trans v) = I.commonRight.trans u ∧
      ∃ h : pD.scheme = I.left,
        ∀ d, pD.label d = F.p (SemScheme.castCell h d) := by
  let v : Cell I.right.scheme → ExtOrd := fun d => pC.label (SemScheme.castCell hCs.symm d)
  have hv : RespectsSemantics I.right.rows v := respects_castCell hCs pC.respects
  obtain ⟨b, hb, hadm, hactive, _hbound⟩ := LowOnlyActualState.exists_active F v hv hshared
    hpbound (fun d hd => (pC.label_bound _).resolve_right hd)
  exact receive_raw_of_receiving I F hroot hA hB hC hcover hcons hFC
    (S := ⟨F.p, v, b⟩) (hadm _) rfl hc hr hactive hb u pC hu hCs (fun _ => rfl)

end
end VaughtConjecture.Knight.LowOnlyPaddedModelReceiving

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.LowOnlyCofaceAttachmentCore
section _Consolidated_005

/-! # Exact LOW receiving for two cofaces of a literal root

Construct the ordered boundary, two-coface plan, coverage, and common-root
occurrence receipt from the actual coface equations. The family uses the
literal common-root identification. No mixed scopes are added.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LowOnlyCofaceAttachment
open TypeTower StageType KnightRealization Value ExtOrd CappedDonor LowOnly
open CellScheme.restrictFace FirstLossLowFamily AmalgamationPlan
noncomputable section
universe w

/-- The scheme-equality cast in the generic face map is the canonical
restriction occurrence, with no re-enumeration. -/
theorem faceMap_eq {m n : ℕ} (D : SemScheme n) (Q : SemScheme m)
    (f : Fin m ↪ Fin n) (hv : Finset.univ.image f ∈ D.scheme.plan)
    (h : D.restrictFace f hv = Q) (d : Cell Q.scheme) :
    SemSchemeBoundaryInput.faceMap D Q f hv h d =
      toCell D.scheme f hv (SemScheme.castCell h.symm d) := by
  subst Q
  rfl

variable {α : LimitStage} {k K : ℕ} {p : StageType α.1 k}
  {P C : StageType α.1 (k + 1)} (hP : IsCoface p P) (hC : IsCoface p C)

def pair (k : ℕ) : CoatomPair k := CoatomPair.step Fin.castSuccEmb

def data : CoatomBoundaryPresentation.Data (pair k) where
  left := P.scheme
  right := C.scheme
  common := p.scheme
  visibleLeft := hP.extendsDomain.visible
  visibleRight := hC.extendsDomain.visible
  faceLeft := hP.extendsDomain.restrict
  faceRight := hC.extendsDomain.restrict

local notation "D" => data hP hC
local notation "s" => CoatomBoundaryPresentation.Data.step (data hP hC)

/-- The same ordered input in the general whole-boundary interface. -/
def input : WholeDonorBoundary.Input Finset.univ
    (Finset.univ.erase (s).a) (Finset.univ.erase (s).b) (s).plan k (k + 1) (k + 1) where
  isPlan := AmalgamatedBoundaryPlan.isPlan s
  left := P.scheme
  right := C.scheme
  common := p.scheme
  placeLeft := (pair k).f₁
  placeRight := (pair k).f₂
  imageLeft := (D).input.imageLeft
  imageRight := (D).input.imageRight
  commonLeft := Fin.castSuccEmb
  commonRight := Fin.castSuccEmb
  visibleLeft := hP.extendsDomain.visible
  visibleRight := hC.extendsDomain.visible
  faceLeft := hP.extendsDomain.restrict
  faceRight := hC.extendsDomain.restrict
  commute := (pair k).comm
  intersection := (D).input.intersection
  planLeft := (AmalgamatedBoundaryPlan.restrict_left s).trans (D).input.planLeft.symm
  planRight := (AmalgamatedBoundaryPlan.restrict_right s).trans (D).input.planRight.symm

local notation "I" => input hP hC

theorem root_receipt (F : LowOnly.Family P.scheme C.scheme K)
    (hF : F.root = commonRoot_of_cofaces hP hC) :
    ∀ i : Cell (I).common.scheme,
      ∃ a : (I).left.scheme.below (F.root.A, F.root.A.card),
        a.1 = (I).shared.f i ∧ (F.root.face a).1 = (I).shared.g i := by
  intro i
  have hrootcard : (rootFace k).card = k := by
    simp only [rootFace, Finset.card_image_of_injective _ Fin.castSuccEmb.injective,
      Finset.card_univ, Fintype.card_fin]
  have hleft := faceMap_eq P.scheme p.scheme Fin.castSuccEmb
    hP.extendsDomain.visible hP.extendsDomain.restrict i
  have hright := faceMap_eq C.scheme p.scheme Fin.castSuccEmb
    hC.extendsDomain.visible hC.extendsDomain.restrict i
  let a : P.scheme.scheme.below (rootFace k, (rootFace k).card) :=
    ⟨(I).shared.f i, by
      change GradedLe (P.scheme.scheme.cell
        (SemSchemeBoundaryInput.faceMap P.scheme p.scheme Fin.castSuccEmb
          hP.extendsDomain.visible hP.extendsDomain.restrict i)) _
      have hi := SemSchemeBoundaryInput.faceMap_index P.scheme p.scheme Fin.castSuccEmb
        hP.extendsDomain.visible hP.extendsDomain.restrict i
      have hg : GradedLe ((p.scheme.scheme.scope i).image Fin.castSuccEmb,
          p.scheme.scheme.grade i) (rootFace k, (rootFace k).card) :=
        ⟨Finset.image_subset_image (Finset.subset_univ _),
          (FiniteCoverReceiving.grade_le_points p.scheme i).trans_eq hrootcard.symm⟩
      exact hi.symm ▸ hg⟩
  have hi : FirstLossLowFamily.rootCell hP a = i := by
    have h := (toCell P.scheme.scheme Fin.castSuccEmb hP.extendsDomain.visible).injective
      ((toCell_rootCell hP a).trans hleft)
    exact congrArg (SemScheme.castCell hP.extendsDomain.restrict) h
  rw [hF]
  refine ⟨a, rfl, ?_⟩
  change (faceOf hP hC a).1 = (I).shared.g i
  rw [faceOf_val, hi]
  exact hright.symm

theorem left_proper : Finset.univ.erase (s).a ⊂ (Finset.univ : Finset (Fin (k + 2))) :=
  Finset.erase_ssubset (s).ha

theorem right_proper : Finset.univ.erase (s).b ⊂ (Finset.univ : Finset (Fin (k + 2))) :=
  Finset.erase_ssubset (s).hb

theorem coverage : ∀ T ∈ (s).plan, T ≠ Finset.univ →
    T ⊆ Finset.univ.erase (s).a ∨ T ⊆ Finset.univ.erase (s).b :=
  LowOnlyPaddedPairLift.cover_two_cofaces s rfl rfl rfl

/-- Reidentify the root with its literal coface map. The old family's actual
shared labels ensure that its strict gaps cover every actual private root
top, regardless of which occurrence identification it originally exported. -/
def rebase (F : LowOnly.Family P.scheme C.scheme K)
    (hB : F.root.B = rootFace k) (hp : F.p = P.label)
    (hshared : F.root.Shared F.p C.label) : LowOnly.Family P.scheme C.scheme K where
  root := commonRoot_of_cofaces hP hC
  gap := F.gap
  p := F.p
  p_lawful := F.p_lawful
  top_grade := F.top_grade
  root_sub := by
    change rootFace k ⊆ C.scheme.scheme.scope F.gap.c
    exact hB ▸ F.root_sub
  root_gap := by
    intro a ha
    have htop : C.label ((commonRoot_of_cofaces hP hC).face a).1 = ⊤ :=
      (shared_of_cofaces hP hC a).symm.trans ((congrFun hp a.1).symm.trans ha)
    let b : C.scheme.scheme.below (F.root.B, F.root.B.card) :=
      ⟨((commonRoot_of_cofaces hP hC).face a).1, by
        rw [hB]
        exact ((commonRoot_of_cofaces hP hC).face a).2⟩
    let a₀ := F.root.face.symm b
    have harg : (F.root.face a₀).1 = ((commonRoot_of_cofaces hP hC).face a).1 :=
      congrArg Subtype.val (F.root.face.apply_symm_apply b)
    have ht₀ : F.p a₀.1 = ⊤ :=
      (hshared a₀).trans ((congrArg C.label harg).trans htop)
    exact (F.root_gap a₀ ht₀).trans_eq
      (congrArg (C.scheme.rows.E F.gap.c) (Subtype.ext harg))

/-- A supplied LOW family over two cofaces yields an actual copy of the donor
over their common root. The cutoff, physical scheme, and readback are derived. -/
theorem receive_of_receiving {M : Type w} {W : KnightRealization α M} (hcons :
    W.IsExactParentConsistent)
    (hFC : FiniteCutReceiving W)
    (u : Fin (k + 1) ↪ M) (hu : W.eval u = some C)
    (F : LowOnly.Family P.scheme C.scheme K)
    (hF : F.root = commonRoot_of_cofaces hP hC) (hp : F.p = P.label)
    (hc : C.label F.gap.c = ⊤) (hr : C.label F.gap.r.1 = ⊤) :
    ∃ t : Fin (k + 1) ↪ M,
      W.eval t = some P ∧ Fin.castSuccEmb.trans t = Fin.castSuccEmb.trans u := by
  have hs : F.root.Shared F.p C.label := by
    rw [hF, hp]
    exact shared_of_cofaces hP hC
  obtain ⟨v, pD, -, heval, htuple, heq, hlabel⟩ :=
    LowOnlyPaddedModelReceiving.receive_of_shared_of_receiving (I) F (root_receipt hP hC F hF)
      (by simp) (left_proper hP hC) (right_proper hP hC) (coverage hP hC)
      hcons hFC u C hu rfl hs hc hr (fun d hd => by
        rw [hp] at hd ⊢
        exact (P.label_bound d).resolve_right hd)
  have htype : pD = P := by
    apply StageType.eq_of_label heq
    intro d
    exact ((hlabel (SemScheme.castCell heq.symm d)).trans (congrFun hp _)).trans
      (congrArg P.label (SemScheme.castCell_castCell_symm heq d))
  exact ⟨(I).placeLeft.trans v, htype ▸ heval, htuple⟩

include hP hC in
/-- The exported acquisition data suffice: only the private root scope and
actual shared labels are needed, not equality of the hidden face map. -/
theorem receive_of_shared_of_receiving {M : Type w} {W : KnightRealization α M} (hcons :
    W.IsExactParentConsistent)
    (hFC : FiniteCutReceiving W)
    (u : Fin (k + 1) ↪ M) (hu : W.eval u = some C)
    (F : LowOnly.Family P.scheme C.scheme K)
    (hB : F.root.B = rootFace k) (hp : F.p = P.label)
    (hshared : F.root.Shared F.p C.label)
    (hc : C.label F.gap.c = ⊤) (hr : C.label F.gap.r.1 = ⊤) :
    ∃ t : Fin (k + 1) ↪ M,
      W.eval t = some P ∧ Fin.castSuccEmb.trans t = Fin.castSuccEmb.trans u :=
  receive_of_receiving hP hC hcons hFC u hu (rebase hP hC F hB hp hshared) rfl hp hc hr

end
end VaughtConjecture.Knight.LowOnlyCofaceAttachment

end

end _Consolidated_005
