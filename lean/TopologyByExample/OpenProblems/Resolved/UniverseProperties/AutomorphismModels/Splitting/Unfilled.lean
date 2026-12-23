/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Chain
import TopologyByExample.Forcing.IndependentSplitting.Stationary

/-!
# No name fills the image of the tower

Let `F` be a lifted automorphism in `W`, and consider the tower of a coded run, with members
`(B δ, X δ ∩ B δ)`. For each name in `W` of a subset of `ω` there is a member of the tower such
that the conditions which decide some large number of `F (B δ)` differently from `F (X δ ∩ B δ)`
are dense (`CodedRun.exists_wrong`). So in no extension of `W` by a generic filter for the tower
does the value of the name agree modulo finite sets with `F (X δ ∩ B δ)` on `F (B δ)` for all `δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
  IndependentSplitting

/-- The code given by a tower and two relations. -/
private def codeOf (g : Set (ℕ × ℕ × ℕ)) (A A' : Set (Idx × ℕ)) : Set (ℕ × ℕ) :=
  {q | (q.1 = 0 ∧ (Coded.dec q.2 : ℕ × ℕ × ℕ) ∈ g) ∨ (q.1 = 1 ∧ (Coded.dec q.2 : Idx × ℕ) ∈ A) ∨
    (q.1 = 2 ∧ (Coded.dec q.2 : Idx × ℕ) ∈ A')}

private theorem parts_codeOf {g : Set (ℕ × ℕ × ℕ)} {A A' : Set (Idx × ℕ)} :
    part (ℕ × ℕ × ℕ) 0 (codeOf g A A') = g ∧ part (Idx × ℕ) 1 (codeOf g A A') = A ∧
      part (Idx × ℕ) 2 (codeOf g A A') = A' := by
  refine ⟨?_, ?_, ?_⟩ <;> ext a <;> simp [part, codeOf]

variable {W : Set ZFSet.{u}} [TransitiveModel W] {N : ZFSet.{u} → Set ZFSet.{u}}
  [∀ ε, TransitiveModel (N ε)] {F : ZFSet.{u}} {ε : ZFSet.{u} → ZFSet.{u}}
  {G : ZFSet.{u} → Set (ℕ × ℕ × ℕ)} {U : ZFSet.{u} → Set (ℕ × ℕ)}

private theorem real_codeOf {g : Set (ℕ × ℕ × ℕ)} {A A' : Set (Idx × ℕ)}
    (hg : FilterMiller.Real W g) (hA : FilterMiller.Real W A) (hA' : FilterMiller.Real W A') :
    FilterMiller.Real W (codeOf g A A') := by
  have h1 : Term W (fun ρ : ℕ → ZFSet.{u} ↦ (de (ℕ × ℕ) (ρ 0)).1) := .fst (.ofDef (.var 0))
  have h2 : Term W (fun ρ : ℕ → ZFSet.{u} ↦ (de (ℕ × ℕ) (ρ 0)).2) := .snd (.ofDef (.var 0))
  exact STerm.real (.setOf (.or (.and (h1.eq (.const 0)) (Term.mem (.dec h2) (.const hg)))
    (.or (.and (h1.eq (.const 1)) (Term.mem (.dec h2) (.const hA)))
      (.and (h1.eq (.const 2)) (Term.mem (.dec h2) (.const hA'))))))

/-- A generic set decides each name in the model which is decided densely. -/
theorem GenericFor.decided {N : Set ZFSet.{u}} [TransitiveModel N] {t : ℕ → Cond} {X : Set ℕ}
    (hX : GenericFor N t X) (ht : ∀ k, (t k).2 ⊆ (t k).1) {Y : Name} (hY : NameIn N t Y)
    (hd : ∀ j, ∀ p ∈ towerPoset (range t), ∃ q ∈ towerPoset (range t), Extends q p ∧
      (Y.yes q j ∨ Y.no q j)) {X' : Set ℕ} (hX' : (symmDiff X X').Finite) :
    Y.Decided (towerPoset (range t)) X' := by
  intro j
  obtain ⟨i, hi, h⟩ := hX {i | Y.yes (cond t i) j ∨ Y.no (cond t i) j}
    (STerm.real (.setOf (.or (hY.yes_def (.ofDef (.var 0)) (.const j))
      (hY.no_def (.ofDef (.var 0)) (.const j))))) (fun i ↦ by
        obtain ⟨q, hq, h1, h2⟩ := hd j _ (cond_mem i)
        obtain ⟨i', rfl⟩ := exists_cond ht hq
        exact ⟨i', h2, h1⟩) X' hX'
  exact ⟨_, cond_mem i, h, hi⟩

namespace CodedRun

/-- The decisions of a name at the conditions of a countable part of the tower are in `W`. -/
private theorem real_rel (h : CodedRun W N F ε G U) (hN : Filtration W N) {S δ : ZFSet.{u}}
    (hS : S ∈ W) (hδ : δ ∈ aleph1In W) {P : Cond → ℕ → Prop}
    (hP : ∀ ξ ∈ aleph1In W, ∀ (i : Idx) (j : ℕ),
      ZFSet.pair ξ (en (j, i)) ∈ S ↔ P (gcond U ξ i) j) :
    FilterMiller.Real W {q : Idx × ℕ | P (cond (stream (G δ)) q.1) q.2} := by
  have hG : STerm W (fun _ ↦ G δ) := .const (hN.sub _ (h.run.idx δ hδ) (h.code δ hδ))
  have h1 : DefinablePred W (fun ρ : ℕ → ZFSet.{u} ↦ ∃ i : Idx,
      ZFSet.pair (ρ 0) (en ((de (Idx × ℕ) (ρ 1)).2, i)) ∈ S ∧
        Extends (cond (stream (G δ)) (de (Idx × ℕ) (ρ 1)).1) (gcond U (ρ 0) i) ∧
          Extends (gcond U (ρ 0) i) (cond (stream (G δ)) (de (Idx × ℕ) (ρ 1)).1)) :=
    ex_coded (.and (pair_en_def hS (.var 1) (.prodMk (.snd (.ofDef (.var 2))) (.ofDef (.var 0))))
      (.and (cond_extends hG (.fst (.ofDef (.var 2))) (copies_sterm h.fam 1) (.ofDef (.var 0)))
        (cond_extends (copies_sterm h.fam 1) (.ofDef (.var 0)) hG (.fst (.ofDef (.var 2))))))
  have h2 : FilterMiller.Real W {q : Idx × ℕ | ∃ ξ ∈ aleph1In W, ∃ i : Idx,
      ZFSet.pair ξ (en (q.2, i)) ∈ S ∧ Extends (cond (stream (G δ)) q.1) (gcond U ξ i) ∧
        Extends (gcond U ξ i) (cond (stream (G δ)) q.1)} :=
    STerm.real (.setOf (.bex_const trans aleph1In_mem h1))
  have hs (g : Set (ℕ × ℕ × ℕ)) (i : Idx) : (cond (stream g) i).2 ⊆ (cond (stream g) i).1 :=
    fun _ hn ↦ hn.1
  have he : {q : Idx × ℕ | P (cond (stream (G δ)) q.1) q.2} = {q : Idx × ℕ | ∃ ξ ∈ aleph1In W,
      ∃ i : Idx, ZFSet.pair ξ (en (q.2, i)) ∈ S ∧
        Extends (cond (stream (G δ)) q.1) (gcond U ξ i) ∧
          Extends (gcond U ξ i) (cond (stream (G δ)) q.1)} := by
    ext q
    constructor
    · intro hq
      have h3 := cond_mem (t := stream (G δ)) q.1
      rw [h.run.range_eq δ hδ] at h3
      obtain ⟨ξ, hξ, i, h4⟩ := exists_gcond zero_mem_aleph1
        (towerPoset_mono (upTo_mono (isOrdinal_aleph1In.isTransitive _ hδ)) h3)
      refine ⟨ξ, hξ, i, (hP ξ hξ i q.2).mpr (h4 ▸ hq), ?_, ?_⟩ <;> rw [h4] <;> exact .refl _
    · rintro ⟨ξ, hξ, i, h3, h4, h5⟩
      have h6 := (hP ξ hξ i q.2).mp h3
      change P (cond (stream (G δ)) q.1) q.2
      rw [eq_of_extends (hs _ _) (hs (copies (U ξ)) i) h4 h5]
      exact h6
  rw [he]
  exact h2

/-- **No name fills the image of the tower.** Let `Y` be a coherent name in `W` which is decided
densely. Then for some member of the tower with number `δ` the conditions are dense which decide a
number `j ≥ m` of `F (B δ)` differently from `F (X δ ∩ B δ)`. -/
theorem exists_wrong (h : CodedRun W N F ε G U) (hN : Filtration W N) (hF : Reflecting W N F)
    {Y : Name} {S S' : ZFSet.{u}} (hS : S ∈ W) (hS' : S' ∈ W)
    (hyes : ∀ ξ ∈ aleph1In W, ∀ (i : Idx) (j : ℕ),
      ZFSet.pair ξ (en (j, i)) ∈ S ↔ Y.yes (gcond U ξ i) j)
    (hno : ∀ ξ ∈ aleph1In W, ∀ (i : Idx) (j : ℕ),
      ZFSet.pair ξ (en (j, i)) ∈ S' ↔ Y.no (gcond U ξ i) j)
    (hc : Y.Coherent (fullPoset W U))
    (hd : ∀ j, ∀ p ∈ fullPoset W U, ∃ q ∈ fullPoset W U, Extends q p ∧
      (Y.yes q j ∨ Y.no q j)) :
    ∃ δ ∈ aleph1In W, ∀ p ∈ fullPoset W U, ∀ m : ℕ, ∃ r ∈ fullPoset W U, Extends r p ∧
      ∃ j ∈ ofFun F (part ℕ 0 (U δ)), m ≤ j ∧
        ((Y.yes r j ∧ j ∉ ofFun F (part ℕ 1 (U δ) ∩ part ℕ 0 (U δ))) ∨
          (Y.no r j ∧ j ∈ ofFun F (part ℕ 1 (U δ) ∩ part ℕ 0 (U δ)))) := by
  have hO := aleph1In_mem (M := W)
  have ho := isOrdinal_aleph1In (M := W)
  have hprod := prod_mem hO (omega_mem (M := W))
  -- a countable part of the tower decides the name
  obtain ⟨δ₀, hδ₀, hpre⟩ := h.exists_sealed hN
    (S := (S ∪ S') ∩ ZFSet.prod (aleph1In W) ZFSet.omega) (inter_mem (union_mem hS hS') hprod)
    (fun _ hz ↦ (ZFSet.mem_inter.mp hz).2) fun j ξ hξ i ↦ by
      obtain ⟨q, hq, h1, h2⟩ := hd j _ (gcond_mem hξ i)
      obtain ⟨ζ, hζ, i', rfl⟩ := exists_gcond zero_mem_aleph1 hq
      exact ⟨ζ, hζ, i', ZFSet.mem_inter.mpr ⟨ZFSet.mem_union.mpr
        (h2.imp (hyes ζ hζ i' j).mpr (hno ζ hζ i' j).mpr),
          ZFSet.pair_mem_prod.mpr ⟨hζ, en_mem_omega _⟩⟩, h1⟩
  have hδ₀s := ho.isTransitive _ hδ₀
  obtain ⟨y, rfl⟩ : ∃ y, y = codeOf (G δ₀) {q | Y.yes (cond (stream (G δ₀)) q.1) q.2}
    {q | Y.no (cond (stream (G δ₀)) q.1) q.2} := ⟨_, rfl⟩
  have hy := real_codeOf (hN.sub _ (h.run.idx δ₀ hδ₀) (h.code δ₀ hδ₀))
    (h.real_rel hN hS hδ₀ hyes) (h.real_rel hN hS' hδ₀ hno)
  obtain ⟨hy0, hy1, hy2⟩ := parts_codeOf (g := G δ₀)
    (A := {q | Y.yes (cond (stream (G δ₀)) q.1) q.2})
    (A' := {q | Y.no (cond (stream (G δ₀)) q.1) q.2})
  generalize codeOf (G δ₀) {q | Y.yes (cond (stream (G δ₀)) q.1) q.2}
    {q | Y.no (cond (stream (G δ₀)) q.1) q.2} = y at hy hy0 hy1 hy2
  have hfull {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In W) (i : Idx) :
      cond (stream (G δ)) i ∈ fullPoset W U := by
    have h3 := cond_mem (t := stream (G δ)) i
    rw [h.run.range_eq δ hδ] at h3
    exact towerPoset_mono (upTo_mono (ho.isTransitive _ hδ)) h3
  -- the name given by the code decides as `Y` does
  have hYy {p : Cond} (hp : p ∈ fullPoset W U) {j : ℕ} (h1 : (nameOf y).yes p j) : Y.yes p j := by
    obtain ⟨i, h2, h3⟩ := h1
    rw [hy1] at h2
    rw [hy0] at h3
    exact hc.yes_mono _ (hfull hδ₀ i) _ hp h3 _ h2
  have hYn {p : Cond} (hp : p ∈ fullPoset W U) {j : ℕ} (h1 : (nameOf y).no p j) : Y.no p j := by
    obtain ⟨i, h2, h3⟩ := h1
    rw [hy2] at h2
    rw [hy0] at h3
    exact hc.no_mono _ (hfull hδ₀ i) _ hp h3 _ h2
  obtain ⟨δ, hδ, hδ₀δ, hyN, hkill⟩ := h.kills y hy δ₀ hδ₀
  have hδs := ho.isTransitive _ hδ
  have hrange := h.run.range_eq δ hδ
  have hsub := stream_sub (G δ)
  have hvalid : Valid (G δ) y := by
    refine ⟨fun i j h1 h2 ↦ hc.consistent _ (hfull hδ i) j (hYy (hfull hδ i) h1)
      (hYn (hfull hδ i) h2), fun j i ↦ ?_⟩
    have hp := cond_mem (t := stream (G δ)) i
    rw [hrange] at hp
    obtain ⟨_, ⟨ζ, hζ, i', h1, rfl⟩, r, hr, h2, h3⟩ :=
      hpre δ (ho.mem hδ) hδs ((ho.mem hδ).isTransitive _ hδ₀δ) j _ hp
    rw [← hrange] at hr
    obtain ⟨k, rfl⟩ := exists_cond hsub hr
    have h4 := gcond_mem (U := U) hζ i'
    rw [← h.run.range_eq δ₀ hδ₀] at h4
    obtain ⟨l, hl⟩ := exists_cond (stream_sub (G δ₀)) h4
    refine ⟨k, h2, (ZFSet.mem_union.mp (ZFSet.mem_inter.mp h1).1).imp (fun h5 ↦ ⟨l, ?_, ?_⟩)
      fun h5 ↦ ⟨l, ?_, ?_⟩⟩
    · rw [hy1]
      change Y.yes (cond (stream (G δ₀)) l) j
      rw [hl]
      exact (hyes ζ (hδ₀s hζ) i' j).mp h5
    · rwa [hy0, hl]
    · rw [hy2]
      change Y.no (cond (stream (G δ₀)) l) j
      rw [hl]
      exact (hno ζ (hδ₀s hζ) i' j).mp h5
    · rwa [hy0, hl]
  replace hkill := hkill hvalid
  refine ⟨δ, hδ, fun p hp m ↦ ?_⟩
  set B := part ℕ 0 (U δ) with hB
  set X := part ℕ 1 (U δ) with hX
  -- the next stage
  have hν := succ_mem_aleph1 hδ
  have hδν : δ ∈ insert δ δ := ZFSet.mem_insert _ _
  have hNs := hN.mono _ (h.run.idx _ hν) _ (h.run.lt _ hν δ hδν)
  have hWs := hN.sub _ (h.run.idx _ hν)
  obtain ⟨e, -, he1, he2⟩ := h.table _ hν
  obtain ⟨n, hn⟩ := he1 δ hδν
  have hn := he2 δ hδν n hn
  have hBN : FilterMiller.Real (N (ε (insert δ δ))) B := by
    have := (h.run.towerIn _ hν).real_dom (n + 1)
    rw [hn] at this
    exact this
  have hXN : FilterMiller.Real (N (ε (insert δ δ))) (X ∩ B) := by
    have := (h.run.towerIn _ hν).real_val (n + 1)
    rw [hn] at this
    exact this
  have hFf := isFunction_of_isFunc hF.func
  obtain ⟨hΦ, -, -⟩ := (ReflectsTo.self hF.mem hF.func hF.lifts).partialAut hFf
  obtain ⟨-, hm, -⟩ := (hF.reflects _ (h.run.idx _ hν)).partialAut hFf
  have hAN := real_inter (hm _ hXN) (hm _ hBN)
  have hins : insert δ δ ⊆ aleph1In W := ho.isTransitive _ hν
  have hT := h.run.isTower hδs
  have hT' := h.run.isTower hins
  rw [upTo_insert] at hT'
  -- the conditions which decide wrongly
  have key := fun {s : Cond} (hs) ↦ exists_extension_deciding_wrongly (Y := nameOf y) (X := X)
    (A := ofFun F (X ∩ B) ∩ ofFun F B) (e := ofFun F B) hT hT' (h.run.codes δ hδ)
    (by have := hvalid.coherent; rwa [hrange] at this)
    (fun X' hX' ↦ by
      have := (h.run.generic δ hδ).decided hsub (nameIn_nameOf (h.code δ hδ) hyN)
        hvalid.dense hX'
      rwa [hrange] at this)
    (.of_forall fun n hn ↦ (and_iff_left hn).symm)
    (fun ρ hρ h1 ↦ by
      have h2 := hkill hρ.toFinset
      rw [hρ.coe_toFinset, hrange] at h2
      refine h2 ?_
      have h3 := hΦ.inter _ (hWs hXN) _ (hWs hBN)
      rw [inter_assoc, inter_self] at h3
      rw [almostEq_iff_eventually] at h1 h3 ⊢
      filter_upwards [h1, h3] with n h1 h3
      exact h3.trans h1) inter_subset_right (s := s) hs m
  let D : Set Cond := {q | q ∈ towerPoset (upTo (fun δ ↦ part ℕ 0 (U δ))
    (fun δ ↦ part ℕ 1 (U δ)) (insert δ δ)) ∧ ∃ j : ℕ, j ∈ ofFun F B ∧ m ≤ j ∧
      (((nameOf y).yes q j ∧ j ∉ ofFun F (X ∩ B) ∩ ofFun F B) ∨
        ((nameOf y).no q j ∧ j ∈ ofFun F (X ∩ B) ∩ ofFun F B))}
  have hD : IsDense (towerPoset (upTo (fun δ ↦ part ℕ 0 (U δ)) (fun δ ↦ part ℕ 1 (U δ))
      (insert δ δ))) D := by
    refine ⟨fun q hq ↦ hq.1, fun s hs ↦ ?_⟩
    have hs' := hs
    rw [upTo_insert] at hs'
    obtain ⟨t, ht, h1, j, hj, hmj, q, -, h2, h3⟩ := key hs'
    have ht' : t ∈ towerPoset (upTo (fun δ ↦ part ℕ 0 (U δ)) (fun δ ↦ part ℕ 1 (U δ))
        (insert δ δ)) := by
      rw [upTo_insert]
      exact ht
    exact ⟨t, ⟨ht', j, hj, hmj, h3.imp
      (fun ⟨⟨i, h4, h5⟩, h6⟩ ↦ ⟨⟨i, h4, h2.trans h5⟩, h6⟩)
      (fun ⟨⟨i, h4, h5⟩, h6⟩ ↦ ⟨⟨i, h4, h2.trans h5⟩, h6⟩)⟩, h1⟩
  have hDN : FilterMiller.Real (N (ε (insert δ δ))) {i | cond (stream (G (insert δ δ))) i ∈ D} := by
    have hy' : STerm (N (ε (insert δ δ))) (fun _ ↦ y) := .const (hNs hyN)
    have hg' : STerm (N (ε (insert δ δ))) (fun _ ↦ G (insert δ δ)) := .const (h.code _ hν)
    have h1 : FilterMiller.Real (N (ε (insert δ δ))) {i : Idx | ∃ j : ℕ, j ∈ ofFun F B ∧ m ≤ j ∧
        (((nameOf y).yes (cond (stream (G (insert δ δ))) i) j ∧
            j ∉ ofFun F (X ∩ B) ∩ ofFun F B) ∨
          ((nameOf y).no (cond (stream (G (insert δ δ))) i) j ∧
            j ∈ ofFun F (X ∩ B) ∩ ofFun F B))} :=
      STerm.real (.setOf (ex_coded (.and (Term.mem (.ofDef (.var 0)) (.const (hm _ hBN)))
        (.and (Term.le (.const m) (.ofDef (.var 0)))
          (.or (.and (nameOf_yes hy' hg' (.ofDef (.var 1)) (.ofDef (.var 0)))
            (Term.mem (.ofDef (.var 0)) (.const hAN)).not)
            (.and (nameOf_no hy' hg' (.ofDef (.var 1)) (.ofDef (.var 0)))
              (Term.mem (.ofDef (.var 0)) (.const hAN))))))))
    have he : {i | cond (stream (G (insert δ δ))) i ∈ D} = {i : Idx | ∃ j : ℕ, j ∈ ofFun F B ∧
        m ≤ j ∧ (((nameOf y).yes (cond (stream (G (insert δ δ))) i) j ∧
            j ∉ ofFun F (X ∩ B) ∩ ofFun F B) ∨
          ((nameOf y).no (cond (stream (G (insert δ δ))) i) j ∧
            j ∈ ofFun F (X ∩ B) ∩ ofFun F B))} := by
      ext i
      refine and_iff_right ?_
      have := cond_mem (t := stream (G (insert δ δ))) i
      rwa [h.run.range_eq _ hν] at this
    rw [he]
    exact h1
  obtain ⟨q, ⟨-, j, hj, hmj, h1⟩, r, hr, h2, h3⟩ :=
    h.run.sealed hN hν hD hDN _ ho (fun _ h ↦ h) hins p hp
  refine ⟨r, hr, h2, j, hj, hmj, h1.imp (fun ⟨⟨i, h4, h5⟩, h6⟩ ↦ ⟨hYy hr ⟨i, h4, h3.trans h5⟩,
    fun h7 ↦ h6 ⟨h7, hj⟩⟩) fun ⟨⟨i, h4, h5⟩, h6⟩ ↦ ⟨hYn hr ⟨i, h4, h3.trans h5⟩, h6.1⟩⟩

end CodedRun

end TopologyByExample.TrivialAutomorphisms
